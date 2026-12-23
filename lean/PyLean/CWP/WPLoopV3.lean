import PyLean.CWP.AttrV3
import PyLean.CWP.WPLoop

/-!
PyLean.CWP.WPLoopV3 — `cond`-based `.ite` reduction (eliminating `Decidable`
instance mismatches inside `simp`), `CState.mk`-guarded statement step lemmas,
and single-pass `c_wp_v3` tactic backed by `c_wp_v3_hyps_simp` / `c_wp_v3_simp`.

Lives in its own module so frozen `WP.lean`/`WPTactic.lean`/`WPExt.lean`/
`WPLoop.lean` and `CWave1..29*` never rebuild.
-/

namespace PyLean.CWP

/-! ### `cond`-Based `ite` and Pointwise Heap-Update Lemmas -/

theorem cond_same_val {α : Type} (b : Bool) (x : α) : cond b x x = x := by
  cases b <;> rfl

theorem setField_fields_apply (h : CHeap) (o o' : Nat) (f f' : String) (v : CVal) :
    (h.setField o f v).fields o' f' = if o' = o ∧ f' = f then v else h.fields o' f' := rfl

theorem setArr_arr_apply (h : CHeap) (o o' : Nat) (i i' : Int) (v : CVal) :
    (h.setArr o i v).arr o' i' = if o' = o ∧ i' = i then v else h.arr o' i' := rfl

theorem evalExpr_ite_v3 (env : CCallEnv) (loc : String → CVal) (h : CHeap) (c t e : CExpr) :
    evalExpr env loc h (.ite c t e) =
      (let r := evalExpr env loc h c
       let rt := evalExpr env loc r.2 t
       let re := evalExpr env loc r.2 e
       (cond r.1.truthy rt.1 re.1, cond r.1.truthy rt.2 re.2)) := by
  simp only [evalExpr_ite]
  cases (evalExpr env loc h c).1.truthy <;> rfl

/-! ### `CState.mk`-Guarded Statement Step Lemmas -/

theorem execStmt_some_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (v : CVal) (s : CStmt) :
    execStmt env { locals := loc, heap := h, ret := some v } s =
      { locals := loc, heap := h, ret := some v } :=
  execStmt_of_ret_some env _ s v rfl

theorem execStmt_nop_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) :
    execStmt env { locals := loc, heap := h, ret := none } .nop =
      { locals := loc, heap := h, ret := none } :=
  execStmt_nop env _

theorem execStmt_seq_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (a b : CStmt) :
    execStmt env { locals := loc, heap := h, ret := none } (.seq a b) =
      execStmt env (execStmt env { locals := loc, heap := h, ret := none } a) b :=
  execStmt_seq env _ a b

theorem execStmt_assignLocal_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (x : String) (e : CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.assignLocal x e) =
      (let r := evalExpr env loc h e
       { locals := fun y => if y = x then r.1 else loc y, heap := r.2, ret := none }) := by
  simp [execStmt_assignLocal]

theorem execStmt_assignField_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b : CExpr) (f : String) (e : CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.assignField b f e) =
      (let r1 := evalExpr env loc h b
       let r2 := evalExpr env loc r1.2 e
       { locals := loc, heap := setFieldVal r2.2 r1.1 f r2.1, ret := none }) := by
  simp [execStmt_assignField_ext]

theorem execStmt_assignIndex_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (b i e : CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.assignIndex b i e) =
      (let r1 := evalExpr env loc h b
       let r2 := evalExpr env loc r1.2 i
       let r3 := evalExpr env loc r2.2 e
       { locals := loc, heap := setIndexVal r3.2 r1.1 r2.1 r3.1, ret := none }) := by
  simp [execStmt_assignIndex_ext]

theorem execStmt_ifElse_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (c : CExpr) (t e : CStmt) :
    execStmt env { locals := loc, heap := h, ret := none } (.ifElse c t e) =
      (let r := evalExpr env loc h c
       if r.1.truthy then execStmt env { locals := loc, heap := r.2, ret := none } t
       else execStmt env { locals := loc, heap := r.2, ret := none } e) := by
  simp [execStmt_ifElse]

theorem execStmt_while_zero_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (c : CExpr) (b : CStmt) :
    execStmt env { locals := loc, heap := h, ret := none } (.whileLoop 0 c b) =
      { locals := loc, heap := h, ret := none } := by
  simp [execStmt]

theorem execStmt_while_succ_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (n : Nat) (c : CExpr) (b : CStmt) :
    execStmt env { locals := loc, heap := h, ret := none } (.whileLoop (n + 1) c b) =
      (let r := evalExpr env loc h c
       if r.1.truthy then
         execStmt env (execStmt env { locals := loc, heap := r.2, ret := none } b) (.whileLoop n c b)
       else { locals := loc, heap := r.2, ret := none }) := by
  simp only [execStmt_while_succ, Option.isSome_none, Bool.false_eq_true, ↓reduceIte]
  split
  · cases hr : (execStmt env { locals := loc, heap := (evalExpr env loc h c).2, ret := none } b).ret with
    | none => simp
    | some v =>
        simp only [Option.isSome_some, ↓reduceIte]
        exact (execStmt_of_ret_some env _ _ v hr).symm
  · rfl

