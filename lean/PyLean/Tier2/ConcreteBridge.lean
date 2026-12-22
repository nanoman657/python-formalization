import PyLean.Registry
import PyLean.Bytecode.LawfulBuiltin
import PyLean.Bytecode.WP
import PyLean.Bytecode.WPTactic

/-!
PyLean.Tier2.ConcreteBridge — Gap 5 ($O(1)$ Concrete `ObjModel` Bridge).

Reuses the already-proven `PyLean.Bytecode.lawfulBuiltin_proven` theorem for
`Proto.builtinOM P` to eliminate abstract `om : ObjModel` hypotheses in one shot
and provide `@[t2_bridge_simp]` lemmas plus the `t2_bridge` tactic.
-/

namespace PyLean.Tier2.ConcreteBridge

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- The concrete CPython 3.15.2 `ObjModel` reused directly from `Proto.builtinOM`. -/
abbrev concreteOM (P : Program) : ObjModel := Proto.builtinOM P

/-- `concreteOM P` satisfies every `Lawful` slot contract (zero new axioms). -/
theorem concreteOM_lawful (P : Program) : Lawful (concreteOM P) :=
  lawfulBuiltin_proven P

/-! ### Concrete Slot Evaluation Lemmas (`concreteOM P`) -/

@[simp] theorem concrete_isTrue_bool (P : Program) (ctx : Ctx) (b : Bool) (rt : Rt) :
    (concreteOM P).isTrue ctx (.bool b) rt = .ok b rt :=
  (concreteOM_lawful P).true_bool ctx b rt

@[simp] theorem concrete_isTrue_int (P : Program) (ctx : Ctx) (i : Int) (rt : Rt) :
    (concreteOM P).isTrue ctx (.int i) rt = .ok (i != 0) rt :=
  (concreteOM_lawful P).true_int ctx i rt

@[simp] theorem concrete_isTrue_none (P : Program) (ctx : Ctx) (rt : Rt) :
    (concreteOM P).isTrue ctx .none rt = .ok false rt :=
  (concreteOM_lawful P).true_none ctx rt

@[simp] theorem concrete_isTrue_str (P : Program) (ctx : Ctx) (s : String) (rt : Rt) :
    (concreteOM P).isTrue ctx (.str s) rt = .ok (s != "") rt :=
  (concreteOM_lawful P).true_str ctx s rt

theorem concrete_isTrue_list (P : Program) (ctx : Ctx) (a : Addr) (items : Array Val) (rt : Rt)
    (h : rt.heap[a]? = some (.list items)) :
    (concreteOM P).isTrue ctx (.ref a) rt = .ok (items.size != 0) rt :=
  (concreteOM_lawful P).true_list ctx a items rt h

@[simp] theorem concrete_binaryOp_add_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 0 (.int a) (.int b) rt = .ok (.int (a + b)) rt :=
  (concreteOM_lawful P).add_int ctx 0 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_iadd_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 13 (.int a) (.int b) rt = .ok (.int (a + b)) rt :=
  (concreteOM_lawful P).add_int ctx 13 a b rt (Or.inr rfl)

@[simp] theorem concrete_binaryOp_sub_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 10 (.int a) (.int b) rt = .ok (.int (a - b)) rt :=
  (concreteOM_lawful P).sub_int ctx 10 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_isub_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 23 (.int a) (.int b) rt = .ok (.int (a - b)) rt :=
  (concreteOM_lawful P).sub_int ctx 23 a b rt (Or.inr rfl)

@[simp] theorem concrete_binaryOp_mul_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 5 (.int a) (.int b) rt = .ok (.int (a * b)) rt :=
  (concreteOM_lawful P).mul_int ctx 5 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_imul_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 18 (.int a) (.int b) rt = .ok (.int (a * b)) rt :=
  (concreteOM_lawful P).mul_int ctx 18 a b rt (Or.inr rfl)

@[simp] theorem concrete_binaryOp_and_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 1 (.int a) (.int b) rt = .ok (.int (intAnd a b)) rt :=
  (concreteOM_lawful P).and_int ctx 1 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_iand_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 14 (.int a) (.int b) rt = .ok (.int (intAnd a b)) rt :=
  (concreteOM_lawful P).and_int ctx 14 a b rt (Or.inr rfl)

