# Benchmark: do `lean_goal.py` and `lean_server.py` help small-model proof agents?

Findings from three rounds in which fresh agents of the smallest model tier, at
maximum effort, did Lean proof work in this repository with and without the two
tools on this branch (`scripts/lean_goal.py`, `scripts/lean_server.py`, base commit
72f5b132). Every assistant turn in every transcript records the same model; the
effort setting could not be read back from the transcripts.

**Short answer.** In this trial the tools showed no measurable benefit in cost or
time. The numbers below say why, and what a tool would have to do to matter.
Everything is from three runs per arm or fewer, so read it as a pilot.

The numbers can be reproduced with `scripts/bench/transcript_cost.py` (see the end).

A later write-up in the agent-native research artifact format covers rounds 4 to 7c, the compaction,
harness-size, reuse and plan-cap analyses, and a savings stack with the model fixed:
`ara/haiku-lean-cost/` (start at `PAPER.md`).

## What was run

| Round | Task | Arms | Outcome |
|---|---|---|---|
| 1 | Model `Lib/getopt.py` from scratch (8 rows, 178 lines, never touched): model, difftest, wiring, properties, proofs. 90-minute budget. | 1 with, 1 without | Both finished. 5 proven entries with tooling, 7 without. Both audits had 0 failing; both difftests agreed 50,000/50,000 on fresh seeds. About 31 and 37 minutes. |
| 2 | Same module, proofs only, five fixed statements, starting from a built checkpoint. | 1 with, 1 without | Both proved 5 of 5 in about 9.7 and 9.1 minutes. Output tokens 124.1k and 123.8k. |
| 3 | `powTwin_proven` in `lean/PyLean/MathInt/FltPow.lean`, proof section removed, statement fixed, registry entry set to open. | 3 with, 3 without | All six proved it. Detail below. |

Round 1 was weakened by three flaws, fixed in the later rounds: the two arms chose
different statements, the agents wrote logs into a shared scratch directory, and
the with-tooling agent was never told to run the tools (it made 0 goal-state
queries). The quality comparison in round 1 was my own reading, not an independent
review. Round 2 was too easy to separate the arms.

### Round 3 in detail

Every run proved the theorem, `lake build` passed in all six trees, the audit had
0 failing, the `PowTwin` statement was untouched, and no run touched paths outside
its own tree. One run (r2) deliberately did not flip the registry entry; see
"Side finding".

| Run | Arm | Wall clock | Turns | Output tokens | New input tokens | Proof lines added | Goal-state tool runs |
|---|---|---|---|---|---|---|---|
| r3 | with | 18.3 min | 81 | 201k | 334k | 442 | 20 `diag`, 7 `goal`, 1 `lean_goal.py` |
| r4 | with | 17.8 min | 64 | 225k | 364k | 523 | 12 `diag` |
| r6 | with | 24.8 min | 65 | 233k | 318k | 529 | 3 `diag`, 3 `lean_goal.py` |
| r1 | without | 19.5 min | 44 | 265k | 428k | 578 | - |
| r5 | without | 26.1 min | 60 | 296k | 423k | 583 | - |
| r2 | without | 26.5 min | 72 | 332k | 442k | 599 | - |

"New input" is input plus cache-creation tokens. Tool runs are counted per
invocation, not per command: one command can run a tool several times.

## Findings

### 1. The harness's `subagent_tokens` is a context size, not consumption

It equals the last assistant turn's context (input + cache read + cache creation)
plus that turn's output, to the token, on all six round-3 runs:

| Run | Harness figure | Compactions |
|---|---|---|
| r3, r4, r6 (with) | 335,680 / 365,412 / 363,487 | none |
| r1, r5, r2 (without) | 113,380 / 89,103 / 171,643 | one each |

Each without-tooling run auto-compacted once, so its final context was small. The
figure ranks the arms backwards if read as consumption. Use the transcript sums.

### 2. Compaction decided who looked cheap

