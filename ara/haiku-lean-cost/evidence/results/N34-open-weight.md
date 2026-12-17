# Cost at the same tokens with an open-weight model (estimate)

**Trace node**: N34
**Claim**: C14

Question: what would the whole job cost with an open model at least as good as Haiku 5.5? Method: take the token mix of the 7c run (N19) and price it at each model's list price. Prices come from third-party pricing pages read during the conversation; the URLs were not retained, so every price below is `[pending: source not retained]`.

| run_id | params | metric | export_id |
|---|---|---|---|
| DSv4.1-Flash off-peak | $0.003 cached input, $0.15 new input, $0.60 output per million tokens; MIT open weights, 552B MoE | cached 9.23M x $0.003 = $0.028; new 0.2385M x $0.15 = $0.036; output 0.1566M x $0.60 = $0.094; about $0.157 per run-equivalent, about $4.0k for 25.5k run-equivalents ($26.9k / $1.053) | `src/execution/stack_model.py` constants |
| DSv4.1-Flash peak | twice the off-peak prices | about $8k | same |
| DSv4.1-Flash, no cache discount | all 9.47M input tokens at $0.15 | 9.47M x $0.15 + $0.094 = $1.51 per run, $38.6k total by this arithmetic. A figure of about $51k was quoted in conversation; it does not reproduce from these prices, so treat it as unreliable | recomputed here |
| GLM-5.3 | prices not retained | $29k to $87k quoted in conversation; weights unverified; not recomputable | none |
| Kimi K3.1 Pro | prices not retained | about $99k quoted; open weights not confirmed; not recomputable | none |

Quality is untested on Lean proofs. Third-party agent-arena reads (Datalearner, not retained): DeepSeek V4.1 Flash (Max) +6.5 versus Haiku 5.5 (High) +1.1; Haiku #27 on Arena Agent High. The Habibi Code index carries DeepSeek-V4.1-Flash at Max effort with a median cost per task of $0.172 and an agent rating of 1097.1 (+/- 5) on 2026-12-17 (`https://www.habibicode.org/articles/ai-subscription-index`), and has no Haiku 5.5 row, so the two cannot be compared inside that index.
