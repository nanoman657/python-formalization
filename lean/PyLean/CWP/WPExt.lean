import PyLean.CWP.WP
import PyLean.CWP.WPTactic

/-!
PyLean.CWP.WPExt — Extended named projection/update/switch helpers, missing
`defaultCEnv` lemmas, and `c_wp_ext` tactic.

Lives in its own module so `CWave1..18` do not need to be rebuilt.
-/

namespace PyLean.CWP

/-! ### Named Projection / Update / Switch Helpers -/

def fieldVal (h : CHeap) (bv : CVal) (f : String) : CVal :=
  match bv with
  | .ptr o => h.fields o f
  | _ => .opaque s!"field:{f}" [bv]

def indexVal (h : CHeap) (bv iv : CVal) : CVal :=
  match bv, iv with
  | .ptr o, .int k => h.arr o k
  | _, _ => .opaque "index" [bv, iv]

def setFieldVal (h : CHeap) (bv : CVal) (f : String) (v : CVal) : CHeap :=
  match bv with
  | .ptr o => h.setField o f v
  | _ => h

def setIndexVal (h : CHeap) (bv iv v : CVal) : CHeap :=
  match bv, iv with
  | .ptr o, .int k => h.setArr o k v
  | _, _ => h

def caseKeys : List (Int × CStmt) → List Int
  | [] => []
  | (k, _) :: r => k :: caseKeys r

def switchStep (env : CCallEnv) (st : CState) (cv : CVal)
    (cases : List (Int × CStmt)) (dflt : CStmt) : CState :=
  match cv with
  | .int k => execStmt env st (findSwitchCase k cases dflt)
  | _ => execStmt env st dflt

/-! ### Helper Reduction Lemmas -/

@[c_wp_simp] theorem fieldVal_ptr (h : CHeap) (o : Nat) (f : String) :
    fieldVal h (.ptr o) f = h.fields o f := rfl

@[c_wp_simp] theorem indexVal_ptr_int (h : CHeap) (o : Nat) (k : Int) :
    indexVal h (.ptr o) (.int k) = h.arr o k := rfl

@[c_wp_simp] theorem setFieldVal_ptr (h : CHeap) (o : Nat) (f : String) (v : CVal) :
    setFieldVal h (.ptr o) f v = h.setField o f v := rfl

@[c_wp_simp] theorem setIndexVal_ptr_int (h : CHeap) (o : Nat) (k : Int) (v : CVal) :
    setIndexVal h (.ptr o) (.int k) v = h.setArr o k v := rfl

@[c_wp_simp] theorem caseKeys_nil : caseKeys [] = [] := rfl

@[c_wp_simp] theorem caseKeys_cons (k : Int) (b : CStmt) (r : List (Int × CStmt)) :
    caseKeys ((k, b) :: r) = k :: caseKeys r := rfl

@[c_wp_simp] theorem findSwitchCase_nil (v : Int) (dflt : CStmt) :
    findSwitchCase v [] dflt = dflt := rfl

@[c_wp_simp] theorem findSwitchCase_cons (v k : Int) (b : CStmt) (rest : List (Int × CStmt)) (dflt : CStmt) :
    findSwitchCase v ((k, b) :: rest) dflt = if v == k then b else findSwitchCase v rest dflt := rfl

@[c_wp_simp] theorem switchStep_int (env : CCallEnv) (st : CState) (k : Int)
    (cases : List (Int × CStmt)) (dflt : CStmt) :
    switchStep env st (.int k) cases dflt = execStmt env st (findSwitchCase k cases dflt) := rfl

