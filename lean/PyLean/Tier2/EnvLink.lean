import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics

/-!
PyLean.Tier2.EnvLink — Gap 6 Part A (C Call-Environment Linking & Parametricity).

Proves once and for all that `PyLean.CWP.Semantics` (`evalExpr`, `execStmt`,
`runCFunc`) is parametric in the subset of callees actually referenced by a
function, supports compositional multi-function linking (`linkCEnv`), and
models the highest-frequency inline CPython 3.15.2 runtime primitives (`primCEnv`).
-/

namespace PyLean.Tier2.EnvLink

open PyLean.Registry
open PyLean.CWP

/-- A collection of named C function definitions available for linking. -/
abbrev CProg := List (String × CFunc)

/-- Look up a C function by name in a linked program. -/
def lookupCFunc (prog : CProg) (fn : String) : Option CFunc :=
  match prog with
  | [] => none
  | (n, f) :: rest => if n = fn then some f else lookupCFunc rest fn

/-- Fuel-bounded recursive linker lifting `CProg` definitions into a `CCallEnv`. -/
def linkCEnv (prog : CProg) (base : CCallEnv) : Nat → CCallEnv
  | 0 => base
  | depth + 1 => fun fn args h =>
      match lookupCFunc prog fn with
      | some f =>
          let st := execStmt (linkCEnv prog base depth) (CState.init f.params args h) f.body
          (st.ret.getD .void, st.heap)
      | none => base fn args h

@[simp] theorem linkCEnv_zero (prog : CProg) (base : CCallEnv) :
    linkCEnv prog base 0 = base := rfl

theorem linkCEnv_call_eq (prog : CProg) (base : CCallEnv) (depth : Nat)
    (fn : String) (f : CFunc) (args : List CVal) (h : CHeap)
    (hf : lookupCFunc prog fn = some f) :
    linkCEnv prog base (depth + 1) fn args h =
      let st := runCFunc f args h (linkCEnv prog base depth)
      (st.ret.getD .void, st.heap) := by
  simp [linkCEnv, runCFunc, hf]

theorem linkCEnv_miss_eq (prog : CProg) (base : CCallEnv) (depth : Nat)
    (fn : String) (args : List CVal) (h : CHeap)
    (hf : lookupCFunc prog fn = none) :
    linkCEnv prog base (depth + 1) fn args h = base fn args h := by
  simp [linkCEnv, hf]

/-! ### Static Callee Extraction & Environment Agreement -/

mutual
def exprCallees : CExpr → List String
  | .int _ | .bool _ | .null | .void | .str _ | .var _ => []
  | .field b _ => exprCallees b
  | .index b i => exprCallees b ++ exprCallees i
  | .unop _ e => exprCallees e
  | .binop _ l r => exprCallees l ++ exprCallees r
  | .ite c t e => exprCallees c ++ exprCallees t ++ exprCallees e
  | .call fn args => fn :: exprListCallees args
  | .opaque _ args => exprListCallees args

def exprListCallees : List CExpr → List String
  | [] => []
  | e :: es => exprCallees e ++ exprListCallees es
end

mutual
def stmtCallees : CStmt → List String
  | .nop => []
  | .seq a b => stmtCallees a ++ stmtCallees b
  | .assignLocal _ e => exprCallees e
  | .assignField b _ e => exprCallees b ++ exprCallees e
  | .assignIndex b i e => exprCallees b ++ exprCallees i ++ exprCallees e
  | .ifElse c t e => exprCallees c ++ stmtCallees t ++ stmtCallees e
  | .whileLoop _ c body => exprCallees c ++ stmtCallees body
  | .switch c cases dflt => exprCallees c ++ casesCallees cases ++ stmtCallees dflt
  | .ret e => exprCallees e
  | .callAssign _ fn args => fn :: exprListCallees args
  | .exprStmt e => exprCallees e
  | .guardNull e r => exprCallees e ++ exprCallees r

def casesCallees : List (Int × CStmt) → List String
  | [] => []
  | (_, b) :: rest => stmtCallees b ++ casesCallees rest
end

def EnvAgreesOn (env1 env2 : CCallEnv) (fns : List String) : Prop :=
  ∀ fn, fn ∈ fns → ∀ args h, env1 fn args h = env2 fn args h

