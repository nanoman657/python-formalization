# Heuristics found while running the benchmark

## H01: Count cost from per-message usage, not from the harness figure
**Rationale**: the harness's `subagent_tokens` is the last context plus last output, so it hides compaction and ranks runs backwards (C02).
**Sensitivity**: high
**Bounds**: applies to Agent-tool subagents; the script `src/execution/bench_session_cost.py` prices by model.
**Code ref**: src/execution/bench_harness_tokens_probe.py
**Source**: evidence/results/N05-round3.md

## H02: Fix the compaction threshold for every arm, or count compactions as part of the result
**Rationale**: in round 3 the without-tools arm compacted once per run and the with-tools arm never did, which decided who looked cheap (C02, C08).
**Sensitivity**: high
**Bounds**: threshold env or setting knobs exist (`CLAUDE_CODE_AUTO_COMPACT_WINDOW`, `autoCompactWindow`); setting one per Agent-tool subagent is not possible from the Agent tool.
**Code ref**: Not specified in paper
**Source**: scripts/bench/README.md

## H03: Compact earlier than 368k, at 150k to 200k
**Rationale**: replays show a fixed 200k threshold is as good as boundary-aware cutting, and at 100k compacting costs more than not compacting (C08).
**Sensitivity**: medium
**Bounds**: replay only; the optimistic overhead assumes the call is cache-shared (measured in C09).
**Code ref**: src/execution/compact_sim.py
**Source**: evidence/results/N22-compaction-replay.md

## H04: Enforce a tool route with deny rules, not with the prompt
**Rationale**: in round 5 mandatory tools were not used (lean_try and lean_server never ran); deny rules removed the shortcuts in 7c (C05).
**Sensitivity**: high
**Bounds**: only with Accept-edits mode and blanket allows; in auto mode the classifier may refuse allowed commands.
**Code ref**: src/execution/rules_body.py
**Source**: evidence/results/N19-round7c.md

## H05: Do not make a recursive-search tool mandatory unless its output is ranked well
**Rationale**: `lean_reuse` matched bare names so noise outranked the useful lemmas, and five required runs before writing were judged noise (C11).
**Sensitivity**: medium
**Bounds**: one tool version; fuzzy name matching was not built.
**Code ref**: Not specified in paper
**Source**: evidence/results/N10-round5.md

## H06: Poll no earlier than the stated wait, and do not infer a cause from a missing first turn
**Rationale**: the v3 probe's "Claude didn't pick up this message" was an 18-minute synchronous hook, not a failure; polling two minutes early led to a recommendation on an unproven hypothesis (N16).
**Sensitivity**: low
**Bounds**: process lesson.
**Code ref**: Not specified in paper
**Source**: evidence/logs/bench_notes.md

## H07: Label a cost figure as proof-only or all-in
**Rationale**: the $26.9k workload figure was called proof work in three answers; it is the all-in estimate, and the proof share is about 20% (N33).
**Sensitivity**: high
**Bounds**: every percentage must name the base it applies to.
**Code ref**: Not specified in paper
**Source**: evidence/results/N30-plans-and-time.md
