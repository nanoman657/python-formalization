"""Reinvestment model: a fraction r of last month's operating profit is spent on growth.
Policies: 'ads' (paid consumer leads), 'outreach' (VA + email tools -> more fleet accounts), 'split' (60% outreach / 40% ads).
New uncertain inputs (all ASSUMPTIONS except CPL range, which is sourced): see R2."""
import sys, random
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S

R2 = dict(
    o_cac=(250, 450, 900),     # $ per fleet account via paid outreach capacity (VA + tools): assumption
    o_ref=(800, 1500, 3000),   # monthly outreach spend at which marginal cost per account doubles: assumption
    cpl=(25, 45, 60),          # sourced LSA/pay-per-click lead cost range
    conv=(0.25, 0.33, 0.45),   # lead -> booked: assumption (Housecall Pro 1/3)
    a_ref=(1000, 2000, 4000),  # monthly ad spend at which marginal CAC doubles: assumption
)
MODE2 = {k: v[1] for k, v in R2.items()}
MMAX = 12   # max mechanics (fixed license cost is the mechanics' own)

def draw2(rng):
    d = S.draw(rng); d.update({k: rng.triangular(v[0], v[2], v[1]) for k, v in R2.items()}); return d

def run_r(P, r, policy, months=36, upfront=437.0, stop=36, seed=0.0, seed_months=6):
    oil, rep, ppi = (S.job(k, P["disp"]) for k in ("oil", "repair", "ppi"))
    act = dict(c=0.0, d=0.0, f=0.0); prev = 0.0; cum = -upfront; out = []
    for t in range(1, months + 1):
        reinv = r * max(0.0, prev) if t <= stop else 0.0
        sd = seed / seed_months if t <= seed_months else 0.0
        so = {"outreach": reinv, "ads": 0.0, "split": 0.6 * reinv}[policy] + sd
        sa = {"outreach": 0.0, "ads": reinv, "split": 0.4 * reinv}[policy]
        acc = so / (P["o_cac"] * (1 + so / P["o_ref"])) if so > 0 else 0.0
        cust = sa / ((P["cpl"] / P["conv"]) * (1 + sa / P["a_ref"])) if sa > 0 else 0.0
        newc = S.ramp(t, 1, P["org0"], P["org_g"], P["org_cap"]) + cust
        newd = S.ramp(t, 2, P["d_start"], P["d_g"], P["d_cap"]) if P["d_start"] > 0 else 0.0
        newf = P["f_veh"] * (S.ramp(t, 3, P["f_start"], P["f_g"], P["f_cap"]) + acc)
        ppis = S.ramp(t, 2, P["p_start"], P["p_g"], P["p_cap"])
        newc += P["p_conv"] * ppis
        act["c"] = act["c"] * P["c_ret"] ** (1 / 12) + newc
        act["d"] = act["d"] * P["d_ret"] ** (1 / 12) + newd
        act["f"] = act["f"] * P["f_ret"] ** (1 / 12) + newf
        oj = act["c"] * P["c_oil"] / 12 + act["d"] * P["d_oil"] / 12 + act["f"] * P["f_oil"] / 12
        rj = act["c"] * P["c_rep"] / 12 + act["d"] * P["d_rep"] / 12 + act["f"] * P["f_rep"] / 12
        demand = oj + rj + ppis
        mech = min(MMAX, 1 + t // 3)
        served = min(demand * P["fulfil"], mech * P["cap_job"])
        k = served / demand if demand else 0.0
        contrib = k * (oj * oil["c"] + rj * rep["c"] + ppis * ppi["c"])
        netrev = k * (oj * oil["gross"] + rj * rep["gross"] + ppis * ppi["gross"])
        fixed = P["ins"] + (15 if t <= 6 else 75) + S.CONNECT_ACCT * mech + (250 if t == 4 else 0)
        op = contrib - fixed
        owner = op - reinv
        cum += owner; prev = op
        out.append(dict(op=op, reinv=reinv, owner=owner, netrev=netrev, cum=cum, served=served,
                        need=served / P["cap_job"], act=act["c"] + act["d"] + act["f"], capped=(demand * P["fulfil"] > mech * P["cap_job"])))
    return out

def ysum(o, y, key): return sum(m[key] for m in o[12 * (y - 1):12 * y])

if __name__ == "__main__":
    MODE = dict(S.MODE); MODE.update(MODE2)
    print("== Mode case: operating profit / growth spend / owner take-home by year ==")
    print(f"{'policy':9s}{'r':>5s} | {'Y1 op':>7s}{'Y1 own':>8s} | {'Y2 op':>7s}{'Y2 own':>8s} | {'Y3 op':>7s}{'Y3 own':>8s} | {'3yr owner':>10s} {'mech m36':>9s} {'capped m':>8s}")
    for pol in ("ads", "outreach", "split"):
        for r in ((0.0,) if pol == "ads" else ()) + (0.25, 0.5, 0.75, 1.0):
            o = run_r(MODE, r, pol)
            print(f"{pol:9s}{r:5.0%} | " + " | ".join(f"{ysum(o,y,'op'):7.0f}{ysum(o,y,'owner'):8.0f}" for y in (1, 2, 3)) +
                  f" | {sum(m['owner'] for m in o):10.0f} {o[-1]['need']:9.1f} {sum(m['capped'] for m in o):8d}")
    N = 3000; rng = random.Random(11); draws = [draw2(rng) for _ in range(N)]
    print("\n== Monte Carlo, owner take-home (P10 / P50 / P90), 3,000 draws ==")
    for pol, r in (("ads", 0.0), ("outreach", 0.5), ("outreach", 1.0), ("split", 0.5), ("split", 1.0), ("ads", 0.5)):
        runs = [run_r(d, r, pol) for d in draws]
        row = f"{pol:9s} r={r:4.0%} "
        for y in (1, 2, 3):
            xs = [ysum(o, y, "owner") for o in runs]; row += f"| Y{y} {S.pct(xs,.1):7.0f} {S.pct(xs,.5):7.0f} {S.pct(xs,.9):7.0f} "
        tot = [sum(m["owner"] for m in o) for o in runs]
        row += f"| 3yr {S.pct(tot,.5):7.0f}"
        mech = [o[-1]["need"] for o in runs]; row += f" | mech m36 P50 {S.pct(mech,.5):.1f} P90 {S.pct(mech,.9):.1f}"
        print(row)
    print("\n== Operating profit before growth spend, Monte Carlo medians ==")
    for pol, r in (("ads", 0.0), ("outreach", 0.5), ("outreach", 1.0), ("split", 0.5)):
        runs = [run_r(d, r, pol) for d in draws]
        print(f"{pol:9s} r={r:4.0%} " + " ".join(f"Y{y} {S.pct([ysum(o,y,'op') for o in runs],.5):7.0f}" for y in (1, 2, 3)))
    # sanity: ROI of a reinvested dollar by channel (lifetime value vs CAC), mode case
    oil, rep = S.job("oil", 0.008), S.job("repair", 0.008)
    f = MODE
    per_c = (f["c_oil"] * oil["c"] + f["c_rep"] * rep["c"]) / 12; L_c = 1 / (1 - f["c_ret"] ** (1 / 12))
    per_f = 4 * (f["f_oil"] * oil["c"] + f["f_rep"] * rep["c"]) / 12; L_f = 1 / (1 - f["f_ret"] ** (1 / 12))
    print(f"\nLifetime value (x fulfil {f['fulfil']:.2f}): consumer ${per_c*L_c*f['fulfil']:.0f} vs CAC ${f['cpl']/f['conv']:.0f}; "
          f"fleet account (4 veh) ${per_f*L_f*f['fulfil']:.0f} vs CAC ${f['o_cac']:.0f}")
