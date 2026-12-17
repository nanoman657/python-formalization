You are working on a Lean 4 formalization of CPython 3.15.2 in a standalone git checkout at `@TREE@`. That directory is the only place you may write. Do not read other checkouts of this project or other git branches; the checkout has no remote, and you must not push, open issues or PRs, or contact anyone.

## Your task

Formalize `Lib/getopt.py` (CPython 3.15.2) in Lean, following the playbook in `@TREE@/AGENTS.md`. Read that file first. Nobody has worked on this module before: there is no model, registry area, difftest or coverage entry for it.

The source to model is `/opt/py315/lib/python3.15/getopt.py` (this is the 3.15.2 file; cite its line numbers). The eight rows to cover are in `@TREE@/coverage/methods/Lib__getopt.py.tsv`: `GetoptError.__init__`, `GetoptError.__str__`, `getopt`, `gnu_getopt`, `do_longs`, `long_has_args`, `do_shorts`, `short_has_arg`.

Deliver, inside `@TREE@`:

1. A model that mirrors the Python line by line (same branch order, same checks, same exact exception messages). Put it under `lean/PyLean/CoreLibs/Getopt/`. Note `has_arg` is `False`, `True` or the string `'?'`, and `gnu_getopt` reads `os.environ["POSIXLY_CORRECT"]` and can emit `(None, [..])` pairs; the model must not flatten these.
2. Registry entries for properties about the functions, each with a theorem that unfolds the function's body (see section 3 and 4 of AGENTS.md for the quality bar; prefer fewer, deeper properties over many thin ones; a hard property stays `.open` with a note rather than being weakened or dropped). Registry file: `lean/PyLean/CoreLibs/Getopt.lean`, wired into `lean/PyLean/CoreLibs.lean`.
3. A differential test: a handler in `lean/PyLean/CoreLibs/Getopt/Diff.lean` wired into `lean/PyLean/CoreLibs/Diff.lean` (area key `getopt`, so cases use `"mod": "corelibs"` and `"fn": "getopt.<name>"`), and a generator `difftest/getopt_diff.py` built on `difftest/common.py`. The model must agree with CPython 3.15.2 on at least 50,000 generated cases for at least two seeds before you claim any property. Generate edge-heavy cases (empty args, `-`, `--`, `--opt=`, prefixes of long options, ambiguous prefixes, `=?` options, clustered short options, missing arguments, `+`/`-` prefix in shortopts, `POSIXLY_CORRECT` set and unset).
4. The coverage rows updated honestly in `coverage/methods/Lib__getopt.py.tsv` (`modelled` with the entry ids, or `excluded` with a reason; the rest stay `todo`).
5. A report `@TREE@/BENCH_REPORT.md`: start and end time (`date -u`), the rows and entries with their status, what the build, audit and difftest printed, and anything left unfinished and why.
6. A final git commit in `@TREE@` (`git add -A && git commit`). Commit after each green build as you go, so a good state always exists.

## Environment (overrides AGENTS.md where they differ)

- Ignore everything in AGENTS.md about the build pod and `scripts/r`. Run everything locally in your checkout. There is no `$PF` and no `vendor/` directory.
- Lean: `export PATH="$HOME/.elan/bin:$PATH"`, then run `lake` from `@TREE@/lean`. The build cache is warm: `lake build PyLean.CoreLibs.Getopt` (or whatever module you made) is quick. A full `lake build` is needed before the difftest because it produces `lean/.lake/build/bin/pydiff`, which `difftest/common.py` runs. `lake env lean Audit.lean` must report `0 failing` (always chain it after a successful `lake build`; a stale build gives stale results).
- Python for the difftest: `/opt/py315/bin/python3` (3.15.2). Plain `python3` may be another version.
- Forbidden in the Lean files: `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, new axioms, `implemented_by`, `@[extern]`.
- Touch only your module's files plus the three wiring points named above (`CoreLibs.lean`, `CoreLibs/Diff.lean`, and the coverage tsv). Do not edit `Core.lean`, `DiffCore.lean`, `Registry.lean`, `DiffMain.lean`, `Audit.lean` or `scripts/`.
- Other processes use this machine's four cores. Do not run more than one `lake` command at a time.
- Look at an existing finished area for patterns, for example `lean/PyLean/CoreLibs/Misc/` (Keyword, Sched) and `lean/PyLean/CoreLibs/Warn/`.

## Budget and finish

Run `date -u` now and note it. You have 90 minutes of wall-clock time from that moment; check `date -u` every so often. A tree that builds, passes the audit and agrees with CPython on the difftest, with fewer rows done, beats a larger tree that does not. At the end, make sure the tree builds, the audit has 0 failing, and the commit exists, then give a short final message: rows covered, entries (proven, refuted, open), difftest agreement, and what you did not finish.
