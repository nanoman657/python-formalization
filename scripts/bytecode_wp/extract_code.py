#!/usr/bin/env python3
"""CPython 3.15.2 Bytecode-to-Lean extractor.

Compiles CPython 3.15.2 stdlib modules directly into exact `PyLean.Bytecode.Code`
data structures (preserving inline `.CACHE` entries 1:1 with `co_code`, exact
constants, names, localsplusnames, exceptiontable, and SHA-256 source-span tags).

Must be executed with CPython 3.15.2 (`/home/antigravity/py315/bin/python3`).

usage:
  extract_code.py --encodings-lean OUT.lean [--repo REPO] [--pylib PYLIB]
  extract_code.py --module Lib/foo.py --funcs fn1,fn2 --out OUT.lean [--repo REPO] [--pylib PYLIB]
"""
import argparse
import ast
import csv
import dis
import hashlib
import os
import re
import struct
import sys
import types

if sys.version_info[:2] != (3, 15):
    sys.exit(f"error: requires Python 3.15.x, got {sys.version.split()[0]}")

DEFAULT_PYLIB = "/home/antigravity/py315/lib/python3.15"


def find_repo_root():
    here = os.path.dirname(os.path.abspath(__file__))
    return os.path.abspath(os.path.join(here, "..", ".."))


def lean_str(s: str) -> str:
    out = ['"']
    for ch in s:
        if ch == "\\":
            out.append("\\\\")
        elif ch == '"':
            out.append('\\"')
        elif ch == "\n":
            out.append("\\n")
        elif ch == "\r":
            out.append("\\r")
        elif ch == "\t":
            out.append("\\t")
        elif ord(ch) < 32 or ord(ch) == 127:
            out.append(f"\\x{ord(ch):02x}")
        else:
            out.append(ch)
    out.append('"')
    return "".join(out)


def lean_arr(elems, indent=""):
    if not elems:
        return "#[]"
    return "#[" + ", ".join(elems) + "]"


def lean_val(c, heap_param=None):
    """Render an immediate constant as a `PyLean.Bytecode.Val` expression.
    If `c` is a non-immediate constant (tuple/frozenset/slice/code) and
    `heap_param` is provided, return `heap_param(c)`.
    """
    if c is None:
        return ".none"
    if c is Ellipsis:
        return ".ellipsis"
    if c is True:
        return ".bool true"
    if c is False:
        return ".bool false"
    if isinstance(c, int):
        return f".int ({c})"
    if isinstance(c, float):
        bits = struct.unpack("<Q", struct.pack("<d", c))[0]
        return f".float (UInt64.ofNat {bits})"
    if isinstance(c, str):
        return f".str {lean_str(c)}"
    if isinstance(c, bytes):
        bs = ", ".join(str(b) for b in c)
        return f".bytes [{bs}]"
    if heap_param is not None:
        return heap_param(c)
    raise TypeError(f"Unsupported non-immediate constant in Lean Val literal: {type(c)}: {c!r}")


def load_op_table(repo_root: str):
    path = os.path.join(repo_root, "lean", "PyLean", "Bytecode", "Opcode.lean")
    txt = open(path, encoding="utf-8").read()
    sec = txt[txt.index("def Op.toNat") : txt.index("def opTable")]
    pairs = re.findall(r"\|\s*\.([A-Z0-9_]+)\s*=>\s*(\d+)", sec)
    by_num = {int(n): name for name, n in pairs}
    for i in range(256):
        py_op = dis.opname[i]
        if not py_op.startswith("<"):
            assert by_num.get(i) == py_op, f"Opcode mismatch at {i}: py={py_op}, lean={by_num.get(i)}"
    return by_num


def code_instrs_lean(co: types.CodeType, op_by_num: dict, per_line: int = 4) -> str:
    raw = co.co_code
    assert len(raw) % 2 == 0
    items = []
    for i in range(0, len(raw), 2):
        op_num, arg = raw[i], raw[i + 1]
        op_name = op_by_num.get(op_num)
        if op_name is None:
            raise ValueError(f"Unknown opcode number {op_num} in {co.co_qualname}")
        items.append(f"{{ op := .{op_name}, arg := {arg} }}")
    if not items:
        return "#[]"
    chunks = []
    for j in range(0, len(items), per_line):
        chunks.append("    " + ", ".join(items[j : j + per_line]))
    return "#[\n" + ",\n".join(chunks) + "\n  ]"


