import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/optimizer_symbols.c:661-670` (`_Py_uop_sym_new_null`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_fn : CFunc :=
  { name := "_Py_uop_sym_new_null"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 661
    lineEnd := 670
    params := ["ctx"]
    body := (.seq (.callAssign "null_sym" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "null_sym") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.callAssign "ref" "PyJitRef_Wrap" [(.var "null_sym")]) (.seq (.exprStmt (.call "_Py_uop_sym_set_null" [(.var "ctx"), (.var "ref")])) (.ret (.var "ref")))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_fn [a_ctx] h = (defaultCEnv "out_of_space_ref" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_fn [a_ctx] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "sym_new" [a_ctx] h).1] (defaultCEnv "sym_new" [a_ctx] h).2).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:957-966` (`_Py_uop_symbol_is_immortal`). -/
def c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_fn : CFunc :=
  { name := "_Py_uop_symbol_is_immortal"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 957
    lineEnd := 966
    params := ["sym"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 8)) (.ret (.call "_Py_IsImmortal" [(.field (.field (.var "sym") "value") "value")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 7)) (.ret (.binop .eq (.field (.field (.var "sym") "cls") "type") (.unop .addr (.var "PyBool_Type")))) .nop) (.ret (.int 0)))) }

def c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_spec : Prop :=
  ∀ (h : CHeap) (o_sym : Nat),
    (((evalBinOp .eq (h.fields o_sym "tag") (CVal.int 8))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_fn [(CVal.ptr o_sym)] h = (defaultCEnv "_Py_IsImmortal" [(fieldVal h (h.fields o_sym "value") "value")] h).1)) ∧
    (((evalBinOp .eq (h.fields o_sym "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (h.fields o_sym "tag") (CVal.int 7))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_fn [(CVal.ptr o_sym)] h = (evalBinOp .eq (fieldVal h (h.fields o_sym "cls") "type") (evalUnOp .addr CVal.null)))) ∧
    (((evalBinOp .eq (h.fields o_sym "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (h.fields o_sym "tag") (CVal.int 7))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_fn [(CVal.ptr o_sym)] h = (CVal.int 0)))

theorem c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_thm : c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_spec c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:969-976` (`_Py_uop_sym_is_compact_int`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_fn : CFunc :=
  { name := "_Py_uop_sym_is_compact_int"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 969
    lineEnd := 976
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 8)) (.ret (.call "_PyLong_CheckExactAndCompact" [(.field (.field (.var "sym") "value") "value")])) .nop) (.ret (.binop .eq (.field (.var "sym") "tag") (.int 11))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 8))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_fn [a_ref] h = (defaultCEnv "_PyLong_CheckExactAndCompact" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "value") "value")] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 8))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_fn [a_ref] h = (evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 11))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:979-983` (`_Py_uop_sym_is_immortal`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_fn : CFunc :=
  { name := "_Py_uop_sym_is_immortal"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 979
    lineEnd := 983
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.ret (.call "_Py_uop_symbol_is_immortal" [(.var "sym")]))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_fn [a_ref] h = (defaultCEnv "_Py_uop_symbol_is_immortal" [(defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:1128-1136` (`_Py_uop_sym_new_compact_int`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_fn : CFunc :=
  { name := "_Py_uop_sym_new_compact_int"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1128
    lineEnd := 1136
    params := ["ctx"]
    body := (.seq (.callAssign "sym" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "sym") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.assignField (.var "sym") "tag" (.int 11)) (.ret (.call "PyJitRef_Wrap" [(.var "sym")]))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_fn [a_ctx] h = (defaultCEnv "out_of_space_ref" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_fn [a_ctx] h = (defaultCEnv "PyJitRef_Wrap" [(defaultCEnv "sym_new" [a_ctx] h).1] (setFieldVal (defaultCEnv "sym_new" [a_ctx] h).2 (defaultCEnv "sym_new" [a_ctx] h).1 "tag" (CVal.int 11))).1))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:1563-1571` (`make_bottom`). -/
def c_Python_optimizer_symbols_c_make_bottom_L1563_fn : CFunc :=
  { name := "make_bottom"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1563
    lineEnd := 1571
    params := ["ctx"]
    body := (.seq (.callAssign "sym" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "sym") (.int 0)) (.ret (.call "out_of_space" [(.var "ctx")])) .nop) (.seq (.assignField (.var "sym") "tag" (.int 4)) (.ret (.var "sym"))))) }

def c_Python_optimizer_symbols_c_make_bottom_L1563_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c_make_bottom_L1563_fn [a_ctx] h = (defaultCEnv "out_of_space" [a_ctx] (defaultCEnv "sym_new" [a_ctx] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "sym_new" [a_ctx] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c_make_bottom_L1563_fn [a_ctx] h = (defaultCEnv "sym_new" [a_ctx] h).1))

theorem c_Python_optimizer_symbols_c_make_bottom_L1563_thm : c_Python_optimizer_symbols_c_make_bottom_L1563_spec := by unfold c_Python_optimizer_symbols_c_make_bottom_L1563_spec c_Python_optimizer_symbols_c_make_bottom_L1563_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:29-38` (`code_event_name`). -/
def c_Objects_codeobject_c_code_event_name_L29_fn : CFunc :=
  { name := "code_event_name"
    pyFile := "Objects/codeobject.c"
    lineStart := 29
    lineEnd := 38
    params := ["event"]
    body := (.seq (.switch (.var "event") [(0, (.ret (.str "PY_CODE_EVENT_CREATE"))), (1, (.ret (.str "PY_CODE_EVENT_DESTROY")))] .nop) (.exprStmt (.call "__builtin_unreachable" []))) }

def c_Objects_codeobject_c_code_event_name_L29_spec : Prop :=
  ∀ (h : CHeap) (i_event : Int),
    (i_event = 0 → (callCFuncRet c_Objects_codeobject_c_code_event_name_L29_fn [(CVal.int i_event)] h = (CVal.str "PY_CODE_EVENT_CREATE"))) ∧
    (i_event = 1 → (callCFuncRet c_Objects_codeobject_c_code_event_name_L29_fn [(CVal.int i_event)] h = (CVal.str "PY_CODE_EVENT_DESTROY"))) ∧
    ((i_event == 0) = false → (i_event == 1) = false → ((callCFuncHeap c_Objects_codeobject_c_code_event_name_L29_fn [(CVal.int i_event)] h).fields = ((defaultCEnv "__builtin_unreachable" [] h).2).fields ∧ (callCFuncHeap c_Objects_codeobject_c_code_event_name_L29_fn [(CVal.int i_event)] h).exc = ((defaultCEnv "__builtin_unreachable" [] h).2).exc))

theorem c_Objects_codeobject_c_code_event_name_L29_thm : c_Objects_codeobject_c_code_event_name_L29_spec := by unfold c_Objects_codeobject_c_code_event_name_L29_spec c_Objects_codeobject_c_code_event_name_L29_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:84-95` (`validate_watcher_id`). -/
def c_Objects_codeobject_c_validate_watcher_id_L84_fn : CFunc :=
  { name := "validate_watcher_id"
    pyFile := "Objects/codeobject.c"
    lineStart := 84
    lineEnd := 95
    params := ["interp", "watcher_id"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "watcher_id") (.int 0)) (.binop .ge (.var "watcher_id") (.int 8))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid code watcher ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.index (.field (.var "interp") "code_watchers") (.var "watcher_id"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "No code watcher set for ID %d"), (.var "watcher_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Objects_codeobject_c_validate_watcher_id_L84_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (i_watcher_id : Int),
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c_validate_watcher_id_L84_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_codeobject_c_validate_watcher_id_L84_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal h (h.fields o_interp "code_watchers") (CVal.int i_watcher_id)))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c_validate_watcher_id_L84_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h).exc.isSome = true ∧ callCFuncRet c_Objects_codeobject_c_validate_watcher_id_L84_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (CVal.int i_watcher_id) (CVal.int 0)) (evalBinOp .ge (CVal.int i_watcher_id) (CVal.int 8)))).truthy = false → ((evalUnOp .not (indexVal h (h.fields o_interp "code_watchers") (CVal.int i_watcher_id)))).truthy = false → (callCFuncRet c_Objects_codeobject_c_validate_watcher_id_L84_fn [(CVal.ptr o_interp), (CVal.int i_watcher_id)] h = (CVal.int 0)))

theorem c_Objects_codeobject_c_validate_watcher_id_L84_thm : c_Objects_codeobject_c_validate_watcher_id_L84_spec := by unfold c_Objects_codeobject_c_validate_watcher_id_L84_spec c_Objects_codeobject_c_validate_watcher_id_L84_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:624-643` (`get_line_delta`). -/
def c_Objects_codeobject_c_get_line_delta_L624_fn : CFunc :=
  { name := "get_line_delta"
    pyFile := "Objects/codeobject.c"
    lineStart := 624
    lineEnd := 643
    params := ["ptr"]
    body := (.seq (.assignLocal "code" (.binop .band (.binop .shr (.unop .deref (.var "ptr")) (.int 3)) (.int 15))) (.switch (.var "code") [(15, (.ret (.int 0))), (13, .nop), (10, (.ret (.int 0))), (11, (.ret (.int 1))), (12, (.ret (.int 2)))] (.ret (.int 0)))) }

def c_Objects_codeobject_c_get_line_delta_L624_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal),
    ((evalBinOp .band (evalBinOp .shr (evalUnOp .deref a_ptr) (CVal.int 3)) (CVal.int 15)) = CVal.int 15 → (callCFuncRet c_Objects_codeobject_c_get_line_delta_L624_fn [a_ptr] h = (CVal.int 0))) ∧
    ((evalBinOp .band (evalBinOp .shr (evalUnOp .deref a_ptr) (CVal.int 3)) (CVal.int 15)) = CVal.int 13 → ((callCFuncHeap c_Objects_codeobject_c_get_line_delta_L624_fn [a_ptr] h) = h)) ∧
    ((evalBinOp .band (evalBinOp .shr (evalUnOp .deref a_ptr) (CVal.int 3)) (CVal.int 15)) = CVal.int 10 → (callCFuncRet c_Objects_codeobject_c_get_line_delta_L624_fn [a_ptr] h = (CVal.int 0))) ∧
    ((evalBinOp .band (evalBinOp .shr (evalUnOp .deref a_ptr) (CVal.int 3)) (CVal.int 15)) = CVal.int 11 → (callCFuncRet c_Objects_codeobject_c_get_line_delta_L624_fn [a_ptr] h = (CVal.int 1))) ∧
    ((evalBinOp .band (evalBinOp .shr (evalUnOp .deref a_ptr) (CVal.int 3)) (CVal.int 15)) = CVal.int 12 → (callCFuncRet c_Objects_codeobject_c_get_line_delta_L624_fn [a_ptr] h = (CVal.int 2))) ∧
    ((∀ k ∈ [15, 13, 10, 11, 12], (evalBinOp .band (evalBinOp .shr (evalUnOp .deref a_ptr) (CVal.int 3)) (CVal.int 15)) ≠ CVal.int k) → (callCFuncRet c_Objects_codeobject_c_get_line_delta_L624_fn [a_ptr] h = (CVal.int 0)))

theorem c_Objects_codeobject_c_get_line_delta_L624_thm : c_Objects_codeobject_c_get_line_delta_L624_spec := by unfold c_Objects_codeobject_c_get_line_delta_L624_spec c_Objects_codeobject_c_get_line_delta_L624_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:708-733` (`_Py_uop_sym_get_probable_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn : CFunc :=
  { name := "_Py_uop_sym_get_probable_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 708
    lineEnd := 733
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, .nop), (15, (.ret (.unop .addr (.var "PyGen_Type")))), (13, (.ret (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "recorded_value") "value")]))), (14, (.ret (.field (.field (.var "sym") "recorded_type") "type")))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 2 → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h).fields = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h).exc = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).exc)) ∧
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 15 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h = (evalUnOp .addr CVal.null))) ∧
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 13 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h = (defaultCEnv "__cwp_Py_TYPE" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "recorded_value") "value")] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1)) ∧
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 14 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h = (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "recorded_type") "type"))) ∧
    ((∀ k ∈ [2, 15, 13, 14], (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") ≠ CVal.int k) → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h).fields = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn [a_ref] h).exc = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).exc))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:769-772` (`_Py_uop_sym_has_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_fn : CFunc :=
  { name := "_Py_uop_sym_has_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 769
    lineEnd := 772
    params := ["sym"]
    body := (.ret (.binop .ne (.call "_Py_uop_sym_get_type" [(.var "sym")]) (.int 0))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_spec : Prop :=
  ∀ (h : CHeap) (a_sym : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_fn [a_sym] h = (evalBinOp .ne (defaultCEnv "_Py_uop_sym_get_type" [a_sym] h).1 (CVal.int 0))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_thm : c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_spec c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:775-779` (`_Py_uop_sym_matches_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_fn : CFunc :=
  { name := "_Py_uop_sym_matches_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 775
    lineEnd := 779
    params := ["sym", "typ"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "typ") (.int 0)) (.call "PyType_Check" [(.var "typ")]))])) (.ret (.binop .eq (.call "_Py_uop_sym_get_type" [(.var "sym")]) (.var "typ")))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_spec : Prop :=
  ∀ (h : CHeap) (a_sym : CVal) (a_typ : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_fn [a_sym, a_typ] h = (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type" [a_sym] (defaultCEnv "PyType_Check" [a_typ] h).2).1 a_typ)

theorem c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_thm : c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_spec c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:782-785` (`_Py_uop_sym_matches_type_version`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_fn : CFunc :=
  { name := "_Py_uop_sym_matches_type_version"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 782
    lineEnd := 785
    params := ["sym", "version"]
    body := (.ret (.binop .eq (.call "_Py_uop_sym_get_type_version" [(.var "sym")]) (.var "version"))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_spec : Prop :=
  ∀ (h : CHeap) (a_sym : CVal) (a_version : CVal),
    callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_fn [a_sym, a_version] h = (evalBinOp .eq (defaultCEnv "_Py_uop_sym_get_type_version" [a_sym] h).1 a_version)

theorem c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_thm : c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_spec c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:788-812` (`_Py_uop_sym_get_probable_value`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn : CFunc :=
  { name := "_Py_uop_sym_get_probable_value"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 788
    lineEnd := 812
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, .nop), (13, (.ret (.field (.field (.var "sym") "recorded_value") "value"))), (8, (.ret (.field (.field (.var "sym") "value") "value")))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 2 → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn [a_ref] h).fields = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn [a_ref] h).exc = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).exc)) ∧
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 13 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn [a_ref] h = (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "recorded_value") "value"))) ∧
    ((fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") = CVal.int 8 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn [a_ref] h = (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "value") "value"))) ∧
    ((∀ k ∈ [2, 13, 8], (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") ≠ CVal.int k) → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn [a_ref] h).fields = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn [a_ref] h).exc = ((defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).exc))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:815-828` (`_Py_uop_sym_get_probable_func_code`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_fn : CFunc :=
  { name := "_Py_uop_sym_get_probable_func_code"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 815
    lineEnd := 828
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 15)) (.ret (.call "PyFunction_GET_CODE" [(.field (.field (.var "sym") "recorded_gen_func") "func")])) .nop) (.seq (.callAssign "obj" "_Py_uop_sym_get_probable_value" [(.var "ref")]) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyFunction_Type"))]) (.ret (.call "PyFunction_GET_CODE" [(.var "obj")])) .nop) .nop) (.ret (.int 0)))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_fn [a_ref] h = (defaultCEnv "PyFunction_GET_CODE" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "recorded_gen_func") "func")] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = false → ((evalBinOp .ne (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1 (CVal.int 0))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).1).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_fn [a_ref] h = (defaultCEnv "PyFunction_GET_CODE" [(defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1] (defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = false → ((evalBinOp .ne (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1 (CVal.int 0))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).1).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_fn [a_ref] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = false → ((evalBinOp .ne (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_fn [a_ref] h = (CVal.int 0)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:831-842` (`_Py_uop_sym_get_probable_function`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_fn : CFunc :=
  { name := "_Py_uop_sym_get_probable_function"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 831
    lineEnd := 842
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 15)) (.ret (.field (.field (.var "sym") "recorded_gen_func") "func")) .nop) (.seq (.callAssign "obj" "_Py_uop_sym_get_probable_value" [(.var "ref")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "obj") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyFunction_Type"))])) (.ret (.var "obj")) .nop) (.ret (.int 0)))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_fn [a_ref] h = (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "recorded_gen_func") "func"))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = false → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1 (CVal.int 0)) (defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).1)).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_fn [a_ref] h = (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 15))).truthy = false → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1 (CVal.int 0)) (defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_uop_sym_get_probable_value" [a_ref] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).1)).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_fn [a_ref] h = (CVal.int 0)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_fn; c_wp_ext

/-- Mirror of `Python/optimizer_symbols.c:940-953` (`_Py_uop_sym_tuple_length`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_fn : CFunc :=
  { name := "_Py_uop_sym_tuple_length"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 940
    lineEnd := 953
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 8)) (.seq (.assignLocal "tuple" (.field (.field (.var "sym") "value") "value")) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "tuple"), (.unop .addr (.var "PyTuple_Type"))]) (.ret (.call "__cwp_PyTuple_GET_SIZE" [(.var "tuple")])) .nop)) (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 9)) (.ret (.field (.field (.var "sym") "tuple") "length")) .nop)) (.ret (.unop .neg (.int 1))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 8))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "value") "value"), (evalUnOp .addr CVal.null)] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_fn [a_ref] h = (defaultCEnv "__cwp_PyTuple_GET_SIZE" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "value") "value")] (defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "value") "value"), (evalUnOp .addr CVal.null)] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).2).1)) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 8))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "value") "value"), (evalUnOp .addr CVal.null)] (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2).1).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_fn [a_ref] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 9))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_fn [a_ref] h = (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tuple") "length"))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).2 (defaultCEnv "PyJitRef_Unwrap" [a_ref] h).1 "tag") (CVal.int 9))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_fn [a_ref] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_thm : c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_spec c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:2194-2197` (`_PyCode_Clear_Executors`). -/
def c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_fn : CFunc :=
  { name := "_PyCode_Clear_Executors"
    pyFile := "Objects/codeobject.c"
    lineStart := 2194
    lineEnd := 2197
    params := ["code"]
    body := (.exprStmt (.call "clear_executors" [(.var "code")])) }

def c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    (callCFuncHeap c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_fn [a_code] h).fields = ((defaultCEnv "clear_executors" [a_code] h).2).fields ∧
    (callCFuncHeap c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_fn [a_code] h).exc = ((defaultCEnv "clear_executors" [a_code] h).2).exc

theorem c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_thm : c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_spec := by unfold c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_spec c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3098-3127` (`intern_one_constant`). -/
def c_Objects_codeobject_c_intern_one_constant_L3098_fn : CFunc :=
  { name := "intern_one_constant"
    pyFile := "Objects/codeobject.c"
    lineStart := 3098
    lineEnd := 3127
    params := ["op"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "consts" (.field (.field (.var "interp") "code_state") "constants")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "entry" "_Py_hashtable_get_entry" [(.var "consts"), (.var "op")]) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.seq (.ifElse (.binop .ne (.call "_Py_hashtable_set" [(.var "consts"), (.var "op"), (.var "op")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_Py_SetImmortal" [(.var "op")])) (.ret (.var "op")))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.field (.var "entry") "value")))))))) }

def c_Objects_codeobject_c_intern_one_constant_L3098_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalBinOp .eq (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (defaultCEnv "_Py_hashtable_set" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op, a_op] (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c_intern_one_constant_L3098_fn [a_op] h).exc.isSome = true ∧ callCFuncRet c_Objects_codeobject_c_intern_one_constant_L3098_fn [a_op] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (defaultCEnv "_Py_hashtable_set" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op, a_op] (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_intern_one_constant_L3098_fn [a_op] h = a_op)) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_intern_one_constant_L3098_fn [a_op] h = (fieldVal (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_Py_hashtable_get_entry" [(fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "code_state") "constants"), a_op] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 "value")))

theorem c_Objects_codeobject_c_intern_one_constant_L3098_thm : c_Objects_codeobject_c_intern_one_constant_L3098_spec := by unfold c_Objects_codeobject_c_intern_one_constant_L3098_spec c_Objects_codeobject_c_intern_one_constant_L3098_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3197-3221` (`hash_const`). -/
def c_Objects_codeobject_c_hash_const_L3197_fn : CFunc :=
  { name := "hash_const"
    pyFile := "Objects/codeobject.c"
    lineStart := 3197
    lineEnd := 3221
    params := ["key"]
    body := (.seq (.assignLocal "op" (.var "key")) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.assignLocal "s" (.var "op")) (.seq (.assignLocal "data" (.opaque "init_list" [(.field (.var "s") "start"), (.field (.var "s") "stop"), (.field (.var "s") "step")])) (.ret (.call "Py_HashBuffer" [(.unop .addr (.var "data")), (.opaque "sizeof_" [])])))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "size" "PyTuple_GET_SIZE" [(.var "op")]) (.seq (.assignLocal "data" (.field (.var "op") "ob_item")) (.ret (.call "Py_HashBuffer" [(.var "data"), (.binop .mul (.opaque "sizeof_PyObject__" []) (.var "size"))])))) .nop)) (.seq (.callAssign "h" "PyObject_Hash" [(.var "op")]) (.seq (.ifElse (.binop .eq (.var "h") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.var "key"))) .nop) (.ret (.var "h")))))) }

