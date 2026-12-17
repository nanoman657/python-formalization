# Compaction replay on eight proof-run transcripts

**Trace node**: N22
**Claim**: C08

Method: parse each subagent transcript into per-message usage and context size (`src/execution/compact_load.py`), mark proof boundaries as the first clean compile after a new theorem is written (`compact_bound.py`), and replay the cost under compaction policies (`compact_sim.py`, `compact_final.py`, `compact_measured.py`, `compact_tail.py`, `compact_spawn.py`). Assumes the agent behaves identically after a compaction. Summary and kept tail S = 10k tokens, re-read R = 15k. Optimistic overhead: the compaction call is cache-shared at 0.1x context; pessimistic: uncached at 1.25x with only the 45.5k prefix surviving.

Transcripts: getopt round-2 runs y1 and y2, the round-4, round-5 and round-6 agents, and three round-3 powTwin runs (a, c and f in the replay scripts' NAMES table) (ids in `evidence/logs/log_pointers.md`; transcripts are not in the repository).

| run_id | params | metric | export_id |
|---|---|---|---|
| real | five real auto-compactions in the transcripts | trigger at 367k to 406k, post-compaction context 11.9k to 14.4k (summary plus last 5 messages), 24 s to 40 s each | `evidence/logs/bench_notes.md:123` |
| ceiling | free compaction every turn | +22% to +35% | `evidence/logs/bench_notes.md:125` |
| boundary>=150k | compact at a proof boundary once context passes 150k, optimistic overhead | +7% (getopt y1, y2), +12% to +15% (rounds 5, 6 and 4), +15% to +21% (the three powTwin runs); pessimistic overhead -10% to +4% | `evidence/logs/bench_notes.md:125` |
| T200 | fixed threshold 200k | as good as boundaries: pooled +13.7% versus +13.1% (optimistic) | `evidence/logs/bench_notes.md:126` |
| measured | replay with the measured call overhead (N24) | last-boundary-only pooled +6.1%, boundary>=150k +11.5%, fixed T200 +11.2% (8 runs) | `evidence/logs/bench_notes.md:136` |
| fresh | fresh session for the closing phase | about 9% to 13% on getopt-like runs; the closing phase is 18% to 41% of cost | `evidence/logs/bench_notes.md:136` |

Structure of the runs: in y2 three proof files share no lemmas (y1 shares `cs_dash` and `isPrefixOf_exists`); 52% of y2's output comes before the first boundary; its last 20 turns (38% of cost) are build, audit, commit and report at 200k to 232k context. Reading: the gain comes from compacting earlier than 368k, not from where.
