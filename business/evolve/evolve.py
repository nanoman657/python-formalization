#!/usr/bin/env python3
"""Evolving business model for the Houston mobile-mechanic broker.

Everything the model believes lives in state.json:

  strategies   candidate business models. Each has monthly schedules (fixed costs, founder base hours,
               planned sales hours, driver multiplier, agent months) and constants. The same simulate()
               runs every strategy.
  hypotheses   every load-bearing unknown, one per (strategy, role). Each has a prior, an append-only
               evidence list, and a `test` that says how to measure it in the real world.
  history      every pivot the engine applied, with the evidence that caused it.

Hypothesis types (conjugate, so posteriors are exact):
  count_rate  an event rate per unit of exposure. Gamma-Poisson.
              prior    {"mean": m, "k": k}   k = pseudo-events behind the prior mean
              evidence {"count": c, "exposure": e, "source": ..., "date": ...}
  value       a dollar amount or unit count. Normal-Normal.
              prior    {"mean": m, "sd": s}
              evidence {"value": x, "se": s_obs, "source": ..., "date": ...}

Roles used by simulate():
  driver      new accounts per unit of exposure (per sales hour, or per month)         count_rate
  referral    referred accounts per billed account-month                              count_rate
  churn       share of billed accounts lost per month                                 count_rate
  agent_rate  accounts signed per commission agent per agent-month                    count_rate
  margin      profit per billed account-month (or per job) after variable costs       value
  fee         account fee per billed account-month                                    value
  visit_cost  cost of one free referral visit                                         value
  commission  paid per agent-signed account                                           value
  pool        reachable market size; saturates the driver                             value

Decision rules:
  * A hypothesis is SUPPORTED when P(profitable side of its break-even) >= 0.8, REFUTED when <= 0.2,
    otherwise OPEN. Break-even is where year-1 profit after founder is zero, with every other
    hypothesis held at its posterior mean.
  * A strategy is VIABLE when P(year-1 profit after founder > 0) >= 0.5, P(cash never below 0) >= 0.9,
    and P(founder hours within the cap) >= 0.9.
  * PIVOT when the active strategy is not viable or has a refuted load-bearing hypothesis
    (|Spearman rho| >= 0.3 with year-1 profit). The new strategy is the viable, unrefuted alternative with
    the highest mean year-1 profit. Every strategy is re-tested on every run, so a dormant one re-enters
    when its hypotheses change.
  * CONSIDER when the active strategy is fine but an unrefuted viable alternative beats it by more than
    $1,000 expected year-1 profit. The engine recommends and never switches on its own.

Not modelled: founder sales timing, hiring and pricing are re-optimised by nothing here. Schedules are the
plan's and stay fixed while hypotheses move. The fleet strategy reproduces its source model; the other
strategies are reduced forms calibrated to their recorded year-1 result (see build_state.py).
"""
import argparse
import json
import math
import os
import random
import sys
from datetime import date

HERE = os.path.dirname(os.path.abspath(__file__))
STATE_PATH = os.path.join(HERE, "state.json")

CAPITAL = 2000.0
MONTHS = 36
FOUNDER_RATE = 24.0
FOUNDER_CAP_H = 43.33          # 10 hours a week
RHO_LOAD = 0.3
SUPPORT_P = 0.8
REFUTE_P = 0.2
VIABLE_P_PROFIT = 0.5
VIABLE_P_CASH = 0.9
VIABLE_P_HOURS = 0.9
CONSIDER_MARGIN = 1000.0
ROLE_HI = {"churn": 1.0}


# ---------- state I/O ----------

def load(path=STATE_PATH):
    with open(path) as f:
        return json.load(f)


def save(st, path=STATE_PATH):
    with open(path, "w") as f:
        json.dump(st, f, indent=2)
        f.write("\n")


# ---------- posteriors ----------

