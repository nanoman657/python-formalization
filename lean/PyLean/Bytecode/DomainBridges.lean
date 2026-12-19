import PyLean.Registry
import PyLean.Bytecode.WPDemo
import PyLean.Bytecode.WPTactic

/-!
Phase 3 concrete domain bridges for `PyLean.Bytecode`:
connects abstract `ObjModel` hypotheses (`om.binaryOp`, `evalCompareOp`) from the
certified bytecode WP theorems in `PyLean.Bytecode.WPDemo` to concrete Lean integer
semantics (`Nat.land`, `Nat.lor`, `BEq`), pinning real CPython 3.15.2 behavior rather
than only control flow.
-/

namespace PyLean.Bytecode.DomainBridges

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Bytecode.WPDemoData
open PyLean.Bytecode.WPDemo

/-- Predicate asserting that `om.binaryOp` implements concrete CPython bitwise AND
(`op = 1`, `NB_AND`) on non-negative `int` operands without modifying runtime state. -/
def ConcreteNatAnd (om : ObjModel) : Prop :=
  ∀ ctx (a b : Nat) (rt : Rt),
    om.binaryOp ctx 1 (.int a) (.int b) rt = .ok (.int (a &&& b)) rt

/-- Predicate asserting that `evalCompareOp om` implements concrete CPython `==`
(`op = 72`, `Py_EQ` shifted by `4` with `cmp` flags) on non-negative `int` operands
without modifying runtime state. -/
def ConcreteNatEq (om : ObjModel) : Prop :=
  ∀ ctx (a b : Nat) (rt : Rt),
    evalCompareOp om ctx 72 (.int a) (.int b) rt = .ok (.bool (a == b)) rt

/-- Concrete bridge for `Lib/stat.py:S_IMODE(mode)`:
when `om.binaryOp` implements concrete bitwise AND, executing the extracted
CPython 3.15.2 bytecode for `S_IMODE` on `.int mode` returns `.int (mode &&& 4095)`
and preserves the runtime state. -/
theorem stat_S_IMODE_concrete (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (mode : Nat)
    (hand : ConcreteNatAnd om)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some stat_S_IMODE_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some (.int mode)) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt = .ok (.int ↑(mode &&& 4095)) rt := by
  intro fuel
  have h := stat_S_IMODE_wp P om f rt
    { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
    (.int mode) (.int ↑(mode &&& 4095)) htr hc hptr hstk hown hrec hpend hf0
    (fun ctx => by
      simpa using hand ctx mode 4095 { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    fuel
  have hsub : rt.pyRecursionRemaining - 1 + 1 = rt.pyRecursionRemaining := by omega
  have hrt : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } : Rt) = rt := by
    cases rt; simp only [hsub]
  simpa [hrt] using h

/-- Concrete bridge for `Lib/stat.py:S_IFMT(mode)`:
when `om.binaryOp` implements concrete bitwise AND, executing the extracted
CPython 3.15.2 bytecode for `S_IFMT` on `.int mode` returns `.int (mode &&& 61440)`
and preserves the runtime state. -/
theorem stat_S_IFMT_concrete (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (mode : Nat)
    (hand : ConcreteNatAnd om)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some stat_S_IFMT_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some (.int mode)) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt = .ok (.int ↑(mode &&& 61440)) rt := by
  intro fuel
  have h := stat_S_IFMT_wp P om f rt
    { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
    (.int mode) (.int ↑(mode &&& 61440)) htr hc hptr hstk hown hrec hpend hf0
    (fun ctx => by
      simpa using hand ctx mode 61440 { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    fuel
  have hsub : rt.pyRecursionRemaining - 1 + 1 = rt.pyRecursionRemaining := by omega
  have hrt : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } : Rt) = rt := by
    cases rt; simp only [hsub]
  simpa [hrt] using h

/-- Inter-procedural concrete bridge for `Lib/stat.py:S_ISDIR(mode)`:
connects the bytecode call `S_ISDIR(mode) -> S_IFMT(mode) == S_IFDIR` to the exact
concrete boolean `(mode &&& 61440) == sIfdir`. -/
theorem stat_S_ISDIR_concrete (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (fa : Addr) (fn : FuncObj) (mode sIfdir : Nat)
    (hand : ConcreteNatAnd om)
    (heq : ConcreteNatEq om)
    (htr : P[0]? = some trampolineCode)
    (hcDir : P[f.code]? = some stat_S_ISDIR_code)
    (hcFmt : P[fn.code]? = some stat_S_IFMT_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 1 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some (.int mode))
    (hgFmt : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "S_IFMT" r = .ok (.ref fa) r)
    (hfn : rt.heap[fa]? = some (.func fn))
    (hgDir : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 + 1 } →
      loadGlobal e "S_IFDIR" r = .ok (.int sIfdir) r) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 13) f none rt =
        .ok (.bool ((mode &&& 61440) == sIfdir)) rt := by
  intro fuel
  have h := stat_S_ISDIR_wp P om f rt
    { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 }
    { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 + 1 }
    fa fn (.int mode) (.int ↑(mode &&& 61440)) (.int sIfdir)
    (.bool ((mode &&& 61440) == sIfdir))
    htr hcDir hcFmt hptr hstk hown hrec hpend hf0 hgFmt hfn
    (fun ctx => by
      simpa using hand ctx mode 61440 { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 })
    hgDir
    (fun ctx => by
      simpa using heq ctx (mode &&& 61440) sIfdir
        { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 + 1 })
    fuel
  have hsub : rt.pyRecursionRemaining - 2 + 1 + 1 = rt.pyRecursionRemaining := by omega
  have hrt : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 2 + 1 + 1 } : Rt) = rt := by
    cases rt; simp only [hsub]
  simpa [hrt] using h

