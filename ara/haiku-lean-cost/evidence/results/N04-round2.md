# Round 2: five fixed getopt statements, proofs only, one agent per arm

**Trace node**: N04
**Claim**: C01

Task: from a shared built checkpoint (model, difftest and wiring done, five `Statements.lean` properties fixed, registry entries `.open`), prove the five statements. 60-minute budget. Haiku 5.5, effort max. Audit baseline 4693 properties, 3963 proven, 625 refuted, 105 open, 0 failing; goal 3968 proven.

| run_id | params | metric | export_id |
|---|---|---|---|
| y1 | with tooling (lean_goal.py, lean_server.py; prompt requires them) | 5/5 proven, 9.7 min, 48 turns, 124.1k output tokens, 1.66M cost units, +336 lines | `evidence/logs/bench_notes.md:50` |
| y2 | without tooling (scripts removed) | 5/5 proven, 9.1 min, 43 turns, 123.8k output tokens, 1.62M cost units, +305 lines | `evidence/logs/bench_notes.md:50` |

Cost units: input 1x, cache write 1.25x, cache read 0.1x, output 5x (assumed ratios). The difference between arms is 2.5%, inside any plausible run-to-run spread (round 3 shows a spread of 2.48M to 3.70M within one arm).
