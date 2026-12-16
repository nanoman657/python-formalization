"""Unit-economics and cash-realism model (analyst: unit_economics).

Demand engine (consumer / driver / fleet / PPI segments, ramps, fulfilment cap) is copied from
sharp.run() and reads the shared base ranges S.R read-only. Everything about job economics, cash
timing and owner hours is rebuilt here with the challenges listed in RX.

Run:  PYTHONPATH=. python3 -u v2_unit_economics.py (from business/model)
"""
import sys, random, math
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sharp as S

# ---------------- fixed inputs ----------------
SPCT, SFIX = S.SPCT, S.SFIX            # Stripe card 2.9% + $0.30 (confirmed in search snippets of stripe.com pricing)
PAYOUT_PCT = S.PAYOUT_PCT              # 0.25% per payout (NerdWallet summary of Stripe Express pricing)
PAYOUT_FIX = S.PAYOUT_FIX              # $0.25 per payout -> modelled weekly per active mechanic below
PAYOUTS_PER_MO = 52 / 12               # weekly payouts to each mechanic (assumption)
CONNECT_ACCT = 2.00                    # $ per monthly active connected account (Stripe Connect, search summary)
DISPUTE_FEE = 15.0                     # Stripe dispute fee (assumption carried from base)
VAR = 0.50                             # texts/automation per served job (base)
TAX = 0.0825                           # Houston combined sales tax; Texas taxes parts, not repair labor
                                       # (Comptroller Pub. 94-113: labor to repair a motor vehicle exempt, parts taxable)
FLOOR = 45.0                           # mechanic $/hr acceptance floor (base)
TRAVEL_DEFAULT = 0.5
OWNER_W = dict(dispatch=23, mech=23, outreach=13, cust=23, disp=23, admin=24, meet=24)  # owner_cost.py modes
OWNER_T = dict(min_job=6, onb=4, mo=0.5, mtg=0.75, mtg_per=5.1, list=4, cust=4, disp=2.5, admin=3)  # owner_time.py modes
UPFRONT = 437.0
MECH_MAX = 8

# ---------------- revised assumptions: (low, mode, high) ----------------
RX = dict(
    L_oil=(50, 65, 80),          # oil labour; base $60. Houston mobile oil change all-in ~$100-130 incl oil
    L_rep=(140, 165, 190),       # repair labour; base $180. Challenged down: mix of brakes/sensors/alternator
    L_ppi=(120, 140, 160),       # PPI labour (base $140)
    h_oil=(0.4, 0.5, 0.6),       # on-site hours oil (base 0.4)
    h_rep=(1.5, 2.2, 3.0),       # on-site hours repair (base 1.9; labour-guide ranges 1-3)
    h_ppi=(1.0, 1.25, 1.5),      # on-site hours PPI
    h_diag=(0.4, 0.5, 0.75),     # on-site diagnosis-only visit (unbilled beyond the diagnostic fee)
    travel=(0.35, 0.5, 0.75),    # drive + parking + setup per visit, Houston traffic
    adm_h=(0.1, 0.2, 0.3),       # per visit: photos, invoice, payment dispute, parts run (unpaid)
    ns=(0.03, 0.08, 0.15),       # no-show / late-cancel rate per booking (unsourced)
    ns_pay=(20, 25, 35),         # paid to mechanic per no-show (travel compensation, platform-funded)
    ns_fee=(15, 25, 35),         # fee the platform tries to charge a no-show
    ns_coll=(0.3, 0.6, 0.9),     # share of no-show fees actually collected
    parts_oil=(25, 35, 45),      # retail oil+filter, passed through
    parts_rep=(120, 180, 250),   # retail alternator/starter/brake parts, passed through
    mk=(0.0, 0.10, 0.20),        # platform markup on parts (base has none; parts layer separate)
    min_split=(0.60, 0.65, 0.70),# platform's minimum mechanic split on labour
    DF=(49, 75, 95),             # diagnosis-only visit fee (new; base had none)
    diag_rate=(0.05, 0.15, 0.25),# share of repair requests that end as diagnosis-only (new)
    credit=(0.005, 0.02, 0.04),  # goodwill credits, share of billed (base 1%)
    rec=(0.0, 0.2, 0.4),         # share of a disputed amount recovered (base 0)
    res_pct=(0.05, 0.10, 0.15),  # Stripe-style rolling reserve, share of trailing 3-month card volume
    res_on_p=(0.0, 1.0, 1.0),    # probability reserve applies (mode = on, conservative)
    front=(0.0, 0.3, 0.6),       # share of parts the platform pays for before collecting (float)
    front_lag=(0.25, 0.5, 0.75), # months the parts float is outstanding
    bg=(30, 40, 60),             # onboarding cost per new mechanic (background/COI check)
    disp=(0.003, 0.011, 0.02),   # dispute rate per served job (overrides base 0.8%)
)
RX_MODE = {k: v[1] for k, v in RX.items()}