def _rate_post(h):
    k = h["prior"]["k"]
    a = k
    b = k / h["prior"]["mean"]
    for e in h["evidence"]:
        q = e.get("quality", 1.0)
        a += q * e["count"]
        b += q * e["exposure"]
    return a, b


def _obs_precision(e):
    """Information carried by one value observation. Quality q scales it: q = 0.5 counts half as much.

    New-style evidence gives n observations with a per-observation sd, so the standard error is sd/sqrt(n).
    Legacy evidence gives the standard error directly.
    """
    q = e.get("quality", 1.0)
    if "n" in e:
        return q * e["n"] / e["sd_obs"] ** 2
    return q / e["se"] ** 2


def _value_post(h):
    prec = 1.0 / h["prior"]["sd"] ** 2
    s = h["prior"]["mean"] * prec
    for e in h["evidence"]:
        w = _obs_precision(e)
        prec += w
        s += w * e["value"]
    return s / prec, math.sqrt(1.0 / prec)


def post_mean(h):
    if h["type"] == "count_rate":
        a, b = _rate_post(h)
        return a / b
    return _value_post(h)[0]


def post_sd(h):
    if h["type"] == "count_rate":
        a, b = _rate_post(h)
        return math.sqrt(a) / b
    return _value_post(h)[1]


def interval80(h):
    """Approximate 80% range of the posterior mean, normal approximation, floored at zero for rates."""
    m, sd = post_mean(h), post_sd(h)
    lo, hi = m - 1.2816 * sd, m + 1.2816 * sd
    if h["type"] == "count_rate":
        lo = max(0.0, lo)
    return lo, hi


def data_effective(h):
    """Effective amount of data behind the posterior: exposure for rates, observations for values, quality-weighted."""
    if h["type"] == "count_rate":
        return sum(e.get("quality", 1.0) * e["exposure"] for e in h["evidence"])
    return sum(e.get("quality", 1.0) * e.get("n", 1) for e in h["evidence"])


def data_weight(h):
    """Share of the posterior's information that comes from data rather than the prior."""
    if h["type"] == "count_rate":
        data = sum(e.get("quality", 1.0) * e["exposure"] for e in h["evidence"])
        prior = h["prior"]["k"] / h["prior"]["mean"]
        return data / (data + prior) if data else 0.0
    prior = 1.0 / h["prior"]["sd"] ** 2
    data = sum(_obs_precision(e) for e in h["evidence"])
    return data / (data + prior) if data else 0.0


def draw(h, rng):
    if h["type"] == "count_rate":
        a, b = _rate_post(h)
        return rng.gammavariate(a, 1.0 / b)          # gammavariate takes a scale, 1/b
    mu, sd = _value_post(h)
    return rng.gauss(mu, sd)


def record(st, hid, count=None, exposure=None, value=None, se=None, n=None, sd_obs=None,
           quality=1.0, source="", when=None):
    """Add one piece of evidence. quality is in (0, 1]: 1 for logged data, lower for recalled or estimated data.

    count_rate: give count and exposure. value: give value and either (n, sd_obs) or se.
    """
    h = st["hypotheses"][hid]
    when = when or date.today().isoformat()
    if not (0.0 < quality <= 1.0):
        raise ValueError("quality must be in (0, 1]")
    if h["type"] == "count_rate":
        if count is None or exposure is None or exposure <= 0:
            raise ValueError(f"{hid} is a count_rate: give --count and a positive --exposure ({h['unit']})")
        h["evidence"].append(dict(count=float(count), exposure=float(exposure), quality=quality,
                                  source=source, date=when))
    elif n is not None and sd_obs is not None:
        if value is None or n <= 0 or sd_obs <= 0:
            raise ValueError(f"{hid} is a value: give --value, a positive --n and a positive --sd")
        h["evidence"].append(dict(value=float(value), n=float(n), sd_obs=float(sd_obs), quality=quality,
                                  source=source, date=when))
    else:
        if value is None or se is None or se <= 0:
            raise ValueError(f"{hid} is a value: give --value and either --n with --sd, or --se")
        h["evidence"].append(dict(value=float(value), se=float(se), quality=quality, source=source, date=when))
    return h


