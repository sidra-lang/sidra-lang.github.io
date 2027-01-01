#!/usr/bin/env python3
"""
Continuous Performance Recorder for Sidra CI (ubuntu-24.04) & Range Backfill.

Discovers unmeasured first-parent commits on `sidra.sdr` main since the last
recorded SHA in `ci-history.json`, builds each commit cleanly (`make CC=clang stage2`),
and measures:
  1. Cold self-compile (`build/sidra2 build --no-cache -e -o build/perf_stage3.ll`)
     - wall_s, loc_per_sec, peak_rss_mib (GNU `/usr/bin/time -v` on Linux / `-l` on macOS)
     - binary_mib (`build/sidra2`), ir_mib (`build/perf_stage3.ll`), runtime_kib (`build/libsidra_runtime.a`)
  2. GC / runtime benchmarks (`scripts/bench_gc/workload.sdr`, 5 scenarios)
  3. Frozen library workload (`parsec.sdr` cold `sidra check --no-cache`)
  4. Deterministic Valgrind Cachegrind metrics (fixed simulated cache topology,
     `SIDRA_JOBS=1`) across frozen `parsec.sdr` check/emit and single-threaded
     scaled `bench_gc` scenarios 1–4.

Persists `ci-history.json` atomically after each measured commit so partial
progress is never lost if an individual historical commit fails to build.
"""

import argparse
import datetime
import hashlib
import json
import os
import platform
import re
import shutil
import statistics
import subprocess
import sys
import tempfile
import time
from pathlib import Path
from typing import Any, Dict, List, Optional, Tuple

GC_SCENARIOS = [
    (1, "short_lived_alloc", 25000),
    (2, "large_graph_traverse", 15000),
    (3, "large_array_wb", 400),
    (4, "streaming_large_rss", 2000),
    (5, "multicore_par", 12000),
]

# Fixed simulated cache topology for deterministic, CPU-independent measurements.
CACHEGRIND_TOPOLOGY = "I1=32768,8,64 D1=32768,8,64 LL=8388608,16,64"
CACHEGRIND_FLAGS = [
    "--tool=cachegrind",
    "--cache-sim=yes",
    "--I1=32768,8,64",
    "--D1=32768,8,64",
    "--LL=8388608,16,64",
]

# Single-threaded scaled GC workloads for Cachegrind (~20-40x overhead).
# Scenario 5 (`multicore_par`) is excluded because thread scheduling is non-deterministic.
CACHEGRIND_GC_SCENARIOS = [
    (1, "short_lived_alloc", 4000),
    (2, "large_graph_traverse", 2000),
    (3, "large_array_wb", 80),
    (4, "streaming_large_rss", 400),
]


def log(msg: str) -> None:
    ts = datetime.datetime.now(datetime.timezone.utc).strftime("%H:%M:%S")
    print(f"[{ts}] {msg}", flush=True)


def run_cmd(
    cmd: List[str],
    cwd: Optional[str] = None,
    env: Optional[Dict[str, str]] = None,
    timeout: int = 360,
) -> subprocess.CompletedProcess:
    return subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True, timeout=timeout)


def run_timed(
    cmd: List[str],
    cwd: Optional[str] = None,
    env: Optional[Dict[str, str]] = None,
    timeout: int = 240,
) -> Dict[str, Any]:
    is_darwin = sys.platform == "darwin"
    if is_darwin:
        wrapped = ["/usr/bin/time", "-l"] + cmd
    elif os.path.exists("/usr/bin/time"):
        wrapped = ["/usr/bin/time", "-v"] + cmd
    else:
        wrapped = cmd

    t0 = time.perf_counter()
    proc = subprocess.run(wrapped, cwd=cwd, env=env, capture_output=True, text=True, timeout=timeout)
    wall_ms = (time.perf_counter() - t0) * 1000.0
    stderr = proc.stderr or ""
    rss_mib = None
    foot_mib = None

    if is_darwin:
        m_rss = re.search(r"(\d+)\s+maximum resident set size", stderr)
        if m_rss:
            rss_mib = round(int(m_rss.group(1)) / (1024.0 * 1024.0), 2)
        m_foot = re.search(r"(\d+)\s+peak memory footprint", stderr)
        if m_foot:
            foot_mib = round(int(m_foot.group(1)) / (1024.0 * 1024.0), 2)
    else:
        m_rss = re.search(r"Maximum resident set size \(kbytes\):\s*(\d+)", stderr)
        if m_rss:
            rss_mib = round(int(m_rss.group(1)) / 1024.0, 2)

    return {
        "ok": proc.returncode == 0,
        "returncode": proc.returncode,
        "wall_ms": round(wall_ms, 1),
        "peak_rss_mib": rss_mib,
        "peak_footprint_mib": foot_mib,
        "stdout": proc.stdout,
        "stderr": stderr,
    }


def _count_file_lines(path: str) -> int:
    with open(path, "rb") as f:
        return sum(1 for _ in f)


