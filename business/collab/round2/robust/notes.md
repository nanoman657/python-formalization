# robust (round 2): fleet maintenance contracts, stays profitable under weaker demand

**Score:** Y1 profit after founder **$9,697** (before founder $19,659). Valid: true. Min cash $1,037. Peak founder 9.9 h/week. Lowest booked mechanic rate $50.2/h.

STRESS: stress_Y1: 1300

**Business changes (from round 1 "fleet"):**
- Sales are a Year-1 investment. Each month the founder sells only if a signing repays its founder hours at $24/h inside Year 1. Fleet kept selling at 43 h/month all year. This stops new sales from month 10.
- Accounts average 8 vans (fleet: 6). Sales hours per signing scale with (vans/6)^0.5, so bigger accounts are not free.
- Dropped the $49/month email tool (the scheduler sends confirmations and reminders).
- Kept from fleet: batched quarterly PM, $35 account fee, 70% split, $300 LLC, referral credits.
- 
**Sourced:** Texas LLC filing fee $300 (https://www.sos.state.tx.us/corp/instructions/205.shtml). Everything else is assumed.

**Stress:** inflow (new signings and referrals) x0.6, with the founder seeing the weaker rate and selling less. If the founder keeps selling 43 h/month at the old rate, stress Y1 is -645.

**Assumption that matters most:** sales hours per signing (0.08 at 6 vans). If effort scales linearly with fleet size, 8-van accounts give base 7,065 and stress -366. Size-blind effort gives base 12,561.

**Keep or drop:** keep fleet's batching and mechanic floor checks. Lean's cheap oil menu and repair's diagnostic fees were not adopted. Y2 and Y3 are not optimised.