theorem findSwitchCase_of_not_mem (k : Int) (cases : List (Int × CStmt)) (dflt : CStmt)
    (hno : ∀ j ∈ caseKeys cases, k ≠ j) :
    findSwitchCase k cases dflt = dflt := by
  induction cases with
  | nil => rfl
  | cons hd tl ih =>
    rcases hd with ⟨j, b⟩
    have hj : k ≠ j := hno j (by simp [caseKeys])
    have htl : ∀ m ∈ caseKeys tl, k ≠ m := fun m hm => hno m (by simp [caseKeys, hm])
    simp only [findSwitchCase]
    have hbeq : (k == j) = false := by
      cases h : (k == j) with
      | false => rfl
      | true => exact absurd (eq_of_beq h) hj
    rw [hbeq]
    exact ih htl

@[c_wp_simp] theorem switchStep_of_not_mem (env : CCallEnv) (st : CState) (cv : CVal)
    (cases : List (Int × CStmt)) (dflt : CStmt)
    (hno : ∀ k ∈ caseKeys cases, cv ≠ .int k) :
    switchStep env st cv cases dflt = execStmt env st dflt := by
  cases cv with
  | int k =>
    simp only [switchStep]
    rw [findSwitchCase_of_not_mem k cases dflt (fun j hj heq => hno j hj (by rw [heq]))]
  | _ => rfl

/-! ### Extended Expression / Statement Equation Lemmas (no inline `match`) -/

@[c_wp_simp high] theorem evalExpr_field_ext (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b : CExpr) (f : String) :
    evalExpr env loc h (.field b f) =
      (let (bv, h1) := evalExpr env loc h b; (fieldVal h1 bv f, h1)) := by
  simp only [evalExpr, fieldVal]
  cases evalExpr env loc h b with
  | mk bv h1 => cases bv <;> rfl

@[c_wp_simp high] theorem evalExpr_index_ext (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b i : CExpr) :
    evalExpr env loc h (.index b i) =
      (let (bv, h1) := evalExpr env loc h b; let (iv, h2) := evalExpr env loc h1 i; (indexVal h2 bv iv, h2)) := by
  simp only [evalExpr, indexVal]
  cases evalExpr env loc h b with
  | mk bv h1 => cases evalExpr env loc h1 i with
    | mk iv h2 => cases bv <;> cases iv <;> rfl

@[c_wp_simp high] theorem execStmt_assignField_ext (env : CCallEnv) (st : CState) (b : CExpr) (f : String) (e : CExpr) :
    execStmt env st (.assignField b f e) =
      (if st.ret.isSome then st else
       let (bv, h1) := evalExpr env st.locals st.heap b
       let (v, h2) := evalExpr env st.locals h1 e
       { st with heap := setFieldVal h2 bv f v }) := by
  simp only [execStmt, setFieldVal]
  by_cases hr : st.ret.isSome = true
  · simp [hr]
  · simp only [hr, Bool.false_eq_true, ↓reduceIte]
    cases evalExpr env st.locals st.heap b with
    | mk bv h1 => cases evalExpr env st.locals h1 e with
      | mk v h2 => cases bv <;> rfl

@[c_wp_simp high] theorem execStmt_assignIndex_ext (env : CCallEnv) (st : CState) (b i e : CExpr) :
    execStmt env st (.assignIndex b i e) =
      (if st.ret.isSome then st else
       let (bv, h1) := evalExpr env st.locals st.heap b
       let (iv, h2) := evalExpr env st.locals h1 i
       let (v, h3) := evalExpr env st.locals h2 e
       { st with heap := setIndexVal h3 bv iv v }) := by
  simp only [execStmt, setIndexVal]
  by_cases hr : st.ret.isSome = true
  · simp [hr]
  · simp only [hr, Bool.false_eq_true, ↓reduceIte]
    cases evalExpr env st.locals st.heap b with
    | mk bv h1 => cases evalExpr env st.locals h1 i with
      | mk iv h2 => cases evalExpr env st.locals h2 e with
        | mk v h3 => cases bv <;> cases iv <;> rfl

