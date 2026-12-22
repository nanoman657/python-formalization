import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/specialize.c:377-390` (`unspecialize`). -/
def c_Python_specialize_c_unspecialize_L377_fn : CFunc :=
  { name := "unspecialize"
    pyFile := "Python/specialize.c"
    lineStart := 377
    lineEnd := 390
    params := ["instr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.assignLocal "opcode" (.field (.field (.var "instr") "op") "code")) (.seq (.assignLocal "generic_opcode" (.index (.var "_PyOpcode_Deopt") (.var "opcode"))) (.seq (.ifElse (.unop .not (.call "set_opcode" [(.var "instr"), (.var "generic_opcode")])) (.ret .void) .nop) (.seq (.assignLocal "counter" (.binop .add (.var "instr") (.int 1))) (.seq (.callAssign "cur" "load_counter" [(.var "counter")]) (.exprStmt (.call "set_counter" [(.var "counter"), (.call "adaptive_counter_backoff" [(.var "cur")])])))))))) }

def c_Python_specialize_c_unspecialize_L377_spec : Prop :=
  ∀ (h : CHeap) (o_instr : Nat),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "set_opcode" [(CVal.ptr o_instr), (indexVal s_1.2 CVal.null (fieldVal s_1.2 (s_1.2.fields o_instr "op") "code"))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_specialize_c_unspecialize_L377_fn [(CVal.ptr o_instr)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "set_opcode" [(CVal.ptr o_instr), (indexVal s_1.2 CVal.null (fieldVal s_1.2 (s_1.2.fields o_instr "op") "code"))] s_1.2; let s_3 := defaultCEnv "load_counter" [(evalBinOp .add (CVal.ptr o_instr) (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "adaptive_counter_backoff" [s_3.1] s_3.2; let s_5 := defaultCEnv "set_counter" [(evalBinOp .add (CVal.ptr o_instr) (CVal.int 1)), s_4.1] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap c_Python_specialize_c_unspecialize_L377_fn [(CVal.ptr o_instr)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_specialize_c_unspecialize_L377_fn [(CVal.ptr o_instr)] h).exc = (s_5.2).exc)))

theorem c_Python_specialize_c_unspecialize_L377_thm : c_Python_specialize_c_unspecialize_L377_spec := by unfold c_Python_specialize_c_unspecialize_L377_spec c_Python_specialize_c_unspecialize_L377_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:412-446` (`specialize_module_load_attr_lock_held`). -/
def c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn : CFunc :=
  { name := "specialize_module_load_attr_lock_held"
    pyFile := "Python/specialize.c"
    lineStart := 412
    lineEnd := 446
    params := ["dict", "instr", "name"]
    body := (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.ifElse (.binop .ne (.field (.field (.var "dict") "ma_keys") "dk_kind") (.int 1)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "index" "_PyDict_LookupIndexAndValue" [(.var "dict"), (.var "name"), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyLazyImport_Type"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "index") (.unop .neg (.int 3)))])) (.seq (.ifElse (.binop .ne (.var "index") (.var "index")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "keys_version" "_PyDict_GetKeysVersionForCurrentState" [(.call "_PyInterpreterState_GET" []), (.var "dict")]) (.seq (.ifElse (.binop .eq (.var "keys_version") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "version"), (.var "keys_version")])) (.seq (.assignField (.var "cache") "index" (.var "index")) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 190)])) (.ret (.int 0))))))))))))) }

def c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_spec : Prop :=
  ∀ (h : CHeap) (o_dict : Nat) (a_instr : CVal) (a_name : CVal),
    (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn [(CVal.ptr o_dict), a_instr, a_name] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyDict_LookupIndexAndValue" [(CVal.ptr o_dict), a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 1))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn [(CVal.ptr o_dict), a_instr, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyDict_LookupIndexAndValue" [(CVal.ptr o_dict), a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 1))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .ne s_1.1 s_1.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn [(CVal.ptr o_dict), a_instr, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyDict_LookupIndexAndValue" [(CVal.ptr o_dict), a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_GET" [] s_2.2; let s_4 := defaultCEnv "_PyDict_GetKeysVersionForCurrentState" [s_3.1, (CVal.ptr o_dict)] s_3.2; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 1))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .ne s_1.1 s_1.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn [(CVal.ptr o_dict), a_instr, a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyDict_LookupIndexAndValue" [(CVal.ptr o_dict), a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_GET" [] s_2.2; let s_4 := defaultCEnv "_PyDict_GetKeysVersionForCurrentState" [s_3.1, (CVal.ptr o_dict)] s_3.2; (((evalBinOp .ne (fieldVal h (h.fields o_dict "ma_keys") "dk_kind") (CVal.int 1))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .ne s_1.1 s_1.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn [(CVal.ptr o_dict), a_instr, a_name] h = (CVal.int 0))))

theorem c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_thm : c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_spec := by unfold c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_spec c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:663-692` (`specialize_dict_access_hint`). -/
def c_Python_specialize_c_specialize_dict_access_hint_L663_fn : CFunc :=
  { name := "specialize_dict_access_hint"
    pyFile := "Python/specialize.c"
    lineStart := 663
    lineEnd := 692
    params := ["dict", "instr", "type", "name", "tp_version", "base_op", "hint_op"]
    body := (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.ifElse (.binop .ne (.field (.var "dict") "ma_values") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "index" "_PyDict_LookupIndex" [(.var "dict"), (.var "name")]) (.seq (.ifElse (.binop .ne (.var "index") (.var "index")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "cache") "index" (.var "index")) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "version"), (.var "tp_version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.var "hint_op")])) (.ret (.int 1))))))))) }

def c_Python_specialize_c_specialize_dict_access_hint_L663_spec : Prop :=
  ∀ (h : CHeap) (o_dict : Nat) (a_instr : CVal) (a_type : CVal) (a_name : CVal) (a_tp_version : CVal) (a_base_op : CVal) (a_hint_op : CVal),
    (((evalBinOp .ne (h.fields o_dict "ma_values") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_dict_access_hint_L663_fn [(CVal.ptr o_dict), a_instr, a_type, a_name, a_tp_version, a_base_op, a_hint_op] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyDict_LookupIndex" [(CVal.ptr o_dict), a_name] h; (((evalBinOp .ne (h.fields o_dict "ma_values") (CVal.int 0))).truthy = false → ((evalBinOp .ne s_1.1 s_1.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_dict_access_hint_L663_fn [(CVal.ptr o_dict), a_instr, a_type, a_name, a_tp_version, a_base_op, a_hint_op] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyDict_LookupIndex" [(CVal.ptr o_dict), a_name] h; (((evalBinOp .ne (h.fields o_dict "ma_values") (CVal.int 0))).truthy = false → ((evalBinOp .ne s_1.1 s_1.1)).truthy = false → (callCFuncRet c_Python_specialize_c_specialize_dict_access_hint_L663_fn [(CVal.ptr o_dict), a_instr, a_type, a_name, a_tp_version, a_base_op, a_hint_op] h = (CVal.int 1))))

theorem c_Python_specialize_c_specialize_dict_access_hint_L663_thm : c_Python_specialize_c_specialize_dict_access_hint_L663_spec := by unfold c_Python_specialize_c_specialize_dict_access_hint_L663_spec c_Python_specialize_c_specialize_dict_access_hint_L663_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:759-785` (`instance_has_key`). -/
def c_Python_specialize_c_instance_has_key_L759_fn : CFunc :=
  { name := "instance_has_key"
    pyFile := "Python/specialize.c"
    lineStart := 759
    lineEnd := 785
    params := ["obj", "name", "shared_keys_version"]
    body := (.seq (.callAssign "cls" "__cwp_Py_TYPE" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.binop .band (.field (.var "cls") "tp_flags") (.binop .shl (.int 1) (.int 4))) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .band (.field (.var "cls") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.seq (.assignLocal "keys" (.field (.var "cls") "ht_cached_keys")) (.seq (.callAssign "index" "_PyDictKeys_StringLookupAndVersion" [(.var "keys"), (.var "name"), (.var "shared_keys_version")]) (.ret (.binop .ge (.var "index") (.int 0))))) .nop) (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "obj")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "dict") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "dict"), (.unop .addr (.var "PyDict_Type"))]))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "dict")])) (.seq (.ifElse (.field (.var "dict") "ma_values") (.assignLocal "result" (.int 0)) (.assignLocal "result" (.binop .ge (.call "_PyDict_LookupIndex" [(.var "dict"), (.var "name")]) (.int 0)))) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "result")))))))))) }