def classify_loc_path(rel_path: str) -> Optional[str]:
    """Map a repo-relative POSIX path to its LOC category, or None if excluded."""
    if rel_path.startswith("src/") and rel_path.endswith((".sdr", ".gsa", ".gs")):
        return "src_loc"
    if rel_path.startswith("runtime/src/") and rel_path.endswith(".sdr"):
        return "runtime_loc"
    if rel_path.startswith("runtime/") and "/" not in rel_path[len("runtime/"):] and rel_path.endswith(".c"):
        return "runtime_loc"
    if rel_path.startswith("runtime/include/") and rel_path.endswith(".h"):
        return "runtime_loc"
    if rel_path.startswith("stdlib/") and rel_path.endswith(".sdr"):
        return "stdlib_loc"
    if rel_path.startswith("tests/") and "/__pycache__/" not in rel_path and rel_path.endswith(
        (".sdr", ".sh", ".py", ".c", ".h", ".js", ".mjs", ".ts")
    ):
        return "test_loc"
    if rel_path.startswith("formal/") and rel_path.endswith(".lean"):
        return "formal_loc"
    return None


def count_codebase_loc(sidra_dir: Path) -> Dict[str, int]:
    totals = {
        "src_loc": 0,
        "runtime_loc": 0,
        "stdlib_loc": 0,
        "test_loc": 0,
        "formal_loc": 0,
    }
    for top in ("src", "runtime", "stdlib", "tests", "formal"):
        root = sidra_dir / top
        if not root.is_dir():
            continue
        for dirpath, _, filenames in os.walk(root):
            for fn in filenames:
                full = os.path.join(dirpath, fn)
                rel = os.path.relpath(full, sidra_dir).replace(os.sep, "/")
                cat = classify_loc_path(rel)
                if cat is None:
                    continue
                if cat == "test_loc" and os.path.getsize(full) > 2 * 1024 * 1024:
                    continue
                totals[cat] += _count_file_lines(full)
    return totals


def count_src_loc(sidra_dir: Path) -> int:
    return count_codebase_loc(sidra_dir)["src_loc"]


def git_meta(repo: Path, ref: str = "HEAD") -> Dict[str, str]:
    r = run_cmd(["git", "-C", str(repo), "show", "-s", "--format=%H%n%h%n%aI%n%s", ref])
    if r.returncode != 0:
        raise RuntimeError(f"git show {ref} failed: {r.stderr.strip()}")
    lines = r.stdout.splitlines()
    return {
        "sha": lines[0].strip(),
        "short_sha": lines[1].strip(),
        "date": lines[2].strip(),
        "subject": lines[3].strip(),
    }


def detect_cpu_model() -> Optional[str]:
    raw: Optional[str] = None
    try:
        if sys.platform == "darwin":
            r = run_cmd(["sysctl", "-n", "machdep.cpu.brand_string"], timeout=10)
            if r.returncode == 0 and r.stdout.strip():
                raw = r.stdout.strip()
        elif sys.platform == "linux":
            cpuinfo = Path("/proc/cpuinfo")
            if cpuinfo.exists():
                for ln in cpuinfo.read_text(encoding="utf-8", errors="replace").splitlines():
                    if ln.startswith(("model name", "Hardware")):
                        parts = ln.split(":", 1)
                        if len(parts) == 2 and parts[1].strip():
                            raw = parts[1].strip()
                            break
        if not raw:
            p = platform.processor().strip()
            if p:
                raw = p
    except Exception:
        return None
    if not raw:
        return None
    cleaned = re.sub(r"\((?:R|TM|r|tm)\)", "", raw)
    cleaned = re.sub(r"\s+", " ", cleaned).strip()
    return cleaned[:48].rstrip()


_CALIB_C_SRC = r"""
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define BUF_LEN (1u << 19) /* 4 MiB uint64 array */

int main(void) {
    uint64_t *buf = (uint64_t *)malloc(BUF_LEN * sizeof(uint64_t));
    if (!buf) return 1;
    uint64_t x = 0x9e3779b97f4a7c15ULL;
    for (uint32_t i = 0; i < BUF_LEN; i++) {
        x ^= x >> 12; x ^= x << 25; x ^= x >> 27;
        buf[i] = x * 0x2545f4914f6cdd1dULL;
    }

    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);

    volatile uint64_t sink = 0;
    uint64_t acc = 0x123456789abcdef0ULL;
    uint32_t idx = 0;
    for (uint32_t round = 0; round < 16000000u; round++) {
        idx = (idx + 4099u + (uint32_t)(acc & 63u)) & (BUF_LEN - 1u);
        uint64_t v = buf[idx];
        acc = (acc * 6364136223846793005ULL + v) ^ (acc >> 17);
        buf[idx] = acc;
    }
    sink = acc;
    (void)sink;

    clock_gettime(CLOCK_MONOTONIC, &t1);
    double ms = (double)(t1.tv_sec - t0.tv_sec) * 1000.0
              + (double)(t1.tv_nsec - t0.tv_nsec) / 1e6;
    printf("%.3f\n", ms);
    free(buf);
    return 0;
}
"""