@[simp] theorem concrete_binaryOp_or_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 7 (.int a) (.int b) rt = .ok (.int (intOr a b)) rt :=
  (concreteOM_lawful P).or_int ctx 7 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_ior_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 20 (.int a) (.int b) rt = .ok (.int (intOr a b)) rt :=
  (concreteOM_lawful P).or_int ctx 20 a b rt (Or.inr rfl)

@[simp] theorem concrete_binaryOp_xor_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 12 (.int a) (.int b) rt = .ok (.int (intXor a b)) rt :=
  (concreteOM_lawful P).xor_int ctx 12 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_ixor_int (P : Program) (ctx : Ctx) (a b : Int) (rt : Rt) :
    (concreteOM P).binaryOp ctx 25 (.int a) (.int b) rt = .ok (.int (intXor a b)) rt :=
  (concreteOM_lawful P).xor_int ctx 25 a b rt (Or.inr rfl)

@[simp] theorem concrete_binaryOp_add_str (P : Program) (ctx : Ctx) (a b : String) (rt : Rt) :
    (concreteOM P).binaryOp ctx 0 (.str a) (.str b) rt = .ok (.str (a ++ b)) rt :=
  (concreteOM_lawful P).add_str ctx 0 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_add_float (P : Program) (ctx : Ctx) (a b : UInt64) (rt : Rt) :
    (concreteOM P).binaryOp ctx 0 (.float a) (.float b) rt = .ok (.float (fadd a b)) rt :=
  (concreteOM_lawful P).add_float ctx 0 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_sub_float (P : Program) (ctx : Ctx) (a b : UInt64) (rt : Rt) :
    (concreteOM P).binaryOp ctx 10 (.float a) (.float b) rt = .ok (.float (fsub a b)) rt :=
  (concreteOM_lawful P).sub_float ctx 10 a b rt (Or.inl rfl)

@[simp] theorem concrete_binaryOp_mul_float (P : Program) (ctx : Ctx) (a b : UInt64) (rt : Rt) :
    (concreteOM P).binaryOp ctx 5 (.float a) (.float b) rt = .ok (.float (fmul a b)) rt :=
  (concreteOM_lawful P).mul_float ctx 5 a b rt (Or.inl rfl)

@[simp] theorem concrete_neg_int (P : Program) (ctx : Ctx) (a : Int) (rt : Rt) :
    (concreteOM P).negative ctx (.int a) rt = .ok (.int (-a)) rt :=
  (concreteOM_lawful P).neg_int ctx a rt

@[simp] theorem concrete_invert_int (P : Program) (ctx : Ctx) (a : Int) (rt : Rt) :
    (concreteOM P).invert ctx (.int a) rt = .ok (.int (-a - 1)) rt :=
  (concreteOM_lawful P).invert_int ctx a rt

theorem concrete_richCompare_int (P : Program) (ctx : Ctx) (a b : Int) (op : Nat) (rt : Rt)
    (hop : op < 6) :
    (concreteOM P).richCompare ctx (.int a) (.int b) op rt =
      .ok (.bool (cmpTable op a b)) rt := by
  have h := (concreteOM_lawful P).cmp_int ctx a b op rt hop
  rw [h]
  have hop6 : op = 0 ∨ op = 1 ∨ op = 2 ∨ op = 3 ∨ op = 4 ∨ op = 5 := by omega
  rcases hop6 with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [cmpTable] <;>
    first
    | rfl
    | (by_cases hab : a = b <;> simp [hab])
    | (by_cases hlt : a < b <;> simp [hlt, Int.le_iff_lt_or_eq, Int.not_lt])
    | (congr 3; omega)

theorem concrete_evalCompareOp_int (P : Program) (ctx : Ctx) (arg : Nat) (a b : Int) (rt : Rt)
    (hop : arg >>> 5 < 6) :
    evalCompareOp (concreteOM P) ctx arg (.int a) (.int b) rt =
      .ok (.bool (cmpTable (arg >>> 5) a b)) rt := by
  unfold evalCompareOp
  simp only [bind, EStateM.bind, pure]
  rw [concrete_richCompare_int P ctx a b (arg >>> 5) rt hop]
  by_cases hflag : (arg &&& 16 != 0) = true
  · simp [hflag, EStateM.bind, EStateM.pure]
  · simp [hflag, EStateM.pure]

