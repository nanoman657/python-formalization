# Forcing a compaction: local CLI tests

**Trace node**: N24
**Claim**: C09

Local `claude -p` sessions on CLI 2.1.351, Haiku 5.5, scratch directory with a padded transcript (`big_prompt.txt`), total cost about $0.13. Usage of the compaction call was read from cost-state differences before and after.

| run_id | params | metric | export_id |
|---|---|---|---|
| manual | `claude -p --resume ID "/compact <focus>"` | worked in print mode: 111,622 to 6,752 tokens in 2.0 s; recall afterwards correct (two planted facts answered right) | `evidence/logs/bench_notes.md:131` |
| usage | cost-state differences across the call | cache read +111,591 (the whole pre-compaction context), cache write +28, uncached input +1,914, output +393: fully prompt-cache shared | `evidence/logs/bench_notes.md:132` |
| after | first call after the compaction | cache read 15.9k (system prefix), cache write 10.0k | `evidence/logs/bench_notes.md:133` |
| hooks | search for any trigger | none found: no hook or tool starts a compaction | `evidence/logs/bench_notes.md:134` |

Existing knobs: `--autocompact <auto|tokens>` (at least 100k), env `CLAUDE_CODE_AUTO_COMPACT_WINDOW`, setting `autoCompactWindow`, env `CLAUDE_AUTOCOMPACT_PCT_OVERRIDE`, and a `PreCompact` hook that can block (plain-text output as its answer was not tested). Not tested: `/compact` sent to a cloud session through a message; compacting an Agent-tool subagent on demand.
