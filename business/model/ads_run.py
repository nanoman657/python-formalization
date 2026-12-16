import sys
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest2 as R
def run4(P, ads, m0=1, months=36, upfront=437.0):
    oil, rep, ppi = (S.job(k, P["disp"]) for k in ("oil","repair","ppi"))
    act=dict(c=0.0,d=0.0,f=0.0); prev=0.0; cum=-upfront; cumacc=0.0; out=[]
    for t in range(1, months+1):
        reinv = ads if t>=m0 else 0.0
        acc=0.0; cust = reinv/((P['cpl']/P['conv'])*(1+reinv/P['a_ref'])) if reinv>0 else 0.0
        newc = S.ramp(t,1,P["org0"],P["org_g"],P["org_cap"]) + cust
        newd = S.ramp(t,2,P["d_start"],P["d_g"],P["d_cap"]) if P["d_start"]>0 else 0.0
        newf = P["f_veh"]*(S.ramp(t,3,P["f_start"],P["f_g"],P["f_cap"])+acc)
        ppis = S.ramp(t,2,P["p_start"],P["p_g"],P["p_cap"]); newc += P["p_conv"]*ppis
        act["c"]=act["c"]*P["c_ret"]**(1/12)+newc; act["d"]=act["d"]*P["d_ret"]**(1/12)+newd; act["f"]=act["f"]*P["f_ret"]**(1/12)+newf
        oj=sum(act[k]*P[k+"_oil"]/12 for k in "cdf"); rj=sum(act[k]*P[k+"_rep"]/12 for k in "cdf")
        demand=oj+rj+ppis; mech=min(12,1+t//3)
        served=min(demand*P["fulfil"], mech*P["cap_job"]); k=served/demand if demand else 0.0
        contrib=k*(oj*oil["c"]+rj*rep["c"]+ppis*ppi["c"])
        fixed=P["ins"]+(15 if t<=6 else 75)+S.CONNECT_ACCT*mech+(250 if t==4 else 0)
        op=contrib-fixed; owner=op-reinv; cum+=owner; prev=op
        out.append(dict(op=op,reinv=reinv,owner=owner,acc=acc,cumacc=cumacc,served=served,mech=mech,newacc=newf/P['f_veh'],newd=newd,ppis=ppis,newc=newc,reinv_on=reinv>0))
    return out
