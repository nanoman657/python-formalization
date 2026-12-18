import PyLean.Bytecode.WP
import PyLean.Bytecode.WPDemoData

/-!
Certified weakest-precondition (WP) behavioral and exception-path proofs over 12 extracted
CPython 3.15.2 standard library bytecode functions (`PyLean.Bytecode.WPDemoData`), including:
- bitwise mode helpers & inter-procedural Python→Python call (`stat.S_ISDIR → stat.S_IFMT`)
- IEEE-754 / arithmetic pipelines & multi-branch clamping (`colorsys.rgb_to_yiq`, `_v`, `yiq_to_rgb`)
- type dispatch (`posixpath._get_sep`), regex matching helper (`fnmatch.fnmatchcase`)
- attribute lookup normal & exception propagation (`getopt.GetoptError.__str__`)
- exception raising via `RAISE_VARARGS 1` (`_pyio.FileIO._checkReadable`, `_checkWritable`).
-/

namespace PyLean.Bytecode.WPDemo

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Bytecode.WPDemoData

/-- Top-level return trampoline placed at program index `0`. -/
def trampolineCode : Code :=
  { name := "<trampoline>"
    qualname := "<trampoline>"
    flags := 0
    argcount := 0
    posonlyargcount := 0
    kwonlyargcount := 0
    nlocalsplus := 0
    ncellvars := 0
    nfreevars := 0
    stacksize := 1
    consts := #[]
    names := #[]
    localsplusnames := #[]
    instrs := #[{ op := .NOP, arg := 0 }, { op := .INTERPRETER_EXIT, arg := 0 }]
    exceptiontable := #[] }

/-! ## `Lib/stat.py`: `S_IMODE`, `S_IFMT`, `S_ISDIR` (inter-procedural), `S_ISDOOR` -/

/-- `Lib/stat.py:S_IMODE(mode)` normal execution: returns `mode & 0o7777` (`4095`). -/
theorem stat_S_IMODE_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 : Rt)
    (mode res : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some stat_S_IMODE_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some mode)
    (hbin : ∀ ctx, om.binaryOp ctx 1 mode (.int 4095)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok res rt1) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt =
        .ok res { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 6) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hbin _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/stat.py:S_IMODE(mode)` exception path when `mode & 4095` raises. -/
theorem stat_S_IMODE_err_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 : Rt)
    (mode ev : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some stat_S_IMODE_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some mode)
    (hbin : ∀ ctx, om.binaryOp ctx 1 mode (.int 4095)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .error (.exc ev) rt1) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 4) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 4 } ev rt1) := by
  intro fuel
  have _ := htr
  rw [evalFrame_enter P om (fuel + 4) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  exact runLoop_BINARY_OP_err P om fuel _ stat_S_IMODE_code 1 mode (.int 4095) ev [] rt1
    hc rfl rfl rfl hown rfl (hbin _)

/-- `Lib/stat.py:S_IFMT(mode)` normal execution: returns `mode & 0o170000` (`61440`). -/
theorem stat_S_IFMT_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 : Rt)
    (mode res : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some stat_S_IFMT_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some mode)
    (hbin : ∀ ctx, om.binaryOp ctx 1 mode (.int 61440)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok res rt1) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt =
        .ok res { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 6) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hbin _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/stat.py:S_ISDIR(mode)` inter-procedural WP proof: invokes Python helper `S_IFMT(mode)`