The three compactions happened at 368,013, 405,955 and 368,082 context tokens and
cut the context to about 70k. The orchestrating session's environment had
`CLAUDE_AUTOCOMPACT_PCT_OVERRIDE=92`, and 368k is 92% of 400k. But r5 stayed above
368k for 18 turns and reached 404k before compacting, so the trigger is not a
fixed line and 400k is not the window. What held r5 off is unexplained. The
with-tooling runs ended at 334k, 364k and 362k and never compacted.

The binary also reads `CLAUDE_CODE_AUTO_COMPACT_WINDOW` and `DISABLE_AUTO_COMPACT`.
Setting a threshold per subagent is not possible from the Agent tool; it was not
tested through a settings file.

### 3. Cost-weighted totals are a wash

In millions of input-token units, with assumed ratios (cache write 1.25x, cache
read 0.1x, output 5x; not checked against the actual price list):

| Arm | Output | Cache writes | Cache reads | Total |
|---|---|---|---|---|
| With tooling | 1.10 | 0.42 | 1.60 | 3.13 |
| Without tooling | 1.49 | 0.54 | 1.14 | 3.17 |

The without-tooling runs wrote about 35% more output and paid about 29% less for
cache reads. By run, r1 cost 2.48 and r2 3.70. Counting every token including
cache reads, the without arm used fewer (cache reads averaged 11.4M against 16.0M).

### 4. At equal compaction thresholds the with-tooling arm is about 9% cheaper

Replaying each run's context series under one threshold (assumes the agent behaves
identically after a compaction; each compaction costs about 0.2M units):

| Threshold | With | Without | Gap |
|---|---|---|---|
| none | 3.16 [0] | 3.45 [0] | +0.29 |
| 368k (about what happened) | 3.16 [0] | 3.20 [1] | +0.04 |
| 300k | 2.80 [1] | 3.02 [1] | +0.22 |
| 200k | 2.80 [2] | 3.09 [2] | +0.29 |
| 150k | 2.89 [3] | 3.33 [3.7] | +0.44 |
| 100k | 3.88 [8.7] | 4.46 [10] | +0.58 |

Bracketed figures are compactions per run. The gap comes almost entirely from
output tokens. Whether the tools caused it is not established: r6 barely used them
yet matched the other two with-tooling runs; all three with-tooling runs reused the
existing lemmas `powSpec_proven` and `floatPowCore_eq`, but only one without-tooling
run did (r2, which had the highest output of all six), so lemma reuse and arm are
partly confounded; the with-tooling proofs were shorter (442 to 529 lines against
578 to 599); and the with-tooling prompt had an extra paragraph about the tools.
Both arms are cheapest at a threshold of 200k to 300k, and at 100k compacting costs
more than not compacting.

### 5. The cost is the agent's reasoning, and it is retained in context

- About 90% of output tokens are not visible text or tool input. Visible text plus
  code is 20k to 28k tokens of 200k to 330k (estimated at 3.5 characters per
  token; the reasoning text is not stored in the transcripts, so what it was spent
  on is inference).
- Context starts at about 64k and grows by 270k to 300k per run: roughly 200k to
  230k of the agent's own output plus about 35k of tool results. So reasoning is
  both the output cost and, through re-reading, most of the cache-read cost.
- Time inside tools was 0.6 to 4.3 minutes of an 18 to 26 minute run. Lean
  compiles took 0.5 to 4 seconds on average. A faster checker cannot speed a run up
  much; wall clock is model time.
- Lean errors seen: `unsolved goals` was the most common in five of six runs (7 to
  23 per run; Lean already prints the remaining goal in that message),
  `Unknown identifier` (14 in r3, 6 in r4; lemma names guessed without Mathlib),
  `simp made no progress`, and `Expected type must not contain free variables`
  (6 in r1).
- Finding the existing reusable lemmas took 9 to 16 tool calls (first mention at
  call 9, 12 and 11 with tooling; 12, 14 and 16 without). r2, r3, r4 and r6 reused
  `powSpec_proven` and `floatPowCore_eq`. r5 imported `PyLean.Binary64.FloatPow`
  but did not use those two. r1 did not import it and did its own case split.

### 6. How the tools were used, and one unconfirmed defect

