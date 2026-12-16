"""lean_auto (round 2): round-1 lean model + the automation ideas that pay back inside Year 1.

Base = round-1 lean (three-service menu, 75% split, $46/h payout floor, door-drop flyers, no paid ads).
Candidate automation components, each switched on alone and scored against the base:
  REMIND   automated reminders and recall texts. Source of benefit: churn scaled by the automation model's
           retention ratio (annual 0.60 vs 0.45), no-show 12% -> 5% (round-1 automation model).
  AI       AI intake/triage and zone self-dispatch exceptions. Founder hours per job 0.10 -> 0.07 (assumed),
           AI usage $0.15/job (round-1 automation model).
A component is kept only if its incremental after-founder profit pays back its set-up and software cost
within 12 months (cumulative incremental profit >= 0 by month 12 and stays >= 0).

Run:  python3 -u model.py      (writes result.json next to this file, prints payback table and stress)
All inputs tagged SOURCED (link or repo file) or ASSUMED. Sources were not re-checked live this round:
twilio.com and make.com do not resolve from this session.
"""
import json, math, os

FOUNDER_RATE = 24.0
HOURS_MAX_MO = 10 * 52 / 12

P = dict(
    # fees (SOURCED: Stripe standard pricing, inherited from business/model/sharp.py; Connect payout fee)
    card_pct=0.029, card_fix=0.30, payout_pct=0.0025, payout_fix=0.25, connect_acct=2.00,
    sms_cost=0.0079, sms_per_job=4,                  # ASSUMED Twilio US SMS ~$0.0079 per segment incl. carrier (round-1 lean)
    dispute_fee=15.0, dispute_rate=0.005, refund_rate=0.01, per_job_tools=0.10, referral_credit=10.0,
    # fixed (ASSUMED unless marked)
    insurance=65.0, software=21.0,                   # software: Workspace $7 + Twilio number $1.15 + site + domain + bookkeeping
    dba_once=25.0, onboard_mech=35.0, parts_float=300.0,
    flyer_cpa=20.0, flyer_budget=(40.0, 80.0, 120.0), flyer_cap=12.0,
    # demand (ASSUMED; round-1 lean, served-job basis)
    org0=2.0, org_g=0.05, org_cap=15.0, ref_rate=0.02, ret=0.90,
    oil_per_active=0.25, first_visit=0.5, batt_attach=0.08,
    ppi0=1.0, ppi_g=0.08, ppi_cap=8.0, ppi_start=3,
    # mechanics
    split=0.75, floor=46.0, cap_visits=60.0, min_mech=2,
    # prices and hours
    oil_labour=55.0, oil_parts=35.0, oil_parts_cost=31.0, oil_disp=10.0, oil_hrs=0.40,   # oil hours: SOURCED labour-guide midpoint via sharp.py
    batt_labour=50.0, batt_part=165.0, batt_part_cost=150.0, batt_hrs=0.30,
    ppi_labour=130.0, ppi_disp=20.0, ppi_hrs=1.0,
    # founder (ASSUMED)
    founder_admin=1.5, founder_per_job=0.10, founder_recruit=0.5, founder_setup={1: 10.0, 2: 2.0},
    # automation component inputs
    noshow_manual=0.12, noshow_auto=0.05,            # SOURCED-by-round-1: business/model automation model (ASSUMED values)
    ret_annual_manual=0.45, ret_annual_auto=0.60,    # ASSUMED, round-1 automation model
    remind_sms_extra=4, remind_sms_cost=0.012,       # extra texts per job; Twilio per-segment incl. carrier (ASSUMED)
    remind_fixed=21.0,                               # ASSUMED: Make Core ~$11/mo + 10DLC campaign fee ~$10/mo (list prices not re-checked)
    remind_reg_once=50.0,                            # ASSUMED one-time 10DLC brand and campaign registration
    remind_setup={2: 6.0},                           # ASSUMED founder hours to build reminder flows
    ai_per_job=0.15, ai_founder_per_job=0.07,        # round-1 automation AI cost; founder hours per job assumed
    ai_setup={3: 4.0},                               # ASSUMED founder hours to set up intake
    # prices
)