def c_Python_specialize_c_instance_has_key_L759_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_shared_keys_version : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_obj] h; (((evalBinOp .eq (evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_instance_has_key_L759_fn [a_obj, a_name, a_shared_keys_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_obj] h; let s_2 := defaultCEnv "_PyDictKeys_StringLookupAndVersion" [(fieldVal s_1.2 s_1.1 "ht_cached_keys"), a_name, a_shared_keys_version] s_1.2; (((evalBinOp .eq (evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → (callCFuncRet c_Python_specialize_c_instance_has_key_L759_fn [a_obj, a_name, a_shared_keys_version] h = (evalBinOp .ge s_2.1 (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq (evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Python_specialize_c_instance_has_key_L759_fn [a_obj, a_name, a_shared_keys_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq (evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((fieldVal s_3.2 s_2.1 "ma_values")).truthy = true → (callCFuncRet c_Python_specialize_c_instance_has_key_L759_fn [a_obj, a_name, a_shared_keys_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_obj] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_obj] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyDict_LookupIndex" [s_2.1, a_name] s_3.2; (((evalBinOp .eq (evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 s_1.1 "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((fieldVal s_3.2 s_2.1 "ma_values")).truthy = false → (callCFuncRet c_Python_specialize_c_instance_has_key_L759_fn [a_obj, a_name, a_shared_keys_version] h = (evalBinOp .ge s_4.1 (CVal.int 0)))))

theorem c_Python_specialize_c_instance_has_key_L759_thm : c_Python_specialize_c_instance_has_key_L759_spec := by unfold c_Python_specialize_c_instance_has_key_L759_spec c_Python_specialize_c_instance_has_key_L759_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:980-992` (`specialize_instance_load_attr`). -/
def c_Python_specialize_c_specialize_instance_load_attr_L980_fn : CFunc :=
  { name := "specialize_instance_load_attr"
    pyFile := "Python/specialize.c"
    lineStart := 980
    lineEnd := 992
    params := ["owner", "instr", "name"]
    body := (.seq (.assignLocal "shared_keys_version" (.int 0)) (.seq (.callAssign "shadow" "instance_has_key" [(.var "owner"), (.var "name"), (.unop .addr (.var "shared_keys_version"))]) (.seq (.assignLocal "descr" (.int 0)) (.seq (.assignLocal "tp_version" (.int 0)) (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "owner")]) (.seq (.callAssign "kind" "analyze_descriptor_load" [(.var "type"), (.var "name"), (.unop .addr (.var "descr")), (.unop .addr (.var "tp_version"))]) (.seq (.callAssign "result" "do_specialize_instance_load_attr" [(.var "owner"), (.var "instr"), (.var "name"), (.var "shadow"), (.var "shared_keys_version"), (.var "kind"), (.var "descr")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "descr")])) (.ret (.var "result")))))))))) }

def c_Python_specialize_c_specialize_instance_load_attr_L980_spec : Prop :=
  ∀ (h : CHeap) (a_owner : CVal) (a_instr : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "instance_has_key" [a_owner, a_name, (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [a_owner] s_1.2; let s_3 := defaultCEnv "analyze_descriptor_load" [s_2.1, a_name, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "do_specialize_instance_load_attr" [a_owner, a_instr, a_name, s_1.1, (CVal.int 0), s_3.1, (CVal.int 0)] s_3.2; (callCFuncRet c_Python_specialize_c_specialize_instance_load_attr_L980_fn [a_owner, a_instr, a_name] h = s_4.1))

theorem c_Python_specialize_c_specialize_instance_load_attr_L980_thm : c_Python_specialize_c_specialize_instance_load_attr_L980_spec := by unfold c_Python_specialize_c_specialize_instance_load_attr_L980_spec c_Python_specialize_c_specialize_instance_load_attr_L980_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1626-1652` (`get_init_for_simple_managed_python_class`). -/
def c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn : CFunc :=
  { name := "get_init_for_simple_managed_python_class"
    pyFile := "Python/specialize.c"
    lineStart := 1626
    lineEnd := 1652
    params := ["tp", "tp_version"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tp") "tp_new") (.field (.var "PyBaseObject_Type") "tp_new"))])) (.seq (.ifElse (.binop .ne (.field (.var "tp") "tp_alloc") (.var "PyType_GenericAlloc")) (.ret (.int 0)) .nop) (.seq (.callAssign "tp_flags" "PyType_GetFlags" [(.var "tp")]) (.seq (.ifElse (.unop .not (.binop .band (.var "tp_flags") (.binop .shl (.int 1) (.int 9)))) (.ret (.int 0)) .nop) (.seq (.callAssign "init" "_PyType_LookupRefAndVersion" [(.var "tp"), (.unop .addr (.opaque "_Py_ID:__init__" [])), (.var "tp_version")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "init") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "init"), (.unop .addr (.var "PyFunction_Type"))]))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "init")])) (.ret (.int 0))) .nop) (.seq (.callAssign "kind" "function_kind" [(.call "PyFunction_GET_CODE" [(.var "init")])]) (.seq (.ifElse (.binop .ne (.var "kind") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "init")])) (.ret (.int 0))) .nop) (.ret (.var "init")))))))))) }

def c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a_tp_version : CVal),
    (((evalBinOp .ne (h.fields o_tp "tp_alloc") CVal.null)).truthy = true → (callCFuncRet c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn [(CVal.ptr o_tp), a_tp_version] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_GetFlags" [(CVal.ptr o_tp)] h; (((evalBinOp .ne (h.fields o_tp "tp_alloc") CVal.null)).truthy = false → ((evalUnOp .not (evalBinOp .band s_1.1 (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = true → (callCFuncRet c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn [(CVal.ptr o_tp), a_tp_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetFlags" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyType_LookupRefAndVersion" [(CVal.ptr o_tp), (evalUnOp .addr (CVal.opaque "_Py_ID:__init__" [])), a_tp_version] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .ne (h.fields o_tp "tp_alloc") CVal.null)).truthy = false → ((evalUnOp .not (evalBinOp .band s_1.1 (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn [(CVal.ptr o_tp), a_tp_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetFlags" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyType_LookupRefAndVersion" [(CVal.ptr o_tp), (evalUnOp .addr (CVal.opaque "_Py_ID:__init__" [])), a_tp_version] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyFunction_GET_CODE" [s_2.1] s_3.2; let s_5 := defaultCEnv "function_kind" [s_4.1] s_4.2; (((evalBinOp .ne (h.fields o_tp "tp_alloc") CVal.null)).truthy = false → ((evalUnOp .not (evalBinOp .band s_1.1 (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn [(CVal.ptr o_tp), a_tp_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetFlags" [(CVal.ptr o_tp)] h; let s_2 := defaultCEnv "_PyType_LookupRefAndVersion" [(CVal.ptr o_tp), (evalUnOp .addr (CVal.opaque "_Py_ID:__init__" [])), a_tp_version] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyFunction_GET_CODE" [s_2.1] s_3.2; let s_5 := defaultCEnv "function_kind" [s_4.1] s_4.2; (((evalBinOp .ne (h.fields o_tp "tp_alloc") CVal.null)).truthy = false → ((evalUnOp .not (evalBinOp .band s_1.1 (evalBinOp .shl (CVal.int 1) (CVal.int 9))))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn [(CVal.ptr o_tp), a_tp_version] h = s_2.1)))

theorem c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_thm : c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_spec := by unfold c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_spec c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1797-1824` (`specialize_py_call_kw`). -/
def c_Python_specialize_c_specialize_py_call_kw_L1797_fn : CFunc :=
  { name := "specialize_py_call_kw"
    pyFile := "Python/specialize.c"
    lineStart := 1797
    lineEnd := 1824
    params := ["func", "instr", "nargs", "bound_method"]
    body := (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.assignLocal "code" (.field (.var "func") "func_code")) (.seq (.callAssign "kind" "function_kind" [(.var "code")]) (.seq (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "func") "vectorcall") (.var "_PyFunction_Vectorcall")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "kind") (.int 8)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "version" "_PyFunction_GetVersionForCurrentState" [(.var "func")]) (.seq (.ifElse (.unop .not (.call "_PyFunction_IsVersionValid" [(.var "version")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "func_version"), (.var "version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.ite (.var "bound_method") (.int 154) (.int 156))])) (.ret (.int 0)))))))))))) }

def c_Python_specialize_c_specialize_py_call_kw_L1797_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat) (a_instr : CVal) (a_nargs : CVal) (a_bound_method : CVal),
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_py_call_kw_L1797_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne (s_3.2.fields o_func "vectorcall") CVal.null)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_py_call_kw_L1797_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne (s_3.2.fields o_func "vectorcall") CVal.null)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 8))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_py_call_kw_L1797_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyFunction_GetVersionForCurrentState" [(CVal.ptr o_func)] s_3.2; let s_5 := defaultCEnv "_PyFunction_IsVersionValid" [s_4.1] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne (s_3.2.fields o_func "vectorcall") CVal.null)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 8))).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_py_call_kw_L1797_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyFunction_GetVersionForCurrentState" [(CVal.ptr o_func)] s_3.2; let s_5 := defaultCEnv "_PyFunction_IsVersionValid" [s_4.1] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne (s_3.2.fields o_func "vectorcall") CVal.null)).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 8))).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Python_specialize_c_specialize_py_call_kw_L1797_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (CVal.int 0))))

theorem c_Python_specialize_c_specialize_py_call_kw_L1797_thm : c_Python_specialize_c_specialize_py_call_kw_L1797_spec := by unfold c_Python_specialize_c_specialize_py_call_kw_L1797_spec c_Python_specialize_c_specialize_py_call_kw_L1797_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1070-1085` (`setiter_reduce`). -/
def c_Objects_setobject_c_setiter_reduce_L1070_fn : CFunc :=
  { name := "setiter_reduce"
    pyFile := "Objects/setobject.c"
    lineStart := 1070
    lineEnd := 1085
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "si" (.var "op")) (.seq (.assignLocal "tmp" (.unop .deref (.var "si"))) (.seq (.exprStmt (.call "Py_XINCREF" [(.field (.var "tmp") "si_set")])) (.seq (.callAssign "list" "PySequence_List" [(.unop .addr (.var "tmp"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "tmp") "si_set")])) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "N(N)"), (.call "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:iter" []))]), (.var "list")])))))))) }

def c_Objects_setobject_c_setiter_reduce_L1070_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "Py_XINCREF" [(fieldVal h (evalUnOp .deref a_op) "si_set")] h; let s_2 := defaultCEnv "PySequence_List" [(evalUnOp .addr (evalUnOp .deref a_op))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_setiter_reduce_L1070_fn [a_op, a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_XINCREF" [(fieldVal h (evalUnOp .deref a_op) "si_set")] h; let s_2 := defaultCEnv "PySequence_List" [(evalUnOp .addr (evalUnOp .deref a_op))] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(fieldVal s_2.2 (evalUnOp .deref a_op) "si_set")] s_2.2; let s_4 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "N(N)"), s_4.1, s_2.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_setiter_reduce_L1070_fn [a_op, a__unused_ignored] h = s_5.1)))

theorem c_Objects_setobject_c_setiter_reduce_L1070_thm : c_Objects_setobject_c_setiter_reduce_L1070_spec := by unfold c_Objects_setobject_c_setiter_reduce_L1070_spec c_Objects_setobject_c_setiter_reduce_L1070_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1247-1256` (`set_update_lock_held`). -/
def c_Objects_setobject_c_set_update_lock_held_L1247_fn : CFunc :=
  { name := "set_update_lock_held"
    pyFile := "Objects/setobject.c"
    lineStart := 1247
    lineEnd := 1256
    params := ["so", "other"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.ret (.call "set_merge_lock_held" [(.var "so"), (.var "other")])) (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.ret (.call "set_update_dict_lock_held" [(.var "so"), (.var "other")])) .nop)) (.ret (.call "set_update_iterable_lock_held" [(.var "so"), (.var "other")]))) }

def c_Objects_setobject_c_set_update_lock_held_L1247_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_merge_lock_held" [a_so, a_other] s_6.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → (callCFuncRet c_Objects_setobject_c_set_update_lock_held_L1247_fn [a_so, a_other] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "set_update_dict_lock_held" [a_so, a_other] s_8.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = false → ((evalBinOp .or s_7.1 s_8.1)).truthy = true → (callCFuncRet c_Objects_setobject_c_set_update_lock_held_L1247_fn [a_so, a_other] h = s_9.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "set_update_iterable_lock_held" [a_so, a_other] s_8.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = false → ((evalBinOp .or s_7.1 s_8.1)).truthy = false → (callCFuncRet c_Objects_setobject_c_set_update_lock_held_L1247_fn [a_so, a_other] h = s_9.1)))

theorem c_Objects_setobject_c_set_update_lock_held_L1247_thm : c_Objects_setobject_c_set_update_lock_held_L1247_spec := by unfold c_Objects_setobject_c_set_update_lock_held_L1247_spec c_Objects_setobject_c_set_update_lock_held_L1247_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1260-1281` (`set_update_local`). -/
def c_Objects_setobject_c_set_update_local_L1260_fn : CFunc :=
  { name := "set_update_local"
    pyFile := "Objects/setobject.c"
    lineStart := 1260
    lineEnd := 1281
    params := ["so", "other"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.seq (.callAssign "rv" "set_merge_lock_held" [(.var "so"), (.var "other")]) (.ret (.var "rv"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyDict_Type"))]) (.seq (.callAssign "rv" "set_update_dict_lock_held" [(.var "so"), (.var "other")]) (.ret (.var "rv"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.ret (.call "set_update_dict_lock_held" [(.var "so"), (.var "other")])) .nop))) (.ret (.call "set_update_iterable_lock_held" [(.var "so"), (.var "other")])))) }

def c_Objects_setobject_c_set_update_local_L1260_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_merge_lock_held" [a_so, a_other] s_6.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = true → (callCFuncRet c_Objects_setobject_c_set_update_local_L1260_fn [a_so, a_other] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "set_update_dict_lock_held" [a_so, a_other] s_7.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = false → (s_7.1).truthy = true → (callCFuncRet c_Objects_setobject_c_set_update_local_L1260_fn [a_so, a_other] h = s_8.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "set_update_dict_lock_held" [a_so, a_other] s_8.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = false → (s_7.1).truthy = false → (s_8.1).truthy = true → (callCFuncRet c_Objects_setobject_c_set_update_local_L1260_fn [a_so, a_other] h = s_9.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "set_update_iterable_lock_held" [a_so, a_other] s_8.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)).truthy = false → (s_7.1).truthy = false → (s_8.1).truthy = false → (callCFuncRet c_Objects_setobject_c_set_update_local_L1260_fn [a_so, a_other] h = s_9.1)))

theorem c_Objects_setobject_c_set_update_local_L1260_thm : c_Objects_setobject_c_set_update_local_L1260_spec := by unfold c_Objects_setobject_c_set_update_local_L1260_spec c_Objects_setobject_c_set_update_local_L1260_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1328-1340` (`set_update_impl`). -/
def c_Objects_setobject_c_set_update_impl_L1328_fn (fuel : Nat) : CFunc :=
  { name := "set_update_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 1328
    lineEnd := 1340
    params := ["so", "others", "others_length"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "others_length")) (.seq (.seq (.assignLocal "other" (.index (.var "others") (.var "i"))) (.ifElse (.call "set_update_internal" [(.var "so"), (.var "other")]) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_setobject_c_set_update_impl_L1328_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (o_others : Nat) (a_others_length : CVal),
    (((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_update_impl_L1328_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "set_update_internal" [a_so, (h.arr o_others 0)] h; (((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → (s_1.1).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_update_impl_L1328_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_update_internal" [a_so, (h.arr o_others 0)] h; (((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → (s_1.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_update_impl_L1328_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_setobject_c_set_update_impl_L1328_thm : c_Objects_setobject_c_set_update_impl_L1328_spec := by unfold c_Objects_setobject_c_set_update_impl_L1328_spec c_Objects_setobject_c_set_update_impl_L1328_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1351-1376` (`make_new_set_untracked`). -/
def c_Objects_setobject_c_make_new_set_untracked_L1351_fn : CFunc :=
  { name := "make_new_set_untracked"
    pyFile := "Objects/setobject.c"
    lineStart := 1351
    lineEnd := 1376
    params := ["type", "iterable"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "so" "_PyType_AllocNoTrack" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "so") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "so") "fill" (.int 0)) (.seq (.assignField (.var "so") "used" (.int 0)) (.seq (.assignField (.var "so") "mask" (.binop .sub (.int 8) (.int 1))) (.seq (.assignField (.var "so") "table" (.field (.var "so") "smalltable")) (.seq (.assignField (.var "so") "hash" (.unop .neg (.int 1))) (.seq (.assignField (.var "so") "finger" (.int 0)) (.seq (.assignField (.var "so") "weakreflist" (.int 0)) (.seq (.ifElse (.binop .ne (.var "iterable") (.int 0)) (.ifElse (.call "set_update_local" [(.var "so"), (.var "iterable")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "so")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "so"))))))))))))) }

def c_Objects_setobject_c_make_new_set_untracked_L1351_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_iterable : CVal),
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_set_untracked_L1351_fn [a_type, a_iterable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "set_update_local" [s_1.1, a_iterable] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "fill" (CVal.int 0)) s_1.1 "used" (CVal.int 0)) s_1.1 "mask" (evalBinOp .sub (CVal.int 8) (CVal.int 1))) s_1.1 "table" (fieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "fill" (CVal.int 0)) s_1.1 "used" (CVal.int 0)) s_1.1 "mask" (evalBinOp .sub (CVal.int 8) (CVal.int 1))) s_1.1 "smalltable")) s_1.1 "hash" (evalUnOp .neg (CVal.int 1))) s_1.1 "finger" (CVal.int 0)) s_1.1 "weakreflist" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_iterable (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_setobject_c_make_new_set_untracked_L1351_fn [a_type, a_iterable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "set_update_local" [s_1.1, a_iterable] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "fill" (CVal.int 0)) s_1.1 "used" (CVal.int 0)) s_1.1 "mask" (evalBinOp .sub (CVal.int 8) (CVal.int 1))) s_1.1 "table" (fieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "fill" (CVal.int 0)) s_1.1 "used" (CVal.int 0)) s_1.1 "mask" (evalBinOp .sub (CVal.int 8) (CVal.int 1))) s_1.1 "smalltable")) s_1.1 "hash" (evalUnOp .neg (CVal.int 1))) s_1.1 "finger" (CVal.int 0)) s_1.1 "weakreflist" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_iterable (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_set_untracked_L1351_fn [a_type, a_iterable] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_iterable (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_make_new_set_untracked_L1351_fn [a_type, a_iterable] h = s_1.1)))