def measure_runner_calib(repeats: int = 3) -> Optional[float]:
    """Run a deterministic ~0.3s standalone C calibration benchmark (median ms)."""
    try:
        with tempfile.TemporaryDirectory(prefix="sidra_calib_") as td:
            src = Path(td) / "calib.c"
            exe = Path(td) / "calib"
            src.write_text(_CALIB_C_SRC, encoding="utf-8")
            cc = "clang" if shutil.which("clang") else (shutil.which("cc") or "clang")
            r_c = run_cmd([cc, "-O2", str(src), "-o", str(exe)], timeout=30)
            if r_c.returncode != 0:
                log(f"  calib build failed: {(r_c.stderr or r_c.stdout)[-200:]}")
                return None
            samples: List[float] = []
            for _ in range(repeats):
                r = run_cmd([str(exe)], timeout=30)
                if r.returncode != 0:
                    return None
                samples.append(float(r.stdout.strip()))
            return round(statistics.median(samples), 1) if samples else None
    except Exception as ex:
        log(f"  calib error: {ex}")
        return None


def detect_runner() -> Dict[str, Any]:
    clang_ver = ""
    try:
        r = run_cmd(["clang", "--version"])
        if r.returncode == 0:
            clang_ver = r.stdout.splitlines()[0].strip()
    except Exception:
        pass
    cpu_model = detect_cpu_model()
    if sys.platform == "linux":
        os_name = "ubuntu-24.04"
        try:
            for ln in Path("/etc/os-release").read_text().splitlines():
                if ln.startswith("PRETTY_NAME="):
                    os_name = ln.split("=", 1)[1].strip().strip('"')
                    break
        except Exception:
            pass
        cores = os.cpu_count() or 1
        runner = f"GitHub Actions · {os_name} ({platform.machine()}, {cores} vCPU)"
    else:
        runner = f"{platform.system()} {platform.machine()}"
    return {"runner": runner, "clang": clang_ver, "cpu_model": cpu_model}


def stage0_seed_key(sidra_dir: Path, clang_ver: str) -> Optional[str]:
    bootstrap_dir = sidra_dir / "bootstrap"
    lock_file = bootstrap_dir / "stage0.json"
    if lock_file.is_file():
        h = hashlib.sha256()
        h.update(clang_ver.encode("utf-8"))
        h.update(lock_file.name.encode("utf-8"))
        h.update(lock_file.read_bytes())
        return h.hexdigest()[:16]

    seeds = [
        bootstrap_dir / "stage0.ll.xz",
        bootstrap_dir / "stage0_runtime.ll.xz",
        bootstrap_dir / "stage0_sys_fs.ll.xz",
    ]
    if not seeds[0].exists():
        return None
    h = hashlib.sha256()
    h.update(clang_ver.encode("utf-8"))
    for s in seeds:
        h.update(s.name.encode("utf-8"))
        if s.exists():
            h.update(s.read_bytes())
        else:
            h.update(b"<missing>")
    return h.hexdigest()[:16]


def should_stop_for_time_budget(
    elapsed_s: float,
    budget_minutes: float,
    processed_count: int,
) -> bool:
    """Stop starting new commits once the time budget is spent (after >=1 commit)."""
    if budget_minutes <= 0 or processed_count <= 0:
        return False
    return elapsed_s >= budget_minutes * 60.0


def restore_stage0_cache(sidra_dir: Path, cache_dir: Optional[Path], key: Optional[str]) -> bool:
    if not cache_dir or not key:
        return False
    slot = cache_dir / key
    if not (slot / "stage0.o").exists():
        return False
    build_dir = sidra_dir / "build"
    build_dir.mkdir(parents=True, exist_ok=True)
    # Materialize placeholder .ll files older than restored .o so Make sees .o as fresh
    seed_pairs = [
        ("bootstrap/stage0.ll.xz", "stage0.ll", "stage0.o"),
        ("bootstrap/stage0_runtime.ll.xz", "stage0_runtime.ll", "stage0_runtime.o"),
        ("bootstrap/stage0_sys_fs.ll.xz", "stage0_sys_fs.ll", "stage0_sys_fs.o"),
    ]
    now = time.time()
    restored = 0
    for seed_rel, ll_name, obj_name in seed_pairs:
        if (sidra_dir / seed_rel).exists() and (slot / obj_name).exists():
            ll_dst = build_dir / ll_name
            ll_dst.write_bytes(b"")
            os.utime(ll_dst, (now - 10, now - 10))
            obj_dst = build_dir / obj_name
            shutil.copy2(slot / obj_name, obj_dst)
            os.utime(obj_dst, (now + 5, now + 5))
            restored += 1
    if restored > 0:
        log(f"  Restored {restored} cached stage0 object(s) (key={key})")
        return True
    return False


def save_stage0_cache(sidra_dir: Path, cache_dir: Optional[Path], key: Optional[str]) -> None:
    if not cache_dir or not key:
        return
    build_dir = sidra_dir / "build"
    if not (build_dir / "stage0.o").exists():
        return
    slot = cache_dir / key
    slot.mkdir(parents=True, exist_ok=True)
    for obj_name in ("stage0.o", "stage0_runtime.o", "stage0_sys_fs.o"):
        src = build_dir / obj_name
        if src.exists() and not (slot / obj_name).exists():
            shutil.copy2(src, slot / obj_name)


