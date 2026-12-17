# Benchmark parameters

## Model and effort
**Value**: Haiku 5.5 (`claude-haiku-5-5`), effort max for every proof run.
**Rationale**: the question is what a small model costs on this work; the model is fixed for the savings question.
**Search range**: only this setting was run.
**Sensitivity**: Not specified in paper (no other effort was run in a proof task; a lower effort is a candidate lever, C23).
**Source**: evidence/logs/bench_notes.md:1

## Cost ratios
**Value**: input 1x, cache write 1.25x, cache read 0.1x, output 5x.
**Rationale**: the usual prompt-cache ratios; checked indirectly by $1.053 / 2.00M units giving $0.526 per million units, close to a base input price of $0.50.
**Search range**: not varied.
**Sensitivity**: high for any claim about the cache-read share.
**Source**: evidence/logs/bench_notes.md:37

## Compaction
**Value**: automatic, no threshold set in rounds 2 to 7c; the orchestrating session's environment had `CLAUDE_AUTOCOMPACT_PCT_OVERRIDE=92`.
**Rationale**: left at default to see what happens; later replayed under fixed thresholds.
**Search range**: 100k to 368k in the replay.
**Sensitivity**: high (C02, C08).
**Source**: scripts/bench/README.md

## Run budget in the prompt
**Value**: 90 minutes (round 1), 60 minutes (round 2), about 60 minutes (rounds 5 to 7c).
**Rationale**: a stop condition for the agent.
**Search range**: not varied.
**Sensitivity**: low; all proven runs finished in 9 to 26 minutes.
**Source**: evidence/logs/bench_notes.md:4

## Permission mode
**Value**: Agent-tool subagents in the orchestrating session; cloud auto mode in 7a and 7b; Accept-edits in 7c.
**Rationale**: auto mode's classifier refused the compile route, Accept-edits with blanket allow did not (C05).
**Search range**: Auto and Accept edits (Plan is not suitable).
**Sensitivity**: high.
**Source**: evidence/logs/bench_notes.md:105

## Cloud environment rules
**Value**: 140 deny rules, 13 allow rules (blanket Bash, Read, Glob, Edit, Write plus specific lake and script rules), synchronous SessionStart hook, build capped at 540 s in setup.
**Rationale**: see `logic/solution/constraints.md` item 9.
**Search range**: setup scripts v1 to v5.
**Sensitivity**: high (C06).
**Source**: src/execution/env_setup7.sh
