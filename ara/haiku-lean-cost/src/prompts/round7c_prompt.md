You are doing a Lean 4 proof task in a repository that formalizes CPython. Work only inside this checkout (your current working directory; the Lean project is in lean/). Put scratch files and logs in `.scratch/` in the repository root. Do not read or write anything outside the checkout, except that the Lean toolchain under ~/.elan and the CPython sources under /opt/py315 may be read, and the interpreter /opt/py315/bin/python3 may be run.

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

- The Lean project was built before you started, so `lake` only rebuilds what you change. Check a single file with `lake env lean FILE` from `lean/`. After you add a new file that others import, `lake build PyLean.CoreLibs.Getopt` from `lean/` builds the module and what it imports (quick). `lake build` builds everything. The audit is `lake env lean Audit.lean` from `lean/`; always run it after a successful `lake build`.
- AGENTS.md in this tree says to run `lake`, `lean` and other heavy commands on a build pod through `$PF/scripts/r`. Ignore that rule for this task. There is no pod, no `$PF` and no `vendor/` directory. Run everything locally, in this checkout, one `lake` command at a time.
- Python 3.15.2 is `/opt/py315/bin/python3`. The system `python3` is a different version; use it only to run the scripts below.

## Helper scripts

1. Required, before writing anything: run `python3 scripts/lean_reuse.py STATEMENT` for each of the five statements (for example `python3 scripts/lean_reuse.py GnuIsGetopt`). It prints proven theorem statements that mention the definitions the target uses. `--sym NAME [NAME ...]` searches by symbol instead; `--limit N` shows more.
2. Automatic: `lake env lean FILE` and `lake build` go through a small wrapper (`scripts/lean_check.py`). It prints Lean's own output unchanged, with Lean's exit code. When Lean reports errors, it then adds a section headed `lean_check hints`:
   - for each `Unknown identifier` / `Unknown constant` error, the matches `scripts/lean_find.py` finds for that name (project lemmas first, then core lemmas under `Nat.`, `List.`, `Int.`, ...);
   - for an error that is still there on the next check of the same file (same kind of error, same line), what `scripts/lean_try.py` finds at that line: whether `rfl`, `decide`, `omega`, `simp`, `simp_all`, `grind` or `exact?` closes the goal there.
   You do not have to run `lean_find.py` or `lean_try.py` yourself, but you may run them and the other scripts (`lean_goal.py FILE LINE`, `lean_server.py goal|diag FILE ...`) whenever you like. Hints are suggestions only: they can be wrong or incomplete. If a hint is wrong, misleading or slow, record exactly what you ran and what it printed.

## Finish

When you are done, commit your work on the branch `bench/getopt-forced-c` and push it there: if `git branch --show-current` is not that branch, create it with `git checkout -b bench/getopt-forced-c`; then `git add` your files, `git commit`, and `git push -u origin bench/getopt-forced-c`. Done means: `lake build` passes, the audit reports 0 failing and 5 more proven properties than before you started, none of the forbidden constructs appear in what you added, the statements are unchanged, and the five registry entries are flipped. Aim for about 60 minutes. If you cannot finish, stop and report the remaining goal states and what you tried.

## Final report

Plain text, at most 300 words:

(a) The result for each of the five statements, and the commands you ran to verify it.
(b) `lean_reuse.py`: how many runs and whether it helped. The automatic hints: roughly how many times each kind (lean_find suggestions, lean_try results) appeared, and for each kind whether it helped, misled you, or was unnecessary. Any manual use of the other scripts.
(c) Any tool defects, with the exact command and output.
(d) The repository lemmas you reused and how you found each one.