def c_Objects_codeobject_c_hash_const_L3197_spec : Prop :=
  ∀ (h : CHeap) (o_key : Nat),
    (((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Objects_codeobject_c_hash_const_L3197_fn [(CVal.ptr o_key)] h = (defaultCEnv "Py_HashBuffer" [(evalUnOp .addr (CVal.opaque "init_list" [((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2.fields o_key "start"), ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2.fields o_key "stop"), ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2.fields o_key "step")])), (CVal.opaque "sizeof_" [])] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).1).truthy = true → (callCFuncRet c_Objects_codeobject_c_hash_const_L3197_fn [(CVal.ptr o_key)] h = (defaultCEnv "Py_HashBuffer" [((defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).2).2.fields o_key "ob_item"), (evalBinOp .mul (CVal.opaque "sizeof_PyObject__" []) (defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).2).1)] (defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_key)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).2).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(CVal.ptr o_key)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c_hash_const_L3197_fn [(CVal.ptr o_key)] h).exc = none ∧ callCFuncRet c_Objects_codeobject_c_hash_const_L3197_fn [(CVal.ptr o_key)] h = (CVal.ptr o_key))) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(CVal.ptr o_key)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_codeobject_c_hash_const_L3197_fn [(CVal.ptr o_key)] h = (defaultCEnv "PyObject_Hash" [(CVal.ptr o_key)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_key), (evalUnOp .addr CVal.null)] h).2).2).1))

