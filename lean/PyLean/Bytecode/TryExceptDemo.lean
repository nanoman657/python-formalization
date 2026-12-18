import PyLean.Bytecode.WP
import PyLean.Bytecode.WPTactic
import PyLean.Bytecode.TryExceptDemoData

/-!
Certified CPython 3.15.2 `try`/`except` WP proofs over all five `Lib/genericpath.py`
path-predicate functions (`exists`, `lexists`, `isfile`, `isdir`, `islink`),
covering normal return, caught exception return (`False`), caught `AttributeError` on
`os.lstat` in `islink`, and uncaught exception cleanup/reraise (`RERAISE 0 → COPY 3 →
POP_EXCEPT → RERAISE 1`) with `excInfo` restoration, discharged via `bytecode_wp`.
-/

namespace PyLean.Bytecode.TryExceptDemo

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Bytecode.TryExceptDemoData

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

@[simp] theorem tracebackHere_excInfo (P : Program) (f : Frame) (v : Val) (rt : Rt) :
    (tracebackHere P f v rt).excInfo = rt.excInfo := by
  unfold tracebackHere
  split
  · rfl
  · cases v with
    | ref a =>
      dsimp only
      cases rt.heap[a]? with
      | none => rfl
      | some o =>
        cases o with
        | inst i =>
          dsimp only
          cases i.exc with
          | none => rfl
          | some _ => rfl
        | _ => rfl
    | _ => rfl

theorem excInfo_restored_after_except (P : Program) (f : Frame) (ev : Val) (rtBase rt4 : Rt)
    (x : Val) (xs : List Val)
    (hx : rtBase.excInfo = x :: xs) (hne : x ≠ .none)
    (h4 : rt4.excInfo = (setExcInfoVal ev (tracebackHere P f ev rtBase)).excInfo) :
    (setExcInfoVal (popExcVal (pushExcVal (tracebackHere P f ev rtBase))) rt4).excInfo = rtBase.excInfo := by
  have htb : (tracebackHere P f ev rtBase).excInfo = x :: xs := by
    rw [tracebackHere_excInfo, hx]
  have hpop : popExcVal (pushExcVal (tracebackHere P f ev rtBase)) = x :=
    popExcVal_pushExcVal (tracebackHere P f ev rtBase) x xs htb hne
  rw [hpop]
  unfold setExcInfoVal at h4 ⊢
  rw [htb] at h4
  cases h : rt4.excInfo with
  | nil => simp [h] at h4
  | cons y ys =>
    simp only [h] at h4
    cases h4
    exact hx.symm

/-! ## `Lib/genericpath.py:exists` -/

/-- `Lib/genericpath.py:exists(path)` normal path: `os.stat(path)` succeeds and returns `True`. -/
theorem genericpath_exists_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (path osMod statFn stVal : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_exists_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [path] [] rt1 = .ok stVal rt2)
    (hpend2 : rt2.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 11) f none rt =
        .ok (.bool true) { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  bytecode_wp

/-- `Lib/genericpath.py:exists(path)` caught `except (OSError, ValueError)` path: returns `False`
and restores `tstate->exc_info`. -/
theorem genericpath_exists_caught_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod statFn ev osErrCls valErrCls : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_exists_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) :
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

/-- `Lib/genericpath.py:exists(path)` uncaught exception path: runs `RERAISE 0 → COPY 3 → POP_EXCEPT →
RERAISE 1` cleanup and propagates `ev` with restored `excInfo`. -/
theorem genericpath_exists_reraise_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod statFn ev osErrCls valErrCls : Val)
    (hc : P[f.code]? = some genericpath_exists_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) :
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

/-! ## `Lib/genericpath.py:lexists` -/

theorem genericpath_lexists_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 : Rt)
    (path osMod lstatFn stVal : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_lexists_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1)
    (hnoMeth : methodParts lstatFn rt1 = .ok none rt1)
    (hnotFn : isFunction lstatFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx lstatFn [path] [] rt1 = .ok stVal rt2)
    (hpend2 : rt2.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 11) f none rt =
        .ok (.bool true) { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  bytecode_wp

theorem genericpath_lexists_caught_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod lstatFn ev osErrCls valErrCls : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_lexists_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1)
    (hnoMeth : methodParts lstatFn rt1 = .ok none rt1)
    (hnotFn : isFunction lstatFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) :
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

