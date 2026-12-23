#!/usr/bin/env python3
"""Generate romi-index.json for the PyLean (CPython 3.15.2) ROMI Language Pack.

Pure Python stdlib (no PyYAML, no Lean execution). Reads:
  - lean/PyLean/**/*.lean (import graph, definitions, props, registry entries)
  - coverage/registry.tsv (all registered entries)
  - coverage/methods/*.tsv (CPython function inventory)
  - coverage/review/*.tsv (independent FAITHFUL / HOLLOW verdicts)
  - coverage/SOURCE_COMMIT, coverage/difftest-migrating.txt
  - bugs/*.yaml (confirmed bug metadata)
  - difftest/*_diff.py (area differential test presence)
"""

from __future__ import annotations

import argparse
import csv
import json
import re
import subprocess
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean"
PYLEAN_DIR = LEAN_DIR / "PyLean"
COVERAGE_DIR = ROOT / "coverage"
METHODS_DIR = COVERAGE_DIR / "methods"
REVIEW_DIR = COVERAGE_DIR / "review"
BUGS_DIR = ROOT / "bugs"
DIFFTEST_DIR = ROOT / "difftest"

CORE_MODULES = {"PyLean.Core", "PyLean.DiffCore", "PyLean.Registry"}
BARREL_MODULES = {"PyLean", "PyLean.All"}
STOP_WORDS = {
    "Prop", "Type", "Sort", "Nat", "Int", "Bool", "String", "Char", "List", "Option",
    "Except", "Array", "ByteArray", "UInt8", "UInt16", "UInt32", "UInt64", "Float",
    "Unit", "True", "False", "And", "Or", "Not", "Iff", "Eq", "Ne", "Exists",
    "let", "in", "if", "then", "else", "match", "with", "do", "fun", "return",
    "where", "by", "forall", "some", "none", "ok", "error", "true", "false",
    "Py", "PyExc", "Entry", "Status", "proven", "refuted", "open",
}

IMPORT_RE = re.compile(r"^\s*import\s+([A-Za-z0-9_.]+)")
NAMESPACE_RE = re.compile(r"^\s*namespace\s+([A-Za-z0-9_.]+)")
END_NS_RE = re.compile(r"^\s*end\s+([A-Za-z0-9_.]+)")
DECL_RE = re.compile(
    r"^\s*(?:private\s+|protected\s+|partial\s+|noncomputable\s+)*"
    r"(def|abbrev|structure|inductive)\s+([A-Za-z_][A-Za-z0-9_'.]*)"
)
THM_RE = re.compile(r"^\s*(?:private\s+|protected\s+)*(?:theorem|lemma)\s+[A-Za-z_][A-Za-z0-9_'.]*")
IDENT_RE = re.compile(r"\b([A-Za-z_][A-Za-z0-9_'.]*)\b")
ENTRY_ID_NAMED_RE = re.compile(r'\bid\s*:=\s*"([^"]+)"')
BACKTICK_NAME_RE = re.compile(r"``([A-Za-z0-9_.]+)")
BUG_SOME_RE = re.compile(r'\bbug\s*:=\s*some\s*"([^"]+)"')


def module_area(mod: str, area_set: set[str]) -> str | None:
    if mod in CORE_MODULES:
        return "Core"
    if mod in BARREL_MODULES:
        return None
    parts = mod.split(".")
    if len(parts) >= 2 and parts[0] == "PyLean" and parts[1] in area_set:
        return parts[1]
    return None


def strip_line_comment(line: str) -> str:
    idx = line.find("--")
    if idx == -1:
        return line
    # Rough check to avoid stripping inside double quotes.
    in_str = False
    esc = False
    for i, ch in enumerate(line):
        if esc:
            esc = False
            continue
        if ch == "\\":
            esc = True
        elif ch == '"':
            in_str = not in_str
        elif not in_str and ch == "-" and i + 1 < len(line) and line[i + 1] == "-":
            return line[:i]
    return line


