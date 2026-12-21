import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_pickle.c:5419-5430` (`Pickler_getattr`). -/
def c_Modules__pickle_c_Pickler_getattr_L5419_fn : CFunc :=
  { name := "Pickler_getattr"
    pyFile := "Modules/_pickle.c"
    lineStart := 5419
    lineEnd := 5430
    params := ["self", "name"]
    body := (.seq (.assignLocal "po" (.var "self")) (.seq (.ifElse (.binop .and (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyUnicode_EqualToUTF8" [(.var "name"), (.str "persistent_id")])) (.field (.var "po") "persistent_id_attr")) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "po") "persistent_id_attr")])) .nop) (.ret (.call "PyObject_GenericGetAttr" [(.var "self"), (.var "name")])))) }

def c_Modules__pickle_c_Pickler_getattr_L5419_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_name : Nat),
    (((evalBinOp .and (evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).1) ((defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2.fields o_self "persistent_id_attr"))).truthy = true → (callCFuncRet c_Modules__pickle_c_Pickler_getattr_L5419_fn [(CVal.ptr o_self), (CVal.ptr o_name)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2.fields o_self "persistent_id_attr")] (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).1) ((defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2.fields o_self "persistent_id_attr"))).truthy = false → (callCFuncRet c_Modules__pickle_c_Pickler_getattr_L5419_fn [(CVal.ptr o_self), (CVal.ptr o_name)] h = (defaultCEnv "PyObject_GenericGetAttr" [(CVal.ptr o_self), (CVal.ptr o_name)] (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_id")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1))

theorem c_Modules__pickle_c_Pickler_getattr_L5419_thm : c_Modules__pickle_c_Pickler_getattr_L5419_spec := by unfold c_Modules__pickle_c_Pickler_getattr_L5419_spec c_Modules__pickle_c_Pickler_getattr_L5419_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:5492-5496` (`find_class`). -/
def c_Modules__pickle_c_find_class_L5492_fn : CFunc :=
  { name := "find_class"
    pyFile := "Modules/_pickle.c"
    lineStart := 5492
    lineEnd := 5496
    params := ["self", "module_name", "global_name"]
    body := (.ret (.call "PyObject_CallMethodObjArgs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_find_class") "_ascii") "ob_base")), (.var "module_name"), (.var "global_name"), (.int 0)])) }

def c_Modules__pickle_c_find_class_L5492_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_module_name : CVal) (a_global_name : CVal),
    callCFuncRet c_Modules__pickle_c_find_class_L5492_fn [a_self, a_module_name, a_global_name] h = (defaultCEnv "PyObject_CallMethodObjArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_find_class") "_ascii") "ob_base")), a_module_name, a_global_name, (CVal.int 0)] h).1