theorem genericpath_lexists_reraise_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod lstatFn ev osErrCls valErrCls : Val)
    (hc : P[f.code]? = some genericpath_lexists_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some path)
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1)
    (hnoMeth : methodParts lstatFn rt1 = .ok none rt1)
    (hnotFn : isFunction lstatFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) :
    let tbRt := tracebackHere P { f with instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

/-! ## `Lib/genericpath.py:isfile` -/

theorem genericpath_isfile_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 rt5 : Rt)
    (path osMod statFn stVal statMod sIsRegFn modeVal res : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_isfile_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattrStat : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMethStat : methodParts statFn rt1 = .ok none rt1)
    (hnotFnStat : isFunction statFn rt1 = .ok false rt1)
    (hcallStat : ∀ ctx, om.call ctx statFn [path] [] rt1 = .ok stVal rt2)
    (hpend2 : rt2.pendingExc = .null)
    (hgStat : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "stat" r = .ok statMod r)
    (hattrReg : ∀ ctx, om.getAttr ctx statMod "S_ISREG" rt2 = .ok sIsRegFn rt3)
    (hattrMode : ∀ ctx, om.getAttr ctx stVal "st_mode" rt3 = .ok modeVal rt4)
    (hnoMethReg : methodParts sIsRegFn rt4 = .ok none rt4)
    (hnotFnReg : isFunction sIsRegFn rt4 = .ok false rt4)
    (hcallReg : ∀ ctx, om.call ctx sIsRegFn [modeVal] [] rt4 = .ok res rt5)
    (hpend5 : rt5.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok res { rt5 with pyRecursionRemaining := rt5.pyRecursionRemaining + 1 } := by
  intro fuel
  bytecode_wp

theorem genericpath_isfile_caught_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod statFn ev osErrCls valErrCls : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_isfile_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) :
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

theorem genericpath_isfile_reraise_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod statFn ev osErrCls valErrCls : Val)
    (hc : P[f.code]? = some genericpath_isfile_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) :
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

/-! ## `Lib/genericpath.py:isdir` -/

