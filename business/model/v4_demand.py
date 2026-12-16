"""Demand and membership-join model for the Houston mobile-mechanic broker (demand angle).

Monthly, 36 months. Bottom-up join funnel with no paid ads:
  inbound web visits -> first paid job (book) -> membership offer -> take-up (logistic in savings ratio)
  + referrals from members, + partner leads, + B2B accounts (outreach: contacts x reply x meeting x close).
Renewal at each anniversary depends on usage type (value vs price), inertia (auto-renew default),
and bad experiences. Reputation (star rating, Bayesian-shrunk to 4.7) scales take-up and bookings.
Cannibalisation: a share phi of members would have bought the same oil changes at normal price anyway.

Every parameter is (pess, mid, opt) with a tag: SOURCED (cited in the report) or ASSUMED.
Unit costs per job come from the scratchpad sharp.py module (read-only import).

Run:  PYTHONPATH=. python3 -u v4_demand.py (from business/model)
"""
import sys, math, random
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sharp as S

# name: (pess, mid, opt, tag, note)
PAR = {
    # inbound traffic, no paid ads
    "visits0":    (15, 30, 60, "ASSUMED", "relevant site/GBP visits in month 1 (no ads)"),
    "visits_g":   (0.02, 0.05, 0.08, "ASSUMED", "monthly growth of visits (reviews, local SEO)"),
    "visits_cap": (100, 200, 400, "ASSUMED", "visits/month ceiling without paid media"),
    "book_rate":  (0.02, 0.03, 0.05, "ASSUMED", "visit -> paid first job"),
    "view_share": (0.10, 0.15, 0.25, "ASSUMED", "visits that reach the membership offer"),
    "offer_rate": (0.60, 0.80, 0.95, "ASSUMED", "first jobs where the plan is offered at checkout"),
    # take-up response to price
    "pmax":       (0.15, 0.30, 0.45, "ASSUMED", "logistic ceiling on take-up of offered customers"),
    "wj":         (0.20, 0.25, 0.35, "ASSUMED", "logistic width on savings ratio (V/F-1)"),
    "prem":       (0.00, 0.15, 0.30, "ASSUMED", "mobile convenience premium over shop price"),
    "shop_oil":   (66.0, 66.0, 66.0, "GIVEN", "average single oil change (user brief)"),
    "cap":        (3.0, 3.0, 3.0, "GIVEN", "covered oil changes per year (plan design, full.py)"),
    "rot_val":    (30.0, 30.0, 30.0, "ASSUMED", "value of a tire rotation to the member"),
    "rot_take":   (0.3, 0.5, 0.7, "ASSUMED", "share of members who use the rotation"),
    "rot_cost":   (15.0, 21.0, 28.0, "ASSUMED", "mechanic payout for a rotation (full.py rot_pay)"),
    # referrals, partners, B2B
    "ref_rate":   (0.05, 0.12, 0.20, "ASSUMED", "referrals per member per year"),
    "ref_warm":   (1.0, 1.5, 2.0, "ASSUMED", "take-up multiplier for a referred lead"),
    "p_rate":     (0.05, 0.20, 0.40, "ASSUMED", "partners signed per month (from month 4)"),
    "p_leads":    (2, 4, 8, "ASSUMED", "leads per active partner per month"),
    "p_churn":    (0.25, 0.10, 0.05, "ASSUMED", "partner loss per year"),
    "c_cap":      (40, 80, 150, "ASSUMED", "outreach contacts/month ceiling (owner-time bound)"),
    "c_add":      (0.5, 2.0, 4.0, "ASSUMED", "contacts/month added per month of outreach"),
    "reply":      (0.02, 0.05, 0.09, "ASSUMED", "cold B2B reply rate"),
    "meet":       (0.30, 0.40, 0.50, "ASSUMED", "share of replies that book a meeting"),
    "close":      (0.10, 0.20, 0.30, "ASSUMED", "share of meetings that sign"),
    "units":      (2, 4, 10, "ASSUMED", "member vehicles/units per signed account"),
    "unit_take":  (0.30, 0.50, 0.70, "ASSUMED", "share of an account's units that enrol"),
    "acc_disc":   (0.85, 0.85, 0.85, "ASSUMED", "account price vs retail plan price"),
    "lead_book":  (0.6, 0.8, 0.9, "ASSUMED", "share of referred/partner leads that book a job"),
    # renewal
    "r_ceil":     (0.85, 0.90, 0.93, "ASSUMED", "ceiling: 1 - vehicle sold/totalled per year"),
    "inertia":    (0.25, 0.45, 0.55, "ASSUMED", "share who auto-renew without re-checking value"),
    "w_r":        (0.30, 0.40, 0.60, "ASSUMED", "logistic width of renewal on savings ratio"),
    "bad_pen":    (0.80, 0.60, 0.40, "ASSUMED", "renewal cut at full bad-experience share"),
    # reputation and bad experiences
    "b_bad":      (0.10, 0.05, 0.02, "ASSUMED", "share of jobs with a bad experience (1-star)"),
    "review_rate": (0.20, 0.30, 0.40, "ASSUMED", "reviews left per job"),
    "lam":        (1.2, 0.8, 0.5, "ASSUMED", "take-up/booking drop per star below 4.7 (floor 0.3x)"),
    # cannibalisation
    "phi":        (0.70, 0.50, 0.30, "ASSUMED", "share of members who would have bought anyway at normal price"),
    # unit costs and fixed costs (sharp/full.py where marked)
    "disp":       (0.008, 0.008, 0.008, "SHARP", "dispute/refund rate used in sharp.job"),
    "parts_oil":  (30.0, 35.0, 45.0, "ASSUMED", "oil filter+oil retail parts"),
    "parts_gm":   (0.15, 0.28, 0.40, "ASSUMED", "parts gross margin (parts.py)"),
    "ins":        (45.0, 85.0, 122.0, "SHARP", "monthly insurance (sharp.R)"),
    "connect":    (2.0, 2.0, 2.0, "SHARP", "$/active mechanic/month (sharp.CONNECT_ACCT)"),
    "cap_job":    (12.0, 18.0, 25.0, "SHARP", "jobs/month per mechanic (sharp.R cap_job)"),
    "soft":       (40.0, 40.0, 40.0, "ASSUMED", "membership billing/CRM tool per month (plan only)"),
    "W":          (23.0, 23.0, 23.0, "ASSUMED", "owner time valued at replacement $/hr (full.py)"),
    "min_job":    (3.0, 6.0, 12.0, "ASSUMED", "owner minutes per job (dispatch, texts, invoice)"),
    "min_mem":    (10.0, 15.0, 25.0, "ASSUMED", "owner minutes to onboard a member"),
    "hr_acct":    (2.5, 3.8, 6.0, "ASSUMED", "owner hours per signed account (5.1 meetings x 0.75h, owner_time.py)"),
    "hr_partner": (0.5, 1.0, 2.0, "ASSUMED", "owner hours per active partner per month"),
    "contacts_per_hr": (6.0, 8.0, 10.0, "ASSUMED", "outreach contacts per owner hour"),
    "mech_onb_h": (2.0, 4.0, 8.0, "ASSUMED", "owner hours to onboard a new mechanic (owner_time.py)"),
    "n0":         (10.0, 10.0, 10.0, "ASSUMED", "prior reviews in the rating shrinkage"),
}