theorem c_Objects_setobject_c_make_new_set_untracked_L1351_thm : c_Objects_setobject_c_make_new_set_untracked_L1351_spec := by unfold c_Objects_setobject_c_make_new_set_untracked_L1351_spec c_Objects_setobject_c_make_new_set_untracked_L1351_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1412-1428` (`_PyFrozenSet_MaybeUntrack`). -/
def c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel : Nat) : CFunc :=
  { name := "_PyFrozenSet_MaybeUntrack"
    pyFile := "Objects/setobject.c"
    lineStart := 1412
    lineEnd := 1428
    params := ["op"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.ret .void) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "set_next" [(.var "op"), (.unop .addr (.var "pos")), (.unop .addr (.var "entry"))]) (.ifElse (.call "_PyObject_GC_MAY_BE_TRACKED" [(.field (.var "entry") "key")]) (.ret .void) .nop)) (.exprStmt (.call "_PyObject_GC_UNTRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 1427), (.var "op")])))))) }

def c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel + 2)) [a_op] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "set_next" [a_op, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_UNTRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (CVal.int 1427), a_op] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap (c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel + 2)) [a_op] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel + 2)) [a_op] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "set_next" [a_op, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_MAY_BE_TRACKED" [(fieldVal s_2.2 CVal.null "key")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → (callCFuncRet (c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel + 2)) [a_op] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "set_next" [a_op, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_MAY_BE_TRACKED" [(fieldVal s_2.2 CVal.null "key")] s_2.2; let s_4 := defaultCEnv "set_next" [a_op, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyObject_GC_UNTRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (CVal.int 1427), a_op] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = false → (s_4.1).truthy = false → ((callCFuncHeap (c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel + 2)) [a_op] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn (fuel + 2)) [a_op] h).exc = (s_5.2).exc)))

theorem c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_thm : c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_spec := by unfold c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_spec c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1467-1481` (`frozenset_vectorcall`). -/
def c_Objects_setobject_c_frozenset_vectorcall_L1467_fn : CFunc :=
  { name := "frozenset_vectorcall"
    pyFile := "Objects/setobject.c"
    lineStart := 1467
    lineEnd := 1481
    params := ["type", "args", "nargsf", "kwnames"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwnames") (.int 0)) (.call "_PyArg_NoKwnames" [(.str "frozenset"), (.var "kwnames")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 0) (.var "nargs")) (.binop .le (.var "nargs") (.int 1))) (.call "_PyArg_CheckPositional" [(.str "frozenset"), (.var "nargs"), (.int 0), (.int 1)]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "iterable" (.ite (.var "nargs") (.index (.var "args") (.int 0)) (.int 0))) (.ret (.call "make_new_frozenset" [(.var "type"), (.var "iterable")])))))) }

def c_Objects_setobject_c_frozenset_vectorcall_L1467_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "frozenset"), a_kwnames] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_frozenset_vectorcall_L1467_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "frozenset"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "frozenset"), s_2.1, (CVal.int 0), (CVal.int 1)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_frozenset_vectorcall_L1467_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "frozenset"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "frozenset"), s_2.1, (CVal.int 0), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "make_new_frozenset" [a_type, (if (s_2.1).truthy then ((s_3.2.arr o_args 0), s_3.2) else ((CVal.int 0), s_3.2)).1] (if (s_2.1).truthy then ((s_3.2.arr o_args 0), s_3.2) else ((CVal.int 0), s_3.2)).2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = false → (callCFuncRet c_Objects_setobject_c_frozenset_vectorcall_L1467_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_4.1)))

