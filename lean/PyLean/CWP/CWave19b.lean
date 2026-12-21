import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/dictobject.c:518-539` (`dictkeys_get_index`). -/
def c_Objects_dictobject_c_dictkeys_get_index_L518_fn : CFunc :=
  { name := "dictkeys_get_index"
    pyFile := "Objects/dictobject.c"
    lineStart := 518
    lineEnd := 539
    params := ["keys", "i"]
    body := (.seq (.assignLocal "log2size" (.field (.var "keys") "dk_log2_size")) (.seq (.ifElse (.binop .lt (.var "log2size") (.int 8)) (.assignLocal "ix" (.index (.field (.var "keys") "dk_indices") (.var "i"))) (.ifElse (.binop .lt (.var "log2size") (.int 16)) (.assignLocal "ix" (.index (.field (.var "keys") "dk_indices") (.var "i"))) (.ifElse (.binop .ge (.var "log2size") (.int 32)) (.assignLocal "ix" (.index (.field (.var "keys") "dk_indices") (.var "i"))) (.assignLocal "ix" (.index (.field (.var "keys") "dk_indices") (.var "i")))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "ix"))))) }

def c_Objects_dictobject_c_dictkeys_get_index_L518_spec : Prop :=
  ∀ (h : CHeap) (o_keys : Nat) (i_i : Int),
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictkeys_get_index_L518_fn [(CVal.ptr o_keys), (CVal.int i_i)] h = (indexVal h (h.fields o_keys "dk_indices") (CVal.int i_i)))) ∧
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = false → ((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 16))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictkeys_get_index_L518_fn [(CVal.ptr o_keys), (CVal.int i_i)] h = (indexVal h (h.fields o_keys "dk_indices") (CVal.int i_i)))) ∧
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = false → ((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 16))).truthy = false → ((evalBinOp .ge (h.fields o_keys "dk_log2_size") (CVal.int 32))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictkeys_get_index_L518_fn [(CVal.ptr o_keys), (CVal.int i_i)] h = (indexVal h (h.fields o_keys "dk_indices") (CVal.int i_i)))) ∧
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = false → ((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 16))).truthy = false → ((evalBinOp .ge (h.fields o_keys "dk_log2_size") (CVal.int 32))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictkeys_get_index_L518_fn [(CVal.ptr o_keys), (CVal.int i_i)] h = (indexVal h (h.fields o_keys "dk_indices") (CVal.int i_i))))

theorem c_Objects_dictobject_c_dictkeys_get_index_L518_thm : c_Objects_dictobject_c_dictkeys_get_index_L518_spec := by unfold c_Objects_dictobject_c_dictkeys_get_index_L518_spec c_Objects_dictobject_c_dictkeys_get_index_L518_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:543-567` (`dictkeys_set_index`). -/
def c_Objects_dictobject_c_dictkeys_set_index_L543_fn : CFunc :=
  { name := "dictkeys_set_index"
    pyFile := "Objects/dictobject.c"
    lineStart := 543
    lineEnd := 567
    params := ["keys", "i", "ix"]
    body := (.seq (.assignLocal "log2size" (.field (.var "keys") "dk_log2_size")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .lt (.var "log2size") (.int 8)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignIndex (.field (.var "keys") "dk_indices") (.var "i") (.var "ix"))) (.ifElse (.binop .lt (.var "log2size") (.int 16)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignIndex (.field (.var "keys") "dk_indices") (.var "i") (.var "ix"))) (.ifElse (.binop .ge (.var "log2size") (.int 32)) (.assignIndex (.field (.var "keys") "dk_indices") (.var "i") (.var "ix")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignIndex (.field (.var "keys") "dk_indices") (.var "i") (.var "ix"))))))))) }

def c_Objects_dictobject_c_dictkeys_set_index_L543_spec : Prop :=
  ∀ (h : CHeap) (o_keys : Nat) (i_i : Int) (a_ix : CVal),
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).fields = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).fields ∧ (callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).exc = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).exc)) ∧
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = false → ((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 16))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).fields = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).fields ∧ (callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).exc = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).exc)) ∧
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = false → ((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 16))).truthy = false → ((evalBinOp .ge (h.fields o_keys "dk_log2_size") (CVal.int 32))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).fields = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).fields ∧ (callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).exc = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).exc)) ∧
    (((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 8))).truthy = false → ((evalBinOp .lt (h.fields o_keys "dk_log2_size") (CVal.int 16))).truthy = false → ((evalBinOp .ge (h.fields o_keys "dk_log2_size") (CVal.int 32))).truthy = false → ((callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).fields = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).fields ∧ (callCFuncHeap c_Objects_dictobject_c_dictkeys_set_index_L543_fn [(CVal.ptr o_keys), (CVal.int i_i), a_ix] h).exc = ((setIndexVal h (h.fields o_keys "dk_indices") (CVal.int i_i) a_ix)).exc))

theorem c_Objects_dictobject_c_dictkeys_set_index_L543_thm : c_Objects_dictobject_c_dictkeys_set_index_L543_spec := by unfold c_Objects_dictobject_c_dictkeys_set_index_L543_spec c_Objects_dictobject_c_dictkeys_set_index_L543_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:907-932` (`new_dict_impl`). -/
def c_Objects_dictobject_c_new_dict_impl_L907_fn : CFunc :=
  { name := "new_dict_impl"
    pyFile := "Objects/dictobject.c"
    lineStart := 907
    lineEnd := 932
    params := ["mp", "keys", "values", "used", "free_values_on_failure", "frozendict", "gc_track"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "mp") (.int 0)) (.seq (.exprStmt (.call "dictkeys_decref" [(.var "keys"), (.int 0)])) (.seq (.ifElse (.var "free_values_on_failure") (.exprStmt (.call "free_values" [(.var "values"), (.int 0)])) .nop) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "mp") "ma_keys" (.var "keys")) (.seq (.assignField (.var "mp") "ma_values" (.var "values")) (.seq (.assignField (.var "mp") "ma_used" (.var "used")) (.seq (.assignField (.var "mp") "_ma_watcher_tag" (.int 0)) (.seq (.ifElse (.var "frozendict") (.assignField (.var "mp") "ma_hash" (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.var "gc_track") (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 929), (.var "mp")])) .nop) (.ret (.var "mp"))))))))))) }

def c_Objects_dictobject_c_new_dict_impl_L907_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat) (a_keys : CVal) (a_values : CVal) (a_used : CVal) (a_free_values_on_failure : CVal) (a_frozendict : CVal) (a_gc_track : CVal),
    (((evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0))).truthy = true → (a_free_values_on_failure).truthy = true → (callCFuncRet c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0))).truthy = true → (a_free_values_on_failure).truthy = false → (callCFuncRet c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0))).truthy = false → (a_frozendict).truthy = true → (a_gc_track).truthy = true → (callCFuncRet c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h = (CVal.ptr o_mp))) ∧
    (((evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0))).truthy = false → (a_frozendict).truthy = true → (a_gc_track).truthy = false → ((callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "ma_keys" = a_keys ∧ (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "ma_values" = a_values ∧ (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "ma_used" = a_used ∧ (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "_ma_watcher_tag" = (CVal.int 0) ∧ callCFuncRet c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h = (CVal.ptr o_mp))) ∧
    (((evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0))).truthy = false → (a_frozendict).truthy = false → (a_gc_track).truthy = true → (callCFuncRet c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h = (CVal.ptr o_mp))) ∧
    (((evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0))).truthy = false → (a_frozendict).truthy = false → (a_gc_track).truthy = false → ((callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "ma_keys" = a_keys ∧ (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "ma_values" = a_values ∧ (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "ma_used" = a_used ∧ (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp "_ma_watcher_tag" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "_ma_watcher_tag" → f' ≠ "ma_keys" → f' ≠ "ma_used" → f' ≠ "ma_values" → (callCFuncHeap c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h).fields o_mp f' = h.fields o_mp f') ∧ callCFuncRet c_Objects_dictobject_c_new_dict_impl_L907_fn [(CVal.ptr o_mp), a_keys, a_values, a_used, a_free_values_on_failure, a_frozendict, a_gc_track] h = (CVal.ptr o_mp)))

theorem c_Objects_dictobject_c_new_dict_impl_L907_thm : c_Objects_dictobject_c_new_dict_impl_L907_spec := by unfold c_Objects_dictobject_c_new_dict_impl_L907_spec c_Objects_dictobject_c_new_dict_impl_L907_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:10748-10758` (`slot_sq_item`). -/
def c_Objects_typeobject_c_slot_sq_item_L10748_fn : CFunc :=
  { name := "slot_sq_item"
    pyFile := "Objects/typeobject.c"
    lineStart := 10748
    lineEnd := 10758
    params := ["self", "i"]
    body := (.seq (.callAssign "ival" "PyLong_FromSsize_t" [(.var "i")]) (.seq (.ifElse (.binop .eq (.var "ival") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self"), (.var "ival")])) (.seq (.callAssign "retval" "vectorcall_method" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___getitem__") "_ascii") "ob_base")), (.var "stack"), (.int 2)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ival")])) (.ret (.var "retval"))))))) }

def c_Objects_typeobject_c_slot_sq_item_L10748_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_i : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromSsize_t" [a_i] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_sq_item_L10748_fn [a_self, a_i] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromSsize_t" [a_i] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_sq_item_L10748_fn [a_self, a_i] h = (defaultCEnv "vectorcall_method" [(evalUnOp .addr (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 (fieldVal (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___getitem__") "_ascii") "ob_base")), (CVal.opaque "init_list" [a_self, (defaultCEnv "PyLong_FromSsize_t" [a_i] h).1]), (CVal.int 2)] (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2).1))

theorem c_Objects_typeobject_c_slot_sq_item_L10748_thm : c_Objects_typeobject_c_slot_sq_item_L10748_spec := by unfold c_Objects_typeobject_c_slot_sq_item_L10748_spec c_Objects_typeobject_c_slot_sq_item_L10748_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11042-11045` (`slot_tp_call`). -/
def c_Objects_typeobject_c_slot_tp_call_L11042_fn : CFunc :=
  { name := "slot_tp_call"
    pyFile := "Objects/typeobject.c"
    lineStart := 11042
    lineEnd := 11045
    params := ["self", "args", "kwds"]
    body := (.ret (.call "call_method" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___call__") "_ascii") "ob_base")), (.var "args"), (.var "kwds")])) }

def c_Objects_typeobject_c_slot_tp_call_L11042_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_typeobject_c_slot_tp_call_L11042_fn [a_self, a_args, a_kwds] h = (defaultCEnv "call_method" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___call__") "_ascii") "ob_base")), a_args, a_kwds] h).1

theorem c_Objects_typeobject_c_slot_tp_call_L11042_thm : c_Objects_typeobject_c_slot_tp_call_L11042_spec := by unfold c_Objects_typeobject_c_slot_tp_call_L11042_spec c_Objects_typeobject_c_slot_tp_call_L11042_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11059-11063` (`_Py_slot_tp_getattro`). -/
def c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_fn : CFunc :=
  { name := "_Py_slot_tp_getattro"
    pyFile := "Objects/typeobject.c"
    lineStart := 11059
    lineEnd := 11063
    params := ["self", "name"]
    body := (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self"), (.var "name")])) (.ret (.call "vectorcall_method" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___getattribute__") "_ascii") "ob_base")), (.var "stack"), (.int 2)]))) }