PAY_PRICES = None


def travel_h(visits_per_mech):
    if visits_per_mech < 20:
        return 0.50
    if visits_per_mech < 40:
        return 0.35
    return 0.25


def run(remind=False, ai=False, inflow_mult=1.0, months=36, p=P):
    ret = p["ret"]
    if remind:
        churn_ratio = (1 - p["ret_annual_auto"] ** (1 / 12)) / (1 - p["ret_annual_manual"] ** (1 / 12))
        ret = 1 - (1 - p["ret"]) * churn_ratio            # churn scaled by the automation model's ratio
    served_mult = (1 - p["noshow_auto"]) / (1 - p["noshow_manual"]) if remind else 1.0
    fpj = p["ai_founder_per_job"] if ai else p["founder_per_job"]
    rows = []
    active = 0.0
    mech_prev = 0
    for t in range(1, months + 1):
        org = min(p["org0"] * (1 + p["org_g"]) ** (t - 1), p["org_cap"])
        budget = p["flyer_budget"][0] if t <= 2 else (p["flyer_budget"][1] if t <= 12 else p["flyer_budget"][2])
        flyer = min(budget / p["flyer_cpa"], p["flyer_cap"])
        active_prev = active
        ref = p["ref_rate"] * active_prev
        new = (org + flyer + ref) * inflow_mult          # stress multiplies every new-customer inflow
        active = active_prev * ret + new
        oil_v = (p["oil_per_active"] * active + p["first_visit"] * new) * served_mult
        ppi = 0.0 if t < p["ppi_start"] else min(p["ppi0"] * (1 + p["ppi_g"]) ** (t - p["ppi_start"]), p["ppi_cap"])
        ppi = ppi * served_mult
        batt = p["batt_attach"] * oil_v
        visits = oil_v + ppi
        mech = max(p["min_mech"], math.ceil(visits / p["cap_visits"]))
        new_mech = max(0, mech - mech_prev)
        mech_prev = mech
        T = travel_h(visits / mech)

        oil_bill = p["oil_labour"] + p["oil_parts"] + p["oil_disp"]
        oil_pay = max(p["split"] * p["oil_labour"], p["floor"] * (p["oil_hrs"] + T))
        oil_net = oil_bill - oil_pay - p["oil_parts_cost"]
        oil_rate = oil_pay / (p["oil_hrs"] + T)
        batt_bill = p["batt_labour"] + p["batt_part"]
        batt_pay = max(p["split"] * p["batt_labour"], p["floor"] * p["batt_hrs"])
        batt_net = batt_bill - batt_pay - p["batt_part_cost"]
        batt_rate = batt_pay / p["batt_hrs"]
        ppi_bill = p["ppi_labour"] + p["ppi_disp"]
        ppi_pay = max(p["split"] * p["ppi_labour"], p["floor"] * (p["ppi_hrs"] + T))
        ppi_net = ppi_bill - ppi_pay
        ppi_rate = ppi_pay / (p["ppi_hrs"] + T)
        rates = []
        if oil_v > 0: rates.append(oil_rate)
        if batt > 0: rates.append(batt_rate)
        if ppi > 0: rates.append(ppi_rate)
        mech_min = min(rates) if rates else p["floor"]

        billings = oil_v * oil_bill + batt * batt_bill + ppi * ppi_bill
        payouts = oil_v * oil_pay + batt * batt_pay + ppi * ppi_pay
        jobs = oil_v + batt + ppi
        net_rev = oil_v * oil_net + batt * batt_net + ppi * ppi_net

        sms_per_job = p["sms_per_job"] + (p["remind_sms_extra"] * 0 if not remind else 0)
        sms_var = p["sms_cost"] * p["sms_per_job"] * jobs + (p["remind_sms_cost"] * p["remind_sms_extra"] * jobs if remind else 0.0)
        ai_var = p["ai_per_job"] * jobs if ai else 0.0
        variable = (p["card_pct"] * billings + p["card_fix"] * jobs
                    + p["payout_pct"] * payouts + p["payout_fix"] * mech * 52 / 12
                    + p["refund_rate"] * billings
                    + p["dispute_fee"] * p["dispute_rate"] * jobs
                    + sms_var + p["per_job_tools"] * jobs + ai_var
                    + p["referral_credit"] * ref)

        reg = p["remind_reg_once"] if (remind and t == 2) else 0.0
        fixed = (p["insurance"] + p["software"] + p["connect_acct"] * mech
                 + p["onboard_mech"] * new_mech + (p["dba_once"] if t == 1 else 0.0) + budget
                 + (p["remind_fixed"] if (remind and t >= 2) else 0.0) + reg)

        founder = (p["founder_admin"] + fpj * jobs + p["founder_recruit"] * new_mech
                   + p["founder_setup"].get(t, 0.0)
                   + (p["remind_setup"].get(t, 0.0) if remind else 0.0)
                   + (p["ai_setup"].get(t, 0.0) if ai else 0.0))
        rows.append(dict(net_revenue=net_rev, variable_costs=variable, fixed_costs=fixed,
                         founder_hours=founder, mechanic_min_rate=mech_min, jobs=jobs, active=active))
    return rows


