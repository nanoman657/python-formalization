#!/usr/bin/env python3
"""repair_fleet (collab round 2): round-1 repair core plus a small book of fleet-contract accounts.

Run:
  python3 -u model.py            -> writes result.json next to this file, prints Y1 and STRESS
  python3 -u model.py --sweep    -> prints Y1 by fleet sales-hour cap (nothing written)

Demand source 1 (core): round-1 repair engine, copied unchanged for the diagnose-first menu, flat-rate
  pricing, mechanic floor top-up, comebacks and no-shows (round1/repair/model.py, split 0.65, markup 0.40).
  Its ad-hoc "small fleets" block (fleet_max=10, 10% discount) is removed and replaced by source 2, so the
  same fleets are not counted twice.
Demand source 2 (small): fleet PM contracts, unit economics copied from round1/fleet/model.py (6 vans per
  account, batched visits, $35 account fee, split 0.70, churn 15%/yr, sales hours per account).
  Founder sales time for fleets is capped (FLEET_SALES_CAP_H), so repair stays the core revenue.

Shared overheads are counted once (max of the two insurance and software lines, one LLC, one set of
  one-off setup costs). Founder hours from both sources must stay within 43.0 h per month.
STRESS: every new-customer, new-account and new-member inflow (organic and referral repair customers,
  fleet sign-ups, fleet referrals) is multiplied by INFL. Repeat repair requests from past customers are not
  new inflows and are left unchanged.

Labels: sourced items are cited in notes.md; everything else is assumed.
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
FLOOR = 45.0                 # $/h mechanic floor (brief)
FOUNDER_RATE = 24.0          # $/h (brief, evaluate.py)
HOURS_MAX_MO = 10 * 52 / 12  # 43.33 h/month (brief)
FOUNDER_CAP_H = 43.0         # slack under the brief limit
CAPITAL = 2000.0
MONTHS = 36
STRESS_INFL = 0.6
FLEET_SALES_CAP_H = 6.5     # monthly founder hours on fleet sales; chosen so fleet net revenue stays below repair (see notes.md)

# ---------------- repair core (round1/repair, s=0.65, M=0.40) ----------------
# Labour and hours are assumed; Houston listing anchors (battery $150-250 installed, pads $150+ per axle,
# $250+ with rotors) are third-party listings, cited in notes.md.
MENU = [
    dict(name="battery", w=0.22, L=70.0, h=0.4, C=110.0),
    dict(name="brake_pads_axle", w=0.12, L=120.0, h=1.0, C=55.0),
    dict(name="brake_pads_rotors_axle", w=0.15, L=160.0, h=1.5, C=130.0),
    dict(name="alternator", w=0.12, L=200.0, h=1.8, C=170.0),
    dict(name="starter", w=0.10, L=190.0, h=1.6, C=150.0),
    dict(name="cooling_thermostat_pump", w=0.12, L=220.0, h=2.2, C=90.0),
    dict(name="ac_service", w=0.17, L=120.0, h=0.9, C=45.0),
]

R = dict(
    s=0.65, M=0.40, D=79.0, T=0.50, parts_run=0.25, hd=0.60, diag_extra=0.30,
    p_donly=0.30, p_same=0.55, p_second=0.15,      # diagnose-first outcomes (assumed)
    e=0.08, wrong_loss=0.15, goodwill=0.25,        # comeback and wrong-part assumptions (assumed)
    c_known=0.45, c_dx=0.40, p_ref=200.0, eps=0.8, # conversion and elasticity (UNSOURCED)
    ns=0.06, ns_fee=40.0, ns_coll=0.8, ns_pay=25.0,  # no-shows (assumed)
    org_max=40.0, org_tau=8.0, ref_rate=0.10, rep_rate=0.06,   # organic ramp, referrals, repeats (assumed)
    mech_hours=30.0,                                # paid hours per mechanic-month (round1 repair figure)
    onboard=40.0, mech_fixed=3.0, bg_check=35.0,    # per new mechanic; per active mechanic (assumed)
    tax=0.0825, card_pct=0.029, card_fix=0.30, payout_pct=0.0025,   # Stripe 2.9%+$0.30 (third-party, via business/model/v2); TX 8.25%
    dispute_rate=0.011, dispute_fee=15.0, dispute_loss_share=0.5,
    general_gw=0.01, txt=0.5, sw_job=1.0, ai_req=0.25, ai_visit=0.10,
    founder_req=0.02, founder_visit=0.10, founder_mech=1.0, founder_admin=5.0,
    founder_setup_repair=20.0,
)

# ---------------- fleet contracts (round1/fleet, unit economics and sales engine) ----------------
F = dict(
    vans=6, pm_per_van_yr=4, rep_per_van_yr=0.5, rep_drive_per_job=0.25,
    drive_per_visit=0.5, handle_per_van=0.1,
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0,
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0, rep_parts=180.0,
    acct_fee=35.0, split=0.70, fill=0.85,
    ach_pct=0.008, ach_cap=5.0, refund_pct=0.01, texts_per_job=3, text_cost=0.05,
    ai_pm=0.05, ai_rep=0.10, churn_yr=0.15, ref_per_acct_yr=0.25,
    ongoing_h_acct=0.15, onboard_h_acct=1.0, onboard_h_ref=0.75, ops_h_mech=0.5,
    eps_manual=0.08, eps_auto=0.12, auto_start=3, market=150.0,
    email_tool=49.0, accounting=30.0, sms_number=10.0, ai_base=20.0,
    booking_site=150.0, branding=150.0, domain_listing=20.0, llc=300.0,
    setup_h={1: 16.0, 2: 8.0},
)

# Shared lines: one insurance line (max of 45 repair, 95 fleet), one software line (max of 90, 99).
INSURANCE = 95.0   # fleet round-1 assumption (general liability, mobile auto-service); repair used 45
SOFTWARE = 99.0    # fleet round-1 scheduling + invoicing; repair used 90


def repair_path(it, path, p):
    """Expected per-request economics, one menu item on one path (copied from round1/repair path_econ, fleet off)."""
    s, M, D, T = p["s"], p["M"], p["D"], p["T"]
    L, C = it["L"], it["C"]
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
        bl = max(L, D) if dx else L            # diagnostic fee credited inside the labour charge
        pb, pc = C * (1 + M), C
        if path == "known":
            hrs, visits, tx = it["h"] + T + pr, 1, 1
        elif path == "same":
            hrs, visits, tx = it["h"] + p["diag_extra"] + T + pr, 1, 1
        else:
            hrs, visits, tx = (p["hd"] + T) + (it["h"] + T + pr), 2, 2
        base = s * bl
        repaired = 1.0
        cb_h = it["h"] + T
        cb_pay = max(s * 0.5 * bl, FLOOR * cb_h)
        cb_parts = e * (1 + p["wrong_loss"]) * C
        gw = e * p["goodwill"] * bl
    pay_post = max(base, FLOOR * hrs)
    cb_exp_pay = e * repaired * cb_pay
    cb_exp_h = e * repaired * (cb_h if repaired else 0.0)
    mech_pay = pay_post + cb_exp_pay
    mech_hrs = hrs + cb_exp_h
    visits_exp = visits + e * repaired
    billings = bl + pb * (1 + p["tax"])
    parts_cost = pc + (cb_parts if repaired else 0.0)
    net_rev = bl + pb - parts_cost - mech_pay
    var = (p["card_pct"] * billings + p["card_fix"] * tx
           + p["dispute_rate"] * (p["dispute_fee"] + p["dispute_loss_share"] * billings) * tx
           + p["payout_pct"] * mech_pay
           + gw + p["general_gw"] * bl
           + (p["txt"] + p["sw_job"] + p["ai_visit"]) * visits_exp)
    cb_pre = s * 0.5 * bl if repaired else 0.0
    pay_pre = base + e * cb_pre
    return dict(net_rev=net_rev, var=var, mech_pay=mech_pay, mech_hrs=mech_hrs, pay_pre=pay_pre, jobs=visits_exp)


def conv_known(it, p):
    quote = it["L"] + it["C"] * (1 + p["M"])
    return p["c_known"] * min(1.0, p["p_ref"] / quote) ** p["eps"]


def conv_dx(p):
    return p["c_dx"] * min(1.0, 79.0 / p["D"]) ** p["eps"]


def fleet_unit(f):
    """Per account-month economics at steady state (copied from round1/fleet unit())."""
    pm_jobs = f["vans"] * f["pm_per_van_yr"] / 12
    rep_jobs = f["vans"] * f["rep_per_van_yr"] / 12
    visits = f["pm_per_van_yr"] / 12
    pm_bill = f["pm_labour"] + f["pm_fee"] + f["pm_parts"]
    rep_bill = f["rep_labour"] + f["rep_fee"] + f["rep_parts"]
    billing = pm_jobs * pm_bill + rep_jobs * rep_bill + f["acct_fee"]
    parts = pm_jobs * f["pm_parts"] + rep_jobs * f["rep_parts"]
    payout = f["split"] * (pm_jobs * f["pm_labour"] + rep_jobs * f["rep_labour"])
    net_rev = billing - payout - parts
    hours = (pm_jobs * (f["pm_labour_h"] + f["handle_per_van"]) + rep_jobs * (f["rep_labour_h"] + f["handle_per_van"])
             + visits * f["drive_per_visit"] + rep_jobs * f["rep_drive_per_job"])
    var = (min(f["ach_pct"] * billing, f["ach_cap"]) + f["refund_pct"] * billing
           + (pm_jobs + rep_jobs) * f["texts_per_job"] * f["text_cost"]
           + pm_jobs * f["ai_pm"] + rep_jobs * f["ai_rep"])
    # booked-time mechanic rate (round1 fleet stricter definition): payout / (labour+travel) x fill
    pm_h = f["pm_labour_h"] + f["handle_per_van"] + f["drive_per_visit"] / f["vans"]
    rep_h = f["rep_labour_h"] + f["handle_per_van"] + f["rep_drive_per_job"]
    min_rate_booked = min(f["split"] * f["pm_labour"] / pm_h, f["split"] * f["rep_labour"] / rep_h) * f["fill"]
    return dict(net_rev=net_rev, hours=hours, var=var, jobs=pm_jobs + rep_jobs, min_rate=min_rate_booked)


def free_visit(f):
    """One free PM visit per referral (round1 fleet gave a member credit). Cost = mechanic pay + parts,
    with the $45/h floor on its own 1.1 h (no batching on a single van)."""
    h = f["pm_labour_h"] + f["handle_per_van"] + f["drive_per_visit"]
    pay = max(f["split"] * f["pm_labour"], FLOOR * h)
    return dict(hours=h, pay=pay, cost=pay + f["pm_parts"], rate=pay / h)


def build(p=R, f=F, infl=1.0, sales_cap=None):
    fu = fleet_unit(f)
    fv = free_visit(f)
    mchurn = 1 - (1 - f["churn_yr"]) ** (1 / 12)
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                           "mechanic_min_rate", "jobs")}
    extra = {k: [] for k in ("repair_jobs", "fleet_accounts", "fleet_signed", "fleet_referred",
                             "founder_repair", "founder_fleet_sales", "mech_active", "founder_fixed")}
    prev_mech = 0
    completed_prev = 0.0
    A_prev = 0.0
    cum_out = 0.0
    fleet_started = False
    for t in range(1, MONTHS + 1):
        # ---- repair demand ----
        org = p["org_max"] * (1 - math.exp(-t / p["org_tau"])) * infl
        ref = p["ref_rate"] * completed_prev * infl
        rep = p["rep_rate"] * completed_prev
        gen = org + ref + rep
        requests = gen
        dx_req = 0.5 * gen
        kn_req = 0.5 * gen
        ns = p["ns"]
        net = var = hrs = jobs = 0.0
        pools = {}

        def add(key, n, r):
            nonlocal net, var, hrs, jobs
            net += n * r["net_rev"]; var += n * r["var"]; hrs += n * r["mech_hrs"]; jobs += n
            pl = pools.setdefault(key, [0.0, 0.0, 0.0])
            pl[0] += n * r["mech_pay"]; pl[1] += n * r["mech_hrs"]; pl[2] += n * r["pay_pre"]

        cd = conv_dx(p)
        n_donly = dx_req * cd * (1 - ns) * p["p_donly"]
        if n_donly > 0:
            add("diag_only", n_donly, repair_path(MENU[0], "donly", p))
        for it in MENU:
            for path in ("same", "second"):
                n = dx_req * cd * (1 - ns) * it["w"] * p["p_" + path]
                if n > 0:
                    add(it["name"], n, repair_path(it, path, p))
        for it in MENU:
            n = kn_req * it["w"] * conv_known(it, p) * (1 - ns)
            if n > 0:
                add(it["name"] + "_known", n, repair_path(it, "known", p))
        bookings = jobs / (1 - ns) if jobs else 0.0
        nsn = bookings * ns
        net += nsn * (p["ns_coll"] * p["ns_fee"] - p["ns_pay"])
        hrs += nsn * 0.5
        pl = pools.setdefault("no_show", [0.0, 0.0, 0.0])
        pl[0] += nsn * p["ns_pay"]; pl[1] += nsn * 0.5; pl[2] += nsn * p["ns_pay"]
        var += p["ai_req"] * requests
        repair_jobs = jobs

        # ---- fleet accounts (demand source 2) ----
        A_surv = A_prev * (1 - mchurn)
        ref_f = A_prev * f["ref_per_acct_yr"] / 12 * infl          # new accounts from referrals
        A_start = A_surv + ref_f
        fleet_hours = A_start * fu["hours"]
        free_hours = ref_f * fv["hours"]                              # one free visit per referral
        fleet_pool_hours = fleet_hours + free_hours
        fleet_net = A_start * fu["net_rev"] - ref_f * fv["cost"]
        fleet_var = A_start * fu["var"]
        fleet_jobs = A_start * fu["jobs"] + ref_f
        net += fleet_net
        var += fleet_var
        hrs += fleet_pool_hours
        jobs += fleet_jobs
        if A_start > 0:
            pools["fleet_booked_min"] = [0.0, 1.0, 0.0]
            pools["fleet_booked_min"][0] = fu["min_rate"]              # rate carried directly (see rates below)
        if ref_f > 0:
            pools["referral_visit"] = [fv["pay"] * ref_f, fv["hours"] * ref_f, f["split"] * f["pm_labour"] * ref_f]

        # ---- mechanics: integer heads from total paid hours ----
        total_hours = hrs
        mech_need = math.ceil(total_hours / p["mech_hours"]) if total_hours > 0 else 0
        mech_active = max(2, prev_mech, mech_need)
        new_mech = mech_active - prev_mech
        prev_mech = mech_active

        # ---- founder time ----
        # one shared booking/scheduler setup: the larger of the two round-1 setup figures in each month
        setup = max(p["founder_setup_repair"] if t == 1 else 0.0, f["setup_h"].get(t, 0.0))
        fixed_h = (p["founder_admin"] + setup + p["founder_req"] * requests + p["founder_visit"] * repair_jobs
                   + p["founder_mech"] * new_mech + f["ops_h_mech"] * mech_active
                   + f["ongoing_h_acct"] * A_start + f["onboard_h_ref"] * ref_f)
        avail = max(0.0, FOUNDER_CAP_H - fixed_h)
        eps = f["eps_manual"] if t < f["auto_start"] else f["eps_auto"]
        eps *= max(0.0, 1 - cum_out / f["market"]) * infl            # new-account inflow scaled in stress
        sales_h = avail / (1 + f["onboard_h_acct"] * eps) if eps > 0 else 0.0
        if sales_cap is not None:
            sales_h = min(sales_h, sales_cap)
        outbound = sales_h * eps
        cum_out += outbound
        founder_h = fixed_h + sales_h + f["onboard_h_acct"] * outbound
        # ---- fixed costs: shared lines always, fleet-only lines only once fleet sales or accounts exist ----
        fleet_on = (sales_h > 0 or A_start > 0)
        first_fleet = fleet_on and not fleet_started
        fleet_started = fleet_started or fleet_on
        fixed = (INSURANCE + SOFTWARE + f["accounting"] + f["sms_number"] + f["ai_base"]
                 + (p["onboard"] + p["bg_check"]) * new_mech + p["mech_fixed"] * mech_active
                 + ((f["llc"] + f["booking_site"] + f["domain_listing"]) if t == 1 else 0.0)
                 + (f["email_tool"] if fleet_on else 0.0)
                 + (f["branding"] if first_fleet else 0.0))
        # ---- rates: lowest effective $/h of any pool that ran this month ----
        rates = []
        for k, v in pools.items():
            if k == "fleet_booked_min":
                rates.append(fu["min_rate"])
            elif v[1] > 0:
                rates.append(v[0] / v[1])
        # repair pools are topped up to the floor, so their rate is >= 45 by construction
        out["net_revenue"].append(round(net, 2))
        out["variable_costs"].append(round(var, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(min(rates), 2) if rates else FLOOR)
        out["jobs"].append(round(jobs, 3))
        extra["repair_jobs"].append(round(repair_jobs, 2))
        extra["fleet_accounts"].append(round(A_start, 2))
        extra["fleet_signed"].append(round(outbound, 3))
        extra["fleet_referred"].append(round(ref_f, 3))
        extra["founder_repair"].append(round(fixed_h, 2))
        extra["founder_fleet_sales"].append(round(sales_h + f["onboard_h_acct"] * outbound, 2))
        extra["mech_active"].append(mech_active)
        extra["founder_fixed"].append(round(fixed_h, 2))
        A_prev = A_start + outbound
        completed_prev = repair_jobs
    out["capital_used"] = round(f["llc"] + f["booking_site"] + f["branding"] + f["domain_listing"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, extra


def summary(out):
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    labour = [h * FOUNDER_RATE for h in out["founder_hours"]]
    y = lambda arr, k: sum(arr[12 * (k - 1):12 * k])
    cash = CAPITAL; trough = cash
    for pr in profit:
        cash += pr; trough = min(trough, cash)
    res = dict(
        Y1_before=round(y(profit, 1)), Y1_after=round(y(profit, 1) - y(labour, 1)),
        Y2_after=round(y(profit, 2) - y(labour, 2)), Y3_after=round(y(profit, 3) - y(labour, 3)),
        trough=round(trough), peak_founder_h_wk=round(max(out["founder_hours"]) * 12 / 52, 2),
        min_rate=min(out["mechanic_min_rate"]),
    )
    res["valid"] = (trough >= 0 and max(out["founder_hours"]) <= HOURS_MAX_MO + 1e-9
                    and res["min_rate"] >= FLOOR - 1e-6)
    return res, profit


def sweep():
    rows = []
    for cap in (0.0, 4.0, 8.0, 13.0, 20.0, None):
        out, ex = build(sales_cap=cap)
        s, _ = summary(out)
        st_out, _ = build(infl=STRESS_INFL, sales_cap=cap)
        st, _ = summary(st_out)
        rows.append((cap, s["Y1_after"], s["valid"], round(ex["fleet_accounts"][11], 1),
                     round(sum(ex["fleet_signed"][:12]), 1), st["Y1_after"]))
    return rows


if __name__ == "__main__":
    if "--sweep" in sys.argv:
        print("cap_h_per_month, Y1_after, valid, accounts_m12, signed_Y1, stress_Y1")
        for r in sweep():
            print(r)
        sys.exit(0)
    cap = FLEET_SALES_CAP_H
    out, ex = build(sales_cap=cap)
    s, profit = summary(out)
    st_out, _ = build(infl=STRESS_INFL, sales_cap=cap)
    st, _ = summary(st_out)
    with open(os.path.join(HERE, "result.json"), "w") as fh:
        json.dump(out, fh, indent=1)
    print(json.dumps(dict(summary=s, stress_Y1=st["Y1_after"], stress_valid=st["valid"], cap=cap,
                          fleet_accounts_m12=ex["fleet_accounts"][11], fleet_signed_Y1=round(sum(ex["fleet_signed"][:12]), 2),
                          repair_jobs_Y1=round(sum(ex["repair_jobs"][:12]), 1))))
