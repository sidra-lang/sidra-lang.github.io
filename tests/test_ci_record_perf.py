#!/usr/bin/env python3
"""Unit tests for Cachegrind parsing, command construction, and backward compatibility."""

import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
import ci_record_perf as rec  # noqa: E402


SAMPLE_VG_322 = """\
# callgrind format
desc: I1 cache: 32768 B, 64 B, 8-way associative
desc: D1 cache: 32768 B, 64 B, 8-way associative
desc: LL cache: 8388608 B, 64 B, 16-way associative
cmd: ./build/sidra2 check --no-cache
events: Ir I1mr ILmr Dr D1mr DLmr Dw D1mw DLmw
fl=src/core.sdr
fn=parse
10 100 1 0 20 2 0 5 1 0
summary: 1234567890 12345 1234 456789012 234567 23456 123456789 34567 3456
"""

SAMPLE_REORDERED_EVENTS = """\
events: Dw Dr Ir D1mr DLmr ILmr I1mr
summary: 100 200 5000000000 300 40 5 7
"""


class TestParseCachegrindSummary(unittest.TestCase):
    def test_parses_standard_valgrind_322_output(self) -> None:
        got = rec.parse_cachegrind_summary(SAMPLE_VG_322)
        self.assertEqual(
            got,
            {
                "ir": 1234567890,
                "dr": 456789012,
                "dw": 123456789,
                "i1mr": 12345,
                "d1mr": 234567,
                "d1mw": 34567,
                "ilmr": 1234,
                "dlmr": 23456,
                "dlmw": 3456,
                "llmr": 1234 + 23456,
            },
        )

    def test_maps_events_dynamically_when_reordered(self) -> None:
        got = rec.parse_cachegrind_summary(SAMPLE_REORDERED_EVENTS)
        self.assertIsNotNone(got)
        assert got is not None
        self.assertEqual(got["ir"], 5000000000)
        self.assertEqual(got["dr"], 200)
        self.assertEqual(got["dw"], 100)
        self.assertEqual(got["i1mr"], 7)
        self.assertEqual(got["d1mr"], 300)
        self.assertEqual(got["d1mw"], 0)
        self.assertEqual(got["ilmr"], 5)
        self.assertEqual(got["dlmr"], 40)
        self.assertEqual(got["dlmw"], 0)
        self.assertEqual(got["llmr"], 45)

    def test_takes_last_summary_line(self) -> None:
        txt = (
            "events: Ir I1mr ILmr Dr D1mr DLmr\n"
            "summary: 1 1 1 1 1 1\n"
            "summary: 900 10 2 300 20 3\n"
        )
        got = rec.parse_cachegrind_summary(txt)
        assert got is not None
        self.assertEqual(got["ir"], 900)
        self.assertEqual(got["llmr"], 5)

    def test_rejects_malformed_or_incomplete_outputs(self) -> None:
        cases = [
            "",
            "events: Ir I1mr ILmr Dr D1mr DLmr\n",
            "summary: 1 2 3 4 5 6\n",
            "events: Ir D1mr\nsummary: 100 5\n",  # missing ILmr / DLmr
            "events: Ir D1mr ILmr DLmr\nsummary: 100 5 1\n",  # length mismatch
            "events: Ir D1mr ILmr DLmr\nsummary: 100 -5 1 2\n",  # negative count
            "events: Ir D1mr ILmr DLmr\nsummary: 100 NaN 1 2\n",  # non-integer
        ]
        for bad in cases:
            with self.subTest(bad=bad):
                self.assertIsNone(rec.parse_cachegrind_summary(bad))


class TestRunCachegrind(unittest.TestCase):
    def test_passes_fixed_topology_cache_sim_and_single_job_env(self) -> None:
        captured = {}

        def fake_run(cmd, cwd=None, env=None, capture_output=True, text=True, timeout=180):
            captured["cmd"] = cmd
            captured["env"] = env
            out_arg = next(a for a in cmd if a.startswith("--cachegrind-out-file="))
            out_path = Path(out_arg.split("=", 1)[1])
            out_path.write_text(SAMPLE_VG_322, encoding="utf-8")
            return subprocess.CompletedProcess(cmd, 0, "", "")

        with (
            mock.patch.object(rec.shutil, "which", return_value="/usr/bin/valgrind"),
            mock.patch.object(rec.subprocess, "run", side_effect=fake_run),
        ):
            res = rec.run_cachegrind(["/bin/sidra2", "check", "--no-cache"], env={"SIDRA_JOBS": "8"}, label="test")

        self.assertIsNotNone(res)
        assert res is not None
        self.assertEqual(res["ir"], 1234567890)
        cmd = captured["cmd"]
        self.assertEqual(cmd[0], "valgrind")
        self.assertIn("--tool=cachegrind", cmd)
        self.assertIn("--cache-sim=yes", cmd)
        self.assertIn("--I1=32768,8,64", cmd)
        self.assertIn("--D1=32768,8,64", cmd)
        self.assertIn("--LL=8388608,16,64", cmd)
        self.assertEqual(cmd[-3:], ["/bin/sidra2", "check", "--no-cache"])
        self.assertEqual(captured["env"]["SIDRA_JOBS"], "1")

    def test_returns_none_when_valgrind_missing(self) -> None:
        with mock.patch.object(rec.shutil, "which", return_value=None):
            self.assertIsNone(rec.run_cachegrind(["/bin/true"]))

    def test_returns_none_on_nonzero_exit(self) -> None:
        with (
            mock.patch.object(rec.shutil, "which", return_value="/usr/bin/valgrind"),
            mock.patch.object(
                rec.subprocess,
                "run",
                return_value=subprocess.CompletedProcess(["valgrind"], 1, "", "boom"),
            ),
        ):
            self.assertIsNone(rec.run_cachegrind(["/bin/false"], label="fail"))