def c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal),
    callCFuncRet c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_fn [a_self, a_name] h = (defaultCEnv "vectorcall_method" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___getattribute__") "_ascii") "ob_base")), (CVal.opaque "init_list" [a_self, a_name]), (CVal.int 2)] h).1

theorem c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_thm : c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_spec := by unfold c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_spec c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11218-11222` (`slot_tp_iternext`). -/
def c_Objects_typeobject_c_slot_tp_iternext_L11218_fn : CFunc :=
  { name := "slot_tp_iternext"
    pyFile := "Objects/typeobject.c"
    lineStart := 11218
    lineEnd := 11222
    params := ["self"]
    body := (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self")])) (.ret (.call "vectorcall_method" [(.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___next__") "_ascii") "ob_base")), (.var "stack"), (.int 1)]))) }

def c_Objects_typeobject_c_slot_tp_iternext_L11218_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_slot_tp_iternext_L11218_fn [a_self] h = (defaultCEnv "vectorcall_method" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___next__") "_ascii") "ob_base")), (CVal.opaque "init_list" [a_self]), (CVal.int 1)] h).1

theorem c_Objects_typeobject_c_slot_tp_iternext_L11218_thm : c_Objects_typeobject_c_slot_tp_iternext_L11218_spec := by unfold c_Objects_typeobject_c_slot_tp_iternext_L11218_spec c_Objects_typeobject_c_slot_tp_iternext_L11218_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11593-11602` (`slot_am_generic`). -/
def c_Objects_typeobject_c_slot_am_generic_L11593_fn : CFunc :=
  { name := "slot_am_generic"
    pyFile := "Objects/typeobject.c"
    lineStart := 11593
    lineEnd := 11602
    params := ["self", "name"]
    body := (.seq (.callAssign "res" "_PyObject_MaybeCallSpecialNoArgs" [(.var "self"), (.var "name")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "object %.50s does not have %U method"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.var "name")])) .nop) (.ret (.var "res")))) }

def c_Objects_typeobject_c_slot_am_generic_L11593_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, a_name] h).1 (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, a_name] h).2).1))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_slot_am_generic_L11593_fn [a_self, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_slot_am_generic_L11593_fn [a_self, a_name] h = (defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, a_name] h).1)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, a_name] h).1 (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, a_name] h).2).1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_am_generic_L11593_fn [a_self, a_name] h = (defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [a_self, a_name] h).1))

theorem c_Objects_typeobject_c_slot_am_generic_L11593_thm : c_Objects_typeobject_c_slot_am_generic_L11593_spec := by unfold c_Objects_typeobject_c_slot_am_generic_L11593_spec c_Objects_typeobject_c_slot_am_generic_L11593_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11605-11608` (`slot_am_await`). -/
def c_Objects_typeobject_c_slot_am_await_L11605_fn : CFunc :=
  { name := "slot_am_await"
    pyFile := "Objects/typeobject.c"
    lineStart := 11605
    lineEnd := 11608
    params := ["self"]
    body := (.ret (.call "slot_am_generic" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___await__") "_ascii") "ob_base"))])) }

def c_Objects_typeobject_c_slot_am_await_L11605_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_slot_am_await_L11605_fn [a_self] h = (defaultCEnv "slot_am_generic" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___await__") "_ascii") "ob_base"))] h).1

theorem c_Objects_typeobject_c_slot_am_await_L11605_thm : c_Objects_typeobject_c_slot_am_await_L11605_spec := by unfold c_Objects_typeobject_c_slot_am_await_L11605_spec c_Objects_typeobject_c_slot_am_await_L11605_fn; c_wp_ext

/-- Mirror of `Objects/typeobject.c:11611-11614` (`slot_am_aiter`). -/
def c_Objects_typeobject_c_slot_am_aiter_L11611_fn : CFunc :=
  { name := "slot_am_aiter"
    pyFile := "Objects/typeobject.c"
    lineStart := 11611
    lineEnd := 11614
    params := ["self"]
    body := (.ret (.call "slot_am_generic" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___aiter__") "_ascii") "ob_base"))])) }

def c_Objects_typeobject_c_slot_am_aiter_L11611_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_slot_am_aiter_L11611_fn [a_self] h = (defaultCEnv "slot_am_generic" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___aiter__") "_ascii") "ob_base"))] h).1

theorem c_Objects_typeobject_c_slot_am_aiter_L11611_thm : c_Objects_typeobject_c_slot_am_aiter_L11611_spec := by unfold c_Objects_typeobject_c_slot_am_aiter_L11611_spec c_Objects_typeobject_c_slot_am_aiter_L11611_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:936-946` (`new_dict`). -/
def c_Objects_dictobject_c_new_dict_L936_fn : CFunc :=
  { name := "new_dict"
    pyFile := "Objects/dictobject.c"
    lineStart := 936
    lineEnd := 946
    params := ["keys", "values", "used", "free_values_on_failure"]
    body := (.seq (.callAssign "mp" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "dicts"))]) (.seq (.ifElse (.binop .eq (.var "mp") (.int 0)) (.callAssign "mp" "_PyObject_GC_New" [(.unop .addr (.var "PyDict_Type"))]) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "new_dict_impl" [(.var "mp"), (.var "keys"), (.var "values"), (.var "used"), (.var "free_values_on_failure"), (.int 0), (.int 1)]))))) }

