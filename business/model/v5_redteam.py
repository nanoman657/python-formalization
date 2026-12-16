"""RED-TEAM copy of full.py. Same interface: run(P,L), make_P(), L_of(), summary(), appeal(), emin(), jobc().

Every fix is a flag in FIXES (default ON = red-teamed model). Pass make_P({"FIX": NOFIX}) to get the
original full.py behaviour exactly (verified in redteam_eval.py). Every changed line is marked
`# RT-<flag>: was ...` with the original line quoted.

Flags (exploit / double count / understated cost):
  stripe_fixed   plan $0.30 card fee was multiplied by 0 (never charged). Now charged per annual billing.
  refunds        no refunds / mid-term cancellations on prepaid plans. Now refund share of plan revenue.
  partner_cost   partner channel had no commission and 5 owner-hours per deal. Now commission on
                 partner-sourced members and 15 owner-hours per deal.
  member_cac     plan members (organic, partner and tool-sourced) cost nothing to acquire. Now a referral/promo credit each.
  tool_cac       AI booking-tool users were a free stock of users. Now each new tool user has an acquisition cost.
  ai_cost        AI per-job cost was $0.02. Now $0.50 per job (LLM calls, telematics/scan API, QA).
  ai_uplift      AI accuracy uplift over human was unbounded (+13pp at mode, unvalidated). Now capped at +5pp
                 until a diagnosis test exists.
  bench_idle     idle mechanics (bench / slack) cost only $2/month. Now a standby pay per idle mechanic.
  density_scope  cluster travel discount from member count applied to ALL consumer jobs. Now member jobs only.
  fleet_batch    fleet vehicles assumed a full 3x batching of trips. Now 50% realisation.
  adverse_sel    members assumed to use the population mean usage. Now plan buyers use 1.25x the mean (self-selection).
  mid_month      a member joining in month t earned a full month of plan revenue in t. Now half a month (average join date).
"""
import sys, random, math
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import sharp as S, reinvest2 as R, owner_time as OT, owner_cost as OC, parts as PT
S.R["f_start"]=(0.052,0.195,0.468); S.R["d_cap"]=(2,6,12); S.MODE["f_start"]=0.195; S.MODE["d_cap"]=6
X = dict(
 F=(250,300,360), u=(1.9,2.4,3.0), ren0=(0.55,0.70,0.85), rep_m=(0.4,0.6,0.9), rot_pay=(15,21,28),
 m_start=(0.5,1.5,3.0), m_g=(0.03,0.08,0.15), m_cap=(3,8,20),
 p_rate=(0.2,0.6,1.2), p_size=(6,12,25),
 tool_cap=(30,100,300), tool_book=(0.003,0.012,0.03), tool_plan=(0.2,0.35,0.5),
 ren_auto=(0.0,0.03,0.08), ren_q=(0.0,0.04,0.08), p_late=(0.04,0.08,0.15),
 q0=(0.06,0.12,0.20), q1=(0.02,0.04,0.08), acc_h=(0.60,0.72,0.85), acc_ai=(0.70,0.85,0.95),
 ck=(0.3,0.5,0.7), bench_gain=(0.0,0.10,0.15), slack=(0.15,0.25,0.4), zone=(40,80,150),
 addon=(0.5,1.0,1.5), eps=(0.8,1.5,2.5), prem=(1.2,1.5,2.0),
)
XM={k:v[1] for k,v in X.items()}
LEV=("plan","cluster","auto","ai","stage","bench","quality","addons")
W=dict(dispatch=23,mech=23,meet=24,outreach=13,cust=23,disp=23,admin=24,partner=24,build=24)
FLOOR=45.0; T0=S.TRAVEL_H; REVISIT=50.0; CREDIT=15.0
ADD=[(0.15,40,0.4,150),(0.5,12,0.1,25),(0.4,15,0.15,30)]  # attach/yr, labor, hours, parts retail (battery, wipers, cabin filter) -- assumptions

