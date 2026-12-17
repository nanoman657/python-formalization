---
title: "What does it cost a fixed small model to formalize CPython in Lean, and how much could harness changes save?"
authors: ["nanoman657 (repository owner)", "Claude Code agents (Anthropic), working under the owner's instructions"]
year: 2026
venue: "none (repository artifact on branch tooling/lean-goal-state; not peer reviewed)"
doi: "none"
ara_version: "1.0"
domain: "AI-assisted formal verification; agent cost engineering"
keywords: ["Lean 4", "CPython formalization", "Haiku 5.5", "agent harness", "prompt caching", "compaction", "cost model"]
claims_summary: "23 claims: 12 supported by measured runs at pilot sample sizes, 11 hypotheses (replays, estimates, and levers not yet run). With the model fixed, an estimated stack of harness and workflow levers saves about 80% of the all-in cost, below an 85% target."
abstract: "Between 15 and 17 December 2026 we ran seven rounds of Haiku 5.5 agents doing Lean 4 proof work in this repository, with and without goal-state tools, and analysed cost from per-message usage. Goal-state tools did not change cost; hidden reasoning is about 80% to 90% of output and, by staying in context, the main driver of cache-read cost; the default harness carries a base context six to nine times a minimal one (and the benchmark subagents fifteen to twenty times); compaction replays suggest cutting earlier saves about 11%; and deny rules in Accept-edits mode enforce a tool route where the auto-mode classifier blocked it. We then priced the remaining formalization at about $26.9k all-in (an estimate whose component shares are guesses) and built a lever stack for more than 85% savings with the model fixed. Its central estimate is 79.6% (about $5.5k); fewer than 1% of Monte Carlo draws exceed 85%. The levers are hypotheses with falsification criteria; the cheapest tests are listed."
---

# What does it cost a fixed small model to formalize CPython in Lean, and how much could harness changes save?

## Overview

This is an agent-native research artifact (ARA) in the sense of the ARA-Labs schema, written by hand from session notes, run records and analysis scripts. It records one investigation: benchmarking small-model Lean proof agents (Haiku 5.5, effort max) on this repository, finding where the cost goes, and estimating what harness and workflow changes could save with the model unchanged.

How to read it. Claims in `logic/claims.md` carry a status. `supported` means measured in the cited runs at pilot sample sizes (one to three runs per arm), not replicated. `hypothesis` means a replay under a stated assumption, an estimate, or a lever that has not been run. The headline savings figure is an estimate built from guessed inputs; claim C17 says which inputs and what would falsify it. The proposed experiments E21 to E27 are the tests that would replace the guesses.

Where this deviates from the ARA schema (Seal Level 1 as described in the schema's validation checklist, not run through the official validator, which was not obtained):

- No `evidence/tables/` or `evidence/figures/` with paired `.png` files: the sources are notes and transcripts, not a paper with numbered tables and figures. Result tables are in `evidence/results/`.
- Raw transcripts, scratch trees and fetched third-party CSVs are not in the repository (`evidence/logs/log_pointers.md`).
- Claims cite `evidence/logs/bench_notes.md` by line number; that file is a verbatim copy of the running notes with cloud session and environment ids redacted.
- A staging area is not used.
- `src/execution/` files carry a `# Grounding:` first line: `transcribed` for copies of scripts that ran, `reconstructed` for two scripts whose first inline run was lost (their outputs reproduce the first figures to within about two points, stated in the result records).
- Prices for open-weight models and for Neon were read from third-party pages whose URLs were not kept; they are marked `[pending: source not retained]`.

## Layer Index

### Cognitive layer (`logic/`)

| File | Contents |
|---|---|
| logic/problem.md | 7 observations (O1 to O7), 5 gaps (G1 to G5), the key insight, assumptions A1 to A6 |
| logic/claims.md | 23 claims (C01 to C23): 12 supported, 11 hypotheses |
| logic/concepts.md | 15 terms: cost unit, cache-read cost, reasoning share, base context, minimal harness, compaction, proof boundary, forced tools, Accept-edits mode, stateless loop, row pack, mutation gate, hollow row, all-in baseline, savings stack |
| logic/experiments.md | 27 experiments (E01 to E27): 20 run, 7 proposed |
| logic/related_work.md | 5 entries (RW01 to RW05) |
| logic/solution/constraints.md | constraints on any cheaper workflow |
| logic/solution/architecture.md | the proposed script-driven row pipeline (not built) |
| logic/solution/heuristics.md | 7 heuristics (H01 to H07) |

### Physical layer (`src/`)

| File | Contents |
|---|---|
| src/environment.md | runtimes, versions, hardware, protocols, seeds |
| src/artifacts.md | index of tools, scripts, prompts and scorers |
| src/configs/benchmark.md | model, effort, cost ratios, compaction, permission mode, cloud rules |
| src/execution/ | 24 scripts: compaction analysis, scoring, cloud setup, stack model, transpiler coverage, this checker |
| src/prompts/ | 6 prompts given to the agents |

### Exploration layer (`trace/`)

| File | Contents |
|---|---|
| trace/exploration_tree.yaml | 45 nodes (9 questions, 18 experiments, 5 decisions, 3 pivots, 10 dead ends), from the first goal-state benchmark to the 85% question |

### Evidence layer (`evidence/`)

| File | Contents |
|---|---|
| evidence/README.md | index and the list of what is not filed |
| evidence/results/ | 20 run records, one per trace node |
| evidence/proofs/stack_model.md | derivation and limits of the savings stack |
| evidence/logs/ | verbatim notes (150 lines) and pointers to raw records |

## Reproducing

```
python3 -I ara/haiku-lean-cost/src/execution/stack_model.py
python3 -I ara/haiku-lean-cost/src/execution/transpiler_coverage.py coverage/methods /opt/py315/lib/python3.15
python3 -I ara/haiku-lean-cost/src/execution/check_ara.py ara/haiku-lean-cost
```

The first two need nothing but Python 3; the third is a local re-implementation of the structural checks in the schema's checklist (not the official validator). The transcript-based scripts need transcripts that are not in the repository.