def c_Objects_dictobject_c_new_dict_L936_spec : Prop :=
  ∀ (h : CHeap) (a_keys : CVal) (a_values : CVal) (a_used : CVal) (a_free_values_on_failure : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_new_dict_L936_fn [a_keys, a_values, a_used, a_free_values_on_failure] h = (defaultCEnv "new_dict_impl" [(defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1, a_keys, a_values, a_used, a_free_values_on_failure, (CVal.int 0), (CVal.int 1)] (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_new_dict_L936_fn [a_keys, a_values, a_used, a_free_values_on_failure] h = (defaultCEnv "new_dict_impl" [(defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1, a_keys, a_values, a_used, a_free_values_on_failure, (CVal.int 0), (CVal.int 1)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1))

theorem c_Objects_dictobject_c_new_dict_L936_thm : c_Objects_dictobject_c_new_dict_L936_spec := by unfold c_Objects_dictobject_c_new_dict_L936_spec c_Objects_dictobject_c_new_dict_L936_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:950-960` (`new_dict_untracked`). -/
def c_Objects_dictobject_c_new_dict_untracked_L950_fn : CFunc :=
  { name := "new_dict_untracked"
    pyFile := "Objects/dictobject.c"
    lineStart := 950
    lineEnd := 960
    params := ["keys", "values", "used", "free_values_on_failure"]
    body := (.seq (.callAssign "mp" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "dicts"))]) (.seq (.ifElse (.binop .eq (.var "mp") (.int 0)) (.callAssign "mp" "_PyObject_GC_New" [(.unop .addr (.var "PyDict_Type"))]) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "new_dict_impl" [(.var "mp"), (.var "keys"), (.var "values"), (.var "used"), (.var "free_values_on_failure"), (.int 0), (.int 0)]))))) }

def c_Objects_dictobject_c_new_dict_untracked_L950_spec : Prop :=
  ∀ (h : CHeap) (a_keys : CVal) (a_values : CVal) (a_used : CVal) (a_free_values_on_failure : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_new_dict_untracked_L950_fn [a_keys, a_values, a_used, a_free_values_on_failure] h = (defaultCEnv "new_dict_impl" [(defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1, a_keys, a_values, a_used, a_free_values_on_failure, (CVal.int 0), (CVal.int 0)] (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_new_dict_untracked_L950_fn [a_keys, a_values, a_used, a_free_values_on_failure] h = (defaultCEnv "new_dict_impl" [(defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1, a_keys, a_values, a_used, a_free_values_on_failure, (CVal.int 0), (CVal.int 0)] (defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "dicts"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1))

theorem c_Objects_dictobject_c_new_dict_untracked_L950_thm : c_Objects_dictobject_c_new_dict_untracked_L950_spec := by unfold c_Objects_dictobject_c_new_dict_untracked_L950_spec c_Objects_dictobject_c_new_dict_untracked_L950_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:2490-2509` (`_PyDict_GetItem_KnownHash`). -/
def c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_fn : CFunc :=
  { name := "_PyDict_GetItem_KnownHash"
    pyFile := "Objects/dictobject.c"
    lineStart := 2490
    lineEnd := 2509
    params := ["op", "key", "hash"]
    body := (.seq (.assignLocal "mp" (.var "op")) (.seq (.ifElse (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "op")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyFrozenDict_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 2497)])) (.ret (.int 0))) .nop) (.seq (.callAssign "ix" "_Py_dict_lookup" [(.var "mp"), (.var "key"), (.var "hash"), (.unop .addr (.var "value"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "value")))))) }

def c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal) (a_hash : CVal),
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1 (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_fn [a_op, a_key, a_hash] h = (CVal.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1 (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_fn [a_op, a_key, a_hash] h = CVal.null))

theorem c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_thm : c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_spec := by unfold c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_spec c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:4608-4615` (`PyDict_Size`). -/
def c_Objects_dictobject_c_PyDict_Size_L4608_fn : CFunc :=
  { name := "PyDict_Size"
    pyFile := "Objects/dictobject.c"
    lineStart := 4608
    lineEnd := 4615
    params := ["mp"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "mp") (.int 0)) (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "mp")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "mp"), (.unop .addr (.var "PyFrozenDict_Type"))])))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/dictobject.c"), (.int 4611)])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.field (.var "mp") "ma_used"))) }

def c_Objects_dictobject_c_PyDict_Size_L4608_spec : Prop :=
  ∀ (h : CHeap) (o_mp : Nat),
    (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0)) (evalUnOp .not (evalBinOp .or (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).2).1 (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mp), (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).2).2).1)))).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_Size_L4608_fn [(CVal.ptr o_mp)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_mp) (CVal.int 0)) (evalUnOp .not (evalBinOp .or (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).2).1 (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mp), (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).2).2).1)))).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_Size_L4608_fn [(CVal.ptr o_mp)] h = ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mp), (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_mp)] h).2).2).2.fields o_mp "ma_used")))

theorem c_Objects_dictobject_c_PyDict_Size_L4608_thm : c_Objects_dictobject_c_PyDict_Size_L4608_spec := by unfold c_Objects_dictobject_c_PyDict_Size_L4608_spec c_Objects_dictobject_c_PyDict_Size_L4608_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:5107-5113` (`_PyDict_ClearKeysVersionLockHeld`). -/
def c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_fn : CFunc :=
  { name := "_PyDict_ClearKeysVersionLockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 5107
    lineEnd := 5113
    params := ["op"]
    body := (.seq (.assignLocal "mp" (.var "op")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.field (.var "mp") "ma_keys") "dk_version" (.int 0)))) }

def c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (callCFuncHeap c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_fn [(CVal.ptr o_op)] h).fields = ((setFieldVal h (h.fields o_op "ma_keys") "dk_version" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_fn [(CVal.ptr o_op)] h).exc = ((setFieldVal h (h.fields o_op "ma_keys") "dk_version" (CVal.int 0))).exc

theorem c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_thm : c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_spec := by unfold c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_spec c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:5127-5135` (`_PyDict_KeysSize`). -/
def c_Objects_dictobject_c__PyDict_KeysSize_L5127_fn : CFunc :=
  { name := "_PyDict_KeysSize"
    pyFile := "Objects/dictobject.c"
    lineStart := 5127
    lineEnd := 5135
    params := ["keys"]
    body := (.seq (.assignLocal "es" (.ite (.binop .eq (.field (.var "keys") "dk_kind") (.int 0)) (.opaque "sizeof_PyDictKeyEntry" []) (.opaque "sizeof_PyDictUnicodeEntry" []))) (.seq (.assignLocal "size" (.opaque "sizeof_PyDictKeysObject" [])) (.seq (.assignLocal "size" (.binop .add (.var "size") (.binop .shl (.int 1) (.field (.var "keys") "dk_log2_index_bytes")))) (.seq (.assignLocal "size" (.binop .add (.var "size") (.binop .mul (.binop .div (.binop .shl (.binop .shl (.int 1) (.field (.var "keys") "dk_log2_size")) (.int 1)) (.int 3)) (.var "es")))) (.ret (.var "size")))))) }

def c_Objects_dictobject_c__PyDict_KeysSize_L5127_spec : Prop :=
  ∀ (h : CHeap) (o_keys : Nat),
    callCFuncRet c_Objects_dictobject_c__PyDict_KeysSize_L5127_fn [(CVal.ptr o_keys)] h = (evalBinOp .add (evalBinOp .add (CVal.opaque "sizeof_PyDictKeysObject" []) (evalBinOp .shl (CVal.int 1) ((if ((evalBinOp .eq (h.fields o_keys "dk_kind") (CVal.int 0))).truthy then ((CVal.opaque "sizeof_PyDictKeyEntry" []), h) else ((CVal.opaque "sizeof_PyDictUnicodeEntry" []), h)).2.fields o_keys "dk_log2_index_bytes"))) (evalBinOp .mul (evalBinOp .div (evalBinOp .shl (evalBinOp .shl (CVal.int 1) ((if ((evalBinOp .eq (h.fields o_keys "dk_kind") (CVal.int 0))).truthy then ((CVal.opaque "sizeof_PyDictKeyEntry" []), h) else ((CVal.opaque "sizeof_PyDictUnicodeEntry" []), h)).2.fields o_keys "dk_log2_size")) (CVal.int 1)) (CVal.int 3)) (if ((evalBinOp .eq (h.fields o_keys "dk_kind") (CVal.int 0))).truthy then ((CVal.opaque "sizeof_PyDictKeyEntry" []), h) else ((CVal.opaque "sizeof_PyDictUnicodeEntry" []), h)).1))

theorem c_Objects_dictobject_c__PyDict_KeysSize_L5127_thm : c_Objects_dictobject_c__PyDict_KeysSize_L5127_spec := by unfold c_Objects_dictobject_c__PyDict_KeysSize_L5127_spec c_Objects_dictobject_c__PyDict_KeysSize_L5127_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:6424-6431` (`dictview_len`). -/
def c_Objects_dictobject_c_dictview_len_L6424_fn : CFunc :=
  { name := "dictview_len"
    pyFile := "Objects/dictobject.c"
    lineStart := 6424
    lineEnd := 6431
    params := ["self"]
    body := (.seq (.assignLocal "dv" (.var "self")) (.seq (.assignLocal "len" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "dv") "dv_dict") (.int 0)) (.assignLocal "len" (.field (.field (.var "dv") "dv_dict") "ma_used")) .nop) (.ret (.var "len"))))) }

