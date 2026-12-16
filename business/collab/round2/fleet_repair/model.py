#!/usr/bin/env python3
"""fleet_repair (collab round 2): fleet preventive-maintenance accounts are the core. The round-1 repair menu
(flat-rate items, diagnose-first on retail requests) runs on the same 1099 mechanic pool.

Monthly, 36 months. Self-contained; reads nothing outside this folder.
  python3 -u model.py          -> base case, writes result.json next to this file, prints summary
  python3 -u model.py --sens   -> conversion sensitivity, fleet-only, stress runs (writes nothing)

Labels: [S] sourced (see notes.md), [A] assumed, [R1] carried from a round-1 model (not re-verified).
Mechanic floor is enforced on BOOKED time: pay >= $45 per booked hour = $45/fill per worked hour, with the
shortfall topped up and charged to the broker. This is stricter than the brief's payout/(labour+travel).
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
MONTHS = 36
FOUNDER_RATE = 24.0                 # $/h, evaluate.py
CAP_H = 43.0                        # [S] 10 h/week = 43.33 h/month (evaluate.py); 43.0 keeps slack
FLOOR = 45.0                        # [S] brief
FILL = 0.85                         # [A] share of booked mechanic time that is real work (fleet round 1)
FW = FLOOR / FILL                   # $ per worked hour that gives $45 per booked hour

P = dict(
    # --- mechanic economics ---
    split=0.70,                     # [S] brief: mechanic share 65-75% of labour; 0.70 is the middle-high point
    mech_cap_h=60.0,                # [A] booked hours per 1099 mechanic per month (~15 h/week)
    # --- travel and handling (hours) ---
    T=0.50,                         # [R1] retail visit travel + parking (repair round 1)
    handle=0.10,                    # [R1] walk-round and paperwork per job (fleet round 1)
    parts_run=0.25,                 # [R1] parts pick-up hours when a repair needs parts (repair round 1)
    visit_drive=0.50,               # [R1] drive + setup per batched yard visit (fleet round 1)
    # --- fleet core ---
    vans=6,                         # [A] vans per account (round 1 used 6; range 3-15)
    pm_per_van_yr=4,                # [A] quarterly PM per van
    rep_per_van_yr=0.5,             # [A] repair tickets per van per year (round 1)
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0,   # [R1] oil labour $65 (v2); fee and parts [A]
    fleet_disc=0.10,                # [A] fleet discount on menu labour
    fleet_mk=0.30,                  # [A] parts markup on fleet jobs
    acct_fee=35.0,                  # [A] platform + scheduling fee per account per month
    fleet_ref_yr=0.25,              # [A] referrals per account per year; each referrer gets one free PM van visit
    churn_yr=0.15,                  # [A]
    # --- sales engine (UNSOURCED conversion) ---
    eps_manual=0.08,                # [A] accounts signed per founder sales hour, months 1-2 (round 1)
    eps_auto=0.12,                  # [A] from month 3, AI-drafted outreach and follow-ups (round 1)
    auto_start=3,
    market=150.0,                   # [A] reachable outbound accounts; saturation 1 - cum/market
    onboard_acct_h=1.0,             # [A] founder hours per outbound account signed
    onboard_ref_h=0.75,             # [A] per referred account
    ongoing_acct_h=0.15,            # [A] founder hours per account per month (exceptions only)
    # --- retail repair menu, diagnose-first (round-1 repair model) ---
    M=0.40,                         # [A] retail parts markup
    D=79.0,                         # [A] diagnostic fee, credited inside repair labour; Houston visit fees $50-80 [S, round-1 repair notes]
    hd=0.60, diag_extra=0.30,       # [A] on-site diagnosis hours; extra hours when fix shares the visit
    p_donly=0.30, p_same=0.55, p_second=0.15,   # [A] diagnose-first outcomes
    e=0.08, wrong_loss=0.15, goodwill=0.25,     # [A] diagnosis error, unrecoverable wrong part, goodwill credit
    c_known=0.45, c_dx=0.40, p_ref=200.0, eps=0.8,   # [A] UNSOURCED conversion and price elasticity
    dx_share=0.5,                   # [A] share of retail requests that take diagnose-first
    ns=0.06, ns_fee=40.0, ns_coll=0.8,  # [A] no-shows
    org_max=40.0, org_tau=8.0,      # [A] UNSOURCED organic retail ceiling and ramp (round 1 repair: 40/month)
    ref_rate=0.10, rep_rate=0.06,   # [A] retail referrals and repeats per completed retail job
    # --- payments and pass-through (round-1 repair model, business/model/v2) ---
    tax=0.0825,                     # [R1] TX 8.25% on parts (pass-through, not revenue)
    card_pct=0.029, card_fix=0.30,  # [R1] card fees, Stripe-style (stripe.com not checked)
    ach_pct=0.008, ach_cap=5.0,     # [A] ACH for fleet accounts, not re-verified
    payout_pct=0.0025,              # [A] mechanic payout fee
    refund_pct=0.01,                # [A] fleet refund reserve on billing
    dispute_rate=0.011, dispute_fee=15.0, dispute_loss=0.5,   # [R1] card disputes
    general_gw=0.01,                # [A] general credits, share of labour revenue
    # --- variable per-job costs ---
    txt_fleet=0.15, txt_retail=0.50,   # texts: 3 x $0.05 per fleet job; 0.5 per retail visit (round 1)
    sw_fleet=0.50, sw_retail=1.00,     # per-job software
    ai_pm=0.05, ai_rep=0.10, ai_visit=0.10, ai_req=0.25,   # AI usage
    # --- founder hours outside sales ---
    base_admin_h=5.0, setup_h={1: 16.0, 2: 8.0},
    ops_h_mech=0.5, onboard_h_mech=1.0,
    founder_req=0.02, founder_visit=0.10, founder_ticket=0.10,
    # --- fixed monthly costs ---
    ins=95.0, software=99.0, accounting=30.0, sms=10.0, ai_base=20.0, email_tool=49.0,
    bg_check=35.0, onboard_fee=40.0, mech_fixed=3.0,     # per mechanic hire; per head per month (Connect)
    llc=300.0, booking_site=150.0, branding=150.0, domain=20.0,   # [S] TX SOS $300 (round 1); rest [A]
)


def rate(pay, worked):
    """Effective $ per booked hour."""
    return pay * FILL / worked if worked > 0 else None


def pm_job(p):
    """One fleet preventive-maintenance van visit (batched: drive shared by the account's vans)."""
    s = p["split"]
    worked = p["pm_labour_h"] + p["handle"] + p["visit_drive"] / p["vans"]
    bl = p["pm_labour"]
    pb = p["pm_parts"] * (1 + p["fleet_mk"])
    pc = p["pm_parts"]
    pay = max(s * bl, FW * worked)
    billing = bl + p["pm_fee"] + pb * (1 + p["tax"])
    net = bl + p["pm_fee"] + pb - pc - pay
    var = (p["refund_pct"] * billing + p["payout_pct"] * pay + p["general_gw"] * bl
           + p["txt_fleet"] + p["sw_fleet"] + p["ai_pm"])
    return dict(net=net, var=var, billing=billing, pay=pay, worked=worked, topup=pay - s * bl)


def fleet_ticket(it, p):
    """One fleet repair ticket from the menu (quoted at a batched inspection, approved, fixed on a later visit)."""
    s, e, C, h = p["split"], p["e"], it["C"], it["h"]
    bl = it["L"] * (1 - p["fleet_disc"])
    pb = C * (1 + p["fleet_mk"])
    pr = p["parts_run"] if C > 0 else 0.0
    worked = h + p["handle"] + pr
    cb_h = h + p["handle"]
    pay = max(s * bl, FW * worked)
    cb_pay = max(s * 0.5 * bl, FW * cb_h)               # comeback at half-rate labour, floored
    mech_pay = pay + e * cb_pay
    worked_tot = worked + e * cb_h
    parts_cost = C + e * (1 + p["wrong_loss"]) * C
    billing = bl + pb * (1 + p["tax"])
    net = bl + pb - parts_cost - mech_pay
    var = (p["refund_pct"] * billing + p["payout_pct"] * mech_pay
           + (p["general_gw"] + e * p["goodwill"]) * bl
           + p["txt_fleet"] + p["sw_fleet"] + p["ai_rep"])
    return dict(net=net, var=var, billing=billing, pay=mech_pay, worked=worked_tot, topup=pay - s * bl)


def retail_path(it, kind, p):
    """One retail request on a diagnose-first or known-price path. Expected values per booked request."""
    s, e, C, h = p["split"], p["e"], it["C"], it["h"]
    pr = p["parts_run"] if C > 0 else 0.0
    if kind == "donly":
        bl, pb, pc, rep = p["D"], 0.0, 0.0, 0.0
        worked, cb_h, tx, visits = p["hd"] + p["T"], 0.0, 1, 1
    else:
        pb, pc, rep = C * (1 + p["M"]), C, 1.0
        if kind == "known":
            bl = it["L"]; worked = h + p["T"] + pr; cb_h = h + p["T"]; tx, visits = 1, 1
        elif kind == "same":
            bl = max(it["L"], p["D"]); worked = h + p["diag_extra"] + p["T"] + pr; cb_h = h + p["T"]; tx, visits = 1, 1
        else:  # second visit
            bl = max(it["L"], p["D"]); worked = (p["hd"] + p["T"]) + (h + p["T"] + pr); cb_h = h + p["T"]; tx, visits = 2, 2
    pay = max(s * bl, FW * worked)
    cb_pay = max(s * 0.5 * bl, FW * cb_h)
    er = e * rep
    mech_pay = pay + er * cb_pay
    worked_tot = worked + er * cb_h
    parts_cost = pc + er * (1 + p["wrong_loss"]) * pc
    billing = bl + pb * (1 + p["tax"])
    net = bl + pb - parts_cost - mech_pay
    var = (p["card_pct"] * billing + p["card_fix"] * tx
           + p["dispute_rate"] * (p["dispute_fee"] + p["dispute_loss"] * billing) * tx
           + p["payout_pct"] * mech_pay + (p["general_gw"] + er * p["goodwill"]) * bl
           + (p["txt_retail"] + p["sw_retail"] + p["ai_visit"]) * visits)
    return dict(net=net, var=var, billing=billing, pay=mech_pay, worked=worked_tot, topup=pay - s * bl)


def retail_conv_known(it, p):
    quote = it["L"] + it["C"] * (1 + p["M"])
    return p["c_known"] * min(1.0, p["p_ref"] / quote) ** p["eps"]


def run(p=P, mult=1.0, hold=None):
    """Monthly simulation. mult scales every new-customer, new-account and new-member inflow.
    hold = dict(sales_h=[...], founder_h=[...]) from a base run: founder hours are then held at the base plan
    (stress test: same founder effort, fewer inflows)."""
    MENU = [
        dict(name="battery", w=0.22, L=70.0, h=0.4, C=110.0),
        dict(name="brake_pads_axle", w=0.12, L=120.0, h=1.0, C=55.0),
        dict(name="brake_pads_rotors_axle", w=0.15, L=160.0, h=1.5, C=130.0),
        dict(name="alternator", w=0.12, L=200.0, h=1.8, C=170.0),
        dict(name="starter", w=0.10, L=190.0, h=1.6, C=150.0),
        dict(name="cooling_thermostat_pump", w=0.12, L=220.0, h=2.2, C=90.0),
        dict(name="ac_service", w=0.17, L=120.0, h=0.9, C=45.0),
    ]
    mc = 1 - (1 - p["churn_yr"]) ** (1 / 12)
    pm = pm_job(p)
    # fleet account-month averages over the menu mix
    tk = [(it, fleet_ticket(it, p)) for it in MENU]
    n_pm = p["vans"] * p["pm_per_van_yr"] / 12
    n_tk = p["vans"] * p["rep_per_van_yr"] / 12
    avg = lambda key: sum(it["w"] * t[key] for it, t in tk)
    f_net = n_pm * pm["net"] + n_tk * avg("net")          # per account-month, before acct fee
    f_bill = n_pm * pm["billing"] + n_tk * avg("billing")
    f_var = n_pm * pm["var"] + n_tk * avg("var")
    f_pay = n_pm * pm["pay"] + n_tk * avg("pay")
    f_wk = n_pm * pm["worked"] + n_tk * avg("worked")
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                           "mechanic_min_rate", "jobs")}
    extra = {k: [] for k in ("fleet_accounts", "outbound", "referrals", "retail_requests", "retail_jobs",
                             "mechanics", "sales_h", "booked_h", "topup", "fleet_jobs")}
    A_prev, cum_out, heads, ret_jobs_prev = 0.0, 0.0, 0, 0.0
    for t in range(1, MONTHS + 1):
        i = t - 1
        # ---- fleet accounts ----
        A_surv = A_prev * (1 - mc)
        ref_f = mult * A_prev * p["fleet_ref_yr"] / 12
        A = A_surv + ref_f
        # ---- retail demand ----
        org = p["org_max"] * (1 - math.exp(-t / p["org_tau"]))
        R = mult * (org + (p["ref_rate"] + p["rep_rate"]) * ret_jobs_prev)
        R_dx, R_kn = p["dx_share"] * R, (1 - p["dx_share"]) * R
        # ---- retail pools ----
        pools = {}
        def add(key, n, r):
            pl = pools.setdefault(key, [0.0, 0.0, 0.0])          # n, pay, worked
            pl[0] += n; pl[1] += n * r["pay"]; pl[2] += n * r["worked"]
            return n * r["net"], n * r["var"], n * r["topup"]
        ret_net = ret_var = topup = ret_w = ret_pay = ret_jobs = 0.0
        cd = p["c_dx"]                                          # diagnose-first conversion (D fixed at 79, so no price discount)
        kinds = []
        n_do = R_dx * cd * (1 - p["ns"]) * p["p_donly"]
        kinds.append(("ret_donly", n_do, retail_path(MENU[0], "donly", p)))
        for it in MENU:
            for kind, pk in (("same", p["p_same"]), ("second", p["p_second"])):
                n = R_dx * cd * (1 - p["ns"]) * it["w"] * pk
                kinds.append((f"ret_{it['name']}_{kind}", n, retail_path(it, kind, p)))
            n = R_kn * it["w"] * retail_conv_known(it, p) * (1 - p["ns"])
            kinds.append((f"ret_{it['name']}_known", n, retail_path(it, "known", p)))
        for key, n, r in kinds:
            if n <= 0:
                continue
            a, b, c = add(key, n, r)
            ret_net += a; ret_var += b; topup += n * r["topup"]
            ret_w += n * r["worked"]; ret_pay += n * r["pay"]; ret_jobs += n
        bookings = ret_jobs / (1 - p["ns"]) if ret_jobs > 0 else 0.0
        nsn = bookings * p["ns"]
        ns_pay = FW * 0.5                                       # no-show: travel paid at the floor
        ret_net += nsn * (p["ns_coll"] * p["ns_fee"] - ns_pay)
        ret_w += nsn * 0.5; ret_pay += nsn * ns_pay
        if nsn > 0:
            pools["ret_noshow"] = [nsn, nsn * ns_pay, nsn * 0.5]
        ret_var += R * p["ai_req"]
        # ---- fleet monthly totals ----
        fl_net = A * (f_net + p["acct_fee"])
        ach = A * min(p["ach_pct"] * (f_bill + p["acct_fee"]), p["ach_cap"])     # ACH per account-month, capped
        fl_var = A * f_var + ach
        fl_w = A * f_wk
        if A > 0:
            pools["fleet_pm"] = [A * n_pm, A * n_pm * pm["pay"], A * n_pm * pm["worked"]]
            for it, tr in tk:
                n = A * n_tk * it["w"]
                if n > 0:
                    pools[f"fleet_{it['name']}"] = [n, n * tr["pay"], n * tr["worked"]]
        # ---- referral credits: one free PM van visit per referring account, referral is one new account ----
        credits = ref_f * pm["billing"]                          # referrer gets one free PM van visit (billing given up)
        # ---- mechanics ----
        worked_total = fl_w + ret_w
        booked = worked_total / FILL
        need = math.ceil(booked / p["mech_cap_h"] - 1e-9) if booked > 0 else 0
        new_heads = max(0, need - heads)
        heads = max(heads, need)
        # ---- founder hours ----
        fixed_h = (p["base_admin_h"] + p["setup_h"].get(t, 0.0) + p["ops_h_mech"] * heads
                   + p["onboard_h_mech"] * new_heads + p["ongoing_acct_h"] * A + p["onboard_ref_h"] * ref_f
                   + p["founder_req"] * R + p["founder_visit"] * ret_jobs
                   + p["founder_ticket"] * A * n_tk)
        eps = p["eps_manual"] if t < p["auto_start"] else p["eps_auto"]
        sat = max(0.0, 1 - cum_out / p["market"])
        if hold is None:
            avail = max(0.0, CAP_H - fixed_h)
            sales_h = avail / (1 + p["onboard_acct_h"] * eps * sat)
            outbound = sales_h * eps * sat
            founder_h = fixed_h + sales_h + p["onboard_acct_h"] * outbound
        else:
            sales_h = hold["sales_h"][i]
            founder_h = hold["founder_h"][i]
            outbound = mult * sales_h * eps * sat
        assert founder_h <= CAP_H + 1e-6, (t, founder_h)
        cum_out += outbound
        # ---- P&L lines ----
        net = fl_net + ret_net
        var = fl_var + ret_var + credits
        fixed = (p["ins"] + p["software"] + p["accounting"] + p["sms"] + p["ai_base"]
                 + (p["email_tool"] if t >= 2 else 0.0) + new_heads * (p["bg_check"] + p["onboard_fee"])
                 + p["mech_fixed"] * heads
                 + ((p["llc"] + p["booking_site"] + p["branding"] + p["domain"]) if t == 1 else 0.0))
        rates = [rate(v[1], v[2]) for v in pools.values() if v[2] > 0]
        mr = min(rates) if rates else FLOOR
        assert mr >= FLOOR - 1e-9, (t, mr)
        jobs = A * (n_pm + n_tk) + ret_jobs
        out["net_revenue"].append(round(net, 2))
        out["variable_costs"].append(round(var, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(mr, 2))
        out["jobs"].append(round(jobs, 2))
        extra["fleet_accounts"].append(round(A, 2)); extra["outbound"].append(round(outbound, 2))
        extra["referrals"].append(round(ref_f, 2)); extra["retail_requests"].append(round(R, 2))
        extra["retail_jobs"].append(round(ret_jobs, 2)); extra["mechanics"].append(heads)
        extra["sales_h"].append(round(sales_h, 2)); extra["booked_h"].append(round(booked, 1))
        extra["topup"].append(round(topup, 2)); extra["fleet_jobs"].append(round(A * (n_pm + n_tk), 2))
        A_prev = A + outbound
        ret_jobs_prev = ret_jobs
    out["capital_used"] = round(p["llc"] + p["booking_site"] + p["branding"] + p["domain"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, extra


def y1_after_founder(out):
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    return round(sum(profit[:12]) - FOUNDER_RATE * sum(out["founder_hours"][:12])), profit


def trough(profit):
    cash, low = 2000.0, 2000.0
    for x in profit:
        cash += x; low = min(low, cash)
    return round(low)


if __name__ == "__main__":
    base, ex = run()
    y1, profit = y1_after_founder(base)
    if "--sens" in sys.argv:
        print("base Y1 after founder", y1, "trough", trough(profit))
        print("conversion sensitivity (manual, auto):")
        for em, ea in [(0.08, 0.12), (0.06, 0.09), (0.04, 0.06), (0.03, 0.045)]:
            q = dict(P, eps_manual=em, eps_auto=ea)
            o, _ = run(q); y, pr = y1_after_founder(o)
            print(f"  eps {em}/{ea}: Y1 after founder {y}, trough {trough(pr)}")
        q = dict(P, eps_manual=0.0, eps_auto=0.0)
        o, _ = run(q); print("  no sales at all (eps 0): Y1 after founder", y1_after_founder(o)[0])
        o, _ = run(P, mult=1.0)
        # fleet-only and retail-only split at base, by zeroing the other stream
        q = dict(P, org_max=0.0)
        o, _ = run(q); print("  retail demand zero (fleet only): Y1 after founder", y1_after_founder(o)[0])
        q = dict(P, churn_yr=0.30)
        o, _ = run(q); print("  churn 30%/yr: Y1 after founder", y1_after_founder(o)[0])
        st, _ = run(P, mult=0.6, hold={"sales_h": ex["sales_h"], "founder_h": base["founder_hours"]})
        ys, ps = y1_after_founder(st)
        print("STRESS (inflows x0.6, founder hours held at base):", ys, "trough", trough(ps))
        sys.exit(0)
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(base, f)
    print(json.dumps(dict(Y1_after_founder=y1, trough=trough(profit),
                          fleet_accounts_m12=ex["fleet_accounts"][11], fleet_accounts_m36=ex["fleet_accounts"][35],
                          retail_jobs_m12=ex["retail_jobs"][11], mechanics_m36=ex["mechanics"][35],
                          founder_h_m1=base["founder_hours"][0])))