theorem genericpath_isdir_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 rt5 : Rt)
    (sArg osMod statFn stVal statMod sIsDirFn modeVal res : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_isdir_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[sArg, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattrStat : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMethStat : methodParts statFn rt1 = .ok none rt1)
    (hnotFnStat : isFunction statFn rt1 = .ok false rt1)
    (hcallStat : ∀ ctx, om.call ctx statFn [sArg] [] rt1 = .ok stVal rt2)
    (hpend2 : rt2.pendingExc = .null)
    (hgStat : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "stat" r = .ok statMod r)
    (hattrDir : ∀ ctx, om.getAttr ctx statMod "S_ISDIR" rt2 = .ok sIsDirFn rt3)
    (hattrMode : ∀ ctx, om.getAttr ctx stVal "st_mode" rt3 = .ok modeVal rt4)
    (hnoMethDir : methodParts sIsDirFn rt4 = .ok none rt4)
    (hnotFnDir : isFunction sIsDirFn rt4 = .ok false rt4)
    (hcallDir : ∀ ctx, om.call ctx sIsDirFn [modeVal] [] rt4 = .ok res rt5)
    (hpend5 : rt5.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok res { rt5 with pyRecursionRemaining := rt5.pyRecursionRemaining + 1 } := by
  intro fuel
  bytecode_wp

theorem genericpath_isdir_caught_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (sArg osMod statFn ev osErrCls valErrCls : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_isdir_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[sArg, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [sArg] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) :
    let tbRt := tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

theorem genericpath_isdir_reraise_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (sArg osMod statFn ev osErrCls valErrCls : Val)
    (hc : P[f.code]? = some genericpath_isdir_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[sArg, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "stat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok statFn rt1)
    (hnoMeth : methodParts statFn rt1 = .ok none rt1)
    (hnotFn : isFunction statFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx statFn [sArg] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) :
    let tbRt := tracebackHere P { f with fast := #[sArg, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 17) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

/-! ## `Lib/genericpath.py:islink` (including `os.lstat` `AttributeError` catch) -/

theorem genericpath_islink_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 rt5 : Rt)
    (path osMod lstatFn stVal statMod sIsLnkFn modeVal res : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_islink_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattrLstat : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1)
    (hnoMethLstat : methodParts lstatFn rt1 = .ok none rt1)
    (hnotFnLstat : isFunction lstatFn rt1 = .ok false rt1)
    (hcallLstat : ∀ ctx, om.call ctx lstatFn [path] [] rt1 = .ok stVal rt2)
    (hpend2 : rt2.pendingExc = .null)
    (hgStat : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "stat" r = .ok statMod r)
    (hattrLnk : ∀ ctx, om.getAttr ctx statMod "S_ISLNK" rt2 = .ok sIsLnkFn rt3)
    (hattrMode : ∀ ctx, om.getAttr ctx stVal "st_mode" rt3 = .ok modeVal rt4)
    (hnoMethLnk : methodParts sIsLnkFn rt4 = .ok none rt4)
    (hnotFnLnk : isFunction sIsLnkFn rt4 = .ok false rt4)
    (hcallLnk : ∀ ctx, om.call ctx sIsLnkFn [modeVal] [] rt4 = .ok res rt5)
    (hpend5 : rt5.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok res { rt5 with pyRecursionRemaining := rt5.pyRecursionRemaining + 1 } := by
  intro fuel
  bytecode_wp

theorem genericpath_islink_caught_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod lstatFn ev osErrCls valErrCls attrErrCls : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_islink_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1)
    (hnoMeth : methodParts lstatFn rt1 = .ok none rt1)
    (hnotFn : isFunction lstatFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hgAttrErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "AttributeError" r = .ok attrErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls, attrErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok true rt4) :
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 19) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

/-- `Lib/genericpath.py:islink(path)` when `os.lstat` lookup itself raises `AttributeError`
(caught by `except (OSError, ValueError, AttributeError): return False`). -/
theorem genericpath_islink_attr_caught_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 : Rt)
    (path osMod ev osErrCls valErrCls attrErrCls : Val)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some genericpath_islink_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .error (.exc ev) rt1)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hgAttrErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1) →
      loadGlobal e "AttributeError" r = .ok attrErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls, attrErrCls]) } = .ok () rt2)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1)
      givenMatches ev 8 (.ref excRt.heap.size) rt2 = .ok true rt3) :
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 8 } ev rt1
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt3
    ∀ fuel : Nat,
      evalFrame P om (fuel + 16) f none rt =
        .ok (.bool false) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

theorem genericpath_islink_reraise_wp (P : Program) (om : ObjModel) (f : Frame) (rt rt1 rt2 rt3 rt4 : Rt)
    (path osMod lstatFn ev osErrCls valErrCls attrErrCls : Val)
    (hc : P[f.code]? = some genericpath_islink_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hfast : f.fast = #[path, .null])
    (hgOs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "os" r = .ok osMod r)
    (hattr : ∀ ctx, om.getAttr ctx osMod "lstat"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok lstatFn rt1)
    (hnoMeth : methodParts lstatFn rt1 = .ok none rt1)
    (hnotFn : isFunction lstatFn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx lstatFn [path] [] rt1 = .error (.exc ev) rt2)
    (hgOsErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "OSError" r = .ok osErrCls r)
    (hgValErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "ValueError" r = .ok valErrCls r)
    (hgAttrErr : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2) →
      loadGlobal e "AttributeError" r = .ok attrErrCls r)
    (hvalid : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      checkExceptTypeValid (.ref excRt.heap.size)
        { excRt with heap := excRt.heap.push (.tuple #[osErrCls, valErrCls, attrErrCls]) } = .ok () rt3)
    (hmatch : let excRt := setExcInfoVal ev (tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2)
      givenMatches ev 8 (.ref excRt.heap.size) rt3 = .ok false rt4) :
    let tbRt := tracebackHere P { f with fast := #[path, .null], instrPtr := 20 } ev rt2
    let rtFinal := setExcInfoVal (popExcVal (pushExcVal tbRt)) rt4
    ∀ fuel : Nat,
      evalFrame P om (fuel + 18) f none rt =
        .error (.exc ev) { rtFinal with pyRecursionRemaining := rtFinal.pyRecursionRemaining + 1 } := by
  intro tbRt rtFinal fuel
  bytecode_wp

end PyLean.Bytecode.TryExceptDemo
