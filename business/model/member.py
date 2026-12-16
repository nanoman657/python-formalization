"""Annual membership unit economics. Plan: price F/yr covers up to CAP oil changes incl. oil+filter, plus 1 tire rotation on an oil visit.
Other repairs billed at normal prices (with parts). ALL usage/renewal/conversion inputs are assumptions."""
import sys, random
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, parts as PT
RNG = dict(u=(1.9,2.4,3.0), ren=(0.55,0.70,0.85), conv=(0.12,0.20,0.30), cpl=(25,45,60), rep=(0.4,0.6,0.9),
           oil_parts=(25,35,45), gm=(0.15,0.28,0.40), rot_pay=(15,21,28), fulfil=(0.65,0.82,0.95), acc=(0.70,0.85,0.95))
MODE={k:v[1] for k,v in RNG.items()}
W=23.0  # replacement $/hr for support work
def member(F, p, cap=3.0):
    u=min(p["u"],cap)
    oil_payout=S.SPLIT*60
    parts_cost=p["oil_parts"]*(1-p["gm"])
    per_oil = oil_payout + parts_cost + S.VAR + S.PAYOUT_FIX + S.PAYOUT_PCT*oil_payout
    plan_cost = u*per_oil + p["rot_pay"] + S.CONNECT_ACCT*0.2 + S.SPCT*F + S.SFIX + 0.01*F   # goodwill 1%
    S.job = PT.parts_job_factory(dict(PT.PM,acc=p["acc"],oil_parts=p["oil_parts"],gm=p["gm"]),True)
    rep = S.job("repair",0.008); S.job=PT._orig
    rep_c = p["rep"]*rep["c"]
    hours = (u + p["rep"]) * (6+3)/60
    yr1 = (F - plan_cost + rep_c - hours*W) * p["fulfil"]
    cac = p["cpl"]/p["conv"]
    L = 1/(1-p["ren"])          # expected years
    ltv = yr1*L
    return dict(yr1=yr1, ltv=ltv, cac=cac, margin=F-plan_cost, per_oil=per_oil, plan_cost=plan_cost, pay=cac/yr1 if yr1>0 else 99)
if __name__=="__main__":
    print("mode case: per-oil-change cost $%.1f"%member(250,MODE)["per_oil"])
    print(f"{'F':>5s} {'plan margin':>11s} {'+repairs, after hrs&fulfil (yr1)':>32s} {'LTV':>6s} {'CAC':>5s} {'LTV/CAC':>8s} {'payback yrs':>11s}")
    for F in (150,200,250,300,360):
        m=member(F,MODE); print(f"{F:5d} {m['margin']:11.0f} {m['yr1']:32.0f} {m['ltv']:6.0f} {m['cac']:5.0f} {m['ltv']/m['cac']:8.2f} {m['pay']:11.2f}")
    rng=random.Random(8)
    for F in (200,250,300,360):
        draws=[{k:rng.triangular(v[0],v[2],v[1]) for k,v in RNG.items()} for _ in range(3000)]
        rs=[member(F,d) for d in draws]
        ok=sum(r["ltv"]>r["cac"] for r in rs)/len(rs); neg=sum(r["margin"]<0 for r in rs)/len(rs)
        xs=sorted(r["ltv"]-r["cac"] for r in rs)
        print(f"F=${F}: P(LTV>CAC) {ok:.0%} | LTV-CAC P10/P50/P90 {xs[300]:.0f}/{xs[1500]:.0f}/{xs[2700]:.0f} | plan itself loses money (before repairs) in {neg:.0%}")
    # sensitivity: what retention needed at F=250 for LTV=CAC ($225 at conv .2)
    p=dict(MODE); 
    for ren in (0.4,0.5,0.6,0.7,0.8): p["ren"]=ren; m=member(250,p); print(f" F=250 renewal {ren:.0%}: LTV ${m['ltv']:.0f} vs CAC ${m['cac']:.0f}")
    p=dict(MODE); p["conv"]=0.33; print(" F=250 with conv 33% (CAC $136): LTV/CAC %.2f"%(member(250,p)['ltv']/member(250,p)['cac']))
    p=dict(MODE); p["cpl"]=0; print(" F=250 organic (no ad cost): yr1 profit/member $%.0f, LTV $%.0f"%(member(250,p)['yr1'],member(250,p)['ltv']))
