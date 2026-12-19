# How long the Lib/encodings rows and all of CPython would take

**Trace node**: N46
**Claim**: C33

Method: two estimates given to the owner on 2026-12-18 in answer to "how long to finish the encodings directory non stop on the session hardware" and "what if the same approach applied to all of CPython". They are derivations from per-row time guesses, not measurements. The per-row figure of 12 minutes was reconstructed from about 4,600 agent-hours over 23,279 rows; that derivation was not fully retained and the case totals below were not reproduced from the retained inputs. They are filed as reported.

Inputs: todo rows by area from `evidence/results/N37-scope.md` (23,279 rows); 4,462 rows treated as scope-excluded (GUI, REPL, profiling, platform); template rows costed at 3 minutes (a guess); excluded rows at 1 minute (a guess); 10% overhead. Session hardware was read from the orchestrating container, which is the same environment type as the cloud sessions: 4 vCPUs and 15 GB of RAM. The child's own container was not queried. The five-hour rate-limit window on the account is shared between sessions.

| run_id | params | metric | export_id |
|---|---|---|---|
| encodings | 203 todo rows in 49 files | about 30 h central, range 12 h to 80 h, one serial session | derivation |
| all-low | whole todo set, low per-row times | 2,410 h (100 days) | derivation |
| all-central | whole todo set | 3,973 h (166 days), one serial session | derivation |
| all-high | whole todo set, high per-row times | 6,981 h (291 days) | derivation |
| parallel | central case, 1.2x coordination | 10 sessions about 20 days, 20 sessions about 10 days, 50 sessions about 4 days | derivation |
| cost | reconstructed $1.16 per row | about $20k, or about $5k if the 80% stack of claim C17 held | derivation |

Encodings is a best case: 70 near-identical files. Corpus-wide only 6% of function bodies are identical, so the encodings figure does not transfer. Excluding the 240 trivial getters later excluded by the owner (`evidence/results/N50-owner-update.md`) takes about 2 days off the central whole-corpus case.

What the first encodings session did not test: it credited only rows that already had a template proof (`evidence/results/N47-encodings-session1.md`), so it gave no measured hours per row, and the 12 minutes remains untested.
