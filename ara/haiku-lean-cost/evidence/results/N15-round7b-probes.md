# Round 7b environment probes (setup v1 to v4)

**Trace node**: N15
**Claim**: C06

Probe sessions on cloud environments differing only in their setup script, to learn why the 7a tree had no `lake` launcher and whether a built tree exists at the first turn.

| run_id | params | metric | export_id |
|---|---|---|---|
| env v1 | original setup script, build started 03:28:33 | `/usr/local/bin/lake` absent; build killed after 14 min 43 s at job 1594 of 3336; setup began 03:26:38 and was cut off after 16 min 38 s | `evidence/logs/bench_notes.md:82` |
| env v2 | launcher installed before the build, plus 8 allow rules | launcher present in `/usr/local/bin` and `/root/.local/bin`; `lake --version` ok (Lake 5.0.0, Lean 4.35.0); bad file gives lean_check hints; `git log` and `grep -rn` refused by rule; Audit.lean failed: PyLean/All.olean missing; `/root/setup-finished.txt` absent (setup cut off at job 1627) | `evidence/logs/bench_notes.md:81` |
| env v3 | build capped at 540 s, plus a synchronous SessionStart hook that finishes `lake build` | sync hook blocked the first turn 18 min 15 s; hook build exit 0 (3336/3336); `Audit.lean` ran (4693 properties: 3963 proven, 625 refuted, 105 open, 0 failing, 2.8 s); UI showed "Claude didn't pick up this message" during the wait | `evidence/logs/bench_notes.md:96-97` |
| env v4 | as v3 with `"async": true` on the hook | first turn started 5 s after setup ended, while `lake build` was at 994 of 3336; Audit failed as expected | `evidence/logs/bench_notes.md:98` |

Conclusion: the platform ends a setup script after about 15 to 17 minutes; the full lake build needs about 32 minutes at about 105 jobs per minute, so a checkpoint holds a half-built tree and nothing after the build runs. Local overlay test: a managed-settings SessionStart hook runs synchronously and the first turn waits for it. Probe sessions sat PENDING for about 85 minutes after creation; the cause is unknown.