class TestMeasureCachegrind(unittest.TestCase):
    def test_omits_runtime_totals_when_one_gc_scenario_fails(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            parsec = root / "parsec"
            (parsec / "src").mkdir(parents=True)
            (parsec / "src" / "core.sdr").write_text("", encoding="utf-8")
            gc_bin = root / "ci_bench_gc_bin"
            gc_bin.write_text("", encoding="utf-8")

            def fake_cg(cmd, cwd=None, env=None, timeout=180, label=""):
                if label == "gc_large_array_wb":
                    return None
                return {
                    "ir": 1000,
                    "dr": 200,
                    "dw": 100,
                    "i1mr": 10,
                    "d1mr": 20,
                    "d1mw": 5,
                    "ilmr": 1,
                    "dlmr": 2,
                    "dlmw": 1,
                    "llmr": 3,
                }

            with (
                mock.patch.object(rec, "detect_valgrind_version", return_value="valgrind-3.22.0"),
                mock.patch.object(rec, "run_cachegrind", side_effect=fake_cg),
            ):
                got = rec.measure_cachegrind(
                    sidra_bin=root / "sidra2",
                    rt_lib=root / "libsidra_runtime.a",
                    sidra_dir=root,
                    parsec_dir=parsec,
                    bench_gc_bin=gc_bin,
                )

        assert got is not None
        self.assertEqual(got["topology"], rec.CACHEGRIND_TOPOLOGY)
        self.assertEqual(got["valgrind"], "valgrind-3.22.0")
        self.assertIn("parsec_check", got)
        self.assertIn("parsec_emit", got)
        self.assertNotIn("runtime_ir_total", got)
        self.assertNotIn("runtime_d1mr_total", got)
        self.assertNotIn("runtime_llmr_total", got)

    def test_computes_runtime_totals_when_all_gc_scenarios_pass(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            parsec = root / "parsec"
            (parsec / "src").mkdir(parents=True)
            (parsec / "src" / "core.sdr").write_text("", encoding="utf-8")
            gc_bin = root / "ci_bench_gc_bin"
            gc_bin.write_text("", encoding="utf-8")

            def fake_cg(cmd, cwd=None, env=None, timeout=180, label=""):
                base = 1000 if label.startswith("gc_") else 5000
                return {
                    "ir": base,
                    "dr": 0,
                    "dw": 0,
                    "i1mr": 0,
                    "d1mr": 50,
                    "d1mw": 0,
                    "ilmr": 2,
                    "dlmr": 8,
                    "dlmw": 0,
                    "llmr": 10,
                }

            with (
                mock.patch.object(rec, "detect_valgrind_version", return_value="valgrind-3.22.0"),
                mock.patch.object(rec, "run_cachegrind", side_effect=fake_cg),
            ):
                got = rec.measure_cachegrind(
                    sidra_bin=root / "sidra2",
                    rt_lib=root / "libsidra_runtime.a",
                    sidra_dir=root,
                    parsec_dir=parsec,
                    bench_gc_bin=gc_bin,
                )

        assert got is not None
        self.assertEqual(got["runtime_ir_total"], 4000)
        self.assertEqual(got["runtime_d1mr_total"], 200)
        self.assertEqual(got["runtime_llmr_total"], 40)

    def test_cpu_model_reads_proc_cpuinfo_format(self) -> None:
        fake_cpuinfo = "processor\t: 0\nmodel name\t: AMD EPYC 9V45 96-Core Processor\n"
        with (
            mock.patch.object(rec.sys, "platform", "linux"),
            mock.patch.object(rec.Path, "exists", return_value=True),
            mock.patch.object(rec.Path, "read_text", return_value=fake_cpuinfo),
        ):
            self.assertEqual(rec.detect_cpu_model(), "AMD EPYC 9V45 96-Core Processor")

    def test_format_failure_excerpt_strips_time_and_valgrind_noise(self) -> None:
        stderr = (
            "==1234== Memcheck, a memory error detector\n"
            "/tmp/parsec-src/src/direct.sdr:20:13: error[import]: item 'Reflect' not found in module 'std.eff'\n"
            "  near: Reflect\n"
            "==1234== For lists of detected and suppressed errors, rerun with: -s\n"
            "\tCommand being timed: \"sidra check --no-cache\"\n"
            "\tVoluntary context switches: 12\n"
            "\tExit status: 1\n"
        )
        got = rec.format_failure_excerpt("", stderr)
        self.assertIn("item 'Reflect' not found in module 'std.eff'", got)
        self.assertNotIn("Voluntary context switches", got)
        self.assertNotIn("==1234==", got)

    def test_extract_parsec_lock_rev(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            (root / "sidra.lock").write_text(
                'version = 2\n\n'
                '[[pkg]]\n'
                'name = "json"\n'
                'rev = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"\n\n'
                '[[pkg]]\n'
                'name = "parsec"\n'
                'url = "github.com/sidra-lang/parsec.sdr"\n'
                'rev = "3bd5944e6fbe1625a0cf3e5cec952e5af93942a8"\n',
                encoding="utf-8",
            )
            self.assertEqual(
                rec.extract_parsec_lock_rev(root),
                "3bd5944e6fbe1625a0cf3e5cec952e5af93942a8",
            )

    def test_missing_parsec_metrics(self) -> None:
        ok_entry = {
            "parsec_check_ms": 180.5,
            "cachegrind": {"parsec_check": {"ir": 1}, "parsec_emit": {"ir": 2}},
        }
        self.assertEqual(rec.missing_parsec_metrics(ok_entry, expect_cachegrind=True), [])
        bad_entry = {"parsec_check_ms": None, "cachegrind": {"runtime_ir_total": 10}}
        self.assertEqual(
            rec.missing_parsec_metrics(bad_entry, expect_cachegrind=True),
            ["parsec_check_ms", "cachegrind.parsec_check", "cachegrind.parsec_emit"],
        )
        self.assertEqual(
            rec.missing_parsec_metrics(bad_entry, expect_cachegrind=False),
            ["parsec_check_ms"],
        )


class TestStage0AndTimeBudget(unittest.TestCase):
    def test_stage0_seed_key_supports_lockfile_and_legacy_ll_xz(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td)
            bs = root / "bootstrap"
            bs.mkdir()
            self.assertIsNone(rec.stage0_seed_key(root, "clang 18"))

            legacy = bs / "stage0.ll.xz"
            legacy.write_bytes(b"legacy-seed")
            k_legacy = rec.stage0_seed_key(root, "clang 18")
            self.assertIsNotNone(k_legacy)

            lock = bs / "stage0.json"
            lock.write_text('{"schema_version": 1, "tag": "v0.11.0"}\n', encoding="utf-8")
            k_lock_1 = rec.stage0_seed_key(root, "clang 18")
            self.assertIsNotNone(k_lock_1)
            self.assertNotEqual(k_lock_1, k_legacy)

            lock.write_text('{"schema_version": 1, "tag": "v0.12.0"}\n', encoding="utf-8")
            k_lock_2 = rec.stage0_seed_key(root, "clang 18")
            self.assertNotEqual(k_lock_2, k_lock_1)

    def test_stage0_cache_helpers_noop_safely_without_legacy_objects(self) -> None:
        with tempfile.TemporaryDirectory() as td:
            root = Path(td) / "sidra"
            cache = Path(td) / "cache"
            (root / "bootstrap").mkdir(parents=True)
            (root / "bootstrap" / "stage0.json").write_text('{"tag":"v0.11.0"}\n', encoding="utf-8")
            (root / "build").mkdir(parents=True)
            key = rec.stage0_seed_key(root, "clang 18")
            self.assertFalse(rec.restore_stage0_cache(root, cache, key))
            rec.save_stage0_cache(root, cache, key)
            self.assertFalse(cache.exists())

    def test_should_stop_for_time_budget(self) -> None:
        self.assertFalse(rec.should_stop_for_time_budget(elapsed_s=9999.0, budget_minutes=0.0, processed_count=5))
        self.assertFalse(rec.should_stop_for_time_budget(elapsed_s=9999.0, budget_minutes=60.0, processed_count=0))
        self.assertFalse(rec.should_stop_for_time_budget(elapsed_s=3599.9, budget_minutes=60.0, processed_count=1))
        self.assertTrue(rec.should_stop_for_time_budget(elapsed_s=3600.0, budget_minutes=60.0, processed_count=1))
        self.assertTrue(rec.should_stop_for_time_budget(elapsed_s=4200.0, budget_minutes=60.0, processed_count=3))


if __name__ == "__main__":
    unittest.main()
