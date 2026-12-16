# Evolving business model (v6)

Version 6 is not a new business. It is a machine-readable version of the business models already in
`business/collab/`, with each load-bearing assumption written as a hypothesis that evidence can confirm or
refute. When a hypothesis is refuted, the engine switches to the viable alternative whose own hypotheses are
still standing, and says in plain text what to do next.

## Files

| file | what it is |
|---|---|
| `state.json` | the single source of truth: strategies, hypotheses, evidence, pivot history |
| `build_state.py` | seeds `state.json` from the round 1 and round 2 results (run once) |
| `evolve.py` | the engine: posteriors, monthly simulation, break-even, decisions, text, CLI |
| `test_evolve.py` | 16 tests: hand-checked posteriors, reproduction of the sources, the hours cap, the pivot |

## Use

```
cd business/evolve
python3 evolve.py status                                   # every hypothesis, its mean and evidence count
python3 evolve.py record fleet_contracts.driver --count 3 --exposure 200 --source "Sales log, May"
python3 evolve.py evaluate                                 # simulate, decide, print the recommendation
python3 evolve.py evaluate --apply                         # also write a pivot to state.json
python3 -m unittest -v test_evolve.py                      # tests
```

`record` takes `--count` and `--exposure` for `count_rate` hypotheses, and `--value` and `--se` for `value`
hypotheses (`--se` is the standard error of that observation, in the same dollars). Evidence is append-only.
Posteriors are recomputed from the prior and all evidence every time.

## Schema

**Strategy** (`strategies[sid]`)
- `model`: `stock` (accounts accumulate and churn) or `flow` (each unit is billed in its month).
- `driver_per`: `sales_hour` (driver x planned sales hours) or `month` (driver per month).
- `schedules` (36 monthly values each): `fixed` (fixed costs), `base_h` (founder hours not tied to sales or
  accounts), `sales_h` (planned sales hours), `mult` (driver multiplier, e.g. the AI boost from month 3),
  `agents` (1 in months an agent works).
- `constants`: `ongoing_h` (founder hours per billed account-month), `onboard_h` (per new account),
  `onboard_ref_h` (per referred account), `cap_sales_hours` (sales hours fill the founder capacity left over,
  as round 2 did).
- `calibration`: `method` is `exact_from_model` (fleet) or `calibrated_to_recorded_y1` (the others), with the
  recorded year-1 figure and a note.

**Hypothesis** (`hypotheses["<sid>.<role>"]`)
- `role` is one of: `driver`, `referral`, `churn`, `agent_rate` (count rates); `margin`, `fee`, `visit_cost`,
  `commission`, `pool` (values).
- `type`: `count_rate` (Gamma-Poisson; prior `{mean, k}` where `k` is the number of pseudo-events) or `value`
  (Normal-Normal; prior `{mean, sd}`).
- `good`: +1 if a higher value helps the plan, -1 if lower helps.
- `statement`, `test` (how to measure it in the real world), `unit`, `source`, `evidence`.

Units of exposure: `driver` per sales hour for fleet, per month otherwise; `referral`, `churn`, `agent_rate`
per account-month or agent-month, as the unit says.

## Decision rules

- **Hypothesis status.** The break-even is the value at which year-1 profit after founder is zero, with every
  other hypothesis at its posterior mean. A hypothesis is `supported` when P(profitable side) >= 0.8, `refuted`
  when <= 0.2, else `open`. A hypothesis with no break-even in its range is `supported` if the plan makes money
  at its mean and `refuted` if not. That is a true statement: no value of that hypothesis rescues the plan.
- **Load-bearing.** |Spearman rho| >= 0.3 between the hypothesis's draws and year-1 profit.
- **Viable.** P(year-1 profit > 0) >= 0.5, P(cash never below zero) >= 0.9, P(founder hours within 43.33 a
  month) >= 0.9.
- **Pivot.** The active strategy is not viable, or has a refuted load-bearing hypothesis. The target is the viable
  alternative with the highest expected year-1 profit whose load-bearing hypotheses are not refuted.
- **Consider.** The active strategy is fine, but a viable unrefuted alternative beats it by more than $1,000
  expected. The engine recommends and does not switch.
- **Stop and test.** Nothing viable is left. Do not start anything new until a test runs.

## What is validated

| check | result |
|---|---|
| fleet year 1 at prior means vs round 2 `free` model | 12,190 vs 12,189 |
| four alternatives at prior means vs their recorded year 1 | exact by construction (margin solved) |
| fleet with acct_fee $25 vs round 2 model | 10,106 vs 10,142 |
| fleet with acct_fee $0 vs round 2 model | 4,894 vs 5,024 (round 2 stops selling when sales stop paying back; the engine does not re-time sales) |
| Gamma-Poisson and Normal-Normal posteriors | hand calculations in tests |
| hours cap | high demand: founder never exceeds 43.33 h a month |
| pivot | 3 accounts in 200 sales hours refutes the fleet driver; the engine pivots to `lean_oil_home` |

Tests: 16 pass (`python3 -m unittest -v test_evolve.py`).

## Current answer (state as built, 2000 draws)

- `fleet_contracts`: expected year-1 profit after founder $9,722 (P10 -$5,584, P90 $28,540). Viable.
  `fleet_contracts.driver` is open (break-even 0.037 accounts per sales hour, the prior is 0.08, P favourable 75%).
  It is the load-bearing hypothesis, and it is the first thing to measure.
- `lean_oil_home`: $679, viable, with `driver` and `margin` open.
- `repair_diagnosis`, `automation_consumer`, `membership_plan`: not viable at their priors.
- Recommendation: keep `fleet_contracts`; measure the sales rate in the first 25 sales hours.

## Known gaps (read before relying on the output)

1. **Round 3 is not in the state.** Round 3's challenge (4 vans, 20% churn, pool 1,500) cut fleet year 1 to
   $6,262, and its stress case was negative. The engine uses round 2's assumptions. Its "keep" is therefore
   conditional on the round 2 priors. Record round 3's numbers as evidence once they are measured, or add
   them as a separate strategy.
2. **Plan timing is fixed.** Sales hours follow the plan's schedule. A refuted driver does not make the
   founder stop selling until the strategy changes. This is deliberate, so a dead funnel costs time, and the
   pivot is the response.
3. **Alternatives are approximations.** Their fixed-cost and founder-hour arrays are the recorded values. They do
   not scale with demand, so their sensitivity to the driver is understated. Their drivers are read from notes
   (membership's is derived from its visit and booking rates, and is a weak prior).
4. **Priors are assumptions.** Every `k`, `sd` and mean traces to a line in the `source` field. Only the fee and
   the sales rate are high-leverage, and neither has been measured.
5. **Monotonicity is assumed** in bisection for the break-even. It holds for every role here, and the tests check it
   for the two that matter most.
6. **Calibrated margins are not sourced numbers.** They absorb whatever the round 1 model did with variable costs,
   pricing and demand timing.

## Next steps

- Run the first 25 sales hours, then `record fleet_contracts.driver`. That is the single most valuable test.
- Record the monthly fee outcome (accepted or refused) as the `fee` value evidence, as soon as 10 owners have been asked.
- Decide whether round 3's 4-van, 20%-churn fleet belongs in the state as its own strategy.
