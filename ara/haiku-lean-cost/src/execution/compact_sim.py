# Grounding: transcribed
import sys, itertools
from load import load
from bound import boundaries
NAMES={'y1':'ae679a041eb09358b','y2':'a393774fddb742972','r5':'a5d3500defa25438e','r3a':'a8845a57d26c03deb','r3b':'aae7bbcc84b1efd35','r3c':'accccde2e4623c997','r3d':'adbc4a952ae8ad3af','r3e':'adbcf5eedb3c52874','r3f':'ad75c6e49a206b7ae','r4':'a446b0b8d6638c1df','r6':'ae444422b848bd45c'}
def mcost(e,s=0):
    # cost of message e when its context is shifted down by s tokens (cache-read part shrinks)
    cr=max(0,e['cr']-s)
    return e['in']+0.1*cr+1.25*e['cw']+5*e['out']
def total(seq): return sum(mcost(e) for e in seq)
def comp_overhead(cprime,S,P_eff,pess):
    call=cprime*(1.25 if pess else 0.1)+5*S
    cached=45473 if pess else (P_eff-S)   # pess: only system prefix survives (observed 45,473); opt: base stays cached
    prime=1.15*(P_eff-cached)
    return call+prime
def simulate(seq,comps,S,R,pess):
    """comps: sorted message indices b; compaction happens after message b. Returns cost."""
    B=seq[0]['ctx']; P=B+S+R
    cost=0; s=0; ncomp=0
    cps=set(comps)
    for e in seq:
        cost+=mcost(e,s)
        if e['i'] in cps and e['i']<len(seq)-1:
            cprime=e['ctx']-s
            if cprime<=P+2000: continue   # nothing to gain
            cost+=comp_overhead(cprime,S,P,pess)
            s=e['ctx']-P; ncomp+=1
    return cost,ncomp
def best_subset(seq,cands,S,R,pess):
    # DP over candidate boundaries: choose subset minimizing cost. Context shift after b depends only on b.
    B=seq[0]['ctx']; P=B+S+R
    cands=sorted(cands); n=len(seq)
    # seg cost: messages in (b, c] with shift sb  (c = next compaction or end)
    def seg(b,c):
        s=0 if b is None else seq[b]['ctx']-P
        lo=0 if b is None else b+1; hi=n-1 if c is None else c
        return sum(mcost(seq[k],s) for k in range(lo,hi+1))
    INF=1e18
    best={None:(0,[])}
    order=[None]+cands
    dp={None:(0.0,[])}
    # dp[c] = min cost of messages 0..c including overhead of compaction at c
    for c in cands:
        bestc=(INF,None)
        for b in order:
            if b is not None and b>=c: break
            if b not in dp: continue
            prevcost,prevset=dp[b]
            cprime=seq[c]['ctx']-(0 if b is None else seq[b]['ctx']-P)
            if cprime<=P+2000: continue
            v=prevcost+seg(b,c)+comp_overhead(cprime,S,P,pess)
            if v<bestc[0]: bestc=(v,prevset+[c])
        if bestc[0]<INF: dp[c]=bestc
    res=(INF,[])
    for b,(pc,ps) in dp.items():
        v=pc+seg(b,None)
        if v<res[0]: res=(v,ps)
    return res
def threshold_comps(seq,T,S,R):
    # fixed-threshold auto-compaction: compact after first message whose shifted ctx >= T
    B=seq[0]['ctx']; P=B+S+R; s=0; comps=[]
    for e in seq[:-1]:
        if e['ctx']-s>=T: comps.append(e['i']); s=e['ctx']-P
    return comps
if __name__=='__main__':
    S=int(sys.argv[1]) if len(sys.argv)>1 else 10000
    R=int(sys.argv[2]) if len(sys.argv)>2 else 0
    pess=(sys.argv[3]=='pess') if len(sys.argv)>3 else True
    print(f'S={S} R={R} {"pessimistic" if pess else "optimistic"} overhead')
    print(f"{'run':4} {'base':>6} | {'all-bnd':>8} {'best-bnd':>9} {'T150':>7} {'T200':>7} {'T250':>7} {'oracle(any msg)':>16}")
    tot=[0]*6; 
    for k,v in NAMES.items():
        seq=load(v+'.output')
        # drop real compactions' effect? only use runs w/o drops for fair comparison
        ctx=[e['ctx'] for e in seq]
        if any(ctx[i-1]-ctx[i]>50000 for i in range(1,len(ctx))): tag='*'
        else: tag=''
        base=total(seq)
        bnd=[b for b,_ in boundaries(seq)]
        allb,_=simulate(seq,bnd,S,R,pess)
        bestb,setb=best_subset(seq,bnd,S,R,pess)
        th={T:simulate(seq,threshold_comps(seq,T,S,R),S,R,pess)[0] for T in (150000,200000,250000)}
        orc,seto=best_subset(seq,[e['i'] for e in seq[:-1]],S,R,pess)
        f=lambda x:'%5.1f%%'%(100*(1-x/base))
        print(f"{k+tag:4} {seq[0]['ctx']//1000:>5}k | {f(allb):>8} {f(bestb):>9} {f(th[150000]):>7} {f(th[200000]):>7} {f(th[250000]):>7} {f(orc):>10} @{[ (i,seq[i]['ctx']//1000) for i in seto]}  base {base/1e6:.2f}M bestset {setb}")
