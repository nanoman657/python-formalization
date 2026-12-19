# Constraints on any cheaper workflow

These are the constraints under which the savings stack (claims C17 to C23) was estimated. A workflow that breaks one of them is not comparable with the baseline.

1. **The model is fixed at Haiku 5.5.** No cheaper or stronger model is substituted. A cap on thinking effort is reported separately because it may count as changing the model.
2. **The quality bar is the repository's, not a lower one.** A row counts only if it would pass review (AGENTS.md "Coverage rules"): the theorem unfolds the function's body, fails for `fun _ => .error`, covers failure paths and non-int inputs, and the difftest agrees on at least 50,000 cases over several seeds.
3. **Forbidden constructs stay forbidden**: `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, new axioms, `implemented_by`, `@[extern]`. Allowed axioms are `propext`, `Classical.choice`, `Quot.sound`.
4. **Statements are fixed before proving**; no weakening of a statement to get a proof. A false statement is refuted with a bug record.
5. **Heavy compute stays off the orchestrating machine**: Lean builds and difftests run on the build pod or in the cloud environment, per AGENTS.md.
6. **No outside actions.** Nothing is posted to upstream issue trackers; a human reviews before any report is filed (AGENTS.md "Triage").
7. **Cost accounting is in cost units** (input 1x, cache write 1.25x, cache read 0.1x, output 5x) from per-message usage, never from the harness's `subagent_tokens`, which is a context size (C02).
8. **One-off harness build cost counts against the target.** The stack subtracts $0.5k to $2.0k for it.
9. **Cloud runs need an enforced route and a built tree**: deny rules plus Accept-edits mode for rule-only enforcement (C05), and a synchronous session-start hook to finish the build (C06).
10. **Pipeline-first.** From 2026-12-18 a script converts bytecode to Lean before any model call; the model only reviews or checks progress, and from 2026-12-19 may also propose specifications from a small context. It does not write models or proofs, and rows the pipeline rejects stay todo unless the owner says otherwise. This applies to later work, not to the benchmark rounds above.

