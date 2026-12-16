"""Membership-led plan with geographic batching (collaborator "membership", round 1).

Self-contained monthly model, 36 months, standard library only.
Run:  python3 -u model.py   -> prints conservative vs lean grid, the CHOSEN plan, sensitivity;
                               writes result.json (evaluator-compatible; extra keys are ignored).

Accounting: membership fees are recognised RATABLY over the 12-month contract (accrual, matches
service delivered). The evaluator's cash line (2000 + cumulative profit) therefore ignores the
prepaid float; memo arrays in result.json show the real cash balance including unearned fees.

Every input is tagged in PAR as SOURCED (a repo file cites it, not re-verified here) or ASSUMED.
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
FLOOR = 45.0          # $/h effective mechanic floor (brief)
FOUNDER_RATE = 24.0   # $/h (evaluator)
CAP_HR = 43.3         # 10 h/week

# name: (value, tag, note)
PAR = {
    # ---- plan design (price is the decision variable) ----
    "P":          (179.0, "ASSUMED", "annual prepaid plan, per vehicle: 2 oil+filter visits (5 qt synthetic blend), tire rotation, multi-point inspection"),
    "grp_disc":   (0.10, "ASSUMED", "group price discount per vehicle (fleets, offices)"),
    "u_oil":      (1.8, "ASSUMED", "covered oil visits used per member per year (plan allows 2)"),
    "u_rot":      (0.6, "ASSUMED", "tire rotations used per member per year"),
    "rep_rate":   (0.25, "ASSUMED", "repair jobs per member per year, billed at 10% member discount"),
    "rot_val":    (30.0, "ASSUMED", "retail value of a tire rotation (member value calc)"),
    # ---- prices and unit economics for non-members / repairs ----
    "oil_labour": (55.0, "ASSUMED", "billed oil-change labour (0.40 h); oil all-in retail $89 = labour 55 + parts 34"),
    "oil_parts_bill": (34.0, "ASSUMED", "billed parts for oil+filter"),
    "oil_parts_cost": (27.0, "ASSUMED", "broker cost of oil+filter (pass-through), before mechanic store run"),
    "insp_h":     (0.15, "ASSUMED", "extra labour hours for the multi-point inspection in a covered visit"),
    "oil_h":      (0.40, "SOURCED", "oil labour hours (business/model/sharp.py HOURS oil)"),
    "rot_h":      (0.25, "ASSUMED", "tire rotation labour hours"),
    "rot_labour": (25.0, "ASSUMED", "billed rotation labour value"),
    "rep_labour": (165.0, "SOURCED", "repair labour billed (business/model/v2 notes: $165 labour); parts $180 retail"),
    "rep_fee":    (29.0, "SOURCED", "repair diagnostic/service fee (business/model/sharp.py PRICE repair fee)"),
    "rep_parts_bill": (180.0, "SOURCED", "repair parts billed at retail (business/model/v2 notes)"),
    "rep_parts_cost": (165.0, "ASSUMED", "repair parts cost to broker (about 8% parts markup)"),
    "rep_h":      (2.30, "SOURCED", "repair labour 1.9 h (sharp.py HOURS repair) + 0.4 h parts run (ASSUMED)"),
    "member_disc":(0.10, "ASSUMED", "member discount on repair labour and fee"),
    "split":      (0.70, "SOURCED", "mechanic share of labour value (sharp.py SPLIT; brief allows 65-75%)"),
    # ---- batching / travel ----
    "drive_day":  (0.50, "ASSUMED", "mechanic drive hours per service day (depot to zone + legs between stops)"),
    "setup_h":    (0.05, "ASSUMED", "setup/walk-around hours per visit"),
    "scat_days_max": (8, "ASSUMED", "max zone service days per month for scattered households (twice weekly)"),
    "bld_days":   (1.0, "ASSUMED", "service days per month per enrolled building (one building day a month)"),
    "grp_days":   (1/3, "ASSUMED", "service days per month per fleet/office group (one site day a quarter)"),
    # ---- demand: outreach to buildings and groups (founder-run) ----
    "C":          (40.0, "ASSUMED", "founder outreach contacts per month from month 3 (decision)"),
    "reply":      (0.05, "ASSUMED", "reply rate to a cold property-manager or office-manager email/call"),
    "meet":       (0.40, "ASSUMED", "share of replies that book a meeting (v4_demand.py mid)"),
    "close":      (0.20, "ASSUMED", "share of meetings that sign (v4_demand.py mid)"),
    "bld_share":  (0.60, "ASSUMED", "share of signings that are apartment/condo buildings (rest small groups)"),
    "H_bld":      (80.0, "ASSUMED", "vehicles addressable per building (about 60 units x 1.3 cars)"),
    "f_max":      (0.10, "ASSUMED", "eventual enrolment share of addressable vehicles at P=179 (no paid media)"),
    "f_tau":      (4.0, "ASSUMED", "months for building enrolment to reach ~63% of f_max"),
    "N_grp":      (8.0, "ASSUMED", "vehicles per fleet or office group (range 5-25)"),
    "grp_enrol":  (0.75, "ASSUMED", "share of a group's vehicles enrolled, spread over 3 months after signing"),
    # ---- demand: web and referral ----
    "v0":         (25.0, "ASSUMED", "relevant web/GBP visits per month at launch (no paid ads)"),
    "v_g":        (0.02, "ASSUMED", "monthly growth in visits"),
    "v_cap":      (150.0, "ASSUMED", "visits per month ceiling without paid media"),
    "book":       (0.03, "ASSUMED", "visit to paid booking rate (v4_demand.py mid)"),
    "offer":      (0.80, "ASSUMED", "share of bookings offered the plan at checkout"),
    "pmax":       (0.25, "ASSUMED", "logistic ceiling on take-up of offered customers (v4 mid 0.30, trimmed)"),
    "wj":         (0.25, "ASSUMED", "logistic width on savings ratio V/P-1"),
    "ref_rate":   (0.12, "ASSUMED", "referrals per member per year (v4_demand.py mid)"),
    "ref_warm":   (1.5, "ASSUMED", "take-up multiplier on a referred lead (v4_demand.py mid); batching clusters neighbours"),
    # ---- renewal ----
    "r0":         (0.55, "ASSUMED", "household renewal at anniversary at value ratio 0 (auto-renew card on file)"),
    "r_slope":    (0.30, "ASSUMED", "renewal change per unit of savings ratio"),
    "r_grp":      (0.80, "ASSUMED", "group renewal (contracted fleets are sticky)"),
    # ---- variable costs ----
    "card_pct":   (0.029, "SOURCED", "card fee % (sharp.py SPCT, stripe.com/pricing)"),
    "card_fix":   (0.30, "SOURCED", "card fee per charge (sharp.py SFIX)"),
    "ach_fee":    (1.00, "ASSUMED", "invoice/ACH fee per group contract"),
    "payout_fix": (0.25, "SOURCED", "payout fee per mechanic payout (sharp.py PAYOUT_FIX; Connect page to verify)"),
    "payout_pct": (0.0025, "SOURCED", "payout fee % (sharp.py PAYOUT_PCT)"),
    "per_job":    (0.50, "SOURCED", "texts, automation and software per job (sharp.py VAR)"),
    "ai_base":    (15.0, "ASSUMED", "AI intake and dispatch assistant, monthly base"),
    "ai_job":     (0.10, "ASSUMED", "AI usage per job"),
    "refund_pct": (0.018, "ASSUMED", "dispute/refund reserve 0.8% plus goodwill credits 1% of billings"),
    # ---- fixed ----
    "ins":        (85.0, "SOURCED", "general liability and non-owned auto for the broker, monthly (sharp.py R ins mode)"),
    "software":   (40.0, "ASSUMED", "scheduling, invoicing and routing tool, monthly"),
    "web":        (10.0, "ASSUMED", "domain, email, listing"),
    "connect":    (2.0, "SOURCED", "$/active mechanic/month (sharp.py CONNECT_ACCT)"),
    "mech_kit":   (50.0, "ASSUMED", "background check and onboarding per new mechanic"),
    "mech_cap":   (18.0, "SOURCED", "jobs per mechanic per month (sharp.py R cap_job mode)"),
    "setup":      (580.0, "ASSUMED", "one-time: LLC formation 300, membership terms template 100, website 60, zone flyers 120"),
    # ---- founder minutes ----
    "adm_h":      (3.0, "ASSUMED", "founder admin hours per month (bookkeeping review, payouts exceptions)"),
    "min_dispatch": (2.0, "ASSUMED", "founder minutes per job dispatched (AI proposes routes, founder confirms exceptions)"),
    "min_member": (8.0, "ASSUMED", "founder minutes per new vehicle enrolled (exceptions only)"),
    "min_grp":    (45.0, "ASSUMED", "founder minutes per new group (site walk, vehicle list)"),
    "min_bld":    (120.0, "ASSUMED", "founder minutes per new building (property-manager onboarding)"),
    "min_contact": (4.0, "ASSUMED", "founder minutes per outreach contact (templated)"),
    "min_meet":   (45.0, "ASSUMED", "founder minutes per meeting (in person, zone-local)"),
    "min_close":  (15.0, "ASSUMED", "founder minutes per signing (paperwork)"),
    "min_day":    (10.0, "ASSUMED", "founder minutes per service day (route text to members)"),
    "mech_onb_h": (2.0, "ASSUMED", "founder hours per new mechanic (agreement, insurance, tool check)"),
    "min_cs":     (8.0, "ASSUMED", "founder minutes per customer-service ticket"),
    "cs_rate":    (0.03, "ASSUMED", "share of jobs producing a ticket"),
    "scat_on":    (1.0, "ASSUMED", "1 = sell membership to stand-alone (scattered) households and web/referral leads; 0 = only into buildings and groups (batching gate)"),
}
P0 = {k: v[0] for k, v in PAR.items()}


def sig(x):
    return 1.0 / (1.0 + math.exp(-max(-60.0, min(60.0, x))))


def visit_value(p):
    """What a member gets per year at retail: covered visits plus rotations."""
    return p["u_oil"] * (p["oil_labour"] + p["oil_parts_bill"]) + p["u_rot"] * p["rot_val"]


def take(p, P):
    s = visit_value(p) / P - 1.0
    return p["pmax"] * sig(s / p["wj"])


def renew_hh(p, P):
    s = visit_value(p) / P - 1.0
    return max(0.2, min(0.8, p["r0"] + p["r_slope"] * s))


# Lean operating stack (design choice, see notes.md): sole proprietor DBA, free Google/Square tools,
# AI bookkeeping. Each line is ASSUMED; the conservative defaults in PAR are the fallback.
LEAN = dict(setup=170.0, software=15.0, web=5.0, ai_base=10.0, adm_h=1.5)
# Chosen design: price at about the retail value of what it covers (member value $178 at P=0),
# outreach to 40 contacts a month, fleets of 15 vehicles, membership sold only into buildings and fleets
# (batching gate: scat_on=0), mechanic split 65% (allowed by brief; batching keeps the $45/h floor cheap).
CHOSEN = dict(LEAN, P=199.0, C=40.0, split=0.65, scat_on=0.0, N_grp=15.0)


def run(overrides=None, membership=True):
    p = dict(P0, **(overrides or {}))
    P = p["P"]
    Pg = P * (1.0 - p["grp_disc"])
    tk = take(p, P) if membership else 0.0
    tk_ref = take(p, 179.0)                      # enrolment scale reference (base price)
    r_hh, r_g = renew_hh(p, P), p["r_grp"]

    # ---- outreach and signings (founder-run) ----
    contacts = [0.0 if t < 3 else (p["C"] if membership else 0.0) for t in range(1, M + 1)]
    meetings = [c * p["reply"] * p["meet"] for c in contacts]
    signings = [m * p["close"] for m in meetings]
    nb = [s * p["bld_share"] for s in signings]
    ng = [s * (1 - p["bld_share"]) for s in signings]
    Bcum, Gcum, acc_b, acc_g = [], [], 0.0, 0.0
    for t in range(M):
        acc_b += nb[t]; acc_g += ng[t]; Bcum.append(acc_b); Gcum.append(acc_g)

    # ---- enrolment joins ----
    f_eff = p["f_max"] * (tk / tk_ref) if tk_ref > 0 else 0.0
    def F(tau):
        return 0.0 if tau < 0 else f_eff * (1.0 - math.exp(-tau / p["f_tau"]))
    J_bld = [0.0] * M
    for t in range(M):
        for s in range(t + 1):
            J_bld[t] += nb[s] * p["H_bld"] * (F(t - s) - F(t - s - 1))
    J_grp = [0.0] * M
    for t in range(M):
        for s in range(t + 1):
            if 1 <= t - s <= 3:
                J_grp[t] += ng[s] * p["N_grp"] * p["grp_enrol"] / 3.0

    visits = [min(p["v_cap"], p["v0"] * (1 + p["v_g"]) ** t) for t in range(M)]
    bookings = [v * p["book"] for v in visits]
    web_join = [b * p["offer"] * tk for b in bookings]
    nm_jobs = [b - w for b, w in zip(bookings, web_join)]

    # ---- contracts by segment: starts = new joins + renewals (12-month terms, annual prepaid) ----
    segs = {}
    for name, J, price, r in (("bld", J_bld, P, r_hh), ("scat", None, P, r_hh), ("grp", J_grp, Pg, r_g)):
        segs[name] = dict(price=price, r=r, J=J if J is not None else [0.0] * M, starts=[0.0] * M)
    scat_base = [0.0] * M
    active_hh_prev = 0.0
    for t in range(M):
        refs = active_hh_prev * p["ref_rate"] / 12.0 * tk * p["ref_warm"] if membership else 0.0
        scat_base[t] = (web_join[t] + refs) * p["scat_on"]
        segs["scat"]["J"][t] = scat_base[t]
        for name in ("bld", "scat", "grp"):
            sg = segs[name]
            ren = sg["starts"][t - 12] * sg["r"] if t >= 12 else 0.0
            sg["starts"][t] = sg["J"][t] + ren
        # active household contracts at t feed next month's referrals
        act_hh = 0.0
        for name in ("bld", "scat"):
            sg = segs[name]
            act_hh += sum(sg["starts"][max(0, t - 11):t + 1])
        active_hh_prev = act_hh

    out = {k: [0.0] * M for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                                  "mechanic_min_rate", "jobs")}
    memo = {k: [0.0] * M for k in ("active_members", "billed_membership", "recognised_membership",
                                   "unearned_balance", "cash_incl_float", "covered_visits", "payout_topup",
                                   "mechanics", "drive_h_per_visit_bld", "drive_h_per_visit_scat",
                                   "drive_h_per_visit_grp", "buildings", "groups", "new_members")}
    prev_mech = 0
    cum_billed = cum_rec = 0.0
    for t in range(M):
        seg_rows = {}
        billed_mem = 0.0; rec_mem = 0.0; active_total = 0.0; covered = 0.0
        new_vehicles = 0.0
        for name in ("bld", "scat", "grp"):
            sg = segs[name]
            act = sum(sg["starts"][max(0, t - 11):t + 1])
            starts = sg["starts"][t]
            billed = starts * sg["price"]
            rec = act * sg["price"] / 12.0
            billed_mem += billed; rec_mem += rec; active_total += act
            new_vehicles += sg["J"][t]
            oil = act * p["u_oil"] / 12.0
            rot = act * p["u_rot"] / 12.0
            rep = act * p["rep_rate"] / 12.0
            seg_rows[name] = dict(act=act, starts=starts, oil=oil, rot=rot, rep=rep, billed=billed)
            covered += oil + rot
        # service-day structure -> drive hours per visit by segment
        bld_days = Bcum[t] * p["bld_days"]
        grp_days = Gcum[t] * p["grp_days"]
        vis_bld = seg_rows["bld"]["oil"] + seg_rows["bld"]["rot"] + seg_rows["bld"]["rep"]
        vis_scat = seg_rows["scat"]["oil"] + seg_rows["scat"]["rot"] + seg_rows["scat"]["rep"]
        vis_grp = seg_rows["grp"]["oil"] + seg_rows["grp"]["rot"] + seg_rows["grp"]["rep"]
        drive = {
            "bld": (p["drive_day"] * bld_days / vis_bld) if vis_bld > 0 else 0.0,
            "scat": (p["drive_day"] * min(p["scat_days_max"], vis_scat) / vis_scat) if vis_scat > 0 else 0.0,
            "grp": (p["drive_day"] * grp_days / vis_grp) if vis_grp > 0 else 0.0,
        }
        service_days = (bld_days if vis_bld > 0 else 0.0) + (grp_days if vis_grp > 0 else 0.0) + \
                       (min(p["scat_days_max"], vis_scat) if vis_scat > 0 else 0.0)

        # non-member work (web bookings that did not join)
        nm_oil = nm_jobs[t] * 0.7
        nm_rep = nm_jobs[t] * 0.3
        nm_drive = p["drive_day"] * 1.0          # each non-member job is its own trip (no batching)

        # ---- mechanic payouts with the $45/h floor (top-up is a real cost) ----
        payout = 0.0; topup = 0.0; rate_min = None; n_pay = 0.0; parts_cost = 0.0
        def pay(n, base, hours, travel):
            nonlocal payout, topup, rate_min, n_pay
            if n <= 0:
                return
            each = max(base, FLOOR * (hours + travel))
            payout += n * each; topup += n * (each - base); n_pay += n
            r = each / (hours + travel)
            rate_min = r if rate_min is None else min(rate_min, r)
        base_oil = p["split"] * p["oil_labour"]
        base_rot = p["split"] * p["rot_labour"]
        base_rep = p["split"] * p["rep_labour"]
        t_setup = p["setup_h"]
        for name in ("bld", "scat", "grp"):
            tr = drive[name] + t_setup
            r_ = seg_rows[name]
            pay(r_["oil"], base_oil, p["oil_h"] + p["insp_h"], tr)
            pay(r_["rot"], base_rot, p["rot_h"], tr)
            pay(r_["rep"], base_rep, p["rep_h"], tr)
            parts_cost += r_["oil"] * p["oil_parts_cost"] + r_["rep"] * p["rep_parts_cost"]
        pay(nm_oil, base_oil, p["oil_h"], nm_drive + t_setup)
        pay(nm_rep, base_rep, p["rep_h"], nm_drive + t_setup)
        parts_cost += nm_oil * p["oil_parts_cost"] + nm_rep * p["rep_parts_cost"]
        rep_members = sum(seg_rows[n]["rep"] for n in seg_rows)
        rep_total = rep_members + nm_rep
        jobs = covered + rep_total + nm_oil

        # ---- billings and net revenue ----
        bill_nm = nm_oil * (p["oil_labour"] + p["oil_parts_bill"])
        bill_nm += nm_rep * (p["rep_labour"] + p["rep_fee"] + p["rep_parts_bill"])
        bill_mem_rep = rep_members * ((1 - p["member_disc"]) * (p["rep_labour"] + p["rep_fee"]) + p["rep_parts_bill"])
        billings = billed_mem + bill_nm + bill_mem_rep
        net_rev = rec_mem + bill_nm + bill_mem_rep - payout - parts_cost

        # ---- variable costs ----
        card = p["card_pct"] * (seg_rows["bld"]["billed"] + seg_rows["scat"]["billed"] + bill_nm + bill_mem_rep) \
            + p["card_fix"] * (seg_rows["bld"]["starts"] + seg_rows["scat"]["starts"]
                               + nm_oil + nm_rep + rep_members)
        ach = p["ach_fee"] * seg_rows["grp"]["starts"]
        pay_fees = p["payout_fix"] * n_pay + p["payout_pct"] * payout
        per_job = p["per_job"] * jobs + p["ai_job"] * jobs + p["ai_base"]
        refunds = p["refund_pct"] * billings
        variable = card + ach + pay_fees + per_job + refunds

        # ---- fixed costs ----
        mech = max(1, math.ceil(jobs / p["mech_cap"]))
        new_mech = max(0, mech - prev_mech); prev_mech = mech
        fixed = p["ins"] + p["connect"] * mech + p["mech_kit"] * new_mech + p["web"]
        fixed += p["software"] if t >= 1 else 0.0
        fixed += p["setup"] if t == 0 else 0.0

        # ---- founder hours ----
        meet_t = meetings[t]
        mins = (p["min_dispatch"] * jobs + p["min_member"] * new_vehicles
                + p["min_grp"] * ng[t] + p["min_bld"] * nb[t]
                + p["min_contact"] * contacts[t] + p["min_meet"] * meet_t
                + p["min_close"] * signings[t] + p["min_day"] * service_days
                + p["min_cs"] * p["cs_rate"] * jobs) / 60.0
        hours = p["adm_h"] + mins + p["mech_onb_h"] * new_mech

        out["net_revenue"][t] = net_rev
        out["variable_costs"][t] = variable
        out["fixed_costs"][t] = fixed
        out["founder_hours"][t] = hours
        out["mechanic_min_rate"][t] = rate_min if rate_min is not None else FLOOR
        out["jobs"][t] = jobs

        cum_billed += billed_mem; cum_rec += rec_mem
        memo["active_members"][t] = active_total
        memo["billed_membership"][t] = billed_mem
        memo["recognised_membership"][t] = rec_mem
        memo["unearned_balance"][t] = cum_billed - cum_rec
        memo["covered_visits"][t] = covered
        memo["payout_topup"][t] = topup
        memo["mechanics"][t] = mech
        memo["drive_h_per_visit_bld"][t] = drive["bld"]
        memo["drive_h_per_visit_scat"][t] = drive["scat"]
        memo["drive_h_per_visit_grp"][t] = drive["grp"]
        memo["buildings"][t] = Bcum[t]
        memo["groups"][t] = Gcum[t]
        memo["new_members"][t] = new_vehicles

    # ---- capital and real cash (memo only; evaluator uses 2000 + cumulative profit) ----
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    cum = 0.0; cash = []
    for t in range(M):
        cum += profit[t]
        cash.append(2000.0 + cum + memo["unearned_balance"][t])
    memo["cash_incl_float"] = cash
    out["capital_used"] = p["setup"]
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, memo, p


def score(out):
    sys.path.insert(0, HERE)
    import importlib.util
    spec = importlib.util.spec_from_file_location("ev", "business/collab/evaluate.py")
    ev = importlib.util.module_from_spec(spec); spec.loader.exec_module(ev)
    tmp = os.path.join(HERE, "_tmp_score.json")
    with open(tmp, "w") as f:
        json.dump(out, f)
    res = ev.check(tmp)
    os.remove(tmp)
    return res


def summary(out, memo, p, label=""):
    res = score(out)
    y = lambda arr, k: sum(arr[12 * (k - 1):12 * k])
    fh = out["founder_hours"]
    print(f"{label} P={p['P']:.0f} C={p['C']:.0f} valid={res['valid']} Y1 after founder={res.get('score_Y1_after_founder')} "
          f"Y2={res.get('Y2_profit_after_founder')} Y3={res.get('Y3_profit_after_founder')} "
          f"min cash(evaluator)={res.get('min_cash_balance')} peak founder h/wk={max(fh)*12/52:.1f} "
          f"members end Y1={memo['active_members'][11]:.0f} end Y3={memo['active_members'][35]:.0f} "
          f"buildings Y1={memo['buildings'][11]:.1f} groups Y1={memo['groups'][11]:.1f} "
          f"topup Y1=${y(memo['payout_topup'],1):.0f} errors={res.get('errors')}")
    return res


if __name__ == "__main__":
    print("--- conservative defaults (PAR, no lean stack) ---")
    summary(*run(), "CONS")
    summary(*run(membership=False), "CONS-NO-MEMBERSHIP")
    print("--- lean stack grid (valid flag, Y1 after founder, min cash) ---")
    for scat in (1.0, 0.0):
        for P in (129.0, 149.0, 179.0, 199.0, 229.0):
            line = []
            for C in (0.0, 20.0, 40.0, 60.0):
                o, mm, pp = run(dict(LEAN, P=P, C=C, split=0.65, scat_on=scat, N_grp=15.0))
                r = score(o)
                line.append(f"C{C:.0f}:{'V' if r['valid'] else 'x'}{r['score_Y1_after_founder']:+}")
            print(f"scat_on={scat:.0f} P={P:.0f} | " + "  ".join(line))
    print("--- CHOSEN ---")
    out, memo, p = run(CHOSEN)
    summary(out, memo, p, "CHOSEN")
    res = score(out)
    print(json.dumps(res, indent=1))
    print("--- one-at-a-time sensitivity on CHOSEN (Y1 after founder, valid) ---")
    sens = dict(pmax=(0.15, 0.35), f_max=(0.05, 0.15), ref_rate=(0.05, 0.25), r0=(0.45, 0.65),
                u_oil=(1.5, 2.0), oil_parts_cost=(22.0, 32.0), ins=(45.0, 122.0), software=(40.0, 40.0),
                N_grp=(8.0, 25.0), grp_enrol=(0.5, 0.9), reply=(0.03, 0.08), close=(0.10, 0.30),
                drive_day=(0.3, 0.8), adm_h=(1.0, 3.0), setup=(580.0, 580.0))
    for k, (lo, hi) in sens.items():
        vals = []
        for v in (lo, hi):
            o, mm, pp = run(dict(CHOSEN, **{k: v}))
            r = score(o)
            vals.append(f"{k}={v}: {r['score_Y1_after_founder']:+} {'V' if r['valid'] else 'x'}")
        print(" | ".join(vals))
    result = {k: [round(x, 2) for x in v] if isinstance(v, list) else v for k, v in out.items()}
    result["memo"] = {k: [round(x, 2) for x in v] for k, v in memo.items()}
    result["chosen"] = {k: CHOSEN[k] for k in CHOSEN}
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(result, f, indent=1)
    print("wrote", os.path.join(HERE, "result.json"))
