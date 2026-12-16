"""fleet: recurring-contract fleet maintenance brokerage, Houston. Self-contained.

Run:  python3 -u model.py            -> writes result.json next to this file
      python3 -u model.py --sens     -> prints a small sensitivity table (not written to result.json)

Unit of account: one fleet account (a small business or property manager) with VANS vehicles.
Visits are batched: all due vans of one account are serviced in one yard visit on a fixed schedule.
Labels: [S] = sourced (link in notes.md), [A] = assumed. Everything else is arithmetic.
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
FOUNDER_RATE = 24.0                  # $/h, from evaluate.py
FOUNDER_CAP_H = 43.0                 # [S] brief limit 10 h/week = 43.33 h/month; 43.0 leaves slack
MECH_FLOOR = 45.0                    # [S] brief

P = dict(
    # --- fleet shape and visit schedule ---
    vans=6,                          # [A] average vans per account (range 3-15)
    pm_per_van_yr=4,                 # [A] quarterly preventive visit per van
    rep_per_van_yr=0.5,              # [A] one repair ticket per two vans per year
    rep_drive_per_job=0.25,          # [A] 50% of repairs need a separate yard trip at 0.5 h
    drive_per_visit=0.5,             # [A] drive + setup per yard visit (batch of account vans)
    handle_per_van=0.1,              # [A] walk-round, paperwork per van
    # --- prices billed to account ---
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0,      # oil/filter/inspection; labour per v2 ($65 oil), parts [A]
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0, rep_parts=180.0, # labour $100/h x 1.9 h [A]; v2 used $165, which fails the floor at 85% fill; parts per v2 incl tax [A]
    acct_fee=35.0,                   # [A] platform + scheduling fee per account per month
    split=0.70,                      # mechanic share of labour, inside brief's 65-75%
    fill=0.85,                       # [A] share of booked mechanic time that is real work (scheduling design)
    mech_cap_h=60.0,                 # [A] booked hours per 1099 mechanic per month (~15 h/week)
    # --- variable costs ---
    ach_pct=0.008, ach_cap=5.0,      # [A] ACH rate and cap, Stripe-style; not re-verified (stripe.com unreachable this session)
    refund_pct=0.01,                 # [A] refund/dispute reserve
    texts_per_job=3, text_cost=0.05, # [A]
    ai_pm=0.05, ai_rep=0.10,         # [A] AI usage per job
    churn_yr=0.15,                   # [A] annual account churn
    ref_per_acct_yr=0.25,            # [A] referrals converting per account per year
    # --- founder time ---
    base_admin_h=4.0,                # [A]
    setup_h={1: 16.0, 2: 8.0},       # [A] LLC, booking page, scheduler config; automation build
    ongoing_h_acct=0.15,             # [A] per account per month, automated scheduling/invoicing, exceptions only
    ops_h_mech=0.5,                  # [A] per mechanic head per month
    onboard_h_mech=1.0,              # [A] per new mechanic
    onboard_h_acct=1.0,              # [A] per outbound account (self-serve form + 20-min kickoff)
    onboard_h_ref=0.75,              # [A] per referred account
    eps_manual=0.08,                 # [A] accounts signed per sales hour, manual calls/visits (~12.5 h/account)
    eps_auto=0.12,                   # [A] from month 3, AI-drafted email + follow-up sequences (~8 h/account)
    auto_start=3,
    market=150.0,                    # [A] outbound accounts reachable; saturation factor 1 - cum/market
    # --- fixed monthly costs ---
    insurance=95.0,                  # [A] general liability, mobile auto-service, Houston
    software=99.0,                   # [A] scheduling + invoicing
    accounting=30.0,                 # [A]
    sms_number=10.0,                 # [A]
    email_tool=49.0,                 # [A] from month 2
    ai_base=20.0,                    # [A]
    bg_check=35.0,                   # [A] per new mechanic
    # --- one-off setup (month 1) ---
    llc=300.0,                       # [S] Texas SOS Form 205 instructions, certificate of formation $300: https://www.sos.state.tx.us/corp/instructions/205.shtml
    booking_site=150.0,              # [A]
    branding=150.0,                  # [A] flyers, door hangers, vehicle-decal-free print run
    domain_listing=20.0,             # [A]
)


def unit(p):
    """Per account-month economics at steady state (all $ per account per month)."""
    pm_jobs = p["vans"] * p["pm_per_van_yr"] / 12
    rep_jobs = p["vans"] * p["rep_per_van_yr"] / 12
    visits = p["pm_per_van_yr"] / 12 * 1.0          # one batched PM visit per quarter per account
    pm_bill = p["pm_labour"] + p["pm_fee"] + p["pm_parts"]
    rep_bill = p["rep_labour"] + p["rep_fee"] + p["rep_parts"]
    billing = pm_jobs * pm_bill + rep_jobs * rep_bill + p["acct_fee"]
    parts = pm_jobs * p["pm_parts"] + rep_jobs * p["rep_parts"]
    payout = p["split"] * (pm_jobs * p["pm_labour"] + rep_jobs * p["rep_labour"])
    net_rev = billing - payout - parts
    hours = (pm_jobs * (p["pm_labour_h"] + p["handle_per_van"]) + rep_jobs * (p["rep_labour_h"] + p["handle_per_van"])
             + visits * p["drive_per_visit"] + rep_jobs * p["rep_drive_per_job"])
    var = (min(p["ach_pct"] * billing, p["ach_cap"])
           + p["refund_pct"] * billing
           + (pm_jobs + rep_jobs) * p["texts_per_job"] * p["text_cost"]
           + pm_jobs * p["ai_pm"] + rep_jobs * p["ai_rep"])
    return dict(pm_jobs=pm_jobs, rep_jobs=rep_jobs, billing=billing, parts=parts, payout=payout,
                net_rev=net_rev, hours=hours, var=var, jobs=pm_jobs + rep_jobs)


def mech_rates(p):
    """Effective $/h per job type, brief definition (payout / (labour + travel)), and the stricter
    booked-time version (times fill). mechanic_min_rate reports the stricter one."""
    pm_h = p["pm_labour_h"] + p["handle_per_van"] + p["drive_per_visit"] / p["vans"]
    rep_h = p["rep_labour_h"] + p["handle_per_van"] + p["rep_drive_per_job"]
    pm = p["split"] * p["pm_labour"] / pm_h
    rep = p["split"] * p["rep_labour"] / rep_h
    return dict(pm_brief=pm, rep_brief=rep, pm_booked=pm * p["fill"], rep_booked=rep * p["fill"],
                min_brief=min(pm, rep), min_booked=min(pm, rep) * p["fill"])


def run(p=P):
    u = unit(p)
    mr = mech_rates(p)
    monthly_churn = 1 - (1 - p["churn_yr"]) ** (1 / 12)
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours",
                           "mechanic_min_rate", "jobs")}
    A_prev = 0.0
    cum_out = 0.0
    heads = 0
    log = []
    for t in range(1, M + 1):
        A_surv = A_prev * (1 - monthly_churn)
        referrals = A_prev * p["ref_per_acct_yr"] / 12        # conversions this month
        A_start = A_surv + referrals                           # accounts billing this month
        # mechanics: integer heads for onboarding cost; work is fractional FTE at fill
        need_heads = math.ceil(A_start * u["hours"] / p["fill"] / p["mech_cap_h"] - 1e-9) if A_start > 0 else 0
        hires = max(0, need_heads - heads)
        heads = max(heads, need_heads)
        # founder hours that are not sales
        setup = p["setup_h"].get(t, 0.0)
        fixed_h = (p["base_admin_h"] + setup + p["ops_h_mech"] * heads + p["onboard_h_mech"] * hires
                   + p["ongoing_h_acct"] * A_start + p["onboard_h_ref"] * referrals)
        avail = max(0.0, FOUNDER_CAP_H - fixed_h)
        eps = p["eps_manual"] if t < p["auto_start"] else p["eps_auto"]
        eps *= max(0.0, 1 - cum_out / p["market"])
        sales_h = avail / (1 + p["onboard_h_acct"] * eps)     # sales hours + onboarding of the accounts they sign
        outbound = sales_h * eps
        cum_out += outbound
        founder_h = fixed_h + sales_h + p["onboard_h_acct"] * outbound
        assert founder_h <= FOUNDER_CAP_H + 1e-6, founder_h

        net_rev = A_start * u["net_rev"]
        credits = referrals * (p["pm_labour"] + p["pm_fee"] + p["pm_parts"])   # free PM for each referrer
        variable = A_start * u["var"] + credits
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
                        heads=heads, sales_h=round(sales_h, 1), founder_h=round(founder_h, 1),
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
    if "--sens" in sys.argv:
        print("unit per account-month:", {k: round(v, 2) for k, v in u.items()})
        print("mech rates brief:", {k: round(v, 1) for k, v in mr.items()})
        for key, vals in [("eps_manual", [0.04, 0.06, 0.08]), ("eps_auto", [0.06, 0.09, 0.12]),
                          ("vans", [3, 6, 10]), ("acct_fee", [25, 35, 49]), ("churn_yr", [0.10, 0.15, 0.30])]:
            for v in vals:
                q = dict(P); q[key] = v
                o, _, _, _ = run(q)
                y1, pre, _ = score(o)
                print(f"{key}={v}: Y1 after founder {y1}, before founder {pre}")
        sys.exit(0)
    y1, pre, profit = score(out)
    for row in log[:14]:
        print(row)
    print("Y1 profit before founder", pre, "after founder", y1)
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(out, f)
    print("wrote", os.path.join(HERE, "result.json"))