theorem c_Modules__pickle_c_find_class_L5492_thm : c_Modules__pickle_c_find_class_L5492_spec := by unfold c_Modules__pickle_c_find_class_L5492_spec c_Modules__pickle_c_find_class_L5492_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:6860-6865` (`load_append`). -/
def c_Modules__pickle_c_load_append_L6860_fn : CFunc :=
  { name := "load_append"
    pyFile := "Modules/_pickle.c"
    lineStart := 6860
    lineEnd := 6865
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .le (.binop .sub (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.int 1)) (.field (.field (.var "self") "stack") "fence")) (.ret (.call "Pdata_stack_underflow" [(.var "state"), (.field (.var "self") "stack")])) .nop) (.ret (.call "do_append" [(.var "state"), (.var "self"), (.binop .sub (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.int 1))]))) }

def c_Modules__pickle_c_load_append_L6860_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (((evalBinOp .le (evalBinOp .sub (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).1 (CVal.int 1)) (fieldVal (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2 ((defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2.fields o_self "stack") "fence"))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_append_L6860_fn [a_state, (CVal.ptr o_self)] h = (defaultCEnv "Pdata_stack_underflow" [a_state, ((defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2.fields o_self "stack")] (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2).1)) ∧
    (((evalBinOp .le (evalBinOp .sub (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).1 (CVal.int 1)) (fieldVal (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2 ((defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2.fields o_self "stack") "fence"))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_append_L6860_fn [a_state, (CVal.ptr o_self)] h = (defaultCEnv "do_append" [a_state, (CVal.ptr o_self), (evalBinOp .sub (defaultCEnv "__cwp_Py_SIZE" [((defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2.fields o_self "stack")] (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2).1 (CVal.int 1))] (defaultCEnv "__cwp_Py_SIZE" [((defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2.fields o_self "stack")] (defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h).2).2).1))

theorem c_Modules__pickle_c_load_append_L6860_thm : c_Modules__pickle_c_load_append_L6860_spec := by unfold c_Modules__pickle_c_load_append_L6860_spec c_Modules__pickle_c_load_append_L6860_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:7958-7969` (`Unpickler_getattr`). -/
def c_Modules__pickle_c_Unpickler_getattr_L7958_fn : CFunc :=
  { name := "Unpickler_getattr"
    pyFile := "Modules/_pickle.c"
    lineStart := 7958
    lineEnd := 7969
    params := ["self", "name"]
    body := (.seq (.assignLocal "obj" (.var "self")) (.seq (.ifElse (.binop .and (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyUnicode_EqualToUTF8" [(.var "name"), (.str "persistent_load")])) (.field (.var "obj") "persistent_load_attr")) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "obj") "persistent_load_attr")])) .nop) (.ret (.call "PyObject_GenericGetAttr" [(.var "self"), (.var "name")])))) }

def c_Modules__pickle_c_Unpickler_getattr_L7958_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_name : Nat),
    (((evalBinOp .and (evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).1) ((defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2.fields o_self "persistent_load_attr"))).truthy = true → (callCFuncRet c_Modules__pickle_c_Unpickler_getattr_L7958_fn [(CVal.ptr o_self), (CVal.ptr o_name)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2.fields o_self "persistent_load_attr")] (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).1) ((defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2.fields o_self "persistent_load_attr"))).truthy = false → (callCFuncRet c_Modules__pickle_c_Unpickler_getattr_L7958_fn [(CVal.ptr o_self), (CVal.ptr o_name)] h = (defaultCEnv "PyObject_GenericGetAttr" [(CVal.ptr o_self), (CVal.ptr o_name)] (defaultCEnv "PyUnicode_EqualToUTF8" [(CVal.ptr o_name), (CVal.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1))

theorem c_Modules__pickle_c_Unpickler_getattr_L7958_thm : c_Modules__pickle_c_Unpickler_getattr_L7958_spec := by unfold c_Modules__pickle_c_Unpickler_getattr_L7958_spec c_Modules__pickle_c_Unpickler_getattr_L7958_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:47-59` (`fixup_getiter`). -/
def c_Python_specialize_c_fixup_getiter_L47_fn : CFunc :=
  { name := "fixup_getiter"
    pyFile := "Python/specialize.c"
    lineStart := 47
    lineEnd := 59
    params := ["instruction", "flags"]
    body := (.ifElse (.field (.field (.var "instruction") "op") "arg") (.ifElse (.binop .band (.var "flags") (.binop .bor (.int 128) (.int 256))) (.assignField (.field (.var "instruction") "op") "arg" (.int 2)) (.assignField (.field (.var "instruction") "op") "arg" (.int 3))) .nop) }

def c_Python_specialize_c_fixup_getiter_L47_spec : Prop :=
  ∀ (h : CHeap) (o_instruction : Nat) (a_flags : CVal),
    (((fieldVal h (h.fields o_instruction "op") "arg")).truthy = true → ((evalBinOp .band a_flags (evalBinOp .bor (CVal.int 128) (CVal.int 256)))).truthy = true → ((callCFuncHeap c_Python_specialize_c_fixup_getiter_L47_fn [(CVal.ptr o_instruction), a_flags] h).fields = ((setFieldVal h (h.fields o_instruction "op") "arg" (CVal.int 2))).fields ∧ (callCFuncHeap c_Python_specialize_c_fixup_getiter_L47_fn [(CVal.ptr o_instruction), a_flags] h).exc = ((setFieldVal h (h.fields o_instruction "op") "arg" (CVal.int 2))).exc)) ∧
    (((fieldVal h (h.fields o_instruction "op") "arg")).truthy = true → ((evalBinOp .band a_flags (evalBinOp .bor (CVal.int 128) (CVal.int 256)))).truthy = false → ((callCFuncHeap c_Python_specialize_c_fixup_getiter_L47_fn [(CVal.ptr o_instruction), a_flags] h).fields = ((setFieldVal h (h.fields o_instruction "op") "arg" (CVal.int 3))).fields ∧ (callCFuncHeap c_Python_specialize_c_fixup_getiter_L47_fn [(CVal.ptr o_instruction), a_flags] h).exc = ((setFieldVal h (h.fields o_instruction "op") "arg" (CVal.int 3))).exc)) ∧
    (((fieldVal h (h.fields o_instruction "op") "arg")).truthy = false → ((callCFuncHeap c_Python_specialize_c_fixup_getiter_L47_fn [(CVal.ptr o_instruction), a_flags] h) = h))

theorem c_Python_specialize_c_fixup_getiter_L47_thm : c_Python_specialize_c_fixup_getiter_L47_spec := by unfold c_Python_specialize_c_fixup_getiter_L47_spec c_Python_specialize_c_fixup_getiter_L47_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:919-925` (`PyMemoTable_Get`). -/
def c_Modules__pickle_c_PyMemoTable_Get_L919_fn : CFunc :=
  { name := "PyMemoTable_Get"
    pyFile := "Modules/_pickle.c"
    lineStart := 919
    lineEnd := 925
    params := ["self", "key"]
    body := (.seq (.callAssign "entry" "_PyMemoTable_Lookup" [(.var "self"), (.var "key")]) (.seq (.ifElse (.binop .eq (.field (.var "entry") "me_key") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.field (.var "entry") "me_value"))))) }

def c_Modules__pickle_c_PyMemoTable_Get_L919_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyMemoTable_Lookup" [a_self, a_key] h).2 (defaultCEnv "_PyMemoTable_Lookup" [a_self, a_key] h).1 "me_key") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_PyMemoTable_Get_L919_fn [a_self, a_key] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_PyMemoTable_Lookup" [a_self, a_key] h).2 (defaultCEnv "_PyMemoTable_Lookup" [a_self, a_key] h).1 "me_key") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_PyMemoTable_Get_L919_fn [a_self, a_key] h = (evalUnOp .addr (fieldVal (defaultCEnv "_PyMemoTable_Lookup" [a_self, a_key] h).2 (defaultCEnv "_PyMemoTable_Lookup" [a_self, a_key] h).1 "me_value"))))

theorem c_Modules__pickle_c_PyMemoTable_Get_L919_thm : c_Modules__pickle_c_PyMemoTable_Get_L919_spec := by unfold c_Modules__pickle_c_PyMemoTable_Get_L919_spec c_Modules__pickle_c_PyMemoTable_Get_L919_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:1018-1032` (`_Pickler_GetString`). -/
def c_Modules__pickle_c__Pickler_GetString_L1018_fn : CFunc :=
  { name := "_Pickler_GetString"
    pyFile := "Modules/_pickle.c"
    lineStart := 1018
    lineEnd := 1032
    params := ["self"]
    body := (.seq (.assignLocal "output_buffer" (.field (.var "self") "output_buffer")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "self") "output_buffer") (.int 0))])) (.seq (.ifElse (.call "_Pickler_CommitFrame" [(.var "self")]) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "output_buffer" (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.var "output_buffer")), (.field (.var "self") "output_len")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "output_buffer"))))))) }

def c_Modules__pickle_c__Pickler_GetString_L1018_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).1).truthy = true → (callCFuncRet c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (h.fields o_self "output_buffer")), (((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).2.setField o_self "output_buffer" (CVal.int 0)).fields o_self "output_len")] ((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).2.setField o_self "output_buffer" (CVal.int 0))).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h).fields o_self "output_buffer" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "output_buffer" → (callCFuncHeap c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (h.fields o_self "output_buffer")), (((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).2.setField o_self "output_buffer" (CVal.int 0)).fields o_self "output_len")] ((defaultCEnv "_Pickler_CommitFrame" [(CVal.ptr o_self)] h).2.setField o_self "output_buffer" (CVal.int 0))).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h).fields o_self "output_buffer" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "output_buffer" → (callCFuncHeap c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__pickle_c__Pickler_GetString_L1018_fn [(CVal.ptr o_self)] h = (h.fields o_self "output_buffer")))

theorem c_Modules__pickle_c__Pickler_GetString_L1018_thm : c_Modules__pickle_c__Pickler_GetString_L1018_spec := by unfold c_Modules__pickle_c__Pickler_GetString_L1018_spec c_Modules__pickle_c__Pickler_GetString_L1018_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:1212-1225` (`_Pickler_SetOutputStream`). -/
def c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn : CFunc :=
  { name := "_Pickler_SetOutputStream"
    pyFile := "Modules/_pickle.c"
    lineStart := 1212
    lineEnd := 1225
    params := ["self", "file"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "file") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "file"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (.unop .addr (.field (.var "self") "write"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "write") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "file must have a 'write' attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Modules__pickle_c__Pickler_SetOutputStream_L1212_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_file : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_GetOptionalAttr" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (evalUnOp .addr (h.fields o_self "write"))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn [(CVal.ptr o_self), a_file] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_GetOptionalAttr" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (evalUnOp .addr (h.fields o_self "write"))] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PyObject_GetOptionalAttr" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (evalUnOp .addr (h.fields o_self "write"))] h).2.fields o_self "write") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn [(CVal.ptr o_self), a_file] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn [(CVal.ptr o_self), a_file] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_GetOptionalAttr" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (evalUnOp .addr (h.fields o_self "write"))] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((defaultCEnv "PyObject_GetOptionalAttr" [a_file, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (evalUnOp .addr (h.fields o_self "write"))] h).2.fields o_self "write") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn [(CVal.ptr o_self), a_file] h = (CVal.int 0)))

theorem c_Modules__pickle_c__Pickler_SetOutputStream_L1212_thm : c_Modules__pickle_c__Pickler_SetOutputStream_L1212_spec := by unfold c_Modules__pickle_c__Pickler_SetOutputStream_L1212_spec c_Modules__pickle_c__Pickler_SetOutputStream_L1212_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:1883-1895` (`_Unpickler_SetBuffers`). -/
def c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn : CFunc :=
  { name := "_Unpickler_SetBuffers"
    pyFile := "Modules/_pickle.c"
    lineStart := 1883
    lineEnd := 1895
    params := ["self", "buffers"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "buffers") (.int 0)) (.binop .eq (.var "buffers") (.unop .addr (.opaque "Py_None" [])))) (.assignField (.var "self") "buffers" (.int 0)) (.seq (.assignField (.var "self") "buffers" (.call "PyObject_GetIter" [(.var "buffers")])) (.ifElse (.binop .eq (.field (.var "self") "buffers") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.ret (.int 0))) }

def c_Modules__pickle_c__Unpickler_SetBuffers_L1883_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_buffers : CVal),
    (((evalBinOp .or (evalBinOp .eq a_buffers (CVal.int 0)) (evalBinOp .eq a_buffers (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h).fields o_self "buffers" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "buffers" → (callCFuncHeap c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_buffers (CVal.int 0)) (evalBinOp .eq a_buffers (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq (((defaultCEnv "PyObject_GetIter" [a_buffers] h).2.setField o_self "buffers" (defaultCEnv "PyObject_GetIter" [a_buffers] h).1).fields o_self "buffers") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h).fields o_self "buffers" = (defaultCEnv "PyObject_GetIter" [a_buffers] h).1 ∧ (∀ f' : String, f' ≠ "buffers" → (callCFuncHeap c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq a_buffers (CVal.int 0)) (evalBinOp .eq a_buffers (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq (((defaultCEnv "PyObject_GetIter" [a_buffers] h).2.setField o_self "buffers" (defaultCEnv "PyObject_GetIter" [a_buffers] h).1).fields o_self "buffers") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h).fields o_self "buffers" = (defaultCEnv "PyObject_GetIter" [a_buffers] h).1 ∧ (∀ f' : String, f' ≠ "buffers" → (callCFuncHeap c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn [(CVal.ptr o_self), a_buffers] h = (CVal.int 0)))

theorem c_Modules__pickle_c__Unpickler_SetBuffers_L1883_thm : c_Modules__pickle_c__Unpickler_SetBuffers_L1883_spec := by unfold c_Modules__pickle_c__Unpickler_SetBuffers_L1883_spec c_Modules__pickle_c__Unpickler_SetBuffers_L1883_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:2006-2009` (`join_dotted_path`). -/
def c_Modules__pickle_c_join_dotted_path_L2006_fn : CFunc :=
  { name := "join_dotted_path"
    pyFile := "Modules/_pickle.c"
    lineStart := 2006
    lineEnd := 2009
    params := ["dotted_path"]
    body := (.ret (.call "PyUnicode_Join" [(.ite (.binop .lt (.int 46) (.int 128)) (.unop .addr (.index (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "ascii") (.int 46))) (.unop .addr (.index (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "latin1") (.binop .sub (.int 46) (.int 128))))), (.var "dotted_path")])) }

def c_Modules__pickle_c_join_dotted_path_L2006_spec : Prop :=
  ∀ (h : CHeap) (a_dotted_path : CVal),
    callCFuncRet c_Modules__pickle_c_join_dotted_path_L2006_fn [a_dotted_path] h = (defaultCEnv "PyUnicode_Join" [(if ((evalBinOp .lt (CVal.int 46) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "ascii") (CVal.int 46))), h) else ((evalUnOp .addr (indexVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "latin1") (evalBinOp .sub (CVal.int 46) (CVal.int 128)))), h)).1, a_dotted_path] (if ((evalBinOp .lt (CVal.int 46) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "ascii") (CVal.int 46))), h) else ((evalUnOp .addr (indexVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "latin1") (evalBinOp .sub (CVal.int 46) (CVal.int 128)))), h)).2).1

