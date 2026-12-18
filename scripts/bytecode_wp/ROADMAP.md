# Roadmap: Path to <1% Formalization Cost

**Target:** Reduce the all-in LLM API cost of formalizing CPython 3.15.2 below **1% of the $26.9k baseline** (< $270) without changing the model, by moving work from LLM-authored proofs to deterministic extraction, certified Lean 4 tactics, and scripted stateless orchestration.

---

## 1. Current Baseline on `tooling/bytecode-wp`

Already built, audited, and wired into coverage:

- **Extraction & diffing:** `scripts/bytecode_wp/extract_code.py`, `trace_record.py`, `replay_diff.py`, `gen_encodings_reg.py`.
- **WP engine (`lean/PyLean/Bytecode/WP.lean`):** Straight-line, branching, `try`/`except`, and `RERAISE` cleanup rules with `excInfo` restoration.
- **Certified tactic (`lean/PyLean/Bytecode/WPTactic.lean`):** `bytecode_wp` / `bytecode_wp_step` discharging `evalFrame`/`runLoop` goals in `O(1)` per instruction without unfolding `execOp`.
- **Verified proofs & coverage:**
  - `70` `Lib/encodings/*.py` charmap codecs (`350` functions) via parametric template matching (`EncodingsWP.lean`, `EncodingsReg.lean`).
  - `17` stdlib demo functions across `stat`, `colorsys`, `posixpath`, `fnmatch`, `getopt`, `_pyio.FileIO`, and `genericpath` (`WPDemo.lean`, `TryExceptDemo.lean`, `WPDemoReg.lean`).
  - `Audit.lean`: `4775 properties: 4050 proven, 625 refuted, 100 open, 0 failing`.
  - `check_coverage.py`: `Lib` modelled `1754 -> 2121` (`13,700` `todo` remaining), `total` modelled `5042 -> 5409` (`22,961` `todo` remaining across `33,585` rows).

---

## 2. Why Bytecode WP Alone Is Necessary but Not Sufficient

- `Lib/` accounts for `16,253` of `33,585` rows (`13,700` `todo`). Automating `Lib/` via bytecode WP can drive the Python-side marginal cost close to **$0**.
- The remaining `9,261` `todo` rows in `Modules/` (`3,598`), `Objects/` (`1,999`), `Parser/` (`132`), and `Python/` (`3,532`) are C code, not Python bytecode.
- Crossing **<1% overall** requires both (a) a zero-token / near-zero-token pipeline for `Lib/` and (b) an analogous low-token pipeline for C.

---

## 3. Phased Roadmap

### Phase 1 — Zero-Token `Lib/` Pipeline for Straight-Line, Branching & `try`/`except`
*Run in a fresh focused session (no multi-agent swarm; touches shared files).*

1. **WP-statement generator in `extract_code.py`:**
   - Emit the zero-argument `Prop` specification, `by intro ...; bytecode_wp` proof, and `PyLean.Registry.Entry` boilerplate mechanically from extracted `Code` objects.
   - Eliminates hand-writing 30-line theorem signatures per function.
2. **Remaining common opcodes in `WP.lean` + `WPTactic.lean`:**
   - Containers & unpacking: `BUILD_MAP`, `BUILD_SET`, `BUILD_SLICE`, `UNPACK_SEQUENCE`, `STORE_SUBSCR`, `CONTAINS_OP`, comprehension ops (`LIST_APPEND`, `SET_ADD`, `MAP_ADD`).
   - Context managers: `BEFORE_WITH`, `WITH_EXCEPT_START` (building on the `try`/`except` rules).
   - Closures, imports & mutations: `LOAD_DEREF`/`STORE_DEREF`, `MAKE_FUNCTION`, `IMPORT_NAME`/`IMPORT_FROM`, `STORE_ATTR`, `STORE_GLOBAL`.
   - Automate inter-procedural `CALL_py` in `WPTactic.lean` (extending `runLoop_CALL_py_pos` to defaults/kwargs).
3. **Deterministic batch sweep:**
   - Run a Python driver over all `Lib/` `todo` functions whose opcodes are covered: `extract_code.py` -> `lake build` -> `Audit.lean` -> `check_coverage.py --prefill`.
   - Cost: **0 LLM tokens** for every function that builds cleanly.

### Phase 2 — Loops, Iterators & Generators in `Lib/`
*Infrastructure in a fresh session; scaling via scripted stateless orchestration.*

1. **Loop-invariant WP rules:** Add reusable `GET_ITER` / `FOR_ITER` / `END_FOR` / `JUMP_BACKWARD` induction lemmas to `WP.lean` and hook `bytecode_wp` to stop cleanly at loop headers.
2. **Generators:** Add `YIELD_VALUE` / frame-suspension WP rules.
3. **Stateless LLM fallback:** A Python driver runs `bytecode_wp` first; only when a function stops at a loop header does it invoke an LLM with a minimal, fresh prompt (just the bytecode + stopped goal) to synthesize the loop invariant, then verifies with `lake build`.

### Phase 3 — Semantic Grounding (`modelled` -> `faithful`)
1. **Concrete domain bridges:** Connect abstract `ObjModel` hypotheses (`om.call`, `om.getAttr`, `om.binaryOp`) to concrete Lean models (following `EncodingsWP.lean`'s bridge to `PyLean.UnicodeObj.charmapDecodeString_proven`) so specs pin real behavior rather than only control flow.
2. **Mechanical gates before review:** Integrate `replay_diff.py`, mutation checks, forbidden-token grep, and `Audit.lean` into the batch driver so rework is caught cheaply before human/LLM faithfulness review.

### Phase 4 — C Modules (`Modules/`, `Objects/`, `Parser/`, `Python/`)
1. **Deterministic C-to-Lean lifting:** Transpile or lift CPython C functions (via Clang AST or LLVM IR) into a uniform Lean representation paired with a certified C-WP tactic—mirroring what `extract_code.py` + `bytecode_wp` does for Python bytecode.
2. **Stateless generate–verify–repair loop:** For C functions that still require LLM reasoning (invariants, pointer/refcount ownership, edge cases), run a minimal-context stateless loop with mechanical difftest and axiom gates, keeping per-row token budgets capped.

---

## 4. Orchestration & Cost Discipline

- **Infrastructure milestones (Phases 1–2 core):** Use **one fresh conversation per milestone** rather than a long-running thread or multi-agent swarm (avoids quadratic prefix growth, compaction loss, and merge conflicts on `WP.lean`/`WPTactic.lean`).
- **Batch scaling across modules:** Use **scripted stateless orchestration** (a Python driver invoking `extract_code.py` + `lake build` in parallel, calling an LLM in a tiny fresh context only on failures). This is both faster and cheaper than multi-agent LLM coordination.
