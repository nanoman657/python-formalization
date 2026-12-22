import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave22e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/slots.c:66-76` (`_PySlotIterator_Rewind`). -/
def c_Python_slots_c__PySlotIterator_Rewind_L66_fn : CFunc :=
  { name := "_PySlotIterator_Rewind"
    pyFile := "Python/slots.c"
    lineStart := 66
    lineEnd := 76
    params := ["it", "slots"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "it") "is_at_end")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "it") "recursion_level") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "it") "state") (.field (.var "it") "states"))])) (.seq (.assignField (.var "it") "is_at_end" (.int 0)) (.seq (.assignField (.field (.field (.var "it") "state") "") "any_slot" (.var "slots")) (.assignField (.var "it") "is_first_run" (.int 0))))))) }

def c_Python_slots_c__PySlotIterator_Rewind_L66_spec : Prop :=
  ∀ (h : CHeap) (o_it : Nat) (a_slots : CVal),
    (callCFuncHeap c_Python_slots_c__PySlotIterator_Rewind_L66_fn [(CVal.ptr o_it), a_slots] h).fields = (((setFieldVal (h.setField o_it "is_at_end" (CVal.int 0)) (fieldVal (h.setField o_it "is_at_end" (CVal.int 0)) ((h.setField o_it "is_at_end" (CVal.int 0)).fields o_it "state") "") "any_slot" a_slots).setField o_it "is_first_run" (CVal.int 0))).fields ∧
    (callCFuncHeap c_Python_slots_c__PySlotIterator_Rewind_L66_fn [(CVal.ptr o_it), a_slots] h).exc = (((setFieldVal (h.setField o_it "is_at_end" (CVal.int 0)) (fieldVal (h.setField o_it "is_at_end" (CVal.int 0)) ((h.setField o_it "is_at_end" (CVal.int 0)).fields o_it "state") "") "any_slot" a_slots).setField o_it "is_first_run" (CVal.int 0))).exc

theorem c_Python_slots_c__PySlotIterator_Rewind_L66_thm : c_Python_slots_c__PySlotIterator_Rewind_L66_spec := by unfold c_Python_slots_c__PySlotIterator_Rewind_L66_spec c_Python_slots_c__PySlotIterator_Rewind_L66_fn; c_wp_ext

/-- Mirror of `Python/slots.c:100-110` (`advance`). -/
def c_Python_slots_c_advance_L100_fn : CFunc :=
  { name := "advance"
    pyFile := "Python/slots.c"
    lineStart := 100
    lineEnd := 110
    params := ["it"]
    body := (.switch (.field (.field (.var "it") "state") "slot_struct_kind") [(3, (.assignField (.field (.field (.var "it") "state") "") "slot" (.binop .add (.field (.field (.field (.var "it") "state") "") "slot") (.int 1)))), (0, (.assignField (.field (.field (.var "it") "state") "") "tp_slot" (.binop .add (.field (.field (.field (.var "it") "state") "") "tp_slot") (.int 1)))), (1, (.assignField (.field (.field (.var "it") "state") "") "mod_slot" (.binop .add (.field (.field (.field (.var "it") "state") "") "mod_slot") (.int 1))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_slots_c_advance_L100_spec : Prop :=
  ∀ (h : CHeap) (o_it : Nat),
    ((fieldVal h (h.fields o_it "state") "slot_struct_kind") = CVal.int 3 → ((callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h).fields = ((setFieldVal h (fieldVal h (h.fields o_it "state") "") "slot" (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_it "state") "") "slot") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h).exc = ((setFieldVal h (fieldVal h (h.fields o_it "state") "") "slot" (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_it "state") "") "slot") (CVal.int 1)))).exc)) ∧
    ((fieldVal h (h.fields o_it "state") "slot_struct_kind") = CVal.int 0 → ((callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h).fields = ((setFieldVal h (fieldVal h (h.fields o_it "state") "") "tp_slot" (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_it "state") "") "tp_slot") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h).exc = ((setFieldVal h (fieldVal h (h.fields o_it "state") "") "tp_slot" (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_it "state") "") "tp_slot") (CVal.int 1)))).exc)) ∧
    ((fieldVal h (h.fields o_it "state") "slot_struct_kind") = CVal.int 1 → ((callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h).fields = ((setFieldVal h (fieldVal h (h.fields o_it "state") "") "mod_slot" (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_it "state") "") "mod_slot") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h).exc = ((setFieldVal h (fieldVal h (h.fields o_it "state") "") "mod_slot" (evalBinOp .add (fieldVal h (fieldVal h (h.fields o_it "state") "") "mod_slot") (CVal.int 1)))).exc)) ∧
    ((∀ k ∈ [3, 0, 1], (fieldVal h (h.fields o_it "state") "slot_struct_kind") ≠ CVal.int k) → ((callCFuncHeap c_Python_slots_c_advance_L100_fn [(CVal.ptr o_it)] h) = h))

theorem c_Python_slots_c_advance_L100_thm : c_Python_slots_c_advance_L100_spec := by unfold c_Python_slots_c_advance_L100_spec c_Python_slots_c_advance_L100_fn; c_wp_ext

/-- Mirror of `Objects/namespaceobject.c:28-43` (`namespace_new`). -/
def c_Objects_namespaceobject_c_namespace_new_L28_fn : CFunc :=
  { name := "namespace_new"
    pyFile := "Objects/namespaceobject.c"
    lineStart := 28
    lineEnd := 43
    params := ["type", "args", "kwds"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "self") (.int 0)) (.seq (.assignLocal "ns" (.var "self")) (.seq (.assignField (.var "ns") "ns_dict" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.var "ns") "ns_dict") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ns")])) (.ret (.int 0))) .nop))) .nop) (.ret (.var "self"))))) }

def c_Objects_namespaceobject_c_namespace_new_L28_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .ne (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2).2 (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "ns_dict" (defaultCEnv "PyDict_New" [] (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2).1) (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "ns_dict") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_new_L28_fn [a_type, a_args, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2).2 (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "ns_dict" (defaultCEnv "PyDict_New" [] (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).2).1) (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 "ns_dict") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_namespaceobject_c_namespace_new_L28_fn [a_type, a_args, a_kwds] h = (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_namespaceobject_c_namespace_new_L28_fn [a_type, a_args, a_kwds] h = (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1))

theorem c_Objects_namespaceobject_c_namespace_new_L28_thm : c_Objects_namespaceobject_c_namespace_new_L28_spec := by unfold c_Objects_namespaceobject_c_namespace_new_L28_spec c_Objects_namespaceobject_c_namespace_new_L28_fn; c_wp_ext

/-- Mirror of `Objects/namespaceobject.c:322-336` (`_PyNamespace_New`). -/
def c_Objects_namespaceobject_c__PyNamespace_New_L322_fn : CFunc :=
  { name := "_PyNamespace_New"
    pyFile := "Objects/namespaceobject.c"
    lineStart := 322
    lineEnd := 336
    params := ["kwds"]
    body := (.seq (.callAssign "ns" "namespace_new" [(.unop .addr (.var "_PyNamespace_Type")), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "kwds") (.int 0)) (.ret (.var "ns")) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_Update" [(.field (.var "ns") "ns_dict"), (.var "kwds")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ns")])) (.ret (.int 0))) .nop) (.ret (.var "ns")))))) }

def c_Objects_namespaceobject_c__PyNamespace_New_L322_spec : Prop :=
  ∀ (h : CHeap) (a_kwds : CVal),
    (((evalBinOp .eq (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_namespaceobject_c__PyNamespace_New_L322_fn [a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_kwds (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_namespaceobject_c__PyNamespace_New_L322_fn [a_kwds] h = (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_kwds (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyDict_Update" [(fieldVal (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).2 (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1 "ns_dict"), a_kwds] (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_namespaceobject_c__PyNamespace_New_L322_fn [a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_kwds (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyDict_Update" [(fieldVal (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).2 (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1 "ns_dict"), a_kwds] (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_namespaceobject_c__PyNamespace_New_L322_fn [a_kwds] h = (defaultCEnv "namespace_new" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0)] h).1))

theorem c_Objects_namespaceobject_c__PyNamespace_New_L322_thm : c_Objects_namespaceobject_c__PyNamespace_New_L322_spec := by unfold c_Objects_namespaceobject_c__PyNamespace_New_L322_spec c_Objects_namespaceobject_c__PyNamespace_New_L322_fn; c_wp_ext

/-- Mirror of `Modules/_functoolsmodule.c:575-587` (`partial_setvectorcall`). -/
def c_Modules__functoolsmodule_c_partial_setvectorcall_L575_fn : CFunc :=
  { name := "partial_setvectorcall"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 575
    lineEnd := 587
    params := ["pto"]
    body := (.ifElse (.binop .eq (.call "PyVectorcall_Function" [(.field (.var "pto") "fn")]) (.int 0)) (.assignField (.var "pto") "vectorcall" (.int 0)) (.assignField (.var "pto") "vectorcall" (.var "partial_vectorcall"))) }

def c_Modules__functoolsmodule_c_partial_setvectorcall_L575_spec : Prop :=
  ∀ (h : CHeap) (o_pto : Nat),
    (((evalBinOp .eq (defaultCEnv "PyVectorcall_Function" [(h.fields o_pto "fn")] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__functoolsmodule_c_partial_setvectorcall_L575_fn [(CVal.ptr o_pto)] h).fields o_pto "vectorcall" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "vectorcall" → (callCFuncHeap c_Modules__functoolsmodule_c_partial_setvectorcall_L575_fn [(CVal.ptr o_pto)] h).fields o_pto f' = h.fields o_pto f'))) ∧
    (((evalBinOp .eq (defaultCEnv "PyVectorcall_Function" [(h.fields o_pto "fn")] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__functoolsmodule_c_partial_setvectorcall_L575_fn [(CVal.ptr o_pto)] h).fields o_pto "vectorcall" = CVal.null ∧ (∀ f' : String, f' ≠ "vectorcall" → (callCFuncHeap c_Modules__functoolsmodule_c_partial_setvectorcall_L575_fn [(CVal.ptr o_pto)] h).fields o_pto f' = h.fields o_pto f')))

theorem c_Modules__functoolsmodule_c_partial_setvectorcall_L575_thm : c_Modules__functoolsmodule_c_partial_setvectorcall_L575_spec := by unfold c_Modules__functoolsmodule_c_partial_setvectorcall_L575_spec c_Modules__functoolsmodule_c_partial_setvectorcall_L575_fn; c_wp_ext

/-- Mirror of `Modules/_functoolsmodule.c:1050-1064` (`_functools_cmp_to_key_impl`). -/
def c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_fn : CFunc :=
  { name := "_functools_cmp_to_key_impl"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1050
    lineEnd := 1064
    params := ["module", "mycmp"]
    body := (.seq (.callAssign "state" "get_functools_state" [(.var "module")]) (.seq (.callAssign "object" "_PyObject_GC_New" [(.field (.var "state") "keyobject_type")]) (.seq (.ifElse (.unop .not (.var "object")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "object") "cmp" (.call "__cwp_Py_NewRef" [(.var "mycmp")])) (.seq (.assignField (.var "object") "object" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "object")])) (.ret (.var "object")))))))) }

def c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_mycmp : Nat),
    (((evalUnOp .not (defaultCEnv "_PyObject_GC_New" [(fieldVal (defaultCEnv "get_functools_state" [a_module] h).2 (defaultCEnv "get_functools_state" [a_module] h).1 "keyobject_type")] (defaultCEnv "get_functools_state" [a_module] h).2).1)).truthy = true → (callCFuncRet c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_fn [a_module, (CVal.ptr o_mycmp)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyObject_GC_New" [(fieldVal (defaultCEnv "get_functools_state" [a_module] h).2 (defaultCEnv "get_functools_state" [a_module] h).1 "keyobject_type")] (defaultCEnv "get_functools_state" [a_module] h).2).1)).truthy = false → (callCFuncRet c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_fn [a_module, (CVal.ptr o_mycmp)] h = (defaultCEnv "_PyObject_GC_New" [(fieldVal (defaultCEnv "get_functools_state" [a_module] h).2 (defaultCEnv "get_functools_state" [a_module] h).1 "keyobject_type")] (defaultCEnv "get_functools_state" [a_module] h).2).1))

theorem c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_thm : c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_spec := by unfold c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_spec c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_fn; c_wp_ext

/-- Mirror of `Modules/_io/stringio.c:651-670` (`stringio_new`). -/
def c_Modules__io_stringio_c_stringio_new_L651_fn : CFunc :=
  { name := "stringio_new"
    pyFile := "Modules/_io/stringio.c"
    lineStart := 651
    lineEnd := 670
    params := ["type", "args", "kwds"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "type") (.int 0)) (.binop .ne (.field (.var "type") "tp_alloc") (.int 0)))])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "buf" (.call "PyMem_Malloc" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "self") "buf") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.ret (.var "self"))))))) }

def c_Modules__io_stringio_c_stringio_new_L651_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_stringio_c_stringio_new_L651_fn [(CVal.ptr o_type), a_args, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyMem_Malloc" [(CVal.int 0)] (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).2).2 (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 "buf" (defaultCEnv "PyMem_Malloc" [(CVal.int 0)] (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).2).1) (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 "buf") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_stringio_c_stringio_new_L651_fn [(CVal.ptr o_type), a_args, a_kwds] h = CVal.null)) ∧
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyMem_Malloc" [(CVal.int 0)] (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).2).2 (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 "buf" (defaultCEnv "PyMem_Malloc" [(CVal.int 0)] (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).2).1) (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1 "buf") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_stringio_c_stringio_new_L651_fn [(CVal.ptr o_type), a_args, a_kwds] h = (defaultCEnv "tp_alloc" [(CVal.ptr o_type), (CVal.int 0)] h).1))

theorem c_Modules__io_stringio_c_stringio_new_L651_thm : c_Modules__io_stringio_c_stringio_new_L651_spec := by unfold c_Modules__io_stringio_c_stringio_new_L651_spec c_Modules__io_stringio_c_stringio_new_L651_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/subprocess.c:45-53` (`pid_array_cleanup`). -/
def c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn : CFunc :=
  { name := "pid_array_cleanup"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    lineStart := 45
    lineEnd := 53
    params := ["arr"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "arr") "pids") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "arr") "pids")])) (.assignField (.var "arr") "pids" (.int 0))) .nop) (.seq (.assignField (.var "arr") "count" (.int 0)) (.assignField (.var "arr") "capacity" (.int 0)))) }