# ---- red-team flags and their parameters (RT = red team) ----
FIXES=dict(stripe_fixed=True, refunds=True, partner_cost=True, member_cac=True, tool_cac=True,
           ai_cost=True, ai_uplift=True, bench_idle=True, density_scope=True, fleet_batch=True, adverse_sel=True,
           mid_month=True)
NOFIX={k:False for k in FIXES}
RT=dict(partner_comm=0.15,      # RT partner_cost: referral/rev share on partner-sourced members' plan fees (assumption, typical 10-20%)
        partner_hrs_deal=15.0,  # RT partner_cost: owner hours per partner deal (was 5.0 in the partner hours line)
        member_cac=40.0,        # RT member_cac: $ per new plan member (referral credit / promo; founder: no paid ads)
        tool_cac=15.0,          # RT tool_cac: $ per new AI-tool user (app-store/SEO/promo; assumption)
        ai_job=0.50,            # RT ai_cost: $ per job when AI is on (was 0.02)
        ai_job_base=0.02,       # original per-job AI cost, used when ai_cost is off
        ai_uplift_cap=0.05,     # RT ai_uplift: max AI accuracy gain over human until validated
        idle_pay=100.0,         # RT bench_idle: $/month standby per idle mechanic (availability retainer; assumption)
        fleet_batch_share=0.5,  # RT fleet_batch: share of the 3x fleet batching that is realised
        sel=1.25,               # RT adverse_sel: expected usage of plan buyers / population mean usage (assumption)
        refund=0.025,           # RT refunds: share of plan revenue refunded (mid-term cancels, pro-rata) (assumption)
        ren_slope=0.10,         # renewal points lost per $100 above $300 (was hard-coded 0.10; sensitivity knob, default unchanged)
        )
def FX(P,k): return P.get("FIX",FIXES)[k]

def make_P(over=None):
    P=dict(S.MODE); P.update({k:v[1] for k,v in R.R3.items()}); P.update(XM); P.update(RT); P.update(over or {})
    P.setdefault("FIX", dict(FIXES)); return P
from scipy.special import gammainc
_EM={}
def emin(mu,c,shape=2.5):
    key=(round(mu,4),round(c,4))
    if key not in _EM:
        th=mu/shape; _EM[key]=mu*gammainc(shape+1,c/th)+c*(1-gammainc(shape,c/th))
    return _EM[key]
def appeal(P):
    # unchanged from full.py: demand response anchored to V = covered oil changes x $70 + $30 rotation.
    # NOTE (not fixed, see report): prem and eps are unsourced; they set how much price the optimiser can take.
    V=emin(P["u"],P.get("cap",3.0))*70.0+30.0
    Fref=P.get("prem",1.5)*V
    return 2.0/(1.0+(P["F"]/Fref)**P.get("eps",1.5))*(2.0/(1.0+1.0))**0
def jobc(kind, k, P, L):
    Lb,Fee=S.PRICE[kind]; h=S.HOURS[kind]; tr=T0/k
    split=max(P.get('min_split',0.65),FLOOR*(h+tr)/Lb)
    B=Lb+Fee; payout=split*Lb; gross=B-payout
    stripe=S.SPCT*B+S.SFIX; pfee=S.PAYOUT_FIX+S.PAYOUT_PCT*payout; res=P["disp"]*(B+S.DISPUTE_FEE)+S.REFUND_GOODWILL*B
    c=gross-stripe-S.VAR-pfee-res
    if kind!="ppi":
        retail=35.0 if kind=="oil" else 0.8*Lb; cost=retail*(1-0.28)
        net=retail-cost-S.SPCT*retail-0.05*retail-8*(0.5 if kind=="oil" else 1)
        if kind=="repair":
            # RT ai_uplift: was  acc=P["acc_ai"] if L["ai"] else P["acc_h"]
            acc=((min(P["acc_ai"],P["acc_h"]+P["ai_uplift_cap"]) if FX(P,"ai_uplift") else P["acc_ai"]) if L["ai"] else P["acc_h"])
            net-=(1-acc)*(0.35*cost+50)
            q=P["q1"] if L["stage"] else P["q0"]; net-=q*REVISIT
        c+=net
    return dict(c=c,hrs=h+tr,payout=payout,split=split)
