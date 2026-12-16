# costs (round 3): cost layer rebuilt on the round-2 free model

**Score:** Y1 after founder $12,542 (round-2 free $12,189). Valid: true. Min cash $1,096. Peak founder 9.9 h/week.
**stress_Y1:** 1667 (like-for-like: base sales schedule and founder hours kept, new-account inflow x0.6)
**no_markup_Y1:** 8394 (parts markups zero, full re-run)
**Cost-conservative check:** insurance $95, email $49, 50% card share, bg $35 gives Y1 11,183, stress 532, no-markup 7,062.

Business model unchanged; only costs, plus the stress rule (`run()` takes the base sales log).

assumption | verdict | why
- Texas LLC $300 | sourced-kept | SOS fee table in search snippets; sos.state.tx.us unreachable from here
- Insurance $95/mo | changed to $71 | Hartford TX small-business GL average $71; NEXT $25-45; Insureon $45; MoneyGeek all-industry $122
- Software $99/mo | sourced-kept | Jobber Core about $39-49, Connect about $99-149 (third-party 2026 pages)
- Email tool $49/mo | removed | assumed scheduler covers email and SMS; unsourced
- Background check $35 | changed to $38 | Checkr from $29.99 plus $15 county search on about half of checks (assumed)
- Card vs ACH | changed | ACH 0.8%, $5 cap; card 2.9%+30c on assumed 20% of invoices (Stripe, not fetched directly)
- Mechanic payout fees | added | Connect $0.25%+25c per payout and $2/account/mo; pages conflict, small
- Mechanic floor $45/h | sourced-kept | brief; booked worst job $50.24
- Houston ARF licence | not a broker cost | covers mobile mechanics; page silent on brokers; mechanic pays about $594 initial, $570 renewal (unverified listing). Not modelled.
- Texas state repair licence | none | TxDMV consumer guide (2019, may be dated)
- Sales tax | pass-through | labour exempt (Comptroller 94-113, Rule 3.290); parts taxable, Houston 8.25% (third party). Zero profit effect; customer price effect not modelled
- Refund reserve 1%, texts $0.05, AI per job | assumed-kept | unsourced; texts conservative
- Agent commission $75 | assumed-kept | unsourced
- Standby fee | none | mechanics paid per job
- Dispute fee | not added | unsourced

Dropped: round-2 stress (scaled sales rate, moving the schedule).