def c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_spec : Prop :=
  ∀ (h : CHeap) (o_arr : Nat),
    (((evalBinOp .ne (h.fields o_arr "pids") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr "pids" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr "count" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr "capacity" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "capacity" → f' ≠ "count" → f' ≠ "pids" → (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr f' = h.fields o_arr f'))) ∧
    (((evalBinOp .ne (h.fields o_arr "pids") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr "count" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr "capacity" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "capacity" → f' ≠ "count" → (callCFuncHeap c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn [(CVal.ptr o_arr)] h).fields o_arr f' = h.fields o_arr f')))

theorem c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_thm : c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_spec := by unfold c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_spec c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_fn; c_wp_ext

/-- Mirror of `Modules/gcmodule.c:191-206` (`gc_get_threshold_impl`). -/
def c_Modules_gcmodule_c_gc_get_threshold_impl_L191_fn : CFunc :=
  { name := "gc_get_threshold_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 191
    lineEnd := 206
    params := ["module"]
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.ret (.call "Py_BuildValue" [(.str "(iii)"), (.field (.index (.field (.var "gcstate") "generations") (.int 0)) "threshold"), (.field (.index (.field (.var "gcstate") "generations") (.int 1)) "threshold"), (.field (.index (.field (.var "gcstate") "generations") (.int 2)) "threshold")]))) }

def c_Modules_gcmodule_c_gc_get_threshold_impl_L191_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_get_threshold_impl_L191_fn [a_module] h = (defaultCEnv "Py_BuildValue" [(CVal.str "(iii)"), (fieldVal (defaultCEnv "get_gc_state" [] h).2 (indexVal (defaultCEnv "get_gc_state" [] h).2 (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "generations") (CVal.int 0)) "threshold"), (fieldVal (defaultCEnv "get_gc_state" [] h).2 (indexVal (defaultCEnv "get_gc_state" [] h).2 (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "generations") (CVal.int 1)) "threshold"), (fieldVal (defaultCEnv "get_gc_state" [] h).2 (indexVal (defaultCEnv "get_gc_state" [] h).2 (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "generations") (CVal.int 2)) "threshold")] (defaultCEnv "get_gc_state" [] h).2).1

theorem c_Modules_gcmodule_c_gc_get_threshold_impl_L191_thm : c_Modules_gcmodule_c_gc_get_threshold_impl_L191_spec := by unfold c_Modules_gcmodule_c_gc_get_threshold_impl_L191_spec c_Modules_gcmodule_c_gc_get_threshold_impl_L191_fn; c_wp_ext

/-- Mirror of `Modules/gcmodule.c:215-243` (`gc_get_count_impl`). -/
def c_Modules_gcmodule_c_gc_get_count_impl_L215_fn : CFunc :=
  { name := "gc_get_count_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 215
    lineEnd := 243
    params := ["module"]
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.ret (.call "Py_BuildValue" [(.str "(iii)"), (.field (.index (.field (.var "gcstate") "generations") (.int 0)) "count"), (.field (.index (.field (.var "gcstate") "generations") (.int 1)) "count"), (.field (.index (.field (.var "gcstate") "generations") (.int 2)) "count")]))) }

def c_Modules_gcmodule_c_gc_get_count_impl_L215_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_get_count_impl_L215_fn [a_module] h = (defaultCEnv "Py_BuildValue" [(CVal.str "(iii)"), (fieldVal (defaultCEnv "get_gc_state" [] h).2 (indexVal (defaultCEnv "get_gc_state" [] h).2 (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "generations") (CVal.int 0)) "count"), (fieldVal (defaultCEnv "get_gc_state" [] h).2 (indexVal (defaultCEnv "get_gc_state" [] h).2 (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "generations") (CVal.int 1)) "count"), (fieldVal (defaultCEnv "get_gc_state" [] h).2 (indexVal (defaultCEnv "get_gc_state" [] h).2 (fieldVal (defaultCEnv "get_gc_state" [] h).2 (defaultCEnv "get_gc_state" [] h).1 "generations") (CVal.int 2)) "count")] (defaultCEnv "get_gc_state" [] h).2).1