def c_Objects_dictobject_c_dictview_len_L6424_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .ne (h.fields o_self "dv_dict") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_dictview_len_L6424_fn [(CVal.ptr o_self)] h = (fieldVal h (h.fields o_self "dv_dict") "ma_used"))) ∧
    (((evalBinOp .ne (h.fields o_self "dv_dict") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_dictview_len_L6424_fn [(CVal.ptr o_self)] h = (CVal.int 0)))

theorem c_Objects_dictobject_c_dictview_len_L6424_thm : c_Objects_dictobject_c_dictview_len_L6424_spec := by unfold c_Objects_dictobject_c_dictview_len_L6424_spec c_Objects_dictobject_c_dictview_len_L6424_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:8151-8164` (`validate_watcher_id`). -/
def c_Objects_dictobject_c_validate_watcher_id_L8151_fn : CFunc :=
  { name := "validate_watcher_id"
    pyFile := "Objects/dictobject.c"
    lineStart := 8151
    lineEnd := 8164
    params := ["interp", "watcher_id"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "watcher_id") (.int 0)) (.binop .ge (.var "watcher_id") (.int 8))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid dict watcher ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "cb" (.index (.field (.field (.var "interp") "dict_state") "watchers") (.var "watcher_id"))) (.seq (.ifElse (.binop .eq (.var "cb") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "No dict watcher set for ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Objects_dictobject_c_validate_watcher_id_L8151_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (i_watcher_id : Int),
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_validate_watcher_id_L8151_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c_validate_watcher_id_L8151_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalBinOp .eq (indexVal h (fieldVal h (h.fields o_interp "dict_state") "watchers") (CVal.int i_watcher_id)) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_validate_watcher_id_L8151_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c_validate_watcher_id_L8151_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalBinOp .eq (indexVal h (fieldVal h (h.fields o_interp "dict_state") "watchers") (CVal.int i_watcher_id)) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_validate_watcher_id_L8151_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (CVal.int 0)))

theorem c_Objects_dictobject_c_validate_watcher_id_L8151_thm : c_Objects_dictobject_c_validate_watcher_id_L8151_spec := by unfold c_Objects_dictobject_c_validate_watcher_id_L8151_spec c_Objects_dictobject_c_validate_watcher_id_L8151_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:8171-8184` (`PyDict_Watch`). -/
def c_Objects_dictobject_c_PyDict_Watch_L8171_fn : CFunc :=
  { name := "PyDict_Watch"
    pyFile := "Objects/dictobject.c"
    lineStart := 8171
    lineEnd := 8184
    params := ["watcher_id", "dict"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Cannot watch non-dictionary")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "dict") "_ma_watcher_tag" (.binop .bor (.field (.var "dict") "_ma_watcher_tag") (.binop .shl (.int 1) (.var "watcher_id")))) (.ret (.int 0)))))) }

def c_Objects_dictobject_c_PyDict_Watch_L8171_spec : Prop :=
  ∀ (h : CHeap) (a_watcher_id : CVal) (o_dict : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_PyDict_Watch_L8171_fn [a_watcher_id, (CVal.ptr o_dict)] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c_PyDict_Watch_L8171_fn [a_watcher_id, (CVal.ptr o_dict)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).1)).truthy = false → ((defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).2).1).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_Watch_L8171_fn [a_watcher_id, (CVal.ptr o_dict)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).1)).truthy = false → ((defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).2).1).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_Watch_L8171_fn [a_watcher_id, (CVal.ptr o_dict)] h = (CVal.int 0)))