def parse_lean_repo() -> tuple[dict, dict, list, dict, dict]:
    area_names = sorted(
        d.name for d in PYLEAN_DIR.iterdir() if d.is_dir() and not d.name.startswith(".")
    )
    area_set = set(area_names)

    modules: dict[str, dict] = {}
    def_to_mods: dict[str, list[str]] = defaultdict(list)
    prop_bodies: dict[str, list[tuple[str, str]]] = defaultdict(list)
    bad_barrels: list[dict] = []

    lean_files = sorted(PYLEAN_DIR.rglob("*.lean"))
    for path in lean_files:
        rel = path.relative_to(LEAN_DIR)
        mod = ".".join(rel.with_suffix("").parts)
        text = path.read_text(encoding="utf-8")
        lines = text.splitlines()
        area = module_area(mod, area_set)
        imports: list[str] = []
        thms = 0
        defs = 0
        ns_stack: list[str] = []

        for i, raw in enumerate(lines):
            line = strip_line_comment(raw)
            im = IMPORT_RE.match(line)
            if im:
                imp = im.group(1)
                imports.append(imp)
                if len(mod.split(".")) >= 3:
                    src_area = mod.split(".")[1]
                    if imp in BARREL_MODULES:
                        bad_barrels.append({"module": mod, "import": imp})
                    elif imp.startswith("PyLean."):
                        ip = imp.split(".")
                        if len(ip) == 2 and ip[1] in area_set and ip[1] != src_area:
                            bad_barrels.append({"module": mod, "import": imp})
                continue

            nsm = NAMESPACE_RE.match(line)
            if nsm:
                ns_stack.append(nsm.group(1))
                continue
            em = END_NS_RE.match(line)
            if em and ns_stack and ns_stack[-1] == em.group(1):
                ns_stack.pop()
                continue

            if THM_RE.match(line):
                thms += 1
                continue

            dm = DECL_RE.match(line)
            if dm:
                defs += 1
                kind, name = dm.group(1), dm.group(2)
                simple = name.split(".")[-1]
                mods = def_to_mods[simple]
                if mod not in mods:
                    mods.append(mod)
                if ns_stack:
                    fq = ".".join(ns_stack + [name])
                    fq_mods = def_to_mods[fq]
                    if mod not in fq_mods:
                        fq_mods.append(mod)
                    def_to_mods[name] = def_to_mods[name] if mod in def_to_mods[name] else def_to_mods[name] + [mod]
                if kind in ("def", "abbrev") and ": Prop" in line:
                    # Capture up to 25 lines or next blank-line + decl
                    body_lines = [line]
                    for j in range(i + 1, min(len(lines), i + 25)):
                        nxt = strip_line_comment(lines[j])
                        if j > i + 1 and (DECL_RE.match(nxt) or THM_RE.match(nxt) or nxt.startswith("def entries")):
                            break
                        body_lines.append(nxt)
                    body = "\n".join(body_lines)
                    prop_bodies[simple].append((mod, body))
                    if ns_stack:
                        prop_bodies[".".join(ns_stack + [name])].append((mod, body))

        base = mod.split(".")[-1]
        has_registry = "PyLean.Registry" in imports
        has_diff = (
            "PyLean.DiffCore" in imports
            or base == "Diff"
            or bool(re.match(r"^Diff\d+$", base))
        )
        is_props_or_refute = any(k in base for k in ("Props", "Refute", "Findings", "Audit"))
        is_model = (
            mod not in BARREL_MODULES
            and mod not in CORE_MODULES
            and len(mod.split(".")) >= 3
            and not has_registry
            and not has_diff
            and not is_props_or_refute
            and (thms <= 5 or "Model" in base or "Spec" in base)
        )
        modules[mod] = {
            "path": str(path.relative_to(ROOT)),
            "area": area,
            "lines": len(lines),
            "imports": imports,
            "has_registry": has_registry,
            "has_diff": has_diff,
            "is_props_or_refute": is_props_or_refute,
            "is_model": is_model,
            "theorem_count": thms,
            "def_count": defs,
        }

    # Include top-level barrel metadata for closure awareness.
    barrel_path = LEAN_DIR / "PyLean.lean"
    if barrel_path.exists():
        b_imports = [
            m.group(1)
            for line in barrel_path.read_text(encoding="utf-8").splitlines()
            if (m := IMPORT_RE.match(strip_line_comment(line)))
        ]
        modules["PyLean"] = {
            "path": "lean/PyLean.lean",
            "area": None,
            "lines": len(b_imports),
            "imports": b_imports,
            "has_registry": True,
            "has_diff": True,
            "is_props_or_refute": False,
            "is_model": False,
            "theorem_count": 0,
            "def_count": 0,
        }

    # Compute area adjacency & cycle-safe closures.
    area_direct: dict[str, set[str]] = {a: set() for a in ["Core"] + area_names}
    for mod, info in modules.items():
        src_area = info["area"]
        if src_area is None:
            continue
        for imp in info["imports"]:
            dst_area = module_area(imp, area_set)
            if dst_area is not None and dst_area != src_area:
                area_direct[src_area].add(dst_area)

    area_deps: dict[str, list[str]] = {}
    for a in ["Core"] + area_names:
        visited: set[str] = set()
        stack = list(area_direct[a])
        while stack:
            cur = stack.pop()
            if cur == a or cur in visited:
                continue
            visited.add(cur)
            stack.extend(area_direct.get(cur, ()))
        area_deps[a] = sorted(visited)

    return modules, def_to_mods, bad_barrels, prop_bodies, {
        "area_names": area_names,
        "area_set": area_set,
        "area_deps": area_deps,
    }