# ---------- the monthly engine ----------

def simulate(s, H):
    """Run strategy s with hypothesis values H (role -> number). Missing roles default to zero or none."""
    sch = s["schedules"]
    cons = s.get("constants", {})
    flow = s["model"] == "flow"
    pool = H.get("pool")
    S_prev = 0.0      # billed accounts at the end of last month
    cum = 0.0         # accounts signed so far, for saturation
    cash = CAPITAL
    profit, founder, billing, new, cash_path, active = [], [], [], [], [], []
    onboard = cons.get("onboard_h", 0.0)
    for i in range(MONTHS):
        sat = 1.0 if pool is None else max(0.0, 1.0 - cum / max(pool, 1.0))
        rate = H.get("driver", 0.0) * sch["mult"][i] * sat          # accounts per sales hour, or per month
        ag = H.get("agent_rate", 0.0) * sch["agents"][i]
        if flow:
            bill, refs, S = None, 0.0, None
        else:
            hz = min(1.0, H.get("churn", 0.0))
            refs = H.get("referral", 0.0) * S_prev
            bill = S_prev * (1.0 - hz) + refs          # signed accounts bill from the next month
        sales = sch["sales_h"][i]
        if s["driver_per"] == "sales_hour" and cons.get("cap_sales_hours"):
            # sales hours fill whatever founder capacity is left after the rest of the month (round 2 rule)
            rest = (sch["base_h"][i] + cons.get("ongoing_h", 0.0) * (0.0 if flow else bill)
                    + cons.get("onboard_ref_h", 0.0) * refs + onboard * ag)
            sales = min(sales, max(0.0, FOUNDER_CAP_H - rest) / (1.0 + onboard * rate))
        out = rate * sales if s["driver_per"] == "sales_hour" else rate
        n = out + ag
        if flow:
            bill, S = n, n
        else:
            S = bill + n
        cum += n
        p = (bill * (H.get("margin", 0.0) + H.get("fee", 0.0))
             - refs * H.get("visit_cost", 0.0)
             - ag * H.get("commission", 0.0)
             - sch["fixed"][i])
        f = (sch["base_h"][i] + sales + cons.get("ongoing_h", 0.0) * bill
             + onboard * n + cons.get("onboard_ref_h", 0.0) * refs)
        cash += p
        profit.append(p); founder.append(f); billing.append(bill); new.append(n)
        cash_path.append(cash); active.append(S)
        S_prev = S
    fcost = [FOUNDER_RATE * f for f in founder]
    return dict(
        y1=sum(profit[:12]) - sum(fcost[:12]),
        y3=sum(profit) - sum(fcost),
        min_cash=min(cash_path),
        max_founder=max(founder),
        profit=profit, founder=founder, billing=billing, new=new, active=active,
    )


def y1(s, H):
    return simulate(s, H)["y1"]


# ---------- break-even and sensitivity ----------

def _bounds(h, mean):
    if h["role"] in ROLE_HI:
        return 0.0, ROLE_HI[h["role"]]
    if h["type"] == "count_rate":
        return 0.0, max(10.0 * mean, 1e-6)
    scale = max(abs(mean), 1.0)
    return -10.0 * scale, 10.0 * scale


def breakeven(s, base, role, lo, hi):
    """Value of `role` at which year-1 profit after founder is zero, others at `base`. None if no sign change."""
    def f(x):
        H = dict(base)
        H[role] = x
        return y1(s, H) > 0
    flo, fhi = f(lo), f(hi)
    if flo == fhi:
        return None
    for _ in range(100):
        mid = 0.5 * (lo + hi)
        if f(mid) == fhi:
            hi = mid
        else:
            lo = mid
    return 0.5 * (lo + hi)


