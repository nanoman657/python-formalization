import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/getpath.c:780-808` (`progname_to_dict`). -/
def c_Modules_getpath_c_progname_to_dict_L780_fn : CFunc :=
  { name := "progname_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 780
    lineEnd := 808
    params := ["dict", "key"]
    body := (.ret (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.unop .addr (.opaque "Py_None" []))]) (.int 0))) }

def c_Modules_getpath_c_progname_to_dict_L780_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal),
    callCFuncRet c_Modules_getpath_c_progname_to_dict_L780_fn [a_dict, a_key] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (evalUnOp .addr (.opaque "Py_None" []))] h).1 (.int 0))

theorem c_Modules_getpath_c_progname_to_dict_L780_thm : c_Modules_getpath_c_progname_to_dict_L780_spec := by unfold c_Modules_getpath_c_progname_to_dict_L780_spec c_Modules_getpath_c_progname_to_dict_L780_fn; c_wp

/-- Mirror of `Modules/getpath.c:813-835` (`library_to_dict`). -/
def c_Modules_getpath_c_library_to_dict_L813_fn : CFunc :=
  { name := "library_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 813
    lineEnd := 835
    params := ["dict", "key"]
    body := (.ret (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.unop .addr (.opaque "Py_None" []))]) (.int 0))) }

def c_Modules_getpath_c_library_to_dict_L813_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal),
    callCFuncRet c_Modules_getpath_c_library_to_dict_L813_fn [a_dict, a_key] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (evalUnOp .addr (.opaque "Py_None" []))] h).1 (.int 0))

theorem c_Modules_getpath_c_library_to_dict_L813_thm : c_Modules_getpath_c_library_to_dict_L813_spec := by unfold c_Modules_getpath_c_library_to_dict_L813_spec c_Modules_getpath_c_library_to_dict_L813_fn; c_wp

/-- Mirror of `Modules/getpath.c:839-843` (`_Py_Get_Getpath_CodeObject`). -/
def c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_fn : CFunc :=
  { name := "_Py_Get_Getpath_CodeObject"
    pyFile := "Modules/getpath.c"
    lineStart := 839
    lineEnd := 843
    params := []
    body := (.ret (.call "PyMarshal_ReadObjectFromString" [(.var "_Py_M__getpath"), (.opaque "sizeof_" [])])) }

def c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_fn [] h = (defaultCEnv "PyMarshal_ReadObjectFromString" [.null, (.opaque "sizeof_" [])] h).1

theorem c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_thm : c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_spec := by unfold c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_spec c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_fn; c_wp

/-- Mirror of `Modules/blake2module.c:85-90` (`blake2_get_state`). -/
def c_Modules_blake2module_c_blake2_get_state_L85_fn : CFunc :=
  { name := "blake2_get_state"
    pyFile := "Modules/blake2module.c"
    lineStart := 85
    lineEnd := 90
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_blake2module_c_blake2_get_state_L85_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_blake2module_c_blake2_get_state_L85_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules_blake2module_c_blake2_get_state_L85_thm : c_Modules_blake2module_c_blake2_get_state_L85_spec := by unfold c_Modules_blake2module_c_blake2_get_state_L85_spec c_Modules_blake2module_c_blake2_get_state_L85_fn; c_wp

/-- Mirror of `Modules/blake2module.c:94-99` (`blake2_get_state_from_type`). -/
def c_Modules_blake2module_c_blake2_get_state_from_type_L94_fn : CFunc :=
  { name := "blake2_get_state_from_type"
    pyFile := "Modules/blake2module.c"
    lineStart := 94
    lineEnd := 99
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyType_GetModuleState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_blake2module_c_blake2_get_state_from_type_L94_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_blake2module_c_blake2_get_state_from_type_L94_fn [a_module] h = (defaultCEnv "_PyType_GetModuleState" [a_module] h).1

theorem c_Modules_blake2module_c_blake2_get_state_from_type_L94_thm : c_Modules_blake2module_c_blake2_get_state_from_type_L94_spec := by unfold c_Modules_blake2module_c_blake2_get_state_from_type_L94_spec c_Modules_blake2module_c_blake2_get_state_from_type_L94_fn; c_wp

/-- Mirror of `Modules/blake2module.c:125-128` (`_blake2_free`). -/
def c_Modules_blake2module_c__blake2_free_L125_fn : CFunc :=
  { name := "_blake2_free"
    pyFile := "Modules/blake2module.c"
    lineStart := 125
    lineEnd := 128
    params := ["module"]
    body := (.exprStmt (.call "_blake2_clear" [(.var "module")])) }

def c_Modules_blake2module_c__blake2_free_L125_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_blake2module_c__blake2_free_L125_fn [a_module] h).fields = ((defaultCEnv "_blake2_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_blake2module_c__blake2_free_L125_fn [a_module] h).exc = ((defaultCEnv "_blake2_clear" [a_module] h).2).exc

theorem c_Modules_blake2module_c__blake2_free_L125_thm : c_Modules_blake2module_c__blake2_free_L125_spec := by unfold c_Modules_blake2module_c__blake2_free_L125_spec c_Modules_blake2module_c__blake2_free_L125_fn; c_wp

/-- Mirror of `Modules/blake2module.c:323-326` (`is_blake2b`). -/
def c_Modules_blake2module_c_is_blake2b_L323_fn : CFunc :=
  { name := "is_blake2b"
    pyFile := "Modules/blake2module.c"
    lineStart := 323
    lineEnd := 326
    params := ["impl"]
    body := (.ret (.binop .or (.binop .eq (.var "impl") (.var "Blake2b")) (.binop .eq (.var "impl") (.var "Blake2b_256")))) }

def c_Modules_blake2module_c_is_blake2b_L323_spec : Prop :=
  ∀ (h : CHeap) (a_impl : CVal),
    callCFuncRet c_Modules_blake2module_c_is_blake2b_L323_fn [a_impl] h = (evalBinOp .or (evalBinOp .eq a_impl .null) (evalBinOp .eq a_impl .null))

theorem c_Modules_blake2module_c_is_blake2b_L323_thm : c_Modules_blake2module_c_is_blake2b_L323_spec := by unfold c_Modules_blake2module_c_is_blake2b_L323_spec c_Modules_blake2module_c_is_blake2b_L323_fn; c_wp

/-- Mirror of `Modules/blake2module.c:329-332` (`is_blake2s`). -/
def c_Modules_blake2module_c_is_blake2s_L329_fn : CFunc :=
  { name := "is_blake2s"
    pyFile := "Modules/blake2module.c"
    lineStart := 329
    lineEnd := 332
    params := ["impl"]
    body := (.ret (.binop .or (.binop .eq (.var "impl") (.var "Blake2s")) (.binop .eq (.var "impl") (.var "Blake2s_128")))) }

def c_Modules_blake2module_c_is_blake2s_L329_spec : Prop :=
  ∀ (h : CHeap) (a_impl : CVal),
    callCFuncRet c_Modules_blake2module_c_is_blake2s_L329_fn [a_impl] h = (evalBinOp .or (evalBinOp .eq a_impl .null) (evalBinOp .eq a_impl .null))

theorem c_Modules_blake2module_c_is_blake2s_L329_thm : c_Modules_blake2module_c_is_blake2s_L329_spec := by unfold c_Modules_blake2module_c_is_blake2s_L329_spec c_Modules_blake2module_c_is_blake2s_L329_fn; c_wp

/-- Mirror of `Modules/blake2module.c:690-705` (`py_blake2b_new_impl`). -/
def c_Modules_blake2module_c_py_blake2b_new_impl_L690_fn : CFunc :=
  { name := "py_blake2b_new_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 690
    lineEnd := 705
    params := ["type", "data_obj", "digest_size", "key", "salt", "person", "fanout", "depth", "leaf_size", "node_offset", "node_depth", "inner_size", "last_node", "usedforsecurity", "string"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "data")), (.var "data_obj"), (.var "string")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "py_blake2_new" [(.var "type"), (.var "data"), (.var "digest_size"), (.var "key"), (.var "salt"), (.var "person"), (.var "fanout")]))) }

def c_Modules_blake2module_c_py_blake2b_new_impl_L690_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_data_obj : CVal) (a_digest_size : CVal) (a_key : CVal) (a_salt : CVal) (a_person : CVal) (a_fanout : CVal) (a_depth : CVal) (a_leaf_size : CVal) (a_node_offset : CVal) (a_node_depth : CVal) (a_inner_size : CVal) (a_last_node : CVal) (a_usedforsecurity : CVal) (a_string : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr .null), a_data_obj, a_string] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_py_blake2b_new_impl_L690_fn [a_type, a_data_obj, a_digest_size, a_key, a_salt, a_person, a_fanout, a_depth, a_leaf_size, a_node_offset, a_node_depth, a_inner_size, a_last_node, a_usedforsecurity, a_string] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr .null), a_data_obj, a_string] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c_py_blake2b_new_impl_L690_fn [a_type, a_data_obj, a_digest_size, a_key, a_salt, a_person, a_fanout, a_depth, a_leaf_size, a_node_offset, a_node_depth, a_inner_size, a_last_node, a_usedforsecurity, a_string] h = (defaultCEnv "py_blake2_new" [a_type, .null, a_digest_size, a_key, a_salt, a_person, a_fanout] (defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr .null), a_data_obj, a_string] h).2).1))

theorem c_Modules_blake2module_c_py_blake2b_new_impl_L690_thm : c_Modules_blake2module_c_py_blake2b_new_impl_L690_spec := by unfold c_Modules_blake2module_c_py_blake2b_new_impl_L690_spec c_Modules_blake2module_c_py_blake2b_new_impl_L690_fn; c_wp

/-- Mirror of `Modules/blake2module.c:730-745` (`py_blake2s_new_impl`). -/
def c_Modules_blake2module_c_py_blake2s_new_impl_L730_fn : CFunc :=
  { name := "py_blake2s_new_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 730
    lineEnd := 745
    params := ["type", "data_obj", "digest_size", "key", "salt", "person", "fanout", "depth", "leaf_size", "node_offset", "node_depth", "inner_size", "last_node", "usedforsecurity", "string"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "data")), (.var "data_obj"), (.var "string")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "py_blake2_new" [(.var "type"), (.var "data"), (.var "digest_size"), (.var "key"), (.var "salt"), (.var "person"), (.var "fanout")]))) }

def c_Modules_blake2module_c_py_blake2s_new_impl_L730_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_data_obj : CVal) (a_digest_size : CVal) (a_key : CVal) (a_salt : CVal) (a_person : CVal) (a_fanout : CVal) (a_depth : CVal) (a_leaf_size : CVal) (a_node_offset : CVal) (a_node_depth : CVal) (a_inner_size : CVal) (a_last_node : CVal) (a_usedforsecurity : CVal) (a_string : CVal),
    (((evalBinOp .lt (defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr .null), a_data_obj, a_string] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_py_blake2s_new_impl_L730_fn [a_type, a_data_obj, a_digest_size, a_key, a_salt, a_person, a_fanout, a_depth, a_leaf_size, a_node_offset, a_node_depth, a_inner_size, a_last_node, a_usedforsecurity, a_string] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr .null), a_data_obj, a_string] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c_py_blake2s_new_impl_L730_fn [a_type, a_data_obj, a_digest_size, a_key, a_salt, a_person, a_fanout, a_depth, a_leaf_size, a_node_offset, a_node_depth, a_inner_size, a_last_node, a_usedforsecurity, a_string] h = (defaultCEnv "py_blake2_new" [a_type, .null, a_digest_size, a_key, a_salt, a_person, a_fanout] (defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr .null), a_data_obj, a_string] h).2).1))

theorem c_Modules_blake2module_c_py_blake2s_new_impl_L730_thm : c_Modules_blake2module_c_py_blake2s_new_impl_L730_spec := by unfold c_Modules_blake2module_c_py_blake2s_new_impl_L730_spec c_Modules_blake2module_c_py_blake2s_new_impl_L730_fn; c_wp

/-- Mirror of `Modules/blake2module.c:800-818` (`_blake2_blake2b_copy_impl`). -/
def c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_fn : CFunc :=
  { name := "_blake2_blake2b_copy_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 800
    lineEnd := 818
    params := ["self", "cls"]
    body := (.seq (.ifElse (.binop .eq (.call "new_Blake2Object" [(.var "cls")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "rc" "blake2_blake2b_copy_unlocked" [(.var "self"), (.var "cpy")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cpy")])) (.ret (.int 0))) .nop) (.ret (.var "cpy"))))))) }

def c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (((evalBinOp .eq (defaultCEnv "new_Blake2Object" [a_cls] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_fn [(.ptr o_self), a_cls] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "new_Blake2Object" [a_cls] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "blake2_blake2b_copy_unlocked" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr ((defaultCEnv "new_Blake2Object" [a_cls] h).2.fields o_self "mutex"))] (defaultCEnv "new_Blake2Object" [a_cls] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_fn [(.ptr o_self), a_cls] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "new_Blake2Object" [a_cls] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "blake2_blake2b_copy_unlocked" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr ((defaultCEnv "new_Blake2Object" [a_cls] h).2.fields o_self "mutex"))] (defaultCEnv "new_Blake2Object" [a_cls] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_fn [(.ptr o_self), a_cls] h = .null))

theorem c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_thm : c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_spec := by unfold c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_spec c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_fn; c_wp

/-- Mirror of `Modules/blake2module.c:873-881` (`_blake2_blake2b_digest_impl`). -/
def c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_fn : CFunc :=
  { name := "_blake2_blake2b_digest_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 873
    lineEnd := 881
    params := ["self"]
    body := (.seq (.assignLocal "digest_length" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "digest_length" "blake2_blake2b_compute_digest" [(.var "self"), (.var "digest")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.var "digest_length")])))))) }

def c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_fn [(.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [.null, (defaultCEnv "blake2_blake2b_compute_digest" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).1] (defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((defaultCEnv "blake2_blake2b_compute_digest" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2.fields o_self "mutex"))] (defaultCEnv "blake2_blake2b_compute_digest" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2).2).1

theorem c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_thm : c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_spec := by unfold c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_spec c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_fn; c_wp

/-- Mirror of `Modules/blake2module.c:890-898` (`_blake2_blake2b_hexdigest_impl`). -/
def c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_fn : CFunc :=
  { name := "_blake2_blake2b_hexdigest_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 890
    lineEnd := 898
    params := ["self"]
    body := (.seq (.assignLocal "digest_length" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "digest_length" "blake2_blake2b_compute_digest" [(.var "self"), (.var "digest")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "_Py_strhex" [(.var "digest"), (.var "digest_length")])))))) }

def c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_fn [(.ptr o_self)] h = (defaultCEnv "_Py_strhex" [.null, (defaultCEnv "blake2_blake2b_compute_digest" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).1] (defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((defaultCEnv "blake2_blake2b_compute_digest" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2.fields o_self "mutex"))] (defaultCEnv "blake2_blake2b_compute_digest" [(.ptr o_self), .null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2).2).1

theorem c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_thm : c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_spec := by unfold c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_spec c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:127-140` (`read_single`). -/
def c_Modules__sqlite_blob_c_read_single_L127_fn : CFunc :=
  { name := "read_single"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 127
    lineEnd := 140
    params := ["self", "offset"]
    body := (.seq (.assignLocal "buf" (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_blob_read" [(.field (.var "self") "blob"), (.unop .addr (.var "buf")), (.int 1), (.var "offset")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "blob_seterror" [(.var "self"), (.var "rc")])) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromUnsignedLong" [(.var "buf")]))))) }