def module_closure(mod: str, modules: dict) -> set[str]:
    visited: set[str] = set()
    stack = [mod]
    while stack:
        cur = stack.pop()
        if cur in visited or cur not in modules:
            continue
        visited.add(cur)
        for imp in modules[cur]["imports"]:
            if imp.startswith("PyLean") and imp in modules:
                stack.append(imp)
    return visited


def classify_hygiene(closure: set[str], modules: dict) -> str:
    if any(m in BARREL_MODULES for m in closure):
        return "pulls_barrel"
    if any(modules[m]["has_registry"] for m in closure):
        return "pulls_registry"
    if any(modules[m]["has_diff"] for m in closure):
        return "pulls_diff"
    if any(modules[m]["is_props_or_refute"] for m in closure):
        return "pulls_props"
    return "clean"


def parse_registry_tsv() -> dict[str, dict]:
    reg: dict[str, dict] = {}
    for line in (COVERAGE_DIR / "registry.tsv").read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        parts = line.split("\t")
        if len(parts) != 4:
            continue
        eid, status, src_file, fns = parts
        reg[eid] = {
            "id": eid,
            "status": status,
            "file": src_file,
            "fns": [f for f in fns.split(",") if f],
        }
    return reg


def locate_registry_entries(reg_ids: set[str], modules: dict) -> dict[str, dict]:
    """Locate every registry entry id in lean/PyLean/**/*.lean (named or positional)."""
    found: dict[str, dict] = {}

    # Build a quick literal matcher scoped to known registry IDs.
    # Scanning quoted literals per file is fast and avoids false matches in comments/bugs.
    quoted_re = re.compile(r'"([A-Za-z0-9_.:-]+)"')

    # Search files that import PyLean.Registry or define entries first (and fallback to all).
    ordered = sorted(
        (m for m in modules if m.startswith("PyLean.") and m != "PyLean.All"),
        key=lambda m: (
            0 if modules[m]["has_registry"] else 1,
            0 if m.count(".") == 2 else 1,
            m,
        ),
    )

    for mod in ordered:
        path = ROOT / modules[mod]["path"]
        text = path.read_text(encoding="utf-8")
        if '"' not in text:
            continue
        id_prefixes = re.findall(r'\bid\s*:=\s*"([^"]+)"\s*\+\+', text)
        hits: list[tuple[int, int, str, int]] = []  # (start, end, eid, priority)
        for qm in quoted_re.finditer(text):
            raw_lit = qm.group(1)
            eid: str | None = None
            if raw_lit in reg_ids:
                eid = raw_lit
            else:
                for pref in id_prefixes:
                    cand = pref + raw_lit
                    if cand in reg_ids:
                        eid = cand
                        break
            if eid is None:
                continue
            start, end = qm.start(), qm.end()
            prefix = text[max(0, start - 32):start]
            # Skip bug := some "id" and notes := "...".
            if re.search(r"\bbug\s*:=\s*some\s+$", prefix):
                continue
            if re.search(r"\bnotes\s*:=\s*$", prefix):
                continue
            if re.search(r"\bid\s*:=\s*$", prefix):
                prio = 0
            else:
                # Positional entry constructor call: line starts with indent + optional helper/ctor + "id"
                line_start = text.rfind("\n", 0, start) + 1
                line_before = text[line_start:start]
                if re.match(r"^\s*(?:\{\s*)?(?:[A-Za-z_][A-Za-z0-9_.]*\s+)+$", line_before):
                    # Skip `some "id"` or `:= "id"` (other field values)
                    if ":=" in line_before or re.search(r"\bsome\s+$", line_before):
                        continue
                    prio = 1
                elif re.match(r"^\s*(?:\[\s*|\(\s*|,\s*)?$", line_before):
                    prio = 2
                else:
                    continue
            hits.append((start, end, eid, prio))

        if not hits:
            continue

        # Sort by file offset so span stops at the next hit.
        hits.sort(key=lambda x: x[0])
        for idx, (start, end, eid, prio) in enumerate(hits):
            if eid in found and found[eid]["_prio"] <= prio:
                continue
            span_end = min(len(text), end + 900)
            if idx + 1 < len(hits):
                span_end = min(span_end, hits[idx + 1][0])
            span = text[end:span_end]

            pm = re.search(r"\bprop\s*:=\s*``([A-Za-z0-9_.]+)", span)
            if pm:
                prop_name = pm.group(1)
            else:
                bm = BACKTICK_NAME_RE.search(span)
                prop_name = bm.group(1) if bm else None

            bugm = BUG_SOME_RE.search(span)
            bug_id = bugm.group(1) if bugm else None
            if bug_id is None:
                line_start = text.rfind("\n", 0, start) + 1
                if re.match(r"^\s*re\s+$", text[line_start:start]):
                    rm = re.match(r'\s*"([^"]+)"', span)
                    if rm:
                        bug_id = rm.group(1)

            found[eid] = {
                "reg_module": mod,
                "area": modules[mod]["area"],
                "prop": prop_name,
                "bug": bug_id,
                "_prio": prio,
            }

    for v in found.values():
        v.pop("_prio", None)
    return found