theorem c_Modules__pickle_c_join_dotted_path_L2006_thm : c_Modules__pickle_c_join_dotted_path_L2006_spec := by unfold c_Modules__pickle_c_join_dotted_path_L2006_spec c_Modules__pickle_c_join_dotted_path_L2006_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:4184-4196` (`save_type`). -/
def c_Modules__pickle_c_save_type_L4184_fn : CFunc :=
  { name := "save_type"
    pyFile := "Modules/_pickle.c"
    lineStart := 4184
    lineEnd := 4196
    params := ["state", "self", "obj"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.unop .addr (.var "_PyNone_Type"))) (.ret (.call "save_singleton_type" [(.var "state"), (.var "self"), (.var "obj"), (.unop .addr (.opaque "Py_None" []))])) (.ifElse (.binop .eq (.var "obj") (.unop .addr (.var "PyEllipsis_Type"))) (.ret (.call "save_singleton_type" [(.var "state"), (.var "self"), (.var "obj"), (.unop .addr (.var "_Py_EllipsisObject"))])) (.ifElse (.binop .eq (.var "obj") (.unop .addr (.var "_PyNotImplemented_Type"))) (.ret (.call "save_singleton_type" [(.var "state"), (.var "self"), (.var "obj"), (.unop .addr (.var "_Py_NotImplementedStruct"))])) .nop))) (.ret (.call "save_global" [(.var "state"), (.var "self"), (.var "obj"), (.int 0)]))) }

def c_Modules__pickle_c_save_type_L4184_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_self : CVal) (a_obj : CVal),
    (((evalBinOp .eq a_obj (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_type_L4184_fn [a_state, a_self, a_obj] h = (defaultCEnv "save_singleton_type" [a_state, a_self, a_obj, (evalUnOp .addr (CVal.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq a_obj (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq a_obj (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq a_obj (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_type_L4184_fn [a_state, a_self, a_obj] h = (defaultCEnv "save_global" [a_state, a_self, a_obj, (CVal.int 0)] h).1))

theorem c_Modules__pickle_c_save_type_L4184_thm : c_Modules__pickle_c_save_type_L4184_spec := by unfold c_Modules__pickle_c_save_type_L4184_spec c_Modules__pickle_c_save_type_L4184_fn; c_wp_ext

/-- Mirror of `Modules/_pickle.c:4256-4264` (`get_class`). -/
def c_Modules__pickle_c_get_class_L4256_fn : CFunc :=
  { name := "get_class"
    pyFile := "Modules/_pickle.c"
    lineStart := 4256
    lineEnd := 4264
    params := ["obj"]
    body := (.seq (.ifElse (.binop .eq (.call "PyObject_GetOptionalAttr" [(.var "obj"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___class__") "_ascii") "ob_base")), (.unop .addr (.var "cls"))]) (.int 0)) (.callAssign "cls" "__cwp_Py_NewRef" [(.call "__cwp_Py_TYPE" [(.var "obj")])]) .nop) (.ret (.var "cls"))) }

def c_Modules__pickle_c_get_class_L4256_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    (((evalBinOp .eq (defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_obj), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___class__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_get_class_L4256_fn [(CVal.ptr o_obj)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_obj), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___class__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).2.fields o_obj "__type__")] (defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_obj), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___class__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_obj), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___class__") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_get_class_L4256_fn [(CVal.ptr o_obj)] h = CVal.null))

theorem c_Modules__pickle_c_get_class_L4256_thm : c_Modules__pickle_c_get_class_L4256_spec := by unfold c_Modules__pickle_c_get_class_L4256_spec c_Modules__pickle_c_get_class_L4256_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:2967-2982` (`_Py_Specialize_GetIter`). -/
def c_Python_specialize_c__Py_Specialize_GetIter_L2967_fn : CFunc :=
  { name := "_Py_Specialize_GetIter"
    pyFile := "Python/specialize.c"
    lineStart := 2967
    lineEnd := 2982
    params := ["iterable", "instr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.callAssign "tp" "PyStackRef_TYPE" [(.var "iterable")]) (.seq (.ifElse (.binop .ne (.field (.var "tp") "_tp_iteritem") (.int 0)) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 180)])) (.ret .void)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_iter") (.var "PyObject_SelfIter")) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 179)])) (.ret .void)) .nop) (.exprStmt (.call "unspecialize" [(.var "instr")])))))) }

def c_Python_specialize_c__Py_Specialize_GetIter_L2967_spec : Prop :=
  ∀ (h : CHeap) (a_iterable : CVal) (a_instr : CVal),
    (((evalBinOp .ne (fieldVal (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2 (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).1 "_tp_iteritem") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_GetIter_L2967_fn [a_iterable, a_instr] h = CVal.void)) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2 (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2 (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).1 "tp_iter") CVal.null)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_GetIter_L2967_fn [a_iterable, a_instr] h = CVal.void)) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2 (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).1 "_tp_iteritem") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2 (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).1 "tp_iter") CVal.null)).truthy = false → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_GetIter_L2967_fn [a_iterable, a_instr] h).fields = ((defaultCEnv "unspecialize" [a_instr] (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2).2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_GetIter_L2967_fn [a_iterable, a_instr] h).exc = ((defaultCEnv "unspecialize" [a_instr] (defaultCEnv "PyStackRef_TYPE" [a_iterable] h).2).2).exc))

theorem c_Python_specialize_c__Py_Specialize_GetIter_L2967_thm : c_Python_specialize_c__Py_Specialize_GetIter_L2967_spec := by unfold c_Python_specialize_c__Py_Specialize_GetIter_L2967_spec c_Python_specialize_c__Py_Specialize_GetIter_L2967_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:326-344` (`set_opcode`). -/
def c_Python_specialize_c_set_opcode_L326_fn : CFunc :=
  { name := "set_opcode"
    pyFile := "Python/specialize.c"
    lineStart := 326
    lineEnd := 344
    params := ["instr", "opcode"]
    body := (.seq (.assignField (.field (.var "instr") "op") "code" (.var "opcode")) (.ret (.int 1))) }

def c_Python_specialize_c_set_opcode_L326_spec : Prop :=
  ∀ (h : CHeap) (o_instr : Nat) (a_opcode : CVal),
    callCFuncRet c_Python_specialize_c_set_opcode_L326_fn [(CVal.ptr o_instr), a_opcode] h = (CVal.int 1)

theorem c_Python_specialize_c_set_opcode_L326_thm : c_Python_specialize_c_set_opcode_L326_spec := by unfold c_Python_specialize_c_set_opcode_L326_spec c_Python_specialize_c_set_opcode_L326_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:398-407` (`maybe_enable_deferred_ref_count`). -/
def c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_fn : CFunc :=
  { name := "maybe_enable_deferred_ref_count"
    pyFile := "Python/specialize.c"
    lineStart := 398
    lineEnd := 407
    params := ["op"]
    body := (.ifElse (.binop .and (.unop .not (.call "_Py_IsOwnedByCurrentThread" [(.var "op")])) (.call "_PyObject_GC_IS_TRACKED" [(.var "op")])) (.exprStmt (.call "PyUnstable_Object_EnableDeferredRefcount" [(.var "op")])) .nop) }

def c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).1) (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op] (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).2).1)).truthy = true → ((callCFuncHeap c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_fn [a_op] h).fields = ((defaultCEnv "PyUnstable_Object_EnableDeferredRefcount" [a_op] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op] (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).2).2).2).fields ∧ (callCFuncHeap c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_fn [a_op] h).exc = ((defaultCEnv "PyUnstable_Object_EnableDeferredRefcount" [a_op] (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op] (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).2).2).2).exc)) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).1) (defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op] (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).2).1)).truthy = false → ((callCFuncHeap c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_fn [a_op] h).fields = ((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op] (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).2).2).fields ∧ (callCFuncHeap c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_fn [a_op] h).exc = ((defaultCEnv "_PyObject_GC_IS_TRACKED" [a_op] (defaultCEnv "_Py_IsOwnedByCurrentThread" [a_op] h).2).2).exc))

