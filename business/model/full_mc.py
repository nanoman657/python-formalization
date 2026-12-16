import sys, random, time
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import full as F, sharp as S, reinvest2 as R
def draw(rng):
    d=S.draw(rng); d.update({k:rng.triangular(v[0],v[2],v[1]) for k,v in R.R3.items()}); d.update({k:rng.triangular(v[0],v[2],v[1]) for k,v in F.X.items()}); return d
if __name__=="__main__":
    P=F.make_P(); allL=F.L_of(*F.LEV)
    print("== sensitivity of ALL-levers 3-yr profit to member-join assumptions (mode)")
    for lab,ov in (("mode",{}),("organic joins halved",dict(m_start=0.75,m_cap=4)),("no organic joins (partners+tool only)",dict(m_start=0.0,m_cap=0.0)),
                   ("no partners",dict(p_rate=0.0)),("no tool",dict(tool_cap=0.0)),("no partners & no tool & joins halved",dict(p_rate=0.0,tool_cap=0.0,m_start=0.75,m_cap=4)),
                   ("renewal 55%",dict(ren0=0.55)),("price $250",dict(F=250)),("price $360",dict(F=360))):
        o=F.run(F.make_P(ov),allL); s=F.summary(o); print(f" {lab:42s} Y1 {s[0]:7.0f} Y3 {s[2]:7.0f} 3yr {sum(s):7.0f} members {o[-1]['members']:5.0f}")
    N=800; rng=random.Random(31); t0=time.time(); ds=[draw(rng) for _ in range(N)]
    cases=dict(base=(), plan=("plan",), allL=F.LEV, ops_no_plan=tuple(l for l in F.LEV if l!="plan"))
    res={k:[] for k in cases}
    for d in ds:
        for k,on in cases.items(): res[k].append(F.summary(F.run(d,F.L_of(*on))))
    print("\n== Monte Carlo, %d draws (P10/P50/P90) profit after paying replacements for owner hours"%N)
    for k in cases:
        for y,i in (("Y1",0),("Y2",1),("Y3",2)):
            xs=sorted(r[i] for r in res[k]); print(f" {k:12s} {y}: {xs[N//10]:7.0f} {xs[N//2]:7.0f} {xs[9*N//10]:7.0f}   neg {sum(x<0 for x in xs)/N:4.0%}")
        xs=sorted(sum(r) for r in res[k]); print(f" {k:12s} 3yr: {xs[N//10]:7.0f} {xs[N//2]:7.0f} {xs[9*N//10]:7.0f}")
    d=[sum(a)-sum(b) for a,b in zip(res["allL"],res["base"])]; d.sort()
    print(" allL minus base 3yr: P10/P50/P90 %.0f/%.0f/%.0f ; allL worse than base in %.0f%% of draws"%(d[N//10],d[N//2],d[9*N//10],100*sum(x<0 for x in d)/N))
    y1=sorted(r[0] for r in res["allL"]); print(" allL Y1 > 0 in %.0f%% of draws"%(100*sum(x>0 for x in y1)/N), "| base Y1>0 in %.0f%%"%(100*sum(r[0]>0 for r in res["base"])/N))
    # rank correlations for allL 3yr
    import math
    keys=list(F.X.keys())+list(R.R3.keys())+["disp","fulfil","cap_job"]
    ys=[sum(r) for r in res["allL"]]
    def rk(v):
        o=sorted(range(len(v)),key=lambda i:v[i]); r=[0]*len(v)
        for p,i in enumerate(o): r[i]=p
        return r
    ry=rk(ys); out=[]
    for k in keys:
        rx=rk([d_[k] for d_ in ds]); n=len(rx); mx=sum(rx)/n; my=sum(ry)/n
        c=sum((a-mx)*(b-my) for a,b in zip(rx,ry))/math.sqrt(sum((a-mx)**2 for a in rx)*sum((b-my)**2 for b in ry)); out.append((c,k))
    out.sort(key=lambda x:-abs(x[0])); print(" top drivers of allL 3yr profit:", ", ".join(f"{k} {c:+.2f}" for c,k in out[:10]))
    print(" time %.0fs"%(time.time()-t0))
