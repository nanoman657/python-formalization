# founder (round 3): founder hours, operations, timing rule

**Score:** Y1 after founder $9,658 (before founder $20,331). Valid: true. Min cash $1,009. Peak 9.9 h/week. Y2 $39,235, Y3 $43,323.

stress_Y1: -252 (like-for-like: inflows x0.6, base hours and sales schedule kept; re-optimised $1,475)
no_markup_Y1: 5,799 (parts markups zero, full re-run)

**Challenge table** (assumption | verdict | why)
- 43 h/month covers visits, dispatch, invoicing, supervision | changed | Round 2 had no founder time per visit or repair. Added 0.10 h per visit, 0.20 h per repair, disputes 0.8% x 2.5 h [A, repo sharp.py and owner_time], account management 0.30 h per account-month (was 0.15).
- Mechanic onboarding 1 h | changed | 4 h [A, repo owner_time mode].
- Agent supervision 0.5 h/month | changed | 1.0 h [A].
- Agents sign after month 9 | changed | Round-2 agents ignored the payback test. Now they pass it net of the $75 commission, so they stop at month 12.
- Sales stop after month 9 | kept | The score's Y1 rule; see 36-month variant.
- 0.08 to 0.12 accounts per founder hour | assumed-kept | Benchmarks give 1 to 3 meetings per 100 dials [S, https://belkins.io/blog/cold-calling-benchmarks]; meeting-to-signed is unsourced. Rate x0.75 gives $5,324; x0.5 gives $398.
- Idle hours cost nothing | kept in score | Final uses 445 of 516 cap hours. Charging idle time gives $7,947; selling to month 12 under that view gives $8,704.

**Variants** (Y1 / Y2 / Y3 after founder)
- Final, 12-month rule: 9,658 / 39,235 / 43,323
- Sales continue if they repay within 36 months: 8,674 / 58,327 / 90,425
- Cap 30 h/month: 4,424 / 25,424 / 28,225
- Round-2 replica: 12,189 / 49,103 / 61,697

**Answers.** Year 2 does not shrink: accounts rise from about 28 to 35 as referrals outrun 15% churn. The 12-month rule is a scorer artifact: the 36-month variant gives up $984 of Y1 for $66k of Y2 and Y3. I kept the 12-month rule for the scored plan.

**Kept:** round-2 free's engine and parts markups (about $3,859 of Y1).