def resolve_pending_commits(
    sidra_dir: Path,
    data: Dict[str, Any],
    target_sha: Optional[str],
    max_commits: int,
    force: bool,
) -> List[str]:
    entries = data.get("entries", [])
    existing_shas = {e["sha"] for e in entries}

    if target_sha:
        full = git_meta(sidra_dir, target_sha)["sha"]
        if full in existing_shas and not force:
            return []
        return [full]

    head_sha = git_meta(sidra_dir, "HEAD")["sha"]
    last_sha = entries[-1]["sha"] if entries else None

    candidates: List[str] = []
    if last_sha:
        chk = run_cmd(["git", "-C", str(sidra_dir), "cat-file", "-e", f"{last_sha}^{{commit}}"])
        if chk.returncode == 0:
            rev = run_cmd(
                ["git", "-C", str(sidra_dir), "rev-list", "--first-parent", "--reverse", f"{last_sha}..HEAD"]
            )
            if rev.returncode == 0:
                candidates = [ln.strip() for ln in rev.stdout.splitlines() if ln.strip()]
        else:
            log(f"Last recorded SHA {last_sha[:7]} not found in git history; falling back to HEAD {head_sha[:7]}.")
            candidates = [head_sha]
    else:
        candidates = [head_sha]

    if not force:
        candidates = [s for s in candidates if s not in existing_shas]
    elif not candidates:
        candidates = [head_sha]

    if max_commits > 0 and len(candidates) > max_commits:
        log(f"Found {len(candidates)} pending commits; capping this run to oldest {max_commits} commits.")
        candidates = candidates[:max_commits]
    return candidates


def detect_valgrind_version() -> Optional[str]:
    if not shutil.which("valgrind"):
        return None
    try:
        r = run_cmd(["valgrind", "--version"], timeout=10)
        if r.returncode == 0 and r.stdout.strip():
            return r.stdout.splitlines()[0].strip()
    except Exception:
        return None
    return None


def parse_cachegrind_summary(text: str) -> Optional[Dict[str, int]]:
    """Parse Valgrind Cachegrind `events:` and `summary:` lines into a normalized dict.

    Maps event names dynamically (never hardcodes column indices) so output from
    different Valgrind versions parses consistently.
    """
    events: Optional[List[str]] = None
    summary_vals: Optional[List[str]] = None
    for raw_line in text.splitlines():
        line = raw_line.strip()
        if line.startswith("events:"):
            events = line[len("events:"):].split()
        elif line.startswith("summary:"):
            summary_vals = line[len("summary:"):].split()

    if not events or not summary_vals or len(events) != len(summary_vals):
        return None

    parsed: Dict[str, int] = {}
    for ev, raw_val in zip(events, summary_vals):
        try:
            val = int(raw_val)
        except ValueError:
            return None
        if val < 0:
            return None
        parsed[ev] = val

    required = ("Ir", "D1mr", "ILmr", "DLmr")
    if any(k not in parsed for k in required):
        return None

    return {
        "ir": parsed["Ir"],
        "dr": parsed.get("Dr", 0),
        "dw": parsed.get("Dw", 0),
        "i1mr": parsed.get("I1mr", 0),
        "d1mr": parsed["D1mr"],
        "d1mw": parsed.get("D1mw", 0),
        "ilmr": parsed["ILmr"],
        "dlmr": parsed["DLmr"],
        "dlmw": parsed.get("DLmw", 0),
        "llmr": parsed["ILmr"] + parsed["DLmr"],
    }


def format_failure_excerpt(stdout: str, stderr: str, limit: int = 400) -> str:
    """Extract the actionable diagnostic excerpt, stripping `/usr/bin/time` and Valgrind noise."""
    noise_prefixes = (
        "==",
        "--",
        "Command being timed:",
        "User time (seconds):",
        "System time (seconds):",
        "Percent of CPU this job got:",
        "Elapsed (wall clock) time",
        "Average shared text size",
        "Average unshared data size",
        "Average stack size",
        "Average total size",
        "Maximum resident set size",
        "Average resident set size",
        "Major (requiring I/O) page faults:",
        "Minor (reclaiming a frame) page faults:",
        "Voluntary context switches:",
        "Involuntary context switches:",
        "Swaps:",
        "File system inputs:",
        "File system outputs:",
        "Socket messages sent:",
        "Socket messages received:",
        "Signals delivered:",
        "Page size (bytes):",
        "Exit status:",
    )
    cleaned_lines = [
        raw.strip()
        for raw in (stderr or "").splitlines()
        if raw.strip() and not raw.strip().startswith(noise_prefixes)
    ]
    text = "\n".join(cleaned_lines).strip()
    if not text:
        text = (stdout or "").strip()
    if not text:
        text = (stderr or "").strip()
    return text[:limit]


