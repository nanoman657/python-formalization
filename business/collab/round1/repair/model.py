#!/usr/bin/env python3
"""Repair-emphasis model for the Houston mobile-mechanic dispatch broker (collab round 1, analyst "repair").

Self-contained. Monthly, 36 months. Emits result.json next to this file.
  python3 -u model.py          -> write result.json with CHOSEN parameters
  python3 -u model.py --grid   -> print a small sweep (split, parts markup, diagnostic fee, ads budget)

Economics, per job type (menu item x diagnose-first path), are expected values per booked request.
Mechanic pay = max(split x labour, $45 x paid hours): the platform tops up any job that would fall below the floor,
and the top-up is charged to the broker. Paid hours = on-site hours + travel + parts run (+ comeback visits).
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
FLOOR = 45.0            # $/h mechanic floor (brief)
FOUNDER_RATE = 24.0     # $/h (brief)
HOURS_MAX_MO = 10 * 52 / 12
CAPITAL = 2000.0
MONTHS = 36

# Menu: labour = flat-rate labour charge to the customer (pre-fleet discount); C = supplier parts cost; h = on-site hours.
# Houston listing anchors (third-party, not verified invoices): battery installed $150-250 (sourced, listings);
# brake pads $150+ per axle, $250+ with rotors (sourced, listings). Labour and hours are assumed.
MENU = [
    dict(name="battery", w=0.22, L=70.0, h=0.4, C=110.0),
    dict(name="brake_pads_axle", w=0.12, L=120.0, h=1.0, C=55.0),
    dict(name="brake_pads_rotors_axle", w=0.15, L=160.0, h=1.5, C=130.0),
    dict(name="alternator", w=0.12, L=200.0, h=1.8, C=170.0),
    dict(name="starter", w=0.10, L=190.0, h=1.6, C=150.0),
    dict(name="cooling_thermostat_pump", w=0.12, L=220.0, h=2.2, C=90.0),
    dict(name="ac_service", w=0.17, L=120.0, h=0.9, C=45.0),
]

BASE = dict(
    s=0.70,            # mechanic share of labour (brief: 65-75%)
    M=0.30,            # parts markup over supplier cost (assumed)
    D=79.0,            # diagnostic fee, credited to repair (assumed; sourced Houston visit fees $50-80)
    T=0.50,            # travel + parking hours per visit (assumed)
    parts_run=0.25,    # parts pick-up hours on parts jobs (assumed)
    hd=0.60,           # on-site diagnostic hours (assumed)
    diag_extra=0.30,   # extra on-site hours when diagnosis and fix share one visit (assumed)
    p_donly=0.30, p_same=0.55, p_second=0.15,   # diagnose-first outcomes (assumed; pre-authorised fix cap)
    e=0.08,            # diagnosis error: share of repaired jobs needing a free comeback (assumed)
    wrong_loss=0.15,   # share of a wrong part that cannot be returned (assumed)
    goodwill=0.25,     # labour credited on a comeback (assumed)
    c_known=0.45, c_dx=0.40, p_ref=200.0, eps=0.8,   # conversion and price elasticity (UNSOURCED)
    ns=0.06, ns_fee=40.0, ns_coll=0.8, ns_pay=25.0,  # no-shows (assumed)
    fleet_disc=0.10, fleet_max=10, fleet_req=0.8, fleet_conv=0.9, fleet_start=4,   # small fleets (assumed)
    org_max=40.0, org_tau=8.0, ref_rate=0.10, rep_rate=0.06,   # organic demand ramp (assumed)
    cpl=35.0, paid_conv=0.8, ads=0.0, ads_start=3,    # paid lead cost; agency range $28-45 (third party)
    mech_hours=30.0, onboard=40.0, mech_fixed=3.0,    # paid hours per mechanic-month; onboarding; Connect/payout fixed
    tax=0.0825, card_pct=0.029, card_fix=0.30, payout_pct=0.0025,   # Stripe 2.9%+$0.30; 0.25% payouts; TX 8.25% parts
    dispute_rate=0.011, dispute_fee=15.0, dispute_loss_share=0.5,
    general_gw=0.01, txt=0.5, sw_job=1.0, ai_req=0.25, ai_visit=0.10,
    ins=45.0, software=90.0, llc=300.0,
    founder_req=0.02, founder_visit=0.10, founder_mech=1.0, founder_fleet=1.5,
    founder_fixed=5.0, founder_ads=0.5, founder_setup=20.0,
)

CHOSEN = dict(BASE, s=0.65, M=0.40)   # sweep optimum with the parts markup held at 40% (see notes.md)


def path_econ(it, path, p, fleet=False):
    """Expected per-request economics for one menu item on one path. Returns dict of per-request values."""
    s, M, D, T = p["s"], p["M"], p["D"], p["T"]
    L = it["L"] * ((1 - p["fleet_disc"]) if fleet else 1.0)
    C = it["C"]
    pr = p["parts_run"] if C > 0 else 0.0
    e = p["e"]
    if path == "donly":
        bl, pb, pc = D, 0.0, 0.0
        hrs = p["hd"] + T
        visits, tx = 1, 1
        base = s * bl
        repaired = 0.0
        cb_pay = cb_h = cb_parts = gw = 0.0
    else:
        dx = path in ("same", "second")
        bl = max(L, D) if dx else L            # diagnostic fee is credited inside the labour charge
        pb, pc = C * (1 + M), C
        if path == "known":
            hrs, visits, tx = it["h"] + T + pr, 1, 1
        elif path == "same":
            hrs, visits, tx = it["h"] + p["diag_extra"] + T + pr, 1, 1
        else:  # second visit: diagnose, parts run, fix later
            hrs, visits, tx = (p["hd"] + T) + (it["h"] + T + pr), 2, 2
        base = s * bl
        repaired = 1.0
        cb_h = it["h"] + T
        cb_pay = max(s * 0.5 * bl, FLOOR * cb_h)  # comeback pays half-rate labour, floored
        cb_parts = e * (1 + p["wrong_loss"]) * C
        gw = e * p["goodwill"] * bl
    pay_post = max(base, FLOOR * hrs)              # platform top-up to the $45/h floor
    cb_exp_pay = e * repaired * cb_pay
    cb_exp_h = e * repaired * (cb_h if repaired else 0.0)
    mech_pay = pay_post + cb_exp_pay
    mech_hrs = hrs + cb_exp_h
    visits_exp = visits + e * repaired
    billings = bl + pb * (1 + p["tax"])            # card-charged amount, incl. sales tax on parts
    parts_cost = pc + (cb_parts if repaired else 0.0)
    net_rev = bl + pb - parts_cost - mech_pay      # broker retained revenue (pass-through parts excluded)
    var = (p["card_pct"] * billings + p["card_fix"] * tx                     # card fees
           + p["dispute_rate"] * (p["dispute_fee"] + p["dispute_loss_share"] * billings) * tx   # dispute reserve
           + p["payout_pct"] * mech_pay                                      # payout fee
           + gw + p["general_gw"] * bl                                       # goodwill credits
           + (p["txt"] + p["sw_job"] + p["ai_visit"]) * visits_exp)          # texting, per-job software, AI
    cb_pre = s * 0.5 * bl if repaired else 0.0      # comeback pay before the floor top-up
    pay_pre = base + e * cb_pre                     # mechanic pay before any top-up
    topup = (pay_post - base) + e * (cb_pay - cb_pre) if repaired else (pay_post - base)
    return dict(net_rev=net_rev, var=var, mech_pay=mech_pay, mech_hrs=mech_hrs, pay_pre=pay_pre,
                visits=visits_exp, tx=tx, billings=billings, topup=topup)


def conv_known(it, fleet, p):
    if fleet:
        return p["fleet_conv"]
    quote = it["L"] + it["C"] * (1 + p["M"])
    return p["c_known"] * min(1.0, p["p_ref"] / quote) ** p["eps"]


def conv_dx(p):
    return p["c_dx"] * min(1.0, 79.0 / p["D"]) ** p["eps"]


def build(p):
    """Monthly arrays for the plan under parameters p."""
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                          "mechanic_min_rate", "jobs", "requests", "topup", "min_rate_before_topup",
                          "mech_active", "paid_hours")}
    prev_mech = 0
    completed_prev = 0.0
    fleets_prev = 0
    for t in range(1, MONTHS + 1):
        org = p["org_max"] * (1 - math.exp(-t / p["org_tau"]))
        ref = p["ref_rate"] * completed_prev
        rep = p["rep_rate"] * completed_prev
        paid = p["ads"] / p["cpl"] if (p["ads"] > 0 and t >= p["ads_start"]) else 0.0
        fleets = min(p["fleet_max"], max(0, t - p["fleet_start"] + 1)) if t >= p["fleet_start"] else 0
        new_fleets = max(0, fleets - fleets_prev)
        fleets_prev = fleets
        gen = org + ref + rep + paid                 # non-fleet requests
        fleet_req = p["fleet_req"] * fleets          # fleet requests (known items only)
        dx_req = 0.5 * gen
        kn_req = 0.5 * gen
        ns_rate = p["ns"]
        mech_hours = 0.0
        net = var = 0.0
        jobs = 0.0
        requests = gen + fleet_req
        pool = {}                                    # per job type: [pay after top-up, paid hours, pay before top-up]
        topup = 0.0
        pool_pre = None
        cd = conv_dx(p)
        # diagnose-first requests: diagnosis-only (item-independent), same-visit fix, second-visit fix
        def acc(key, n, r):
            nonlocal net, var, mech_hours, jobs, topup, pool, pool_pre
            net += n * r["net_rev"]; var += n * r["var"]; mech_hours += n * r["mech_hrs"]
            jobs += n; topup += n * r["topup"]
            pl = pool.setdefault(key, [0.0, 0.0, 0.0]); pl[0] += n * r["mech_pay"]; pl[1] += n * r["mech_hrs"]; pl[2] += n * r["pay_pre"]
        n_donly = dx_req * cd * (1 - ns_rate) * p["p_donly"]
        if n_donly > 0:
            acc("diag_only", n_donly, path_econ(MENU[0], "donly", p))
        for it in MENU:
            for path in ("same", "second"):
                n = dx_req * cd * (1 - ns_rate) * it["w"] * p["p_" + path]
                if n > 0:
                    acc(it["name"], n, path_econ(it, path, p))
        # known-item requests (organic + paid), then fleet requests
        for it in MENU:
            for fleet, req in ((False, kn_req * it["w"]), (True, fleet_req * it["w"])):
                if req <= 0:
                    continue
                n = req * conv_known(it, fleet, p) * (1 - ns_rate)
                acc(it["name"] + ("_fleet" if fleet else ""), n, path_econ(it, "known", p, fleet=fleet))
        # no-shows: fee collected, mechanic paid travel at the floor
        bookings = jobs / (1 - ns_rate) if jobs else 0.0
        nsn = bookings * ns_rate
        net += nsn * (p["ns_coll"] * p["ns_fee"] - p["ns_pay"])
        mech_hours += nsn * 0.5
        pl = pool.setdefault("no_show", [0.0, 0.0, 0.0]); pl[0] += nsn * p["ns_pay"]; pl[1] += nsn * 0.5; pl[2] += nsn * p["ns_pay"]
        # overheads
        var += p["ads"] if t >= p["ads_start"] else 0.0
        var += p["ai_req"] * requests
        mech_need = math.ceil(mech_hours / p["mech_hours"]) if mech_hours > 0 else 0
        mech_active = max(2, prev_mech, mech_need)
        new_mech = mech_active - prev_mech
        prev_mech = mech_active
        fixed = (p["ins"] + p["software"] + (p["llc"] if t == 1 else 0.0)
                 + p["onboard"] * new_mech + p["mech_fixed"] * mech_active)
        founder = (p["founder_req"] * requests + p["founder_visit"] * jobs + p["founder_mech"] * new_mech
                   + p["founder_fleet"] * new_fleets + p["founder_fixed"]
                   + (p["founder_ads"] if p["ads"] > 0 and t >= p["ads_start"] else 0.0)
                   + (p["founder_setup"] if t == 1 else 0.0))
        rates = [v[0] / v[1] for v in pool.values() if v[1] > 0]
        rates_pre = [v[2] / v[1] for v in pool.values() if v[1] > 0]
        out["net_revenue"].append(round(net, 2))
        out["variable_costs"].append(round(var, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder, 3))
        out["mechanic_min_rate"].append(round(min(rates), 2))
        out["jobs"].append(round(jobs, 3))
        out["requests"].append(round(requests, 3))
        out["topup"].append(round(topup, 2))
        out["min_rate_before_topup"].append(round(min(rates_pre), 2))
        out["mech_active"].append(mech_active)
        out["paid_hours"].append(round(mech_hours, 2))
        completed_prev = jobs
    return out


def y1_after_founder(d):
    profit = [a - b - c for a, b, c in zip(d["net_revenue"], d["variable_costs"], d["fixed_costs"])]
    labour = [h * FOUNDER_RATE for h in d["founder_hours"]]
    cash = CAPITAL; trough = cash
    for pr in profit:
        cash += pr; trough = min(trough, cash)
    ok = trough >= 0 and max(d["founder_hours"]) <= HOURS_MAX_MO and min(d["mechanic_min_rate"]) >= FLOOR - 1e-6
    return round(sum(profit[:12]) - sum(labour[:12])), ok, round(trough), profit


def sweep():
    rows = []
    for s in (0.65, 0.70, 0.75):
        for M in (0.30, 0.40, 0.50):
            for D in (59.0, 79.0, 99.0):
                for ads in (0.0, 100.0, 200.0):
                    p = dict(BASE, s=s, M=M, D=D, ads=ads)
                    d = build(p)
                    y1, ok, tr, _ = y1_after_founder(d)
                    rows.append((y1, ok, tr, s, M, D, ads))
    rows.sort(reverse=True)
    return rows


def write(p, path):
    d = build(p)
    y1, ok, tr, profit = y1_after_founder(d)
    res = {k: d[k] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                             "mechanic_min_rate", "jobs")}
    res.update(capital_used=CAPITAL, w2_staff=0, vans=0)
    res["_extra_monthly"] = {k: d[k] for k in ("requests", "topup", "min_rate_before_topup", "mech_active", "paid_hours")}
    with open(path, "w") as f:
        json.dump(res, f, indent=1)
    return y1, ok, tr


if __name__ == "__main__":
    if "--grid" in sys.argv:
        for row in sweep()[:12]:
            print(row)
        print("...")
        for row in sweep()[-3:]:
            print(row)
    else:
        y1, ok, tr = write(CHOSEN, os.path.join(HERE, "result.json"))
        print(json.dumps(dict(y1_after_founder=y1, valid_checks=ok, trough=tr, params={k: CHOSEN[k] for k in ("s", "M", "D", "ads")})))
