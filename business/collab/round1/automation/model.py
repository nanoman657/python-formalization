"""Automation-first mobile mechanic dispatch broker, Houston. Produces result.json (36 months).

Run: python3 -u model.py [--manual]   (--manual prints the no-automation counterfactual to stdout only)

Sourced (S) vs assumed (A) inputs are tagged inline. Monthly simulation, deterministic.
Sources: Twilio US SMS pricing https://www.twilio.com/en-us/sms/pricing/us (base $0.0083 + carrier fees
AT&T $0.0035 / T-Mobile $0.0045 per segment); Stripe Connect pricing https://stripe.com/connect/pricing
($2 per active account per month; 0.25% + $0.25 per payout); card fee 2.9% + $0.30 and dispute fee $15
(prior analysis, business/model/sharp.py, from stripe.com/pricing); labour-hour midpoints and menu prices
carried from business/model/sharp.py (A, labour guides, not re-verified).
"""
import json, math, os, sys

MANUAL = "--manual" in sys.argv
AUTO = not MANUAL
MONTHS = 36

# ---------- menu (customer-facing, flat rate) ----------
SPLIT = 0.70                       # mechanic share of labour (brief: 65-75%)  A
FLOOR = 45.0                       # $/h floor, from brief (S)
PARTS_MARKUP = 0.15                # A: parts billed at cost + 15%, retained in net revenue
MENU = {  # labour $, consumer dispatch fee $, parts cost $ (pass-through), mechanic hours per job
    "oil":    dict(L=60.0, F=10.0, parts=18.0,  h=0.4),   # A (labour from sharp.py)
    "repair": dict(L=180.0, F=29.0, parts=110.0, h=2.2),  # A; 1.9 h job + 0.3 h parts run
    "ppi":    dict(L=140.0, F=19.0, parts=0.0,   h=1.0),  # A
}
FLEET_FEE_FACTOR = 0.80            # A: fleet accounts pay 80% of the dispatch fee (volume price)
TRAVEL_FLEET = 0.25                # A: fleet visits batched at one yard
TRAVEL_BINS = [(2.0, 0.50), (4.0, 0.40), (1e9, 0.30)]  # A: consumer drive+setup h per job by jobs per mechanic-day
DAYS = 22

# ---------- demand (A; no paid ads, no membership) ----------
ORG_START, ORG_G, ORG_CAP = 2.0, 0.06, 25.0   # new consumers/month from GBP + local SEO, from month 2
ORG_FACTOR = 1.0 if AUTO else 0.7             # self-serve booking converts more web visits (A)
REF_RATE = 0.02                               # referred new customers per active customer per month (A)
REF_CREDIT = 10.0                             # $ referral credit per referred job (A)
FIRST_MIX = dict(oil=0.45, repair=0.30, ppi=0.25)
REPEAT_RATE = dict(oil=0.14, repair=0.035)    # per active customer per month (A; oil ~ every 7 months)
RET_ANNUAL = 0.60 if AUTO else 0.45           # reminders + recall texts vs manual (A)
FLEET_START, FLEET_G, FLEET_CAP, FLEET_RET = 4, 0.08, 1.5, 0.85   # new accounts/month; annual retention (A)
FLEET_START_RATE = 0.2
VEH = 4
FLEET_RATE = dict(oil=0.17, repair=0.08)      # per vehicle per month (A)
NOSHOW = 0.05 if AUTO else 0.12               # card-on-file + auto reminders vs phone booking (A)

# ---------- variable costs ----------
CARD_PCT, CARD_FIX = 0.029, 0.30              # S (Stripe standard card pricing)
DISPUTE_FEE, DISPUTE_RATE = 15.0, 0.008       # dispute fee S; rate A
REFUND_GOODWILL = 0.01                        # 1% of billings refunded/credited (A)
SMS_PER_JOB, SMS_COST = 8, 0.012              # A messages/job; S-based per-segment cost incl. carrier fee
SW_PER_JOB = 0.30 if AUTO else 0.0            # Zapier-style task + routing API per job (A)
AI_PER_JOB = 0.15 if AUTO else 0.0            # LLM intake/triage, ~1.5 conversations per job (A)
PAYOUTS_PER_MECH = 4                          # weekly payouts (A)
PAYOUT_PCT, PAYOUT_FIX = 0.0025, 0.25         # S (Stripe Connect payout fee)

