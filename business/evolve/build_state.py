#!/usr/bin/env python3
"""Build state.json: seed strategies and hypotheses from the round 1 and round 2 results.

fleet_contracts (round 2 'free') is read from its own model: the monthly sales-hour schedule, fixed costs, base
founder hours and driver schedule come from the run; the priors are its stated assumptions. Reproducing its
recorded year-1 result (12,189) is checked by tests/test_evolve.py.

The other four strategies (round 1) are reduced forms. Their fixed-cost and founder-hour arrays are the
recorded monthly arrays in result.json. Their driver comes from their notes. Their margin per billed unit is
solved so that year-1 profit after founder at the prior means equals the recorded result. They are
approximations, labelled `calibrated_to_recorded_y1`, and they do not scale founder or fixed costs with demand.

Run once to create state.json. Re-run only when a source changes; evidence recorded since then is lost.
"""
import importlib.util
import json
import os
import sys
from datetime import date

HERE = os.path.dirname(os.path.abspath(__file__))
COLLAB = os.path.normpath(os.path.join(HERE, "..", "collab"))
sys.path.insert(0, HERE)
import evolve as ev  # noqa: E402

M = 36


def load_free():
    spec = importlib.util.spec_from_file_location("free", os.path.join(COLLAB, "round2", "free", "model.py"))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def hyp(sid, role, typ, mean, statement, test, unit, source, k=None, sd=None, good=1):
    h = dict(id=f"{sid}.{role}", strategy=sid, role=role, type=typ, statement=statement, test=test,
             unit=unit, source=source, good=good, evidence=[])
    h["prior"] = {"mean": mean, "k": k} if typ == "count_rate" else {"mean": mean, "sd": sd}
    return h


def recorded_y1(res):
    """Year-1 profit after founder from a round-1 result.json, the same way its score is computed."""
    profit = [a - b - c for a, b, c in zip(res["net_revenue"], res["variable_costs"], res["fixed_costs"])]
    return sum(profit[:12]) - ev.FOUNDER_RATE * sum(res["founder_hours"][:12])


def fleet(strategies, hyps):
    m = load_free()
    P = m.P
    out, log, u, _ = m.run()
    y1_rec, _, _ = m.score(out)
    sid = "fleet_contracts"
    base_h = [round(f - r["sales_h"] - P["ongoing_h_acct"] * r["A"]
                    - P["onboard_h_acct"] * (r["out"] + r["agent"]) - P["onboard_h_ref"] * r["refs"], 3)
              for r, f in zip(log, out["founder_hours"])]
    strategies[sid] = dict(
        label="Quarterly fleet maintenance contracts with a monthly account fee",
        description="Round 2 'free' model: sales hours in Y1 only while they pay back, a commission-only agent "
                    "from month 4, parts markups, customer referrals.",
        model="stock", driver_per="sales_hour",
        schedules=dict(
            fixed=[round(x, 2) for x in out["fixed_costs"]],
            base_h=base_h,
            sales_h=[r["sales_h"] for r in log],
            mult=[1.0 if t < P["auto_start"] else P["eps_auto"] / P["eps_manual"] for t in range(1, M + 1)],
            agents=[1.0 if r["agent"] > 0 else 0.0 for r in log],
        ),
        constants=dict(ongoing_h=P["ongoing_h_acct"], onboard_h=P["onboard_h_acct"],
                       onboard_ref_h=P["onboard_h_ref"], cap_sales_hours=True),
        calibration=dict(method="exact_from_model", source="business/collab/round2/free/model.py",
                         recorded_y1_after_founder=y1_rec, stress_y1_recorded=2694,
                         note="Sales hours and founder base are read from the run (logged to 0.1 h). "
                              "Stress 2,694 in round 2 is not like-for-like; see round 3 fleet and sales."),
        retired=False,
    )
    H = lambda role, *a, **k: hyp(sid, role, *a, **k)  # noqa: E731
    hyps[f"{sid}.driver"] = H("driver", "count_rate", P["eps_manual"],
        "Accounts signed per founder sales hour, manual outreach (before the month-3 AI boost of 1.5x)",
        "Log every sales hour for 25+ hours: outreach sent, meetings, signed accounts. The round 3 funnel "
        "(20 dials x 2.4 meetings per 100 x 15% signed) implies 0.058 per hour. That is a challenger model, not data.",
        "accounts per sales hour", "round 2 'free' eps_manual (assumed)", k=2)
    hyps[f"{sid}.referral"] = H("referral", "count_rate", P["ref_per_acct_yr"] / 12,
        "Referred accounts per billed account-month (0.25 per account-year assumed)",
        "Ask each new account for one referral at kickoff. Count referrals that sign per account-month after 6 months.",
        "referred accounts per billed account-month", "round 2 ref_per_acct_yr (assumed)", k=5)
    hyps[f"{sid}.churn"] = H("churn", "count_rate", 1 - (1 - P["churn_yr"]) ** (1 / 12),
        "Monthly share of billed accounts lost (15% a year assumed)",
        "Track cancellations per billed account-month. Round 3 challenge: 20% a year is more likely for small "
        "businesses; use the 6-month count.", "lost accounts per billed account-month",
        "round 2 churn_yr (assumed); round 3 challenge 20%/yr", k=6, good=-1)
    hyps[f"{sid}.agent_rate"] = H("agent_rate", "count_rate", P["agent_rate"],
        "Accounts signed per commission-only agent per agent-month (0.4 assumed)",
        "Run one commission-only agent for 3 months; count signed accounts per agent-month.",
        "accounts per agent-month", "round 2 agent_rate (assumed, unsourced)", k=2)
    hyps[f"{sid}.margin"] = H("margin", "value", u["net_rev"] - u["var"] - P["acct_fee"],
        "Job margin per billed account-month after mechanic payout, parts pass-through, card and variable costs "
        "(before the account fee)",
        "Track payouts, parts and fees per billed account-month for 3 months of real jobs.",
        "$ per billed account-month", "round 2 unit economics (sourced in part; parts markups assumed)", sd=20)
    hyps[f"{sid}.fee"] = H("fee", "value", P["acct_fee"],
        "Monthly account fee small fleets accept ($35 assumed; carries the plan: $0 gives -968 in round 3)",
        "Offer the fee to 10 small-fleet owners. Record the share who accept at $35 and the count who "
        "refuse. Each refusal is one data point.", "$ per account-month",
        "round 2 acct_fee (assumed, unsourced)", sd=12)
    hyps[f"{sid}.visit_cost"] = H("visit_cost", "value",
        u["pm_payout"] + u["pm_parts"] + P["texts_per_job"] * P["text_cost"] + P["ai_pm"],
        "Cost of one free referral visit (mechanic payout plus parts)",
        "Record the cost of each free referral visit in the first 6 months.", "$ per referral visit",
        "round 2 unit economics", sd=8, good=-1)
    hyps[f"{sid}.commission"] = H("commission", "value", P["agent_commission"],
        "Commission per agent-signed account ($75 assumed)",
        "Pay the first 5 agent commissions and record the amount and whether the agent kept signing.",
        "$ per signed account", "round 2 agent_commission (assumed)", sd=20, good=-1)
    hyps[f"{sid}.pool"] = H("pool", "value", P["market"],
        "Reachable small-fleet accounts in the service area (150 assumed; round 3 used 1,500)",
        "Count small fleets in the service area that match the profile. Census CBP needs an API key, which "
        "was not obtained; use a local directory or a list of 50 owners.", "reachable accounts",
        "round 2 market (assumed); round 3 pool challenge", sd=50)