theorem c_Objects_codeobject_c_hash_const_L3197_thm : c_Objects_codeobject_c_hash_const_L3197_spec := by unfold c_Objects_codeobject_c_hash_const_L3197_spec c_Objects_codeobject_c_hash_const_L3197_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3306-3313` (`_Py_ReserveTLBCIndex`). -/
def c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_fn : CFunc :=
  { name := "_Py_ReserveTLBCIndex"
    pyFile := "Objects/codeobject.c"
    lineStart := 3306
    lineEnd := 3313
    params := ["interp"]
    body := (.seq (.ifElse (.field (.field (.var "interp") "config") "tlbc_enabled") (.ret (.call "_PyIndexPool_AllocIndex" [(.unop .addr (.field (.var "interp") "tlbc_indices"))])) .nop) (.ret (.int 0))) }

def c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((fieldVal h (h.fields o_interp "config") "tlbc_enabled")).truthy = true → (callCFuncRet c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_fn [(CVal.ptr o_interp)] h = (defaultCEnv "_PyIndexPool_AllocIndex" [(evalUnOp .addr (h.fields o_interp "tlbc_indices"))] h).1)) ∧
    (((fieldVal h (h.fields o_interp "config") "tlbc_enabled")).truthy = false → (callCFuncRet c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_fn [(CVal.ptr o_interp)] h = (CVal.int 0)))

theorem c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_thm : c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_spec := by unfold c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_spec c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3316-3321` (`_Py_UnreserveTLBCIndex`). -/
def c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_fn : CFunc :=
  { name := "_Py_UnreserveTLBCIndex"
    pyFile := "Objects/codeobject.c"
    lineStart := 3316
    lineEnd := 3321
    params := ["interp", "index"]
    body := (.ifElse (.field (.field (.var "interp") "config") "tlbc_enabled") (.exprStmt (.call "_PyIndexPool_FreeIndex" [(.unop .addr (.field (.var "interp") "tlbc_indices")), (.var "index")])) .nop) }

