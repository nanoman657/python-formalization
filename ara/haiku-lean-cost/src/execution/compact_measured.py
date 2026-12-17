# Grounding: transcribed
import sys
import sim
from load import load
from bound import boundaries
from sim import NAMES,total,mcost
S=10000; R=15000
# measured: compaction call is fully cache-shared (0.1x ctx + 5x summary output); afterwards only the 45.5k system prefix is cached
def comp_overhead(cprime,S_,P_eff,pess):
    return 0.1*cprime+5*S_+1.15*(P_eff-45473)
sim.comp_overhead=comp_overhead
def pol(seq,bnd,T):
    P=seq[0]['ctx']+S+R; s=0; comps=[]
    for b in bnd:
        if seq[b]['ctx']-s>=T and b<len(seq)-1: comps.append(b); s=seq[b]['ctx']-P
    return comps
print("measured overhead model: call 0.1x ctx, summary out 10k, rewrite of prompt+summary+re-reads at 1.25x")
print(f"{'run':4}{'cost M':>7} | {'last boundary only':>19} {'bnd>=150k rule':>15} {'hindsight best bnd':>19} {'fixed T200':>11}")
agg={}
for k in ('y1','y2','r5','r6','r4','r3a','r3c','r3f'):
    seq=load(NAMES[k]+'.output'); base=total(seq); b=[i for i,_ in boundaries(seq)]
    f=lambda x:'%+5.1f%%'%(100*(1-x/base))
    last=sim.simulate(seq,b[-1:],S,R,False)[0]
    rule=sim.simulate(seq,pol(seq,b,150000),S,R,False)[0]
    best=sim.best_subset(seq,b,S,R,False)[0]
    t=sim.simulate(seq,sim.threshold_comps(seq,200000,S,R),S,R,False)[0]
    print(f"{k:4}{base/1e6:7.2f} | {f(last):>19} {f(rule):>15} {f(best):>19} {f(t):>11}")
    for key,v in (('last',last),('rule',rule),('best',best),('T200',t)): agg.setdefault(key,[0,0]); agg[key][0]+=v; agg[key][1]+=base
print('pooled:',{k:'%+.1f%%'%(100*(1-v[0]/v[1])) for k,v in agg.items()})
