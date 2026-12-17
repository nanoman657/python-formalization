# Related work

## RW01: ARA-Labs, Agent-Native Research Artifact schema and compiler skill, 2026
**DOI**: none (preprint arXiv:2604.24658, "The Last Human-Written Paper: Agent-Native Research Artifacts"; code at https://github.com/ARA-Labs/Agent-Native-Research-Artifact)
**Type**: imports
**Delta**: What changed: this artifact uses the ARA directory layout and field names for a set of session records instead of a paper. Why: so an agent can read claims, falsification criteria and the exploration tree rather than a narrative. The schema was read from the repository's `ara-schema.md` and validation checklist, not from the paper (the arXiv host was outside the session's network allowlist), and the official validator was not run.
**Claims affected**: none
**Adopted elements**: PAPER.md manifest, logic/ claims and experiments, src/, trace/exploration_tree.yaml, evidence/.

## RW02: This repository's playbook, AGENTS.md
**DOI**: none
**Type**: bounds
**Delta**: What changed: AGENTS.md sets the quality bar (rows that pass review, mutation-style questions, forbidden constructs, 100% difftest agreement). Why it matters here: the savings stack must keep those gates, which is why rework is a lever and not a deletion.
**Claims affected**: C19, C21
**Adopted elements**: the failure list under "Coverage rules" as the gate set.

## RW03: scripts/bench/README.md (this branch), benchmark of goal-state tools, rounds 1 to 3
**DOI**: none
**Type**: extends
**Delta**: What changed: this artifact adds rounds 4 to 7c, the compaction, harness-size, reuse and plan analyses, and the savings stack. Why: the earlier write-up stopped at the question of whether the two goal-state tools help.
**Claims affected**: C01, C02
**Adopted elements**: its round 1 to 3 tables and cost script `scripts/bench/transcript_cost.py`.

## RW04: Habibi Code, AI subscription index
**DOI**: none (https://www.habibicode.org/articles/ai-subscription-index)
**Type**: imports
**Delta**: What changed: the index gives measured API-dollar caps per plan (a third party's measurements), which this artifact uses as the weekly budget. Why: it turns token savings into weeks.
**Claims affected**: C13
**Adopted elements**: caps and prices for Claude Pro, Max 5x, Ultra, ChatGPT Pro and Google AI Ultra.

## RW05: julia-in-lean
**DOI**: none
**Type**: baseline
**Delta**: What changed: AGENTS.md names it as the project to copy for how coverage is counted and generic functions are modelled. It is not used here for cost. The "rows that pass review" bar in AGENTS.md comes from this project's own review of `functools.py`, not from julia-in-lean.
**Claims affected**: none
**Adopted elements**: none.