def c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_index : CVal),
    (((fieldVal h (h.fields o_interp "config") "tlbc_enabled")).truthy = true → ((callCFuncHeap c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_fn [(CVal.ptr o_interp), a_index] h).fields = ((defaultCEnv "_PyIndexPool_FreeIndex" [(evalUnOp .addr (h.fields o_interp "tlbc_indices")), a_index] h).2).fields ∧ (callCFuncHeap c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_fn [(CVal.ptr o_interp), a_index] h).exc = ((defaultCEnv "_PyIndexPool_FreeIndex" [(evalUnOp .addr (h.fields o_interp "tlbc_indices")), a_index] h).2).exc)) ∧
    (((fieldVal h (h.fields o_interp "config") "tlbc_enabled")).truthy = false → ((callCFuncHeap c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_fn [(CVal.ptr o_interp), a_index] h) = h))

theorem c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_thm : c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_spec := by unfold c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_spec c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3324-3328` (`_Py_ClearTLBCIndex`). -/
def c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_fn : CFunc :=
  { name := "_Py_ClearTLBCIndex"
    pyFile := "Objects/codeobject.c"
    lineStart := 3324
    lineEnd := 3328
    params := ["tstate"]
    body := (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.exprStmt (.call "_Py_UnreserveTLBCIndex" [(.var "interp"), (.field (.var "tstate") "tlbc_index")]))) }

def c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_fn [(CVal.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_UnreserveTLBCIndex" [(h.fields o_tstate "interp"), (h.fields o_tstate "tlbc_index")] h).2).fields ∧
    (callCFuncHeap c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_fn [(CVal.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_UnreserveTLBCIndex" [(h.fields o_tstate "interp"), (h.fields o_tstate "tlbc_index")] h).2).exc

theorem c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_thm : c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_spec := by unfold c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_spec c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3331-3341` (`_PyCodeArray_New`). -/
def c_Objects_codeobject_c__PyCodeArray_New_L3331_fn : CFunc :=
  { name := "_PyCodeArray_New"
    pyFile := "Objects/codeobject.c"
    lineStart := 3331
    lineEnd := 3341
    params := ["size"]
    body := (.seq (.callAssign "arr" "PyMem_Calloc" [(.int 1), (.binop .add (.opaque "OffsetOfExpr" []) (.binop .mul (.opaque "sizeof_void__" []) (.var "size")))]) (.seq (.ifElse (.binop .eq (.var "arr") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "arr") "size" (.var "size")) (.ret (.var "arr"))))) }

def c_Objects_codeobject_c__PyCodeArray_New_L3331_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(CVal.int 1), (evalBinOp .add (CVal.opaque "OffsetOfExpr" []) (evalBinOp .mul (CVal.opaque "sizeof_void__" []) a_size))] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c__PyCodeArray_New_L3331_fn [a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_codeobject_c__PyCodeArray_New_L3331_fn [a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(CVal.int 1), (evalBinOp .add (CVal.opaque "OffsetOfExpr" []) (evalBinOp .mul (CVal.opaque "sizeof_void__" []) a_size))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCodeArray_New_L3331_fn [a_size] h = (defaultCEnv "PyMem_Calloc" [(CVal.int 1), (evalBinOp .add (CVal.opaque "OffsetOfExpr" []) (evalBinOp .mul (CVal.opaque "sizeof_void__" []) a_size))] h).1))

