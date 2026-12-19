# Proposed architecture: a script-driven row pipeline (not built)

This is the design the savings stack prices. Nothing below exists yet except the pieces named as existing.

```
todo row (tsv) ──► row pack ──► [model step] ──► [difftest step] ──► [statement + proof step] ──► gates ──► registry
                     │              │                  │                      │                    │
                     │         transpiler,         AST generator,       automation battery     mutation test,
                     │         else 1 model call   else 1 model call    first, then model      word scan,
                     │                                                                           axioms, 100% diff
                     └─ source body, callee signatures, template, statement skeleton, nearby lemmas
```

## Parts

| part | exists? | what it does | claim |
|---|---|---|---|
| Row scheduler | no | orders rows bottom-up by callee dependency so callee models exist first; skips rows in the dropped scope | C15, C16 |
| Row pack builder | no (`lean_reuse.py`, `lean_find.py` are partial ancestors) | assembles the self-contained input for one row | C18 |
| Stateless driver | no | one `claude -p` call per attempt with a minimal harness (`--tools`, `--system-prompt`, `--setting-sources ""`, `--strict-mcp-config`, `--disable-slash-commands`), feeds back only compile or difftest errors, caps tokens per row and escalates or stops | C04, C18 |
| Mirror transpiler | no | emits the Lean model for self-contained Python rows | C15, C22 |
| Difftest generator | no | derives edge-heavy cases from the function's branches | C21 |
| Automation battery | partial (`scripts/lean_try.py`) | tries `rfl`, `decide`, `omega`, `simp`, `grind` at each goal before a model call | C20 |
| Gates | no (checks exist as manual steps in AGENTS.md and `src/execution/score7c.sh`) | mutation test, forbidden-word scan, axiom check, full difftest agreement, in the loop | C19 |
| Compaction or handoff | partial | fresh session for the closing phase; compaction at a threshold of 150k to 200k in long sessions | C08, C09 |
| Enforced environment | yes (`src/execution/env_setup7.sh`) | deny rules plus a synchronous hook so a built tree exists at the first turn | C05, C06 |

## Why a script and not a conversation

A conversation grows its context every turn and re-reads it at 0.1 u per token; reasoning is retained in it (C03). A stateless call pays the base context once per attempt (C04) and drops the history. The cost is that anything the agent learned in an earlier attempt must be written into the next row pack or lost.

## Risks the model does not price

Rows that need many attempts or long reasoning (a per-row token budget with a circuit breaker caps these but loses the row), quality drift from a smaller prefix, gate false positives, and the review that coverage rules still require.

## Update, 2026-12-19: parts of this pipeline now exist on another branch

The table above describes the pipeline as proposed. After it was written, the owner's branch tooling/bytecode-wp gained a bytecode extractor, a WP generator, gates and a loop driver (not on this branch), which overlap the "Mirror transpiler" and "Gates" rows. What they produce is the mirror layer (concept: Mirror layer), not a property. Two changes follow from the encodings work and the review of the generated rows (claims C24 to C31):

| Component | Change | Claims |
|---|---|---|
| Specification source | New: an external specification per row or per family, reused where a family exists, otherwise proposed by a small-context model from docstrings, tests and invariants | C27, C31 |
| Specification filter | New: executable predicate checked against the real interpreter and against mutants before any proof | C31 |
| Credit gate | Split from generation: a row is credited only with a filtered specification and a proof | C31 |
| Proof discharge | The engine and domain bridges discharge proofs; the model does not step the VM | C26, C31 |
| Reach | Lib rows only, about three fifths of the todo rows; the C side is a plan | C32 |

Nothing in this table has been run end to end.
