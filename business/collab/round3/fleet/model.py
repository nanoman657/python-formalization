"""fleet (round 3, customer-base challenge): recurring fleet-maintenance brokerage, Houston. Self-contained.

Round-3 changes (customer engine only): vans 6->4 [A], churn 15%->20% [S-range, A-point], market pool
150->1500 [A, derived], stress is like-for-like (inflows x0.6, sales hours and founder hours held to base).
Run:  python3 -u model.py --grid  (sweep vans x churn, fee, pool)   python3 -u model.py --stress   python3 -u model.py --nomarkup

(round 2 header follows)

Run:  python3 -u model.py            -> writes result.json next to this file, prints Y1 and stress
      python3 -u model.py --stress   -> prints Y1 after founder with inflows x0.6 (not written)

Built on round-1 fleet (quarterly PM contracts, batched yard visits, founder-run sales).
Changes from fleet, each tied to a Y1 effect:
  1. Y1 sales timing: a founder sales hour is only used when its return inside the Y1 window beats $24/h.
     Idle hours cost nothing in the score, so late-year selling that cannot pay back inside Y1 stops.
  2. Commission-only sales agents (1099, paid per signed account): converts $75 of cash into an account
     instead of ~13 founder hours (about $324). Starts month 4. Rate is ASSUMED.
  3. Free-visit referral credit costs the mechanic payout plus parts, not the full bill (fleet charged the
     $112 billing, but the visit's real cost is payout $45.50 plus parts $35).
  4. Parts markup on PM parts (13%, lean round 1) and on repair parts (25%, below repair round 1's 40%).
  Dropped: membership prepay (negative in its own base, -$2,643), repair diagnosis-first (its own base is
  positive, +$794, but it rests on 40 organic requests a month and fails at 25), free-tier software (unverified
  tier; saves about $50/mo), and the LLC is kept (see notes.md).
Labels: [S] sourced (link in notes.md), [A] assumed. All demand, channel and price inputs are [A].
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
FOUNDER_RATE = 24.0                  # $/h, evaluate.py
FOUNDER_CAP_H = 43.0                 # 10 h/week = 43.33 h/month; 43.0 keeps slack
MECH_FLOOR = 45.0                    # [S] brief

P = dict(
    # --- fleet shape and visit schedule (round-1 fleet values) ---
    vans=4,                          # [A] vans per fleet account (round 2: 6). No sourced 2-50 average found; see notes.md
    pm_per_van_yr=4,                 # [A] quarterly preventive visit per van
    rep_per_van_yr=0.5,              # [A] repair tickets per van per year
    rep_drive_per_job=0.25,          # [A] share of repairs needing an extra yard trip, x0.5 h
    drive_per_visit=0.5,             # [A] drive + setup per batched yard visit
    handle_per_van=0.1,              # [A] walk-round and paperwork per van
    # --- prices billed to the account ---
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0, pm_parts=35.0,       # oil/filter/inspection; labour per v2 [A]
    pm_parts_markup=0.13,            # [A] lean round 1 markup on oil and filter
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0, rep_parts=180.0, # labour $100/h [A]; parts per v2 incl. tax [A]
    rep_parts_markup=0.25,           # [A] below repair round 1's 40%
    acct_fee=35.0,                   # [A] platform and scheduling fee per account per month
    split=0.70,                      # mechanic share of labour (brief 65-75%)
    fill=0.85,                       # [A] share of booked mechanic time that is real work
    mech_cap_h=60.0,                 # [A] booked hours per 1099 mechanic per month
    # --- variable costs ---
    ach_pct=0.008, ach_cap=5.0,      # [A] ACH rate and cap; not re-verified
    refund_pct=0.01,                 # [A] refund and dispute reserve
    texts_per_job=3, text_cost=0.05, # [A]
    ai_pm=0.05, ai_rep=0.10,         # [A] AI usage per job
    churn_yr=0.20,                   # [A] annual account churn (round 2: 0.15). Range 15-31%, see notes.md
    ref_per_acct_yr=0.25,            # [A] customer referrals converting per account per year (INFLOW)
    # --- founder time ---
    base_admin_h=4.0,                # [A]
    setup_h={1: 16.0, 2: 8.0},       # [A] booking page, scheduler, LLC paperwork
    ongoing_h_acct=0.15,             # [A] per account per month
    ops_h_mech=0.5,                  # [A] per mechanic head per month
    onboard_h_mech=1.0,              # [A] per new mechanic
    onboard_h_acct=1.0,              # [A] kickoff per new account (any channel)
    onboard_h_ref=0.75,              # [A] per referred account
    eps_manual=0.08,                 # [A] accounts per founder sales hour, manual (round 1 fleet)
    eps_auto=0.12,                   # [A] from month 3, AI-drafted outreach (round 1 fleet)
    auto_start=3,
    market=1500.0,                   # [A] reachable outbound pool (round 2: 150); saturation 1 - cum/market
    # --- commission agents (new, assumed) ---
    agent_rate=0.4,                  # [A] accounts per month from one commission-only agent (INFLOW)
    agent_start=4,                   # [A] month the agent starts
    agent_commission=75.0,           # [A] paid per signed account, at signing
    agent_mgmt_h=0.5,                # [A] founder hours per month managing the agent
    # --- fixed monthly costs ---
    insurance=95.0,                  # [A] general liability, mobile auto service, Houston
    software=99.0,                   # [A] scheduling plus invoicing
    accounting=30.0,                 # [A]
    sms_number=10.0,                 # [A]
    email_tool=49.0,                 # [A] from month 2
    ai_base=20.0,                    # [A]
    bg_check=35.0,                   # [A] per new mechanic
    # --- one-off setup (month 1) ---
    llc=300.0,                       # [S] Texas SOS Form 205 instructions: https://www.sos.state.tx.us/corp/instructions/205.shtml
    booking_site=150.0,              # [A]
    branding=150.0,                  # [A]
    domain_listing=20.0,             # [A]
    # --- sensitivity / stress ---
    inflow=1.0,                      # multiplies every new-account, new-member and referral inflow (stress only)
    markup_on=1.0,                   # 0 for the no-markup run (parts billed at cost)
)


def unit(p):
    """Steady-state economics per account-month."""
    pm_jobs = p["vans"] * p["pm_per_van_yr"] / 12
    rep_jobs = p["vans"] * p["rep_per_van_yr"] / 12
    visits = p["pm_per_van_yr"] / 12
    pm_parts_billed = p["pm_parts"] * (1 + p["pm_parts_markup"] * p["markup_on"])
    rep_parts_billed = p["rep_parts"] * (1 + p["rep_parts_markup"] * p["markup_on"])
    pm_bill = p["pm_labour"] + p["pm_fee"] + pm_parts_billed
    rep_bill = p["rep_labour"] + p["rep_fee"] + rep_parts_billed
    billing = pm_jobs * pm_bill + rep_jobs * rep_bill + p["acct_fee"]
    parts = pm_jobs * p["pm_parts"] + rep_jobs * p["rep_parts"]          # pass-through at cost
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


def run(p=P, schedule=None, yield_mult=1.0):
    """schedule: optional dict(sales_h, founder_h) from a base run. When given (like-for-like stress), the
    sales hours and founder hours are held to that schedule and only the yield per hour and inflows change."""
    u = unit(p)
    mr = mech_rates(p)
    mch = 1 - (1 - p["churn_yr"]) ** (1 / 12)
    # per-account contribution per month, after variable costs and ongoing founder time (Y1 value)
    contrib_mo = u["net_rev"] - u["var"] - p["ongoing_h_acct"] * FOUNDER_RATE
    out = {k: [] for k in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs")}
    log = []
    rec_sales, rec_founder, rec_worth = [], [], []
    A_prev = 0.0          # accounts billing last month (incl. accounts signed last month)
    cum_out = 0.0
    heads = 0
    for t in range(1, M + 1):
        A_surv = A_prev * (1 - mch)
        infl = (yield_mult if schedule is not None else p["inflow"])
        refs = A_prev * p["ref_per_acct_yr"] / 12 * infl        # referred accounts this month
        agent = p["agent_rate"] * infl if t >= p["agent_start"] else 0.0   # agent-signed, bill next month
        A_start = A_surv + refs                                         # billing this month
        # the referrer's free PM visit (one per referred account) is a visit with no billing
        credits = refs
        credit_h = p["pm_labour_h"] + p["handle_per_van"]              # hours of one free referral visit
        need_heads = math.ceil((A_start * u["hours"] + credits * credit_h) / p["fill"] / p["mech_cap_h"] - 1e-9) if A_start > 0 else 0
        hires = max(0, need_heads - heads)
        heads = max(heads, need_heads)

        setup = p["setup_h"].get(t, 0.0)
        agent_on = t >= p["agent_start"]
        fixed_h = (p["base_admin_h"] + setup + p["ops_h_mech"] * heads + p["onboard_h_mech"] * hires
                   + p["ongoing_h_acct"] * A_start + p["onboard_h_ref"] * refs
                   + p["onboard_h_acct"] * agent + (p["agent_mgmt_h"] if agent_on else 0.0))
        avail = max(0.0, FOUNDER_CAP_H - fixed_h)

        eps = p["eps_manual"] if t < p["auto_start"] else p["eps_auto"]
        eps *= (1.0 if schedule is not None else p["inflow"]) * max(0.0, 1 - cum_out / p["market"])
        # Y1 value of one account signed this month: billed for the remaining months of Y1, net of its
        # founder onboarding hour. Sell only if an hour of sales returns more than $24 inside Y1.
        R = M_Y1 - t
        survive = sum((1 - mch) ** k for k in range(1, R + 1))
        val_acct = contrib_mo * survive - p["onboard_h_acct"] * FOUNDER_RATE
        worth = eps * val_acct > FOUNDER_RATE if eps > 0 else False
        if schedule is not None:
            sales_h = schedule["sales_h"][t - 1]
            outbound = sales_h * eps * yield_mult
            founder_h = schedule["founder_h"][t - 1]
            worth = schedule["worth"][t - 1]
        else:
            if worth:
                sales_h = avail / (1 + p["onboard_h_acct"] * eps)
                outbound = sales_h * eps
            else:
                sales_h = 0.0
                outbound = 0.0
            founder_h = fixed_h + sales_h + p["onboard_h_acct"] * outbound
            assert founder_h <= FOUNDER_CAP_H + 1e-6, founder_h
        cum_out += outbound + agent
        rec_sales.append(sales_h); rec_founder.append(founder_h); rec_worth.append(worth)

        net_rev = A_start * u["net_rev"] - credits * (u["pm_payout"] + u["pm_parts"])
        variable = (A_start * u["var"] + credits * (p["texts_per_job"] * p["text_cost"] + p["ai_pm"])
                    + agent * p["agent_commission"])
        fixed = (p["insurance"] + p["software"] + p["accounting"] + p["sms_number"] + p["ai_base"]
                 + (p["email_tool"] if t >= 2 else 0.0) + p["bg_check"] * hires
                 + ((p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"]) if t == 1 else 0.0))
        out["net_revenue"].append(round(net_rev, 2))
        out["variable_costs"].append(round(variable, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(mr["min_booked"], 2))
        out["jobs"].append(round(A_start * u["jobs"] + credits * 1.0, 2))
        log.append(dict(t=t, A=round(A_start, 2), refs=round(refs, 2), agent=round(agent, 2), out=round(outbound, 2),
                        worth=worth, sales_h=round(sales_h, 1), founder_h=round(founder_h, 1),
                        profit=round(net_rev - variable - fixed, 0)))
        A_prev = A_start + outbound + agent
    out["_schedule"] = dict(sales_h=rec_sales, founder_h=rec_founder, worth=rec_worth)
    out["capital_used"] = round(p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    return out, log, u, mr


M_Y1 = 12


def score(out):
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    y1 = sum(profit[:12]) - FOUNDER_RATE * sum(out["founder_hours"][:12])
    return round(y1), round(sum(profit[:12])), profit


def stressed(k=0.6):
    q = dict(P)
    q["inflow"] = k
    return q


def like_for_like(k=0.6, p=P):
    """Round-3 stress: inflows x k, founder hours and sales schedule held at the base values."""
    base, _, _, _ = run(p)
    st, _, _, _ = run(p, schedule=base["_schedule"], yield_mult=k)
    return base, st


if __name__ == "__main__":
    if "--stress" in sys.argv:
        base, st = like_for_like(0.6)
        print("stress_Y1:", score(st)[0], "before founder:", score(st)[1])
        sys.exit(0)
    if "--nomarkup" in sys.argv:
        q = dict(P); q["markup_on"] = 0.0
        o, _, _, _ = run(q)
        print("no_markup_Y1:", score(o)[0], "before founder:", score(o)[1])
        sys.exit(0)
    out, log, u, mr = run()
    for row in log[:12]:
        print(row)
    y1, pre, profit = score(out)
    print("Y1 profit before founder", pre, "after founder", y1)
    base, st = like_for_like(0.6)
    print("stress_Y1 (like-for-like):", score(st)[0])
    q = dict(P); q["markup_on"] = 0.0
    print("no_markup_Y1:", score(run(q)[0])[0])
    out_clean = {k: v for k, v in out.items() if not k.startswith("_")}
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(out_clean, f)
    print("wrote", os.path.join(HERE, "result.json"))