# usage types: annual covered-type oil changes per vehicle, mix of the vehicle base (ASSUMED)
TYPES = [dict(name="light", u=1.5, w=0.35),     # ~7k-mile synthetic intervals, ~10k mi/yr
         dict(name="typical", u=2.3, w=0.45),   # ~5k-7.5k intervals, ~13.5k mi/yr (FHWA-scale average)
         dict(name="heavy", u=5.0, w=0.20)]     # rideshare/delivery drivers, 40k+ mi/yr

def sig(x):
    return 1.0 / (1.0 + math.exp(-max(-60.0, min(60.0, x))))

def pval(P, k):
    return P[k]

def base_P(case="mid"):
    i = {"pess": 0, "mid": 1, "opt": 2}[case]
    return {k: v[i] for k, v in PAR.items()}

def take(P, F, u, mrep):
    """Take-up of an offered customer of usage u at annual price F (logistic in savings ratio)."""
    V = min(u, P["cap"]) * P["shop_oil"] * (1 + P["prem"]) + P["rot_take"] * P["rot_val"]
    s = V / F - 1.0
    return min(1.0, mrep * P["pmax"] * sig(s / P["wj"]))

def renew(P, u, price, bad_share):
    """Renewal probability at an anniversary for usage u, price, and bad-experience share."""
    V = min(u, P["cap"]) * P["shop_oil"] * (1 + P["prem"]) + P["rot_take"] * P["rot_val"]
    s = V / price - 1.0
    r = P["r_ceil"] * (P["inertia"] + (1 - P["inertia"]) * sig(s / P["w_r"]))
    r *= (1 - P["bad_pen"] * bad_share)
    return max(0.0, min(1.0, r))

