#!/usr/bin/env python3
"""Option C per-area .olean cache manager for the PyLean ROMI Language Pack.

Subcommands:
  plan  [--out manifest.json]
        Inspect lean/PyLean/ import graph, partition into Core + areas, compute
        cycle-safe transitive deps, and verify no area imports PyLean / PyLean.All.

  pack  --build-dir lean/.lake/build/lib/lean --out-dir dist
        [--format zst|gz] [--git-sha SHA] [--arch ARCH] [--toolchain TC]
        [--upload --repo nanoman657/python-formalization]
        Build deterministic per-area tarballs (.olean + .ilean), write
        cache-manifest.json (+ .sha256), and optionally upload to GitHub Releases.

  sync  --manifest PATH_OR_URL --areas A1,A2,... --dest DEST
        [--base-url DIR_OR_URL]
        Resolve cycle-safe transitive closure (always including Core), fetch only
        required tarballs, strictly verify SHA-256 before extraction, guard against
        path traversal, and extract into DEST.
"""

from __future__ import annotations

import argparse
import hashlib
import io
import json
import os
import platform
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean"
PYLEAN_DIR = LEAN_DIR / "PyLean"

CORE_MODULES = {"PyLean.Core", "PyLean.DiffCore", "PyLean.Registry"}
BARREL_MODULES = {"PyLean", "PyLean.All"}
IMPORT_RE = re.compile(r"^\s*import\s+([A-Za-z0-9_.]+)")


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def get_git_sha() -> str:
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=ROOT, text=True
        ).strip()
    except Exception:
        return "unknown"


def get_toolchain() -> str:
    tc = LEAN_DIR / "lean-toolchain"
    return tc.read_text(encoding="utf-8").strip() if tc.exists() else "unknown"


def scan_partitions() -> tuple[dict[str, list[str]], dict[str, list[str]], list[tuple[str, str]]]:
    """Return (area_modules, area_deps, barrel_violations)."""
    area_names = sorted(
        d.name for d in PYLEAN_DIR.iterdir() if d.is_dir() and not d.name.startswith(".")
    )
    area_set = set(area_names)
    partitions: dict[str, list[str]] = {a: [] for a in ["Core"] + area_names}
    imports_by_mod: dict[str, list[str]] = {}
    mod_to_area: dict[str, str] = {}
    violations: list[tuple[str, str]] = []

    for path in sorted(PYLEAN_DIR.rglob("*.lean")):
        rel = path.relative_to(LEAN_DIR)
        mod = ".".join(rel.with_suffix("").parts)
        if mod in BARREL_MODULES:
            continue
        if mod in CORE_MODULES:
            area = "Core"
        else:
            parts = mod.split(".")
            if len(parts) >= 2 and parts[0] == "PyLean" and parts[1] in area_set:
                area = parts[1]
            else:
                continue
        partitions[area].append(mod)
        mod_to_area[mod] = area
        imps: list[str] = []
        for line in path.read_text(encoding="utf-8").splitlines():
            m = IMPORT_RE.match(line)
            if not m:
                continue
            imp = m.group(1)
            imps.append(imp)
            if imp in BARREL_MODULES:
                violations.append((mod, imp))
        imports_by_mod[mod] = imps

    # Build direct area adjacency graph.
    direct: dict[str, set[str]] = {a: set() for a in partitions}
    for mod, imps in imports_by_mod.items():
        src = mod_to_area[mod]
        for imp in imps:
            dst = mod_to_area.get(imp)
            if dst is not None and dst != src:
                direct[src].add(dst)

    # Cycle-safe transitive closure per area.
    deps: dict[str, list[str]] = {}
    for a in sorted(partitions):
        visited: set[str] = set()
        stack = list(direct[a])
        while stack:
            cur = stack.pop()
            if cur == a or cur in visited:
                continue
            visited.add(cur)
            stack.extend(direct.get(cur, ()))
        deps[a] = sorted(visited)

    return partitions, deps, violations


def module_artifact_paths(build_dir: Path, mod: str) -> list[Path]:
    rel = Path(*mod.split("."))
    found: list[Path] = []
    for ext in (".olean", ".ilean"):
        p = build_dir / rel.with_suffix(ext)
        if p.exists():
            found.append(p)
    return found