theorem c_Objects_codeobject_c__PyCodeArray_New_L3331_thm : c_Objects_codeobject_c__PyCodeArray_New_L3331_spec := by unfold c_Objects_codeobject_c__PyCodeArray_New_L3331_spec c_Objects_codeobject_c__PyCodeArray_New_L3331_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3413-3423` (`get_tlbc_lock_held`). -/
def c_Objects_codeobject_c_get_tlbc_lock_held_L3413_fn : CFunc :=
  { name := "get_tlbc_lock_held"
    pyFile := "Objects/codeobject.c"
    lineStart := 3413
    lineEnd := 3423
    params := ["co"]
    body := (.seq (.assignLocal "tlbc" (.field (.var "co") "co_tlbc")) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.assignLocal "idx" (.field (.var "tstate") "tlbc_index")) (.seq (.ifElse (.binop .and (.binop .lt (.var "idx") (.field (.var "tlbc") "size")) (.binop .ne (.index (.field (.var "tlbc") "entries") (.var "idx")) (.int 0))) (.ret (.index (.field (.var "tlbc") "entries") (.var "idx"))) .nop) (.seq (.assignLocal "interp" (.field (.field (.var "tstate") "base") "interp")) (.ret (.call "create_tlbc_lock_held" [(.var "interp"), (.var "co"), (.var "idx")]))))))) }

def c_Objects_codeobject_c_get_tlbc_lock_held_L3413_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat),
    (((evalBinOp .and (evalBinOp .lt (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "tlbc_index") (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (h.fields o_co "co_tlbc") "size")) (evalBinOp .ne (indexVal (defaultCEnv "PyThreadState_Get" [] h).2 (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (h.fields o_co "co_tlbc") "entries") (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "tlbc_index")) (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_codeobject_c_get_tlbc_lock_held_L3413_fn [(CVal.ptr o_co)] h = (indexVal (defaultCEnv "PyThreadState_Get" [] h).2 (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (h.fields o_co "co_tlbc") "entries") (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "tlbc_index")))) ∧
    (((evalBinOp .and (evalBinOp .lt (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "tlbc_index") (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (h.fields o_co "co_tlbc") "size")) (evalBinOp .ne (indexVal (defaultCEnv "PyThreadState_Get" [] h).2 (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (h.fields o_co "co_tlbc") "entries") (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "tlbc_index")) (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_codeobject_c_get_tlbc_lock_held_L3413_fn [(CVal.ptr o_co)] h = (defaultCEnv "create_tlbc_lock_held" [(fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "base") "interp"), (CVal.ptr o_co), (fieldVal (defaultCEnv "PyThreadState_Get" [] h).2 (defaultCEnv "PyThreadState_Get" [] h).1 "tlbc_index")] (defaultCEnv "PyThreadState_Get" [] h).2).1))

theorem c_Objects_codeobject_c_get_tlbc_lock_held_L3413_thm : c_Objects_codeobject_c_get_tlbc_lock_held_L3413_spec := by unfold c_Objects_codeobject_c_get_tlbc_lock_held_L3413_spec c_Objects_codeobject_c_get_tlbc_lock_held_L3413_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3426-3433` (`_PyCode_GetTLBC`). -/
def c_Objects_codeobject_c__PyCode_GetTLBC_L3426_fn : CFunc :=
  { name := "_PyCode_GetTLBC"
    pyFile := "Objects/codeobject.c"
    lineStart := 3426
    lineEnd := 3433
    params := ["co"]
    body := (.seq (.seq (.callAssign "_cs_tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyCriticalSection_Begin" [(.var "_cs_tstate"), (.unop .addr (.var "_py_cs")), (.var "co")])) (.seq (.callAssign "result" "get_tlbc_lock_held" [(.var "co")]) (.exprStmt (.call "_PyCriticalSection_End" [(.var "_cs_tstate"), (.unop .addr (.var "_py_cs"))]))))) (.ret (.var "result"))) }

def c_Objects_codeobject_c__PyCode_GetTLBC_L3426_spec : Prop :=
  ∀ (h : CHeap) (a_co : CVal),
    callCFuncRet c_Objects_codeobject_c__PyCode_GetTLBC_L3426_fn [a_co] h = (defaultCEnv "get_tlbc_lock_held" [a_co] (defaultCEnv "_PyCriticalSection_Begin" [(defaultCEnv "_PyThreadState_GET" [] h).1, (evalUnOp .addr CVal.null), a_co] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Objects_codeobject_c__PyCode_GetTLBC_L3426_thm : c_Objects_codeobject_c__PyCode_GetTLBC_L3426_spec := by unfold c_Objects_codeobject_c__PyCode_GetTLBC_L3426_spec c_Objects_codeobject_c__PyCode_GetTLBC_L3426_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3442-3446` (`flag_is_set`). -/
def c_Objects_codeobject_c_flag_is_set_L3442_fn : CFunc :=
  { name := "flag_is_set"
    pyFile := "Objects/codeobject.c"
    lineStart := 3442
    lineEnd := 3446
    params := ["flags", "idx"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .and (.binop .lt (.var "idx") (.field (.var "flags") "size")) (.index (.field (.var "flags") "flags") (.var "idx"))))) }

def c_Objects_codeobject_c_flag_is_set_L3442_spec : Prop :=
  ∀ (h : CHeap) (o_flags : Nat) (i_idx : Int),
    callCFuncRet c_Objects_codeobject_c_flag_is_set_L3442_fn [(CVal.ptr o_flags), (CVal.int i_idx)] h = (evalBinOp .and (evalBinOp .lt (CVal.int i_idx) (h.fields o_flags "size")) (indexVal h (h.fields o_flags "flags") (CVal.int i_idx)))

theorem c_Objects_codeobject_c_flag_is_set_L3442_thm : c_Objects_codeobject_c_flag_is_set_L3442_spec := by unfold c_Objects_codeobject_c_flag_is_set_L3442_spec c_Objects_codeobject_c_flag_is_set_L3442_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3481-3488` (`clear_get_code_args`). -/
def c_Objects_codeobject_c_clear_get_code_args_L3481_fn : CFunc :=
  { name := "clear_get_code_args"
    pyFile := "Objects/codeobject.c"
    lineStart := 3481
    lineEnd := 3488
    params := ["args"]
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "args") "indices_in_use") "flags") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.field (.var "args") "indices_in_use") "flags")])) (.assignField (.field (.var "args") "indices_in_use") "flags" (.int 0))) .nop) (.exprStmt (.call "_PyObjectStack_Clear" [(.unop .addr (.field (.var "args") "code_objs"))]))) }

def c_Objects_codeobject_c_clear_get_code_args_L3481_spec : Prop :=
  ∀ (h : CHeap) (o_args : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_args "indices_in_use") "flags") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_codeobject_c_clear_get_code_args_L3481_fn [(CVal.ptr o_args)] h).fields = ((defaultCEnv "_PyObjectStack_Clear" [(evalUnOp .addr ((setFieldVal h (h.fields o_args "indices_in_use") "flags" (CVal.int 0)).fields o_args "code_objs"))] (setFieldVal h (h.fields o_args "indices_in_use") "flags" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Objects_codeobject_c_clear_get_code_args_L3481_fn [(CVal.ptr o_args)] h).exc = ((defaultCEnv "_PyObjectStack_Clear" [(evalUnOp .addr ((setFieldVal h (h.fields o_args "indices_in_use") "flags" (CVal.int 0)).fields o_args "code_objs"))] (setFieldVal h (h.fields o_args "indices_in_use") "flags" (CVal.int 0))).2).exc)) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_args "indices_in_use") "flags") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_codeobject_c_clear_get_code_args_L3481_fn [(CVal.ptr o_args)] h).fields = ((defaultCEnv "_PyObjectStack_Clear" [(evalUnOp .addr (h.fields o_args "code_objs"))] h).2).fields ∧ (callCFuncHeap c_Objects_codeobject_c_clear_get_code_args_L3481_fn [(CVal.ptr o_args)] h).exc = ((defaultCEnv "_PyObjectStack_Clear" [(evalUnOp .addr (h.fields o_args "code_objs"))] h).2).exc))

