# Lean round 1: notes

**Score:** Y1 profit after founder = **+$572** (valid: true). Y2 +$5,699, Y3 +$11,627. Capital used $395. Peak founder load 3.0 h/week. Minimum mechanic rate $46.0/h (floor top-up).

## Business changes and why
- **Menu cut to three services:** mobile synthetic oil change ($100 all-in: $55 labour, $35 oil and filter at 13% markup, $10 dispatch fee), battery swap as an add-on to an oil visit (no extra travel), and pre-purchase inspection ($150, no parts). Wiper swaps dropped: about $3 net per job does not cover founder time at $24/h.
- **Mechanic share 75%** of labour (top of the brief range). Payout is topped up to $46/h of labour plus travel hours, so the floor holds when routes are thin.
- **Acquisition with no paid ads:** door-drops (CPA $20 assumed), word of mouth, and a $10 referral credit. Mechanics drop flyers on route.
- **Automation:** auto-offer dispatch to mechanics, Stripe upfront payment, weekly payouts. Founder time is 0.10 h per job plus 1.5 h/month.
- **Capital:** one DBA, background checks, and a $300 parts float. No LLC ($300), no vehicles, no staff.

## Sourced vs assumed
- Sourced (inherited, not re-checked live): Stripe 2.9% + $0.30, Connect payout fee, $2 per mechanic per month, oil labour-hour midpoint (0.4 h). Inherited from `business/model/sharp.py`.
- Assumed: all demand, travel hours by density, insurance ($65), software, CPA, the PPI and battery prices, founder hours.

## Keep or drop from the other analysts
- Keep the `sharp.py` fee and labour-hour inputs and the v5 idle-mechanic and refund lesson.
- Drop the v5 $100/month standby per mechanic. I cost mechanics at zero standby, so this plan carries attrition risk not priced in.
- Demand and travel are the drivers. Halving organic and flyer demand takes Y1 to about break-even (-$3, checked in a run of `model.py`).