theorem EnvAgreesOn.mono {env1 env2 : CCallEnv} {xs ys : List String}
    (h : EnvAgreesOn env1 env2 ys) (hsub : ∀ x, x ∈ xs → x ∈ ys) :
    EnvAgreesOn env1 env2 xs :=
  fun fn hmem => h fn (hsub fn hmem)

theorem EnvAgreesOn.left {env1 env2 : CCallEnv} {xs ys : List String}
    (h : EnvAgreesOn env1 env2 (xs ++ ys)) : EnvAgreesOn env1 env2 xs :=
  h.mono (fun _ hx => List.mem_append_left ys hx)

theorem EnvAgreesOn.right {env1 env2 : CCallEnv} {xs ys : List String}
    (h : EnvAgreesOn env1 env2 (xs ++ ys)) : EnvAgreesOn env1 env2 ys :=
  h.mono (fun _ hx => List.mem_append_right xs hx)

theorem EnvAgreesOn.tail {env1 env2 : CCallEnv} {x : String} {xs : List String}
    (h : EnvAgreesOn env1 env2 (x :: xs)) : EnvAgreesOn env1 env2 xs :=
  h.mono (fun _ hx => List.mem_cons_of_mem x hx)

/-! ### Parametricity / Congruence Theorems -/

mutual
theorem evalExpr_env_congr (env1 env2 : CCallEnv) (loc : String → CVal) (h : CHeap) :
    ∀ e : CExpr, EnvAgreesOn env1 env2 (exprCallees e) →
      evalExpr env1 loc h e = evalExpr env2 loc h e
  | .int _, _ | .bool _, _ | .null, _ | .void, _ | .str _, _ | .var _, _ => rfl
  | .field b f, hag => by
      simp only [exprCallees] at hag
      simp only [evalExpr, evalExpr_env_congr env1 env2 loc h b hag]
  | .index b i, hag => by
      simp only [exprCallees] at hag
      have hb := evalExpr_env_congr env1 env2 loc h b hag.left
      simp only [evalExpr, hb]
      rw [evalExpr_env_congr env1 env2 loc (evalExpr env2 loc h b).2 i hag.right]
  | .unop op e, hag => by
      simp only [exprCallees] at hag
      simp only [evalExpr, evalExpr_env_congr env1 env2 loc h e hag]
  | .binop op l r, hag => by
      simp only [exprCallees] at hag
      have hl := evalExpr_env_congr env1 env2 loc h l hag.left
      simp only [evalExpr, hl]
      rw [evalExpr_env_congr env1 env2 loc (evalExpr env2 loc h l).2 r hag.right]
  | .ite c t e, hag => by
      simp only [exprCallees, List.append_assoc] at hag
      have hc := evalExpr_env_congr env1 env2 loc h c hag.left
      simp only [evalExpr, hc]
      split
      · exact evalExpr_env_congr env1 env2 loc (evalExpr env2 loc h c).2 t hag.right.left
      · exact evalExpr_env_congr env1 env2 loc (evalExpr env2 loc h c).2 e hag.right.right
  | .call fn args, hag => by
      simp only [exprCallees] at hag
      have ha := evalExprList_env_congr env1 env2 loc h args hag.tail
      simp only [evalExpr, ha]
      exact hag fn (by simp) _ _
  | .opaque _ args, hag => by
      simp only [exprCallees] at hag
      simp only [evalExpr, evalExprList_env_congr env1 env2 loc h args hag]

theorem evalExprList_env_congr (env1 env2 : CCallEnv) (loc : String → CVal) (h : CHeap) :
    ∀ es : List CExpr, EnvAgreesOn env1 env2 (exprListCallees es) →
      evalExprList env1 loc h es = evalExprList env2 loc h es
  | [], _ => rfl
  | e :: es, hag => by
      simp only [exprListCallees] at hag
      have he := evalExpr_env_congr env1 env2 loc h e hag.left
      simp only [evalExprList, he]
      rw [evalExprList_env_congr env1 env2 loc (evalExpr env2 loc h e).2 es hag.right]
end

theorem findSwitchCase_mem_callees (v : Int) (cases : List (Int × CStmt)) (dflt : CStmt) :
    ∀ x, x ∈ stmtCallees (findSwitchCase v cases dflt) →
      x ∈ casesCallees cases ++ stmtCallees dflt := by
  induction cases with
  | nil => simp [findSwitchCase, casesCallees]
  | cons hd tl ih =>
      intro x hx
      simp only [findSwitchCase] at hx
      simp only [casesCallees, List.append_assoc]
      split at hx
      · exact List.mem_append_left _ hx
      · exact List.mem_append_right _ (ih x hx)

