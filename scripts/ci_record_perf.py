#!/usr/bin/env python3
"""
Continuous Performance Recorder for Sidra CI (ubuntu-24.04) & Local Appends.

Measures against a built sidra.sdr checkout (`make stage2`):
  1. Cold self-compile (`build/sidra2 build --no-cache -e -o build/perf_stage3.ll`)
     - wall_s, loc_per_sec, peak_rss_mib (via GNU `/usr/bin/time -v` on Linux or `-l` on macOS)
     - binary_mib (`build/sidra2`), ir_mib (`build/perf_stage3.ll`), runtime_kib (`build/libsidra_runtime.a`)
  2. GC / runtime benchmarks (`scripts/bench_gc/workload.sdr`, 5 scenarios)
  3. Frozen library workload (`parsec.sdr` cold `sidra check --no-cache`)

Appends/updates an entry in `public/perf/data/ci-history.json` (or `--output`).
"""

import argparse
import datetime
import json
import os
import platform
import re
import statistics
import subprocess
import sys
import time
from pathlib import Path
from typing import Any, Dict, List, Optional

GC_SCENARIOS = [
    (1, "short_lived_alloc", 25000),
    (2, "large_graph_traverse", 15000),
    (3, "large_array_wb", 400),
    (4, "streaming_large_rss", 2000),
    (5, "multicore_par", 12000),
]


def run_cmd(cmd: List[str], cwd: Optional[str] = None, env: Optional[Dict[str, str]] = None, timeout: int = 300) -> subprocess.CompletedProcess:
    return subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True, timeout=timeout)


def run_timed(cmd: List[str], cwd: Optional[str] = None, env: Optional[Dict[str, str]] = None, timeout: int = 240) -> Dict[str, Any]:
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
        # GNU time -v reports Maximum resident set size (kbytes)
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


def count_src_loc(sidra_dir: Path) -> int:
    total = 0
    src_dir = sidra_dir / "src"
    for dirpath, _, filenames in os.walk(src_dir):
        for fn in filenames:
            if fn.endswith((".sdr", ".gsa", ".gs")):
                with open(os.path.join(dirpath, fn), "rb") as f:
                    total += sum(1 for _ in f)
    return total


def git_meta(repo: Path) -> Dict[str, str]:
    r = run_cmd(["git", "-C", str(repo), "show", "-s", "--format=%H%n%h%n%aI%n%s", "HEAD"])
    lines = r.stdout.splitlines()
    return {
        "sha": lines[0].strip(),
        "short_sha": lines[1].strip(),
        "date": lines[2].strip(),
        "subject": lines[3].strip(),
    }


def detect_runner() -> Dict[str, str]:
    clang_ver = ""
    try:
        r = run_cmd(["clang", "--version"])
        if r.returncode == 0:
            clang_ver = r.stdout.splitlines()[0].strip()
    except Exception:
        pass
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
    return {"runner": runner, "clang": clang_ver}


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
        print(f"bench_gc build failed: {(r_b.stderr or r_b.stdout)[-300:]}", file=sys.stderr)
        return None

    out: Dict[str, Any] = {}
    for sid, name, count in GC_SCENARIOS:
        walls, rsss = [], []
        for _ in range(repeats):
            r = run_timed([str(out_bin), str(sid), str(count)], cwd=str(sidra_dir), env=env, timeout=90)
            if not r["ok"]:
                print(f"bench_gc {name} failed: {r['stderr'][-200:]}", file=sys.stderr)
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


def measure_parsec_check(sidra_bin: Path, rt_lib: Path, parsec_dir: Optional[Path], repeats: int = 3) -> Optional[float]:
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
            print(f"parsec check failed: {(r['stderr'] or r['stdout'])[-200:]}", file=sys.stderr)
            return None
        walls.append(r["wall_ms"])
    return round(statistics.median(walls), 1) if walls else None


