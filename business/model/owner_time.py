"""Owner hours per month. ALL time inputs are assumptions (no source); ranges are my estimates."""
import sys, random
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest2 as R
T = dict(  # (low, mode, high)
 min_job=(3,6,12),        # min of owner time per served job: confirm text, assign, chase mechanic, send invoice
 hr_mech_onb=(2,4,8),     # hrs per new mechanic: vet, 1099 paperwork, insurance check, onboarding call
 hr_mech_mo=(0.25,0.5,1), # hrs per active mechanic per month: payouts, check COI renewals, no-shows
 mtg=(0.5,0.75,1.25),     # hrs per booked fleet meeting incl. prep+notes
 mtg_per_acct=(3,5.1,8),  # booked meetings per won account (funnel math, 1/(0.65*0.3))
 hr_list=(2,4,8),         # hrs/mo running outreach (lists, sequences, replies) when active
 min_cust=(2,4,8),        # min per new consumer/driver/inspection customer: first contact, quote
 hr_disp=(1.5,2.5,4),     # hrs per dispute/refund
 hr_admin=(2,3,5),        # bookkeeping, taxes, license renewals, per month
)
def hours(P, o, Tm):
    out=[]; seen=0; 
    for t,m in enumerate(o,1):
        newmech = max(0, m['mech']-(o[t-2]['mech'] if t>1 else 0)) if t>1 else 1
        h = (Tm['min_job']*m['served']/60 + Tm['hr_mech_onb']*newmech + Tm['hr_mech_mo']*m['mech']
             + Tm['mtg']*Tm['mtg_per_acct']*m['newacc'] + (Tm['hr_list'] if (t>=3) else 0)
             + Tm['min_cust']*(m['newc']+m['newd']+m['ppis'])/60 + Tm['hr_disp']*P['disp']*m['served'] + Tm['hr_admin'])
        out.append(h)
    return out
def ysum(x,y): return sum(x[12*(y-1):12*y])
if __name__=="__main__":
    P=dict(S.MODE); P.update({k:v[1] for k,v in R.R3.items()}); Tm={k:v[1] for k,v in T.items()}
    for r in (0,0.5):
        o=R.run3(P,r,"lin"); h=hours(P,o,Tm)
        print(f"r={r:.0%}")
        for y in (1,2,3):
            own=R.ys(o,y,'owner'); hh=ysum(h,y)
            print(f" Y{y}: owner hrs/mo avg {hh/12:5.1f} | take-home ${own:7.0f} | ${own/hh:5.1f}/hr | op profit ${R.ys(o,y,'op'):7.0f}")
        # breakdown Y2, r=0
    o=R.run3(P,0,"lin")
    for y in (1,2,3):
        ms=o[12*(y-1):12*y]; srv=sum(m['served'] for m in ms)
        parts=dict(jobs=Tm['min_job']*srv/60, mech=Tm['hr_mech_mo']*sum(m['mech'] for m in ms)+Tm['hr_mech_onb']*(ms[-1]['mech']-(o[12*(y-1)-1]['mech'] if y>1 else 0)+ (1 if y==1 else 0)),
          meet=Tm['mtg']*Tm['mtg_per_acct']*sum(m['newacc'] for m in ms), outreach=Tm['hr_list']*sum(1 for t in range(12*(y-1)+1,12*y+1) if t>=3),
          newcust=Tm['min_cust']*sum(m['newc']+m['newd']+m['ppis'] for m in ms)/60, disputes=Tm['hr_disp']*P['disp']*srv, admin=Tm['hr_admin']*12)
        print(f"Y{y} hrs/yr: "+", ".join(f"{k} {v:.0f}" for k,v in parts.items())+f" | jobs served {srv:.0f}")
    N=2000; rng=random.Random(9); res={1:[],2:[],3:[]}; hr={1:[],2:[],3:[]}
    for _ in range(N):
        d=R.draw3(rng); tm={k:rng.triangular(v[0],v[2],v[1]) for k,v in T.items()}
        o=R.run3(d,0,"lin"); h=hours(d,o,tm)
        for y in (1,2,3):
            hh=ysum(h,y); res[y].append(R.ys(o,y,'owner')/hh); hr[y].append(hh/12)
    print("\nMC (r=0): hrs/month P10/P50/P90 and effective $/hr P10/P50/P90")
    for y in (1,2,3):
        print(f" Y{y}: hrs {S.pct(hr[y],.1):5.1f}/{S.pct(hr[y],.5):5.1f}/{S.pct(hr[y],.9):5.1f} | $/hr {S.pct(res[y],.1):6.1f}/{S.pct(res[y],.5):6.1f}/{S.pct(res[y],.9):6.1f}")