in-frame via `runLoop_CALL_py_pos`, returns via `runLoop_RETURN_VALUE_caller`, and compares
the result to `S_IFDIR` (`COMPARE_OP 72`). -/
theorem stat_S_ISDIR_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (fa : Addr) (fn : FuncObj) (mode ifmtVal sIfdirVal res : Val)
    (htr : P[0]? = some trampolineCode)
    (hcDir : P[f.code]? = some stat_S_ISDIR_code)
    (hcFmt : P[fn.code]? = some stat_S_IFMT_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 1 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some mode)
    (hgFmt : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "S_IFMT" r = .ok (.ref fa) r)
    (hfn : rt.heap[fa]? = some (.func fn))
    (hbin : ∀ ctx, om.binaryOp ctx 1 mode (.int 61440)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 } = .ok ifmtVal rt1)
    (hgDir : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } →
      loadGlobal e "S_IFDIR" r = .ok sIfdirVal r)
    (hcmp : ∀ ctx, evalCompareOp om ctx 72 ifmtVal sIfdirVal
      { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } = .ok res rt2) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 13) f none rt =
        .ok res { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  have hrec0 : 0 < rt.pyRecursionRemaining := by omega
  have hrec1 : 0 < ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } : Rt).pyRecursionRemaining := by
    simp only []; omega
  have hfn0 : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } : Rt).heap[fa]? = some (.func fn) :=
    hfn
  have hpendInner : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 - 1 } : Rt).pendingExc = .null :=
    hpend
  have hbin' : ∀ ctx, om.binaryOp ctx 1 mode (.int 61440)
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 - 1 } = .ok ifmtVal rt1 := by
    intro ctx
    rw [show rt.pyRecursionRemaining - 1 - 1 = rt.pyRecursionRemaining - 2 by omega]
    exact hbin ctx
  rw [evalFrame_enter P om (fuel + 13) f rt hrec0]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hcDir) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hcDir) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgFmt _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hcDir) (hi := rfl) (hv := hf0)]
  rw [runLoop_CALL_py_pos (hc := hcDir) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [mode]) (self := .null)
    (hfn := hfn0) (hcallee := hcFmt) (hva := by decide) (hvkw := by decide)
    (hkwo := rfl) (harg := rfl) (hrec := hrec1)]
  simp only [withSelf, stat_S_IFMT_code, List.range, Array.replicate]
  rw [runLoop_RESUME (hc := hcFmt) (hi := rfl) (hp := hpendInner)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hcFmt) (hi := rfl) (hv := rfl)]
  rw [runLoop_LOAD_CONST (hc := hcFmt) (hi := rfl) (hk := rfl)]
  rw [runLoop_BINARY_OP_ok (hc := hcFmt) (hi := rfl) (hst := rfl) (hbin := hbin' _)]
  rw [runLoop_RETURN_VALUE_caller (hc := hcFmt) (hi := rfl) (hst := rfl) (hprev := rfl) (hown := rfl)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hcDir) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgDir _ _ rfl rfl rfl)]
  rw [runLoop_COMPARE_OP_ok (hc := hcDir) (hi := rfl) (hst := rfl) (hcmp := hcmp _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hcDir) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/stat.py:S_ISDOOR(mode)` unconditionally returns `False`. -/
theorem stat_S_ISDOOR_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some stat_S_ISDOOR_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 4) f none rt = .ok (.bool false) rt := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 4) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_COMMON_CONSTANT (hc := hc) (hi := rfl) (hv := rfl)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]
  have hsub : rt.pyRecursionRemaining - 1 + 1 = rt.pyRecursionRemaining := by omega
  have hrecEq : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } : Rt) = rt := by
    cases rt; simp at hsub ⊢
  rw [hrecEq]

/-! ## `Lib/colorsys.py`: `rgb_to_yiq`, `_v`, `yiq_to_rgb` -/

/-- Full WP theorem for `Lib/colorsys.py:rgb_to_yiq(r, g, b)` tracking all 15 arithmetic
operations and final heap-allocated 3-tuple `(y, i, q)` (`BUILD_TUPLE 3`). -/
theorem colorsys_rgb_to_yiq_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (r g b y i q t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 t12 : Val)
    (r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 r13 r14 r15 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_rgb_to_yiq_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[r, g, b, .null, .null, .null])
    (h1 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4599075939470750515)) r
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok t1 r1)
    (h2 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4603489467105573601)) g r1 = .ok t2 r2)
    (h3 : ∀ ctx, om.binaryOp ctx 0 t1 t2 r2 = .ok t3 r3)
    (h4 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4592590756007337001)) b r3 = .ok t4 r4)
    (h5 : ∀ ctx, om.binaryOp ctx 0 t3 t4 r4 = .ok y r5)
    (h6 : ∀ ctx, om.binaryOp ctx 10 r y r5 = .ok t5 r6)
    (h7 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4604840546993784750)) t5 r6 = .ok t6 r7)
    (h8 : ∀ ctx, om.binaryOp ctx 10 b y r7 = .ok t7 r8)
    (h9 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4598535507515466056)) t7 r8 = .ok t8 r9)
    (h10 : ∀ ctx, om.binaryOp ctx 10 t6 t8 r9 = .ok i r10)
    (h11 : ∀ ctx, om.binaryOp ctx 10 r y r10 = .ok t9 r11)
    (h12 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602318531202457272)) t9 r11 = .ok t10 r12)
    (h13 : ∀ ctx, om.binaryOp ctx 10 b y r12 = .ok t11 r13)
    (h14 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4601057523306793533)) t11 r13 = .ok t12 r14)
    (h15 : ∀ ctx, om.binaryOp ctx 0 t10 t12 r14 = .ok q r15) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 38) f none rt =
        .ok (.ref r15.heap.size)
          { r15 with
            heap := r15.heap.push (.tuple #[y, i, q])
            pyRecursionRemaining := r15.pyRecursionRemaining + 1 } := by
  intro fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (fuel + 38) _ rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h1 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h2 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h3 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h4 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h5 _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h6 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h7 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h8 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h9 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h10 _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h11 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h12 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h13 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h14 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h15 _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (a := y) (b := i) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := q) (hv := rfl)]; dsimp only
  rw [runLoop_BUILD_TUPLE_ne (hc := hc) (hi := rfl) (hst := rfl) (vs := [y, i, q])
    (hlen := rfl) (hne := by simp)]; dsimp only
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/colorsys.py:_v(m1, m2, hue)` branch 1: `hue % 1.0 < ONE_SIXTH`. -/
theorem colorsys_v_branch1_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (m1 m2 hue hueMod oneSixth t1 t2 t3 res : Val)
    (r1 r2 r3 r4 r5 r6 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_v_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[m1, m2, hue])
    (hmod : ∀ ctx, om.binaryOp ctx 6 hue (.float (UInt64.ofNat 4607182418800017408))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok hueMod r1)
    (hg1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r1 → loadGlobal e "ONE_SIXTH" r = .ok oneSixth r)
    (hcmp1 : ∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool true) r2)
    (h1 : ∀ ctx, om.binaryOp ctx 10 m2 m1 r2 = .ok t1 r3)
    (h2 : ∀ ctx, om.binaryOp ctx 5 t1 hueMod r3 = .ok t2 r4)
    (h3 : ∀ ctx, om.binaryOp ctx 5 t2 (.float (UInt64.ofNat 4618441417868443648)) r4 = .ok t3 r5)
    (h4 : ∀ ctx, om.binaryOp ctx 0 m1 t3 r5 = .ok res r6) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 19) f none rt =
        .ok res { r6 with pyRecursionRemaining := r6.pyRecursionRemaining + 1 } := by
  intro fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (fuel + 19) _ rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hmod _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg1 _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp1 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h1 _)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h2 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h3 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h4 _)]; dsimp only
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/colorsys.py:_v(m1, m2, hue)` branch 2: `¬(hue % 1.0 < ONE_SIXTH)` and `hue % 1.0 < 0.5`. -/
theorem colorsys_v_branch2_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (m1 m2 hue hueMod oneSixth : Val) (r1 r2 r3 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_v_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[m1, m2, hue])
    (hmod : ∀ ctx, om.binaryOp ctx 6 hue (.float (UInt64.ofNat 4607182418800017408))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok hueMod r1)
    (hg1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r1 → loadGlobal e "ONE_SIXTH" r = .ok oneSixth r)
    (hcmp1 : ∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool false) r2)
    (hcmp2 : ∀ ctx, evalCompareOp om ctx 18 hueMod (.float (UInt64.ofNat 4602678819172646912)) r2 =
      .ok (.bool true) r3) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok m2 { r3 with pyRecursionRemaining := r3.pyRecursionRemaining + 1 } := by
  intro fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (fuel + 16) _ rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hmod _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg1 _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp1 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp2 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := m2) (hv := rfl)]; dsimp only
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/colorsys.py:_v(m1, m2, hue)` branch 3: `hue % 1.0 ∈ [0.5, TWO_THIRD)`. -/
theorem colorsys_v_branch3_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (m1 m2 hue hueMod oneSixth twoThird1 twoThird2 t1 t2 t3 t4 res : Val)
    (r1 r2 r3 r4 r5 r6 r7 r8 r9 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_v_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[m1, m2, hue])
    (hmod : ∀ ctx, om.binaryOp ctx 6 hue (.float (UInt64.ofNat 4607182418800017408))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok hueMod r1)
    (hg1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r1 → loadGlobal e "ONE_SIXTH" r = .ok oneSixth r)
    (hcmp1 : ∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool false) r2)
    (hcmp2 : ∀ ctx, evalCompareOp om ctx 18 hueMod (.float (UInt64.ofNat 4602678819172646912)) r2 =
      .ok (.bool false) r3)
    (hg2a : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r3 → loadGlobal e "TWO_THIRD" r = .ok twoThird1 r)
    (hcmp3 : ∀ ctx, evalCompareOp om ctx 18 hueMod twoThird1 r3 = .ok (.bool true) r4)
    (h1 : ∀ ctx, om.binaryOp ctx 10 m2 m1 r4 = .ok t1 r5)
    (hg2b : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r5 → loadGlobal e "TWO_THIRD" r = .ok twoThird2 r)
    (h2 : ∀ ctx, om.binaryOp ctx 10 twoThird2 hueMod r5 = .ok t2 r6)
    (h3 : ∀ ctx, om.binaryOp ctx 5 t1 t2 r6 = .ok t3 r7)
    (h4 : ∀ ctx, om.binaryOp ctx 5 t3 (.float (UInt64.ofNat 4618441417868443648)) r7 = .ok t4 r8)
    (h5 : ∀ ctx, om.binaryOp ctx 0 m1 t4 r8 = .ok res r9) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 29) f none rt =
        .ok res { r9 with pyRecursionRemaining := r9.pyRecursionRemaining + 1 } := by
  intro fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (fuel + 29) _ rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hmod _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg1 _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp1 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp2 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg2a _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp3 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h1 _)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg2b _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h2 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h3 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h4 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := h5 _)]; dsimp only
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/colorsys.py:_v(m1, m2, hue)` branch 4: fallthrough (`return m1`). -/
theorem colorsys_v_branch4_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (m1 m2 hue hueMod oneSixth twoThird : Val) (r1 r2 r3 r4 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_v_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[m1, m2, hue])
    (hmod : ∀ ctx, om.binaryOp ctx 6 hue (.float (UInt64.ofNat 4607182418800017408))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok hueMod r1)
    (hg1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r1 → loadGlobal e "ONE_SIXTH" r = .ok oneSixth r)
    (hcmp1 : ∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool false) r2)
    (hcmp2 : ∀ ctx, evalCompareOp om ctx 18 hueMod (.float (UInt64.ofNat 4602678819172646912)) r2 =
      .ok (.bool false) r3)
    (hg2 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r3 → loadGlobal e "TWO_THIRD" r = .ok twoThird r)
    (hcmp3 : ∀ ctx, evalCompareOp om ctx 18 hueMod twoThird r3 = .ok (.bool false) r4) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 20) f none rt =
        .ok m1 { r4 with pyRecursionRemaining := r4.pyRecursionRemaining + 1 } := by
  intro fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (fuel + 20) _ rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hmod _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg1 _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp1 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp2 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hg2 _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hcmp := hcmp3 _)]; dsimp only
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := m1) (hv := rfl)]; dsimp only
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- Unified 4-branch case witness for `colorsys._v(m1, m2, hue)`. -/
inductive ColorsysVCase (om : ObjModel) (f : Frame) (m1 m2 hueMod oneSixth twoThird : Val)
    (r1 : Rt) : Val → Rt → Nat → Prop
  | branch1 (t1 t2 t3 res : Val) (r2 r3 r4 r5 r6 : Rt) :
      (∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool true) r2) →
      (∀ ctx, om.binaryOp ctx 10 m2 m1 r2 = .ok t1 r3) →
      (∀ ctx, om.binaryOp ctx 5 t1 hueMod r3 = .ok t2 r4) →
      (∀ ctx, om.binaryOp ctx 5 t2 (.float (UInt64.ofNat 4618441417868443648)) r4 = .ok t3 r5) →
      (∀ ctx, om.binaryOp ctx 0 m1 t3 r5 = .ok res r6) →
      ColorsysVCase om f m1 m2 hueMod oneSixth twoThird r1 res r6 19
  | branch2 (r2 r3 : Rt) :
      (∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool false) r2) →
      (∀ ctx, evalCompareOp om ctx 18 hueMod (.float (UInt64.ofNat 4602678819172646912)) r2 =
        .ok (.bool true) r3) →
      ColorsysVCase om f m1 m2 hueMod oneSixth twoThird r1 m2 r3 16
  | branch3 (twoThird2 t1 t2 t3 t4 res : Val) (r2 r3 r4 r5 r6 r7 r8 r9 : Rt) :
      (∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool false) r2) →
      (∀ ctx, evalCompareOp om ctx 18 hueMod (.float (UInt64.ofNat 4602678819172646912)) r2 =
        .ok (.bool false) r3) →
      (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
        r.rt = r3 → loadGlobal e "TWO_THIRD" r = .ok twoThird r) →
      (∀ ctx, evalCompareOp om ctx 18 hueMod twoThird r3 = .ok (.bool true) r4) →
      (∀ ctx, om.binaryOp ctx 10 m2 m1 r4 = .ok t1 r5) →
      (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
        r.rt = r5 → loadGlobal e "TWO_THIRD" r = .ok twoThird2 r) →
      (∀ ctx, om.binaryOp ctx 10 twoThird2 hueMod r5 = .ok t2 r6) →
      (∀ ctx, om.binaryOp ctx 5 t1 t2 r6 = .ok t3 r7) →
      (∀ ctx, om.binaryOp ctx 5 t3 (.float (UInt64.ofNat 4618441417868443648)) r7 = .ok t4 r8) →
      (∀ ctx, om.binaryOp ctx 0 m1 t4 r8 = .ok res r9) →
      ColorsysVCase om f m1 m2 hueMod oneSixth twoThird r1 res r9 29
  | branch4 (r2 r3 r4 : Rt) :
      (∀ ctx, evalCompareOp om ctx 18 hueMod oneSixth r1 = .ok (.bool false) r2) →
      (∀ ctx, evalCompareOp om ctx 18 hueMod (.float (UInt64.ofNat 4602678819172646912)) r2 =
        .ok (.bool false) r3) →
      (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
        r.rt = r3 → loadGlobal e "TWO_THIRD" r = .ok twoThird r) →
      (∀ ctx, evalCompareOp om ctx 18 hueMod twoThird r3 = .ok (.bool false) r4) →
      ColorsysVCase om f m1 m2 hueMod oneSixth twoThird r1 m1 r4 20

/-- Unified 4-branch WP theorem for `Lib/colorsys.py:_v(m1, m2, hue)`. -/
theorem colorsys_v_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (m1 m2 hue hueMod oneSixth twoThird res : Val) (r1 rOut : Rt) (k : Nat)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_v_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[m1, m2, hue])
    (hmod : ∀ ctx, om.binaryOp ctx 6 hue (.float (UInt64.ofNat 4607182418800017408))
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok hueMod r1)
    (hg1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = r1 → loadGlobal e "ONE_SIXTH" r = .ok oneSixth r)
    (hcase : ColorsysVCase om f m1 m2 hueMod oneSixth twoThird r1 res rOut k) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + k) f none rt =
        .ok res { rOut with pyRecursionRemaining := rOut.pyRecursionRemaining + 1 } := by
  match hcase with
  | .branch1 t1 t2 t3 _ r2 r3 r4 r5 _ hcmp1 h1 h2 h3 h4 =>
    exact colorsys_v_branch1_wp P om f rt m1 m2 hue hueMod oneSixth t1 t2 t3 res
      r1 r2 r3 r4 r5 rOut htr hc hptr hstk hown hrec hpend hfast hmod hg1 hcmp1 h1 h2 h3 h4
  | .branch2 r2 _ hcmp1 hcmp2 =>
    exact colorsys_v_branch2_wp P om f rt m1 m2 hue hueMod oneSixth
      r1 r2 rOut htr hc hptr hstk hown hrec hpend hfast hmod hg1 hcmp1 hcmp2
  | .branch3 twoThird2 t1 t2 t3 t4 _ r2 r3 r4 r5 r6 r7 r8 _
      hcmp1 hcmp2 hg2a hcmp3 h1 hg2b h2 h3 h4 h5 =>
    exact colorsys_v_branch3_wp P om f rt m1 m2 hue hueMod oneSixth twoThird twoThird2
      t1 t2 t3 t4 res r1 r2 r3 r4 r5 r6 r7 r8 rOut
      htr hc hptr hstk hown hrec hpend hfast hmod hg1 hcmp1 hcmp2 hg2a hcmp3 h1 hg2b h2 h3 h4 h5
  | .branch4 r2 r3 _ hcmp1 hcmp2 hg2 hcmp3 =>
    exact colorsys_v_branch4_wp P om f rt m1 m2 hue hueMod oneSixth twoThird
      r1 r2 r3 rOut htr hc hptr hstk hown hrec hpend hfast hmod hg1 hcmp1 hcmp2 hg2 hcmp3

/-- Reusable 2-branch WP lemma for each `[9]-unit` clamping diamond:
covers both `b = true` (6 steps, stores `boundVal`) and `b = false` (4 steps, preserves local). -/
private theorem yiq_clamp_block_wp (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (base locIdx cstIdx cmpArg : Nat) (curVal boundVal : Val) (b : Bool) (rt' : Rt)
    (fast' : Array Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hnext : s.regs.next = base)
    (hstk : s.stack = [])
    (hfv : s.regs.frame.fast[locIdx]? = some curVal)
    (h0 : c.instrs[base]? = some { op := .LOAD_FAST_BORROW, arg := locIdx })
    (h1 : c.instrs[base + 1]? = some { op := .LOAD_CONST, arg := cstIdx })
    (hcst : c.consts[cstIdx]? = some boundVal)
    (h2 : c.instrs[base + 2]? = some { op := .COMPARE_OP, arg := cmpArg })
    (h4 : c.instrs[base + 4]? = some { op := .POP_JUMP_IF_FALSE, arg := 3 })
    (h6 : c.instrs[base + 6]? = some { op := .NOT_TAKEN, arg := 0 })
    (h7 : c.instrs[base + 7]? = some { op := .LOAD_CONST, arg := cstIdx })
    (h8 : c.instrs[base + 8]? = some { op := .STORE_FAST, arg := locIdx })
    (hfast' : (if b then s.regs.frame.fast.setIfInBounds locIdx boundVal
                    else s.regs.frame.fast) = fast')
    (hcmp : ∀ ctx, evalCompareOp om ctx cmpArg curVal boundVal s.regs.rt = .ok (.bool b) rt') :
    runLoop P om (n + if b then 6 else 4) s =
      runLoop P om n
        { regs := { rt := rt'
                    frame := { s.regs.frame with
                               fast := fast'
                               instrPtr := if b then base + 8 else base + 4 }
                    prev := s.regs.prev
                    next := base + 9 }
          stack := [] } := by
  rcases s with ⟨⟨rt0, fr0, prev0, nx0⟩, stk0⟩
  simp only at hc hnext hstk hfv hfast' hcmp ⊢
  subst nx0; subst stk0
  have h2' : c.instrs[base + 1 + 1]? = some { op := .COMPARE_OP, arg := cmpArg } := h2
  have h4' : c.instrs[base + 1 + 1 + 2]? = some { op := .POP_JUMP_IF_FALSE, arg := 3 } := h4
  cases b with
  | false =>
    simp only [Bool.false_eq_true, ↓reduceIte] at hfast' ⊢
    rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := h0) (hv := hfv)]; dsimp only
    rw [runLoop_LOAD_CONST (hc := hc) (hi := h1) (hk := hcst)]; dsimp only
    rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := h2') (hst := rfl) (hcmp := hcmp _)]; dsimp only
    rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := h4') (hst := rfl)]; dsimp only
    have hcond : condJumpNext c (base + 1 + 1 + 2) 3 (!false) = base + 9 := by
      simp [condJumpNext]
    rw [hcond, ← hfast']
  | true =>
    simp only [↓reduceIte] at hfast' ⊢
    have hcond : condJumpNext c (base + 1 + 1 + 2) 3 (!true) = base + 7 := by
      simp only [condJumpNext, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      rw [show base + 1 + 1 + 2 + 2 = base + 6 by omega, h6]
      simp
    rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := h0) (hv := hfv)]; dsimp only
    rw [runLoop_LOAD_CONST (hc := hc) (hi := h1) (hk := hcst)]; dsimp only
    rw [runLoop_COMPARE_OP_ok (hc := hc) (hi := h2') (hst := rfl) (hcmp := hcmp _)]; dsimp only
    rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := h4') (hst := rfl)]; dsimp only
    rw [hcond]
    rw [runLoop_LOAD_CONST (hc := hc) (hi := h7) (hk := hcst)]; dsimp only
    rw [← hfast']
    rw [runLoop_STORE_FAST (hc := hc) (hi := h8) (hst := rfl)]

set_option maxRecDepth 2000 in
/-- Full 64-branch WP theorem for `Lib/colorsys.py:yiq_to_rgb(y, i, q)` composing the 12 linear
arithmetic ops with all 6 boolean clamping diamonds `[r<0, g<0, b<0, r>1, g>1, b>1]` (`2^6 = 64` paths). -/
theorem colorsys_yiq_to_rgb_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (y i q t1 t2 t3 r0 t4 t5 t6 g0 t7 t8 t9 b0 : Val)
    (r1 r2 r3 r4 r5 r6 r7 r8 r9 r10 r11 r12 : Rt)
    (lowR lowG lowB hiR hiG hiB : Bool)
    (rc1 rc2 rc3 rc4 rc5 rc6 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some colorsys_yiq_to_rgb_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[y, i, q, .null, .null, .null])
    (ha1 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4606703976345377586)) i
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok t1 r1)
    (ha2 : ∀ ctx, om.binaryOp ctx 0 y t1 r1 = .ok t2 r2)
    (ha3 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4603791717925830846)) q r2 = .ok t3 r3)
    (ha4 : ∀ ctx, om.binaryOp ctx 0 t2 t3 r3 = .ok r0 r4)
    (ha5 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4598621754083818298)) i r4 = .ok t4 r5)
    (ha6 : ∀ ctx, om.binaryOp ctx 10 y t4 r5 = .ok t5 r6)
    (ha7 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4603901015759978483)) q r6 = .ok t6 r7)
    (ha8 : ∀ ctx, om.binaryOp ctx 10 t5 t6 r7 = .ok g0 r8)
    (ha9 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4607671262177584182)) i r8 = .ok t7 r9)
    (ha10 : ∀ ctx, om.binaryOp ctx 10 y t7 r9 = .ok t8 r10)
    (ha11 : ∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4610375502138591871)) q r10 = .ok t9 r11)
    (ha12 : ∀ ctx, om.binaryOp ctx 0 t8 t9 r11 = .ok b0 r12)
    (hcR0 : ∀ ctx, evalCompareOp om ctx 18 r0 (.float (UInt64.ofNat 0)) r12 = .ok (.bool lowR) rc1)
    (hcG0 : ∀ ctx, evalCompareOp om ctx 18 g0 (.float (UInt64.ofNat 0)) rc1 = .ok (.bool lowG) rc2)
    (hcB0 : ∀ ctx, evalCompareOp om ctx 18 b0 (.float (UInt64.ofNat 0)) rc2 = .ok (.bool lowB) rc3)
    (hcR1 : ∀ ctx, evalCompareOp om ctx 148 (if lowR then .float (UInt64.ofNat 0) else r0)
      (.float (UInt64.ofNat 4607182418800017408)) rc3 = .ok (.bool hiR) rc4)
    (hcG1 : ∀ ctx, evalCompareOp om ctx 148 (if lowG then .float (UInt64.ofNat 0) else g0)
      (.float (UInt64.ofNat 4607182418800017408)) rc4 = .ok (.bool hiG) rc5)
    (hcB1 : ∀ ctx, evalCompareOp om ctx 148 (if lowB then .float (UInt64.ofNat 0) else b0)
      (.float (UInt64.ofNat 4607182418800017408)) rc5 = .ok (.bool hiB) rc6) :
    let rFinal := if hiR then .float (UInt64.ofNat 4607182418800017408)
                  else if lowR then .float (UInt64.ofNat 0) else r0
    let gFinal := if hiG then .float (UInt64.ofNat 4607182418800017408)
                  else if lowG then .float (UInt64.ofNat 0) else g0
    let bFinal := if hiB then .float (UInt64.ofNat 4607182418800017408)
                  else if lowB then .float (UInt64.ofNat 0) else b0
    let totalFuel (fuel : Nat) :=
      fuel + 36 +
        (if lowR then 6 else 4) + (if lowG then 6 else 4) + (if lowB then 6 else 4) +
        (if hiR then 6 else 4) + (if hiG then 6 else 4) + (if hiB then 6 else 4)
    ∀ fuel : Nat,
      evalFrame P om (totalFuel fuel) f none rt =
        .ok (.ref rc6.heap.size)
          { rc6 with
            heap := rc6.heap.push (.tuple #[rFinal, gFinal, bFinal])
            pyRecursionRemaining := rc6.pyRecursionRemaining + 1 } := by
  intro rFinal gFinal bFinal totalFuel fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (totalFuel fuel) _ rt hrec]
  simp only [enterState, hptr, hstk]
  have htf : totalFuel fuel =
      (fuel + 5 + (if hiB then 6 else 4) + (if hiG then 6 else 4) + (if hiR then 6 else 4) +
        (if lowB then 6 else 4) + (if lowG then 6 else 4) + (if lowR then 6 else 4)) + 31 := by
    dsimp [totalFuel]; omega
  rw [htf]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := y) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .float (UInt64.ofNat 4606703976345377586)) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := i) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha1 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha2 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .float (UInt64.ofNat 4603791717925830846)) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := q) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha3 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha4 _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := y) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .float (UInt64.ofNat 4598621754083818298)) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := i) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha5 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha6 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .float (UInt64.ofNat 4603901015759978483)) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := q) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha7 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha8 _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := y) (hv := rfl)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .float (UInt64.ofNat 4607671262177584182)) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := i) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha9 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha10 _)]; dsimp only
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .float (UInt64.ofNat 4610375502138591871)) (hk := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := q) (hv := rfl)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha11 _)]; dsimp only
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := ha12 _)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  -- 6 clamp diamonds: 92 -> 101 -> 110 -> 119 -> 128 -> 137 -> 146
  let r1v := if lowR then .float (UInt64.ofNat 0) else r0
  let g1v := if lowG then .float (UInt64.ofNat 0) else g0
  let b1v := if lowB then .float (UInt64.ofNat 0) else b0
  rw [yiq_clamp_block_wp P om _ _ colorsys_yiq_to_rgb_code 92 3 6 18 r0 (.float (UInt64.ofNat 0)) lowR rc1
    #[y, i, q, r1v, g0, b0] hc rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl (by cases lowR <;> rfl) hcR0]; dsimp only
  rw [yiq_clamp_block_wp P om _ _ colorsys_yiq_to_rgb_code 101 4 6 18 g0 (.float (UInt64.ofNat 0)) lowG rc2
    #[y, i, q, r1v, g1v, b0] hc rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl (by cases lowG <;> rfl) hcG0]; dsimp only
  rw [yiq_clamp_block_wp P om _ _ colorsys_yiq_to_rgb_code 110 5 6 18 b0 (.float (UInt64.ofNat 0)) lowB rc3
    #[y, i, q, r1v, g1v, b1v] hc rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl (by cases lowB <;> rfl) hcB0]; dsimp only
  rw [yiq_clamp_block_wp P om _ _ colorsys_yiq_to_rgb_code 119 3 7 148 r1v
    (.float (UInt64.ofNat 4607182418800017408)) hiR rc4
    #[y, i, q, rFinal, g1v, b1v] hc rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl (by cases hiR <;> rfl) hcR1]; dsimp only
  rw [yiq_clamp_block_wp P om _ _ colorsys_yiq_to_rgb_code 128 4 7 148 g1v
    (.float (UInt64.ofNat 4607182418800017408)) hiG rc5
    #[y, i, q, rFinal, gFinal, b1v] hc rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl (by cases hiG <;> rfl) hcG1]; dsimp only
  rw [yiq_clamp_block_wp P om _ _ colorsys_yiq_to_rgb_code 137 5 7 148 b1v
    (.float (UInt64.ofNat 4607182418800017408)) hiB rc6
    #[y, i, q, rFinal, gFinal, bFinal] hc rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl (by cases hiB <;> rfl) hcB1]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl)
    (a := rFinal) (b := gFinal) (ha := rfl) (hb := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (v := bFinal) (hv := rfl)]; dsimp only
  rw [runLoop_BUILD_TUPLE_ne (hc := hc) (hi := rfl) (hst := rfl) (vs := [rFinal, gFinal, bFinal])
    (hlen := rfl) (hne := by simp)]; dsimp only
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-! ## `Lib/posixpath.py:_get_sep` -/

/-- `Lib/posixpath.py:_get_sep(path)` when `isinstance(path, bytes)` is truthy (`b'/'`). -/
theorem posixpath_get_sep_bytes_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (path isinstanceFn bytesCls isBytesVal : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some posixpath_get_sep_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgIs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "isinstance" r = .ok isinstanceFn r)
    (hgBytes : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "bytes" r = .ok bytesCls r)
    (hnoMeth : methodParts isinstanceFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hnotFn : isFunction isinstanceFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hcall : ∀ ctx, om.call ctx isinstanceFn [path, bytesCls] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok isBytesVal rt1)
    (hpend1 : rt1.pendingExc = .null)
    (htb : ∀ ctx, om.isTrue ctx isBytesVal rt1 = .ok true rt2) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 10) f none rt =
        .ok (.bytes [47]) { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 10) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgIs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgBytes _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [bytesCls, path]) (self := .null) (callable := isinstanceFn)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend1)]
  rw [runLoop_TO_BOOL_ok (hc := hc) (hi := rfl) (hst := rfl) (htb := htb _)]
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .bytes [47]) (hk := rfl)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/posixpath.py:_get_sep(path)` when `isinstance(path, bytes)` is falsy (`'/'`). -/
theorem posixpath_get_sep_str_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (path isinstanceFn bytesCls isBytesVal : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some posixpath_get_sep_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgIs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "isinstance" r = .ok isinstanceFn r)
    (hgBytes : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "bytes" r = .ok bytesCls r)
    (hnoMeth : methodParts isinstanceFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hnotFn : isFunction isinstanceFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hcall : ∀ ctx, om.call ctx isinstanceFn [path, bytesCls] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok isBytesVal rt1)
    (hpend1 : rt1.pendingExc = .null)
    (htb : ∀ ctx, om.isTrue ctx isBytesVal rt1 = .ok false rt2) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 10) f none rt =
        .ok (.str "/") { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 10) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgIs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgBytes _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [bytesCls, path]) (self := .null) (callable := isinstanceFn)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend1)]
  rw [runLoop_TO_BOOL_ok (hc := hc) (hi := rfl) (hst := rfl) (htb := htb _)]
  rw [runLoop_POP_JUMP_IF_FALSE (hc := hc) (hi := rfl) (hst := rfl)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (k := .str "/") (hk := rfl)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- Unified 2-branch WP theorem for `Lib/posixpath.py:_get_sep(path)`. -/
theorem posixpath_get_sep_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (path isinstanceFn bytesCls isBytesVal : Val) (isBytes : Bool)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some posixpath_get_sep_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgIs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "isinstance" r = .ok isinstanceFn r)
    (hgBytes : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "bytes" r = .ok bytesCls r)
    (hnoMeth : methodParts isinstanceFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hnotFn : isFunction isinstanceFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hcall : ∀ ctx, om.call ctx isinstanceFn [path, bytesCls] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok isBytesVal rt1)
    (hpend1 : rt1.pendingExc = .null)
    (htb : ∀ ctx, om.isTrue ctx isBytesVal rt1 = .ok isBytes rt2) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 10) f none rt =
        .ok (if isBytes then .bytes [47] else .str "/")
          { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  cases isBytes with
  | true =>
    exact posixpath_get_sep_bytes_wp P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal
      htr hc hptr hstk hown hrec hpend hf0 hgIs hgBytes hnoMeth hnotFn hcall hpend1 htb
  | false =>
    exact posixpath_get_sep_str_wp P om f rt rt1 rt2 path isinstanceFn bytesCls isBytesVal
      htr hc hptr hstk hown hrec hpend hf0 hgIs hgBytes hnoMeth hnotFn hcall hpend1 htb

/-! ## `Lib/fnmatch.py:fnmatchcase` -/

/-- `Lib/fnmatch.py:fnmatchcase(name, pat)` normal WP theorem: compiles `pat`, invokes `match(name)`,
and returns `match(name) is not None`. -/
theorem fnmatch_fnmatchcase_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (name pat compilePatFn matchFn matchRes : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some fnmatch_fnmatchcase_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[name, pat, .null])
    (hgComp : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "_compile_pattern" r = .ok compilePatFn r)
    (hnoMethComp : methodParts compilePatFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok none { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hnotFnComp : isFunction compilePatFn
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok false { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hcallComp : ∀ ctx, om.call ctx compilePatFn [pat] []
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok matchFn rt1)
    (hpend1 : rt1.pendingExc = .null)
    (hnoMethMatch : methodParts matchFn rt1 = .ok none rt1)
    (hnotFnMatch : isFunction matchFn rt1 = .ok false rt1)
    (hcallMatch : ∀ ctx, om.call ctx matchFn [name] [] rt1 = .ok matchRes rt2)
    (hpend2 : rt2.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 13) f none rt =
        .ok (.bool (!pyIs rt2 matchRes .none))
          { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  cases f; simp only at hptr hstk hown hfast; subst hfast
  rw [evalFrame_enter P om (fuel + 13) _ rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]; dsimp only
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgComp _ _ rfl rfl rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [pat]) (self := .null) (callable := compilePatFn)
    (hnoMeth := Or.inr hnoMethComp) (hnotFn := hnotFnComp)
    (hcall := hcallComp _) (hpend := hpend1)]; dsimp only
  rw [runLoop_STORE_FAST (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_PUSH_NULL (hc := hc) (hi := rfl)]; dsimp only
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [name]) (self := .null) (callable := matchFn)
    (hnoMeth := Or.inr hnoMethMatch) (hnotFn := hnotFnMatch)
    (hcall := hcallMatch _) (hpend := hpend2)]; dsimp only
  rw [runLoop_LOAD_COMMON_CONSTANT (hc := hc) (hi := rfl) (hv := rfl)]; dsimp only
  rw [runLoop_IS_OP (hc := hc) (hi := rfl) (hst := rfl)]; dsimp only
  rw [show ((if pyIs rt2 matchRes .none = true then 1 else 0) ^^^ 1 != 0) =
      !pyIs rt2 matchRes .none by cases pyIs rt2 matchRes .none <;> rfl]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-! ## `Lib/getopt.py:GetoptError.__str__` -/

/-- `Lib/getopt.py:GetoptError.__str__(self)` normal execution: returns `self.msg`. -/
theorem getopt_error_str_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 : Rt)
    (self msg : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some getopt_error_str_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self)
    (hattr : ∀ ctx, om.getAttr ctx self "msg"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok msg rt1) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 5) f none rt =
        .ok msg { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 5) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/getopt.py:GetoptError.__str__(self)` error path: propagates `AttributeError` when `self.msg` raises. -/
theorem getopt_error_str_err_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 : Rt)
    (self ev : Val)
    (hc : P[f.code]? = some getopt_error_str_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self)
    (hattr : ∀ ctx, om.getAttr ctx self "msg"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .error (.exc ev) rt1) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 3) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 3 } ev rt1) := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 3) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  exact runLoop_LOAD_ATTR_plain_err P om fuel _ getopt_error_str_code 0 "msg" self ev [] rt1
    hc rfl rfl rfl rfl hown rfl rfl (hattr _)

/-! ## `Lib/_pyio.py`: `FileIO._checkReadable` and `FileIO._checkWritable` (normal + raise paths) -/

/-- `Lib/_pyio.py:FileIO._checkReadable(self)` normal path when `self._readable` is truthy (`None`). -/
theorem pyio_checkReadable_ok_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (self readableVal : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some pyio_checkReadable_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self)
    (hattr : ∀ ctx, om.getAttr ctx self "_readable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok readableVal rt1)
    (htb : ∀ ctx, om.isTrue ctx readableVal rt1 = .ok true rt2) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 8) f none rt =
        .ok .none { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 8) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_TO_BOOL_ok (hc := hc) (hi := rfl) (hst := rfl) (htb := htb _)]
  rw [runLoop_POP_JUMP_IF_TRUE (hc := hc) (hi := rfl) (hst := rfl)]
  rw [runLoop_LOAD_COMMON_CONSTANT (hc := hc) (hi := rfl) (hv := rfl)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/_pyio.py:FileIO._checkReadable(self)` error path when `self._readable` is falsy:
