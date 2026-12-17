# Grounding: transcribed
import re
from load import load
COMPILE=re.compile(r'lake env lean|lake build|lean_check|\blean\s+\S+\.lean|lean_try|lean_goal')
ERR=re.compile(r'error[(:]|Build failed|failed to build|unsolved goals|sorry')
THM=re.compile(r'^\s*(?:private\s+|protected\s+)?(?:theorem|lemma)\s+([\w.\']+)',re.M)
def boundaries(seq, verbose=False):
    seen=set(); pending=[]; out=[]
    for e in seq:
        # writes in this message
        for t in e['tools']:
            if t['name'] in ('Write','Edit','MultiEdit'):
                fp=t['input'].get('file_path','')
                if not fp.endswith('.lean'): continue
                body=t['input'].get('content') or t['input'].get('new_string') or ''
                for n in THM.findall(body):
                    if n not in seen: seen.add(n); pending.append(n)
            if t['name'] in ('Bash','bash'):
                c=t['input'].get('command','')
                # heredoc / python-written lean file bodies
                if re.search(r'\.lean',c) and re.search(r'cat\s*>|tee |open\(',c):
                    for n in THM.findall(c):
                        if n not in seen: seen.add(n); pending.append(n)
        # compile results in this message
        for t in e['tools']:
            if t['name'] in ('Bash','bash') and pending:
                c=t['input'].get('command','')
                if COMPILE.search(c) and re.search(r'\.lean|lake build',c):
                    r=t['result']
                    if r and not ERR.search(r):
                        out.append((e['i'],list(pending))); pending=[]; break
    return out
if __name__=='__main__':
    import sys
    names={'y1':'ae679a041eb09358b','y2':'a393774fddb742972','r5':'a5d3500defa25438e','r3a':'a8845a57d26c03deb','r3b':'aae7bbcc84b1efd35','r3c':'accccde2e4623c997','r3d':'adbc4a952ae8ad3af','r3e':'adbcf5eedb3c52874','r3f':'ad75c6e49a206b7ae','r4':'a446b0b8d6638c1df','r6':'ae444422b848bd45c'}
    for k,v in names.items():
        s=load(v+'.output'); b=boundaries(s)
        print(k,len(s),'msgs;',len(b),'boundaries:',[(i,s[i]['ctx']//1000,len(n)) for i,n in b])
