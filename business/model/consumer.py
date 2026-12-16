import sys
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest2 as R, owner_time as OT, owner_cost as OC, parts as PT, ads_run as AR
def base_P(**kw):
    P=dict(S.MODE); P.update({k:v[1] for k,v in R.R3.items()}); P.update(kw); return P
def ltv(P, with_parts, acc=0.85):
    S.job = PT.parts_job_factory(dict(PT.PM,acc=acc),True) if with_parts else PT._orig
    oil,rep=S.job("oil",P["disp"]),S.job("repair",P["disp"]); S.job=PT._orig
    per=(P["c_oil"]*oil["c"]+P["c_rep"]*rep["c"])/12; L=1/(1-P["c_ret"]**(1/12))
    return per*L*P["fulfil"]
def run(P, ads, with_parts, acc=0.85, m0=1):
    S.job = PT.parts_job_factory(dict(PT.PM,acc=acc),True) if with_parts else PT._orig
    T={k:v[1] for k,v in OT.T.items()}
    if with_parts: T["min_job"]+=PT.PM["order_min"]
    w={k:v[1] for k,v in OC.W.items()}
    o=AR.run4(P,ads,m0); rows=OC.parts(P,o,T); S.job=PT._orig
    res=[R.ys(o,y,'owner')-OC.yr(rows,y,w)[1] for y in (1,2,3)]
    cust=sum(m['newc'] for m in o); return res, sum(m['served'] for m in o)
if __name__=="__main__":
    P=base_P()
    print("Consumer LTV (contribution, after fulfilment) base $%.0f, with parts $%.0f ; CAC at CPL 25/45/60, conv .33: %s"%(ltv(P,False),ltv(P,True),[round(c/.33) for c in (25,45,60)]))
    print("break-even CPL (conv .33): base $%.0f, parts $%.0f"%(ltv(P,False)*.33, ltv(P,True)*.33))
    print("LTV w/ parts, retention .65, big repair-> see below")
    for cpl in (25,45,60):
        Pc=base_P(cpl=cpl)
        for ads in (0,500,1500,3000):
            r0,j0=run(Pc,ads,False); r1,j1=run(Pc,ads,True)
            print(f"CPL ${cpl} ads ${ads:4d}/mo | no parts 3yr {sum(r0):7.0f} (Y1 {r0[0]:6.0f}) | parts {sum(r1):7.0f} (Y1 {r1[0]:6.0f}) | jobs served 3y {j1:5.0f}")
