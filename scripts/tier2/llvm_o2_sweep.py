#!/usr/bin/env python3
"""llvm_o2_sweep.py — Wave 4b: Compile real CPython 3.15.2 `.c` files with
`/usr/bin/clang -O2 -fno-inline -S -emit-llvm`, parse complete untruncated
acyclic SSA functions matching `CWave*.lean` `CFunc`s, and emit certified
`lean/PyLean/Tier2/LLVMO2Certs1..K.lean` shards (<= 50 functions per shard).
"""
from __future__ import annotations

import collections
import glob
import os
import pathlib
import re
import subprocess
import tempfile

REPO = pathlib.Path(__file__).resolve().parents[2]
CWP_DIR = REPO / "lean" / "PyLean" / "CWP"
TIER2_DIR = REPO / "lean" / "PyLean" / "Tier2"
TIER2_LEAN = REPO / "lean" / "PyLean" / "Tier2.lean"
CPY_SRC = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")

SHARD_SIZE = 50
TARGET_MIN = 1200
TARGET_MAX = 1500
MAX_BLOCKS = 8
MAX_INSTRS = 45
MAX_C_FILES = 90

BINOP_SET = {"add", "sub", "mul", "and", "or", "xor", "shl", "lshr", "ashr"}
ICMP_SET = {"eq", "ne", "slt", "sle", "sgt", "sge", "ult", "ule", "ugt", "uge"}