theorem c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_thm : c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_spec := by unfold c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_spec c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:1485-1500` (`function_check_args`). -/
def c_Python_specialize_c_function_check_args_L1485_fn : CFunc :=
  { name := "function_check_args"
    pyFile := "Python/specialize.c"
    lineStart := 1485
    lineEnd := 1500
    params := ["o", "expected_argcount", "opcode"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "o"), (.unop .addr (.var "PyFunction_Type"))])])) (.seq (.assignLocal "func" (.var "o")) (.seq (.assignLocal "fcode" (.field (.var "func") "func_code")) (.seq (.callAssign "kind" "function_kind" [(.var "fcode")]) (.seq (.ifElse (.binop .ne (.var "kind") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "fcode") "co_argcount") (.var "expected_argcount")) (.ret (.int 0)) .nop) (.ret (.int 1)))))))) }

def c_Python_specialize_c_function_check_args_L1485_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat) (a_expected_argcount : CVal) (a_opcode : CVal),
    (((evalBinOp .ne (defaultCEnv "function_kind" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_function_check_args_L1485_fn [(CVal.ptr o_o), a_expected_argcount, a_opcode] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "function_kind" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "function_kind" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2).2 ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code") "co_argcount") a_expected_argcount)).truthy = true → (callCFuncRet c_Python_specialize_c_function_check_args_L1485_fn [(CVal.ptr o_o), a_expected_argcount, a_opcode] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "function_kind" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "function_kind" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2).2 ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_o), (evalUnOp .addr CVal.null)] h).2.fields o_o "func_code") "co_argcount") a_expected_argcount)).truthy = false → (callCFuncRet c_Python_specialize_c_function_check_args_L1485_fn [(CVal.ptr o_o), a_expected_argcount, a_opcode] h = (CVal.int 1)))

theorem c_Python_specialize_c_function_check_args_L1485_thm : c_Python_specialize_c_function_check_args_L1485_spec := by unfold c_Python_specialize_c_function_check_args_L1485_spec c_Python_specialize_c_function_check_args_L1485_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:2591-2600` (`unpack_sequence_fail_kind`). -/
def c_Python_specialize_c_unpack_sequence_fail_kind_L2591_fn : CFunc :=
  { name := "unpack_sequence_fail_kind"
    pyFile := "Python/specialize.c"
    lineStart := 2591
    lineEnd := 2600
    params := ["seq"]
    body := (.seq (.ifElse (.call "PySequence_Check" [(.var "seq")]) (.ret (.int 10)) .nop) (.seq (.ifElse (.call "PyIter_Check" [(.var "seq")]) (.ret (.int 9)) .nop) (.ret (.int 0)))) }

def c_Python_specialize_c_unpack_sequence_fail_kind_L2591_spec : Prop :=
  ∀ (h : CHeap) (a_seq : CVal),
    (((defaultCEnv "PySequence_Check" [a_seq] h).1).truthy = true → (callCFuncRet c_Python_specialize_c_unpack_sequence_fail_kind_L2591_fn [a_seq] h = (CVal.int 10))) ∧
    (((defaultCEnv "PySequence_Check" [a_seq] h).1).truthy = false → ((defaultCEnv "PyIter_Check" [a_seq] (defaultCEnv "PySequence_Check" [a_seq] h).2).1).truthy = true → (callCFuncRet c_Python_specialize_c_unpack_sequence_fail_kind_L2591_fn [a_seq] h = (CVal.int 9))) ∧
    (((defaultCEnv "PySequence_Check" [a_seq] h).1).truthy = false → ((defaultCEnv "PyIter_Check" [a_seq] (defaultCEnv "PySequence_Check" [a_seq] h).2).1).truthy = false → (callCFuncRet c_Python_specialize_c_unpack_sequence_fail_kind_L2591_fn [a_seq] h = (CVal.int 0)))

theorem c_Python_specialize_c_unpack_sequence_fail_kind_L2591_thm : c_Python_specialize_c_unpack_sequence_fail_kind_L2591_spec := by unfold c_Python_specialize_c_unpack_sequence_fail_kind_L2591_spec c_Python_specialize_c_unpack_sequence_fail_kind_L2591_fn; c_wp_ext

/-- Mirror of `Python/specialize.c:2803-2822` (`_Py_Specialize_CallFunctionEx`). -/
def c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_fn : CFunc :=
  { name := "_Py_Specialize_CallFunctionEx"
    pyFile := "Python/specialize.c"
    lineStart := 2803
    lineEnd := 2822
    params := ["func_st", "instr"]
    body := (.seq (.callAssign "func" "PyStackRef_AsPyObjectBorrow" [(.var "func_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 4)) (.binop .div (.opaque "sizeof__PyCallFunctionExCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.ifElse (.binop .and (.binop .eq (.call "__cwp_Py_TYPE" [(.var "func")]) (.unop .addr (.var "PyFunction_Type"))) (.binop .eq (.field (.var "func") "vectorcall") (.var "_PyFunction_Vectorcall"))) (.seq (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) .nop .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 152)])) (.ret .void))) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 151)])) (.seq (.ret .void) (.exprStmt (.call "unspecialize" [(.var "instr")])))))))) }

def c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_spec : Prop :=
  ∀ (h : CHeap) (a_func_st : CVal) (a_instr : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).1 (evalUnOp .addr CVal.null)) (evalBinOp .eq (fieldVal (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2 (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1 "vectorcall") CVal.null))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2).1] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2).2).1)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_fn [a_func_st, a_instr] h = CVal.void)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).1 (evalUnOp .addr CVal.null)) (evalBinOp .eq (fieldVal (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2 (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1 "vectorcall") CVal.null))).truthy = true → ((evalUnOp .not (defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2).1] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2).2).1)).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_fn [a_func_st, a_instr] h = CVal.void)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).1 (evalUnOp .addr CVal.null)) (evalBinOp .eq (fieldVal (defaultCEnv "__cwp_Py_TYPE" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).2).2 (defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_func_st] h).1 "vectorcall") CVal.null))).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_fn [a_func_st, a_instr] h = CVal.void))

theorem c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_thm : c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_spec := by unfold c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_spec c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:2500-2541` (`is_int_config`). -/
def c_Modules__sqlite_connection_c_is_int_config_L2500_fn : CFunc :=
  { name := "is_int_config"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2500
    lineEnd := 2541
    params := ["op"]
    body := (.switch (.var "op") [(1002, .nop)] (.ret (.int 0))) }

def c_Modules__sqlite_connection_c_is_int_config_L2500_spec : Prop :=
  ∀ (h : CHeap) (i_op : Int),
    (i_op = 1002 → ((callCFuncHeap c_Modules__sqlite_connection_c_is_int_config_L2500_fn [(CVal.int i_op)] h) = h)) ∧
    ((i_op == 1002) = false → (callCFuncRet c_Modules__sqlite_connection_c_is_int_config_L2500_fn [(CVal.int i_op)] h = (CVal.int 0)))

theorem c_Modules__sqlite_connection_c_is_int_config_L2500_thm : c_Modules__sqlite_connection_c_is_int_config_L2500_spec := by unfold c_Modules__sqlite_connection_c_is_int_config_L2500_spec c_Modules__sqlite_connection_c_is_int_config_L2500_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:2610-2623` (`get_autocommit`). -/
def c_Modules__sqlite_connection_c_get_autocommit_L2610_fn : CFunc :=
  { name := "get_autocommit"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2610
    lineEnd := 2623
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int 1)) (.ret (.unop .addr (.bool true))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "autocommit") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.ret (.call "PyLong_FromLong" [(.unop .neg (.int 1))])))))) }

def c_Modules__sqlite_connection_c_get_autocommit_L2610_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_get_autocommit_L2610_fn [(CVal.ptr o_op), a__unused_closure] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).2.fields o_op "autocommit") (CVal.int 1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_get_autocommit_L2610_fn [(CVal.ptr o_op), a__unused_closure] h = (evalUnOp .addr (CVal.bool true)))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).2.fields o_op "autocommit") (CVal.int 1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).2.fields o_op "autocommit") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_get_autocommit_L2610_fn [(CVal.ptr o_op), a__unused_closure] h = (evalUnOp .addr (CVal.bool false)))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).2.fields o_op "autocommit") (CVal.int 1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).2.fields o_op "autocommit") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_get_autocommit_L2610_fn [(CVal.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(evalUnOp .neg (CVal.int 1))] (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_op)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_op)] h).2).2).1))

theorem c_Modules__sqlite_connection_c_get_autocommit_L2610_thm : c_Modules__sqlite_connection_c_get_autocommit_L2610_spec := by unfold c_Modules__sqlite_connection_c_get_autocommit_L2610_spec c_Modules__sqlite_connection_c_get_autocommit_L2610_fn; c_wp_ext

/-- Mirror of `Modules/_elementtree.c:75-80` (`_clear_joined_ptr`). -/
def c_Modules__elementtree_c__clear_joined_ptr_L75_fn : CFunc :=
  { name := "_clear_joined_ptr"
    pyFile := "Modules/_elementtree.c"
    lineStart := 75
    lineEnd := 80
    params := ["p"]
    body := (.ifElse (.unop .deref (.var "p")) (.exprStmt (.call "_set_joined_ptr" [(.var "p"), (.int 0)])) .nop) }