theorem c_Objects_setobject_c_frozenset_vectorcall_L1467_thm : c_Objects_setobject_c_frozenset_vectorcall_L1467_spec := by unfold c_Objects_setobject_c_frozenset_vectorcall_L1467_spec c_Objects_setobject_c_frozenset_vectorcall_L1467_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1647-1671` (`set_union_impl`). -/
def c_Objects_setobject_c_set_union_impl_L1647_fn (fuel : Nat) : CFunc :=
  { name := "set_union_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 1647
    lineEnd := 1671
    params := ["so", "others", "others_length"]
    body := (.seq (.callAssign "result" "make_new_set_basetype_untracked" [(.call "_Py_TYPE_impl" [(.var "so")]), (.var "so")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "others_length")) (.seq (.seq (.assignLocal "other" (.index (.var "others") (.var "i"))) (.seq (.ifElse (.binop .eq (.var "so") (.var "other")) .nop .nop) (.ifElse (.call "set_update_local" [(.var "result"), (.var "other")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 1669), (.var "result")])) (.ret (.var "result")))))) }

def c_Objects_setobject_c_set_union_impl_L1647_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (o_others : Nat) (a_others_length : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, a_so] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_union_impl_L1647_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, a_so] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_union_impl_L1647_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, a_so] s_1.2; let s_3 := defaultCEnv "set_update_local" [s_2.1, (s_2.2.arr o_others 0)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → ((evalBinOp .eq a_so (s_2.2.arr o_others 0))).truthy = true → (s_3.1).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_union_impl_L1647_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, a_so] s_1.2; let s_3 := defaultCEnv "set_update_local" [s_2.1, (s_2.2.arr o_others 0)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → ((evalBinOp .eq a_so (s_2.2.arr o_others 0))).truthy = true → (s_3.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_union_impl_L1647_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, a_so] s_1.2; let s_3 := defaultCEnv "set_update_local" [s_2.1, (s_2.2.arr o_others 0)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → ((evalBinOp .eq a_so (s_2.2.arr o_others 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_union_impl_L1647_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, a_so] s_1.2; let s_3 := defaultCEnv "set_update_local" [s_2.1, (s_2.2.arr o_others 0)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → ((evalBinOp .eq a_so (s_2.2.arr o_others 0))).truthy = false → (s_3.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_union_impl_L1647_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_2.1)))

theorem c_Objects_setobject_c_set_union_impl_L1647_thm : c_Objects_setobject_c_set_union_impl_L1647_spec := by unfold c_Objects_setobject_c_set_union_impl_L1647_spec c_Objects_setobject_c_set_union_impl_L1647_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1696-1706` (`set_ior`). -/
def c_Objects_setobject_c_set_ior_L1696_fn : CFunc :=
  { name := "set_ior"
    pyFile := "Objects/setobject.c"
    lineStart := 1696
    lineEnd := 1706
    params := ["self", "other"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.seq (.ifElse (.call "set_update_internal" [(.var "so"), (.var "other")]) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "so")]))))) }

def c_Objects_setobject_c_set_ior_L1696_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_ior_L1696_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_update_internal" [a_self, a_other] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → (s_7.1).truthy = true → (callCFuncRet c_Objects_setobject_c_set_ior_L1696_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_update_internal" [a_self, a_other] s_6.2; let s_8 := defaultCEnv "_Py_NewRef" [a_self] s_7.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → (s_7.1).truthy = false → (callCFuncRet c_Objects_setobject_c_set_ior_L1696_fn [a_self, a_other] h = s_8.1)))

theorem c_Objects_setobject_c_set_ior_L1696_thm : c_Objects_setobject_c_set_ior_L1696_spec := by unfold c_Objects_setobject_c_set_ior_L1696_spec c_Objects_setobject_c_set_ior_L1696_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1802-1826` (`set_intersection_multi_impl`). -/
def c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn (fuel : Nat) : CFunc :=
  { name := "set_intersection_multi_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 1802
    lineEnd := 1826
    params := ["so", "others", "others_length"]
    body := (.seq (.ifElse (.binop .eq (.var "others_length") (.int 0)) (.ret (.call "set_copy" [(.var "so"), (.int 0)])) .nop) (.seq (.callAssign "result" "_Py_NewRef" [(.var "so")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "others_length")) (.seq (.seq (.assignLocal "other" (.index (.var "others") (.var "i"))) (.seq (.callAssign "newresult" "set_intersection" [(.var "result"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "newresult") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "newresult")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")])))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "result"))))) }

def c_Objects_setobject_c_set_intersection_multi_impl_L1802_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (o_others : Nat) (a_others_length : CVal),
    (let s_1 := defaultCEnv "set_copy" [a_so, (CVal.int 0)] h; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_so] h; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_so] h; let s_2 := defaultCEnv "set_intersection" [s_1.1, (s_1.2.arr o_others 0)] s_1.2; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_so] h; let s_2 := defaultCEnv "set_intersection" [s_1.1, (s_1.2.arr o_others 0)] s_1.2; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_1.1)))

theorem c_Objects_setobject_c_set_intersection_multi_impl_L1802_thm : c_Objects_setobject_c_set_intersection_multi_impl_L1802_spec := by unfold c_Objects_setobject_c_set_intersection_multi_impl_L1802_spec c_Objects_setobject_c_set_intersection_multi_impl_L1802_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1867-1879` (`set_and`). -/
def c_Objects_setobject_c_set_and_L1867_fn : CFunc :=
  { name := "set_and"
    pyFile := "Objects/setobject.c"
    lineStart := 1867
    lineEnd := 1879
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.seq (.callAssign "rv" "set_intersection" [(.var "so"), (.var "other")]) (.ret (.var "rv"))))) }

def c_Objects_setobject_c_set_and_L1867_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_and_L1867_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; let s_13 := defaultCEnv "set_intersection" [a_self, a_other] s_12.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_and_L1867_fn [a_self, a_other] h = s_13.1)))

