"""parts (round 3): round-2 'free' model with the parts layer rebuilt. Self-contained.

Run:  python3 -u model.py                 -> writes result.json next to this file, prints checks
      python3 -u model.py --stress        -> stress_Y1 (new-customer, agent and referral inflows x0.6,
                                             sales schedule and founder hours held at base)
      python3 -u model.py --no-markup     -> Y1 after founder with pm and repair parts markups set to 0
      python3 -u sweep.py                 -> score across markups and leakage assumptions

Parts layer, what changed from round-2 free (see notes.md for the challenge table):
  * Markup and gross margin are kept separate. markup m = (price - cost) / cost; gross margin = m / (1 + m).
    The baseline 13% and 25% are markups on cost (margins 11.5% and 20%).
  * Parts cost is pre-tax. Texas sales tax (8.25%, Houston) is charged on parts and passed through to the
    Comptroller, so it is excluded from net_revenue. The platform is the seller of record for parts, so it
    needs a sales-tax permit (no fee) and a filing cost, modelled as a fixed monthly cost.
  * Customer-supplied leakage: a share leak = min(cap, leak_a * markup) of parts jobs go to the customer,
    who buys the part elsewhere. Those jobs lose both the parts cost and the parts markup. leak_a is ASSUMED.
  * Wrong-part / misdiagnosis rework: a rate per job. Each event costs one replacement part, a loss on the
    wrong part (non-returnable share, plus restocking fee on the returnable share), and a paid re-visit.
  * Mechanic parts pickup: 0.15 h per repair job (travel to buy the part); it counts in the $45/h floor.
  * Parts paid by card at job completion (card fee on parts); the alternative 'ach' leaves a one-month parts
    float that is not in the scorer (its cash check is reported separately).
Labels: [S] sourced, [A] assumed. Sources in notes.md.
"""
import json, math, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
M = 36
M_Y1 = 12
FOUNDER_RATE = 24.0                  # $/h, evaluate.py
FOUNDER_CAP_H = 43.0                 # 10 h/week = 43.33 h/month; 43.0 keeps slack
MECH_FLOOR = 45.0                    # [S] brief
CAPITAL = 2000.0

P = dict(
    # --- fleet shape and visit schedule (round-2 free, unchanged) ---
    vans=6, pm_per_van_yr=4, rep_per_van_yr=0.5, rep_drive_per_job=0.25, drive_per_visit=0.5, handle_per_van=0.1,
    # --- prices billed to the account ---
    pm_labour=65.0, pm_labour_h=0.5, pm_fee=12.0,
    rep_labour=190.0, rep_labour_h=1.9, rep_fee=20.0,
    acct_fee=35.0,                   # [A]
    split=0.70,                      # mechanic share of labour (brief 65-75%)
    fill=0.85, mech_cap_h=60.0,      # [A]
    # --- parts layer (the area of this round) ---
    pm_parts=35.0,                   # [A] oil and filter, pre-tax COST to the platform (round-1 lean / v2 retail)
    rep_parts=180.0,                 # [A] repair parts, pre-tax COST (v2 retail, not re-verified)
    pm_markup=0.30,                  # markup on cost (margin 23%); round-2 was 13% (margin 11.5%)
    rep_markup=0.30,                 # markup on cost (margin 23%); round-2 was 25% (margin 20%)
    leak_a=1.0,                      # [A] share of parts jobs lost to customer-supplied parts per unit markup
    leak_cap=0.9,                    # [A] ceiling on leakage
    tax_rate=0.0825,                 # [S] Houston combined rate (v2); parts taxable, labour not (Comptroller Pub 94-113)
    tax_filing=10.0, tax_filing_h=0.25,  # [A] monthly sales-tax filing (software or accountant) and founder time
    parts_pay='card',               # 'card' = charged at job completion; 'ach' = billed monthly in arrears (float)
    card_pct=0.029, card_fixed=0.30, # [A] card fee on parts charges; not re-verified in this round
    tax_on_purchase=0.0,             # 1.0 = repairer cannot give a resale certificate (lump-sum invoice): tax paid on parts cost
    rework_pm=0.005, rework_rep=0.05,  # [A] wrong part or misdiagnosis rework, events per job
    rework_unrec=0.5,                # [A] share of wrong parts not returnable (electrical etc.)
    restock=0.2,                     # [A] restocking fee on returnable wrong parts (sources: 15-25%)
    rework_pay=50.0,                 # [A] mechanic pay for one re-visit (1 h at $50/h)
    rework_h=0.3,                    # [A] founder hours per rework event
    pickup_h_rep=0.15,               # [A] mechanic hours to buy a repair part on the way
    # --- other variable costs ---
    ach_pct=0.008, ach_cap=5.0,      # [A] round-2 values, not re-verified
    refund_pct=0.01,                 # [A]
    texts_per_job=3, text_cost=0.05, # [A]
    ai_pm=0.05, ai_rep=0.10,         # [A]
    churn_yr=0.15,                   # [A]
    ref_per_acct_yr=0.25,            # [A] customer referrals converting per account per year (INFLOW)
    # --- founder time ---
    base_admin_h=4.0,                # [A]
    setup_h={1: 16.0, 2: 8.0},       # [A]
    ongoing_h_acct=0.15,             # [A]
    ops_h_mech=0.5, onboard_h_mech=1.0, onboard_h_acct=1.0, onboard_h_ref=0.75,   # [A]
    eps_manual=0.08,                 # [A] accounts per founder sales hour, manual
    eps_auto=0.12, auto_start=3,     # [A]
    market=150.0,                    # [A] reachable outbound accounts
    # --- commission agents ---
    agent_rate=0.4, agent_start=4, agent_commission=75.0, agent_mgmt_h=0.5,   # [A]
    # --- fixed monthly costs ---
    insurance=95.0, software=99.0, accounting=30.0, sms_number=10.0, email_tool=49.0, ai_base=20.0, bg_check=35.0,
    # --- one-off setup (month 1) ---
    llc=300.0,                       # [S] Texas SOS Form 205 instructions
    booking_site=150.0, branding=150.0, domain_listing=20.0,   # [A]
    inflow=1.0,
)