theorem c_Objects_dictobject_c_PyDict_Watch_L8171_thm : c_Objects_dictobject_c_PyDict_Watch_L8171_spec := by unfold c_Objects_dictobject_c_PyDict_Watch_L8171_spec c_Objects_dictobject_c_PyDict_Watch_L8171_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:8187-8200` (`PyDict_Unwatch`). -/
def c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn : CFunc :=
  { name := "PyDict_Unwatch"
    pyFile := "Objects/dictobject.c"
    lineStart := 8187
    lineEnd := 8200
    params := ["watcher_id", "dict"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Cannot watch non-dictionary")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "dict") "_ma_watcher_tag" (.binop .band (.field (.var "dict") "_ma_watcher_tag") (.unop .bnot (.binop .shl (.int 1) (.var "watcher_id"))))) (.ret (.int 0)))))) }

def c_Objects_dictobject_c_PyDict_Unwatch_L8187_spec : Prop :=
  ∀ (h : CHeap) (a_watcher_id : CVal) (o_dict : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn [a_watcher_id, (CVal.ptr o_dict)] h).exc.isSome = true ∧ callCFuncRet c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn [a_watcher_id, (CVal.ptr o_dict)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).1)).truthy = false → ((defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).2).1).truthy = true → (callCFuncRet c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn [a_watcher_id, (CVal.ptr o_dict)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).1)).truthy = false → ((defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_dict)] h).2).2).2).1).truthy = false → (callCFuncRet c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn [a_watcher_id, (CVal.ptr o_dict)] h = (CVal.int 0)))

theorem c_Objects_dictobject_c_PyDict_Unwatch_L8187_thm : c_Objects_dictobject_c_PyDict_Unwatch_L8187_spec := by unfold c_Objects_dictobject_c_PyDict_Unwatch_L8187_spec c_Objects_dictobject_c_PyDict_Unwatch_L8187_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:8242-8251` (`dict_event_name`). -/
def c_Objects_dictobject_c_dict_event_name_L8242_fn : CFunc :=
  { name := "dict_event_name"
    pyFile := "Objects/dictobject.c"
    lineStart := 8242
    lineEnd := 8251
    params := ["event"]
    body := (.seq (.switch (.var "event") [(0, (.ret (.str "PyDict_EVENT_ADDED"))), (1, (.ret (.str "PyDict_EVENT_MODIFIED"))), (2, (.ret (.str "PyDict_EVENT_DELETED"))), (3, (.ret (.str "PyDict_EVENT_CLONED"))), (4, (.ret (.str "PyDict_EVENT_CLEARED"))), (5, (.ret (.str "PyDict_EVENT_DEALLOCATED")))] .nop) (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Objects_dictobject_c_dict_event_name_L8242_spec : Prop :=
  ∀ (h : CHeap) (i_event : Int),
    (i_event = 0 → (callCFuncRet c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h = (CVal.str "PyDict_EVENT_ADDED"))) ∧
    (i_event = 1 → (callCFuncRet c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h = (CVal.str "PyDict_EVENT_MODIFIED"))) ∧
    (i_event = 2 → (callCFuncRet c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h = (CVal.str "PyDict_EVENT_DELETED"))) ∧
    (i_event = 3 → (callCFuncRet c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h = (CVal.str "PyDict_EVENT_CLONED"))) ∧
    (i_event = 4 → (callCFuncRet c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h = (CVal.str "PyDict_EVENT_CLEARED"))) ∧
    (i_event = 5 → (callCFuncRet c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h = (CVal.str "PyDict_EVENT_DEALLOCATED"))) ∧
    ((i_event == 0) = false → (i_event == 1) = false → (i_event == 2) = false → (i_event == 3) = false → (i_event == 4) = false → (i_event == 5) = false → ((callCFuncHeap c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Objects_dictobject_c_dict_event_name_L8242_fn [(CVal.int i_event)] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Objects_dictobject_c_dict_event_name_L8242_thm : c_Objects_dictobject_c_dict_event_name_L8242_spec := by unfold c_Objects_dictobject_c_dict_event_name_L8242_spec c_Objects_dictobject_c_dict_event_name_L8242_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:7314-7332` (`_PyObject_MaterializeManagedDict_LockHeld`). -/
def c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_fn : CFunc :=
  { name := "_PyObject_MaterializeManagedDict_LockHeld"
    pyFile := "Objects/dictobject.c"
    lineStart := 7314
    lineEnd := 7332
    params := ["obj"]
    body := (.seq (.callAssign "values" "_PyObject_InlineValues" [(.var "obj")]) (.seq (.ifElse (.field (.var "values") "valid") (.seq (.assignLocal "keys" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "ht_cached_keys")) (.callAssign "dict" "make_dict_from_instance_attributes" [(.var "keys"), (.var "values")])) (.callAssign "dict" "PyDict_New" [])) (.seq (.assignField (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict" (.var "dict")) (.ret (.var "dict"))))) }

def c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((fieldVal (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2 (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1 "valid")).truthy = true → (callCFuncRet c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_fn [a_obj] h = (defaultCEnv "make_dict_from_instance_attributes" [(fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).1 "ht_cached_keys"), (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).2).1)) ∧
    (((fieldVal (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2 (defaultCEnv "_PyObject_InlineValues" [a_obj] h).1 "valid")).truthy = false → (callCFuncRet c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_fn [a_obj] h = (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyObject_InlineValues" [a_obj] h).2).1))

theorem c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_thm : c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_spec := by unfold c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_spec c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:7995-8024` (`ensure_managed_dict`). -/
def c_Objects_dictobject_c_ensure_managed_dict_L7995_fn : CFunc :=
  { name := "ensure_managed_dict"
    pyFile := "Objects/dictobject.c"
    lineStart := 7995
    lineEnd := 8024
    params := ["obj"]
    body := (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.ifElse (.binop .and (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.field (.call "_PyObject_InlineValues" [(.var "obj")]) "valid")) (.callAssign "dict" "_PyObject_MaterializeManagedDict" [(.var "obj")]) (.seq (.callAssign "dict" "new_dict_with_shared_keys" [(.field (.var "tp") "ht_cached_keys")]) (.assignField (.call "_PyObject_ManagedDictPointer" [(.var "obj")]) "dict" (.var "dict"))))) .nop) (.ret (.var "dict")))) }

def c_Objects_dictobject_c_ensure_managed_dict_L7995_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .band (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2))) (fieldVal (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).2 (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).1 "valid"))).truthy = true → (callCFuncRet c_Objects_dictobject_c_ensure_managed_dict_L7995_fn [a_obj] h = (defaultCEnv "_PyObject_MaterializeManagedDict" [a_obj] (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .band (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2))) (fieldVal (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).2 (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).1 "valid"))).truthy = false → (callCFuncRet c_Objects_dictobject_c_ensure_managed_dict_L7995_fn [a_obj] h = (defaultCEnv "new_dict_with_shared_keys" [(fieldVal (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).1 "ht_cached_keys")] (defaultCEnv "_PyObject_InlineValues" [a_obj] (defaultCEnv "_Py_TYPE_impl" [a_obj] (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_ensure_managed_dict_L7995_fn [a_obj] h = (defaultCEnv "_PyObject_GetManagedDict" [a_obj] h).1))

theorem c_Objects_dictobject_c_ensure_managed_dict_L7995_thm : c_Objects_dictobject_c_ensure_managed_dict_L7995_spec := by unfold c_Objects_dictobject_c_ensure_managed_dict_L7995_spec c_Objects_dictobject_c_ensure_managed_dict_L7995_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:8027-8055` (`ensure_nonmanaged_dict`). -/
def c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_fn : CFunc :=
  { name := "ensure_nonmanaged_dict"
    pyFile := "Objects/dictobject.c"
    lineStart := 8027
    lineEnd := 8055
    params := ["obj", "dictptr"]
    body := (.seq (.assignLocal "dict" (.unop .deref (.var "dictptr"))) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.ifElse (.binop .and (.call "_PyType_HasFeature" [(.var "tp"), (.binop .shl (.int 1) (.int 9))]) (.field (.var "tp") "ht_cached_keys")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.callAssign "dict" "new_dict_with_shared_keys" [(.var "cached")])) (.callAssign "dict" "PyDict_New" [])) (.exprStmt (.var "dict")))) .nop) (.ret (.var "dict")))) }

def c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_dictptr : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_dictptr) (CVal.int 0))).truthy = true → ((evalBinOp .and (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1 (fieldVal (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "ht_cached_keys"))).truthy = true → (callCFuncRet c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_fn [a_obj, a_dictptr] h = (defaultCEnv "new_dict_with_shared_keys" [CVal.null] (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).1)) ∧
    (((evalBinOp .eq (evalUnOp .deref a_dictptr) (CVal.int 0))).truthy = true → ((evalBinOp .and (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1 (fieldVal (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "ht_cached_keys"))).truthy = false → (callCFuncRet c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_fn [a_obj, a_dictptr] h = (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_obj] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).2).1)) ∧
    (((evalBinOp .eq (evalUnOp .deref a_dictptr) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_fn [a_obj, a_dictptr] h = (evalUnOp .deref a_dictptr)))

theorem c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_thm : c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_spec := by unfold c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_spec c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_fn; c_wp_ext

/-- Mirror of `Objects/dictobject.c:8103-8122` (`get_next_dict_keys_version`). -/
def c_Objects_dictobject_c_get_next_dict_keys_version_L8103_fn : CFunc :=
  { name := "get_next_dict_keys_version"
    pyFile := "Objects/dictobject.c"
    lineStart := 8103
    lineEnd := 8122
    params := ["interp"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "dict_state") "next_keys_version") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "v" (.binop .add (.field (.field (.var "interp") "dict_state") "next_keys_version") (.int 1))) (.ret (.var "v")))) }

def c_Objects_dictobject_c_get_next_dict_keys_version_L8103_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "dict_state") "next_keys_version") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_dictobject_c_get_next_dict_keys_version_L8103_fn [(CVal.ptr o_interp)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "dict_state") "next_keys_version") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_dictobject_c_get_next_dict_keys_version_L8103_fn [(CVal.ptr o_interp)] h = (evalBinOp .add (fieldVal h (h.fields o_interp "dict_state") "next_keys_version") (CVal.int 1))))

theorem c_Objects_dictobject_c_get_next_dict_keys_version_L8103_thm : c_Objects_dictobject_c_get_next_dict_keys_version_L8103_spec := by unfold c_Objects_dictobject_c_get_next_dict_keys_version_L8103_spec c_Objects_dictobject_c_get_next_dict_keys_version_L8103_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:450-462` (`get_jit_code`). -/
def c_Python_optimizer_c_get_jit_code_L450_fn : CFunc :=
  { name := "get_jit_code"
    pyFile := "Python/optimizer.c"
    lineStart := 450
    lineEnd := 462
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "executor" (.var "self")) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "executor") "jit_code") (.int 0)) (.binop .eq (.field (.var "executor") "jit_size") (.int 0))) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "PyBytes_FromStringAndSize" [(.field (.var "executor") "jit_code"), (.field (.var "executor") "jit_size")])))) }

def c_Python_optimizer_c_get_jit_code_L450_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .or (evalBinOp .eq (h.fields o_self "jit_code") (CVal.int 0)) (evalBinOp .eq (h.fields o_self "jit_size") (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_optimizer_c_get_jit_code_L450_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.opaque "Py_None" []))) ∧
    (((evalBinOp .or (evalBinOp .eq (h.fields o_self "jit_code") (CVal.int 0)) (evalBinOp .eq (h.fields o_self "jit_size") (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_optimizer_c_get_jit_code_L450_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "jit_code"), (h.fields o_self "jit_size")] h).1))

theorem c_Python_optimizer_c_get_jit_code_L450_thm : c_Python_optimizer_c_get_jit_code_L450_spec := by unfold c_Python_optimizer_c_get_jit_code_L450_spec c_Python_optimizer_c_get_jit_code_L450_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:473-476` (`executor_is_gc`). -/
def c_Python_optimizer_c_executor_is_gc_L473_fn : CFunc :=
  { name := "executor_is_gc"
    pyFile := "Python/optimizer.c"
    lineStart := 473
    lineEnd := 476
    params := ["o"]
    body := (.ret (.unop .not (.call "_Py_IsImmortal" [(.var "o")]))) }

def c_Python_optimizer_c_executor_is_gc_L473_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    callCFuncRet c_Python_optimizer_c_executor_is_gc_L473_fn [a_o] h = (evalUnOp .not (defaultCEnv "_Py_IsImmortal" [a_o] h).1)

theorem c_Python_optimizer_c_executor_is_gc_L473_thm : c_Python_optimizer_c_executor_is_gc_L473_spec := by unfold c_Python_optimizer_c_executor_is_gc_L473_spec c_Python_optimizer_c_executor_is_gc_L473_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:627-645` (`compute_exit_quality`). -/
def c_Python_optimizer_c_compute_exit_quality_L627_fn : CFunc :=
  { name := "compute_exit_quality"
    pyFile := "Python/optimizer.c"
    lineStart := 627
    lineEnd := 645
    params := ["target_instr", "opcode", "tracer"]
    body := (.seq (.ifElse (.binop .eq (.var "target_instr") (.field (.field (.var "tracer") "initial_state") "close_loop_instr")) (.ret (.binop .sub (.int 2500) (.binop .mul (.int 6) (.int 4)))) (.ifElse (.binop .eq (.field (.field (.var "target_instr") "op") "code") (.int 254)) (.ret (.binop .div (.binop .mul (.int 2500) (.int 1)) (.int 8))) (.ifElse (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 181)) (.binop .eq (.var "opcode") (.int 74))) (.binop .eq (.var "opcode") (.int 75))) (.ret (.binop .sub (.binop .div (.binop .sub (.int 2500) (.binop .mul (.int 6) (.int 4))) (.int 2)) (.binop .mul (.int 10) (.int 6)))) (.ifElse (.binop .gt (.index (.var "_PyOpcode_Caches") (.index (.var "_PyOpcode_Deopt") (.var "opcode"))) (.int 0)) (.ret (.binop .div (.int 2500) (.int 80))) .nop)))) (.ret (.binop .div (.int 2500) (.int 40)))) }