@[simp] theorem concrete_richCompare_str_eq (P : Program) (ctx : Ctx) (a b : String) (rt : Rt) :
    (concreteOM P).richCompare ctx (.str a) (.str b) 2 rt = .ok (.bool (decide (a = b))) rt :=
  (concreteOM_lawful P).cmp_str ctx a b rt

@[simp] theorem concrete_richCompare_str_ne (P : Program) (ctx : Ctx) (a b : String) (rt : Rt) :
    (concreteOM P).richCompare ctx (.str a) (.str b) 3 rt = .ok (.bool (decide (a ≠ b))) rt :=
  (concreteOM_lawful P).cmp_str_ne ctx a b rt

theorem concrete_evalCompareOp_str_eq (P : Program) (ctx : Ctx) (arg : Nat) (a b : String) (rt : Rt)
    (hop : arg >>> 5 = 2) :
    evalCompareOp (concreteOM P) ctx arg (.str a) (.str b) rt =
      .ok (.bool (decide (a = b))) rt := by
  unfold evalCompareOp
  simp only [bind, EStateM.bind, pure]
  rw [hop, concrete_richCompare_str_eq]
  by_cases hflag : (arg &&& 16 != 0) = true
  · simp [hflag, EStateM.bind, EStateM.pure]
  · simp [hflag, EStateM.pure]

theorem concrete_evalCompareOp_str_ne (P : Program) (ctx : Ctx) (arg : Nat) (a b : String) (rt : Rt)
    (hop : arg >>> 5 = 3) :
    evalCompareOp (concreteOM P) ctx arg (.str a) (.str b) rt =
      .ok (.bool (decide (a ≠ b))) rt := by
  unfold evalCompareOp
  simp only [bind, EStateM.bind, pure]
  rw [hop, concrete_richCompare_str_ne]
  by_cases hflag : (arg &&& 16 != 0) = true
  · simp [hflag, EStateM.bind, EStateM.pure]
  · simp [hflag, EStateM.pure]

theorem concrete_getItem_list (P : Program) (ctx : Ctx) (a : Addr) (items : Array Val)
    (i : Nat) (v : Val) (rt : Rt) (h : rt.heap[a]? = some (.list items))
    (hv : items[i]? = some v) (hb : (i : Int) ≤ PyLean.ssizeMax) :
    (concreteOM P).getItem ctx (.ref a) (.int i) rt = .ok v rt :=
  (concreteOM_lawful P).list_item ctx a items i v rt h hv hb

theorem concrete_getItem_tuple (P : Program) (ctx : Ctx) (a : Addr) (items : Array Val)
    (i : Nat) (v : Val) (rt : Rt) (h : rt.heap[a]? = some (.tuple items))
    (hv : items[i]? = some v) (hb : (i : Int) ≤ PyLean.ssizeMax) :
    (concreteOM P).getItem ctx (.ref a) (.int i) rt = .ok v rt :=
  (concreteOM_lawful P).tuple_item ctx a items i v rt h hv hb

theorem concrete_getItem_str (P : Program) (ctx : Ctx) (s : String) (i : Nat) (c : Char) (rt : Rt)
    (hc : s.toList[i]? = some c) (hb : (i : Int) ≤ PyLean.ssizeMax) :
    (concreteOM P).getItem ctx (.str s) (.int i) rt = .ok (.str (String.singleton c)) rt :=
  (concreteOM_lawful P).str_item ctx s i c rt hc hb

theorem concrete_store_list (P : Program) (ctx : Ctx) (a : Addr) (items : Array Val)
    (i : Int) (v : Val) (rt : Rt) (h : rt.heap[a]? = some (.list items))
    (h0 : 0 ≤ (if i < 0 then i + items.size else i))
    (hlt : (if i < 0 then i + items.size else i) < items.size)
    (hb1 : PyLean.ssizeMin ≤ i) (hb2 : i ≤ PyLean.ssizeMax) :
    (concreteOM P).setItem ctx (.ref a) (.int i) v rt = .ok ()
      { rt with heap := (rt.heap.setIfInBounds a
          (.list (items.setIfInBounds (if i < 0 then i + items.size else i).toNat v))) } :=
  (concreteOM_lawful P).store_list ctx a items i v rt h h0 hlt hb1 hb2

