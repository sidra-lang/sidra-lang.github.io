#!/usr/bin/env python3
"""
Sidra Performance Data Collector & Historical Backfill Script.

Measures authentic, uninterpolated performance data across:
  - Era 0: sidra-lang/Geisha (Haskell + LLVM 7, metadata-only archival record)
  - Era 1: sidra-lang/miko (Rust + LLVM 20 compiling bbc1f4d baseline)
  - Era 2–6: sidra-lang/sidra.sdr self-hosting compiler milestones (2026-11-25 .. HEAD)
  - GC & Runtime evolution (scripts/bench_gc across v0.6.0 .. HEAD)
  - Ecosystem libraries, large Sidra apps & std.bench microbenchmarks

Never edits ~/code/sidra.sdr in place; always operates in an isolated git worktree.
Supports `--append-head` for one-command incremental updates on future commits.
"""

import argparse
import datetime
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


ERAS = [
    {
        "id": "era0-geisha-hs",
        "short": "Geisha (HS)",
        "label": "Geisha — Haskell Prototype",
        "repo": "sidra-lang/Geisha",
        "span": "2017-03 – 2018-10",
        "commits": 22,
        "lang": "Haskell · LLVM 7",
        "measurable": False,
        "note": "Original Haskell prototype (stack lts-12.14, llvm-hs 7.0.1); archived on legacy toolchain and retained as timeline origin.",
    },
    {
        "id": "era1-miko-rs",
        "short": "miko (Rust)",
        "label": "miko — Rust Bootstrap Compiler",
        "repo": "sidra-lang/miko",
        "span": "2017-09 – 2026-11",
        "commits": 46,
        "lang": "Rust · LLVM 20",
        "measurable": True,
        "note": "Rust + llvm-sys 201 bootstrap compiler that produced the first self-hosting Geisha binary (bbc1f4d).",
    },
    {
        "id": "era2-geisha-self",
        "short": "Self-Host (.gsa)",
        "label": "Geisha — Self-Hosting Birth",
        "repo": "sidra-lang/sidra.sdr",
        "span": "2026-11-25 – 2026-12-02",
        "lang": ".gs → .gsa · C Runtime",
        "measurable": True,
        "note": "Fixed-point self-hosting, stage0.ll.xz independence, $Scoped/Send, WasmGC, Z3 verify, 64-bit Int, and 7.6× self-build speedup.",
    },
    {
        "id": "era3-sidra-rename",
        "short": "Sidra (.sdr)",
        "label": "Sidra Rename & Concurrent GC",
        "repo": "sidra-lang/sidra.sdr",
        "span": "2026-12-03 – 2026-12-05",
        "lang": ".sdr · Immix + Tri-Color GC",
        "measurable": True,
        "note": "Renamed to Sidra (.sdr), length-prefixed Strings, tagless niche ADTs, concurrent tri-color Major Mark, sharded __mono CGUs.",
    },
    {
        "id": "era4-perf-p0-p4",
        "short": "Sprint P0–P4",
        "label": "Compiler Speed Sprint P0–P4",
        "repo": "sidra-lang/sidra.sdr",
        "span": "2026-12-06 – 2026-12-07",
        "lang": "Parallel Frontend & Pipelined CGUs",
        "measurable": True,
        "note": "HOF DCE, streaming CGU→clang, parallel wave frontend & Pass 6 infer, direct-SSA IR compaction, .sdri/.sdrbuild caches.",
    },
    {
        "id": "era5-freestanding",
        "short": "Freestanding RT",
        "label": "Pure Sidra Freestanding Runtime",
        "repo": "sidra-lang/sidra.sdr",
        "span": "2026-12-07 – 2026-12-08",
        "lang": "16 --freestanding .sdr Modules",
        "measurable": True,
        "note": "Migrated base, concurrency, GC engine, and sys_fs into pure freestanding Sidra; C layer shrunk to a thin PAL + on-demand OS stubs.",
    },
    {
        "id": "era6-perf-p5-p8",
        "short": "Deep Opt P5–P8.5",
        "label": "Deep Optimization P5–P8.5",
        "repo": "sidra-lang/sidra.sdr",
        "span": "2026-12-08 – 2026-12-09",
        "lang": "Fusion, TRMC, TBAA, fastcc",
        "measurable": True,
        "note": "Maranget decision trees, TRMC, TBAA/fastcc/safepoint pruning, FrozenMap parallel infer, stream fusion, LICM/CSE, CPR unboxing.",
    },
]