def contacts_fn(P, t):
    if t < 3:
        return 0.0
    return min(P["c_cap"], 20.0 + P["c_add"] * (t - 1))

def sim(P, F, plan=True, early_b=None, months=36, ext=True):
    """plan=False: no membership (baseline, consumer web funnel only).
    ext=False: membership only (no partner, B2B channels); referrals from members still count."""
    oil = S.job("oil", P["disp"])
    rep = S.job("repair", P["disp"])
    c_oil = oil["c"]                        # normal-price oil visit contribution (sharp.job)
    c_job = 0.7 * c_oil + 0.3 * rep["c"]    # average first job contribution
    cov_cost = (oil["payout"] + P["parts_oil"] * (1 - P["parts_gm"]) + S.VAR
                + S.PAYOUT_FIX + S.PAYOUT_PCT * oil["payout"])   # cost of one covered visit to us
    b = [(early_b if (early_b is not None and t <= 6) else P["b_bad"]) for t in range(1, months + 1)]
    stars = 0.0; nrev = 0.0; prior = 4.7
    cohorts = []; partners = 0.0; prev_active = 0.0; prev_mech = 0
    rows = []
    for t in range(1, months + 1):
        rating = (P["n0"] * prior + stars) / (P["n0"] + nrev)
        mrep = min(1.0, max(0.3, 1.0 - P["lam"] * (prior - rating)))
        visits = min(P["visits_cap"], P["visits0"] * (1 + P["visits_g"]) ** (t - 1))
        bookings = visits * P["book_rate"] * mrep
        # anniversary renewals
        for co in cohorts:
            if t > co["t0"] and (t - co["t0"]) % 12 == 0:
                window = b[t - 13:t - 1]
                mb = sum(window) / len(window)
                bad = 1 - (1 - mb) ** co["u"]
                co["alive"] *= renew(P, co["u"], co["price"], bad)
        joins = dict(web=0.0, job=0.0, ref=0.0, partner=0.0, b2b=0.0)
        stripe = 0.0; refs = 0.0; leads = 0.0; accts = 0.0
        if plan and t >= 2:
            F_b2b = F * P["acc_disc"]
            refs = prev_active * P["ref_rate"] / 12.0
            if ext and t >= 4:
                partners = partners * (1 - P["p_churn"] / 12.0) + P["p_rate"]
            leads = partners * P["p_leads"] if ext else 0.0
            web = visits * P["view_share"] * (1 - P["book_rate"])
            job = bookings * P["offer_rate"]
            accts = contacts_fn(P, t - 2) * P["reply"] * P["meet"] * P["close"] if ext else 0.0
            for ty in TYPES:
                u, w = ty["u"], ty["w"]
                tk = take(P, F, u, mrep)
                n_web = web * tk * w; n_job = job * tk * w
                n_ref = refs * P["ref_warm"] * tk * w
                n_part = leads * tk * w
                n_b2b = accts * P["units"] * P["unit_take"] * w
                joins["web"] += n_web; joins["job"] += n_job; joins["ref"] += n_ref
                joins["partner"] += n_part; joins["b2b"] += n_b2b
                n_cons = n_web + n_job + n_ref + n_part
                if n_cons > 0:
                    cohorts.append(dict(t0=t, u=u, price=F, alive=n_cons))
                    stripe += n_cons * (S.SPCT * F + S.SFIX)
                if n_b2b > 0:
                    cohorts.append(dict(t0=t, u=u, price=F_b2b, alive=n_b2b))
                    stripe += n_b2b * (S.SPCT * F_b2b + S.SFIX)
        new_members = sum(joins.values())
        # economics of members
        covered = 0.0; excess = 0.0; rev = 0.0; rot = 0.0; active = 0.0
        for co in cohorts:
            a = co["alive"]; u = co["u"]
            if a <= 0:
                continue
            active += a
            covered += min(u, P["cap"]) / 12.0 * a
            excess += max(0.0, u - P["cap"]) / 12.0 * a
            rev += a * co["price"] / 12.0
            rot += a * P["rot_take"] * P["rot_cost"] / 12.0
        jobs_visits = (covered + excess) if plan else 0.0
        if plan:
            mem = (rev - covered * cov_cost - rot
                   + (1 - P["phi"]) * excess * c_oil - P["phi"] * covered * c_oil - stripe)
        else:
            mem = 0.0
        extra_b = (refs + leads) * P["lead_book"] if plan else 0.0
        contrib_book = (bookings + extra_b) * c_job
        jobs = bookings + extra_b + jobs_visits
        mech = max(1, math.ceil(jobs / P["cap_job"]))
        new_mech = max(0, mech - prev_mech); prev_mech = mech
        fixed = P["ins"] + (15 if t <= 6 else 75) + (P["soft"] if (plan and t >= 2) else 0.0)
        mech_cost = P["connect"] * mech + P["mech_onb_h"] * P["W"] * new_mech
        hours = jobs * P["min_job"] / 60.0 + 3.0
        if plan:
            hours += new_members * P["min_mem"] / 60.0
            if ext:
                hours += accts * P["hr_acct"] + partners * P["hr_partner"]
                hours += contacts_fn(P, t) / P["contacts_per_hr"]
        owner = P["W"] * hours
        pre = contrib_book + mem - fixed - mech_cost
        profit = pre - owner
        # reputation update: jobs this month (bookings and member visits) get reviews
        jobs_done = bookings + extra_b + jobs_visits
        nrev += jobs_done * P["review_rate"]
        stars += jobs_done * P["review_rate"] * (5 * (1 - b[t - 1]) + 1 * b[t - 1])
        prev_active = active
        rows.append(dict(t=t, joins=new_members, j_web=joins["web"], j_job=joins["job"], j_ref=joins["ref"],
                         j_part=joins["partner"], j_b2b=joins["b2b"], active=active, bookings=bookings,
                         jobs=jobs, mech=mech, mrep=mrep, rating=rating, profit=profit, pre=pre,
                         owner=owner, rev=rev, mem=mem, contrib_book=contrib_book, fixed=fixed,
                         mech_cost=mech_cost, partners=partners))
    return rows