theorem execStmt_env_congr (env1 env2 : CCallEnv) :
    ∀ (s : CStmt) (st : CState), EnvAgreesOn env1 env2 (stmtCallees s) →
      execStmt env1 st s = execStmt env2 st s
  | .nop, _, _ => by simp [execStmt]
  | .seq a b, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have ha := execStmt_env_congr env1 env2 a st hag.left
        rw [ha]
        split
        · rfl
        · exact execStmt_env_congr env1 env2 b _ hag.right
  | .assignLocal x e, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp [hret, evalExpr_env_congr env1 env2 st.locals st.heap e hag]
  | .assignField b f e, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have hb := evalExpr_env_congr env1 env2 st.locals st.heap b hag.left
        rw [hb]
        rw [evalExpr_env_congr env1 env2 st.locals (evalExpr env2 st.locals st.heap b).2 e hag.right]
  | .assignIndex b i e, st, hag => by
      simp only [stmtCallees, List.append_assoc] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have hb := evalExpr_env_congr env1 env2 st.locals st.heap b hag.left
        rw [hb]
        have hi := evalExpr_env_congr env1 env2 st.locals (evalExpr env2 st.locals st.heap b).2 i hag.right.left
        rw [hi]
        rw [evalExpr_env_congr env1 env2 st.locals _ e hag.right.right]
  | .ifElse c t e, st, hag => by
      simp only [stmtCallees, List.append_assoc] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have hc := evalExpr_env_congr env1 env2 st.locals st.heap c hag.left
        rw [hc]
        split
        · exact execStmt_env_congr env1 env2 t _ hag.right.left
        · exact execStmt_env_congr env1 env2 e _ hag.right.right
  | .whileLoop 0 _ _, st, _ => by simp [execStmt]
  | .whileLoop (n + 1) c body, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have hc := evalExpr_env_congr env1 env2 st.locals st.heap c hag.left
        rw [hc]
        split
        · have hb := execStmt_env_congr env1 env2 body { st with heap := (evalExpr env2 st.locals st.heap c).2 } hag.right
          rw [hb]
          split
          · rfl
          · exact execStmt_env_congr env1 env2 (.whileLoop n c body) _ (by simpa [stmtCallees] using hag)
        · rfl
  | .switch c cases dflt, st, hag => by
      simp only [stmtCallees, List.append_assoc] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have hc := evalExpr_env_congr env1 env2 st.locals st.heap c hag.left
        rw [hc]
        split
        · exact execStmt_env_congr env1 env2 (findSwitchCase _ cases dflt) _
            (hag.right.mono (findSwitchCase_mem_callees _ cases dflt))
        · exact execStmt_env_congr env1 env2 dflt _ hag.right.right
  | .ret e, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp [hret, evalExpr_env_congr env1 env2 st.locals st.heap e hag]
  | .callAssign lhs fn args, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have ha := evalExpr_env_congr env1 env2 st.locals st.heap (.call fn args) (by simpa [exprCallees] using hag)
        simp [ha]
  | .exprStmt e, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp [hret, evalExpr_env_congr env1 env2 st.locals st.heap e hag]
  | .guardNull e r, st, hag => by
      simp only [stmtCallees] at hag
      unfold execStmt
      by_cases hret : st.ret.isSome
      · simp [hret]
      · simp only [hret, Bool.false_eq_true, ↓reduceIte]
        have he := evalExpr_env_congr env1 env2 st.locals st.heap e hag.left
        rw [he]
        split
        · rw [evalExpr_env_congr env1 env2 st.locals _ r hag.right]
        · rfl
termination_by s => s.cost
decreasing_by
  · simp [CStmt.cost]; omega
  · simp [CStmt.cost]; omega
  · simp [CStmt.cost]; omega
  · simp [CStmt.cost]; omega
  · simp only [CStmt.cost, Nat.succ_mul]; omega
  · simp only [CStmt.cost, Nat.succ_mul]; omega
  · simp only [CStmt.cost]; have := cost_findSwitchCase_le ‹Int› cases dflt; omega
  · simp only [CStmt.cost]; omega

theorem runCFunc_env_congr (env1 env2 : CCallEnv) (f : CFunc) (args : List CVal) (h : CHeap)
    (hag : EnvAgreesOn env1 env2 (stmtCallees f.body)) :
    runCFunc f args h env1 = runCFunc f args h env2 :=
  execStmt_env_congr env1 env2 f.body (CState.init f.params args h) hag

