"""Outreach-response curve calibration + rerun. Forms: lin (old), pow (Hunter beta), powpool (pow + finite pool)."""
import sys, random, math
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest as RV
S.R["f_start"]=(0.052,0.195,0.468); S.R["d_cap"]=(2,6,12)   # latest ranges used in earlier runs
S.MODE["f_start"]=0.195; S.MODE["d_cap"]=6
BETA = math.log(6.2/2.4)/math.log(500/35)   # 0.357  (Hunter 21-50 vs 500+)
GAM = 1-BETA
R3 = dict(o_cac=(250,600,1500), o_ref=(800,1500,3000), W=(2,12,40), cpl=(25,45,60), conv=(0.25,0.33,0.45), a_ref=(1000,2000,4000))
S0 = 150.0
def acc_fn(form, so, P, cumacc):
    if so <= 0: return 0.0
    if form == "lin": return so/(P["o_cac"]*(1+so/P["o_ref"]))
    a = (S0/P["o_cac"])*(so/S0)**GAM
    if form == "powpool": a *= max(0.0, 1-cumacc/P["W"])
    return a
def run3(P, r, form, months=36, upfront=437.0, stop=36, seed=0.0, seed_months=6):
    oil, rep, ppi = (S.job(k, P["disp"]) for k in ("oil","repair","ppi"))
    act=dict(c=0.0,d=0.0,f=0.0); prev=0.0; cum=-upfront; cumacc=0.0; out=[]
    for t in range(1, months+1):
        reinv = r*max(0.0,prev) if t<=stop else 0.0
        so = reinv + (seed/seed_months if t<=seed_months else 0.0)
        acc = acc_fn(form, so, P, cumacc); cumacc += acc
        newc = S.ramp(t,1,P["org0"],P["org_g"],P["org_cap"]) + 0
        newd = S.ramp(t,2,P["d_start"],P["d_g"],P["d_cap"]) if P["d_start"]>0 else 0.0
        newf = P["f_veh"]*(S.ramp(t,3,P["f_start"],P["f_g"],P["f_cap"])+acc)
        ppis = S.ramp(t,2,P["p_start"],P["p_g"],P["p_cap"]); newc += P["p_conv"]*ppis
        act["c"]=act["c"]*P["c_ret"]**(1/12)+newc; act["d"]=act["d"]*P["d_ret"]**(1/12)+newd; act["f"]=act["f"]*P["f_ret"]**(1/12)+newf
        oj=sum(act[k]*P[k+"_oil"]/12 for k in "cdf"); rj=sum(act[k]*P[k+"_rep"]/12 for k in "cdf")
        demand=oj+rj+ppis; mech=min(RV.MMAX,1+t//3)
        served=min(demand*P["fulfil"], mech*P["cap_job"]); k=served/demand if demand else 0.0
        contrib=k*(oj*oil["c"]+rj*rep["c"]+ppis*ppi["c"])
        fixed=P["ins"]+(15 if t<=6 else 75)+S.CONNECT_ACCT*mech+(250 if t==4 else 0)
        op=contrib-fixed; owner=op-reinv; cum+=owner; prev=op
        out.append(dict(op=op,reinv=reinv,owner=owner,acc=acc,cumacc=cumacc,served=served,mech=mech,newacc=newf/P['f_veh'],newd=newd,ppis=ppis,newc=newc,reinv_on=reinv>0))
    return out
def ys(o,y,key): return sum(m[key] for m in o[12*(y-1):12*y])
def draw3(rng):
    d=S.draw(rng); d.update({k:rng.triangular(v[0],v[2],v[1]) for k,v in R3.items()}); return d
if __name__=="__main__":
    print(f"beta={BETA:.3f} gamma={GAM:.3f}")
    print("accounts/month bought vs monthly spend (mode, CAC0=$600 at $150):")
    P=dict(S.MODE); P.update({k:v[1] for k,v in R3.items()})
    for s in (50,150,400,775,1000,1730,3000):
        l=acc_fn("lin",s,P,0); p=acc_fn("pow",s,P,0)
        print(f" ${s:5d}: lin {l:.2f} (avg CAC ${s/l:5.0f}, mc ${ (s/ (acc_fn('lin',s+1,P,0)) ) if 0 else 0:.0f})  pow {p:.2f} (avg CAC ${s/p:5.0f})")
    # same but linear at CAC0 matched at $150
    for form in ("lin","pow","powpool"):
        print("\nform",form)
        for r in (0.0,0.5,1.0):
            o=run3(P,r,form)
            print(f" r={r:.0%} owner Y1-3 "+" ".join(f"{ys(o,y,'owner'):7.0f}" for y in (1,2,3))+f" | 3yr {sum(m['owner'] for m in o):7.0f} | op Y3 {ys(o,3,'op'):7.0f} | bought {o[-1]['cumacc']:.1f} accts spent {sum(m['reinv'] for m in o):.0f}")
    N=2500; rng=random.Random(5); D=[draw3(rng) for _ in range(N)]
    print("\nMC 3yr owner take-home P10/P50/P90 and share where reinvesting beats r=0")
    base=[sum(m['owner'] for m in run3(d,0,"lin")) for d in D]
    for form in ("lin","pow","powpool"):
        for r in (0.5,1.0):
            x=[sum(m['owner'] for m in run3(d,r,form)) for d in D]
            win=sum(a>b for a,b in zip(x,base))/N
            print(f" {form:8s} r={r:.0%} P10 {S.pct(x,.1):7.0f} P50 {S.pct(x,.5):7.0f} P90 {S.pct(x,.9):7.0f} | beats r=0: {win:.0%}")
    print(f" r=0      P10 {S.pct(base,.1):7.0f} P50 {S.pct(base,.5):7.0f} P90 {S.pct(base,.9):7.0f}")
    # unit payback at different CAC
    f=P; oil,rep=S.job("oil",.008),S.job("repair",.008)
    per=4*(f["f_oil"]*oil["c"]+f["f_rep"]*rep["c"])/12; L=1/(1-f["f_ret"]**(1/12))
    print(f"\nfleet acct LTV ${per*L*f['fulfil']:.0f}; monthly contribution ${per*f['fulfil']:.1f}; payback months at CAC 450/600/1000/1500: "+", ".join(f"{c/(per*f['fulfil']):.0f}" for c in (450,600,1000,1500)))