def yr(rows, y, key):
    return sum(r[key] for r in rows[12 * (y - 1):12 * y])

def avg_yr(rows, y, key):
    return yr(rows, y, key) / 12.0

def line(label, rows, base):
    p = [yr(rows, y, "profit") for y in (1, 2, 3)]
    bp = [yr(base, y, "profit") for y in (1, 2, 3)]
    inc3 = sum(p) - sum(bp)
    return (f"{label:10s} plan profit Y1 {p[0]:8.0f} Y2 {p[1]:8.0f} Y3 {p[2]:8.0f} | 3yr {sum(p):8.0f}"
            f" | baseline 3yr {sum(bp):8.0f} | plan-baseline {inc3:8.0f}")

def funnel_report(name, rows):
    j = {k: [avg_yr(rows, y, k) for y in (1, 2, 3)] for k in ("joins", "j_web", "j_job", "j_ref", "j_part", "j_b2b")}
    m36 = rows[-1]
    print(f"  {name}: joins/mo avg  Y1 {j['joins'][0]:.2f}  Y2 {j['joins'][1]:.2f}  Y3 {j['joins'][2]:.2f} | "
          f"Y3 split web {j['j_web'][2]:.2f} job {j['j_job'][2]:.2f} ref {j['j_ref'][2]:.2f} "
          f"partner {j['j_part'][2]:.2f} b2b {j['j_b2b'][2]:.2f}")
    print(f"      joins/mo at m12 {rows[11]['joins']:.2f}, m24 {rows[23]['joins']:.2f}, m36 {rows[35]['joins']:.2f}; "
          f"active members m12 {rows[11]['active']:.0f}, m24 {rows[23]['active']:.0f}, m36 {m36['active']:.0f}; "
          f"visits-based bookings/mo Y3 {avg_yr(rows,3,'bookings'):.1f}; rating m36 {m36['rating']:.2f}; mrep m36 {m36['mrep']:.2f}")

def renew_table(P, F):
    out = []
    for ty in TYPES:
        r = renew(P, ty["u"], F, 0.0)
        tk = take(P, F, ty["u"], 1.0)
        out.append((ty["name"], ty["u"], ty["w"], tk, r))
    return out

def blended(P, F):
    rt = renew_table(P, F)
    rn = sum(w * r for _, _, w, _, r in rt)
    tk = sum(w * t for _, _, w, t, _ in rt)
    return rn, tk