`lean_server.py diag` was run 35 times across the with-tooling runs, `goal` 7 times
(all in r3), `lean_goal.py` 4 times (1 in r3, 3 in r6). The server calls ran in 0.5
seconds. r4 and r6 each reported `diag` clean on a file that `lake env lean`
rejected (r4: 14 errors). Two attempts to reproduce this, including right after an
edit to a slow-elaborating file, found `diag` and `lake env lean` in agreement. It
is unconfirmed. A fast check that is sometimes wrong costs more than it saves, so a
cross-check mode would be worth having either way.

### 7. Side finding: the English claim behind `PowTwin` is false on a corner

r2 proved `PowTwin` in Lean but left the registry entry open because the claim
"where `**` raises OverflowError so does `math.pow`" fails on 3.15.2 for a negative
base with a non-integer exponent when the complex power overflows. Checked on
3.15.2:

| Expression | `**` | `math.pow` |
|---|---|---|
| `(-1e300) ** 1.5` | `OverflowError: complex exponentiation` | `ValueError: math domain error` |
| `(-1e-300) ** -1.5` | `OverflowError: complex exponentiation` | `ValueError: math domain error` |
| `(-1e300) ** 2.0` | `OverflowError` | `OverflowError` |
| `(-1e300) ** 0.5` | a complex number | `ValueError` |

`floatPowCore` returns `complexPow` for every negative base with a non-integer
exponent, so the model hides the complex power's own overflow. This is a gap
between the model and CPython, not a CPython bug. No model change was made. The
other five runs flipped the entry, so `mathint-pow-twin` now reads as proven in
those trees while the note "Open. The statement is fixed" is stale.

## Lessons for running this kind of benchmark

- Fix the statements before comparing arms, and start both from the same built
  checkpoint so setup work does not dominate.
- Give each tree its own scratch directory; agents otherwise write into shared
  locations.
- State the interpreter path to use; one run checked against the wrong Python
  version.
- Say explicitly how the tools are to be used, or the with-tooling arm may not
  use them (round 1).
- Fix the compaction threshold for both arms, or count compactions as part of the
  result (finding 2).
- Do not read `subagent_tokens` as cost (finding 1).
- Run several runs per arm on a task where reasoning goes into what the tool
  addresses. Round 2 was too easy; round 3 was medium because earlier proofs could
  be reused.

## Ideas for tools (untested)

1. **Tactic battery.** At a goal, try `rfl`, `decide`, `omega`, `simp`, `exact?` and
   similar in one call and return only what closes it. Lean takes about half a
   second per try; reasoning costs thousands of tokens.
2. **Reuse finder.** From a target statement, list the proven theorems about the
   definitions it mentions, with statements but not proofs. This would replace the
   9 to 16 calls spent finding `powSpec_proven` and `floatPowCore_eq`.
3. **Name lookup.** `lean_find <substring>` returning real declarations and their
   types, aimed at `Unknown identifier` errors.
4. **Leaner setup.** A shorter brief for proof-only tasks (the 64k fixed prefix is
   re-read every turn, roughly 13% of cost by my estimate), an explicit compaction threshold of 200k
   to 300k, and a lower effort setting, which is probably the largest lever given
   the 90% figure.
5. **A cross-check mode for `diag`** (see finding 6).

## Caveats

Three runs per arm. Reasoning is estimated from output tokens minus visible text,
not read. Price ratios are assumed. The same-threshold table replays existing runs
and assumes unchanged agent behaviour after compaction. The 400k window and the
92% rule are inferences from the observed numbers. Runs shared one machine and
started in two waves. Round-1 quality judgements were not an independent review.

## Reproducing the numbers

```
python3 scripts/bench/transcript_cost.py --simulate none,368000,300000,200000,150000,100000 \
    with:path/to/run3.jsonl with:path/to/run4.jsonl with:path/to/run6.jsonl \
    without:path/to/run1.jsonl without:path/to/run5.jsonl without:path/to/run2.jsonl
```

The transcripts are the subagent `.jsonl` files Claude Code writes under its
projects directory; they are not in the repository. The script prints only counts
and sizes. Price ratios, the post-compaction context size and the per-compaction
overhead are options (`--help`).