constructs `UnsupportedOperation("File not open for reading")` and raises via `RAISE_VARARGS 1`. -/
theorem pyio_checkReadable_err_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (self readableVal unsupOp excObj ev : Val)
    (hc : P[f.code]? = some pyio_checkReadable_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self)
    (hattr : ∀ ctx, om.getAttr ctx self "_readable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok readableVal rt1)
    (htb : ∀ ctx, om.isTrue ctx readableVal rt1 = .ok false rt2)
    (hgUnsup : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "UnsupportedOperation" r = .ok unsupOp r)
    (hnoMeth : methodParts unsupOp rt2 = .ok none rt2)
    (hnotFn : isFunction unsupOp rt2 = .ok false rt2)
    (hcall : ∀ ctx, om.call ctx unsupOp [.str "File not open for reading"] [] rt2 = .ok excObj rt3)
    (hpend3 : rt3.pendingExc = .null)
    (hraise : ∀ ctx, doRaise om ctx excObj .null rt3 = .error (.exc ev) rt4) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 30 } ev rt4) := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 9) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_TO_BOOL_ok (hc := hc) (hi := rfl) (hst := rfl) (htb := htb _)]
  rw [runLoop_POP_JUMP_IF_TRUE (hc := hc) (hi := rfl) (hst := rfl)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgUnsup _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [.str "File not open for reading"]) (self := .null) (callable := unsupOp)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend3)]
  exact runLoop_RAISE_VARARGS_1 P om fuel _ pyio_checkReadable_code excObj ev [] rt4
    hc rfl rfl rfl hown rfl (hraise _)

