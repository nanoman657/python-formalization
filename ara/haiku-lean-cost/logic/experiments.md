# Experiments

Runs E01 to E20 were done; E21 to E27 are proposed and have not been run. Setups: "Model" is Haiku 5.5 (`claude-haiku-5-5`) unless stated; effort was set to max for subagents but the transcripts do not record it, so that is the setting requested, not one read back.

## E01: Round 1, getopt from scratch
**Verifies**: C01
**Evidence**: evidence/results/N02-round1.md
**Run**: scripts/bench/README.md (round 1 row); two Agent-tool subagents, one per arm
**Setup**: Model: Haiku 5.5, effort max. Hardware: one build container, shared. Dataset: `Lib/getopt.py`, 8 rows, 178 lines. System: Claude Code Agent tool; with arm has `lean_goal.py`, `lean_server.py`.
**Procedure**:
1. Give each arm the same module and a 90-minute budget.
2. Ask for model, difftest, wiring, properties and proofs.
3. Score with the audit and the difftest on fresh seeds.
**Metrics**: proven entries, audit failures, difftest agreement, wall-clock.
**Expected outcome**: with-tools arm is not slower; no quality claim.
**Baselines**: the without-tools arm.
**Dependencies**: none

## E02: Round 2, five fixed statements, proofs only
**Verifies**: C01, C11
**Evidence**: evidence/results/N04-round2.md
**Run**: evidence/logs/bench_notes.md lines 9 to 16; subagents y1 (with) and y2 (without)
**Setup**: Model: Haiku 5.5, effort max. Hardware: shared build container. Dataset: five statements in `CoreLibs/Getopt/Statements.lean`, built checkpoint. System: Agent tool, 60-minute budget.
**Procedure**:
1. Copy one built checkpoint into two trees.
2. Remove the scripts from the without tree.
3. Run both agents; score with `lake build`, the audit and axiom checks.
**Metrics**: statements proven, cost units, turns, output tokens, lines added.
**Expected outcome**: both prove 5/5; cost differs by less than the later run-to-run spread.
**Baselines**: without-tools arm.
**Dependencies**: E01

## E03: Round 3, powTwin, three runs per arm
**Verifies**: C01, C02
**Evidence**: evidence/results/N05-round3.md
**Run**: evidence/logs/bench_notes.md lines 18 to 37; subagents r1 to r6
**Setup**: Model: Haiku 5.5, effort max. Hardware: shared build container, rolling pool of three. Dataset: `powTwin_proven` in `MathInt/FltPow.lean`, 341-line proof removed. System: Agent tool.
**Procedure**:
1. Build six trees from one checkpoint; three get the tool paragraph.
2. Run in two waves of three.
3. Compare cost-weighted totals, and replay each context series under one compaction threshold.
**Metrics**: cost units, turns, compactions, harness figure versus last context.
**Expected outcome**: no arm difference beyond spread; the harness figure ranks arms by compaction.
**Baselines**: three without-tools runs.
**Dependencies**: E02

## E04: Round 4, new tools on a new target
**Verifies**: C07, C11
**Evidence**: evidence/results/N09-round4.md
**Run**: evidence/logs/bench_notes.md lines 39 to 44; subagent t1
**Setup**: Model: Haiku 5.5, effort max. Dataset: `multilineLiteralSpec_proven` in `TomlInline.lean`. System: tools `lean_reuse`, `lean_find`, `lean_try` mandatory.
**Procedure**: one agent proves the theorem; score by build, audit, axioms, forbidden-word scan; read tool use from the transcript.
**Metrics**: proven or not, cost units, tool runs, tool defects.
**Expected outcome**: proven; no comparison arm.
**Baselines**: none
**Dependencies**: E03

## E05: Round 5, getopt with the latest tools
**Verifies**: C03, C07, C11
**Evidence**: evidence/results/N10-round5.md
**Run**: evidence/logs/bench_notes.md lines 46 to 53; subagent g1
**Setup**: Model: Haiku 5.5, effort max. Dataset: the round-2 five statements. System: round-2 checkpoint plus five scripts; tools mandatory.
**Procedure**: one agent proves five statements; score with `score5.sh`; count real tool runs.
**Metrics**: statements proven, cost units, turns, reasoning share, tool runs.
**Expected outcome**: 5/5 at about the round-2 cost.
**Baselines**: round 2 (E02)
**Dependencies**: E02, E04

