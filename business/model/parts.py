"""Parts revenue layer. Platform sells parts (retail), buys at cost, mechanic installs.
ASSUMPTIONS flagged: ratio (WickedFile parts:labor 0.8-1.0 for full shops), gm (20-30% Identifix .. 42-48% ShopOwnerWeekly; I use lower for a small buyer),
returns, delivery, misdiagnosis cost. Diagnosis accuracy 'acc' is a pure scenario input (lab papers only)."""
import sys, random
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest2 as R, owner_time as OT, owner_cost as OC
PR = dict(ratio=(0.5,0.8,1.0), oil_parts=(25,35,45), gm=(0.15,0.28,0.40), ret=(0.02,0.05,0.10), deliv=(4,8,15),
          acc=(0.70,0.85,0.95), mis_rev=(40,50,70), mis_np=(0.2,0.35,0.6), order_min=(2,3,6))
PM = {k:v[1] for k,v in PR.items()}
_orig = S.job
def parts_job_factory(pm, with_mis=True):
    def job(kind, disp):
        j = dict(_orig(kind, disp))
        if kind=="ppi": return j
        retail = pm["oil_parts"] if kind=="oil" else pm["ratio"]*S.PRICE["repair"][0]
        cost = retail*(1-pm["gm"])
        net = retail - cost - S.SPCT*retail - pm["ret"]*retail - pm["deliv"]*(0.5 if kind=="oil" else 1)
        if kind=="repair" and with_mis:
            net -= (1-pm["acc"])*(pm["mis_np"]*cost + pm["mis_rev"])
        j["c"] += net; j["gross"] += net; j["parts_net"]=net; j["retail"]=retail
        return j
    return job
def y(label, pm=None, with_parts=True, with_mis=True, P_over=None, r=0.0, extra_min=True, T_over=None, quiet=False):
    pm = dict(PM, **(pm or {}))
    S.job = parts_job_factory(pm, with_mis) if with_parts else _orig
    P=dict(S.MODE); P.update({k:v[1] for k,v in R.R3.items()}); P.update(P_over or {})
    T={k:v[1] for k,v in OT.T.items()}; T.update(T_over or {})
    if with_parts and extra_min: T["min_job"] += pm["order_min"]
    w={k:v[1] for k,v in OC.W.items()}
    o=R.run3(P,r,"lin"); rows=OC.parts(P,o,T); S.job=_orig
    res=[R.ys(o,k,'owner')-OC.yr(rows,k,w)[1] for k in (1,2,3)]
    if not quiet: print(f"{label:52s} Y1 {res[0]:7.0f} Y2 {res[1]:7.0f} Y3 {res[2]:7.0f} | 3yr {sum(res):7.0f}")
    return res
if __name__=="__main__":
    pm=PM; oilj=_orig("oil",.008); rep=_orig("repair",.008)
    f=parts_job_factory(dict(pm,acc=1.0),True)
    print("per-job: repair retail parts $%.0f, net parts $%.1f (perfect dx); oil net $%.1f" % (f("repair",.008)["retail"], f("repair",.008)["parts_net"], f("oil",.008)["parts_net"]))
    for a in (0.70,0.80,0.85,0.95): print(f" repair parts net at acc {a:.2f}: ${parts_job_factory(dict(pm,acc=a))('repair',.008)['parts_net']:.1f}")
    # break-even accuracy
    for a in [x/100 for x in range(50,100)]:
        if parts_job_factory(dict(pm,acc=a))('repair',.008)['parts_net']>=0: print("break-even accuracy (repair parts net >=0): %.2f"%a); break
    y("no parts (base, labor priced)", with_parts=False)
    y("parts, perfect diagnosis (acc=1.0)", pm=dict(acc=1.0))
    for a in (0.70,0.85,0.95): y(f"parts, diagnosis accuracy {a:.0%}", pm=dict(acc=a))
    y("parts acc 85% + 12-veh fleets + sched + big repair", pm=dict(acc=0.85), P_over=dict(f_veh=12,f_oil=4,f_ret=0.85))
    # MC
    N=1500; rng=random.Random(21); out={a:[] for a in ("base","parts")}; neg=0
    for i in range(N):
        d=R.draw3(rng); tm={k:rng.triangular(v[0],v[2],v[1]) for k,v in OT.T.items()}; ww={k:rng.triangular(v[0],v[2],v[1]) for k,v in OC.W.items()}
        pmd={k:rng.triangular(v[0],v[2],v[1]) for k,v in PR.items()}
        res=[]
        for wp in (False,True):
            S.job = parts_job_factory(pmd,True) if wp else _orig
            T=dict(tm); 
            if wp: T["min_job"]+=pmd["order_min"]
            o=R.run3(d,0,"lin"); rows=OC.parts(d,o,T); S.job=_orig
            res.append(sum(R.ys(o,k,'owner')-OC.yr(rows,k,ww)[1] for k in (1,2,3)))
        out["base"].append(res[0]); out["parts"].append(res[1]); neg+= res[1]<res[0]
    diff=[b-a for a,b in zip(out["base"],out["parts"])]
    print("\nMC 3-yr profit after labor: base P10/P50/P90 %d/%d/%d ; with parts %d/%d/%d" % tuple(int(S.pct(out[k],q)) for k in ("base","parts") for q in (.1,.5,.9)))
    print("parts effect P10/P50/P90 %d/%d/%d; parts LOSES money in %.0f%% of draws" % (S.pct(diff,.1),S.pct(diff,.5),S.pct(diff,.9),100*neg/N))
