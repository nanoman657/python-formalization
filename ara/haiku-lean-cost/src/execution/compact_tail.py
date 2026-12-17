# Grounding: transcribed
import sys
from load import load
from bound import boundaries
from sim import NAMES,mcost,total
# Cost of the closing phase (everything after the last proof boundary) in the original run vs in a fresh/compacted context.
def tail_stats(k,brief=4000,R=8000):
    s=load(NAMES[k]+'.output'); b=[i for i,_ in boundaries(s)]
    if not b: return None
    lb=b[-1]; B=s[0]['ctx']; base=total(s)
    tail=s[lb+1:]; tcost=sum(mcost(e) for e in tail)
    P=B+brief+R                      # fresh session: base + handoff + a few re-reads
    sh=max(0,s[lb]['ctx']-P)
    new=sum(mcost(e,sh) for e in tail)
    # fresh session needs its own base written: optimistic prefix cached (write only brief+R), pessimistic all of B+brief+R written
    prime_opt=1.25*(brief+R); prime_pess=1.25*P
    # compaction (same session) variant: summary 10k output + call 0.1x (opt) or 1.25x (pess)
    comp_opt=0.1*s[lb]['ctx']+5*10000+1.15*(10000+R); comp_pess=1.25*s[lb]['ctx']+5*10000+1.15*(P-45473)
    f=lambda x:100*x/base
    return dict(k=k,turns=len(tail),ctx_at=s[lb]['ctx']//1000,tail_share=f(tcost),
      fresh_opt=f(tcost-new-prime_opt),fresh_pess=f(tcost-new-prime_pess),
      comp_opt=f(tcost-new-comp_opt),comp_pess=f(tcost-new-comp_pess),base=base/1e6)
print(f"{'run':4}{'tail turns':>11}{'ctx at start':>13}{'tail % of cost':>15} | saving, fresh session: opt / pess | saving, compaction in place: opt / pess")
for k in ('y1','y2','r5','r6','r4','r3a','r3c','r3f'):
    d=tail_stats(k)
    if d: print(f"{k:4}{d['turns']:>11}{d['ctx_at']:>12}k{d['tail_share']:>14.0f}% | {d['fresh_opt']:>14.1f}% / {d['fresh_pess']:>5.1f}% | {d['comp_opt']:>18.1f}% / {d['comp_pess']:>5.1f}%")
