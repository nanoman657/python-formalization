#!/usr/bin/env python3
"""Founder-time-constrained operating model with an optional part-time remote dispatcher.

Base engine: the r=0 path of scratchpad/reinvest2.run3 (same demand, fulfilment, mechanic and fixed-cost
logic; `sharp.py` copied here for job economics). `--check` reproduces its owner take-home
(Y1 2535 / Y2 14482 / Y3 28476 from owner_time.py) to within rounding.

Added here:
  * Founder hours by activity. FOUNDER_CAP (40 h/mo) is enforced: when the founder cannot do the
    demand, served jobs are cut to what fits. Months where the founder-alone requirement exceeds the cap
    are flagged CAP; months where realised founder hours exceed it are flagged OVER40.
  * Optional remote dispatcher from month `disp_start`. It takes dispatch and new-customer contact hours,
    billed per hour worked at BLS rate x (1 + employer overhead). Founder keeps supervision, one-time
    training, disputes and the rest.
  * Two profit lines: cash (founder take-home after dispatcher cost, founder time free) and economic
    (also deducts every remaining founder hour at its replacement $/hr).
  * Payback: cash and economic, measured as the incremental stream of "with dispatcher" minus
    "founder alone", cumulated from the hire month.

Usage:
  python3 -u model.py            three cases x two hour sets, then a 500-draw Monte Carlo for the best case
  python3 -u model.py --check    validation against the reinvest2 r=0 owner take-home
"""
import sys, os, math, random

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import sharp as S  # job(), ramp(), CONNECT_ACCT, MODE, R (copied from scratchpad)

# Override exactly as reinvest2.py does at import, so ranges match the existing runs.
S.R["f_start"] = (0.052, 0.195, 0.468); S.R["d_cap"] = (2, 6, 12)
S.MODE["f_start"] = 0.195; S.MODE["d_cap"] = 6

MMAX = 12            # max mechanics (reinvest.py, unchanged)
FOUNDER_CAP = 40.0   # hard founder-hour ceiling per month (task requirement)
TRIGGER_H = 32.0     # policy: hire when founder-alone requirement first exceeds 80% of the cap

# ---------- founder hour assumptions ----------
# LISTED: modes from owner_time.py (all unsourced, as the lead flagged).
HOURS_LISTED = dict(min_job=6, hr_mech_onb=4, hr_mech_mo=0.5, mtg=0.75, mtg_per_acct=5.1,
                    hr_list=4, min_cust=4, hr_disp=2.5, hr_admin=3)
RANGE_LISTED = dict(min_job=(3, 6, 12), hr_mech_onb=(2, 4, 8), hr_mech_mo=(0.25, 0.5, 1),
                    mtg=(0.5, 0.75, 1.25), mtg_per_acct=(3, 5.1, 8), hr_list=(2, 4, 8),
                    min_cust=(2, 4, 8), hr_disp=(1.5, 2.5, 4), hr_admin=(2, 3, 5))
# SKEPTIC: my revised central values (all assumed, none sourced). Reasons in the report.
#   min_job 6->10   : human intake by phone/text, reschedules, ETA and mechanic chasing, invoice close.
#   hr_mech_mo .5->.75: payouts, COI renewals, no-shows, mechanic questions across up to 12 mechanics.
#   hr_list 4->8    : fleet outreach is prospecting, not a 4-hour list refresh.
#   min_cust 4->6   : phone quote and first contact for a consumer is longer than a form fill.
#   hr_admin 3->5   : 1099 issuance, insurance and licence tracking for a contractor pool, bookkeeping.
HOURS_SKEPTIC = dict(min_job=10, hr_mech_onb=4, hr_mech_mo=0.75, mtg=0.75, mtg_per_acct=5.1,
                     hr_list=8, min_cust=6, hr_disp=2.5, hr_admin=5)
RANGE_SKEPTIC = dict(min_job=(6, 10, 15), hr_mech_onb=(2, 4, 8), hr_mech_mo=(0.5, 0.75, 1),
                     mtg=(0.5, 0.75, 1.25), mtg_per_acct=(3, 5.1, 8), hr_list=(4, 8, 12),
                     min_cust=(3, 6, 8), hr_disp=(1.5, 2.5, 4), hr_admin=(3, 5, 8))