def parse_bugs() -> tuple[dict[str, dict], dict[tuple[str, str], list[str]], dict[str, list[str]]]:
    bugs: dict[str, dict] = {}
    by_file_fn: dict[tuple[str, str], list[str]] = defaultdict(list)
    by_fn: dict[str, list[str]] = defaultdict(list)

    for path in sorted(BUGS_DIR.glob("*.yaml")):
        data: dict[str, object] = {}
        lines = path.read_text(encoding="utf-8", errors="replace").splitlines()
        cur_list_key: str | None = None
        in_block_scalar = False
        for line in lines:
            if in_block_scalar:
                if line and not line[0].isspace():
                    in_block_scalar = False
                else:
                    continue
            if cur_list_key is not None:
                lm = re.match(r"^\s+-\s+(.*)$", line)
                if lm:
                    val = lm.group(1).strip().strip('"').strip("'")
                    data.setdefault(cur_list_key, []).append(val)  # type: ignore[union-attr]
                    continue
                elif line.strip() == "":
                    continue
                else:
                    cur_list_key = None

            km = re.match(r"^([a-z_]+):\s*(.*)$", line)
            if not km:
                continue
            key, val = km.group(1), km.group(2).strip()
            if key not in ("id", "priority", "kind", "module", "files", "functions"):
                if val in ("|", ">", "|-", ">-"):
                    in_block_scalar = True
                continue
            if val == "":
                cur_list_key = key
                data[key] = []
            elif val.startswith("[") and val.endswith("]"):
                inner = val[1:-1].strip()
                items = [x.strip().strip('"').strip("'") for x in inner.split(",") if x.strip()] if inner else []
                data[key] = items
            else:
                data[key] = val.strip('"').strip("'")

        bid = str(data.get("id") or path.stem)
        files = [str(f) for f in (data.get("files") if isinstance(data.get("files"), list) else [])]
        funcs = [str(fn) for fn in (data.get("functions") if isinstance(data.get("functions"), list) else [])]
        bugs[bid] = {
            "id": bid,
            "priority": data.get("priority"),
            "kind": data.get("kind"),
            "module": data.get("module"),
            "files": files,
            "functions": funcs,
        }
        for f in files:
            for fn in funcs:
                by_file_fn[(f, fn)].append(bid)
                by_file_fn[(f, fn.split(".")[-1])].append(bid)
        for fn in funcs:
            by_fn[fn].append(bid)
            by_fn[fn.split(".")[-1]].append(bid)
    return bugs, by_file_fn, by_fn


