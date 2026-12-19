# Encodings sessions and design notes (verbatim, ids redacted)

Copy of the running notes for the Lib/encodings sessions and the design thesis that followed, as of 2026-12-19. Cloud session and trigger ids are replaced by <redacted> because this repository is public. Claims cite it as encodings_notes.md:LINE.

---

# Encodings-2 token measurement

Pre-registered 2026-12-18 20:52 UTC, before any results.

- Session: session_<redacted> (haiku = claude-haiku-5-5, effort left at default, permission mode auto)
- Base commit 6426b09759fc1c08f2a4a71f48bf2f1c4550d7a8 (tooling/bytecode-wp). Output branch agent/encodings-haiku-2.
- Target: 203 todo rows in 49 files of Lib/encodings. The 350 bcencodings-* rows are out of scope.
- Backstop: none. The child keeps one send_later check-in pending (60 min). Parent check: trig_<redacted> at 21:36 UTC.

## Metric
units = input + 1.25*cache_write + 0.1*cache_read + 5*output.
Dollars: the session's own list cost, and units * $0.526/M (Haiku 5.5, round 7c).
Per row: (a) rows the child marks modelled, (b) rows passing a strict review of a sample (n>=20, coverage/REVIEW_PROMPT.md), reported separately.
Parent overhead (my own tokens spent monitoring) is reported separately and not charged to the child.

## Reference lines, fixed now
| line | $/row |
|---|---|
| reconstructed baseline: $26.9k / 23,279 rows | 1.16 |
| 85% saving | 0.17 |
| roadmap target, <1% of baseline | 0.0116 |
| first encodings session (template rows, later judged hollow): $0.42 / 350 rows | 0.0012 |

"Minimal" is read off where the measured $/row lands against these lines. There is no other pass/fail threshold.

## Snapshots
| time UTC | rows credited (claimed) | in | cache_w | cache_r | out | list $ | units |
|---|---|---|---|---|---|---|---|
| 20:51 start | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

## Final snapshot: interrupted by the user (session_<redacted>)

Taken 2026-12-18 about 21:21 UTC (session status IDLE after interrupt; started about 20:52, so about 30 min of work).

| field | value |
|---|---|
| input_tokens | 80 |
| cache_write_tokens | 201,204 |
| cache_read_tokens | 6,037,776 |
| output_tokens | 87,667 |
| units (in + 1.25 cw + 0.1 cr + 5 out) | 1,293,698 |
| cost_usd (list, as reported) | 0.6217 |
| context in use | 201,206 of 400,000 |
| rows credited | 0 |
| commits on agent/encodings-haiku-2 | 0 (unpushed_work true, checkout_commits empty) |

Result: sunk cost, no rows. $0.62 for about 30 min of hand-written punycode Model/Props work that was never committed.
Cost split: cache reads 47% of units, output 34%, cache writes 19%.

Why the run was stopped: the brief said to use the bytecode_wp tooling only where it yields a passing row, otherwise model by hand. The child hand-wrote Lean. The user wants the machine to do the conversion.

## Policy adopted from here on (user instruction, 2026-12-18)

Future runs are pipeline-first:
1. A script converts CPython bytecode to Lean (extract_code.py -> gen_wp.py -> check_gates.py).
2. The LLM does no authoring. It only reviews or checks progress periodically, so the machine keeps running.
3. Rows the pipeline rejects stay todo unless the user says otherwise.

Known limit at tip 6426b097 (my read-only run of the generator's own gates over Lib/encodings todo rows):
0 of 201 pass every gate (98 no path found, 49 single-call forwarders, 26 unsupported opcode, 24 effectful callees with no failure path, 4 raise-only stubs).
A machine-only run on these rows would credit nothing today.

## Design thesis from the user (2026-12-19), amends the policy above

Auto-generating specs from bytecode will not reach <1% non-hollow coverage. Staying non-hollow and cheap needs both:
A. External behavioural specs, reused across parametric families where possible, or proposed by a small-context LLM from docstrings, tests and invariants.
B. bytecode_wp plus domain automation to discharge the proofs, so no LLM pays to step the VM by hand.

Reading of the amendment: the LLM may now propose specs (small context). It still does not author proofs. Proof discharge is mechanical or the row stays open/todo.

Scope note: bytecode_wp reaches only Lib/*.py rows (14,067 of 23,279 todo, about 60%). The 9,212 C-side rows (Modules 3,598; Python 3,483; Objects 1,999; Parser 132) are Phase 4, a plan only.

Proposed spec filter before any proof (CPU, not tokens): state the spec as an executable predicate; (1) must hold on the real 3.15.2 interpreter over edge-heavy random inputs; (2) must fail on AST/bytecode mutants of the function (the AGENTS.md 'what wrong function also satisfies it' test). Only survivors go to the proof stage.