theorem c_Modules_gcmodule_c_gc_get_count_impl_L215_thm : c_Modules_gcmodule_c_gc_get_count_impl_L215_spec := by unfold c_Modules_gcmodule_c_gc_get_count_impl_L215_spec c_Modules_gcmodule_c_gc_get_count_impl_L215_fn; c_wp_ext

/-- Mirror of `Modules/atexitmodule.c:309-317` (`atexit_unregister`). -/
def c_Modules_atexitmodule_c_atexit_unregister_L309_fn : CFunc :=
  { name := "atexit_unregister"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 309
    lineEnd := 317
    params := ["module", "func"]
    body := (.seq (.callAssign "state" "get_atexit_state" []) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.field (.var "state") "callbacks")])) (.seq (.callAssign "result" "atexit_unregister_locked" [(.field (.var "state") "callbacks"), (.var "func")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.ite (.binop .lt (.var "result") (.int 0)) (.int 0) (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules_atexitmodule_c_atexit_unregister_L309_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_func : CVal),
    callCFuncRet c_Modules_atexitmodule_c_atexit_unregister_L309_fn [a_module, a_func] h = (if ((evalBinOp .lt (defaultCEnv "atexit_unregister_locked" [(fieldVal (defaultCEnv "get_atexit_state" [] h).2 (defaultCEnv "get_atexit_state" [] h).1 "callbacks"), a_func] (defaultCEnv "get_atexit_state" [] h).2).1 (CVal.int 0))).truthy then ((CVal.int 0), (defaultCEnv "atexit_unregister_locked" [(fieldVal (defaultCEnv "get_atexit_state" [] h).2 (defaultCEnv "get_atexit_state" [] h).1 "callbacks"), a_func] (defaultCEnv "get_atexit_state" [] h).2).2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), (defaultCEnv "atexit_unregister_locked" [(fieldVal (defaultCEnv "get_atexit_state" [] h).2 (defaultCEnv "get_atexit_state" [] h).1 "callbacks"), a_func] (defaultCEnv "get_atexit_state" [] h).2).2)).1

theorem c_Modules_atexitmodule_c_atexit_unregister_L309_thm : c_Modules_atexitmodule_c_atexit_unregister_L309_spec := by unfold c_Modules_atexitmodule_c_atexit_unregister_L309_spec c_Modules_atexitmodule_c_atexit_unregister_L309_fn; c_wp_ext

/-- Mirror of `Modules/md5module.c:140-148` (`MD5Type_digest_impl`). -/
def c_Modules_md5module_c_MD5Type_digest_impl_L140_fn : CFunc :=
  { name := "MD5Type_digest_impl"
    pyFile := "Modules/md5module.c"
    lineStart := 140
    lineEnd := 148
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_MD5_digest" [(.field (.var "self") "hash_state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.int 16)]))))) }

def c_Modules_md5module_c_MD5Type_digest_impl_L140_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_md5module_c_MD5Type_digest_impl_L140_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 16)] (defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2.fields o_self "mutex"))] (defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2).2).1

theorem c_Modules_md5module_c_MD5Type_digest_impl_L140_thm : c_Modules_md5module_c_MD5Type_digest_impl_L140_spec := by unfold c_Modules_md5module_c_MD5Type_digest_impl_L140_spec c_Modules_md5module_c_MD5Type_digest_impl_L140_fn; c_wp_ext

/-- Mirror of `Modules/md5module.c:157-165` (`MD5Type_hexdigest_impl`). -/
def c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_fn : CFunc :=
  { name := "MD5Type_hexdigest_impl"
    pyFile := "Modules/md5module.c"
    lineStart := 157
    lineEnd := 165
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_MD5_digest" [(.field (.var "self") "hash_state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "_Py_strhex" [(.var "digest"), (.int 16)]))))) }

def c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_strhex" [CVal.null, (CVal.int 16)] (defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2.fields o_self "mutex"))] (defaultCEnv "_Py_LibHacl_Hacl_Hash_MD5_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2).2).1

theorem c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_thm : c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_spec := by unfold c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_spec c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_fn; c_wp_ext

/-- Mirror of `Modules/sha1module.c:139-147` (`SHA1Type_digest_impl`). -/
def c_Modules_sha1module_c_SHA1Type_digest_impl_L139_fn : CFunc :=
  { name := "SHA1Type_digest_impl"
    pyFile := "Modules/sha1module.c"
    lineStart := 139
    lineEnd := 147
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA1_digest" [(.field (.var "self") "hash_state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.int 20)]))))) }

def c_Modules_sha1module_c_SHA1Type_digest_impl_L139_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_sha1module_c_SHA1Type_digest_impl_L139_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 20)] (defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2.fields o_self "mutex"))] (defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2).2).1

theorem c_Modules_sha1module_c_SHA1Type_digest_impl_L139_thm : c_Modules_sha1module_c_SHA1Type_digest_impl_L139_spec := by unfold c_Modules_sha1module_c_SHA1Type_digest_impl_L139_spec c_Modules_sha1module_c_SHA1Type_digest_impl_L139_fn; c_wp_ext

/-- Mirror of `Modules/sha1module.c:156-164` (`SHA1Type_hexdigest_impl`). -/
def c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_fn : CFunc :=
  { name := "SHA1Type_hexdigest_impl"
    pyFile := "Modules/sha1module.c"
    lineStart := 156
    lineEnd := 164
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA1_digest" [(.field (.var "self") "hash_state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "_Py_strhex" [(.var "digest"), (.int 20)]))))) }

def c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_strhex" [CVal.null, (CVal.int 20)] (defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr ((defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2.fields o_self "mutex"))] (defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA1_digest" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2.fields o_self "hash_state"), CVal.null] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h).2).2).2).1

theorem c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_thm : c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_spec := by unfold c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_spec c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_fn; c_wp_ext

/-- Mirror of `Objects/stringlib/transmogrify.h:105-131` (`pad`). -/
def c_Objects_stringlib_transmogrify_h_pad_L105_fn : CFunc :=
  { name := "pad"
    pyFile := "Objects/stringlib/transmogrify.h"
    lineStart := 105
    lineEnd := 131
    params := ["self", "left", "right", "fill"]
    body := (.seq (.ifElse (.binop .lt (.opaque "RecoveryExpr" []) (.int 0)) (.exprStmt (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.opaque "RecoveryExpr" []) (.int 0)) (.exprStmt (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.opaque "RecoveryExpr" []) (.int 0)) (.binop .eq (.opaque "RecoveryExpr" []) (.int 0))) (.ret (.call "indirect_call" [(.opaque "RecoveryExpr" [])])) .nop) (.ifElse (.opaque "RecoveryExpr" []) .nop .nop)))) }

def c_Objects_stringlib_transmogrify_h_pad_L105_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_left : CVal) (a_right : CVal) (a_fill : CVal),
    (((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)) (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_pad_L105_fn [a_self, a_left, a_right, a_fill] h = (defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] h).1)) ∧
    (((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)) (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_pad_L105_fn [a_self, a_left, a_right, a_fill] h) = h)) ∧
    (((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)) (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_pad_L105_fn [a_self, a_left, a_right, a_fill] h) = h)) ∧
    (((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)) (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_stringlib_transmogrify_h_pad_L105_fn [a_self, a_left, a_right, a_fill] h = (defaultCEnv "indirect_call" [(CVal.opaque "RecoveryExpr" [])] h).1)) ∧
    (((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)) (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_pad_L105_fn [a_self, a_left, a_right, a_fill] h) = h)) ∧
    (((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)) (evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0)))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Objects_stringlib_transmogrify_h_pad_L105_fn [a_self, a_left, a_right, a_fill] h) = h))

theorem c_Objects_stringlib_transmogrify_h_pad_L105_thm : c_Objects_stringlib_transmogrify_h_pad_L105_spec := by unfold c_Objects_stringlib_transmogrify_h_pad_L105_spec c_Objects_stringlib_transmogrify_h_pad_L105_fn; c_wp_ext

/-- Mirror of `Objects/unicode_formatter.c:32-51` (`GroupGenerator_next`). -/
def c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn : CFunc :=
  { name := "GroupGenerator_next"
    pyFile := "Objects/unicode_formatter.c"
    lineStart := 32
    lineEnd := 51
    params := ["self"]
    body := (.switch (.index (.field (.var "self") "grouping") (.field (.var "self") "i")) [(0, (.ret (.field (.var "self") "previous"))), (127, (.ret (.int 0)))] (.seq (.assignLocal "ch" (.index (.field (.var "self") "grouping") (.field (.var "self") "i"))) (.seq (.assignField (.var "self") "previous" (.var "ch")) (.seq (.assignField (.var "self") "i" (.binop .add (.field (.var "self") "i") (.int 1))) (.ret (.var "ch")))))) }

