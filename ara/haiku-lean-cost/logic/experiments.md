# Experiments

Runs E01 to E20 and E28 to E34 were done; E21 to E27 and E35 to E40 are proposed and have not been run. Setups: "Model" is Haiku 5.5 (`claude-haiku-5-5`) unless stated; effort was set to max for subagents but the transcripts do not record it, so that is the setting requested, not one read back.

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
**Verifies**: C16, C32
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

## E28: Static review of the Phase 1 to 3 bytecode WP rows
**Verifies**: C25
**Evidence**: evidence/results/N48-bytecode-wp-static.md
**Run**: read-only inspection of tooling/bytecode-wp at 617af9ff
**Setup**: Dataset: 2,002 generated entries over 1,971 code objects. System: git, grep and a classification script; nothing built.
**Procedure**:
1. Count entries, code objects, certified paths and statement text.
2. Count branch, loop and handler opcodes over the code objects.
3. Classify each specification by shape.
**Metrics**: entries, opcode counts, share by shape.
**Expected outcome**: none stated beforehand.
**Baselines**: none
**Dependencies**: none

## E29: Strict review of 40 sampled generated rows
**Verifies**: C24, C25
**Evidence**: evidence/results/N49-sample40-review.md
**Run**: reading review, one reviewer, seed 20261218
**Setup**: Dataset: 40 of the 2,002 entries, thirds by specification size. System: coverage/REVIEW_PROMPT.md plus the AGENTS.md rules; no Lean or Python run.
**Procedure**:
1. Read each Python source and generated specification.
2. Answer MIRROR, PROPERTY and SETTLED strictly.
3. Record a reason for each verdict.
**Metrics**: faithful and hollow counts, composition by shape, upper bound on the faithful share.
**Expected outcome**: none stated beforehand.
**Baselines**: the project's earlier review of functools.py (21% held up).
**Dependencies**: E28

## E30: Review of the owner's update that removed the generated rows
**Verifies**: C24, C26
**Evidence**: evidence/results/N50-owner-update.md
**Run**: read-only diff and AST check of 6426b097
**Setup**: Dataset: the branch tip and the coverage tsv files. System: git, the 3.15 parser; nothing built.
**Procedure**:
1. Diff the registry and coverage files against 21f13fe6 and 617af9ff.
2. Parse each new trivial exclusion and check the shape.
3. Read the new gate functions.
**Metrics**: status changes, exclusions that are a single attribute return, gates added.
**Expected outcome**: none stated beforehand.
**Baselines**: 617af9ff
**Dependencies**: E29

## E31: Generator gates over the encodings todo rows
**Verifies**: C26
**Evidence**: evidence/results/N51-gates-encodings.md
**Run**: src/execution/encodings_gate_census.py against 6426b097
**Setup**: Dataset: 203 todo rows in Lib/encodings. System: the 3.15 interpreter with -I; read-only.
**Procedure**:
1. Find each row's code object by name.
2. Apply eligibility, path exploration (one path, 50 steps) and review validation in order.
3. Tally the first reason each row fails.
**Metrics**: rows by failure reason; rows passing every gate.
**Expected outcome**: none stated beforehand.
**Baselines**: none
**Dependencies**: E30

## E32: Encodings session 1
**Verifies**: C27, C28
**Evidence**: evidence/results/N47-encodings-session1.md
**Run**: one cloud session, branch agent/encodings-haiku, finished 2026-12-18
**Setup**: Model: Haiku 5.5, default effort. Dataset: Lib/encodings. System: cloud environment with CPython 3.15.2 built; hourly keep-alive trigger.
**Procedure**:
1. Brief the session to formalize Lib/encodings and keep itself active.
2. Read the pushed branch and its coverage, proof terms and report.
3. Read the session cost.
**Metrics**: rows credited, proof terms, cost, idle cost.
**Expected outcome**: none stated beforehand.
**Baselines**: none
**Dependencies**: none