theorem c_Objects_setobject_c_set_and_L1867_thm : c_Objects_setobject_c_set_and_L1867_spec := by unfold c_Objects_setobject_c_set_and_L1867_spec c_Objects_setobject_c_set_and_L1867_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:1882-1898` (`set_iand`). -/
def c_Objects_setobject_c_set_iand_L1882_fn : CFunc :=
  { name := "set_iand"
    pyFile := "Objects/setobject.c"
    lineStart := 1882
    lineEnd := 1898
    params := ["self", "other"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.seq (.callAssign "result" "set_intersection_update" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.call "_Py_NewRef" [(.var "so")]))))))) }

def c_Objects_setobject_c_set_iand_L1882_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_iand_L1882_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_intersection_update" [a_self, a_other] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_iand_L1882_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_intersection_update" [a_self, a_other] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [s_7.1] s_7.2; let s_9 := defaultCEnv "_Py_NewRef" [a_self] s_8.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_iand_L1882_fn [a_self, a_other] h = s_9.1)))

theorem c_Objects_setobject_c_set_iand_L1882_thm : c_Objects_setobject_c_set_iand_L1882_spec := by unfold c_Objects_setobject_c_set_iand_L1882_spec c_Objects_setobject_c_set_iand_L1882_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2040-2057` (`set_difference_update_impl`). -/
def c_Objects_setobject_c_set_difference_update_impl_L2040_fn (fuel : Nat) : CFunc :=
  { name := "set_difference_update_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2040
    lineEnd := 2057
    params := ["so", "others", "others_length"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "others_length")) (.seq (.seq (.assignLocal "other" (.index (.var "others") (.var "i"))) (.seq (.callAssign "rv" "set_difference_update_internal" [(.var "so"), (.var "other")]) (.ifElse (.var "rv") (.ret (.int 0)) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_setobject_c_set_difference_update_impl_L2040_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (o_others : Nat) (a_others_length : CVal),
    (((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_difference_update_impl_L2040_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "set_difference_update_internal" [a_so, (h.arr o_others 0)] h; (((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → (s_1.1).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_update_impl_L2040_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_difference_update_internal" [a_so, (h.arr o_others 0)] h; (((evalBinOp .lt (CVal.int 0) a_others_length)).truthy = true → (s_1.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_difference_update_impl_L2040_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_setobject_c_set_difference_update_impl_L2040_thm : c_Objects_setobject_c_set_difference_update_impl_L2040_spec := by unfold c_Objects_setobject_c_set_difference_update_impl_L2040_spec c_Objects_setobject_c_set_difference_update_impl_L2040_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2159-2190` (`set_difference_multi_impl`). -/
def c_Objects_setobject_c_set_difference_multi_impl_L2159_fn (fuel : Nat) : CFunc :=
  { name := "set_difference_multi_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2159
    lineEnd := 2190
    params := ["so", "others", "others_length"]
    body := (.seq (.ifElse (.binop .eq (.var "others_length") (.int 0)) (.ret (.call "set_copy" [(.var "so"), (.int 0)])) .nop) (.seq (.assignLocal "other" (.index (.var "others") (.int 0))) (.seq (.callAssign "result" "set_difference_untracked" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.var "others_length")) (.seq (.seq (.assignLocal "other" (.index (.var "others") (.var "i"))) (.seq (.callAssign "rv" "set_difference_update_internal" [(.var "result"), (.var "other")]) (.ifElse (.var "rv") (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 2188), (.var "result")])) (.ret (.var "result")))))))) }

def c_Objects_setobject_c_set_difference_multi_impl_L2159_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (o_others : Nat) (a_others_length : CVal),
    (let s_1 := defaultCEnv "set_copy" [a_so, (CVal.int 0)] h; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_multi_impl_L2159_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "set_difference_untracked" [a_so, (h.arr o_others 0)] h; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_multi_impl_L2159_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_difference_untracked" [a_so, (h.arr o_others 0)] h; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 1) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_difference_multi_impl_L2159_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "set_difference_untracked" [a_so, (h.arr o_others 0)] h; let s_2 := defaultCEnv "set_difference_update_internal" [s_1.1, (s_1.2.arr o_others 1)] s_1.2; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 1) a_others_length)).truthy = true → (s_2.1).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_difference_multi_impl_L2159_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_difference_untracked" [a_so, (h.arr o_others 0)] h; let s_2 := defaultCEnv "set_difference_update_internal" [s_1.1, (s_1.2.arr o_others 1)] s_1.2; (((evalBinOp .eq a_others_length (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 1) a_others_length)).truthy = true → (s_2.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 1)) a_others_length)).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_difference_multi_impl_L2159_fn (fuel + 2)) [a_so, (CVal.ptr o_others), a_others_length] h = s_1.1)))

theorem c_Objects_setobject_c_set_difference_multi_impl_L2159_thm : c_Objects_setobject_c_set_difference_multi_impl_L2159_spec := by unfold c_Objects_setobject_c_set_difference_multi_impl_L2159_spec c_Objects_setobject_c_set_difference_multi_impl_L2159_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2193-2207` (`set_sub`). -/
def c_Objects_setobject_c_set_sub_L2193_fn : CFunc :=
  { name := "set_sub"
    pyFile := "Objects/setobject.c"
    lineStart := 2193
    lineEnd := 2207
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.seq (.callAssign "rv" "set_difference_untracked" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .ne (.var "rv") (.int 0)) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 2204), (.var "rv")])) .nop) (.ret (.var "rv")))))) }

def c_Objects_setobject_c_set_sub_L2193_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_sub_L2193_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; let s_13 := defaultCEnv "set_difference_untracked" [a_self, a_other] s_12.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = false → ((evalBinOp .ne s_13.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_sub_L2193_fn [a_self, a_other] h = s_13.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; let s_13 := defaultCEnv "set_difference_untracked" [a_self, a_other] s_12.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = false → ((evalBinOp .ne s_13.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_sub_L2193_fn [a_self, a_other] h = s_13.1)))

theorem c_Objects_setobject_c_set_sub_L2193_thm : c_Objects_setobject_c_set_sub_L2193_spec := by unfold c_Objects_setobject_c_set_sub_L2193_spec c_Objects_setobject_c_set_sub_L2193_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2210-2224` (`set_isub`). -/
def c_Objects_setobject_c_set_isub_L2210_fn : CFunc :=
  { name := "set_isub"
    pyFile := "Objects/setobject.c"
    lineStart := 2210
    lineEnd := 2224
    params := ["self", "other"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.seq (.callAssign "rv" "set_difference_update_internal" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "so")])))))) }

def c_Objects_setobject_c_set_isub_L2210_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_isub_L2210_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_difference_update_internal" [a_self, a_other] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_isub_L2210_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_difference_update_internal" [a_self, a_other] s_6.2; let s_8 := defaultCEnv "_Py_NewRef" [a_self] s_7.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_isub_L2210_fn [a_self, a_other] h = s_8.1)))

theorem c_Objects_setobject_c_set_isub_L2210_thm : c_Objects_setobject_c_set_isub_L2210_spec := by unfold c_Objects_setobject_c_set_isub_L2210_spec c_Objects_setobject_c_set_isub_L2210_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2227-2255` (`set_symmetric_difference_update_dict`). -/
def c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn (fuel : Nat) : CFunc :=
  { name := "set_symmetric_difference_update_dict"
    pyFile := "Objects/setobject.c"
    lineStart := 2227
    lineEnd := 2255
    params := ["so", "other"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "_PyDict_Next" [(.var "other"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value")), (.unop .addr (.var "hash"))]) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.callAssign "rv" "set_discard_entry" [(.var "so"), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) (.ifElse (.call "set_add_entry" [(.var "so"), (.var "key"), (.var "hash")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.exprStmt (.call "Py_DECREF" [(.var "key")]))))))) (.ret (.int 0)))) }

def c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn (fuel + 2)) [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "Py_INCREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "set_discard_entry" [a_so, CVal.null, CVal.null] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn (fuel + 2)) [a_so, a_other] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "Py_INCREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "set_discard_entry" [a_so, CVal.null, CVal.null] s_2.2; let s_4 := defaultCEnv "set_add_entry" [a_so, CVal.null, CVal.null] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (callCFuncRet (c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn (fuel + 2)) [a_so, a_other] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "Py_INCREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "set_discard_entry" [a_so, CVal.null, CVal.null] s_2.2; let s_4 := defaultCEnv "set_add_entry" [a_so, CVal.null, CVal.null] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [CVal.null] s_4.2; let s_6 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_5.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = false → (s_6.1).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn (fuel + 2)) [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "Py_INCREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "set_discard_entry" [a_so, CVal.null, CVal.null] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PyDict_Next" [a_other, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn (fuel + 2)) [a_so, a_other] h = (CVal.int 0))))

theorem c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_thm : c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_spec := by unfold c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_spec c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2348-2366` (`set_symmetric_difference_impl`). -/
def c_Objects_setobject_c_set_symmetric_difference_impl_L2348_fn : CFunc :=
  { name := "set_symmetric_difference_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2348
    lineEnd := 2366
    params := ["so", "other"]
    body := (.seq (.callAssign "result" "make_new_set_basetype_untracked" [(.call "_Py_TYPE_impl" [(.var "so")]), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "set_update_lock_held" [(.var "result"), (.var "other")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "set_symmetric_difference_update_set" [(.var "result"), (.var "so")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 2364), (.var "result")])) (.ret (.var "result"))))))) }

def c_Objects_setobject_c_set_symmetric_difference_impl_L2348_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_impl_L2348_fn [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "set_update_lock_held" [s_2.1, a_other] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_impl_L2348_fn [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "set_update_lock_held" [s_2.1, a_other] s_2.2; let s_4 := defaultCEnv "set_symmetric_difference_update_set" [s_2.1, a_so] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_impl_L2348_fn [a_so, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_so] h; let s_2 := defaultCEnv "make_new_set_basetype_untracked" [s_1.1, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "set_update_lock_held" [s_2.1, a_other] s_2.2; let s_4 := defaultCEnv "set_symmetric_difference_update_set" [s_2.1, a_so] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_symmetric_difference_impl_L2348_fn [a_so, a_other] h = s_2.1)))

theorem c_Objects_setobject_c_set_symmetric_difference_impl_L2348_thm : c_Objects_setobject_c_set_symmetric_difference_impl_L2348_spec := by unfold c_Objects_setobject_c_set_symmetric_difference_impl_L2348_spec c_Objects_setobject_c_set_symmetric_difference_impl_L2348_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2369-2375` (`set_xor`). -/
def c_Objects_setobject_c_set_xor_L2369_fn : CFunc :=
  { name := "set_xor"
    pyFile := "Objects/setobject.c"
    lineStart := 2369
    lineEnd := 2375
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "self")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))])))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.ret (.call "set_symmetric_difference" [(.var "so"), (.var "other")])))) }

def c_Objects_setobject_c_set_xor_L2369_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_xor_L2369_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "_Py_TYPE_impl" [a_other] s_8.2; let s_10 := defaultCEnv "PyType_IsSubtype" [s_9.1, (evalUnOp .addr CVal.null)] s_9.2; let s_11 := defaultCEnv "_Py_TYPE_impl" [a_other] s_10.2; let s_12 := defaultCEnv "PyType_IsSubtype" [s_11.1, (evalUnOp .addr CVal.null)] s_11.2; let s_13 := defaultCEnv "set_symmetric_difference" [a_self, a_other] s_12.2; (((evalBinOp .or (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1)) (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_7.1 s_8.1) s_10.1) s_12.1)))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_xor_L2369_fn [a_self, a_other] h = s_13.1)))

theorem c_Objects_setobject_c_set_xor_L2369_thm : c_Objects_setobject_c_set_xor_L2369_spec := by unfold c_Objects_setobject_c_set_xor_L2369_spec c_Objects_setobject_c_set_xor_L2369_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2378-2391` (`set_ixor`). -/
def c_Objects_setobject_c_set_ixor_L2378_fn : CFunc :=
  { name := "set_ixor"
    pyFile := "Objects/setobject.c"
    lineStart := 2378
    lineEnd := 2391
    params := ["self", "other"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "other")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "so" (.var "self")) (.seq (.callAssign "result" "set_symmetric_difference_update" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.call "_Py_NewRef" [(.var "so")]))))))) }