/-! ### Compositional Caller-Callee Linking Theorems -/

theorem runCFunc_compose_callAssign (prog : CProg) (base : CCallEnv) (depth : Nat)
    (st : CState) (lhs fn : String) (args : List CExpr) (callee : CFunc)
    (hret : st.ret = none) (hf : lookupCFunc prog fn = some callee) :
    execStmt (linkCEnv prog base (depth + 1)) st (.callAssign lhs fn args) =
      let (vs, h1) := evalExprList (linkCEnv prog base (depth + 1)) st.locals st.heap args
      let cst := runCFunc callee vs h1 (linkCEnv prog base depth)
      { st with locals := fun y => if y = lhs then cst.ret.getD .void else st.locals y
                heap := cst.heap } := by
  simp [execStmt, evalExpr, hret, linkCEnv, runCFunc, hf]

theorem runCFunc_compose_retCall (prog : CProg) (base : CCallEnv) (depth : Nat)
    (st : CState) (fn : String) (args : List CExpr) (callee : CFunc)
    (hret : st.ret = none) (hf : lookupCFunc prog fn = some callee) :
    execStmt (linkCEnv prog base (depth + 1)) st (.ret (.call fn args)) =
      let (vs, h1) := evalExprList (linkCEnv prog base (depth + 1)) st.locals st.heap args
      let cst := runCFunc callee vs h1 (linkCEnv prog base depth)
      { st with heap := cst.heap, ret := some (cst.ret.getD .void) } := by
  simp [execStmt, evalExpr, hret, linkCEnv, runCFunc, hf]

/-! ### Top Inline CPython 3.15.2 Runtime Primitives (`primCEnv`) -/

/-- Extended environment adding the highest-frequency inline CPython 3.15.2 helpers
(`_Py_TYPE_impl`, `_Py_IS_TYPE_impl`, `PyType_HasFeature`, `_PyThreadState_GET`, etc.). -/
def primCEnv (base : CCallEnv := defaultCEnv) (fn : String) (args : List CVal) (h : CHeap) :
    CVal × CHeap :=
  match fn, args with
  | "_Py_TYPE_impl", [.ptr o] => (h.fields o "__type__", h)
  | "_Py_IS_TYPE_impl", [.ptr o, t] => (.bool (h.fields o "__type__" == t), h)
  | "_Py_SET_TYPE", [.ptr o, t] => (.void, h.setField o "__type__" t)
  | "_Py_SIZE_impl", [.ptr o] => (h.fields o "__size__", h)
  | "_Py_SET_SIZE", [.ptr o, s] => (.void, h.setField o "__size__" s)
  | "_Py_REFCNT_impl", [.ptr o] => (.int (h.refcnt o), h)
  | "PyType_HasFeature", [.ptr t, .int flag] =>
      match h.fields t "tp_flags" with
      | .int flags =>
          if flags ≥ 0 ∧ flag ≥ 0 then (.bool ((flags.toNat &&& flag.toNat) != 0), h)
          else (.opaque "PyType_HasFeature" [.ptr t, .int flag], h)
      | _ => (.opaque "PyType_HasFeature" [.ptr t, .int flag], h)
  | "_PyThreadState_GET", [] => (.ptr 0, h)
  | "_PyInterpreterState_GET", [] => (.ptr 0, h)
  | "_Py_IsNone", [x] => (.bool (x == .opaque "Py_None" []), h)
  | "_Py_IsTrue", [x] => (.bool (x == .bool true || x == .opaque "Py_True" []), h)
  | "_Py_IsFalse", [x] => (.bool (x == .bool false || x == .opaque "Py_False" []), h)
  | "_Py_None", [] => (.opaque "Py_None" [], h)
  | "Py_IncRef", [.ptr o] => (.void, h.incRef o)
  | "Py_DecRef", [.ptr o] => (.void, h.decRef o)
  | _, _ => base fn args h

@[simp] theorem primCEnv_Py_TYPE_impl (base : CCallEnv) (o : Nat) (h : CHeap) :
    primCEnv base "_Py_TYPE_impl" [.ptr o] h = (h.fields o "__type__", h) := rfl

@[simp] theorem primCEnv_Py_IS_TYPE_impl (base : CCallEnv) (o : Nat) (t : CVal) (h : CHeap) :
    primCEnv base "_Py_IS_TYPE_impl" [.ptr o, t] h = (.bool (h.fields o "__type__" == t), h) := rfl

