# Grounding: transcribed
import json,re,sys
D='/tmp/claude-0/-home-user-python-formalization/<session-uuid>/tasks/'
def load(fn):
    msgs={}; order=[]; results={}
    for l in open(D+fn):
        try: d=json.loads(l)
        except: continue
        m=d.get('message')
        if not isinstance(m,dict): continue
        c=m.get('content')
        if m.get('role')=='assistant':
            mid=m.get('id'); u=m.get('usage') or {}
            if mid not in msgs:
                msgs[mid]={'i':len(order),'tools':[],'text':'','in':0,'cr':0,'cw':0,'out':0}; order.append(mid)
            e=msgs[mid]
            for k,src in (('in','input_tokens'),('cr','cache_read_input_tokens'),('cw','cache_creation_input_tokens'),('out','output_tokens')):
                e[k]=max(e[k],u.get(src,0) or 0)
            if isinstance(c,list):
                for x in c:
                    if x.get('type')=='tool_use': e['tools'].append({'id':x['id'],'name':x['name'],'input':x.get('input',{})})
                    if x.get('type')=='text': e['text']+=x.get('text','')
        elif m.get('role')=='user' and isinstance(c,list):
            for x in c:
                if x.get('type')=='tool_result':
                    t=x.get('content')
                    if isinstance(t,list): t=''.join(y.get('text','') for y in t if isinstance(y,dict))
                    results[x['tool_use_id']]=str(t)
    seq=[msgs[i] for i in order]
    for e in seq:
        e['ctx']=e['in']+e['cr']+e['cw']
        for t in e['tools']: t['result']=results.get(t['id'],'')
    return seq