def c_Objects_setobject_c_set_ixor_L2378_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_ixor_L2378_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_symmetric_difference_update" [a_self, a_other] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_ixor_L2378_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_other] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_other] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_symmetric_difference_update" [a_self, a_other] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [s_7.1] s_7.2; let s_9 := defaultCEnv "_Py_NewRef" [a_self] s_8.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_ixor_L2378_fn [a_self, a_other] h = s_9.1)))

theorem c_Objects_setobject_c_set_ixor_L2378_thm : c_Objects_setobject_c_set_ixor_L2378_spec := by unfold c_Objects_setobject_c_set_ixor_L2378_spec c_Objects_setobject_c_set_ixor_L2378_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2681-2700` (`set_discard_impl`). -/
def c_Objects_setobject_c_set_discard_impl_L2681_fn : CFunc :=
  { name := "set_discard_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2681
    lineEnd := 2700
    params := ["so", "key"]
    body := (.seq (.callAssign "rv" "set_discard_key" [(.var "so"), (.var "key")]) (.seq (.ifElse (.binop .lt (.var "rv") (.int 0)) (.seq (.ifElse (.binop .or (.unop .not (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "key"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "key")]), (.unop .addr (.var "PySet_Type"))]))) (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "hash" "frozenset_hash_impl" [(.var "key")]) (.seq (.callAssign "rv" "set_discard_entry" [(.var "so"), (.var "key"), (.var "hash")]) (.ifElse (.binop .lt (.var "rv") (.int 0)) (.ret (.int 0)) .nop))))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Objects_setobject_c_set_discard_impl_L2681_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_key, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_key] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalUnOp .not (evalBinOp .or s_2.1 s_4.1)) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_discard_impl_L2681_fn [a_so, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_key, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_key] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_4.2; let s_6 := defaultCEnv "frozenset_hash_impl" [a_key] (s_5.2.setExc none); let s_7 := defaultCEnv "set_discard_entry" [a_so, a_key, s_6.1] s_6.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalUnOp .not (evalBinOp .or s_2.1 s_4.1)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_setobject_c_set_discard_impl_L2681_fn [a_so, a_key] h).exc = none ∧ callCFuncRet c_Objects_setobject_c_set_discard_impl_L2681_fn [a_so, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_key, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_key] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_4.2; let s_6 := defaultCEnv "frozenset_hash_impl" [a_key] (s_5.2.setExc none); let s_7 := defaultCEnv "set_discard_entry" [a_so, a_key, s_6.1] s_6.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalUnOp .not (evalBinOp .or s_2.1 s_4.1)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_setobject_c_set_discard_impl_L2681_fn [a_so, a_key] h).exc = none ∧ callCFuncRet c_Objects_setobject_c_set_discard_impl_L2681_fn [a_so, a_key] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "set_discard_key" [a_so, a_key] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_discard_impl_L2681_fn [a_so, a_key] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_setobject_c_set_discard_impl_L2681_thm : c_Objects_setobject_c_set_discard_impl_L2681_spec := by unfold c_Objects_setobject_c_set_discard_impl_L2681_spec c_Objects_setobject_c_set_discard_impl_L2681_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:2782-2801` (`set_vectorcall`). -/
def c_Objects_setobject_c_set_vectorcall_L2782_fn : CFunc :=
  { name := "set_vectorcall"
    pyFile := "Objects/setobject.c"
    lineStart := 2782
    lineEnd := 2801
    params := ["type", "args", "nargsf", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwnames") (.int 0)) (.call "_PyArg_NoKwnames" [(.str "set"), (.var "kwnames")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 0) (.var "nargs")) (.binop .le (.var "nargs") (.int 1))) (.call "_PyArg_CheckPositional" [(.str "set"), (.var "nargs"), (.int 0), (.int 1)]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "nargs") (.ret (.call "make_new_set" [(.var "type"), (.index (.var "args") (.int 0))])) .nop) (.ret (.call "make_new_set" [(.var "type"), (.int 0)]))))))) }

def c_Objects_setobject_c_set_vectorcall_L2782_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "set"), a_kwnames] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_vectorcall_L2782_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "set"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "set"), s_2.1, (CVal.int 0), (CVal.int 1)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_vectorcall_L2782_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "set"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "set"), s_2.1, (CVal.int 0), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "make_new_set" [a_type, (s_3.2.arr o_args 0)] s_3.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_setobject_c_set_vectorcall_L2782_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "set"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "set"), s_2.1, (CVal.int 0), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "make_new_set" [a_type, (CVal.int 0)] s_3.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 0) s_2.1) (evalBinOp .le s_2.1 (CVal.int 1))) s_3.1))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Objects_setobject_c_set_vectorcall_L2782_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_4.1)))

theorem c_Objects_setobject_c_set_vectorcall_L2782_thm : c_Objects_setobject_c_set_vectorcall_L2782_spec := by unfold c_Objects_setobject_c_set_vectorcall_L2782_spec c_Objects_setobject_c_set_vectorcall_L2782_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:3039-3046` (`PySet_Size`). -/
def c_Objects_setobject_c_PySet_Size_L3039_fn : CFunc :=
  { name := "PySet_Size"
    pyFile := "Objects/setobject.c"
    lineStart := 3039
    lineEnd := 3046
    params := ["anyset"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "anyset")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "anyset")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3042)])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "set_len" [(.var "anyset")]))) }

def c_Objects_setobject_c_PySet_Size_L3039_spec : Prop :=
  ∀ (h : CHeap) (a_anyset : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Size_L3039_fn [a_anyset] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_len" [a_anyset] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Size_L3039_fn [a_anyset] h = s_7.1)))

theorem c_Objects_setobject_c_PySet_Size_L3039_thm : c_Objects_setobject_c_PySet_Size_L3039_spec := by unfold c_Objects_setobject_c_PySet_Size_L3039_spec c_Objects_setobject_c_PySet_Size_L3039_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:3066-3080` (`PySet_Contains`). -/
def c_Objects_setobject_c_PySet_Contains_L3066_fn : CFunc :=
  { name := "PySet_Contains"
    pyFile := "Objects/setobject.c"
    lineStart := 3066
    lineEnd := 3080
    params := ["anyset", "key"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "anyset")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "anyset")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3069)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "so" (.var "anyset")) (.seq (.callAssign "hash" "_PyObject_HashFast" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "set_unhashable_type" [(.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "set_contains_entry" [(.var "so"), (.var "key"), (.var "hash")])))))) }

def c_Objects_setobject_c_PySet_Contains_L3066_spec : Prop :=
  ∀ (h : CHeap) (a_anyset : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Contains_L3066_fn [a_anyset, a_key] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyObject_HashFast" [a_key] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Contains_L3066_fn [a_anyset, a_key] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyObject_HashFast" [a_key] s_6.2; let s_8 := defaultCEnv "set_contains_entry" [a_anyset, a_key, s_7.1] s_7.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Contains_L3066_fn [a_anyset, a_key] h = s_8.1)))

theorem c_Objects_setobject_c_PySet_Contains_L3066_thm : c_Objects_setobject_c_PySet_Contains_L3066_spec := by unfold c_Objects_setobject_c_PySet_Contains_L3066_spec c_Objects_setobject_c_PySet_Contains_L3066_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:3098-3123` (`PySet_Add`). -/
def c_Objects_setobject_c_PySet_Add_L3098_fn : CFunc :=
  { name := "PySet_Add"
    pyFile := "Objects/setobject.c"
    lineStart := 3098
    lineEnd := 3123
    params := ["anyset", "key"]
    body := (.seq (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PySet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "anyset")]), (.unop .addr (.var "PySet_Type"))])) (.seq (.callAssign "rv" "set_add_key" [(.var "anyset"), (.var "key")]) (.ret (.var "rv"))) .nop) (.seq (.ifElse (.binop .and (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "anyset")]), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "_PyObject_IsUniquelyReferenced" [(.var "anyset")])) (.seq (.ifElse (.binop .and (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "anyset"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.unop .not (.call "PyObject_GC_IsTracked" [(.var "anyset")]))) (.call "PyObject_GC_IsTracked" [(.var "key")])) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3116), (.var "anyset")])) .nop) (.ret (.call "set_add_key" [(.var "anyset"), (.var "key")]))) .nop) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3121)])) (.ret (.unop .neg (.int 1)))))) }

def c_Objects_setobject_c_PySet_Add_L3098_spec : Prop :=
  ∀ (h : CHeap) (a_anyset : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_1.2; let s_3 := defaultCEnv "PyType_IsSubtype" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "set_add_key" [a_anyset, a_key] s_3.2; (((evalBinOp .or s_1.1 s_3.1)).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Add_L3098_fn [a_anyset, a_key] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_1.2; let s_3 := defaultCEnv "PyType_IsSubtype" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyObject_IsUniquelyReferenced" [a_anyset] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "PyObject_GC_IsTracked" [a_anyset] s_8.2; let s_10 := defaultCEnv "PyObject_GC_IsTracked" [a_key] s_9.2; let s_11 := defaultCEnv "_PyObject_GC_TRACK" [(CVal.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (CVal.int 3116), a_anyset] s_10.2; let s_12 := defaultCEnv "set_add_key" [a_anyset, a_key] s_11.2; (((evalBinOp .or s_1.1 s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .or s_4.1 s_6.1) s_7.1)).truthy = true → ((evalBinOp .and (evalBinOp .and s_8.1 (evalUnOp .not s_9.1)) s_10.1)).truthy = true → (callCFuncRet c_Objects_setobject_c_PySet_Add_L3098_fn [a_anyset, a_key] h = s_12.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_1.2; let s_3 := defaultCEnv "PyType_IsSubtype" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyObject_IsUniquelyReferenced" [a_anyset] s_6.2; let s_8 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "PyObject_GC_IsTracked" [a_anyset] s_8.2; let s_10 := defaultCEnv "PyObject_GC_IsTracked" [a_key] s_9.2; let s_11 := defaultCEnv "set_add_key" [a_anyset, a_key] s_10.2; (((evalBinOp .or s_1.1 s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .or s_4.1 s_6.1) s_7.1)).truthy = true → ((evalBinOp .and (evalBinOp .and s_8.1 (evalUnOp .not s_9.1)) s_10.1)).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Add_L3098_fn [a_anyset, a_key] h = s_11.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_1.2; let s_3 := defaultCEnv "PyType_IsSubtype" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_anyset, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_anyset] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyObject_IsUniquelyReferenced" [a_anyset] s_6.2; (((evalBinOp .or s_1.1 s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .or s_4.1 s_6.1) s_7.1)).truthy = false → (callCFuncRet c_Objects_setobject_c_PySet_Add_L3098_fn [a_anyset, a_key] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_setobject_c_PySet_Add_L3098_thm : c_Objects_setobject_c_PySet_Add_L3098_spec := by unfold c_Objects_setobject_c_PySet_Add_L3098_spec c_Objects_setobject_c_PySet_Add_L3098_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:3126-3139` (`_PySet_NextEntry`). -/