def inertia_for_renewal(P, F, target):
    """Auto-renew share needed to reach a target blended renewal (bisection)."""
    lo, hi = 0.0, 1.0
    for _ in range(60):
        mid = (lo + hi) / 2
        Q = dict(P, inertia=mid)
        if blended(Q, F)[0] < target:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

if __name__ == "__main__":
    F = 300.0
    W = PAR["W"][1]
    print("=== Demand model: annual plan at F=$%d, 36 months, profit after owner time at $%.0f/h ===" % (F, W))
    print("Plan live from month 2. 'full' adds partners and B2B accounts; 'member-only' has membership offers and member referrals only.")
    print("Baseline = same brokerage with no membership (consumer web funnel, per-job pricing).\n")
    for case in ("pess", "mid", "opt"):
        P = base_P(case)
        base = sim(P, F, plan=False)
        full = sim(P, F, plan=True, ext=True)
        mo = sim(P, F, plan=True, ext=False)
        print(f"[{case}] baseline 3yr {sum(yr(base,y,'profit') for y in (1,2,3)):8.0f} (Y1 {yr(base,1,'profit'):7.0f} Y2 {yr(base,2,'profit'):7.0f} Y3 {yr(base,3,'profit'):7.0f})")
        for lab, rows in (("full", full), ("member-only", mo)):
            p = [yr(rows, y, "profit") for y in (1, 2, 3)]
            print(f"   {lab:12s} plan 3yr {sum(p):8.0f} (Y1 {p[0]:7.0f} Y2 {p[1]:7.0f} Y3 {p[2]:7.0f}) | minus baseline {sum(p)-sum(yr(base,y,'profit') for y in (1,2,3)):8.0f}")
            print(f"      joins/mo avg Y1 {avg_yr(rows,1,'joins'):.2f} Y2 {avg_yr(rows,2,'joins'):.2f} Y3 {avg_yr(rows,3,'joins'):.2f} | "
                  f"joins/mo at m12 {rows[11]['joins']:.2f} m24 {rows[23]['joins']:.2f} m36 {rows[35]['joins']:.2f} | "
                  f"active members m12 {rows[11]['active']:.0f} m24 {rows[23]['active']:.0f} m36 {rows[35]['active']:.0f}")
            print(f"      Y3 joins split: web {avg_yr(rows,3,'j_web'):.2f} job {avg_yr(rows,3,'j_job'):.2f} referral {avg_yr(rows,3,'j_ref'):.2f} "
                  f"partner {avg_yr(rows,3,'j_part'):.2f} B2B units {avg_yr(rows,3,'j_b2b'):.2f}")
        rn, tk = blended(P, F)
        print(f"      renewal blended {rn:.2f}; take-up at usage mix {tk:.3f}; bookings/mo Y3 {avg_yr(full,3,'bookings'):.1f}; rating m36 {full[-1]['rating']:.2f}\n")

    print("Per-type renewal and take-up at F=$300, mid case:")
    Pm = base_P("mid")
    for name, u, w, tk, r in renew_table(Pm, F):
        print(f"  {name:8s} u={u:.1f} w={w:.2f}: take-up {tk:.3f}  renewal {r:.2f}")
    need = inertia_for_renewal(Pm, F, 0.70)
    print(f"  auto-renew share needed for 70% blended renewal at $300: {need:.2f} (mid assumes {Pm['inertia']:.2f})")
    rn250 = blended(Pm, 250.0)[0]; rn200 = blended(Pm, 200.0)[0]
    print(f"  blended renewal at $250 {rn250:.2f}, at $200 {rn200:.2f}")

    print("\nPrice table, mid case, full / member-only (joins Y2 per month; members m36; 3yr plan minus baseline):")
    base_m = sim(Pm, F, plan=False)
    for Fx in (200.0, 250.0, 300.0, 350.0, 400.0):
        fu = sim(Pm, Fx, plan=True, ext=True); mo = sim(Pm, Fx, plan=True, ext=False)
        rn, tk = blended(Pm, Fx)
        b3 = sum(yr(base_m, y, "profit") for y in (1, 2, 3))
        print(f"  F=${Fx:4.0f}: take-up {tk:.3f} renewal {rn:.2f} | full: joins Y2 {avg_yr(fu,2,'joins'):.2f} m36 members {fu[-1]['active']:6.1f} minus base {sum(yr(fu,y,'profit') for y in (1,2,3))-b3:8.0f}"
              f" | member-only: joins Y2 {avg_yr(mo,2,'joins'):.2f} m36 members {mo[-1]['active']:6.1f} minus base {sum(yr(mo,y,'profit') for y in (1,2,3))-b3:8.0f}")

    print("\nBad first members (25% of jobs in months 1-6 are bad), mid case, full model:")
    ok = sim(Pm, F, plan=True, ext=True); bad = sim(Pm, F, plan=True, early_b=0.25, ext=True)
    print(f"  joins m7-12 avg ok {sum(r['joins'] for r in ok[6:12])/6:.2f} vs bad {sum(r['joins'] for r in bad[6:12])/6:.2f}; "
          f"joins Y2 ok {avg_yr(ok,2,'joins'):.2f} vs bad {avg_yr(bad,2,'joins'):.2f}; "
          f"members m36 ok {ok[-1]['active']:.1f} vs bad {bad[-1]['active']:.1f}; rating m12 bad {bad[11]['rating']:.2f}; "
          f"3yr profit ok {sum(yr(ok,y,'profit') for y in (1,2,3)):.0f} vs bad {sum(yr(bad,y,'profit') for y in (1,2,3)):.0f}")
    # stress: few reviews, the prior is weak (n0=3), one bad review cluster
    Ps = dict(Pm, n0=3.0)
    ok_s = sim(Ps, F, plan=True); bad_s = sim(Ps, F, plan=True, early_b=0.25)
    print(f"  stress n0=3 (small-review profile): joins Y2 ok {avg_yr(ok_s,2,'joins'):.2f} vs bad {avg_yr(bad_s,2,'joins'):.2f}; "
          f"rating m6 bad {bad_s[5]['rating']:.2f}; mrep m6 bad {bad_s[5]['mrep']:.2f}; members m36 ok {ok_s[-1]['active']:.1f} vs bad {bad_s[-1]['active']:.1f}")

    print("\nMonte Carlo, middle case, 500 draws, F=$300 (triangular pess/mid/opt on every parameter):")
    rng = random.Random(11)
    N = 500
    res = {"full": [], "mo": []}; inc = {"full": [], "mo": []}; j2 = {"full": [], "mo": []}; mem36 = {"full": [], "mo": []}
    draws = []
    for _ in range(N):
        d = {}
        for k, (lo, mi, hi, tag, note) in PAR.items():
            a, c = min(lo, hi), max(lo, hi)
            d[k] = rng.triangular(a, c, mi) if a < c else mi
        base_d = sim(d, F, plan=False)
        b3 = sum(yr(base_d, y, "profit") for y in (1, 2, 3))
        for lab, ext in (("full", True), ("mo", False)):
            rows = sim(d, F, plan=True, ext=ext)
            p3 = sum(yr(rows, y, "profit") for y in (1, 2, 3))
            res[lab].append(p3); inc[lab].append(p3 - b3); j2[lab].append(avg_yr(rows, 2, "joins")); mem36[lab].append(rows[-1]["active"])
            if lab == "full":
                draws.append((d, p3))
    def pct(xs, p):
        xs = sorted(xs); i = p * (len(xs) - 1); lo = int(math.floor(i)); hi = min(lo + 1, len(xs) - 1)
        return xs[lo] + (xs[hi] - xs[lo]) * (i - lo)
    for lab in ("full", "mo"):
        nm = "full (partners+B2B)" if lab == "full" else "member-only"
        print(f"  {nm}: 3yr plan profit P10 {pct(res[lab],.1):8.0f} P50 {pct(res[lab],.5):8.0f} P90 {pct(res[lab],.9):8.0f} | "
              f"minus baseline P10 {pct(inc[lab],.1):8.0f} P50 {pct(inc[lab],.5):8.0f} P90 {pct(inc[lab],.9):8.0f} | beats baseline {sum(x>0 for x in inc[lab])/N:.0%}")
        print(f"      joins/mo Y2 P10 {pct(j2[lab],.1):.2f} P50 {pct(j2[lab],.5):.2f} P90 {pct(j2[lab],.9):.2f}; members m36 P50 {pct(mem36[lab],.5):.0f}")
    ps = [p for _, p in draws]
    rk = {k: S.spearman([d[k] for d, _ in draws], ps) for k in PAR if PAR[k][0] != PAR[k][2]}
    top = sorted(rk.items(), key=lambda kv: -abs(kv[1]))[:8]
    print("  Drivers of 3yr full-plan profit (Spearman):", ", ".join(f"{k} {v:+.2f}" for k, v in top))
