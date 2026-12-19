# Claims

Every claim has a status of `hypothesis`, `supported` or `refuted`. `supported` means measured in the cited runs at the stated sample size; it does not mean replicated. `hypothesis` means the number rests on an estimate, a replay with a stated assumption, or a run that has not been done.

## C01: Goal-state query tools do not measurably change the cost of a proof task
**Statement**: Giving a small-model proof agent goal-state query tools did not change its cost or wall-clock time by more than the run-to-run spread, on the proof tasks tried.
**Conditions**: Haiku 5.5, effort max; Lean 4 proofs in this repository; round 2 has one run per arm (five statements), round 3 has three per arm (one theorem); pilot sample sizes. Only a replay at one fixed compaction threshold shows the with-tools arm about 9% cheaper, and that replay assumes unchanged behaviour after a cut.
**Sources**:
- 3.13M versus 3.17M cost units, round-3 means with versus without ← evidence/logs/bench_notes.md:37 «avg 3.13M vs 3.17M, a wash» [result]
- 2.48M to 3.70M spread inside the without arm ← evidence/logs/bench_notes.md:37 «without 2.48/3.34/3.70M» [result]
- 1.66M versus 1.62M cost units, round 2 ← evidence/logs/bench_notes.md:50 «with (y1) 9.7 min / 48 turns / 124.1k out / 1.66M / +336 lines; without (y2) 9.1 min / 43 turns / 123.8k out / 1.62M / +305 lines» [result]
**Status**: supported
**Falsification criteria**: three or more runs per arm on a task whose reasoning goes into what the tool addresses, at one fixed compaction threshold, showing a cost difference outside the spread observed within one arm (2.48M to 3.70M units).
**Proof**: E01, E02, E03
**Evidence basis**: sums of per-message token usage from the run transcripts (`scripts/bench/transcript_cost.py`); priced at assumed ratios.
**Dependencies**: none
**Tags**: tooling, cost, pilot