def c_Modules__sqlite_blob_c_read_single_L127_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_offset : CVal),
    (((evalBinOp .ne (defaultCEnv "sqlite3_blob_read" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "blob"), (evalUnOp .addr (.int 0)), (.int 1), a_offset] (defaultCEnv "PyEval_SaveThread" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_read_single_L127_fn [(.ptr o_self), a_offset] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "sqlite3_blob_read" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "blob"), (evalUnOp .addr (.int 0)), (.int 1), a_offset] (defaultCEnv "PyEval_SaveThread" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_read_single_L127_fn [(.ptr o_self), a_offset] h = (defaultCEnv "PyLong_FromUnsignedLong" [(.int 0)] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "sqlite3_blob_read" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "blob"), (evalUnOp .addr (.int 0)), (.int 1), a_offset] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).1))

theorem c_Modules__sqlite_blob_c_read_single_L127_thm : c_Modules__sqlite_blob_c_read_single_L127_spec := by unfold c_Modules__sqlite_blob_c_read_single_L127_spec c_Modules__sqlite_blob_c_read_single_L127_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:143-159` (`inner_read`). -/
def c_Modules__sqlite_blob_c_inner_read_L143_fn : CFunc :=
  { name := "inner_read"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 143
    lineEnd := 159
    params := ["self", "buf", "length", "offset"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_blob_read" [(.field (.var "self") "blob"), (.var "buf"), (.var "length"), (.var "offset")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "blob_seterror" [(.var "self"), (.var "rc")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))) }

def c_Modules__sqlite_blob_c_inner_read_L143_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_buf : CVal) (a_length : CVal) (a_offset : CVal),
    (((evalBinOp .ne (defaultCEnv "sqlite3_blob_read" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "blob"), a_buf, a_length, a_offset] (defaultCEnv "PyEval_SaveThread" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_inner_read_L143_fn [(.ptr o_self), a_buf, a_length, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "sqlite3_blob_read" [((defaultCEnv "PyEval_SaveThread" [] h).2.fields o_self "blob"), a_buf, a_length, a_offset] (defaultCEnv "PyEval_SaveThread" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_inner_read_L143_fn [(.ptr o_self), a_buf, a_length, a_offset] h = (.int 0)))

theorem c_Modules__sqlite_blob_c_inner_read_L143_thm : c_Modules__sqlite_blob_c_inner_read_L143_spec := by unfold c_Modules__sqlite_blob_c_inner_read_L143_spec c_Modules__sqlite_blob_c_inner_read_L143_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:162-174` (`read_multiple`). -/
def c_Modules__sqlite_blob_c_read_multiple_L162_fn : CFunc :=
  { name := "read_multiple"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 162
    lineEnd := 174
    params := ["self", "length", "offset"]
    body := (.seq (.callAssign "writer" "PyBytesWriter_Create" [(.var "length")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "inner_read" [(.var "self"), (.call "PyBytesWriter_GetData" [(.var "writer")]), (.var "length"), (.var "offset")]) (.int 0)) (.seq (.exprStmt (.call "PyBytesWriter_Discard" [(.var "writer")])) (.ret (.int 0))) .nop) (.ret (.call "PyBytesWriter_Finish" [(.var "writer")]))))) }