def c_Objects_setobject_c__PySet_NextEntry_L3126_fn : CFunc :=
  { name := "_PySet_NextEntry"
    pyFile := "Objects/setobject.c"
    lineStart := 3126
    lineEnd := 3139
    params := ["set", "pos", "key", "hash"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3131)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.call "set_next" [(.var "set"), (.var "pos"), (.unop .addr (.var "entry"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.field (.var "entry") "key")) (.seq (.exprStmt (.field (.var "entry") "hash")) (.ret (.int 1)))))) }

def c_Objects_setobject_c__PySet_NextEntry_L3126_spec : Prop :=
  ∀ (h : CHeap) (a_set : CVal) (a_pos : CVal) (a_key : CVal) (a_hash : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_set] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_set] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c__PySet_NextEntry_L3126_fn [a_set, a_pos, a_key, a_hash] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_set] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_set] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_next" [a_set, a_pos, (evalUnOp .addr CVal.null)] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c__PySet_NextEntry_L3126_fn [a_set, a_pos, a_key, a_hash] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_set] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_set] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_next" [a_set, a_pos, (evalUnOp .addr CVal.null)] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c__PySet_NextEntry_L3126_fn [a_set, a_pos, a_key, a_hash] h = (CVal.int 1))))

theorem c_Objects_setobject_c__PySet_NextEntry_L3126_thm : c_Objects_setobject_c__PySet_NextEntry_L3126_spec := by unfold c_Objects_setobject_c__PySet_NextEntry_L3126_spec c_Objects_setobject_c__PySet_NextEntry_L3126_fn; c_wp_loop