def c_Python_optimizer_c_compute_exit_quality_L627_spec : Prop :=
  ∀ (h : CHeap) (o_target_instr : Nat) (i_opcode : Int) (o_tracer : Nat),
    (((evalBinOp .eq (CVal.ptr o_target_instr) (fieldVal h (h.fields o_tracer "initial_state") "close_loop_instr"))).truthy = true → (callCFuncRet c_Python_optimizer_c_compute_exit_quality_L627_fn [(CVal.ptr o_target_instr), (CVal.int i_opcode), (CVal.ptr o_tracer)] h = (evalBinOp .sub (CVal.int 2500) (evalBinOp .mul (CVal.int 6) (CVal.int 4))))) ∧
    (((evalBinOp .eq (CVal.ptr o_target_instr) (fieldVal h (h.fields o_tracer "initial_state") "close_loop_instr"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_target_instr "op") "code") (CVal.int 254))).truthy = true → (callCFuncRet c_Python_optimizer_c_compute_exit_quality_L627_fn [(CVal.ptr o_target_instr), (CVal.int i_opcode), (CVal.ptr o_tracer)] h = (evalBinOp .div (evalBinOp .mul (CVal.int 2500) (CVal.int 1)) (CVal.int 8)))) ∧
    (((evalBinOp .eq (CVal.ptr o_target_instr) (fieldVal h (h.fields o_tracer "initial_state") "close_loop_instr"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_target_instr "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.int i_opcode) (CVal.int 181)) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 74))) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 75)))).truthy = true → (callCFuncRet c_Python_optimizer_c_compute_exit_quality_L627_fn [(CVal.ptr o_target_instr), (CVal.int i_opcode), (CVal.ptr o_tracer)] h = (evalBinOp .sub (evalBinOp .div (evalBinOp .sub (CVal.int 2500) (evalBinOp .mul (CVal.int 6) (CVal.int 4))) (CVal.int 2)) (evalBinOp .mul (CVal.int 10) (CVal.int 6))))) ∧
    (((evalBinOp .eq (CVal.ptr o_target_instr) (fieldVal h (h.fields o_tracer "initial_state") "close_loop_instr"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_target_instr "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.int i_opcode) (CVal.int 181)) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 74))) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 75)))).truthy = false → ((evalBinOp .gt (indexVal h CVal.null (indexVal h CVal.null (CVal.int i_opcode))) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c_compute_exit_quality_L627_fn [(CVal.ptr o_target_instr), (CVal.int i_opcode), (CVal.ptr o_tracer)] h = (evalBinOp .div (CVal.int 2500) (CVal.int 80)))) ∧
    (((evalBinOp .eq (CVal.ptr o_target_instr) (fieldVal h (h.fields o_tracer "initial_state") "close_loop_instr"))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_target_instr "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.int i_opcode) (CVal.int 181)) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 74))) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 75)))).truthy = false → ((evalBinOp .gt (indexVal h CVal.null (indexVal h CVal.null (CVal.int i_opcode))) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c_compute_exit_quality_L627_fn [(CVal.ptr o_target_instr), (CVal.int i_opcode), (CVal.ptr o_tracer)] h = (evalBinOp .div (CVal.int 2500) (CVal.int 40))))

theorem c_Python_optimizer_c_compute_exit_quality_L627_thm : c_Python_optimizer_c_compute_exit_quality_L627_spec := by unfold c_Python_optimizer_c_compute_exit_quality_L627_spec c_Python_optimizer_c_compute_exit_quality_L627_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:649-652` (`compute_frame_penalty`). -/
def c_Python_optimizer_c_compute_frame_penalty_L649_fn : CFunc :=
  { name := "compute_frame_penalty"
    pyFile := "Python/optimizer.c"
    lineStart := 649
    lineEnd := 652
    params := ["fitness_initial"]
    body := (.ret (.binop .add (.binop .div (.var "fitness_initial") (.binop .sub (.int 16) (.int 1))) (.int 1))) }

def c_Python_optimizer_c_compute_frame_penalty_L649_spec : Prop :=
  ∀ (h : CHeap) (a_fitness_initial : CVal),
    callCFuncRet c_Python_optimizer_c_compute_frame_penalty_L649_fn [a_fitness_initial] h = (evalBinOp .add (evalBinOp .div a_fitness_initial (evalBinOp .sub (CVal.int 16) (CVal.int 1))) (CVal.int 1))

theorem c_Python_optimizer_c_compute_frame_penalty_L649_thm : c_Python_optimizer_c_compute_frame_penalty_L649_spec := by unfold c_Python_optimizer_c_compute_frame_penalty_L649_spec c_Python_optimizer_c_compute_frame_penalty_L649_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:655-664` (`is_terminator`). -/
def c_Python_optimizer_c_is_terminator_L655_fn : CFunc :=
  { name := "is_terminator"
    pyFile := "Python/optimizer.c"
    lineStart := 655
    lineEnd := 664
    params := ["uop"]
    body := (.seq (.assignLocal "opcode" (.index (.var "_PyUop_Uncached") (.field (.var "uop") "opcode"))) (.ret (.binop .or (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 300)) (.binop .eq (.var "opcode") (.int 399))) (.binop .eq (.var "opcode") (.int 524))) (.binop .eq (.var "opcode") (.int 405))))) }

def c_Python_optimizer_c_is_terminator_L655_spec : Prop :=
  ∀ (h : CHeap) (o_uop : Nat),
    callCFuncRet c_Python_optimizer_c_is_terminator_L655_fn [(CVal.ptr o_uop)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (indexVal h CVal.null (h.fields o_uop "opcode")) (CVal.int 300)) (evalBinOp .eq (indexVal h CVal.null (h.fields o_uop "opcode")) (CVal.int 399))) (evalBinOp .eq (indexVal h CVal.null (h.fields o_uop "opcode")) (CVal.int 524))) (evalBinOp .eq (indexVal h CVal.null (h.fields o_uop "opcode")) (CVal.int 405)))

theorem c_Python_optimizer_c_is_terminator_L655_thm : c_Python_optimizer_c_is_terminator_L655_spec := by unfold c_Python_optimizer_c_is_terminator_L655_spec c_Python_optimizer_c_is_terminator_L655_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:667-672` (`record_trace_transform_to_type`). -/
def c_Python_optimizer_c_record_trace_transform_to_type_L667_fn : CFunc :=
  { name := "record_trace_transform_to_type"
    pyFile := "Python/optimizer.c"
    lineStart := 667
    lineEnd := 672
    params := ["value"]
    body := (.seq (.callAssign "tp" "__cwp_Py_NewRef" [(.call "__cwp_Py_TYPE" [(.var "value")])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.var "tp")))) }

def c_Python_optimizer_c_record_trace_transform_to_type_L667_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat),
    callCFuncRet c_Python_optimizer_c_record_trace_transform_to_type_L667_fn [(CVal.ptr o_value)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_value "__type__")] h).1

theorem c_Python_optimizer_c_record_trace_transform_to_type_L667_thm : c_Python_optimizer_c_record_trace_transform_to_type_L667_spec := by unfold c_Python_optimizer_c_record_trace_transform_to_type_L667_spec c_Python_optimizer_c_record_trace_transform_to_type_L667_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:678-689` (`record_trace_transform_gen_func`). -/
def c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn : CFunc :=
  { name := "record_trace_transform_gen_func"
    pyFile := "Python/optimizer.c"
    lineStart := 678
    lineEnd := 689
    params := ["value"]
    body := (.seq (.assignLocal "func" (.int 0)) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "value"), (.unop .addr (.var "PyGen_Type"))]) (.seq (.assignLocal "f" (.field (.field (.var "value") "gi_iframe") "f_funcobj")) (.ifElse (.unop .not (.binop .eq (.field (.var "f") "bits") (.int 1))) (.callAssign "func" "__cwp_Py_NewRef" [(.call "PyStackRef_AsPyObjectBorrow" [(.var "f")])]) .nop)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.var "func"))))) }

