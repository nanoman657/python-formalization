# fleet (round 3): customer-base challenge

**Result:** Y1 after founder $6,262 (before $16,334). Valid: true. Min cash $953.
**stress_Y1: -2282** (like-for-like: inflows x0.6, sales and founder hours held to base). **no_markup_Y1: 3390.**
Round-2 config, same stress rule: 1,540.

**Changes:** vans 6 to 4, churn 15% to 20%, sales pool 150 to 1,500. Everything else is round-2 free.

| assumption | verdict | why |
|---|---|---|
| Houston small-fleet count | assumed | Census CBP needs a key or is blocked by proxy. No count. Harris has 111,215 employer establishments, all industries (QuickFacts 2023) |
| Share buying quarterly contract | assumed | No survey found. Lives in the 0.08 accounts/hour yield |
| 6 vans per account | changed to 4 | No sourced 2-50 average. Second-hand 2016 FactBook summary: most trade firms have 1-5 vehicles (askwonder.com). 2013 HVAC survey: 8-12 trucks, self-selected |
| 15% churn | changed to 20% | SMB SaaS logo churn 15-31% (visionary-marketing.co.uk, 2026). HVAC renewal targets 70-80% (oxmaint.com). One shop, 83% of ~1,600 agreements (search summary, URL unverified) |
| $35 account fee | assumed, kept | No source, and it carries the plan: $0 gives -968, $25 gives 4,145. Customer acceptance untested |
| Pool 150 | changed to 1,500 | Y1 uses about 30 outbound accounts. The 150 cap cost about 1,000. Not binding; founder hours are |
| Referrals 0.25/account/yr | assumed | Not researched |

**Attribution (Y1 after):** round-2 12,189; churn 20% alone 11,651; pool 1,500 alone 13,668 (both at 6 vans); vans 4 alone 5,628.

**Vans x churn (Y1 after, fee $35, pool 1,500):**

| vans | 10% | 15% | 20% | 25% | 30% |
|---|---|---|---|---|---|
| 2 | 51 | -211 | -481 | -761 | -1,050 |
| 3 | 3,497 | 3,161 | 2,801 | 2,450 | 2,086 |
| 4 | 7,086 | 6,680 | 6,262 | 5,829 | 5,381 |
| 6 | 14,215 | 13,668 | 13,103 | 12,519 | 11,912 |

Profit is roughly linear in vans; 2-van fleets lose money. The $35 fee is worth more than the whole Y1 result, so maintenance margin alone is about break-even.

Files: business/collab/round3/fleet/model.py, result.json, grid.py.