/-- Mirror of `Objects/setobject.c:3142-3156` (`_PySet_NextEntryRef`). -/
def c_Objects_setobject_c__PySet_NextEntryRef_L3142_fn : CFunc :=
  { name := "_PySet_NextEntryRef"
    pyFile := "Objects/setobject.c"
    lineStart := 3142
    lineEnd := 3156
    params := ["set", "pos", "key", "hash"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "set"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PySet_Type"))])) (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "set")]), (.unop .addr (.var "PyFrozenSet_Type"))]))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/setobject.c"), (.int 3147)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.call "set_next" [(.var "set"), (.var "pos"), (.unop .addr (.var "entry"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_NewRef" [(.field (.var "entry") "key")])) (.seq (.exprStmt (.field (.var "entry") "hash")) (.ret (.int 1)))))) }

def c_Objects_setobject_c__PySet_NextEntryRef_L3142_spec : Prop :=
  ∀ (h : CHeap) (a_set : CVal) (a_pos : CVal) (a_key : CVal) (a_hash : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_set] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_set] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = true → (callCFuncRet c_Objects_setobject_c__PySet_NextEntryRef_L3142_fn [a_set, a_pos, a_key, a_hash] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_set] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_set] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_next" [a_set, a_pos, (evalUnOp .addr CVal.null)] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c__PySet_NextEntryRef_L3142_fn [a_set, a_pos, a_key, a_hash] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_set, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_set] s_2.2; let s_4 := defaultCEnv "PyType_IsSubtype" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_set] s_4.2; let s_6 := defaultCEnv "PyType_IsSubtype" [s_5.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "set_next" [a_set, a_pos, (evalUnOp .addr CVal.null)] s_6.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_4.1) s_6.1))).truthy = false → ((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c__PySet_NextEntryRef_L3142_fn [a_set, a_pos, a_key, a_hash] h = (CVal.int 1))))

theorem c_Objects_setobject_c__PySet_NextEntryRef_L3142_thm : c_Objects_setobject_c__PySet_NextEntryRef_L3142_spec := by unfold c_Objects_setobject_c__PySet_NextEntryRef_L3142_spec c_Objects_setobject_c__PySet_NextEntryRef_L3142_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2215-2223` (`float_compactlong_guard`). -/
def c_Python_specialize_c_float_compactlong_guard_L2215_fn : CFunc :=
  { name := "float_compactlong_guard"
    pyFile := "Python/specialize.c"
    lineStart := 2215
    lineEnd := 2223
    params := ["lhs", "rhs"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.unop .not (.call "__builtin_isnan" [(.call "PyFloat_AS_DOUBLE" [(.var "lhs")])]))) (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyLong_Type"))])) (.call "_PyLong_IsCompact" [(.var "rhs")]))) }

def c_Python_specialize_c_float_compactlong_guard_L2215_spec : Prop :=
  ∀ (h : CHeap) (o_lhs : Nat) (o_rhs : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_lhs), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyFloat_AS_DOUBLE" [(CVal.ptr o_lhs)] s_1.2; let s_3 := defaultCEnv "__builtin_isnan" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_rhs), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_rhs)] s_4.2; (callCFuncRet c_Python_specialize_c_float_compactlong_guard_L2215_fn [(CVal.ptr o_lhs), (CVal.ptr o_rhs)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 (evalUnOp .not s_3.1)) s_4.1) s_5.1)))

theorem c_Python_specialize_c_float_compactlong_guard_L2215_thm : c_Python_specialize_c_float_compactlong_guard_L2215_spec := by unfold c_Python_specialize_c_float_compactlong_guard_L2215_spec c_Python_specialize_c_float_compactlong_guard_L2215_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-specialize-c-unspecialize-L377"
    pyFile := "Python/specialize.c"
    pyFns := ["unspecialize"]
    statement := "unspecialize satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/specialize.c:377-390"
    status := .proven
    prop := ``c_Python_specialize_c_unspecialize_L377_spec
    thm := some ``c_Python_specialize_c_unspecialize_L377_thm },
  { id := "c-wp-Python-specialize-c-specialize-module-load-attr-lock-held-L412"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_module_load_attr_lock_held"]
    statement := "specialize_module_load_attr_lock_held satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/specialize.c:412-446"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_spec
    thm := some ``c_Python_specialize_c_specialize_module_load_attr_lock_held_L412_thm },
  { id := "c-wp-Python-specialize-c-specialize-dict-access-hint-L663"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_dict_access_hint"]
    statement := "specialize_dict_access_hint satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:663-692"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_dict_access_hint_L663_spec
    thm := some ``c_Python_specialize_c_specialize_dict_access_hint_L663_thm },
  { id := "c-wp-Python-specialize-c-instance-has-key-L759"
    pyFile := "Python/specialize.c"
    pyFns := ["instance_has_key"]
    statement := "instance_has_key satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/specialize.c:759-785"
    status := .proven
    prop := ``c_Python_specialize_c_instance_has_key_L759_spec
    thm := some ``c_Python_specialize_c_instance_has_key_L759_thm },
  { id := "c-wp-Python-specialize-c-specialize-instance-load-attr-L980"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_instance_load_attr"]
    statement := "specialize_instance_load_attr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:980-992"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_instance_load_attr_L980_spec
    thm := some ``c_Python_specialize_c_specialize_instance_load_attr_L980_thm },
  { id := "c-wp-Python-specialize-c-get-init-for-simple-managed-python-class-L1626"
    pyFile := "Python/specialize.c"
    pyFns := ["get_init_for_simple_managed_python_class"]
    statement := "get_init_for_simple_managed_python_class satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/specialize.c:1626-1652"
    status := .proven
    prop := ``c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_spec
    thm := some ``c_Python_specialize_c_get_init_for_simple_managed_python_class_L1626_thm },
  { id := "c-wp-Python-specialize-c-specialize-py-call-kw-L1797"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_py_call_kw"]
    statement := "specialize_py_call_kw satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/specialize.c:1797-1824"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_py_call_kw_L1797_spec
    thm := some ``c_Python_specialize_c_specialize_py_call_kw_L1797_thm },
  { id := "c-wp-Objects-setobject-c-setiter-reduce-L1070"
    pyFile := "Objects/setobject.c"
    pyFns := ["setiter_reduce"]
    statement := "setiter_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1070-1085"
    status := .proven
    prop := ``c_Objects_setobject_c_setiter_reduce_L1070_spec
    thm := some ``c_Objects_setobject_c_setiter_reduce_L1070_thm },
  { id := "c-wp-Objects-setobject-c-set-update-lock-held-L1247"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_update_lock_held"]
    statement := "set_update_lock_held satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:1247-1256"
    status := .proven
    prop := ``c_Objects_setobject_c_set_update_lock_held_L1247_spec
    thm := some ``c_Objects_setobject_c_set_update_lock_held_L1247_thm },
  { id := "c-wp-Objects-setobject-c-set-update-local-L1260"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_update_local"]
    statement := "set_update_local satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:1260-1281"
    status := .proven
    prop := ``c_Objects_setobject_c_set_update_local_L1260_spec
    thm := some ``c_Objects_setobject_c_set_update_local_L1260_thm },
  { id := "c-wp-Objects-setobject-c-set-update-impl-L1328"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_update_impl"]
    statement := "set_update_impl satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/setobject.c:1328-1340"
    status := .proven
    prop := ``c_Objects_setobject_c_set_update_impl_L1328_spec
    thm := some ``c_Objects_setobject_c_set_update_impl_L1328_thm },
  { id := "c-wp-Objects-setobject-c-make-new-set-untracked-L1351"
    pyFile := "Objects/setobject.c"
    pyFns := ["make_new_set_untracked"]
    statement := "make_new_set_untracked satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:1351-1376"
    status := .proven
    prop := ``c_Objects_setobject_c_make_new_set_untracked_L1351_spec
    thm := some ``c_Objects_setobject_c_make_new_set_untracked_L1351_thm },
  { id := "c-wp-Objects-setobject-c-PyFrozenSet-MaybeUntrack-L1412"
    pyFile := "Objects/setobject.c"
    pyFns := ["_PyFrozenSet_MaybeUntrack"]
    statement := "_PyFrozenSet_MaybeUntrack satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/setobject.c:1412-1428"
    status := .proven
    prop := ``c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_spec
    thm := some ``c_Objects_setobject_c__PyFrozenSet_MaybeUntrack_L1412_thm },
  { id := "c-wp-Objects-setobject-c-frozenset-vectorcall-L1467"
    pyFile := "Objects/setobject.c"
    pyFns := ["frozenset_vectorcall"]
    statement := "frozenset_vectorcall satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:1467-1481"
    status := .proven
    prop := ``c_Objects_setobject_c_frozenset_vectorcall_L1467_spec
    thm := some ``c_Objects_setobject_c_frozenset_vectorcall_L1467_thm },
  { id := "c-wp-Objects-setobject-c-set-union-impl-L1647"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_union_impl"]
    statement := "set_union_impl satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/setobject.c:1647-1671"
    status := .proven
    prop := ``c_Objects_setobject_c_set_union_impl_L1647_spec
    thm := some ``c_Objects_setobject_c_set_union_impl_L1647_thm },
  { id := "c-wp-Objects-setobject-c-set-ior-L1696"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_ior"]
    statement := "set_ior satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:1696-1706"
    status := .proven
    prop := ``c_Objects_setobject_c_set_ior_L1696_spec
    thm := some ``c_Objects_setobject_c_set_ior_L1696_thm },
  { id := "c-wp-Objects-setobject-c-set-intersection-multi-impl-L1802"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_intersection_multi_impl"]
    statement := "set_intersection_multi_impl satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/setobject.c:1802-1826"
    status := .proven
    prop := ``c_Objects_setobject_c_set_intersection_multi_impl_L1802_spec
    thm := some ``c_Objects_setobject_c_set_intersection_multi_impl_L1802_thm },
  { id := "c-wp-Objects-setobject-c-set-and-L1867"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_and"]
    statement := "set_and satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1867-1879"
    status := .proven
    prop := ``c_Objects_setobject_c_set_and_L1867_spec
    thm := some ``c_Objects_setobject_c_set_and_L1867_thm },
  { id := "c-wp-Objects-setobject-c-set-iand-L1882"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_iand"]
    statement := "set_iand satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:1882-1898"
    status := .proven
    prop := ``c_Objects_setobject_c_set_iand_L1882_spec
    thm := some ``c_Objects_setobject_c_set_iand_L1882_thm },
  { id := "c-wp-Objects-setobject-c-set-difference-update-impl-L2040"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_difference_update_impl"]
    statement := "set_difference_update_impl satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/setobject.c:2040-2057"
    status := .proven
    prop := ``c_Objects_setobject_c_set_difference_update_impl_L2040_spec
    thm := some ``c_Objects_setobject_c_set_difference_update_impl_L2040_thm },
  { id := "c-wp-Objects-setobject-c-set-difference-multi-impl-L2159"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_difference_multi_impl"]
    statement := "set_difference_multi_impl satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/setobject.c:2159-2190"
    status := .proven
    prop := ``c_Objects_setobject_c_set_difference_multi_impl_L2159_spec
    thm := some ``c_Objects_setobject_c_set_difference_multi_impl_L2159_thm },
  { id := "c-wp-Objects-setobject-c-set-sub-L2193"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_sub"]
    statement := "set_sub satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:2193-2207"
    status := .proven
    prop := ``c_Objects_setobject_c_set_sub_L2193_spec
    thm := some ``c_Objects_setobject_c_set_sub_L2193_thm },
  { id := "c-wp-Objects-setobject-c-set-isub-L2210"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_isub"]
    statement := "set_isub satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:2210-2224"
    status := .proven
    prop := ``c_Objects_setobject_c_set_isub_L2210_spec
    thm := some ``c_Objects_setobject_c_set_isub_L2210_thm },
  { id := "c-wp-Objects-setobject-c-set-symmetric-difference-update-dict-L2227"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_symmetric_difference_update_dict"]
    statement := "set_symmetric_difference_update_dict satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/setobject.c:2227-2255"
    status := .proven
    prop := ``c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_spec
    thm := some ``c_Objects_setobject_c_set_symmetric_difference_update_dict_L2227_thm },
  { id := "c-wp-Objects-setobject-c-set-symmetric-difference-impl-L2348"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_symmetric_difference_impl"]
    statement := "set_symmetric_difference_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:2348-2366"
    status := .proven
    prop := ``c_Objects_setobject_c_set_symmetric_difference_impl_L2348_spec
    thm := some ``c_Objects_setobject_c_set_symmetric_difference_impl_L2348_thm },
  { id := "c-wp-Objects-setobject-c-set-xor-L2369"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_xor"]
    statement := "set_xor satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:2369-2375"
    status := .proven
    prop := ``c_Objects_setobject_c_set_xor_L2369_spec
    thm := some ``c_Objects_setobject_c_set_xor_L2369_thm },
  { id := "c-wp-Objects-setobject-c-set-ixor-L2378"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_ixor"]
    statement := "set_ixor satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:2378-2391"
    status := .proven
    prop := ``c_Objects_setobject_c_set_ixor_L2378_spec
    thm := some ``c_Objects_setobject_c_set_ixor_L2378_thm },
  { id := "c-wp-Objects-setobject-c-set-discard-impl-L2681"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_discard_impl"]
    statement := "set_discard_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:2681-2700"
    status := .proven
    prop := ``c_Objects_setobject_c_set_discard_impl_L2681_spec
    thm := some ``c_Objects_setobject_c_set_discard_impl_L2681_thm },
  { id := "c-wp-Objects-setobject-c-set-vectorcall-L2782"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_vectorcall"]
    statement := "set_vectorcall satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:2782-2801"
    status := .proven
    prop := ``c_Objects_setobject_c_set_vectorcall_L2782_spec
    thm := some ``c_Objects_setobject_c_set_vectorcall_L2782_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Size-L3039"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_Size"]
    statement := "PySet_Size satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:3039-3046"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_Size_L3039_spec
    thm := some ``c_Objects_setobject_c_PySet_Size_L3039_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Contains-L3066"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_Contains"]
    statement := "PySet_Contains satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:3066-3080"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_Contains_L3066_spec
    thm := some ``c_Objects_setobject_c_PySet_Contains_L3066_thm },
  { id := "c-wp-Objects-setobject-c-PySet-Add-L3098"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_Add"]
    statement := "PySet_Add satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/setobject.c:3098-3123"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_Add_L3098_spec
    thm := some ``c_Objects_setobject_c_PySet_Add_L3098_thm },
  { id := "c-wp-Objects-setobject-c-PySet-NextEntry-L3126"
    pyFile := "Objects/setobject.c"
    pyFns := ["_PySet_NextEntry"]
    statement := "_PySet_NextEntry satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:3126-3139"
    status := .proven
    prop := ``c_Objects_setobject_c__PySet_NextEntry_L3126_spec
    thm := some ``c_Objects_setobject_c__PySet_NextEntry_L3126_thm },
  { id := "c-wp-Objects-setobject-c-PySet-NextEntryRef-L3142"
    pyFile := "Objects/setobject.c"
    pyFns := ["_PySet_NextEntryRef"]
    statement := "_PySet_NextEntryRef satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:3142-3156"
    status := .proven
    prop := ``c_Objects_setobject_c__PySet_NextEntryRef_L3142_spec
    thm := some ``c_Objects_setobject_c__PySet_NextEntryRef_L3142_thm },
  { id := "c-wp-Python-specialize-c-float-compactlong-guard-L2215"
    pyFile := "Python/specialize.c"
    pyFns := ["float_compactlong_guard"]
    statement := "float_compactlong_guard satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2215-2223"
    status := .proven
    prop := ``c_Python_specialize_c_float_compactlong_guard_L2215_spec
    thm := some ``c_Python_specialize_c_float_compactlong_guard_L2215_thm }
]

end PyLean.CWP.CWave25a