@[c_wp_simp] theorem execStmt_switch (env : CCallEnv) (st : CState) (c : CExpr)
    (cases : List (Int × CStmt)) (dflt : CStmt) :
    execStmt env st (.switch c cases dflt) =
      (if st.ret.isSome then st else
       let (cv, h1) := evalExpr env st.locals st.heap c
       switchStep env { st with heap := h1 } cv cases dflt) := by
  simp only [execStmt, switchStep]
  by_cases hr : st.ret.isSome = true
  · simp [hr]
  · simp only [hr, Bool.false_eq_true, ↓reduceIte]
    cases evalExpr env st.locals st.heap c with
    | mk cv h1 => cases cv <;> rfl

@[c_wp_simp] theorem execStmt_guardNull (env : CCallEnv) (st : CState) (e r : CExpr) :
    execStmt env st (.guardNull e r) =
      (if st.ret.isSome then st else
       let (v, h1) := evalExpr env st.locals st.heap e
       if v.isNull then
         let (rv, h2) := evalExpr env st.locals h1 r
         { st with heap := h2, ret := some rv }
       else { st with heap := h1 }) := by
  simp [execStmt]

theorem execStmt_while_succ (env : CCallEnv) (st : CState) (n : Nat) (c : CExpr) (b : CStmt) :
    execStmt env st (.whileLoop (n + 1) c b) =
      (if st.ret.isSome then st else
       let (cv, h1) := evalExpr env st.locals st.heap c
       if cv.truthy then
         let st2 := execStmt env { st with heap := h1 } b
         if st2.ret.isSome then st2 else execStmt env st2 (.whileLoop n c b)
       else { st with heap := h1 }) := by
  simp [execStmt]

/-! ### Additional `CHeap` / `CVal` Helper Lemmas -/

@[c_wp_simp] theorem truthy_str (s : String) : CVal.truthy (.str s) = !s.isEmpty := rfl
@[c_wp_simp] theorem truthy_opaque_none (xs : List CVal) : CVal.truthy (.opaque "Py_None" xs) = false := rfl
@[c_wp_simp] theorem truthy_opaque_false (xs : List CVal) : CVal.truthy (.opaque "Py_False" xs) = false := rfl
@[c_wp_simp] theorem isNull_void : CVal.isNull .void = false := rfl
@[c_wp_simp] theorem isNull_str (s : String) : CVal.isNull (.str s) = false := rfl
@[c_wp_simp] theorem isNull_err (e : String) : CVal.isNull (.err e) = false := rfl
@[c_wp_simp] theorem isNull_opaque (nm : String) (xs : List CVal) : CVal.isNull (.opaque nm xs) = false := rfl

@[c_wp_simp] theorem beq_bool_eq (a b : Bool) : ((CVal.bool a) == (CVal.bool b)) = (a == b) := rfl
@[c_wp_simp] theorem bne_bool_eq (a b : Bool) : ((CVal.bool a) != (CVal.bool b)) = (a != b) := rfl
@[c_wp_simp] theorem beq_str_eq (a b : String) : ((CVal.str a) == (CVal.str b)) = (a == b) := rfl
@[c_wp_simp] theorem bne_str_eq (a b : String) : ((CVal.str a) != (CVal.str b)) = (a != b) := rfl
@[c_wp_simp] theorem beq_int_null (a : Int) : ((CVal.int a) == CVal.null) = false := rfl
@[c_wp_simp] theorem beq_null_int (a : Int) : (CVal.null == (CVal.int a)) = false := rfl
@[c_wp_simp] theorem bne_int_null (a : Int) : ((CVal.int a) != CVal.null) = true := rfl
@[c_wp_simp] theorem bne_null_int (a : Int) : (CVal.null != (CVal.int a)) = true := rfl
@[c_wp_simp] theorem beq_int_ptr (a : Int) (b : Nat) : ((CVal.int a) == (CVal.ptr b)) = false := rfl
@[c_wp_simp] theorem beq_ptr_int (a : Nat) (b : Int) : ((CVal.ptr a) == (CVal.int b)) = false := rfl
@[c_wp_simp] theorem bne_int_ptr (a : Int) (b : Nat) : ((CVal.int a) != (CVal.ptr b)) = true := rfl
@[c_wp_simp] theorem bne_ptr_int (a : Nat) (b : Int) : ((CVal.ptr a) != (CVal.int b)) = true := rfl

