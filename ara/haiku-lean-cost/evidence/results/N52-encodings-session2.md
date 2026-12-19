# Encodings session 2 (Haiku, interrupted by the owner)

**Trace node**: N52
**Claim**: C29, C30

Method: one cloud session, model Haiku 5.5 with default effort and auto permission mode, created 2026-12-18 at 20:50 UTC, started about 20:52, base commit 6426b097, output branch agent/encodings-haiku-2. Its brief covered the 203 todo rows in 49 files, with the 350 bcencodings rows out of scope, and said to use the bytecode_wp tooling only where it yields a row that passes the review standard and otherwise to model by hand in Lean. No keep-alive trigger was used. Measurement was pre-registered in `evidence/logs/encodings_notes.md` before the run. The owner stopped it at about 21:20 after seeing it write Lean by hand.

What was observed while it ran (I read only the most recent ten or so steps; the early steps were not read): its first visible action was creating a module file and locating the wiring lines; context was about 190k tokens by 21:00 and 199k by 21:09; the steps visible were a punycode Model file and a Props file with a threshold-bounds lemma, a generalized round-trip statement and a strong induction with sorry placeholders mid-edit; a background build was polled several times. No extraction or WP-generator run was visible in those steps. Nothing was pushed.

| run_id | params | metric | export_id |
|---|---|---|---|
| tokens | final snapshot after the interrupt | input 80, cache write 201,204, cache read 6,037,776, output 87,667 | get_session usage |
| units | in + 1.25 cache write + 0.1 cache read + 5 output | 1,293,698 | computed |
| dollars | list price as reported | $0.6217 | get_session usage |
| split | share of units | cache reads 47%, output 34%, cache writes 19% | computed |
| context | at snapshot | 201,206 of 400,000 | get_session |
| credited | rows and commits | 0 rows, 0 commits | get_session, branch |
| per row | reference lines in the notes | undefined: no row credited | notes |

After the interrupt the session was idle. A message already waiting inside it could still have been read and acted on; the account's list of scheduled tasks held no task of its own for it.