def c_Modules__sqlite_blob_c_read_multiple_L162_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_length : CVal) (a_offset : CVal),
    (((evalBinOp .eq (defaultCEnv "PyBytesWriter_Create" [a_length] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_read_multiple_L162_fn [a_self, a_length, a_offset] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyBytesWriter_Create" [a_length] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "inner_read" [a_self, (defaultCEnv "PyBytesWriter_GetData" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "PyBytesWriter_Create" [a_length] h).2).1, a_length, a_offset] (defaultCEnv "PyBytesWriter_GetData" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "PyBytesWriter_Create" [a_length] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_read_multiple_L162_fn [a_self, a_length, a_offset] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyBytesWriter_Create" [a_length] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "inner_read" [a_self, (defaultCEnv "PyBytesWriter_GetData" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "PyBytesWriter_Create" [a_length] h).2).1, a_length, a_offset] (defaultCEnv "PyBytesWriter_GetData" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "PyBytesWriter_Create" [a_length] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_read_multiple_L162_fn [a_self, a_length, a_offset] h = (defaultCEnv "PyBytesWriter_Finish" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "inner_read" [a_self, (defaultCEnv "PyBytesWriter_GetData" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "PyBytesWriter_Create" [a_length] h).2).1, a_length, a_offset] (defaultCEnv "PyBytesWriter_GetData" [(defaultCEnv "PyBytesWriter_Create" [a_length] h).1] (defaultCEnv "PyBytesWriter_Create" [a_length] h).2).2).2).1))