def read_tsv(path: Path) -> list[dict[str, str]]:
    with path.open(encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))


def read_reviews() -> dict[tuple[str, str], str]:
    verdicts: dict[tuple[str, str], str] = {}
    if not REVIEW_DIR.exists():
        return verdicts
    for path in sorted(REVIEW_DIR.glob("*.tsv")):
        for row in read_tsv(path):
            verdicts[(row["file"], row["line"])] = row["verdict"]
    return verdicts


def difftest_areas(area_names: list[str]) -> set[str]:
    migrating_path = COVERAGE_DIR / "difftest-migrating.txt"
    migrating = set(migrating_path.read_text(encoding="utf-8").split()) if migrating_path.exists() else set()
    scripts = [p.name for p in DIFFTEST_DIR.glob("*.py") if p.name != "common.py" and p.name not in migrating]
    covered: set[str] = set()
    for area in area_names:
        low = area.lower()
        aliases = [low]
        if low.endswith("mod"):
            aliases.append(low[:-3])
        if any(any(s.startswith(al + "_") or s == f"{al}.py" for al in aliases) for s in scripts):
            covered.add(area)
    return covered


def symbol_key(src_file: str, name: str) -> str:
    if src_file.startswith("Lib/") and src_file.endswith(".py"):
        mod = src_file[4:-3].replace("/", ".")
        if mod.endswith(".__init__"):
            mod = mod[:-9]
        return f"{mod}.{name}"
    if src_file.startswith("Grammar/"):
        return f"grammar:{src_file}::{name}"
    return f"c:{src_file}::{name}"


def resolve_lean_module(
    entry_infos: list[dict],
    src_file: str,
    modules: dict,
    def_to_mods: dict[str, list[str]],
    prop_bodies: dict[str, list[tuple[str, str]]],
    closures: dict[str, set[str]],
    hygienes: dict[str, str],
) -> tuple[str | None, list[str], list[str], list[str]]:
    """Return (lean_module, lean_defs, prop_modules, lemma_modules)."""
    if not entry_infos:
        return None, [], [], []

    areas = [ei["area"] for ei in entry_infos if ei.get("area")]
    primary_area = Counter(areas).most_common(1)[0][0] if areas else None

    prop_names: list[str] = []
    prop_mods: list[str] = []
    referenced_idents: Counter[str] = Counter()

    for ei in entry_infos:
        p = ei.get("prop")
        if not p:
            continue
        simple = p.split(".")[-1]
        prop_names.append(p)
        matches = prop_bodies.get(p) or prop_bodies.get(simple) or []
        # Prefer definition in same area.
        same_area = [mb for mb in matches if modules.get(mb[0], {}).get("area") == ei.get("area")]
        chosen = same_area or matches
        for pmod, body in chosen[:2]:
            if pmod not in prop_mods:
                prop_mods.append(pmod)
            for ident in IDENT_RE.findall(body):
                if ident in STOP_WORDS or ident == simple or len(ident) < 2:
                    continue
                referenced_idents[ident] += 1

    # Score candidate non-props/non-registry/non-diff modules in primary_area.
    file_stem = Path(src_file).stem.lower().replace("_", "")
    model_scores: Counter[str] = Counter()
    model_defs: dict[str, set[str]] = defaultdict(set)

    for ident, weight in referenced_idents.items():
        simple = ident.split(".")[-1]
        cand_mods = def_to_mods.get(ident) or def_to_mods.get(simple) or []
        for cm in cand_mods:
            minfo = modules.get(cm)
            if not minfo or minfo["area"] != primary_area:
                continue
            if minfo["has_registry"] or minfo["has_diff"] or minfo["is_props_or_refute"]:
                continue
            model_scores[cm] += weight
            model_defs[cm].add(simple)

    # Fallback: pick a pure model module in primary_area.
    def cand_rank(m: str) -> tuple:
        hyg = hygienes[m]
        hyg_rank = 0 if hyg == "clean" else (1 if hyg == "pulls_props" else 2)
        base = m.split(".")[-1].lower()
        stem_match = 0 if (file_stem and (file_stem in base or base in file_stem)) else 1
        is_model_file = 0 if ("model" in base or modules[m]["is_model"]) else 1
        return (hyg_rank, -model_scores[m], stem_match, is_model_file, len(closures[m]), m)

    lean_mod: str | None = None
    if model_scores:
        lean_mod = min(model_scores.keys(), key=cand_rank)
    elif primary_area:
        area_models = [
            m for m, info in modules.items()
            if info["area"] == primary_area
            and not info["has_registry"]
            and not info["has_diff"]
            and not info["is_props_or_refute"]
        ]
        if area_models:
            lean_mod = min(area_models, key=cand_rank)
        elif prop_mods:
            lean_mod = prop_mods[0]
        else:
            lean_mod = entry_infos[0]["reg_module"]

    lean_defs = sorted(model_defs.get(lean_mod, set()))[:12] if lean_mod else []

    # Candidate lemma modules in same area with clean closures.
    lemma_mods: list[str] = []
    if primary_area:
        for m, info in sorted(modules.items()):
            if info["area"] != primary_area:
                continue
            base = m.split(".")[-1]
            if any(k in base for k in ("Lemmas", "Basic", "Spec")) and "Props" not in base:
                if hygienes[m] == "clean" and m != lean_mod:
                    lemma_mods.append(m)
    lemma_mods = lemma_mods[:6]

    return lean_mod, lean_defs, sorted(set(prop_mods))[:6], lemma_mods