@[simp] theorem primCEnv_Py_SIZE_impl (base : CCallEnv) (o : Nat) (h : CHeap) :
    primCEnv base "_Py_SIZE_impl" [.ptr o] h = (h.fields o "__size__", h) := rfl

@[simp] theorem primCEnv_Py_REFCNT_impl (base : CCallEnv) (o : Nat) (h : CHeap) :
    primCEnv base "_Py_REFCNT_impl" [.ptr o] h = (.int (h.refcnt o), h) := rfl

@[simp] theorem primCEnv_PyThreadState_GET (base : CCallEnv) (h : CHeap) :
    primCEnv base "_PyThreadState_GET" [] h = (.ptr 0, h) := rfl

@[simp] theorem primCEnv_PyInterpreterState_GET (base : CCallEnv) (h : CHeap) :
    primCEnv base "_PyInterpreterState_GET" [] h = (.ptr 0, h) := rfl

theorem primCEnv_PyType_HasFeature (base : CCallEnv) (t : Nat) (flags flag : Int) (h : CHeap)
    (ht : h.fields t "tp_flags" = .int flags) (hf1 : flags ≥ 0) (hf2 : flag ≥ 0) :
    primCEnv base "PyType_HasFeature" [.ptr t, .int flag] h =
      (.bool ((flags.toNat &&& flag.toNat) != 0), h) := by
  simp [primCEnv, ht, hf1, hf2]

/-! ### Registered Gap 6a Properties -/

def envCongr_spec : Prop :=
  ∀ (env1 env2 : CCallEnv) (f : CFunc) (args : List CVal) (h : CHeap),
    EnvAgreesOn env1 env2 (stmtCallees f.body) →
    runCFunc f args h env1 = runCFunc f args h env2
theorem envCongr_thm : envCongr_spec := runCFunc_env_congr

def linkCompose_spec : Prop :=
  ∀ (prog : CProg) (base : CCallEnv) (depth : Nat)
    (st : CState) (lhs fn : String) (args : List CExpr) (callee : CFunc),
    st.ret = none → lookupCFunc prog fn = some callee →
    execStmt (linkCEnv prog base (depth + 1)) st (.callAssign lhs fn args) =
      let (vs, h1) := evalExprList (linkCEnv prog base (depth + 1)) st.locals st.heap args
      let cst := runCFunc callee vs h1 (linkCEnv prog base depth)
      { st with locals := fun y => if y = lhs then cst.ret.getD .void else st.locals y
                heap := cst.heap }
theorem linkCompose_thm : linkCompose_spec := runCFunc_compose_callAssign

def primTypeFeature_spec : Prop :=
  ∀ (base : CCallEnv) (t : Nat) (flags flag : Int) (h : CHeap),
    h.fields t "tp_flags" = .int flags → flags ≥ 0 → flag ≥ 0 →
    primCEnv base "PyType_HasFeature" [.ptr t, .int flag] h =
      (.bool ((flags.toNat &&& flag.toNat) != 0), h)
theorem primTypeFeature_thm : primTypeFeature_spec := primCEnv_PyType_HasFeature

def entries : List Entry := [
  { id := "t2-envlink-run-congr"
    pyFile := "Objects/abstract.c"
    pyFns := ["runCFunc_env_congr"]
    statement := "runCFunc is parametric in CCallEnv agreement over stmtCallees f.body"
    source := "lean/PyLean/Tier2/EnvLink.lean"
    status := .proven
    prop := ``envCongr_spec
    thm := some ``envCongr_thm },
  { id := "t2-envlink-compose-callassign"
    pyFile := "Objects/abstract.c"
    pyFns := ["linkCEnv"]
    statement := "Compositional callAssign reduction through linked CProg environment"
    source := "lean/PyLean/Tier2/EnvLink.lean"
    status := .proven
    prop := ``linkCompose_spec
    thm := some ``linkCompose_thm },
  { id := "t2-envlink-type-has-feature"
    pyFile := "Include/object.h"
    pyFns := ["PyType_HasFeature"]
    statement := "primCEnv evaluates PyType_HasFeature exactly via bitwise AND on tp_flags"
    source := "lean/PyLean/Tier2/EnvLink.lean"
    status := .proven
    prop := ``primTypeFeature_spec
    thm := some ``primTypeFeature_thm }
]

end PyLean.Tier2.EnvLink