def draw(rng):
    d = S.draw(rng)                                 # base demand + disp (overridden below)
    d.update({k: rng.triangular(v[0], v[2], v[1]) for k, v in RX.items()})
    d["reserve_on"] = 1.0 if rng.random() < d.pop("res_on_p") else 0.0
    return d


def mode_params():
    d = dict(S.MODE)
    d.update(RX_MODE)
    d["reserve_on"] = 1.0
    d.pop("res_on_p", None)
    return d


# ---------------- job economics (per served job) ----------------
def econ(kind, P):
    ns, trav, adm = P["ns"], P["travel"], P["adm_h"]
    if kind == "oil":
        L, F, parts, h = P["L_oil"], 10.0, P["parts_oil"], P["h_oil"]
    elif kind == "repair":
        L, F, parts, h = P["L_rep"], 29.0, P["parts_rep"], P["h_rep"]
    elif kind == "ppi":
        L, F, parts, h = P["L_ppi"], 19.0, 0.0, P["h_ppi"]
    elif kind == "diag":
        L, F, parts, h = P["DF"], 0.0, 0.0, P["h_diag"]
    hd = h + trav + adm                                   # mechanic hours per completed visit
    # split needed so expected mechanic $/hr over BOOKED visits meets the floor
    need = (FLOOR * ((1 - ns) * hd + ns * trav) - ns * P["ns_pay"]) / ((1 - ns) * L)
    split = max(P["min_split"], need)
    mg = split * L
    mk_amt = P["mk"] * parts
    billed = L + F + parts * (1 + P["mk"]) + TAX * parts * (1 + P["mk"])
    stripe = SPCT * billed + SFIX
    payout_fee = PAYOUT_PCT * (mg + parts)
    credit = P["credit"] * billed
    disp_loss = P["disp"] * (billed * (1 - P["rec"]) + DISPUTE_FEE)
    comp = F + (1 - split) * L + mk_amt - stripe - payout_fee - VAR - credit - disp_loss
    ns_per = ns / (1 - ns) * (P["ns_fee"] * P["ns_coll"] * (1 - SPCT) - SFIX * P["ns_coll"] - P["ns_pay"])
    c = comp + ns_per
    # mechanic economics per BOOKED visit, for the floor test
    mech_pay_b = (1 - ns) * mg + ns * P["ns_pay"]
    mech_hrs_b = (1 - ns) * hd + ns * trav
    mech_rate_at_min = ((1 - ns) * P["min_split"] * L + ns * P["ns_pay"]) / mech_hrs_b
    return dict(c=c, billed=billed, split=split, need=need, rate=mech_pay_b / mech_hrs_b,
                rate_at_min=mech_rate_at_min, hrs_served=hd + ns / (1 - ns) * trav, parts=parts)