# ---------- replacement $/hr for founder time (owner_cost.py modes; outreach is judgement) ----------
W = dict(dispatch=23, mech_admin=23, meetings=24, outreach=13, newcust=23, disputes=23,
         admin=24, supervision=24, training=24)

# ---------- dispatcher ----------
# rate: BLS Houston dispatcher mean $23.14 (May 2023 vintage, not re-verified here).
# oh: 25% employer overhead, per the brief (range 20-30%).
DISP = dict(rate=23.14, oh=0.25, sup_hr=1.0, train_hr=8.0, cap_hr=30.0, eff=1.0, min_hr=0.0)
# cap_hr: assumed part-time ceiling per dispatcher. min_hr: contract minimum billed hours (0 = pure per-hour).
DISP_RANGE = dict(rate=(21, 23.14, 28), oh=(0.20, 0.25, 0.30), eff=(0.8, 1.0, 1.25))


def simulate(P, H, D, disp_start=None, months=36, cap=FOUNDER_CAP):
    """Monthly path. disp_start=None means founder alone. Returns a list of per-month dicts."""
    oil, rep, ppi = (S.job(k, P["disp"]) for k in ("oil", "repair", "ppi"))
    act = dict(c=0.0, d=0.0, f=0.0)
    rows = []
    prev_mech = 0.0
    for t in range(1, months + 1):
        on = disp_start is not None and t >= disp_start
        # ---- demand (same as reinvest2.run3 with reinvestment r=0, so no acquisition spend)
        newc = S.ramp(t, 1, P["org0"], P["org_g"], P["org_cap"])
        newd = S.ramp(t, 2, P["d_start"], P["d_g"], P["d_cap"]) if P["d_start"] > 0 else 0.0
        newacc = S.ramp(t, 3, P["f_start"], P["f_g"], P["f_cap"])   # fleet accounts won this month
        newf = P["f_veh"] * newacc
        ppis = S.ramp(t, 2, P["p_start"], P["p_g"], P["p_cap"])
        newc += P["p_conv"] * ppis
        act["c"] = act["c"] * P["c_ret"] ** (1 / 12) + newc
        act["d"] = act["d"] * P["d_ret"] ** (1 / 12) + newd
        act["f"] = act["f"] * P["f_ret"] ** (1 / 12) + newf
        oj = sum(act[k] * P[k + "_oil"] / 12 for k in "cdf")
        rj = sum(act[k] * P[k + "_rep"] / 12 for k in "cdf")
        demand = oj + rj + ppis
        mech = min(MMAX, 1 + t // 3)
        newmech = mech - prev_mech
        prev_mech = mech
        served_u = min(demand * P["fulfil"], mech * P["cap_job"])   # mechanic-limited, as in run3
        cfull = oj * oil["c"] + rj * rep["c"] + ppis * ppi["c"]      # contribution if all demand served
        fixed = P["ins"] + (15 if t <= 6 else 75) + S.CONNECT_ACCT * mech + (250 if t == 4 else 0)

        # ---- founder hours (non-dispatch items, always founder)
        hm = H["hr_mech_onb"] * newmech + H["hr_mech_mo"] * mech
        hmeet = H["mtg"] * H["mtg_per_acct"] * newacc
        hout = H["hr_list"] if t >= 3 else 0.0
        hadm = H["hr_admin"]
        cust_n = newc + newd + ppis                                  # new customer contacts this month
        cust_h = H["min_cust"] / 60 * cust_n                         # founder hours if founder does contact
        pj_disp = H["min_job"] / 60                                  # founder dispatch hours per served job
        pj_dis = H["hr_disp"] * P["disp"]                            # disputes per served job (founder)

        # feasibility test: could the founder alone do the demand served_u this month?
        req = hm + hmeet + hout + hadm + cust_h + (pj_disp + pj_dis) * served_u

        # ---- founder-side and dispatcher-side capacity limits on served jobs
        # essential founder hours; outreach is the discretionary item cut first to fit the cap
        sup_tr = (D["sup_hr"] + (D["train_hr"] if t == disp_start else 0.0)) if on else 0.0
        ess = hm + hmeet + hadm + sup_tr + (0.0 if on else cust_h)
        hout_eff = min(hout, max(0.0, cap - ess))
        fixed_f = ess + hout_eff
        disp_fixed = 0.0
        if on:
            pj_f = pj_dis
            disp_fixed = H["min_cust"] / 60 * D["eff"] * cust_n     # dispatcher's customer-contact hours
            pj_d = H["min_job"] / 60 * D["eff"]                      # dispatcher hours per served job
            lim_d = (D["cap_hr"] - disp_fixed) / pj_d if D["cap_hr"] > disp_fixed else 0.0
        else:
            pj_f = pj_disp + pj_dis
            lim_d = math.inf
        lim_f = 0.0 if fixed_f > cap else ((cap - fixed_f) / pj_f if pj_f > 0 else math.inf)
        served = min(served_u, lim_f, lim_d)
        disp_bind = on and lim_d < min(served_u, lim_f)
        cap_bind_real = (not disp_bind) and lim_f < served_u

        # ---- economics
        k = served / demand if demand > 0 else 0.0
        contrib = k * cfull
        disp_hours = max(D["min_hr"], pj_d * served + disp_fixed) if on else 0.0
        disp_cost = disp_hours * D["rate"] * (1 + D["oh"]) if on else 0.0
        op = contrib - fixed - disp_cost
        fh = dict(dispatch=0.0 if on else pj_disp * served,
                  mech_admin=hm, meetings=hmeet, outreach=hout_eff,
                  newcust=0.0 if on else cust_h,
                  disputes=pj_dis * served, admin=hadm,
                  supervision=D["sup_hr"] if on else 0.0,
                  training=(D["train_hr"] if (on and t == disp_start) else 0.0))
        f_hours = sum(fh.values())
        econ = op - sum(fh[a] * W[a] for a in fh)
        rows.append(dict(t=t, on=on, mech=mech, demand=demand, served_u=served_u, served=served,
                         lost=served_u - served, newacc=newacc, cash=op, econ=econ, hout_cut=hout - hout_eff,
                         f_hours=f_hours, f_req=req, disp_hours=disp_hours, disp_cost=disp_cost,
                         cap_req=req > cap + 1e-9, over=f_hours > cap + 1e-9,
                         disp_bind=disp_bind, cap_bind=cap_bind_real))
    return rows


def ysum(rows, y, key):
    return sum(r[key] for r in rows[12 * (y - 1):12 * y])


def payback(base, rows, start, key):
    """First month t (>= start) where the cumulative incremental stream turns back to >= 0.
    Returns None if it never goes negative or never recovers in 36 months."""
    if start is None:
        return None
    cum, neg = 0.0, False
    for t in range(start, len(rows) + 1):
        cum += rows[t - 1][key] - base[t - 1][key]
        if cum < 0:
            neg = True
        elif neg:
            return t
    return None


def monthly_breakeven(base, rows, start):
    """First month t (>= start) where the dispatcher-month incremental cash is >= 0."""
    if start is None:
        return None
    for t in range(start, len(rows) + 1):
        if rows[t - 1]["cash"] - base[t - 1]["cash"] >= 0:
            return t
    return None


def run_case(P, H, D, spec):
    """spec: None (founder alone), an int month, or 'trigger' (hire when founder-alone need > TRIGGER_H)."""
    base = simulate(P, H, D, None)
    if spec == "trigger":
        t0 = next((r["t"] for r in base if r["f_req"] > TRIGGER_H), None)
        return (simulate(P, H, D, t0) if t0 else base), base, t0
    if spec is None:
        return base, base, None
    return simulate(P, H, D, spec), base, spec


def flag_months(rows, key):
    ms = [r["t"] for r in rows if r[key]]
    if not ms:
        return "none"
    return f"{len(ms)} (first m{ms[0]}, last m{ms[-1]})"


def report(label, rows, base, start):
    cash = [ysum(rows, y, "cash") for y in (1, 2, 3)]
    econ = [ysum(rows, y, "econ") for y in (1, 2, 3)]
    dcost = [ysum(rows, y, "disp_cost") for y in (1, 2, 3)]
    dh = [ysum(rows, y, "disp_hours") / 12 for y in (1, 2, 3)]
    fh = [ysum(rows, y, "f_hours") / 12 for y in (1, 2, 3)]
    mx = max(r["f_hours"] for r in rows)
    pb_cash = payback(base, rows, start, "cash")
    pb_econ = payback(base, rows, start, "econ")
    be = monthly_breakeven(base, rows, start)
    lost = sum(r["lost"] for r in rows)
    print(f"--- {label}  (dispatcher start: {'none' if start is None else 'm%d' % start})")
    print(f"  cash profit (take-home)   Y1 {cash[0]:8.0f}  Y2 {cash[1]:8.0f}  Y3 {cash[2]:8.0f}  3yr {sum(cash):8.0f}")
    print(f"  econ profit (founder time at replacement) Y1 {econ[0]:8.0f}  Y2 {econ[1]:8.0f}  Y3 {econ[2]:8.0f}  3yr {sum(econ):8.0f}")
    print(f"  founder hrs/mo avg Y1 {fh[0]:5.1f}  Y2 {fh[1]:5.1f}  Y3 {fh[2]:5.1f} | max month {mx:5.1f}")
    print(f"  months founder-alone would need > {FOUNDER_CAP:.0f}h (CAP flag, counterfactual): {flag_months(rows, 'cap_req')}")
    print(f"  months realised founder hrs > {FOUNDER_CAP:.0f}h (OVER40 flag): {flag_months(rows, 'over')}")
    dem = sum(r['served_u'] for r in rows)
    y3lost = sum(r['lost'] for r in rows[24:]) / max(1e-9, sum(r['served_u'] for r in rows[24:]))
    print(f"  jobs cut by founder cap or disp cap: {lost:7.0f} of {dem:7.0f} demanded | Y3 share cut {y3lost:5.1%}")
    if start is not None:
        print(f"  dispatcher hrs/mo avg Y1 {dh[0]:5.1f} Y2 {dh[1]:5.1f} Y3 {dh[2]:5.1f} | cost Y1 {dcost[0]:6.0f} Y2 {dcost[1]:6.0f} Y3 {dcost[2]:6.0f}")
        fmt = lambda x: f"m{x}" if x else "none in 36m"
        print(f"  dispatcher monthly breakeven: {fmt(be)} | cash payback: {fmt(pb_cash)} | econ payback: {fmt(pb_econ)}")
    return dict(cash=cash, econ=econ, pb_cash=pb_cash, pb_econ=pb_econ)


def check():
    P = dict(S.MODE)
    rows = simulate(P, HOURS_LISTED, DISP, None, cap=1e9)
    ref = [2535, 14482, 28476]
    got = [ysum(rows, y, "cash") for y in (1, 2, 3)]
    ok = all(abs(g - r) < 1.5 for g, r in zip(got, ref))
    print("check vs reinvest2 r=0 (owner take-home):", [round(g) for g in got], "ref", ref, "PASS" if ok else "FAIL")
    return ok


def build_P():
    P = dict(S.MODE)
    return P


def start_scan(P, H):
    """Best hire month (1..36) for 3-yr cash and 3-yr economic profit, vs founder alone."""
    base = simulate(P, H, DISP, None)
    best = {"cash": (None, sum(ysum(base, y, "cash") for y in (1, 2, 3))),
            "econ": (None, sum(ysum(base, y, "econ") for y in (1, 2, 3)))}
    for m in range(1, 37):
        rows = simulate(P, H, DISP, m)
        for key in ("cash", "econ"):
            tot = sum(ysum(rows, y, key) for y in (1, 2, 3))
            if tot > best[key][1]:
                best[key] = (m, tot)
    return best


def main():
    if "--check" in sys.argv:
        sys.exit(0 if check() else 1)
    check()
    P = build_P()
    best = None
    for name, H in (("LISTED hours (owner_time.py modes)", HOURS_LISTED),
                    ("SKEPTIC hours (revised, assumed)", HOURS_SKEPTIC)):
        print(f"\n===== {name}, deterministic mode values =====")
        scores = {}
        for label, spec in (("Founder alone", None), ("Dispatcher from month 6", 6),
                            ("Dispatcher from month 12", 12), ("Hire when need > 32h", "trigger")):
            rows, base, start = run_case(P, H, DISP, spec)
            res = report(label, rows, base, start)
            scores[label] = (sum(res["econ"]), spec)
        sc = start_scan(P, H)
        print(f"  best hire month by 3-yr cash: {sc['cash'][0] or 'never'} (3yr {sc['cash'][1]:.0f}) | "
              f"by 3-yr econ: {sc['econ'][0] or 'never'} (3yr {sc['econ'][1]:.0f})")
        if name.startswith("SKEPTIC"):
            best = max(scores.items(), key=lambda kv: kv[1][0])
            print(f"  best of the four cases on 3-yr econ profit: {best[0]} = {best[1][0]:.0f}")
            D2 = dict(DISP, min_hr=10.0)
            rows, base, start = run_case(P, H, D2, 6)
            print(f"  sensitivity: m6 hire with 10 h/mo contract minimum: cash 3yr {sum(ysum(rows, y, 'cash') for y in (1, 2, 3)):.0f}"
                  f" | econ 3yr {sum(ysum(rows, y, 'econ') for y in (1, 2, 3)):.0f} | Y1 cash {ysum(rows, 1, 'cash'):.0f}")
    print(f"  dispatcher ceiling: {DISP['cap_hr']:.0f} h/mo at {HOURS_SKEPTIC['min_job']} min/job covers "
          f"~{(DISP['cap_hr'] - HOURS_SKEPTIC['min_cust'] / 60 * 20) * 60 / HOURS_SKEPTIC['min_job']:.0f} jobs/mo "
          f"(20 new contacts/mo assumed for the ceiling calc)")

    # ---------- Monte Carlo for the best case (skeptic hour ranges, sharp demand ranges, dispatcher ranges)
    label, (_, spec) = best
    N = 500
    rng = random.Random(2026)
    cash3, econ3, econ_y = [], [], [[], [], []]
    alone_cut, best_cut, alone_cap, best_over, disp_bind_any, pb_c, pb_e, beats = [], [], 0, 0, 0, 0, 0, 0
    for _ in range(N):
        d = S.draw(rng)
        H = {k: rng.triangular(v[0], v[2], v[1]) for k, v in RANGE_SKEPTIC.items()}
        D = dict(DISP)
        for k, v in DISP_RANGE.items():
            D[k] = rng.triangular(v[0], v[2], v[1])
        rows, base, start = run_case(d, H, D, spec)
        cash3.append(sum(ysum(rows, y, "cash") for y in (1, 2, 3)))
        e = [ysum(rows, y, "econ") for y in (1, 2, 3)]
        econ3.append(sum(e))
        for i in range(3):
            econ_y[i].append(e[i])
        dem_b = sum(r["served_u"] for r in base)
        alone_cut.append(sum(r["lost"] for r in base) / max(1e-9, dem_b))
        best_cut.append(sum(r["lost"] for r in rows) / max(1e-9, sum(r["served_u"] for r in rows)))
        alone_cap += any(r["cap_req"] for r in base)
        best_over += any(r["over"] for r in rows)
        disp_bind_any += any(r["disp_bind"] for r in rows)
        if start is not None:
            pb_c += payback(base, rows, start, "cash") is not None
            pb_e += payback(base, rows, start, "econ") is not None
        beats += sum(ysum(rows, y, "econ") for y in (1, 2, 3)) > sum(ysum(base, y, "econ") for y in (1, 2, 3))
    print(f"\n===== Monte Carlo, N={N}, best case = {label} (skeptic hour ranges; demand, dispatcher ranges) =====")
    for nm, xs in (("cash 3yr", cash3), ("econ 3yr", econ3), ("econ Y1", econ_y[0]),
                   ("econ Y2", econ_y[1]), ("econ Y3", econ_y[2])):
        print(f"  {nm:9s} P10 {S.pct(xs, .1):9.0f}  P50 {S.pct(xs, .5):9.0f}  P90 {S.pct(xs, .9):9.0f}  P(<0) {sum(x < 0 for x in xs) / N:5.1%}")
    print(f"  founder alone: share of demand cut by 40h cap, P10/P50/P90: {S.pct(alone_cut, .1):.1%} / {S.pct(alone_cut, .5):.1%} / {S.pct(alone_cut, .9):.1%}")
    print(f"  founder alone: draws where the cap binds in some month: {alone_cap / N:.0%}")
    print(f"  best case: share of demand still cut, P50 {S.pct(best_cut, .5):.1%}; draws with OVER40 realised: {best_over}; draws with dispatcher ceiling binding: {disp_bind_any / N:.0%}")
    if spec is not None:
        print(f"  best case cash payback within 36m: {pb_c / N:.0%} | econ payback within 36m: {pb_e / N:.0%}")
        print(f"  best case beats founder alone on 3yr econ profit in {beats / N:.0%} of draws")


if __name__ == "__main__":
    main()