@[c_wp_simp] theorem evalBinOp_lt_ptr (a b : Nat) : evalBinOp .lt (.ptr a) (.ptr b) = .bool (a < b) := rfl
@[c_wp_simp] theorem evalBinOp_le_ptr (a b : Nat) : evalBinOp .le (.ptr a) (.ptr b) = .bool (a ≤ b) := rfl
@[c_wp_simp] theorem evalBinOp_gt_ptr (a b : Nat) : evalBinOp .gt (.ptr a) (.ptr b) = .bool (a > b) := rfl
@[c_wp_simp] theorem evalBinOp_ge_ptr (a b : Nat) : evalBinOp .ge (.ptr a) (.ptr b) = .bool (a ≥ b) := rfl

@[c_wp_simp] theorem incRef_arr (h : CHeap) (o : Nat) : (h.incRef o).arr = h.arr := rfl
@[c_wp_simp] theorem decRef_arr (h : CHeap) (o : Nat) : (h.decRef o).arr = h.arr := rfl
@[c_wp_simp] theorem incRef_nextObj (h : CHeap) (o : Nat) : (h.incRef o).nextObj = h.nextObj := rfl
@[c_wp_simp] theorem decRef_nextObj (h : CHeap) (o : Nat) : (h.decRef o).nextObj = h.nextObj := rfl
@[c_wp_simp] theorem setExc_nextObj (h : CHeap) (e : Option String) : (h.setExc e).nextObj = h.nextObj := rfl
@[c_wp_simp] theorem incRef_refcnt_diff (h : CHeap) {o o' : Nat} (ho : o' ≠ o) :
    (h.incRef o).refcnt o' = h.refcnt o' := by simp [CHeap.incRef, CHeap.setRefcnt, ho]
@[c_wp_simp] theorem decRef_refcnt_diff (h : CHeap) {o o' : Nat} (ho : o' ≠ o) :
    (h.decRef o).refcnt o' = h.refcnt o' := by simp [CHeap.decRef, CHeap.setRefcnt, ho]

/-! ### Additional `defaultCEnv` Lemmas -/

@[c_wp_simp] theorem cenv_err_setstr_any_exc (t m : CVal) (h : CHeap) :
    (defaultCEnv "PyErr_SetString" [t, m] h).2.exc.isSome = true := by
  cases m <;> rfl
@[c_wp_simp] theorem cenv_err_setstr_any_fst (t m : CVal) (h : CHeap) :
    (defaultCEnv "PyErr_SetString" [t, m] h).1 = .void := by
  cases m <;> rfl
@[c_wp_simp] theorem cenv_err_setobj (vs : List CVal) (h : CHeap) :
    defaultCEnv "PyErr_SetObject" vs h = (.void, h.setExc (some "error")) := rfl
@[c_wp_simp] theorem cenv_err_badarg (h : CHeap) :
    defaultCEnv "PyErr_BadArgument" [] h = (.int 0, h.setExc (some "TypeError")) := rfl
@[c_wp_simp] theorem cenv_err_badinternal (h : CHeap) :
    defaultCEnv "PyErr_BadInternalCall" [] h = (.void, h.setExc (some "SystemError")) := rfl
@[c_wp_simp] theorem cenv_err_occurred (h : CHeap) :
    defaultCEnv "PyErr_Occurred" [] h = (match h.exc with | some e => .err e | none => .null, h) := rfl
@[c_wp_simp] theorem cenv_err_exc_matches (vs : List CVal) (h : CHeap) :
    defaultCEnv "PyErr_ExceptionMatches" vs h = (.bool h.exc.isSome, h) := rfl