## C02: The harness's per-subagent token figure is a context size, not consumption
**Statement**: The `subagent_tokens` number the harness reports for a finished subagent is the size of its last context window plus its last output, so a run that compacted shows a smaller figure and the figure ranks runs backwards.
**Conditions**: Claude Code Agent-tool subagents in the benchmark sessions; checked on six round-3 runs.
**Sources**:
- ratio 1.00 to the token on all six runs ← evidence/logs/bench_notes.md:35 «Matches all six round-3 runs to the token (ratio 1.00,» [result]
- the arm that compacted looked cheaper ← evidence/logs/bench_notes.md:36 «So the harness figure ranked the arms backwards.» [result]
**Status**: supported
**Falsification criteria**: a subagent whose reported figure differs from its last context plus last output while no other accounting rule is in play.
**Proof**: E03
**Evidence basis**: `src/execution/bench_harness_tokens_probe.py` on the six transcripts.
**Dependencies**: none
**Tags**: measurement, harness

## C03: Hidden reasoning is the dominant cost of a proof agent, twice over
**Statement**: Most of a Lean proof agent's output tokens are hidden reasoning, and because reasoning stays in context it is also the main driver of the cache-read cost of every later turn.
**Conditions**: Haiku 5.5 at max effort; five-statement getopt tasks; the reasoning share is read from usage minus visible text, and the thinking text itself is encrypted, so what it was spent on is inferred.
**Sources**:
- 81% thinking in the best run ← evidence/logs/bench_notes.md:115 «156,579 output tokens (126,311 thinking = 81%)» [result]
- about 90% in round 6 ← evidence/logs/bench_notes.md:59 «~90% reasoning» [result]
- about 87% in round 5 ← evidence/logs/bench_notes.md:49 «~87% reasoning» [result]
- cost shares of the 7c run: cache reads 46%, output 39%, cache writes 15% ← evidence/results/N19-round7c.md «cache reads 0.923M units (46%), output 0.783M (39%), cache writes 0.299M (15%)» [result]
**Status**: supported
**Falsification criteria**: a priced decomposition of a comparable run in which output plus cache reads are below 60% of cost, or in which reasoning is below half of output.
**Proof**: E05, E06, E10
**Evidence basis**: transcript usage counts; list-price arithmetic.
**Dependencies**: none
**Tags**: cost, reasoning

## C04: A minimal harness carries a base context several times smaller
**Statement**: A purpose-built minimal harness starts a session with a base context several times smaller than the default harness and far smaller than the prefix the benchmark subagents carried.
**Conditions**: ratios from the readings below: the default harness is 5.9 to 8.6 times the minimal one (25,123 against 4,257 or 2,930), the benchmark subagents' 63k is 15 to 22 times it; local `claude -p`, CLI 2.1.351, Haiku, trivial prompt; this measures base size only, not proof quality, and whether the cloud harness allows such a prefix is untested.
**Sources**:
- 25,123 / 2,930 / 4,257 tokens and a 63k subagent prefix ← evidence/logs/bench_notes.md:146 «base context default harness 25,123 tok; minimal harness (1 tool) 2,930; (Bash,Edit,Read,Write) 4,257; benchmark subagents 63k (45.5k system + 17k prompt)» [result]
**Status**: supported
**Falsification criteria**: a different CLI version or prompt giving a materially different base size, or a minimal harness that fails the proof tasks.
**Proof**: E15
**Evidence basis**: one usage reading per configuration.
**Dependencies**: none
**Tags**: harness, context

## C05: Deny rules enforce a tool route where the auto-mode classifier blocks it
**Statement**: Permission deny rules enforce a restriction on an autonomous agent even beside a blanket allow rule and without the auto-mode classifier (Accept-edits mode), whereas in auto mode the classifier, not the rules, blocked the intended compile command.
**Conditions**: one cloud environment design; single runs; the refused command shapes differed slightly from the accepted probe commands.
**Sources**:
- zero classifier refusals in the proven run ← evidence/logs/bench_notes.md:117 «Refusals: 7, all by RULE (subcommandResults), zero by the classifier» [result]
- classifier refused the compile route twice in 7b ← evidence/logs/bench_notes.md:105 «the intended route `lake env lean` was refused by the classifier in 2 of 2 attempts» [result]
**Status**: supported
**Falsification criteria**: a run in Accept-edits mode in which a denied command executes, or in which the classifier refuses an allowed command.
**Proof**: E07, E09, E10
**Evidence basis**: refusal records in the session events (`refused_by`, `subcommandResults`).
**Dependencies**: none
**Tags**: infrastructure, permissions

## C06: Setup scripts are cut off, so pre-turn work needs a synchronous hook
**Statement**: The cloud platform ends a session setup script after a quarter of an hour or so, so a build that takes longer must finish in a synchronous session-start hook, which holds the first turn until it ends.
**Conditions**: observed on one platform over several environments; the exact limit is inferred from two cut-off setup scripts (about 15 to 17 minutes) and was not probed directly.
**Sources**:
- cut-off at about 15 to 17 minutes ← evidence/logs/bench_notes.md:83 «the platform ends the setup script after ~15-17 min» [result]
- the synchronous hook held the first turn ← evidence/logs/bench_notes.md:96 «the sync hook blocked the first turn for 18 min 15 s» [result]
**Status**: supported
**Falsification criteria**: a setup script that keeps running past 20 minutes, or a synchronous hook that does not delay the first turn.
**Proof**: E07, E08, E10
**Evidence basis**: environment-manager logs and session event timestamps.
**Dependencies**: none
**Tags**: infrastructure

## C07: Between runs of one task, cost moved with turns, not with thinking
**Statement**: On an identical proof task, the cheaper variant took fewer turns and so paid less cache-read cost, while its output tokens stayed about equal.
**Conditions**: one pair (round 5 versus round 6, one run each) where the prompt, the tools and a wrapper all changed together, so the cause is not isolated.
**Sources**:
- cache reads 1.41M to 0.89M units with output tokens equal ← evidence/logs/bench_notes.md:60 «Saving came from fewer turns (cache reads 1.41 -> 0.89M units), not less thinking.» [result]
**Status**: supported
**Falsification criteria**: a controlled pair in which the turn count falls and output tokens fall in proportion.
**Proof**: E04, E05, E06, E10
**Evidence basis**: usage sums for two runs.
**Dependencies**: C03
**Tags**: cost, turns

## C08: Compacting earlier than the default trigger lowers cost, wherever it falls
**Statement**: Cutting a long proof run's context earlier than the default trigger lowers its cost; the gain comes from when the cut happens, not from cutting at a proof boundary.
**Conditions**: a replay of eight transcripts that assumes the agent behaves identically after the cut; summary plus tail of 10k tokens; the measured compaction-call overhead. No live run has tested it.
**Sources**:
- earlier is what counts ← evidence/logs/bench_notes.md:126 «The gain is from compacting earlier than 368k, not from where.» [result]
- pooled gains of 6.1%, 11.5% and 11.2% ← evidence/logs/bench_notes.md:136 «last-boundary-only pooled +6.1%, boundary>=150k rule +11.5%, fixed T200 +11.2% (8 runs)» [result]
**Status**: hypothesis
**Falsification criteria**: a live A/B of three or more runs per arm with compaction at 200k versus the default on one task, showing under 5% saving or more error rounds after the cut.
**Proof**: E11, E12
**Evidence basis**: replay, not a live run; planned run E25.
**Dependencies**: C09
**Tags**: compaction, replay

## C09: A compaction can be started only by resuming in print mode, and is cache-shared
**Statement**: A manual compaction can be started programmatically only by resuming the session in print mode with a /compact command; it reuses the prompt cache of the pre-compaction context; and no hook or tool inside a running session starts one.
**Conditions**: local CLI 2.1.351, Haiku, one scratch session; not tested on a cloud session or on an Agent-tool subagent.
**Sources**:
- works in print mode ← evidence/logs/bench_notes.md:131 «`claude -p --resume ID "/compact <focus>"` works in print mode (manual trigger)» [result]
- cache-shared ← evidence/logs/bench_notes.md:132 «the call is fully prompt-cache shared (0.1x ctx)» [result]
- no in-session trigger ← evidence/logs/bench_notes.md:134 «Not found: any hook/tool that starts a compaction.» [result]
**Status**: supported
**Falsification criteria**: a hook or tool found that starts a compaction in a running session, or a compaction call that does not reuse the cache.
**Proof**: E12
**Evidence basis**: cost-state differences across one call.
**Dependencies**: none
**Tags**: compaction, harness

## C10: A long plan before the first compile does not reliably prevent later errors
**Statement**: Writing a long plan or proof draft before the first compile does not remove the later Lean error rounds; the largest such drafts all met errors afterwards.
**Conditions**: four runs, observational; the thinking text is encrypted, so where planning happened is inferred; one short proof compiled clean first time and cannot be separated from easier-statement and carry-over explanations.
**Sources**:
- four largest planning writes, each followed by error messages ← evidence/results/N25-planning.md «Lean error messages after the planning write: y2 7, r6 6, r3d 15, r3e 8» [result]
**Status**: supported
**Falsification criteria**: a set of ten or more runs in which the size or presence of a first write predicts an error-free first compile.
**Proof**: E13
**Evidence basis**: error-message counts per transcript; scripts in `src/execution/compact_plan2.py`.
**Dependencies**: none
**Tags**: planning, errors

## C11: Exact reuse is too rare to be a large lever
**Statement**: Identical statements and identical bodies are too rare in this corpus for deduplication or lemma-reuse orchestration to be a large saving, and reuse tooling did not lower measured cost.
**Conditions**: exact-match counts only; pattern-level templates (same AST shape) are a separate and larger share (30% of rows, 7% of lines) that was not tested as a lever.
**Sources**:
- identical bodies ← evidence/logs/bench_notes.md:140 «identical body 6% of rows» [result]
- identical statements ← evidence/logs/bench_notes.md:141 «140 declarations (0.6%) in 66 groups share identical statement text» [result]
- no tooling gain ← evidence/logs/bench_notes.md:143 «no gain (r2 1.66M vs 1.62M, r3 3.13M vs 3.17M; r5 with lean_reuse 2.75M vs r2 1.62M)» [result]
**Status**: supported
**Falsification criteria**: a controlled run in which pre-supplied same-shape lemmas cut the cost of a row by more than the spread within one arm.
**Proof**: E02, E04, E05, E14
**Evidence basis**: repository counts; round costs.
**Dependencies**: C01
**Tags**: reuse, orchestration

## C12: The all-in cost of the remaining work is dominated by work around the proofs
**Statement**: The remaining formalization is a multi-billion-token job whose cost at Haiku 5.5 prices is dominated by model writing, difftests and rework rather than by the proofs themselves.
**Conditions**: the 20/20/20/40 split is a guess anchored only on the proof share; one statement per row is assumed.
**Sources**:
- about $26.9k all-in, range $6.8k to $67k ← evidence/results/N30-plans-and-time.md «about $26.9k» [result]
- proof share about 20% ← evidence/logs/bench_notes.md:142 «Proof share ~20%.» [result]
**Status**: hypothesis
**Falsification criteria**: an end-to-end run of one row (E24) in which proof tokens are above 40% of the row's total.
**Proof**: E17
**Evidence basis**: a derivation from one proof run; reconstructed arithmetic.
**Dependencies**: C03
**Tags**: workload, estimate

## C13: Time to finish on a flat-rate plan is total dollar cost over the weekly cap
**Statement**: Under a flat-rate plan with a weekly quota, the time to finish is the total API-dollar cost divided by the plan's weekly cap, so token savings shorten the schedule in proportion.
**Conditions**: caps measured by a third party in API dollars; assumes they are fungible across models and constant per week; the index has no Haiku row; the 60% duty cycle is a guess.
**Sources**:
- Claude Ultra cap ← evidence/results/N30-plans-and-time.md «Claude Ultra cap $6,892 a month (115 accounts)» [input]
- Google AI Ultra cap ← evidence/results/N30-plans-and-time.md «Google AI Ultra cap $9,527 a month (33 accounts)» [input]
**Status**: hypothesis
**Falsification criteria**: a measured weekly-meter draw for a Haiku run on Claude Ultra that differs from its list-price dollars by more than 30%.
**Proof**: E17
**Evidence basis**: arithmetic on third-party caps.
**Dependencies**: C12
**Tags**: schedule, plans

## C14: An open-weight model would cost several times less per token mix, with unknown quality
**Statement**: At the token mix measured for a Haiku proof run, an open-weight model priced like DeepSeek-V4.1-Flash costs several times less than Haiku's list price per run, but its quality on this task is unmeasured.
**Conditions**: $0.157 against $1.053 per run is a factor of 6.7 off-peak (about 3.3 at peak prices); prices are `[pending: source not retained]`; off-peak pricing; cache-read discount assumed to apply; no Lean proof trial.
**Sources**:
- about $0.16 per run-equivalent, about $4.0k in total ← evidence/results/N34-open-weight.md «about $0.157 per run-equivalent, about $4.0k» [result]
**Status**: hypothesis
**Falsification criteria**: the five getopt statements run with that model failing to prove 5/5 within twice the tokens, or the retained price pages giving different prices.
**Proof**: E18
**Evidence basis**: list-price arithmetic on one token mix.
**Dependencies**: C12
**Tags**: pricing, open-weight

## C15: Syntax is not the obstacle for a Python-to-Lean transpiler; callees are
**Statement**: Almost all pure-Python todo rows use only a small syntactic subset, but most source lines sit in rows that call other project functions, so a syntax-directed transpiler needs models of the callees first.
**Conditions**: Lib rows only; AST classes are my definitions; C rows not measured.
**Sources**:
- basic syntax 72% of rows and 47% of lines; self-contained 25% and 10% ← evidence/logs/bench_notes.md:147 «basic-syntax-only 72% of rows / 47% of lines; self-contained (builtins only) 25% of rows / 10% of lines» [result]
- rerun 71.9% / 47.8% and 23.9% / 9.7% ← evidence/results/N36-transpiler.md «basic syntax 9,169 rows = 71.9%, 76,498 lines = 47.8%» [result]
**Status**: supported
**Falsification criteria**: a class definition under which most lines are self-contained, or a transpiler that handles callee-calling rows without callee models.
**Proof**: E16
**Evidence basis**: `ast` parse of 12,749 and 12,761 functions.
**Dependencies**: none
**Tags**: transpiler, coverage

## C16: A fifth of the todo rows are GUI, REPL, profiling or platform code
**Statement**: About a fifth of the todo rows belong to GUI, REPL, profiling and platform-heavy packages, which a scope policy could drop.
**Conditions**: a policy choice, not a harness change; the package list is mine.
**Sources**:
- 4,462 of 23,279 rows ← evidence/results/N37-scope.md «4,462 rows = 19.2% of the 23,279 todo rows» [result]
**Status**: supported
**Falsification criteria**: a recount of the tsv files giving a share below 15% or above 25%.
**Proof**: E20
**Evidence basis**: tsv recount at commit ba37d6cf.
**Dependencies**: none
**Tags**: scope

## C17: With the model fixed, the estimated stack saves about 80%, below the 85% target
**Statement**: With the model fixed, the estimated stack of harness and workflow levers saves less than the target against the all-in baseline in its central case, and reaches the target only if the stateless-loop lever and the mechanical-gate lever both land near their optimistic ends.
**Conditions**: the target is 85% savings and the central estimate is 79.6%; every lever value is an estimate; the component shares are a guess; the model has no term for failed attempts, escalation or quality loss; one-off build cost is included.
**Sources**:
- central 79.6%, pessimistic 40.1%, optimistic 92.3% ← evidence/results/N39-stack.md «central  79.6% ($5,479)» [result]
- loop plus gates at their optimistic ends 86.2% ← evidence/results/N39-stack.md «agent+rework both optimistic ->  86.2%» [result]
- fewer than 1% of Monte Carlo draws pass 85% ← evidence/results/N39-stack.md «P(>85%)  0.71%» [result]
**Status**: hypothesis
**Falsification criteria**: pilots E21 to E24 measure the loop's remaining fraction above 0.65, or the gates' above 0.80, which would drop the central case below 70%; measured values at or below 0.28 and 0.25 would make 85% reachable.
**Proof**: E19
**Evidence basis**: a computation on estimated inputs; the scenario table is deterministic, the Monte Carlo was re-run and differs slightly from the first.
**Dependencies**: C04, C12, C15, C16, C18, C19, C20, C21, C22, C23
**Tags**: savings, stack, estimate

## C18: A stateless generate-verify-repair loop cuts the agent cost to about 40% of baseline
**Statement**: Replacing a long conversation with a script that gives the model one row pack, compiles outside the model, and feeds back only the errors, cuts the cost of the agent work because the prefix is small and the context does not grow.
**Conditions**: not run; central 0.40, range 0.28 to 0.65 of baseline; assumes the same proof quality per attempt and no more than a few attempts per row.
**Sources**:
- base sizes that make it plausible ← evidence/results/N21-harness-base-size.md «2,930 tokens» [result]
**Status**: hypothesis
**Falsification criteria**: the five getopt statements through a minimal-harness stateless loop cost more than 1.3M cost units (0.65 of the 7c run's 2.00M) or fail to prove 5/5.
**Proof**: E21
**Evidence basis**: pending
**Dependencies**: C03, C04
**Tags**: loop, harness

## C19: Mechanical gates inside the loop cut rework to about 45% of baseline
**Statement**: Running the mutation test, the forbidden-word scan, the axiom check and the full difftest agreement inside the loop catches the hollow and false rows that review currently finds later, so rework falls.
**Conditions**: not run; central 0.45, range 0.25 to 0.80 of the rework cost; the mutation test replaces the model with `fun _ => .error` and checks that the theorem fails.
**Sources**:
- review failure rate the gates would target ← AGENTS.md:11 «than half of the rows it checked held up (21% in `functools.py`)» [input]
**Status**: hypothesis
**Falsification criteria**: run on already-proven rows, the gates flag fewer than half of the rows that reviewers marked hollow under `coverage/review/`, or flag more than a fifth of rows reviewers marked faithful.
**Proof**: E22
**Evidence basis**: pending
**Dependencies**: C12
**Tags**: gates, rework

## C20: An automation battery before the model removes part of the proof work
**Statement**: Trying `rfl`, `decide`, `omega`, `simp` and `grind` at each goal before any model call closes some goals for free, so the proof share falls.
**Conditions**: not run on a target set; central 0.80 of the proof cost, range 0.65 to 0.95; `lean_try.py` already runs such a battery on request, but agents rarely ran it (once in round 4, never in rounds 5 to 7c), so there is no usage evidence either way.
**Sources**:
- the battery ran zero times in the proven 7c run ← evidence/logs/bench_notes.md:118 «lean_try 0» [result]
**Status**: hypothesis
**Falsification criteria**: on the proven theorems of this repository, the battery closes under 5% of first goals.
**Proof**: E23
**Evidence basis**: pending
**Dependencies**: C12
**Tags**: automation, proof

## C21: Difftest generators derived from the AST cut the difftest cost to about half
**Statement**: Generating edge-heavy difftest cases from the function's own branches, instead of having the model write the generator, cuts the difftest share.
**Conditions**: not run; central 0.50, range 0.35 to 0.80 of the difftest cost; the 100% agreement gate still applies.
**Sources**:
- generator rules the repository sets ← AGENTS.md «Edge-heavy generation: 0, ±1, boundaries of every `if` in the source,» [input]
**Status**: hypothesis
**Falsification criteria**: a generated difftest for ten sample rows that misses a branch a hand-written one hits, or that needs model repair more than once per row on average.
**Proof**: E24
**Evidence basis**: pending
**Dependencies**: C12
**Tags**: difftest, generation

## C22: A mirror transpiler removes part of the model-writing cost
**Statement**: A transpiler that writes the mirrored Lean model for self-contained Python rows removes part of the model-writing cost, and a larger part once callee models exist.
**Conditions**: not built; central 0.72 of the model cost, range 0.50 to 0.90; reach limited by C15 (a quarter of the rows and a tenth of the lines are self-contained).
**Sources**:
- coverage ceiling ← evidence/results/N36-transpiler.md «self-contained 3,046 rows = 23.9%, 15,491 lines = 9.7%» [result]
**Status**: hypothesis
**Falsification criteria**: transpiled models for a sample of ten self-contained rows fail the difftest at a rate that needs more model repair than writing from scratch.
**Proof**: E16
**Evidence basis**: coverage numbers only; no transpiler exists.
**Dependencies**: C15
**Tags**: transpiler, model

## C23: Batch, off-peak pricing and an effort cap add a few points each
**Statement**: Batch or off-peak pricing, and a cap on thinking effort, would reduce cost further; the effort cap may count as changing the model, and the batch discount for Haiku 5.5 has not been checked.
**Conditions**: unverified prices; the effort cap is reported separately in the stack (central 0.88, range 0.75 to 0.95).
**Sources**:
- the effort lever alone moves the central case about 2.5 points ← evidence/results/N39-stack.md «effort  ->  82.1%» [result]
**Status**: hypothesis
**Falsification criteria**: the batch price page for Haiku 5.5 showing no discount, or a capped-effort run proving fewer statements.
**Proof**: E19
**Evidence basis**: model only; planned check E26.
**Dependencies**: C17
**Tags**: pricing, effort

## C24: Rows generated from bytecode with a boilerplate statement did not pass the review standard
**Statement**: The Phase 1 rows generated from bytecode, whose statement says only that the function's own bytecode executes along a certified path, failed the review standard's property test in a stratified sample, so they did not count as coverage.
**Conditions**: 40 of 2,002 generated entries, drawn with seed 20261218 in thirds by specification size; one reviewer (the same model family that wrote this analysis), one pass, by reading, strict about the AGENTS.md rules on constants and wrong-function tests; nothing built; the fidelity of the Lean evalFrame to CPython was not checked, and the mechanism (a mutated function gets an equally proven specification) was inferred from reading the generator and not run. The owner removed the generated rows in a later commit.
**Sources**:
- zero faithful rows in the sample ← evidence/results/N49-sample40-review.md «FAITHFUL 0, HOLLOW 40» [result]
- the property test failed on all of them ← evidence/results/N49-sample40-review.md «PROPERTY no for 40 of 40» [result]
- the verdict rule used ← coverage/REVIEW_PROMPT.md:30 «The verdict is FAITHFUL only if every answer is yes; otherwise HOLLOW.» [input]
- the credits were later removed ← evidence/results/N50-owner-update.md «all deleted» [result]
**Status**: supported
**Falsification criteria**: independent reviewers, following coverage/REVIEW_PROMPT.md on the same 40 rows, marking more than 4 of them faithful; or a mutant of one of these functions failing its generated theorem.
**Proof**: E29, E30
**Evidence basis**: reading of the 40 specifications and sources; verdicts in `evidence/logs/phase1_sample40_verdicts.tsv`.
**Dependencies**: C25
**Tags**: hollow, bytecode-wp, review

## C25: Most functions the Phase 1 sweep could handle have nothing to state beyond their body
**Statement**: Most functions the Phase 1 sweep handled are shapes whose only available statement is the body itself (forwarders, raise-only stubs, getters, constants), and none of them contains a branch, loop or exception handler.
**Conditions**: classification of 2,002 specifications by a script, approximate; direct opcode count over 1,971 code objects; the eligible set is loop-free and branch-free, so it is a biased subset of the todo rows and says nothing about the harder functions.
**Sources**:
- forwarding calls are the largest shape ← evidence/results/N48-bytecode-wp-static.md «forwarding calls | 44%» [result]
- no branch, loop or handler opcode in any code object ← evidence/results/N48-bytecode-wp-static.md «none contains POP_JUMP_IF, FOR_ITER, JUMP_BACKWARD, PUSH_EXC_INFO, RERAISE, CHECK_EXC_MATCH or YIELD_VALUE» [result]
- the combined share ← evidence/results/N48-bytecode-wp-static.md «about 77% are shapes where the only statement available is the body itself» [result]
**Status**: supported
**Falsification criteria**: an exact classifier showing that fewer than half of the 2,002 specifications fall in these shapes, or a branch, loop or handler opcode in any of the 1,971 code objects.
**Proof**: E28, E29
**Evidence basis**: static counts on the pushed branch; no build.
**Dependencies**: none
**Tags**: bytecode-wp, shapes

## C26: With the generator's gates as they stand, a pipeline-only run credits none of the remaining encodings rows
**Statement**: Applying the generator's own eligibility, path and review-validation functions to the remaining Lib/encodings todo rows leaves no row that passes every gate.
**Conditions**: commit 6426b097 of tooling/bytecode-wp; 201 of 203 todo rows matched a code object; one path and 50 steps per row; read-only; nothing built; the 98 rows with no path may reflect those limits and not the explorer.
**Sources**:
- no row passes ← evidence/results/N51-gates-encodings.md «| pass | passes every generator gate | 0 |» [result]
- the largest group has no path ← evidence/results/N51-gates-encodings.md «| no-path | eligible opcodes, no path found | 98 |» [result]
- recorded when it was run ← evidence/logs/encodings_notes.md:66 «0 of 201 pass every gate» [result]
**Status**: supported
**Falsification criteria**: rerunning with larger path and step limits, or at a later commit, and finding any row that passes every gate and survives the review standard.
**Proof**: E30, E31, E36
**Evidence basis**: `src/execution/encodings_gate_census.py` against the pushed branch.
**Dependencies**: C24
**Tags**: bytecode-wp, gates, encodings

## C27: The charmap rows are credited through one shared template, so their value rests on that template's own review
**Statement**: The charmap rows in Lib/encodings were credited with one shared proof term and abstract callees, so they show reuse of one external specification across a parametric family, and their credit depends on whether that specification passes review, not on per-file properties.
**Conditions**: not reviewed against the review standard by anyone in this investigation; two independent generators (a Haiku session and the owner's script) produced the same rows and the same term; no difftest was run by the session; hypothesis because the template specification itself was not read against the property test.
**Sources**:
- one shared term ← evidence/results/N47-encodings-session1.md «all 70 proofs are the identical term MatchesTemplate.toSpec» [result]
- the session stated scope limits ← evidence/results/N47-encodings-session1.md «the child's entries stated scope limits (abstract callees,» [result]
- the standard it must meet ← AGENTS.md:51 «A row needs a theorem that unfolds that function's body.» [input]
- the gap ← evidence/results/N47-encodings-session1.md «I did not re-review the 350 rows» [result]
**Status**: hypothesis
**Falsification criteria**: a strict review of a random sample of the 350 rows finding at least 90% faithful (the template is a real specification), or finding that most are hollow (reuse of a hollow template).
**Proof**: E32, E35
**Evidence basis**: pending
**Dependencies**: C24
**Tags**: charmap, reuse, spec-family

## C28: A keep-alive trigger cost real money while nothing was produced
**Statement**: Keeping a finished session alive with a self-scheduled hourly wake-up spent a share of its total cost on turns that produced nothing, and the session could not remove the trigger itself under the auto-mode classifier.
**Conditions**: one session; usage read from the session record, which is not retained; the trigger was my design and I did not delete it when the work ended.
**Sources**:
- the share of the cost ← evidence/results/N47-encodings-session1.md «about $0.25 from 8 idle wake-ups» [result]
- the child could not stop it ← evidence/results/N47-encodings-session1.md «could not delete it because the auto-mode classifier refused the deletion» [result]
**Status**: supported
**Falsification criteria**: a second keep-alive run whose idle wake-ups cost under a tenth of its total.
**Proof**: E32
**Evidence basis**: one session record.
**Dependencies**: none
**Tags**: cost, keep-alive

## C29: A session allowed to hand-model rejected rows spent its first half hour on one hard module and credited nothing
**Statement**: A Haiku session whose brief let it hand-model any row the pipeline would not credit spent its first half hour writing Lean by hand for one module with real properties, and committed no row before the owner stopped it.
**Conditions**: one session; its early steps were not read, so what it did in the first minutes is unknown; cost read from the session record.
**Sources**:
- the token and unit count ← evidence/logs/encodings_notes.md:47 «1,293,698» [result]
- the list cost ← evidence/logs/encodings_notes.md:48 «0.6217» [result]
- the outcome ← evidence/logs/encodings_notes.md:53 «Result: sunk cost, no rows.» [result]
- nothing credited or committed ← evidence/results/N52-encodings-session2.md «| credited | rows and commits | 0 rows, 0 commits |» [result]
**Status**: supported
**Falsification criteria**: not applicable to a single recorded run; replication would show whether the same brief gives the same behaviour.
**Proof**: E33
**Evidence basis**: session usage record and branch state.
**Dependencies**: C26
**Tags**: cost, encodings, hand-modelling

## C30: The brief, not the model, steered the session to hand-modelling
**Statement**: Because the pipeline credited nothing on these rows and the brief offered hand-modelling for rows the pipeline rejects, the second branch of the brief was the only one the session could take, and a brief without that fallback would have kept it on the pipeline.
**Conditions**: inferred from the end of the run and the brief; the early steps were not read, so whether it tried the extractor first is not known.
**Sources**:
- the brief ← evidence/logs/encodings_notes.md:56 «the brief said to use the bytecode_wp tooling only where it yields a passing row, otherwise model by hand» [result]
- no generator run visible ← evidence/results/N52-encodings-session2.md «No extraction or WP-generator run was visible in those steps.» [result]
- nothing for the pipeline to credit ← evidence/results/N51-gates-encodings.md «| pass | passes every generator gate | 0 |» [result]
**Status**: hypothesis
**Falsification criteria**: reading the first steps of the transcript and finding that the session ran the extractor and chose to hand-model for reasons unrelated to the brief; or a rerun with a brief that forbids the fallback and still hand-models.
**Proof**: E33, E40
**Evidence basis**: pending
**Dependencies**: C26, C29
**Tags**: brief, harness

## C31: Non-hollow coverage needs an external specification and mechanical proofs, with a filter in front of the proofs
**Statement**: Rows from bytecode become non-hollow only if the specification comes from outside the body, reused across a family or proposed by a small-context model from docstrings, tests and invariants, and if the proofs are discharged by the bytecode WP engine and domain automation without a model stepping the VM by hand; a specification should first be tested for truth on the real interpreter and for failure on mutants, and generating the mirror should be a separate gate from crediting a row.
**Conditions**: the owner's design thesis, adopted here as the working plan; no specification has been proposed, filtered or proved by this pipeline yet; the amendment to the earlier policy is that the model may propose specifications but does not author proofs.
**Sources**:
- the premise ← evidence/logs/encodings_notes.md:71 «Auto-generating specs from bytecode will not reach <1% non-hollow coverage.» [input]
- the spec source ← evidence/logs/encodings_notes.md:72 «External behavioural specs, reused across parametric families where possible» [input]
- the filter ← evidence/logs/encodings_notes.md:79 «Only survivors go to the proof stage.» [input]
- why a spec must come from outside ← evidence/results/N49-sample40-review.md «FAITHFUL 0, HOLLOW 40» [result]
- the generation gate rejects shapes a mirror layer would still emit ← evidence/results/N51-gates-encodings.md «| forwarder | rejected as single-call forwarders | 49 |» [result]
- the standard the filter mechanises ← AGENTS.md:57 «Test a theorem by asking what wrong function would also satisfy it.» [input]
**Status**: hypothesis
**Falsification criteria**: on a sample of 40 Lib todo rows, fewer than 20% of proposed specifications surviving both filters, or fewer than 20% of survivors being discharged by the engine without model-written proof steps (thresholds chosen here, not derived).
**Proof**: E37, E38
**Evidence basis**: pending
**Dependencies**: C24, C25, C26
**Tags**: design, spec-layer, pipeline

## C32: The bytecode route reaches only the pure-Python rows
**Statement**: The bytecode WP route applies to the Lib rows, about three fifths of the todo rows, and not to the C-side rows, whose route (Phase 4) is a plan only.
**Conditions**: counts of todo rows at the tree of commit ba37d6cf; some Lib rows are scope-excluded, so the reachable share is lower; the C route was not examined.
**Sources**:
- rows by area ← evidence/results/N37-scope.md «23,279 total: Lib 14,067, Modules 3,598, Python 3,483, Objects 1,999, Parser 132» [result]
- the C side ← evidence/logs/encodings_notes.md:77 «The 9,212 C-side rows» [result]
- status of the C route ← evidence/logs/encodings_notes.md:77 «Phase 4, a plan only.» [result]
**Status**: supported
**Falsification criteria**: a working route that credits C-side rows from bytecode, or a recount in which Lib is not the majority.
**Proof**: E20, E36
**Evidence basis**: coverage tsv recount.
**Dependencies**: none
**Tags**: scope, reach

## C33: Finishing the encodings rows takes about a day or two of one session and all of CPython about half a year, serially
**Statement**: Under the per-row time guesses in use, finishing the remaining encodings rows would take about a day or two of one session, and all of CPython would take about half a year of one serial session, falling to about ten days with twenty parallel sessions.
**Conditions**: estimates, not measurements; the per-row figure was reconstructed and its derivation was not fully retained; the encodings case is a best case; the first encodings session credited only pre-proven rows and so did not test the figure; under the pipeline-first policy the real constraint is how many rows the pipeline can credit (C26), not time.
**Sources**:
- encodings case ← evidence/results/N46-duration-estimates.md «| encodings | 203 todo rows in 49 files | about 30 h central, range 12 h to 80 h, one serial session |» [result]
- whole-corpus central case ← evidence/results/N46-duration-estimates.md «| all-central | whole todo set | 3,973 h (166 days), one serial session |» [result]
- the weakness of the input ← evidence/results/N46-duration-estimates.md «that derivation was not fully retained» [result]
**Status**: hypothesis
**Falsification criteria**: a measured hours-per-row from a run that credits rows through the full standard and falls outside 6 to 24 minutes per row (range chosen here).
**Proof**: E34, E39
**Evidence basis**: derivation from per-row guesses.
**Dependencies**: C26
**Tags**: time, estimate
