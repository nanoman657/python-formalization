#!/usr/bin/env python3
"""Pure-Python unit and end-to-end verification tests for the PyLean ROMI Language Pack."""

from __future__ import annotations

import json
import subprocess
import sys
import tempfile
import textwrap
import tomllib
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PYTHON = sys.executable


class TestRomiPyLeanPack(unittest.TestCase):
    def test_manifest_valid(self) -> None:
        manifest_path = ROOT / "romi-pack.toml"
        self.assertTrue(manifest_path.exists(), "romi-pack.toml missing")
        data = tomllib.loads(manifest_path.read_text(encoding="utf-8"))

        self.assertEqual(data["schema_version"], 1)
        self.assertEqual(data["pack"]["id"], "python")
        self.assertEqual(data["pack"]["runtime_version"], "3.15.2")
        source_commit = (ROOT / "coverage" / "SOURCE_COMMIT").read_text(encoding="utf-8").strip()
        self.assertEqual(data["pack"]["upstream_commit"], source_commit)

        self.assertEqual(data["lean"]["package_name"], "PyLean")
        self.assertTrue((ROOT / data["lean"]["lean_dir"]).is_dir())
        self.assertTrue((ROOT / data["lean"]["toolchain_file"]).is_file())

        cache = data["cache"]
        self.assertEqual(cache["mode"], "per-area")
        self.assertEqual(cache["format"], "zst")
        self.assertIn("{git_sha}", cache["manifest_url_template"])
        self.assertIn("{git_sha}", cache["area_url_template"])
        self.assertIn("{filename}", cache["area_url_template"])

        prompts = data["prompts"]
        self.assertTrue((ROOT / prompts["language_pitfalls"]).is_file())
        self.assertTrue((ROOT / prompts["review_addendum"]).is_file())

        for key in ("gen_index", "extract", "diff_runner", "pack_cache"):
            script = ROOT / data["adapters"][key][1]
            self.assertTrue(script.is_file(), f"adapter script missing: {script}")

    def test_index_integrity(self) -> None:
        idx_path = ROOT / "romi-index.json"
        self.assertTrue(idx_path.exists(), "romi-index.json missing")
        idx = json.loads(idx_path.read_text(encoding="utf-8"))

        self.assertEqual(idx["schema_version"], 1)
        self.assertEqual(idx["pack_id"], "python")
        self.assertEqual(idx["runtime_version"], "3.15.2")
        self.assertLess(idx_path.stat().st_size, 10 * 1024 * 1024)

        stats = idx["stats"]
        ratio = stats["registry_entries_resolved"] / stats["registry_entries_total"]
        self.assertGreaterEqual(ratio, 0.98, f"low registry resolution: {ratio:.4f}")
        self.assertGreaterEqual(stats["faithful_symbols"], 3500)
        self.assertEqual(stats["areas_count"], 29)

        areas = idx["areas"]
        self.assertIn("Core", areas)
        lean_root = ROOT / "lean"
        bugs_dir = ROOT / "bugs"
        existing_bugs = {p.stem for p in bugs_dir.glob("*.yaml")}

        seen_rangeslice_model = False
        seen_ipaddress_model = False
        for sym, info in idx["symbols"].items():
            mod_file = lean_root / Path(*info["lean_module"].split(".")).with_suffix(".lean")
            self.assertTrue(mod_file.is_file(), f"{sym}: missing lean_module file {mod_file}")
            for req in info["required_areas"]:
                self.assertIn(req, areas, f"{sym}: unknown required_area {req}")
            for bid in info["known_bugs"]:
                self.assertIn(bid, existing_bugs, f"{sym}: unknown bug id {bid}")
            if info["lean_module"] == "PyLean.RangeSlice.Model":
                seen_rangeslice_model = True
                self.assertEqual(info["required_areas"], ["Core", "RangeSlice"])
            if info["lean_module"] == "PyLean.Ipaddress.Model":
                seen_ipaddress_model = True
                self.assertEqual(info["required_areas"], ["Core", "Ipaddress"])

        self.assertTrue(seen_rangeslice_model, "expected RangeSlice.Model symbol in index")
        self.assertTrue(seen_ipaddress_model, "expected Ipaddress.Model symbol in index")

    def test_extract_adapter(self) -> None:
        code = textwrap.dedent(
            """\
            import ipaddress
            from datetime import date
            from decimal import Decimal

            def helper(x: int) -> int:
                return x + 1

            def check_network(cidr_a: str, cidr_b: str, iso_day: str, amount: str) -> tuple[bool, int]:
                \"\"\"Check overlap, parse ISO date, and quantize a Decimal.\"\"\"
                net_a = ipaddress.IPv4Network(cidr_a)
                net_b = ipaddress.IPv4Network(cidr_b)
                _day = date.fromisoformat(iso_day)
                _amt = Decimal(amount).quantize(Decimal("0.01"))
                return net_a.overlaps(net_b), helper(1)
            """
        )
        with tempfile.TemporaryDirectory() as tmp:
            py_file = Path(tmp) / "sample.py"
            py_file.write_text(code, encoding="utf-8")
            proc = subprocess.run(
                [PYTHON, str(ROOT / "adapters" / "extract.py"), f"{py_file}::check_network"],
                capture_output=True,
                text=True,
                check=True,
            )
            out = json.loads(proc.stdout)

        self.assertEqual(out["start_line"], 8)
        self.assertEqual(out["end_line"], 14)
        self.assertEqual(out["docstring"], "Check overlap, parse ISO date, and quantize a Decimal.")
        self.assertEqual(out["local_helpers"], ["helper"])
        self.assertIn("Core", out["required_areas"])
        self.assertIn("Ipaddress", out["required_areas"])
        self.assertIn("Datetime", out["required_areas"])
        self.assertIn("Decimal", out["required_areas"])
        self.assertIn("PyLean.Ipaddress.Model", out["recommended_imports"])
        matches = out["stdlib_matches"]
        self.assertIn("*.overlaps", matches)
        self.assertEqual(matches["*.overlaps"]["review_status"], "FAITHFUL")
        self.assertIn("datetime.date.fromisoformat", matches)
        self.assertTrue(any("quantize" in k for k in matches), f"missing quantize in {list(matches)}")

    def test_diff_runner_adapter(self) -> None:
        code = textwrap.dedent(
            """\
            def div_mod(a: int, b: int, scale: int = 1) -> int:
                if a < 0:
                    raise ValueError("negative a")
                return (a // b) * scale

            class Counter:
                def __init__(self, start: int = 0) -> None:
                    self.start = start

                def add(self, delta: int) -> int:
                    return self.start + delta
            """
        )
        with tempfile.TemporaryDirectory() as tmp:
            py_file = Path(tmp) / "target.py"
            py_file.write_text(code, encoding="utf-8")

            cases = [
                {"args": [7, 2]},
                {"args": [7, 2], "kwargs": {"scale": 3}},
                {"args": [1, 0]},
                {"args": [-1, 2]},
            ]
            proc = subprocess.run(
                [PYTHON, str(ROOT / "adapters" / "diff_runner.py"), "--target", f"{py_file}::div_mod"],
                input="\n".join(json.dumps(c) for c in cases) + "\n",
                capture_output=True,
                text=True,
                check=True,
            )
            res = [json.loads(line) for line in proc.stdout.splitlines()]
            self.assertEqual(res[0], {"ok": 3})
            self.assertEqual(res[1], {"ok": 9})
            self.assertEqual(res[2]["exc"], "ZeroDivisionError")
            self.assertEqual(res[3], {"exc": "ValueError", "msg": "negative a"})

            mcases = [{"init_args": [10], "args": [5]}]
            mproc = subprocess.run(
                [PYTHON, str(ROOT / "adapters" / "diff_runner.py"), "--target", f"{py_file}::Counter.add"],
                input="\n".join(json.dumps(c) for c in mcases) + "\n",
                capture_output=True,
                text=True,
                check=True,
            )
            mres = [json.loads(line) for line in mproc.stdout.splitlines()]
            self.assertEqual(mres, [{"ok": 15}])

    def test_pack_cache_plan_and_roundtrip(self) -> None:
        pack_script = str(ROOT / "adapters" / "pack_cache.py")

        # 1. Plan on the real lean/PyLean tree (must pass with 29 partitions).
        plan_proc = subprocess.run(
            [PYTHON, pack_script, "plan"],
            capture_output=True,
            text=True,
            check=True,
        )
        self.assertIn("Partitions: 29 (Core + 28 areas)", plan_proc.stdout)

        # 2. Synthetic pack -> selective sync -> tamper check using gz format.
        sample_mods = {
            "Core": ["PyLean.Core", "PyLean.DiffCore", "PyLean.Registry"],
            "Binary64": ["PyLean.Binary64.Model"],
            "Fractions": ["PyLean.Fractions.Model"],
            "Decimal": ["PyLean.Decimal.Basic"],
            "Ipaddress": ["PyLean.Ipaddress.Model"],
            "JsonMod": ["PyLean.JsonMod.Basic"],
        }
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            build_dir = tmp_path / "build"
            dist_dir = tmp_path / "dist"
            dest_dir = tmp_path / "dest"

            for mods in sample_mods.values():
                for mod in mods:
                    rel = Path(*mod.split("."))
                    for ext in (".olean", ".ilean"):
                        p = build_dir / rel.with_suffix(ext)
                        p.parent.mkdir(parents=True, exist_ok=True)
                        p.write_text(f"dummy {mod}{ext}\n", encoding="utf-8")

            subprocess.run(
                [
                    PYTHON, pack_script, "pack",
                    "--build-dir", str(build_dir),
                    "--out-dir", str(dist_dir),
                    "--format", "gz",
                    "--git-sha", "0123456789abcdef",
                    "--arch", "x86_64",
                ],
                capture_output=True,
                text=True,
                check=True,
            )

            manifest_path = dist_dir / "cache-manifest.json"
            manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
            self.assertEqual(set(manifest["areas"].keys()), set(sample_mods.keys()))

            # Sync only Decimal -> should fetch Decimal's transitive closure (Core, Binary64, Fractions, Decimal),
            # NOT Ipaddress or JsonMod.
            subprocess.run(
                [
                    PYTHON, pack_script, "sync",
                    "--manifest", str(manifest_path),
                    "--areas", "Decimal",
                    "--dest", str(dest_dir),
                ],
                capture_output=True,
                text=True,
                check=True,
            )
            self.assertTrue((dest_dir / "PyLean" / "Core.olean").is_file())
            self.assertTrue((dest_dir / "PyLean" / "Binary64" / "Model.olean").is_file())
            self.assertTrue((dest_dir / "PyLean" / "Fractions" / "Model.olean").is_file())
            self.assertTrue((dest_dir / "PyLean" / "Decimal" / "Basic.olean").is_file())
            self.assertFalse((dest_dir / "PyLean" / "Ipaddress" / "Model.olean").exists())
            self.assertFalse((dest_dir / "PyLean" / "JsonMod" / "Basic.olean").exists())

            # Tamper with area-Decimal.tar.gz -> sync must fail SHA-256 verification.
            tar_path = dist_dir / "area-Decimal.tar.gz"
            raw = bytearray(tar_path.read_bytes())
            raw[-1] ^= 0xFF
            tar_path.write_bytes(bytes(raw))
            bad_dest = tmp_path / "bad_dest"
            bad_proc = subprocess.run(
                [
                    PYTHON, pack_script, "sync",
                    "--manifest", str(manifest_path),
                    "--areas", "Decimal",
                    "--dest", str(bad_dest),
                ],
                capture_output=True,
                text=True,
            )
            self.assertNotEqual(bad_proc.returncode, 0)
            self.assertIn("SHA-256 mismatch", bad_proc.stderr)
            self.assertFalse((bad_dest / "PyLean" / "Decimal" / "Basic.olean").exists())


if __name__ == "__main__":
    unittest.main()
