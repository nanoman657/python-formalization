"""Lean round-1 model: Houston mobile oil-change and PPI dispatch brokerage, 1099 mechanics, 36 months.

Self-contained. Run:  python3 -u model.py  (writes result.json next to this file).
Every input in P is tagged SOURCED (with where it comes from) or ASSUMED.
Sourced here means inherited from business/model/sharp.py (itself cited to stripe.com/pricing,
Labor Guide hour ranges, Payscale), not re-checked online in this round.
"""
import json, math, os

P = dict(
    # ---- fees ----
    card_pct=0.029, card_fix=0.30,            # SOURCED (inherited sharp.py; stripe.com/pricing, verify live)
    payout_pct=0.0025, payout_fix=0.25,       # SOURCED (inherited sharp.py; Connect payout fee, verify live)
    connect_acct=2.00,                        # SOURCED (inherited sharp.py CONNECT_ACCT), $/active mechanic/month
    sms_cost=0.0079, sms_per_job=4,           # ASSUMED (Twilio US SMS list price approx), 4 texts per job
    dispute_fee=15.0, dispute_rate=0.005,     # ASSUMED dispute rate 0.5% of jobs
    refund_rate=0.01,                         # ASSUMED 1% of billings credited (inherited sharp.py)
    per_job_tools=0.10,                       # ASSUMED booking form + Apps Script + sheets, per job
    referral_credit=10.0,                     # ASSUMED $ paid to referrer on referred customer's first job
    # ---- fixed ----
    insurance=65.0,                           # ASSUMED general liability for the broker, $/month (inherited range 45-122)
    software=21.0,                            # ASSUMED Workspace $7 + Twilio number $1.15 + site $1.6 + domain $1.25 + bookkeeping $10
    dba_once=25.0,                            # ASSUMED Texas assumed-name certificate fee (sole proprietor), verify
    onboard_mech=35.0,                        # ASSUMED background check per new mechanic (pass-through cost)
    flyer_cpa=20.0,                           # ASSUMED $ marketing spend per new customer from door-drops (0.5% response on $0.10 flyers)
    flyer_budget=(40.0, 80.0, 120.0),         # ASSUMED $/mo: months 1-2, 3-12, 13+ (flyers distributed by mechanics on jobs)
    flyer_cap=12.0,                           # ASSUMED max flyer-sourced new customers per month
    # ---- demand ----
    org0=2.0, org_g=0.05, org_cap=15.0,      # ASSUMED organic/word-of-mouth new customers/month
    ref_rate=0.02,                            # ASSUMED share of active customers referring one new customer per month
    ret=0.90,                                 # ASSUMED monthly retention of the active customer base
    oil_per_active=0.25,                      # ASSUMED oil change every ~4 months per active customer
    first_visit=0.5,                          # ASSUMED share of new customers booking in their first month (extra visit)
    batt_attach=0.08,                         # ASSUMED battery swap per oil visit (add-on, no extra travel)
    ppi0=1.0, ppi_g=0.08, ppi_cap=8.0, ppi_start=3,   # ASSUMED PPI jobs/month from marketplace listings
    # ---- mechanics ----
    split=0.75,                               # mechanic share of labour fee (inside the 65-75% brief range)
    floor=46.0,                               # $/h target effective pay (= $45 floor + $1 buffer), broker tops up payout
    cap_visits=60.0,                          # ASSUMED visits per mechanic per month (about 3 per working day)
    min_mech=2,                               # ASSUMED redundancy: at least two active mechanics
    # ---- prices (customer billings) ----
    oil_labour=55.0, oil_parts=35.0, oil_parts_cost=31.0, oil_disp=10.0, oil_hrs=0.40,   # oil hours: SOURCED labor-guide midpoint (inherited)
    batt_labour=50.0, batt_part=165.0, batt_part_cost=150.0, batt_hrs=0.30,              # ASSUMED battery price and hours
    ppi_labour=130.0, ppi_disp=20.0, ppi_hrs=1.0,                                        # ASSUMED PPI price, hours inherited ~1.0
    # ---- founder ----
    founder_admin=1.5,                        # ASSUMED h/month once automated: weekly 10-min payout check, insurance/exceptions; flyers dropped by mechanics on route
    founder_per_job=0.10,                     # ASSUMED h per job, exceptions only (auto-offer dispatch)
    founder_recruit=0.5,                      # ASSUMED h per new mechanic
    founder_setup={1: 10.0, 2: 2.0},          # ASSUMED one-time setup hours (Google Form, Stripe, Twilio, DBA, first two mechanics)
    parts_float=300.0,                        # ASSUMED working float for battery parts reimbursed after payment clears (capital, not cost)
)