def create_tarball(build_dir: Path, files: list[Path], out_path: Path, fmt: str) -> None:
    rel_files = sorted(f.relative_to(build_dir) for f in files)
    if fmt == "gz":
        with tarfile.open(out_path, "w:gz", compresslevel=6) as tf:
            for rf in rel_files:
                info = tf.gettarinfo(str(build_dir / rf), arcname=rf.as_posix())
                info.uid = 0
                info.gid = 0
                info.uname = ""
                info.gname = ""
                info.mtime = 0
                with (build_dir / rf).open("rb") as fh:
                    tf.addfile(info, fh)
    elif fmt == "zst":
        zstd_bin = shutil.which("zstd")
        if zstd_bin is None:
            raise RuntimeError(
                "zstd CLI not found on PATH; install zstd or pass --format gz"
            )
        with out_path.open("wb") as out_f:
            zproc = subprocess.Popen(
                [zstd_bin, "-q", "-T0", "-c"],
                stdin=subprocess.PIPE,
                stdout=out_f,
            )
            assert zproc.stdin is not None
            try:
                with tarfile.open(fileobj=zproc.stdin, mode="w|") as tf:
                    for rf in rel_files:
                        info = tf.gettarinfo(str(build_dir / rf), arcname=rf.as_posix())
                        info.uid = 0
                        info.gid = 0
                        info.uname = ""
                        info.gname = ""
                        info.mtime = 0
                        with (build_dir / rf).open("rb") as fh:
                            tf.addfile(info, fh)
            finally:
                zproc.stdin.close()
            rc = zproc.wait()
            if rc != 0:
                raise RuntimeError(f"zstd exited with status {rc}")
    else:
        raise ValueError(f"unsupported archive format: {fmt!r}")


def extract_tarball_safe(archive_path: Path, dest: Path, fmt: str) -> list[str]:
    dest.mkdir(parents=True, exist_ok=True)
    dest_resolved = dest.resolve()
    extracted: list[str] = []

    def handle_tar(tf: tarfile.TarFile) -> None:
        members = tf.getmembers()
        for m in members:
            if m.issym() or m.islnk() or m.isdev():
                raise ValueError(f"unsafe tar entry type: {m.name!r}")
            mp = Path(m.name)
            if mp.is_absolute() or ".." in mp.parts:
                raise ValueError(f"path traversal detected in tar entry: {m.name!r}")
            target = (dest_resolved / mp).resolve()
            if target != dest_resolved and dest_resolved not in target.parents:
                raise ValueError(f"tar entry escapes destination: {m.name!r}")
        for m in members:
            tf.extract(m, path=dest_resolved, filter="data")
            if m.isfile():
                extracted.append(m.name)

    if fmt == "gz":
        with tarfile.open(archive_path, "r:gz") as tf:
            handle_tar(tf)
    elif fmt == "zst":
        zstd_bin = shutil.which("zstd")
        if zstd_bin is None:
            raise RuntimeError("zstd CLI not found on PATH; cannot extract .tar.zst")
        data = subprocess.check_output([zstd_bin, "-d", "-c", str(archive_path)])
        with tarfile.open(fileobj=io.BytesIO(data), mode="r:") as tf:
            handle_tar(tf)
    else:
        raise ValueError(f"unsupported archive format: {fmt!r}")
    return extracted


def is_url(ref: str) -> bool:
    return urllib.parse.urlparse(ref).scheme in ("http", "https", "file")


def fetch_bytes(ref: str) -> bytes:
    if is_url(ref):
        with urllib.request.urlopen(ref) as resp:
            return resp.read()
    return Path(ref).read_bytes()


def join_base(base: str, filename: str) -> str:
    if is_url(base):
        return base.rstrip("/") + "/" + filename
    return str(Path(base) / filename)


def resolve_area_closure(requested: list[str], manifest_areas: dict[str, dict]) -> list[str]:
    unknown = [a for a in requested if a not in manifest_areas]
    if unknown:
        raise ValueError(f"unknown area(s) in manifest: {unknown}")
    visited: set[str] = set()
    stack = list(requested)
    if "Core" in manifest_areas:
        stack.append("Core")
    while stack:
        cur = stack.pop()
        if cur in visited:
            continue
        visited.add(cur)
        for dep in manifest_areas[cur].get("deps", ()):
            if dep in manifest_areas and dep not in visited:
                stack.append(dep)
    return sorted(visited)


