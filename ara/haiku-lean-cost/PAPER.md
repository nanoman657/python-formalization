---
title: "What does it cost a fixed small model to formalize CPython in Lean, and how much could harness changes save?"
authors: ["nanoman657 (repository owner)", "Claude Code agents (Anthropic), working under the owner's instructions"]
year: 2026
venue: "none (repository artifact on branch tooling/lean-goal-state; not peer reviewed)"
doi: "none"
ara_version: "1.0"
domain: "AI-assisted formal verification; agent cost engineering"
keywords: ["Lean 4", "CPython formalization", "Haiku 5.5", "agent harness", "prompt caching", "compaction", "cost model"]
claims_summary: "33 claims: 18 supported by measured runs or direct counts at pilot sample sizes, 15 hypotheses (replays, estimates, designs and levers not yet run). With the model fixed, an estimated stack of harness and workflow levers saves about 80% of the all-in cost, below an 85% target. A later review found none of 40 sampled bytecode-generated rows faithful, and the pipeline own gates credit none of the remaining encodings rows."
abstract: "Between 15 and 17 December 2026 we ran seven rounds of Haiku 5.5 agents doing Lean 4 proof work in this repository, with and without goal-state tools, and analysed cost from per-message usage. Goal-state tools did not change cost; hidden reasoning is about 80% to 90% of output and, by staying in context, the main driver of cache-read cost; the default harness carries a base context six to nine times a minimal one (and the benchmark subagents fifteen to twenty times); compaction replays suggest cutting earlier saves about 11%; and deny rules in Accept-edits mode enforce a tool route where the auto-mode classifier blocked it. We then priced the remaining formalization at about $26.9k all-in (an estimate whose component shares are guesses) and built a lever stack for more than 85% savings with the model fixed. Its central estimate is 79.6% (about $5.5k); fewer than 1% of Monte Carlo draws exceed 85%. The levers are hypotheses with falsification criteria; the cheapest tests are listed. On 18 and 19 December we extended the record to the Lib/encodings sessions and the owner bytecode-to-Lean pipeline: a strict review of 40 sampled generated rows found none faithful because they restate the function body; the pipeline gates credit none of the 201 matched remaining encodings rows; a Haiku session allowed to hand-model rejected rows spent $0.62 in half an hour and credited nothing; and the working plan became a pipeline-first run with external specifications, a truth-and-mutation filter and mechanical proofs, none of which has been run."
---

# What does it cost a fixed small model to formalize CPython in Lean, and how much could harness changes save?

## Overview

This is an agent-native research artifact (ARA) in the sense of the ARA-Labs schema, written by hand from session notes, run records and analysis scripts. It records one investigation: benchmarking small-model Lean proof agents (Haiku 5.5, effort max) on this repository, finding where the cost goes, and estimating what harness and workflow changes could save with the model unchanged.

How to read it. Claims in `logic/claims.md` carry a status. `supported` means measured in the cited runs at pilot sample sizes (one to three runs per arm), not replicated. `hypothesis` means a replay under a stated assumption, an estimate, or a lever that has not been run. The headline savings figure is an estimate built from guessed inputs; claim C17 says which inputs and what would falsify it. The proposed experiments E21 to E27 and E35 to E40 are the tests that would replace the guesses.

A second part, added on 2026-12-19, records the work that followed on Lib/encodings and on the owner branch tooling/bytecode-wp: the two Haiku encodings sessions, the strict review of 40 generated rows, the gate census, the duration estimates, and the design thesis that non-hollow coverage needs an external specification plus mechanical proofs (claims C24 to C33, trace nodes N46 to N62). Its measurements are single runs and single readings; the bytecode-WP code itself lives on that other branch and is cited by commit.

Where this deviates from the ARA schema (Seal Level 1 as described in the schema's validation checklist, not run through the official validator, which was not obtained):

- No `evidence/tables/` or `evidence/figures/` with paired `.png` files: the sources are notes and transcripts, not a paper with numbered tables and figures. Result tables are in `evidence/results/`.
- Raw transcripts, scratch trees and fetched third-party CSVs are not in the repository (`evidence/logs/log_pointers.md`).
- Claims cite `evidence/logs/bench_notes.md` by line number; that file is a verbatim copy of the running notes with cloud session and environment ids redacted. Claims C26 to C32 cite `evidence/logs/encodings_notes.md` the same way, with session and trigger ids redacted.
- The usage figures for the two encodings sessions were read from the platform session record at the time and are not retained; the result records state them as read.
- A staging area is not used.
- `src/execution/` files carry a `# Grounding:` first line: `transcribed` for copies of scripts that ran, `reconstructed` for two scripts whose first inline run was lost (their outputs reproduce the first figures to within about two points, stated in the result records).
- Prices for open-weight models and for Neon were read from third-party pages whose URLs were not kept; they are marked `[pending: source not retained]`.

## Layer Index

### Cognitive layer (`logic/`)

| File | Contents |
|---|---|
| logic/problem.md | 9 observations (O1 to O9), 7 gaps (G1 to G7), the key insight, assumptions A1 to A6 |
| logic/claims.md | 33 claims (C01 to C33): 18 supported, 15 hypotheses |
| logic/concepts.md | 20 terms: cost unit, cache-read cost, reasoning share, base context, minimal harness, compaction, proof boundary, forced tools, Accept-edits mode, stateless loop, row pack, mutation gate, hollow row, all-in baseline, savings stack, mirror layer, credit gate, spec family, pipeline-first run, spec filter |
| logic/experiments.md | 40 experiments (E01 to E40): 27 run, 13 proposed |
| logic/related_work.md | 5 entries (RW01 to RW05) |
| logic/solution/constraints.md | constraints on any cheaper workflow |
| logic/solution/architecture.md | the proposed script-driven row pipeline (not built) |
| logic/solution/heuristics.md | 10 heuristics (H01 to H10) |

### Physical layer (`src/`)

| File | Contents |
|---|---|
| src/environment.md | runtimes, versions, hardware, protocols, seeds |
| src/artifacts.md | index of tools, scripts, prompts and scorers |
| src/configs/benchmark.md | model, effort, cost ratios, compaction, permission mode, cloud rules |
| src/execution/ | 25 scripts: compaction analysis, scoring, cloud setup, stack model, transpiler coverage, gate census, this checker |
| src/prompts/ | 6 prompts given to the agents |

### Exploration layer (`trace/`)

| File | Contents |
|---|---|
| trace/exploration_tree.yaml | 62 nodes (16 questions, 25 experiments, 6 decisions, 4 pivots, 11 dead ends), from the first goal-state benchmark to the pipeline-first plan |

### Evidence layer (`evidence/`)

| File | Contents |
|---|---|
| evidence/README.md | index and the list of what is not filed |
| evidence/results/ | 27 run records, one per trace node |
| evidence/proofs/stack_model.md | derivation and limits of the savings stack |
| evidence/logs/ | verbatim notes (150 lines), the encodings notes, the 40-row verdicts and pointers to raw records |

## Reproducing

```
python3 -I ara/haiku-lean-cost/src/execution/stack_model.py
python3 -I ara/haiku-lean-cost/src/execution/transpiler_coverage.py coverage/methods /opt/py315/lib/python3.15
python3 -I ara/haiku-lean-cost/src/execution/check_ara.py ara/haiku-lean-cost
```

The first two need nothing but Python 3; the third is a local re-implementation of the structural checks in the schema's checklist (not the official validator). The gate census needs a checkout of tooling/bytecode-wp at 6426b097 (its path is a placeholder in the script). The transcript-based scripts need transcripts that are not in the repository.
