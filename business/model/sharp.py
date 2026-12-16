"""v2: sharpened model. Every unsourced input is a (low, mode, high) range; Monte Carlo gives P10/P50/P90 and
rank-correlation shows which assumptions matter. Sourced values are fixed. Houston, no paid ads."""
import random, math

# ---------- fixed, sourced or derived ----------
SPCT, SFIX = 0.029, 0.30            # Stripe card fee (stripe.com/pricing)
PAYOUT_PCT, PAYOUT_FIX = 0.0025, 0.25  # Stripe Connect payout fee (platform-handles-pricing model; check live page)
CONNECT_ACCT = 2.00                  # $/active mechanic/month
VAR = 0.50                           # texts/automation per job (generous)
DISPUTE_FEE = 15.0                   # Stripe dispute fee
REFUND_GOODWILL = 0.01               # 1% of billings refunded/credited (assumption)
SPLIT = 0.70
TRAVEL_H = 0.5                       # drive+setup per job (assumption)
HOURS = dict(oil=0.4, repair=1.9, ppi=1.0)   # midpoints of sourced labor-guide ranges (oil .3-.5; alternator 1-2.5, starter 1-3)
PRICE = dict(oil=(60, 10), repair=(180, 29), ppi=(140, 19))   # (labor, fee)
FLOOR_HR = 45.0                      # mechanic acceptance floor: Payscale Houston 90th pct $35.16 x ~1.3 for tools/vehicle/insurance/tax

def job(kind, disp):
    L, F = PRICE[kind]; B = L + F; payout = SPLIT * L; gross = B - payout
    stripe = SPCT * B + SFIX; pfee = PAYOUT_FIX + PAYOUT_PCT * payout
    res = disp * (B + DISPUTE_FEE) + REFUND_GOODWILL * B
    c = gross - stripe - VAR - pfee - res
    return dict(B=B, payout=payout, gross=gross, c=c, eff_hr=payout / (HOURS[kind] + TRAVEL_H))

# ---------- uncertain inputs: (low, mode, high) ----------
R = dict(
    org0=(1, 3, 6), org_g=(0.02, 0.06, 0.12), org_cap=(6, 12, 25),          # consumer organic (GBP, word of mouth)
    c_ret=(0.40, 0.52, 0.65), c_oil=(1.5, 1.9, 2.2), c_rep=(0.3, 0.5, 0.8),  # FHWA mileage -> oil; retention weakly sourced
    d_start=(0, 1.5, 4), d_g=(0.05, 0.10, 0.20), d_cap=(3, 8, 15),           # driver channel volume (unsourced)
    d_oil=(2.5, 4.5, 6), d_rep=(0.7, 1.0, 1.5), d_ret=(0.35, 0.55, 0.75),
    f_start=(0.1, 0.4, 1.0), f_g=(0.03, 0.08, 0.15), f_cap=(0.5, 1.5, 3), f_veh=(3, 4, 6),
    f_oil=(2, 3, 4), f_rep=(0.5, 0.75, 1.0), f_ret=(0.55, 0.72, 0.85),
    p_start=(0.5, 1.5, 4), p_g=(0.03, 0.08, 0.15), p_cap=(3, 6, 12), p_conv=(0.05, 0.12, 0.25),
    fulfil=(0.65, 0.82, 0.95), cap_job=(12, 18, 25), disp=(0.003, 0.008, 0.015), ins=(45, 85, 122),
)
MODE = {k: v[1] for k, v in R.items()}
def draw(rng): return {k: rng.triangular(v[0], v[2], v[1]) for k, v in R.items()}

def ramp(t, start_m, v0, g, cap): return 0.0 if t < start_m else min(cap, v0 * (1 + g) ** (t - start_m))

