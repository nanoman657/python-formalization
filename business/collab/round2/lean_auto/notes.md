# lean_auto (round 2)

**Score:** Y1 profit after founder = **+$658** (valid: true). Y2 +$7,641, Y3 +$15,978. Capital $445. Peak founder 3.0 h/week. Minimum mechanic rate $46.0/h.

**Built from:** round-1 lean (three-service menu, 75% split, $46/h payout floor, door-drop flyers, no paid ads). Base reproduces lean's +$572 before automation.

**Automation tested, one at a time, against the payback rule (keep if cumulative after-founder gain is positive by month 12):**
- REMIND (automated reminders and recall texts; churn scaled by the automation model's retention ratio, no-show 12% to 5%; Make plus 10DLC fees about $21/month; $50 registration). Payback month 11, Y1 +$86. **Kept, barely.**
- AI (intake/triage cutting founder time per job 0.10 to 0.07 at $0.15 AI per job). Payback month 13, Y1 -$9. **Dropped.**
- Zone self-dispatch: lean already auto-offers jobs, so I gave the zone rule no extra benefit and no cost. Not separately scored.
- Fleet accounts and membership (round-1 automation and membership): dropped, unsourced demand.

**Sourced vs assumed:** Stripe fees and Connect payout fee inherited from business/model/sharp.py (not re-checked). Twilio and Make prices are not re-verified: twilio.com and make.com do not resolve from this session, so the software costs are assumed list prices. All demand, retention, no-show and AI-saving inputs are assumed.

**Keep or drop:** keep lean's floor top-up, flyer budget cap and no-paid-ads rule. Keep REMIND only with the payback check; it is sensitive to the churn ratio.

STRESS: stress_Y1: -687