/-- `Lib/_pyio.py:FileIO._checkWritable(self, msg=None)` normal path when `self._writable` is truthy. -/
theorem pyio_checkWritable_ok_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (self writableVal : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some pyio_checkWritable_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self)
    (hattr : ∀ ctx, om.getAttr ctx self "_writable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok writableVal rt1)
    (htb : ∀ ctx, om.isTrue ctx writableVal rt1 = .ok true rt2) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 8) f none rt =
        .ok .none { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 8) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_TO_BOOL_ok (hc := hc) (hi := rfl) (hst := rfl) (htb := htb _)]
  rw [runLoop_POP_JUMP_IF_TRUE (hc := hc) (hi := rfl) (hst := rfl)]
  rw [runLoop_LOAD_COMMON_CONSTANT (hc := hc) (hi := rfl) (hv := rfl)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- `Lib/_pyio.py:FileIO._checkWritable(self, msg=None)` error path when `self._writable` is falsy:
constructs `UnsupportedOperation("File not open for writing")` and raises via `RAISE_VARARGS 1`. -/
theorem pyio_checkWritable_err_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (self writableVal unsupOp excObj ev : Val)
    (hc : P[f.code]? = some pyio_checkWritable_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self)
    (hattr : ∀ ctx, om.getAttr ctx self "_writable"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok writableVal rt1)
    (htb : ∀ ctx, om.isTrue ctx writableVal rt1 = .ok false rt2)
    (hgUnsup : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "UnsupportedOperation" r = .ok unsupOp r)
    (hnoMeth : methodParts unsupOp rt2 = .ok none rt2)
    (hnotFn : isFunction unsupOp rt2 = .ok false rt2)
    (hcall : ∀ ctx, om.call ctx unsupOp [.str "File not open for writing"] [] rt2 = .ok excObj rt3)
    (hpend3 : rt3.pendingExc = .null)
    (hraise : ∀ ctx, doRaise om ctx excObj .null rt3 = .error (.exc ev) rt4) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .error (.exc ev) (excFinalRt P { f with instrPtr := 30 } ev rt4) := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 9) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_FAST_BORROW (hc := hc) (hi := rfl) (hv := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_TO_BOOL_ok (hc := hc) (hi := rfl) (hst := rfl) (htb := htb _)]
  rw [runLoop_POP_JUMP_IF_TRUE (hc := hc) (hi := rfl) (hst := rfl)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgUnsup _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [.str "File not open for writing"]) (self := .null) (callable := unsupOp)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend3)]
  exact runLoop_RAISE_VARARGS_1 P om fuel _ pyio_checkWritable_code excObj ev [] rt4
    hc rfl rfl rfl hown rfl (hraise _)

end PyLean.Bytecode.WPDemo
