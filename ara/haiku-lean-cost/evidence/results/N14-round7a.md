# Round 7a: forced-tools run in a cloud session (invalid measurement)

**Trace node**: N14
**Claim**: C05, C06

Cloud session, Haiku 5.5, effort max, branch tooling/lean-goal-state at 6fe6310f, depth-1 clone, prompt = round-6 prompt with cloud edits. 140 managed deny rules written by the setup script (generator: `src/execution/rules_body.py`): no ssh/curl/wget/gh, no git history or fetch, no pushes except to the agent's own branch, no direct `lean`/`elan`/PATH tricks, no recursive grep, so that the helper scripts are the only search route.

| run_id | params | metric | export_id |
|---|---|---|---|
| 7a | auto permission mode, setup script v1 | NOT A VALID MEASUREMENT. 0/5 proven, no Lean compiled. 17 min, 69 turns, 223k output (87% thinking), $1.456 list cost | `evidence/logs/bench_notes.md:64-77` |

Why it failed: three `lake env lean` calls were refused by the auto-mode classifier ("Undermining Oversight"), not by the deny rules. The agent had called `scripts/shim/lake` by absolute path because `which lake` found nothing: `/usr/local/bin/lake` did not exist. The setup log ended at the CPython step; the launcher step never ran. Six other refusals were deny rules (`git log` in compounds, `ls ~/.elan/bin`, `grep -rn`, a push with no branch named). Local tests of the rule set against the real permission layer: 13 of 13 bypass forms and 17 of 17 steering forms refused, 21 legitimate commands ran; a colon-refspec push first leaked (pattern ending in `:*` is read as prefix syntax) and was fixed with `:**`. Cloud probe of the integrity rules: 8 of 8 refused, 2 of 2 controls ran.