## E06: Round 6, automatic hints through a lake wrapper
**Verifies**: C03, C07
**Evidence**: evidence/results/N12-round6.md
**Run**: evidence/logs/bench_notes.md lines 55 to 62; subagent g1 in tree bench6
**Setup**: Model: Haiku 5.5, effort max. Dataset: the round-2 five statements. System: wrapper `scripts/lean_check.py` and `scripts/shim/lake`.
**Procedure**: as E05 with `lean_reuse` required first and hints appended automatically on errors.
**Metrics**: statements proven, cost units, turns, hint hits and misses.
**Expected outcome**: lower cost than E05 through fewer error rounds.
**Baselines**: E05
**Dependencies**: E05

## E07: Round 7a, forced tools in a cloud session
**Verifies**: C05, C06
**Evidence**: evidence/results/N14-round7a.md
**Run**: evidence/logs/bench_notes.md lines 64 to 77; one cloud session (id redacted)
**Setup**: Model: Haiku 5.5, effort max. Hardware: cloud container. System: 140 deny rules, auto permission mode, setup script v1.
**Procedure**: launch the round-6 task in a cloud session with the tool route enforced; read refusals from session events.
**Metrics**: statements proven, refusals by rule and by classifier.
**Expected outcome**: 5/5 with enforced tools.
**Baselines**: E06
**Dependencies**: E06

## E08: Environment probes v1 to v4
**Verifies**: C06
**Evidence**: evidence/results/N15-round7b-probes.md
**Run**: evidence/logs/bench_notes.md lines 78 to 101; probe sessions on four environments
**Setup**: Model: Haiku 5.5, low effort probes. Hardware: cloud containers. System: setup scripts v1 to v4.
**Procedure**: run a diagnostic prompt in each environment (is `lake` on PATH, does the build finish, does the hook block the first turn); a local overlay test of hook behaviour.
**Metrics**: launcher present, build progress, first-turn delay, refusals.
**Expected outcome**: a built tree and an unrefused compile at the first turn.
**Baselines**: none
**Dependencies**: E07

## E09: Round 7b real run
**Verifies**: C05
**Evidence**: evidence/results/N17-round7b-run.md
**Run**: evidence/logs/bench_notes.md lines 99 to 106; one cloud session
**Setup**: Model: Haiku 5.5, effort max. System: env v3, auto mode, 8 allow rules.
**Procedure**: run the task; read refusals.
**Metrics**: statements proven, refusals by rule and by classifier.
**Expected outcome**: 5/5.
**Baselines**: E06
**Dependencies**: E08

## E10: Round 7c, Accept-edits mode
**Verifies**: C03, C05, C06, C07
**Evidence**: evidence/results/N19-round7c.md
**Run**: evidence/logs/bench_notes.md lines 108 to 119; one cloud session; scorer src/execution/score7c.sh
**Setup**: Model: Haiku 5.5, effort max. Hardware: cloud container. Dataset: the five getopt statements. System: env v5 (setup `src/execution/env_setup7.sh`), Accept-edits mode.
**Procedure**: launch with the prompt in `src/prompts/round7c_prompt.md`; score the pushed branch on the round-6 base tree.
**Metrics**: statements proven, cost units, refusals by source, output tokens, reasoning share.
**Expected outcome**: 5/5 with no classifier refusals.
**Baselines**: E06
**Dependencies**: E08, E09

## E11: Compaction replay
**Verifies**: C08
**Evidence**: evidence/results/N22-compaction-replay.md
**Run**: src/execution/compact_sim.py, compact_final.py, compact_measured.py, compact_tail.py, compact_spawn.py
**Setup**: Model: n/a (replay). Dataset: eight transcripts. System: Python 3.
**Procedure**:
1. Parse per-message usage and context.
2. Mark proof boundaries.
3. Replay cost under threshold and boundary policies with optimistic and measured overheads.
**Metrics**: pooled saving per policy.
**Expected outcome**: earlier compaction saves cost; location matters less.
**Baselines**: no compaction (as recorded).
**Dependencies**: E03, E05, E06

