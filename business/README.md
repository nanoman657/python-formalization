# Mobile mechanic dispatch: financial model versions

Each version is one commit. Scripts are self-contained (they import each other from `business/model/`).
Run from `business/model/` with `PYTHONPATH=.`.

- `full.py`: integrated engine (plan, clustering, automation, AI intake, bench, pre-staging, quality, add-ons).
  `run(P, L)`, `make_P()`, `L_of()`, `summary()`.
- `full_mc.py`: Monte Carlo over the uncertain inputs.
- `optimize.py`: optimizer over price, split, bench slack, oil-change cap and partnerships.
- `sharp.py`, `reinvest2.py`, `owner_time.py`, `owner_cost.py`, `parts.py`, `member.py`: base layers.

All uncertain inputs are assumptions unless the model's own notes say they are sourced.

## Versions
- v0: baseline as of this commit (see git log).
- v1: `model/v1_comparables.py` (comparables calibration, subagent output). Compares against the older
  `sharp.py` base (Y1 +$2,991), NOT the current `full.py` base (Y1 -$248). Its numbers are not comparable to v0.
  Its comparables research found no published take, CAC or repeat rates; the 15-30% take is from an uncited blog.
  Its mechanic-pay floor check uses $40/h; the rest of the model uses $45/h.
- v2: `model/v2_unit_economics.py` (unit-economics challenge, subagent output). Revised tickets (oil $65 labor, repair $165 labor
  plus about $180 parts at 8.25% sales tax), 65% split fails the $45/hr floor on oil in 99% of draws, travel time is the top driver.
  Fee and reserve terms are from a NerdWallet summary, not Stripe; verify before use. Its Y1 base of $2,991 matches v1, the sharp.py base.
- v3: `model/v3_owner_labor.py` (founder-time and part-time dispatcher, subagent output). Reproduces the reinvest2 r=0 take-home check
  (`--check`, PASS). Founder alone works at listed hours (peak 34h) but not at skeptic hours past month 24. Hire a dispatcher when
  founder need passes about 32h. The dispatcher only pays off by unlocking jobs. Dispatcher cost is $23.14 x 1.25 (BLS figure possibly stale).
- v4: `model/v4_demand.py` (demand and joins, subagent output). Bottom-up joins (web visits, offers, referrals, partners, B2B) with
  logistic take-up on savings ratio. Middle-case joins are about 0.34 / 0.66 / 1.19 per month (membership-only), well below the
  1.5-8 range in full.py. Renewal 54% blended. Web traffic is the dominant assumption. The plan beats the no-plan baseline only
  modestly (median +$963 over 3 years, membership-only). Price elasticity implied at about -2.1 between $250 and $300.
  Uses `sharp.py` for unit costs.
- v5: `model/v5_redteam.py` (red-team of full.py, subagent output). Fixes are flags in `FIXES`, all ON by default. With
  `make_P({"FIX": NOFIX})` it reproduces full.py exactly (checked: 1,730 / 29,509 / 62,557 for all levers). With fixes ON
  all-levers profit is -4,848 / 16,999 / 44,769 (3yr 56,920), versus 93,797 in full.py. Main exploits: idle mechanics,
  free partner channel, free member acquisition, and population-mean member usage. Price optimum ($450) rests on the unsourced
  elasticity curve; the sensitivity range does not sample travel, the mechanic floor, cap, split or partner count.
- v6 (evolutionary): `evolve/`. Not a new business. The round 1 and round 2 models as machine-readable strategies, each load-bearing
  assumption as a hypothesis with a prior, evidence and a test. `evolve.py evaluate` simulates every strategy, marks hypotheses
  supported, open or refuted by break-even, and pivots to the best viable alternative whose hypotheses still stand. Seeded state:
  fleet_contracts is kept (expected year-1 profit after founder about $9.7k, viable), and its sales-rate hypothesis is the one to measure.
  Round 3's challenge (4 vans, 20% churn) is not yet in the state. See `evolve/README.md` for the schema, decision rules and gaps.

## Collaboration rounds (capital $2,000, founder <= 10 h/week, maximise Year-1 profit after founder time)
Scored by `business/collab/evaluate.py`. Brief: `business/collab/BRIEF.md`. Round 1 results in `business/collab/round1/`:

| Collaborator | Valid | Y1 after founder | Main assumption |
|---|---|---|---|
| fleet | yes | +5,647 | 0.08 signed accounts per founder hour (0.06 gives about -2,300) |
| repair | yes | +794 | about 40 organic repair requests a month at saturation |
| lean | yes | +572 | organic and flyer demand; halving it takes Y1 to about 0 |
| automation | yes | -345 | 2 consumers a month from month 2, growing 6% a month to 25 |
| membership | yes | -2,643 | fixed costs of about $1,489 exceed net revenue |

Scores depend on unsourced demand and conversion rates. Treat the ranking as provisional.

Round 2 (each collaborator read all round-1 results; stress = new-customer inflow x0.6):

| Collaborator | Valid | Y1 after founder | Stress Y1 | Note |
|---|---|---|---|---|
| free | yes | +12,189 | +2,694 | Fleet with sales hours only while they pay back in Y1, commission agent, parts markup (largest lever, about $4,200) |
| robust | yes | +9,697 | +1,300 | Fleet, 8-van accounts. Stress lets founder sell less, so not like-for-like; at constant hours stress is -645 |
| fleet_repair | yes | +9,125 | -1,157 | Fleet plus repair menu (repair adds about $1,957) |
| repair_fleet | yes | -428 | -3,865 | Repair core with fleet capped at 6.5 h/month |
| lean_auto | yes | +658 | -687 | Lean plus reminders; automation payback 11 months, sensitive to retention |

Round-2 scores still depend on unsourced sales conversion (0.08 accounts per founder hour) and parts markups.

Round 3 (challenge round 2 "free"; like-for-like stress holds founder hours and sales schedule, inflows x0.6):

| Challenger | Valid | Y1 after founder | Stress Y1 | No-markup Y1 | Main finding |
|---|---|---|---|---|---|
| costs | yes | +12,542 | +1,667 | +8,394 | Insurance $71 (sourced average); $49 email tool removed (unsourced) |
| parts | yes | +10,854 | +284 | +5,712 | Markup 30% on cost; leakage, rework and card fees cut parts value from 8,023 to about 5,140 |
| founder | yes | +9,658 | -252 | +5,799 | Realistic founder time; commission agents stop at month 12 (a 36-month rule gives Y1 8,674 but Y2 and Y3 much higher) |
| fleet | yes | +6,262 | -2,282 | +3,390 | Fleets average 4 vans, not 6 (unsourced); churn 20% |
| sales | yes | +2,324 | -3,747 | +57 | Funnel from benchmarks: 0.058 accounts per hour; break-even about 83% of central close rate; conservative funnel invalid |

Round 3 shows the Y1 result depends mainly on sales conversion and fleet size, both unsourced.
