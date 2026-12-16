# Collaboration brief (read fully)

## Goal
Maximize YEAR-1 profit, after paying the founder for their own hours, for a Houston mobile-mechanic dispatch
brokerage. Score = `Y1_profit_after_founder` from `evaluate.py`. Only VALID plans count.

## Hard constraints (checked by evaluate.py; any breach = invalid)
- Starting capital: $2,000 total (`capital_used` <= 2000). Cash balance = 2000 + cumulative profit must stay >= 0.
- Founder time: <= 10 hours per week (43.3 hours per month) in EVERY month. Founder hours priced at $24/hr.
- Mechanic pay: effective pay to a 1099 mechanic >= $45/hr in every month
  (payout / (labour hours + travel hours)).
- No W-2 employees, no company-owned vans.

## Keep the spirit of the original idea
Asset-light mobile repair brokerage, Houston. Work done by independent 1099 mechanics (they bring tools, vehicle,
insurance). Mechanic split 65–75% of labour. Flat-rate menu. Service at the customer's location (home, office,
fleet yard). The founder is non-technical and has minimal time.
You MAY change the business model (customers, pricing, channels, products, operations, use of AI or automation),
as long as the core stays a mobile dispatch broker using 1099 mechanics.

## What already exists (read, do not edit)
- /home/user/python-formalization/business/README.md (versions v0–v5 and what each found)
- /home/user/python-formalization/business/model/*.py (v0 full.py engine and the sharp/owner/parts layers;
  v5_redteam.py has the most realistic fixes: idle mechanic cost, partner fees, member acquisition cost, refunds)
- Key findings to respect: travel time per visit is the most sensitive input; the 65% split fails the $45/hr floor
  on oil changes in most draws; the founder cannot run the business alone at the skeptical hours past about month 24;
  membership joins are low (0.34/month in year 1 for membership-only); the plan price optimum is unsourced.

## Output contract (required)
Write to collab/roundN/<your-name>/:
1. `result.json` with 36-element monthly arrays (month 1..36), all in dollars or hours:
   - `net_revenue`: the broker's retained revenue (billings minus mechanic payouts minus pass-through parts cost).
   - `variable_costs`: card and processing fees, refund and dispute reserve, texting, per-job software, partner fees,
     member credits, AI usage costs.
   - `fixed_costs`: insurance, software subscriptions, licences, bank fees, mechanic standby or onboarding fees,
     and any paid staff (contractors, not W-2).
   - `founder_hours`: every hour the founder spends in that month.
   - `mechanic_min_rate`: the lowest effective $/hr paid to any mechanic that month (use the worst job type).
   - `jobs`: jobs completed that month.
   - `capital_used` (number, <= 2000), `w2_staff` (0), `vans` (0).
   Run `python3 business/collab/evaluate.py result.json` and confirm `valid: true`.
2. `model.py` that produces result.json (self-contained, or importing from business/model read-only with PYTHONPATH).
3. `notes.md` under 250 words: the business changes you made, why, the score, what is sourced vs assumed, and what
   you would keep or drop from the other analysts' work (refer to the other folders by name if you read them).

## Rules
- Do not run git, do not push, do not comment anywhere, do not create GitHub items, do not contact anyone.
- Do not edit files outside your own folder.
- Each run must finish in under 90 seconds (use python3 -u).
- Label every input as sourced (with a link if you have one) or assumed. Do not present made-up numbers as sourced.
- Be honest: if a constraint makes profit negative, report it. A valid negative plan beats an invalid high one.
