# Membership with geographic batching (round 1, "membership")

Score: Y1 profit after founder -$2,643, valid: true. Y2 -1,863, Y3 -1,343. Peak founder time 1.4 h/week.

## Business changes
- Annual prepaid plan, $199 per vehicle: 2 oil-and-filter visits, one tire rotation, multi-point inspection. Fleets and offices pay $179 per vehicle.
- Sold only into apartment/condo buildings (one building day a month) and fleets or offices (one site day a quarter). No stand-alone households, so no mechanic drives to a single car.
- Mechanic split 65%, with the $45/h floor topped up when routes are thin.
- Lean stack: sole-proprietor DBA, free Google and Square tools, AI bookkeeping, founder admin 1.5 h/month.

## Findings
- Price sits near the retail value covered ($178). Below about $140 the plan cannot cover its own oil and rotation payouts and parts.
- Membership alone does not make a Year-1 profit: Y1 fixed costs ($1,489) are about three times net revenue.
- Prepaid fees leave $1,108 unearned at end of Y1. The evaluator's cash line ignores it. Counting fees as cash when received would show Y1 near -$1,535; not scored.

## Sourced vs assumed
Sourced only from the repo, not re-verified: Stripe fees, 70% split basis, $2 per mechanic, $45 floor, $180 repair parts. Everything else is assumed, including $85/month insurance.

## Kept or dropped
Kept the take-up logistic and referral inputs from `business/model/member.py` and `v4_demand.py`. Dropped the 3-oil cap and $250 price. I did not read `round1/repair`.