def c_Modules__elementtree_c__clear_joined_ptr_L75_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    (((evalUnOp .deref a_p)).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__clear_joined_ptr_L75_fn [a_p] h).fields = ((defaultCEnv "_set_joined_ptr" [a_p, (CVal.int 0)] h).2).fields ∧ (callCFuncHeap c_Modules__elementtree_c__clear_joined_ptr_L75_fn [a_p] h).exc = ((defaultCEnv "_set_joined_ptr" [a_p, (CVal.int 0)] h).2).exc)) ∧
    (((evalUnOp .deref a_p)).truthy = false → ((callCFuncHeap c_Modules__elementtree_c__clear_joined_ptr_L75_fn [a_p] h) = h))

theorem c_Modules__elementtree_c__clear_joined_ptr_L75_thm : c_Modules__elementtree_c__clear_joined_ptr_L75_spec := by unfold c_Modules__elementtree_c__clear_joined_ptr_L75_spec c_Modules__elementtree_c__clear_joined_ptr_L75_fn; c_wp_ext

/-- Mirror of `Modules/_elementtree.c:558-571` (`element_get_attrib`). -/
def c_Modules__elementtree_c_element_get_attrib_L558_fn : CFunc :=
  { name := "element_get_attrib"
    pyFile := "Modules/_elementtree.c"
    lineStart := 558
    lineEnd := 571
    params := ["self"]
    body := (.seq (.assignLocal "res" (.field (.field (.var "self") "extra") "attrib")) (.seq (.ifElse (.unop .not (.var "res")) (.assignLocal "res" (.call "PyDict_New" [])) .nop) (.ret (.var "res")))) }

def c_Modules__elementtree_c_element_get_attrib_L558_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (fieldVal h (h.fields o_self "extra") "attrib"))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_get_attrib_L558_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyDict_New" [] h).1)) ∧
    (((evalUnOp .not (fieldVal h (h.fields o_self "extra") "attrib"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_attrib_L558_fn [(CVal.ptr o_self)] h = (fieldVal h (h.fields o_self "extra") "attrib")))

theorem c_Modules__elementtree_c_element_get_attrib_L558_thm : c_Modules__elementtree_c_element_get_attrib_L558_spec := by unfold c_Modules__elementtree_c_element_get_attrib_L558_spec c_Modules__elementtree_c_element_get_attrib_L558_fn; c_wp_ext

/-- Mirror of `Modules/_elementtree.c:574-592` (`element_get_text`). -/
def c_Modules__elementtree_c_element_get_text_L574_fn : CFunc :=
  { name := "element_get_text"
    pyFile := "Modules/_elementtree.c"
    lineStart := 574
    lineEnd := 592
    params := ["self"]
    body := (.seq (.assignLocal "res" (.field (.var "self") "text")) (.seq (.ifElse (.binop .band (.var "res") (.int 1)) (.seq (.assignLocal "res" (.binop .band (.var "res") (.unop .bnot (.int 1)))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "res"), (.unop .addr (.var "PyList_Type"))]) (.seq (.callAssign "tmp" "list_join" [(.var "res")]) (.seq (.ifElse (.unop .not (.var "tmp")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "text" (.var "tmp")) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "res")), (.var "tmp")]))))) .nop)) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "res")])))) }

def c_Modules__elementtree_c_element_get_text_L574_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .band (h.fields o_self "text") (CVal.int 1))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_get_text_L574_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .band (h.fields o_self "text") (CVal.int 1))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_text_L574_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1)))] ((defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).2.setField o_self "text" (defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)).1)) ∧
    (((evalBinOp .band (h.fields o_self "text") (CVal.int 1))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_text_L574_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "text") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .band (h.fields o_self "text") (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_text_L574_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "text")] h).1))

theorem c_Modules__elementtree_c_element_get_text_L574_thm : c_Modules__elementtree_c_element_get_text_L574_spec := by unfold c_Modules__elementtree_c_element_get_text_L574_spec c_Modules__elementtree_c_element_get_text_L574_fn; c_wp_ext

/-- Mirror of `Modules/_elementtree.c:595-613` (`element_get_tail`). -/
def c_Modules__elementtree_c_element_get_tail_L595_fn : CFunc :=
  { name := "element_get_tail"
    pyFile := "Modules/_elementtree.c"
    lineStart := 595
    lineEnd := 613
    params := ["self"]
    body := (.seq (.assignLocal "res" (.field (.var "self") "tail")) (.seq (.ifElse (.binop .band (.var "res") (.int 1)) (.seq (.assignLocal "res" (.binop .band (.var "res") (.unop .bnot (.int 1)))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "res"), (.unop .addr (.var "PyList_Type"))]) (.seq (.callAssign "tmp" "list_join" [(.var "res")]) (.seq (.ifElse (.unop .not (.var "tmp")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "tail" (.var "tmp")) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "res")), (.var "tmp")]))))) .nop)) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "res")])))) }

def c_Modules__elementtree_c_element_get_tail_L595_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .band (h.fields o_self "tail") (CVal.int 1))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_get_tail_L595_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .band (h.fields o_self "tail") (CVal.int 1))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_tail_L595_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1)))] ((defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).2.setField o_self "tail" (defaultCEnv "list_join" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)).1)) ∧
    (((evalBinOp .band (h.fields o_self "tail") (CVal.int 1))).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_tail_L595_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1)))] (defaultCEnv "__cwp_Py_IS_TYPE" [(evalBinOp .band (h.fields o_self "tail") (evalUnOp .bnot (CVal.int 1))), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .band (h.fields o_self "tail") (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_get_tail_L595_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "tail")] h).1))

theorem c_Modules__elementtree_c_element_get_tail_L595_thm : c_Modules__elementtree_c_element_get_tail_L595_spec := by unfold c_Modules__elementtree_c_element_get_tail_L595_spec c_Modules__elementtree_c_element_get_tail_L595_fn; c_wp_ext

/-- Mirror of `Modules/_elementtree.c:982-993` (`_elementtree_Element___sizeof___impl`). -/
def c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_fn : CFunc :=
  { name := "_elementtree_Element___sizeof___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 982
    lineEnd := 993
    params := ["self"]
    body := (.seq (.callAssign "result" "_PyObject_SIZE" [(.call "__cwp_Py_TYPE" [(.var "self")])]) (.seq (.ifElse (.field (.var "self") "extra") (.seq (.assignLocal "result" (.binop .add (.var "result") (.opaque "sizeof_ElementObjectExtra" []))) (.ifElse (.binop .ne (.field (.field (.var "self") "extra") "children") (.field (.field (.var "self") "extra") "_children")) (.assignLocal "result" (.binop .add (.var "result") (.binop .mul (.field (.field (.var "self") "extra") "allocated") (.opaque "sizeof_PyObject__" [])))) .nop)) .nop) (.ret (.var "result")))) }

def c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    ((((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra")).truthy = true → ((evalBinOp .ne (fieldVal (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2 ((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra") "children") (fieldVal (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2 ((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra") "_children"))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_fn [(CVal.ptr o_self)] h = (evalBinOp .add (evalBinOp .add (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).1 (CVal.opaque "sizeof_ElementObjectExtra" [])) (evalBinOp .mul (fieldVal (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2 ((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra") "allocated") (CVal.opaque "sizeof_PyObject__" []))))) ∧
    ((((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra")).truthy = true → ((evalBinOp .ne (fieldVal (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2 ((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra") "children") (fieldVal (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2 ((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra") "_children"))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_fn [(CVal.ptr o_self)] h = (evalBinOp .add (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).1 (CVal.opaque "sizeof_ElementObjectExtra" [])))) ∧
    ((((defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).2.fields o_self "extra")).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_fn [(CVal.ptr o_self)] h = (defaultCEnv "_PyObject_SIZE" [(h.fields o_self "__type__")] h).1))

theorem c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_thm : c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_spec := by unfold c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_spec c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_fn; c_wp_ext

/-- Mirror of `Modules/_elementtree.c:1615-1622` (`_elementtree_Element_keys_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_fn : CFunc :=
  { name := "_elementtree_Element_keys_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1615
    lineEnd := 1622
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.field (.var "self") "extra")) (.unop .not (.field (.field (.var "self") "extra") "attrib"))) (.ret (.call "PyList_New" [(.int 0)])) .nop) (.ret (.call "PyDict_Keys" [(.field (.field (.var "self") "extra") "attrib")]))) }

def c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalUnOp .not (h.fields o_self "extra")) (evalUnOp .not (fieldVal h (h.fields o_self "extra") "attrib")))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyList_New" [(CVal.int 0)] h).1)) ∧
    (((evalBinOp .or (evalUnOp .not (h.fields o_self "extra")) (evalUnOp .not (fieldVal h (h.fields o_self "extra") "attrib")))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyDict_Keys" [(fieldVal h (h.fields o_self "extra") "attrib")] h).1))

theorem c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_thm : c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_spec := by unfold c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_spec c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:423-428` (`free_callback_contexts`). -/
def c_Modules__sqlite_connection_c_free_callback_contexts_L423_fn : CFunc :=
  { name := "free_callback_contexts"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 423
    lineEnd := 428
    params := ["self"]
    body := (.seq (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "trace_ctx")), (.int 0)])) (.seq (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "progress_ctx")), (.int 0)])) (.exprStmt (.call "set_callback_context" [(.unop .addr (.field (.var "self") "authorizer_ctx")), (.int 0)])))) }

