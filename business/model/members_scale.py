import sys, random
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import member as M
BASE3=33319.0   # 3-yr after-labor profit of base business with parts (acc .85), no ads
def sim(F, p, ads, a_ref=2000.0, months=36, ads_months=36):
    m=M.member(F,p); yr1=m["yr1"]; per_m=yr1/12; cac=p["cpl"]/p["conv"]
    cohorts=[]; prof=0.0; cash=0.0; cum=[]; act=0.0; peak_need=0
    for t in range(1,months+1):
        s=ads if t<=ads_months else 0.0
        new = s/(cac*(1+s/a_ref)) if s>0 else 0.0
        cohorts.append((t,new))
        act=0.0
        for (t0,n) in cohorts:
            age=(t-t0)/12; act += n*(p["ren"]**int(age))   # step renewal each anniversary
        prof += act*per_m - s
        peak_need=max(peak_need, act*(p["u"]+p["rep"])/12/18)   # mechanics @18 jobs/mo
    return prof, act, peak_need
if __name__=="__main__":
    P=dict(M.MODE)
    print("Mode case, plan $250 / $300; ads per month; ~members active at month 36; 3-yr extra profit (after labor, after ad spend); mechanics needed at 18 jobs/mo each (base has up to 12)")
    for F in (250,300):
        for ads in (0,500,1500,3000,6000):
            pr,act,mech=sim(F,P,ads); print(f" F${F} ads ${ads:5d}/mo: members@36 {act:6.0f} | extra 3yr profit {pr:8.0f} | total with base {pr+BASE3:8.0f} | mechanics {mech:5.1f}")
    rng=random.Random(2); N=2000
    for F in (250,300):
        for ads in (1500,3000):
            xs=[]
            for _ in range(N):
                d={k:rng.triangular(v[0],v[2],v[1]) for k,v in M.RNG.items()}; xs.append(sim(F,d,ads)[0])
            xs.sort(); print(f"MC F${F} ads ${ads}: extra 3yr profit P10/P50/P90 {xs[200]:.0f}/{xs[1000]:.0f}/{xs[1800]:.0f}; negative in {sum(x<0 for x in xs)/N:.0%}")