def c_Python_optimizer_c_record_trace_transform_gen_func_L678_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat),
    (((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (evalBinOp .eq (fieldVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2 (fieldVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2.fields o_value "gi_iframe") "f_funcobj") "bits") (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn [(CVal.ptr o_value)] h = (defaultCEnv "__cwp_Py_NewRef" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2.fields o_value "gi_iframe") "f_funcobj")] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2.fields o_value "gi_iframe") "f_funcobj")] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (evalBinOp .eq (fieldVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2 (fieldVal (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2.fields o_value "gi_iframe") "f_funcobj") "bits") (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn [(CVal.ptr o_value)] h).refcnt o_value = h.refcnt o_value - 1 ∧ callCFuncRet c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn [(CVal.ptr o_value)] h = (CVal.int 0))) ∧
    (((defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((callCFuncHeap c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn [(CVal.ptr o_value)] h).refcnt o_value = h.refcnt o_value - 1 ∧ callCFuncRet c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn [(CVal.ptr o_value)] h = (CVal.int 0)))

theorem c_Python_optimizer_c_record_trace_transform_gen_func_L678_thm : c_Python_optimizer_c_record_trace_transform_gen_func_L678_spec := by unfold c_Python_optimizer_c_record_trace_transform_gen_func_L678_spec c_Python_optimizer_c_record_trace_transform_gen_func_L678_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:695-702` (`record_trace_transform_bound_method`). -/
def c_Python_optimizer_c_record_trace_transform_bound_method_L695_fn : CFunc :=
  { name := "record_trace_transform_bound_method"
    pyFile := "Python/optimizer.c"
    lineStart := 695
    lineEnd := 702
    params := ["value"]
    body := (.seq (.ifElse (.binop .eq (.call "__cwp_Py_TYPE" [(.var "value")]) (.unop .addr (.var "PyMethod_Type"))) (.ret (.var "value")) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.int 0)))) }

def c_Python_optimizer_c_record_trace_transform_bound_method_L695_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat),
    (((evalBinOp .eq (h.fields o_value "__type__") (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_optimizer_c_record_trace_transform_bound_method_L695_fn [(CVal.ptr o_value)] h = (CVal.ptr o_value))) ∧
    (((evalBinOp .eq (h.fields o_value "__type__") (evalUnOp .addr CVal.null))).truthy = false → ((callCFuncHeap c_Python_optimizer_c_record_trace_transform_bound_method_L695_fn [(CVal.ptr o_value)] h).refcnt o_value = h.refcnt o_value - 1 ∧ callCFuncRet c_Python_optimizer_c_record_trace_transform_bound_method_L695_fn [(CVal.ptr o_value)] h = (CVal.int 0)))

theorem c_Python_optimizer_c_record_trace_transform_bound_method_L695_thm : c_Python_optimizer_c_record_trace_transform_bound_method_L695_spec := by unfold c_Python_optimizer_c_record_trace_transform_bound_method_L695_spec c_Python_optimizer_c_record_trace_transform_bound_method_L695_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:45-57` (`has_space_for_executor`). -/
def c_Python_optimizer_c_has_space_for_executor_L45_fn : CFunc :=
  { name := "has_space_for_executor"
    pyFile := "Python/optimizer.c"
    lineStart := 45
    lineEnd := 57
    params := ["code", "instr"]
    body := (.seq (.ifElse (.binop .eq (.var "code") (.unop .addr (.var "_Py_InitCleanup"))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "instr") "op") "code") (.int 254)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "code") "co_executors") (.int 0)) (.ret (.int 1)) .nop) (.ret (.binop .lt (.field (.field (.var "code") "co_executors") "size") (.int 256)))))) }

def c_Python_optimizer_c_has_space_for_executor_L45_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (o_instr : Nat),
    (((evalBinOp .eq (CVal.ptr o_code) (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_optimizer_c_has_space_for_executor_L45_fn [(CVal.ptr o_code), (CVal.ptr o_instr)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_code) (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 254))).truthy = true → (callCFuncRet c_Python_optimizer_c_has_space_for_executor_L45_fn [(CVal.ptr o_code), (CVal.ptr o_instr)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_code) (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .eq (h.fields o_code "co_executors") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c_has_space_for_executor_L45_fn [(CVal.ptr o_code), (CVal.ptr o_instr)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_code) (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .eq (h.fields o_code "co_executors") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_c_has_space_for_executor_L45_fn [(CVal.ptr o_code), (CVal.ptr o_instr)] h = (evalBinOp .lt (fieldVal h (h.fields o_code "co_executors") "size") (CVal.int 256))))

theorem c_Python_optimizer_c_has_space_for_executor_L45_thm : c_Python_optimizer_c_has_space_for_executor_L45_spec := by unfold c_Python_optimizer_c_has_space_for_executor_L45_spec c_Python_optimizer_c_has_space_for_executor_L45_fn; c_wp_ext

/-- Mirror of `Python/optimizer.c:223-230` (`_Py_GetExecutor`). -/
def c_Python_optimizer_c__Py_GetExecutor_L223_fn : CFunc :=
  { name := "_Py_GetExecutor"
    pyFile := "Python/optimizer.c"
    lineStart := 223
    lineEnd := 230
    params := ["code", "offset"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "code")])) (.seq (.callAssign "executor" "get_executor_lock_held" [(.var "code"), (.var "offset")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "executor"))))) }

def c_Python_optimizer_c__Py_GetExecutor_L223_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_offset : CVal),
    callCFuncRet c_Python_optimizer_c__Py_GetExecutor_L223_fn [a_code, a_offset] h = (defaultCEnv "get_executor_lock_held" [a_code, a_offset] h).1