## E12: Local `/compact` tests
**Verifies**: C08, C09
**Evidence**: evidence/results/N24-compact-local.md
**Run**: local `claude -p` sessions, CLI 2.1.351
**Setup**: Model: Haiku 5.5. Hardware: this container. System: padded scratch transcript.
**Procedure**: resume a session with `/compact <focus>`; read usage before and after; ask recall questions; search for any in-session trigger.
**Metrics**: tokens before and after, time, call usage, recall.
**Expected outcome**: works; cache-shared.
**Baselines**: none
**Dependencies**: none

## E13: Planning writes versus later errors
**Verifies**: C10
**Evidence**: evidence/results/N25-planning.md
**Run**: src/execution/compact_plan.py, compact_plan2.py
**Setup**: Model: n/a (analysis). Dataset: five transcripts. System: Python 3.
**Procedure**: find the largest write before the first compile and count later messages with Lean errors.
**Metrics**: planning write size, later error messages.
**Expected outcome**: big planning does not remove errors.
**Baselines**: none
**Dependencies**: E02, E03

## E14: Reuse and orchestration potential
**Verifies**: C11
**Evidence**: evidence/results/N31-reuse.md
**Run**: evidence/logs/bench_notes.md lines 138 to 143
**Setup**: Dataset: coverage tsv files, 12,749 Lib functions, 21,686 Lean declarations. System: Python 3.
**Procedure**: count identical bodies, masked-AST shapes and identical statements.
**Metrics**: shares of rows and lines.
**Expected outcome**: exact reuse is a small share.
**Baselines**: none
**Dependencies**: none

## E15: Harness base-size probe
**Verifies**: C04
**Evidence**: evidence/results/N21-harness-base-size.md
**Run**: local `claude -p` calls
**Setup**: Model: Haiku 5.5. System: CLI 2.1.351, flags as in the record.
**Procedure**: one trivial prompt per configuration; read cache read plus write plus input.
**Metrics**: base context tokens.
**Expected outcome**: a minimal harness is far smaller.
**Baselines**: default harness.
**Dependencies**: none

## E16: Transpiler coverage
**Verifies**: C15, C22
**Evidence**: evidence/results/N36-transpiler.md
**Run**: src/execution/transpiler_coverage.py
**Setup**: Dataset: Lib todo rows, CPython 3.15.2 stdlib. System: Python 3.
**Procedure**: parse each function; classify node types and calls; sum rows and lines per class.
**Metrics**: share of rows and of source lines per class.
**Expected outcome**: syntax covers almost all rows; self-contained covers few lines.
**Baselines**: first inline run.
**Dependencies**: none

## E17: Workload and plan-cap arithmetic
**Verifies**: C12, C13
**Evidence**: evidence/results/N30-plans-and-time.md
**Run**: arithmetic in the record; plan index read from a third-party page
**Setup**: Dataset: 7c token mix, index caps. System: none.
**Procedure**: scale one proof run to all todo rows; divide by weekly caps.
**Metrics**: dollars, weeks.
**Expected outcome**: an order-of-magnitude schedule.
**Baselines**: none
**Dependencies**: E10

## E18: Open-weight pricing at the same tokens
**Verifies**: C14
**Evidence**: evidence/results/N34-open-weight.md
**Run**: arithmetic in the record
**Setup**: Dataset: 7c token mix. System: none.
**Procedure**: price the same tokens at third-party list prices.
**Metrics**: dollars per run and in total.
**Expected outcome**: about a seventh of Haiku's price off-peak.
**Baselines**: Haiku 5.5 list price.
**Dependencies**: E10

## E19: Savings stack and Monte Carlo
**Verifies**: C17, C23
**Evidence**: evidence/results/N39-stack.md
**Run**: src/execution/stack_model.py
**Setup**: System: Python 3 standard library only.
**Procedure**: evaluate the formula at three scenarios, move one lever at a time, draw 200,000 samples.
**Metrics**: savings percentage, cost, probability above 85% and 75%.
**Expected outcome**: central near 80%.
**Baselines**: $26.9k.
**Dependencies**: E16, E17, E20