/-! ### Reusable `t2_bridge` Tactic -/

/-- Discharge concrete `ObjModel` hypotheses automatically using `concreteOM_lawful`. -/
macro "t2_bridge" : tactic => `(tactic|
  (intro _
   try simp only [concrete_isTrue_bool, concrete_isTrue_int, concrete_isTrue_none,
                  concrete_isTrue_str, concrete_binaryOp_add_int, concrete_binaryOp_iadd_int,
                  concrete_binaryOp_sub_int, concrete_binaryOp_isub_int,
                  concrete_binaryOp_mul_int, concrete_binaryOp_imul_int,
                  concrete_binaryOp_and_int, concrete_binaryOp_iand_int,
                  concrete_binaryOp_or_int, concrete_binaryOp_ior_int,
                  concrete_binaryOp_xor_int, concrete_binaryOp_ixor_int,
                  concrete_binaryOp_add_str, concrete_binaryOp_add_float,
                  concrete_binaryOp_sub_float, concrete_binaryOp_mul_float,
                  concrete_neg_int, concrete_invert_int,
                  concrete_richCompare_str_eq, concrete_richCompare_str_ne]
   first
   | rfl
   | (exact concrete_evalCompareOp_int _ _ _ _ _ _ (by decide))
   | (exact concrete_evalCompareOp_str_eq _ _ _ _ _ _ (by decide))
   | (exact concrete_evalCompareOp_str_ne _ _ _ _ _ _ (by decide))
   | (exact concrete_richCompare_int _ _ _ _ _ _ (by decide))
   | omega
   | decide))

/-! ### Registered Core Bridge Properties -/

def concreteLawful_spec : Prop := ∀ P : Program, Lawful (concreteOM P)
theorem concreteLawful_thm : concreteLawful_spec := concreteOM_lawful

def concreteEvalCompareInt_spec : Prop :=
  ∀ (P : Program) (ctx : Ctx) (arg : Nat) (a b : Int) (rt : Rt),
    arg >>> 5 < 6 →
    evalCompareOp (concreteOM P) ctx arg (.int a) (.int b) rt =
      .ok (.bool (cmpTable (arg >>> 5) a b)) rt
theorem concreteEvalCompareInt_thm : concreteEvalCompareInt_spec := concrete_evalCompareOp_int

def concreteEvalCompareStrEq_spec : Prop :=
  ∀ (P : Program) (ctx : Ctx) (arg : Nat) (a b : String) (rt : Rt),
    arg >>> 5 = 2 →
    evalCompareOp (concreteOM P) ctx arg (.str a) (.str b) rt =
      .ok (.bool (decide (a = b))) rt
theorem concreteEvalCompareStrEq_thm : concreteEvalCompareStrEq_spec := concrete_evalCompareOp_str_eq

def entries : List Entry := [
  { id := "t2-bridge-concrete-lawful"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_Add", "PyObject_RichCompare", "PyObject_IsTrue"]
    statement := "Proto.builtinOM satisfies every Lawful builtin slot contract for all programs P"
    source := "lean/PyLean/Tier2/ConcreteBridge.lean:24"
    status := .proven
    prop := ``concreteLawful_spec
    thm := some ``concreteLawful_thm },
  { id := "t2-bridge-concrete-cmp-int"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_richcompare"]
    statement := "evalCompareOp on concreteOM P computes exact cmpTable integer comparisons for all 6 ops"
    source := "lean/PyLean/Tier2/ConcreteBridge.lean:126"
    status := .proven
    prop := ``concreteEvalCompareInt_spec
    thm := some ``concreteEvalCompareInt_thm },
  { id := "t2-bridge-concrete-cmp-str-eq"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_compare_eq"]
    statement := "evalCompareOp on concreteOM P computes exact string equality"
    source := "lean/PyLean/Tier2/ConcreteBridge.lean:142"
    status := .proven
    prop := ``concreteEvalCompareStrEq_spec
    thm := some ``concreteEvalCompareStrEq_thm }
]

end PyLean.Tier2.ConcreteBridge
