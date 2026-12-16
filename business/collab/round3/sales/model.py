"""sales (round 3): sales-engine challenge on the round-2 free model. Self-contained.

Only the sales engine changed from round 2 'free'. Everything else (fleet shape, prices, parts markup,
fixed costs, founder admin hours, referral logic) is copied unchanged.

Sales engine, rebuilt as a funnel:
  touches per founder hour  = dials/h  (AI drafting from month 3 multiplies it)     [S]/[A]
  meetings per touch        = 2.4 per 100 dials (central)                          [S] vendor average
  meeting time              = 0.5 h per booked meeting, taken out of the same hour [A]
  signed per meeting        = 15% (central)                                        [A]
  accounts per sales hour   = touches/h x meetings/touch x signed/meeting x m(depth)
  m(depth)                  = 1 - rank_decay x depth; depth = touches used / (pool x touches per company)
                              (the best-fit companies go first; the rate falls as they are used up)
Commission-only agent (1099): accounts = agent hours x agent funnel; hired only if
  commission x accounts-per-agent-hour >= the agent's wage (participation test), and only while the Y1
  value of an account signed that month is positive (same timing test as the founder).

Run:  python3 -u model.py                      -> central case, writes result.json, prints summary
      python3 -u model.py --scenario conservative|optimistic   -> prints summary (not written)
      python3 -u model.py --sweep                -> Y1 after founder across close-rate multipliers and commissions
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
M_Y1 = 12
FOUNDER_RATE = 24.0                  # $/h, evaluate.py
FOUNDER_CAP_H = 43.0                 # 10 h/week = 43.33 h/month
MECH_FLOOR = 45.0                    # brief

BASE = dict(
    # --- fleet shape and visit schedule (round-2 free, unchanged) ---
    vans=6, pm_per_van_yr=4, rep_per_van_yr=0.5, rep_drive_per_job=0.25, drive_per_visit=0.5, handle_per_van=0.1,
    # --- prices and parts (unchanged; markups are switched to zero for no_markup_Y1) ---
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0, pm_parts_markup=0.13,
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0, rep_parts=180.0, rep_parts_markup=0.25,
    acct_fee=35.0, split=0.70, fill=0.85, mech_cap_h=60.0,
    # --- variable costs ---
    ach_pct=0.008, ach_cap=5.0, refund_pct=0.01, texts_per_job=3, text_cost=0.05, ai_pm=0.05, ai_rep=0.10,
    churn_yr=0.15, ref_per_acct_yr=0.25,
    # --- founder time (non-sales) ---
    base_admin_h=4.0, setup_h={1: 16.0, 2: 8.0}, ongoing_h_acct=0.15, ops_h_mech=0.5, onboard_h_mech=1.0,
    onboard_h_acct=1.0, onboard_h_ref=0.75,
    # --- fixed monthly and one-off ---
    insurance=95.0, software=99.0, accounting=30.0, sms_number=10.0, email_tool=49.0, ai_base=20.0, bg_check=35.0,
    llc=300.0, booking_site=150.0, branding=150.0, domain_listing=20.0,
    agent_mgmt_h=0.5, agent_start=4, auto_start=3,
)

# Sales engine (round 3, this file). Labels: [S] sourced (see notes.md), [A] assumed.
SALES = dict(
    dials_hr=20.0,          # [S] manual dials per hour; vendor range 15-25 (no independent study)
    ai_touch=1.5,           # [A] touches per founder hour from month 3 with AI-drafted outreach and list research
    meet_per_dial=0.024,    # [S] 2-3 meetings per 100 dials, vendor average (Gong/Belkins summaries)
    meet_h=0.5,             # [A] founder hours per booked meeting (call, site walk), inside the sales hour
    close=0.15,             # [A] signed per meeting; Belkins 21-30% opportunity-to-won is for qualified opportunities
    pool_cos=2500,          # [A] reachable Houston companies with a fleet of this size and kind
    touches_co=3,           # [A] touches per company before it counts as worked
    rank_decay=0.6,         # [A] meeting-rate fall from the best-fit company to the last one
    sales_mult=1.0,         # sensitivity: multiplies the close rate (--sweep)
    agent_skill=0.6,        # [A] commission agent's funnel relative to the founder
    agent_hours=10.0,       # [A] agent hours per month when active
    agent_comm=350.0,       # [A] commission per signed account, paid at first billing
    agent_wage=12.0,        # [A] $/h a 1099 agent needs before working on commission (participation test)
    timing_rule=True,       # Y1 worth test for founder sales hours and agent accounts
    cycle=0,                # months from a sales hour to the first billing month beyond the next (0 = bill next month)
)

CONSERVATIVE = dict(dials_hr=15.0, meet_per_dial=0.015, close=0.10, ai_touch=1.0, agent_skill=0.5, pool_cos=1200)
OPTIMISTIC = dict(dials_hr=25.0, meet_per_dial=0.03, close=0.20, ai_touch=1.5, agent_skill=0.7, pool_cos=4000)


def unit(p):
    """Steady-state economics per account-month (round-2 free, unchanged)."""
    pm_jobs = p["vans"] * p["pm_per_van_yr"] / 12
    rep_jobs = p["vans"] * p["rep_per_van_yr"] / 12
    visits = p["pm_per_van_yr"] / 12
    pm_parts_billed = p["pm_parts"] * (1 + p["pm_parts_markup"])
    rep_parts_billed = p["rep_parts"] * (1 + p["rep_parts_markup"])
    pm_bill = p["pm_labour"] + p["pm_fee"] + pm_parts_billed
    rep_bill = p["rep_labour"] + p["rep_fee"] + rep_parts_billed
    billing = pm_jobs * pm_bill + rep_jobs * rep_bill + p["acct_fee"]
    parts = pm_jobs * p["pm_parts"] + rep_jobs * p["rep_parts"]
    payout = p["split"] * (pm_jobs * p["pm_labour"] + rep_jobs * p["rep_labour"])
    net_rev = billing - payout - parts
    hours = (pm_jobs * (p["pm_labour_h"] + p["handle_per_van"]) + rep_jobs * (p["rep_labour_h"] + p["handle_per_van"])
             + visits * p["drive_per_visit"] + rep_jobs * p["rep_drive_per_job"])
    var = (min(p["ach_pct"] * billing, p["ach_cap"]) + p["refund_pct"] * billing
           + (pm_jobs + rep_jobs) * p["texts_per_job"] * p["text_cost"]
           + pm_jobs * p["ai_pm"] + rep_jobs * p["ai_rep"])
    return dict(pm_jobs=pm_jobs, rep_jobs=rep_jobs, billing=billing, parts=parts, payout=payout,
                net_rev=net_rev, hours=hours, var=var, jobs=pm_jobs + rep_jobs,
                pm_bill=pm_bill, pm_payout=p["split"] * p["pm_labour"], pm_parts=p["pm_parts"])


def mech_rates(p):
    """$/h per job type, brief definition (payout / (labour + travel)), and the booked version (x fill)."""
    pm_h = p["pm_labour_h"] + p["handle_per_van"] + p["drive_per_visit"] / p["vans"]
    rep_h = p["rep_labour_h"] + p["handle_per_van"] + p["rep_drive_per_job"]
    pm = p["split"] * p["pm_labour"] / pm_h
    rep = p["split"] * p["rep_labour"] / rep_h
    return dict(pm_brief=pm, rep_brief=rep, min_booked=min(pm, rep) * p["fill"])


def touches_per_hour(dials_hr, s):
    """Touches per total sales hour once booked-meeting time is taken out of the hour."""
    return dials_hr / (1 + dials_hr * s["meet_per_dial"] * s["meet_h"])


def run(p=BASE, s=SALES, sched=None, inflow=1.0):
    """sched: optional per-month {sales_h, agent_on, founder_h} from a base run. When given, the founder's
    hours and the sales schedule are held at the base values and only the account inflows are scaled."""
    u = unit(p)
    mr = mech_rates(p)
    mch = 1 - (1 - p["churn_yr"]) ** (1 / 12)
    contrib_mo = u["net_rev"] - u["var"] - p["ongoing_h_acct"] * FOUNDER_RATE
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs")}
    log, sch = [], {}
    A_prev = 0.0
    due = [0.0] * (M + 20)
    heads = 0
    cum_touch = 0.0
    pool_touch = s["pool_cos"] * s["touches_co"]
    for t in range(1, M + 1):
        A_surv = A_prev * (1 - mch)
        refs = A_prev * p["ref_per_acct_yr"] / 12 * inflow
        A_start = A_surv + refs + due[t]
        credits = refs
        credit_h = p["pm_labour_h"] + p["handle_per_van"]
        need_heads = math.ceil((A_start * u["hours"] + credits * credit_h) / p["fill"] / p["mech_cap_h"] - 1e-9) if A_start > 0 else 0
        hires = max(0, need_heads - heads)
        heads = max(heads, need_heads)

        # --- sales engine for this month ---
        depth = min(1.0, cum_touch / pool_touch)
        m = 1 - s["rank_decay"] * depth
        ai = s["ai_touch"] if t >= p["auto_start"] else 1.0
        tph_f = touches_per_hour(s["dials_hr"] * ai, s)
        tph_a = touches_per_hour(s["dials_hr"], s)
        eps_f = tph_f * s["meet_per_dial"] * s["close"] * s["sales_mult"] * m          # accounts per founder sales hour
        eps_a = tph_a * s["meet_per_dial"] * s["close"] * s["sales_mult"] * s["agent_skill"] * m  # per agent hour
        R = max(0, M_Y1 - t - s["cycle"])
        survive = sum((1 - mch) ** k for k in range(1, R + 1))
        val_acct = contrib_mo * survive - p["onboard_h_acct"] * FOUNDER_RATE           # founder-signed account, Y1 value
        val_agent = contrib_mo * survive - s["agent_comm"] - p["onboard_h_acct"] * FOUNDER_RATE

        if sched is None:
            agent_pays = s["agent_comm"] * eps_a >= s["agent_wage"]                    # participation
            agent_on = t >= p["agent_start"] and agent_pays and (val_agent > 0 or not s["timing_rule"])
            agent_acc = s["agent_hours"] * eps_a * inflow if agent_on else 0.0
        else:
            agent_on = sched[t]["agent_on"]
            agent_acc = s["agent_hours"] * eps_a * inflow if agent_on else 0.0

        setup = p["setup_h"].get(t, 0.0)
        fixed_h = (p["base_admin_h"] + setup + p["ops_h_mech"] * heads + p["onboard_h_mech"] * hires
                   + p["ongoing_h_acct"] * A_start + p["onboard_h_ref"] * refs
                   + p["onboard_h_acct"] * agent_acc + (p["agent_mgmt_h"] if agent_on else 0.0))
        avail = max(0.0, FOUNDER_CAP_H - fixed_h)

        if sched is None:
            if eps_f <= 0:
                worth = False
            elif s["timing_rule"]:
                worth = eps_f * val_acct > FOUNDER_RATE
            else:
                worth = True
            if worth:
                sales_h = avail / (1 + p["onboard_h_acct"] * eps_f)
            else:
                sales_h = 0.0
            founder_extra = None
        else:
            sales_h = sched[t]["sales_h"]
            worth = sales_h > 0
        outbound = sales_h * eps_f * inflow
        if sched is None:
            founder_h = fixed_h + sales_h + p["onboard_h_acct"] * outbound
            assert founder_h <= FOUNDER_CAP_H + 1e-6, founder_h
        else:
            founder_h = sched[t]["founder_h"]

        cum_touch += sales_h * tph_f + (s["agent_hours"] * tph_a if agent_on else 0.0)

        net_rev = A_start * u["net_rev"] - credits * (u["pm_payout"] + u["pm_parts"])
        variable = (A_start * u["var"] + credits * (p["texts_per_job"] * p["text_cost"] + p["ai_pm"])
                    + agent_acc * s["agent_comm"])
        fixed = (p["insurance"] + p["software"] + p["accounting"] + p["sms_number"] + p["ai_base"]
                 + (p["email_tool"] if t >= 2 else 0.0) + p["bg_check"] * hires
                 + ((p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"]) if t == 1 else 0.0))
        out["net_revenue"].append(round(net_rev, 2))
        out["variable_costs"].append(round(variable, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(mr["min_booked"], 2))
        out["jobs"].append(round(A_start * u["jobs"] + credits * 1.0, 2))
        sch[t] = dict(sales_h=sales_h, agent_on=agent_on, founder_h=founder_h)
        log.append(dict(t=t, A=round(A_start, 2), refs=round(refs, 2), out=round(outbound, 2), agent=round(agent_acc, 2),
                        agent_on=agent_on, eps_f=round(eps_f, 4), eps_a=round(eps_a, 4), m=round(m, 2),
                        worth=worth, sales_h=round(sales_h, 1), founder_h=round(founder_h, 1),
                        profit=round(net_rev - variable - fixed, 0)))
        due[t + 1 + s["cycle"]] += outbound + agent_acc
        A_prev = A_start
    out["capital_used"] = round(p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, log, sch, u, mr


def score(out):
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    y = lambda arr, k: sum(arr[12 * (k - 1):12 * k])
    y1 = y(profit, 1) - FOUNDER_RATE * y(out["founder_hours"], 1)
    y2 = y(profit, 2) - FOUNDER_RATE * y(out["founder_hours"], 2)
    return round(y1), round(y(profit, 1)), round(y2)


def with_sales(**kw):
    s = dict(SALES)
    s.update(kw)
    return s


def scenario_run(s=SALES, p=BASE):
    out, log, sch, u, mr = run(p, s)
    return out, log, sch


def summary(s, label, p=BASE):
    out, log, sch, u, mr = run(p, s)
    y1, pre, y2 = score(out)
    agent_months = [r["t"] for r in log if r["agent_on"]]
    sales_y1 = sum(r["sales_h"] for r in log[:12])
    accts_y1 = sum(r["out"] for r in log[:12])
    agent_y1 = sum(r["agent"] for r in log[:12])
    last_sale = max([r["t"] for r in log if r["sales_h"] > 0] or [0])
    return dict(label=label, Y1_after=y1, Y1_before=pre, Y2_after=y2, founder_sales_h_Y1=round(sales_y1),
                founder_accts_Y1=round(accts_y1, 1), agent_accts_Y1=round(agent_y1, 1),
                agent_months=(agent_months[0], agent_months[-1]) if agent_months else None,
                last_sales_month=last_sale, eps_f_m1=log[0]["eps_f"], eps_f_m12=log[11]["eps_f"],
                accounts_end_Y1=round(log[11]["A"], 1), out=out, log=log, sch=sch)


if __name__ == "__main__":
    args = sys.argv[1:]
    if "--sweep" in args:
        print("close-rate multiplier sweep (central funnel; Y1 after founder)")
        print("mult  eps_f_m1  Y1_after  founder_sales_h_Y1  founder_accts_Y1  agent_accts_Y1  agent_months  end_Y1_accts")
        for mlt in (0.25, 0.5, 0.75, 1.0, 1.25, 1.5, 2.0):
            r = summary(with_sales(sales_mult=mlt), str(mlt))
            print(f"{mlt:<5} {r['eps_f_m1']:<9} {r['Y1_after']:<9} {r['founder_sales_h_Y1']:<19} {r['founder_accts_Y1']:<17}"
                  f" {r['agent_accts_Y1']:<15} {str(r['agent_months']):<13} {r['accounts_end_Y1']}")
        print("\ncommission sweep (central; agent participation and Y1 worth tests active)")
        for c in (75, 150, 250, 350, 450):
            r = summary(with_sales(agent_comm=float(c)), str(c))
            print(f"comm ${c:<4} Y1_after {r['Y1_after']:<7} agent_accts_Y1 {r['agent_accts_Y1']:<6} agent_months {r['agent_months']}")
        print("\ntiming rule ablation (central)")
        for flag in (True, False):
            r = summary(with_sales(timing_rule=flag), f"timing={flag}")
            print(f"timing_rule={flag}: Y1_after {r['Y1_after']} Y2_after {r['Y2_after']} last_sales_month {r['last_sales_month']}")
        sys.exit(0)

    if "--scenario" in args:
        name = args[args.index("--scenario") + 1]
        extra = CONSERVATIVE if name == "conservative" else OPTIMISTIC
        r = summary(with_sales(**extra), name)
        print(json.dumps({k: v for k, v in r.items() if k not in ("out", "log", "sch")}, indent=1))
        sys.exit(0)

    # central case
    r = summary(SALES, "central")
    out, log, sch = r["out"], r["log"], r["sch"]
    for row in log[:12]:
        print(row)
    print("central: Y1 after founder", r["Y1_after"], "before", r["Y1_before"], "Y2 after", r["Y2_after"])
    print("founder sales hours Y1", r["founder_sales_h_Y1"], "agent months", r["agent_months"],
          "last sales month", r["last_sales_month"])
    # like-for-like stress: inflows x0.6, founder hours and sales schedule held at base
    o_s = run(BASE, SALES, sched=sch, inflow=0.6)[0]
    print("stress_Y1 (inflows x0.6, hours and schedule held):", score(o_s)[0])
    # no markup: parts markups zero, full re-run
    p_nm = dict(BASE, pm_parts_markup=0.0, rep_parts_markup=0.0)
    o_nm, _, _, _, _ = run(p_nm, SALES)
    print("no_markup_Y1:", score(o_nm)[0])
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(out, f)
    print("wrote", os.path.join(HERE, "result.json"))