/-- Concrete algebraic invariant for `Lib/stat.py` masks:
`S_IMODE` (`0o7777 = 4095`) and `S_IFMT` (`0o170000 = 61440`) are bitwise disjoint
for every non-negative mode. -/
theorem stat_imode_ifmt_disjoint (mode : Nat) :
    (mode &&& 4095) &&& (mode &&& 61440) = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_and, Nat.zero_testBit]
  have hmask : ((4095 : Nat).testBit i && (61440 : Nat).testBit i) = false := by
    by_cases hi : i < 16
    · revert hi
      have : ∀ j < 16, ((4095 : Nat).testBit j && (61440 : Nat).testBit j) = false := by decide
      exact this i
    · have hge : 4095 < 2 ^ i := by
        have h1 : 2 ^ 16 ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (by omega)
        omega
      rw [Nat.testBit_lt_two_pow hge]
      rfl
  cases mode.testBit i <;> cases h1 : (4095 : Nat).testBit i <;> cases h2 : (61440 : Nat).testBit i <;>
    simp_all

/-- Concrete algebraic invariant for `Lib/stat.py` masks:
`(S_IMODE mode) | (S_IFMT mode) = mode & 0o177777` (`65535`). -/
theorem stat_imode_ifmt_union (mode : Nat) :
    (mode &&& 4095) ||| (mode &&& 61440) = mode &&& 65535 := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_or, Nat.testBit_and]
  have hmask : ((4095 : Nat).testBit i || (61440 : Nat).testBit i) = (65535 : Nat).testBit i := by
    by_cases hi : i < 16
    · revert hi
      have : ∀ j < 16, ((4095 : Nat).testBit j || (61440 : Nat).testBit j) = (65535 : Nat).testBit j := by decide
      exact this i
    · have hge1 : 4095 < 2 ^ i := by
        have h1 : 2 ^ 16 ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (by omega)
        omega
      have hge2 : 61440 < 2 ^ i := by
        have h1 : 2 ^ 16 ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (by omega)
        omega
      have hge3 : 65535 < 2 ^ i := by
        have h1 : 2 ^ 16 ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (by omega)
        omega
      rw [Nat.testBit_lt_two_pow hge1, Nat.testBit_lt_two_pow hge2, Nat.testBit_lt_two_pow hge3]
      rfl
  cases mode.testBit i <;> simp [hmask]

/-- Registered `Prop` specification bundling the concrete `stat` domain bridges and mask invariants. -/
def StatConcreteBridgeSpec : Prop :=
  (∀ P om f rt (mode : Nat),
    ConcreteNatAnd om →
    P[0]? = some trampolineCode →
    P[f.code]? = some stat_S_IMODE_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some (.int mode) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt = .ok (.int ↑(mode &&& 4095)) rt) ∧
  (∀ P om f rt (mode : Nat),
    ConcreteNatAnd om →
    P[0]? = some trampolineCode →
    P[f.code]? = some stat_S_IFMT_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some (.int mode) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 6) f none rt = .ok (.int ↑(mode &&& 61440)) rt) ∧
  (∀ mode : Nat, (mode &&& 4095) &&& (mode &&& 61440) = 0) ∧
  (∀ mode : Nat, (mode &&& 4095) ||| (mode &&& 61440) = mode &&& 65535)