@[c_wp_simp] theorem cenv_dict_new (h : CHeap) :
    defaultCEnv "PyDict_New" [] h =
      (let (o, h') := h.alloc
       (.ptr o, (h'.setField o "__type__" (.opaque "PyDict_Type" [])).setField o "__size__" (.int 0))) := rfl
@[c_wp_simp] theorem cenv_list_new (n : Int) (h : CHeap) :
    defaultCEnv "PyList_New" [.int n] h =
      (let (o, h') := h.alloc
       (.ptr o, (h'.setField o "__type__" (.opaque "PyList_Type" [])).setField o "__size__" (.int n))) := rfl
@[c_wp_simp] theorem cenv_tuple_new (n : Int) (h : CHeap) :
    defaultCEnv "PyTuple_New" [.int n] h =
      (let (o, h') := h.alloc
       (.ptr o, (h'.setField o "__type__" (.opaque "PyTuple_Type" [])).setField o "__size__" (.int n))) := rfl
@[c_wp_simp] theorem cenv_set_new (vs : List CVal) (h : CHeap) :
    defaultCEnv "PySet_New" vs h =
      (let (o, h') := h.alloc
       (.ptr o, (h'.setField o "__type__" (.opaque "PySet_Type" [])).setField o "__size__" (.int 0))) := rfl

@[c_wp_simp] theorem cenv_py_incref_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_INCREF" [.ptr o] h = (.void, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_py_decref_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_DECREF" [.ptr o] h = (.void, h.decRef o) := rfl
@[c_wp_simp] theorem cenv_py_xincref_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_XINCREF" [.ptr o] h = (.void, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_py_xdecref_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_XDECREF" [.ptr o] h = (.void, h.decRef o) := rfl
@[c_wp_simp] theorem cenv_py_newref_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_NewRef" [.ptr o] h = (.ptr o, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_py_xnewref_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_XNewRef" [.ptr o] h = (.ptr o, h.incRef o) := rfl

@[c_wp_simp] theorem cenv_py_type_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_TYPE" [.ptr o] h = (h.fields o "__type__", h) := rfl
@[c_wp_simp] theorem cenv_py_size_fn (o : Nat) (h : CHeap) : defaultCEnv "Py_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_py_isnone_fn (x : CVal) (h : CHeap) : defaultCEnv "Py_IsNone" [x] h = (.bool (x == .opaque "Py_None" []), h) := rfl
@[c_wp_simp] theorem cenv_py_istrue_fn (x : CVal) (h : CHeap) : defaultCEnv "Py_IsTrue" [x] h = (.bool (x == .bool true || x == .opaque "Py_True" []), h) := rfl
@[c_wp_simp] theorem cenv_py_isfalse_fn (x : CVal) (h : CHeap) : defaultCEnv "Py_IsFalse" [x] h = (.bool (x == .bool false || x == .opaque "Py_False" []), h) := rfl
@[c_wp_simp] theorem cenv_cwp_istrue (x : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_IsTrue" [x] h = (.bool (x == .bool true || x == .opaque "Py_True" []), h) := rfl
@[c_wp_simp] theorem cenv_cwp_isfalse (x : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_IsFalse" [x] h = (.bool (x == .bool false || x == .opaque "Py_False" []), h) := rfl
@[c_wp_simp] theorem cenv_cwp_setref (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_SETREF" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_cwp_xsetref (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_XSETREF" vs h = (.void, h) := rfl

@[c_wp_simp] theorem cenv_pymem_rawfree (vs : List CVal) (h : CHeap) : defaultCEnv "PyMem_RawFree" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_pyobj_del (vs : List CVal) (h : CHeap) : defaultCEnv "PyObject_Del" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_free (vs : List CVal) (h : CHeap) : defaultCEnv "free" vs h = (.void, h) := rfl

@[c_wp_simp] theorem cenv_long_from_szt (n : Int) (h : CHeap) : defaultCEnv "PyLong_FromSize_t" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_from_ul (n : Int) (h : CHeap) : defaultCEnv "PyLong_FromUnsignedLong" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_from_ll (n : Int) (h : CHeap) : defaultCEnv "PyLong_FromLongLong" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_as_ss (n : Int) (h : CHeap) : defaultCEnv "PyLong_AsSsize_t" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_as_szt (n : Int) (h : CHeap) : defaultCEnv "PyLong_AsSize_t" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_as_ll (n : Int) (h : CHeap) : defaultCEnv "PyLong_AsLongLong" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_obj_istrue (v : CVal) (h : CHeap) : defaultCEnv "PyObject_IsTrue" [v] h = (.int (if v.truthy then 1 else 0), h) := rfl
@[c_wp_simp] theorem cenv_obj_not (v : CVal) (h : CHeap) : defaultCEnv "PyObject_Not" [v] h = (.int (if v.truthy then 0 else 1), h) := rfl

@[c_wp_simp] theorem cenv_tuple_size_fn (o : Nat) (h : CHeap) : defaultCEnv "PyTuple_Size" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_tuple_getitem_fn (o : Nat) (i : Int) (h : CHeap) : defaultCEnv "PyTuple_GET_ITEM" [.ptr o, .int i] h = (h.arr o i, h) := rfl
@[c_wp_simp] theorem cenv_list_size_fn (o : Nat) (h : CHeap) : defaultCEnv "PyList_Size" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_list_getitem_fn (o : Nat) (i : Int) (h : CHeap) : defaultCEnv "PyList_GET_ITEM" [.ptr o, .int i] h = (h.arr o i, h) := rfl
@[c_wp_simp] theorem cenv_dict_size_fn (o : Nat) (h : CHeap) : defaultCEnv "PyDict_Size" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_set_size_fn (o : Nat) (h : CHeap) : defaultCEnv "PySet_Size" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_unicode_len_fn (o : Nat) (h : CHeap) : defaultCEnv "PyUnicode_GetLength" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_bytes_size_fn (o : Nat) (h : CHeap) : defaultCEnv "PyBytes_Size" [.ptr o] h = (h.fields o "__size__", h) := rfl

/-! ### Upgraded `c_wp_ext` Tactic -/

/-- Extended, bounded, kernel-safe C-WP tactic using named `fieldVal`/`indexVal`/
`setFieldVal`/`setIndexVal`/`switchStep` helpers (never inline `match`). -/
macro "c_wp_ext" : tactic => `(tactic|
  (repeat (any_goals (first | (apply And.intro) | (intro)))
   all_goals (
     try intros
     try (simp (config := { failIfUnchanged := false }) only
            [runCFunc, callCFuncRet, callCFuncHeap, CState.init, c_wp_simp,
             Option.isSome_none, Option.isSome_some,
             Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte,
             Bool.not_true, Bool.not_false,
             Bool.not_eq_true', Bool.not_eq_false',
             Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
             Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or,
             and_true, true_and, and_false, false_and,
             or_true, true_or, or_false, false_or,
             beq_self_eq_true, bne_self_eq_false,
             ne_eq, not_false_eq_true, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] at *)
     try (rw [switchStep_of_not_mem (hno := by assumption)])
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq,
             Bool.false_eq_true, Bool.true_eq_false,
             Bool.not_eq_true', Bool.not_eq_false', Bool.not_true, Bool.not_false,
             Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
             Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or,
             and_true, true_and, and_false, false_and,
             or_true, true_or, or_false, false_or,
             c_wp_simp, CHeap.setField,
             Option.isSome_none, Option.isSome_some,
             Option.getD_some, Option.getD_none,
             reduceCtorEq, String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_simp,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (first
       | rfl
       | assumption
       | contradiction
       | (simp (config := { failIfUnchanged := false }) only
            [*, Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] at *; contradiction)
       | omega
       | decide))))

end PyLean.CWP