FOUNDER_RATE = 24.0


def travel_h(visits_per_mech):
    """Driving hours per visit. Denser routes travel less. ASSUMED (brief: travel is the most sensitive input)."""
    if visits_per_mech < 20:
        return 0.50
    if visits_per_mech < 40:
        return 0.35
    return 0.25


def run(p=P, months=36):
    rows = []
    active = 0.0
    mech_prev = 0
    for t in range(1, months + 1):
        # demand
        org = min(p["org0"] * (1 + p["org_g"]) ** (t - 1), p["org_cap"])
        budget = p["flyer_budget"][0] if t <= 2 else (p["flyer_budget"][1] if t <= 12 else p["flyer_budget"][2])
        flyer = min(budget / p["flyer_cpa"], p["flyer_cap"])
        active_prev = active
        ref = p["ref_rate"] * active_prev
        new = org + flyer + ref
        active = active_prev * p["ret"] + new
        oil_v = p["oil_per_active"] * active + p["first_visit"] * new
        ppi = 0.0 if t < p["ppi_start"] else min(p["ppi0"] * (1 + p["ppi_g"]) ** (t - p["ppi_start"]), p["ppi_cap"])
        batt = p["batt_attach"] * oil_v
        visits = oil_v + ppi
        mech = max(p["min_mech"], math.ceil(visits / p["cap_visits"]))
        new_mech = max(0, mech - mech_prev)
        mech_prev = mech
        T = travel_h(visits / mech)

        # per-job economics (mechanic payout with floor top-up; see notes)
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
        parts = oil_v * p["oil_parts_cost"] + batt * p["batt_part_cost"]
        jobs = oil_v + batt + ppi
        net_rev = oil_v * oil_net + batt * batt_net + ppi * ppi_net

        # variable: fees, reserves, texting, tools, referral credits
        variable = (p["card_pct"] * billings + p["card_fix"] * jobs
                    + p["payout_pct"] * payouts + p["payout_fix"] * mech * 52 / 12
                    + p["refund_rate"] * billings
                    + p["dispute_fee"] * p["dispute_rate"] * jobs
                    + p["sms_cost"] * p["sms_per_job"] * jobs
                    + p["per_job_tools"] * jobs
                    + p["referral_credit"] * ref)

        # fixed: insurance, software, Connect, onboarding, DBA (month 1), marketing budget
        fixed = (p["insurance"] + p["software"] + p["connect_acct"] * mech
                 + p["onboard_mech"] * new_mech + (p["dba_once"] if t == 1 else 0.0) + budget)

        # founder hours
        founder = p["founder_admin"] + p["founder_per_job"] * jobs + p["founder_recruit"] * new_mech \
            + p["founder_setup"].get(t, 0.0)

        rows.append(dict(
            net_revenue=net_rev, variable_costs=variable, fixed_costs=fixed,
            founder_hours=founder, mechanic_min_rate=mech_min, jobs=jobs,
            _billings=billings, _active=active, _new=new, _oil=oil_v, _ppi=ppi, _mech=mech, _T=T,
            _new_mech=new_mech, _batt=batt,
        ))
    return rows


def main():
    rows = run()
    out = {k: [round(r[k], 2) for r in rows] for k in
           ("net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs")}
    out["capital_used"] = round(P["dba_once"] + P["onboard_mech"] * 2 + P["parts_float"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    here = os.path.dirname(os.path.abspath(__file__))
    with open(os.path.join(here, "result.json"), "w") as f:
        json.dump(out, f, indent=1)
    # diagnostics to stdout (not part of result.json)
    for y in range(3):
        s = slice(12 * y, 12 * y + 12)
        n = sum(out["net_revenue"][s]) - sum(out["variable_costs"][s]) - sum(out["fixed_costs"][s])
        print(f"Y{y+1}: profit before founder {n:9.0f}  founder hours {sum(out['founder_hours'][s]):6.1f}  jobs {sum(out['jobs'][s]):6.0f}")
    print("month 1, 6, 12, 24, 36 active customers:", [round(rows[i]['_active'], 1) for i in (0, 5, 11, 23, 35)])
    print("month 1, 12, 36 jobs:", [round(rows[i]['jobs'], 1) for i in (0, 11, 35)])
    print("min mechanic rate:", min(out["mechanic_min_rate"]), " peak founder h/wk:", round(max(out["founder_hours"]) * 12 / 52, 1))


if __name__ == "__main__":
    main()
