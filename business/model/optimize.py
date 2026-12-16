import sys, random, itertools
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import numpy as np
from scipy.optimize import differential_evolution, minimize
import full as F, full_mc as MC
rng=random.Random(77); DRAWS=[MC.draw(rng) for _ in range(150)]
def profit(P,L): return sum(F.summary(F.run(P,L)))
def dec(x,P):
    P=dict(P); P.update(F=x[0],min_split=x[1],slack=x[2],cap=x[3],n_p=x[4]); return P
BOUNDS=[(150,450),(0.65,0.75),(0.05,0.6),(1.5,6.0),(0.0,6.0)]
allL=F.L_of(*F.LEV)
if __name__=="__main__":
    # 1. lever subsets (plan on), mode and sampled median
    best=[]
    for bits in itertools.product([0,1],repeat=7):
        on=("plan",)+tuple(l for l,b in zip(F.LEV[1:],bits) if b); L=F.L_of(*on)
        m=profit(F.make_P(),L); best.append((m,on))
    best.sort(reverse=True); print("Top lever subsets (mode, 3yr):")
    for m,on in best[:5]: print(f"  {m:8.0f}  {'+'.join(on[1:]) or 'plan only'}")
    print("  worst:",f"{best[-1][0]:.0f}", "+".join(best[-1][1][1:]) or "plan only")
    on_best=best[0][1]; Lb=F.L_of(*on_best)
    # 2. 1-D scan of price
    print("\nPrice scan (all levers, mode; joins fall as (F/300)^-1.5):")
    for Fp in range(150,451,50): print(f"  F=${Fp}: {profit(dec([Fp,0.65,0.25,3.0,2.0],F.make_P()),allL):8.0f}")
    # 3. global optimum, mode and expected value over sample
    f_mode=lambda x:-profit(dec(x,F.make_P()),allL)
    r=differential_evolution(f_mode,BOUNDS,seed=1,maxiter=40,popsize=10,tol=1e-6,polish=False)
    print("\nDifferential evolution, mode case (all levers):  F=%.0f split=%.3f slack=%.2f cap=%.1f partners/qtr=%.1f -> %.0f"%(*r.x,-r.fun))
    def f_ev(x): return -np.mean([profit(dec(x,d),allL) for d in DRAWS[:60]])
    r2=differential_evolution(f_ev,BOUNDS,seed=2,maxiter=20,popsize=10,tol=1e-6,polish=False)
    print("DE on expected value over 60 draws:             F=%.0f split=%.3f slack=%.2f cap=%.1f partners/qtr=%.1f -> mean %.0f"%(*r2.x,-r2.fun))
    # robustness: P10 objective
    def f_p10(x): return -np.percentile([profit(dec(x,d),allL) for d in DRAWS[:60]],10)
    r3=differential_evolution(f_p10,BOUNDS,seed=3,maxiter=20,popsize=10,tol=1e-6,polish=False)
    print("DE on 10th percentile (robust):                 F=%.0f split=%.3f slack=%.2f cap=%.1f partners/qtr=%.1f -> P10 %.0f"%(*r3.x,-r3.fun))
    # 4. local optima: multi-start Nelder-Mead from random starts
    rs=random.Random(5); opt=[]
    for _ in range(20):
        x0=[rs.uniform(a,b) for a,b in BOUNDS]
        r=minimize(f_mode,x0,method="Nelder-Mead",bounds=BOUNDS,options=dict(maxiter=200,xatol=1e-3,fatol=1))
        opt.append((round(-r.fun),tuple(round(v,2) for v in r.x)))
    opt.sort(reverse=True); uniq=[]
    for v,x in opt:
        if not any(abs(v-u[0])<150 and abs(x[0]-u[1][0])<25 for u in uniq): uniq.append((v,x))
    print("\nMulti-start local optima (profit; F, min_split, slack, cap):"); [print("  ",u) for u in uniq[:8]]
    print("\nDefault decisions (F=300, split .65, slack .25, cap 3, 2 partners/qtr): %.0f ; at DE optimum %.0f"%(profit(F.make_P(),allL), -r.fun if False else profit(dec(r2.x,F.make_P()),allL)))