def run_cachegrind(
    cmd: List[str],
    cwd: Optional[str] = None,
    env: Optional[Dict[str, str]] = None,
    timeout: int = 180,
    label: str = "",
) -> Optional[Dict[str, int]]:
    """Run `cmd` under Valgrind Cachegrind with fixed cache topology and `SIDRA_JOBS=1`."""
    if not shutil.which("valgrind"):
        return None
    cg_env = (env or os.environ).copy()
    cg_env["SIDRA_JOBS"] = "1"
    with tempfile.TemporaryDirectory(prefix="sidra_cg_") as td:
        out_file = Path(td) / "cachegrind.out"
        full_cmd = ["valgrind", *CACHEGRIND_FLAGS, f"--cachegrind-out-file={out_file}", *cmd]
        t0 = time.perf_counter()
        try:
            proc = subprocess.run(full_cmd, cwd=cwd, env=cg_env, capture_output=True, text=True, timeout=timeout)
        except subprocess.TimeoutExpired:
            log(f"  cachegrind[{label}] timed out after {timeout}s")
            return None
        elapsed_s = time.perf_counter() - t0
        if proc.returncode != 0:
            excerpt = format_failure_excerpt(proc.stdout or "", proc.stderr or "")
            log(f"  cachegrind[{label}] failed (rc={proc.returncode}, {elapsed_s:.1f}s): {excerpt}")
            return None
        if not out_file.exists():
            log(f"  cachegrind[{label}] did not produce {out_file}")
            return None
        summary = parse_cachegrind_summary(out_file.read_text(encoding="utf-8", errors="replace"))
        if summary is None:
            log(f"  cachegrind[{label}] produced unparseable summary ({elapsed_s:.1f}s)")
            return None
        log(
            f"  cachegrind[{label}] {elapsed_s:.1f}s: "
            f"Ir={summary['ir']:,} D1mr={summary['d1mr']:,} LLmr={summary['llmr']:,}"
        )
        return summary


def measure_cachegrind(
    sidra_bin: Path,
    rt_lib: Path,
    sidra_dir: Path,
    parsec_dir: Optional[Path],
    bench_gc_bin: Optional[Path] = None,
    timeout: int = 180,
) -> Optional[Dict[str, Any]]:
    """Collect deterministic Cachegrind metrics for compiler & runtime representative workloads."""
    vg_ver = detect_valgrind_version()
    if vg_ver is None:
        log("  valgrind not found; skipping Cachegrind metrics.")
        return None

    env = os.environ.copy()
    env["SIDRA_RUNTIME"] = str(rt_lib)
    env["SIDRA_JOBS"] = "1"
    if sys.platform == "darwin":
        env["MACOSX_DEPLOYMENT_TARGET"] = "14.0"

    t_all = time.perf_counter()
    result: Dict[str, Any] = {
        "topology": CACHEGRIND_TOPOLOGY,
        "valgrind": vg_ver,
    }
    collected = 0

    if parsec_dir and parsec_dir.is_dir():
        chk = run_cachegrind(
            [str(sidra_bin), "check", "--no-cache"],
            cwd=str(parsec_dir),
            env=env,
            timeout=timeout,
            label="parsec_check",
        )
        if chk is not None:
            result["parsec_check"] = chk
            collected += 1

        core_sdr = parsec_dir / "src" / "core.sdr"
        if core_sdr.exists():
            with tempfile.TemporaryDirectory(prefix="sidra_cg_ll_") as td:
                ll_out = Path(td) / "core.ll"
                em = run_cachegrind(
                    [str(sidra_bin), "--no-cache", "-e", "-o", str(ll_out), "src/core.sdr"],
                    cwd=str(parsec_dir),
                    env=env,
                    timeout=timeout,
                    label="parsec_emit",
                )
                if em is not None:
                    result["parsec_emit"] = em
                    collected += 1

    gc_bin = bench_gc_bin if bench_gc_bin is not None else (sidra_dir / "build" / "ci_bench_gc_bin")
    if gc_bin.exists():
        rt_entries: List[Dict[str, int]] = []
        for sid, name, count in CACHEGRIND_GC_SCENARIOS:
            sc = run_cachegrind(
                [str(gc_bin), str(sid), str(count)],
                cwd=str(sidra_dir),
                env=env,
                timeout=timeout,
                label=f"gc_{name}",
            )
            if sc is not None:
                result[name] = sc
                rt_entries.append(sc)
                collected += 1
        # Only publish aggregate runtime totals when every scenario succeeded
        # so partial failures never masquerade as a speedup.
        if len(rt_entries) == len(CACHEGRIND_GC_SCENARIOS):
            result["runtime_ir_total"] = sum(x["ir"] for x in rt_entries)
            result["runtime_d1mr_total"] = sum(x["d1mr"] for x in rt_entries)
            result["runtime_llmr_total"] = sum(x["llmr"] for x in rt_entries)

    if collected == 0:
        return None
    result["elapsed_s"] = round(time.perf_counter() - t_all, 1)
    return result


def measure_gc(sidra_bin: Path, rt_lib: Path, sidra_dir: Path, repeats: int = 3) -> Optional[Dict[str, Any]]:
    workload = sidra_dir / "scripts" / "bench_gc" / "workload.sdr"
    if not workload.exists():
        return None
    out_bin = sidra_dir / "build" / "ci_bench_gc_bin"
    if out_bin.exists():
        out_bin.unlink()
    env = os.environ.copy()
    if sys.platform == "darwin":
        env["MACOSX_DEPLOYMENT_TARGET"] = "14.0"

    r_b = run_cmd(
        [str(sidra_bin), "--no-cache", "-O2", "--runtime", str(rt_lib), "-o", str(out_bin), str(workload)],
        cwd=str(sidra_dir),
        env=env,
        timeout=120,
    )
    if r_b.returncode != 0:
        log(f"  bench_gc build failed: {(r_b.stderr or r_b.stdout)[-300:]}")
        return None

    out: Dict[str, Any] = {}
    for sid, name, count in GC_SCENARIOS:
        walls, rsss = [], []
        for _ in range(repeats):
            r = run_timed([str(out_bin), str(sid), str(count)], cwd=str(sidra_dir), env=env, timeout=90)
            if not r["ok"]:
                log(f"  bench_gc {name} failed: {r['stderr'][-200:]}")
                return None
            walls.append(r["wall_ms"])
            if r["peak_rss_mib"] is not None:
                rsss.append(r["peak_rss_mib"])
        out[f"{name}_ms"] = round(statistics.median(walls), 1)
        if name == "large_graph_traverse" and rsss:
            out["large_graph_rss_mib"] = round(statistics.median(rsss), 2)
        if name == "multicore_par" and rsss:
            out["multicore_rss_mib"] = round(statistics.median(rsss), 2)
    return out


