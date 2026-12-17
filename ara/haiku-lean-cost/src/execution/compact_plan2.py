# Grounding: transcribed
import re
from load import load
from sim import NAMES
DIAG=re.compile(r'\.lean:\d+:\d+:\s*error')
def writes_lean(e):
    for t in e['tools']:
        i=t['input']
        if t['name'] in('Write','Edit') and i.get('file_path','').endswith('.lean'):
            b=i.get('content') or i.get('new_string') or ''
            if re.search(r'\b(theorem|lemma)\b',b): return True
        if t['name'] in('Bash','bash'):
            c=i.get('command','')
            if re.search(r'\.lean',c) and re.search(r'cat\s*>|tee |open\(',c) and re.search(r'\b(theorem|lemma)\b',c): return True
    return False
print(f"{'run':4} {'tot out':>8} {'big plan-write msg':>19} {'out there':>10} | error msgs after | out after")
for k,v in NAMES.items():
    s=load(v+'.output'); tot=sum(e['out'] for e in s)
    ws=[e for e in s if writes_lean(e)]
    if not ws: print(k,'no lean write found'); continue
    big=max(ws,key=lambda e:e['out'])
    errs=sum(1 for e in s[big['i']:] if any(DIAG.search(t['result']) for t in e['tools']))
    after=sum(e['out'] for e in s[big['i']+1:])
    print(f"{k:4} {tot//1000:>7}k  msg {big['i']:>3} ({big['out']//1000}k out, {len([1 for t in big['tools'] if t['name'] in ('Write','Edit')])} writes) {'':3} | {errs:>3} msgs with Lean errors | {after//1000}k ({100*after//tot}%)")
