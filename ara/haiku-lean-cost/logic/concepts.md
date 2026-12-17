# Concepts

## Cost unit
**Notation**: u
**Definition**: One input token at full price. Cache write counts 1.25 u, cache read 0.1 u, output 5 u. A run's cost is the sum over its requests. In the 7c run, $1.053 / 2.00M u gives $0.526 per million u.
**Boundary conditions**: the ratios are assumed, not checked against a price list; uncached input is counted at 1 u; tier or batch discounts are not modelled.
**Related concepts**: Cache-read cost, Reasoning share

## Cache-read cost
**Notation**: cr
**Definition**: The 0.1 u per token charge for re-reading the existing context on every request. It grows with turns x context length.
**Boundary conditions**: assumes the cache hits every turn; Neon's implicit caching misses add cost not modelled here.
**Related concepts**: Cost unit, Compaction, Base context

## Reasoning share
**Notation**: rs
**Definition**: The fraction of a run's output tokens that is hidden reasoning, computed as output minus the visible text and tool input. The thinking text is encrypted in the transcripts, so this is derived, not read.
**Boundary conditions**: visible text is estimated at 3.5 characters per token where only characters are known.
**Related concepts**: Cost unit

## Base context
**Notation**: B0
**Definition**: The tokens present at the first request of a session before any task work: system prompt, tool definitions, project instructions, task prompt.
**Boundary conditions**: measured for one CLI version and one trivial prompt.
**Related concepts**: Cache-read cost, Minimal harness

## Minimal harness
**Notation**: none
**Definition**: A `claude -p` configuration with a short system prompt, a short tool list, no settings sources, no MCP servers and no slash commands, so that the base context is a few thousand tokens.
**Boundary conditions**: not yet used on a proof task; quality effects unknown.
**Related concepts**: Base context, Stateless loop

## Compaction
**Notation**: none
**Definition**: Replacing a session's context with a summary plus the last few messages. Default auto-compaction fires at about 368k to 406k tokens; a manual one is `/compact` on a resumed print-mode session.
**Boundary conditions**: replays assume unchanged agent behaviour afterwards; a compaction loses details the agent may need.
**Related concepts**: Cache-read cost

## Proof boundary
**Notation**: none
**Definition**: The first clean compile after a new theorem is written, used as the "semantic" point at which a context could be cut because the finished proof no longer needs the history.
**Boundary conditions**: defined by script (`compact_bound.py`), not by reading the agent's intent.
**Related concepts**: Compaction

## Forced tools
**Notation**: none
**Definition**: A cloud environment where managed deny rules remove the shortcuts (direct `lean`, `elan`, PATH changes, recursive grep, git history, network tools) so the helper scripts are the only route, rather than asking the agent to use them.
**Boundary conditions**: deny rules win over allow rules; a classifier in auto mode can still refuse allowed commands.
**Related concepts**: Accept-edits mode

## Accept-edits mode
**Notation**: none
**Definition**: A permission mode in which edits are accepted and no classifier judges commands; with blanket allow rules for the tools and deny rules for the shortcuts it gives rule-only enforcement.
**Boundary conditions**: tested in one cloud environment.
**Related concepts**: Forced tools

## Stateless loop
**Notation**: none
**Definition**: A script that gives a model a self-contained row pack and a short instruction, compiles or tests the result outside the model, and sends back only the failing messages, with no growing conversation. Proposed, not yet built.
**Boundary conditions**: assumes a few attempts per row suffice; failures may need escalation.
**Related concepts**: Minimal harness, Row pack

## Row pack
**Notation**: none
**Definition**: The prepared input for one row: the source body, signatures of the callees already modelled, a model template, a statement skeleton and a short list of nearby proven lemmas.
**Boundary conditions**: proposed; assembly cost is part of the harness build.
**Related concepts**: Stateless loop

## Mutation gate
**Notation**: none
**Definition**: A mechanical check that replaces a model function with a wrong one (for example `fun _ => .error`, or "always take the first") and requires the theorem to stop holding. A theorem that survives pins nothing.
**Boundary conditions**: requires a rebuild per mutant; some theorems fail for trivial reasons after a mutation.
**Related concepts**: Hollow row

## Hollow row
**Notation**: none
**Definition**: A coverage row marked modelled whose theorem would also hold for a wrong function (AGENTS.md: review found fewer than half of checked rows held up, 21% in `functools.py`).
**Boundary conditions**: reviewer judgement is the reference.
**Related concepts**: Mutation gate

## All-in baseline
**Notation**: W
**Definition**: The estimated cost, at Haiku 5.5 prices and the measured token mix, of taking all remaining todo rows through model, difftest, properties, proof and rework: about $26.9k (range $6.8k to $67k). It is not a proof-only figure.
**Boundary conditions**: assumes one statement per row and a 20/20/20/40 split.
**Related concepts**: Savings stack

## Savings stack
**Notation**: none
**Definition**: The product of lever fractions applied to the baseline components in `src/execution/stack_model.py`, plus a one-off harness build cost.
**Boundary conditions**: lever values are estimates; no failure or escalation term.
**Related concepts**: All-in baseline
