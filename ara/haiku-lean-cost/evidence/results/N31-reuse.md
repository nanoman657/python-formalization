# Orchestration and reuse potential (measured on the repository, 17 Dec 2026)

**Trace node**: N31
**Claim**: C11

Question: could one strong model orchestrating cheaper ones, reusing proofs and spotting repeated work, shorten the job?

| run_id | params | metric | export_id |
|---|---|---|---|
| rows | coverage tsv files | 33,585 rows, 23,279 todo (Lib 14,067); todo source 435k lines; median body 9 lines | `evidence/logs/bench_notes.md:139` |
| bodies | 12,749 Lib todo functions parsed against the CPython 3.15.2 stdlib | identical body 6% of rows; same AST shape with names and constants masked 30% of rows but only 7% of source lines are repeats of an already-seen shape (upper bound on model reuse) | `evidence/logs/bench_notes.md:140` |
| lemmas | existing Lean corpus | 21,686 theorem/lemma declarations in 1,767 files; 140 (0.6%) in 66 groups share identical statement text (bind/pure monad lemmas re-proved in Datetime/TextLibs and Asyncio*/ThreadingPrims) | `evidence/logs/bench_notes.md:141` |
| bench | prior rounds | no gain from reuse tooling: round 2 1.66M versus 1.62M, round 3 3.13M versus 3.17M, round 5 (with lean_reuse) 2.75M versus round 2 1.62M | `evidence/logs/bench_notes.md:143` |

Estimates (not measured): a review gate worth 2% to 7% of cost; reuse worth 1% to 2%; parallelism does not help under a weekly cap. A comparison made in conversation of "prompt trimming (17%) and handoff (10%)" against reuse mixed percentages of the proof run with percentages of the whole job; trimming and handoff are about 3% and 2% of the all-in total. Corrected in `evidence/logs/bench_notes.md:142`.