theorem statConcreteBridgeSpec_proven : StatConcreteBridgeSpec :=
  ⟨stat_S_IMODE_concrete, stat_S_IFMT_concrete, stat_imode_ifmt_disjoint, stat_imode_ifmt_union⟩

/-! ## Concrete f-string domain bridges (E38 survivors: `HTTPError.__str__`, `zipimporter.__repr__`) -/

/-- Exact CPython 3.15.2 bytecode for `Lib/urllib/error.py:HTTPError.__str__`:
`return f'HTTP Error {self.code}: {self.msg}'`. -/
def httpError_str_code : Code :=
{
  name := "__str__"
  qualname := "HTTPError.__str__"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 4
  consts := #[.str "HTTP Error ", .str ": "]
  names := #["code", "msg"]
  localsplusnames := #["self"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_CONST, arg := 0 },
    { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .LOAD_ATTR, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CONVERT_VALUE, arg := 1 },
    { op := .FORMAT_SIMPLE, arg := 0 },
    { op := .LOAD_CONST, arg := 1 },
    { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .LOAD_ATTR, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CONVERT_VALUE, arg := 1 },
    { op := .FORMAT_SIMPLE, arg := 0 },
    { op := .BUILD_STRING, arg := 4 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
}

/-- Concrete domain bridge for `Lib/urllib/error.py:HTTPError.__str__`:
executing the extracted CPython 3.15.2 bytecode produces the exact formatted string
`"HTTP Error " ++ codeStr ++ ": " ++ msgStr` and preserves runtime state. -/
theorem httpError_str_concrete (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (selfV codeV msgV : Val) (codeStr msgStr : String)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some httpError_str_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some selfV)
    (hcode : ∀ ctx, om.getAttr ctx selfV "code" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok codeV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hcodeStr : ∀ ctx, om.str ctx codeV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str codeStr) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hmsg : ∀ ctx, om.getAttr ctx selfV "msg" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok msgV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hmsgStr : ∀ ctx, om.str ctx msgV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str msgStr) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 14) f none rt =
        .ok (.str ("HTTP Error " ++ codeStr ++ ": " ++ msgStr)) rt := by
  intro fuel
  have h :
      evalFrame P om (fuel + 14) f none rt =
        .ok (.str (String.join ([Val.str "HTTP Error ", Val.str codeStr, Val.str ": ", Val.str msgStr].map
          fun | .str sv => sv | _ => "")))
          { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } := by
    bytecode_wp
  have hsub : rt.pyRecursionRemaining - 1 + 1 = rt.pyRecursionRemaining := by omega
  have hrt : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } : Rt) = rt := by
    cases rt; simp only [hsub]
  have hstr :
      String.join ([Val.str "HTTP Error ", Val.str codeStr, Val.str ": ", Val.str msgStr].map
        fun | .str sv => sv | _ => "") = "HTTP Error " ++ codeStr ++ ": " ++ msgStr := by
    simp [String.join, String.append_assoc]
  rw [hrt, hstr] at h
  exact h

/-- Exact CPython 3.15.2 bytecode for `Lib/zipimport.py:zipimporter.__repr__`:
`return f'<zipimporter object "{self.archive}{path_sep}{self.prefix}">'`. -/
def zipimporter_repr_code : Code :=
{
  name := "__repr__"
  qualname := "zipimporter.__repr__"
  flags := 3
  argcount := 1
  posonlyargcount := 0
  kwonlyargcount := 0
  nlocalsplus := 1
  ncellvars := 0
  nfreevars := 0
  stacksize := 5
  consts := #[.str "<zipimporter object \"", .str "\">"]
  names := #["archive", "path_sep", "prefix"]
  localsplusnames := #["self"]
  instrs := #[
    { op := .RESUME, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .LOAD_CONST, arg := 0 },
    { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .LOAD_ATTR, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .FORMAT_SIMPLE, arg := 0 },
    { op := .LOAD_GLOBAL, arg := 2 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .FORMAT_SIMPLE, arg := 0 },
    { op := .LOAD_FAST_BORROW, arg := 0 },
    { op := .LOAD_ATTR, arg := 4 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 }, { op := .CACHE, arg := 0 },
    { op := .FORMAT_SIMPLE, arg := 0 },
    { op := .LOAD_CONST, arg := 1 },
    { op := .BUILD_STRING, arg := 5 },
    { op := .RETURN_VALUE, arg := 0 }
  ]
}

