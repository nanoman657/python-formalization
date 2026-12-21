import PyLean.CWP.Attr
import PyLean.CWP.Semantics

/-!
PyLean.CWP.WP — Fast `@[c_wp_simp]` equation lemmas over separated `CHeap` / `CState`.
No `defaultCEnv_ret` proof needed because callees cannot touch `locals` or `ret`
by construction!
-/

namespace PyLean.CWP

/-! ### `CHeap` O(1) Store / Frame Lemmas -/

@[c_wp_simp] theorem setField_same (h : CHeap) (o : Nat) (f : String) (v : CVal) :
    (h.setField o f v).fields o f = v := by
  simp [CHeap.setField]

@[c_wp_simp] theorem setField_diff_field (h : CHeap) (o : Nat) {f f' : String} (v : CVal) (hf : f' ≠ f) :
    (h.setField o f v).fields o f' = h.fields o f' := by
  simp [CHeap.setField, hf]

@[c_wp_simp] theorem setField_diff_obj (h : CHeap) {o o' : Nat} (f f' : String) (v : CVal) (ho : o' ≠ o) :
    (h.setField o f v).fields o' f' = h.fields o' f' := by
  simp [CHeap.setField, ho]

@[c_wp_simp] theorem setField_arr (h : CHeap) (o : Nat) (f : String) (v : CVal) :
    (h.setField o f v).arr = h.arr := rfl
@[c_wp_simp] theorem setField_exc (h : CHeap) (o : Nat) (f : String) (v : CVal) :
    (h.setField o f v).exc = h.exc := rfl
@[c_wp_simp] theorem setField_refcnt (h : CHeap) (o : Nat) (f : String) (v : CVal) :
    (h.setField o f v).refcnt = h.refcnt := rfl
@[c_wp_simp] theorem setField_nextObj (h : CHeap) (o : Nat) (f : String) (v : CVal) :
    (h.setField o f v).nextObj = h.nextObj := rfl

@[c_wp_simp] theorem setArr_same (h : CHeap) (o : Nat) (i : Int) (v : CVal) :
    (h.setArr o i v).arr o i = v := by
  simp [CHeap.setArr]
@[c_wp_simp] theorem setArr_diff_idx (h : CHeap) (o : Nat) {i i' : Int} (v : CVal) (hi : i' ≠ i) :
    (h.setArr o i v).arr o i' = h.arr o i' := by
  simp [CHeap.setArr, hi]
@[c_wp_simp] theorem setArr_diff_obj (h : CHeap) {o o' : Nat} (i i' : Int) (v : CVal) (ho : o' ≠ o) :
    (h.setArr o i v).arr o' i' = h.arr o' i' := by
  simp [CHeap.setArr, ho]
@[c_wp_simp] theorem setArr_fields (h : CHeap) (o : Nat) (i : Int) (v : CVal) :
    (h.setArr o i v).fields = h.fields := rfl
@[c_wp_simp] theorem setArr_exc (h : CHeap) (o : Nat) (i : Int) (v : CVal) :
    (h.setArr o i v).exc = h.exc := rfl
@[c_wp_simp] theorem setArr_refcnt (h : CHeap) (o : Nat) (i : Int) (v : CVal) :
    (h.setArr o i v).refcnt = h.refcnt := rfl
@[c_wp_simp] theorem setArr_nextObj (h : CHeap) (o : Nat) (i : Int) (v : CVal) :
    (h.setArr o i v).nextObj = h.nextObj := rfl

@[c_wp_simp] theorem setExc_exc (h : CHeap) (e : Option String) : (h.setExc e).exc = e := rfl
@[c_wp_simp] theorem setExc_fields (h : CHeap) (e : Option String) : (h.setExc e).fields = h.fields := rfl
@[c_wp_simp] theorem setExc_arr (h : CHeap) (e : Option String) : (h.setExc e).arr = h.arr := rfl
@[c_wp_simp] theorem setExc_refcnt (h : CHeap) (e : Option String) : (h.setExc e).refcnt = h.refcnt := rfl

@[c_wp_simp] theorem setRefcnt_same (h : CHeap) (o : Nat) (n : Int) :
    (h.setRefcnt o n).refcnt o = n := by
  simp [CHeap.setRefcnt]
@[c_wp_simp] theorem setRefcnt_diff (h : CHeap) {o o' : Nat} (n : Int) (ho : o' ≠ o) :
    (h.setRefcnt o n).refcnt o' = h.refcnt o' := by
  simp [CHeap.setRefcnt, ho]
@[c_wp_simp] theorem incRef_refcnt (h : CHeap) (o : Nat) : (h.incRef o).refcnt o = h.refcnt o + 1 := by
  simp [CHeap.incRef, CHeap.setRefcnt]
@[c_wp_simp] theorem decRef_refcnt (h : CHeap) (o : Nat) : (h.decRef o).refcnt o = h.refcnt o - 1 := by
  simp [CHeap.decRef, CHeap.setRefcnt]
@[c_wp_simp] theorem incRef_fields (h : CHeap) (o : Nat) : (h.incRef o).fields = h.fields := rfl
@[c_wp_simp] theorem decRef_fields (h : CHeap) (o : Nat) : (h.decRef o).fields = h.fields := rfl
@[c_wp_simp] theorem incRef_exc (h : CHeap) (o : Nat) : (h.incRef o).exc = h.exc := rfl
@[c_wp_simp] theorem decRef_exc (h : CHeap) (o : Nat) : (h.decRef o).exc = h.exc := rfl

/-! ### `bindArgs` & `CState` Lemmas -/

@[c_wp_simp] theorem bindArgs_nil (loc : String → CVal) (args : List CVal) :
    bindArgs loc [] args = loc := by cases args <;> rfl
@[c_wp_simp] theorem bindArgs_args_nil (loc : String → CVal) (ps : List String) :
    bindArgs loc ps [] = loc := by cases ps <;> rfl
@[c_wp_simp] theorem bindArgs_cons (loc : String → CVal) (p : String) (ps : List String) (a : CVal) (as : List CVal) :
    bindArgs loc (p :: ps) (a :: as) = bindArgs (fun y => if y = p then a else loc y) ps as := rfl

@[c_wp_simp] theorem setLocal_same (st : CState) (x : String) (v : CVal) :
    (st.setLocal x v).locals x = v := by simp [CState.setLocal]
@[c_wp_simp] theorem setLocal_diff (st : CState) {x y : String} (v : CVal) (h : y ≠ x) :
    (st.setLocal x v).locals y = st.locals y := by simp [CState.setLocal, h]

/-! ### Value, Truthiness, UnOp, BinOp -/

@[c_wp_simp] theorem truthy_null : CVal.truthy .null = false := rfl
@[c_wp_simp] theorem truthy_void : CVal.truthy .void = false := rfl
@[c_wp_simp] theorem truthy_bool (b : Bool) : CVal.truthy (.bool b) = b := rfl
@[c_wp_simp] theorem truthy_int (n : Int) : CVal.truthy (.int n) = (n != 0) := rfl
@[c_wp_simp] theorem truthy_ptr (o : Nat) : CVal.truthy (.ptr o) = true := rfl
@[c_wp_simp] theorem truthy_err (e : String) : CVal.truthy (.err e) = false := rfl
@[c_wp_simp] theorem isNull_null : CVal.isNull .null = true := rfl
@[c_wp_simp] theorem isNull_ptr (o : Nat) : CVal.isNull (.ptr o) = false := rfl
@[c_wp_simp] theorem isNull_int (n : Int) : CVal.isNull (.int n) = false := rfl
@[c_wp_simp] theorem isNull_bool (b : Bool) : CVal.isNull (.bool b) = false := rfl

@[c_wp_simp] theorem evalUnOp_neg_int (n : Int) : evalUnOp .neg (.int n) = .int (-n) := rfl
@[c_wp_simp] theorem evalUnOp_pos_int (n : Int) : evalUnOp .pos (.int n) = .int n := rfl
@[c_wp_simp] theorem evalUnOp_not (v : CVal) : evalUnOp .not v = .bool (!v.truthy) := rfl
@[c_wp_simp] theorem evalUnOp_bnot_int (n : Int) : evalUnOp .bnot (.int n) = .int (-(n + 1)) := rfl
@[c_wp_simp] theorem evalUnOp_addr (v : CVal) : evalUnOp .addr v = .opaque "addr" [v] := rfl
@[c_wp_simp] theorem evalUnOp_deref (v : CVal) : evalUnOp .deref v = .opaque "deref" [v] := rfl

@[c_wp_simp] theorem evalBinOp_add_int (a b : Int) : evalBinOp .add (.int a) (.int b) = .int (a + b) := rfl
@[c_wp_simp] theorem evalBinOp_sub_int (a b : Int) : evalBinOp .sub (.int a) (.int b) = .int (a - b) := rfl
@[c_wp_simp] theorem evalBinOp_mul_int (a b : Int) : evalBinOp .mul (.int a) (.int b) = .int (a * b) := rfl
@[c_wp_simp] theorem evalBinOp_eq (a b : CVal) : evalBinOp .eq a b = .bool (a == b) := rfl
@[c_wp_simp] theorem evalBinOp_ne (a b : CVal) : evalBinOp .ne a b = .bool (a != b) := rfl
@[c_wp_simp] theorem evalBinOp_lt_int (a b : Int) : evalBinOp .lt (.int a) (.int b) = .bool (a < b) := rfl
@[c_wp_simp] theorem evalBinOp_le_int (a b : Int) : evalBinOp .le (.int a) (.int b) = .bool (a ≤ b) := rfl
@[c_wp_simp] theorem evalBinOp_gt_int (a b : Int) : evalBinOp .gt (.int a) (.int b) = .bool (a > b) := rfl
@[c_wp_simp] theorem evalBinOp_ge_int (a b : Int) : evalBinOp .ge (.int a) (.int b) = .bool (a ≥ b) := rfl
@[c_wp_simp] theorem evalBinOp_and (a b : CVal) : evalBinOp .and a b = .bool (a.truthy && b.truthy) := rfl
@[c_wp_simp] theorem evalBinOp_or (a b : CVal) : evalBinOp .or a b = .bool (a.truthy || b.truthy) := rfl

@[c_wp_simp] theorem beq_int_eq (a b : Int) : ((CVal.int a) == (CVal.int b)) = (a == b) := rfl
@[c_wp_simp] theorem bne_int_eq (a b : Int) : ((CVal.int a) != (CVal.int b)) = (a != b) := rfl
@[c_wp_simp] theorem beq_ptr_eq (a b : Nat) : ((CVal.ptr a) == (CVal.ptr b)) = (a == b) := rfl
@[c_wp_simp] theorem beq_ptr_null (a : Nat) : ((CVal.ptr a) == CVal.null) = false := rfl
@[c_wp_simp] theorem beq_null_ptr (a : Nat) : (CVal.null == (CVal.ptr a)) = false := rfl
@[c_wp_simp] theorem beq_null_null : (CVal.null == CVal.null) = true := rfl
@[c_wp_simp] theorem bne_ptr_null (a : Nat) : ((CVal.ptr a) != CVal.null) = true := rfl
@[c_wp_simp] theorem bne_null_ptr (a : Nat) : (CVal.null != (CVal.ptr a)) = true := rfl
@[c_wp_simp] theorem bne_null_null : (CVal.null != CVal.null) = false := rfl

/-! ### Expression Equation Lemmas -/

@[c_wp_simp] theorem evalExpr_int (env : CCallEnv) (loc : String → CVal) (h : CHeap) (n : Int) :
    evalExpr env loc h (.int n) = (.int n, h) := rfl
@[c_wp_simp] theorem evalExpr_bool (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b : Bool) :
    evalExpr env loc h (.bool b) = (.bool b, h) := rfl
@[c_wp_simp] theorem evalExpr_null (env : CCallEnv) (loc : String → CVal) (h : CHeap) :
    evalExpr env loc h .null = (.null, h) := rfl
@[c_wp_simp] theorem evalExpr_void (env : CCallEnv) (loc : String → CVal) (h : CHeap) :
    evalExpr env loc h .void = (.void, h) := rfl
@[c_wp_simp] theorem evalExpr_str (env : CCallEnv) (loc : String → CVal) (h : CHeap) (s : String) :
    evalExpr env loc h (.str s) = (.str s, h) := rfl
@[c_wp_simp] theorem evalExpr_var (env : CCallEnv) (loc : String → CVal) (h : CHeap) (x : String) :
    evalExpr env loc h (.var x) = (loc x, h) := rfl
@[c_wp_simp] theorem evalExpr_field (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b : CExpr) (f : String) :
    evalExpr env loc h (.field b f) =
      (let (bv, h1) := evalExpr env loc h b; match bv with | .ptr o => (h1.fields o f, h1) | _ => (.opaque s!"field:{f}" [bv], h1)) := by
  simp only [evalExpr]; cases evalExpr env loc h b with | mk bv h1 => cases bv <;> rfl
@[c_wp_simp] theorem evalExpr_index (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b i : CExpr) :
    evalExpr env loc h (.index b i) =
      (let (bv, h1) := evalExpr env loc h b; let (iv, h2) := evalExpr env loc h1 i
       match bv, iv with | .ptr o, .int k => (h2.arr o k, h2) | _, _ => (.opaque "index" [bv, iv], h2)) := by
  simp only [evalExpr]; cases evalExpr env loc h b with | mk bv h1 => cases evalExpr env loc h1 i with | mk iv h2 => cases bv <;> cases iv <;> rfl
@[c_wp_simp] theorem evalExpr_unop (env : CCallEnv) (loc : String → CVal) (h : CHeap) (op : CUnOp) (e : CExpr) :
    evalExpr env loc h (.unop op e) = (let (v, h1) := evalExpr env loc h e; (evalUnOp op v, h1)) := by
  simp [evalExpr]
@[c_wp_simp] theorem evalExpr_binop (env : CCallEnv) (loc : String → CVal) (h : CHeap) (op : CBinOp) (l r : CExpr) :
    evalExpr env loc h (.binop op l r) =
      (let (lv, h1) := evalExpr env loc h l; let (rv, h2) := evalExpr env loc h1 r; (evalBinOp op lv rv, h2)) := by
  simp [evalExpr]
@[c_wp_simp] theorem evalExpr_ite (env : CCallEnv) (loc : String → CVal) (h : CHeap) (c t e : CExpr) :
    evalExpr env loc h (.ite c t e) =
      (let (cv, h1) := evalExpr env loc h c; if cv.truthy then evalExpr env loc h1 t else evalExpr env loc h1 e) := by
  simp [evalExpr]
@[c_wp_simp] theorem evalExpr_call (env : CCallEnv) (loc : String → CVal) (h : CHeap) (fn : String) (args : List CExpr) :
    evalExpr env loc h (.call fn args) = (let (vs, h1) := evalExprList env loc h args; env fn vs h1) := by
  simp [evalExpr]
@[c_wp_simp] theorem evalExpr_opaque (env : CCallEnv) (loc : String → CVal) (h : CHeap) (nm : String) (args : List CExpr) :
    evalExpr env loc h (.opaque nm args) = (let (vs, h1) := evalExprList env loc h args; (.opaque nm vs, h1)) := by
  simp [evalExpr]
@[c_wp_simp] theorem evalExprList_nil (env : CCallEnv) (loc : String → CVal) (h : CHeap) :
    evalExprList env loc h [] = ([], h) := by simp [evalExprList]
@[c_wp_simp] theorem evalExprList_cons (env : CCallEnv) (loc : String → CVal) (h : CHeap) (a : CExpr) (as : List CExpr) :
    evalExprList env loc h (a :: as) =
      (let (v, h1) := evalExpr env loc h a; let (vs, h2) := evalExprList env loc h1 as; (v :: vs, h2)) := by
  simp [evalExprList]

@[c_wp_simp] theorem evalExpr_field_snd (bv : CVal) (h : CHeap) (f : String) :
    (match bv with | .ptr o => (h.fields o f, h) | _ => (.opaque s!"field:{f}" [bv], h)).2 = h := by
  cases bv <;> rfl
@[c_wp_simp] theorem evalExpr_index_snd (bv iv : CVal) (h : CHeap) :
    (match bv, iv with | .ptr o, .int k => (h.arr o k, h) | _, _ => (.opaque "index" [bv, iv], h)).2 = h := by
  cases bv <;> cases iv <;> rfl

/-! ### Linear `O(n)` Statement Equation Lemmas -/

@[c_wp_simp] theorem execStmt_of_ret_some (env : CCallEnv) (st : CState) (s : CStmt) (v : CVal)
    (hr : st.ret = some v) : execStmt env st s = st := by
  cases s with
  | nop => simp [execStmt]
  | whileLoop n c b =>
      cases n with
      | zero => simp [execStmt]
      | succ k => simp [execStmt, hr]
  | _ => simp [execStmt, hr]

@[c_wp_simp] theorem execStmt_nop (env : CCallEnv) (st : CState) :
    execStmt env st .nop = st := by simp [execStmt]

@[c_wp_simp] theorem execStmt_seq (env : CCallEnv) (st : CState) (a b : CStmt) :
    execStmt env st (.seq a b) = execStmt env (execStmt env st a) b := by
  rw [execStmt]
  cases hr : st.ret with
  | some v =>
      simp only [Option.isSome_some, ↓reduceIte]
      rw [execStmt_of_ret_some env st a v hr, execStmt_of_ret_some env st b v hr]
  | none =>
      simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
      cases hr1 : (execStmt env st a).ret with
      | some v1 =>
          simp only [Option.isSome_some, ↓reduceIte]
          exact (execStmt_of_ret_some env (execStmt env st a) b v1 hr1).symm
      | none =>
          simp only [Option.isSome_none, Bool.false_eq_true, ↓reduceIte]

@[c_wp_simp] theorem execStmt_assignLocal (env : CCallEnv) (st : CState) (x : String) (e : CExpr) :
    execStmt env st (.assignLocal x e) =
      (if st.ret.isSome then st else
       let (v, h1) := evalExpr env st.locals st.heap e
       { st with locals := fun y => if y = x then v else st.locals y, heap := h1 }) := by
  simp [execStmt]

@[c_wp_simp] theorem execStmt_assignField (env : CCallEnv) (st : CState) (b : CExpr) (f : String) (e : CExpr) :
    execStmt env st (.assignField b f e) =
      (if st.ret.isSome then st else
       let (bv, h1) := evalExpr env st.locals st.heap b
       let (v, h2) := evalExpr env st.locals h1 e
       match bv with | .ptr o => { st with heap := h2.setField o f v } | _ => { st with heap := h2 }) := by
  simp only [execStmt]
  by_cases hr : st.ret.isSome = true
  · simp [hr]
  · simp only [hr, Bool.false_eq_true, ↓reduceIte]
    cases evalExpr env st.locals st.heap b with
    | mk bv h1 =>
      cases evalExpr env st.locals h1 e with
      | mk v h2 => cases bv <;> rfl

@[c_wp_simp] theorem execStmt_assignIndex (env : CCallEnv) (st : CState) (b i e : CExpr) :
    execStmt env st (.assignIndex b i e) =
      (if st.ret.isSome then st else
       let (bv, h1) := evalExpr env st.locals st.heap b
       let (iv, h2) := evalExpr env st.locals h1 i
       let (v, h3) := evalExpr env st.locals h2 e
       match bv, iv with | .ptr o, .int k => { st with heap := h3.setArr o k v } | _, _ => { st with heap := h3 }) := by
  simp only [execStmt]
  by_cases hr : st.ret.isSome = true
  · simp [hr]
  · simp only [hr, Bool.false_eq_true, ↓reduceIte]
    cases evalExpr env st.locals st.heap b with
    | mk bv h1 =>
      cases evalExpr env st.locals h1 i with
      | mk iv h2 =>
        cases evalExpr env st.locals h2 e with
        | mk v h3 => cases bv <;> cases iv <;> rfl

@[c_wp_simp] theorem execStmt_ifElse (env : CCallEnv) (st : CState) (c : CExpr) (t e : CStmt) :
    execStmt env st (.ifElse c t e) =
      (if st.ret.isSome then st else
       let (cv, h1) := evalExpr env st.locals st.heap c
       if cv.truthy then execStmt env { st with heap := h1 } t else execStmt env { st with heap := h1 } e) := by
  simp [execStmt]

@[c_wp_simp] theorem execStmt_ret (env : CCallEnv) (st : CState) (e : CExpr) :
    execStmt env st (.ret e) =
      (if st.ret.isSome then st else
       let (v, h1) := evalExpr env st.locals st.heap e
       { st with heap := h1, ret := some v }) := by
  simp [execStmt]

@[c_wp_simp] theorem execStmt_callAssign (env : CCallEnv) (st : CState) (lhs fn : String) (args : List CExpr) :
    execStmt env st (.callAssign lhs fn args) =
      (if st.ret.isSome then st else
       let (v, h1) := evalExpr env st.locals st.heap (.call fn args)
       { st with locals := fun y => if y = lhs then v else st.locals y, heap := h1 }) := by
  simp [execStmt]

@[c_wp_simp] theorem execStmt_exprStmt (env : CCallEnv) (st : CState) (e : CExpr) :
    execStmt env st (.exprStmt e) =
      (if st.ret.isSome then st else { st with heap := (evalExpr env st.locals st.heap e).2 }) := by
  simp [execStmt]

@[c_wp_simp] theorem execStmt_while_zero (env : CCallEnv) (st : CState) (c : CExpr) (b : CStmt) :
    execStmt env st (.whileLoop 0 c b) = st := by simp [execStmt]

/-! ### Targeted `defaultCEnv` `@[c_wp_simp]` Lemmas over `CHeap` -/

@[c_wp_simp] theorem cenv_assert (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_assert" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_unreachable (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_UNREACHABLE" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_bat (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_BEGIN_ALLOW_THREADS" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_eat (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_END_ALLOW_THREADS" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_bcs (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_BEGIN_CRITICAL_SECTION" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_bcs2 (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_BEGIN_CRITICAL_SECTION2" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_ecs (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_END_CRITICAL_SECTION" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_ecs2 (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_END_CRITICAL_SECTION2" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_none (h : CHeap) : defaultCEnv "__cwp_Py_None" [] h = (.opaque "Py_None" [], h) := rfl
@[c_wp_simp] theorem cenv_true (h : CHeap) : defaultCEnv "__cwp_Py_True" [] h = (.bool true, h) := rfl
@[c_wp_simp] theorem cenv_false (h : CHeap) : defaultCEnv "__cwp_Py_False" [] h = (.bool false, h) := rfl
@[c_wp_simp] theorem cenv_notimpl (h : CHeap) : defaultCEnv "__cwp_Py_NotImplemented" [] h = (.opaque "Py_NotImplemented" [], h) := rfl
@[c_wp_simp] theorem cenv_incref (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_INCREF" [.ptr o] h = (.void, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_decref (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_DECREF" [.ptr o] h = (.void, h.decRef o) := rfl
@[c_wp_simp] theorem cenv_xincref (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_XINCREF" [.ptr o] h = (.void, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_xdecref (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_XDECREF" [.ptr o] h = (.void, h.decRef o) := rfl
@[c_wp_simp] theorem cenv_xincref_null (h : CHeap) : defaultCEnv "__cwp_Py_XINCREF" [.null] h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_xdecref_null (h : CHeap) : defaultCEnv "__cwp_Py_XDECREF" [.null] h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_newref (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_NewRef" [.ptr o] h = (.ptr o, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_xnewref_ptr (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_XNewRef" [.ptr o] h = (.ptr o, h.incRef o) := rfl
@[c_wp_simp] theorem cenv_xnewref_null (h : CHeap) : defaultCEnv "__cwp_Py_XNewRef" [.null] h = (.null, h) := rfl
@[c_wp_simp] theorem cenv_refcnt (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_REFCNT" [.ptr o] h = (.int (h.refcnt o), h) := rfl
@[c_wp_simp] theorem cenv_type (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_TYPE" [.ptr o] h = (h.fields o "__type__", h) := rfl
@[c_wp_simp] theorem cenv_set_type (o : Nat) (t : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_SET_TYPE" [.ptr o, t] h = (.void, h.setField o "__type__" t) := rfl
@[c_wp_simp] theorem cenv_size (o : Nat) (h : CHeap) : defaultCEnv "__cwp_Py_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_set_size (o : Nat) (s : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_SET_SIZE" [.ptr o, s] h = (.void, h.setField o "__size__" s) := rfl
@[c_wp_simp] theorem cenv_is_type (o : Nat) (t : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_IS_TYPE" [.ptr o, t] h = (.bool (h.fields o "__type__" == t), h) := rfl
@[c_wp_simp] theorem cenv_typecheck (o : Nat) (t : CVal) (h : CHeap) : defaultCEnv "__cwp_PyObject_TypeCheck" [.ptr o, t] h = (.bool (h.fields o "__type__" == t), h) := rfl
@[c_wp_simp] theorem cenv_tuple_size (o : Nat) (h : CHeap) : defaultCEnv "__cwp_PyTuple_GET_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_tuple_item (o : Nat) (i : Int) (h : CHeap) : defaultCEnv "__cwp_PyTuple_GET_ITEM" [.ptr o, .int i] h = (h.arr o i, h) := rfl
@[c_wp_simp] theorem cenv_list_size (o : Nat) (h : CHeap) : defaultCEnv "__cwp_PyList_GET_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_list_item (o : Nat) (i : Int) (h : CHeap) : defaultCEnv "__cwp_PyList_GET_ITEM" [.ptr o, .int i] h = (h.arr o i, h) := rfl
@[c_wp_simp] theorem cenv_unicode_len (o : Nat) (h : CHeap) : defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_bytes_size (o : Nat) (h : CHeap) : defaultCEnv "__cwp_PyBytes_GET_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_dict_size (o : Nat) (h : CHeap) : defaultCEnv "__cwp_PyDict_GET_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_set_size_m (o : Nat) (h : CHeap) : defaultCEnv "__cwp_PySet_GET_SIZE" [.ptr o] h = (h.fields o "__size__", h) := rfl
@[c_wp_simp] theorem cenv_min (a b : Int) (h : CHeap) : defaultCEnv "__cwp_Py_MIN" [.int a, .int b] h = (.int (min a b), h) := rfl
@[c_wp_simp] theorem cenv_max (a b : Int) (h : CHeap) : defaultCEnv "__cwp_Py_MAX" [.int a, .int b] h = (.int (max a b), h) := rfl
@[c_wp_simp] theorem cenv_abs (a : Int) (h : CHeap) : defaultCEnv "__cwp_Py_ABS" [.int a] h = (.int (if a < 0 then -a else a), h) := rfl
@[c_wp_simp] theorem cenv_clear (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_CLEAR" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_visit (vs : List CVal) (h : CHeap) : defaultCEnv "__cwp_Py_VISIT" vs h = (.int 0, h) := rfl
@[c_wp_simp] theorem cenv_err_setstr (t : CVal) (msg : String) (h : CHeap) : defaultCEnv "PyErr_SetString" [t, .str msg] h = (.void, h.setExc (some msg)) := rfl
@[c_wp_simp] theorem cenv_err_setnone (vs : List CVal) (h : CHeap) : defaultCEnv "PyErr_SetNone" vs h = (.void, h.setExc (some "error")) := rfl
@[c_wp_simp] theorem cenv_err_format (vs : List CVal) (h : CHeap) : defaultCEnv "PyErr_Format" vs h = (.null, h.setExc (some "error")) := rfl
@[c_wp_simp] theorem cenv_err_nomem (h : CHeap) : defaultCEnv "PyErr_NoMemory" [] h = (.null, h.setExc (some "MemoryError")) := rfl
@[c_wp_simp] theorem cenv_err_clear (h : CHeap) : defaultCEnv "PyErr_Clear" [] h = (.void, h.setExc none) := rfl
@[c_wp_simp] theorem cenv_long_from (n : Int) (h : CHeap) : defaultCEnv "PyLong_FromLong" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_from_ss (n : Int) (h : CHeap) : defaultCEnv "PyLong_FromSsize_t" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_long_as (n : Int) (h : CHeap) : defaultCEnv "PyLong_AsLong" [.int n] h = (.int n, h) := rfl
@[c_wp_simp] theorem cenv_bool_from (v : CVal) (h : CHeap) : defaultCEnv "PyBool_FromLong" [v] h = (.bool v.truthy, h) := rfl
@[c_wp_simp] theorem cenv_py_isnone (x : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_IsNone" [x] h = (.bool (x == .opaque "Py_None" []), h) := rfl
@[c_wp_simp] theorem cenv_py_is (x y : CVal) (h : CHeap) : defaultCEnv "__cwp_Py_Is" [x, y] h = (.bool (x == y), h) := rfl
@[c_wp_simp] theorem cenv_pyarena_malloc_u (vs : List CVal) (h : CHeap) : defaultCEnv "_PyArena_Malloc" vs h = (.ptr h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' }) := rfl
@[c_wp_simp] theorem cenv_pyarena_malloc (vs : List CVal) (h : CHeap) : defaultCEnv "PyArena_Malloc" vs h = (.ptr h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' }) := rfl
@[c_wp_simp] theorem cenv_pymem_malloc (vs : List CVal) (h : CHeap) : defaultCEnv "PyMem_Malloc" vs h = (.ptr h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' }) := rfl
@[c_wp_simp] theorem cenv_pymem_rawmalloc (vs : List CVal) (h : CHeap) : defaultCEnv "PyMem_RawMalloc" vs h = (.ptr h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' }) := rfl
@[c_wp_simp] theorem cenv_pyobj_malloc (vs : List CVal) (h : CHeap) : defaultCEnv "PyObject_Malloc" vs h = (.ptr h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' }) := rfl
@[c_wp_simp] theorem cenv_pymem_calloc (vs : List CVal) (h : CHeap) : defaultCEnv "PyMem_Calloc" vs h = (.ptr h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' }) := rfl
@[c_wp_simp] theorem cenv_pymem_free (vs : List CVal) (h : CHeap) : defaultCEnv "PyMem_Free" vs h = (.void, h) := rfl
@[c_wp_simp] theorem cenv_pyobj_free (vs : List CVal) (h : CHeap) : defaultCEnv "PyObject_Free" vs h = (.void, h) := rfl

end PyLean.CWP
