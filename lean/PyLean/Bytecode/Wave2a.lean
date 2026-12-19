import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Wave 2 (Wave2a): 30 CPython 3.15.2 functions passing
blind external-spec truth check, E37 mutation filter, and Lean `bytecode_wp` kernel verification.
Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.
-/

namespace PyLean.Bytecode.Wave2a

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

def w2a_Lib_fractions_py_Fraction___repr___code : Code :=
{
  name := "__repr__"
  qualname := "Fraction.__repr__"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "repr(self)", .str "(", .str ", ", .str ")"]
  names := #["__class__", "__name__", "_numerator", "_denominator"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 1 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .BUILD_STRING, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_fractions_py_Fraction___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_fractions_py_Fraction___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 rt7 rt10 rt11 rt14 : Rt) (arg0 a2 a4 a8 a12 : Val) (cv5 cv9 cv13 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_fractions_py_Fraction___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "__class__" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (a2) "__name__" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.str ctx (a4) (rt3) = .ok (.str cv5) rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_numerator" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.str ctx (a8) (rt7) = .ok (.str cv9) rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_denominator" (rt10) = .ok a12 rt11) →
    (∀ ctx, om.str ctx (a12) (rt11) = .ok (.str cv13) rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.str (String.join (([Val.str cv5, Val.str "(", Val.str cv9, Val.str ", ", Val.str cv13, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w2a_Lib_fractions_py_Fraction___repr___wp : w2a_Lib_fractions_py_Fraction___repr___spec := by
  unfold w2a_Lib_fractions_py_Fraction___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_fractions_py_Fraction___copy___code : Code :=
{
  name := "__copy__"
  qualname := "Fraction.__copy__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["type", "Fraction", "__class__", "_numerator", "_denominator"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_fractions_py_Fraction___copy___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_fractions_py_Fraction___copy___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w2a_Lib_fractions_py_Fraction___copy___wp : w2a_Lib_fractions_py_Fraction___copy___spec := by
  unfold w2a_Lib_fractions_py_Fraction___copy___spec
  intros
  bytecode_wp


def w2a_Lib_fractions_py_Fraction___deepcopy___code : Code :=
{
  name := "__deepcopy__"
  qualname := "Fraction.__deepcopy__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["type", "Fraction", "__class__", "_numerator", "_denominator"]
  localsplusnames := #["self", "memo"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .COMPARE_OP, arg := 88 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_fractions_py_Fraction___deepcopy___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_fractions_py_Fraction___deepcopy___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w2a_Lib_fractions_py_Fraction___deepcopy___wp : w2a_Lib_fractions_py_Fraction___deepcopy___spec := by
  unfold w2a_Lib_fractions_py_Fraction___deepcopy___spec
  intros
  bytecode_wp


def w2a_Lib_statistics_py_NormalDist___init___code : Code :=
{
  name := "__init__"
  qualname := "NormalDist.__init__"
  flags := 201326595
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "NormalDist where mu is the mean and sigma is the standard deviation.", .float (UInt64.ofNat 0), .str "sigma must be non-negative"]
  names := #["StatisticsError", "float", "_mu", "_sigma"]
  localsplusnames := #["self", "mu", "sigma"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 18 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist___init___spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg2 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[2]? = some arg2 →
    (∀ ctx, evalCompareOp om ctx 18 (arg2) (.float (UInt64.ofNat 0)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w2a_Lib_statistics_py_NormalDist___init___wp : w2a_Lib_statistics_py_NormalDist___init___spec := by
  unfold w2a_Lib_statistics_py_NormalDist___init___spec
  intros
  bytecode_wp


def w2a_Lib_statistics_py_NormalDist_cdf_code : Code :=
{
  name := "cdf"
  qualname := "NormalDist.cdf"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Cumulative distribution function.  P(X <= x)", .str "cdf() not defined when sigma is zero", .float (UInt64.ofNat 4602678819172646912)]
  names := #["_sigma", "StatisticsError", "erfc", "_mu", "_SQRT2"]
  localsplusnames := #["self", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_GLOBAL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist_cdf_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_cdf_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt7 rt10 rt11 rt14 rt16 rt18 rt20 rt22 : Rt) (arg0 a2 g5 a8 arg1 res9 a12 g13 res15 res17 call19 res21 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_cdf_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "erfc" r = .ok g5 { r with rt := rt6 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mu" (rt6) = .ok a8 rt7) →
    (∀ ctx, om.binaryOp ctx 10 (a8) (arg1) (rt7) = .ok res9 rt10) →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" (rt10) = .ok a12 rt11) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt11 → loadGlobal e "_SQRT2" r = .ok g13 { r with rt := rt14 }) →
    (∀ ctx, om.binaryOp ctx 5 (a12) (g13) (rt14) = .ok res15 rt16) →
    (∀ ctx, om.binaryOp ctx 11 (res9) (res15) (rt16) = .ok res17 rt18) →
    (methodParts (g5) (rt18) = .ok none (rt18)) →
    (isFunction (g5) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [res17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (.float (UInt64.ofNat 4602678819172646912)) (call19) (rt20) = .ok res21 rt22) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (res21) { rt22 with pyRecursionRemaining := (rt22).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 : Rt) (arg0 a2 g5 call7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_cdf_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "StatisticsError" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str "cdf() not defined when sigma is zero"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call7) (Val.null) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 30 } (ev9) (rt10)))

theorem w2a_Lib_statistics_py_NormalDist_cdf_wp : w2a_Lib_statistics_py_NormalDist_cdf_spec := by
  unfold w2a_Lib_statistics_py_NormalDist_cdf_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_statistics_py_NormalDist_inv_cdf_code : Code :=
{
  name := "inv_cdf"
  qualname := "NormalDist.inv_cdf"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "Inverse cumulative distribution function.  x : P(X <= x) = p\n\nFinds the value of the random variable such that the probability of\nthe variable being less than or equal to that value equals the given\nprobability.\n\nThis function is also called the percent point function or quantile\nfunction.\n", .float (UInt64.ofNat 0), .float (UInt64.ofNat 4607182418800017408), .str "p must be in the range 0.0 < p < 1.0"]
  names := #["StatisticsError", "_normal_dist_inv_cdf", "_mu", "_sigma"]
  localsplusnames := #["self", "p"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 1 }, { op := .COMPARE_OP, arg := 58 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 8 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_CONST, arg := 2 }, { op := .COMPARE_OP, arg := 188 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 3 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist_inv_cdf_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_inv_cdf_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, evalCompareOp om ctx 58 (arg1) (.float (UInt64.ofNat 0)) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))

theorem w2a_Lib_statistics_py_NormalDist_inv_cdf_wp : w2a_Lib_statistics_py_NormalDist_inv_cdf_spec := by
  unfold w2a_Lib_statistics_py_NormalDist_inv_cdf_spec
  intros
  bytecode_wp


def w2a_Lib_statistics_py_NormalDist_quantiles_code : Code :=
{
  name := "quantiles"
  qualname := "NormalDist.quantiles"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "Divide into *n* continuous intervals with equal probability.\n\nReturns a list of (n - 1) cut points separating the intervals.\n\nSet *n* to 4 for quartiles (the default).  Set *n* to 10 for deciles.\nSet *n* to 100 for percentiles which gives the 99 cuts points that\nseparate the normal distribution in to 100 equal sized groups.\n"]
  names := #["range", "inv_cdf"]
  localsplusnames := #["self", "n", "i"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_AND_CLEAR, arg := 2 }, { op := .SWAP, arg := 2 }, { op := .BUILD_LIST, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .GET_ITER, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FOR_ITER, arg := 25 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_LOAD_FAST, arg := 32 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LIST_APPEND, arg := 3 }, { op := .JUMP_BACKWARD, arg := 27 }, { op := .CACHE, arg := 0 }, { op := .END_FOR, arg := 0 }, { op := .POP_ITER, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RETURN_VALUE, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .POP_TOP, arg := 0 }, { op := .SWAP, arg := 2 }, { op := .STORE_FAST, arg := 2 }, { op := .RERAISE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist_quantiles_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_quantiles_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "range" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))

theorem w2a_Lib_statistics_py_NormalDist_quantiles_wp : w2a_Lib_statistics_py_NormalDist_quantiles_spec := by
  unfold w2a_Lib_statistics_py_NormalDist_quantiles_spec
  intros
  bytecode_wp


def w2a_Lib_statistics_py_NormalDist_zscore_code : Code :=
{
  name := "zscore"
  qualname := "NormalDist.zscore"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Compute the Standard Score.  (x - mean) / stdev\n\nDescribes *x* in terms of the number of standard deviations\nabove or below the mean of the normal distribution.\n", .str "zscore() not defined when sigma is zero"]
  names := #["_sigma", "StatisticsError", "_mu"]
  localsplusnames := #["self", "x"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 12 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 10 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist_zscore_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_zscore_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt5 rt8 rt9 rt12 : Rt) (arg0 a2 arg1 a6 res7 a10 res11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_zscore_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok true rt4) →
    (∀ ctx, om.getAttr ctx (arg0) "_mu" (rt4) = .ok a6 rt5) →
    (∀ ctx, om.binaryOp ctx 10 (arg1) (a6) (rt5) = .ok res7 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.binaryOp ctx 11 (res7) (a10) (rt9) = .ok res11 rt12) →
    ∀ fuel : Nat, evalFrame P om (fuel + 13) f none rt = .ok (res11) { rt12 with pyRecursionRemaining := (rt12).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 rt6 rt8 rt10 : Rt) (arg0 a2 g5 call7 ev9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_zscore_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.isTrue ctx (a2) (rt1) = .ok false rt4) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt4 → loadGlobal e "StatisticsError" r = .ok g5 { r with rt := rt6 }) →
    (methodParts (g5) (rt6) = .ok none (rt6)) →
    (isFunction (g5) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (g5) (withSelf (.null) [.str "zscore() not defined when sigma is zero"]) [] (rt6) = .ok call7 rt8) →
    (rt8.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call7) (Val.null) (rt8) = .error (.exc ev9) rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 10) f none rt = .error (.exc (ev9)) (excFinalRt P { f with instrPtr := 30 } (ev9) (rt10)))

theorem w2a_Lib_statistics_py_NormalDist_zscore_wp : w2a_Lib_statistics_py_NormalDist_zscore_spec := by
  unfold w2a_Lib_statistics_py_NormalDist_zscore_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_statistics_py_NormalDist_variance_code : Code :=
{
  name := "variance"
  qualname := "NormalDist.variance"
  flags := 201326595
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Square of the standard deviation."]
  names := #["_sigma"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist_variance_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_variance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt3 rt6 : Rt) (arg0 a2 a4 res5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist_variance_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" (rt1) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 5 (a2) (a4) (rt3) = .ok res5 rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 8) f none rt = .ok (res5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w2a_Lib_statistics_py_NormalDist_variance_wp : w2a_Lib_statistics_py_NormalDist_variance_spec := by
  unfold w2a_Lib_statistics_py_NormalDist_variance_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_statistics_py_NormalDist___mul___code : Code :=
{
  name := "__mul__"
  qualname := "NormalDist.__mul__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Multiply both mu and sigma by a constant.\n\nUsed for rescaling, perhaps to change measurement units.\nSigma is scaled with the absolute value of the constant.\n"]
  names := #["NormalDist", "_mu", "_sigma", "fabs"]
  localsplusnames := #["x1", "x2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist___mul___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___mul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NormalDist" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 : Rt) (g1 arg0 a4 arg1 res5 a8 g9 call11 res13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___mul___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NormalDist" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mu" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 5 (a4) (arg1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "fabs" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 5 (a8) (call11) (rt12) = .ok res13 rt14) →
    (methodParts (g1) (rt14) = .ok none (rt14)) →
    (isFunction (g1) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [res5, res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w2a_Lib_statistics_py_NormalDist___mul___wp : w2a_Lib_statistics_py_NormalDist___mul___spec := by
  unfold w2a_Lib_statistics_py_NormalDist___mul___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_statistics_py_NormalDist___truediv___code : Code :=
{
  name := "__truediv__"
  qualname := "NormalDist.__truediv__"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Divide both mu and sigma by a constant.\n\nUsed for rescaling, perhaps to change measurement units.\nSigma is scaled with the absolute value of the constant.\n"]
  names := #["NormalDist", "_mu", "_sigma", "fabs"]
  localsplusnames := #["x1", "x2"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BINARY_OP, arg := 11 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist___truediv___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___truediv___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NormalDist" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 rt7 rt10 rt12 rt14 rt16 : Rt) (g1 arg0 a4 arg1 res5 a8 g9 call11 res13 call15 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___truediv___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NormalDist" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "_mu" (rt2) = .ok a4 rt3) →
    (∀ ctx, om.binaryOp ctx 11 (a4) (arg1) (rt3) = .ok res5 rt6) →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" (rt6) = .ok a8 rt7) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "fabs" r = .ok g9 { r with rt := rt10 }) →
    (methodParts (g9) (rt10) = .ok none (rt10)) →
    (isFunction (g9) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (g9) (withSelf (.null) [arg1]) [] (rt10) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 11 (a8) (call11) (rt12) = .ok res13 rt14) →
    (methodParts (g1) (rt14) = .ok none (rt14)) →
    (isFunction (g1) (rt14) = .ok false (rt14)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [res5, res13]) [] (rt14) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 15) f none rt = .ok (call15) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w2a_Lib_statistics_py_NormalDist___truediv___wp : w2a_Lib_statistics_py_NormalDist___truediv___spec := by
  unfold w2a_Lib_statistics_py_NormalDist___truediv___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_statistics_py_NormalDist___repr___code : Code :=
{
  name := "__repr__"
  qualname := "NormalDist.__repr__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "(mu=", .str ", sigma=", .str ")"]
  names := #["type", "__name__", "_mu", "_sigma"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .BUILD_STRING, arg := 6 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_statistics_py_NormalDist___repr___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt8 rt9 rt12 rt13 rt16 : Rt) (g1 arg0 call3 a6 fmt7 a10 a14 : Val) (cv11 cv15 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_statistics_py_NormalDist___repr___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "type" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg0]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, om.getAttr ctx (call3) "__name__" (rt4) = .ok a6 rt5) →
    (∀ sv, (a6) ≠ .str sv) →
    (∀ ctx, om.format ctx (a6) .null (rt5) = .ok fmt7 rt8) →
    (∀ ctx, om.getAttr ctx (arg0) "_mu" (rt8) = .ok a10 rt9) →
    (∀ ctx, om.repr ctx (a10) (rt9) = .ok (.str cv11) rt12) →
    (∀ ctx, om.getAttr ctx (arg0) "_sigma" (rt12) = .ok a14 rt13) →
    (∀ ctx, om.repr ctx (a14) (rt13) = .ok (.str cv15) rt16) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.str (String.join (([fmt7, Val.str "(mu=", Val.str cv11, Val.str ", sigma=", Val.str cv15, Val.str ")"] : List Val).map fun | Val.str sv => sv | _ => ""))) { rt16 with pyRecursionRemaining := (rt16).pyRecursionRemaining + 1 })

theorem w2a_Lib_statistics_py_NormalDist___repr___wp : w2a_Lib_statistics_py_NormalDist___repr___spec := by
  unfold w2a_Lib_statistics_py_NormalDist___repr___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_functools_py_partialmethod___isabstractmethod___code : Code :=
{
  name := "__isabstractmethod__"
  qualname := "partialmethod.__isabstractmethod__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "__isabstractmethod__"]
  names := #["getattr", "func"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_functools_py_partialmethod___isabstractmethod___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_functools_py_partialmethod___isabstractmethod___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_functools_py_partialmethod___isabstractmethod___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "func" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, .str "__isabstractmethod__", .bool false]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w2a_Lib_functools_py_partialmethod___isabstractmethod___wp : w2a_Lib_functools_py_partialmethod___isabstractmethod___spec := by
  unfold w2a_Lib_functools_py_partialmethod___isabstractmethod___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___code : Code :=
{
  name := "__isabstractmethod__"
  qualname := "singledispatchmethod.__isabstractmethod__"
  flags := 134217731
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "__isabstractmethod__"]
  names := #["getattr", "func"]
  localsplusnames := #["self"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 10 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt6 : Rt) (g1 arg0 a4 call5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "getattr" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getAttr ctx (arg0) "func" (rt2) = .ok a4 rt3) →
    (methodParts (g1) (rt3) = .ok none (rt3)) →
    (isFunction (g1) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [a4, .str "__isabstractmethod__", .bool false]) [] (rt3) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (call5) { rt6 with pyRecursionRemaining := (rt6).pyRecursionRemaining + 1 })

theorem w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___wp : w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___spec := by
  unfold w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_collections___init___py_Counter_fromkeys_code : Code :=
{
  name := "fromkeys"
  qualname := "Counter.fromkeys"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 3
  consts := #[.str "Counter.fromkeys() is undefined.  Use Counter(iterable) instead."]
  names := #["NotImplementedError"]
  localsplusnames := #["cls", "iterable", "v"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }]
}

def w2a_Lib_collections___init___py_Counter_fromkeys_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_collections___init___py_Counter_fromkeys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NotImplementedError" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 : Rt) (g1 call3 ev5 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_collections___init___py_Counter_fromkeys_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "NotImplementedError" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [.str "Counter.fromkeys() is undefined.  Use Counter(iterable) instead."]) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call3) (Val.null) (rt4) = .error (.exc ev5) rt6) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev5)) (excFinalRt P { f with instrPtr := 12 } (ev5) (rt6)))

theorem w2a_Lib_collections___init___py_Counter_fromkeys_wp : w2a_Lib_collections___init___py_Counter_fromkeys_spec := by
  unfold w2a_Lib_collections___init___py_Counter_fromkeys_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_string___init___py_capwords_code : Code :=
{
  name := "capwords"
  qualname := "capwords"
  flags := 67108867
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 8
  consts := #[.str "capwords(s [,sep]) -> string\n\nSplit the argument into words using split, capitalize each\nword using capitalize, and join the capitalized words using\njoin.  If the optional second argument sep is absent or None,\nruns of whitespace characters are replaced by a single space\nand leading and trailing whitespace are removed, otherwise\nsep is used to split and join the words.\n\n", .str " "]
  names := #["join", "map", "str", "capitalize", "split"]
  localsplusnames := #["s", "sep"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST, arg := 1 }, { op := .COPY, arg := 1 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_TRUE, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_string___init___py_capwords_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_capwords_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 4) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 4 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 rt16 rt18 rt20 : Rt) (arg1 m4 self5 g6 g8 a11 arg0 m13 self14 call15 call17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_capwords_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok true rt2) →
    (∀ ctx, om.getMethod ctx (arg1) "join" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "map" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "str" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "capitalize" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "split" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g6) (rt16) = .ok none (rt16)) →
    (isFunction (g6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [a11, call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt12 rt16 rt18 rt20 : Rt) (arg1 m4 self5 g6 g8 a11 arg0 m13 self14 call15 call17 call19 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_capwords_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.isTrue ctx (arg1) ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok false rt2) →
    (∀ ctx, om.getMethod ctx (.str " ") "join" (rt2) = .ok (m4, self5) rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt3 → loadGlobal e "map" r = .ok g6 { r with rt := rt7 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "str" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getAttr ctx (g8) "capitalize" (rt9) = .ok a11 rt10) →
    (∀ ctx, om.getMethod ctx (arg0) "split" (rt10) = .ok (m13, self14) rt12) →
    (methodParts (m13) (rt12) = .ok none (rt12)) →
    (isFunction (m13) (rt12) = .ok false (rt12)) →
    (∀ ctx, om.call ctx (m13) (withSelf (self14) [arg1]) [] (rt12) = .ok call15 rt16) →
    (rt16.pendingExc = .null) →
    (methodParts (g6) (rt16) = .ok none (rt16)) →
    (isFunction (g6) (rt16) = .ok false (rt16)) →
    (∀ ctx, om.call ctx (g6) (withSelf (.null) [a11, call15]) [] (rt16) = .ok call17 rt18) →
    (rt18.pendingExc = .null) →
    (methodParts (m4) (rt18) = .ok none (rt18)) →
    (isFunction (m4) (rt18) = .ok false (rt18)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [call17]) [] (rt18) = .ok call19 rt20) →
    (rt20.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (call19) { rt20 with pyRecursionRemaining := (rt20).pyRecursionRemaining + 1 })

theorem w2a_Lib_string___init___py_capwords_wp : w2a_Lib_string___init___py_capwords_spec := by
  unfold w2a_Lib_string___init___py_capwords_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_string___init___py_Formatter_vformat_code : Code :=
{
  name := "vformat"
  qualname := "Formatter.vformat"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.int (2)]
  names := #["set", "_vformat", "check_unused_args"]
  localsplusnames := #["self", "format_string", "args", "kwargs", "used_args", "result", "_"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .LOAD_SMALL_INT, arg := 2 }, { op := .CALL, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .UNPACK_SEQUENCE, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST_STORE_FAST, arg := 86 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 66 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_string___init___py_Formatter_vformat_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_Formatter_vformat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "set" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt5 rt9 rt12 rt13 rt17 : Rt) (g1 call3 arg0 m6 self7 arg1 arg2 arg3 call8 u10 u11 m14 self15 call16 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_Formatter_vformat_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "set" r = .ok g1 { r with rt := rt2 }) →
    (methodParts (g1) (rt2) = .ok none (rt2)) →
    (isFunction (g1) (rt2) = .ok false (rt2)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) []) [] (rt2) = .ok call3 rt4) →
    (rt4.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_vformat" (rt4) = .ok (m6, self7) rt5) →
    (methodParts (m6) (rt5) = .ok none (rt5)) →
    (isFunction (m6) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m6) (withSelf (self7) [arg1, arg2, arg3, call3, Val.int 2]) [] (rt5) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, (unpackIterable om ctx (call8) 2 none : RM (List Val)) (rt9) = .ok [u10, u11] rt12) →
    (5 < f.fast.size) →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "check_unused_args" (rt12) = .ok (m14, self15) rt13) →
    (methodParts (m14) (rt13) = .ok none (rt13)) →
    (isFunction (m14) (rt13) = .ok false (rt13)) →
    (∀ ctx, om.call ctx (m14) (withSelf (self15) [call3, arg2, arg3]) [] (rt13) = .ok call16 rt17) →
    (rt17.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (u10) { rt17 with pyRecursionRemaining := (rt17).pyRecursionRemaining + 1 })

theorem w2a_Lib_string___init___py_Formatter_vformat_wp : w2a_Lib_string___init___py_Formatter_vformat_spec := by
  unfold w2a_Lib_string___init___py_Formatter_vformat_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_string___init___py_Formatter_get_value_code : Code :=
{
  name := "get_value"
  qualname := "Formatter.get_value"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["isinstance", "int"]
  localsplusnames := #["self", "key", "args", "kwargs"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .TO_BOOL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 33 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 49 }, { op := .BINARY_OP, arg := 26 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_string___init___py_Formatter_get_value_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_Formatter_get_value_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg1 g3 call5 arg2 res9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_Formatter_get_value_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok true rt8) →
    (∀ ctx, om.binaryOp ctx 26 (arg2) (arg1) (rt8) = .ok res9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 12) f none rt = .ok (res9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 }) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt4 rt6 rt8 rt10 : Rt) (g1 arg1 g3 call5 arg3 res9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_string___init___py_Formatter_get_value_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[1]? = some arg1 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "isinstance" r = .ok g1 { r with rt := rt2 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt2 → loadGlobal e "int" r = .ok g3 { r with rt := rt4 }) →
    (methodParts (g1) (rt4) = .ok none (rt4)) →
    (isFunction (g1) (rt4) = .ok false (rt4)) →
    (∀ ctx, om.call ctx (g1) (withSelf (.null) [arg1, g3]) [] (rt4) = .ok call5 rt6) →
    (rt6.pendingExc = .null) →
    (∀ ctx, om.isTrue ctx (call5) (rt6) = .ok false rt8) →
    (∀ ctx, om.binaryOp ctx 26 (arg3) (arg1) (rt8) = .ok res9 rt10) →
    ∀ fuel : Nat, evalFrame P om (fuel + 11) f none rt = .ok (res9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w2a_Lib_string___init___py_Formatter_get_value_wp : w2a_Lib_string___init___py_Formatter_get_value_spec := by
  unfold w2a_Lib_string___init___py_Formatter_get_value_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_NoSectionError___init___code : Code :=
{
  name := "__init__"
  qualname := "NoSectionError.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "No section: "]
  names := #["Error", "__init__", "section", "args"]
  localsplusnames := #["self", "section"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 2 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .BUILD_TUPLE, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_NoSectionError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_NoSectionError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt11 : Rt) (g1 m4 self5 arg0 arg1 call8 : Val) (cv6 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_NoSectionError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.repr ctx (arg1) (rt3) = .ok (.str cv6) rt7) →
    (methodParts (m4) (rt7) = .ok none (rt7)) →
    (isFunction (m4) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, .str (String.join (([Val.str "No section: ", Val.str cv6] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "section" (arg1) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt10).heap.size) ({ rt10 with heap := (rt10).heap.push (.tuple [arg1].toArray) }) = .ok () rt11) →
    ∀ fuel : Nat, evalFrame P om (fuel + 20) f none rt = .ok (.none) { rt11 with pyRecursionRemaining := (rt11).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_NoSectionError___init___wp : w2a_Lib_configparser_py_NoSectionError___init___spec := by
  unfold w2a_Lib_configparser_py_NoSectionError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_NoOptionError___init___code : Code :=
{
  name := "__init__"
  qualname := "NoOptionError.__init__"
  flags := 134217731
  argcount := 3
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 3
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "No option ", .str " in section: "]
  names := #["Error", "__init__", "option", "section", "args"]
  localsplusnames := #["self", "option", "section"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 1 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 2 }, { op := .CONVERT_VALUE, arg := 2 }, { op := .FORMAT_SIMPLE, arg := 0 }, { op := .BUILD_STRING, arg := 4 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_NoOptionError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_NoOptionError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt11 rt12 rt13 rt14 : Rt) (g1 m4 self5 arg0 arg1 arg2 call10 : Val) (cv6 cv8 : String),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_NoOptionError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.repr ctx (arg1) (rt3) = .ok (.str cv6) rt7) →
    (∀ ctx, om.repr ctx (arg2) (rt7) = .ok (.str cv8) rt9) →
    (methodParts (m4) (rt9) = .ok none (rt9)) →
    (isFunction (m4) (rt9) = .ok false (rt9)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, .str (String.join (([Val.str "No option ", Val.str cv6, Val.str " in section: ", Val.str cv8] : List Val).map fun | Val.str sv => sv | _ => ""))]) [] (rt9) = .ok call10 rt11) →
    (rt11.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "option" (arg1) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "section" (arg2) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt13).heap.size) ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2].toArray) }) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 26) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_NoOptionError___init___wp : w2a_Lib_configparser_py_NoOptionError___init___spec := by
  unfold w2a_Lib_configparser_py_NoOptionError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_InterpolationMissingOptionError___init___code : Code :=
{
  name := "__init__"
  qualname := "InterpolationMissingOptionError.__init__"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Bad value substitution: option {!r} in section {!r} contains an interpolation key {!r} which is not a valid option name. Raw value: {!r}"]
  names := #["format", "InterpolationError", "__init__", "reference", "args"]
  localsplusnames := #["self", "option", "section", "rawval", "reference", "msg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 67 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 37 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 64 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 52 }, { op := .BUILD_TUPLE, arg := 4 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_InterpolationMissingOptionError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_InterpolationMissingOptionError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx, om.getMethod ctx (.str "Bad value substitution: option {!r} in section {!r} contains an interpolation key {!r} which is not a valid option name. Raw value: {!r}") "format" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt8 rt12 rt13 rt14 : Rt) (m2 self3 arg1 arg2 arg4 arg3 call4 g6 m9 self10 arg0 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_InterpolationMissingOptionError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (.str "Bad value substitution: option {!r} in section {!r} contains an interpolation key {!r} which is not a valid option name. Raw value: {!r}") "format" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, arg4, arg3]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt5 → loadGlobal e "InterpolationError" r = .ok g6 { r with rt := rt7 }) →
    (∀ ctx, om.getMethod ctx (g6) "__init__" (rt7) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [arg0, arg1, arg2, call4]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "reference" (arg4) (rt12) = .ok () rt13) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt13).heap.size) ({ rt13 with heap := (rt13).heap.push (.tuple [arg1, arg2, arg3, arg4].toArray) }) = .ok () rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 23) f none rt = .ok (.none) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_InterpolationMissingOptionError___init___wp : w2a_Lib_configparser_py_InterpolationMissingOptionError___init___spec := by
  unfold w2a_Lib_configparser_py_InterpolationMissingOptionError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_InterpolationDepthError___init___code : Code :=
{
  name := "__init__"
  qualname := "InterpolationDepthError.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 5
  ncellvars := 0
  nfreevars := 0
  stacksize := 6
  consts := #[.str "Recursion limit exceeded in value substitution: option {!r} in section {!r} contains an interpolation key which cannot be substituted in {} steps. Raw value: {!r}"]
  names := #["format", "MAX_INTERPOLATION_DEPTH", "InterpolationError", "__init__", "args"]
  localsplusnames := #["self", "option", "section", "rawval", "msg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_GLOBAL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 4 }, { op := .LOAD_GLOBAL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 36 }, { op := .CALL, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_InterpolationDepthError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_InterpolationDepthError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ ctx, om.getMethod ctx (.str "Recursion limit exceeded in value substitution: option {!r} in section {!r} contains an interpolation key which cannot be substituted in {} steps. Raw value: {!r}") "format" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt7 rt9 rt10 rt14 rt15 : Rt) (m2 self3 arg1 arg2 g4 arg3 call6 g8 m11 self12 arg0 call13 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_InterpolationDepthError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ ctx, om.getMethod ctx (.str "Recursion limit exceeded in value substitution: option {!r} in section {!r} contains an interpolation key which cannot be substituted in {} steps. Raw value: {!r}") "format" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt1 → loadGlobal e "MAX_INTERPOLATION_DEPTH" r = .ok g4 { r with rt := rt5 }) →
    (methodParts (m2) (rt5) = .ok none (rt5)) →
    (isFunction (m2) (rt5) = .ok false (rt5)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg2, g4, arg3]) [] (rt5) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    (4 < f.fast.size) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt7 → loadGlobal e "InterpolationError" r = .ok g8 { r with rt := rt9 }) →
    (∀ ctx, om.getMethod ctx (g8) "__init__" (rt9) = .ok (m11, self12) rt10) →
    (methodParts (m11) (rt10) = .ok none (rt10)) →
    (isFunction (m11) (rt10) = .ok false (rt10)) →
    (∀ ctx, om.call ctx (m11) (withSelf (self12) [arg0, arg1, arg2, call6]) [] (rt10) = .ok call13 rt14) →
    (rt14.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt14).heap.size) ({ rt14 with heap := (rt14).heap.push (.tuple [arg1, arg2, arg3].toArray) }) = .ok () rt15) →
    ∀ fuel : Nat, evalFrame P om (fuel + 22) f none rt = .ok (.none) { rt15 with pyRecursionRemaining := (rt15).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_InterpolationDepthError___init___wp : w2a_Lib_configparser_py_InterpolationDepthError___init___spec := by
  unfold w2a_Lib_configparser_py_InterpolationDepthError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_MissingSectionHeaderError___init___code : Code :=
{
  name := "__init__"
  qualname := "MissingSectionHeaderError.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "File contains no section headers.\nfile: %r, line: %d\n%r"]
  names := #["Error", "__init__", "source", "lineno", "line", "args"]
  localsplusnames := #["self", "filename", "lineno", "line"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_MissingSectionHeaderError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_MissingSectionHeaderError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt11 rt12 rt13 : Rt) (g1 m4 self5 arg0 arg1 arg2 arg3 res6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_MissingSectionHeaderError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.binaryOp ctx 6 (.str "File contains no section headers.\nfile: %r, line: %d\n%r") (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple [arg1, arg2, arg3].toArray) }) = .ok res6 rt7) →
    (methodParts (m4) (rt7) = .ok none (rt7)) →
    (isFunction (m4) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, res6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "source" (arg1) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "lineno" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg3) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt12).heap.size) ({ rt12 with heap := (rt12).heap.push (.tuple [arg1, arg2, arg3].toArray) }) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_MissingSectionHeaderError___init___wp : w2a_Lib_configparser_py_MissingSectionHeaderError___init___spec := by
  unfold w2a_Lib_configparser_py_MissingSectionHeaderError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_MultilineContinuationError___init___code : Code :=
{
  name := "__init__"
  qualname := "MultilineContinuationError.__init__"
  flags := 134217731
  argcount := 4
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 4
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "Key without value continued with an indented line.\nfile: %r, line: %d\n%r"]
  names := #["Error", "__init__", "source", "lineno", "line", "args"]
  localsplusnames := #["self", "filename", "lineno", "line"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .STORE_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 32 }, { op := .STORE_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 48 }, { op := .STORE_ATTR, arg := 4 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 18 }, { op := .LOAD_FAST_BORROW, arg := 3 }, { op := .BUILD_TUPLE, arg := 3 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .STORE_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_MultilineContinuationError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_MultilineContinuationError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 rt9 rt10 rt11 rt12 rt13 : Rt) (g1 m4 self5 arg0 arg1 arg2 arg3 res6 call8 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_MultilineContinuationError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (∀ ctx, om.binaryOp ctx 6 (.str "Key without value continued with an indented line.\nfile: %r, line: %d\n%r") (.ref (rt3).heap.size) ({ rt3 with heap := (rt3).heap.push (.tuple [arg1, arg2, arg3].toArray) }) = .ok res6 rt7) →
    (methodParts (m4) (rt7) = .ok none (rt7)) →
    (isFunction (m4) (rt7) = .ok false (rt7)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, res6]) [] (rt7) = .ok call8 rt9) →
    (rt9.pendingExc = .null) →
    (∀ ctx, om.setAttr ctx (arg0) "source" (arg1) (rt9) = .ok () rt10) →
    (∀ ctx, om.setAttr ctx (arg0) "lineno" (arg2) (rt10) = .ok () rt11) →
    (∀ ctx, om.setAttr ctx (arg0) "line" (arg3) (rt11) = .ok () rt12) →
    (∀ ctx, om.setAttr ctx (arg0) "args" (.ref (rt12).heap.size) ({ rt12 with heap := (rt12).heap.push (.tuple [arg1, arg2, arg3].toArray) }) = .ok () rt13) →
    ∀ fuel : Nat, evalFrame P om (fuel + 25) f none rt = .ok (.none) { rt13 with pyRecursionRemaining := (rt13).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_MultilineContinuationError___init___wp : w2a_Lib_configparser_py_MultilineContinuationError___init___spec := by
  unfold w2a_Lib_configparser_py_MultilineContinuationError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_InvalidWriteError___init___code : Code :=
{
  name := "__init__"
  qualname := "InvalidWriteError.__init__"
  flags := 134217731
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.none]
  names := #["Error", "__init__"]
  localsplusnames := #["self", "msg"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_GLOBAL, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 1 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 7 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_InvalidWriteError___init___spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_InvalidWriteError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .error (.exc ev1) { r with rt := rt2 }) →
    ∀ fuel : Nat, evalFrame P om (fuel + 2) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 2 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 rt3 rt7 : Rt) (g1 m4 self5 arg0 arg1 call6 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_InvalidWriteError___init___code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } → loadGlobal e "Error" r = .ok g1 { r with rt := rt2 }) →
    (∀ ctx, om.getMethod ctx (g1) "__init__" (rt2) = .ok (m4, self5) rt3) →
    (methodParts (m4) (rt3) = .ok none (rt3)) →
    (isFunction (m4) (rt3) = .ok false (rt3)) →
    (∀ ctx, om.call ctx (m4) (withSelf (self5) [arg0, arg1]) [] (rt3) = .ok call6 rt7) →
    (rt7.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 9) f none rt = .ok (.none) { rt7 with pyRecursionRemaining := (rt7).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_InvalidWriteError___init___wp : w2a_Lib_configparser_py_InvalidWriteError___init___spec := by
  unfold w2a_Lib_configparser_py_InvalidWriteError___init___spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_BasicInterpolation_before_get_code : Code :=
{
  name := "before_get"
  qualname := "BasicInterpolation.before_get"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.int (1)]
  names := #["_interpolate_some", "join"]
  localsplusnames := #["self", "parser", "section", "option", "value", "defaults", "L"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 100 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 37 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_BasicInterpolation_before_get_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_BasicInterpolation_before_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_interpolate_some" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list [].toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 arg1 arg3 arg4 arg2 arg5 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_BasicInterpolation_before_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_interpolate_some" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list [].toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg3, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg4, arg2, arg5, Val.int 1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_BasicInterpolation_before_get_wp : w2a_Lib_configparser_py_BasicInterpolation_before_get_spec := by
  unfold w2a_Lib_configparser_py_BasicInterpolation_before_get_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_BasicInterpolation_before_set_code : Code :=
{
  name := "before_set"
  qualname := "BasicInterpolation.before_set"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "%%", .str "%", .str "invalid interpolation syntax in %r at position %d"]
  names := #["replace", "_KEYCRE", "sub", "ValueError", "find"]
  localsplusnames := #["self", "parser", "section", "option", "value", "tmp_value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_BasicInterpolation_before_set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_BasicInterpolation_before_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (arg4) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 rt14 rt16 rt17 rt21 rt23 rt25 rt27 : Rt) (arg4 m2 self3 call4 arg0 a7 m9 self10 call11 g15 m18 self19 call20 res22 call24 ev26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_BasicInterpolation_before_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (arg4) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "%%", .str ""]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_KEYCRE" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "sub" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "", call4]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call11) (.str "%") (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "ValueError" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getMethod ctx (call11) "find" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [.str "%"]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "invalid interpolation syntax in %r at position %d") (.ref (rt21).heap.size) ({ rt21 with heap := (rt21).heap.push (.tuple [arg4, call20].toArray) }) = .ok res22 rt23) →
    (methodParts (g15) (rt23) = .ok none (rt23)) →
    (isFunction (g15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call24) (Val.null) (rt25) = .error (.exc ev26) rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .error (.exc (ev26)) (excFinalRt P { f with instrPtr := 88 } (ev26) (rt27))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 rt14 : Rt) (arg4 m2 self3 call4 arg0 a7 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_BasicInterpolation_before_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (arg4) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "%%", .str ""]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_KEYCRE" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "sub" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "", call4]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call11) (.str "%") (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (arg4) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_BasicInterpolation_before_set_wp : w2a_Lib_configparser_py_BasicInterpolation_before_set_spec := by
  unfold w2a_Lib_configparser_py_BasicInterpolation_before_set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_ExtendedInterpolation_before_get_code : Code :=
{
  name := "before_get"
  qualname := "ExtendedInterpolation.before_get"
  flags := 134217731
  argcount := 6
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 7
  ncellvars := 0
  nfreevars := 0
  stacksize := 9
  consts := #[.int (1)]
  names := #["_interpolate_some", "join"]
  localsplusnames := #["self", "parser", "section", "option", "value", "defaults", "L"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_LIST, arg := 0 }, { op := .STORE_FAST, arg := 6 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 19 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 100 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 37 }, { op := .LOAD_SMALL_INT, arg := 1 }, { op := .CALL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_TOP, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_ATTR, arg := 3 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 6 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_ExtendedInterpolation_before_get_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_ExtendedInterpolation_before_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_interpolate_some" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list [].toArray) }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 5) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 5 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt10 : Rt) (arg0 m2 self3 arg1 arg3 arg4 arg2 arg5 call4 m7 self8 call9 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_ExtendedInterpolation_before_get_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    f.fast[2]? = some arg2 →
    f.fast[3]? = some arg3 →
    f.fast[4]? = some arg4 →
    f.fast[5]? = some arg5 →
    (6 < f.fast.size) →
    (∀ ctx, om.getMethod ctx (arg0) "_interpolate_some" ({ { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } with heap := ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.push (.list [].toArray) }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [arg1, arg3, .ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size, arg4, arg2, arg5, Val.int 1]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (∀ ctx, om.getMethod ctx (.str "") "join" (rt5) = .ok (m7, self8) rt6) →
    (methodParts (m7) (rt6) = .ok none (rt6)) →
    (isFunction (m7) (rt6) = .ok false (rt6)) →
    (∀ ctx, om.call ctx (m7) (withSelf (self8) [.ref ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }).heap.size]) [] (rt6) = .ok call9 rt10) →
    (rt10.pendingExc = .null) →
    ∀ fuel : Nat, evalFrame P om (fuel + 17) f none rt = .ok (call9) { rt10 with pyRecursionRemaining := (rt10).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_ExtendedInterpolation_before_get_wp : w2a_Lib_configparser_py_ExtendedInterpolation_before_get_spec := by
  unfold w2a_Lib_configparser_py_ExtendedInterpolation_before_get_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_ExtendedInterpolation_before_set_code : Code :=
{
  name := "before_set"
  qualname := "ExtendedInterpolation.before_set"
  flags := 134217731
  argcount := 5
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 6
  ncellvars := 0
  nfreevars := 0
  stacksize := 7
  consts := #[.str "$$", .str "$", .str "invalid interpolation syntax in %r at position %d"]
  names := #["replace", "_KEYCRE", "sub", "ValueError", "find"]
  localsplusnames := #["self", "parser", "section", "option", "value", "tmp_value"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .LOAD_ATTR, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_FAST_BORROW, arg := 0 }, { op := .LOAD_ATTR, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_ATTR, arg := 5 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_COMMON_CONSTANT, arg := 8 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CALL, arg := 2 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .STORE_FAST, arg := 5 }, { op := .LOAD_CONST, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 5 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .POP_JUMP_IF_FALSE, arg := 35 }, { op := .CACHE, arg := 0 }, { op := .NOT_TAKEN, arg := 0 }, { op := .LOAD_GLOBAL, arg := 7 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 2 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 69 }, { op := .LOAD_ATTR, arg := 9 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_CONST, arg := 1 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .BUILD_TUPLE, arg := 2 }, { op := .BINARY_OP, arg := 6 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CALL, arg := 1 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RAISE_VARARGS, arg := 1 }, { op := .LOAD_FAST_BORROW, arg := 4 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_ExtendedInterpolation_before_set_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg4 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_ExtendedInterpolation_before_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (arg4) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 rt14 rt16 rt17 rt21 rt23 rt25 rt27 : Rt) (arg4 m2 self3 call4 arg0 a7 m9 self10 call11 g15 m18 self19 call20 res22 call24 ev26 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_ExtendedInterpolation_before_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (arg4) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "$$", .str ""]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_KEYCRE" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "sub" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "", call4]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call11) (.str "$") (rt12) = .ok true rt14) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → r.rt = rt14 → loadGlobal e "ValueError" r = .ok g15 { r with rt := rt16 }) →
    (∀ ctx, om.getMethod ctx (call11) "find" (rt16) = .ok (m18, self19) rt17) →
    (methodParts (m18) (rt17) = .ok none (rt17)) →
    (isFunction (m18) (rt17) = .ok false (rt17)) →
    (∀ ctx, om.call ctx (m18) (withSelf (self19) [.str "$"]) [] (rt17) = .ok call20 rt21) →
    (rt21.pendingExc = .null) →
    (∀ ctx, om.binaryOp ctx 6 (.str "invalid interpolation syntax in %r at position %d") (.ref (rt21).heap.size) ({ rt21 with heap := (rt21).heap.push (.tuple [arg4, call20].toArray) }) = .ok res22 rt23) →
    (methodParts (g15) (rt23) = .ok none (rt23)) →
    (isFunction (g15) (rt23) = .ok false (rt23)) →
    (∀ ctx, om.call ctx (g15) (withSelf (.null) [res22]) [] (rt23) = .ok call24 rt25) →
    (rt25.pendingExc = .null) →
    (∀ ctx, doRaise om ctx (call24) (Val.null) (rt25) = .error (.exc ev26) rt27) →
    ∀ fuel : Nat, evalFrame P om (fuel + 29) f none rt = .error (.exc (ev26)) (excFinalRt P { f with instrPtr := 88 } (ev26) (rt27))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt5 rt6 rt8 rt12 rt14 : Rt) (arg4 m2 self3 call4 arg0 a7 m9 self10 call11 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_ExtendedInterpolation_before_set_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[4]? = some arg4 →
    (∀ ctx, om.getMethod ctx (arg4) "replace" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok (m2, self3) rt1) →
    (methodParts (m2) (rt1) = .ok none (rt1)) →
    (isFunction (m2) (rt1) = .ok false (rt1)) →
    (∀ ctx, om.call ctx (m2) (withSelf (self3) [.str "$$", .str ""]) [] (rt1) = .ok call4 rt5) →
    (rt5.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.getAttr ctx (arg0) "_KEYCRE" (rt5) = .ok a7 rt6) →
    (∀ ctx, om.getMethod ctx (a7) "sub" (rt6) = .ok (m9, self10) rt8) →
    (methodParts (m9) (rt8) = .ok none (rt8)) →
    (isFunction (m9) (rt8) = .ok false (rt8)) →
    (∀ ctx, om.call ctx (m9) (withSelf (self10) [.str "", call4]) [] (rt8) = .ok call11 rt12) →
    (rt12.pendingExc = .null) →
    (5 < f.fast.size) →
    (∀ ctx, om.contains ctx (call11) (.str "$") (rt12) = .ok false rt14) →
    ∀ fuel : Nat, evalFrame P om (fuel + 21) f none rt = .ok (arg4) { rt14 with pyRecursionRemaining := (rt14).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_ExtendedInterpolation_before_set_wp : w2a_Lib_configparser_py_ExtendedInterpolation_before_set_spec := by
  unfold w2a_Lib_configparser_py_ExtendedInterpolation_before_set_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def w2a_Lib_configparser_py_RawConfigParser_has_section_code : Code :=
{
  name := "has_section"
  qualname := "RawConfigParser.has_section"
  flags := 201326595
  argcount := 2
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 2
  ncellvars := 0
  nfreevars := 0
  stacksize := 2
  consts := #[.str "Indicate whether the named section is present in the configuration.\n\nThe DEFAULT section is not acknowledged.\n"]
  names := #["_sections"]
  localsplusnames := #["self", "section"]
  instrs := #[{ op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := 16 }, { op := .LOAD_ATTR, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CONTAINS_OP, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .RETURN_VALUE, arg := 0 }]
}

def w2a_Lib_configparser_py_RawConfigParser_has_section_spec : Prop :=
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt2 : Rt) (arg1 arg0 ev1 : Val),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_RawConfigParser_has_section_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_sections" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .error (.exc ev1) rt2) →
    ∀ fuel : Nat, evalFrame P om (fuel + 3) f none rt = .error (.exc (ev1)) (excFinalRt P { f with instrPtr := 3 } (ev1) (rt2))) ∧
  (∀ (P : Program) (om : ObjModel) (f : Frame) (rt : Rt) (rt1 rt4 : Rt) (arg1 arg0 a2 : Val) (in3 : Bool),
    P[0]? = some WPDemo.trampolineCode →
    P[f.code]? = some (w2a_Lib_configparser_py_RawConfigParser_has_section_code) →
    f.instrPtr = 0 →
    f.stack = [] →
    f.owner = .thread →
    0 < rt.pyRecursionRemaining →
    rt.pendingExc = .null →
    f.fast[0]? = some arg0 →
    f.fast[1]? = some arg1 →
    (∀ ctx, om.getAttr ctx (arg0) "_sections" ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) = .ok a2 rt1) →
    (∀ ctx, om.contains ctx (a2) (arg1) (rt1) = .ok in3 rt4) →
    ∀ fuel : Nat, evalFrame P om (fuel + 6) f none rt = .ok (.bool (((if in3 then 1 else 0) ^^^ 0) != 0)) { rt4 with pyRecursionRemaining := (rt4).pyRecursionRemaining + 1 })

theorem w2a_Lib_configparser_py_RawConfigParser_has_section_wp : w2a_Lib_configparser_py_RawConfigParser_has_section_spec := by
  unfold w2a_Lib_configparser_py_RawConfigParser_has_section_spec
  exact ⟨by intros; bytecode_wp,
   by intros; bytecode_wp⟩


def entries : List Entry := [
  { id := "bytecode-wp-w2a-Lib-fractions-py-Fraction---repr--"
    pyFile := "Lib/fractions.py"
    pyFns := ["Fraction.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=c2d9d65e2818faa6)."
    source := "Lib/fractions.py:Fraction.__repr__"
    status := .proven
    prop := ``w2a_Lib_fractions_py_Fraction___repr___spec
    thm := some ``w2a_Lib_fractions_py_Fraction___repr___wp },
  { id := "bytecode-wp-w2a-Lib-fractions-py-Fraction---copy--"
    pyFile := "Lib/fractions.py"
    pyFns := ["Fraction.__copy__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 1 paths, sha256=4ceff07b17232d0d)."
    source := "Lib/fractions.py:Fraction.__copy__"
    status := .proven
    prop := ``w2a_Lib_fractions_py_Fraction___copy___spec
    thm := some ``w2a_Lib_fractions_py_Fraction___copy___wp },
  { id := "bytecode-wp-w2a-Lib-fractions-py-Fraction---deepcopy--"
    pyFile := "Lib/fractions.py"
    pyFns := ["Fraction.__deepcopy__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 1 paths, sha256=4ceff07b17232d0d)."
    source := "Lib/fractions.py:Fraction.__deepcopy__"
    status := .proven
    prop := ``w2a_Lib_fractions_py_Fraction___deepcopy___spec
    thm := some ``w2a_Lib_fractions_py_Fraction___deepcopy___wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist---init--"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 1 paths, sha256=c7c472da454c1fd6)."
    source := "Lib/statistics.py:NormalDist.__init__"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist___init___spec
    thm := some ``w2a_Lib_statistics_py_NormalDist___init___wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist-cdf"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.cdf"]
    statement := "Certified bytecode WP with E37 blind external spec (7/8 non-trivial mutants killed, 3 paths, sha256=493c18b3c3a1cb37)."
    source := "Lib/statistics.py:NormalDist.cdf"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist_cdf_spec
    thm := some ``w2a_Lib_statistics_py_NormalDist_cdf_wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist-inv-cdf"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.inv_cdf"]
    statement := "Certified bytecode WP with E37 blind external spec (6/7 non-trivial mutants killed, 1 paths, sha256=3537d854cc5e4cdc)."
    source := "Lib/statistics.py:NormalDist.inv_cdf"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist_inv_cdf_spec
    thm := some ``w2a_Lib_statistics_py_NormalDist_inv_cdf_wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist-quantiles"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.quantiles"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 1 paths, sha256=9f47fce00688b289)."
    source := "Lib/statistics.py:NormalDist.quantiles"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist_quantiles_spec
    thm := some ``w2a_Lib_statistics_py_NormalDist_quantiles_wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist-zscore"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.zscore"]
    statement := "Certified bytecode WP with E37 blind external spec (4/5 non-trivial mutants killed, 3 paths, sha256=03efcae9a891c4cf)."
    source := "Lib/statistics.py:NormalDist.zscore"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist_zscore_spec
    thm := some ``w2a_Lib_statistics_py_NormalDist_zscore_wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist-variance"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.variance"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=200d58b6089bb0eb)."
    source := "Lib/statistics.py:NormalDist.variance"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist_variance_spec
    thm := some ``w2a_Lib_statistics_py_NormalDist_variance_wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist---mul--"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.__mul__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=fb5228eb4787947a)."
    source := "Lib/statistics.py:NormalDist.__mul__"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist___mul___spec
    thm := some ``w2a_Lib_statistics_py_NormalDist___mul___wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist---truediv--"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.__truediv__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=18f70032ddc5fbfc)."
    source := "Lib/statistics.py:NormalDist.__truediv__"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist___truediv___spec
    thm := some ``w2a_Lib_statistics_py_NormalDist___truediv___wp },
  { id := "bytecode-wp-w2a-Lib-statistics-py-NormalDist---repr--"
    pyFile := "Lib/statistics.py"
    pyFns := ["NormalDist.__repr__"]
    statement := "Certified bytecode WP with E37 blind external spec (3/3 non-trivial mutants killed, 2 paths, sha256=7308badb93f7bd42)."
    source := "Lib/statistics.py:NormalDist.__repr__"
    status := .proven
    prop := ``w2a_Lib_statistics_py_NormalDist___repr___spec
    thm := some ``w2a_Lib_statistics_py_NormalDist___repr___wp },
  { id := "bytecode-wp-w2a-Lib-functools-py-partialmethod---isabstractmethod--"
    pyFile := "Lib/functools.py"
    pyFns := ["partialmethod.__isabstractmethod__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=12253d7fe226cea6)."
    source := "Lib/functools.py:partialmethod.__isabstractmethod__"
    status := .proven
    prop := ``w2a_Lib_functools_py_partialmethod___isabstractmethod___spec
    thm := some ``w2a_Lib_functools_py_partialmethod___isabstractmethod___wp },
  { id := "bytecode-wp-w2a-Lib-functools-py-singledispatchmethod---isabstractmethod--"
    pyFile := "Lib/functools.py"
    pyFns := ["singledispatchmethod.__isabstractmethod__"]
    statement := "Certified bytecode WP with E37 blind external spec (2/2 non-trivial mutants killed, 2 paths, sha256=12253d7fe226cea6)."
    source := "Lib/functools.py:singledispatchmethod.__isabstractmethod__"
    status := .proven
    prop := ``w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___spec
    thm := some ``w2a_Lib_functools_py_singledispatchmethod___isabstractmethod___wp },
  { id := "bytecode-wp-w2a-Lib-collections---init---py-Counter-fromkeys"
    pyFile := "Lib/collections/__init__.py"
    pyFns := ["Counter.fromkeys"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=abd76ced0282ccaf)."
    source := "Lib/collections/__init__.py:Counter.fromkeys"
    status := .proven
    prop := ``w2a_Lib_collections___init___py_Counter_fromkeys_spec
    thm := some ``w2a_Lib_collections___init___py_Counter_fromkeys_wp },
  { id := "bytecode-wp-w2a-Lib-string---init---py-capwords"
    pyFile := "Lib/string/__init__.py"
    pyFns := ["capwords"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=ff3084ef34c80556)."
    source := "Lib/string/__init__.py:capwords"
    status := .proven
    prop := ``w2a_Lib_string___init___py_capwords_spec
    thm := some ``w2a_Lib_string___init___py_capwords_wp },
  { id := "bytecode-wp-w2a-Lib-string---init---py-Formatter-vformat"
    pyFile := "Lib/string/__init__.py"
    pyFns := ["Formatter.vformat"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=5ee957d084d7863e)."
    source := "Lib/string/__init__.py:Formatter.vformat"
    status := .proven
    prop := ``w2a_Lib_string___init___py_Formatter_vformat_spec
    thm := some ``w2a_Lib_string___init___py_Formatter_vformat_wp },
  { id := "bytecode-wp-w2a-Lib-string---init---py-Formatter-get-value"
    pyFile := "Lib/string/__init__.py"
    pyFns := ["Formatter.get_value"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 3 paths, sha256=61406eb6fe9d2f65)."
    source := "Lib/string/__init__.py:Formatter.get_value"
    status := .proven
    prop := ``w2a_Lib_string___init___py_Formatter_get_value_spec
    thm := some ``w2a_Lib_string___init___py_Formatter_get_value_wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-NoSectionError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["NoSectionError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=6527db174223c719)."
    source := "Lib/configparser.py:NoSectionError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_NoSectionError___init___spec
    thm := some ``w2a_Lib_configparser_py_NoSectionError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-NoOptionError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["NoOptionError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=6beb95af09e2a12f)."
    source := "Lib/configparser.py:NoOptionError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_NoOptionError___init___spec
    thm := some ``w2a_Lib_configparser_py_NoOptionError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-InterpolationMissingOptionError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["InterpolationMissingOptionError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=007cd14fda7d0ee2)."
    source := "Lib/configparser.py:InterpolationMissingOptionError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_InterpolationMissingOptionError___init___spec
    thm := some ``w2a_Lib_configparser_py_InterpolationMissingOptionError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-InterpolationDepthError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["InterpolationDepthError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=690448329de06b90)."
    source := "Lib/configparser.py:InterpolationDepthError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_InterpolationDepthError___init___spec
    thm := some ``w2a_Lib_configparser_py_InterpolationDepthError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-MissingSectionHeaderError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["MissingSectionHeaderError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=1f88f4841309d95b)."
    source := "Lib/configparser.py:MissingSectionHeaderError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_MissingSectionHeaderError___init___spec
    thm := some ``w2a_Lib_configparser_py_MissingSectionHeaderError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-MultilineContinuationError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["MultilineContinuationError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=1f88f4841309d95b)."
    source := "Lib/configparser.py:MultilineContinuationError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_MultilineContinuationError___init___spec
    thm := some ``w2a_Lib_configparser_py_MultilineContinuationError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-InvalidWriteError---init--"
    pyFile := "Lib/configparser.py"
    pyFns := ["InvalidWriteError.__init__"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=e2d722ba8bda656d)."
    source := "Lib/configparser.py:InvalidWriteError.__init__"
    status := .proven
    prop := ``w2a_Lib_configparser_py_InvalidWriteError___init___spec
    thm := some ``w2a_Lib_configparser_py_InvalidWriteError___init___wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-BasicInterpolation-before-get"
    pyFile := "Lib/configparser.py"
    pyFns := ["BasicInterpolation.before_get"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=44d430ec88794a0b)."
    source := "Lib/configparser.py:BasicInterpolation.before_get"
    status := .proven
    prop := ``w2a_Lib_configparser_py_BasicInterpolation_before_get_spec
    thm := some ``w2a_Lib_configparser_py_BasicInterpolation_before_get_wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-BasicInterpolation-before-set"
    pyFile := "Lib/configparser.py"
    pyFns := ["BasicInterpolation.before_set"]
    statement := "Certified bytecode WP with E37 blind external spec (6/10 non-trivial mutants killed, 3 paths, sha256=af1ff86b0f9e2747)."
    source := "Lib/configparser.py:BasicInterpolation.before_set"
    status := .proven
    prop := ``w2a_Lib_configparser_py_BasicInterpolation_before_set_spec
    thm := some ``w2a_Lib_configparser_py_BasicInterpolation_before_set_wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-ExtendedInterpolation-before-get"
    pyFile := "Lib/configparser.py"
    pyFns := ["ExtendedInterpolation.before_get"]
    statement := "Certified bytecode WP with E37 blind external spec (1/2 non-trivial mutants killed, 2 paths, sha256=44d430ec88794a0b)."
    source := "Lib/configparser.py:ExtendedInterpolation.before_get"
    status := .proven
    prop := ``w2a_Lib_configparser_py_ExtendedInterpolation_before_get_spec
    thm := some ``w2a_Lib_configparser_py_ExtendedInterpolation_before_get_wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-ExtendedInterpolation-before-set"
    pyFile := "Lib/configparser.py"
    pyFns := ["ExtendedInterpolation.before_set"]
    statement := "Certified bytecode WP with E37 blind external spec (6/10 non-trivial mutants killed, 3 paths, sha256=af1ff86b0f9e2747)."
    source := "Lib/configparser.py:ExtendedInterpolation.before_set"
    status := .proven
    prop := ``w2a_Lib_configparser_py_ExtendedInterpolation_before_set_spec
    thm := some ``w2a_Lib_configparser_py_ExtendedInterpolation_before_set_wp },
  { id := "bytecode-wp-w2a-Lib-configparser-py-RawConfigParser-has-section"
    pyFile := "Lib/configparser.py"
    pyFns := ["RawConfigParser.has_section"]
    statement := "Certified bytecode WP with E37 blind external spec (1/1 non-trivial mutants killed, 2 paths, sha256=8b6950c386fb0ad7)."
    source := "Lib/configparser.py:RawConfigParser.has_section"
    status := .proven
    prop := ``w2a_Lib_configparser_py_RawConfigParser_has_section_spec
    thm := some ``w2a_Lib_configparser_py_RawConfigParser_has_section_wp }
]

end PyLean.Bytecode.Wave2a