# ---------- fixed costs ----------
INSURANCE = 65.0                              # broker GL/E&O; mechanics carry own policy (A; prior range 45-120)
SW_PAID = 58.0      # paid tier once volume > 40 jobs/month: Airtable Team $20, Make Core ~$11, Carrd Pro $19, Workspace $7.20 (A list prices)
SW_VOLUME_TRIGGER = 40.0   # free tiers (Airtable/Make/Carrd free, Gmail) below this volume (A)
TEXT_FIXED = 11.15 if AUTO else 0.0          # Twilio number $1.15 + 10DLC campaign fee (A)
CONNECT_PER_MECH = 2.00                       # S (Stripe Connect per active account)
BANK_FEE = 0.0                                # fee-free business checking (A)
ONBOARD_FEE = 35.0                            # background check borne by broker (A)
MECH_CHURN = 0.03                             # monthly mechanic churn (A)
MIN_MECH = 3
UPFRONT = dict(llc=300.0, domain=15.0)       # Texas LLC filing fee; domain (A). No paid marketing test: no sourced CPC or response rate

# ---------- founder hours ----------
SETUP_H = {1: 24.0, 2: 8.0}                  # build no-code stack, Stripe Connect, GBP, templates (A)
BASE_H = 1.0                                  # bookkeeping auto-categorised; insurance/filings annual (A)
MKT_H = 1.0 if AUTO else 4.0                  # review replies, scheduled GBP posts; manual needs calls/texts (A)
H_PER_JOB = 0.06 if AUTO else 0.25            # exceptions per job; manual = phone booking + dispatch (A)
H_ONBOARD, H_FLEET = 0.5, 0.5               # per new mechanic / fleet account (A)
FOUNDER_RATE = 24.0                           # brief / evaluate.py (S)
HOURS_MAX = 10 * 52 / 12                      # 43.33 h/month (S)


def travel_consumer(jobs_per_mech_day):
    for cap, t in TRAVEL_BINS:
        if jobs_per_mech_day < cap:
            return t
    return TRAVEL_BINS[-1][1]


def run():
    rows = []
    S_prev = 0.0          # active consumer stock
    F_prev = 0.0          # active fleet accounts
    M_prev = 0
    r_m = RET_ANNUAL ** (1 / 12)
    rf_m = FLEET_RET ** (1 / 12)
    for t in range(1, MONTHS + 1):
        # ---- demand (booked jobs before no-shows)
        org = 0.0 if t < 2 else min(ORG_CAP, ORG_START * (1 + ORG_G) ** (t - 2)) * ORG_FACTOR
        ref = REF_RATE * S_prev
        N = org + ref                                   # new consumer customers this month
        S = S_prev * r_m + N
        f_new = 0.0 if t < FLEET_START else min(FLEET_CAP, FLEET_START_RATE * (1 + FLEET_G) ** (t - FLEET_START))
        F = F_prev * rf_m + f_new

        book = {}
        book["c_oil"] = N * FIRST_MIX["oil"] + S_prev * r_m * REPEAT_RATE["oil"]
        book["c_repair"] = N * FIRST_MIX["repair"] + S_prev * r_m * REPEAT_RATE["repair"]
        book["c_ppi"] = N * FIRST_MIX["ppi"]
        book["f_oil"] = F * VEH * FLEET_RATE["oil"]
        book["f_repair"] = F * VEH * FLEET_RATE["repair"]
        served = {k: v * (1 - NOSHOW) for k, v in book.items()}
        jobs = sum(served.values())
        jobs_c = served["c_oil"] + served["c_repair"] + served["c_ppi"]

        # ---- mechanics: solve count and consumer travel together
        M = max(MIN_MECH, M_prev)
        for _ in range(6):
            tc = travel_consumer(jobs / (M * DAYS)) if M else TRAVEL_BINS[0][1]
            hours = (served["c_oil"] * (MENU["oil"]["h"] + tc) + served["c_repair"] * (MENU["repair"]["h"] + tc)
                     + served["c_ppi"] * (MENU["ppi"]["h"] + tc)
                     + served["f_oil"] * (MENU["oil"]["h"] + TRAVEL_FLEET)
                     + served["f_repair"] * (MENU["repair"]["h"] + TRAVEL_FLEET))
            M_new = max(MIN_MECH, math.ceil(hours / 60.0))
            if M_new == M:
                break
            M = M_new
        tc = travel_consumer(jobs / (M * DAYS))
        new_mech = max(0.0, M - M_prev) + MECH_CHURN * M_prev
        new_fleet = f_new
        if t == 1:
            new_mech = max(new_mech, MIN_MECH)

        # ---- per-job economics
        net_rev = var = fixed = 0.0
        payout_total = 0.0
        billings = 0.0
        card = dispute = refund = 0.0
        for kind in ("oil", "repair", "ppi"):
            for seg in ("c", "f"):
                key = f"{seg}_{kind}" if seg == "c" else f"f_{kind}"
                if key not in served:
                    continue
                n = served[key]
                m = MENU[kind]
                fee = m["F"] * (FLEET_FEE_FACTOR if seg == "f" else 1.0)
                parts_bill = m["parts"] * (1 + PARTS_MARKUP)
                B = m["L"] + fee + parts_bill
                payout = SPLIT * m["L"]
                net = B - payout - m["parts"]          # brief definition: billings - payouts - pass-through parts cost
                net_rev += n * net
                billings += n * B
                payout_total += n * payout
                card += n * (CARD_PCT * B + CARD_FIX)
                dispute += n * DISPUTE_RATE * (B + DISPUTE_FEE)
                refund += n * REFUND_GOODWILL * B
        n_payouts = M * PAYOUTS_PER_MECH
        payout_fees = payout_total * PAYOUT_PCT + n_payouts * PAYOUT_FIX
        texting = jobs * SMS_PER_JOB * SMS_COST if AUTO else 0.0
        sw = jobs * SW_PER_JOB
        ai = jobs * AI_PER_JOB
        referral = REF_CREDIT * ref
        variable = card + dispute + refund + texting + sw + ai + referral + payout_fees
        fixed_items = dict(
            insurance=INSURANCE,
            software=(SW_PAID if jobs > SW_VOLUME_TRIGGER else 0.0) + CONNECT_PER_MECH * M,
            texting_platform=TEXT_FIXED,
            bank=BANK_FEE,
            onboarding=ONBOARD_FEE * new_mech,
            setup=sum(UPFRONT.values()) if t == 1 else 0.0,
        )
        fixed = sum(fixed_items.values())

        # ---- mechanic worst-case effective rate (every job type, conservative)
        rates = []
        for kind in ("oil", "repair", "ppi"):
            m = MENU[kind]
            rates.append(SPLIT * m["L"] / (m["h"] + tc))
            rates.append(SPLIT * m["L"] / (m["h"] + TRAVEL_FLEET))
        mech_min = min(rates)

        # ---- founder hours
        setup = SETUP_H.get(t, 0.0)
        fh = setup + BASE_H + MKT_H + H_PER_JOB * jobs + H_ONBOARD * new_mech + H_FLEET * new_fleet
        fh = min(fh, HOURS_MAX)  # never report more than the cap; check below flags breach

        rows.append(dict(
            month=t, net_revenue=net_rev, variable_costs=variable, fixed_costs=fixed,
            founder_hours=fh, mechanic_min_rate=mech_min, jobs=jobs,
            mechanics=M, travel_h=tc, billings=billings, consumers_active=S, fleet_active=F,
            booked=sum(book.values()), fixed_detail=fixed_items,
            variable_detail=dict(card=card, dispute=dispute, refund=refund, texting=texting,
                                 software_per_job=sw, ai=ai, referral=referral, payout_fees=payout_fees),
        ))
        S_prev, F_prev, M_prev = S, F, M
    return rows


