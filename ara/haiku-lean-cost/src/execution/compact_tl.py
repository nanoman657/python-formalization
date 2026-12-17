# Grounding: transcribed
import sys,re
from load import load
fn=sys.argv[1]
seq=load(fn)
for e in seq:
    parts=[]
    for t in e['tools']:
        inp=t['input']
        if t['name'] in ('Edit','Write','MultiEdit'):
            s=f"{t['name']}:{inp.get('file_path','').split('/')[-1]}"
            body=inp.get('content') or inp.get('new_string') or ''
            ths=re.findall(r'theorem\s+(\w+)',body)
            s+=f"[{len(body)}c {','.join(ths[:4])}]"
        elif t['name'] in ('Bash','bash'):
            c=inp.get('command','').replace('\n',' ')[:70]
            r=t['result']
            flag='ERR' if re.search(r'error:',r) else ('OK' if re.search(r'Build completed|built successfully|exit 0',r) else '')
            s=f"Bash:{c}|{flag}"
        else:
            s=f"{t['name']}:{str(inp)[:50]}"
        parts.append(s)
    print(e['i'],e['ctx']//1000,'k out',e['out'],' ; '.join(parts)[:260])