theorem c_Modules__sqlite_blob_c_read_multiple_L162_thm : c_Modules__sqlite_blob_c_read_multiple_L162_spec := by unfold c_Modules__sqlite_blob_c_read_multiple_L162_spec c_Modules__sqlite_blob_c_read_multiple_L162_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:221-242` (`inner_write`). -/
def c_Modules__sqlite_blob_c_inner_write_L221_fn : CFunc :=
  { name := "inner_write"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 221
    lineEnd := 242
    params := ["self", "buf", "len", "offset"]
    body := (.seq (.callAssign "blob_len" "sqlite3_blob_bytes" [(.field (.var "self") "blob")]) (.seq (.assignLocal "remaining_len" (.binop .sub (.var "blob_len") (.var "offset"))) (.seq (.ifElse (.binop .gt (.var "len") (.var "remaining_len")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "data longer than blob length")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "rc" "sqlite3_blob_write" [(.field (.var "self") "blob"), (.var "buf"), (.var "len"), (.var "offset")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "blob_seterror" [(.var "self"), (.var "rc")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))) }

def c_Modules__sqlite_blob_c_inner_write_L221_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_buf : CVal) (a_len : CVal) (a_offset : CVal),
    (((evalBinOp .gt a_len (evalBinOp .sub (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).1 a_offset))).truthy = true → ((callCFuncHeap c_Modules__sqlite_blob_c_inner_write_L221_fn [(.ptr o_self), a_buf, a_len, a_offset] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_inner_write_L221_fn [(.ptr o_self), a_buf, a_len, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .gt a_len (evalBinOp .sub (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).1 a_offset))).truthy = false → ((evalBinOp .ne (defaultCEnv "sqlite3_blob_write" [((defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).2).2.fields o_self "blob"), a_buf, a_len, a_offset] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_inner_write_L221_fn [(.ptr o_self), a_buf, a_len, a_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .gt a_len (evalBinOp .sub (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).1 a_offset))).truthy = false → ((evalBinOp .ne (defaultCEnv "sqlite3_blob_write" [((defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).2).2.fields o_self "blob"), a_buf, a_len, a_offset] (defaultCEnv "PyEval_SaveThread" [] (defaultCEnv "sqlite3_blob_bytes" [(h.fields o_self "blob")] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_inner_write_L221_fn [(.ptr o_self), a_buf, a_len, a_offset] h = (.int 0)))

theorem c_Modules__sqlite_blob_c_inner_write_L221_thm : c_Modules__sqlite_blob_c_inner_write_L221_spec := by unfold c_Modules__sqlite_blob_c_inner_write_L221_spec c_Modules__sqlite_blob_c_inner_write_L221_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:258-271` (`blob_write_impl`). -/
def c_Modules__sqlite_blob_c_blob_write_impl_L258_fn : CFunc :=
  { name := "blob_write_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 258
    lineEnd := 271
    params := ["self", "data"]
    body := (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "inner_write" [(.var "self"), (.field (.var "data") "buf"), (.field (.var "data") "len"), (.field (.var "self") "offset")]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "offset" (.binop .add (.field (.var "self") "offset") (.field (.var "data") "len"))) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Modules__sqlite_blob_c_blob_write_impl_L258_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat),
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_self)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_write_impl_L258_fn [(.ptr o_self), (.ptr o_data)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_self)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "inner_write" [(.ptr o_self), ((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_data "buf"), ((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_data "len"), ((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_self "offset")] (defaultCEnv "check_blob" [(.ptr o_self)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_write_impl_L258_fn [(.ptr o_self), (.ptr o_data)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_self)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "inner_write" [(.ptr o_self), ((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_data "buf"), ((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_data "len"), ((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_self "offset")] (defaultCEnv "check_blob" [(.ptr o_self)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_write_impl_L258_fn [(.ptr o_self), (.ptr o_data)] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__sqlite_blob_c_blob_write_impl_L258_thm : c_Modules__sqlite_blob_c_blob_write_impl_L258_spec := by unfold c_Modules__sqlite_blob_c_blob_write_impl_L258_spec c_Modules__sqlite_blob_c_blob_write_impl_L258_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:341-348` (`blob_tell_impl`). -/
def c_Modules__sqlite_blob_c_blob_tell_impl_L341_fn : CFunc :=
  { name := "blob_tell_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 341
    lineEnd := 348
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "offset")]))) }

def c_Modules__sqlite_blob_c_blob_tell_impl_L341_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_self)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_tell_impl_L341_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_self)] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_tell_impl_L341_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromLong" [((defaultCEnv "check_blob" [(.ptr o_self)] h).2.fields o_self "offset")] (defaultCEnv "check_blob" [(.ptr o_self)] h).2).1))

theorem c_Modules__sqlite_blob_c_blob_tell_impl_L341_thm : c_Modules__sqlite_blob_c_blob_tell_impl_L341_spec := by unfold c_Modules__sqlite_blob_c_blob_tell_impl_L341_spec c_Modules__sqlite_blob_c_blob_tell_impl_L341_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:358-365` (`blob_enter_impl`). -/
def c_Modules__sqlite_blob_c_blob_enter_impl_L358_fn : CFunc :=
  { name := "blob_enter_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 358
    lineEnd := 365
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "self")]))) }

def c_Modules__sqlite_blob_c_blob_enter_impl_L358_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalUnOp .not (defaultCEnv "check_blob" [a_self] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_enter_impl_L358_fn [a_self] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_self] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_enter_impl_L358_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] (defaultCEnv "check_blob" [a_self] h).2).1))

theorem c_Modules__sqlite_blob_c_blob_enter_impl_L358_thm : c_Modules__sqlite_blob_c_blob_enter_impl_L358_spec := by unfold c_Modules__sqlite_blob_c_blob_enter_impl_L358_spec c_Modules__sqlite_blob_c_blob_enter_impl_L358_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:380-389` (`blob_exit_impl`). -/
def c_Modules__sqlite_blob_c_blob_exit_impl_L380_fn : CFunc :=
  { name := "blob_exit_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 380
    lineEnd := 389
    params := ["self", "type", "val", "tb"]
    body := (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "close_blob" [(.var "self")])) (.ret (.unop .addr (.bool false))))) }

def c_Modules__sqlite_blob_c_blob_exit_impl_L380_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_type : CVal) (a_val : CVal) (a_tb : CVal),
    (((evalUnOp .not (defaultCEnv "check_blob" [a_self] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_exit_impl_L380_fn [a_self, a_type, a_val, a_tb] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_self] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_exit_impl_L380_fn [a_self, a_type, a_val, a_tb] h = (evalUnOp .addr (.bool false))))

theorem c_Modules__sqlite_blob_c_blob_exit_impl_L380_thm : c_Modules__sqlite_blob_c_blob_exit_impl_L380_spec := by unfold c_Modules__sqlite_blob_c_blob_exit_impl_L380_spec c_Modules__sqlite_blob_c_blob_exit_impl_L380_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:392-399` (`blob_length`). -/
def c_Modules__sqlite_blob_c_blob_length_L392_fn : CFunc :=
  { name := "blob_length"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 392
    lineEnd := 399
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "sqlite3_blob_bytes" [(.field (.var "self") "blob")])))) }

def c_Modules__sqlite_blob_c_blob_length_L392_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_op)] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_length_L392_fn [(.ptr o_op)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [(.ptr o_op)] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_length_L392_fn [(.ptr o_op)] h = (defaultCEnv "sqlite3_blob_bytes" [((defaultCEnv "check_blob" [(.ptr o_op)] h).2.fields o_op "blob")] (defaultCEnv "check_blob" [(.ptr o_op)] h).2).1))

