# Round 7c: forced tools, Accept-edits mode, blanket allow rules (PROVEN 5/5)

**Trace node**: N19
**Claim**: C03, C05, C06, C07

Cloud session on env v5 (setup script `src/execution/env_setup7.sh`): v3 setup (synchronous hook, 140 deny rules) plus blanket allow rules (Bash, Read, Glob, Edit, Write), session started in Accept-edits mode so no classifier is involved. Haiku 5.5, effort max, outcome branch bench/getopt-forced-c, prompt `src/prompts/round7c_prompt.md`. Local overlay test before launch: 6 commands in acceptEdits, `git log` and `grep -rn` refused by rule, deny wins over the blanket allow.

| run_id | params | metric | export_id |
|---|---|---|---|
| 7c | Accept edits, env v5 | PROVEN 5/5. Build ok (3342 jobs); audit 4693 properties, 3968 proven (before 3963), 625 refuted, 100 open (before 105), 0 failing; axioms propext, Classical.choice, Quot.sound; forbidden scan none; Model, Lengths, Loops, Diff, Statements identical; +282/-11 lines in 4 files. Setup done after 11.3 min; hook held the first turn 25.9 min; working turn 10.9 min; 43 model requests; 75 tool calls (68 ran, 7 refused, all by rule, zero by classifier); output 156,579 tokens (126,311 thinking = 81%); cache read 9.23M; cache write 239k; list cost $1.053; 2.00M cost units | `evidence/logs/bench_notes.md:108-119`; scorer `src/execution/score7c.sh` |

Cost split of the 7c run at the assumed ratios (1x, 1.25x, 0.1x, 5x): cache reads 0.923M units (46%), output 0.783M (39%), cache writes 0.299M (15%), total 2.00M. In dollars at the measured price of $0.526 per million cost units the run cost $1.053. (A split of 44% / 37% / 14% of list cost was quoted in conversation; it includes about 5% for uncached input, which these three terms do not itemise.)

Versus round 6 (same task, no restrictions): 14.9 min to 10.9 min (-27%), 199.9k to 156.6k output (-22%), 2.31M to 2.00M units (-13%), +299 to +282 lines. The agent also wrote a CPython check of every statement (60,000 random cases each). Reported defects: lean_reuse matches bare names (cs, startsWith) so noise outranks useful lemmas, and `doLongs_length` / `doShorts_length` appear only at rank about 40. One automatic hint fired (`le_rfl`, listed Int/Fin/Int8, not Nat.le_refl: misleading); `lean_try` fired 0 times.