def unit(p):
    """Steady-state economics per account-month."""
    pm_jobs = p["vans"] * p["pm_per_van_yr"] / 12
    rep_jobs = p["vans"] * p["rep_per_van_yr"] / 12
    visits = p["pm_per_van_yr"] / 12
    lk_pm = min(p["leak_cap"], p["leak_a"] * p["pm_markup"])
    lk_rep = min(p["leak_cap"], p["leak_a"] * p["rep_markup"])
    pm_C = p["pm_parts"] * (1 - lk_pm)                     # expected parts cost per pm job
    rep_C = p["rep_parts"] * (1 - lk_rep)
    pm_P = pm_C * (1 + p["pm_markup"])                     # expected parts billed per pm job (ex tax)
    rep_P = rep_C * (1 + p["rep_markup"])
    pm_bill = p["pm_labour"] + p["pm_fee"] + pm_P
    rep_bill = p["rep_labour"] + p["rep_fee"] + rep_P
    parts_billed = pm_jobs * pm_P + rep_jobs * rep_P
    billing = pm_jobs * pm_bill + rep_jobs * rep_bill + p["acct_fee"]
    parts = pm_jobs * pm_C + rep_jobs * rep_C              # pass-through at cost
    payout = p["split"] * (pm_jobs * p["pm_labour"] + rep_jobs * p["rep_labour"])
    net_rev = billing - payout - parts
    hours = (pm_jobs * (p["pm_labour_h"] + p["handle_per_van"]) + rep_jobs * (p["rep_labour_h"] + p["handle_per_van"])
             + visits * p["drive_per_visit"] + rep_jobs * (p["rep_drive_per_job"] + p["pickup_h_rep"]))
    lines = pm_jobs * (1 - lk_pm) + rep_jobs * (1 - lk_rep)   # parts charges per account-month
    card = (p["card_pct"] * parts_billed * (1 + p["tax_rate"]) + p["card_fixed"] * lines) if p["parts_pay"] == "card" else 0.0
    var = (min(p["ach_pct"] * billing, p["ach_cap"]) + p["refund_pct"] * billing
           + (pm_jobs + rep_jobs) * p["texts_per_job"] * p["text_cost"]
           + pm_jobs * p["ai_pm"] + rep_jobs * p["ai_rep"] + card
           + p["tax_on_purchase"] * p["tax_rate"] * (pm_jobs * pm_C + rep_jobs * rep_C))
    # rework: replacement part (1x cost) + unrecoverable share of wrong part + restocking on the rest + re-visit
    wl = p["rework_unrec"] * 1.0 + (1 - p["rework_unrec"]) * p["restock"]
    ev_pm = pm_jobs * p["rework_pm"]
    ev_rep = rep_jobs * p["rework_rep"]
    rework_cost = ev_pm * (p["pm_parts"] * (1 + wl) + p["rework_pay"]) + ev_rep * (p["rep_parts"] * (1 + wl) + p["rework_pay"])
    rework_h = (ev_pm + ev_rep) * p["rework_h"]
    return dict(pm_jobs=pm_jobs, rep_jobs=rep_jobs, billing=billing, parts=parts, payout=payout, net_rev=net_rev,
                hours=hours, var=var, jobs=pm_jobs + rep_jobs, pm_payout=p["split"] * p["pm_labour"],
                rework_cost=rework_cost, rework_h=rework_h, lk_pm=lk_pm, lk_rep=lk_rep,
                pm_P=pm_P, rep_P=rep_P, parts_billed=parts_billed, card=card)