def spearman(x, y):
    def ranks(v):
        order = sorted(range(len(v)), key=lambda i: v[i])
        r = [0.0] * len(v)
        for pos, i in enumerate(order):
            r[i] = float(pos)
        return r
    rx, ry = ranks(x), ranks(y)
    n = len(x)
    mx, my = sum(rx) / n, sum(ry) / n
    num = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    den = math.sqrt(sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry))
    return num / den if den else 0.0


def pct(xs, q):
    xs = sorted(xs)
    return xs[min(len(xs) - 1, int(q * len(xs)))]


# ---------- evaluation ----------

def strategy_hyps(st, sid):
    return {h["role"]: (hid, h) for hid, h in st["hypotheses"].items() if h["strategy"] == sid}


def evaluate(st, draws=2000, seed=1):
    report = {}
    for sid, s in st["strategies"].items():
        if s.get("retired"):
            continue
        roles = strategy_hyps(st, sid)
        base = {r: post_mean(h) for r, (_, h) in roles.items()}
        rng = random.Random(f"{seed}-{sid}")
        samples = {r: [] for r in roles}
        Y1, MINC, MAXF = [], [], []
        for _ in range(draws):
            H = {r: draw(h, rng) for r, (_, h) in roles.items()}
            for r in roles:
                samples[r].append(H[r])
            res = simulate(s, H)
            Y1.append(res["y1"])
            MINC.append(res["min_cash"])
            MAXF.append(res["max_founder"])
        p_profit = sum(y > 0 for y in Y1) / draws
        p_cash = sum(m >= 0 for m in MINC) / draws
        p_hours = sum(m <= FOUNDER_CAP_H + 1e-9 for m in MAXF) / draws
        viable = p_profit >= VIABLE_P_PROFIT and p_cash >= VIABLE_P_CASH and p_hours >= VIABLE_P_HOURS
        hyps = {}
        y_mean = y1(s, base)
        for r, (hid, h) in roles.items():
            m = base[r]
            lo, hi = _bounds(h, m)
            x_star = breakeven(s, base, r, lo, hi)
            if x_star is None:
                status, p_fav = ("supported", 1.0) if y_mean > 0 else ("refuted", 0.0)
            else:
                p_fav = sum(h["good"] * (x - x_star) > 0 for x in samples[r]) / draws
                status = "supported" if p_fav >= SUPPORT_P else ("refuted" if p_fav <= REFUTE_P else "open")
            # thin data: the posterior may look decisive, but too little effective data stands behind it.
            # Such a hypothesis stays open, so it can neither refute the plan nor trigger a pivot.
            eff = data_effective(h)
            thin = eff < h.get("min_eff", 0)
            if thin:
                status = "open"
            p10, p90 = pct(samples[r], 0.1), pct(samples[r], 0.9)
            swing = abs(y1(s, dict(base, **{r: p90})) - y1(s, dict(base, **{r: p10})))
            lo80, hi80 = interval80(h)
            hyps[r] = dict(id=hid, mean=m, breakeven=x_star, status=status, p_favourable=p_fav,
                           rho=spearman(samples[r], Y1), swing=swing, p10=p10, p90=p90,
                           thin=thin, data_eff=eff, min_eff=h.get("min_eff", 0),
                           weight=data_weight(h), range80=(lo80, hi80))
        report[sid] = dict(
            label=s["label"], mean_y1=sum(Y1) / draws, p10=pct(Y1, 0.1), p90=pct(Y1, 0.9),
            p_profit=p_profit, p_cash=p_cash, p_hours=p_hours, viable=viable, hyps=hyps,
            load_bearing=[r for r, v in hyps.items() if abs(v["rho"]) >= RHO_LOAD],
            note=s.get("calibration", {}).get("note", ""),
        )
    return report


