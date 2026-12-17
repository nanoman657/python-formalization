# Workload, plan caps and time to completion (computation, no new runs)

**Trace node**: N30
**Claim**: C12, C13

## Workload (reconstructed derivation; every step is an assumption unless marked)

| step | value | basis |
|---|---|---|
| todo rows | 23,279 of 33,585 | `python3 scripts/check_coverage.py` output; per-area counts in `N37-scope.md` |
| output tokens per proved statement | 156,579 / 5 = 31.3k | round 7c (N19), five statements |
| proof-only output | about 0.73B to 0.8B tokens | 23,279 rows x about one statement per row (assumption) x 31.3k |
| all-in output | about 4B tokens | proof is 20% of the work: model 20%, difftest 20%, rework 40% (all guesses; the x3 factor for model plus difftest is a guess) |
| cost units | about 51B | 4B x 12.8 units per output token (7c: 2.00M / 156,579) |
| dollars | about $26.9k | 51B x $0.526 per million units (7c: $1.053 / 2.00M units) |
| range quoted | $6.8k to $67k | first reported in conversation; its derivation was not retained |
| agent-hours | about 5,000 | 25.5k run-equivalents ($26.9k / $1.053) x 10.9 min = about 4,600 h, quoted as about 5,000 (estimate) |

Correction recorded: the $26.9k figure is the all-in estimate, not proof-only work; three earlier answers labelled it proof work.

## Plan caps (Habibi Code "AI subscription index", read 17 Dec 2026, rows dated 2026-12-11 to 2026-12-17; caps in dollars of API use a month, measured by a third party)

| plan | price $ a month | cap $ a month | accounts measured |
|---|---|---|---|
| Claude Pro | 20 | 737 | 138 |
| Claude Max 5x | 100 | 3,400 | 10 |
| Claude Ultra | 200 | 6,892 | 115 |
| ChatGPT Pro | 200 | 4,745 | 14 |
| Google AI Ultra | 200 | 9,527 | 33 |

Claude Ultra cap $6,892 a month (115 accounts); Google AI Ultra cap $9,527 a month (33 accounts). Source: https://www.habibicode.org/articles/ai-subscription-index (CSV copies are not redistributed here). The index has no Haiku row, so applying Haiku's list-price dollars against a Claude cap is an assumption.

## Time to complete the baseline workload (cap per week = monthly cap / 4.286)

| route | weekly cap | weeks or days | basis |
|---|---|---|---|
| Claude Ultra on Haiku 5.5 | $1,608 | about 17 weeks (range 4 to 42) | $26.8k / $1,608 |
| Claude Ultra, realistic | $1,608 | about 26 weeks (6.5 to 65) | 17 / 0.6 duty cycle x 0.93 for about 7% savings from compaction and handoff; the 60% duty cycle is a guess |
| Google AI Ultra, model priced like Haiku (optimistic bound) | $2,223 | about 12 weeks | $26.8k / $2,223 |
| Google AI Ultra, Gemini 4 Neon at its own prices | $2,223 | about 43 to 51 weeks | 12.1 x 3.6 to 4.2, the cost ratio of the 7c run at Neon prices ($3.77 to $4.45 versus $1.05); Neon prices come from third-party trackers, URLs not retained |
| API, 20 parallel agents | none | about 10 days (17 days at 60% duty) | 5,000 agent-hours / 20 |

Token savings convert to time in proportion if the cap is fungible across models and constant per week (untested). At 80% and 85% savings the 26-week Claude Ultra estimate becomes about 5.6 and 4.2 weeks (26 x (1 - s) / 0.93). One Ultra week is about 300 agent-hours of Haiku work at $5.4 per agent-hour.