def measure_parsec_check(
    sidra_bin: Path, rt_lib: Path, parsec_dir: Optional[Path], repeats: int = 3
) -> Optional[float]:
    if not parsec_dir or not parsec_dir.is_dir():
        return None
    env = os.environ.copy()
    env["SIDRA_RUNTIME"] = str(rt_lib)
    if sys.platform == "darwin":
        env["MACOSX_DEPLOYMENT_TARGET"] = "14.0"
    walls = []
    for _ in range(repeats):
        r = run_timed([str(sidra_bin), "check", "--no-cache"], cwd=str(parsec_dir), env=env, timeout=90)
        if not r["ok"]:
            excerpt = format_failure_excerpt(r["stdout"] or "", r["stderr"] or "")
            log(f"  parsec check failed (rc={r['returncode']}): {excerpt}")
            return None
        walls.append(r["wall_ms"])
    return round(statistics.median(walls), 1) if walls else None


def extract_parsec_lock_rev(sidra_dir: Path) -> Optional[str]:
    """Return the `parsec` rev pinned in `sidra_dir/sidra.lock`, if present."""
    lock_path = sidra_dir / "sidra.lock"
    if not lock_path.exists():
        return None
    try:
        text = lock_path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return None
    in_parsec = False
    for raw in text.splitlines():
        line = raw.strip()
        if line == "[[pkg]]":
            in_parsec = False
            continue
        m_name = re.match(r'^name\s*=\s*"([^"]+)"', line)
        if m_name:
            in_parsec = m_name.group(1) == "parsec"
            continue
        if in_parsec:
            m_rev = re.match(r'^rev\s*=\s*"([0-9a-fA-F]+)"', line)
            if m_rev:
                return m_rev.group(1)
    return None


def missing_parsec_metrics(entry: Dict[str, Any], expect_cachegrind: bool) -> List[str]:
    """Return names of missing parsec metrics on a recorded entry."""
    missing: List[str] = []
    if entry.get("parsec_check_ms") is None:
        missing.append("parsec_check_ms")
    if expect_cachegrind:
        cg = entry.get("cachegrind") or {}
        if "parsec_check" not in cg:
            missing.append("cachegrind.parsec_check")
        if "parsec_emit" not in cg:
            missing.append("cachegrind.parsec_emit")
    return missing


def save_json_atomic(path: Path, data: Dict[str, Any]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, path)


