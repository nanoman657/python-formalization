import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 15 (Wave15q): 2 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave15q

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

set_option maxRecDepth 4096

def w15q_Lib_idlelib_run_py_fixdoc_code : Code :=
{
  name := "fixdoc"
  qualname := "fixdoc"
  flags := 3
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.none, .str "\n\n"]
  names := #["__doc__", "textwrap", "fill", "dedent"]
  localsplusnames := #["fun", "text", "tem"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_NONE, arg := 20 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .JUMP_FORWARD, arg := 1 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .STORE_FAST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .PUSH_NULL, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15q_Lib_idlelib_run_py_fixdoc_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15q_Lib_idlelib_run_py_fixdoc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__doc__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 rt14 rt16 rt17 : Rt) (arg0 a2 g3 a6 g7 a10 arg1 call11 call13 res15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15q_Lib_idlelib_run_py_fixdoc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "__doc__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 = .none) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "textwrap" r = .ok g3 { r with rt := rt4 }) →
    (∀ ctx, om.getAttr ctx (g3) "fill" (rt4) = .ok a6 rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "textwrap" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "dedent" (rt8) = .ok a10 rt9) →
    (methodParts (a10) (rt9) = .ok none (rt9)) →
    (isFunction (a10) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [arg1]) [] (rt9) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (methodParts (a6) (rt12) = .ok none (rt12)) →
    (isFunction (a6) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (a6) (withSelf (.null) [call11]) [] (rt12) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (.str "") (call13) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.setAttr ctx (arg0) "__doc__" (res15) (rt16) = .ok () rt17) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt8 rt9 rt12 rt13 rt16 rt18 rt20 rt21 : Rt) (arg0 a2 a4 res5 g7 a10 g11 a14 arg1 call15 call17 res19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15q_Lib_idlelib_run_py_fixdoc_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "__doc__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (a2 ≠ .none) →
    (∀ ctx, om.getAttr ctx (arg0) "__doc__" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 0 (a4) (.str "\n\n") (rt3) = .ok res5 rt6) →
    (2 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt6 → loadGlobal e "textwrap" r = .ok g7 { r with rt := rt8 }) →
    (∀ ctx, om.getAttr ctx (g7) "fill" (rt8) = .ok a10 rt9) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt9 → loadGlobal e "textwrap" r = .ok g11 { r with rt := rt12 }) →
    (∀ ctx, om.getAttr ctx (g11) "dedent" (rt12) = .ok a14 rt13) →
    (methodParts (a14) (rt13) = .ok none (rt13)) →
    (isFunction (a14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (a14) (withSelf (.null) [arg1]) [] (rt13) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (a10) (rt16) = .ok none (rt16)) →
    (isFunction (a10) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (a10) (withSelf (.null) [call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 0 (res5) (call17) (rt18) = .ok res19 rt20) →
    (∀ ctx, om.setAttr ctx (arg0) "__doc__" (res19) (rt20) = .ok () rt21) →
    ∀ fuel : Nat, evalFrame P om (fuel + 27) f none rt = .ok (.none) { rt21 with pyRecursionRemaining := (rt21).pyRecursionRemaining + 1 })

theorem w15q_Lib_idlelib_run_py_fixdoc_wp : w15q_Lib_idlelib_run_py_fixdoc_spec := by
  unfold w15q_Lib_idlelib_run_py_fixdoc_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w15q_Lib_idlelib_run_py_StdioFile_name_code : Code :=
{
  name := "name"
  qualname := "StdioFile.name"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "<%s>"]
  names := #["tags"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w15q_Lib_idlelib_run_py_StdioFile_name_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15q_Lib_idlelib_run_py_StdioFile_name_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tags" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg0 a2 res3 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w15q_Lib_idlelib_run_py_StdioFile_name_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "tags" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.binaryOp ctx 6 (.str "<%s>") (a2) (rt1) = .ok res3 rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 7) f none rt = .ok (res3) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w15q_Lib_idlelib_run_py_StdioFile_name_wp : w15q_Lib_idlelib_run_py_StdioFile_name_spec := by
  unfold w15q_Lib_idlelib_run_py_StdioFile_name_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w15q-Lib-idlelib-run-py-fixdoc"
    pyFile := "Lib/idlelib/run.py"
    pyFns := ["fixdoc"]
    statement := "Certified bytecode WP with E37 blind external spec (5/5 non-trivial mutants killed, 3 paths, sha256=74239cdc21fa9555)."
    source := "Lib/idlelib/run.py:fixdoc"
    status := .proven
    prop := ``w15q_Lib_idlelib_run_py_fixdoc_spec
    thm := some ``w15q_Lib_idlelib_run_py_fixdoc_wp },
  { id := "bytecode-wp-w15q-Lib-idlelib-run-py-StdioFile-name"
    pyFile := "Lib/idlelib/run.py"
    pyFns := ["StdioFile.name"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=7c751d1a4bccbbb9)."
    source := "Lib/idlelib/run.py:StdioFile.name"
    status := .proven
    prop := ``w15q_Lib_idlelib_run_py_StdioFile_name_spec
    thm := some ``w15q_Lib_idlelib_run_py_StdioFile_name_wp }
]

end PyLean.Bytecode.Wave15q
