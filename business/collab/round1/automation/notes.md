# Automation-first dispatch (round 1, automation)

## Business changes
- Self-serve booking, card on file, instant quote. Automated SMS confirm, reminder and recall texts.
- Zone-based mechanic self-dispatch; founder handles exceptions only.
- Templated review requests and scheduled Google Business Profile posts.
- Fleet accounts via self-serve quote form, at 80% of the dispatch fee.
- Software on free tiers, stepping up to about $58/mo above 40 jobs/month.
- No membership, paid ads or partners: no sourced join rate or CAC.

## Why
Founder hours cost $24/hr in the score. Automation cuts founder load to 0.06 h per job. Peak is 6.3 h/week (setup, month 1); about 1.5 h/week by year 3.

## Score
Y1 after founder -345; Y2 +7,322; Y3 +19,841. Valid, min cash 1,495. Manual counterfactual (no automation) Y1 -2,069.

## Sourced vs assumed
- Sourced: Twilio US SMS $0.0083 base plus $0.0035-0.0045 carrier fee (twilio.com/en-us/sms/pricing/us); Stripe Connect $2/active account/month and 0.25% + $0.25 per payout (stripe.com/connect/pricing); brief constraints.
- Assumed: menu and hours (from business/model/sharp.py, unverified), 70% split, travel bins, organic demand, retention 0.60 with reminders vs 0.45 manual, no-show 5% vs 12%, insurance $65.

## Keep or drop
I did not read the other round-1 folders. From business/model I keep the $45/h floor check (oil passes only if travel stays near 0.5 h). I drop membership and paid ads. Organic demand is the main unknown.