def c_Objects_unicode_formatter_c_GroupGenerator_next_L32_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    ((indexVal h (h.fields o_self "grouping") (h.fields o_self "i")) = CVal.int 0 → (callCFuncRet c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn [(CVal.ptr o_self)] h = (h.fields o_self "previous"))) ∧
    ((indexVal h (h.fields o_self "grouping") (h.fields o_self "i")) = CVal.int 127 → (callCFuncRet c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    ((∀ k ∈ [0, 127], (indexVal h (h.fields o_self "grouping") (h.fields o_self "i")) ≠ CVal.int k) → ((callCFuncHeap c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn [(CVal.ptr o_self)] h).fields o_self "previous" = (indexVal h (h.fields o_self "grouping") (h.fields o_self "i")) ∧ (callCFuncHeap c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn [(CVal.ptr o_self)] h).fields o_self "i" = (evalBinOp .add ((h.setField o_self "previous" (indexVal h (h.fields o_self "grouping") (h.fields o_self "i"))).fields o_self "i") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "i" → f' ≠ "previous" → (callCFuncHeap c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn [(CVal.ptr o_self)] h = (indexVal h (h.fields o_self "grouping") (h.fields o_self "i"))))

theorem c_Objects_unicode_formatter_c_GroupGenerator_next_L32_thm : c_Objects_unicode_formatter_c_GroupGenerator_next_L32_spec := by unfold c_Objects_unicode_formatter_c_GroupGenerator_next_L32_spec c_Objects_unicode_formatter_c_GroupGenerator_next_L32_fn; c_wp_ext

/-- Mirror of `Python/pyarena.c:177-197` (`_PyArena_Malloc`). -/
def c_Python_pyarena_c__PyArena_Malloc_L177_fn : CFunc :=
  { name := "_PyArena_Malloc"
    pyFile := "Python/pyarena.c"
    lineStart := 177
    lineEnd := 197
    params := ["arena", "size"]
    body := (.seq (.callAssign "p" "block_alloc" [(.field (.var "arena") "a_cur"), (.var "size")]) (.seq (.ifElse (.unop .not (.var "p")) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.ifElse (.field (.field (.var "arena") "a_cur") "ab_next") (.assignField (.var "arena") "a_cur" (.field (.field (.var "arena") "a_cur") "ab_next")) .nop) (.ret (.var "p"))))) }

def c_Python_pyarena_c__PyArena_Malloc_L177_spec : Prop :=
  ∀ (h : CHeap) (o_arena : Nat) (a_size : CVal),
    (((evalUnOp .not (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).1)).truthy = true → (callCFuncRet c_Python_pyarena_c__PyArena_Malloc_L177_fn [(CVal.ptr o_arena), a_size] h = CVal.null)) ∧
    (((evalUnOp .not (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).1)).truthy = false → ((fieldVal (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).2 ((defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).2.fields o_arena "a_cur") "ab_next")).truthy = true → (callCFuncRet c_Python_pyarena_c__PyArena_Malloc_L177_fn [(CVal.ptr o_arena), a_size] h = (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).1)) ∧
    (((evalUnOp .not (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).1)).truthy = false → ((fieldVal (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).2 ((defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).2.fields o_arena "a_cur") "ab_next")).truthy = false → (callCFuncRet c_Python_pyarena_c__PyArena_Malloc_L177_fn [(CVal.ptr o_arena), a_size] h = (defaultCEnv "block_alloc" [(h.fields o_arena "a_cur"), a_size] h).1))

theorem c_Python_pyarena_c__PyArena_Malloc_L177_thm : c_Python_pyarena_c__PyArena_Malloc_L177_spec := by unfold c_Python_pyarena_c__PyArena_Malloc_L177_spec c_Python_pyarena_c__PyArena_Malloc_L177_fn; c_wp_ext

/-- Mirror of `Modules/_bisectmodule.c:33-50` (`get_sq_item`). -/
def c_Modules__bisectmodule_c_get_sq_item_L33_fn : CFunc :=
  { name := "get_sq_item"
    pyFile := "Modules/_bisectmodule.c"
    lineStart := 33
    lineEnd := 50
    params := ["s"]
    body := (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "s")]) (.seq (.assignLocal "m" (.field (.var "tp") "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "m") (.field (.var "m") "sq_item")) (.ret (.field (.var "m") "sq_item")) .nop) (.seq (.ifElse (.binop .and (.field (.var "tp") "tp_as_mapping") (.field (.field (.var "tp") "tp_as_mapping") "mp_subscript")) (.assignLocal "msg" (.str "%.200s is not a sequence")) (.assignLocal "msg" (.str "'%.200s' object does not support indexing"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.var "msg"), (.field (.var "tp") "tp_name")])) (.ret (.int 0))))))) }

def c_Modules__bisectmodule_c_get_sq_item_L33_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((evalBinOp .and (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") "sq_item"))).truthy = true → (callCFuncRet c_Modules__bisectmodule_c_get_sq_item_L33_fn [a_s] h = (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") "sq_item"))) ∧
    (((evalBinOp .and (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") "sq_item"))).truthy = false → ((evalBinOp .and (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_mapping") (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_mapping") "mp_subscript"))).truthy = true → ((callCFuncHeap c_Modules__bisectmodule_c_get_sq_item_L33_fn [a_s] h).exc.isSome = true ∧ callCFuncRet c_Modules__bisectmodule_c_get_sq_item_L33_fn [a_s] h = (CVal.int 0))) ∧
    (((evalBinOp .and (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_sequence") "sq_item"))).truthy = false → ((evalBinOp .and (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_mapping") (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (fieldVal (defaultCEnv "__cwp_Py_TYPE" [a_s] h).2 (defaultCEnv "__cwp_Py_TYPE" [a_s] h).1 "tp_as_mapping") "mp_subscript"))).truthy = false → ((callCFuncHeap c_Modules__bisectmodule_c_get_sq_item_L33_fn [a_s] h).exc.isSome = true ∧ callCFuncRet c_Modules__bisectmodule_c_get_sq_item_L33_fn [a_s] h = (CVal.int 0)))

theorem c_Modules__bisectmodule_c_get_sq_item_L33_thm : c_Modules__bisectmodule_c_get_sq_item_L33_spec := by unfold c_Modules__bisectmodule_c_get_sq_item_L33_spec c_Modules__bisectmodule_c_get_sq_item_L33_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/code_objects.c:29-44` (`get_tlbc_cache_entry`). -/
def c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_fn : CFunc :=
  { name := "get_tlbc_cache_entry"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    lineStart := 29
    lineEnd := 44
    params := ["self", "code_addr", "current_generation"]
    body := (.seq (.assignLocal "key" (.var "code_addr")) (.seq (.callAssign "entry" "_Py_hashtable_get" [(.field (.var "self") "tlbc_cache"), (.var "key")]) (.seq (.ifElse (.binop .and (.var "entry") (.binop .ne (.field (.var "entry") "generation") (.var "current_generation"))) (.seq (.callAssign "old" "_Py_hashtable_steal" [(.field (.var "self") "tlbc_cache"), (.var "key")]) (.seq (.ifElse (.binop .ne (.var "old") (.int 0)) (.exprStmt (.call "tlbc_cache_entry_destroy" [(.var "old")])) .nop) (.ret (.int 0)))) .nop) (.ret (.var "entry"))))) }

def c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_code_addr : CVal) (a_current_generation : CVal),
    (((evalBinOp .and (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1 (evalBinOp .ne (fieldVal (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2 (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1 "generation") a_current_generation))).truthy = true → ((evalBinOp .ne (defaultCEnv "_Py_hashtable_steal" [((defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2.fields o_self "tlbc_cache"), a_code_addr] (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_fn [(CVal.ptr o_self), a_code_addr, a_current_generation] h = (CVal.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1 (evalBinOp .ne (fieldVal (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2 (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1 "generation") a_current_generation))).truthy = true → ((evalBinOp .ne (defaultCEnv "_Py_hashtable_steal" [((defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2.fields o_self "tlbc_cache"), a_code_addr] (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_fn [(CVal.ptr o_self), a_code_addr, a_current_generation] h = (CVal.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1 (evalBinOp .ne (fieldVal (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).2 (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1 "generation") a_current_generation))).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_fn [(CVal.ptr o_self), a_code_addr, a_current_generation] h = (defaultCEnv "_Py_hashtable_get" [(h.fields o_self "tlbc_cache"), a_code_addr] h).1))

theorem c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_thm : c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_spec := by unfold c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_spec c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/util.c:163-186` (`_pysqlite_long_as_int64`). -/
def c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn : CFunc :=
  { name := "_pysqlite_long_as_int64"
    pyFile := "Modules/_sqlite/util.c"
    lineStart := 163
    lineEnd := 186
    params := ["py_val"]
    body := (.seq (.callAssign "value" "PyLong_AsLongLongAndOverflow" [(.var "py_val"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "overflow")) (.ret (.var "value")) (.ifElse (.binop .lt (.opaque "sizeof_" []) (.opaque "sizeof_sqlite_int64" [])) (.ifElse (.binop .ge (.call "_PyLong_AsByteArray" [(.var "py_val"), (.unop .addr (.var "int64val")), (.opaque "sizeof_" []), (.int 1), (.int 1), (.int 0)]) (.int 0)) (.ret (.var "int64val")) .nop) .nop)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "Python int too large to convert to SQLite INTEGER")])) (.ret (.unop .neg (.int 1))))))) }

def c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_spec : Prop :=
  ∀ (h : CHeap) (a_py_val : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → (callCFuncRet c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h = (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).1)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalUnOp .not CVal.null)).truthy = false → ((evalBinOp .lt (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_sqlite_int64" []))).truthy = true → ((evalBinOp .ge (defaultCEnv "_PyLong_AsByteArray" [a_py_val, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (CVal.int 1), (CVal.int 1), (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h = CVal.null)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalUnOp .not CVal.null)).truthy = false → ((evalBinOp .lt (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_sqlite_int64" []))).truthy = true → ((evalBinOp .ge (defaultCEnv "_PyLong_AsByteArray" [a_py_val, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (CVal.int 1), (CVal.int 1), (CVal.int 0)] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLongLongAndOverflow" [a_py_val, (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → ((evalUnOp .not CVal.null)).truthy = false → ((evalBinOp .lt (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_sqlite_int64" []))).truthy = false → ((callCFuncHeap c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn [a_py_val] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_thm : c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_spec := by unfold c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_spec c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_fn; c_wp_ext

/-- Mirror of `Python/interpconfig.c:13-27` (`gil_flag_to_str`). -/
def c_Python_interpconfig_c_gil_flag_to_str_L13_fn : CFunc :=
  { name := "gil_flag_to_str"
    pyFile := "Python/interpconfig.c"
    lineStart := 13
    lineEnd := 27
    params := ["flag"]
    body := (.switch (.var "flag") [(0, (.ret (.str "default"))), (1, (.ret (.str "shared"))), (2, (.ret (.str "own")))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "invalid interpreter config 'gil' value")])) (.ret (.int 0)))) }

