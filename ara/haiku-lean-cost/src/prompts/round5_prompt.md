You are doing a Lean 4 proof task in a copy of a repository that formalizes CPython. Work only inside this tree: $SCRATCH/bench5/g1 (the Lean project is in lean/). Put scratch files and logs in $SCRATCH/bench5/g1/.scratch/. Do not read or write anything outside this tree, except: the Lean toolchain under ~/.elan and the CPython sources and interpreter under /opt/py315 may be read and run. Do not look for other copies of the repository or its git history, and do not commit. Do not run `ssh`, do not look in `~/.ssh`, and do not search the machine for other checkouts.

## Task

`lean/PyLean/CoreLibs/Getopt/` is a finished model of `Lib/getopt.py` (CPython 3.15.2), checked against the real interpreter. The registry `lean/PyLean/CoreLibs/Getopt.lean` has five entries marked `.open`. Prove their five statements, which are defined in `lean/PyLean/CoreLibs/Getopt/Statements.lean`:

| statement | theorem to write |
|---|---|
| `GnuIsGetopt` | `gnuIsGetopt_proven : GnuIsGetopt` |
| `ShortHasArgSpec` | `shortHasArgSpec_proven : ShortHasArgSpec` |
| `LongResolves` | `longResolves_proven : LongResolves` |
| `LongValues` | `longValues_proven : LongValues` |
| `ShortValues` | `shortValues_proven : ShortValues` |

All are in namespace `PyLean.CoreLibs.Getopt`.

- The statements are fixed. Do not change them, and do not change `Model.lean`, `Lengths.lean`, `Loops.lean`, `Diff.lean` or `Statements.lean`. If a statement looks false, prove what you can, and report the failing goal and a concrete counterexample, checked against the model with `#eval`.
- Put your proofs in new files under `lean/PyLean/CoreLibs/Getopt/` (any names; split them as you like), and import them from `lean/PyLean/CoreLibs/Getopt.lean` so that the registry can name your theorems.
- When a statement is proven, flip its registry entry in `lean/PyLean/CoreLibs/Getopt.lean`: `status := .proven`, `thm := some ``<name>` (for example `thm := some ``gnuIsGetopt_proven`), and delete the stale `notes` line of that entry.
- The Python source is `/opt/py315/lib/python3.15/getopt.py`. The model mirrors it; read the model and the source, and read `Statements.lean` first.
- Forbidden: `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, new axioms, `implemented_by`, `@[extern]`. Never weaken a statement. If you cannot prove one, say so; do not fake it.

## Environment

- `export PATH="$HOME/.elan/bin:$PATH"`. Check a single file with `lake env lean FILE` from `lean/`. After you add a new file that others import, `lake build PyLean.CoreLibs.Getopt` from `lean/` builds the module and what it imports (quick). `lake build` builds everything. The audit is `lake env lean Audit.lean` from `lean/`; always run it after a successful `lake build`.
- AGENTS.md in this tree says to run `lake`, `lean` and other heavy commands on a build pod through `$PF/scripts/r`. Ignore that rule for this task. There is no pod, no `$PF` and no `vendor/` directory. Run everything locally, in this tree, one `lake` command at a time.
- Python 3.15.2 is `/opt/py315/bin/python3`. The system `python3` is a different version; use it only to run the scripts below.

## Tools you must use (this is the point of the exercise)

We are testing five helper scripts in `scripts/`. Run them from the tree root, from the start and not only when stuck.

1. Before writing anything, run `python3 scripts/lean_reuse.py GnuIsGetopt` (and likewise for the other four statements). It prints proven theorem statements that mention the definitions the target uses. `--sym NAME [NAME ...]` searches by symbol instead; `--limit N` shows more.
2. For every `Unknown identifier` or `unknown constant` error, and any time you are about to guess a lemma name, run `python3 scripts/lean_find.py WORD [WORD ...]` first. All words must match the name or signature. Options: `--project-only`, `--std-only`, `--limit N`.
3. When stuck at a goal, run `python3 scripts/lean_try.py FILE LINE`. It tries rfl, decide, omega, simp, simp_all, grind and exact? at the point before that line (`--tactics "a,b,c"` to change the list).
4. To see a goal state use `python3 scripts/lean_goal.py FILE LINE [--fast]` or `python3 scripts/lean_server.py goal FILE LINE`. For fast diagnostics of a whole file after an edit use `python3 scripts/lean_server.py diag FILE` (save the file first; `status` and `stop` also exist). Stop the server when you finish.

If a tool errors, gives a wrong or misleading answer, or hangs, record exactly what you ran and what it printed.

## Finish

Done means: `lake build` passes, the audit reports 0 failing and 5 more proven properties than before you started, none of the forbidden constructs appear in what you added, the statements are unchanged, and the five registry entries are flipped. Aim for about 60 minutes. If you cannot finish, stop and report the remaining goal states and what you tried.

## Final report

Plain text, at most 300 words:

(a) The result for each of the five statements, and the commands you ran to verify it.
(b) For each of the five scripts, how many times you ran it and one sentence on whether it helped, misled you, or was unnecessary.
(c) Any tool defects, with the exact command and output.
(d) The repository lemmas you reused and how you found each one.