def mech_rates(p):
    """$/h per job type, brief definition (payout / (labour + travel + parts pickup)), and booked (x fill)."""
    pm_h = p["pm_labour_h"] + p["handle_per_van"] + p["drive_per_visit"] / p["vans"]
    rep_h = p["rep_labour_h"] + p["handle_per_van"] + p["rep_drive_per_job"] + p["pickup_h_rep"]
    pm = p["split"] * p["pm_labour"] / pm_h
    rep = p["split"] * p["rep_labour"] / rep_h
    return dict(pm_brief=pm, rep_brief=rep, min_booked=min(pm, rep) * p["fill"])


def run(p=P, base=None, k=1.0):
    """base=None: full model, sales chosen by the Y1 timing rule. base=log from a full run with k: same
    founder hours and sales hours per month, inflows (new accounts, agents, referrals) multiplied by k."""
    u = unit(p)
    mr = mech_rates(p)
    mch = 1 - (1 - p["churn_yr"]) ** (1 / 12)
    contrib_mo = u["net_rev"] - u["rework_cost"] - u["var"] - (p["ongoing_h_acct"] + u["rework_h"]) * FOUNDER_RATE
    out = {kk: [] for kk in ("net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs")}
    log = []
    A_prev = 0.0
    cum_out = 0.0
    heads = 0
    cum_profit = 0.0
    min_cash_ach = CAPITAL
    min_cash_card = CAPITAL
    for t in range(1, M + 1):
        A_surv = A_prev * (1 - mch)
        refs = A_prev * p["ref_per_acct_yr"] / 12 * p["inflow"] * k
        agent = p["agent_rate"] * p["inflow"] * k if t >= p["agent_start"] else 0.0
        A_start = A_surv + refs
        credits = refs
        credit_h = p["pm_labour_h"] + p["handle_per_van"]
        need_heads = (math.ceil((A_start * u["hours"] + credits * credit_h) / p["fill"] / p["mech_cap_h"] - 1e-9)
                      if A_start > 0 else 0)
        hires = max(0, need_heads - heads)
        heads = max(heads, need_heads)
        setup = p["setup_h"].get(t, 0.0)
        agent_on = t >= p["agent_start"]
        fixed_h = (p["base_admin_h"] + setup + p["ops_h_mech"] * heads + p["onboard_h_mech"] * hires
                   + p["ongoing_h_acct"] * A_start + p["onboard_h_ref"] * refs
                   + p["onboard_h_acct"] * agent + (p["agent_mgmt_h"] if agent_on else 0.0)
                   + A_start * u["rework_h"] + p["tax_filing_h"])
        avail = max(0.0, FOUNDER_CAP_H - fixed_h)
        eps = p["eps_manual"] if t < p["auto_start"] else p["eps_auto"]
        eps *= p["inflow"] * max(0.0, 1 - cum_out / p["market"])
        R = M_Y1 - t
        survive = sum((1 - mch) ** j for j in range(1, R + 1))
        val_acct = contrib_mo * survive - p["onboard_h_acct"] * FOUNDER_RATE
        worth = eps * val_acct > FOUNDER_RATE if eps > 0 else False
        if base is not None:
            b = base[t - 1]
            sales_h, eps_used = b["sales_h"], b["eps"]
            outbound = k * sales_h * eps_used
            worth = b["worth"]
        elif worth:
            sales_h = avail / (1 + p["onboard_h_acct"] * eps)
            outbound = sales_h * eps
            eps_used = eps
        else:
            sales_h, outbound, eps_used = 0.0, 0.0, eps
        cum_out += outbound + agent
        founder_h = fixed_h + sales_h + p["onboard_h_acct"] * outbound
        if base is not None:
            founder_h = base[t - 1]["founder_h"]           # hours held at base
        assert base is not None or founder_h <= FOUNDER_CAP_H + 1e-6, founder_h

        net_rev = A_start * u["net_rev"] - credits * (u["pm_payout"] + p["pm_parts"]) - A_start * u["rework_cost"]
        variable = (A_start * u["var"] + credits * (p["texts_per_job"] * p["text_cost"] + p["ai_pm"])
                    + agent * p["agent_commission"])
        fixed = (p["insurance"] + p["software"] + p["accounting"] + p["sms_number"] + p["ai_base"]
                 + (p["email_tool"] if t >= 2 else 0.0) + p["bg_check"] * hires + p["tax_filing"]
                 + ((p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"]) if t == 1 else 0.0))
        profit = net_rev - variable - fixed
        cum_profit += profit
        # parts float if parts are billed monthly in arrears: parts cost paid this month, not yet collected
        parts_cash_out = A_start * u["parts"] + credits * p["pm_parts"]
        min_cash_ach = min(min_cash_ach, CAPITAL + cum_profit - parts_cash_out)
        min_cash_card = min(min_cash_card, CAPITAL + cum_profit)
        out["net_revenue"].append(round(net_rev, 2))
        out["variable_costs"].append(round(variable, 2))
        out["fixed_costs"].append(round(fixed, 2))
        out["founder_hours"].append(round(founder_h, 3))
        out["mechanic_min_rate"].append(round(mr["min_booked"], 2))
        out["jobs"].append(round(A_start * u["jobs"] + credits * 1.0, 2))
        log.append(dict(t=t, A=round(A_start, 2), sales_h=sales_h, eps=eps_used, worth=worth, outbound=outbound,
                        founder_h=founder_h, agent=agent, refs=refs, profit=profit))
        A_prev = A_start + outbound + agent
    out["capital_used"] = round(p["llc"] + p["booking_site"] + p["branding"] + p["domain_listing"], 2)
    out["w2_staff"] = 0
    out["vans"] = 0
    checks = dict(min_cash_card=round(min_cash_card), min_cash_if_ach_float=round(min_cash_ach), mech_min=mr)
    return out, log, u, checks


def score(out):
    profit = [a - b - c for a, b, c in zip(out["net_revenue"], out["variable_costs"], out["fixed_costs"])]
    y1 = sum(profit[:12]) - FOUNDER_RATE * sum(out["founder_hours"][:12])
    return round(y1), round(sum(profit[:12])), profit


def y1_after(p=P):
    out, _, _, _ = run(p)
    return score(out)[0]


def stress_y1(p=P, k=0.6):
    """Like-for-like: base sales schedule and founder hours, inflows x k."""
    _, log, _, _ = run(p)
    out, _, _, _ = run(p, base=log, k=k)
    return score(out)[0]


if __name__ == "__main__":
    base_out, log, u, checks = run(P)
    if "--no-markup" in sys.argv:
        q = dict(P, pm_markup=0.0, rep_markup=0.0)
        print("no_markup_Y1:", y1_after(q))
        sys.exit(0)
    if "--stress" in sys.argv:
        print("stress_Y1:", stress_y1(P, 0.6))
        sys.exit(0)
    y1, pre, profit = score(base_out)
    print("unit (per account-month):", {k: round(v, 2) for k, v in u.items() if isinstance(v, float)})
    print("Y1 profit before founder", pre, "after founder", y1)
    print("checks:", checks)
    print("stress_Y1:", stress_y1(P, 0.6))
    print("no_markup_Y1:", y1_after(dict(P, pm_markup=0.0, rep_markup=0.0)))
    with open(os.path.join(HERE, "result.json"), "w") as f:
        json.dump(base_out, f)
    print("wrote", os.path.join(HERE, "result.json"))