def cmd_plan(args: argparse.Namespace) -> int:
    partitions, deps, violations = scan_partitions()
    if violations:
        for mod, imp in violations:
            print(f"ERROR: barrel import violation: {mod} imports {imp}", file=sys.stderr)
        return 1

    print(f"Partitions: {len(partitions)} (Core + {len(partitions) - 1} areas)")
    print(f"{'Area':18s} | {'Mods':>4s} | {'Transitive Deps'}")
    for a in sorted(partitions):
        print(f"{a:18s} | {len(partitions[a]):4d} | {', '.join(deps[a]) or '(none)'}")

    if args.out:
        manifest = {
            "schema_version": 1,
            "pack_id": "python",
            "package_name": "PyLean",
            "toolchain": get_toolchain(),
            "git_sha": get_git_sha(),
            "arch": platform.machine(),
            "format": "zst",
            "dry_run": True,
            "areas": {
                a: {
                    "filename": f"area-{a}.tar.zst",
                    "module_count": len(partitions[a]),
                    "deps": deps[a],
                }
                for a in sorted(partitions)
            },
        }
        args.out.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
        print(f"Wrote dry-run manifest to {args.out}")
    return 0


def cmd_pack(args: argparse.Namespace) -> int:
    build_dir: Path = args.build_dir.resolve()
    out_dir: Path = args.out_dir.resolve()
    if not build_dir.exists():
        print(f"error: build directory not found: {build_dir}", file=sys.stderr)
        return 1

    partitions, deps, violations = scan_partitions()
    if violations:
        for mod, imp in violations:
            print(f"ERROR: barrel import violation: {mod} imports {imp}", file=sys.stderr)
        return 1

    fmt = args.format
    if fmt == "auto":
        fmt = "zst" if shutil.which("zstd") else "gz"
    if fmt == "zst" and shutil.which("zstd") is None:
        print("error: zstd CLI not found on PATH; install zstd or pass --format gz", file=sys.stderr)
        return 1

    out_dir.mkdir(parents=True, exist_ok=True)
    git_sha = args.git_sha or get_git_sha()
    arch = args.arch or platform.machine()
    toolchain = args.toolchain or get_toolchain()

    packed_areas: dict[str, dict] = {}
    asset_paths: list[Path] = []
    for area in sorted(partitions):
        files: list[Path] = []
        mods_present = 0
        for mod in partitions[area]:
            arts = module_artifact_paths(build_dir, mod)
            if arts:
                mods_present += 1
                files.extend(arts)
        if not files:
            continue
        filename = f"area-{area}.tar.{fmt}"
        archive_path = out_dir / filename
        create_tarball(build_dir, files, archive_path, fmt)
        digest = sha256_file(archive_path)
        size_bytes = archive_path.stat().st_size
        packed_areas[area] = {
            "filename": filename,
            "sha256": digest,
            "size_bytes": size_bytes,
            "deps": [d for d in deps[area]],
            "module_count": mods_present,
            "file_count": len(files),
        }
        asset_paths.append(archive_path)

    if not packed_areas:
        print(f"error: no .olean/.ilean files found under {build_dir}", file=sys.stderr)
        return 1

    # Filter deps to areas that were actually packed (keeps partial test trees clean).
    for info in packed_areas.values():
        info["deps"] = [d for d in info["deps"] if d in packed_areas]

    manifest = {
        "schema_version": 1,
        "pack_id": "python",
        "package_name": "PyLean",
        "toolchain": toolchain,
        "git_sha": git_sha,
        "arch": arch,
        "format": fmt,
        "areas": packed_areas,
    }
    manifest_path = out_dir / "cache-manifest.json"
    manifest_path.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    manifest_sha = sha256_file(manifest_path)
    sha_path = out_dir / "cache-manifest.json.sha256"
    sha_path.write_text(f"{manifest_sha}  cache-manifest.json\n", encoding="utf-8")
    asset_paths.extend([manifest_path, sha_path])

    print(f"Packed {len(packed_areas)} area(s) ({fmt}) into {out_dir}")

    if args.upload:
        short_sha = git_sha[:12]
        tag = f"cache-{short_sha}"
        repo = args.repo
        check = subprocess.run(
            ["gh", "release", "view", tag, "-R", repo],
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        if check.returncode != 0:
            subprocess.check_call([
                "gh", "release", "create", tag, "-R", repo,
                "--title", f"PyLean .olean cache ({short_sha})",
                "--notes", f"Per-area precompiled .olean/.ilean cache ({toolchain}, {arch}, {fmt}) for commit {git_sha}.",
            ])
        subprocess.check_call([
            "gh", "release", "upload", tag, "-R", repo, "--clobber",
            *[str(p) for p in asset_paths],
        ])
        print(f"Uploaded {len(asset_paths)} assets to release {tag} on {repo}")
    return 0


def cmd_sync(args: argparse.Namespace) -> int:
    manifest_ref: str = args.manifest
    try:
        manifest_bytes = fetch_bytes(manifest_ref)
        manifest = json.loads(manifest_bytes.decode("utf-8"))
    except Exception as exc:
        print(f"error: failed to load manifest {manifest_ref}: {exc}", file=sys.stderr)
        return 1

    manifest_areas: dict[str, dict] = manifest["areas"]
    fmt = manifest.get("format", "zst")
    requested = [a.strip() for a in args.areas.split(",") if a.strip()]
    if not requested:
        requested = ["Core"]

    try:
        to_fetch = resolve_area_closure(requested, manifest_areas)
    except ValueError as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1

    if args.base_url:
        base = args.base_url
    elif is_url(manifest_ref):
        base = manifest_ref.rsplit("/", 1)[0]
    else:
        base = str(Path(manifest_ref).resolve().parent)

    dest: Path = args.dest.resolve()
    total_files = 0
    with tempfile.TemporaryDirectory(prefix="romi-sync-") as tmp:
        tmp_dir = Path(tmp)
        for area in to_fetch:
            info = manifest_areas[area]
            filename = info["filename"]
            expected_sha = info["sha256"]
            src = join_base(base, filename)
            local_tar = tmp_dir / filename
            try:
                data = fetch_bytes(src)
            except Exception as exc:
                print(f"error: failed to fetch {src}: {exc}", file=sys.stderr)
                return 1
            local_tar.write_bytes(data)
            actual_sha = sha256_file(local_tar)
            if actual_sha != expected_sha:
                print(
                    f"error: SHA-256 mismatch for {filename}: "
                    f"expected {expected_sha}, got {actual_sha}",
                    file=sys.stderr,
                )
                return 1
            try:
                files = extract_tarball_safe(local_tar, dest, fmt)
            except Exception as exc:
                print(f"error: failed to extract {filename}: {exc}", file=sys.stderr)
                return 1
            total_files += len(files)

    print(f"Synced {len(to_fetch)} area(s) ({', '.join(to_fetch)}), {total_files} file(s) -> {dest}")
    return 0


def main() -> None:
    ap = argparse.ArgumentParser(description="Option C per-area .olean cache manager for PyLean")
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_plan = sub.add_parser("plan", help="Inspect partitions, deps, and barrel hygiene")
    p_plan.add_argument("--out", type=Path, default=None)
    p_plan.set_defaults(func=cmd_plan)

    p_pack = sub.add_parser("pack", help="Pack per-area .olean/.ilean tarballs and manifest")
    p_pack.add_argument("--build-dir", type=Path, required=True)
    p_pack.add_argument("--out-dir", type=Path, required=True)
    p_pack.add_argument("--format", choices=["auto", "zst", "gz"], default="auto")
    p_pack.add_argument("--git-sha", default=None)
    p_pack.add_argument("--arch", default=None)
    p_pack.add_argument("--toolchain", default=None)
    p_pack.add_argument("--upload", action="store_true")
    p_pack.add_argument("--repo", default="nanoman657/python-formalization")
    p_pack.set_defaults(func=cmd_pack)

    p_sync = sub.add_parser("sync", help="Fetch, verify SHA-256, and extract selected areas")
    p_sync.add_argument("--manifest", required=True)
    p_sync.add_argument("--areas", required=True, help="Comma-separated area names")
    p_sync.add_argument("--dest", type=Path, required=True)
    p_sync.add_argument("--base-url", default=None)
    p_sync.set_defaults(func=cmd_sync)

    args = ap.parse_args()
    sys.exit(args.func(args))


if __name__ == "__main__":
    main()
