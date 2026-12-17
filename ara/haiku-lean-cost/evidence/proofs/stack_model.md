# Derivation of the savings stack

Used by claims C17 to C23. Code: `src/execution/stack_model.py`.

**Baseline.** W = $26.9k, the all-in cost of the remaining formalization at Haiku 5.5 prices (derivation and caveats in `evidence/results/N30-plans-and-time.md`). It is split into four components with shares (p, m, d, r) = (0.20, 0.20, 0.20, 0.40): proof, model, difftest, rework. These shares are guesses; only the proof share has a measured anchor (a 7c-style proof run, extrapolated).

**Levers.** Each lever is the fraction of the cost it touches that remains. Two levers touch every component (they are multiplicative on the whole bracket); four touch one component:

| lever | touches | pessimistic | central | optimistic | what it is |
|---|---|---|---|---|---|
| agent | all | 0.65 | 0.40 | 0.28 | stateless generate-verify-repair loop run by a script, lean harness, row packs, optional batch pricing |
| effort | all | 0.95 | 0.88 | 0.75 | thinking-effort cap; may count as changing the model, so reported with and without |
| proof | proof | 0.95 | 0.80 | 0.65 | automation battery (`rfl`, `decide`, `omega`, `simp`, `grind`) before any model call |
| model | model | 0.90 | 0.72 | 0.50 | Python-to-Lean mirror transpiler for the model step |
| diff | difftest | 0.80 | 0.50 | 0.35 | difftest generators derived from the AST |
| rework | rework | 0.80 | 0.45 | 0.25 | mechanical gates run inside the loop (mutation test, forbidden-word scan, axiom check, 100% difftest agreement) |
| scope | all | 1.00 | 0.81 | 0.70 | drop GUI, REPL and platform rows (policy, not harness) |

One-off build cost B of the harness: $2.0k, $1.0k, $0.5k.

**Cost after the stack.**

    C = W * [ (p*proof + m*model + d*diff + r*rework) * agent * effort * scope ] + B
    savings = 1 - C / W

Check, pessimistic: (0.2 x 0.95 + 0.2 x 0.90 + 0.2 x 0.80 + 0.4 x 0.80) = 0.85; x 0.65 x 0.95 x 1.00 = 0.525; plus 2000 / 26900 = 0.074; so C / W = 0.600 and savings = 40.0% (the code prints 40.1% from unrounded intermediates). Optimistic: (0.13 + 0.10 + 0.07 + 0.10) = 0.40; x 0.28 x 0.75 x 0.70 = 0.0588; plus 500 / 26900 = 0.0186; savings = 92.3%.

**Why the target is hard.** No single lever below the "agent" row moves the central case by more than about 2.3 points when taken to its optimistic end (proof 80.5, diff 80.5, model 80.9, scope 81.9, rework 81.9, effort 82.1). Only "agent" reaches 84.6, still under 85. The product structure means the agent lever and the gates are the only pair whose joint optimistic end clears 85 (86.2). The shares matter too: moving the rework share from 40% to 25% costs about 1 point in the central case.

**What this model does not contain.** Failure and escalation (a stateless loop that needs more attempts per row), quality loss from a smaller prefix, interaction between levers (gates that remove rework also change the number of agent turns), queueing under a weekly cap, and the price of the review that coverage rules require. Each would move the result, mostly downward. The lever values are estimates; the pilots E21 to E24 are what would replace them.