# ---------------- monthly engine ----------------
def run(P, months=36, upfront=UPFRONT, E=None):
    E = E or {k: econ(k, P) for k in ("oil", "repair", "ppi", "diag")}
    act = dict(c=0.0, d=0.0, f=0.0)
    cum = -upfront
    prev_mech = 0.0
    card_hist = []
    res_prev = 0.0
    front_prev = 0.0
    out = []
    for t in range(1, months + 1):
        newc = S.ramp(t, 1, P["org0"], P["org_g"], P["org_cap"])
        newd = S.ramp(t, 2, P["d_start"], P["d_g"], P["d_cap"]) if P["d_start"] > 0 else 0.0
        newacc = S.ramp(t, 3, P["f_start"], P["f_g"], P["f_cap"])
        newf = P["f_veh"] * newacc
        ppis = S.ramp(t, 2, P["p_start"], P["p_g"], P["p_cap"])
        newc += P["p_conv"] * ppis
        act["c"] = act["c"] * P["c_ret"] ** (1 / 12) + newc
        act["d"] = act["d"] * P["d_ret"] ** (1 / 12) + newd
        act["f"] = act["f"] * P["f_ret"] ** (1 / 12) + newf
        oj = act["c"] * P["c_oil"] / 12 + act["d"] * P["d_oil"] / 12 + act["f"] * P["f_oil"] / 12
        rj = act["c"] * P["c_rep"] / 12 + act["d"] * P["d_rep"] / 12 + act["f"] * P["f_rep"] / 12
        dv = rj * P["diag_rate"]
        demand = oj + rj + ppis + dv
        mech = float(min(MECH_MAX, 1 + t // 3))
        served = min(demand * P["fulfil"], mech * P["cap_job"])
        k = served / demand if demand else 0.0
        contrib = k * (oj * E["oil"]["c"] + rj * E["repair"]["c"] + ppis * E["ppi"]["c"] + dv * E["diag"]["c"])
        card = k * (oj * E["oil"]["billed"] + rj * E["repair"]["billed"] + ppis * E["ppi"]["billed"] + dv * E["diag"]["billed"])
        parts_m = k * (oj * P["parts_oil"] + rj * P["parts_rep"])
        newmech = max(0.0, mech - prev_mech)
        fixed = (P["ins"] + (15 if t <= 6 else 75) + CONNECT_ACCT * mech
                 + PAYOUT_FIX * PAYOUTS_PER_MO * mech + (250 if t == 4 else 0) + P["bg"] * newmech)
        op = contrib - fixed
        card_hist.append(card)
        res_bal = P["res_pct"] * sum(card_hist[-3:]) * P["reserve_on"]
        front_bal = P["front"] * parts_m * P["front_lag"]
        cash_flow = op - (res_bal - res_prev) - (front_bal - front_prev)
        cum += cash_flow
        res_prev, front_prev, prev_mech = res_bal, front_bal, mech
        # owner hours priced at replacement cost (activity rates from owner_cost.py)
        newacc_m = newacc
        owner = (OWNER_W["dispatch"] * OWNER_T["min_job"] * served / 60
                 + OWNER_W["mech"] * (OWNER_T["onb"] * newmech + OWNER_T["mo"] * mech)
                 + OWNER_W["meet"] * OWNER_T["mtg"] * OWNER_T["mtg_per"] * newacc_m
                 + (OWNER_W["outreach"] * OWNER_T["list"] if t >= 3 else 0.0)
                 + OWNER_W["cust"] * OWNER_T["cust"] * (newc + newd + ppis + dv) / 60
                 + OWNER_W["disp"] * OWNER_T["disp"] * P["disp"] * served
                 + OWNER_W["admin"] * OWNER_T["admin"])
        out.append(dict(op=op, cash=cash_flow, cum=cum, served=served, mech=mech, card=card,
                        owner=owner, after_owner=op - owner, res=res_bal, front=front_bal))
    return out


def ys(o, y, key):
    return sum(m[key] for m in o[12 * (y - 1):12 * y])


def summarize(o):
    return dict(Y1=ys(o, 1, "op"), Y2=ys(o, 2, "op"), Y3=ys(o, 3, "op"),
                A1=ys(o, 1, "after_owner"), A2=ys(o, 2, "after_owner"), A3=ys(o, 3, "after_owner"),
                min_cum=min(m["cum"] for m in o), min_month=1 + min(range(len(o)), key=lambda i: o[i]["cum"]),
                served36=sum(m["served"] for m in o))


def pct(xs, p):
    xs = sorted(xs)
    i = p * (len(xs) - 1)
    lo = int(math.floor(i))
    hi = min(lo + 1, len(xs) - 1)
    return xs[lo] + (xs[hi] - xs[lo]) * (i - lo)


if __name__ == "__main__":
    P = mode_params()
    E = {k: econ(k, P) for k in ("oil", "repair", "ppi", "diag")}
    print("=== Job economics, mode case (per served visit) ===")
    for k in ("oil", "repair", "ppi", "diag"):
        e = E[k]
        ok = "PASS" if e["rate"] >= FLOOR - 1e-9 else "FAIL"
        print(f"{k:7s} billed ${e['billed']:6.1f} | mech share needed {e['need']:.2f} -> split {e['split']:.2f} | "
              f"contribution/job ${e['c']:6.2f} | mech $/hr @ {P['min_split']:.0%} split: ${e['rate_at_min']:5.1f} "
              f"| floor-met split: ${e['rate']:5.1f} {ok}")
    base_b = S.job("oil", 0.008)
    print(f"base (sharp) oil mech $/hr at 70%: ${S.job('oil',0.008)['eff_hr']:.1f}; repair ${S.job('repair',0.008)['eff_hr']:.1f}")

    print("\n=== Deterministic mode case, 36 months ===")
    o = run(P, E=E)
    s = summarize(o)
    print(f"revised  Y1 {s['Y1']:7.0f} | Y2 {s['Y2']:7.0f} | Y3 {s['Y3']:7.0f} | after owner labour Y1 {s['A1']:7.0f} Y2 {s['A2']:7.0f} Y3 {s['A3']:7.0f}"
          f" | lowest cum cash {s['min_cum']:7.0f} (month {s['min_month']}) | funding need {max(0, -s['min_cum']):.0f}")
    ob = S.run(S.MODE, True)
    print(f"base     Y1 {S.yr(ob,1,0):7.0f} | Y2 {S.yr(ob,2,0):7.0f} | Y3 {S.yr(ob,3,0):7.0f} | lowest cum cash {min(r[4] for r in ob):7.0f}")
    print("first 12 months cum cash (revised):", [round(m["cum"]) for m in o[:12]])

    # one-at-a-time sensitivity on Y1 profit and lowest cash
    print("\n=== One-at-a-time swings from mode (Y1 op profit; lowest cum cash) ===")
    rows = []
    for key, (lo, mo, hi) in RX.items():
        if key in ("res_on_p",):
            continue
        vals = []
        for v in (lo, hi):
            Q = dict(P); Q[key] = v
            if key == "reserve_on":
                Q[key] = v
            sm = summarize(run(Q))
            vals.append(sm)
        rows.append((abs(vals[1]["Y1"] - vals[0]["Y1"]), key, vals, lo, hi))
    rows.sort(reverse=True)
    for _, key, vals, lo, hi in rows[:10]:
        print(f" {key:10s} [{lo}..{hi}]  Y1 {vals[0]['Y1']:7.0f} .. {vals[1]['Y1']:7.0f} | lowest cash {vals[0]['min_cum']:7.0f} .. {vals[1]['min_cum']:7.0f}")

    # Monte Carlo
    N = 500
    rng = random.Random(11)
    res = []
    for _ in range(N):
        d = draw(rng)
        Ed = {k: econ(k, d) for k in ("oil", "repair", "ppi", "diag")}
        res.append((summarize(run(d, E=Ed)), d))
    print(f"\n=== Monte Carlo, {N} draws (P10 / P50 / P90) ===")
    for lab, key in (("Y1 op profit", "Y1"), ("Y2 op profit", "Y2"), ("Y3 op profit", "Y3"),
                     ("Y1 after owner labour", "A1"), ("Y3 after owner labour", "A3"), ("lowest cum cash", "min_cum")):
        xs = [r[0][key] for r in res]
        print(f" {lab:24s} {pct(xs,.1):8.0f} {pct(xs,.5):8.0f} {pct(xs,.9):8.0f}")
    mc = [r[0]["min_cum"] for r in res]
    print(f" share of draws with lowest cum cash < -$1,000: {sum(m < -1000 for m in mc)/N:.0%}")
    print(f" P(Y1 op profit > 0): {sum(r[0]['Y1'] > 0 for r in res)/N:.0%}; P(Y3 after owner labour > 0): {sum(r[0]['A3'] > 0 for r in res)/N:.0%}")
    print(f" share of draws where 65% split fails the $45/hr floor on oil: "
          f"{sum(econ('oil', r[1])['rate_at_min'] < FLOOR for r in res)/N:.0%}; on repair: "
          f"{sum(econ('repair', r[1])['rate_at_min'] < FLOOR for r in res)/N:.0%}")

    # rank correlation of drivers of Y1 profit
    ys1 = [r[0]["Y1"] for r in res]
    keys = list(RX.keys())
    drv = []
    for k in keys:
        if k == "res_on_p":
            continue
        xs = [r[1][k] for r in res]
        drv.append((abs(S.spearman(xs, ys1)), k, S.spearman(xs, ys1)))
    drv.sort(reverse=True)
    print("Drivers of Y1 op profit (Spearman):", ", ".join(f"{k} {c:+.2f}" for _, k, c in drv[:6]))