def build_and_measure_commit(
    sidra_dir: Path,
    sha: str,
    parsec_dir: Optional[Path],
    trigger: str,
    run_url: Optional[str],
    rounds: int,
    stage0_cache_dir: Optional[Path],
    clang_ver: str,
    cpu_model: Optional[str] = None,
    bench_calib_ms: Optional[float] = None,
    skip_build: bool = False,
    skip_cachegrind: bool = False,
) -> Tuple[Optional[Dict[str, Any]], Optional[str]]:
    meta = git_meta(sidra_dir, sha)
    log(f"=== [{meta['short_sha']}] {meta['subject']} ===")

    env = os.environ.copy()
    if sys.platform == "darwin":
        env["MACOSX_DEPLOYMENT_TARGET"] = "14.0"
    if stage0_cache_dir is not None:
        env["SIDRA_STAGE0_CACHE"] = str(stage0_cache_dir / "archives")

    if not skip_build:
        r_co = run_cmd(["git", "-C", str(sidra_dir), "checkout", "--force", sha])
        if r_co.returncode != 0:
            return None, f"git checkout failed: {r_co.stderr.strip()}"
        run_cmd(["git", "-C", str(sidra_dir), "clean", "-fdx"])

        seed_key = stage0_seed_key(sidra_dir, clang_ver)
        restore_stage0_cache(sidra_dir, stage0_cache_dir, seed_key)

        t_bld = time.perf_counter()
        r_mk = run_cmd(["make", "CC=clang", "stage2"], cwd=str(sidra_dir), env=env, timeout=600)
        bld_s = time.perf_counter() - t_bld
        if r_mk.returncode != 0:
            err_tail = (r_mk.stderr or r_mk.stdout or "")[-400:].strip()
            return None, f"make stage2 failed ({bld_s:.1f}s): {err_tail}"
        log(f"  Built stage2 in {bld_s:.1f}s")
        save_stage0_cache(sidra_dir, stage0_cache_dir, seed_key)

    sidra_bin = sidra_dir / "build" / "sidra2"
    rt_lib = sidra_dir / "build" / "libsidra_runtime.a"
    if not sidra_bin.exists():
        return None, f"{sidra_bin} not found"

    out_ll = sidra_dir / "build" / "perf_stage3.ll"
    runs = []
    for i in range(rounds):
        if out_ll.exists():
            out_ll.unlink()
        r = run_timed(
            [str(sidra_bin), "build", "--no-cache", "-e", "-o", str(out_ll)],
            cwd=str(sidra_dir),
            env=env,
            timeout=240,
        )
        if not r["ok"]:
            err_tail = (r["stderr"] or r["stdout"] or "")[-300:].strip()
            return None, f"self-compile failed on round {i+1}: {err_tail}"
        runs.append(r)
        log(f"  round {i+1}/{rounds}: {r['wall_ms']/1000:.2f}s | RSS {r['peak_rss_mib']} MiB")

    wall_s = round(statistics.median([r["wall_ms"] for r in runs]) / 1000.0, 2)
    rss_vals = [r["peak_rss_mib"] for r in runs if r["peak_rss_mib"] is not None]
    foot_vals = [r["peak_footprint_mib"] for r in runs if r["peak_footprint_mib"] is not None]
    loc_counts = count_codebase_loc(sidra_dir)
    src_loc = loc_counts["src_loc"]
    loc_per_sec = round(src_loc / wall_s, 1) if wall_s > 0 else 0.0

    bin_mib = round(sidra_bin.stat().st_size / (1024.0 * 1024.0), 2)
    ir_mib = round(out_ll.stat().st_size / (1024.0 * 1024.0), 2) if out_ll.exists() else None
    rt_kib = round(rt_lib.stat().st_size / 1024.0, 1) if rt_lib.exists() else None

    gc_obj = measure_gc(sidra_bin, rt_lib, sidra_dir, repeats=3)
    parsec_ms = measure_parsec_check(sidra_bin, rt_lib, parsec_dir, repeats=3) if parsec_dir else None
    cg_obj = None
    if not skip_cachegrind:
        bench_gc_bin = sidra_dir / "build" / "ci_bench_gc_bin"
        cg_obj = measure_cachegrind(
            sidra_bin,
            rt_lib,
            sidra_dir,
            parsec_dir,
            bench_gc_bin=bench_gc_bin if bench_gc_bin.exists() else None,
        )

    entry = {
        "sha": meta["sha"],
        "short_sha": meta["short_sha"],
        "repo": "sidra-lang/sidra.sdr",
        "date": meta["date"],
        "subject": meta["subject"],
        "tag": None,
        "label": meta["short_sha"],
        "milestone": meta["subject"],
        "era": "ci",
        "trigger": trigger,
        "run_url": run_url,
        "cpu_model": cpu_model,
        "bench_calib_ms": bench_calib_ms,
        "src_loc": src_loc,
        "runtime_loc": loc_counts["runtime_loc"],
        "stdlib_loc": loc_counts["stdlib_loc"],
        "test_loc": loc_counts["test_loc"],
        "formal_loc": loc_counts["formal_loc"],
        "wall_s": wall_s,
        "loc_per_sec": loc_per_sec,
        "peak_rss_mib": round(statistics.median(rss_vals), 2) if rss_vals else None,
        "peak_footprint_mib": round(statistics.median(foot_vals), 2) if foot_vals else None,
        "binary_mib": bin_mib,
        "ir_mib": ir_mib,
        "runtime_kib": rt_kib,
        "gc": gc_obj,
        "parsec_check_ms": parsec_ms,
        "markdown_check_ms": None,
        "cachegrind": cg_obj,
    }
    cg_note = (
        f" | cg_check_Ir={cg_obj['parsec_check']['ir']:,}"
        if cg_obj and "parsec_check" in cg_obj
        else ""
    )
    log(
        f"  OK {meta['short_sha']}: {src_loc:,} LOC in {wall_s}s ({loc_per_sec:,.0f} LOC/s) | "
        f"RSS {entry['peak_rss_mib']} MiB | bin {bin_mib}M / IR {ir_mib}M / RT {rt_kib}K | "
        f"GC short={gc_obj.get('short_lived_alloc_ms') if gc_obj else None}ms | parsec={parsec_ms}ms | "
        f"cpu={cpu_model or '-'} calib={bench_calib_ms}ms{cg_note}"
    )
    if parsec_dir and parsec_dir.is_dir():
        expect_cg = not skip_cachegrind and detect_valgrind_version() is not None
        missing = missing_parsec_metrics(entry, expect_cachegrind=expect_cg)
        if missing:
            hint_rev = extract_parsec_lock_rev(sidra_dir)
            hint = f" (sidra.lock pins parsec rev={hint_rev[:12]})" if hint_rev else ""
            msg = f"parsec metrics missing for {meta['short_sha']}: {', '.join(missing)}{hint}"
            log(f"  WARNING: {msg}")
            if os.environ.get("GITHUB_ACTIONS") == "true":
                print(f"::warning::{msg}", flush=True)
    return entry, None


