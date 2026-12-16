"""founder (round 3): round-2 `free` model with founder-time, operations and timing-rule challenges.

Run:  python3 -u model.py   -> prints every variant, writes result.json for the FINAL variant next to this file.
Variants are functions of run(): horizon (Y1 sales rule), cap (founder hours per month), agent_rule,
idle_rule (diagnostic only), fixed (like-for-like stress keeps base founder hours and sales schedule).

Changes from round-2 free (each in notes.md challenge table):
  F1 founder time per batched visit and per repair ticket (dispatch, approval, invoice queries): was 0.
  F2 disputes: dispute rate 0.8% per invoice x 2.5 h each (repo sharp.py / v3 owner_time modes).
  F3 account management 0.30 h per account-month (was 0.15): adds a 30-minute quarterly review.
  F4 mechanic onboarding 4 h per new mechanic (was 1 h): repo v3 owner_time mode.
  F5 commission agents: founder supervision 1.0 h/month (was 0.5), and agent sign-ups follow the same
     Y1 payback test as founder sales when agent_rule=True (in free, agents kept signing after month 9).
Timing rule (sales only while an account repays inside the horizon) is unchanged at 12 months in the final
model; 36-month and 30-hour variants are reported as sensitivities.
Labels: [S] sourced, [A] assumed. Sources for [S]: see notes.md.
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
FOUNDER_RATE = 24.0                  # $/h, evaluate.py
CAP_10H_WEEK = 10 * 52 / 12         # 43.33 h/month, brief
FOUNDER_CAP_H = 43.0                # round-2 slack: 43.0 used as the working cap (same as baseline)
MECH_FLOOR = 45.0                    # [S] brief

P = dict(
    # --- fleet shape (round-1 fleet, unchanged) ---
    vans=6, pm_per_van_yr=4, rep_per_van_yr=0.5,
    rep_drive_per_job=0.25, drive_per_visit=0.5, handle_per_van=0.1,
    # --- prices billed to the account (round-2 free) ---
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0, pm_parts_markup=0.13,
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0, rep_parts=180.0, rep_parts_markup=0.25,
    acct_fee=35.0, split=0.70, fill=0.85, mech_cap_h=60.0,
    # --- variable costs ---
    ach_pct=0.008, ach_cap=5.0, refund_pct=0.01, texts_per_job=3, text_cost=0.05,
    ai_pm=0.05, ai_rep=0.10, churn_yr=0.15, ref_per_acct_yr=0.25,
    # --- founder time ---
    base_admin_h=4.0,                                   # [A] repo v3 mode 3 h, kept at 4 (conservative)
    setup_h={1: 16.0, 2: 8.0},                          # [A]
    ongoing_h_acct=0.30,                                # F3 [A] 0.15 contact/invoice queries + 0.17 quarterly review
    visit_h=0.10,                                       # F1 [A] dispatch and confirm per batched yard visit (repo v3 min_job mode 6 min)
    repair_h=0.20,                                      # F1 [A] dispatch, approval text/call, parts question (12 min)
    dispute_rate=0.008,                                 # F2 [A] per invoice (repo sharp.py disp mode 0.8%)
    dispute_h=2.5,                                      # F2 [A] repo v3 hr_disp mode
    ops_h_mech=0.5,                                     # [A] repo v3 hr_mech_mo mode, per mechanic per month
    onboard_h_mech=4.0,                                 # F4 [A] repo v3 hr_mech_onb mode (range 2-8)
    onboard_h_acct=1.0,                                 # [A] kickoff per new account
    onboard_h_ref=0.75,                                 # [A]
    eps_manual=0.08, eps_auto=0.12, auto_start=3,        # [A] round-1 fleet sales rates (see notes)
    market=150.0,                                       # [A]
    # --- commission agents ---
    agent_rate=0.4, agent_start=4, agent_commission=75.0,  # [A]
    agent_mgmt_h=1.0,                                   # F5 [A] supervision, was 0.5
    # --- fixed monthly costs ---
    insurance=95.0, software=99.0, accounting=30.0, sms_number=10.0, email_tool=49.0, ai_base=20.0,
    bg_check=35.0,                                      # [A] per new mechanic
    # --- one-off setup (month 1) ---
    llc=300.0,                                          # [S] https://www.sos.state.tx.us/corp/instructions/205.shtml
    booking_site=150.0, branding=150.0, domain_listing=20.0,
    inflow=1.0,
)


def unit(p):
    """Steady-state economics per account-month."""
    pm_jobs = p["vans"] * p["pm_per_van_yr"] / 12
    rep_jobs = p["vans"] * p["rep_per_van_yr"] / 12
    visits = p["pm_per_van_yr"] / 12
    pm_bill = p["pm_labour"] + p["pm_fee"] + p["pm_parts"] * (1 + p["pm_parts_markup"])
    rep_bill = p["rep_labour"] + p["rep_fee"] + p["rep_parts"] * (1 + p["rep_parts_markup"])
    billing = pm_jobs * pm_bill + rep_jobs * rep_bill + p["acct_fee"]
    parts = pm_jobs * p["pm_parts"] + rep_jobs * p["rep_parts"]
    payout = p["split"] * (pm_jobs * p["pm_labour"] + rep_jobs * p["rep_labour"])
    net_rev = billing - payout - parts
    mech_hours = (pm_jobs * (p["pm_labour_h"] + p["handle_per_van"]) + rep_jobs * (p["rep_labour_h"] + p["handle_per_van"])
                  + visits * p["drive_per_visit"] + rep_jobs * p["rep_drive_per_job"])
    var = (min(p["ach_pct"] * billing, p["ach_cap"]) + p["refund_pct"] * billing
           + (pm_jobs + rep_jobs) * p["texts_per_job"] * p["text_cost"]
           + pm_jobs * p["ai_pm"] + rep_jobs * p["ai_rep"])
    invoices = visits + rep_jobs
    acct_h = (p["ongoing_h_acct"] + visits * p["visit_h"] + rep_jobs * p["repair_h"]
              + invoices * p["dispute_rate"] * p["dispute_h"])
    return dict(billing=billing, parts=parts, payout=payout, net_rev=net_rev, mech_hours=mech_hours, var=var,
                jobs=pm_jobs + rep_jobs, pm_payout=p["split"] * p["pm_labour"], pm_parts=p["pm_parts"],
                acct_h=acct_h, visits=visits)


def mech_rates(p):
    pm_h = p["pm_labour_h"] + p["handle_per_van"] + p["drive_per_visit"] / p["vans"]
    rep_h = p["rep_labour_h"] + p["handle_per_van"] + p["rep_drive_per_job"]
    pm = p["split"] * p["pm_labour"] / pm_h
    rep = p["split"] * p["rep_labour"] / rep_h
    return dict(pm_brief=pm, rep_brief=rep, min_booked=min(pm, rep) * p["fill"])


def run(p=P, horizon=12, cap=FOUNDER_CAP_H, agent_rule=False, idle_rule=False, fixed=None):
    """horizon: months of Y1-style payback an account must repay inside (12 = Y1 score rule).
    agent_rule: agent sign-ups must pass the same payback test (net of commission).
    idle_rule: DIAGNOSTIC ONLY. Sales hours treated as sunk (idle time charged), so a sale needs only eps*val>0.
    fixed: like-for-like stress; dict with lists 'sales_h', 'founder_h', 'agent' (base run, inflow 1) to reuse."""
    u = unit(p)
    mr = mech_rates(p)
    mch = 1 - (1 - p["churn_yr"]) ** (1 / 12)
    contrib_mo = u["net_rev"] - u["var"] - u["acct_h"] * FOUNDER_RATE
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs")}
    log = []
    A_prev = 0.0; cum_out = 0.0; heads = 0
    for t in range(1, M + 1):
        A_surv = A_prev * (1 - mch)
        refs = A_prev * p["ref_per_acct_yr"] / 12 * p["inflow"]
        A_start = A_surv + refs
        R = horizon - t
        survive = sum((1 - mch) ** k for k in range(1, R + 1)) if R > 0 else 0.0
        val_acct = contrib_mo * survive - p["onboard_h_acct"] * FOUNDER_RATE   # Y1-style value of one account signed now
        # agent sign-ups: free rule = always on from agent_start; agent_rule = only while the payback test passes
        agent_wanted = t >= p["agent_start"]
        if fixed is not None:
            agent = fixed["agent"][t - 1] * p["inflow"]
        else:
            agent = p["agent_rate"] * p["inflow"] if agent_wanted else 0.0
            if agent_rule and agent_wanted and (val_acct - p["agent_commission"]) <= 0:
                agent = 0.0
        agent_on = agent > 0
        credits = refs                                                   # free referral visits
        credit_h = p["visit_h"] + p["pm_labour_h"] + p["handle_per_van"]
        need_heads = math.ceil((A_start * u["mech_hours"] + credits * credit_h) / p["fill"] / p["mech_cap_h"] - 1e-9) if A_start > 0 else 0
        hires = max(0, need_heads - heads)
        heads = max(heads, need_heads)
        setup = p["setup_h"].get(t, 0.0)
        fixed_h = (p["base_admin_h"] + setup + p["ops_h_mech"] * heads + p["onboard_h_mech"] * hires
                   + u["acct_h"] * A_start + p["onboard_h_ref"] * refs + p["visit_h"] * credits
                   + p["onboard_h_acct"] * agent + (p["agent_mgmt_h"] if agent_on else 0.0))
        avail = max(0.0, cap - fixed_h)

        eps = p["eps_manual"] if t < p["auto_start"] else p["eps_auto"]
        eps *= p["inflow"] * max(0.0, 1 - cum_out / p["market"])
        if fixed is not None:
            sales_h = fixed["sales_h"][t - 1]
            outbound = sales_h * eps
            founder_h = fixed["founder_h"][t - 1]
            worth = None
        else:
            if idle_rule:
                worth = eps * val_acct > 0 if eps > 0 else False
            else:
                worth = eps * val_acct > FOUNDER_RATE if eps > 0 else False
            if worth:
                sales_h = avail / (1 + p["onboard_h_acct"] * eps)
                outbound = sales_h * eps
            else:
                sales_h = 0.0; outbound = 0.0
            founder_h = fixed_h + sales_h + p["onboard_h_acct"] * outbound
        assert founder_h <= cap + 1e-6 or fixed is not None, founder_h
        cum_out += outbound + agent

        net_rev = A_start * u["net_rev"] - credits * (u["pm_payout"] + u["pm_parts"])
        variable = (A_start * u["var"] + credits * (p["texts_per_job"] * p["text_cost"] + p["ai_pm"])
                    + agent * p["agent_commission"])
        fixed_cost = (p["insurance"] + p["software"] + p["accounting"] + p["sms_number"] + p["ai_base"]
                      + (p["email_tool"] if t >= 2 else 0.0) + p["bg_check"] * hires
                      + ((p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"]) if t == 1 else 0.0))
        out["net_revenue"].append(round(net_rev, 2))
        out["variable_costs"].append(round(variable, 2))
        out["fixed_costs"].append(round(fixed_cost, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(mr["min_booked"], 2))
        out["jobs"].append(round(A_start * u["jobs"] + credits * 1.0, 2))
        log.append(dict(t=t, A=round(A_start, 2), refs=round(refs, 2), agent=round(agent, 3), out=round(outbound, 3),
                        worth=worth, sales_h=round(sales_h, 2), founder_h=round(founder_h, 2), fixed_h=round(fixed_h, 2),
                        profit=round(net_rev - variable - fixed_cost, 0)))
        A_prev = A_start + outbound + agent
    out["capital_used"] = round(p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, log, u, mr


def profit_series(out):
    return [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]


def score(out, cap=FOUNDER_CAP_H):
    pr = profit_series(out)
    y = lambda arr, k: sum(arr[12 * (k - 1):12 * k])
    res = {}
    for k in (1, 2, 3):
        res[f"Y{k}_before"] = round(y(pr, k))
        res[f"Y{k}_after"] = round(y(pr, k) - FOUNDER_RATE * y(out["founder_hours"], k))
    # diagnostic: charge every cap hour in Y1 (idle time costed at $24/h)
    res["Y1_idle_charged"] = round(res["Y1_after"] - FOUNDER_RATE * (cap * 12 - y(out["founder_hours"], 1)))
    res["Y1_hours"] = round(y(out["founder_hours"], 1), 1)
    return res


def stressed_inputs(p=P, k=0.6):
    q = dict(p); q["inflow"] = k
    return q


def markup_zero(p=P):
    q = dict(p); q["pm_parts_markup"] = 0.0; q["rep_parts_markup"] = 0.0
    return q


def base_schedule(log):
    return dict(sales_h=[r["sales_h"] for r in log], founder_h=[r["founder_h"] for r in log],
                agent=[r["agent"] / P["inflow"] for r in log])


def all_variants():
    res = {}
    # round-2 replica (must match 12,189)
    R2 = dict(P, ongoing_h_acct=0.15, visit_h=0.0, repair_h=0.0, dispute_rate=0.0, onboard_h_mech=1.0,
              agent_mgmt_h=0.5)
    o0, log0, _, _ = run(R2, horizon=12, agent_rule=False)
    res["r2_replica"] = (o0, log0)
    # F1-F5 founder realism, Y1 rule unchanged, agent ungoverned (the round-2 agent behaviour)
    o1, log1, _, _ = run(P, horizon=12, agent_rule=False)
    res["F_hours_agent_free"] = (o1, log1)
    # F1-F5 with the agent following the same payback test (FINAL candidate)
    o2, log2, _, _ = run(P, horizon=12, agent_rule=True)
    res["F_final_12m"] = (o2, log2)
    # sensitivity: sales continue when they repay within 36 months
    o3, log3, _, _ = run(P, horizon=36, agent_rule=True)
    res["F_36m"] = (o3, log3)
    # sensitivity: founder cap 30 h/month
    o4, log4, _, _ = run(P, horizon=12, cap=30.0, agent_rule=True)
    res["F_cap30"] = (o4, log4)
    # diagnostic: idle time charged, rule as if sales hours are sunk
    o5, log5, _, _ = run(P, horizon=12, agent_rule=True, idle_rule=True)
    res["F_idle_rule_diag"] = (o5, log5)
    # no-markup (full re-run, rule re-optimises)
    o6, log6, _, _ = run(markup_zero(P), horizon=12, agent_rule=True)
    res["F_no_markup"] = (o6, log6)
    return res


if __name__ == "__main__":
    res = all_variants()
    final = "F_final_12m"
    o_f, log_f = res[final]
    sched = base_schedule(log_f)
    # like-for-like stress: inflows x0.6, base founder hours and sales schedule kept
    o_s, _, _, _ = run(stressed_inputs(P, 0.6), horizon=12, agent_rule=True, fixed=dict(
        sales_h=sched["sales_h"], founder_h=sched["founder_h"], agent=sched["agent"]))
    # fixed-schedule no-markup (diagnostic): same hours and schedule as base, markups zero
    o_nm_fixed, _, _, _ = run(markup_zero(P), horizon=12, agent_rule=True, fixed=dict(
        sales_h=sched["sales_h"], founder_h=sched["founder_h"], agent=sched["agent"]))
    summary = {}
    for name, (o, _) in res.items():
        summary[name] = score(o, cap=30.0 if name == "F_cap30" else FOUNDER_CAP_H)
    summary["stress_like_for_like"] = score(o_s)
    summary["no_markup_fixed_schedule"] = score(o_nm_fixed)
    for name, s in summary.items():
        print(f"{name:26s}", json.dumps(s))
    print("stress_Y1 (like-for-like):", score(o_s)["Y1_after"])
    print("no_markup_Y1 (full re-run):", score(res["F_no_markup"][0])["Y1_after"])
    print("no_markup_Y1 (fixed schedule):", score(o_nm_fixed)["Y1_after"])
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(o_f, f)
    print("wrote", os.path.join(HERE, "result.json"))
    print("final log (first 12 months):")
    for r in log_f[:12]:
        print(r)
    print("final months 13-36 sales_h and agent:", [(r["t"], r["sales_h"], r["agent"]) for r in log_f[12:]][:6])