# Curated milestones across sidra.sdr history.
# (short_sha, era, tag, callout, milestone_note, run_gc, run_lib_trend)
MILESTONES: List[Tuple[str, str, Optional[str], Optional[str], str, bool, bool]] = [
    ("bbc1f4d", "era2-geisha-self", "stage0-miko-baseline", "Self-host #1", "First self-hosting baseline (bootstrapped by miko)", False, False),
    ("e50f02c", "era2-geisha-self", None, "stage0.ll.xz", "Independent stage0.ll.xz seed — detached from miko", False, False),
    ("10633d6", "era2-geisha-self", None, None, "Transparent small ADT unboxing & 256 KB bump nursery", False, False),
    ("8247c76", "era2-geisha-self", None, None, "$Scoped regions, Send concurrency & leaf safepoint omission", False, False),
    ("0d7bdca", "era2-geisha-self", "v0.2.0", "v0.2.0", "v0.2.0: cached scripts, 1D diagnostics & eval", False, False),
    ("aeaf66d", "era2-geisha-self", None, None, "Inline TLAB nursery helpers & stack-promoted loop cells", False, False),
    ("271600e", "era2-geisha-self", None, None, "Multi-CGU parallel incremental build cache & fast check", False, False),
    ("497a95b", "era2-geisha-self", "v0.3.0", "v0.3.0", "v0.3.0: WasmGC, JS backend, LSP, fmt & bench", False, False),
    ("8663ad5", "era2-geisha-self", "v0.4.0", "v0.4.0", "v0.4.0: Z3 SMT verifier (verify) & --verified-opt", False, False),
    ("f41861c", "era2-geisha-self", None, "parsec parser", "Compiler parser rewritten on external parsec package", False, False),
    ("d8793ae", "era2-geisha-self", None, None, "Scope-allocated non-escaping recursive ADTs", False, False),
    ("31043d6", "era2-geisha-self", None, None, "64-bit Int upgrade across all backends & stdlib", False, False),
    ("a6bde73", "era2-geisha-self", None, "7.6× speedup", "7.6× faster compiler self-build (infer + GC overhaul)", False, False),
    ("eb66951", "era2-geisha-self", "v0.5.0", "v0.5.0", "v0.5.0: O(1) bitsets, 512B card table WB & Immix nursery", False, False),
    ("b52cf27", "era3-sidra-rename", None, None, "Parallel Minor mark/sweep & inline fast alloc", False, False),
    ("499541c", "era3-sidra-rename", "v0.6.0", "v0.6 Sidra", "v0.6.0: Renamed Geisha → Sidra (.sdr), native length-prefixed String", True, True),
    ("b631fb4", "era3-sidra-rename", None, None, "Tagless nullable boxed layout & recursive small ADT unboxing", False, False),
    ("02ad156", "era3-sidra-rename", None, "Conc. GC", "True concurrent tri-color Major Mark + Immix evacuation", True, False),
    ("509fe48", "era3-sidra-rename", None, None, "Sharded __mono CGUs & parallel stage2 builds", False, False),
    ("eee1922", "era4-perf-p0-p4", None, "P0–P1", "P0+P1: HOF DCE, fast check, dynamic CGU pool & O(1) infer/mono", True, True),
    ("5dbf962", "era4-perf-p0-p4", None, None, "P2.1+P2.2: Flat TySubst & streaming pipelined CGU→clang", False, False),
    ("d45a268", "era4-perf-p0-p4", None, "P3.1 wave", "P3.1: Parallel wave frontend, ident interning & string intrinsics", False, False),
    ("a838997", "era4-perf-p0-p4", None, None, "P3.2: Direct-SSA IR compaction & pipe-to-clang", False, False),
    ("d77ad92", "era4-perf-p0-p4", None, None, "P4.1: GC alloc fast-path, inline noscan slab & batch pacer", True, False),
    ("9b53a20", "era4-perf-p0-p4", None, "P4.4 par", "P4.3+P4.4: TyFresh(Int), parallel Pass 6 infer, Core lower & escape", True, True),
    ("cf06ae6", "era5-freestanding", None, "Freestanding GC", "Freestanding Phase 3D: 100% pure Sidra GC (gc_bitmap.c removed)", True, False),
    ("b5f0e3b", "era5-freestanding", None, None, "Freestanding Core PAL + on-demand OS syscalls (sdr_sys.c retired)", False, False),
    ("dcf59d8", "era5-freestanding", None, "Verified RT", "Verified freestanding runtime (sidra verify + Lean 4 proofs)", True, True),
    ("a55e889", "era6-perf-p5-p8", None, "P6.3 Maranget", "P5.3+P6.3: Maranget decision trees & bounded-DAG safepoint elision", True, False),
    ("3ba76f6", "era6-perf-p5-p8", None, None, "P6.4+P6.5: Tail Recursion Modulo Constructor (TRMC) & HOF loops", False, False),
    ("0237e57", "era6-perf-p5-p8", None, None, "P7.1+P7.2: Frontend hotspots & LLVM IR TBAA/range/prof metadata", False, False),
    ("8263e18", "era6-perf-p5-p8", None, "P7.6–7.7", "P7.6+P7.7: fastcc ABI, CFG pruning & FrozenMap parallel Pass 6", True, True),
    ("f59263e", "era6-perf-p5-p8", None, None, "P8.1: Core IR stream fusion & deforestation", False, False),
    ("370b38f", "era6-perf-p5-p8", None, "P8.5 HEAD", "P8.2–P8.5: Core LICM/CSE, CPR unboxing & direct-buffer string fusion", True, True),
]

GC_SCENARIOS = [
    (1, "short_lived_alloc", 25000),
    (2, "large_graph_traverse", 15000),
    (3, "large_array_wb", 400),
    (4, "streaming_large_rss", 2000),
    (5, "multicore_par", 12000),
]

ECOSYSTEM_TARGETS = [
    # (name, repo, category, local_path_or_none, role, has_bench, wasm_cmd_or_none)
    ("carafe", "sidra-lang/carafe", "library", "/Users/nomofu/code/carafe", "GPU UI framework (Metal / WebGL2)", False, None),
    ("net.sdr", "sidra-lang/net.sdr", "library", "/Users/nomofu/code/net.sdr", "TLS / HTTP / WebSocket networking stack", False, None),
    ("kernel.sdr", "sidra-lang/kernel.sdr", "library", "/Users/nomofu/code/kernel.sdr", "GPU/CPU kernel & differentiable compute", False, None),
    ("tensor.sdr", "sidra-lang/tensor.sdr", "library", "/Users/nomofu/code/tensor.sdr", "Deep learning & tensor algebra (CPU / Metal)", False, None),
    ("plot.sdr", "sidra-lang/plot.sdr", "library", "/Users/nomofu/code/plot.sdr", "Grammar of Graphics plotting library", False, None),
    ("parsec.sdr", "sidra-lang/parsec.sdr", "library", "/Users/nomofu/code/parsec.sdr", "Zero-dependency SIMD parser combinators", True, None),
    ("crema", "sidra-lang/crema", "library", "/Users/nomofu/code/crema", "Declarative UI & 2D stage (WasmGC / macOS)", False, "make_wasm"),
    ("num.sdr", "sidra-lang/num.sdr", "library", "/Users/nomofu/code/num.sdr", "Numerical arrays & BLAS linear algebra", False, None),
    ("objc.sdr", "sidra-lang/objc.sdr", "library", "/Users/nomofu/code/objc.sdr", "Objective-C runtime & Blocks bridge", False, None),
    ("sql.sdr", "sidra-lang/sql.sdr", "library", "/Users/nomofu/code/sql.sdr", "Generic typed SQL DSL & query builder", False, None),
    ("sqlite.sdr", "sidra-lang/sqlite.sdr", "library", "/Users/nomofu/code/sqlite.sdr", "Native SQLite3 C ABI bindings", False, None),
    ("three.sdr", "sidra-lang/three.sdr", "library", "/Users/nomofu/code/three.sdr", "WebGPU 3D rendering engine (WasmGC)", False, "make_wasm"),
    ("markdown.sdr", "sidra-lang/markdown.sdr", "library", "/Users/nomofu/code/markdown.sdr", "CommonMark + GFM Markdown parser", False, None),
    ("tabular.sdr", "sidra-lang/tabular.sdr", "library", "/Users/nomofu/code/tabular.sdr", "Polars-style columnar DataFrame & LazyFrame", False, None),
    ("duckdb.sdr", "sidra-lang/duckdb.sdr", "library", "/Users/nomofu/code/duckdb.sdr", "Native DuckDB 2.x bindings & DSL", False, None),
    # Remote pure-Sidra official libraries (shallow cloned into workspace)
    ("web.sdr", "sidra-lang/web.sdr", "library", None, "HTTP router, middleware & Cloudflare Workers framework", False, None),
    ("json.sdr", "sidra-lang/json.sdr", "library", None, "RFC 8259 JSON parser & serializer on parsec", True, None),
    ("yaml.sdr", "sidra-lang/yaml.sdr", "library", None, "YAML 1.2 parser & serializer on parsec", True, None),
    ("toml.sdr", "sidra-lang/toml.sdr", "library", None, "TOML 1.0 parser & serializer on parsec", True, None),
    ("regex.sdr", "sidra-lang/regex.sdr", "library", None, "Linear-time NFA/DFA regular expressions", False, "spec_wasm"),
    ("crypto.sdr", "sidra-lang/crypto.sdr", "library", None, "Pure Sidra hashes, HMAC, AEAD & codecs", False, "spec_wasm"),
    ("compress.sdr", "sidra-lang/compress.sdr", "library", None, "Pure Sidra DEFLATE / gzip / zlib compression", False, None),
    # Large real-world Sidra applications
    ("loom", None, "app", "/Users/nomofu/code/loom", "Multi-agent orchestration daemon & WebUI backend", False, None),
    ("arbitero.sdr", None, "app", "/Users/nomofu/code/arbitero.sdr", "Quantitative factor research & live trading engine", False, None),
    ("juxu-core", None, "app", "/Users/nomofu/code/juxu-core", "Cross-platform Chinese IME core (macOS / iOS)", False, None),
]