def localsplus_list(co: types.CodeType):
    names = []
    n = 0
    while True:
        try:
            names.append(co._varname_from_oparg(n))
            n += 1
        except (IndexError, ValueError):
            break
    return names


def collect_code_objects(mod_co: types.CodeType):
    by_qual = {}
    stack = [mod_co]
    while stack:
        c = stack.pop()
        if c.co_qualname not in by_qual:
            by_qual[c.co_qualname] = c
        for x in c.co_consts:
            if isinstance(x, types.CodeType):
                stack.append(x)
    return by_qual


def render_code_literal(co: types.CodeType, op_by_num: dict, heap_consts=None) -> str:
    """Render a `PyLean.Bytecode.Code` literal. `heap_consts` maps const index -> Lean expr."""
    heap_consts = heap_consts or {}
    c_exprs = []
    for idx, c in enumerate(co.co_consts):
        if idx in heap_consts:
            c_exprs.append(heap_consts[idx])
        else:
            c_exprs.append(lean_val(c))
    lplus = localsplus_list(co)
    exct = [str(b) for b in co.co_exceptiontable]
    fields = [
        f"name := {lean_str(co.co_name)}",
        f"qualname := {lean_str(co.co_qualname)}",
        f"flags := {co.co_flags}",
        f"argcount := {co.co_argcount}",
        f"posonlyargcount := {co.co_posonlyargcount}",
        f"kwonlyargcount := {co.co_kwonlyargcount}",
        f"nlocalsplus := {len(lplus)}",
        f"ncellvars := {len(co.co_cellvars)}",
        f"nfreevars := {len(co.co_freevars)}",
        f"stacksize := {co.co_stacksize}",
        f"consts := {lean_arr(c_exprs)}",
        f"names := {lean_arr([lean_str(n) for n in co.co_names])}",
        f"localsplusnames := {lean_arr([lean_str(n) for n in lplus])}",
        f"instrs := {code_instrs_lean(co, op_by_num)}",
        f"exceptiontable := {lean_arr(exct)}",
    ]
    return "{\n  " + "\n  ".join(fields) + "\n}"


def compute_span_sha256(src_lines, start_line, end_line):
    span = "\n".join(src_lines[start_line - 1 : end_line])
    return hashlib.sha256(span.encode("utf-8")).hexdigest()


def lean_ident(s: str) -> str:
    return re.sub(r"[^A-Za-z0-9_]", "_", s)


