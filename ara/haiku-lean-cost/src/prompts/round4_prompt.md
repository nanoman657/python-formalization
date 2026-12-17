You are doing a Lean 4 proof task in a copy of a repository that formalizes CPython. Work only inside this tree: $SCRATCH/bench4/t1 (the Lean project is in lean/). Put scratch files and logs in $SCRATCH/bench4/t1/.scratch/. Do not read or write anything outside this tree. Reading the Lean toolchain under ~/.elan and the CPython sources and interpreter under /opt/py315 is fine. Do not look for other copies of the repository or its git history, and do not commit.

## Task

Prove `Toml.multilineLiteralSpec_proven : MultilineLiteralSpec` in `lean/PyLean/TextLibs/TomlInline.lean`.

- The statement is the definition `MultilineLiteralSpec` (around line 357). It is fixed. Do not change it or any other definition or theorem.
- The proof was removed. It belonged right after the statement, before the section "Multi-line basic string errors". Put your theorem there, with any helper lemmas you need just before it. Many helper lemmas about this parser already exist in this file and elsewhere in the repository; finding and reusing them is part of the task.
- When it is proven, flip the registry entry `textlibs-toml-multiline-literal` in `lean/PyLean/TextLibs.lean`: `status := .proven`, `thm := some ``Toml.multilineLiteralSpec_proven`, and delete the stale `notes` line.
- Forbidden: `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, new axioms, `implemented_by`, `@[extern]`. Never weaken the statement. If you cannot prove it, say so; do not fake it.

## Environment

- `export PATH="$HOME/.elan/bin:$PATH"`. Check a single file with `lake env lean FILE` from `lean/`. `lake build` from `lean/` builds everything and takes minutes. The audit is `lake env lean Audit.lean` from `lean/`.
- Python 3.15.2 is `/opt/py315/bin/python3`. The system `python3` is a different version; use it only to run the scripts below.

## Tools you must use (this is the point of the exercise)

We are testing five helper scripts in `scripts/`. Run them from the tree root, from the start and not only when stuck.

1. Before writing anything, run `python3 scripts/lean_reuse.py MultilineLiteralSpec`. It prints proven theorem statements that mention the definitions the target uses. `--sym NAME [NAME ...]` searches by symbol instead; `--limit N` shows more.
2. For every `Unknown identifier` or `unknown constant` error, and any time you are about to guess a lemma name, run `python3 scripts/lean_find.py WORD [WORD ...]` first. All words must match the name or signature. Options: `--project-only`, `--std-only`, `--limit N`.
3. When stuck at a goal, run `python3 scripts/lean_try.py FILE LINE`. It tries rfl, decide, omega, simp, simp_all, grind and exact? at the point before that line (`--tactics "a,b,c"` to change the list).
4. To see a goal state use `python3 scripts/lean_goal.py FILE LINE [--fast]` or `python3 scripts/lean_server.py goal FILE LINE`. For fast diagnostics of a whole file after an edit use `python3 scripts/lean_server.py diag FILE` (save the file first; `status` and `stop` also exist). Stop the server when you finish.

If a tool errors, gives a wrong or misleading answer, or hangs, record exactly what you ran and what it printed.

## Finish

Done means: `lake build` passes, the audit reports 0 failing, none of the forbidden constructs appear in what you added, the statement is unchanged, and the registry entry is flipped. Aim for about 45 minutes. If you cannot finish, stop and report the remaining goal state and what you tried.

## Final report

Plain text, at most 250 words:

(a) The result and the commands you ran to verify it.
(b) For each of the five scripts, how many times you ran it and one sentence on whether it helped, misled you, or was unnecessary.
(c) Any tool defects, with the exact command and output.
(d) The repository lemmas you reused and how you found each one.