def decide(st, report):
    active = st.get("active_strategy")
    if active not in report:
        return dict(action="stop_and_test", active=active, target=None, refuted=[], alternatives=[])
    r = report[active]
    refuted = [r["hyps"][k]["id"] for k in r["load_bearing"] if r["hyps"][k]["status"] == "refuted"]
    alts = []
    for sid, a in report.items():
        if sid == active or not a["viable"]:
            continue
        if any(a["hyps"][k]["status"] == "refuted" for k in a["load_bearing"]):
            continue
        alts.append((a["mean_y1"], sid))
    alts.sort(reverse=True)
    alternatives = [(sid, m) for m, sid in alts]
    if (not r["viable"]) or refuted:
        if alts:
            return dict(action="pivot", active=active, target=alts[0][1], refuted=refuted, alternatives=alternatives)
        return dict(action="stop_and_test", active=active, target=None, refuted=refuted, alternatives=alternatives)
    if alts and alts[0][0] > r["mean_y1"] + CONSIDER_MARGIN:
        return dict(action="consider", active=active, target=alts[0][1], refuted=[], alternatives=alternatives)
    return dict(action="keep", active=active, target=None, refuted=[], alternatives=alternatives)


def next_tests(st, report, sid, k=2):
    """The hypotheses of sid that matter most (largest swing among open or load-bearing), with their test text."""
    if sid not in report:
        return []
    r = report[sid]
    items = [(v["swing"], role) for role, v in r["hyps"].items()
             if v["status"] == "open" or role in r["load_bearing"]]
    items.sort(reverse=True)
    return [(r["hyps"][role]["id"], st["hypotheses"][r["hyps"][role]["id"]]) for _, role in items[:k]]


# ---------- text ----------

def money(v):
    return f"${v:,.0f}" if v >= 0 else f"-${-v:,.0f}"


def describe(st, report, dec):
    L = []
    active = dec["active"]
    if active in report:
        L.append(f"Active strategy: {active} ({report[active]['label']}).")
    else:
        L.append(f"Active strategy: {active} (not found in state).")
    L.append("")
    L.append("Strategies, highest expected year-1 profit after founder first:")
    for sid, r in sorted(report.items(), key=lambda kv: -kv[1]["mean_y1"]):
        tag = " [ACTIVE]" if sid == active else ""
        v = "viable" if r["viable"] else "NOT viable"
        L.append(f"- {sid}{tag}: {money(r['mean_y1'])} expected (P10 {money(r['p10'])}, P90 {money(r['p90'])}); "
                 f"P(profit>0) {r['p_profit']:.0%}, P(cash>=0) {r['p_cash']:.0%}, {v}.")
        for role, hv in sorted(r["hyps"].items(), key=lambda kv: -kv[1]["swing"]):
            be = "none in range" if hv["breakeven"] is None else f"{hv['breakeven']:.3f}"
            flag = ", LOAD-BEARING" if role in r["load_bearing"] else ""
            lo, hi = hv["range80"]
            thin = (f", THIN DATA ({hv['data_eff']:.0f} of {hv['min_eff']:.0f} effective needed; stays open)"
                    if hv["thin"] else "")
            L.append(f"    {hv['id']}: mean {hv['mean']:.3f} (80% range {lo:.3f} to {hi:.3f}), "
                     f"break-even {be}, {hv['status']} (P favourable {hv['p_favourable']:.0%}), "
                     f"data weight {hv['weight']:.0%}, swing {money(hv['swing'])}{flag}{thin}")
        if r["note"]:
            L.append(f"    note: {r['note']}")
    L.append("")
    a = dec["action"]
    if a == "keep":
        L.append(f"Recommendation: keep {active}. It is viable and no load-bearing hypothesis is refuted.")
    elif a == "consider":
        t = dec["target"]
        L.append(f"Recommendation: {active} is viable, but {t} has higher expected year-1 profit "
                 f"({money(report[t]['mean_y1'])} vs {money(report[active]['mean_y1'])}). Consider switching. "
                 f"The engine has not switched.")
    elif a == "pivot":
        t = dec["target"]
        why = f"refuted: {', '.join(dec['refuted'])}" if dec["refuted"] else "not viable"
        L.append(f"Recommendation: PIVOT from {active} to {t} ({why}). Expected year-1 profit after founder moves "
                 f"from {money(report[active]['mean_y1'])} to {money(report[t]['mean_y1'])}.")
    else:
        L.append(f"Recommendation: {active} has failed and no viable alternative is left. Run the next test "
                 f"before spending more; do not start a new strategy yet.")
    focus = dec["target"] if a == "pivot" else active
    if focus in report:
        tests = next_tests(st, report, focus)
        if tests:
            L.append("")
            L.append(f"To confirm or disconfirm {focus}, measure next:")
            for hid, h in tests:
                L.append(f"- {hid}: {h['statement'].rstrip('.')}. Test: {h['test']}")
    return "\n".join(L)


