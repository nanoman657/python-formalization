# Planning writes versus later Lean errors

**Trace node**: N25
**Claim**: C10

Question: when an agent writes a long plan or proof draft before the first compile, does that remove the later error rounds? Method: in each transcript, find the largest single assistant message before the first compile (`src/execution/compact_plan.py`, `compact_plan2.py`) and count the later messages that carry Lean error output, including scratch-output compiles (`compact_plan.py` first missed the scratch-output compiles and reported 0 error rounds for the round-6 run; `compact_plan2.py` corrects that).

| run_id | params | metric | export_id |
|---|---|---|---|
| y2 | getopt round 2, without tooling | planning write 30k tokens; 7 later messages with Lean errors | `src/execution/compact_plan2.py` |
| r6 | getopt round 6 | planning write 37.7k tokens; 6 later messages with Lean errors | same |
| r3d | powTwin round 3 | planning write 41.8k tokens; 15 later messages with Lean errors | same |
| r3e | powTwin round 3 | planning write 28k tokens; 8 later messages with Lean errors | same |
| short | one shorter proof | planning write 2.4k tokens; compiled clean on the first attempt | same |

Lean error messages after the planning write: y2 7, r6 6, r3d 15, r3e 8; the four largest planning writes all met errors afterwards.

The short proof compiling first try has several explanations that cannot be separated: an easier statement, lessons carried over from an earlier proof in the same run, or planning done earlier. The thinking text is encrypted in the transcripts, so where planning happened is inferred, not read. An earlier answer called the short-proof result "consistent with" front-loaded planning; that was too strong and was withdrawn.
