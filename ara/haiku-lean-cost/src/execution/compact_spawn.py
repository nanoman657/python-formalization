# Grounding: transcribed
from load import load
from bound import boundaries
from sim import NAMES,mcost,total
BRIEF=2000; R=8000   # brief the parent writes; extra reads the child needs
print(f"{'run':4}{'tail turns':>11}{'tail % cost':>12} | parent spawns a context-free closer: saving (child prefix cached / child prefix re-written) | fresh orchestrator session (no parent turns)")
for k in ('y1','y2','r5','r6','r4','r3a','r3c','r3f'):
    s=load(NAMES[k]+'.output'); b=[i for i,_ in boundaries(s)]
    lb=b[-1]; B=s[0]['ctx']; base=total(s); tail=s[lb+1:]
    tcost=sum(mcost(e) for e in tail); ctx=s[lb]['ctx']
    P=B+BRIEF+R; sh=max(0,ctx-P); child=sum(mcost(e,sh) for e in tail)
    # parent: one turn writes the brief and calls Agent; one turn reads the child's report and ends (both at the big context)
    parent=2*0.1*ctx+5*(BRIEF+1000)+1.25*(BRIEF+2000)
    child_prime_opt=1.25*(BRIEF+R); child_prime_pess=1.25*P
    f=lambda x:100*x/base
    sp_opt=tcost-child-child_prime_opt-parent; sp_pess=tcost-child-child_prime_pess-parent
    fr_pess=tcost-child-child_prime_pess
    print(f"{k:4}{len(tail):>11}{f(tcost):>11.0f}% | {f(sp_opt):>14.1f}% / {f(sp_pess):>5.1f}% | {f(fr_pess):>8.1f}%")