def run(P, strategy=True, arf=False, upfront=437.0, months=36):
    oil, rep, ppi = (job(k, P["disp"]) for k in ("oil", "repair", "ppi"))
    act = dict(c=0.0, d=0.0, f=0.0); out = []; cum = -upfront
    for t in range(1, months + 1):
        newc = ramp(t, 1, P["org0"], P["org_g"], P["org_cap"])
        newd = newf = ppis = 0.0
        if strategy:
            newd = ramp(t, 2, P["d_start"], P["d_g"], P["d_cap"]) if P["d_start"] > 0 else 0.0
            newf = P["f_veh"] * ramp(t, 3, P["f_start"], P["f_g"], P["f_cap"])
            ppis = ramp(t, 2, P["p_start"], P["p_g"], P["p_cap"])
            newc += P["p_conv"] * ppis
        act["c"] = act["c"] * P["c_ret"] ** (1 / 12) + newc
        act["d"] = act["d"] * P["d_ret"] ** (1 / 12) + newd
        act["f"] = act["f"] * P["f_ret"] ** (1 / 12) + newf
        oj = act["c"] * P["c_oil"] / 12 + act["d"] * P["d_oil"] / 12 + act["f"] * P["f_oil"] / 12
        rj = act["c"] * P["c_rep"] / 12 + act["d"] * P["d_rep"] / 12 + act["f"] * P["f_rep"] / 12
        demand = oj + rj + ppis
        mech = min(8, 1 + t // 3)
        served = min(demand * P["fulfil"], mech * P["cap_job"])
        k = served / demand if demand else 0.0
        contrib = k * (oj * oil["c"] + rj * rep["c"] + ppis * ppi["c"])
        netrev = k * (oj * oil["gross"] + rj * rep["gross"] + ppis * ppi["gross"])
        bill = k * (oj * oil["B"] + rj * rep["B"] + ppis * ppi["B"])
        fixed = P["ins"] + (15 if t <= 6 else 75) + CONNECT_ACCT * mech + (250 if t == 4 else 0) + (570.21 / 12 if arf else 0)
        profit = contrib - fixed; cum += profit
        out.append((profit, netrev, bill, served, cum))
    return out

def yr(o, y, i): return sum(r[i] for r in o[12 * (y - 1):12 * y])

def pct(xs, p):
    xs = sorted(xs); i = p * (len(xs) - 1); lo = int(math.floor(i)); hi = min(lo + 1, len(xs) - 1)
    return xs[lo] + (xs[hi] - xs[lo]) * (i - lo)

def ranks(xs):
    idx = sorted(range(len(xs)), key=lambda i: xs[i]); r = [0] * len(xs)
    for n, i in enumerate(idx): r[i] = n
    return r

def spearman(a, b):
    ra, rb = ranks(a), ranks(b); n = len(a); ma = mb = (n - 1) / 2
    cov = sum((x - ma) * (y - mb) for x, y in zip(ra, rb))
    va = sum((x - ma) ** 2 for x in ra); vb = sum((y - mb) ** 2 for y in rb)
    return cov / math.sqrt(va * vb)

if __name__ == "__main__":
    print("=== Unit economics v2 (disp=0.8%) ===")
    for k in ("oil", "repair", "ppi"):
        j = job(k, 0.008)
        print(f"{k:7s} billed {j['B']:4.0f} payout {j['payout']:6.1f} gross {j['gross']:6.1f} contribution {j['c']:6.2f}  mechanic effective ${j['eff_hr']:5.1f}/hr "
              f"({'PASS' if j['eff_hr'] >= FLOOR_HR else 'FAIL'} vs ${FLOOR_HR:.0f} floor)")
    old = (50 / 1) * 0.7
    print(f" old oil $50+$10: payout 35 -> ${35/(HOURS['oil']+TRAVEL_H):.1f}/hr (FAIL); old repair payout 126 -> ${126/(HOURS['repair']+TRAVEL_H):.1f}/hr")
    for kind, L in (("alt/starter", 180), ("brake pads/axle", 140), ("brake pads+rotors", 190)):
        h = {"alt/starter": 1.9, "brake pads/axle": 1.5, "brake pads+rotors": 2.0}[kind]
        print(f"  {kind:18s} labor {L}: mechanic ${0.7*L/(h+TRAVEL_H):.1f}/hr")
    print("\n=== Deterministic mode case ===")
    for name, strat in (("baseline (consumer only)", False), ("strategy", True)):
        o = run(MODE, strat)
        print(f"{name:26s} Y1 profit {yr(o,1,0):7.0f} netrev {yr(o,1,1):7.0f} | Y2 {yr(o,2,0):7.0f} | Y3 {yr(o,3,0):7.0f} | min cash {min(r[4] for r in o):6.0f}")
    N = 8000; rng = random.Random(7)
    draws = [draw(rng) for _ in range(N)]
    res = {}
    for name, strat in (("baseline", False), ("strategy", True)):
        rows = [run(d, strat) for d in draws]; res[name] = rows
        for y in (1, 2, 3):
            ps = [yr(r, y, 0) for r in rows]; nr = [yr(r, y, 1) for r in rows]
            print(f"\n{name} Y{y}: profit P10 {pct(ps,.1):8.0f}  P50 {pct(ps,.5):8.0f}  P90 {pct(ps,.9):8.0f}   P(profit>0) {sum(p>0 for p in ps)/N:5.1%}   net rev P50 {pct(nr,.5):7.0f}", end="")
        mc = [min(r_[4] for r_ in r) for r in rows]
        print(f"\n   min cumulative cash: P10 {pct(mc,.1):7.0f} P50 {pct(mc,.5):7.0f} P90 {pct(mc,.9):7.0f}; P(cash never below -$1,000) {sum(m>-1000 for m in mc)/N:.1%}")
    # paired improvement
    diff = [yr(s, 1, 0) - yr(b, 1, 0) for s, b in zip(res["strategy"], res["baseline"])]
    print(f"\nPaired Y1 improvement (strategy - baseline): P10 {pct(diff,.1):.0f} P50 {pct(diff,.5):.0f} P90 {pct(diff,.9):.0f}; strategy better in {sum(d>0 for d in diff)/N:.1%} of draws")
    # sensitivity ranking on strategy Y1 profit
    y1 = [yr(r, 1, 0) for r in res["strategy"]]
    sens = sorted(((abs(spearman([d[k] for d in draws], y1)), k, spearman([d[k] for d in draws], y1)) for k in R), reverse=True)
    print("\nWhich assumptions drive Y1 profit (Spearman rank correlation, strategy):")
    for a, k, s in sens[:12]: print(f"  {k:9s} {s:+.2f}   range {R[k][0]}-{R[k][2]}")
    y2 = [yr(r, 2, 0) for r in res["strategy"]]
    sens2 = sorted(((abs(spearman([d[k] for d in draws], y2)), k, spearman([d[k] for d in draws], y2)) for k in R), reverse=True)
    print("\nDrivers of Y2 profit:")
    for a, k, s in sens2[:8]: print(f"  {k:9s} {s:+.2f}")
    print("\nARF held by brokerage too (mode case): Y1", round(yr(run(MODE, True, arf=True, upfront=1031.48), 1, 0)), "vs", round(yr(run(MODE, True), 1, 0)))
