# sales (round 3): sales-engine challenge

**Score (central):** Y1 after founder $2,324, valid. Min cash $953, peak founder 9.9 h/week. The sales engine alone accounts for about $9.9k of round 2's $12,189.

**Engine.** Per founder hour: 20 dials x 2.4 meetings per 100 dials x 15% signed, with 0.5 h per meeting inside the same hour. That gives 0.058 accounts/h manual and 0.079 with AI touches (baseline 0.08 and 0.12). Pool of 2,500 companies; meeting rate falls 60% as the best-fit ones are used. Agent: $350 per account, hired only if it clears $12/h.

**Sales-rate range** (close-rate multiplier; Y1 after founder): 0.5x $-4,222 | 0.75x $-1,096 | 1.0x $2,324 | 1.25x $5,957 | 1.5x $9,443 | 2.0x $15,990. Conservative funnel: $-6,028, invalid (cash -$7,180). Optimistic: $15,437.

| assumption | verdict | why |
|---|---|---|
| 0.08 / 0.12 accounts per founder hour | changed | Unsourced; funnel gives 0.058 / 0.079 |
| 20 dials per hour | sourced-kept | Vendor range 15-25 ([link](https://prospeo.io/s/how-many-cold-calls-per-hour)) |
| 2.4 meetings per 100 dials | sourced-kept | Vendor average 2-3; conservative uses less |
| 15% signed per meeting | assumed-kept | Belkins 21-30% is for qualified opportunities ([link](https://belkins.io/blog/sales-pipeline-conversion)) |
| Meeting time | changed | Added 0.5 h per meeting |
| AI touches 1.5x | assumed-kept | Unsourced; without it Y1 is -$83 |
| Linear market of 150 | changed | Pool model; 1,000-5,000 companies gives -$274 to +$3,577 |
| Sell only if Y1 return beats $24/h | assumed-kept, flagged | +$2,317 Y1, but -$10,039 Y2 without the rule; a Y1 artefact |
| Agent 0.4/mo at $75 | removed | $30/mo implies $2.6/h; commission-only reps earn nothing without closes ([link](https://www.everstage.com/sales-compensation/commission-only-sales-compensation-plan)) |
| Agent $350 at $12/h wage | assumed-kept | Hired only in months 4-5 at $450 (+$89); adds $0-400 |
| Bill next month after sale | assumed-kept | 3-6 month cycle unverified ([link](https://oxmaint.com/industries/fleet-management/fleet-business-customer-acquisition-and-retention)); +1 month -$1,800 |
| 65% of small fleets owner-run | sourced-kept, secondary | Commentary citing research ([link](https://www.autoremarketing.com/ar/analysis/commentary-your-relationship-with-local-fleet-customers-and-revenue-potential-is-larger-and-longer-than-you-realize/)) |

No parts markup (full re-run): $57.

stress_Y1: -3747
no_markup_Y1: 57

Stress holds founder hours at base, so $24/h keeps paying for sales that produce 40% fewer accounts. The plan is fragile to the sales cycle and pool size. Model: `model.py`; sweeps: `sweep_output.txt`.
