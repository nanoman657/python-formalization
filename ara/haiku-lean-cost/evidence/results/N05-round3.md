# Round 3: powTwin_proven, three runs per arm

**Trace node**: N05
**Claim**: C01, C02

Task: `powTwin_proven` in `lean/PyLean/MathInt/FltPow.lean`, proof section (341 lines) removed, statement fixed, registry entry set to open. Haiku 5.5, effort max. Rolling pool of three agents. Mapping: without = r1, r2, r5; with = r3, r4, r6. All six proved it.

| run_id | params | metric | export_id |
|---|---|---|---|
| r3 | with | 18.3 min, 81 turns, 201k output, cost about 3.1M units (with-arm costs 3.22 / 3.09 / 3.07M across r3, r4, r6; the per-run order was not recorded), no compaction, harness figure 335,680 | `scripts/bench/README.md` round-3 table; `evidence/logs/bench_notes.md:28,37` |
| r4 | with | 17.8 min, 64 turns, 225k output, no compaction, harness figure 365,412 | same |
| r6 | with | 24.8 min, 65 turns, 233k output, no compaction | same |
| r1 | without | 19.5 min, 44 turns, 265k output, cost 2.48M units, one auto-compaction, harness figure 113,380 | `evidence/logs/bench_notes.md:30,36,37` |
| r5 | without | 26.1 min, 60 turns, 296k output, cost 3.34M units, one auto-compaction (at 405,955 tokens), harness figure 89,103 | same |
| r2 | without | 26.5 min, 72 turns, 332k output, cost 3.70M units, one auto-compaction, harness figure 171,643 | same |

Averages: with 3.13M, without 3.17M units. Reasoning is about 90% of output tokens; context grows by 270k to 300k per run. The three auto-compactions fired at 368,013, 405,955 and 368,082 context tokens and cut the context to about 70k.

Replay of the six context series under one fixed threshold (assumes unchanged agent behaviour after a compaction), in millions of cost units, with the compactions per run in brackets:

| threshold | with | without |
|---|---|---|
| none | 3.16 [0] | 3.45 [0] |
| 368k | 3.16 [0] | 3.20 [1] |
| 300k | 2.80 [1] | 3.02 [1] |
| 200k | 2.80 [2] | 3.09 [2] |
| 150k | 2.89 [3] | 3.33 [3.7] |
| 100k | 3.88 [8.7] | 4.46 [10] |

Source: `scripts/bench/README.md` finding 4. Side finding (r2 left the registry entry open): the English claim "where `**` raises OverflowError so does `math.pow`" is false on 3.15.2 for a negative base with a non-integer exponent when the complex power overflows (`scripts/bench/README.md` finding 7). It is a model/CPython gap, not a CPython bug.