def c_Python_interpconfig_c_gil_flag_to_str_L13_spec : Prop :=
  ∀ (h : CHeap) (i_flag : Int),
    (i_flag = 0 → (callCFuncRet c_Python_interpconfig_c_gil_flag_to_str_L13_fn [(CVal.int i_flag)] h = (CVal.str "default"))) ∧
    (i_flag = 1 → (callCFuncRet c_Python_interpconfig_c_gil_flag_to_str_L13_fn [(CVal.int i_flag)] h = (CVal.str "shared"))) ∧
    (i_flag = 2 → (callCFuncRet c_Python_interpconfig_c_gil_flag_to_str_L13_fn [(CVal.int i_flag)] h = (CVal.str "own"))) ∧
    ((i_flag == 0) = false → (i_flag == 1) = false → (i_flag == 2) = false → ((callCFuncHeap c_Python_interpconfig_c_gil_flag_to_str_L13_fn [(CVal.int i_flag)] h).exc.isSome = true ∧ callCFuncRet c_Python_interpconfig_c_gil_flag_to_str_L13_fn [(CVal.int i_flag)] h = (CVal.int 0)))

theorem c_Python_interpconfig_c_gil_flag_to_str_L13_thm : c_Python_interpconfig_c_gil_flag_to_str_L13_spec := by unfold c_Python_interpconfig_c_gil_flag_to_str_L13_spec c_Python_interpconfig_c_gil_flag_to_str_L13_fn; c_wp_ext

/-- Mirror of `Python/interpconfig.c:30-52` (`gil_flag_from_str`). -/
def c_Python_interpconfig_c_gil_flag_from_str_L30_fn : CFunc :=
  { name := "gil_flag_from_str"
    pyFile := "Python/interpconfig.c"
    lineStart := 30
    lineEnd := 52
    params := ["str", "p_flag"]
    body := (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.assignLocal "flag" (.int 0)) (.ifElse (.binop .eq (.call "strcmp" [(.var "str"), (.str "default")]) (.int 0)) (.assignLocal "flag" (.int 0)) (.ifElse (.binop .eq (.call "strcmp" [(.var "str"), (.str "shared")]) (.int 0)) (.assignLocal "flag" (.int 1)) (.ifElse (.binop .eq (.call "strcmp" [(.var "str"), (.str "own")]) (.int 0)) (.assignLocal "flag" (.int 2)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "unsupported interpreter config .gil value '%s'"), (.var "str")])) (.ret (.unop .neg (.int 1)))))))) (.seq (.exprStmt (.var "flag")) (.ret (.int 0)))) }

