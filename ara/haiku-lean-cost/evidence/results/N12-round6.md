# Round 6: the five getopt statements, automatic hints through a lake wrapper

**Trace node**: N12
**Claim**: C03, C07

`lake env lean FILE` and `lake build` go through `scripts/lean_check.py`. It prints Lean's output unchanged and, on errors, adds a "lean_check hints" section: `lean_find` matches for unknown identifiers, and `lean_try` at a line whose error repeats. Haiku 5.5, effort max, one agent. Tree = round-5 checkpoint sources plus the wrapper (commit 7dc1bf3), no restrictions on commands.

| run_id | params | metric | export_id |
|---|---|---|---|
| g1 | wrapper, `lean_reuse` required first | PROVEN 5/5. 14.9 min (892.9 s), 41 turns, 50 tool calls, 199.9k output, 2.31M cost units, no compaction, harness figure 350,952, about 90% reasoning, tool time 1.9 min. +299/-10 lines. Build ok (3340 jobs), audit 3968 / 100 / 0 | `evidence/logs/bench_notes.md:55-62` |

Round 5 to 6: cost -16% (2.75M to 2.31M), turns -39% (67 to 41), time -4%, output tokens equal (194k and 200k). The saving came from fewer turns (cache reads 1.41M to 0.89M units), not from less thinking.

Wrapper log: 20 wrapper calls, 6 with errors, 3 with hints (all unknown identifier), `lean_try` never fired. All hints missed: `List.mem_of_mem_filter` matched only Std.DHashMap lemmas (real fix `List.mem_filter`); `doShorts.eq_def` matched Int.Internal.Linear noise; `le_rfl` matched Int/Fin only (real fix `Nat.le_refl`). Cause: substring search cannot recover near-miss names, and the `lean_try` trigger (same kind and line as the previous check) never matched because the agent rewrote chunks so errors moved. Correction recorded: call 49 ran `git log` in the tree although the prompt said not to; the history held only the checkpoint commit.