def log(msg: str) -> None:
    ts = datetime.datetime.now().strftime("%H:%M:%S")
    print(f"[{ts}] {msg}", flush=True)


def run_cmd(
    cmd: List[str],
    cwd: Optional[str] = None,
    env: Optional[Dict[str, str]] = None,
    timeout: int = 240,
) -> subprocess.CompletedProcess:
    return subprocess.run(
        cmd,
        cwd=cwd,
        env=env,
        capture_output=True,
        text=True,
        timeout=timeout,
    )


def run_timed(
    cmd: List[str],
    cwd: Optional[str] = None,
    env: Optional[Dict[str, str]] = None,
    timeout: int = 240,
    stdout_file: Optional[str] = None,
) -> Dict[str, Any]:
    """Run command wrapped in macOS `/usr/bin/time -l` (or fallback on Linux)."""
    is_darwin = sys.platform == "darwin"
    wrapped = ["/usr/bin/time", "-l"] + cmd if is_darwin else cmd
    t0 = time.perf_counter()
    try:
        if stdout_file:
            with open(stdout_file, "w") as out_f:
                proc = subprocess.run(
                    wrapped,
                    cwd=cwd,
                    env=env,
                    stdout=out_f,
                    stderr=subprocess.PIPE,
                    text=True,
                    timeout=timeout,
                )
            stdout_txt = ""
        else:
            proc = subprocess.run(
                wrapped,
                cwd=cwd,
                env=env,
                capture_output=True,
                text=True,
                timeout=timeout,
            )
            stdout_txt = proc.stdout
    except subprocess.TimeoutExpired:
        return {
            "ok": False,
            "returncode": -1,
            "error": f"timeout after {timeout}s",
            "wall_ms": timeout * 1000.0,
        }
    wall_ms = (time.perf_counter() - t0) * 1000.0
    stderr_txt = proc.stderr or ""
    user_ms = None
    sys_ms = None
    peak_rss_mb = None
    peak_footprint_mb = None

    if is_darwin:
        m_t = re.search(r"([0-9.]+)\s+real\s+([0-9.]+)\s+user\s+([0-9.]+)\s+sys", stderr_txt)
        if m_t:
            user_ms = float(m_t.group(2)) * 1000.0
            sys_ms = float(m_t.group(3)) * 1000.0
        m_rss = re.search(r"(\d+)\s+maximum resident set size", stderr_txt)
        if m_rss:
            peak_rss_mb = round(int(m_rss.group(1)) / (1024.0 * 1024.0), 2)
        m_foot = re.search(r"(\d+)\s+peak memory footprint", stderr_txt)
        if m_foot:
            peak_footprint_mb = round(int(m_foot.group(1)) / (1024.0 * 1024.0), 2)

    return {
        "ok": proc.returncode == 0,
        "returncode": proc.returncode,
        "wall_ms": round(wall_ms, 1),
        "user_ms": round(user_ms, 1) if user_ms is not None else None,
        "sys_ms": round(sys_ms, 1) if sys_ms is not None else None,
        "peak_rss_mb": peak_rss_mb,
        "peak_footprint_mb": peak_footprint_mb,
        "stdout": stdout_txt,
        "stderr": stderr_txt,
    }


def collect_host_info() -> Dict[str, Any]:
    info: Dict[str, Any] = {
        "os": platform.platform(),
        "arch": platform.machine(),
    }
    if sys.platform == "darwin":
        try:
            ver = run_cmd(["sw_vers", "-productVersion"]).stdout.strip()
            bld = run_cmd(["sw_vers", "-buildVersion"]).stdout.strip()
            info["os"] = f"macOS {ver} ({bld})"
        except Exception:
            pass
        try:
            info["cpu"] = run_cmd(["sysctl", "-n", "machdep.cpu.brand_string"]).stdout.strip()
            info["cores"] = int(run_cmd(["sysctl", "-n", "hw.ncpu"]).stdout.strip())
            mem = int(run_cmd(["sysctl", "-n", "hw.memsize"]).stdout.strip())
            info["memory_gb"] = round(mem / (1024 ** 3))
        except Exception:
            pass
    for key, cmd in [
        ("clang", ["clang", "--version"]),
        ("llvm", ["/opt/homebrew/opt/llvm@20/bin/llc", "--version"]),
        ("rustc", ["rustc", "--version"]),
    ]:
        try:
            r = run_cmd(cmd)
            if r.returncode == 0:
                lines = [ln.strip() for ln in r.stdout.splitlines() if ln.strip()]
                if key == "llvm":
                    ver_line = next((l for l in lines if "LLVM version" in l), lines[0] if lines else "")
                    info[key] = ver_line
                else:
                    info[key] = lines[0] if lines else ""
        except Exception:
            pass
    return info