def main() -> None:
    ap = argparse.ArgumentParser(description="Record Sidra compiler & runtime performance into ci-history.json")
    ap.add_argument("--sidra-dir", required=True, help="Path to built sidra.sdr checkout")
    ap.add_argument("--parsec-dir", default=None, help="Path to frozen parsec.sdr checkout")
    ap.add_argument("--output", required=True, help="Path to ci-history.json")
    ap.add_argument("--trigger", default="manual", help="Trigger label (schedule, workflow_dispatch, repository_dispatch)")
    ap.add_argument("--run-url", default=None, help="GitHub Actions run URL")
    ap.add_argument("--rounds", type=int, default=3)
    ap.add_argument("--check-only", action="store_true", help="Exit 0 if HEAD needs measurement, exit 2 if already present")
    ap.add_argument("--force", action="store_true", help="Re-measure even if HEAD SHA already exists")
    args = ap.parse_args()

    sidra_dir = Path(args.sidra_dir).resolve()
    out_path = Path(args.output).resolve()
    meta = git_meta(sidra_dir)

    if out_path.exists():
        data = json.loads(out_path.read_text(encoding="utf-8"))
    else:
        data = {
            "schema_version": 2,
            "track": "ci",
            "title": "CI 持续追踪 (ubuntu-24.04)",
            "runner": "",
            "clang": "",
            "updated_at": "",
            "origin_note": "Automated tracking via .github/workflows/perf-track.yml against sidra-lang/sidra.sdr main.",
            "entries": [],
        }

    existing_shas = {e["sha"] for e in data.get("entries", [])}
    if args.check_only:
        if meta["sha"] in existing_shas and not args.force:
            print(f"Commit {meta['short_sha']} already recorded in {out_path}.")
            sys.exit(2)
        print(f"Commit {meta['short_sha']} needs measurement.")
        sys.exit(0)

    sidra_bin = sidra_dir / "build" / "sidra2"
    rt_lib = sidra_dir / "build" / "libsidra_runtime.a"
    if not sidra_bin.exists():
        print(f"ERROR: {sidra_bin} not found. Run `make stage2` first.", file=sys.stderr)
        sys.exit(1)

    env = os.environ.copy()
    if sys.platform == "darwin":
        env["MACOSX_DEPLOYMENT_TARGET"] = "14.0"

    out_ll = sidra_dir / "build" / "perf_stage3.ll"
    runs = []
    for i in range(args.rounds):
        if out_ll.exists():
            out_ll.unlink()
        r = run_timed(
            [str(sidra_bin), "build", "--no-cache", "-e", "-o", str(out_ll)],
            cwd=str(sidra_dir),
            env=env,
            timeout=240,
        )
        if not r["ok"]:
            print(f"Self-compile failed on round {i+1}: {(r['stderr'] or r['stdout'])[-400:]}", file=sys.stderr)
            sys.exit(1)
        runs.append(r)
        print(f"  round {i+1}/{args.rounds}: {r['wall_ms']/1000:.2f}s | RSS {r['peak_rss_mib']} MiB", flush=True)

    wall_s = round(statistics.median([r["wall_ms"] for r in runs]) / 1000.0, 2)
    rss_vals = [r["peak_rss_mib"] for r in runs if r["peak_rss_mib"] is not None]
    foot_vals = [r["peak_footprint_mib"] for r in runs if r["peak_footprint_mib"] is not None]
    src_loc = count_src_loc(sidra_dir)
    loc_per_sec = round(src_loc / wall_s, 1) if wall_s > 0 else 0.0

    bin_mib = round(sidra_bin.stat().st_size / (1024.0 * 1024.0), 2)
    ir_mib = round(out_ll.stat().st_size / (1024.0 * 1024.0), 2) if out_ll.exists() else None
    rt_kib = round(rt_lib.stat().st_size / 1024.0, 1) if rt_lib.exists() else None

    print("Measuring bench_gc...", flush=True)
    gc_obj = measure_gc(sidra_bin, rt_lib, sidra_dir, repeats=3)
    print(f"  GC: {gc_obj}", flush=True)

    parsec_ms = None
    if args.parsec_dir:
        print("Measuring frozen parsec.sdr cold check...", flush=True)
        parsec_ms = measure_parsec_check(sidra_bin, rt_lib, Path(args.parsec_dir), repeats=3)
        print(f"  parsec check: {parsec_ms} ms", flush=True)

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
        "trigger": args.trigger,
        "run_url": args.run_url,
        "src_loc": src_loc,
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
    }

    entries = data.get("entries", [])
    replaced = False
    for idx, e in enumerate(entries):
        if e["sha"] == entry["sha"]:
            entries[idx] = entry
            replaced = True
            break
    if not replaced:
        entries.append(entry)

    r_info = detect_runner()
    data["entries"] = entries
    data["runner"] = r_info["runner"]
    data["clang"] = r_info["clang"]
    data["updated_at"] = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")

    out_path.parent.mkdir(parents=True, exist_ok=True)
    tmp = out_path.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, out_path)
    print(f"Recorded {meta['short_sha']}: {src_loc:,} LOC in {wall_s}s ({loc_per_sec:,.0f} LOC/s), RSS {entry['peak_rss_mib']} MiB -> {out_path}")


if __name__ == "__main__":
    main()