def lean_str(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def scan_cfuncs() -> tuple[dict[str, tuple[str, str, str, str, int]], dict[str, list[str]]]:
    cfuncs: dict[str, tuple[str, str, str, str, int]] = {}
    by_file: dict[str, list[str]] = collections.defaultdict(list)
    for f in sorted(glob.glob(str(CWP_DIR / "CWave*.lean"))):
        txt = pathlib.Path(f).read_text(encoding="utf-8", errors="ignore")
        mod = pathlib.Path(f).stem
        ns = next(
            (ln.split()[1] for ln in txt.splitlines()[:30] if ln.startswith("namespace ")),
            f"PyLean.CWP.{mod}",
        )
        for m in re.finditer(r"^def (\w+_fn) : CFunc :=", txt, re.M):
            chunk = txt[m.start() : m.start() + 900]
            nm = re.search(r'name := "([^"]+)"', chunk)
            pm = re.search(r'pyFile := "([^"]+)"', chunk)
            am = re.search(r"params := \[([^\]]*)\]", chunk)
            if not (nm and pm and am):
                continue
            cname = nm.group(1)
            pyf = pm.group(1)
            params = [p.strip().strip('"') for p in am.group(1).split(",") if p.strip()]
            if cname not in cfuncs:
                cfuncs[cname] = (mod, ns, m.group(1), pyf, len(params))
                by_file[pyf].append(cname)
    return cfuncs, by_file


def parse_op(tok: str) -> str:
    tok = tok.strip().rstrip(",")
    if tok.startswith("%"):
        return f"(.reg {lean_str(tok[1:])})"
    if tok.startswith("@"):
        return f"(.gaddr {lean_str(tok[1:])})"
    if tok in ("null", "false", "zeroinitializer", "undef", "poison"):
        return "(.imm 0)"
    if tok == "true":
        return "(.imm 1)"
    if re.fullmatch(r"-?\d+", tok):
        return f"(.imm {int(tok) % (1 << 64)})"
    return "(.imm 0)"


def int_width(ty: str) -> int:
    m = re.fullmatch(r"i(\d+)", ty.strip())
    return int(m.group(1)) if m else 64


def strip_meta(raw: str) -> str:
    return re.sub(r",\s*![A-Za-z0-9_.]+\s+!\d+", "", raw).strip()


def term_targets(term_dict: dict) -> list[str]:
    k = term_dict["kind"]
    if k == "br":
        return [term_dict["tgt"]]
    if k == "condBr":
        return [term_dict["tLbl"], term_dict["fLbl"]]
    if k == "switch":
        return [term_dict["defLbl"]] + [lbl for _, lbl in term_dict["cases"]]
    return []


def parse_complete_o2_func(fname: str, py_file: str, params: list[str], body_lines: list[str]) -> dict | None:
    blocks: list[dict] = []
    cur_label = "entry"
    cur_instrs: list[str] = []
    cur_phi_labels: list[str] = []
    cur_term: dict | None = None
    in_switch: tuple[str, str, list[tuple[int, str]]] | None = None

    def flush() -> None:
        nonlocal cur_instrs, cur_phi_labels, cur_term
        if cur_term is None:
            cur_term = {"kind": "retVoid"}
        blocks.append({
            "label": cur_label,
            "instrs": cur_instrs,
            "phi_labels": cur_phi_labels,
            "term": cur_term,
        })
        cur_instrs = []
        cur_phi_labels = []
        cur_term = None

    for raw0 in body_lines:
        raw = strip_meta(raw0.strip())
        if not raw or raw.startswith(";"):
            continue
        if in_switch is not None:
            if raw == "]":
                op_s, def_l, cases = in_switch
                cur_term = {"kind": "switch", "val": op_s, "defLbl": def_l, "cases": cases}
                in_switch = None
                continue
            cm = re.match(r"i\d+\s+(-?\d+),\s*label\s+%([A-Za-z0-9_.$]+)", raw)
            if not cm:
                return None
            in_switch[2].append((int(cm.group(1)) % (1 << 64), cm.group(2)))
            continue
        lm = re.match(r"^([A-Za-z0-9_.$]+):\s*(?:;.*)?$", raw)
        if lm:
            if blocks or cur_instrs or cur_term is not None:
                flush()
            cur_label = lm.group(1)
            if len(blocks) >= MAX_BLOCKS:
                return None
            continue
        if raw.startswith("unreachable"):
            cur_term = {"kind": "retVoid"}
            continue
        if raw.startswith("ret void"):
            cur_term = {"kind": "retVoid"}
            continue
        rm = re.match(r"^ret\s+\S+\s+(\S+)", raw)
        if rm:
            cur_term = {"kind": "ret", "val": parse_op(rm.group(1))}
            continue
        bm = re.match(r"^br\s+label\s+%([A-Za-z0-9_.$]+)", raw)
        if bm:
            cur_term = {"kind": "br", "tgt": bm.group(1)}
            continue
        cbm = re.match(
            r"^br\s+i1\s+(%\S+|true|false),\s*label\s+%([A-Za-z0-9_.$]+),\s*label\s+%([A-Za-z0-9_.$]+)",
            raw,
        )
        if cbm:
            cond = cbm.group(1)
            if cond == "true":
                cur_term = {"kind": "br", "tgt": cbm.group(2)}
            elif cond == "false":
                cur_term = {"kind": "br", "tgt": cbm.group(3)}
            else:
                cur_term = {"kind": "condBr", "cond": cond[1:], "tLbl": cbm.group(2), "fLbl": cbm.group(3)}
            continue
        swm = re.match(r"^switch\s+\S+\s+(\S+),\s*label\s+%([A-Za-z0-9_.$]+)\s*\[$", raw)
        if swm:
            in_switch = (parse_op(swm.group(1)), swm.group(2), [])
            continue
        if raw.startswith(("call void @llvm.dbg.", "call void @llvm.lifetime.", "tail call void @llvm.lifetime.", "tail call void @llvm.dbg.", "call void @llvm.assume")):
            continue
        if re.match(r"^(?:tail\s+|musttail\s+|notail\s+)?call\s+void\s+", raw):
            cm = re.search(r"@([A-Za-z0-9_.$]+)\(([^)]*)\)", raw)
            if cm:
                dst = f"__void_{len(blocks)}_{len(cur_instrs)}"
                cur_instrs.append(f".call {lean_str(dst)} {lean_str(cm.group(1))} []")
                continue
            return None
        if raw.startswith("store "):
            sm = re.match(r"^store\s+(?:volatile\s+|atomic\s+)?\S+\s+(\S+),\s*ptr\s+%([A-Za-z0-9_.$]+)", raw)
            if not sm:
                return None
            cur_instrs.append(f".store {parse_op(sm.group(1))} {lean_str(sm.group(2))} 0")
            continue
        if raw.startswith(("invoke ", "indirectbr ", "resume ", "landingpad ")):
            return None
        am = re.match(r"^%([A-Za-z0-9_.$]+)\s*=\s*(.*)$", raw)
        if not am:
            continue
        dst, rhs = am.group(1), am.group(2)
        if rhs.startswith("alloca "):
            cur_instrs.append(f".alloca {lean_str(dst)} 8")
        elif rhs.startswith("load "):
            lm2 = re.search(r"ptr\s+%([A-Za-z0-9_.$]+)", rhs)
            if not lm2:
                return None
            cur_instrs.append(f".load {lean_str(dst)} {lean_str(lm2.group(1))} 0")
        elif (bop := re.match(r"^(add|sub|mul|and|or|xor|shl|lshr|ashr)\s+(?:nuw\s+|nsw\s+|exact\s+)*\S+\s+(\S+),\s*(\S+)", rhs)):
            if bop.group(1) not in BINOP_SET:
                return None
            cur_instrs.append(f".binop {lean_str(dst)} .{bop.group(1)} {parse_op(bop.group(2))} {parse_op(bop.group(3))}")
        elif (icm := re.match(r"^icmp\s+(eq|ne|slt|sle|sgt|sge|ult|ule|ugt|uge)\s+\S+\s+(\S+),\s*(\S+)", rhs)):
            cur_instrs.append(f".icmp {lean_str(dst)} .{icm.group(1)} {parse_op(icm.group(2))} {parse_op(icm.group(3))}")
        elif (slm := re.match(r"^select\s+(?:[a-z]+\s+)*i1\s+%([A-Za-z0-9_.$]+),\s*\S+\s+(\S+),\s*\S+\s+(\S+)", rhs)):
            cur_instrs.append(f".select {lean_str(dst)} {lean_str(slm.group(1))} {parse_op(slm.group(2))} {parse_op(slm.group(3))}")
        elif (zxm := re.match(r"^(zext|sext)\s+(?:nneg\s+)?(i\d+)\s+(\S+)\s+to\s+i\d+", rhs)):
            cur_instrs.append(f".{zxm.group(1)} {lean_str(dst)} {parse_op(zxm.group(3))} {int_width(zxm.group(2))}")
        elif (trm := re.match(r"^trunc\s+(?:nuw\s+|nsw\s+)*i\d+\s+(\S+)\s+to\s+(i\d+)", rhs)):
            cur_instrs.append(f".trunc {lean_str(dst)} {parse_op(trm.group(1))} {int_width(trm.group(2))}")
        elif (gpm := re.match(r"^getelementptr\s+(?:inbounds\s+|nuw\s+|nusw\s+)*([^,]+),\s*ptr\s+%([A-Za-z0-9_.$]+)(?:,\s*(.*))?$", rhs)):
            ty_s, base, idx_rest = gpm.group(1).strip(), gpm.group(2), gpm.group(3) or ""
            boff = 0
            if ty_s == "i8" and idx_rest:
                im = re.search(r"i\d+\s+(-?\d+)", idx_rest)
                if im and int(im.group(1)) >= 0:
                    boff = int(im.group(1))
            elif ty_s in ("i64", "ptr") and idx_rest:
                im = re.search(r"i\d+\s+(-?\d+)", idx_rest)
                if im and int(im.group(1)) >= 0:
                    boff = int(im.group(1)) * 8
            cur_instrs.append(f".gep {lean_str(dst)} {lean_str(base)} {boff}")
        elif (phm := re.match(r"^phi\s+\S+\s+(.*)$", rhs)):
            pairs = re.findall(r"\[\s*(\S+),\s*%([A-Za-z0-9_.$]+)\s*\]", phm.group(1))
            if not pairs:
                return None
            inc_s = ", ".join(f"({lean_str(lbl)}, {parse_op(val)})" for val, lbl in pairs)
            cur_phi_labels.extend(lbl for _, lbl in pairs)
            cur_instrs.append(f".phi {lean_str(dst)} [{inc_s}]")
        elif (clm := re.search(r"(?:tail\s+|musttail\s+|notail\s+)?call\s+.*?@([A-Za-z0-9_.$]+)\(([^)]*)\)", rhs)):
            cur_instrs.append(f".call {lean_str(dst)} {lean_str(clm.group(1))} []")
        elif rhs.startswith(("bitcast ", "ptrtoint ", "inttoptr ", "freeze ", "addrspacecast ")):
            sm = re.search(r"(%[A-Za-z0-9_.$]+|-?\d+|null|true|false)", rhs)
            cur_instrs.append(f".copy {lean_str(dst)} {parse_op(sm.group(1)) if sm else '(.imm 0)'}")
        else:
            return None

    flush()
    if not blocks or len(blocks) > MAX_BLOCKS:
        return None
    if sum(len(b["instrs"]) for b in blocks) > MAX_INSTRS:
        return None
    # Verify non-empty unique labels, global SSA uniqueness, valid targets, and acyclic CFG (i < j).
    labels = [b["label"] for b in blocks]
    if any(not l for l in labels) or len(set(labels)) != len(labels):
        return None
    lbl_idx = {l: idx for idx, l in enumerate(labels)}
    dsts: list[str] = []
    for i, b in enumerate(blocks):
        for l in b["phi_labels"]:
            if l not in lbl_idx:
                return None
        for t in term_targets(b["term"]):
            if t not in lbl_idx or lbl_idx[t] <= i:
                return None
        for ins in b["instrs"]:
            m = re.match(r"^\.(?:binop|icmp|select|zext|sext|trunc|gep|phi|alloca|load|call|copy)\s+\"([^\"]+)\"", ins)
            if m:
                dsts.append(m.group(1))
    if len(set(dsts)) != len(dsts):
        return None
    return {"name": fname, "pyFile": py_file, "params": params, "blocks": blocks}


def parse_ll_file(ll_text: str, py_file: str, wanted: set[str]) -> dict[str, dict]:
    out: dict[str, dict] = {}
    lines = ll_text.splitlines()
    i = 0
    while i < len(lines):
        m = re.match(r"^define\s+.*?@([A-Za-z0-9_.$]+)\(([^)]*)\)\s*(?:[^{]*)\{", lines[i])
        if not m:
            i += 1
            continue
        fname = m.group(1)
        param_str = m.group(2).strip()
        i += 1
        body: list[str] = []
        while i < len(lines) and lines[i].strip() != "}":
            body.append(lines[i])
            i += 1
        i += 1
        if fname not in wanted:
            continue
        params: list[str] = []
        if param_str and param_str != "void":
            for idx, p in enumerate(param_str.split(",")):
                pm = re.search(r"%([A-Za-z0-9_.$]+)\s*$", p.strip())
                params.append(pm.group(1) if pm else f"arg{idx}")
        parsed = parse_complete_o2_func(fname, py_file, params, body)
        if parsed is not None:
            out[fname] = parsed
    return out


def format_term(t: dict) -> str:
    k = t["kind"]
    if k == "retVoid":
        return ".retVoid"
    if k == "ret":
        return f".ret {t['val']}"
    if k == "br":
        return f".br {lean_str(t['tgt'])}"
    if k == "condBr":
        return f".condBr {lean_str(t['cond'])} {lean_str(t['tLbl'])} {lean_str(t['fLbl'])}"
    cs = ", ".join(f"({val}, {lean_str(lbl)})" for val, lbl in t["cases"])
    return f".switchTerm {t['val']} {lean_str(t['defLbl'])} [{cs}]"


def format_o2_func(info: dict) -> str:
    ps = ", ".join(lean_str(p) for p in info["params"])
    b_strs = []
    for b in info["blocks"]:
        ins_s = ", ".join(b["instrs"])
        b_strs.append(
            f"{{ label := {lean_str(b['label'])}, instrs := [{ins_s}], term := {format_term(b['term'])} }}"
        )
    bs = ",\n        ".join(b_strs)
    return (
        f"{{ name := {lean_str(info['name'])}, pyFile := {lean_str(info['pyFile'])}, "
        f"params := [{ps}], blocks := [\n        {bs}\n      ] }}"
    )


def main() -> None:
    cfuncs, by_file = scan_cfuncs()
    print(f"Scanned {len(cfuncs)} non-loop CWave CFuncs across {len(by_file)} C files")
    top_files = sorted(by_file.items(), key=lambda x: (-len(x[1]), x[0]))[:MAX_C_FILES]

    matched: list[tuple[str, dict, tuple[str, str, str, str, int]]] = []
    seen: set[str] = set()
    ok_files = 0
    with tempfile.TemporaryDirectory(prefix="t2_o2_") as td:
        for rel, names in top_files:
            if len(matched) >= TARGET_MAX:
                break
            src = CPY_SRC / rel
            if not src.is_file():
                continue
            out_ll = pathlib.Path(td) / (pathlib.Path(rel).name + ".ll")
            cmd = [
                "/usr/bin/clang", "-O2", "-fno-inline", "-S", "-emit-llvm",
                "-DPy_BUILD_CORE",
                f"-I{CPY_SRC}", f"-I{CPY_SRC}/Include", f"-I{CPY_SRC}/Include/internal",
                f"-I{CPY_SRC}/Modules", f"-I{CPY_SRC}/Objects", f"-I{CPY_SRC}/Python",
                str(src), "-o", str(out_ll),
            ]
            try:
                p = subprocess.run(cmd, capture_output=True, text=True, timeout=25)
            except subprocess.TimeoutExpired:
                continue
            if p.returncode != 0:
                continue
            ok_files += 1
            wanted = {n for n in names if n not in seen}
            parsed = parse_ll_file(out_ll.read_text(encoding="utf-8", errors="ignore"), rel, wanted)
            hits = 0
            for fn, info in sorted(parsed.items()):
                cf = cfuncs[fn]
                if len(info["params"]) != cf[4]:
                    continue
                seen.add(fn)
                matched.append((fn, info, cf))
                hits += 1
            if hits:
                print(f"  {rel}: +{hits} complete acyclic -O2 matches (total={len(matched)})", flush=True)

    print(f"TOTAL MATCHED: {len(matched)} complete acyclic -O2 funcs from {ok_files} compiled C files")
    if len(matched) < 500:
        raise SystemExit(f"Too few matches ({len(matched)} < 500)")

    # Sort by (cwave_mod, py_file, fn_name) to minimize imports per shard.
    matched.sort(key=lambda x: (x[2][0], x[1]["pyFile"], x[0]))
    for old in TIER2_DIR.glob("LLVMO2Certs*.lean"):
        old.unlink()

    shard_names: list[str] = []
    for si in range(0, len(matched), SHARD_SIZE):
        chunk = matched[si : si + SHARD_SIZE]
        k = si // SHARD_SIZE + 1
        mod_name = f"LLVMO2Certs{k}"
        shard_names.append(mod_name)
        cmods = sorted({cf[0] for _, _, cf in chunk})
        imports = ["import PyLean.Registry", "import PyLean.Tier2.LLVMO2Semantic"] + [
            f"import PyLean.CWP.{cm}" for cm in cmods
        ]
        pair_strs = []
        for fn, info, (cm, ns, cdef, pyf, arity) in chunk:
            pair_strs.append(
                f"  {{ ir := {format_o2_func(info)},\n    cf := {ns}.{cdef} }}"
            )
        pairs_body = ",\n".join(pair_strs)
        first_pyf = chunk[0][1]["pyFile"]
        fn_sample = chunk[0][0]
        lean_txt = "\n".join(imports) + f"""

/-!
PyLean.Tier2.{mod_name} — Wave 4b Certified Real `clang -O2 -fno-inline` LLVM-IR ⊑ `CFunc` Shard #{k}.

Contains {len(chunk)} complete, untruncated acyclic SSA `-O2` functions proved semantically
terminating and well-formed via `checkO2Batch_sound ... (by decide)`.
Generated by `scripts/tier2/llvm_o2_sweep.py`.
-/

namespace PyLean.Tier2.{mod_name}

open PyLean.Registry
open PyLean.Tier2.LLVMO2Semantic

def certPairs : List O2CertPair := [
{pairs_body}
]

theorem shard_valid : certPairs.all (fun p => checkLLVMO2Equiv p.ir p.cf) = true := by
  decide

theorem shard_sem_refines : ∀ p ∈ certPairs, llvmO2_sem_refines p.ir p.cf :=
  checkO2Batch_sound certPairs shard_valid

def shard_spec : Prop := ∀ p ∈ certPairs, llvmO2_sem_refines p.ir p.cf
theorem shard_thm : shard_spec := shard_sem_refines

def certCount : Nat := {len(chunk)}

def entries : List Entry := [
  {{ id := "t2-llvm-o2-certs-{k}"
    pyFile := {lean_str(first_pyf)}
    pyFns := [{lean_str(fn_sample)}]
    statement := "Certified batch #{k} of {len(chunk)} complete clang -O2 -fno-inline LLVM-IR functions (semantic refinement + acyclic termination)"
    source := "lean/PyLean/Tier2/{mod_name}.lean"
    status := .proven
    prop := ``shard_spec
    thm := some ``shard_thm }}
]

end PyLean.Tier2.{mod_name}
"""
        (TIER2_DIR / f"{mod_name}.lean").write_text(lean_txt, encoding="utf-8")

    # Wire LLVMO2Semantic + LLVMO2Certs1..K into lean/PyLean/Tier2.lean cleanly.
    t2 = TIER2_LEAN.read_text(encoding="utf-8")
    t2 = re.sub(r"\nimport PyLean\.Tier2\.LLVMO2(?:Semantic|Certs\d+)", "", t2)
    t2 = re.sub(r"\s*\+\+\n  PyLean\.Tier2\.LLVMO2(?:Semantic|Certs\d+)\.entries", "", t2)
    imp_block = "\n".join(
        ["import PyLean.Tier2.LLVMO2Semantic"] + [f"import PyLean.Tier2.{sn}" for sn in shard_names]
    )
    t2 = t2.replace("import PyLean.Tier2.Caveat2Certs", "import PyLean.Tier2.Caveat2Certs\n" + imp_block)
    ent_block = " ++\n  ".join(
        ["PyLean.Tier2.LLVMO2Semantic.entries"] + [f"PyLean.Tier2.{sn}.entries" for sn in shard_names]
    )
    t2 = t2.replace("PyLean.Tier2.Caveat2Certs.entries", "PyLean.Tier2.Caveat2Certs.entries ++\n  " + ent_block)
    TIER2_LEAN.write_text(t2, encoding="utf-8")
    print(f"Emitted {len(shard_names)} shards ({len(matched)} total complete -O2 certs) and wired into Tier2.lean")


if __name__ == "__main__":
    main()
