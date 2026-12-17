# How much pure-Python todo code a syntax-directed transpiler could reach

**Trace node**: N36
**Claim**: C15, C22

Question: for the Lib rows still `todo`, how many functions use only a syntactic subset a Python-to-Lean mirror transpiler could handle, and how many need models of other functions first? Method: parse each row's function with `ast` against `/opt/py315/lib/python3.15` (`src/execution/transpiler_coverage.py`) and classify by the node types in its body. Classes are cumulative: self-contained is inside basic syntax, which is inside the loose subset.

| run_id | params | metric | export_id |
|---|---|---|---|
| first | first inline run, 12,749 functions parsed | basic syntax 72% of rows, 47% of source lines; self-contained (calls only to builtins and common methods) 25% of rows, 10% of lines, median body 3 lines; loose subset (try, with, comprehensions, yield, lambda) 98% of rows | `evidence/logs/bench_notes.md:147` |
| rerun | reconstructed script on the coverage tsv files at commit ba37d6cf (branch pr/marshal), 12,761 matched rows, 160,097 source lines | basic syntax 9,169 rows = 71.9%, 76,498 lines = 47.8%; self-contained 3,046 rows = 23.9%, 15,491 lines = 9.7%; loose subset 12,731 rows = 99.8%, 158,260 lines = 98.9% | `src/execution/transpiler_coverage.py` |

The rerun's class definitions are my reconstruction and were not tuned to the first run; the two agree to within about 2 points on every figure. 1,306 of the Lib todo rows did not match a parsed function (name or line mismatch, or the file did not parse) and are excluded.

Reading: syntax is not the obstacle (the loose subset covers almost every row); the callee is. Rows that stand alone are a quarter of the rows but a tenth of the lines, so a transpiler without callee models reaches little of the volume, and one with callee models needs bottom-up dependency ordering. Transpiling the C rows is a much harder problem and was not measured.