def alternative(strategies, hyps, sid, label, dirname, model, mult, driver, driver_k, driver_stmt, driver_test,
                driver_unit, driver_source, churn_m=None, churn_k=None, churn_stmt="", churn_test="",
                churn_source="", note=""):
    with open(os.path.join(COLLAB, dirname, "result.json")) as f:
        res = json.load(f)
    target = recorded_y1(res)
    strategies[sid] = dict(
        label=label,
        description=f"Round 1 {dirname.split('/')[-1]} model, as a reduced form (see build_state.py).",
        model=model, driver_per="month",
        schedules=dict(fixed=res["fixed_costs"], base_h=res["founder_hours"], sales_h=[0.0] * M,
                       mult=mult, agents=[0.0] * M),
        constants={},
        calibration=dict(method="calibrated_to_recorded_y1", source=f"business/collab/{dirname}/result.json",
                         recorded_y1_after_founder=round(target, 2), note=note),
        retired=False,
    )
    hyps[f"{sid}.driver"] = hyp(sid, "driver", "count_rate", driver, driver_stmt, driver_test, driver_unit,
                                driver_source, k=driver_k)
    base = dict(driver=driver)
    if churn_m is not None:
        hyps[f"{sid}.churn"] = hyp(sid, "churn", "count_rate", churn_m, churn_stmt, churn_test,
                                   "lost accounts per billed account-month", churn_source, k=churn_k, good=-1)
        base["churn"] = churn_m
    s = strategies[sid]
    y_lo = ev.y1(s, dict(base, margin=0.0))
    y_hi = ev.y1(s, dict(base, margin=1.0))
    margin = (target - y_lo) / (y_hi - y_lo)
    hyps[f"{sid}.margin"] = hyp(sid, "margin", "value", margin,
        f"Net revenue per billed unit-month after variable costs, calibrated so year 1 matches the recorded "
        f"{target:,.0f} at the prior driver ({label}). Not a sourced number.",
        "Measure revenue minus variable cost per billed unit over 3 months of real work.",
        "$ per billed unit-month", f"calibrated to business/collab/{dirname}/result.json",
        sd=0.25 * abs(margin) + 5)
    return margin