def count_sources(root: Path, subdirs: Optional[List[str]] = None) -> Dict[str, int]:
    exts = {".gs", ".gsa", ".sdr"}
    c_exts = {".c", ".m", ".mm"}
    files = 0
    loc = 0
    c_files = 0
    c_loc = 0
    search_roots = [root / s for s in subdirs] if subdirs else [root]
    for sr in search_roots:
        if not sr.exists():
            continue
        for dirpath, dirnames, filenames in os.walk(sr):
            dirnames[:] = [
                d for d in dirnames
                if d not in {".git", "build", "dist", "target", "node_modules", ".sidra", ".geisha"}
            ]
            for fn in filenames:
                p = Path(dirpath) / fn
                suf = p.suffix
                if suf in exts:
                    files += 1
                    try:
                        with open(p, "rb") as f:
                            loc += sum(1 for _ in f)
                    except OSError:
                        pass
                elif suf in c_exts:
                    c_files += 1
                    try:
                        with open(p, "rb") as f:
                            c_loc += sum(1 for _ in f)
                    except OSError:
                        pass
    return {"files": files, "loc": loc, "c_files": c_files, "c_loc": c_loc}


def load_data(path: Path) -> Dict[str, Any]:
    if path.exists():
        with open(path, "r", encoding="utf-8") as f:
            return json.load(f)
    return {
        "schema_version": 1,
        "generated_at": "",
        "host": {},
        "eras": ERAS,
        "compiler_history": [],
        "skipped_commits": [],
        "gc_history": [],
        "ecosystem": [],
        "microbenchmarks": [],
        "library_trend": [],
    }


