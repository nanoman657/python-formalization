# Grounding: transcribed
# Read-only census of the Lib/encodings todo rows against the gates of tooling/bytecode-wp (commit 6426b097).
# Copied from the script that ran, with these comment lines added and the scratch path in WT replaced by a placeholder; nothing else changed.
# WT below is the scratch checkout of that branch used for the run; point it at your own checkout to reproduce.
# Run with the 3.15 interpreter and -I: /opt/py315/bin/python3 -I encodings_gate_census.py   (nothing is built or written.)
import sys, os, collections
WT='/path/to/checkout-of-tooling-bytecode-wp-at-6426b097'
sys.path.insert(0, WT+'/scripts/bytecode_wp'); os.chdir(WT)
from batch_sweep import discover_todo_rows
from extract_code import collect_code_objects, load_op_table, lean_val
from gen_wp import is_phase1_eligible, explore_paths, validate_paths_for_review
op=load_op_table(WT)
mods=discover_todo_rows(WT,'/opt/py315/lib/python3.15','encodings')
tot=0; c=collections.Counter(); ex=collections.defaultdict(list)
for py_rel,py_path,rows in mods:
    src=open(py_path,encoding='utf-8').read(); co_mod=compile(src,py_rel,'exec'); by_q=collect_code_objects(co_mod)
    for r in rows:
        tot+=1; q=r['name']; co=by_q.get(q)
        if co is None: c['no code object for row name']+=1; ex['no code object for row name'].append(py_rel[13:]+':'+q); continue
        ok,why=is_phase1_eligible(co,op)
        if not ok:
            key=('unsupported opcode' if why.startswith('unsupported opcode') else why).split(' (')[0]
            c[key]+=1; ex[key].append(py_rel[13:]+':'+q+(' ['+why.split('unsupported opcode ')[1]+']' if 'unsupported opcode' in why else '')); continue
        heap_idx={}; hp=[]
        for i,k in enumerate(co.co_consts):
            try: lean_val(k)
            except TypeError: heap_idx[i]=f'const{i}'; hp.append(f'const{i}')
        paths=explore_paths(co,op,heap_idx,max_paths=1,max_steps=50)
        if not paths: c['eligible but no path found']+=1; continue
        rej=validate_paths_for_review(paths)
        if rej: c['eligible, then rejected: '+rej]+=1; ex['rej'].append(py_rel[13:]+':'+q)
        else: c['passes all generator gates']+=1; ex['pass'].append(py_rel[13:]+':'+q)
print('todo rows examined:', tot)
for k,v in c.most_common(): print(f'{v:4d}  {k}')
ops=collections.Counter(e.split('[')[1].rstrip(']') for e in ex['unsupported opcode'] if '[' in e)
print('top unsupported opcodes:', ops.most_common(8))
print('passing rows:', ex['pass'][:10])
