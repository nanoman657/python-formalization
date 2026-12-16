"""Comparable-calibrated variant of the base model (scratchpad/sharp.py, v2, deterministic MODE case).

Base      = sharp.run(sharp.MODE, strategy=True), reproduced unchanged.
Changes (each one isolated in the waterfall below):
  C1 FLEET CAP   Fleet vehicles are scaled (f_start and f_cap by one factor, solved by bisection) so that fleet
                 demand is at most FLEET_SHARE_CAP of all jobs in months 25-36.
                 Source: YourMechanic's own CEO, 2018 (press): >80% of revenue still came from individual customers
                 after a fleet push (reported, via search snippet of a 2018 Xconomy-era article; not fetched).
                 The 20% cap itself is derived from that statement, not a reported figure.
  C2 1099 RESERVE  $300/month from month 7 for classification / labour-claim exposure. ASSUMED.
                 Source of the risk: Homejoy's labour lawsuits (reported in a search snippet, no $ figure).
  C3 TAKE CAP    Scenario only: broker keeps at most 30% of billings (labour + fee), i.e. the top of the 15-30%
                 commission range in a marketplace-builder blog (weak, uncited). Implemented as a higher
                 mechanic split on labour (SPLIT), which is the only lever that changes take in sharp.py.
  Mechanic floor: YourMechanic's $40/hr starting pay (reported, company FAQ/claim) is CHECKED, not applied:
                 the base already pays repair jobs ~$52/hr at 2.4 h, so the floor binds only if real repair
                 time is ~3 h or more (printed below).

Nothing here is a verified market figure. Run: python3 model.py
"""
import sys
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sharp as S

UPFRONT = 437.0
FLEET_SHARE_CAP = 0.20
RESERVE_M = 300.0
RESERVE_START = 7
TAKE_CAP = 0.30
MONTHS = 36


def fleet_share(P, lo=25, hi=36):
    """Fleet share of demand (jobs), replicating sharp.run's demand arithmetic (no capacity cap)."""
    act_c = act_d = act_f = 0.0
    tot_f = tot_all = 0.0
    for t in range(1, MONTHS + 1):
        newc = S.ramp(t, 1, P["org0"], P["org_g"], P["org_cap"])
        newd = S.ramp(t, 2, P["d_start"], P["d_g"], P["d_cap"]) if P["d_start"] > 0 else 0.0
        newf = P["f_veh"] * S.ramp(t, 3, P["f_start"], P["f_g"], P["f_cap"])
        ppis = S.ramp(t, 2, P["p_start"], P["p_g"], P["p_cap"])
        newc += P["p_conv"] * ppis
        act_c = act_c * P["c_ret"] ** (1 / 12) + newc
        act_d = act_d * P["d_ret"] ** (1 / 12) + newd
        act_f = act_f * P["f_ret"] ** (1 / 12) + newf
        dem_c = act_c * (P["c_oil"] + P["c_rep"]) / 12
        dem_d = act_d * (P["d_oil"] + P["d_rep"]) / 12
        dem_f = act_f * (P["f_oil"] + P["f_rep"]) / 12
        if t >= lo:
            tot_f += dem_f
            tot_all += dem_c + dem_d + dem_f + ppis
    return tot_f / tot_all


def scaled_P(k):
    P = dict(S.MODE)
    P["f_start"] = S.MODE["f_start"] * k
    P["f_cap"] = S.MODE["f_cap"] * k
    return P


def solve_fleet_scale(cap=FLEET_SHARE_CAP):
    lo, hi = 0.0, 1.0            # fleet share is increasing in k
    for _ in range(60):
        mid = (lo + hi) / 2
        if fleet_share(scaled_P(mid)) > cap:
            hi = mid
        else:
            lo = mid
    return (lo + hi) / 2


def run(P, split, reserve=0.0):
    """sharp.run with a given mechanic split on labour, plus a monthly reserve from RESERVE_START."""
    old = S.SPLIT
    S.SPLIT = split
    try:
        base_rows = S.run(P, strategy=True, upfront=UPFRONT)
    finally:
        S.SPLIT = old
    out, cum = [], -UPFRONT
    for t, (profit, netrev, bill, served, _) in enumerate(base_rows, start=1):
        profit = profit - (reserve if t >= RESERVE_START else 0.0)
        cum += profit
        out.append(dict(profit=profit, netrev=netrev, bill=bill, served=served, cum=cum))
    return out


def y(o, year, key="profit"):
    return sum(r[key] for r in o[12 * (year - 1): 12 * year])


def take_split(take=TAKE_CAP):
    """Smallest labour split s.t. broker take on repair ($180 + $29) is <= take."""
    L, F = S.PRICE["repair"]
    B = L + F
    return (B * (1 - take)) / L          # keep B - s*L = take*B  -> s = B(1-take)/L


if __name__ == "__main__":
    P_base = dict(S.MODE)
    k = solve_fleet_scale()
    P_cal = scaled_P(k)
    s_take = max(S.SPLIT, take_split())

    print("== Checks on the base ==")
    print(f"fleet share of jobs months 25-36, base: {fleet_share(P_base):.1%}")
    print(f"fleet scale factor k for {FLEET_SHARE_CAP:.0%} share cap: {k:.3f}  "
          f"(f_start {P_base['f_start']:.3f} -> {P_cal['f_start']:.3f}; f_cap {P_base['f_cap']:.2f} -> {P_cal['f_cap']:.2f})")
    rep = S.job("repair", S.MODE["disp"])
    print(f"repair mechanic payout {rep['payout']:.1f} on {rep['B']:.0f} billed; take {rep['gross']/rep['B']:.1%} of billings")
    print(f"mechanic effective $/h at 1.9 h + 0.5 h travel: {rep['payout']/(S.HOURS['repair']+S.TRAVEL_H):.1f}; "
          f"at 3.0 h real time: {rep['payout']/(3.0+S.TRAVEL_H):.1f} (vs $40/h comparable floor)")
    print(f"split needed for take <= {TAKE_CAP:.0%} of repair billings: {take_split():.3f}")

    steps = [
        ("base (sharp.py MODE)", P_base, S.SPLIT, 0.0),
        ("+C1 fleet cap", P_cal, S.SPLIT, 0.0),
        ("+C1 +C2 reserve", P_cal, S.SPLIT, RESERVE_M),
        ("+C1 +C2 +C3 take cap (scenario)", P_cal, s_take, RESERVE_M),
    ]
    print("\n== 36-month profit, deterministic mode case, $ ==")
    print(f"{'variant':34s} {'Y1':>8s} {'Y2':>8s} {'Y3':>8s} {'3yr':>9s} {'min cum cash':>13s}")
    results = {}
    for name, P, split, res in steps:
        o = run(P, split, res)
        results[name] = o
        ys = [y(o, i) for i in (1, 2, 3)]
        print(f"{name:34s} {ys[0]:8.0f} {ys[1]:8.0f} {ys[2]:8.0f} {sum(ys):9.0f} {min(r['cum'] for r in o):13.0f}")

    base = results["base (sharp.py MODE)"]
    cal = results["+C1 +C2 reserve"]
    print("\nCalibrated (C1+C2) minus base, $:",
          ", ".join(f"Y{i} {y(cal, i) - y(base, i):+.0f}" for i in (1, 2, 3)))
    print("Calibrated (C1+C2) year-3 net revenue (billings kept by broker, $):", round(y(cal, 3, 'netrev')))
