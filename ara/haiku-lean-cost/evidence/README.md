# Evidence index

This artifact was compiled from session notes and run transcripts, not from a paper, so there are no numbered source tables or figures to file, and no `tables/` or `figures/` directories (no `.png` screenshots exist to pair with them). Every result table lives in a run record under `results/`, one per trace node. This is a deliberate deviation from Seal Level 1 check 6; see `PAPER.md`.

## Results (run records)

| File | Source | Claims | Description |
|---|---|---|---|
| results/N02-round1.md | scripts/bench/README.md | C01 | Round 1, getopt from scratch, one agent per arm |
| results/N04-round2.md | bench_notes.md | C01 | Round 2, five getopt statements, with and without tools |
| results/N05-round3.md | scripts/bench/README.md, bench_notes.md | C01, C02 | Round 3, powTwin, three runs per arm, compaction replay |
| results/N09-round4.md | bench_notes.md | C07, C11 | Round 4, Toml multiline, new tools |
| results/N10-round5.md | bench_notes.md | C03, C07, C11 | Round 5, getopt, latest tools |
| results/N12-round6.md | bench_notes.md | C03, C07 | Round 6, automatic hints through the lake wrapper |
| results/N14-round7a.md | bench_notes.md | C05, C06 | Round 7a, invalid cloud run |
| results/N15-round7b-probes.md | bench_notes.md | C06 | Environment probes v1 to v4, setup cut-off and hooks |
| results/N17-round7b-run.md | bench_notes.md | C05 | Round 7b run blocked by the classifier |
| results/N19-round7c.md | bench_notes.md | C03, C05, C06, C07 | Round 7c, proven 5/5 in Accept-edits mode |
| results/N21-harness-base-size.md | bench_notes.md | C04 | Base context of the default and minimal harness |
| results/N22-compaction-replay.md | bench_notes.md | C08 | Replay of compaction policies on eight transcripts |
| results/N24-compact-local.md | bench_notes.md | C09 | Local tests of `/compact` in print mode |
| results/N25-planning.md | src/execution/compact_plan2.py | C10 | Planning writes versus later Lean errors |
| results/N30-plans-and-time.md | habibicode.org index, derivation | C12, C13 | Workload, plan caps, completion time |
| results/N31-reuse.md | bench_notes.md | C11 | Duplication and reuse potential in the repository |
| results/N34-open-weight.md | third-party prices (not retained) | C14 | Open-weight cost at the same token mix |
| results/N36-transpiler.md | src/execution/transpiler_coverage.py | C15, C22 | AST classes of the Lib todo rows |
| results/N37-scope.md | coverage/methods tsv | C16 | Todo rows by area, droppable rows |
| results/N39-stack.md | src/execution/stack_model.py | C17 to C23 | Savings stack, scenarios and Monte Carlo |

## Proofs and derivations

| File | Source | Claims | Description |
|---|---|---|---|
| proofs/stack_model.md | stack_model.py | C17 to C23 | Formula, lever table, hand check, limits of the model |

## Logs

| File | Source | Claims | Description |
|---|---|---|---|
| logs/bench_notes.md | bench/NOTES.md | all | Verbatim running notes, 150 lines, ids redacted |
| logs/log_pointers.md | session records | all | Where transcripts, trees and patches were; none are in the repository |

## Not filed

| Item | Reason |
|---|---|
| Raw subagent transcripts | Large, contain full tool output, not stored in git |
| Fetched plan-index CSVs | Third-party data; cite the page instead |
| Third-party price pages for open-weight models and Neon | URLs were not retained; values marked `[pending: source not retained]` |

## Added 2026-12-19 (encodings sessions and the bytecode WP review)

| File | Source | Claims | Description |
|---|---|---|---|
| results/N46-duration-estimates.md | derivation | C33 | Time for the encodings rows and for all of CPython |
| results/N47-encodings-session1.md | branch agent/encodings-haiku, session record | C27, C28 | Encodings session 1: 350 template rows, cost, idle wake-ups |
| results/N48-bytecode-wp-static.md | tooling/bytecode-wp at 617af9ff | C25 | Static counts and shapes of the Phase 1 to 3 rows |
| results/N49-sample40-review.md | the 40-row sample | C24, C25 | Strict review: none faithful |
| results/N50-owner-update.md | tooling/bytecode-wp at 6426b097 | C24, C26 | The update that removed the generated rows |
| results/N51-gates-encodings.md | src/execution/encodings_gate_census.py | C26 | Gates over the encodings todo rows: none pass |
| results/N52-encodings-session2.md | session usage record | C29, C30 | Encodings session 2: interrupted, no rows |
| logs/encodings_notes.md | bench/encodings2_usage.md | C26, C29, C30, C31, C32 | Verbatim measurement notes and the design thesis, ids redacted |
| logs/phase1_sample40_verdicts.tsv | the 40-row review | C24 | Per-row verdicts |

| logs/phase1_review/phase1_population.json | tooling/bytecode-wp at 617af9ff | C24, C25 | All 2,002 generated entries with source, statement and counts; the AutoBatch files themselves are deleted at the later tip |
| logs/phase1_review/phase1_sample40.json | the same, 40 entries | C24 | The sample, seed 20261218, thirds by specification size |
| logs/phase1_review/phase1_sample40_sources_and_specs.txt | the same | C24 | The Python source and generated specification of each sampled row, as read for the review |

Not filed: the non-instructive findings note written for the owner (it was not saved to a file).