theorem c_Modules__sqlite_blob_c_blob_length_L392_thm : c_Modules__sqlite_blob_c_blob_length_L392_spec := by unfold c_Modules__sqlite_blob_c_blob_length_L392_spec c_Modules__sqlite_blob_c_blob_length_L392_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:420-427` (`subscript_index`). -/
def c_Modules__sqlite_blob_c_subscript_index_L420_fn : CFunc :=
  { name := "subscript_index"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 420
    lineEnd := 427
    params := ["self", "item"]
    body := (.seq (.callAssign "i" "get_subscript_index" [(.var "self"), (.var "item")]) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "read_single" [(.var "self"), (.var "i")])))) }

def c_Modules__sqlite_blob_c_subscript_index_L420_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_item : CVal),
    (((evalBinOp .lt (defaultCEnv "get_subscript_index" [a_self, a_item] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_subscript_index_L420_fn [a_self, a_item] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "get_subscript_index" [a_self, a_item] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_subscript_index_L420_fn [a_self, a_item] h = (defaultCEnv "read_single" [a_self, (defaultCEnv "get_subscript_index" [a_self, a_item] h).1] (defaultCEnv "get_subscript_index" [a_self, a_item] h).2).1))

theorem c_Modules__sqlite_blob_c_subscript_index_L420_thm : c_Modules__sqlite_blob_c_subscript_index_L420_spec := by unfold c_Modules__sqlite_blob_c_subscript_index_L420_spec c_Modules__sqlite_blob_c_subscript_index_L420_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:430-439` (`get_slice_info`). -/
def c_Modules__sqlite_blob_c_get_slice_info_L430_fn : CFunc :=
  { name := "get_slice_info"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 430
    lineEnd := 439
    params := ["self", "item", "start", "stop", "step", "slicelen"]
    body := (.seq (.ifElse (.binop .lt (.call "PySlice_Unpack" [(.var "item"), (.var "start"), (.var "stop"), (.var "step")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "len" "sqlite3_blob_bytes" [(.field (.var "self") "blob")]) (.seq (.exprStmt (.call "PySlice_AdjustIndices" [(.var "len"), (.var "start"), (.var "stop"), (.unop .deref (.var "step"))])) (.ret (.int 0))))) }

def c_Modules__sqlite_blob_c_get_slice_info_L430_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_item : CVal) (a_start : CVal) (a_stop : CVal) (a_step : CVal) (a_slicelen : CVal),
    (((evalBinOp .lt (defaultCEnv "PySlice_Unpack" [a_item, a_start, a_stop, a_step] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_get_slice_info_L430_fn [(.ptr o_self), a_item, a_start, a_stop, a_step, a_slicelen] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PySlice_Unpack" [a_item, a_start, a_stop, a_step] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_get_slice_info_L430_fn [(.ptr o_self), a_item, a_start, a_stop, a_step, a_slicelen] h = (.int 0)))

theorem c_Modules__sqlite_blob_c_get_slice_info_L430_thm : c_Modules__sqlite_blob_c_get_slice_info_L430_spec := by unfold c_Modules__sqlite_blob_c_get_slice_info_L430_spec c_Modules__sqlite_blob_c_get_slice_info_L430_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:484-500` (`blob_subscript`). -/
def c_Modules__sqlite_blob_c_blob_subscript_L484_fn : CFunc :=
  { name := "blob_subscript"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 484
    lineEnd := 500
    params := ["op", "item"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyIndex_Check" [(.var "item")]) (.ret (.call "subscript_index" [(.var "self"), (.var "item")])) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.call "subscript_slice" [(.var "self"), (.var "item")])) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Blob indices must be integers")])) (.ret (.int 0))))))) }

def c_Modules__sqlite_blob_c_blob_subscript_L484_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_item : CVal),
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_subscript_L484_fn [a_op, a_item] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = false → ((defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).1).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_subscript_L484_fn [a_op, a_item] h = (defaultCEnv "subscript_index" [a_op, a_item] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = false → ((defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_item, (evalUnOp .addr .null)] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).1).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_subscript_L484_fn [a_op, a_item] h = (defaultCEnv "subscript_slice" [a_op, a_item] (defaultCEnv "_Py_IS_TYPE_impl" [a_item, (evalUnOp .addr .null)] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = false → ((defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_item, (evalUnOp .addr .null)] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).1).truthy = false → ((callCFuncHeap c_Modules__sqlite_blob_c_blob_subscript_L484_fn [a_op, a_item] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_blob_subscript_L484_fn [a_op, a_item] h = (.int 0)))

theorem c_Modules__sqlite_blob_c_blob_subscript_L484_thm : c_Modules__sqlite_blob_c_blob_subscript_L484_spec := by unfold c_Modules__sqlite_blob_c_blob_subscript_L484_spec c_Modules__sqlite_blob_c_blob_subscript_L484_fn; c_wp

/-- Mirror of `Modules/blake2module.c:911-915` (`py_blake2b_get_name`). -/
def c_Modules_blake2module_c_py_blake2b_get_name_L911_fn : CFunc :=
  { name := "py_blake2b_get_name"
    pyFile := "Modules/blake2module.c"
    lineStart := 911
    lineEnd := 915
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyUnicode_FromString" [(.ite (.call "is_blake2b" [(.field (.var "self") "impl")]) (.str "blake2b") (.str "blake2s"))]))) }

def c_Modules_blake2module_c_py_blake2b_get_name_L911_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_blake2module_c_py_blake2b_get_name_L911_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyUnicode_FromString" [(if ((defaultCEnv "is_blake2b" [(h.fields o_op "impl")] h).1).truthy then (.str "blake2b") else (.str "blake2s"))] (defaultCEnv "is_blake2b" [(h.fields o_op "impl")] h).2).1

theorem c_Modules_blake2module_c_py_blake2b_get_name_L911_thm : c_Modules_blake2module_c_py_blake2b_get_name_L911_spec := by unfold c_Modules_blake2module_c_py_blake2b_get_name_L911_spec c_Modules_blake2module_c_py_blake2b_get_name_L911_fn; c_wp

/-- Mirror of `Modules/blake2module.c:919-923` (`py_blake2b_get_block_size`). -/
def c_Modules_blake2module_c_py_blake2b_get_block_size_L919_fn : CFunc :=
  { name := "py_blake2b_get_block_size"
    pyFile := "Modules/blake2module.c"
    lineStart := 919
    lineEnd := 923
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.ite (.call "is_blake2b" [(.field (.var "self") "impl")]) (.int 128) (.int 64))]))) }

def c_Modules_blake2module_c_py_blake2b_get_block_size_L919_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_blake2module_c_py_blake2b_get_block_size_L919_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(if ((defaultCEnv "is_blake2b" [(h.fields o_op "impl")] h).1).truthy then (.int 128) else (.int 64))] (defaultCEnv "is_blake2b" [(h.fields o_op "impl")] h).2).1

theorem c_Modules_blake2module_c_py_blake2b_get_block_size_L919_thm : c_Modules_blake2module_c_py_blake2b_get_block_size_L919_spec := by unfold c_Modules_blake2module_c_py_blake2b_get_block_size_L919_spec c_Modules_blake2module_c_py_blake2b_get_block_size_L919_fn; c_wp

/-- Mirror of `Modules/blake2module.c:949-954` (`py_blake2b_get_digest_size`). -/
def c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_fn : CFunc :=
  { name := "py_blake2b_get_digest_size"
    pyFile := "Modules/blake2module.c"
    lineStart := 949
    lineEnd := 954
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "info" "hacl_get_blake2_info" [(.var "self")]) (.ret (.call "PyLong_FromLong" [(.field (.var "info") "digest_length")])))) }

def c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_fn [a_op, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(match (defaultCEnv "hacl_get_blake2_info" [a_op] h).1 with | CVal.ptr o => (defaultCEnv "hacl_get_blake2_info" [a_op] h).2.fields o "digest_length" | v => CVal.opaque "field:digest_length" [v])] (defaultCEnv "hacl_get_blake2_info" [a_op] h).2).1

theorem c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_thm : c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_spec := by unfold c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_spec c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_fn; c_wp

/-- Mirror of `Parser/pegen.c:18-24` (`_PyPegen_interactive_exit`). -/
def c_Parser_pegen_c__PyPegen_interactive_exit_L18_fn : CFunc :=
  { name := "_PyPegen_interactive_exit"
    pyFile := "Parser/pegen.c"
    lineStart := 18
    lineEnd := 24
    params := ["p"]
    body := (.seq (.ifElse (.field (.var "p") "errcode") (.exprStmt (.int 11)) .nop) (.ret (.int 0))) }

def c_Parser_pegen_c__PyPegen_interactive_exit_L18_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (((h.fields o_p "errcode")).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_interactive_exit_L18_fn [(.ptr o_p)] h = (.int 0))) ∧
    (((h.fields o_p "errcode")).truthy = false → (callCFuncRet c_Parser_pegen_c__PyPegen_interactive_exit_L18_fn [(.ptr o_p)] h = (.int 0)))

theorem c_Parser_pegen_c__PyPegen_interactive_exit_L18_thm : c_Parser_pegen_c__PyPegen_interactive_exit_L18_spec := by unfold c_Parser_pegen_c__PyPegen_interactive_exit_L18_spec c_Parser_pegen_c__PyPegen_interactive_exit_L18_fn; c_wp

/-- Mirror of `Parser/pegen.c:52-66` (`_PyPegen_byte_offset_to_character_offset_raw`). -/
def c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_fn : CFunc :=
  { name := "_PyPegen_byte_offset_to_character_offset_raw"
    pyFile := "Parser/pegen.c"
    lineStart := 52
    lineEnd := 66
    params := ["str", "col_offset"]
    body := (.seq (.callAssign "len" "strlen" [(.var "str")]) (.seq (.ifElse (.binop .gt (.var "col_offset") (.binop .add (.var "len") (.int 1))) (.assignLocal "col_offset" (.binop .add (.var "len") (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "col_offset") (.int 0))])) (.seq (.callAssign "text" "PyUnicode_DecodeUTF8" [(.var "str"), (.var "col_offset"), (.str "replace")]) (.seq (.ifElse (.unop .not (.var "text")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "size" "__cwp_PyUnicode_GET_LENGTH" [(.var "text")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "text")])) (.ret (.var "size"))))))))) }

def c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_col_offset : CVal),
    (((evalBinOp .gt a_col_offset (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)))).truthy = true → ((evalUnOp .not (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)), (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).1)).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_fn [a_str, a_col_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .gt a_col_offset (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)))).truthy = true → ((evalUnOp .not (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)), (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).1)).truthy = false → (callCFuncRet c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_fn [a_str, a_col_offset] h = (defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [(defaultCEnv "PyUnicode_DecodeUTF8" [a_str, (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)), (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).1] (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)), (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).2).1)) ∧
    (((evalBinOp .gt a_col_offset (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)))).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, a_col_offset, (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).1)).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_fn [a_str, a_col_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .gt a_col_offset (evalBinOp .add (defaultCEnv "strlen" [a_str] h).1 (.int 1)))).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, a_col_offset, (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).1)).truthy = false → (callCFuncRet c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_fn [a_str, a_col_offset] h = (defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [(defaultCEnv "PyUnicode_DecodeUTF8" [a_str, a_col_offset, (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).1] (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, a_col_offset, (.str "replace")] (defaultCEnv "strlen" [a_str] h).2).2).1))

theorem c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_thm : c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_spec := by unfold c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_spec c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_fn; c_wp

/-- Mirror of `Parser/pegen.c:69-76` (`_PyPegen_byte_offset_to_character_offset`). -/
def c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_fn : CFunc :=
  { name := "_PyPegen_byte_offset_to_character_offset"
    pyFile := "Parser/pegen.c"
    lineStart := 69
    lineEnd := 76
    params := ["line", "col_offset"]
    body := (.seq (.callAssign "str" "PyUnicode_AsUTF8" [(.var "line")]) (.seq (.ifElse (.unop .not (.var "str")) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "_PyPegen_byte_offset_to_character_offset_raw" [(.var "str"), (.var "col_offset")])))) }

def c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_spec : Prop :=
  ∀ (h : CHeap) (a_line : CVal) (a_col_offset : CVal),
    (((evalUnOp .not (defaultCEnv "PyUnicode_AsUTF8" [a_line] h).1)).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_fn [a_line, a_col_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyUnicode_AsUTF8" [a_line] h).1)).truthy = false → (callCFuncRet c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_fn [a_line, a_col_offset] h = (defaultCEnv "_PyPegen_byte_offset_to_character_offset_raw" [(defaultCEnv "PyUnicode_AsUTF8" [a_line] h).1, a_col_offset] (defaultCEnv "PyUnicode_AsUTF8" [a_line] h).2).1))

theorem c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_thm : c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_spec := by unfold c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_spec c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_fn; c_wp

/-- Mirror of `Parser/pegen.c:422-432` (`_PyPegen_expect_forced_result`). -/
def c_Parser_pegen_c__PyPegen_expect_forced_result_L422_fn : CFunc :=
  { name := "_PyPegen_expect_forced_result"
    pyFile := "Parser/pegen.c"
    lineStart := 422
    lineEnd := 432
    params := ["p", "result", "expected"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "p") "error_indicator") (.int 1)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "_PyPegen_raise_error" [(.var "p"), (.var "PyExc_SyntaxError"), (.int 0), (.str "expected (%s)"), (.var "expected")])) (.ret (.int 0))) .nop) (.ret (.var "result")))) }

def c_Parser_pegen_c__PyPegen_expect_forced_result_L422_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_result : CVal) (a_expected : CVal),
    (((evalBinOp .eq (h.fields o_p "error_indicator") (.int 1))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_expect_forced_result_L422_fn [(.ptr o_p), a_result, a_expected] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_p "error_indicator") (.int 1))).truthy = false → ((evalBinOp .eq a_result (.int 0))).truthy = true → (callCFuncRet c_Parser_pegen_c__PyPegen_expect_forced_result_L422_fn [(.ptr o_p), a_result, a_expected] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_p "error_indicator") (.int 1))).truthy = false → ((evalBinOp .eq a_result (.int 0))).truthy = false → (callCFuncRet c_Parser_pegen_c__PyPegen_expect_forced_result_L422_fn [(.ptr o_p), a_result, a_expected] h = a_result))

theorem c_Parser_pegen_c__PyPegen_expect_forced_result_L422_thm : c_Parser_pegen_c__PyPegen_expect_forced_result_L422_spec := by unfold c_Parser_pegen_c__PyPegen_expect_forced_result_L422_spec c_Parser_pegen_c__PyPegen_expect_forced_result_L422_fn; c_wp

/-- Mirror of `Parser/pegen.c:592-595` (`_PyPegen_string_token`). -/
def c_Parser_pegen_c__PyPegen_string_token_L592_fn : CFunc :=
  { name := "_PyPegen_string_token"
    pyFile := "Parser/pegen.c"
    lineStart := 592
    lineEnd := 595
    params := ["p"]
    body := (.ret (.call "_PyPegen_expect_token" [(.var "p"), (.int 3)])) }

def c_Parser_pegen_c__PyPegen_string_token_L592_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    callCFuncRet c_Parser_pegen_c__PyPegen_string_token_L592_fn [a_p] h = (defaultCEnv "_PyPegen_expect_token" [a_p, (.int 3)] h).1

theorem c_Parser_pegen_c__PyPegen_string_token_L592_thm : c_Parser_pegen_c__PyPegen_string_token_L592_spec := by unfold c_Parser_pegen_c__PyPegen_string_token_L592_spec c_Parser_pegen_c__PyPegen_string_token_L592_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:91-101` (`blob_close_impl`). -/
def c_Modules__sqlite_blob_c_blob_close_impl_L91_fn : CFunc :=
  { name := "blob_close_impl"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 91
    lineEnd := 101
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_connection" [(.field (.var "self") "connection")])) (.unop .not (.call "pysqlite_check_thread" [(.field (.var "self") "connection")]))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "close_blob" [(.var "self")])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sqlite_blob_c_blob_close_impl_L91_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [((defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h).2.fields o_self "connection")] (defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h).2).1))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_close_impl_L91_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [((defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h).2.fields o_self "connection")] (defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h).2).1))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_blob_close_impl_L91_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__sqlite_blob_c_blob_close_impl_L91_thm : c_Modules__sqlite_blob_c_blob_close_impl_L91_spec := by unfold c_Modules__sqlite_blob_c_blob_close_impl_L91_spec c_Modules__sqlite_blob_c_blob_close_impl_L91_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:118-124` (`blob_seterror`). -/
def c_Modules__sqlite_blob_c_blob_seterror_L118_fn : CFunc :=
  { name := "blob_seterror"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 118
    lineEnd := 124
    params := ["self", "rc"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "set_error_from_code" [(.field (.field (.var "self") "connection") "state"), (.var "rc")])) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))))) }