def c_Modules__sqlite_connection_c_free_callback_contexts_L423_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncHeap c_Modules__sqlite_connection_c_free_callback_contexts_L423_fn [(CVal.ptr o_self)] h).fields = ((defaultCEnv "set_callback_context" [(evalUnOp .addr ((defaultCEnv "set_callback_context" [(evalUnOp .addr ((defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2.fields o_self "progress_ctx")), (CVal.int 0)] (defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2).2.fields o_self "authorizer_ctx")), (CVal.int 0)] (defaultCEnv "set_callback_context" [(evalUnOp .addr ((defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2.fields o_self "progress_ctx")), (CVal.int 0)] (defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2).2).2).fields ∧
    (callCFuncHeap c_Modules__sqlite_connection_c_free_callback_contexts_L423_fn [(CVal.ptr o_self)] h).exc = ((defaultCEnv "set_callback_context" [(evalUnOp .addr ((defaultCEnv "set_callback_context" [(evalUnOp .addr ((defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2.fields o_self "progress_ctx")), (CVal.int 0)] (defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2).2.fields o_self "authorizer_ctx")), (CVal.int 0)] (defaultCEnv "set_callback_context" [(evalUnOp .addr ((defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2.fields o_self "progress_ctx")), (CVal.int 0)] (defaultCEnv "set_callback_context" [(evalUnOp .addr (h.fields o_self "trace_ctx")), (CVal.int 0)] h).2).2).2).exc

theorem c_Modules__sqlite_connection_c_free_callback_contexts_L423_thm : c_Modules__sqlite_connection_c_free_callback_contexts_L423_spec := by unfold c_Modules__sqlite_connection_c_free_callback_contexts_L423_spec c_Modules__sqlite_connection_c_free_callback_contexts_L423_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:925-936` (`print_or_clear_traceback`). -/
def c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_fn : CFunc :=
  { name := "print_or_clear_traceback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 925
    lineEnd := 936
    params := ["ctx"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.field (.field (.var "ctx") "state") "enable_callback_tracebacks") (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored on sqlite3 callback %R"), (.field (.var "ctx") "callable")])) (.exprStmt (.call "PyErr_Clear" []))))) }

def c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (((fieldVal h (h.fields o_ctx "state") "enable_callback_tracebacks")).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_fn [(CVal.ptr o_ctx)] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored on sqlite3 callback %R"), (h.fields o_ctx "callable")] h).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_fn [(CVal.ptr o_ctx)] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored on sqlite3 callback %R"), (h.fields o_ctx "callable")] h).2).exc)) ∧
    (((fieldVal h (h.fields o_ctx "state") "enable_callback_tracebacks")).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_fn [(CVal.ptr o_ctx)] h).exc = none))

theorem c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_thm : c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_spec := by unfold c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_spec c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:940-954` (`set_sqlite_error`). -/
def c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn : CFunc :=
  { name := "set_sqlite_error"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 940
    lineEnd := 954
    params := ["context", "msg"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_MemoryError")]) (.exprStmt (.call "sqlite3_result_error_nomem" [(.var "context")])) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_OverflowError")]) (.exprStmt (.call "sqlite3_result_error_toobig" [(.var "context")])) (.exprStmt (.call "sqlite3_result_error" [(.var "context"), (.var "msg"), (.unop .neg (.int 1))])))) (.seq (.callAssign "ctx" "sqlite3_user_data" [(.var "context")]) (.exprStmt (.call "print_or_clear_traceback" [(.var "ctx")]))))) }

def c_Modules__sqlite_connection_c_set_sqlite_error_L940_spec : Prop :=
  ∀ (h : CHeap) (a_context : CVal) (a_msg : CVal),
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn [a_context, a_msg] h).fields = ((defaultCEnv "print_or_clear_traceback" [(defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_nomem" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).1] (defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_nomem" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn [a_context, a_msg] h).exc = ((defaultCEnv "print_or_clear_traceback" [(defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_nomem" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).1] (defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_nomem" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).2).exc)) ∧
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = false → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn [a_context, a_msg] h).fields = ((defaultCEnv "print_or_clear_traceback" [(defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_toobig" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).1] (defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_toobig" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn [a_context, a_msg] h).exc = ((defaultCEnv "print_or_clear_traceback" [(defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_toobig" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).1] (defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error_toobig" [a_context] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).2).2).exc)) ∧
    (((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).1).truthy = false → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).1).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn [a_context, a_msg] h).fields = ((defaultCEnv "print_or_clear_traceback" [(defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error" [a_context, a_msg, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).1] (defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error" [a_context, a_msg, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn [a_context, a_msg] h).exc = ((defaultCEnv "print_or_clear_traceback" [(defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error" [a_context, a_msg, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).1] (defaultCEnv "sqlite3_user_data" [a_context] (defaultCEnv "sqlite3_result_error" [a_context, a_msg, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h).2).2).2).2).2).exc))

theorem c_Modules__sqlite_connection_c_set_sqlite_error_L940_thm : c_Modules__sqlite_connection_c_set_sqlite_error_L940_spec := by unfold c_Modules__sqlite_connection_c_set_sqlite_error_L940_spec c_Modules__sqlite_connection_c_set_sqlite_error_L940_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:1141-1150` (`decref_callback_context`). -/
def c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn : CFunc :=
  { name := "decref_callback_context"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1141
    lineEnd := 1150
    params := ["ctx"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "ctx") "refcount" (.binop .sub (.field (.var "ctx") "refcount") (.int 1))) (.ifElse (.binop .eq (.field (.var "ctx") "refcount") (.int 0)) (.exprStmt (.call "free_callback_context" [(.var "ctx")])) .nop))))) }

def c_Modules__sqlite_connection_c_decref_callback_context_L1141_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (((evalBinOp .eq ((h.setField o_ctx "refcount" (evalBinOp .sub (h.fields o_ctx "refcount") (CVal.int 1))).fields o_ctx "refcount") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn [(CVal.ptr o_ctx)] h).fields = ((defaultCEnv "free_callback_context" [(CVal.ptr o_ctx)] (h.setField o_ctx "refcount" (evalBinOp .sub (h.fields o_ctx "refcount") (CVal.int 1)))).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn [(CVal.ptr o_ctx)] h).exc = ((defaultCEnv "free_callback_context" [(CVal.ptr o_ctx)] (h.setField o_ctx "refcount" (evalBinOp .sub (h.fields o_ctx "refcount") (CVal.int 1)))).2).exc)) ∧
    (((evalBinOp .eq ((h.setField o_ctx "refcount" (evalBinOp .sub (h.fields o_ctx "refcount") (CVal.int 1))).fields o_ctx "refcount") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn [(CVal.ptr o_ctx)] h).fields o_ctx "refcount" = (evalBinOp .sub (h.fields o_ctx "refcount") (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "refcount" → (callCFuncHeap c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn [(CVal.ptr o_ctx)] h).fields o_ctx f' = h.fields o_ctx f')))

theorem c_Modules__sqlite_connection_c_decref_callback_context_L1141_thm : c_Modules__sqlite_connection_c_decref_callback_context_L1141_spec := by unfold c_Modules__sqlite_connection_c_decref_callback_context_L1141_spec c_Modules__sqlite_connection_c_decref_callback_context_L1141_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:1153-1161` (`set_callback_context`). -/
def c_Modules__sqlite_connection_c_set_callback_context_L1153_fn : CFunc :=
  { name := "set_callback_context"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1153
    lineEnd := 1161
    params := ["ctx_pp", "ctx"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "tmp" (.unop .deref (.var "ctx_pp"))) (.seq (.exprStmt (.var "ctx")) (.ifElse (.binop .ne (.var "tmp") (.int 0)) (.exprStmt (.call "decref_callback_context" [(.var "tmp")])) .nop)))) }

def c_Modules__sqlite_connection_c_set_callback_context_L1153_spec : Prop :=
  ∀ (h : CHeap) (a_ctx_pp : CVal) (a_ctx : CVal),
    (((evalBinOp .ne (evalUnOp .deref a_ctx_pp) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_set_callback_context_L1153_fn [a_ctx_pp, a_ctx] h).fields = ((defaultCEnv "decref_callback_context" [(evalUnOp .deref a_ctx_pp)] h).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_set_callback_context_L1153_fn [a_ctx_pp, a_ctx] h).exc = ((defaultCEnv "decref_callback_context" [(evalUnOp .deref a_ctx_pp)] h).2).exc)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_ctx_pp) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_set_callback_context_L1153_fn [a_ctx_pp, a_ctx] h) = h))

theorem c_Modules__sqlite_connection_c_set_callback_context_L1153_thm : c_Modules__sqlite_connection_c_set_callback_context_L1153_spec := by unfold c_Modules__sqlite_connection_c_set_callback_context_L1153_spec c_Modules__sqlite_connection_c_set_callback_context_L1153_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:1164-1173` (`destructor_callback`). -/
def c_Modules__sqlite_connection_c_destructor_callback_L1164_fn : CFunc :=
  { name := "destructor_callback"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 1164
    lineEnd := 1173
    params := ["ctx"]
    body := (.ifElse (.binop .ne (.var "ctx") (.int 0)) (.seq (.callAssign "gstate" "PyGILState_Ensure" []) (.seq (.exprStmt (.call "decref_callback_context" [(.var "ctx")])) (.exprStmt (.call "PyGILState_Release" [(.var "gstate")])))) .nop) }

def c_Modules__sqlite_connection_c_destructor_callback_L1164_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal),
    (((evalBinOp .ne a_ctx (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_destructor_callback_L1164_fn [a_ctx] h).fields = ((defaultCEnv "PyGILState_Release" [(defaultCEnv "PyGILState_Ensure" [] h).1] (defaultCEnv "decref_callback_context" [a_ctx] (defaultCEnv "PyGILState_Ensure" [] h).2).2).2).fields ∧ (callCFuncHeap c_Modules__sqlite_connection_c_destructor_callback_L1164_fn [a_ctx] h).exc = ((defaultCEnv "PyGILState_Release" [(defaultCEnv "PyGILState_Ensure" [] h).1] (defaultCEnv "decref_callback_context" [a_ctx] (defaultCEnv "PyGILState_Ensure" [] h).2).2).2).exc)) ∧
    (((evalBinOp .ne a_ctx (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_destructor_callback_L1164_fn [a_ctx] h) = h))

theorem c_Modules__sqlite_connection_c_destructor_callback_L1164_thm : c_Modules__sqlite_connection_c_destructor_callback_L1164_spec := by unfold c_Modules__sqlite_connection_c_destructor_callback_L1164_spec c_Modules__sqlite_connection_c_destructor_callback_L1164_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/connection.c:2467-2480` (`setlimit_impl`). -/
def c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn : CFunc :=
  { name := "setlimit_impl"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 2467
    lineEnd := 2480
    params := ["self", "category", "limit"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_thread" [(.var "self")])) (.unop .not (.call "pysqlite_check_connection" [(.var "self")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "old_limit" "sqlite3_limit" [(.field (.var "self") "db"), (.var "category"), (.var "limit")]) (.seq (.ifElse (.binop .lt (.var "old_limit") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "self") "ProgrammingError"), (.str "'category' is out of bounds")])) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromLong" [(.var "old_limit")]))))) }

def c_Modules__sqlite_connection_c_setlimit_impl_L2467_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_category : CVal) (a_limit : CVal),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).1))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn [(CVal.ptr o_self), a_category, a_limit] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).1))).truthy = false → ((evalBinOp .lt (defaultCEnv "sqlite3_limit" [((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2.fields o_self "db"), a_category, a_limit] (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn [(CVal.ptr o_self), a_category, a_limit] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn [(CVal.ptr o_self), a_category, a_limit] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).1) (evalUnOp .not (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).1))).truthy = false → ((evalBinOp .lt (defaultCEnv "sqlite3_limit" [((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2.fields o_self "db"), a_category, a_limit] (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn [(CVal.ptr o_self), a_category, a_limit] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "sqlite3_limit" [((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2.fields o_self "db"), a_category, a_limit] (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2).1] (defaultCEnv "sqlite3_limit" [((defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2.fields o_self "db"), a_category, a_limit] (defaultCEnv "pysqlite_check_connection" [(CVal.ptr o_self)] (defaultCEnv "pysqlite_check_thread" [(CVal.ptr o_self)] h).2).2).2).1))

theorem c_Modules__sqlite_connection_c_setlimit_impl_L2467_thm : c_Modules__sqlite_connection_c_setlimit_impl_L2467_spec := by unfold c_Modules__sqlite_connection_c_setlimit_impl_L2467_spec c_Modules__sqlite_connection_c_setlimit_impl_L2467_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:2419-2425` (`_PyThreadState_TrySuspendDetached`). -/
def c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_fn : CFunc :=
  { name := "_PyThreadState_TrySuspendDetached"
    pyFile := "Python/pystate.c"
    lineStart := 2419
    lineEnd := 2425
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.call "_PyThreadState_GET" []))])) (.seq (.assignLocal "expected" (.int 0)) (.ret (.call "_Py_atomic_compare_exchange_int" [(.unop .addr (.field (.var "tstate") "state")), (.unop .addr (.var "expected")), (.int 2)])))) }

def c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr ((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_tstate "state")), (evalUnOp .addr (CVal.int 0)), (CVal.int 2)] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_thm : c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_spec := by unfold c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_spec c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_fn; c_wp_ext

/-- Mirror of `Python/pystate.c:2455-2461` (`decrement_stoptheworld_countdown`). -/
def c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_fn : CFunc :=
  { name := "decrement_stoptheworld_countdown"
    pyFile := "Python/pystate.c"
    lineStart := 2455
    lineEnd := 2461
    params := ["stw"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "stw") "thread_countdown") (.int 0))])) (.ifElse (.binop .eq (.binop .sub (.field (.var "stw") "thread_countdown") (.int 1)) (.int 0)) (.exprStmt (.call "_PyEvent_Notify" [(.unop .addr (.field (.var "stw") "stop_event"))])) .nop)) }

def c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_spec : Prop :=
  ∀ (h : CHeap) (o_stw : Nat),
    (((evalBinOp .eq (evalBinOp .sub (h.fields o_stw "thread_countdown") (CVal.int 1)) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_fn [(CVal.ptr o_stw)] h).fields = ((defaultCEnv "_PyEvent_Notify" [(evalUnOp .addr (h.fields o_stw "stop_event"))] h).2).fields ∧ (callCFuncHeap c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_fn [(CVal.ptr o_stw)] h).exc = ((defaultCEnv "_PyEvent_Notify" [(evalUnOp .addr (h.fields o_stw "stop_event"))] h).2).exc)) ∧
    (((evalBinOp .eq (evalBinOp .sub (h.fields o_stw "thread_countdown") (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_fn [(CVal.ptr o_stw)] h) = h))

theorem c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_thm : c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_spec := by unfold c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_spec c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-pickle-c-Pickler-getattr-L5419"
    pyFile := "Modules/_pickle.c"
    pyFns := ["Pickler_getattr"]
    statement := "Pickler_getattr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:5419-5430"
    status := .proven
    prop := ``c_Modules__pickle_c_Pickler_getattr_L5419_spec
    thm := some ``c_Modules__pickle_c_Pickler_getattr_L5419_thm },
  { id := "c-wp-Modules-pickle-c-find-class-L5492"
    pyFile := "Modules/_pickle.c"
    pyFns := ["find_class"]
    statement := "find_class satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:5492-5496"
    status := .proven
    prop := ``c_Modules__pickle_c_find_class_L5492_spec
    thm := some ``c_Modules__pickle_c_find_class_L5492_thm },
  { id := "c-wp-Modules-pickle-c-load-append-L6860"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_append"]
    statement := "load_append satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:6860-6865"
    status := .proven
    prop := ``c_Modules__pickle_c_load_append_L6860_spec
    thm := some ``c_Modules__pickle_c_load_append_L6860_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-getattr-L7958"
    pyFile := "Modules/_pickle.c"
    pyFns := ["Unpickler_getattr"]
    statement := "Unpickler_getattr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:7958-7969"
    status := .proven
    prop := ``c_Modules__pickle_c_Unpickler_getattr_L7958_spec
    thm := some ``c_Modules__pickle_c_Unpickler_getattr_L7958_thm },
  { id := "c-wp-Python-specialize-c-fixup-getiter-L47"
    pyFile := "Python/specialize.c"
    pyFns := ["fixup_getiter"]
    statement := "fixup_getiter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:47-59"
    status := .proven
    prop := ``c_Python_specialize_c_fixup_getiter_L47_spec
    thm := some ``c_Python_specialize_c_fixup_getiter_L47_thm },
  { id := "c-wp-Modules-pickle-c-PyMemoTable-Get-L919"
    pyFile := "Modules/_pickle.c"
    pyFns := ["PyMemoTable_Get"]
    statement := "PyMemoTable_Get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:919-925"
    status := .proven
    prop := ``c_Modules__pickle_c_PyMemoTable_Get_L919_spec
    thm := some ``c_Modules__pickle_c_PyMemoTable_Get_L919_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-GetString-L1018"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_GetString"]
    statement := "_Pickler_GetString satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:1018-1032"
    status := .proven
    prop := ``c_Modules__pickle_c__Pickler_GetString_L1018_spec
    thm := some ``c_Modules__pickle_c__Pickler_GetString_L1018_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-SetOutputStream-L1212"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_SetOutputStream"]
    statement := "_Pickler_SetOutputStream satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:1212-1225"
    status := .proven
    prop := ``c_Modules__pickle_c__Pickler_SetOutputStream_L1212_spec
    thm := some ``c_Modules__pickle_c__Pickler_SetOutputStream_L1212_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-SetBuffers-L1883"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_SetBuffers"]
    statement := "_Unpickler_SetBuffers satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:1883-1895"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_SetBuffers_L1883_spec
    thm := some ``c_Modules__pickle_c__Unpickler_SetBuffers_L1883_thm },
  { id := "c-wp-Modules-pickle-c-join-dotted-path-L2006"
    pyFile := "Modules/_pickle.c"
    pyFns := ["join_dotted_path"]
    statement := "join_dotted_path satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:2006-2009"
    status := .proven
    prop := ``c_Modules__pickle_c_join_dotted_path_L2006_spec
    thm := some ``c_Modules__pickle_c_join_dotted_path_L2006_thm },
  { id := "c-wp-Modules-pickle-c-save-type-L4184"
    pyFile := "Modules/_pickle.c"
    pyFns := ["save_type"]
    statement := "save_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:4184-4196"
    status := .proven
    prop := ``c_Modules__pickle_c_save_type_L4184_spec
    thm := some ``c_Modules__pickle_c_save_type_L4184_thm },
  { id := "c-wp-Modules-pickle-c-get-class-L4256"
    pyFile := "Modules/_pickle.c"
    pyFns := ["get_class"]
    statement := "get_class satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:4256-4264"
    status := .proven
    prop := ``c_Modules__pickle_c_get_class_L4256_spec
    thm := some ``c_Modules__pickle_c_get_class_L4256_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-GetIter-L2967"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_GetIter"]
    statement := "_Py_Specialize_GetIter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:2967-2982"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_GetIter_L2967_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_GetIter_L2967_thm },
  { id := "c-wp-Python-specialize-c-set-opcode-L326"
    pyFile := "Python/specialize.c"
    pyFns := ["set_opcode"]
    statement := "set_opcode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:326-344"
    status := .proven
    prop := ``c_Python_specialize_c_set_opcode_L326_spec
    thm := some ``c_Python_specialize_c_set_opcode_L326_thm },
  { id := "c-wp-Python-specialize-c-maybe-enable-deferred-ref-count-L398"
    pyFile := "Python/specialize.c"
    pyFns := ["maybe_enable_deferred_ref_count"]
    statement := "maybe_enable_deferred_ref_count satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/specialize.c:398-407"
    status := .proven
    prop := ``c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_spec
    thm := some ``c_Python_specialize_c_maybe_enable_deferred_ref_count_L398_thm },
  { id := "c-wp-Python-specialize-c-function-check-args-L1485"
    pyFile := "Python/specialize.c"
    pyFns := ["function_check_args"]
    statement := "function_check_args satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:1485-1500"
    status := .proven
    prop := ``c_Python_specialize_c_function_check_args_L1485_spec
    thm := some ``c_Python_specialize_c_function_check_args_L1485_thm },
  { id := "c-wp-Python-specialize-c-unpack-sequence-fail-kind-L2591"
    pyFile := "Python/specialize.c"
    pyFns := ["unpack_sequence_fail_kind"]
    statement := "unpack_sequence_fail_kind satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:2591-2600"
    status := .proven
    prop := ``c_Python_specialize_c_unpack_sequence_fail_kind_L2591_spec
    thm := some ``c_Python_specialize_c_unpack_sequence_fail_kind_L2591_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-CallFunctionEx-L2803"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_CallFunctionEx"]
    statement := "_Py_Specialize_CallFunctionEx satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:2803-2822"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_CallFunctionEx_L2803_thm },
  { id := "c-wp-Modules-sqlite-connection-c-is-int-config-L2500"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["is_int_config"]
    statement := "is_int_config satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:2500-2541"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_is_int_config_L2500_spec
    thm := some ``c_Modules__sqlite_connection_c_is_int_config_L2500_thm },
  { id := "c-wp-Modules-sqlite-connection-c-get-autocommit-L2610"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["get_autocommit"]
    statement := "get_autocommit satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/connection.c:2610-2623"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_get_autocommit_L2610_spec
    thm := some ``c_Modules__sqlite_connection_c_get_autocommit_L2610_thm },
  { id := "c-wp-Modules-elementtree-c-clear-joined-ptr-L75"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_clear_joined_ptr"]
    statement := "_clear_joined_ptr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:75-80"
    status := .proven
    prop := ``c_Modules__elementtree_c__clear_joined_ptr_L75_spec
    thm := some ``c_Modules__elementtree_c__clear_joined_ptr_L75_thm },
  { id := "c-wp-Modules-elementtree-c-element-get-attrib-L558"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_get_attrib"]
    statement := "element_get_attrib satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:558-571"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_get_attrib_L558_spec
    thm := some ``c_Modules__elementtree_c_element_get_attrib_L558_thm },
  { id := "c-wp-Modules-elementtree-c-element-get-text-L574"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_get_text"]
    statement := "element_get_text satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_elementtree.c:574-592"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_get_text_L574_spec
    thm := some ``c_Modules__elementtree_c_element_get_text_L574_thm },
  { id := "c-wp-Modules-elementtree-c-element-get-tail-L595"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_get_tail"]
    statement := "element_get_tail satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_elementtree.c:595-613"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_get_tail_L595_spec
    thm := some ``c_Modules__elementtree_c_element_get_tail_L595_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-sizeof-impl-L982"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element___sizeof___impl"]
    statement := "_elementtree_Element___sizeof___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:982-993"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element___sizeof___impl_L982_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-keys-impl-L1615"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_keys_impl"]
    statement := "_elementtree_Element_keys_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:1615-1622"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_keys_impl_L1615_thm },
  { id := "c-wp-Modules-sqlite-connection-c-free-callback-contexts-L423"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["free_callback_contexts"]
    statement := "free_callback_contexts satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sqlite/connection.c:423-428"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_free_callback_contexts_L423_spec
    thm := some ``c_Modules__sqlite_connection_c_free_callback_contexts_L423_thm },
  { id := "c-wp-Modules-sqlite-connection-c-print-or-clear-traceback-L925"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["print_or_clear_traceback"]
    statement := "print_or_clear_traceback satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:925-936"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_spec
    thm := some ``c_Modules__sqlite_connection_c_print_or_clear_traceback_L925_thm },
  { id := "c-wp-Modules-sqlite-connection-c-set-sqlite-error-L940"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["set_sqlite_error"]
    statement := "set_sqlite_error satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:940-954"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_set_sqlite_error_L940_spec
    thm := some ``c_Modules__sqlite_connection_c_set_sqlite_error_L940_thm },
  { id := "c-wp-Modules-sqlite-connection-c-decref-callback-context-L1141"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["decref_callback_context"]
    statement := "decref_callback_context satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1141-1150"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_decref_callback_context_L1141_spec
    thm := some ``c_Modules__sqlite_connection_c_decref_callback_context_L1141_thm },
  { id := "c-wp-Modules-sqlite-connection-c-set-callback-context-L1153"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["set_callback_context"]
    statement := "set_callback_context satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1153-1161"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_set_callback_context_L1153_spec
    thm := some ``c_Modules__sqlite_connection_c_set_callback_context_L1153_thm },
  { id := "c-wp-Modules-sqlite-connection-c-destructor-callback-L1164"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["destructor_callback"]
    statement := "destructor_callback satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/connection.c:1164-1173"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_destructor_callback_L1164_spec
    thm := some ``c_Modules__sqlite_connection_c_destructor_callback_L1164_thm },
  { id := "c-wp-Modules-sqlite-connection-c-setlimit-impl-L2467"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["setlimit_impl"]
    statement := "setlimit_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:2467-2480"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_setlimit_impl_L2467_spec
    thm := some ``c_Modules__sqlite_connection_c_setlimit_impl_L2467_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-TrySuspendDetached-L2419"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_TrySuspendDetached"]
    statement := "_PyThreadState_TrySuspendDetached satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2419-2425"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_spec
    thm := some ``c_Python_pystate_c__PyThreadState_TrySuspendDetached_L2419_thm },
  { id := "c-wp-Python-pystate-c-decrement-stoptheworld-countdown-L2455"
    pyFile := "Python/pystate.c"
    pyFns := ["decrement_stoptheworld_countdown"]
    statement := "decrement_stoptheworld_countdown satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:2455-2461"
    status := .proven
    prop := ``c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_spec
    thm := some ``c_Python_pystate_c_decrement_stoptheworld_countdown_L2455_thm }
]

end PyLean.CWP.CWave20c