theorem c_Python_optimizer_c__Py_GetExecutor_L223_thm : c_Python_optimizer_c__Py_GetExecutor_L223_spec := by unfold c_Python_optimizer_c__Py_GetExecutor_L223_spec c_Python_optimizer_c__Py_GetExecutor_L223_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Objects-dictobject-c-dictkeys-get-index-L518"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictkeys_get_index"]
    statement := "dictkeys_get_index satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:518-539"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictkeys_get_index_L518_spec
    thm := some ``c_Objects_dictobject_c_dictkeys_get_index_L518_thm },
  { id := "c-wp-Objects-dictobject-c-dictkeys-set-index-L543"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictkeys_set_index"]
    statement := "dictkeys_set_index satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/dictobject.c:543-567"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictkeys_set_index_L543_spec
    thm := some ``c_Objects_dictobject_c_dictkeys_set_index_L543_thm },
  { id := "c-wp-Objects-dictobject-c-new-dict-impl-L907"
    pyFile := "Objects/dictobject.c"
    pyFns := ["new_dict_impl"]
    statement := "new_dict_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/dictobject.c:907-932"
    status := .proven
    prop := ``c_Objects_dictobject_c_new_dict_impl_L907_spec
    thm := some ``c_Objects_dictobject_c_new_dict_impl_L907_thm },
  { id := "c-wp-Objects-typeobject-c-slot-sq-item-L10748"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_sq_item"]
    statement := "slot_sq_item satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:10748-10758"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_sq_item_L10748_spec
    thm := some ``c_Objects_typeobject_c_slot_sq_item_L10748_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-call-L11042"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_call"]
    statement := "slot_tp_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11042-11045"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_call_L11042_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_call_L11042_thm },
  { id := "c-wp-Objects-typeobject-c-Py-slot-tp-getattro-L11059"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_Py_slot_tp_getattro"]
    statement := "_Py_slot_tp_getattro satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11059-11063"
    status := .proven
    prop := ``c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_spec
    thm := some ``c_Objects_typeobject_c__Py_slot_tp_getattro_L11059_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-iternext-L11218"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_iternext"]
    statement := "slot_tp_iternext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11218-11222"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_iternext_L11218_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_iternext_L11218_thm },
  { id := "c-wp-Objects-typeobject-c-slot-am-generic-L11593"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_am_generic"]
    statement := "slot_am_generic satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:11593-11602"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_am_generic_L11593_spec
    thm := some ``c_Objects_typeobject_c_slot_am_generic_L11593_thm },
  { id := "c-wp-Objects-typeobject-c-slot-am-await-L11605"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_am_await"]
    statement := "slot_am_await satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11605-11608"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_am_await_L11605_spec
    thm := some ``c_Objects_typeobject_c_slot_am_await_L11605_thm },
  { id := "c-wp-Objects-typeobject-c-slot-am-aiter-L11611"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_am_aiter"]
    statement := "slot_am_aiter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11611-11614"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_am_aiter_L11611_spec
    thm := some ``c_Objects_typeobject_c_slot_am_aiter_L11611_thm },
  { id := "c-wp-Objects-dictobject-c-new-dict-L936"
    pyFile := "Objects/dictobject.c"
    pyFns := ["new_dict"]
    statement := "new_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:936-946"
    status := .proven
    prop := ``c_Objects_dictobject_c_new_dict_L936_spec
    thm := some ``c_Objects_dictobject_c_new_dict_L936_thm },
  { id := "c-wp-Objects-dictobject-c-new-dict-untracked-L950"
    pyFile := "Objects/dictobject.c"
    pyFns := ["new_dict_untracked"]
    statement := "new_dict_untracked satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:950-960"
    status := .proven
    prop := ``c_Objects_dictobject_c_new_dict_untracked_L950_spec
    thm := some ``c_Objects_dictobject_c_new_dict_untracked_L950_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-GetItem-KnownHash-L2490"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_GetItem_KnownHash"]
    statement := "_PyDict_GetItem_KnownHash satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:2490-2509"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_spec
    thm := some ``c_Objects_dictobject_c__PyDict_GetItem_KnownHash_L2490_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Size-L4608"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Size"]
    statement := "PyDict_Size satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:4608-4615"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Size_L4608_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Size_L4608_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-ClearKeysVersionLockHeld-L5107"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_ClearKeysVersionLockHeld"]
    statement := "_PyDict_ClearKeysVersionLockHeld satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/dictobject.c:5107-5113"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_spec
    thm := some ``c_Objects_dictobject_c__PyDict_ClearKeysVersionLockHeld_L5107_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-KeysSize-L5127"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyDict_KeysSize"]
    statement := "_PyDict_KeysSize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/dictobject.c:5127-5135"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyDict_KeysSize_L5127_spec
    thm := some ``c_Objects_dictobject_c__PyDict_KeysSize_L5127_thm },
  { id := "c-wp-Objects-dictobject-c-dictview-len-L6424"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dictview_len"]
    statement := "dictview_len satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:6424-6431"
    status := .proven
    prop := ``c_Objects_dictobject_c_dictview_len_L6424_spec
    thm := some ``c_Objects_dictobject_c_dictview_len_L6424_thm },
  { id := "c-wp-Objects-dictobject-c-validate-watcher-id-L8151"
    pyFile := "Objects/dictobject.c"
    pyFns := ["validate_watcher_id"]
    statement := "validate_watcher_id satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:8151-8164"
    status := .proven
    prop := ``c_Objects_dictobject_c_validate_watcher_id_L8151_spec
    thm := some ``c_Objects_dictobject_c_validate_watcher_id_L8151_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Watch-L8171"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Watch"]
    statement := "PyDict_Watch satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:8171-8184"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Watch_L8171_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Watch_L8171_thm },
  { id := "c-wp-Objects-dictobject-c-PyDict-Unwatch-L8187"
    pyFile := "Objects/dictobject.c"
    pyFns := ["PyDict_Unwatch"]
    statement := "PyDict_Unwatch satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:8187-8200"
    status := .proven
    prop := ``c_Objects_dictobject_c_PyDict_Unwatch_L8187_spec
    thm := some ``c_Objects_dictobject_c_PyDict_Unwatch_L8187_thm },
  { id := "c-wp-Objects-dictobject-c-dict-event-name-L8242"
    pyFile := "Objects/dictobject.c"
    pyFns := ["dict_event_name"]
    statement := "dict_event_name satisfies exact postconditions on all 7 branch path(s)"
    source := "Objects/dictobject.c:8242-8251"
    status := .proven
    prop := ``c_Objects_dictobject_c_dict_event_name_L8242_spec
    thm := some ``c_Objects_dictobject_c_dict_event_name_L8242_thm },
  { id := "c-wp-Objects-dictobject-c-PyObject-MaterializeManagedDict-LockHeld-L7314"
    pyFile := "Objects/dictobject.c"
    pyFns := ["_PyObject_MaterializeManagedDict_LockHeld"]
    statement := "_PyObject_MaterializeManagedDict_LockHeld satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:7314-7332"
    status := .proven
    prop := ``c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_spec
    thm := some ``c_Objects_dictobject_c__PyObject_MaterializeManagedDict_LockHeld_L7314_thm },
  { id := "c-wp-Objects-dictobject-c-ensure-managed-dict-L7995"
    pyFile := "Objects/dictobject.c"
    pyFns := ["ensure_managed_dict"]
    statement := "ensure_managed_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:7995-8024"
    status := .proven
    prop := ``c_Objects_dictobject_c_ensure_managed_dict_L7995_spec
    thm := some ``c_Objects_dictobject_c_ensure_managed_dict_L7995_thm },
  { id := "c-wp-Objects-dictobject-c-ensure-nonmanaged-dict-L8027"
    pyFile := "Objects/dictobject.c"
    pyFns := ["ensure_nonmanaged_dict"]
    statement := "ensure_nonmanaged_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/dictobject.c:8027-8055"
    status := .proven
    prop := ``c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_spec
    thm := some ``c_Objects_dictobject_c_ensure_nonmanaged_dict_L8027_thm },
  { id := "c-wp-Objects-dictobject-c-get-next-dict-keys-version-L8103"
    pyFile := "Objects/dictobject.c"
    pyFns := ["get_next_dict_keys_version"]
    statement := "get_next_dict_keys_version satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/dictobject.c:8103-8122"
    status := .proven
    prop := ``c_Objects_dictobject_c_get_next_dict_keys_version_L8103_spec
    thm := some ``c_Objects_dictobject_c_get_next_dict_keys_version_L8103_thm },
  { id := "c-wp-Python-optimizer-c-get-jit-code-L450"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_jit_code"]
    statement := "get_jit_code satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:450-462"
    status := .proven
    prop := ``c_Python_optimizer_c_get_jit_code_L450_spec
    thm := some ``c_Python_optimizer_c_get_jit_code_L450_thm },
  { id := "c-wp-Python-optimizer-c-executor-is-gc-L473"
    pyFile := "Python/optimizer.c"
    pyFns := ["executor_is_gc"]
    statement := "executor_is_gc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:473-476"
    status := .proven
    prop := ``c_Python_optimizer_c_executor_is_gc_L473_spec
    thm := some ``c_Python_optimizer_c_executor_is_gc_L473_thm },
  { id := "c-wp-Python-optimizer-c-compute-exit-quality-L627"
    pyFile := "Python/optimizer.c"
    pyFns := ["compute_exit_quality"]
    statement := "compute_exit_quality satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/optimizer.c:627-645"
    status := .proven
    prop := ``c_Python_optimizer_c_compute_exit_quality_L627_spec
    thm := some ``c_Python_optimizer_c_compute_exit_quality_L627_thm },
  { id := "c-wp-Python-optimizer-c-compute-frame-penalty-L649"
    pyFile := "Python/optimizer.c"
    pyFns := ["compute_frame_penalty"]
    statement := "compute_frame_penalty satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:649-652"
    status := .proven
    prop := ``c_Python_optimizer_c_compute_frame_penalty_L649_spec
    thm := some ``c_Python_optimizer_c_compute_frame_penalty_L649_thm },
  { id := "c-wp-Python-optimizer-c-is-terminator-L655"
    pyFile := "Python/optimizer.c"
    pyFns := ["is_terminator"]
    statement := "is_terminator satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:655-664"
    status := .proven
    prop := ``c_Python_optimizer_c_is_terminator_L655_spec
    thm := some ``c_Python_optimizer_c_is_terminator_L655_thm },
  { id := "c-wp-Python-optimizer-c-record-trace-transform-to-type-L667"
    pyFile := "Python/optimizer.c"
    pyFns := ["record_trace_transform_to_type"]
    statement := "record_trace_transform_to_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:667-672"
    status := .proven
    prop := ``c_Python_optimizer_c_record_trace_transform_to_type_L667_spec
    thm := some ``c_Python_optimizer_c_record_trace_transform_to_type_L667_thm },
  { id := "c-wp-Python-optimizer-c-record-trace-transform-gen-func-L678"
    pyFile := "Python/optimizer.c"
    pyFns := ["record_trace_transform_gen_func"]
    statement := "record_trace_transform_gen_func satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer.c:678-689"
    status := .proven
    prop := ``c_Python_optimizer_c_record_trace_transform_gen_func_L678_spec
    thm := some ``c_Python_optimizer_c_record_trace_transform_gen_func_L678_thm },
  { id := "c-wp-Python-optimizer-c-record-trace-transform-bound-method-L695"
    pyFile := "Python/optimizer.c"
    pyFns := ["record_trace_transform_bound_method"]
    statement := "record_trace_transform_bound_method satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:695-702"
    status := .proven
    prop := ``c_Python_optimizer_c_record_trace_transform_bound_method_L695_spec
    thm := some ``c_Python_optimizer_c_record_trace_transform_bound_method_L695_thm },
  { id := "c-wp-Python-optimizer-c-has-space-for-executor-L45"
    pyFile := "Python/optimizer.c"
    pyFns := ["has_space_for_executor"]
    statement := "has_space_for_executor satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer.c:45-57"
    status := .proven
    prop := ``c_Python_optimizer_c_has_space_for_executor_L45_spec
    thm := some ``c_Python_optimizer_c_has_space_for_executor_L45_thm },
  { id := "c-wp-Python-optimizer-c-Py-GetExecutor-L223"
    pyFile := "Python/optimizer.c"
    pyFns := ["_Py_GetExecutor"]
    statement := "_Py_GetExecutor satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer.c:223-230"
    status := .proven
    prop := ``c_Python_optimizer_c__Py_GetExecutor_L223_spec
    thm := some ``c_Python_optimizer_c__Py_GetExecutor_L223_thm }
]

end PyLean.CWP.CWave19b