theorem execStmt_ret_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (e : CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.ret e) =
      (let r := evalExpr env loc h e
       { locals := loc, heap := r.2, ret := some r.1 }) := by
  simp [execStmt_ret]

theorem execStmt_callAssign_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (lhs fn : String) (args : List CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.callAssign lhs fn args) =
      (let r := evalExpr env loc h (.call fn args)
       { locals := fun y => if y = lhs then r.1 else loc y, heap := r.2, ret := none }) := by
  simp [execStmt_callAssign]

theorem execStmt_exprStmt_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (e : CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.exprStmt e) =
      { locals := loc, heap := (evalExpr env loc h e).2, ret := none } := by
  simp [execStmt_exprStmt]

theorem execStmt_guardNull_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (e r : CExpr) :
    execStmt env { locals := loc, heap := h, ret := none } (.guardNull e r) =
      (let v := evalExpr env loc h e
       if v.1.isNull then
         let rv := evalExpr env loc v.2 r
         { locals := loc, heap := rv.2, ret := some rv.1 }
       else { locals := loc, heap := v.2, ret := none }) := by
  simp [execStmt_guardNull]

theorem execStmt_switch_mk (env : CCallEnv) (loc : String → CVal) (h : CHeap) (c : CExpr)
    (cases : List (Int × CStmt)) (dflt : CStmt) :
    execStmt env { locals := loc, heap := h, ret := none } (.switch c cases dflt) =
      (let r := evalExpr env loc h c
       switchStep env { locals := loc, heap := r.2, ret := none } r.1 cases dflt) := by
  simp [execStmt_switch]

/-! ### Attribute Registration (Grouped to Stay Shallow) -/

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  evalExpr_int evalExpr_bool evalExpr_null evalExpr_void evalExpr_str evalExpr_var
  evalExpr_field_ext evalExpr_index_ext evalExpr_unop evalExpr_binop evalExpr_ite_v3
  evalExpr_call evalExpr_opaque evalExprList_nil evalExprList_cons
  fieldVal_ptr indexVal_ptr_int setFieldVal_ptr setIndexVal_ptr_int
  cond_same_val Bool.cond_true Bool.cond_false

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  setField_same setField_diff_field setField_diff_obj setField_arr setField_exc setField_refcnt setField_nextObj
  setArr_same setArr_diff_idx setArr_diff_obj setArr_fields setArr_exc setArr_refcnt setArr_nextObj
  setExc_exc setExc_fields setExc_arr setExc_refcnt setExc_nextObj
  setRefcnt_same setRefcnt_diff incRef_refcnt decRef_refcnt incRef_fields decRef_fields
  incRef_exc decRef_exc incRef_arr decRef_arr incRef_nextObj decRef_nextObj
  incRef_refcnt_diff decRef_refcnt_diff setField_fields_apply setArr_arr_apply

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  truthy_null truthy_void truthy_bool truthy_int truthy_ptr truthy_err truthy_str
  truthy_opaque_none truthy_opaque_false
  isNull_null isNull_ptr isNull_int isNull_bool isNull_void isNull_str isNull_err isNull_opaque
  evalUnOp_neg_int evalUnOp_pos_int evalUnOp_not evalUnOp_bnot_int evalUnOp_addr evalUnOp_deref
  evalBinOp_add_int evalBinOp_sub_int evalBinOp_mul_int evalBinOp_eq evalBinOp_ne
  evalBinOp_lt_int evalBinOp_le_int evalBinOp_gt_int evalBinOp_ge_int
  evalBinOp_lt_ptr evalBinOp_le_ptr evalBinOp_gt_ptr evalBinOp_ge_ptr
  evalBinOp_and evalBinOp_or

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  beq_int_eq bne_int_eq beq_ptr_eq beq_ptr_null beq_null_ptr beq_null_null
  bne_ptr_null bne_null_ptr bne_null_null
  beq_bool_eq bne_bool_eq beq_str_eq bne_str_eq
  beq_int_null beq_null_int bne_int_null bne_null_int
  beq_int_ptr beq_ptr_int bne_int_ptr bne_ptr_int

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  cenv_assert cenv_unreachable cenv_bat cenv_eat cenv_bcs cenv_bcs2 cenv_ecs cenv_ecs2
  cenv_none cenv_true cenv_false cenv_notimpl
  cenv_incref cenv_decref cenv_xincref cenv_xdecref cenv_xincref_null cenv_xdecref_null
  cenv_newref cenv_xnewref_ptr cenv_xnewref_null cenv_refcnt
  cenv_type cenv_set_type cenv_size cenv_set_size cenv_is_type cenv_typecheck
  cenv_tuple_size cenv_tuple_item cenv_list_size cenv_list_item
  cenv_unicode_len cenv_bytes_size cenv_dict_size cenv_set_size_m

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  cenv_min cenv_max cenv_abs cenv_clear cenv_visit
  cenv_err_setstr cenv_err_setnone cenv_err_format cenv_err_nomem cenv_err_clear
  cenv_err_setstr_any_exc cenv_err_setstr_any_fst cenv_err_setobj cenv_err_badarg cenv_err_badinternal
  cenv_err_occurred cenv_err_exc_matches
  cenv_dict_new cenv_list_new cenv_tuple_new cenv_set_new
  cenv_long_from cenv_long_from_ss cenv_long_as cenv_bool_from
  cenv_long_from_szt cenv_long_from_ul cenv_long_from_ll
  cenv_long_as_ss cenv_long_as_szt cenv_long_as_ll
  cenv_obj_istrue cenv_obj_not

