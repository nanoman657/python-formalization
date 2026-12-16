"""robust: round-2 fleet-maintenance brokerage, Houston. Self-contained (no imports from round1).

Starts from round-1 "fleet" (recurring PM contracts, batched yard visits, 1099 mechanics).
Robustness changes:
  1. Sales are a Year-1 investment decision, not a fixed 43 h/month. In each month the founder
     sells only if an account signed that month repays its founder hours at $24/h inside Year 1
     (score is Year 1). When conversion is weak the founder sells less and keeps the hours.
  2. Stress is applied to inflow only (outbound signings and referrals x MULT). Founder hours
     are not scaled, so the stress shows the cost of time spent on weaker sales.
  3. Account fee stays at $35 (fleet used $35; no price rise assumed). Mechanic split 70%:
     at 65% the booked floor is about $46.6, a 1.6 $/h margin, which fails with small fill changes.

Run:  python3 -u model.py                 -> writes result.json (base) next to this file
      python3 -u model.py --stress        -> prints stress results (adaptive policy and fixed policy)
Labels: [S] = sourced (see notes.md), [A] = assumed.
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
FOUNDER_RATE = 24.0                  # $/h, from evaluate.py
FOUNDER_CAP_H = 43.0                 # [S] brief: 10 h/week = 43.33 h/month; 43.0 leaves slack
MECH_FLOOR = 45.0                    # [S] brief
INFLOW_MULT = 1.0                    # stress: 0.6 multiplies new-account and referral inflow

P = dict(
    vans=8,                          # [A] vans per fleet account (round 1 used 6; 8 chosen, see effort_exp)
    vans_ref=6,                      # [A] account size at which the sales-effort inputs below were set
    effort_exp=0.5,                  # [A] sales hours per signing scale as (vans/vans_ref)^effort_exp; 0 = size-blind, 1 = linear
    pm_per_van_yr=4,                 # [A] quarterly PM visit per van
    rep_per_van_yr=0.5,              # [A] repair ticket per two vans per year
    rep_drive_per_job=0.25,          # [A] 50% of repairs need a separate yard trip at 0.5 h
    drive_per_visit=0.5,             # [A] drive + setup per batched yard visit
    handle_per_van=0.1,              # [A] walk-round, paperwork per van
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0,       # labour $65 per round-1 v2 [carried], rest [A]
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0, rep_parts=180.0, # $100/h x 1.9 h [A]; parts per round-1 v2 [carried]
    acct_fee=35.0,                   # [A] platform + scheduling fee per account per month
    split=0.70,                      # mechanic share of labour, inside brief range 65-75%
    fill=0.85,                       # [A] share of booked mechanic time that is real work
    mech_cap_h=60.0,                 # [A] booked hours per 1099 mechanic per month
    ach_pct=0.008, ach_cap=5.0,      # [A] ACH rate and cap (not re-verified)
    refund_pct=0.01,                 # [A] refund/dispute reserve
    texts_per_job=3, text_cost=0.05, # [A]
    ai_pm=0.05, ai_rep=0.10,         # [A] AI usage per job
    churn_yr=0.15,                   # [A] annual account churn
    ref_per_acct_yr=0.25,            # [A] referrals converting per account per year (inflow)
    base_admin_h=4.0,                # [A]
    setup_h={1: 16.0, 2: 8.0},       # [A] LLC, booking page, scheduler config
    ongoing_h_acct=0.15,             # [A] per account per month, automated scheduling/invoicing
    ops_h_mech=0.5,                  # [A] per mechanic head per month
    onboard_h_mech=1.0,              # [A] per new mechanic
    onboard_h_acct=1.0,              # [A] per outbound account
    onboard_h_ref=0.75,              # [A] per referred account
    eps_manual=0.08,                 # [A] accounts signed per founder sales hour at vans_ref, months 1-2
    eps_auto=0.12,                   # [A] from month 3, AI-drafted email + follow-up sequences
    auto_start=3,
    market=150.0,                    # [A] outbound accounts reachable; saturation 1 - cum/market
    insurance=95.0,                  # [A] general liability, mobile auto-service, Houston
    software=99.0,                   # [A] scheduling + invoicing
    accounting=30.0,                 # [A]
    sms_number=10.0,                 # [A]
    email_tool=0.0,                  # dropped (round 1 fleet: $49 from month 2); scheduler sends confirmations and reminders
    ai_base=20.0,                    # [A]
    bg_check=35.0,                   # [A] per new mechanic
    llc=300.0,                       # [S] Texas SOS Form 205 instructions, certificate of formation $300: https://www.sos.state.tx.us/corp/instructions/205.shtml
    booking_site=150.0,              # [A]
    branding=150.0,                  # [A]
    domain_listing=20.0,             # [A]
)


def unit(p):
    """Per account-month economics at steady state ($ per account per month)."""
    pm_jobs = p["vans"] * p["pm_per_van_yr"] / 12
    rep_jobs = p["vans"] * p["rep_per_van_yr"] / 12
    visits = p["pm_per_van_yr"] / 12                   # one batched PM visit per quarter
    pm_bill = p["pm_labour"] + p["pm_fee"] + p["pm_parts"]
    rep_bill = p["rep_labour"] + p["rep_fee"] + p["rep_parts"]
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
                net_rev=net_rev, hours=hours, var=var, jobs=pm_jobs + rep_jobs)


def mech_rates(p):
    """Effective $/h per job type. Brief: payout / (labour + travel). Booked version times fill."""
    pm_h = p["pm_labour_h"] + p["handle_per_van"] + p["drive_per_visit"] / p["vans"]
    rep_h = p["rep_labour_h"] + p["handle_per_van"] + p["rep_drive_per_job"]
    pm = p["split"] * p["pm_labour"] / pm_h
    rep = p["split"] * p["rep_labour"] / rep_h
    return dict(pm_brief=pm, rep_brief=rep, pm_booked=pm * p["fill"], rep_booked=rep * p["fill"],
                min_brief=min(pm, rep), min_booked=min(pm, rep) * p["fill"])


def run(p=P, mult=INFLOW_MULT, adaptive=True):
    """mult scales inflow (outbound signings and referrals). adaptive=True: the founder sees the realised
    conversion and sells only when an account signed this month repays its founder hours inside Year 1."""
    u = unit(p)
    mr = mech_rates(p)
    mc = 1 - (1 - p["churn_yr"]) ** (1 / 12)          # monthly churn
    ongoing_cost = p["ongoing_h_acct"] * FOUNDER_RATE  # founder $ per billing account-month
    c_acct = u["net_rev"] - u["var"] - ongoing_cost    # contribution per billing account-month
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                           "mechanic_min_rate", "jobs")}
    log = []
    A_prev = 0.0
    cum_out = 0.0
    heads = 0
    for t in range(1, M + 1):
        A_surv = A_prev * (1 - mc)
        referrals = A_prev * p["ref_per_acct_yr"] / 12 * mult      # referral inflow, stressed
        A_start = A_surv + referrals
        need_heads = math.ceil(A_start * u["hours"] / p["fill"] / p["mech_cap_h"] - 1e-9) if A_start > 0 else 0
        hires = max(0, need_heads - heads)
        heads = max(heads, need_heads)
        setup = p["setup_h"].get(t, 0.0)
        fixed_h = (p["base_admin_h"] + setup + p["ops_h_mech"] * heads + p["onboard_h_mech"] * hires
                   + p["ongoing_h_acct"] * A_start + p["onboard_h_ref"] * referrals)
        avail = max(0.0, FOUNDER_CAP_H - fixed_h)
        eps_base = p["eps_manual"] if t < p["auto_start"] else p["eps_auto"]
        eps_base = eps_base / (p["vans"] / p["vans_ref"]) ** p["effort_exp"]   # bigger fleet = more effort per signing
        sat = max(0.0, 1 - cum_out / p["market"])
        eps_real = eps_base * sat * mult                          # realised signings per sales hour
        # Year-1 payback test for one signing this month: billing months left in Year 1, churned
        n_left = 12 - t
        surv_sum = sum((1 - mc) ** j for j in range(1, n_left + 1))
        value_per_acct = c_acct * surv_sum
        cost_per_acct = FOUNDER_RATE * (1.0 / eps_real + p["onboard_h_acct"]) if eps_real > 0 else math.inf
        # adaptive: sell only when the signing pays back inside Year 1; fixed policy: always sell
        sell = (value_per_acct > cost_per_acct) if adaptive else True
        sales_h = avail / (1 + p["onboard_h_acct"] * eps_real) if (sell and eps_real > 0) else 0.0
        outbound = sales_h * eps_real
        cum_out += outbound
        founder_h = fixed_h + sales_h + p["onboard_h_acct"] * outbound
        assert founder_h <= FOUNDER_CAP_H + 1e-6, founder_h

        net_rev = A_start * u["net_rev"]
        # one free PM visit per referral forgoes that visit's billing (round-1 fleet convention)
        credit_billing = p["pm_labour"] + p["pm_fee"] + p["pm_parts"]
        variable = A_start * u["var"] + referrals * credit_billing
        fixed = (p["insurance"] + p["software"] + p["accounting"] + p["sms_number"] + p["ai_base"]
                 + (p["email_tool"] if t >= 2 else 0.0) + p["bg_check"] * hires
                 + ((p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"]) if t == 1 else 0.0))
        out["net_revenue"].append(round(net_rev, 2))
        out["variable_costs"].append(round(variable, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(mr["min_booked"], 2))
        out["jobs"].append(round(A_start * u["jobs"], 2))
        log.append(dict(t=t, A=round(A_start, 1), out=round(outbound, 2), ref=round(referrals, 2),
                        heads=heads, sell=sell, sales_h=round(sales_h, 1), founder_h=round(founder_h, 1),
                        profit=round(net_rev - variable - fixed, 0)))
        A_prev = A_start + outbound
    out["capital_used"] = round(p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, log, u, mr


def score(out):
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    y1 = sum(profit[:12]) - FOUNDER_RATE * sum(out["founder_hours"][:12])
    return round(y1), round(sum(profit[:12])), profit


if __name__ == "__main__":
    out, log, u, mr = run()
    y1, pre, profit = score(out)
    if "--stress" in sys.argv:
        o2, _, _, _ = run(mult=0.6, adaptive=True)
        s_ad = score(o2)[0]
        o3, _, _, _ = run(mult=0.6, adaptive=False)
        s_fx = score(o3)[0]
        print(f"stress_Y1 adaptive={s_ad}  stress_Y1 fixed-policy={s_fx}")
        sys.exit(0)
    for row in log[:14]:
        print(row)
    print("unit:", {k: round(v, 2) for k, v in u.items()})
    print("mech rates:", {k: round(v, 1) for k, v in mr.items()})
    print("Y1 profit before founder", pre, "after founder", y1)
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(out, f)
    print("wrote", os.path.join(HERE, "result.json"))
