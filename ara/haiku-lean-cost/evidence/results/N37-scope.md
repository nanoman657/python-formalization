# Todo rows by area, and the rows a scope policy could drop

**Trace node**: N37
**Claim**: C16

Method: count rows with status `todo` in `coverage/methods/*.tsv`, by first path component and, under `Lib/`, by package. Recounted for this record on the tree at commit ba37d6cf (branch pr/marshal).

| run_id | params | metric | export_id |
|---|---|---|---|
| areas | all todo rows | 23,279 total: Lib 14,067, Modules 3,598, Python 3,483, Objects 1,999, Parser 132 | `scripts/check_coverage.py` |
| gui | GUI, REPL, profiling, pydoc and similar | idlelib 1,244; tkinter 770; _pyrepl 444; profiling 385; turtledemo 153; curses 38; single files turtle.py 222, pdb.py 198, pydoc.py 107; 3,561 rows | tsv recount |
| platform | platform-heavy packages | multiprocessing 643; concurrent 164; ctypes 94; 901 rows | tsv recount |
| scope | union | 4,462 rows = 19.2% of the 23,279 todo rows | tsv recount |

Not dropped but templated: `encodings` has 554 templated rows and `asyncio` 856. Dropping rows is a policy choice about what "formalizing Python" means, not a harness change; the stack model treats it as a separate, optional lever (remaining fraction 0.81 central, 0.70 optimistic).
