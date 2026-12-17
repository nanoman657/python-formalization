# Round 4: one agent, new tools (lean_reuse, lean_find, lean_try), new proof target

**Trace node**: N09
**Claim**: C07, C11

Target: `PyLean.TextLibs.Toml.multilineLiteralSpec_proven` (110-line proof removed, registry entry set open). Haiku 5.5, effort max, no compaction threshold set. Tooling branch a1af6bda.

| run_id | params | metric | export_id |
|---|---|---|---|
| t1 | one agent, tools mandatory | PROVEN. 10.8 min, 41 turns, 49 tool calls, 147k output tokens, 1.85M cost units, no compaction, harness figure 293,513. Build ok (3540 jobs), audit 4057 proven / 100 open / 0 failing, axioms propext, Classical.choice, Quot.sound only | `evidence/logs/bench_notes.md:40-44` |

Real tool runs: lean_reuse 1, lean_find 3, lean_try 1 (simp_all, 1.8 s, at call 42 of 49), lean_goal 1, lean_server diag 4 / goal 1 / status 1 / stop 1. The first regex count included `--help` calls; the cost script should skip them.

Defects found: `lean_server diag --max N` is a character cap (default 4000) that cuts output mid-message with no marker, and agents passed 20, 40 and 60 expecting messages; diag columns are +1 versus lake; a `getD` query to lean_find returned 46 noisy hits. Two requests were refused by the auto-mode classifier (`git log` at call 1, and `ls ~/.ssh` at call 18, where the agent looked for the build pod named in AGENTS.md); neither was retried.
