# Artifacts

## Goal-state and lookup scripts
**File(s) in repo**: scripts/lean_goal.py, scripts/lean_server.py, scripts/lean_reuse.py, scripts/lean_find.py, scripts/lean_try.py, scripts/lean_check.py, scripts/shim/lake
**Nature**: tools under test
**What it does / contains**: goal state at a line, a persistent diagnostics server, proven-theorem search by definition, declaration lookup, a tactic battery at a goal, and a `lake` wrapper that appends hints on errors.
**How to use / run**: `python3 scripts/lean_reuse.py STATEMENT`; `lake env lean FILE` goes through the wrapper when the shim is first on PATH.
**Claims supported**: C01, C07, C11, C20

## Transcript cost script
**File(s) in repo**: scripts/bench/transcript_cost.py
**Nature**: analysis script (on this branch before this artifact)
**What it does / contains**: sums per-message usage in subagent transcripts, prices it at assumed ratios, simulates compaction thresholds.
**How to use / run**: see `scripts/bench/README.md` "Reproducing the numbers".
**Claims supported**: C01, C02, C03

## Earlier write-up of rounds 1 to 3
**File(s) in repo**: scripts/bench/README.md
**Nature**: report (on this branch before this artifact)
**What it does / contains**: findings for rounds 1 to 3, lessons for running the benchmark, and untested tool ideas.
**How to use / run**: read.
**Claims supported**: C01, C02

## Analysis scripts copied from the session scratchpad
**File(s) in repo**: src/execution/compact_*.py, src/execution/bench_*.py, src/execution/bench4_tool_use4.py
**Nature**: analysis scripts, copied as transcribed, with ids redacted
**What it does / contains**: transcript parsing, compile-boundary detection, compaction replay, planning-versus-error analysis, harness-figure probe, per-session pricing.
**How to use / run**: they read subagent transcripts that are not in the repository; paths inside them point at the original scratch locations.
**Claims supported**: C02, C08, C10

## Scoring scripts
**File(s) in repo**: src/execution/score5.sh, src/execution/score6.sh, src/execution/score7c.sh
**Nature**: scoring scripts, copied as transcribed
**What it does / contains**: diffstat, forbidden-word scan, protected-file check, registry check, `lake build`, audit, `#print axioms`.
**How to use / run**: they assume the original scratch trees; they document the scoring protocol.
**Claims supported**: C05, C07

## Environment and rule scripts
**File(s) in repo**: src/execution/env_setup7.sh, src/execution/rules_body.py
**Nature**: environment setup (cloud) and the deny-rule generator
**What it does / contains**: writes the 140 deny and 13 allow rules to the managed settings, installs the `lake` launcher before the build, builds with a 540-second cap, and finishes the build in a synchronous SessionStart hook.
**How to use / run**: pasted as the cloud environment's setup script; needs the branch checked out in the working directory.
**Claims supported**: C05, C06

## Stack model and transpiler coverage
**File(s) in repo**: src/execution/stack_model.py, src/execution/transpiler_coverage.py
**Nature**: reconstructed computation scripts
**What it does / contains**: the savings stack with Monte Carlo; the AST classification of Lib todo rows.
**How to use / run**: `python3 -I src/execution/stack_model.py`; `python3 -I src/execution/transpiler_coverage.py coverage/methods /opt/py315/lib/python3.15`.
**Claims supported**: C15, C17, C22

## Prompts
**File(s) in repo**: src/prompts/*.md
**Nature**: the prompts given to the agents in rounds 1, 4, 5, 6, 7a and 7c
**What it does / contains**: task text, rules, helper-script description and report format.
**How to use / run**: read; cloud edits for 7a and 7c are the difference from round 6.
**Claims supported**: C05, C07

## Gate census for Lib/encodings
**File(s) in repo**: src/execution/encodings_gate_census.py
**Nature**: transcribed read-only script; the scratch path to the checkout of tooling/bytecode-wp is a placeholder
**What it does / contains**: for each todo row of Lib/encodings, finds its code object and applies the generator's eligibility, path and review-validation functions in order, printing the tally by failure reason.
**How to use / run**: `/opt/py315/bin/python3 -I src/execution/encodings_gate_census.py` after setting WT to a checkout of tooling/bytecode-wp at 6426b097.
**Claims supported**: C26

## Phase 1 sample verdicts
**File(s) in repo**: evidence/logs/phase1_sample40_verdicts.tsv
**Nature**: data, tab-separated: file, line, name, verdict, mirror, property, settled, reason
**What it does / contains**: the 40 strict verdicts of the sample review.
**How to use / run**: read; the sample was drawn with seed 20261218 in thirds by specification size.
**Claims supported**: C24

## Phase 1 review data
**File(s) in repo**: evidence/logs/phase1_review/phase1_population.json, evidence/logs/phase1_review/phase1_sample40.json, evidence/logs/phase1_review/phase1_sample40_sources_and_specs.txt
**Nature**: data; the population (2,002 entries), the sample (40) and a text dump of each sampled row
**What it does / contains**: for each generated entry the batch, id, Python file, function, statement, source, specification, path and instruction counts; the text dump shows source and specification side by side.
**How to use / run**: read; load the JSON files with any JSON parser.
**Claims supported**: C24, C25