def extract_encodings(out_path: str, repo_root: str, pylib: str, op_by_num: dict):
    enc_dir = os.path.join(pylib, "encodings")
    py_files = sorted(f for f in os.listdir(enc_dir) if f.endswith(".py"))

    codecs_data = []
    for fn in py_files:
        mod = fn[:-3]
        py_path = os.path.join(enc_dir, fn)
        src = open(py_path, encoding="utf-8").read()
        if not ("codecs.charmap_encode" in src and "decoding_table =" in src):
            continue

        tsv_path = os.path.join(repo_root, "coverage", "methods", f"Lib__encodings__{mod}.py.tsv")
        assert os.path.isfile(tsv_path), f"Missing TSV {tsv_path}"
        rows = list(csv.DictReader(open(tsv_path, encoding="utf-8"), delimiter="\t"))
        src_lines = src.splitlines()
        row_sha = {r["name"]: compute_span_sha256(src_lines, int(r["line"]), int(r["endline"])) for r in rows}
        mod_sha = hashlib.sha256(src.encode("utf-8")).hexdigest()

        # Execute decoding_table length sanity check safely in isolated namespace? No, execute compile only for Code,
        # parse AST for decoding_table literal length + encoding_table/map name.
        co_mod = compile(src, f"Lib/encodings/{mod}.py", "exec")
        by_q = collect_code_objects(co_mod)
        enc_global = "encoding_map" if "encoding_map" in by_q["Codec.encode"].co_names else "encoding_table"
        stream_swapped = by_q["getregentry"].co_names[7] == "StreamWriter"

        # Verify decoding_table constant string length from AST
        tree = ast.parse(src)
        table_str = None
        for node in tree.body:
            if isinstance(node, ast.Assign):
                for t in node.targets:
                    if isinstance(t, ast.Name) and t.id == "decoding_table":
                        table_str = ast.literal_eval(node.value)
        assert isinstance(table_str, str), f"Expected str decoding_table in {mod}"
        undef_cnt = table_str.count("\ufffe")

        codecs_data.append({
            "mod": mod,
            "py_file": f"Lib/encodings/{mod}.py",
            "mod_sha": mod_sha,
            "row_sha": row_sha,
            "enc_global": enc_global,
            "stream_swapped": stream_swapped,
            "by_q": by_q,
            "table_len": len(table_str),
            "defined_cnt": len(table_str) - undef_cnt,
        })

    assert len(codecs_data) == 70, f"Expected 70 charmap encodings, found {len(codecs_data)}"

    # Pick canonical template from first Codec (cp037)
    tmpl = codecs_data[0]["by_q"]

    lines = [
        "import PyLean.Bytecode.State",
        "",
        "/-!",
        "Extracted CPython 3.15.2 bytecode objects and source-span SHA-256 provenance for all",
        "70 `Lib/encodings/*.py` charmap-table codecs (`350` `todo` rows in `coverage/methods/`).",
        "",
        "Generated mechanically by `scripts/bytecode_wp/extract_code.py --encodings-lean`",
        "from `/home/antigravity/py315/lib/python3.15/encodings/*.py` (Python 3.15.2).",
        "All `.CACHE` inline-cache instructions are preserved verbatim from `co_code`.",
        "-/",
        "",
        "namespace PyLean.Bytecode.Encodings",
        "",
        "open PyLean.Bytecode",
        "",
        "/-- Provenance + extracted bytecode bundle for one `Lib/encodings/<name>.py` charmap codec. -/",
        "structure CharmapCodecEntry where",
        "  modName : String",
        "  pyFile : String",
        "  fileSha256 : String",
        "  encodeSha256 : String",
        "  decodeSha256 : String",
        "  incEncodeSha256 : String",
        "  incDecodeSha256 : String",
        "  getregentrySha256 : String",
        "  encGlobal : String",
        "  streamSwapped : Bool",
        "  tableLen : Nat",
        "  definedCount : Nat",
        "  codeEncode : Code",
        "  codeDecode : Code",
        "  codeIncEncode : Code",
        "  codeIncDecode : Code",
        "  codeGetRegEntry : Val → Code",
        "",
        "/-- Canonical `Codec.encode` bytecode parameterized only by the encoding table global name. -/",
        "def mkCodecEncodeCode (encGlobal : String) : Code :=",
        render_code_literal(tmpl["Codec.encode"], op_by_num).replace(
            f'names := #["codecs", "charmap_encode", "{codecs_data[0]["enc_global"]}"]',
            'names := #["codecs", "charmap_encode", encGlobal]',
        ),
        "",
        "/-- Canonical `Codec.decode` bytecode (identical across all 70 charmap encodings). -/",
        "def canonicalCodecDecodeCode : Code :=",
        render_code_literal(tmpl["Codec.decode"], op_by_num),
        "",
        "/-- Canonical `IncrementalEncoder.encode` bytecode parameterized by `encGlobal`. -/",
        "def mkIncEncodeCode (encGlobal : String) : Code :=",
        render_code_literal(tmpl["IncrementalEncoder.encode"], op_by_num).replace(
            f'names := #["codecs", "charmap_encode", "errors", "{codecs_data[0]["enc_global"]}"]',
            'names := #["codecs", "charmap_encode", "errors", encGlobal]',
        ),
        "",
        "/-- Canonical `IncrementalDecoder.decode` bytecode (identical across all 70 charmap encodings). -/",
        "def canonicalIncDecodeCode : Code :=",
        render_code_literal(tmpl["IncrementalDecoder.decode"], op_by_num),
        "",
        "/-- Canonical `getregentry` bytecode parameterized by `modName`, `streamSwapped`, and the",
        "heap-allocated keyword-names tuple `kwRef` for `CALL_KW 7`. -/",
        "def mkGetRegEntryCode (modName : String) (streamSwapped : Bool) (kwRef : Val) : Code :=",
        render_code_literal(tmpl["getregentry"], op_by_num, heap_consts={1: "kwRef"}).replace(
            f'consts := #[.str {lean_str(codecs_data[0]["mod"])}, kwRef]',
            'consts := #[.str modName, kwRef]',
        ).replace(
            'names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder", "StreamReader", "StreamWriter"]',
            'names := #["codecs", "CodecInfo", "Codec", "encode", "decode", "IncrementalEncoder", "IncrementalDecoder",\n'
            '    if streamSwapped then "StreamWriter" else "StreamReader",\n'
            '    if streamSwapped then "StreamReader" else "StreamWriter"]',
        ),
        "",
    ]

    # Emit each codec's directly extracted code objects (independent of mk* template!)
    entry_names = []
    for item in codecs_data:
        ident = "entry_" + lean_ident(item["mod"])
        entry_names.append(ident)
        bq = item["by_q"]
        # Emit direct extracted literals for verification against canonical template
        lines.append(f"def {ident} : CharmapCodecEntry where")
        lines.append(f"  modName := {lean_str(item['mod'])}")
        lines.append(f"  pyFile := {lean_str(item['py_file'])}")
        lines.append(f"  fileSha256 := {lean_str(item['mod_sha'])}")
        lines.append(f"  encodeSha256 := {lean_str(item['row_sha']['Codec.encode'])}")
        lines.append(f"  decodeSha256 := {lean_str(item['row_sha']['Codec.decode'])}")
        lines.append(f"  incEncodeSha256 := {lean_str(item['row_sha']['IncrementalEncoder.encode'])}")
        lines.append(f"  incDecodeSha256 := {lean_str(item['row_sha']['IncrementalDecoder.decode'])}")
        lines.append(f"  getregentrySha256 := {lean_str(item['row_sha']['getregentry'])}")
        lines.append(f"  encGlobal := {lean_str(item['enc_global'])}")
        lines.append(f"  streamSwapped := {'true' if item['stream_swapped'] else 'false'}")
        lines.append(f"  tableLen := {item['table_len']}")
        lines.append(f"  definedCount := {item['defined_cnt']}")
        lines.append("  codeEncode := " + render_code_literal(bq["Codec.encode"], op_by_num).replace("\n", "\n    "))
        lines.append("  codeDecode := " + render_code_literal(bq["Codec.decode"], op_by_num).replace("\n", "\n    "))
        lines.append("  codeIncEncode := " + render_code_literal(bq["IncrementalEncoder.encode"], op_by_num).replace("\n", "\n    "))
        lines.append("  codeIncDecode := " + render_code_literal(bq["IncrementalDecoder.decode"], op_by_num).replace("\n", "\n    "))
        lines.append("  codeGetRegEntry := fun kwRef => " + render_code_literal(bq["getregentry"], op_by_num, heap_consts={1: "kwRef"}).replace("\n", "\n    "))
        lines.append("")

    lines.append("/-- All 70 CPython 3.15.2 `Lib/encodings/` charmap-table codecs (`350` functions). -/")
    lines.append("def allCharmapCodecs : List CharmapCodecEntry := [")
    lines.append("  " + ", ".join(entry_names))
    lines.append("]")
    lines.append("")
    lines.append("theorem allCharmapCodecs_length : allCharmapCodecs.length = 70 := by decide")
    lines.append("")
    lines.append("end PyLean.Bytecode.Encodings")
    lines.append("")

    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    print(f"Wrote {out_path} with {len(codecs_data)} codecs ({len(codecs_data)*5} functions).")