def get_git_sha() -> str:
    try:
        return subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=ROOT, text=True
        ).strip()
    except Exception:
        return "unknown"


def main() -> None:
    ap = argparse.ArgumentParser(description="Generate romi-index.json for PyLean")
    ap.add_argument("--out", type=Path, default=ROOT / "romi-index.json")
    ap.add_argument("--pretty", action="store_true", help="Pretty-print JSON with indent=2")
    args = ap.parse_args()

    modules, def_to_mods, bad_barrels, prop_bodies, area_meta = parse_lean_repo()
    area_names = area_meta["area_names"]
    area_set = area_meta["area_set"]
    area_deps = area_meta["area_deps"]

    # Precompute closures & hygiene for all modules once.
    closures: dict[str, set[str]] = {}
    hygienes: dict[str, str] = {}
    for m in modules:
        cl = module_closure(m, modules)
        closures[m] = cl
        hygienes[m] = classify_hygiene(cl, modules)

    reg_tsv = parse_registry_tsv()
    reg_loc = locate_registry_entries(set(reg_tsv.keys()), modules)
    bugs, bugs_by_file_fn, bugs_by_fn = parse_bugs()
    reviews = read_reviews()
    diff_areas = difftest_areas(area_names)

    # Assemble areas metadata.
    areas_out: dict[str, dict] = {}
    for a in ["Core"] + area_names:
        amods = sorted(m for m, info in modules.items() if info["area"] == a)
        model_mods = sorted(
            m for m in amods if modules[m]["is_model"] and hygienes[m] == "clean"
        )
        if a == "Core":
            model_mods = sorted(CORE_MODULES)
        areas_out[a] = {
            "module_count": len(amods),
            "model_modules": model_mods,
            "deps": area_deps[a],
            "has_difftest": a in diff_areas,
        }

    symbols: dict[str, dict] = {}
    verdict_counts = Counter()
    hygiene_counts = Counter()

    for mpath in sorted(METHODS_DIR.glob("*.tsv")):
        for row in read_tsv(mpath):
            if row.get("status") != "modelled":
                continue
            src_file = row["file"]
            line_s = row["line"]
            endline_s = row["endline"]
            name = row["name"]
            entry_ids = [e for e in row.get("entry", "").split(",") if e]
            entry_infos = [reg_loc[eid] for eid in entry_ids if eid in reg_loc]

            lean_mod, lean_defs, prop_mods, lemma_mods = resolve_lean_module(
                entry_infos, src_file, modules, def_to_mods, prop_bodies, closures, hygienes
            )
            if lean_mod is None:
                continue

            cl = closures[lean_mod]
            req_areas = sorted(
                {
                    a
                    for m in cl
                    if (a := module_area(m, area_set)) is not None
                }
            )
            if "Core" not in req_areas and "PyLean.Core" in cl:
                req_areas = ["Core"] + req_areas

            hyg = hygienes[lean_mod]
            hygiene_counts[hyg] += 1

            verdict = reviews.get((src_file, line_s), "UNREVIEWED")
            if verdict not in ("FAITHFUL", "HOLLOW"):
                verdict = "UNREVIEWED"
            verdict_counts[verdict] += 1

            known_bugs: set[str] = set()
            for ei in entry_infos:
                if ei.get("bug") and ei["bug"] in bugs:
                    known_bugs.add(ei["bug"])
            for bid in bugs_by_file_fn.get((src_file, name), ()):
                known_bugs.add(bid)
            for bid in bugs_by_file_fn.get((src_file, name.split(".")[-1]), ()):
                known_bugs.add(bid)

            area = modules[lean_mod]["area"]
            key = symbol_key(src_file, name)
            if key in symbols:
                key = f"{key}@{line_s}"

            rec = {
                "source_file": src_file,
                "lines": [int(line_s), int(endline_s)],
                "area": area,
                "lean_module": lean_mod,
                "lean_defs": lean_defs,
                "prop_modules": prop_mods,
                "lemma_modules": lemma_mods,
                "required_areas": req_areas,
                "import_hygiene": hyg,
                "review_status": verdict,
                "diff_verified": area in diff_areas,
                "known_bugs": sorted(known_bugs),
                "registry_entries": entry_ids,
            }
            symbols[key] = rec

    upstream_commit = (COVERAGE_DIR / "SOURCE_COMMIT").read_text(encoding="utf-8").strip()
    lean_toolchain = (LEAN_DIR / "lean-toolchain").read_text(encoding="utf-8").strip()

    index = {
        "schema_version": 1,
        "pack_id": "python",
        "runtime_version": "3.15.2",
        "upstream_commit": upstream_commit,
        "pack_commit": get_git_sha(),
        "lean_toolchain": lean_toolchain,
        "stats": {
            "total_indexed_symbols": len(symbols),
            "faithful_symbols": verdict_counts["FAITHFUL"],
            "hollow_symbols": verdict_counts["HOLLOW"],
            "unreviewed_symbols": verdict_counts["UNREVIEWED"],
            "registry_entries_total": len(reg_tsv),
            "registry_entries_resolved": len(reg_loc),
            "areas_count": len(areas_out),
            "bug_records_count": len(bugs),
            "import_hygiene": dict(sorted(hygiene_counts.items())),
            "bad_barrel_imports": bad_barrels,
        },
        "areas": areas_out,
        "symbols": dict(sorted(symbols.items())),
    }

    if args.pretty:
        payload = json.dumps(index, indent=2, sort_keys=False) + "\n"
    else:
        payload = json.dumps(index, separators=(",", ":"), sort_keys=False) + "\n"
    args.out.write_text(payload, encoding="utf-8")

    size_mb = args.out.stat().st_size / (1024 * 1024)
    st = index["stats"]
    print(
        f"Wrote {args.out.name} ({size_mb:.2f} MB): "
        f"{st['total_indexed_symbols']} symbols "
        f"(FAITHFUL={st['faithful_symbols']}, HOLLOW={st['hollow_symbols']}, "
        f"UNREVIEWED={st['unreviewed_symbols']}), "
        f"registry={st['registry_entries_resolved']}/{st['registry_entries_total']}, "
        f"areas={st['areas_count']}, bugs={st['bug_records_count']}, "
        f"hygiene={st['import_hygiene']}, bad_barrels={len(bad_barrels)}"
    )


if __name__ == "__main__":
    main()
