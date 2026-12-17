# Grounding: transcribed
import sys
from load import load
from bound import boundaries
from sim import NAMES,mcost,total,simulate,best_subset,threshold_comps
def breakdown(seq):
    r=sum(0.1*e['cr'] for e in seq); w=sum(1.25*e['cw'] for e in seq); o=sum(5*e['out'] for e in seq); i=sum(e['in'] for e in seq)
    t=r+w+o+i; return r/t,w/t,o/t
def ceiling(seq,S,R):
    # free compaction every turn: context pinned at base+S+R (cache-read part only floor), zero overhead
    P=seq[0]['ctx']+S+R; c=0
    for e in seq:
        s=max(0,e['ctx']-P); c+=mcost(e,s)
    return c
def policy_bnd(seq,bnd,T,S,R):
    P=seq[0]['ctx']+S+R; s=0; comps=[]
    for b in bnd:
        e=seq[b]
        if e['ctx']-s>=T and e['i']<len(seq)-1: comps.append(b); s=e['ctx']-P
    return comps
S=int(sys.argv[1]); R=int(sys.argv[2])
print(f'S={S} R={R}')
print(f"{'run':5}{'cost M':>7} {'read/write/out':>16} {'ceiling':>8} | {'opt: bnd>=150k':>15} {'best bnd':>9} {'T200':>6} | {'pess: bnd>=150k':>16} {'best bnd':>9} {'T200':>6}")
agg={}
for k,v in NAMES.items():
    seq=load(v+'.output'); base=total(seq)
    ctx=[e['ctx'] for e in seq]
    star='*' if any(ctx[i-1]-ctx[i]>50000 for i in range(1,len(ctx))) else ' '
    bnd=[b for b,_ in boundaries(seq)]
    rd,wr,ou=breakdown(seq)
    f=lambda x:'%+5.1f%%'%(100*(1-x/base))
    row=[f(ceiling(seq,S,R))]
    for pess in (False,True):
        p=simulate(seq,policy_bnd(seq,bnd,150000,S,R),S,R,pess)[0]
        b=best_subset(seq,bnd,S,R,pess)[0]
        t=simulate(seq,threshold_comps(seq,200000,S,R),S,R,pess)[0]
        row+= [f(p),f(b),f(t)]
        for key,val in (('p',p),('b',b),('t',t)): agg.setdefault((pess,key),[0,0]); agg[(pess,key)][0]+=val; agg[(pess,key)][1]+=base
    print(f"{k+star:5}{base/1e6:7.2f} {rd*100:4.0f}/{wr*100:2.0f}/{ou*100:2.0f}%   {row[0]:>8} | {row[1]:>15} {row[2]:>9} {row[3]:>6} | {row[4]:>16} {row[5]:>9} {row[6]:>6}")
print('pooled (all 11 runs):',{('pess' if a else 'opt')+':'+b:'%+.1f%%'%(100*(1-v[0]/v[1])) for (a,b),v in agg.items()})