def build():
    strategies, hyps = {}, {}
    fleet(strategies, hyps)
    alternative(strategies, hyps, "repair_diagnosis",
        "Diagnose-first repair visits for everyday drivers (round 1 repair)",
        "round1/repair", "flow", [1.0] * M, 40.0, 120,
        "Organic repair requests per month at the ceiling",
        "Count requests per month for the first 3 months. The round 1 notes say it fails at 25 a month.",
        "requests per month", "round 1 repair notes (org_max 40, assumed)",
        note="Flow model: each request is billed in its month. Parts markup and comeback are not separate hypotheses yet.")
    alternative(strategies, hyps, "lean_oil_home",
        "Lean oil-change and battery service with flyers (round 1 lean)",
        "round1/lean", "stock", [min(1.05 ** (t - 1), 7.5) for t in range(1, M + 1)], 2.0, 6,
        "New customers per month from word of mouth (2 growing 5% a month, cap 15; flyers not modelled separately)",
        "Count new customers each month from the first 3 months, including referrals and flyers.",
        "new customers per month", "round 1 lean notes (org0 2, org_g 0.05, ASSUMED)",
        churn_m=0.10, churn_k=6,
        churn_stmt="Monthly share of customers lost (90% monthly retention assumed)",
        churn_test="Record repeat visits per customer-month. The round 1 model assumes 90% monthly retention.",
        churn_source="round 1 lean ret 0.90 (ASSUMED)",
        note="Demand is the organic driver only. Flyers and the bundle price are inside the calibrated margin.")
    alternative(strategies, hyps, "membership_plan",
        "Annual membership with prepaid plans (round 1 membership)",
        "round1/membership", "stock", [1.0] * M, 4.5, 9,
        "New members per month, from paid bookings (visits 150 x 3% booking, assumed 1 booking = 1 member)",
        "Count paid members per month from the first 3 months of paid bookings.",
        "new members per month", "round 1 membership notes (v_cap 150, book 0.03; booking-to-member assumed)",
        churn_m=1 - 0.55 ** (1 / 12), churn_k=6,
        churn_stmt="Monthly share of members not renewing (55% renewal at no value advantage, assumed)",
        churn_test="Track renewals at the first anniversary. Renewal of 70% or more is needed to break even.",
        churn_source="round 1 membership r0 0.55 (ASSUMED)",
        note="Round 1 result -2,643. Driver is a derived prior, not a count.")
    alternative(strategies, hyps, "automation_consumer",
        "Automated consumer dispatch with no paid ads (round 1 automation)",
        "round1/automation", "stock",
        [0.0] + [min(1.06 ** (t - 2), 12.5) for t in range(2, M + 1)], 2.0, 6,
        "New consumers per month from word of mouth, from month 2 (2 growing 6% a month, cap 25)",
        "Count new consumers each month from month 2. The round 1 notes say this is the key assumption.",
        "new consumers per month", "round 1 automation notes (organic demand, ASSUMED)",
        churn_m=1 - 0.85 ** (1 / 12), churn_k=6,
        churn_stmt="Monthly share of consumers lost (fleet retention of 85% a year reused, assumed)",
        churn_test="Record repeat rate for consumers after 6 months.",
        churn_source="round 1 automation FLEET_RET 0.85 (reused for consumers, ASSUMED)",
        note="Round 1 manual counterfactual -2,069 with the same demand.")
    # Minimum effective data before a hypothesis may refute a plan or trigger a pivot. Units follow each
    # hypothesis's exposure: sales hours, months, account-months, agent-months, or observations for values.
    min_eff = {
        "fleet_contracts.driver": 50, "fleet_contracts.referral": 300, "fleet_contracts.churn": 300,
        "fleet_contracts.agent_rate": 6, "fleet_contracts.fee": 10,
        "repair_diagnosis.driver": 3,
        "lean_oil_home.driver": 3, "lean_oil_home.churn": 200,
        "membership_plan.driver": 2, "membership_plan.churn": 200,
        "automation_consumer.driver": 3, "automation_consumer.churn": 200,
    }
    for hid, h in hyps.items():
        h["min_eff"] = min_eff.get(hid, 20 if h["type"] == "value" else 0)
    return dict(
        schema="evolve/2",
        built=date.today().isoformat(),
        capital=ev.CAPITAL, founder_rate=ev.FOUNDER_RATE, founder_cap_h=ev.FOUNDER_CAP_H,
        active_strategy="fleet_contracts",
        strategies=strategies,
        hypotheses=hyps,
        history=[],
    )


if __name__ == "__main__":
    st = build()
    ev.save(st, ev.STATE_PATH)
    print(f"wrote {ev.STATE_PATH}: {len(st['strategies'])} strategies, {len(st['hypotheses'])} hypotheses")
    for sid, s in st["strategies"].items():
        cal = s["calibration"]
        base = {r: ev.post_mean(h) for hid, h in st["hypotheses"].items() if h["strategy"] == sid for r in [h["role"]]}
        got = ev.y1(s, base)
        print(f"  {sid}: y1 at prior means {got:,.1f}, recorded {cal['recorded_y1_after_founder']:,.1f}")
