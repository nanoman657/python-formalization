"""Shared scorer for the collaboration rounds. Every version must emit result.json with the fields below.
Usage: python3 evaluate.py path/to/result.json
Scoring (fixed, do not edit): Year-1 profit AFTER founder time at $24/hr. Hard constraints, any failure = INVALID."""
import json, sys
CAPITAL = 2000.0          # total starting capital (base investment)
HOURS_MAX_MO = 10 * 52 / 12  # founder: 10 hours/week -> 43.33 h/month
FOUNDER_RATE = 24.0       # $/hr, replacement cost (blended; see business/README)
MECH_FLOOR = 45.0         # $/hr effective pay to a 1099 mechanic (payout / (labour + travel hours))
REQ = ["net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs"]

def check(path):
    d = json.load(open(path))
    errs = []
    for k in REQ:
        if k not in d or len(d[k]) != 36: errs.append(f"missing or wrong length: {k}")
    if errs: return dict(valid=False, errors=errs)
    if d.get("capital_used", CAPITAL) > CAPITAL + 1e-6: errs.append(f"capital_used {d.get('capital_used')} > {CAPITAL}")
    if d.get("w2_staff", 0) or d.get("vans", 0): errs.append("W-2 staff or vans not allowed")
    profit = [a - b - c for a, b, c in zip(d["net_revenue"], d["variable_costs"], d["fixed_costs"])]
    cash = CAPITAL + 0.0; trough = cash; cum = 0.0
    for m, p in enumerate(profit, 1):
        cum += p; trough = min(trough, CAPITAL + cum)
    if trough < 0: errs.append(f"cash goes negative (trough {trough:.0f})")
    over = [m for m, h in enumerate(d["founder_hours"], 1) if h > HOURS_MAX_MO + 1e-6]
    if over: errs.append(f"founder over 10 h/week in months {over[:10]}{'...' if len(over)>10 else ''}")
    low = [m for m, r in enumerate(d["mechanic_min_rate"], 1) if r < MECH_FLOOR - 1e-6]
    if low: errs.append(f"mechanic pay below $45/h in months {low[:10]}{'...' if len(low)>10 else ''}")
    y = lambda arr, k: sum(arr[12*(k-1):12*k])
    labour = [h * FOUNDER_RATE for h in d["founder_hours"]]
    out = {}
    for k in (1, 2, 3):
        out[f"Y{k}_profit_before_founder"] = round(y(profit, k))
        out[f"Y{k}_profit_after_founder"] = round(y(profit, k) - y(labour, k))
    out["min_cash_balance"] = round(trough)
    out["peak_founder_h_per_week"] = round(max(d["founder_hours"]) * 12 / 52, 1)
    out["jobs_3yr"] = round(sum(d["jobs"]))
    return dict(valid=not errs, errors=errs, score_Y1_after_founder=out["Y1_profit_after_founder"], **out)

if __name__ == "__main__":
    print(json.dumps(check(sys.argv[1]), indent=1))