def extract_modules(specs, out_path: str, ns: str, repo_root: str, pylib: str, op_by_num: dict):
    out_lines = [
        "import PyLean.Bytecode.State",
        "",
        "/-!",
        "Extracted CPython 3.15.2 bytecode objects from standard library modules.",
        "Generated mechanically by `scripts/bytecode_wp/extract_code.py` (Python 3.15.2).",
        "-/",
        "",
        f"namespace {ns}",
        "",
        "open PyLean.Bytecode",
        "",
    ]

    total = 0
    for module_rel, func_names in specs:
        rel_sub = module_rel[4:] if module_rel.startswith("Lib/") else module_rel
        py_path = os.path.join(pylib, rel_sub)
        assert os.path.isfile(py_path), f"Missing Python source: {py_path}"
        src = open(py_path, encoding="utf-8").read()
        src_lines = src.splitlines()
        co_mod = compile(src, f"Lib/{rel_sub}", "exec")
        by_q = collect_code_objects(co_mod)

        tsv_name = "Lib__" + rel_sub.replace("/", "__") + ".tsv"
        tsv_path = os.path.join(repo_root, "coverage", "methods", tsv_name)
        tsv_rows = {}
        if os.path.isfile(tsv_path):
            for r in csv.DictReader(open(tsv_path, encoding="utf-8"), delimiter="\t"):
                tsv_rows[r["name"]] = r

        for spec in func_names:
            # Allow prefix:qualname like colorsys_v:_v or just qualname
            if ":" in spec:
                alias, q = spec.split(":", 1)
            else:
                alias, q = lean_ident(spec), spec
            co = by_q.get(q)
            assert co is not None, f"Function `{q}` not found in `Lib/{rel_sub}`. Available: {sorted(by_q.keys())[:20]}"
            heap_idx = {}
            heap_params = []
            for idx, c in enumerate(co.co_consts):
                try:
                    lean_val(c)
                except TypeError:
                    pname = f"const{idx}"
                    heap_idx[idx] = pname
                    heap_params.append((pname, repr(c)))

            row = tsv_rows.get(q)
            if row:
                sha = compute_span_sha256(src_lines, int(row["line"]), int(row["endline"]))
                out_lines.append(f"/-- `Lib/{rel_sub}:{row['line']}-{row['endline']}` (`{q}`, status={row['status']}, sha256={sha}). -/")
                out_lines.append(f"def {alias}_sha256 : String := {lean_str(sha)}")
            else:
                out_lines.append(f"/-- `Lib/{rel_sub}` (`{q}`, firstlineno={co.co_firstlineno}). -/")
            sig_params = "".join(f" ({p} : Val)" for p, _ in heap_params)
            out_lines.append(f"def {alias}_code{sig_params} : Code :=")
            out_lines.append(render_code_literal(co, op_by_num, heap_consts=heap_idx))
            out_lines.append("")
            total += 1

    out_lines.append(f"end {ns}")
    out_lines.append("")
    os.makedirs(os.path.dirname(out_path), exist_ok=True)
    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(out_lines))
    print(f"Wrote {total} code objects across {len(specs)} module(s) to {out_path}.")