def after_founder(rows):
    return [r["net_revenue"] - r["variable_costs"] - r["fixed_costs"] - r["founder_hours"] * FOUNDER_RATE for r in rows]


def payback(cfg):
    base = after_founder(run())
    comp = after_founder(run(**cfg))
    d = [c - b for c, b in zip(comp, base)]
    cum, path = 0.0, []
    for x in d:
        cum += x
        path.append(cum)
    if min(path) >= 0:
        pb = 1
    else:
        # first month from which cumulative stays >= 0
        pb = None
        for t in range(36):
            if all(v >= 0 for v in path[t:]):
                pb = t + 1
                break
    return pb, sum(d[:12]), path


def main():
    base_rows = run()
    base_y1 = sum(after_founder(base_rows)[:12])
    print(f"base (lean, manual reminders) Y1 after founder: {base_y1:,.0f}")
    keep = {}
    for name, cfg in (("REMIND", dict(remind=True)), ("AI", dict(ai=True)),
                      ("REMIND+AI", dict(remind=True, ai=True))):
        pb, y1d, path = payback(cfg)
        print(f"{name:10s} payback month {pb}  Y1 delta after founder {y1d:9,.0f}  cum at m12 {path[11]:9,.0f}")
        if name in ("REMIND", "AI"):
            keep[name.lower()] = (pb is not None and pb <= 12)
    cfg = dict(remind=keep["remind"], ai=keep["ai"])
    print("kept:", cfg)
    rows = run(**cfg)
    out = {k: [round(r[k], 2) for r in rows] for k in
           ("net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs")}
    capital = P["dba_once"] + P["onboard_mech"] * 2 + P["parts_float"] + (P["remind_reg_once"] if cfg["remind"] else 0.0)
    out["capital_used"] = round(capital, 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "result.json"), "w") as f:
        json.dump(out, f, indent=1)
    af = after_founder(rows)
    for y in range(3):
        s = slice(12 * y, 12 * y + 12)
        print(f"Y{y+1}: after founder {sum(af[s]):9,.0f}  founder h {sum(r['founder_hours'] for r in rows[s]):6.1f}  jobs {sum(r['jobs'] for r in rows[s]):6.0f}")
    print("min mech rate:", round(min(out["mechanic_min_rate"]), 2), " peak founder h/wk:",
          round(max(out["founder_hours"]) * 12 / 52, 1), " capital:", out["capital_used"])
    stress_rows = run(inflow_mult=0.6, **cfg)
    s_af = after_founder(stress_rows)
    print(f"STRESS Y1 after founder (new-customer inflows x0.6): {sum(s_af[:12]):.0f}")
    print("stress_Y1:", round(sum(s_af[:12])))


if __name__ == "__main__":
    main()