def main() -> None:
    ap = argparse.ArgumentParser(description="Record Sidra CI performance across all unmeasured main commits")
    ap.add_argument("--sidra-dir", required=True, help="Path to sidra.sdr git clone (full main history)")
    ap.add_argument("--parsec-dir", default=None, help="Path to frozen parsec.sdr checkout")
    ap.add_argument("--output", required=True, help="Path to ci-history.json")
    ap.add_argument("--trigger", default="manual", help="Trigger label (schedule, workflow_dispatch, repository_dispatch)")
    ap.add_argument("--run-url", default=None, help="GitHub Actions run URL")
    ap.add_argument("--rounds", type=int, default=3)
    ap.add_argument("--max-commits", type=int, default=32, help="Maximum commits to measure in one run (0 = unlimited)")
    ap.add_argument(
        "--time-budget-minutes",
        type=float,
        default=0.0,
        help="Stop gracefully before starting a new commit once elapsed time reaches this budget (0 = unlimited)",
    )
    ap.add_argument("--target-sha", default=None, help="Optional specific commit SHA to measure")
    ap.add_argument("--stage0-cache-dir", default=None, help="Directory to cache stage0*.o keyed by bootstrap seed hash")
    ap.add_argument("--skip-build", action="store_true", help="Measure already-built checkout at HEAD without checkout/make")
    ap.add_argument("--skip-cachegrind", action="store_true", help="Skip Valgrind Cachegrind deterministic collection")
    ap.add_argument("--check-only", action="store_true", help="Exit 0 if >=1 commit needs measurement, exit 2 if up-to-date")
    ap.add_argument("--force", action="store_true", help="Re-measure even if SHA already exists")
    args = ap.parse_args()

    sidra_dir = Path(args.sidra_dir).resolve()
    out_path = Path(args.output).resolve()
    parsec_dir = Path(args.parsec_dir).resolve() if args.parsec_dir else None
    stage0_cache_dir = Path(args.stage0_cache_dir).resolve() if args.stage0_cache_dir else None

    if out_path.exists():
        data = json.loads(out_path.read_text(encoding="utf-8"))
    else:
        data = {
            "schema_version": 2,
            "track": "ci",
            "title": "CI Continuous Tracking (ubuntu-24.04)",
            "runner": "",
            "clang": "",
            "llvm": "LLVM",
            "updated_at": "",
            "origin_note": "Automated tracking via .github/workflows/perf-track.yml against sidra-lang/sidra.sdr main.",
            "entries": [],
        }

    target_sha = args.target_sha.strip() if args.target_sha and args.target_sha.strip() else None
    pending = resolve_pending_commits(sidra_dir, data, target_sha, args.max_commits, args.force)

    if args.check_only:
        if not pending:
            log(f"Up-to-date: no unmeasured commits on main for {out_path}.")
            sys.exit(2)
        short_list = ", ".join(s[:7] for s in pending)
        log(f"Pending {len(pending)} commit(s) to measure: {short_list}")
        sys.exit(0)

    if not pending:
        log("Nothing to measure.")
        return

    run_start = time.monotonic()
    r_info = detect_runner()
    bench_calib_ms = measure_runner_calib(repeats=3)
    log(f"Runner CPU: {r_info.get('cpu_model') or 'unknown'} | calib={bench_calib_ms}ms")
    succeeded: List[str] = []
    failed: List[Tuple[str, str]] = []
    deferred = 0

    for idx, sha in enumerate(pending, start=1):
        elapsed_s = time.monotonic() - run_start
        if should_stop_for_time_budget(elapsed_s, args.time_budget_minutes, len(succeeded) + len(failed)):
            deferred = len(pending) - (idx - 1)
            log(
                f"Time budget reached ({elapsed_s / 60.0:.1f}m >= {args.time_budget_minutes:.1f}m) "
                f"after {len(succeeded)} succeeded / {len(failed)} failed; "
                f"stopping gracefully with {deferred} commit(s) deferred to next run."
            )
            break
        log(f"--- Commit {idx}/{len(pending)}: {sha[:7]} ---")
        entry, err = build_and_measure_commit(
            sidra_dir=sidra_dir,
            sha=sha,
            parsec_dir=parsec_dir,
            trigger=args.trigger,
            run_url=args.run_url,
            rounds=args.rounds,
            stage0_cache_dir=stage0_cache_dir,
            clang_ver=r_info["clang"],
            cpu_model=r_info.get("cpu_model"),
            bench_calib_ms=bench_calib_ms,
            skip_build=args.skip_build and len(pending) == 1,
            skip_cachegrind=args.skip_cachegrind,
        )
        if entry is None:
            log(f"  SKIPPED {sha[:7]}: {err}")
            failed.append((sha[:7], err or "unknown error"))
            continue

        entries = data.get("entries", [])
        replaced = False
        for i, e in enumerate(entries):
            if e["sha"] == entry["sha"]:
                entries[i] = entry
                replaced = True
                break
        if not replaced:
            entries.append(entry)

        data["entries"] = entries
        data["runner"] = r_info["runner"]
        data["clang"] = r_info["clang"]
        data["updated_at"] = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        save_json_atomic(out_path, data)
        succeeded.append(entry["short_sha"])

    deferred_note = f", {deferred} deferred" if deferred else ""
    log(f"Summary: {len(succeeded)} succeeded ({', '.join(succeeded)}), {len(failed)} failed{deferred_note}.")
    for ssha, reason in failed:
        log(f"  FAILED {ssha}: {reason}")

    if not succeeded and failed:
        sys.exit(1)


if __name__ == "__main__":
    main()
