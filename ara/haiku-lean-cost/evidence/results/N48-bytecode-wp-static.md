# Static review of the Phase 1 to 3 bytecode WP rows (tooling/bytecode-wp at 617af9ff)

**Trace node**: N48
**Claim**: C25

Method: read-only. Counted entries, code objects, opcodes and statement text in the pushed branch; classified the 2,002 generated specs by shape with a script. Nothing was built or run. The commit chain read was 24c5512c, 21f13fe6, 999ca7ee, 5a723227 (Phase 1), bd23b1d2 (Phase 2), 617af9ff (Phase 3). The scripts and Lean files named here are on that branch, not on this one.

| run_id | params | metric | export_id |
|---|---|---|---|
| phase1 | sweep over Lib todo rows | moved 1,864 rows from todo to modelled; 2,002 entries over 1,971 code objects, all proven, ids distinct, in AutoBatch1 to 11 Data and Reg files, about 116k generated lines; 139 entries credited no row; no existing entry replaced | git diff |
| statement | every entry | exactly 1 certified path; the statement is boilerplate: the file and function "executes its CPython 3.15.2 bytecode (1 certified WP path(s))" | Lean text |
| opcodes | the 1,971 code objects | none contains POP_JUMP_IF, FOR_ITER, JUMP_BACKWARD, PUSH_EXC_INFO, RERAISE, CHECK_EXC_MATCH or YIELD_VALUE; median body 6 non-CACHE instructions; 58% have 6 or fewer | direct count |
| bridges | DomainBridges.lean | covers only stat (S_IMODE, S_IFMT, S_ISDIR); no batch file imports it | grep |
| phase2 | loop driver | only exports prompts; its model call is optional; no run seen | read |
| forbidden | added Lean lines | none; the 9 grep hits were the gate script's own pattern list | grep |

Shape of the 2,002 specs (mechanical classification, approximate):

| shape | share |
|---|---|
| forwarding calls | 44% |
| raise-only stubs | 14% |
| single-attribute getters | about 14% |
| attribute chains | about 3% |
| constants | about 2% |
| other | 23% |

So about 77% are shapes where the only statement available is the body itself. The eligible set is the loop-free, branch-free functions, so it is a biased sample of the todo rows: the harder functions with loops, branches and handlers were not in the batch at all.