/-- Concrete domain bridge for `Lib/zipimport.py:zipimporter.__repr__`:
executing the extracted CPython 3.15.2 bytecode produces the exact formatted string
`"<zipimporter object \"" ++ archive ++ sep ++ prefix ++ "\">"` and preserves runtime state. -/
theorem zipimporter_repr_concrete (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (selfV : Val) (archive sep prefixStr : String)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some zipimporter_repr_code)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some selfV)
    (harch : ∀ ctx, om.getAttr ctx selfV "archive" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str archive) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })
    (hsep : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "path_sep" r = .ok (.str sep) r)
    (hpref : ∀ ctx, om.getAttr ctx selfV "prefix" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str prefixStr) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 14) f none rt =
        .ok (.str ("<zipimporter object \"" ++ archive ++ sep ++ prefixStr ++ "\">")) rt := by
  intro fuel
  have h :
      evalFrame P om (fuel + 14) f none rt =
        .ok (.str (String.join ([Val.str "<zipimporter object \"", Val.str archive, Val.str sep,
          Val.str prefixStr, Val.str "\">"].map fun | .str sv => sv | _ => "")))
          { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } := by
    bytecode_wp
  have hsub : rt.pyRecursionRemaining - 1 + 1 = rt.pyRecursionRemaining := by omega
  have hrt : ({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } : Rt) = rt := by
    cases rt; simp only [hsub]
  have hstr :
      String.join ([Val.str "<zipimporter object \"", Val.str archive, Val.str sep,
        Val.str prefixStr, Val.str "\">"].map fun | .str sv => sv | _ => "") =
        "<zipimporter object \"" ++ archive ++ sep ++ prefixStr ++ "\">" := by
    simp [String.join, String.append_assoc]
  rw [hrt, hstr] at h
  exact h

/-- Registered `Prop` specification bundling the concrete f-string domain bridges for
E38 survivors `HTTPError.__str__` and `zipimporter.__repr__`. -/
def FStringDomainBridgeSpec : Prop :=
  (∀ P om f rt selfV codeV msgV codeStr msgStr,
    P[0]? = some trampolineCode →
    P[f.code]? = some httpError_str_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some selfV →
    (∀ ctx, om.getAttr ctx selfV "code" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok codeV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) →
    (∀ ctx, om.str ctx codeV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str codeStr) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) →
    (∀ ctx, om.getAttr ctx selfV "msg" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok msgV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) →
    (∀ ctx, om.str ctx msgV { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str msgStr) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 14) f none rt =
        .ok (.str ("HTTP Error " ++ codeStr ++ ": " ++ msgStr)) rt) ∧
  (∀ P om f rt selfV archive sep prefixStr,
    P[0]? = some trampolineCode →
    P[f.code]? = some zipimporter_repr_code →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some selfV →
    (∀ ctx, om.getAttr ctx selfV "archive" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str archive) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "path_sep" r = .ok (.str sep) r) →
    (∀ ctx, om.getAttr ctx selfV "prefix" { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } =
      .ok (.str prefixStr) { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 14) f none rt =
        .ok (.str ("<zipimporter object \"" ++ archive ++ sep ++ prefixStr ++ "\">")) rt)

theorem fStringDomainBridgeSpec_proven : FStringDomainBridgeSpec :=
  ⟨httpError_str_concrete, zipimporter_repr_concrete⟩

def entries : List Entry := [
  { id := "bytecode-wp-phase3-stat-concrete-bridge"
    pyFile := "Lib/stat.py"
    pyFns := ["S_IMODE", "S_IFMT"]
    statement := "Concrete domain bridge: given exact int bitwise-AND semantics, Lib/stat.py S_IMODE and S_IFMT bytecode compute mode & 0o7777 and mode & 0o170000 with disjoint masks whose OR is mode & 0o177777."
    source := "Lib/stat.py:S_IMODE, S_IFMT (Phase 3 concrete bridge)"
    status := .proven
    prop := ``StatConcreteBridgeSpec
    thm := some ``statConcreteBridgeSpec_proven },
  { id := "bytecode-wp-e38-fstring-concrete-bridge"
    pyFile := "Lib/urllib/error.py"
    pyFns := ["HTTPError.__str__"]
    statement := "Concrete f-string domain bridge: extracted CPython 3.15.2 bytecode for HTTPError.__str__ and zipimporter.__repr__ (CONVERT_VALUE, FORMAT_SIMPLE, BUILD_STRING) compute exact formatted strings, discharged mechanically by bytecode_wp."
    source := "Lib/urllib/error.py:HTTPError.__str__, Lib/zipimport.py:zipimporter.__repr__"
    status := .proven
    prop := ``FStringDomainBridgeSpec
    thm := some ``fStringDomainBridgeSpec_proven }
]

end PyLean.Bytecode.DomainBridges
