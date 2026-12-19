# The generator's own gates over the Lib/encodings todo rows

**Trace node**: N51
**Claim**: C26

Method: read-only run with `src/execution/encodings_gate_census.py` against a checkout of tooling/bytecode-wp at 6426b097, using the 3.15 interpreter with `-I`. For each of the 203 todo rows in `Lib/encodings` the script finds the code object by name, then applies the generator's own functions in order: is_phase1_eligible, explore_paths with max_paths 1 and max_steps 50, and validate_paths_for_review. 201 rows matched a code object; 2 did not and are not counted.

| run_id | params | metric | export_id |
|---|---|---|---|
| no-path | eligible opcodes, no path found | 98 | script output |
| forwarder | rejected as single-call forwarders | 49 | script output |
| opcode | unsupported opcode | 26: FORMAT_SIMPLE 7, GET_ITER 5, JUMP_BACKWARD 5, DELETE_ATTR 4, PUSH_EXC_INFO 2, BINARY_SLICE 2, FORMAT_WITH_SPEC 1 | script output |
| failure-path | eligible, then rejected for assuming effectful callees succeed | 24 | script output |
| raise-only | raise-only stubs | 4 | script output |
| pass | passes every generator gate | 0 | script output |

The cause of the 98 rows with no path is unknown. It may be the limit of one path and 50 steps, or a limit of the explorer; I did not raise the limits. Nothing was built.
