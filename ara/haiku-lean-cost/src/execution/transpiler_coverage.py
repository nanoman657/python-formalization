# Grounding: reconstructed
"""How much of the pure-Python 'todo' coverage rows could a syntax-directed Python->Lean mirror transpiler reach?

Reconstructed after the first (inline) run was lost with its session; the class
definitions below are my best reconstruction of that run and were NOT tuned to hit
the earlier figures (earlier: basic syntax 72% rows / 47% lines; self-contained
25% / 10%; loose subset 98% rows).

usage: python3 -I transpiler_coverage.py COVERAGE_METHODS_DIR PY_LIB_DIR
A row is the function whose `def` starts at the tsv line. Rows are classified by the
AST node types in the body:
  basic          only assignments, if/for/while, return, simple expressions and subscripts
  self-contained basic AND every call is a builtin or a common str/list/dict/bytes method,
                 i.e. needs no model of another project function
  loose          basic plus try/with/comprehensions/yield/lambda/f-strings/starred/await
"""
import ast, builtins, csv, os, sys

BASIC = {ast.Module, ast.FunctionDef, ast.AsyncFunctionDef, ast.arguments, ast.arg, ast.Assign, ast.AugAssign, ast.AnnAssign,
         ast.If, ast.For, ast.While, ast.Return, ast.Expr, ast.Pass, ast.Break, ast.Continue, ast.Raise, ast.Assert,
         ast.BinOp, ast.BoolOp, ast.UnaryOp, ast.Compare, ast.Call, ast.keyword, ast.Attribute, ast.Subscript, ast.Slice,
         ast.Name, ast.Constant, ast.Tuple, ast.List, ast.Dict, ast.Set, ast.IfExp, ast.Load, ast.Store, ast.Del, ast.Delete}
BASIC |= {t for n, t in vars(ast).items() if isinstance(t, type) and issubclass(t, (ast.operator, ast.boolop, ast.unaryop, ast.cmpop))}
LOOSE = BASIC | {ast.Try, ast.ExceptHandler, ast.With, ast.withitem, ast.ListComp, ast.SetComp, ast.DictComp, ast.GeneratorExp,
                 ast.comprehension, ast.Yield, ast.YieldFrom, ast.Lambda, ast.JoinedStr, ast.FormattedValue, ast.Starred,
                 ast.Await, ast.AsyncFor, ast.AsyncWith, ast.Global, ast.Nonlocal, ast.NamedExpr, ast.Import, ast.ImportFrom, ast.alias}
if hasattr(ast, "TryStar"): LOOSE.add(ast.TryStar)
BUILTINS = {n for n in dir(builtins) if not n.startswith("_")}
METHODS = set("append extend insert pop remove index count sort reverse copy clear get keys values items update setdefault add discard "
              "startswith endswith split rsplit join strip lstrip rstrip lower upper replace find rfind format encode decode "
              "isdigit isalpha isalnum isspace partition rpartition splitlines zfill ljust rjust center bit_length to_bytes from_bytes".split())

def classify(fn):
    kinds = {type(n) for n in ast.walk(fn)}
    if not kinds <= LOOSE: return "other"
    if not kinds <= BASIC: return "loose"
    for n in ast.walk(fn):
        if isinstance(n, ast.Call):
            f = n.func
            ok = (isinstance(f, ast.Name) and f.id in BUILTINS) or (isinstance(f, ast.Attribute) and f.attr in METHODS)
            if not ok: return "basic"
    return "self"

def main(cov, lib):
    parsed = {}
    tot = dict(rows=0, lines=0, miss=0)
    res = {"self": [0, 0], "basic": [0, 0], "loose": [0, 0], "other": [0, 0]}
    for fn in sorted(os.listdir(cov)):
        if not fn.startswith("Lib__"): continue
        with open(os.path.join(cov, fn), newline="") as fh:
            rows = [r for r in csv.DictReader(fh, delimiter="\t", quoting=csv.QUOTE_NONE) if r["status"] == "todo"]
        if not rows: continue
        rel = rows[0]["file"][len("Lib/"):]
        path = os.path.join(lib, rel)
        if rel not in parsed:
            try: tree = ast.parse(open(path, encoding="utf-8").read())
            except Exception: tree = None
            parsed[rel] = {} if tree is None else {n.lineno: n for n in ast.walk(tree) if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef))}
            for n in list(parsed[rel].values()):
                if n.decorator_list: parsed[rel].setdefault(min(d.lineno for d in n.decorator_list), n)
        for r in rows:
            n = parsed[rel].get(int(r["line"]))
            if n is None: tot["miss"] += 1; continue
            L = max(1, int(r["endline"]) - int(r["line"]) + 1)
            tot["rows"] += 1; tot["lines"] += L
            k = classify(n)
            # cumulative classes: self <= basic <= loose
            for key in {"self": ("self", "basic", "loose"), "basic": ("basic", "loose"), "loose": ("loose",), "other": ()}[k]:
                res[key][0] += 1; res[key][1] += L
    print(f"Lib todo rows matched to a parsed function: {tot['rows']}  (unmatched: {tot['miss']}); source lines {tot['lines']}")
    for key, label in (("basic", "basic syntax (cumulative incl. self-contained)"), ("self", "self-contained"), ("loose", "loose subset (cumulative)")):
        r, l = res[key]
        print(f"{label:48} rows {r:6} = {100*r/tot['rows']:5.1f}%   lines {l:7} = {100*l/tot['lines']:5.1f}%")

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