def save_data(path: Path, data: Dict[str, Any]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    data["generated_at"] = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    tmp = path.with_suffix(".json.tmp")
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
    os.replace(tmp, path)


def git_commit_meta(repo: str, sha: str) -> Dict[str, str]:
    r = run_cmd(
        ["git", "-C", repo, "show", "-s", "--format=%H%n%h%n%aI%n%s", sha]
    )
    lines = r.stdout.splitlines()
    return {
        "sha": lines[0].strip() if len(lines) > 0 else sha,
        "short_sha": lines[1].strip() if len(lines) > 1 else sha[:7],
        "date": lines[2].strip() if len(lines) > 2 else "",
        "subject": lines[3].strip() if len(lines) > 3 else "",
    }


def ensure_worktree(sidra_repo: str, wt_dir: Path, sha: str) -> None:
    if not wt_dir.exists():
        wt_dir.parent.mkdir(parents=True, exist_ok=True)
        r = run_cmd(["git", "-C", sidra_repo, "worktree", "add", "--detach", str(wt_dir), sha])
        if r.returncode != 0:
            raise RuntimeError(f"git worktree add failed: {r.stderr}")
    else:
        r = run_cmd(["git", "-C", str(wt_dir), "checkout", "-qf", sha])
        if r.returncode != 0:
            raise RuntimeError(f"git checkout {sha} failed: {r.stderr}")
        run_cmd(["git", "-C", str(wt_dir), "clean", "-fdx"])


def binary_supports_flag(bin_path: str, flag: str) -> bool:
    try:
        r = run_cmd([bin_path, "--help"], timeout=15)
        txt = (r.stdout or "") + (r.stderr or "")
        return flag in txt
    except Exception:
        return False


def base_env() -> Dict[str, str]:
    env = os.environ.copy()
    env["MACOSX_DEPLOYMENT_TARGET"] = "14.0"
    return env


def measure_miko_era1(
    miko_bin: Path,
    miko_repo: Path,
    sidra_repo: str,
    wt_dir: Path,
) -> Optional[Dict[str, Any]]:
    if not miko_bin.exists():
        log(f"miko binary not found at {miko_bin}; skipping Era 1 measurement.")
        return None
    ensure_worktree(sidra_repo, wt_dir, "bbc1f4d")
    (wt_dir / "build").mkdir(exist_ok=True)
    src_stats = count_sources(wt_dir, ["src"])
    meta = git_commit_meta(str(miko_repo), "e606030")
    out_ll = str(wt_dir / "build" / "miko_stage1.ll")
    env = base_env()

    runs = []
    for _ in range(2):
        if os.path.exists(out_ll):
            os.remove(out_ll)
        res = run_timed(
            [str(miko_bin), "--src-root", ".", "-e", "src/mod.gsa"],
            cwd=str(wt_dir),
            env=env,
            timeout=180,
            stdout_file=out_ll,
        )
        if not res["ok"]:
            log(f"miko compile failed: {res.get('stderr', '')[:300]}")
            return None
        runs.append(res)

    wall_ms = round(statistics.median([r["wall_ms"] for r in runs]), 1)
    user_ms = round(statistics.median([r["user_ms"] for r in runs if r["user_ms"] is not None]), 1)
    sys_ms = round(statistics.median([r["sys_ms"] for r in runs if r["sys_ms"] is not None]), 1)
    rss_mb = round(statistics.median([r["peak_rss_mb"] for r in runs if r["peak_rss_mb"] is not None]), 2)
    foot_mb = round(statistics.median([r["peak_footprint_mb"] for r in runs if r["peak_footprint_mb"] is not None]), 2)
    ir_kb = round(os.path.getsize(out_ll) / 1024.0, 1) if os.path.exists(out_ll) else None
    bin_kb = round(os.path.getsize(miko_bin) / 1024.0, 1)

    return {
        "id": "miko-e606030",
        "repo": "sidra-lang/miko",
        "sha": meta["sha"],
        "short_sha": meta["short_sha"],
        "date": meta["date"],
        "tag": None,
        "era": "era1-miko-rs",
        "subject": meta["subject"],
        "milestone": "Rust + LLVM 20 bootstrap compiler compiling bbc1f4d (stage0-miko-baseline)",
        "callout": "miko (Rust)",
        "src_files": src_stats["files"],
        "src_loc": src_stats["loc"],
        "runtime_sdr_loc": 0,
        "runtime_c_loc": count_sources(wt_dir, ["runtime"])["c_loc"],
        "wall_ms": wall_ms,
        "user_ms": user_ms,
        "sys_ms": sys_ms,
        "loc_per_sec": round(src_stats["loc"] / (wall_ms / 1000.0), 1),
        "peak_rss_mb": rss_mb,
        "peak_footprint_mb": foot_mb,
        "binary_kb": bin_kb,
        "runtime_a_kb": None,
        "ir_kb": ir_kb,
        "runs": len(runs),
        "notes": "Static Rust+LLVM20 binary (109 MB) compiling bbc1f4d/src/mod.gsa to LLVM IR.",
    }


def run_bench_gc_for_commit(
    sidra_bin: Path,
    rt_lib: Path,
    workload_sdr: Path,
    tmp_dir: Path,
    repeats: int = 3,
) -> Optional[Dict[str, Any]]:
    env = base_env()
    out_bin = tmp_dir / "bench_gc_bin"
    if out_bin.exists():
        out_bin.unlink()

    cmd = [str(sidra_bin)]
    if binary_supports_flag(str(sidra_bin), "--no-cache"):
        cmd.append("--no-cache")
    cmd += ["-O2", "--runtime", str(rt_lib), "-o", str(out_bin), str(workload_sdr)]
    res = run_cmd(cmd, cwd=str(tmp_dir), env=env, timeout=120)
    if res.returncode != 0:
        log(f"  bench_gc build failed: {(res.stderr or res.stdout)[-300:]}")
        return None

    scenarios_out: Dict[str, Any] = {}
    for sid, name, count in GC_SCENARIOS:
        walls, rsss, foots = [], [], []
        ok = True
        for _ in range(repeats):
            r = run_timed([str(out_bin), str(sid), str(count)], cwd=str(tmp_dir), env=env, timeout=90)
            if not r["ok"]:
                log(f"  bench_gc scenario {name} failed: {r.get('stderr', '')[-200:]}")
                ok = False
                break
            walls.append(r["wall_ms"])
            if r["peak_rss_mb"] is not None:
                rsss.append(r["peak_rss_mb"])
            if r["peak_footprint_mb"] is not None:
                foots.append(r["peak_footprint_mb"])
        if ok and walls:
            scenarios_out[name] = {
                "wall_ms": round(statistics.median(walls), 1),
                "rss_mb": round(statistics.median(rsss), 2) if rsss else None,
                "footprint_mb": round(statistics.median(foots), 2) if foots else None,
            }
    if not scenarios_out:
        return None
    return scenarios_out


def run_lib_trend_for_commit(
    sidra_bin: Path,
    rt_lib: Path,
) -> Dict[str, Optional[float]]:
    """Measure cold `sidra check` on pure-Sidra libraries using historical compiler."""
    env = base_env()
    env["SIDRA_RUNTIME"] = str(rt_lib)
    supports_no_cache = binary_supports_flag(str(sidra_bin), "--no-cache")
    out: Dict[str, Optional[float]] = {}
    for key, path in [
        ("parsec_check_ms", "/Users/nomofu/code/parsec.sdr"),
        ("markdown_check_ms", "/Users/nomofu/code/markdown.sdr"),
    ]:
        if not os.path.isdir(path):
            out[key] = None
            continue
        cmd = [str(sidra_bin), "check"]
        if supports_no_cache:
            cmd.append("--no-cache")
        r = run_timed(cmd, cwd=path, env=env, timeout=60)
        if r["ok"]:
            r2 = run_timed(cmd, cwd=path, env=env, timeout=60)
            vals = [r["wall_ms"]] + ([r2["wall_ms"]] if r2["ok"] else [])
            out[key] = round(statistics.median(vals), 1)
        else:
            out[key] = None
    return out


def measure_sidra_commit(
    sidra_repo: str,
    wt_dir: Path,
    short_sha: str,
    era: str,
    tag: Optional[str],
    callout: Optional[str],
    milestone: str,
    miko_bin: Optional[Path],
    run_gc: bool,
    run_lib_trend: bool,
    workload_sdr: Path,
    tmp_dir: Path,
    save_head_dir: Optional[Path] = None,
) -> Tuple[Optional[Dict[str, Any]], Optional[Dict[str, Any]], Optional[Dict[str, Any]], Optional[str]]:
    log(f"=== Measuring {short_sha} ({tag or era}): {milestone} ===")
    try:
        ensure_worktree(sidra_repo, wt_dir, short_sha)
    except Exception as e:
        return None, None, None, f"checkout failed: {e}"

    meta = git_commit_meta(sidra_repo, short_sha)
    makefile_path = wt_dir / "Makefile"
    if not makefile_path.exists():
        return None, None, None, "no Makefile"
    mf_text = makefile_path.read_text(encoding="utf-8", errors="ignore")

    env = base_env()
    make_cmd = ["make"]
    if "apple-macosx" in mf_text:
        make_cmd.append("CC=clang")
    else:
        make_cmd.append("CC=clang -target arm64-apple-macosx14.0")

    needs_miko = "STAGE0" in mf_text and "bootstrap/stage0.ll.xz" not in mf_text
    if needs_miko:
        if not miko_bin or not miko_bin.exists():
            return None, None, None, "requires miko stage0 binary"
        make_cmd.append(f"STAGE0={miko_bin}")

    make_cmd.append("stage2")

    t_build0 = time.perf_counter()
    res_build = run_cmd(make_cmd, cwd=str(wt_dir), env=env, timeout=300)
    build_stage2_s = round(time.perf_counter() - t_build0, 1)
    if res_build.returncode != 0:
        err_tail = (res_build.stderr or res_build.stdout or "")[-400:].strip()
        log(f"  FAILED stage2 build ({build_stage2_s}s): {err_tail}")
        return None, None, None, f"stage2 build failed: {err_tail}"

    # Locate stage2 compiler binary and runtime archive
    bin_path = wt_dir / "build" / "sidra2"
    if not bin_path.exists():
        bin_path = wt_dir / "build" / "geisha2"
    if not bin_path.exists():
        return None, None, None, "stage2 binary not found after make stage2"

    rt_path = wt_dir / "build" / "libsidra_runtime.a"
    if not rt_path.exists():
        rt_path = wt_dir / "build" / "libgeisha_runtime.a"

    if save_head_dir is not None:
        save_head_dir.mkdir(parents=True, exist_ok=True)
        shutil.copy2(bin_path, save_head_dir / "sidra")
        if rt_path.exists():
            shutil.copy2(rt_path, save_head_dir / "libsidra_runtime.a")

    # Determine self-compile command (stage2 -> stage3.ll)
    out_ll = wt_dir / "build" / "perf_stage3.ll"
    uses_build_subcmd = "build -e -o" in mf_text
    supports_no_cache = binary_supports_flag(str(bin_path), "--no-cache")

    if uses_build_subcmd:
        compile_cmd = [str(bin_path), "build"]
        if supports_no_cache:
            compile_cmd.append("--no-cache")
        compile_cmd += ["-e", "-o", str(out_ll)]
    else:
        entry = "src/geisha.gsa"
        m_entry = re.search(r"^ENTRY\s*:?=\s*(\S+)", mf_text, re.M)
        if m_entry:
            entry = m_entry.group(1)
        compile_cmd = [str(bin_path), "--src-root", ".", "-e", "-o", str(out_ll), entry]

    # Measure self-compile (1-3 rounds depending on speed)
    runs = []
    for round_idx in range(3):
        if out_ll.exists():
            out_ll.unlink()
        r = run_timed(compile_cmd, cwd=str(wt_dir), env=env, timeout=240)
        if not r["ok"]:
            err_tail = (r.get("stderr") or r.get("stdout") or "")[-300:].strip()
            log(f"  FAILED stage2->stage3.ll: {err_tail}")
            return None, None, None, f"self-compile failed: {err_tail}"
        runs.append(r)
        if round_idx == 0 and r["wall_ms"] > 18000:
            break  # >18s per run: 1 run is plenty
        if round_idx == 1 and r["wall_ms"] > 6000:
            break  # 6-18s: 2 runs

    wall_ms = round(statistics.median([r["wall_ms"] for r in runs]), 1)
    u_vals = [r["user_ms"] for r in runs if r["user_ms"] is not None]
    s_vals = [r["sys_ms"] for r in runs if r["sys_ms"] is not None]
    r_vals = [r["peak_rss_mb"] for r in runs if r["peak_rss_mb"] is not None]
    f_vals = [r["peak_footprint_mb"] for r in runs if r["peak_footprint_mb"] is not None]

    src_stats = count_sources(wt_dir, ["src"])
    rt_stats = count_sources(wt_dir, ["runtime"])
    stdlib_stats = count_sources(wt_dir, ["stdlib"])
    ir_kb = round(out_ll.stat().st_size / 1024.0, 1) if out_ll.exists() else None
    bin_kb = round(bin_path.stat().st_size / 1024.0, 1)
    rt_kb = round(rt_path.stat().st_size / 1024.0, 1) if rt_path.exists() else None
    loc_per_sec = round(src_stats["loc"] / (wall_ms / 1000.0), 1) if wall_ms > 0 else 0.0

    entry_rec = {
        "id": meta["short_sha"],
        "repo": "sidra-lang/sidra.sdr",
        "sha": meta["sha"],
        "short_sha": meta["short_sha"],
        "date": meta["date"],
        "tag": tag,
        "era": era,
        "subject": meta["subject"],
        "milestone": milestone,
        "callout": callout,
        "src_files": src_stats["files"],
        "src_loc": src_stats["loc"],
        "stdlib_loc": stdlib_stats["loc"],
        "runtime_sdr_loc": rt_stats["loc"],
        "runtime_c_loc": rt_stats["c_loc"],
        "wall_ms": wall_ms,
        "user_ms": round(statistics.median(u_vals), 1) if u_vals else None,
        "sys_ms": round(statistics.median(s_vals), 1) if s_vals else None,
        "loc_per_sec": loc_per_sec,
        "peak_rss_mb": round(statistics.median(r_vals), 2) if r_vals else None,
        "peak_footprint_mb": round(statistics.median(f_vals), 2) if f_vals else None,
        "binary_kb": bin_kb,
        "runtime_a_kb": rt_kb,
        "ir_kb": ir_kb,
        "runs": len(runs),
        "stage2_build_s": build_stage2_s,
    }
    log(
        f"  OK {meta['short_sha']}: {src_stats['loc']:,} LOC in {wall_ms/1000:.2f}s "
        f"({loc_per_sec:,.0f} LOC/s) | RSS {entry_rec['peak_rss_mb']} MB | "
        f"bin {bin_kb/1024:.2f} MB | rt {rt_kb} KB | IR {(ir_kb or 0)/1024:.1f} MB"
    )

    gc_rec = None
    if run_gc and rt_path.exists():
        log(f"  Running bench_gc on {meta['short_sha']}...")
        scenarios = run_bench_gc_for_commit(bin_path, rt_path, workload_sdr, tmp_dir, repeats=3)
        if scenarios:
            gc_rec = {
                "sha": meta["sha"],
                "short_sha": meta["short_sha"],
                "date": meta["date"],
                "tag": tag,
                "label": callout or tag or meta["short_sha"],
                "milestone": milestone,
                "scenarios": scenarios,
            }
            summary = ", ".join(f"{k}={v['wall_ms']:.0f}ms/{v['rss_mb']}MB" for k, v in scenarios.items())
            log(f"  GC OK: {summary}")

    lib_rec = None
    if run_lib_trend and rt_path.exists():
        log(f"  Running library check trend on {meta['short_sha']}...")
        tr = run_lib_trend_for_commit(bin_path, rt_path)
        if any(v is not None for v in tr.values()):
            lib_rec = {
                "short_sha": meta["short_sha"],
                "date": meta["date"],
                "label": callout or tag or meta["short_sha"],
                **tr,
            }
            log(f"  Lib trend: {tr}")

    return entry_rec, gc_rec, lib_rec, None


def measure_ecosystem(
    sidra_bin: Path,
    rt_lib: Path,
    workspace: Path,
) -> Tuple[List[Dict[str, Any]], List[Dict[str, Any]]]:
    clones_dir = workspace / "eco-clones"
    clones_dir.mkdir(parents=True, exist_ok=True)
    tmp_out = workspace / "eco-out"
    tmp_out.mkdir(parents=True, exist_ok=True)

    env = base_env()
    env["SIDRA_RUNTIME"] = str(rt_lib)
    env["SIDRA_BIN"] = str(sidra_bin)
    # Put our fresh HEAD sidra ahead on PATH for Makefiles
    env["PATH"] = f"{sidra_bin.parent}:{env.get('PATH', '')}"

    eco_rows: List[Dict[str, Any]] = []
    micro_rows: List[Dict[str, Any]] = []

    for name, repo, category, local_path, role, has_bench, wasm_mode in ECOSYSTEM_TARGETS:
        if local_path and os.path.isdir(local_path):
            repo_dir = Path(local_path)
        elif repo:
            repo_dir = clones_dir / name
            if not repo_dir.exists():
                log(f"Shallow cloning {repo}...")
                r = run_cmd(
                    ["git", "clone", "--depth", "1", f"https://github.com/{repo}.git", str(repo_dir)],
                    timeout=90,
                )
                if r.returncode != 0:
                    log(f"  Clone failed for {repo}: {r.stderr[:200]}")
                    continue
        else:
            continue

        stats = count_sources(repo_dir)
        log(f"=== Ecosystem [{category}] {name}: {stats['files']} .sdr / {stats['loc']:,} LOC ===")

        # 1. Cold `sidra check --no-cache`
        check_ms = None
        check_rss = None
        check_foot = None
        check_ok = False
        r_chk = run_timed([str(sidra_bin), "check", "--no-cache"], cwd=str(repo_dir), env=env, timeout=180)
        if r_chk["ok"]:
            check_ok = True
            runs = [r_chk]
            if r_chk["wall_ms"] < 6000:
                r_chk2 = run_timed([str(sidra_bin), "check", "--no-cache"], cwd=str(repo_dir), env=env, timeout=180)
                if r_chk2["ok"]:
                    runs.append(r_chk2)
            check_ms = round(statistics.median([x["wall_ms"] for x in runs]), 1)
            rss_vals = [x["peak_rss_mb"] for x in runs if x["peak_rss_mb"] is not None]
            foot_vals = [x["peak_footprint_mb"] for x in runs if x["peak_footprint_mb"] is not None]
            check_rss = round(statistics.median(rss_vals), 2) if rss_vals else None
            check_foot = round(statistics.median(foot_vals), 2) if foot_vals else None
        else:
            log(f"  check note ({name}): {(r_chk.get('stderr') or r_chk.get('stdout') or '')[:160].strip()}")

        # 2. `sidra test --no-cache` (for libraries) or `sidra build --no-cache -o <tmp>` (for apps)
        test_ms = None
        test_rss = None
        build_ms = None
        build_rss = None
        if category == "library":
            r_tst = run_timed([str(sidra_bin), "test", "--no-cache"], cwd=str(repo_dir), env=env, timeout=180)
            if r_tst["ok"]:
                test_ms = r_tst["wall_ms"]
                test_rss = r_tst["peak_rss_mb"]
            else:
                log(f"  test skipped/failed ({name}): {(r_tst.get('stderr') or r_tst.get('stdout') or '')[:160].strip()}")
        else:
            out_bin = tmp_out / f"app_{name}"
            if out_bin.exists():
                out_bin.unlink()
            r_bld = run_timed(
                [str(sidra_bin), "build", "--no-cache", "-o", str(out_bin)],
                cwd=str(repo_dir),
                env=env,
                timeout=240,
            )
            if r_bld["ok"]:
                build_ms = r_bld["wall_ms"]
                build_rss = r_bld["peak_rss_mb"]
            else:
                log(f"  app build note ({name}): {(r_bld.get('stderr') or r_bld.get('stdout') or '')[:160].strip()}")

        # 3. Optional WasmGC artifact size
        wasm_kb = None
        if wasm_mode == "spec_wasm" and (repo_dir / "tests" / "spec.sdr").exists():
            out_wasm = tmp_out / f"{name}.wasm"
            r_w = run_cmd(
                [str(sidra_bin), "--src-root", "src", "--target", "wasm-gc", "-o", str(out_wasm), "tests/spec.sdr"],
                cwd=str(repo_dir),
                env=env,
                timeout=120,
            )
            if r_w.returncode == 0 and out_wasm.exists():
                wasm_kb = round(out_wasm.stat().st_size / 1024.0, 1)
        elif wasm_mode == "make_wasm":
            # Build wasm via sidra build --target wasm-gc into tmp_out to avoid dirtying ~/code repos
            if name == "crema" and (repo_dir / "examples" / "studio").is_dir():
                out_wasm = tmp_out / "crema_studio.wasm"
                r_w = run_cmd(
                    [str(sidra_bin), "build", "--no-cache", "--target", "wasm-gc", "-o", str(out_wasm)],
                    cwd=str(repo_dir / "examples" / "studio"),
                    env=env,
                    timeout=120,
                )
                if r_w.returncode == 0 and out_wasm.exists():
                    wasm_kb = round(out_wasm.stat().st_size / 1024.0, 1)
            elif name == "three.sdr" and (repo_dir / "examples" / "stocking_tears").is_dir():
                out_wasm = tmp_out / "three_stocking.wasm"
                lock_existed = (repo_dir / "examples" / "stocking_tears" / "sidra.lock").exists()
                r_w = run_cmd(
                    [str(sidra_bin), "build", "--no-cache", "--target", "wasm-gc", "-o", str(out_wasm)],
                    cwd=str(repo_dir / "examples" / "stocking_tears"),
                    env=env,
                    timeout=120,
                )
                if not lock_existed and (repo_dir / "examples" / "stocking_tears" / "sidra.lock").exists():
                    (repo_dir / "examples" / "stocking_tears" / "sidra.lock").unlink()
                if r_w.returncode == 0 and out_wasm.exists():
                    wasm_kb = round(out_wasm.stat().st_size / 1024.0, 1)

        check_lps = round(stats["loc"] / (check_ms / 1000.0), 1) if (check_ms and check_ms > 0) else None
        build_lps = round(stats["loc"] / (build_ms / 1000.0), 1) if (build_ms and build_ms > 0) else None

        eco_rows.append(
            {
                "name": name,
                "repo": repo,
                "category": category,
                "role": role,
                "files": stats["files"],
                "loc": stats["loc"],
                "c_files": stats["c_files"],
                "check_ms": check_ms,
                "check_rss_mb": check_rss,
                "check_footprint_mb": check_foot,
                "check_loc_per_sec": check_lps,
                "test_ms": test_ms,
                "test_rss_mb": test_rss,
                "build_ms": build_ms,
                "build_rss_mb": build_rss,
                "build_loc_per_sec": build_lps,
                "wasm_kb": wasm_kb,
                "status": "ok" if (check_ok or test_ms is not None or build_ms is not None) else "partial",
            }
        )
        log(
            f"  -> check={check_ms}ms ({check_lps} LOC/s, RSS={check_rss}MB) | "
            f"test={test_ms}ms | build={build_ms}ms | wasm={wasm_kb}KB"
        )

        # 4. Microbenchmarks (`sidra bench --rounds 5 --json`)
        if has_bench and (repo_dir / "benches").is_dir():
            log(f"  Running sidra bench --rounds 5 --json on {name}...")
            r_b = run_cmd(
                [str(sidra_bin), "bench", "--rounds", "5", "--json"],
                cwd=str(repo_dir),
                env=env,
                timeout=180,
            )
            if r_b.returncode == 0:
                # Find the JSON line in stdout
                for line in reversed(r_b.stdout.splitlines()):
                    line = line.strip()
                    if line.startswith("{") and '"benchmarks"' in line:
                        try:
                            payload = json.loads(line)
                            for b in payload.get("benchmarks", []):
                                micro_rows.append(
                                    {
                                        "package": name,
                                        "name": b["name"],
                                        "median_ns": round(float(b["median_ns"]), 2),
                                        "mean_ns": round(float(b["mean_ns"]), 2),
                                        "min_ns": round(float(b["min_ns"]), 2),
                                        "max_ns": round(float(b["max_ns"]), 2),
                                        "ops_per_sec": round(float(b["ops_per_sec"]), 1),
                                        "iters": int(b["iters"]),
                                        "rounds": int(b["rounds"]),
                                    }
                                )
                            log(f"  -> collected {len(payload.get('benchmarks', []))} microbenchmarks")
                        except Exception as e:
                            log(f"  bench JSON parse error ({name}): {e}")
                        break
            else:
                log(f"  bench failed ({name}): {(r_b.stderr or r_b.stdout)[-200:].strip()}")

    return eco_rows, micro_rows


def upsert_by_key(items: List[Dict[str, Any]], key: str, rec: Dict[str, Any]) -> None:
    for i, it in enumerate(items):
        if it.get(key) == rec.get(key):
            items[i] = rec
            return
    items.append(rec)


def main() -> None:
    ap = argparse.ArgumentParser(description="Collect real Sidra performance data for sidra-lang.github.io/perf/")
    ap.add_argument("--sidra-repo", default="/Users/nomofu/code/sidra.sdr", help="Read-only path to sidra.sdr git repo")
    ap.add_argument("--workspace", default="/Users/nomofu/.loom/workspaces/sidra-perf-site", help="Scratch workspace for worktrees and builds")
    ap.add_argument("--output", default=str(Path(__file__).resolve().parent.parent / "public" / "perf" / "data" / "perf.json"))
    ap.add_argument("--phase", choices=["all", "compiler", "ecosystem"], default="all")
    ap.add_argument("--append-head", action="store_true", help="Measure current HEAD of --sidra-repo and append/update perf.json")
    ap.add_argument("--force", action="store_true", help="Re-measure commits already present in perf.json")
    ap.add_argument("--skip-miko", action="store_true", help="Skip Era 1 miko measurement")
    args = ap.parse_args()

    out_path = Path(args.output)
    ws = Path(args.workspace)
    ws.mkdir(parents=True, exist_ok=True)
    wt_dir = ws / "wt-backfill"
    tmp_dir = ws / "bench-tmp"
    tmp_dir.mkdir(parents=True, exist_ok=True)
    head_tc_dir = ws / "head-toolchain"

    # Copy bench_gc workload once so it is available across all historical checkouts
    workload_src = Path(args.sidra_repo) / "scripts" / "bench_gc" / "workload.sdr"
    workload_copy = tmp_dir / "workload.sdr"
    shutil.copy2(workload_src, workload_copy)

    data = load_data(out_path)
    data["host"] = collect_host_info()
    data["eras"] = ERAS
    save_data(out_path, data)

    miko_repo = ws / "miko-repo"
    miko_bin = miko_repo / "target" / "release" / "miko"

    if args.append_head:
        meta = git_commit_meta(args.sidra_repo, "HEAD")
        short_sha = meta["short_sha"]
        existing_ids = {x["short_sha"] for x in data["compiler_history"]}
        if short_sha in existing_ids and not args.force:
            log(f"HEAD {short_sha} already present in {out_path}; use --force to re-measure.")
            return
        entry, gc_rec, lib_rec, err = measure_sidra_commit(
            args.sidra_repo,
            wt_dir,
            short_sha,
            "era6-perf-p5-p8",
            None,
            None,
            meta["subject"],
            miko_bin if miko_bin.exists() else None,
            True,
            True,
            workload_copy,
            tmp_dir,
            save_head_dir=head_tc_dir,
        )
        if entry:
            upsert_by_key(data["compiler_history"], "id", entry)
        if gc_rec:
            upsert_by_key(data["gc_history"], "short_sha", gc_rec)
        if lib_rec:
            upsert_by_key(data["library_trend"], "short_sha", lib_rec)
        if err:
            log(f"HEAD measurement failed: {err}")
            sys.exit(1)
        save_data(out_path, data)
        log(f"Appended HEAD {short_sha} to {out_path}")
        return

    if args.phase in ("all", "compiler"):
        existing_ids = {x["id"] for x in data["compiler_history"]}
        if not args.skip_miko and ("miko-e606030" not in existing_ids or args.force):
            log("=== Measuring Era 1: miko@e606030 ===")
            miko_rec = measure_miko_era1(miko_bin, miko_repo, args.sidra_repo, wt_dir)
            if miko_rec:
                upsert_by_key(data["compiler_history"], "id", miko_rec)
                save_data(out_path, data)
                log(f"  OK miko: {miko_rec['src_loc']:,} LOC in {miko_rec['wall_ms']/1000:.2f}s ({miko_rec['loc_per_sec']:,.0f} LOC/s) | RSS {miko_rec['peak_rss_mb']} MB")

        head_short = git_commit_meta(args.sidra_repo, "HEAD")["short_sha"]
        for short_sha, era, tag, callout, milestone, run_gc, run_lib_trend in MILESTONES:
            if short_sha in existing_ids and not args.force:
                log(f"Skipping already measured {short_sha}")
                continue
            save_dir = head_tc_dir if short_sha == head_short else None
            entry, gc_rec, lib_rec, err = measure_sidra_commit(
                args.sidra_repo,
                wt_dir,
                short_sha,
                era,
                tag,
                callout,
                milestone,
                miko_bin if miko_bin.exists() else None,
                run_gc,
                run_lib_trend,
                workload_copy,
                tmp_dir,
                save_head_dir=save_dir,
            )
            if entry:
                upsert_by_key(data["compiler_history"], "id", entry)
            elif err:
                upsert_by_key(data["skipped_commits"], "short_sha", {"short_sha": short_sha, "milestone": milestone, "reason": err})
            if gc_rec:
                upsert_by_key(data["gc_history"], "short_sha", gc_rec)
            if lib_rec:
                upsert_by_key(data["library_trend"], "short_sha", lib_rec)
            save_data(out_path, data)

    if args.phase in ("all", "ecosystem"):
        sidra_bin = head_tc_dir / "sidra"
        rt_lib = head_tc_dir / "libsidra_runtime.a"
        if not sidra_bin.exists():
            sidra_bin = Path(args.sidra_repo) / "build" / "sidra2"
            rt_lib = Path(args.sidra_repo) / "build" / "libsidra_runtime.a"
        log(f"=== Running Ecosystem & Microbenchmark Suite with {sidra_bin} ===")
        eco_rows, micro_rows = measure_ecosystem(sidra_bin, rt_lib, ws)
        data["ecosystem"] = eco_rows
        data["microbenchmarks"] = micro_rows
        save_data(out_path, data)
        log(f"Ecosystem complete: {len(eco_rows)} targets, {len(micro_rows)} microbenchmarks.")

    log(f"ALL DONE. Output saved to {out_path}")


if __name__ == "__main__":
    main()