attribute [c_wp_v3_hyps_simp, c_wp_v3_simp]
  cenv_py_isnone cenv_py_is
  cenv_py_incref_fn cenv_py_decref_fn cenv_py_xincref_fn cenv_py_xdecref_fn
  cenv_py_newref_fn cenv_py_xnewref_fn
  cenv_py_type_fn cenv_py_size_fn cenv_py_isnone_fn cenv_py_istrue_fn cenv_py_isfalse_fn
  cenv_cwp_istrue cenv_cwp_isfalse cenv_cwp_setref cenv_cwp_xsetref
  cenv_pyarena_malloc_u cenv_pyarena_malloc cenv_pymem_malloc cenv_pymem_rawmalloc
  cenv_pyobj_malloc cenv_pymem_calloc cenv_pymem_free cenv_pyobj_free
  cenv_pymem_rawfree cenv_pyobj_del cenv_free
  cenv_tuple_size_fn cenv_tuple_getitem_fn cenv_list_size_fn cenv_list_getitem_fn
  cenv_dict_size_fn cenv_set_size_fn cenv_unicode_len_fn cenv_bytes_size_fn

attribute [c_wp_v3_simp]
  bindArgs_nil bindArgs_args_nil bindArgs_cons
  execStmt_some_mk execStmt_nop_mk execStmt_seq_mk
  execStmt_assignLocal_mk execStmt_assignField_mk execStmt_assignIndex_mk
  execStmt_ifElse_mk execStmt_while_zero_mk execStmt_while_succ_mk
  execStmt_ret_mk execStmt_callAssign_mk execStmt_exprStmt_mk
  execStmt_guardNull_mk execStmt_switch_mk
  switchStep_int findSwitchCase_nil findSwitchCase_cons caseKeys_nil caseKeys_cons

/-! ### Single-Pass `c_wp_v3` Tactic -/

/-- Fast, bounded, kernel-safe C-WP v3 tactic using `cond`-based `.ite` reduction
and `CState.mk`-guarded statement stepping. -/
macro "c_wp_v3" : tactic => `(tactic|
  (repeat (any_goals (first | (apply And.intro) | (intro)))
   all_goals (
     try intros
     try (simp (config := { failIfUnchanged := false, zetaDelta := true }) only
            [c_wp_v3_hyps_simp,
             CVal.int.injEq, CVal.ptr.injEq, CVal.bool.injEq, CVal.str.injEq,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte,
             Bool.not_true, Bool.not_false, Bool.not_eq_true', Bool.not_eq_false',
             Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
             Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or,
             and_true, true_and, and_false, false_and, or_true, true_or, or_false, false_or,
             beq_self_eq_true, bne_self_eq_false, ne_eq, not_false_eq_true, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] at *)
     try (simp (config := { failIfUnchanged := false }) only
            [*, runCFunc, callCFuncRet, callCFuncHeap, CState.init, c_wp_v3_simp,
             CVal.int.injEq, CVal.ptr.injEq, CVal.bool.injEq, CVal.str.injEq,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte,
             Bool.not_true, Bool.not_false, Bool.not_eq_true', Bool.not_eq_false',
             Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
             Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or,
             and_true, true_and, and_false, false_and, or_true, true_or, or_false, false_or,
             beq_self_eq_true, bne_self_eq_false, ne_eq, not_false_eq_true, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (rw [switchStep_of_not_mem (hno := by assumption)])
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_v3_simp,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (rw [switchStep_of_not_mem (hno := by assumption)])
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_v3_simp,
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
       | (simp_all (config := { failIfUnchanged := false }) only
            [Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq]; done)
       | omega
       | decide
       | (split <;>
          simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_v3_simp,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] <;>
          (first | rfl | assumption | contradiction | omega | decide))))))

end PyLean.CWP
