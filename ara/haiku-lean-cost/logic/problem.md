# Problem

## Observations

### O1: A proof task costs about a dollar and a quarter of a million output tokens
**Statement**: The best measured Haiku 5.5 run that proved five open statements of `Lib/getopt.py` used 156,579 output tokens and about $1.05 at list price (2.00M cost units), most of it hidden reasoning.
**Evidence**: evidence/results/N19-round7c.md
**Implication**: the whole remaining job is a multi-billion-token job; the per-token mix, not the price per token, is what a harness can change.

### O2: Reasoning is paid twice
**Statement**: 81% to 90% of output tokens are reasoning, and reasoning stays in context, so it is also what every later turn re-reads as cache-read cost.
**Evidence**: evidence/results/N19-round7c.md, evidence/results/N10-round5.md, evidence/results/N12-round6.md
**Implication**: cost falls when there are fewer turns or a smaller context per turn, even if the amount of thinking per theorem stays the same.

### O3: Goal-state tools did not change cost
**Statement**: Querying the proof state (`lean_goal.py`, `lean_server.py`) did not measurably cut cost or time in rounds 2 and 3, and later reuse and hint tools did not either.
**Evidence**: evidence/results/N04-round2.md, evidence/results/N05-round3.md, evidence/results/N31-reuse.md
**Implication**: a tool that saves the agent a lookup is worth less than a change to how many turns, how much context, or how much model work a row needs.

### O4: The fixed prefix is large
**Statement**: The benchmark subagents carried a 63k-token prefix on every turn; a minimal custom harness measured 2.9k to 4.3k tokens, and the default harness 25.1k.
**Evidence**: evidence/results/N21-harness-base-size.md
**Implication**: part of the cache-read cost is prefix that a purpose-built loop would not carry.

### O5: Long runs compact late
**Statement**: Default auto-compaction fired at 368k to 406k context tokens and cut the context to 12k to 70k. Replays say earlier compaction would have been cheaper.
**Evidence**: evidence/results/N05-round3.md, evidence/results/N22-compaction-replay.md
**Implication**: when a run is cut matters more than where.

### O6: Autonomous cloud runs need an enforced tool route
**Statement**: Asking an agent to use a tool route is not enough (mandatory tools were not used); deny rules enforce it, but in auto mode the permission classifier refused the intended compile command, and setup scripts are cut off after about 15 to 17 minutes.
**Evidence**: evidence/results/N10-round5.md, evidence/results/N14-round7a.md, evidence/results/N15-round7b-probes.md, evidence/results/N17-round7b-run.md, evidence/results/N19-round7c.md
**Implication**: any cheaper loop must be run by a script outside the model, or inside an environment where the route is enforced.

### O7: Exact duplication is rare
**Statement**: 6% of Lib todo rows have an identical body and 0.6% of Lean declarations share a statement.
**Evidence**: evidence/results/N31-reuse.md
**Implication**: orchestrated reuse is not a large lever; pattern-level templates might be, but were not measured.

### O8: Rows generated from bytecode were all hollow in a strict sample
**Statement**: In a strict reading review of 40 sampled Phase 1 rows, none passed the property test; about three quarters of the generated rows are shapes whose only possible statement is the body.
**Evidence**: evidence/results/N49-sample40-review.md, evidence/results/N48-bytecode-wp-static.md
**Implication**: coverage that counts rows passing review needs a specification from outside the body; the generator can supply the mirror and the proof, not the property.

### O9: A manual fallback in a brief becomes the main path
**Statement**: A session told to use the tooling where it yields a passing row and otherwise to model by hand hand-wrote Lean for half an hour, because the tooling credited nothing on those rows.
**Evidence**: evidence/results/N52-encodings-session2.md, evidence/results/N51-gates-encodings.md
**Implication**: for a pipeline run, the brief should not offer a fallback that does the pipeline's work.

## Gaps

### G1: No measured cost for a whole row
**Statement**: Every measured run is a proof-only task on a prepared checkpoint (round 1 did a whole module of 8 rows once, with one agent per arm and no cost record). Model, difftest and rework costs per row are unmeasured; their shares are guesses.
**Caused by**: the benchmark was built to compare proof tooling.
**Existing attempts**: round 1 only.
**Why they fail**: one module, no cost accounting, and the two arms chose different statements.

### G2: No measurement of a stateless loop
**Statement**: Only the base sizes of a minimal harness are measured; no run has used one on a proof task.
**Caused by**: all runs used the stock Agent-tool subagent or a stock cloud session.
**Existing attempts**: none.
**Why they fail**: n/a.

### G3: No measurement of mechanical gates against review
**Statement**: The proposal to run mutation and forbidden-word checks inside the loop has not been compared with the reviewers' verdicts already recorded under `coverage/review/`.
**Caused by**: gates were not part of any benchmark round.
**Existing attempts**: AGENTS.md describes the checks for humans and reviewers.
**Why they fail**: n/a.

### G4: Quality of other models on this task is unknown
**Statement**: The model is fixed at Haiku 5.5 for this question, and the open-weight cost estimate has no proof-quality data behind it.
**Caused by**: no run used another model on a proof target.
**Existing attempts**: none here.
**Why they fail**: n/a.

### G5: Batch and off-peak prices for Haiku 5.5 are unverified
**Statement**: The agent-loop lever assumes a 50% batch discount; it was not checked.
**Caused by**: no pricing page for batch was read.
**Existing attempts**: none.
**Why they fail**: n/a.

### G6: No specification source has been run through the pipeline
**Statement**: Specifications proposed from docstrings and tests, the filter that tests them against the interpreter and against mutants, and the mechanical proof discharge have not been tried together on any row.
**Caused by**: the generator produces mirrors only, and its callee models cover one module.
**Existing attempts**: the charmap template, whose own review is open (C27).
**Why they fail**: the template does not generalize beyond templated packages, and the engine lacks loop, exception and callee support (C26).

### G7: The per-row time and the Lib-wide reach of the gates are untested
**Statement**: The 12-minute row time has no measurement behind it, and the gates were run only on one package.
**Caused by**: no run has credited rows through the full standard, and no census covered the other packages.
**Existing attempts**: the duration estimates (N46).
**Why they fail**: they rest on a reconstructed figure.

## Key Insight
**Insight**: The cost of a Lean proof agent is mostly (turns x context) x reasoning, so cheap formalization needs fewer turns, a smaller context per turn, and fewer rows reaching the model at all, not a faster proof-state query.
**Derived from**: O1, O2, O3, O4, O5, G1.
**Enables**: a harness where a script drives generate-verify-repair with mechanical checks outside the model; the claims C17 to C23 estimate what that could save with the model fixed.

## Assumptions
A1: Cost units weigh input 1x, cache write 1.25x, cache read 0.1x, output 5x; the 7c run's list cost fixes the price at $0.526 per million units.
A2: One proved statement costs about 31k output tokens, and each todo row needs about one statement.
A3: The all-in work splits 20% proof, 20% model, 20% difftest, 40% rework (a guess).
A4: The model stays Haiku 5.5; effort caps are reported separately because they may count as changing the model.
A5: Replays of compaction assume the agent behaves the same after a cut.
A6: Plan caps measured in API dollars are fungible across models and constant per week (untested).