theorem c_Objects_codeobject_c_clear_get_code_args_L3481_thm : c_Objects_codeobject_c_clear_get_code_args_L3481_spec := by unfold c_Objects_codeobject_c_clear_get_code_args_L3481_spec c_Objects_codeobject_c_clear_get_code_args_L3481_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:3491-3496` (`is_bytecode_unused`). -/
def c_Objects_codeobject_c_is_bytecode_unused_L3491_fn : CFunc :=
  { name := "is_bytecode_unused"
    pyFile := "Objects/codeobject.c"
    lineStart := 3491
    lineEnd := 3496
    params := ["tlbc", "idx", "indices_in_use"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .and (.binop .ne (.index (.field (.var "tlbc") "entries") (.var "idx")) (.int 0)) (.unop .not (.call "flag_is_set" [(.var "indices_in_use"), (.var "idx")]))))) }

def c_Objects_codeobject_c_is_bytecode_unused_L3491_spec : Prop :=
  ∀ (h : CHeap) (o_tlbc : Nat) (i_idx : Int) (a_indices_in_use : CVal),
    callCFuncRet c_Objects_codeobject_c_is_bytecode_unused_L3491_fn [(CVal.ptr o_tlbc), (CVal.int i_idx), a_indices_in_use] h = (evalBinOp .and (evalBinOp .ne (indexVal h (h.fields o_tlbc "entries") (CVal.int i_idx)) (CVal.int 0)) (evalUnOp .not (defaultCEnv "flag_is_set" [a_indices_in_use, (CVal.int i_idx)] h).1))

theorem c_Objects_codeobject_c_is_bytecode_unused_L3491_thm : c_Objects_codeobject_c_is_bytecode_unused_L3491_spec := by unfold c_Objects_codeobject_c_is_bytecode_unused_L3491_spec c_Objects_codeobject_c_is_bytecode_unused_L3491_fn; c_wp_ext

/-- Mirror of `Python/jit.c:43-52` (`get_page_size`). -/
def c_Python_jit_c_get_page_size_L43_fn : CFunc :=
  { name := "get_page_size"
    pyFile := "Python/jit.c"
    lineStart := 43
    lineEnd := 52
    params := []
    body := (.ret (.call "sysconf" [(.int 30)])) }

def c_Python_jit_c_get_page_size_L43_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_jit_c_get_page_size_L43_fn [] h = (defaultCEnv "sysconf" [(CVal.int 30)] h).1

theorem c_Python_jit_c_get_page_size_L43_thm : c_Python_jit_c_get_page_size_L43_spec := by unfold c_Python_jit_c_get_page_size_L43_spec c_Python_jit_c_get_page_size_L43_fn; c_wp_ext

/-- Mirror of `Python/jit.c:55-63` (`jit_error`). -/
def c_Python_jit_c_jit_error_L55_fn : CFunc :=
  { name := "jit_error"
    pyFile := "Python/jit.c"
    lineStart := 55
    lineEnd := 63
    params := ["message"]
    body := (.seq (.assignLocal "hint" (.unop .deref (.call "__errno_location" []))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeWarning"), (.str "JIT %s (%d)"), (.var "message"), (.var "hint")]))) }

def c_Python_jit_c_jit_error_L55_spec : Prop :=
  ∀ (h : CHeap) (a_message : CVal),
    (callCFuncHeap c_Python_jit_c_jit_error_L55_fn [a_message] h).exc.isSome = true

theorem c_Python_jit_c_jit_error_L55_thm : c_Python_jit_c_jit_error_L55_spec := by unfold c_Python_jit_c_jit_error_L55_spec c_Python_jit_c_jit_error_L55_fn; c_wp_ext

/-- Mirror of `Python/jit.c:101-114` (`_PyJIT_AddressInJitCode`). -/
def c_Python_jit_c__PyJIT_AddressInJitCode_L101_fn : CFunc :=
  { name := "_PyJIT_AddressInJitCode"
    pyFile := "Python/jit.c"
    lineStart := 101
    lineEnd := 114
    params := ["interp", "addr"]
    body := (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "address_in_executor_array" [(.field (.var "interp") "executor_ptrs"), (.field (.var "interp") "executor_count"), (.var "addr")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "address_in_executor_list" [(.field (.var "interp") "executor_deletion_list_head"), (.var "addr")]) (.ret (.int 1)) .nop) (.ret (.int 0))))) }

def c_Python_jit_c__PyJIT_AddressInJitCode_L101_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_addr : CVal),
    (((evalBinOp .eq (CVal.ptr o_interp) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_jit_c__PyJIT_AddressInJitCode_L101_fn [(CVal.ptr o_interp), a_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.ptr o_interp) (CVal.int 0))).truthy = false → ((defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).1).truthy = true → (callCFuncRet c_Python_jit_c__PyJIT_AddressInJitCode_L101_fn [(CVal.ptr o_interp), a_addr] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_interp) (CVal.int 0))).truthy = false → ((defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).1).truthy = false → ((defaultCEnv "address_in_executor_list" [((defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).2.fields o_interp "executor_deletion_list_head"), a_addr] (defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).2).1).truthy = true → (callCFuncRet c_Python_jit_c__PyJIT_AddressInJitCode_L101_fn [(CVal.ptr o_interp), a_addr] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (CVal.ptr o_interp) (CVal.int 0))).truthy = false → ((defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).1).truthy = false → ((defaultCEnv "address_in_executor_list" [((defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).2.fields o_interp "executor_deletion_list_head"), a_addr] (defaultCEnv "address_in_executor_array" [(h.fields o_interp "executor_ptrs"), (h.fields o_interp "executor_count"), a_addr] h).2).1).truthy = false → (callCFuncRet c_Python_jit_c__PyJIT_AddressInJitCode_L101_fn [(CVal.ptr o_interp), a_addr] h = (CVal.int 0)))

theorem c_Python_jit_c__PyJIT_AddressInJitCode_L101_thm : c_Python_jit_c__PyJIT_AddressInJitCode_L101_spec := by unfold c_Python_jit_c__PyJIT_AddressInJitCode_L101_spec c_Python_jit_c__PyJIT_AddressInJitCode_L101_fn; c_wp_ext

/-- Mirror of `Python/jit.c:164-188` (`mark_executable`). -/
def c_Python_jit_c_mark_executable_L164_fn : CFunc :=
  { name := "mark_executable"
    pyFile := "Python/jit.c"
    lineStart := 164
    lineEnd := 188
    params := ["memory", "size"]
    body := (.seq (.ifElse (.binop .eq (.var "size") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "__builtin___clear_cache" [(.var "memory"), (.binop .add (.var "memory") (.var "size"))])) (.seq (.callAssign "failed" "mprotect" [(.var "memory"), (.var "size"), (.binop .bor (.int 4) (.int 1))]) (.seq (.ifElse (.var "failed") (.seq (.exprStmt (.call "jit_error" [(.str "unable to protect executable memory")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))) }

def c_Python_jit_c_mark_executable_L164_spec : Prop :=
  ∀ (h : CHeap) (a_memory : CVal) (a_size : CVal),
    (((evalBinOp .eq a_size (CVal.int 0))).truthy = true → (callCFuncRet c_Python_jit_c_mark_executable_L164_fn [a_memory, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((defaultCEnv "mprotect" [a_memory, a_size, (evalBinOp .bor (CVal.int 4) (CVal.int 1))] (defaultCEnv "__builtin___clear_cache" [a_memory, (evalBinOp .add a_memory a_size)] h).2).1).truthy = true → (callCFuncRet c_Python_jit_c_mark_executable_L164_fn [a_memory, a_size] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((defaultCEnv "mprotect" [a_memory, a_size, (evalBinOp .bor (CVal.int 4) (CVal.int 1))] (defaultCEnv "__builtin___clear_cache" [a_memory, (evalBinOp .add a_memory a_size)] h).2).1).truthy = false → (callCFuncRet c_Python_jit_c_mark_executable_L164_fn [a_memory, a_size] h = (CVal.int 0)))

theorem c_Python_jit_c_mark_executable_L164_thm : c_Python_jit_c_mark_executable_L164_spec := by unfold c_Python_jit_c_mark_executable_L164_spec c_Python_jit_c_mark_executable_L164_fn; c_wp_ext

/-- Mirror of `Python/jit.c:213-217` (`get_bits`). -/
def c_Python_jit_c_get_bits_L213_fn : CFunc :=
  { name := "get_bits"
    pyFile := "Python/jit.c"
    lineStart := 213
    lineEnd := 217
    params := ["value", "value_start", "width"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .band (.binop .shr (.var "value") (.var "value_start")) (.binop .sub (.binop .shl (.int 1) (.var "width")) (.int 1))))) }

def c_Python_jit_c_get_bits_L213_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_value_start : CVal) (a_width : CVal),
    callCFuncRet c_Python_jit_c_get_bits_L213_fn [a_value, a_value_start, a_width] h = (evalBinOp .band (evalBinOp .shr a_value a_value_start) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) a_width) (CVal.int 1)))

theorem c_Python_jit_c_get_bits_L213_thm : c_Python_jit_c_get_bits_L213_spec := by unfold c_Python_jit_c_get_bits_L213_spec c_Python_jit_c_get_bits_L213_fn; c_wp_ext

/-- Mirror of `Python/jit.c:221-237` (`set_bits`). -/
def c_Python_jit_c_set_bits_L221_fn : CFunc :=
  { name := "set_bits"
    pyFile := "Python/jit.c"
    lineStart := 221
    lineEnd := 237
    params := ["loc", "loc_start", "value", "value_start", "width"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "temp_val")), (.var "loc"), (.opaque "sizeof_" [])])) (.seq (.assignLocal "temp_val" (.binop .band (.var "temp_val") (.unop .bnot (.binop .shl (.binop .sub (.binop .shl (.int 1) (.var "width")) (.int 1)) (.var "loc_start"))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "temp_val" (.binop .bor (.var "temp_val") (.binop .shl (.call "get_bits" [(.var "value"), (.var "value_start"), (.var "width")]) (.var "loc_start")))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "memcpy" [(.var "loc"), (.unop .addr (.var "temp_val")), (.opaque "sizeof_" [])])))))))) }

def c_Python_jit_c_set_bits_L221_spec : Prop :=
  ∀ (h : CHeap) (a_loc : CVal) (a_loc_start : CVal) (a_value : CVal) (a_value_start : CVal) (a_width : CVal),
    (callCFuncHeap c_Python_jit_c_set_bits_L221_fn [a_loc, a_loc_start, a_value, a_value_start, a_width] h).fields = ((defaultCEnv "memcpy" [a_loc, (evalUnOp .addr (evalBinOp .bor (evalBinOp .band CVal.null (evalUnOp .bnot (evalBinOp .shl (evalBinOp .sub (evalBinOp .shl (CVal.int 1) a_width) (CVal.int 1)) a_loc_start))) (evalBinOp .shl (defaultCEnv "get_bits" [a_value, a_value_start, a_width] (defaultCEnv "memcpy" [(evalUnOp .addr CVal.null), a_loc, (CVal.opaque "sizeof_" [])] h).2).1 a_loc_start))), (CVal.opaque "sizeof_" [])] (defaultCEnv "get_bits" [a_value, a_value_start, a_width] (defaultCEnv "memcpy" [(evalUnOp .addr CVal.null), a_loc, (CVal.opaque "sizeof_" [])] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_jit_c_set_bits_L221_fn [a_loc, a_loc_start, a_value, a_value_start, a_width] h).exc = ((defaultCEnv "memcpy" [a_loc, (evalUnOp .addr (evalBinOp .bor (evalBinOp .band CVal.null (evalUnOp .bnot (evalBinOp .shl (evalBinOp .sub (evalBinOp .shl (CVal.int 1) a_width) (CVal.int 1)) a_loc_start))) (evalBinOp .shl (defaultCEnv "get_bits" [a_value, a_value_start, a_width] (defaultCEnv "memcpy" [(evalUnOp .addr CVal.null), a_loc, (CVal.opaque "sizeof_" [])] h).2).1 a_loc_start))), (CVal.opaque "sizeof_" [])] (defaultCEnv "get_bits" [a_value, a_value_start, a_width] (defaultCEnv "memcpy" [(evalUnOp .addr CVal.null), a_loc, (CVal.opaque "sizeof_" [])] h).2).2).2).exc

theorem c_Python_jit_c_set_bits_L221_thm : c_Python_jit_c_set_bits_L221_spec := by unfold c_Python_jit_c_set_bits_L221_spec c_Python_jit_c_set_bits_L221_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-null-L661"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_null"]
    statement := "_Py_uop_sym_new_null satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:661-670"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_null_L661_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-symbol-is-immortal-L957"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_symbol_is_immortal"]
    statement := "_Py_uop_symbol_is_immortal satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_symbols.c:957-966"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_symbol_is_immortal_L957_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-compact-int-L969"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_compact_int"]
    statement := "_Py_uop_sym_is_compact_int satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:969-976"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_compact_int_L969_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-immortal-L979"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_immortal"]
    statement := "_Py_uop_sym_is_immortal satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:979-983"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_immortal_L979_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-compact-int-L1128"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_compact_int"]
    statement := "_Py_uop_sym_new_compact_int satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:1128-1136"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_compact_int_L1128_thm },
  { id := "c-wp-Python-optimizer-symbols-c-make-bottom-L1563"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["make_bottom"]
    statement := "make_bottom satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:1563-1571"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c_make_bottom_L1563_spec
    thm := some ``c_Python_optimizer_symbols_c_make_bottom_L1563_thm },
  { id := "c-wp-Objects-codeobject-c-code-event-name-L29"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_event_name"]
    statement := "code_event_name satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/codeobject.c:29-38"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_event_name_L29_spec
    thm := some ``c_Objects_codeobject_c_code_event_name_L29_thm },
  { id := "c-wp-Objects-codeobject-c-validate-watcher-id-L84"
    pyFile := "Objects/codeobject.c"
    pyFns := ["validate_watcher_id"]
    statement := "validate_watcher_id satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/codeobject.c:84-95"
    status := .proven
    prop := ``c_Objects_codeobject_c_validate_watcher_id_L84_spec
    thm := some ``c_Objects_codeobject_c_validate_watcher_id_L84_thm },
  { id := "c-wp-Objects-codeobject-c-get-line-delta-L624"
    pyFile := "Objects/codeobject.c"
    pyFns := ["get_line_delta"]
    statement := "get_line_delta satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/codeobject.c:624-643"
    status := .proven
    prop := ``c_Objects_codeobject_c_get_line_delta_L624_spec
    thm := some ``c_Objects_codeobject_c_get_line_delta_L624_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-probable-type-L708"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_probable_type"]
    statement := "_Py_uop_sym_get_probable_type satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/optimizer_symbols.c:708-733"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_type_L708_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-has-type-L769"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_has_type"]
    statement := "_Py_uop_sym_has_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:769-772"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_has_type_L769_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-matches-type-L775"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_matches_type"]
    statement := "_Py_uop_sym_matches_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:775-779"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_L775_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-matches-type-version-L782"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_matches_type_version"]
    statement := "_Py_uop_sym_matches_type_version satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_symbols.c:782-785"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_matches_type_version_L782_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-probable-value-L788"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_probable_value"]
    statement := "_Py_uop_sym_get_probable_value satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:788-812"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_value_L788_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-probable-func-code-L815"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_probable_func_code"]
    statement := "_Py_uop_sym_get_probable_func_code satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:815-828"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_func_code_L815_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-probable-function-L831"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_probable_function"]
    statement := "_Py_uop_sym_get_probable_function satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_symbols.c:831-842"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_probable_function_L831_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-tuple-length-L940"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_tuple_length"]
    statement := "_Py_uop_sym_tuple_length satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:940-953"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_tuple_length_L940_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-Clear-Executors-L2194"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_Clear_Executors"]
    statement := "_PyCode_Clear_Executors satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/codeobject.c:2194-2197"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_spec
    thm := some ``c_Objects_codeobject_c__PyCode_Clear_Executors_L2194_thm },
  { id := "c-wp-Objects-codeobject-c-intern-one-constant-L3098"
    pyFile := "Objects/codeobject.c"
    pyFns := ["intern_one_constant"]
    statement := "intern_one_constant satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/codeobject.c:3098-3127"
    status := .proven
    prop := ``c_Objects_codeobject_c_intern_one_constant_L3098_spec
    thm := some ``c_Objects_codeobject_c_intern_one_constant_L3098_thm },
  { id := "c-wp-Objects-codeobject-c-hash-const-L3197"
    pyFile := "Objects/codeobject.c"
    pyFns := ["hash_const"]
    statement := "hash_const satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/codeobject.c:3197-3221"
    status := .proven
    prop := ``c_Objects_codeobject_c_hash_const_L3197_spec
    thm := some ``c_Objects_codeobject_c_hash_const_L3197_thm },
  { id := "c-wp-Objects-codeobject-c-Py-ReserveTLBCIndex-L3306"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_Py_ReserveTLBCIndex"]
    statement := "_Py_ReserveTLBCIndex satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:3306-3313"
    status := .proven
    prop := ``c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_spec
    thm := some ``c_Objects_codeobject_c__Py_ReserveTLBCIndex_L3306_thm },
  { id := "c-wp-Objects-codeobject-c-Py-UnreserveTLBCIndex-L3316"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_Py_UnreserveTLBCIndex"]
    statement := "_Py_UnreserveTLBCIndex satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:3316-3321"
    status := .proven
    prop := ``c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_spec
    thm := some ``c_Objects_codeobject_c__Py_UnreserveTLBCIndex_L3316_thm },
  { id := "c-wp-Objects-codeobject-c-Py-ClearTLBCIndex-L3324"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_Py_ClearTLBCIndex"]
    statement := "_Py_ClearTLBCIndex satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/codeobject.c:3324-3328"
    status := .proven
    prop := ``c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_spec
    thm := some ``c_Objects_codeobject_c__Py_ClearTLBCIndex_L3324_thm },
  { id := "c-wp-Objects-codeobject-c-PyCodeArray-New-L3331"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCodeArray_New"]
    statement := "_PyCodeArray_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:3331-3341"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCodeArray_New_L3331_spec
    thm := some ``c_Objects_codeobject_c__PyCodeArray_New_L3331_thm },
  { id := "c-wp-Objects-codeobject-c-get-tlbc-lock-held-L3413"
    pyFile := "Objects/codeobject.c"
    pyFns := ["get_tlbc_lock_held"]
    statement := "get_tlbc_lock_held satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:3413-3423"
    status := .proven
    prop := ``c_Objects_codeobject_c_get_tlbc_lock_held_L3413_spec
    thm := some ``c_Objects_codeobject_c_get_tlbc_lock_held_L3413_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetTLBC-L3426"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_GetTLBC"]
    statement := "_PyCode_GetTLBC satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:3426-3433"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_GetTLBC_L3426_spec
    thm := some ``c_Objects_codeobject_c__PyCode_GetTLBC_L3426_thm },
  { id := "c-wp-Objects-codeobject-c-flag-is-set-L3442"
    pyFile := "Objects/codeobject.c"
    pyFns := ["flag_is_set"]
    statement := "flag_is_set satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:3442-3446"
    status := .proven
    prop := ``c_Objects_codeobject_c_flag_is_set_L3442_spec
    thm := some ``c_Objects_codeobject_c_flag_is_set_L3442_thm },
  { id := "c-wp-Objects-codeobject-c-clear-get-code-args-L3481"
    pyFile := "Objects/codeobject.c"
    pyFns := ["clear_get_code_args"]
    statement := "clear_get_code_args satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:3481-3488"
    status := .proven
    prop := ``c_Objects_codeobject_c_clear_get_code_args_L3481_spec
    thm := some ``c_Objects_codeobject_c_clear_get_code_args_L3481_thm },
  { id := "c-wp-Objects-codeobject-c-is-bytecode-unused-L3491"
    pyFile := "Objects/codeobject.c"
    pyFns := ["is_bytecode_unused"]
    statement := "is_bytecode_unused satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:3491-3496"
    status := .proven
    prop := ``c_Objects_codeobject_c_is_bytecode_unused_L3491_spec
    thm := some ``c_Objects_codeobject_c_is_bytecode_unused_L3491_thm },
  { id := "c-wp-Python-jit-c-get-page-size-L43"
    pyFile := "Python/jit.c"
    pyFns := ["get_page_size"]
    statement := "get_page_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/jit.c:43-52"
    status := .proven
    prop := ``c_Python_jit_c_get_page_size_L43_spec
    thm := some ``c_Python_jit_c_get_page_size_L43_thm },
  { id := "c-wp-Python-jit-c-jit-error-L55"
    pyFile := "Python/jit.c"
    pyFns := ["jit_error"]
    statement := "jit_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/jit.c:55-63"
    status := .proven
    prop := ``c_Python_jit_c_jit_error_L55_spec
    thm := some ``c_Python_jit_c_jit_error_L55_thm },
  { id := "c-wp-Python-jit-c-PyJIT-AddressInJitCode-L101"
    pyFile := "Python/jit.c"
    pyFns := ["_PyJIT_AddressInJitCode"]
    statement := "_PyJIT_AddressInJitCode satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/jit.c:101-114"
    status := .proven
    prop := ``c_Python_jit_c__PyJIT_AddressInJitCode_L101_spec
    thm := some ``c_Python_jit_c__PyJIT_AddressInJitCode_L101_thm },
  { id := "c-wp-Python-jit-c-mark-executable-L164"
    pyFile := "Python/jit.c"
    pyFns := ["mark_executable"]
    statement := "mark_executable satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/jit.c:164-188"
    status := .proven
    prop := ``c_Python_jit_c_mark_executable_L164_spec
    thm := some ``c_Python_jit_c_mark_executable_L164_thm },
  { id := "c-wp-Python-jit-c-get-bits-L213"
    pyFile := "Python/jit.c"
    pyFns := ["get_bits"]
    statement := "get_bits satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/jit.c:213-217"
    status := .proven
    prop := ``c_Python_jit_c_get_bits_L213_spec
    thm := some ``c_Python_jit_c_get_bits_L213_thm },
  { id := "c-wp-Python-jit-c-set-bits-L221"
    pyFile := "Python/jit.c"
    pyFns := ["set_bits"]
    statement := "set_bits satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:221-237"
    status := .proven
    prop := ``c_Python_jit_c_set_bits_L221_spec
    thm := some ``c_Python_jit_c_set_bits_L221_thm }
]

end PyLean.CWP.CWave19d