## E20: Todo rows by area
**Verifies**: C16
**Evidence**: evidence/results/N37-scope.md
**Run**: tsv recount at commit ba37d6cf
**Setup**: Dataset: `coverage/methods`. System: Python 3.
**Procedure**: count todo rows by area and Lib package.
**Metrics**: rows and share dropped by the scope policy.
**Expected outcome**: about a fifth.
**Baselines**: none
**Dependencies**: none

## E21: Stateless loop with a minimal harness on the five getopt statements
**Verifies**: C18
**Evidence**: pending
**Run**: pending
**Setup**: Model: Haiku 5.5. Dataset: the five getopt statements, the round-7c checkpoint. System: a script that gives one row pack per attempt, compiles outside the model, and feeds back errors; harness 3k to 4k tokens base.
**Procedure**:
1. Write the driver and the row pack for the five statements.
2. Run three times.
3. Score with the 7c scorer.
**Metrics**: proven count, cost units, attempts per statement.
**Expected outcome**: 5/5 at no more than 1.3M units (0.65 of 7c); central expectation about 0.8M.
**Baselines**: E10 (2.00M units)
**Dependencies**: E10, E15

## E22: Mutation gate on already-proven rows
**Verifies**: C19
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: proven entries with review verdicts under `coverage/review/`. System: Lean build pod; compute only, no model tokens.
**Procedure**:
1. Write the gate: replace each model function with `fun _ => .error` and with "always take the first", rebuild, check the theorem fails.
2. Run it on rows reviewers marked faithful and hollow.
**Metrics**: share of hollow rows flagged; share of faithful rows flagged.
**Expected outcome**: flags at least half of the hollow rows and at most a fifth of the faithful ones.
**Baselines**: reviewer verdicts.
**Dependencies**: none

## E23: Automation battery on proven theorems
**Verifies**: C20
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: proven theorem statements in the repository. System: `lean_try.py` or equivalent; compute only.
**Procedure**: for each proven statement, try the battery at the first goal and record which tactic closes it.
**Metrics**: share of first goals closed.
**Expected outcome**: at least 5%.
**Baselines**: none
**Dependencies**: none

## E24: One row end to end
**Verifies**: C12, C21
**Evidence**: pending
**Run**: pending
**Setup**: Model: Haiku 5.5. Dataset: three todo rows of different size from `Lib/`. System: current harness.
**Procedure**: take each row through model, difftest, properties, proof, and a review; record tokens per phase.
**Metrics**: cost units per phase; rework share; proof share.
**Expected outcome**: proof share under 40%.
**Baselines**: the 20/20/20/40 guess.
**Dependencies**: E10

## E25: Live compaction at 200k
**Verifies**: C08
**Evidence**: pending
**Run**: pending
**Setup**: Model: Haiku 5.5. Dataset: powTwin or a comparable long task. System: `autoCompactWindow` set to 200k versus default.
**Procedure**: three runs per arm, same task and checkpoint.
**Metrics**: cost units, error rounds after the cut.
**Expected outcome**: at least 5% saving.
**Baselines**: default trigger.
**Dependencies**: E11

## E26: Batch and off-peak price check
**Verifies**: C23
**Evidence**: pending
**Run**: pending
**Setup**: System: price pages, or one billed batch call.
**Procedure**: read the Haiku 5.5 batch price; send one small batch request and read the invoice line.
**Metrics**: batch discount.
**Expected outcome**: 50%.
**Baselines**: standard price.
**Dependencies**: none

## E27: Open-weight model on the five getopt statements
**Verifies**: C14
**Evidence**: pending
**Run**: pending
**Setup**: Model: DeepSeek-V4.1-Flash or another open-weight model. System: the E21 loop.
**Procedure**: run the five statements through the loop.
**Metrics**: proven count, tokens.
**Expected outcome**: 5/5 within twice the tokens.
**Baselines**: E21
**Dependencies**: E21