def run(P,L,months=36,upfront=437.0,tool_on=None):
    tool_on = L["ai"] if tool_on is None else tool_on
    act=dict(c=0.0,d=0.0,f=0.0); cohorts=[]; pcoh=[]; mech=1.0; prev_target=1.0; cum=-upfront; out=[]
    tool_prev=0.0   # RT tool_cac: last month's tool-user stock
    # RT ren_slope: was ...-0.10*(P["F"]-300.0)/100.0 (identical at default 0.10)
    ren=min(0.92,max(0.3,P["ren0"]+(P["ren_auto"] if L["auto"] else 0)+(P["ren_q"] if L["quality"] else 0)-P["ren_slope"]*(P["F"]-300.0)/100.0))
    min_job=P_min=(3.0 if L["auto"] else 6.0)+(2.0 if L["stage"] else 0)+(1.0 if L["quality"] else 0)
    for t in range(1,months+1):
        # --- new customers
        newc=S.ramp(t,1,P["org0"],P["org_g"],P["org_cap"]); newd=S.ramp(t,2,P["d_start"],P["d_g"],P["d_cap"]) if P["d_start"]>0 else 0.0
        newf=P["f_veh"]*S.ramp(t,3,P["f_start"],P["f_g"],P["f_cap"]); ppis=S.ramp(t,2,P["p_start"],P["p_g"],P["p_cap"]); newc+=P["p_conv"]*ppis
        newm=0.0; partners=0.0; tool_users=0.0; pnew=0.0
        if L["plan"]:
            newm=S.ramp(t,2,P["m_start"],P["m_g"],P["m_cap"])*appeal(P)
            if L["cluster"] and t>=4 and t%3==1:
                partners=P["p_rate"]*(1-math.exp(-P.get('n_p',2.0)/1.5))/(1-math.exp(-2.0/1.5)); pnew=partners*P["p_size"]*appeal(P); newm+=pnew
            if tool_on and t>=3:
                tool_users=P["tool_cap"]*(1-math.exp(-(t-2)/8)); booked=tool_users*P["tool_book"]
                newm+=booked*P["tool_plan"]*appeal(P); newc+=booked*(1-P["tool_plan"])
        elif tool_on and t>=3:
            tool_users=P["tool_cap"]*(1-math.exp(-(t-2)/8)); newc+=tool_users*P["tool_book"]
        cohorts.append((t,newm)); pcoh.append((t,pnew))
        act_m=sum(n*ren**int((t-t0)/12) for t0,n in cohorts) if L["plan"] else 0.0
        # RT partner_cost: survivors of partner-sourced members (commission base)
        pact=sum(n*ren**int((t-t0)/12) for t0,n in pcoh) if L["plan"] else 0.0
        # RT stripe_fixed: plan billings this month = new members + anniversary renewals (one card charge each)
        bill_n=sum(n*ren**int((t-t0)/12) for t0,n in cohorts if (t-t0)%12==0) if L["plan"] else 0.0
        act["c"]=act["c"]*P["c_ret"]**(1/12)+newc; act["d"]=act["d"]*P["d_ret"]**(1/12)+newd; act["f"]=act["f"]*P["f_ret"]**(1/12)+newf
        # --- clustering
        phi=P["ck"]*min(1.0,act_m/40.0) if L["cluster"] else 0.0
        kcons=1+phi*(3-1)
        # RT fleet_batch: was kf=min(P["f_veh"],3.0) if L["cluster"] else 1.0
        if L["cluster"]:
            kf=(1.0+P["fleet_batch_share"]*(min(P["f_veh"],3.0)-1.0)) if FX(P,"fleet_batch") else min(P["f_veh"],3.0)
        else:
            kf=1.0
        kd=1.0
        # --- demand
        # RT density_scope: was seg=dict(c=(act["c"],kcons),d=(act["d"],kd),f=(act["f"],kf))
        kc_seg = 1.0 if FX(P,"density_scope") else kcons
        seg=dict(c=(act["c"],kc_seg),d=(act["d"],kd),f=(act["f"],kf))
        jobs=[]; DH=0.0; contrib=0.0; netjobs=0.0
        def add(n,kind,k,extra_c=0.0,hrs_extra=0.0):
            nonlocal DH,contrib,netjobs
            if n<=0: return
            j=jobc(kind,k,P,L); DH+=n*(j["hrs"]+hrs_extra); contrib+=n*(j["c"]+extra_c); netjobs+=n
        for sname,(a,k) in seg.items():
            add(a*P[sname+"_oil"]/12,"oil",k); add(a*P[sname+"_rep"]/12,"repair",k)
        add(ppis,"ppi",1.0)
        # addons for consumer-type customers (attached to a visit: no extra travel)
        if L["addons"]:
            for att,lab,hh,ret in ADD:
                cust=(act["c"]+act["d"]+act_m)*att*P["addon"]/12
                net=lab*(1.0+0.1)*1.0-(max(P.get('min_split',0.65),0.0)*lab)-S.SPCT*(lab*1.1+ret)-S.VAR-0.01*lab+(ret-ret*0.72-S.SPCT*ret-0.05*ret)
                contrib+=cust*net; DH+=cust*hh; netjobs+=cust
        # members: plan revenue and costs
        plan_rev=0.0
        if L["plan"] and act_m>0:
            oil=jobc("oil",kcons,P,L); oilcost=oil["payout"]+35*0.72+S.VAR+S.PAYOUT_FIX+S.PAYOUT_PCT*oil["payout"]
            # RT adverse_sel: was em=emin(P["u"],P.get('cap',3.0)); over=max(0.0,P["u"]-em)
            uu=P["u"]*(P["sel"] if FX(P,"adverse_sel") else 1.0)
            em=emin(uu,P.get('cap',3.0)); over=max(0.0,uu-em)
            visits=act_m*em/12
            if over>0: add(act_m*over/12,"oil",kcons)   # visits beyond the cap are billed at normal price
            # RT stripe_fixed: was  plan_rev=act_m*P["F"]/12*(1-S.SPCT)-act_m*S.SFIX/12/ (1.0)*0
            # RT mid_month: was plan_rev=act_m*P["F"]/12*(1-S.SPCT)  (joiners of this month paid a full month)
            act_rev=act_m-(0.5*newm if FX(P,"mid_month") else 0.0)
            plan_rev=act_rev*P["F"]/12*(1-S.SPCT)
            if FX(P,"stripe_fixed"): plan_rev-=bill_n*S.SFIX
            # RT partner_cost: partner commission on partner-sourced members' plan fees (was absent)
            pc=P["partner_comm"]*P["F"]/12*pact if FX(P,"partner_cost") else 0.0
            # RT refunds: refunds on prepaid plans (was absent)
            rf=P["refund"]*P["F"]/12*act_m if FX(P,"refunds") else 0.0
            contrib+=plan_rev-visits*oilcost-act_m*P["rot_pay"]/12-act_m*0.01*P["F"]/12-pc-rf
            DH+=visits*(0.4+T0/kcons)+act_m*0.25/12
            netjobs+=visits
            add(act_m*P["rep_m"]/12,"repair",kcons)
        # --- mechanics & fulfilment
        pay=[jobc(kk,kcons,P,L) for kk in ("oil","repair")]; rho=sum(j["payout"]/j["hrs"] for j in pay)/2/FLOOR
        cap_h=P["cap_job"]*(0.9+T0)*max(0.8,rho)**0.5
        zones=1+int(act_m/P["zone"])
        need=DH/cap_h if DH>0 else 0.0
        if L["bench"]:
            target=max(zones, math.ceil(need*(1+P["slack"])))
            mech=min(40.0,max(mech,prev_target)); prev_target=target
        else:
            mech=float(min(12,1+t//3)) if not L["plan"] else float(min(40,max(1+t//3, math.ceil(need)+0)))
            if L["plan"]: mech=float(min(40,max(min(12,1+t//3), math.ceil(need))))
        slack_real=max(0.0,(mech*cap_h)/DH-1) if DH>0 else 1.0
        fulfil=P["fulfil"]+(P["bench_gain"]*min(1.0,slack_real/0.25) if L["bench"] else 0.0)
        fulfil=min(0.97,fulfil)
        k=min(fulfil, (mech*cap_h)/DH) if DH>0 else 0.0
        contrib*=k; plan_rev*=k
        # quality credits on late visits
        credits=0.0
        if L["quality"]: credits=P["p_late"]*netjobs*k*CREDIT
        # RT bench_idle: idle mechanics (mech above the hours needed) cost a standby pay (was 0)
        idle=max(0.0,mech-need) if (FX(P,"bench_idle") and DH>0) else 0.0
        # RT member_cac: acquisition credit per new plan member (was 0)
        mcac=P["member_cac"]*newm if FX(P,"member_cac") else 0.0
        # RT tool_cac: acquisition cost per new tool user (was 0)
        tcac=P["tool_cac"]*max(0.0,tool_users-tool_prev) if FX(P,"tool_cac") else 0.0
        fixed=P["ins"]+(15 if t<=6 else 75)+S.CONNECT_ACCT*mech+60.0*max(0.0,mech-(out[-1]["mech"] if out else 0.0))+(250 if t==4 else 0)+(40 if L["auto"] else 0)+(20 if (L["ai"]) else 0)+(5 if L["ai"] and tool_on else 0)
        fixed+=idle*P["idle_pay"]+mcac+tcac
        # RT ai_cost: was (0.02*netjobs*k if L["ai"] else 0)
        ai_var=(0.05*tool_users if tool_on else 0)+(0.10*netjobs*k if L["auto"] else 0)+((P["ai_job"] if FX(P,"ai_cost") else P["ai_job_base"])*netjobs*k if L["ai"] else 0)
        op=contrib-fixed-credits-ai_var
        # --- owner hours
        newmech=max(0.0,mech-(out[-1]["mech"] if out else 0.0)) if out else 1.0
        # RT partner_cost: was partner=5.0*P.get('n_p',2.0)/3.0 if (...) else 0.0
        ph_deal=P["partner_hrs_deal"] if FX(P,"partner_cost") else 5.0
        hrs=dict(dispatch=min_job*netjobs*k/60, mech=4*newmech+0.5*mech, meet=0.75*5.1*(newf/P["f_veh"]),
                 outreach=(4.0 if t>=3 else 0.0), cust=4*(newc+newd+ppis+newm)/60, disp=2.5*P["disp"]*netjobs*k, admin=3.0,
                 partner=ph_deal*P.get('n_p',2.0)/3.0 if (L['cluster'] and L['plan'] and t>=4) else 0.0, build=0.0)
        if t==1: hrs["build"]=(20 if L["auto"] else 0)+(30 if L["ai"] else 0)+(10 if L["stage"] else 0)+(10 if L["quality"] else 0)+(10 if L["plan"] else 0)
        cost=sum(hrs[x]*W[x] for x in hrs)
        out.append(dict(op=op,owner=op,hrs=sum(hrs.values()),labor=cost,net=op-cost,mech=mech,members=act_m,fulfil=k,jobs=netjobs*k,newm=newm,
                        idle=idle,mcac=mcac,tcac=tcac,bill_n=bill_n,pc=pc if (L["plan"] and act_m>0) else 0.0))
        tool_prev=tool_users
    return out
def yr(o,y,key): return sum(m[key] for m in o[12*(y-1):12*y])
def base_L(): return {l:False for l in LEV}
def L_of(*on): d=base_L(); [d.__setitem__(x,True) for x in on]; return d
def summary(o): return [yr(o,y,"net") for y in (1,2,3)]