def c_Python_interpconfig_c_gil_flag_from_str_L30_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_p_flag : CVal),
    (((evalBinOp .eq a_str (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c_gil_flag_from_str_L30_fn [a_str, a_p_flag] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_str (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c_gil_flag_from_str_L30_fn [a_str, a_p_flag] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_str (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "shared")] (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c_gil_flag_from_str_L30_fn [a_str, a_p_flag] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_str (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "shared")] (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "own")] (defaultCEnv "strcmp" [a_str, (CVal.str "shared")] (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c_gil_flag_from_str_L30_fn [a_str, a_p_flag] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_str (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "shared")] (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "strcmp" [a_str, (CVal.str "own")] (defaultCEnv "strcmp" [a_str, (CVal.str "shared")] (defaultCEnv "strcmp" [a_str, (CVal.str "default")] h).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_interpconfig_c_gil_flag_from_str_L30_fn [a_str, a_p_flag] h).exc.isSome = true ∧ callCFuncRet c_Python_interpconfig_c_gil_flag_from_str_L30_fn [a_str, a_p_flag] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_interpconfig_c_gil_flag_from_str_L30_thm : c_Python_interpconfig_c_gil_flag_from_str_L30_spec := by unfold c_Python_interpconfig_c_gil_flag_from_str_L30_spec c_Python_interpconfig_c_gil_flag_from_str_L30_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/frame_cache.c:16-24` (`frame_cache_init`). -/
def c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn : CFunc :=
  { name := "frame_cache_init"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    lineStart := 16
    lineEnd := 24
    params := ["unwinder"]
    body := (.seq (.assignField (.var "unwinder") "frame_cache" (.call "PyMem_Calloc" [(.int 32), (.opaque "sizeof_FrameCacheEntry" [])])) (.seq (.ifElse (.unop .not (.field (.var "unwinder") "frame_cache")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_spec : Prop :=
  ∀ (h : CHeap) (o_unwinder : Nat),
    (((evalUnOp .not (((defaultCEnv "PyMem_Calloc" [(CVal.int 32), (CVal.opaque "sizeof_FrameCacheEntry" [])] h).2.setField o_unwinder "frame_cache" (defaultCEnv "PyMem_Calloc" [(CVal.int 32), (CVal.opaque "sizeof_FrameCacheEntry" [])] h).1).fields o_unwinder "frame_cache"))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h).fields o_unwinder "frame_cache" = (defaultCEnv "PyMem_Calloc" [(CVal.int 32), (CVal.opaque "sizeof_FrameCacheEntry" [])] h).1 ∧ (∀ f' : String, f' ≠ "frame_cache" → (callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h).fields o_unwinder f' = h.fields o_unwinder f') ∧ (callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (((defaultCEnv "PyMem_Calloc" [(CVal.int 32), (CVal.opaque "sizeof_FrameCacheEntry" [])] h).2.setField o_unwinder "frame_cache" (defaultCEnv "PyMem_Calloc" [(CVal.int 32), (CVal.opaque "sizeof_FrameCacheEntry" [])] h).1).fields o_unwinder "frame_cache"))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h).fields o_unwinder "frame_cache" = (defaultCEnv "PyMem_Calloc" [(CVal.int 32), (CVal.opaque "sizeof_FrameCacheEntry" [])] h).1 ∧ (∀ f' : String, f' ≠ "frame_cache" → (callCFuncHeap c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h).fields o_unwinder f' = h.fields o_unwinder f') ∧ callCFuncRet c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn [(CVal.ptr o_unwinder)] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_thm : c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_spec := by unfold c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_spec c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/microprotocols.c:36-46` (`pysqlite_microprotocols_init`). -/
def c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_fn : CFunc :=
  { name := "pysqlite_microprotocols_init"
    pyFile := "Modules/_sqlite/microprotocols.c"
    lineStart := 36
    lineEnd := 46
    params := ["module"]
    body := (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "psyco_adapters" (.call "PyDict_New" [])) (.seq (.ifElse (.binop .eq (.field (.var "state") "psyco_adapters") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyModule_AddObjectRef" [(.var "module"), (.str "adapters"), (.field (.var "state") "psyco_adapters")]))))) }

def c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_fn [a_module] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_fn [a_module] h = (defaultCEnv "PyModule_AddObjectRef" [a_module, (CVal.str "adapters"), (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters")] (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "psyco_adapters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1)).1))

theorem c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_thm : c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_spec := by unfold c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_spec c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/row.c:83-99` (`pysqlite_row_new_impl`). -/
def c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_fn : CFunc :=
  { name := "pysqlite_row_new_impl"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 83
    lineEnd := 99
    params := ["type", "cursor", "data"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "data" (.call "_Py_NewRef" [(.var "data")])) (.seq (.assignField (.var "self") "description" (.call "_Py_NewRef" [(.field (.var "cursor") "description")])) (.ret (.var "self"))))))) }

def c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_cursor : Nat) (a_data : CVal),
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_fn [a_type, (CVal.ptr o_cursor), a_data] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_fn [a_type, (CVal.ptr o_cursor), a_data] h = (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1))

theorem c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_thm : c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_spec := by unfold c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_spec c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_fn; c_wp_ext

/-- Mirror of `Objects/listobject.c:375-399` (`list_get_item_ref`). -/
def c_Objects_listobject_c_list_get_item_ref_L375_fn : CFunc :=
  { name := "list_get_item_ref"
    pyFile := "Objects/listobject.c"
    lineStart := 375
    lineEnd := 399
    params := ["op", "i"]
    body := (.seq (.ifElse (.unop .not (.call "valid_index" [(.var "i"), (.call "_Py_SIZE_impl" [(.var "op")])])) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.index (.field (.var "op") "ob_item") (.var "i"))]))) }

def c_Objects_listobject_c_list_get_item_ref_L375_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (i_i : Int),
    (((evalUnOp .not (defaultCEnv "valid_index" [(CVal.int i_i), (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).2).1)).truthy = true → (callCFuncRet c_Objects_listobject_c_list_get_item_ref_L375_fn [(CVal.ptr o_op), (CVal.int i_i)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "valid_index" [(CVal.int i_i), (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).2).1)).truthy = false → (callCFuncRet c_Objects_listobject_c_list_get_item_ref_L375_fn [(CVal.ptr o_op), (CVal.int i_i)] h = (defaultCEnv "_Py_NewRef" [(indexVal (defaultCEnv "valid_index" [(CVal.int i_i), (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).2).2 ((defaultCEnv "valid_index" [(CVal.int i_i), (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).2).2.fields o_op "ob_item") (CVal.int i_i))] (defaultCEnv "valid_index" [(CVal.int i_i), (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_op)] h).2).2).1))

theorem c_Objects_listobject_c_list_get_item_ref_L375_thm : c_Objects_listobject_c_list_get_item_ref_L375_spec := by unfold c_Objects_listobject_c_list_get_item_ref_L375_spec c_Objects_listobject_c_list_get_item_ref_L375_fn; c_wp_ext

/-- Mirror of `Python/remote_debugging.c:281-307` (`_PySysRemoteDebug_SendExec`). -/
def c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn : CFunc :=
  { name := "_PySysRemoteDebug_SendExec"
    pyFile := "Python/remote_debugging.c"
    lineStart := 281
    lineEnd := 307
    params := ["pid", "tid", "debugger_script_path"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) (.seq (.ifElse (.binop .ne (.field (.var "config") "remote_debug") (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Remote debugging is not enabled")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "init_proc_handle" [(.unop .addr (.var "handle")), (.var "pid")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "rc" "send_exec_to_proc_handle" [(.unop .addr (.var "handle")), (.var "tid"), (.var "debugger_script_path")]) (.seq (.exprStmt (.call "cleanup_proc_handle" [(.unop .addr (.var "handle"))])) (.ret (.var "rc")))))))) }

def c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_spec : Prop :=
  ∀ (h : CHeap) (a_pid : CVal) (a_tid : CVal) (a_debugger_script_path : CVal),
    (((evalBinOp .ne (fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 "remote_debug") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn [a_pid, a_tid, a_debugger_script_path] h).exc.isSome = true ∧ callCFuncRet c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn [a_pid, a_tid, a_debugger_script_path] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 "remote_debug") (CVal.int 1))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_proc_handle" [(evalUnOp .addr CVal.null), a_pid] (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn [a_pid, a_tid, a_debugger_script_path] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 "remote_debug") (CVal.int 1))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_proc_handle" [(evalUnOp .addr CVal.null), a_pid] (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn [a_pid, a_tid, a_debugger_script_path] h = (defaultCEnv "send_exec_to_proc_handle" [(evalUnOp .addr CVal.null), a_tid, a_debugger_script_path] (defaultCEnv "init_proc_handle" [(evalUnOp .addr CVal.null), a_pid] (defaultCEnv "_PyInterpreterState_GetConfig" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_thm : c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_spec := by unfold c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_spec c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:71-76` (`_testfunc_large_struct_update_value`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_fn : CFunc :=
  { name := "_testfunc_large_struct_update_value"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 71
    lineEnd := 76
    params := ["in"]
    body := (.seq (.assignField (.unop .addr (.var "in")) "first" (.int 195948557)) (.seq (.assignField (.unop .addr (.var "in")) "second" (.int 195948557)) (.assignField (.unop .addr (.var "in")) "third" (.int 195948557)))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_spec : Prop :=
  ∀ (h : CHeap) (a_in : CVal),
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_fn [a_in] h).fields = ((setFieldVal (setFieldVal (setFieldVal h (evalUnOp .addr a_in) "first" (CVal.int 195948557)) (evalUnOp .addr a_in) "second" (CVal.int 195948557)) (evalUnOp .addr a_in) "third" (CVal.int 195948557))).fields ∧
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_fn [a_in] h).exc = ((setFieldVal (setFieldVal (setFieldVal h (evalUnOp .addr a_in) "first" (CVal.int 195948557)) (evalUnOp .addr a_in) "second" (CVal.int 195948557)) (evalUnOp .addr a_in) "third" (CVal.int 195948557))).exc

theorem c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_thm : c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_spec c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/asyncio.c:16-63` (`_Py_RemoteDebug_GetAsyncioDebugAddress`). -/
def c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn : CFunc :=
  { name := "_Py_RemoteDebug_GetAsyncioDebugAddress"
    pyFile := "Modules/_remote_debugging/asyncio.c"
    lineStart := 16
    lineEnd := 63
    params := ["handle"]
    body := (.seq (.callAssign "address" "search_linux_map_for_section" [(.var "handle"), (.str "AsyncioDebug"), (.str "python"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "address") (.int 0)) (.ifElse (.unop .not (.call "_Py_RemoteDebug_HasPermissionError" [])) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Failed to find the AsyncioDebug section in the process.")])) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])))) .nop) .nop) (.ret (.var "address")))) }

def c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_spec : Prop :=
  ∀ (h : CHeap) (a_handle : CVal),
    (((evalBinOp .eq (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "_Py_RemoteDebug_HasPermissionError" [] (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).2).1)).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn [a_handle] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn [a_handle] h = (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "_Py_RemoteDebug_HasPermissionError" [] (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).2).1)).truthy = false → (callCFuncRet c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn [a_handle] h = (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn [a_handle] h = (defaultCEnv "search_linux_map_for_section" [a_handle, (CVal.str "AsyncioDebug"), (CVal.str "python"), (CVal.int 0)] h).1))

theorem c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_thm : c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_spec := by unfold c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_spec c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/frames.c:439-446` (`set_last_profiled_frame`). -/
def c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_fn : CFunc :=
  { name := "set_last_profiled_frame"
    pyFile := "Modules/_remote_debugging/frames.c"
    lineStart := 439
    lineEnd := 446
    params := ["unwinder", "tstate_addr", "frame_addr"]
    body := (.seq (.assignLocal "lpf_addr" (.binop .add (.var "tstate_addr") (.field (.field (.field (.var "unwinder") "debug_offsets") "thread_state") "last_profiled_frame"))) (.ret (.call "_Py_RemoteDebug_WriteRemoteMemory" [(.unop .addr (.field (.var "unwinder") "handle")), (.var "lpf_addr"), (.opaque "sizeof_uintptr_t" []), (.unop .addr (.var "frame_addr"))]))) }

def c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_spec : Prop :=
  ∀ (h : CHeap) (o_unwinder : Nat) (a_tstate_addr : CVal) (a_frame_addr : CVal),
    callCFuncRet c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_fn [(CVal.ptr o_unwinder), a_tstate_addr, a_frame_addr] h = (defaultCEnv "_Py_RemoteDebug_WriteRemoteMemory" [(evalUnOp .addr (h.fields o_unwinder "handle")), (evalBinOp .add a_tstate_addr (fieldVal h (fieldVal h (h.fields o_unwinder "debug_offsets") "thread_state") "last_profiled_frame")), (CVal.opaque "sizeof_uintptr_t" []), (evalUnOp .addr a_frame_addr)] h).1

theorem c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_thm : c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_spec := by unfold c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_spec c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_fn; c_wp_ext

/-- Mirror of `Modules/_weakref.c:34-41` (`is_dead_weakref`). -/
def c_Modules__weakref_c_is_dead_weakref_L34_fn : CFunc :=
  { name := "is_dead_weakref"
    pyFile := "Modules/_weakref.c"
    lineStart := 34
    lineEnd := 41
    params := ["value", "unused"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.call "__cwp_PyObject_TypeCheck" [(.var "value"), (.unop .addr (.var "_PyWeakref_RefType"))]) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "not a weakref")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_PyWeakref_IS_DEAD" [(.var "value")]))) }

def c_Modules__weakref_c_is_dead_weakref_L34_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat) (a_unused : CVal),
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).2).1)))).truthy = true → ((callCFuncHeap c_Modules__weakref_c_is_dead_weakref_L34_fn [(CVal.ptr o_value), a_unused] h).exc.isSome = true ∧ callCFuncRet c_Modules__weakref_c_is_dead_weakref_L34_fn [(CVal.ptr o_value), a_unused] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).1 (evalBinOp .or (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).1 (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).2).1)))).truthy = false → (callCFuncRet c_Modules__weakref_c_is_dead_weakref_L34_fn [(CVal.ptr o_value), a_unused] h = (defaultCEnv "_PyWeakref_IS_DEAD" [(CVal.ptr o_value)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] h).2).2).2).1))

theorem c_Modules__weakref_c_is_dead_weakref_L34_thm : c_Modules__weakref_c_is_dead_weakref_L34_spec := by unfold c_Modules__weakref_c_is_dead_weakref_L34_spec c_Modules__weakref_c_is_dead_weakref_L34_fn; c_wp_ext

/-- Mirror of `Objects/boolobject.c:14-17` (`bool_repr`). -/
def c_Objects_boolobject_c_bool_repr_L14_fn : CFunc :=
  { name := "bool_repr"
    pyFile := "Objects/boolobject.c"
    lineStart := 14
    lineEnd := 17
    params := ["self"]
    body := (.ret (.ite (.binop .eq (.var "self") (.unop .addr (.bool true))) (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_True") "_ascii") "ob_base")) (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_False") "_ascii") "ob_base")))) }

