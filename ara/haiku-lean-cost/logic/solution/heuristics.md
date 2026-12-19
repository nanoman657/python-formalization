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

## H08: Do not offer a manual fallback in the brief of a pipeline run
**Rationale**: a fallback that does the pipeline's work is the path taken whenever the pipeline credits nothing; the encodings-2 session wrote Lean by hand for half an hour (C29, C30).
**Sensitivity**: high
**Bounds**: one session; the early steps were not read.
**Code ref**: Not specified in paper
**Source**: evidence/results/N52-encodings-session2.md

## H09: Separate generating the mirror from crediting a row
**Rationale**: gates that reject hollow shapes at generation also remove the mirror layer a specification would be built on; the credit decision belongs after the external specification and its filter (C31).
**Sensitivity**: medium
**Bounds**: proposed, not built.
**Code ref**: Not specified in paper
**Source**: evidence/results/N51-gates-encodings.md

## H10: Remove a keep-alive trigger when the work ends
**Rationale**: an hourly wake-up cost about $0.25 of $0.67 after the work was done, and the session could not delete it under the classifier (C28).
**Sensitivity**: low
**Bounds**: one session; the owner can approve a deletion that the session cannot make.
**Code ref**: Not specified in paper
**Source**: evidence/results/N47-encodings-session1.md