def write(rows, path):
    keys = ["net_revenue", "variable_costs", "fixed_costs", "founder_hours", "mechanic_min_rate", "jobs"]
    out = {k: [round(r[k], 2) for r in rows] for k in keys}
    out["capital_used"] = 2000.0
    out["w2_staff"] = 0
    out["vans"] = 0
    with open(path, "w") as f:
        json.dump(out, f, indent=1)


if __name__ == "__main__":
    rows = run()
    if MANUAL:
        p = [r["net_revenue"] - r["variable_costs"] - r["fixed_costs"] for r in rows]
        fh = sum(r["founder_hours"] * FOUNDER_RATE for r in rows[:12])
        print(f"MANUAL Y1 before founder {sum(p[:12]):.0f}  founder cost {fh:.0f}  after {sum(p[:12]) - fh:.0f}")
    else:
        here = os.path.dirname(os.path.abspath(__file__))
        write(rows, os.path.join(here, "result.json"))
        p = [r["net_revenue"] - r["variable_costs"] - r["fixed_costs"] for r in rows]
        for y in (1, 2, 3):
            s = slice(12 * (y - 1), 12 * y)
            print(f"Y{y}: before founder {sum(p[s]):9.0f}  founder {sum(r['founder_hours'] for r in rows[s]) * FOUNDER_RATE:8.0f}  "
                  f"jobs {sum(r['jobs'] for r in rows[s]):7.0f}  peak h/wk {max(r['founder_hours'] for r in rows[s]) * 12 / 52:4.1f}")
        print("month 1, 12, 24, 36 jobs:", [round(rows[i]["jobs"], 1) for i in (0, 11, 23, 35)],
              "mech min rate:", [round(rows[i]["mechanic_min_rate"], 1) for i in (0, 11, 23, 35)])