def apply_pivot(st, dec, report):
    if dec["action"] != "pivot":
        return st
    st["history"].append(dict(
        date=date.today().isoformat(), frm=dec["active"], to=dec["target"], refuted=dec["refuted"],
        frm_mean_y1=round(report[dec["active"]]["mean_y1"], 2),
        to_mean_y1=round(report[dec["target"]]["mean_y1"], 2),
    ))
    st["active_strategy"] = dec["target"]
    return st


# ---------- CLI ----------

def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--state", default=STATE_PATH)
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("status", help="every hypothesis with its posterior mean and evidence count")
    ev = sub.add_parser("evaluate", help="simulate every strategy, decide, and print the recommendation")
    ev.add_argument("--draws", type=int, default=2000)
    ev.add_argument("--seed", type=int, default=1)
    ev.add_argument("--apply", action="store_true", help="write a pivot to the state file")
    rc = sub.add_parser("record", help="add evidence to a hypothesis")
    rc.add_argument("hyp")
    rc.add_argument("--count", type=float)
    rc.add_argument("--exposure", type=float)
    rc.add_argument("--value", type=float)
    rc.add_argument("--se", type=float, help="standard error of the observation (or give --n and --sd)")
    rc.add_argument("--n", type=float, help="number of observations behind a value")
    rc.add_argument("--sd", type=float, help="sd of one observation (with --n)")
    rc.add_argument("--quality", type=float, default=1.0,
                    help="reliability in (0,1]: 1 logged, 0.5 recalled from memory, 0.25 a rough estimate")
    rc.add_argument("--source", default="")
    rc.add_argument("--date")
    args = ap.parse_args(argv)
    st = load(args.state)

    if args.cmd == "status":
        for hid, h in st["hypotheses"].items():
            print(f"{hid:28s} mean {post_mean(h):12.4f}  evidence {len(h['evidence'])}  {h['statement']}")
        print("active:", st["active_strategy"])
        return 0

    if args.cmd == "record":
        if args.hyp not in st["hypotheses"]:
            print(f"unknown hypothesis {args.hyp}", file=sys.stderr)
            return 2
        record(st, args.hyp, count=args.count, exposure=args.exposure, value=args.value, se=args.se,
               n=args.n, sd_obs=args.sd, quality=args.quality, source=args.source, when=args.date)
        save(st, args.state)
        print(f"recorded evidence for {args.hyp}; posterior mean now {post_mean(st['hypotheses'][args.hyp]):.4f}")
        return 0

    report = evaluate(st, draws=args.draws, seed=args.seed)
    dec = decide(st, report)
    print(describe(st, report, dec))
    if args.apply and dec["action"] == "pivot":
        apply_pivot(st, dec, report)
        save(st, args.state)
        print(f"\nApplied: active strategy is now {st['active_strategy']}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