## E33: Encodings session 2, interrupted
**Verifies**: C29, C30
**Evidence**: evidence/results/N52-encodings-session2.md
**Run**: one cloud session, branch agent/encodings-haiku-2, 2026-12-18
**Setup**: Model: Haiku 5.5, default effort. Dataset: 203 todo rows in Lib/encodings. System: cloud environment as in E32, no keep-alive trigger; measurement pre-registered in evidence/logs/encodings_notes.md.
**Procedure**:
1. Brief the session with the tooling optional and hand-modelling as the fallback.
2. Poll its context size and last steps.
3. Stop it on the owner's instruction and read the usage.
**Metrics**: units, list cost, rows credited, commits.
**Expected outcome**: cost per row below the roadmap line once rows are credited.
**Baselines**: reference lines in the notes ($1.16, $0.17, $0.0116 per row).
**Dependencies**: E32

## E34: Duration estimates for encodings and all of CPython
**Verifies**: C33
**Evidence**: evidence/results/N46-duration-estimates.md
**Run**: derivation, 2026-12-18
**Setup**: Dataset: todo counts by area and a per-row time guess. System: arithmetic only.
**Procedure**:
1. Cost each row class in minutes.
2. Sum with 10% overhead for low, central and high cases.
3. Scale for parallel sessions with a 1.2x factor.
**Metrics**: hours and days per case.
**Expected outcome**: not applicable
**Baselines**: none
**Dependencies**: E20

## E35: Review of a sample of the charmap rows
**Verifies**: C27
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: 40 of the 350 charmap rows. System: coverage/REVIEW_PROMPT.md, by reading.
**Procedure**: read the template specification once, then each sampled row's source and statement; apply the three tests strictly.
**Metrics**: faithful and hollow counts; whether the template specification passes the property test.
**Expected outcome**: unknown; the template could pass or fail as a whole.
**Baselines**: E29
**Dependencies**: E29

## E36: Gate census over all Lib todo rows
**Verifies**: C26, C32
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: the 14,067 Lib todo rows. System: the generator's own functions at a stated commit; read-only, no model calls, no builds.
**Procedure**: run src/execution/encodings_gate_census.py generalized over all packages; additionally cluster the rows by body shape and by name pattern to count reusable specification families.
**Metrics**: rows passing each gate; rows failing by reason; largest families.
**Expected outcome**: unknown.
**Baselines**: E31
**Dependencies**: E31

## E37: Specification filter prototype
**Verifies**: C31
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: 20 functions with hand-written executable specifications, ten known good and ten known hollow. System: the 3.15 interpreter, AST mutators; no Lean.
**Procedure**: check each specification on edge-heavy random inputs against the real interpreter; then against AST mutants of the function; count survivors.
**Metrics**: good specifications kept; hollow specifications rejected; mutants killed.
**Expected outcome**: keeps at least 8 of 10 good and rejects at least 8 of 10 hollow.
**Baselines**: E29 verdicts
**Dependencies**: E29

## E38: Specification proposal yield from a small context
**Verifies**: C31
**Evidence**: pending
**Run**: pending
**Setup**: Model: Haiku 5.5, one call per row with the docstring, signature and tests only. Dataset: 40 Lib todo rows. System: the filter from E37.
**Procedure**: one proposal per row; run the filter; for survivors, try the engine's proof discharge with no model help.
**Metrics**: cost units per row; share surviving the filter; share discharged mechanically.
**Expected outcome**: at least 20% survive both stages.
**Baselines**: $0.0116 per row
**Dependencies**: E37

## E39: Hours per row from a run that credits rows
**Verifies**: C33
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: ten Lib rows that pass the gates and have a filtered specification. System: the full pipeline plus review.
**Procedure**: time each row from start to a review verdict.
**Metrics**: minutes per row; review pass rate.
**Expected outcome**: between 6 and 24 minutes per row.
**Baselines**: the 12 minute guess
**Dependencies**: E38

## E40: First steps of the encodings-2 transcript
**Verifies**: C30
**Evidence**: pending
**Run**: pending
**Setup**: Dataset: the session's event log. System: read-only.
**Procedure**: read the first fifty events; note whether the extractor or generator was run and what the session said about the fallback.
**Metrics**: whether the pipeline was tried before hand-modelling.
**Expected outcome**: it did not run the pipeline, or ran it once and fell back.
**Baselines**: none
**Dependencies**: none
