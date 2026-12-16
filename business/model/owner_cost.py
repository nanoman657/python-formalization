import sys, random
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest2 as R, owner_time as OT
# replacement $/hr by activity (low, mode, high). Sources in answer; outreach & meetings partly my judgement.
W = dict(dispatch=(21,23,28), mech_admin=(21,23,28), meetings=(22,24,35), outreach=(8,13,25), newcust=(18,23,28), disputes=(21,23,28), admin=(22,24,30))
def parts(P,o,T):
    rows=[]
    for t,m in enumerate(o,1):
        nm = max(0,m['mech']-(o[t-2]['mech'] if t>1 else 0)) if t>1 else 1
        rows.append(dict(dispatch=T['min_job']*m['served']/60,
          mech_admin=T['hr_mech_onb']*nm+T['hr_mech_mo']*m['mech'],
          meetings=T['mtg']*T['mtg_per_acct']*m['newacc'], outreach=T['hr_list'] if t>=3 else 0,
          newcust=T['min_cust']*(m['newc']+m['newd']+m['ppis'])/60, disputes=T['hr_disp']*P['disp']*m['served'], admin=T['hr_admin']))
    return rows
def yr(rows,y,w):
    h=sum(sum(r.values()) for r in rows[12*(y-1):12*y]); c=sum(r[k]*w[k] for r in rows[12*(y-1):12*y] for k in r); return h,c
if __name__=="__main__":
    P=dict(S.MODE); P.update({k:v[1] for k,v in R.R3.items()}); T={k:v[1] for k,v in OT.T.items()}; w={k:v[1] for k,v in W.items()}
    for r in (0,0.5):
        o=R.run3(P,r,"lin"); rows=parts(P,o,T); print(f"r={r:.0%}")
        for y in (1,2,3):
            h,c=yr(rows,y,w); own=R.ys(o,y,'owner')
            print(f" Y{y}: hrs {h:5.0f} cost ${c:6.0f} (avg ${c/h:4.1f}/hr) | take-home ${own:7.0f} | after paying replacements ${own-c:7.0f}")
    N=2000; rng=random.Random(4); out={1:[],2:[],3:[]}; tot=[]
    for _ in range(N):
        d=R.draw3(rng); tm={k:rng.triangular(v[0],v[2],v[1]) for k,v in OT.T.items()}; ww={k:rng.triangular(v[0],v[2],v[1]) for k,v in W.items()}
        o=R.run3(d,0,"lin"); rows=parts(d,o,tm); s=0
        for y in (1,2,3):
            h,c=yr(rows,y,ww); out[y].append(R.ys(o,y,'owner')-c); s+=out[y][-1]
        tot.append(s)
    print("\nMC r=0, profit after paying replacement for all owner hours: P10/P50/P90; share of draws negative")
    for y in (1,2,3): print(f" Y{y}: {S.pct(out[y],.1):7.0f} {S.pct(out[y],.5):7.0f} {S.pct(out[y],.9):7.0f} | neg {sum(x<0 for x in out[y])/N:.0%}")
    print(f" 3yr: {S.pct(tot,.1):7.0f} {S.pct(tot,.5):7.0f} {S.pct(tot,.9):7.0f}")