def c_Objects_boolobject_c_bool_repr_L14_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_boolobject_c_bool_repr_L14_fn [a_self] h = (if ((evalBinOp .eq a_self (evalUnOp .addr (CVal.bool true)))).truthy then ((evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_True") "_ascii") "ob_base")), h) else ((evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_False") "_ascii") "ob_base")), h)).1

theorem c_Objects_boolobject_c_bool_repr_L14_thm : c_Objects_boolobject_c_bool_repr_L14_spec := by unfold c_Objects_boolobject_c_bool_repr_L14_spec c_Objects_boolobject_c_bool_repr_L14_fn; c_wp_ext

/-- Mirror of `Python/ast.c:113-125` (`expr_context_name`). -/
def c_Python_ast_c_expr_context_name_L113_fn : CFunc :=
  { name := "expr_context_name"
    pyFile := "Python/ast.c"
    lineStart := 113
    lineEnd := 125
    params := ["ctx"]
    body := (.seq (.switch (.var "ctx") [(1, (.ret (.str "Load"))), (2, (.ret (.str "Store"))), (3, (.ret (.str "Del")))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_ast_c_expr_context_name_L113_spec : Prop :=
  ∀ (h : CHeap) (i_ctx : Int),
    (i_ctx = 1 → (callCFuncRet c_Python_ast_c_expr_context_name_L113_fn [(CVal.int i_ctx)] h = (CVal.str "Load"))) ∧
    (i_ctx = 2 → (callCFuncRet c_Python_ast_c_expr_context_name_L113_fn [(CVal.int i_ctx)] h = (CVal.str "Store"))) ∧
    (i_ctx = 3 → (callCFuncRet c_Python_ast_c_expr_context_name_L113_fn [(CVal.int i_ctx)] h = (CVal.str "Del"))) ∧
    ((i_ctx == 1) = false → (i_ctx == 2) = false → (i_ctx == 3) = false → ((callCFuncHeap c_Python_ast_c_expr_context_name_L113_fn [(CVal.int i_ctx)] h) = h))

theorem c_Python_ast_c_expr_context_name_L113_thm : c_Python_ast_c_expr_context_name_L113_spec := by unfold c_Python_ast_c_expr_context_name_L113_spec c_Python_ast_c_expr_context_name_L113_fn; c_wp_ext

/-- Mirror of `Python/dup2.c:21-37` (`dup2`). -/
def c_Python_dup2_c_dup2_L21_fn : CFunc :=
  { name := "dup2"
    pyFile := "Python/dup2.c"
    lineStart := 21
    lineEnd := 37
    params := ["fd1", "fd2"]
    body := (.seq (.ifElse (.binop .ne (.var "fd1") (.var "fd2")) (.seq (.ifElse (.binop .lt (.call "fcntl" [(.var "fd1"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ge (.call "fcntl" [(.var "fd2"), (.int 3)]) (.int 0)) (.exprStmt (.call "close" [(.var "fd2")])) .nop) (.ifElse (.binop .lt (.call "fcntl" [(.var "fd1"), (.int 0), (.var "fd2")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) .nop) (.ret (.var "fd2"))) }

def c_Python_dup2_c_dup2_L21_spec : Prop :=
  ∀ (h : CHeap) (a_fd1 : CVal) (a_fd2 : CVal),
    (((evalBinOp .ne a_fd1 a_fd2)).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_dup2_c_dup2_L21_fn [a_fd1, a_fd2] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne a_fd1 a_fd2)).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 0), a_fd2] (defaultCEnv "close" [a_fd2] (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_dup2_c_dup2_L21_fn [a_fd1, a_fd2] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne a_fd1 a_fd2)).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 0), a_fd2] (defaultCEnv "close" [a_fd2] (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_dup2_c_dup2_L21_fn [a_fd1, a_fd2] h = a_fd2)) ∧
    (((evalBinOp .ne a_fd1 a_fd2)).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 0), a_fd2] (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_dup2_c_dup2_L21_fn [a_fd1, a_fd2] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne a_fd1 a_fd2)).truthy = true → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ge (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "fcntl" [a_fd1, (CVal.int 0), a_fd2] (defaultCEnv "fcntl" [a_fd2, (CVal.int 3)] (defaultCEnv "fcntl" [a_fd1, (CVal.int 3)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_dup2_c_dup2_L21_fn [a_fd1, a_fd2] h = a_fd2)) ∧
    (((evalBinOp .ne a_fd1 a_fd2)).truthy = false → (callCFuncRet c_Python_dup2_c_dup2_L21_fn [a_fd1, a_fd2] h = a_fd2))

theorem c_Python_dup2_c_dup2_L21_thm : c_Python_dup2_c_dup2_L21_spec := by unfold c_Python_dup2_c_dup2_L21_spec c_Python_dup2_c_dup2_L21_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-slots-c-PySlotIterator-Rewind-L66"
    pyFile := "Python/slots.c"
    pyFns := ["_PySlotIterator_Rewind"]
    statement := "_PySlotIterator_Rewind satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/slots.c:66-76"
    status := .proven
    prop := ``c_Python_slots_c__PySlotIterator_Rewind_L66_spec
    thm := some ``c_Python_slots_c__PySlotIterator_Rewind_L66_thm },
  { id := "c-wp-Python-slots-c-advance-L100"
    pyFile := "Python/slots.c"
    pyFns := ["advance"]
    statement := "advance satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/slots.c:100-110"
    status := .proven
    prop := ``c_Python_slots_c_advance_L100_spec
    thm := some ``c_Python_slots_c_advance_L100_thm },
  { id := "c-wp-Objects-namespaceobject-c-namespace-new-L28"
    pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_new"]
    statement := "namespace_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/namespaceobject.c:28-43"
    status := .proven
    prop := ``c_Objects_namespaceobject_c_namespace_new_L28_spec
    thm := some ``c_Objects_namespaceobject_c_namespace_new_L28_thm },
  { id := "c-wp-Objects-namespaceobject-c-PyNamespace-New-L322"
    pyFile := "Objects/namespaceobject.c"
    pyFns := ["_PyNamespace_New"]
    statement := "_PyNamespace_New satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/namespaceobject.c:322-336"
    status := .proven
    prop := ``c_Objects_namespaceobject_c__PyNamespace_New_L322_spec
    thm := some ``c_Objects_namespaceobject_c__PyNamespace_New_L322_thm },
  { id := "c-wp-Modules-functoolsmodule-c-partial-setvectorcall-L575"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["partial_setvectorcall"]
    statement := "partial_setvectorcall satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_functoolsmodule.c:575-587"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_partial_setvectorcall_L575_spec
    thm := some ``c_Modules__functoolsmodule_c_partial_setvectorcall_L575_thm },
  { id := "c-wp-Modules-functoolsmodule-c-functools-cmp-to-key-impl-L1050"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["_functools_cmp_to_key_impl"]
    statement := "_functools_cmp_to_key_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_functoolsmodule.c:1050-1064"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_spec
    thm := some ``c_Modules__functoolsmodule_c__functools_cmp_to_key_impl_L1050_thm },
  { id := "c-wp-Modules-io-stringio-c-stringio-new-L651"
    pyFile := "Modules/_io/stringio.c"
    pyFns := ["stringio_new"]
    statement := "stringio_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/stringio.c:651-670"
    status := .proven
    prop := ``c_Modules__io_stringio_c_stringio_new_L651_spec
    thm := some ``c_Modules__io_stringio_c_stringio_new_L651_thm },
  { id := "c-wp-Modules-remote-debugging-subprocess-c-pid-array-cleanup-L45"
    pyFile := "Modules/_remote_debugging/subprocess.c"
    pyFns := ["pid_array_cleanup"]
    statement := "pid_array_cleanup satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/subprocess.c:45-53"
    status := .proven
    prop := ``c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_spec
    thm := some ``c_Modules__remote_debugging_subprocess_c_pid_array_cleanup_L45_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-threshold-impl-L191"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_threshold_impl"]
    statement := "gc_get_threshold_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:191-206"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_threshold_impl_L191_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_threshold_impl_L191_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-count-impl-L215"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_count_impl"]
    statement := "gc_get_count_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:215-243"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_count_impl_L215_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_count_impl_L215_thm },
  { id := "c-wp-Modules-atexitmodule-c-atexit-unregister-L309"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["atexit_unregister"]
    statement := "atexit_unregister satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/atexitmodule.c:309-317"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_atexit_unregister_L309_spec
    thm := some ``c_Modules_atexitmodule_c_atexit_unregister_L309_thm },
  { id := "c-wp-Modules-md5module-c-MD5Type-digest-impl-L140"
    pyFile := "Modules/md5module.c"
    pyFns := ["MD5Type_digest_impl"]
    statement := "MD5Type_digest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/md5module.c:140-148"
    status := .proven
    prop := ``c_Modules_md5module_c_MD5Type_digest_impl_L140_spec
    thm := some ``c_Modules_md5module_c_MD5Type_digest_impl_L140_thm },
  { id := "c-wp-Modules-md5module-c-MD5Type-hexdigest-impl-L157"
    pyFile := "Modules/md5module.c"
    pyFns := ["MD5Type_hexdigest_impl"]
    statement := "MD5Type_hexdigest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/md5module.c:157-165"
    status := .proven
    prop := ``c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_spec
    thm := some ``c_Modules_md5module_c_MD5Type_hexdigest_impl_L157_thm },
  { id := "c-wp-Modules-sha1module-c-SHA1Type-digest-impl-L139"
    pyFile := "Modules/sha1module.c"
    pyFns := ["SHA1Type_digest_impl"]
    statement := "SHA1Type_digest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha1module.c:139-147"
    status := .proven
    prop := ``c_Modules_sha1module_c_SHA1Type_digest_impl_L139_spec
    thm := some ``c_Modules_sha1module_c_SHA1Type_digest_impl_L139_thm },
  { id := "c-wp-Modules-sha1module-c-SHA1Type-hexdigest-impl-L156"
    pyFile := "Modules/sha1module.c"
    pyFns := ["SHA1Type_hexdigest_impl"]
    statement := "SHA1Type_hexdigest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha1module.c:156-164"
    status := .proven
    prop := ``c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_spec
    thm := some ``c_Modules_sha1module_c_SHA1Type_hexdigest_impl_L156_thm },
  { id := "c-wp-Objects-stringlib-transmogrify-h-pad-L105"
    pyFile := "Objects/stringlib/transmogrify.h"
    pyFns := ["pad"]
    statement := "pad satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/stringlib/transmogrify.h:105-131"
    status := .proven
    prop := ``c_Objects_stringlib_transmogrify_h_pad_L105_spec
    thm := some ``c_Objects_stringlib_transmogrify_h_pad_L105_thm },
  { id := "c-wp-Objects-unicode-formatter-c-GroupGenerator-next-L32"
    pyFile := "Objects/unicode_formatter.c"
    pyFns := ["GroupGenerator_next"]
    statement := "GroupGenerator_next satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicode_formatter.c:32-51"
    status := .proven
    prop := ``c_Objects_unicode_formatter_c_GroupGenerator_next_L32_spec
    thm := some ``c_Objects_unicode_formatter_c_GroupGenerator_next_L32_thm },
  { id := "c-wp-Python-pyarena-c-PyArena-Malloc-L177"
    pyFile := "Python/pyarena.c"
    pyFns := ["_PyArena_Malloc"]
    statement := "_PyArena_Malloc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pyarena.c:177-197"
    status := .proven
    prop := ``c_Python_pyarena_c__PyArena_Malloc_L177_spec
    thm := some ``c_Python_pyarena_c__PyArena_Malloc_L177_thm },
  { id := "c-wp-Modules-bisectmodule-c-get-sq-item-L33"
    pyFile := "Modules/_bisectmodule.c"
    pyFns := ["get_sq_item"]
    statement := "get_sq_item satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_bisectmodule.c:33-50"
    status := .proven
    prop := ``c_Modules__bisectmodule_c_get_sq_item_L33_spec
    thm := some ``c_Modules__bisectmodule_c_get_sq_item_L33_thm },
  { id := "c-wp-Modules-remote-debugging-code-objects-c-get-tlbc-cache-entry-L29"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    pyFns := ["get_tlbc_cache_entry"]
    statement := "get_tlbc_cache_entry satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/code_objects.c:29-44"
    status := .proven
    prop := ``c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_spec
    thm := some ``c_Modules__remote_debugging_code_objects_c_get_tlbc_cache_entry_L29_thm },
  { id := "c-wp-Modules-sqlite-util-c-pysqlite-long-as-int64-L163"
    pyFile := "Modules/_sqlite/util.c"
    pyFns := ["_pysqlite_long_as_int64"]
    statement := "_pysqlite_long_as_int64 satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/util.c:163-186"
    status := .proven
    prop := ``c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_spec
    thm := some ``c_Modules__sqlite_util_c__pysqlite_long_as_int64_L163_thm },
  { id := "c-wp-Python-interpconfig-c-gil-flag-to-str-L13"
    pyFile := "Python/interpconfig.c"
    pyFns := ["gil_flag_to_str"]
    statement := "gil_flag_to_str satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/interpconfig.c:13-27"
    status := .proven
    prop := ``c_Python_interpconfig_c_gil_flag_to_str_L13_spec
    thm := some ``c_Python_interpconfig_c_gil_flag_to_str_L13_thm },
  { id := "c-wp-Python-interpconfig-c-gil-flag-from-str-L30"
    pyFile := "Python/interpconfig.c"
    pyFns := ["gil_flag_from_str"]
    statement := "gil_flag_from_str satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/interpconfig.c:30-52"
    status := .proven
    prop := ``c_Python_interpconfig_c_gil_flag_from_str_L30_spec
    thm := some ``c_Python_interpconfig_c_gil_flag_from_str_L30_thm },
  { id := "c-wp-Modules-remote-debugging-frame-cache-c-frame-cache-init-L16"
    pyFile := "Modules/_remote_debugging/frame_cache.c"
    pyFns := ["frame_cache_init"]
    statement := "frame_cache_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/frame_cache.c:16-24"
    status := .proven
    prop := ``c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_spec
    thm := some ``c_Modules__remote_debugging_frame_cache_c_frame_cache_init_L16_thm },
  { id := "c-wp-Modules-sqlite-microprotocols-c-pysqlite-microprotocols-init-L36"
    pyFile := "Modules/_sqlite/microprotocols.c"
    pyFns := ["pysqlite_microprotocols_init"]
    statement := "pysqlite_microprotocols_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/microprotocols.c:36-46"
    status := .proven
    prop := ``c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_spec
    thm := some ``c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_init_L36_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-row-new-impl-L83"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_row_new_impl"]
    statement := "pysqlite_row_new_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/row.c:83-99"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_row_new_impl_L83_thm },
  { id := "c-wp-Objects-listobject-c-list-get-item-ref-L375"
    pyFile := "Objects/listobject.c"
    pyFns := ["list_get_item_ref"]
    statement := "list_get_item_ref satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/listobject.c:375-399"
    status := .proven
    prop := ``c_Objects_listobject_c_list_get_item_ref_L375_spec
    thm := some ``c_Objects_listobject_c_list_get_item_ref_L375_thm },
  { id := "c-wp-Python-remote-debugging-c-PySysRemoteDebug-SendExec-L281"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["_PySysRemoteDebug_SendExec"]
    statement := "_PySysRemoteDebug_SendExec satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/remote_debugging.c:281-307"
    status := .proven
    prop := ``c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_spec
    thm := some ``c_Python_remote_debugging_c__PySysRemoteDebug_SendExec_L281_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-large-struct-update-value-L71"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_large_struct_update_value"]
    statement := "_testfunc_large_struct_update_value satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:71-76"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_large_struct_update_value_L71_thm },
  { id := "c-wp-Modules-remote-debugging-asyncio-c-Py-RemoteDebug-GetAsyncioDebugAddress-L16"
    pyFile := "Modules/_remote_debugging/asyncio.c"
    pyFns := ["_Py_RemoteDebug_GetAsyncioDebugAddress"]
    statement := "_Py_RemoteDebug_GetAsyncioDebugAddress satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/asyncio.c:16-63"
    status := .proven
    prop := ``c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_spec
    thm := some ``c_Modules__remote_debugging_asyncio_c__Py_RemoteDebug_GetAsyncioDebugAddress_L16_thm },
  { id := "c-wp-Modules-remote-debugging-frames-c-set-last-profiled-frame-L439"
    pyFile := "Modules/_remote_debugging/frames.c"
    pyFns := ["set_last_profiled_frame"]
    statement := "set_last_profiled_frame satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/frames.c:439-446"
    status := .proven
    prop := ``c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_spec
    thm := some ``c_Modules__remote_debugging_frames_c_set_last_profiled_frame_L439_thm },
  { id := "c-wp-Modules-weakref-c-is-dead-weakref-L34"
    pyFile := "Modules/_weakref.c"
    pyFns := ["is_dead_weakref"]
    statement := "is_dead_weakref satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_weakref.c:34-41"
    status := .proven
    prop := ``c_Modules__weakref_c_is_dead_weakref_L34_spec
    thm := some ``c_Modules__weakref_c_is_dead_weakref_L34_thm },
  { id := "c-wp-Objects-boolobject-c-bool-repr-L14"
    pyFile := "Objects/boolobject.c"
    pyFns := ["bool_repr"]
    statement := "bool_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/boolobject.c:14-17"
    status := .proven
    prop := ``c_Objects_boolobject_c_bool_repr_L14_spec
    thm := some ``c_Objects_boolobject_c_bool_repr_L14_thm },
  { id := "c-wp-Python-ast-c-expr-context-name-L113"
    pyFile := "Python/ast.c"
    pyFns := ["expr_context_name"]
    statement := "expr_context_name satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast.c:113-125"
    status := .proven
    prop := ``c_Python_ast_c_expr_context_name_L113_spec
    thm := some ``c_Python_ast_c_expr_context_name_L113_thm },
  { id := "c-wp-Python-dup2-c-dup2-L21"
    pyFile := "Python/dup2.c"
    pyFns := ["dup2"]
    statement := "dup2 satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/dup2.c:21-37"
    status := .proven
    prop := ``c_Python_dup2_c_dup2_L21_spec
    thm := some ``c_Python_dup2_c_dup2_L21_thm }
]

end PyLean.CWP.CWave22e
