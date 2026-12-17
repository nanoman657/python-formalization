# Grounding: transcribed
import re
from load import load
from sim import NAMES,total
COMPILE=re.compile(r'lake env lean|lake build|lean_check|\blean\s+\S+\.lean|lean_try')
ERR=re.compile(r'error[(:]|Build failed|unsolved goals')
def lean_write(e):
    for t in e['tools']:
        if t['name']=='Write' and t['input'].get('file_path','').endswith('.lean'):
            body=t['input'].get('content','')
            if re.search(r'^\s*(theorem|lemma)\s',body,re.M): return t['input']['file_path'].split('/')[-1],len(body.splitlines())
    return None
for k,v in NAMES.items():
    s=load(v+'.output'); tot=sum(e['out'] for e in s)
    writes=[(e['i'],)+lean_write(e) for e in s if lean_write(e)]
    # per file: first write msg, lines, out of that msg, then error rounds before first clean compile of that file
    seen=set(); rows=[]
    for i,f,n in writes:
        if f in seen: continue
        seen.add(f)
        errs=0; clean=None
        for e in s[i:]:
            hit=False
            for t in e['tools']:
                c=t['input'].get('command','') if t['name'] in('Bash','bash') else ''
                if COMPILE.search(c) and f.replace('.lean','') in c+'' :
                    hit=True
                    if ERR.search(t['result']): errs+=1
                    else: clean=e['i']
            if clean is not None: break
        rows.append((f,n,s[i]['out'],errs,clean))
    pre=sum(e['out'] for e in s[:writes[0][0]]) if writes else 0
    print(k,f'total out {tot//1000}k; output before first lean write {100*pre//tot}%')
    for f,n,o,errs,cl in rows: print('    ',f'{f:24} {n:4} lines  write-msg out {o:6}  error rounds before clean: {errs}  clean at msg {cl}')
