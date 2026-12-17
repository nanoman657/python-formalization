# Round 1: model Lib/getopt.py from scratch, one agent per arm

**Trace node**: N02
**Claim**: C01

Task: model `Lib/getopt.py` (8 rows, 178 lines, never touched) end to end: model, difftest, wiring, properties and proofs, 90-minute budget. Haiku 5.5, effort max. One run with the goal-state tools, one without.

| run_id | params | metric | export_id |
|---|---|---|---|
| x1 | with tooling, branch bench/getopt at 72f5b132 | 5 proven registry entries, audit 0 failing, difftest 50,000/50,000 agree on fresh seeds, about 31 min | `scripts/bench/README.md` table "What was run", round 1 |
| x2 | without tooling, parent commit 6417b3b8 | 7 proven registry entries, audit 0 failing, difftest 50,000/50,000 agree, about 37 min | same |

The two arms chose different statements, so the proof counts are not comparable. The with-tooling agent was never told to run the tools and made no goal-state queries. See N03.

Raw transcripts are not in the repository (`evidence/logs/log_pointers.md`). The setup lines are in `evidence/logs/bench_notes.md` lines 1 to 7.