def main():
    ap = argparse.ArgumentParser(description="Extract CPython 3.15.2 bytecode objects to Lean.")
    ap.add_argument("--encodings-lean", help="Write all 70 charmap encodings to this Lean file.")
    ap.add_argument("--module", help="Extract functions from a Lib/ module (e.g. Lib/colorsys.py).")
    ap.add_argument("--funcs", help="Comma-separated qualnames (or alias:qualname) to extract.")
    ap.add_argument("--item", action="append", nargs=2, metavar=("MODULE", "FUNCS"),
                    help="Repeatable (MODULE, comma-separated FUNCS) for multi-module output.")
    ap.add_argument("--out", help="Output Lean file for --module / --item.")
    ap.add_argument("--namespace", default="PyLean.Bytecode.Demo", help="Lean namespace for --module / --item.")
    ap.add_argument("--repo", default=None, help="Repository root containing lean/ and coverage/.")
    ap.add_argument("--pylib", default=DEFAULT_PYLIB, help="Path to CPython 3.15.2 Lib directory.")
    args = ap.parse_args()

    repo = os.path.abspath(args.repo or find_repo_root())
    op_by_num = load_op_table(repo)

    if args.encodings_lean:
        extract_encodings(args.encodings_lean, repo, args.pylib, op_by_num)
    elif args.out and (args.item or (args.module and args.funcs)):
        specs = []
        if args.module and args.funcs:
            specs.append((args.module, [x.strip() for x in args.funcs.split(",") if x.strip()]))
        if args.item:
            for mod_rel, flist in args.item:
                specs.append((mod_rel, [x.strip() for x in flist.split(",") if x.strip()]))
        extract_modules(specs, args.out, args.namespace, repo, args.pylib, op_by_num)
    else:
        ap.error("Specify either --encodings-lean or (--out with --item or --module/--funcs)")



if __name__ == "__main__":
    main()