def c_Modules__sqlite_blob_c_blob_seterror_L118_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_rc : CVal),
    (callCFuncHeap c_Modules__sqlite_blob_c_blob_seterror_L118_fn [(.ptr o_self), a_rc] h).fields = ((defaultCEnv "set_error_from_code" [(match (h.fields o_self "connection") with | CVal.ptr o => h.fields o "state" | v => CVal.opaque "field:state" [v]), a_rc] h).2).fields ∧
    (callCFuncHeap c_Modules__sqlite_blob_c_blob_seterror_L118_fn [(.ptr o_self), a_rc] h).exc = ((defaultCEnv "set_error_from_code" [(match (h.fields o_self "connection") with | CVal.ptr o => h.fields o "state" | v => CVal.opaque "field:state" [v]), a_rc] h).2).exc

theorem c_Modules__sqlite_blob_c_blob_seterror_L118_thm : c_Modules__sqlite_blob_c_blob_seterror_L118_spec := by unfold c_Modules__sqlite_blob_c_blob_seterror_L118_spec c_Modules__sqlite_blob_c_blob_seterror_L118_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-getpath-c-progname-to-dict-L780"
    pyFile := "Modules/getpath.c"
    pyFns := ["progname_to_dict"]
    statement := "progname_to_dict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getpath.c:780-808"
    status := .proven
    prop := ``c_Modules_getpath_c_progname_to_dict_L780_spec
    thm := some ``c_Modules_getpath_c_progname_to_dict_L780_thm },
  { id := "c-wp-Modules-getpath-c-library-to-dict-L813"
    pyFile := "Modules/getpath.c"
    pyFns := ["library_to_dict"]
    statement := "library_to_dict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getpath.c:813-835"
    status := .proven
    prop := ``c_Modules_getpath_c_library_to_dict_L813_spec
    thm := some ``c_Modules_getpath_c_library_to_dict_L813_thm },
  { id := "c-wp-Modules-getpath-c-Py-Get-Getpath-CodeObject-L839"
    pyFile := "Modules/getpath.c"
    pyFns := ["_Py_Get_Getpath_CodeObject"]
    statement := "_Py_Get_Getpath_CodeObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getpath.c:839-843"
    status := .proven
    prop := ``c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_spec
    thm := some ``c_Modules_getpath_c__Py_Get_Getpath_CodeObject_L839_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-get-state-L85"
    pyFile := "Modules/blake2module.c"
    pyFns := ["blake2_get_state"]
    statement := "blake2_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:85-90"
    status := .proven
    prop := ``c_Modules_blake2module_c_blake2_get_state_L85_spec
    thm := some ``c_Modules_blake2module_c_blake2_get_state_L85_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-get-state-from-type-L94"
    pyFile := "Modules/blake2module.c"
    pyFns := ["blake2_get_state_from_type"]
    statement := "blake2_get_state_from_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:94-99"
    status := .proven
    prop := ``c_Modules_blake2module_c_blake2_get_state_from_type_L94_spec
    thm := some ``c_Modules_blake2module_c_blake2_get_state_from_type_L94_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-free-L125"
    pyFile := "Modules/blake2module.c"
    pyFns := ["_blake2_free"]
    statement := "_blake2_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/blake2module.c:125-128"
    status := .proven
    prop := ``c_Modules_blake2module_c__blake2_free_L125_spec
    thm := some ``c_Modules_blake2module_c__blake2_free_L125_thm },
  { id := "c-wp-Modules-blake2module-c-is-blake2b-L323"
    pyFile := "Modules/blake2module.c"
    pyFns := ["is_blake2b"]
    statement := "is_blake2b satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:323-326"
    status := .proven
    prop := ``c_Modules_blake2module_c_is_blake2b_L323_spec
    thm := some ``c_Modules_blake2module_c_is_blake2b_L323_thm },
  { id := "c-wp-Modules-blake2module-c-is-blake2s-L329"
    pyFile := "Modules/blake2module.c"
    pyFns := ["is_blake2s"]
    statement := "is_blake2s satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:329-332"
    status := .proven
    prop := ``c_Modules_blake2module_c_is_blake2s_L329_spec
    thm := some ``c_Modules_blake2module_c_is_blake2s_L329_thm },
  { id := "c-wp-Modules-blake2module-c-py-blake2b-new-impl-L690"
    pyFile := "Modules/blake2module.c"
    pyFns := ["py_blake2b_new_impl"]
    statement := "py_blake2b_new_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/blake2module.c:690-705"
    status := .proven
    prop := ``c_Modules_blake2module_c_py_blake2b_new_impl_L690_spec
    thm := some ``c_Modules_blake2module_c_py_blake2b_new_impl_L690_thm },
  { id := "c-wp-Modules-blake2module-c-py-blake2s-new-impl-L730"
    pyFile := "Modules/blake2module.c"
    pyFns := ["py_blake2s_new_impl"]
    statement := "py_blake2s_new_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/blake2module.c:730-745"
    status := .proven
    prop := ``c_Modules_blake2module_c_py_blake2s_new_impl_L730_spec
    thm := some ``c_Modules_blake2module_c_py_blake2s_new_impl_L730_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-blake2b-copy-impl-L800"
    pyFile := "Modules/blake2module.c"
    pyFns := ["_blake2_blake2b_copy_impl"]
    statement := "_blake2_blake2b_copy_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/blake2module.c:800-818"
    status := .proven
    prop := ``c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_spec
    thm := some ``c_Modules_blake2module_c__blake2_blake2b_copy_impl_L800_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-blake2b-digest-impl-L873"
    pyFile := "Modules/blake2module.c"
    pyFns := ["_blake2_blake2b_digest_impl"]
    statement := "_blake2_blake2b_digest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:873-881"
    status := .proven
    prop := ``c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_spec
    thm := some ``c_Modules_blake2module_c__blake2_blake2b_digest_impl_L873_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-blake2b-hexdigest-impl-L890"
    pyFile := "Modules/blake2module.c"
    pyFns := ["_blake2_blake2b_hexdigest_impl"]
    statement := "_blake2_blake2b_hexdigest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:890-898"
    status := .proven
    prop := ``c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_spec
    thm := some ``c_Modules_blake2module_c__blake2_blake2b_hexdigest_impl_L890_thm },
  { id := "c-wp-Modules-sqlite-blob-c-read-single-L127"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["read_single"]
    statement := "read_single satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:127-140"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_read_single_L127_spec
    thm := some ``c_Modules__sqlite_blob_c_read_single_L127_thm },
  { id := "c-wp-Modules-sqlite-blob-c-inner-read-L143"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["inner_read"]
    statement := "inner_read satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:143-159"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_inner_read_L143_spec
    thm := some ``c_Modules__sqlite_blob_c_inner_read_L143_thm },
  { id := "c-wp-Modules-sqlite-blob-c-read-multiple-L162"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["read_multiple"]
    statement := "read_multiple satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/blob.c:162-174"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_read_multiple_L162_spec
    thm := some ``c_Modules__sqlite_blob_c_read_multiple_L162_thm },
  { id := "c-wp-Modules-sqlite-blob-c-inner-write-L221"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["inner_write"]
    statement := "inner_write satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/blob.c:221-242"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_inner_write_L221_spec
    thm := some ``c_Modules__sqlite_blob_c_inner_write_L221_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-write-impl-L258"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_write_impl"]
    statement := "blob_write_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/blob.c:258-271"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_write_impl_L258_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_write_impl_L258_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-tell-impl-L341"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_tell_impl"]
    statement := "blob_tell_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:341-348"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_tell_impl_L341_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_tell_impl_L341_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-enter-impl-L358"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_enter_impl"]
    statement := "blob_enter_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:358-365"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_enter_impl_L358_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_enter_impl_L358_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-exit-impl-L380"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_exit_impl"]
    statement := "blob_exit_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:380-389"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_exit_impl_L380_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_exit_impl_L380_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-length-L392"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_length"]
    statement := "blob_length satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:392-399"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_length_L392_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_length_L392_thm },
  { id := "c-wp-Modules-sqlite-blob-c-subscript-index-L420"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["subscript_index"]
    statement := "subscript_index satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:420-427"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_subscript_index_L420_spec
    thm := some ``c_Modules__sqlite_blob_c_subscript_index_L420_thm },
  { id := "c-wp-Modules-sqlite-blob-c-get-slice-info-L430"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["get_slice_info"]
    statement := "get_slice_info satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:430-439"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_get_slice_info_L430_spec
    thm := some ``c_Modules__sqlite_blob_c_get_slice_info_L430_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-subscript-L484"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_subscript"]
    statement := "blob_subscript satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/blob.c:484-500"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_subscript_L484_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_subscript_L484_thm },
  { id := "c-wp-Modules-blake2module-c-py-blake2b-get-name-L911"
    pyFile := "Modules/blake2module.c"
    pyFns := ["py_blake2b_get_name"]
    statement := "py_blake2b_get_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:911-915"
    status := .proven
    prop := ``c_Modules_blake2module_c_py_blake2b_get_name_L911_spec
    thm := some ``c_Modules_blake2module_c_py_blake2b_get_name_L911_thm },
  { id := "c-wp-Modules-blake2module-c-py-blake2b-get-block-size-L919"
    pyFile := "Modules/blake2module.c"
    pyFns := ["py_blake2b_get_block_size"]
    statement := "py_blake2b_get_block_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:919-923"
    status := .proven
    prop := ``c_Modules_blake2module_c_py_blake2b_get_block_size_L919_spec
    thm := some ``c_Modules_blake2module_c_py_blake2b_get_block_size_L919_thm },
  { id := "c-wp-Modules-blake2module-c-py-blake2b-get-digest-size-L949"
    pyFile := "Modules/blake2module.c"
    pyFns := ["py_blake2b_get_digest_size"]
    statement := "py_blake2b_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/blake2module.c:949-954"
    status := .proven
    prop := ``c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_spec
    thm := some ``c_Modules_blake2module_c_py_blake2b_get_digest_size_L949_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-interactive-exit-L18"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_interactive_exit"]
    statement := "_PyPegen_interactive_exit satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/pegen.c:18-24"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_interactive_exit_L18_spec
    thm := some ``c_Parser_pegen_c__PyPegen_interactive_exit_L18_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-byte-offset-to-character-offset-raw-L52"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_byte_offset_to_character_offset_raw"]
    statement := "_PyPegen_byte_offset_to_character_offset_raw satisfies exact postconditions on all 4 branch path(s)"
    source := "Parser/pegen.c:52-66"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_spec
    thm := some ``c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_raw_L52_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-byte-offset-to-character-offset-L69"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_byte_offset_to_character_offset"]
    statement := "_PyPegen_byte_offset_to_character_offset satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/pegen.c:69-76"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_spec
    thm := some ``c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_L69_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-expect-forced-result-L422"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_expect_forced_result"]
    statement := "_PyPegen_expect_forced_result satisfies exact postconditions on all 3 branch path(s)"
    source := "Parser/pegen.c:422-432"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_expect_forced_result_L422_spec
    thm := some ``c_Parser_pegen_c__PyPegen_expect_forced_result_L422_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-string-token-L592"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_string_token"]
    statement := "_PyPegen_string_token satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/pegen.c:592-595"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_string_token_L592_spec
    thm := some ``c_Parser_pegen_c__PyPegen_string_token_L592_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-close-impl-L91"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_close_impl"]
    statement := "blob_close_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:91-101"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_close_impl_L91_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_close_impl_L91_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-seterror-L118"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_seterror"]
    statement := "blob_seterror satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/blob.c:118-124"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_seterror_L118_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_seterror_L118_thm }
]

end PyLean.CWP.CWave5e
