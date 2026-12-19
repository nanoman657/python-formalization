# Where the raw records live

Pointers only; nothing here is transcribed. The raw transcripts and the scratch trees are not in the repository.

## Subagent transcripts (Claude Code JSONL, one per run)

Written by Claude Code under the projects directory of the orchestrating session, in `.../<session-uuid>/tasks/<agentId>.output`; the scripts in `src/execution/` read them (`compact_load.py`).

| node | run | agent id |
|---|---|---|
| N02 | round 1, x1 with / x2 without | a90fe8c8d98a3761a / a66a19d83f4e03b28 |
| N04 | round 2, y1 with / y2 without | ae679a041eb09358b / a393774fddb742972 |
| N05 | round 3, r3 / r1 / r4 | a8845a57d26c03deb / aae7bbcc84b1efd35 / accccde2e4623c997 |
| N05 | round 3, r2 / r5 / r6 | adbc4a952ae8ad3af / adbcf5eedb3c52874 / ad75c6e49a206b7ae |
| N09 | round 4 | a446b0b8d6638c1df |
| N10 | round 5 | a5d3500defa25438e |
| N12 | round 6 | ae444422b848bd45c |

Cloud sessions (rounds 7a, 7b, 7c) are identified by session and environment ids in the original notes; those ids are replaced by `<redacted>` in `bench_notes.md` because this repository is public. The branches the cloud agents pushed are `bench/getopt-forced-c` (round 7c, commit 13b54d82) and none for 7a and 7b.

## Scratch trees and logs (ephemeral)

| what | where it was | in git? |
|---|---|---|
| benchmark trees round 2 to 6 | `bench2/y1,y2`, `bench3/r1..r6`, `bench4/t1`, `bench5/g1`, `bench6/g1` (scratchpad of the orchestrating session) | no |
| round 7c scorer and log | `bench7/score7c.sh`, `bench7/score7c.log`; scorer copied to `src/execution/score7c.sh` | scorer only |
| round 7c proof patch | `bench7/runC.patch` (18.8 KB, applied on the round-6 tree) | branch `bench/getopt-forced-c` |
| round 6 proof patch | `bench6/round6_proofs.patch` | no |
| environment scripts and rule tests | `guard_test/` (env_setup7.sh and rules_body.py copied to `src/execution/`) | copies only |
| compaction analysis | `compact/*.py` (copied to `src/execution/compact_*.py`) | copies only |
| fetched price index | `idx/*.csv` from https://www.habibicode.org/articles/ai-subscription-index | no (third-party data) |

## Verbatim notes

`evidence/logs/bench_notes.md` is a verbatim copy of the running notes `bench/NOTES.md` as of 2026-12-17, 150 lines, with cloud session and environment ids and one session uuid redacted. Claims cite it as `bench_notes.md:LINE`. Earlier rounds 1 to 3 are written up in `scripts/bench/README.md` on this branch.

## Encodings sessions and the bytecode WP review (2026-12-18 to 2026-12-19)

Cloud session and trigger ids are not recorded here because this repository is public; `encodings_notes.md` has them as <redacted>.

| what | where it was | in git? |
|---|---|---|
| encodings session 1 | branch agent/encodings-haiku, tip c884d667, based on 24c5512c; obsolete, not merged | yes, on that branch |
| encodings session 2 | branch agent/encodings-haiku-2; nothing was pushed | no |
| owner's bytecode WP work | branch tooling/bytecode-wp: 24c5512c, 21f13fe6, 999ca7ee, 5a723227, bd23b1d2, 617af9ff, 591d5a78, 6426b097 | yes, on that branch |
| review population, sample and source dump | filed under `evidence/logs/phase1_review/` (population 3.4 MB, sample, sources and specifications) next to `phase1_sample40_verdicts.tsv` | yes |
| session usage records | read from the platform's session record at the time; not retained | no |
| measurement notes | `evidence/logs/encodings_notes.md` | yes |
