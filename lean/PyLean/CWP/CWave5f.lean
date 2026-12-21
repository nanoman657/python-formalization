import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/unionobject.c:513-517` (`union_mro_entries`). -/
def c_Objects_unionobject_c_union_mro_entries_L513_fn : CFunc :=
  { name := "union_mro_entries"
    pyFile := "Objects/unionobject.c"
    lineStart := 513
    lineEnd := 517
    params := ["self", "args"]
    body := (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Cannot subclass %R"), (.var "self")])) }

def c_Objects_unionobject_c_union_mro_entries_L513_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    callCFuncRet c_Objects_unionobject_c_union_mro_entries_L513_fn [a_self, a_args] h = (defaultCEnv "PyErr_Format" [.null, (.str "Cannot subclass %R"), a_self] h).1

theorem c_Objects_unionobject_c_union_mro_entries_L513_thm : c_Objects_unionobject_c_union_mro_entries_L513_spec := by unfold c_Objects_unionobject_c_union_mro_entries_L513_spec c_Objects_unionobject_c_union_mro_entries_L513_fn; c_wp

/-- Mirror of `Python/modsupport.c:15-35` (`_Py_convert_optional_to_ssize_t`). -/
def c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn : CFunc :=
  { name := "_Py_convert_optional_to_ssize_t"
    pyFile := "Python/modsupport.c"
    lineStart := 15
    lineEnd := 35
    params := ["obj", "result"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.ret (.int 1)) (.ifElse (.call "_PyIndex_Check" [(.var "obj")]) (.seq (.callAssign "limit" "PyNumber_AsSsize_t" [(.var "obj"), (.var "PyExc_OverflowError")]) (.ifElse (.binop .and (.binop .eq (.var "limit") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "argument should be integer or None, not '%.200s'"), (.field (.call "__cwp_Py_TYPE" [(.var "obj")]) "tp_name")])) (.ret (.int 0))))) (.seq (.exprStmt (.var "limit")) (.ret (.int 1)))) }

def c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (a_result : CVal),
    (((evalBinOp .eq (.ptr o_obj) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn [(.ptr o_obj), a_result] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_obj) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(.ptr o_obj), .null] (defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).2).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(.ptr o_obj), .null] (defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).2).2).1)).truthy = true → (callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn [(.ptr o_obj), a_result] h = (.int 0))) ∧
    (((evalBinOp .eq (.ptr o_obj) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).1).truthy = true → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(.ptr o_obj), .null] (defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).2).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(.ptr o_obj), .null] (defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).2).2).1)).truthy = false → (callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn [(.ptr o_obj), a_result] h = (.int 1))) ∧
    (((evalBinOp .eq (.ptr o_obj) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "_PyIndex_Check" [(.ptr o_obj)] h).1).truthy = false → ((callCFuncHeap c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn [(.ptr o_obj), a_result] h).exc.isSome = true ∧ callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn [(.ptr o_obj), a_result] h = (.int 0)))

theorem c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_thm : c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_spec := by unfold c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_spec c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_fn; c_wp

/-- Mirror of `Python/modsupport.c:38-48` (`_Py_convert_optional_to_non_negative_ssize_t`). -/
def c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn : CFunc :=
  { name := "_Py_convert_optional_to_non_negative_ssize_t"
    pyFile := "Python/modsupport.c"
    lineStart := 38
    lineEnd := 48
    params := ["obj", "result"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_convert_optional_to_ssize_t" [(.var "obj"), (.var "result")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.binop .lt (.unop .deref (.var "result")) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "argument cannot be negative")])) (.ret (.int 0))) .nop) (.ret (.int 1)))) }

def c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_result : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_convert_optional_to_ssize_t" [a_obj, a_result] h).1)).truthy = true → (callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn [a_obj, a_result] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_convert_optional_to_ssize_t" [a_obj, a_result] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_obj (evalUnOp .addr (.opaque "Py_None" []))) (evalBinOp .lt (evalUnOp .deref a_result) (.int 0)))).truthy = true → ((callCFuncHeap c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn [a_obj, a_result] h).exc.isSome = true ∧ callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn [a_obj, a_result] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_convert_optional_to_ssize_t" [a_obj, a_result] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_obj (evalUnOp .addr (.opaque "Py_None" []))) (evalBinOp .lt (evalUnOp .deref a_result) (.int 0)))).truthy = false → (callCFuncRet c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn [a_obj, a_result] h = (.int 1)))

theorem c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_thm : c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_spec := by unfold c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_spec c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_fn; c_wp

/-- Mirror of `Python/modsupport.c:496-504` (`Py_BuildValue`). -/
def c_Python_modsupport_c_Py_BuildValue_L496_fn : CFunc :=
  { name := "Py_BuildValue"
    pyFile := "Python/modsupport.c"
    lineStart := 496
    lineEnd := 504
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "va_build_value" [(.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_modsupport_c_Py_BuildValue_L496_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    callCFuncRet c_Python_modsupport_c_Py_BuildValue_L496_fn [a_format] h = (defaultCEnv "va_build_value" [a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_modsupport_c_Py_BuildValue_L496_thm : c_Python_modsupport_c_Py_BuildValue_L496_spec := by unfold c_Python_modsupport_c_Py_BuildValue_L496_spec c_Python_modsupport_c_Py_BuildValue_L496_fn; c_wp

/-- Mirror of `Python/modsupport.c:507-515` (`_Py_BuildValue_SizeT`). -/
def c_Python_modsupport_c__Py_BuildValue_SizeT_L507_fn : CFunc :=
  { name := "_Py_BuildValue_SizeT"
    pyFile := "Python/modsupport.c"
    lineStart := 507
    lineEnd := 515
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "va_build_value" [(.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval"))))) }

def c_Python_modsupport_c__Py_BuildValue_SizeT_L507_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    callCFuncRet c_Python_modsupport_c__Py_BuildValue_SizeT_L507_fn [a_format] h = (defaultCEnv "va_build_value" [a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_modsupport_c__Py_BuildValue_SizeT_L507_thm : c_Python_modsupport_c__Py_BuildValue_SizeT_L507_spec := by unfold c_Python_modsupport_c__Py_BuildValue_SizeT_L507_spec c_Python_modsupport_c__Py_BuildValue_SizeT_L507_fn; c_wp

/-- Mirror of `Python/modsupport.c:518-521` (`Py_VaBuildValue`). -/
def c_Python_modsupport_c_Py_VaBuildValue_L518_fn : CFunc :=
  { name := "Py_VaBuildValue"
    pyFile := "Python/modsupport.c"
    lineStart := 518
    lineEnd := 521
    params := ["format", "va"]
    body := (.ret (.call "va_build_value" [(.var "format"), (.var "va")])) }

def c_Python_modsupport_c_Py_VaBuildValue_L518_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal) (a_va : CVal),
    callCFuncRet c_Python_modsupport_c_Py_VaBuildValue_L518_fn [a_format, a_va] h = (defaultCEnv "va_build_value" [a_format, a_va] h).1

theorem c_Python_modsupport_c_Py_VaBuildValue_L518_thm : c_Python_modsupport_c_Py_VaBuildValue_L518_spec := by unfold c_Python_modsupport_c_Py_VaBuildValue_L518_spec c_Python_modsupport_c_Py_VaBuildValue_L518_fn; c_wp

/-- Mirror of `Python/modsupport.c:524-527` (`_Py_VaBuildValue_SizeT`). -/
def c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_fn : CFunc :=
  { name := "_Py_VaBuildValue_SizeT"
    pyFile := "Python/modsupport.c"
    lineStart := 524
    lineEnd := 527
    params := ["format", "va"]
    body := (.ret (.call "va_build_value" [(.var "format"), (.var "va")])) }

def c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal) (a_va : CVal),
    callCFuncRet c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_fn [a_format, a_va] h = (defaultCEnv "va_build_value" [a_format, a_va] h).1

theorem c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_thm : c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_spec := by unfold c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_spec c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_fn; c_wp

/-- Mirror of `Python/modsupport.c:530-550` (`va_build_value`). -/
def c_Python_modsupport_c_va_build_value_L530_fn : CFunc :=
  { name := "va_build_value"
    pyFile := "Python/modsupport.c"
    lineStart := 530
    lineEnd := 550
    params := ["format", "va"]
    body := (.seq (.assignLocal "f" (.var "format")) (.seq (.callAssign "n" "countformat" [(.var "f"), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.exprStmt (.call "__builtin_va_copy" [(.var "lva"), (.var "va")])) (.seq (.ifElse (.binop .eq (.var "n") (.int 1)) (.callAssign "retval" "do_mkvalue" [(.unop .addr (.var "f")), (.unop .addr (.var "lva"))]) (.callAssign "retval" "do_mktuple" [(.unop .addr (.var "f")), (.unop .addr (.var "lva")), (.int 0), (.var "n")])) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "lva")])) (.ret (.var "retval"))))))))) }

def c_Python_modsupport_c_va_build_value_L530_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal) (a_va : CVal),
    (((evalBinOp .lt (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_modsupport_c_va_build_value_L530_fn [a_format, a_va] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_modsupport_c_va_build_value_L530_fn [a_format, a_va] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .lt (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 1))).truthy = true → (callCFuncRet c_Python_modsupport_c_va_build_value_L530_fn [a_format, a_va] h = (defaultCEnv "do_mkvalue" [(evalUnOp .addr a_format), (evalUnOp .addr .null)] (defaultCEnv "__builtin_va_copy" [.null, a_va] (defaultCEnv "countformat" [a_format, (.int 0)] h).2).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "countformat" [a_format, (.int 0)] h).1 (.int 1))).truthy = false → (callCFuncRet c_Python_modsupport_c_va_build_value_L530_fn [a_format, a_va] h = (defaultCEnv "do_mktuple" [(evalUnOp .addr a_format), (evalUnOp .addr .null), (.int 0), (defaultCEnv "countformat" [a_format, (.int 0)] h).1] (defaultCEnv "__builtin_va_copy" [.null, a_va] (defaultCEnv "countformat" [a_format, (.int 0)] h).2).2).1))

theorem c_Python_modsupport_c_va_build_value_L530_thm : c_Python_modsupport_c_va_build_value_L530_spec := by unfold c_Python_modsupport_c_va_build_value_L530_spec c_Python_modsupport_c_va_build_value_L530_fn; c_wp

/-- Mirror of `Python/modsupport.c:630-635` (`PyModule_Add`). -/
def c_Python_modsupport_c_PyModule_Add_L630_fn : CFunc :=
  { name := "PyModule_Add"
    pyFile := "Python/modsupport.c"
    lineStart := 630
    lineEnd := 635
    params := ["mod", "name", "value"]
    body := (.seq (.callAssign "res" "PyModule_AddObjectRef" [(.var "mod"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "value")])) (.ret (.var "res")))) }

def c_Python_modsupport_c_PyModule_Add_L630_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_name : CVal) (o_value : Nat),
    callCFuncRet c_Python_modsupport_c_PyModule_Add_L630_fn [a_mod, a_name, (.ptr o_value)] h = (defaultCEnv "PyModule_AddObjectRef" [a_mod, a_name, (.ptr o_value)] h).1

theorem c_Python_modsupport_c_PyModule_Add_L630_thm : c_Python_modsupport_c_PyModule_Add_L630_spec := by unfold c_Python_modsupport_c_PyModule_Add_L630_spec c_Python_modsupport_c_PyModule_Add_L630_fn; c_wp

/-- Mirror of `Python/modsupport.c:638-645` (`PyModule_AddObject`). -/
def c_Python_modsupport_c_PyModule_AddObject_L638_fn : CFunc :=
  { name := "PyModule_AddObject"
    pyFile := "Python/modsupport.c"
    lineStart := 638
    lineEnd := 645
    params := ["mod", "name", "value"]
    body := (.seq (.callAssign "res" "PyModule_AddObjectRef" [(.var "mod"), (.var "name"), (.var "value")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) .nop) (.ret (.var "res")))) }

def c_Python_modsupport_c_PyModule_AddObject_L638_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_name : CVal) (o_value : Nat),
    (((evalBinOp .eq (defaultCEnv "PyModule_AddObjectRef" [a_mod, a_name, (.ptr o_value)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_modsupport_c_PyModule_AddObject_L638_fn [a_mod, a_name, (.ptr o_value)] h = (defaultCEnv "PyModule_AddObjectRef" [a_mod, a_name, (.ptr o_value)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyModule_AddObjectRef" [a_mod, a_name, (.ptr o_value)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_modsupport_c_PyModule_AddObject_L638_fn [a_mod, a_name, (.ptr o_value)] h = (defaultCEnv "PyModule_AddObjectRef" [a_mod, a_name, (.ptr o_value)] h).1))

theorem c_Python_modsupport_c_PyModule_AddObject_L638_thm : c_Python_modsupport_c_PyModule_AddObject_L638_spec := by unfold c_Python_modsupport_c_PyModule_AddObject_L638_spec c_Python_modsupport_c_PyModule_AddObject_L638_fn; c_wp

/-- Mirror of `Python/modsupport.c:648-651` (`PyModule_AddIntConstant`). -/
def c_Python_modsupport_c_PyModule_AddIntConstant_L648_fn : CFunc :=
  { name := "PyModule_AddIntConstant"
    pyFile := "Python/modsupport.c"
    lineStart := 648
    lineEnd := 651
    params := ["m", "name", "value"]
    body := (.ret (.call "PyModule_Add" [(.var "m"), (.var "name"), (.call "PyLong_FromLong" [(.var "value")])])) }

def c_Python_modsupport_c_PyModule_AddIntConstant_L648_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_name : CVal) (i_value : Int),
    callCFuncRet c_Python_modsupport_c_PyModule_AddIntConstant_L648_fn [a_m, a_name, (.int i_value)] h = (defaultCEnv "PyModule_Add" [a_m, a_name, (defaultCEnv "PyLong_FromLong" [(.int i_value)] h).1] (defaultCEnv "PyLong_FromLong" [(.int i_value)] h).2).1

theorem c_Python_modsupport_c_PyModule_AddIntConstant_L648_thm : c_Python_modsupport_c_PyModule_AddIntConstant_L648_spec := by unfold c_Python_modsupport_c_PyModule_AddIntConstant_L648_spec c_Python_modsupport_c_PyModule_AddIntConstant_L648_fn; c_wp

/-- Mirror of `Python/modsupport.c:654-657` (`PyModule_AddStringConstant`). -/
def c_Python_modsupport_c_PyModule_AddStringConstant_L654_fn : CFunc :=
  { name := "PyModule_AddStringConstant"
    pyFile := "Python/modsupport.c"
    lineStart := 654
    lineEnd := 657
    params := ["m", "name", "value"]
    body := (.ret (.call "PyModule_Add" [(.var "m"), (.var "name"), (.call "PyUnicode_FromString" [(.var "value")])])) }

def c_Python_modsupport_c_PyModule_AddStringConstant_L654_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_name : CVal) (a_value : CVal),
    callCFuncRet c_Python_modsupport_c_PyModule_AddStringConstant_L654_fn [a_m, a_name, a_value] h = (defaultCEnv "PyModule_Add" [a_m, a_name, (defaultCEnv "PyUnicode_FromString" [a_value] h).1] (defaultCEnv "PyUnicode_FromString" [a_value] h).2).1

theorem c_Python_modsupport_c_PyModule_AddStringConstant_L654_thm : c_Python_modsupport_c_PyModule_AddStringConstant_L654_spec := by unfold c_Python_modsupport_c_PyModule_AddStringConstant_L654_spec c_Python_modsupport_c_PyModule_AddStringConstant_L654_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:607-623` (`blob_ass_subscript`). -/
def c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn : CFunc :=
  { name := "blob_ass_subscript"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 607
    lineEnd := 623
    params := ["op", "item", "value"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.call "check_blob" [(.var "self")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyIndex_Check" [(.var "item")]) (.ret (.call "ass_subscript_index" [(.var "self"), (.var "item"), (.var "value")])) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.call "ass_subscript_slice" [(.var "self"), (.var "item"), (.var "value")])) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Blob indices must be integers")])) (.ret (.unop .neg (.int 1)))))))) }

def c_Modules__sqlite_blob_c_blob_ass_subscript_L607_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_item : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn [a_op, a_item, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = false → ((defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).1).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn [a_op, a_item, a_value] h = (defaultCEnv "ass_subscript_index" [a_op, a_item, a_value] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = false → ((defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_item, (evalUnOp .addr .null)] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).1).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn [a_op, a_item, a_value] h = (defaultCEnv "ass_subscript_slice" [a_op, a_item, a_value] (defaultCEnv "_Py_IS_TYPE_impl" [a_item, (evalUnOp .addr .null)] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "check_blob" [a_op] h).1)).truthy = false → ((defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).1).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_item, (evalUnOp .addr .null)] (defaultCEnv "PyIndex_Check" [a_item] (defaultCEnv "check_blob" [a_op] h).2).2).1).truthy = false → ((callCFuncHeap c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn [a_op, a_item, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn [a_op, a_item, a_value] h = (evalUnOp .neg (.int 1))))

theorem c_Modules__sqlite_blob_c_blob_ass_subscript_L607_thm : c_Modules__sqlite_blob_c_blob_ass_subscript_L607_spec := by unfold c_Modules__sqlite_blob_c_blob_ass_subscript_L607_spec c_Modules__sqlite_blob_c_blob_ass_subscript_L607_fn; c_wp

/-- Mirror of `Modules/_sqlite/blob.c:665-674` (`pysqlite_blob_setup_types`). -/
def c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_fn : CFunc :=
  { name := "pysqlite_blob_setup_types"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 665
    lineEnd := 674
    params := ["mod"]
    body := (.seq (.callAssign "type" "PyType_FromModuleAndSpec" [(.var "mod"), (.unop .addr (.var "blob_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "mod")]) (.seq (.assignField (.var "state") "BlobType" (.var "type")) (.ret (.int 0)))))) }

def c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_fn [a_mod] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_fn [a_mod] h = (.int 0)))

theorem c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_thm : c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_spec := by unfold c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_spec c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_fn; c_wp

/-- Mirror of `Objects/unionobject.c:113-129` (`union_richcompare`). -/
def c_Objects_unionobject_c_union_richcompare_L113_fn : CFunc :=
  { name := "union_richcompare"
    pyFile := "Objects/unionobject.c"
    lineStart := 113
    lineEnd := 129
    params := ["a", "b", "op"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "b"), (.unop .addr (.var "_PyUnion_Type"))])) (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3)))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.callAssign "equal" "unions_equal" [(.var "a"), (.var "b")]) (.seq (.ifElse (.binop .eq (.var "equal") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "op") (.int 2)) (.ret (.call "PyBool_FromLong" [(.var "equal")])) (.ret (.call "PyBool_FromLong" [(.unop .not (.var "equal"))])))))) }

def c_Objects_unionobject_c_union_richcompare_L113_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal) (a_op : CVal),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).1) (evalBinOp .and (evalBinOp .ne a_op (.int 2)) (evalBinOp .ne a_op (.int 3))))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_richcompare_L113_fn [a_a, a_b, a_op] h = (evalUnOp .addr .null))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).1) (evalBinOp .and (evalBinOp .ne a_op (.int 2)) (evalBinOp .ne a_op (.int 3))))).truthy = false → ((evalBinOp .eq (defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_richcompare_L113_fn [a_a, a_b, a_op] h = (.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).1) (evalBinOp .and (evalBinOp .ne a_op (.int 2)) (evalBinOp .ne a_op (.int 3))))).truthy = false → ((evalBinOp .eq (defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq a_op (.int 2))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_richcompare_L113_fn [a_a, a_b, a_op] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).1] (defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).2).1)) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).1) (evalBinOp .and (evalBinOp .ne a_op (.int 2)) (evalBinOp .ne a_op (.int 3))))).truthy = false → ((evalBinOp .eq (defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq a_op (.int 2))).truthy = false → (callCFuncRet c_Objects_unionobject_c_union_richcompare_L113_fn [a_a, a_b, a_op] h = (defaultCEnv "PyBool_FromLong" [(evalUnOp .not (defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).1)] (defaultCEnv "unions_equal" [a_a, a_b] (defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr .null)] h).2).2).1))

theorem c_Objects_unionobject_c_union_richcompare_L113_thm : c_Objects_unionobject_c_union_richcompare_L113_spec := by unfold c_Objects_unionobject_c_union_richcompare_L113_spec c_Objects_unionobject_c_union_richcompare_L113_fn; c_wp

/-- Mirror of `Objects/unionobject.c:160-165` (`unionbuilder_finalize`). -/
def c_Objects_unionobject_c_unionbuilder_finalize_L160_fn : CFunc :=
  { name := "unionbuilder_finalize"
    pyFile := "Objects/unionobject.c"
    lineStart := 160
    lineEnd := 165
    params := ["ub"]
    body := (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "ub") "args")])) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "ub") "hashable_args")])) (.exprStmt (.call "Py_XDECREF" [(.field (.var "ub") "unhashable_args")])))) }

def c_Objects_unionobject_c_unionbuilder_finalize_L160_spec : Prop :=
  ∀ (h : CHeap) (o_ub : Nat),
    (callCFuncHeap c_Objects_unionobject_c_unionbuilder_finalize_L160_fn [(.ptr o_ub)] h).fields = ((defaultCEnv "Py_XDECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2.fields o_ub "hashable_args")] (defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2).2.fields o_ub "unhashable_args")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2.fields o_ub "hashable_args")] (defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2).2).2).fields ∧
    (callCFuncHeap c_Objects_unionobject_c_unionbuilder_finalize_L160_fn [(.ptr o_ub)] h).exc = ((defaultCEnv "Py_XDECREF" [((defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2.fields o_ub "hashable_args")] (defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2).2.fields o_ub "unhashable_args")] (defaultCEnv "Py_DECREF" [((defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2.fields o_ub "hashable_args")] (defaultCEnv "Py_DECREF" [(h.fields o_ub "args")] h).2).2).2).exc

theorem c_Objects_unionobject_c_unionbuilder_finalize_L160_thm : c_Objects_unionobject_c_unionbuilder_finalize_L160_spec := by unfold c_Objects_unionobject_c_unionbuilder_finalize_L160_spec c_Objects_unionobject_c_unionbuilder_finalize_L160_fn; c_wp

/-- Mirror of `Objects/unionobject.c:364-371` (`union_parameters`). -/
def c_Objects_unionobject_c_union_parameters_L364_fn : CFunc :=
  { name := "union_parameters"
    pyFile := "Objects/unionobject.c"
    lineStart := 364
    lineEnd := 371
    params := ["self", "_unused_unused"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.binop .lt (.call "union_init_parameters" [(.var "alias")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "alias") "parameters")])))) }

def c_Objects_unionobject_c_union_parameters_L364_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_unused : CVal),
    (((evalBinOp .lt (defaultCEnv "union_init_parameters" [(.ptr o_self)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_parameters_L364_fn [(.ptr o_self), a__unused_unused] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "union_init_parameters" [(.ptr o_self)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_union_parameters_L364_fn [(.ptr o_self), a__unused_unused] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "union_init_parameters" [(.ptr o_self)] h).2.fields o_self "parameters")] (defaultCEnv "union_init_parameters" [(.ptr o_self)] h).2).1))

theorem c_Objects_unionobject_c_union_parameters_L364_thm : c_Objects_unionobject_c_union_parameters_L364_spec := by unfold c_Objects_unionobject_c_union_parameters_L364_spec c_Objects_unionobject_c_union_parameters_L364_fn; c_wp

/-- Mirror of `Objects/unionobject.c:374-377` (`union_name`). -/
def c_Objects_unionobject_c_union_name_L374_fn : CFunc :=
  { name := "union_name"
    pyFile := "Objects/unionobject.c"
    lineStart := 374
    lineEnd := 377
    params := ["_unused_self", "_unused_ignored"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "Union")])) }

def c_Objects_unionobject_c_union_name_L374_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_unionobject_c_union_name_L374_fn [a__unused_self, a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(.str "Union")] h).1

theorem c_Objects_unionobject_c_union_name_L374_thm : c_Objects_unionobject_c_union_name_L374_spec := by unfold c_Objects_unionobject_c_union_name_L374_spec c_Objects_unionobject_c_union_name_L374_fn; c_wp

/-- Mirror of `Objects/unionobject.c:380-383` (`union_origin`). -/
def c_Objects_unionobject_c_union_origin_L380_fn : CFunc :=
  { name := "union_origin"
    pyFile := "Objects/unionobject.c"
    lineStart := 380
    lineEnd := 383
    params := ["_unused_self", "_unused_ignored"]
    body := (.ret (.call "_Py_NewRef" [(.unop .addr (.var "_PyUnion_Type"))])) }

def c_Objects_unionobject_c_union_origin_L380_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_unionobject_c_union_origin_L380_fn [a__unused_self, a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr .null)] h).1

theorem c_Objects_unionobject_c_union_origin_L380_thm : c_Objects_unionobject_c_union_origin_L380_spec := by unfold c_Objects_unionobject_c_union_origin_L380_spec c_Objects_unionobject_c_union_origin_L380_fn; c_wp

/-- Mirror of `Objects/unionobject.c:439-443` (`_Py_union_args`). -/
def c_Objects_unionobject_c__Py_union_args_L439_fn : CFunc :=
  { name := "_Py_union_args"
    pyFile := "Objects/unionobject.c"
    lineStart := 439
    lineEnd := 443
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.field (.var "self") "args"))) }

def c_Objects_unionobject_c__Py_union_args_L439_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_unionobject_c__Py_union_args_L439_fn [(.ptr o_self)] h = (h.fields o_self "args")

theorem c_Objects_unionobject_c__Py_union_args_L439_thm : c_Objects_unionobject_c__Py_union_args_L439_spec := by unfold c_Objects_unionobject_c__Py_union_args_L439_spec c_Objects_unionobject_c__Py_union_args_L439_fn; c_wp

/-- Mirror of `Objects/unionobject.c:446-461` (`call_typing_func_object`). -/
def c_Objects_unionobject_c_call_typing_func_object_L446_fn : CFunc :=
  { name := "call_typing_func_object"
    pyFile := "Objects/unionobject.c"
    lineStart := 446
    lineEnd := 461
    params := ["name", "args", "nargs"]
    body := (.seq (.callAssign "typing" "PyImport_ImportModule" [(.str "typing")]) (.seq (.ifElse (.binop .eq (.var "typing") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "func" "PyObject_GetAttrString" [(.var "typing"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typing")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyObject_Vectorcall" [(.var "func"), (.var "args"), (.var "nargs"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typing")])) (.ret (.var "result"))))))))) }

def c_Objects_unionobject_c_call_typing_func_object_L446_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_args : CVal) (a_nargs : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_call_typing_func_object_L446_fn [a_name, a_args, a_nargs] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_call_typing_func_object_L446_fn [a_name, a_args, a_nargs] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_call_typing_func_object_L446_fn [a_name, a_args, a_nargs] h = (defaultCEnv "PyObject_Vectorcall" [(defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1, a_args, a_nargs, (.int 0)] (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).2).1))

theorem c_Objects_unionobject_c_call_typing_func_object_L446_thm : c_Objects_unionobject_c_call_typing_func_object_L446_spec := by unfold c_Objects_unionobject_c_call_typing_func_object_L446_spec c_Objects_unionobject_c_call_typing_func_object_L446_fn; c_wp

/-- Mirror of `Objects/unionobject.c:464-482` (`type_check`). -/
def c_Objects_unionobject_c_type_check_L464_fn : CFunc :=
  { name := "type_check"
    pyFile := "Objects/unionobject.c"
    lineStart := 464
    lineEnd := 482
    params := ["arg", "msg"]
    body := (.seq (.ifElse (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "_Py_TYPE_impl" [(.var "arg")])) .nop) (.seq (.ifElse (.call "is_unionable" [(.var "arg")]) (.ret (.call "_Py_NewRef" [(.var "arg")])) .nop) (.seq (.callAssign "message_str" "PyUnicode_FromString" [(.var "msg")]) (.seq (.ifElse (.binop .eq (.var "message_str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "arg"), (.var "message_str")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_type_check"), (.var "args"), (.int 2)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "message_str")])) (.ret (.var "result"))))))))) }

def c_Objects_unionobject_c_type_check_L464_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_msg : CVal),
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_unionobject_c_type_check_L464_fn [a_arg, a_msg] h = (defaultCEnv "_Py_TYPE_impl" [a_arg] h).1)) ∧
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "is_unionable" [a_arg] h).1).truthy = true → (callCFuncRet c_Objects_unionobject_c_type_check_L464_fn [a_arg, a_msg] h = (defaultCEnv "_Py_NewRef" [a_arg] (defaultCEnv "is_unionable" [a_arg] h).2).1)) ∧
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "is_unionable" [a_arg] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_msg] (defaultCEnv "is_unionable" [a_arg] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_type_check_L464_fn [a_arg, a_msg] h = (.int 0))) ∧
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((defaultCEnv "is_unionable" [a_arg] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_msg] (defaultCEnv "is_unionable" [a_arg] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_type_check_L464_fn [a_arg, a_msg] h = (defaultCEnv "call_typing_func_object" [(.str "_type_check"), (.opaque "init_list" [a_arg, (defaultCEnv "PyUnicode_FromString" [a_msg] (defaultCEnv "is_unionable" [a_arg] h).2).1]), (.int 2)] (defaultCEnv "PyUnicode_FromString" [a_msg] (defaultCEnv "is_unionable" [a_arg] h).2).2).1))

theorem c_Objects_unionobject_c_type_check_L464_thm : c_Objects_unionobject_c_type_check_L464_spec := by unfold c_Objects_unionobject_c_type_check_L464_spec c_Objects_unionobject_c_type_check_L464_fn; c_wp

/-- Mirror of `Objects/unionobject.c:507-510` (`union_class_getitem`). -/
def c_Objects_unionobject_c_union_class_getitem_L507_fn : CFunc :=
  { name := "union_class_getitem"
    pyFile := "Objects/unionobject.c"
    lineStart := 507
    lineEnd := 510
    params := ["cls", "args"]
    body := (.ret (.call "_Py_union_from_tuple" [(.var "args")])) }

def c_Objects_unionobject_c_union_class_getitem_L507_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_args : CVal),
    callCFuncRet c_Objects_unionobject_c_union_class_getitem_L507_fn [a_cls, a_args] h = (defaultCEnv "_Py_union_from_tuple" [a_args] h).1

theorem c_Objects_unionobject_c_union_class_getitem_L507_thm : c_Objects_unionobject_c_union_class_getitem_L507_spec := by unfold c_Objects_unionobject_c_union_class_getitem_L507_spec c_Objects_unionobject_c_union_class_getitem_L507_fn; c_wp

/-- Mirror of `Python/modsupport.c:660-670` (`PyModule_AddType`). -/
def c_Python_modsupport_c_PyModule_AddType_L660_fn : CFunc :=
  { name := "PyModule_AddType"
    pyFile := "Python/modsupport.c"
    lineStart := 660
    lineEnd := 670
    params := ["module", "type"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "_PyType_IsReady" [(.var "type")])) (.binop .lt (.call "PyType_Ready" [(.var "type")]) (.int 0))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "name" "_PyType_Name" [(.var "type")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "name") (.int 0))])) (.ret (.call "PyModule_AddObjectRef" [(.var "module"), (.var "name"), (.var "type")]))))) }

def c_Python_modsupport_c_PyModule_AddType_L660_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_type : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "_PyType_IsReady" [a_type] h).1) (evalBinOp .lt (defaultCEnv "PyType_Ready" [a_type] (defaultCEnv "_PyType_IsReady" [a_type] h).2).1 (.int 0)))).truthy = true → (callCFuncRet c_Python_modsupport_c_PyModule_AddType_L660_fn [a_module, a_type] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "_PyType_IsReady" [a_type] h).1) (evalBinOp .lt (defaultCEnv "PyType_Ready" [a_type] (defaultCEnv "_PyType_IsReady" [a_type] h).2).1 (.int 0)))).truthy = false → (callCFuncRet c_Python_modsupport_c_PyModule_AddType_L660_fn [a_module, a_type] h = (defaultCEnv "PyModule_AddObjectRef" [a_module, (defaultCEnv "_PyType_Name" [a_type] (defaultCEnv "PyType_Ready" [a_type] (defaultCEnv "_PyType_IsReady" [a_type] h).2).2).1, a_type] (defaultCEnv "_PyType_Name" [a_type] (defaultCEnv "PyType_Ready" [a_type] (defaultCEnv "_PyType_IsReady" [a_type] h).2).2).2).1))

theorem c_Python_modsupport_c_PyModule_AddType_L660_thm : c_Python_modsupport_c_PyModule_AddType_L660_spec := by unfold c_Python_modsupport_c_PyModule_AddType_L660_spec c_Python_modsupport_c_PyModule_AddType_L660_fn; c_wp

/-- Mirror of `Python/modsupport.c:790-793` (`Py_PACK_FULL_VERSION`). -/
def c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_fn : CFunc :=
  { name := "Py_PACK_FULL_VERSION"
    pyFile := "Python/modsupport.c"
    lineStart := 790
    lineEnd := 793
    params := ["x", "y", "z", "level", "serial"]
    body := (.ret (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .shl (.binop .band (.var "x") (.int 255)) (.int 24)) (.binop .shl (.binop .band (.var "y") (.int 255)) (.int 16))) (.binop .shl (.binop .band (.var "z") (.int 255)) (.int 8))) (.binop .shl (.binop .band (.var "level") (.int 15)) (.int 4))) (.binop .shl (.binop .band (.var "serial") (.int 15)) (.int 0)))) }

def c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_y : CVal) (a_z : CVal) (a_level : CVal) (a_serial : CVal),
    callCFuncRet c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_fn [a_x, a_y, a_z, a_level, a_serial] h = (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (evalBinOp .band a_x (.int 255)) (.int 24)) (evalBinOp .shl (evalBinOp .band a_y (.int 255)) (.int 16))) (evalBinOp .shl (evalBinOp .band a_z (.int 255)) (.int 8))) (evalBinOp .shl (evalBinOp .band a_level (.int 15)) (.int 4))) (evalBinOp .shl (evalBinOp .band a_serial (.int 15)) (.int 0)))

theorem c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_thm : c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_spec := by unfold c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_spec c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_fn; c_wp

/-- Mirror of `Python/modsupport.c:797-800` (`Py_PACK_VERSION`). -/
def c_Python_modsupport_c_Py_PACK_VERSION_L797_fn : CFunc :=
  { name := "Py_PACK_VERSION"
    pyFile := "Python/modsupport.c"
    lineStart := 797
    lineEnd := 800
    params := ["x", "y"]
    body := (.ret (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .shl (.binop .band (.var "x") (.int 255)) (.int 24)) (.binop .shl (.binop .band (.var "y") (.int 255)) (.int 16))) (.binop .shl (.binop .band (.int 0) (.int 255)) (.int 8))) (.binop .shl (.binop .band (.int 0) (.int 15)) (.int 4))) (.binop .shl (.binop .band (.int 0) (.int 15)) (.int 0)))) }

def c_Python_modsupport_c_Py_PACK_VERSION_L797_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_y : CVal),
    callCFuncRet c_Python_modsupport_c_Py_PACK_VERSION_L797_fn [a_x, a_y] h = (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (evalBinOp .band a_x (.int 255)) (.int 24)) (evalBinOp .shl (evalBinOp .band a_y (.int 255)) (.int 16))) (evalBinOp .shl (evalBinOp .band (.int 0) (.int 255)) (.int 8))) (evalBinOp .shl (evalBinOp .band (.int 0) (.int 15)) (.int 4))) (evalBinOp .shl (evalBinOp .band (.int 0) (.int 15)) (.int 0)))

theorem c_Python_modsupport_c_Py_PACK_VERSION_L797_thm : c_Python_modsupport_c_Py_PACK_VERSION_L797_spec := by unfold c_Python_modsupport_c_Py_PACK_VERSION_L797_spec c_Python_modsupport_c_Py_PACK_VERSION_L797_fn; c_wp

/-- Mirror of `Objects/exceptions.c:374-381` (`BaseException___traceback___get_impl`). -/
def c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_fn : CFunc :=
  { name := "BaseException___traceback___get_impl"
    pyFile := "Objects/exceptions.c"
    lineStart := 374
    lineEnd := 381
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "traceback") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "self") "traceback")]))) }

def c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "traceback") (.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_self "traceback") (.int 0))).truthy = false → (callCFuncRet c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "traceback")] h).1))

theorem c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_thm : c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_spec := by unfold c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_spec c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_fn; c_wp

/-- Mirror of `Objects/exceptions.c:421-428` (`BaseException___context___get_impl`). -/
def c_Objects_exceptions_c_BaseException___context___get_impl_L421_fn : CFunc :=
  { name := "BaseException___context___get_impl"
    pyFile := "Objects/exceptions.c"
    lineStart := 421
    lineEnd := 428
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "context") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "self") "context")]))) }

def c_Objects_exceptions_c_BaseException___context___get_impl_L421_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "context") (.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseException___context___get_impl_L421_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_self "context") (.int 0))).truthy = false → (callCFuncRet c_Objects_exceptions_c_BaseException___context___get_impl_L421_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "context")] h).1))

theorem c_Objects_exceptions_c_BaseException___context___get_impl_L421_thm : c_Objects_exceptions_c_BaseException___context___get_impl_L421_spec := by unfold c_Objects_exceptions_c_BaseException___context___get_impl_L421_spec c_Objects_exceptions_c_BaseException___context___get_impl_L421_fn; c_wp

/-- Mirror of `Objects/exceptions.c:465-472` (`BaseException___cause___get_impl`). -/
def c_Objects_exceptions_c_BaseException___cause___get_impl_L465_fn : CFunc :=
  { name := "BaseException___cause___get_impl"
    pyFile := "Objects/exceptions.c"
    lineStart := 465
    lineEnd := 472
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "cause") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "self") "cause")]))) }

def c_Objects_exceptions_c_BaseException___cause___get_impl_L465_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "cause") (.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseException___cause___get_impl_L465_fn [(.ptr o_self)] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (h.fields o_self "cause") (.int 0))).truthy = false → (callCFuncRet c_Objects_exceptions_c_BaseException___cause___get_impl_L465_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "cause")] h).1))

theorem c_Objects_exceptions_c_BaseException___cause___get_impl_L465_thm : c_Objects_exceptions_c_BaseException___cause___get_impl_L465_spec := by unfold c_Objects_exceptions_c_BaseException___cause___get_impl_L465_spec c_Objects_exceptions_c_BaseException___cause___get_impl_L465_fn; c_wp

/-- Mirror of `Objects/exceptions.c:515-522` (`PyException_GetTraceback`). -/
def c_Objects_exceptions_c_PyException_GetTraceback_L515_fn : CFunc :=
  { name := "PyException_GetTraceback"
    pyFile := "Objects/exceptions.c"
    lineStart := 515
    lineEnd := 522
    params := ["self"]
    body := (.seq (.callAssign "traceback" "_Py_XNewRef" [(.field (.call "PyBaseExceptionObject_CAST" [(.var "self")]) "traceback")]) (.ret (.var "traceback"))) }

def c_Objects_exceptions_c_PyException_GetTraceback_L515_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_exceptions_c_PyException_GetTraceback_L515_fn [a_self] h = (defaultCEnv "_Py_XNewRef" [(match (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).1 with | CVal.ptr o => (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2.fields o "traceback" | v => CVal.opaque "field:traceback" [v])] (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2).1

theorem c_Objects_exceptions_c_PyException_GetTraceback_L515_thm : c_Objects_exceptions_c_PyException_GetTraceback_L515_spec := by unfold c_Objects_exceptions_c_PyException_GetTraceback_L515_spec c_Objects_exceptions_c_PyException_GetTraceback_L515_fn; c_wp

/-- Mirror of `Objects/exceptions.c:526-533` (`PyException_SetTraceback`). -/
def c_Objects_exceptions_c_PyException_SetTraceback_L526_fn : CFunc :=
  { name := "PyException_SetTraceback"
    pyFile := "Objects/exceptions.c"
    lineStart := 526
    lineEnd := 533
    params := ["self", "tb"]
    body := (.seq (.callAssign "res" "BaseException___traceback___set_impl" [(.call "PyBaseExceptionObject_CAST" [(.var "self")]), (.var "tb")]) (.ret (.var "res"))) }

def c_Objects_exceptions_c_PyException_SetTraceback_L526_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_tb : CVal),
    callCFuncRet c_Objects_exceptions_c_PyException_SetTraceback_L526_fn [a_self, a_tb] h = (defaultCEnv "BaseException___traceback___set_impl" [(defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).1, a_tb] (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2).1

theorem c_Objects_exceptions_c_PyException_SetTraceback_L526_thm : c_Objects_exceptions_c_PyException_SetTraceback_L526_spec := by unfold c_Objects_exceptions_c_PyException_SetTraceback_L526_spec c_Objects_exceptions_c_PyException_SetTraceback_L526_fn; c_wp

/-- Mirror of `Objects/exceptions.c:536-543` (`PyException_GetCause`). -/
def c_Objects_exceptions_c_PyException_GetCause_L536_fn : CFunc :=
  { name := "PyException_GetCause"
    pyFile := "Objects/exceptions.c"
    lineStart := 536
    lineEnd := 543
    params := ["self"]
    body := (.seq (.callAssign "cause" "_Py_XNewRef" [(.field (.call "PyBaseExceptionObject_CAST" [(.var "self")]) "cause")]) (.ret (.var "cause"))) }

def c_Objects_exceptions_c_PyException_GetCause_L536_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_exceptions_c_PyException_GetCause_L536_fn [a_self] h = (defaultCEnv "_Py_XNewRef" [(match (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).1 with | CVal.ptr o => (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2.fields o "cause" | v => CVal.opaque "field:cause" [v])] (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2).1

theorem c_Objects_exceptions_c_PyException_GetCause_L536_thm : c_Objects_exceptions_c_PyException_GetCause_L536_spec := by unfold c_Objects_exceptions_c_PyException_GetCause_L536_spec c_Objects_exceptions_c_PyException_GetCause_L536_fn; c_wp

/-- Mirror of `Objects/exceptions.c:557-564` (`PyException_GetContext`). -/
def c_Objects_exceptions_c_PyException_GetContext_L557_fn : CFunc :=
  { name := "PyException_GetContext"
    pyFile := "Objects/exceptions.c"
    lineStart := 557
    lineEnd := 564
    params := ["self"]
    body := (.seq (.callAssign "context" "_Py_XNewRef" [(.field (.call "PyBaseExceptionObject_CAST" [(.var "self")]) "context")]) (.ret (.var "context"))) }

def c_Objects_exceptions_c_PyException_GetContext_L557_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_exceptions_c_PyException_GetContext_L557_fn [a_self] h = (defaultCEnv "_Py_XNewRef" [(match (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).1 with | CVal.ptr o => (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2.fields o "context" | v => CVal.opaque "field:context" [v])] (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2).1

theorem c_Objects_exceptions_c_PyException_GetContext_L557_thm : c_Objects_exceptions_c_PyException_GetContext_L557_spec := by unfold c_Objects_exceptions_c_PyException_GetContext_L557_spec c_Objects_exceptions_c_PyException_GetContext_L557_fn; c_wp

/-- Mirror of `Objects/exceptions.c:576-583` (`PyException_GetArgs`). -/
def c_Objects_exceptions_c_PyException_GetArgs_L576_fn : CFunc :=
  { name := "PyException_GetArgs"
    pyFile := "Objects/exceptions.c"
    lineStart := 576
    lineEnd := 583
    params := ["self"]
    body := (.seq (.callAssign "args" "_Py_NewRef" [(.field (.call "PyBaseExceptionObject_CAST" [(.var "self")]) "args")]) (.ret (.var "args"))) }

def c_Objects_exceptions_c_PyException_GetArgs_L576_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_exceptions_c_PyException_GetArgs_L576_fn [a_self] h = (defaultCEnv "_Py_NewRef" [(match (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).1 with | CVal.ptr o => (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2.fields o "args" | v => CVal.opaque "field:args" [v])] (defaultCEnv "PyBaseExceptionObject_CAST" [a_self] h).2).1

theorem c_Objects_exceptions_c_PyException_GetArgs_L576_thm : c_Objects_exceptions_c_PyException_GetArgs_L576_spec := by unfold c_Objects_exceptions_c_PyException_GetArgs_L576_spec c_Objects_exceptions_c_PyException_GetArgs_L576_fn; c_wp

/-- Mirror of `Objects/exceptions.c:595-599` (`PyExceptionClass_Name`). -/
def c_Objects_exceptions_c_PyExceptionClass_Name_L595_fn : CFunc :=
  { name := "PyExceptionClass_Name"
    pyFile := "Objects/exceptions.c"
    lineStart := 595
    lineEnd := 599
    params := ["ob"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.field (.var "ob") "tp_name"))) }

def c_Objects_exceptions_c_PyExceptionClass_Name_L595_spec : Prop :=
  ∀ (h : CHeap) (o_ob : Nat),
    callCFuncRet c_Objects_exceptions_c_PyExceptionClass_Name_L595_fn [(.ptr o_ob)] h = (h.fields o_ob "tp_name")

theorem c_Objects_exceptions_c_PyExceptionClass_Name_L595_thm : c_Objects_exceptions_c_PyExceptionClass_Name_L595_spec := by unfold c_Objects_exceptions_c_PyExceptionClass_Name_L595_spec c_Objects_exceptions_c_PyExceptionClass_Name_L595_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-unionobject-c-union-mro-entries-L513"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_mro_entries"]
    statement := "union_mro_entries satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unionobject.c:513-517"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_mro_entries_L513_spec
    thm := some ``c_Objects_unionobject_c_union_mro_entries_L513_thm },
  { id := "c-wp-Python-modsupport-c-Py-convert-optional-to-ssize-t-L15"
    pyFile := "Python/modsupport.c"
    pyFns := ["_Py_convert_optional_to_ssize_t"]
    statement := "_Py_convert_optional_to_ssize_t satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/modsupport.c:15-35"
    status := .proven
    prop := ``c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_spec
    thm := some ``c_Python_modsupport_c__Py_convert_optional_to_ssize_t_L15_thm },
  { id := "c-wp-Python-modsupport-c-Py-convert-optional-to-non-negative-ssize-t-L38"
    pyFile := "Python/modsupport.c"
    pyFns := ["_Py_convert_optional_to_non_negative_ssize_t"]
    statement := "_Py_convert_optional_to_non_negative_ssize_t satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/modsupport.c:38-48"
    status := .proven
    prop := ``c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_spec
    thm := some ``c_Python_modsupport_c__Py_convert_optional_to_non_negative_ssize_t_L38_thm },
  { id := "c-wp-Python-modsupport-c-Py-BuildValue-L496"
    pyFile := "Python/modsupport.c"
    pyFns := ["Py_BuildValue"]
    statement := "Py_BuildValue satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:496-504"
    status := .proven
    prop := ``c_Python_modsupport_c_Py_BuildValue_L496_spec
    thm := some ``c_Python_modsupport_c_Py_BuildValue_L496_thm },
  { id := "c-wp-Python-modsupport-c-Py-BuildValue-SizeT-L507"
    pyFile := "Python/modsupport.c"
    pyFns := ["_Py_BuildValue_SizeT"]
    statement := "_Py_BuildValue_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:507-515"
    status := .proven
    prop := ``c_Python_modsupport_c__Py_BuildValue_SizeT_L507_spec
    thm := some ``c_Python_modsupport_c__Py_BuildValue_SizeT_L507_thm },
  { id := "c-wp-Python-modsupport-c-Py-VaBuildValue-L518"
    pyFile := "Python/modsupport.c"
    pyFns := ["Py_VaBuildValue"]
    statement := "Py_VaBuildValue satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:518-521"
    status := .proven
    prop := ``c_Python_modsupport_c_Py_VaBuildValue_L518_spec
    thm := some ``c_Python_modsupport_c_Py_VaBuildValue_L518_thm },
  { id := "c-wp-Python-modsupport-c-Py-VaBuildValue-SizeT-L524"
    pyFile := "Python/modsupport.c"
    pyFns := ["_Py_VaBuildValue_SizeT"]
    statement := "_Py_VaBuildValue_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:524-527"
    status := .proven
    prop := ``c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_spec
    thm := some ``c_Python_modsupport_c__Py_VaBuildValue_SizeT_L524_thm },
  { id := "c-wp-Python-modsupport-c-va-build-value-L530"
    pyFile := "Python/modsupport.c"
    pyFns := ["va_build_value"]
    statement := "va_build_value satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/modsupport.c:530-550"
    status := .proven
    prop := ``c_Python_modsupport_c_va_build_value_L530_spec
    thm := some ``c_Python_modsupport_c_va_build_value_L530_thm },
  { id := "c-wp-Python-modsupport-c-PyModule-Add-L630"
    pyFile := "Python/modsupport.c"
    pyFns := ["PyModule_Add"]
    statement := "PyModule_Add satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:630-635"
    status := .proven
    prop := ``c_Python_modsupport_c_PyModule_Add_L630_spec
    thm := some ``c_Python_modsupport_c_PyModule_Add_L630_thm },
  { id := "c-wp-Python-modsupport-c-PyModule-AddObject-L638"
    pyFile := "Python/modsupport.c"
    pyFns := ["PyModule_AddObject"]
    statement := "PyModule_AddObject satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/modsupport.c:638-645"
    status := .proven
    prop := ``c_Python_modsupport_c_PyModule_AddObject_L638_spec
    thm := some ``c_Python_modsupport_c_PyModule_AddObject_L638_thm },
  { id := "c-wp-Python-modsupport-c-PyModule-AddIntConstant-L648"
    pyFile := "Python/modsupport.c"
    pyFns := ["PyModule_AddIntConstant"]
    statement := "PyModule_AddIntConstant satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:648-651"
    status := .proven
    prop := ``c_Python_modsupport_c_PyModule_AddIntConstant_L648_spec
    thm := some ``c_Python_modsupport_c_PyModule_AddIntConstant_L648_thm },
  { id := "c-wp-Python-modsupport-c-PyModule-AddStringConstant-L654"
    pyFile := "Python/modsupport.c"
    pyFns := ["PyModule_AddStringConstant"]
    statement := "PyModule_AddStringConstant satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:654-657"
    status := .proven
    prop := ``c_Python_modsupport_c_PyModule_AddStringConstant_L654_spec
    thm := some ``c_Python_modsupport_c_PyModule_AddStringConstant_L654_thm },
  { id := "c-wp-Modules-sqlite-blob-c-blob-ass-subscript-L607"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["blob_ass_subscript"]
    statement := "blob_ass_subscript satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/blob.c:607-623"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_blob_ass_subscript_L607_spec
    thm := some ``c_Modules__sqlite_blob_c_blob_ass_subscript_L607_thm },
  { id := "c-wp-Modules-sqlite-blob-c-pysqlite-blob-setup-types-L665"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["pysqlite_blob_setup_types"]
    statement := "pysqlite_blob_setup_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/blob.c:665-674"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_spec
    thm := some ``c_Modules__sqlite_blob_c_pysqlite_blob_setup_types_L665_thm },
  { id := "c-wp-Objects-unionobject-c-union-richcompare-L113"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_richcompare"]
    statement := "union_richcompare satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unionobject.c:113-129"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_richcompare_L113_spec
    thm := some ``c_Objects_unionobject_c_union_richcompare_L113_thm },
  { id := "c-wp-Objects-unionobject-c-unionbuilder-finalize-L160"
    pyFile := "Objects/unionobject.c"
    pyFns := ["unionbuilder_finalize"]
    statement := "unionbuilder_finalize satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unionobject.c:160-165"
    status := .proven
    prop := ``c_Objects_unionobject_c_unionbuilder_finalize_L160_spec
    thm := some ``c_Objects_unionobject_c_unionbuilder_finalize_L160_thm },
  { id := "c-wp-Objects-unionobject-c-union-parameters-L364"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_parameters"]
    statement := "union_parameters satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unionobject.c:364-371"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_parameters_L364_spec
    thm := some ``c_Objects_unionobject_c_union_parameters_L364_thm },
  { id := "c-wp-Objects-unionobject-c-union-name-L374"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_name"]
    statement := "union_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unionobject.c:374-377"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_name_L374_spec
    thm := some ``c_Objects_unionobject_c_union_name_L374_thm },
  { id := "c-wp-Objects-unionobject-c-union-origin-L380"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_origin"]
    statement := "union_origin satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unionobject.c:380-383"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_origin_L380_spec
    thm := some ``c_Objects_unionobject_c_union_origin_L380_thm },
  { id := "c-wp-Objects-unionobject-c-Py-union-args-L439"
    pyFile := "Objects/unionobject.c"
    pyFns := ["_Py_union_args"]
    statement := "_Py_union_args satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unionobject.c:439-443"
    status := .proven
    prop := ``c_Objects_unionobject_c__Py_union_args_L439_spec
    thm := some ``c_Objects_unionobject_c__Py_union_args_L439_thm },
  { id := "c-wp-Objects-unionobject-c-call-typing-func-object-L446"
    pyFile := "Objects/unionobject.c"
    pyFns := ["call_typing_func_object"]
    statement := "call_typing_func_object satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unionobject.c:446-461"
    status := .proven
    prop := ``c_Objects_unionobject_c_call_typing_func_object_L446_spec
    thm := some ``c_Objects_unionobject_c_call_typing_func_object_L446_thm },
  { id := "c-wp-Objects-unionobject-c-type-check-L464"
    pyFile := "Objects/unionobject.c"
    pyFns := ["type_check"]
    statement := "type_check satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unionobject.c:464-482"
    status := .proven
    prop := ``c_Objects_unionobject_c_type_check_L464_spec
    thm := some ``c_Objects_unionobject_c_type_check_L464_thm },
  { id := "c-wp-Objects-unionobject-c-union-class-getitem-L507"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_class_getitem"]
    statement := "union_class_getitem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unionobject.c:507-510"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_class_getitem_L507_spec
    thm := some ``c_Objects_unionobject_c_union_class_getitem_L507_thm },
  { id := "c-wp-Python-modsupport-c-PyModule-AddType-L660"
    pyFile := "Python/modsupport.c"
    pyFns := ["PyModule_AddType"]
    statement := "PyModule_AddType satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/modsupport.c:660-670"
    status := .proven
    prop := ``c_Python_modsupport_c_PyModule_AddType_L660_spec
    thm := some ``c_Python_modsupport_c_PyModule_AddType_L660_thm },
  { id := "c-wp-Python-modsupport-c-Py-PACK-FULL-VERSION-L790"
    pyFile := "Python/modsupport.c"
    pyFns := ["Py_PACK_FULL_VERSION"]
    statement := "Py_PACK_FULL_VERSION satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:790-793"
    status := .proven
    prop := ``c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_spec
    thm := some ``c_Python_modsupport_c_Py_PACK_FULL_VERSION_L790_thm },
  { id := "c-wp-Python-modsupport-c-Py-PACK-VERSION-L797"
    pyFile := "Python/modsupport.c"
    pyFns := ["Py_PACK_VERSION"]
    statement := "Py_PACK_VERSION satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/modsupport.c:797-800"
    status := .proven
    prop := ``c_Python_modsupport_c_Py_PACK_VERSION_L797_spec
    thm := some ``c_Python_modsupport_c_Py_PACK_VERSION_L797_thm },
  { id := "c-wp-Objects-exceptions-c-BaseException-traceback-get-impl-L374"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseException___traceback___get_impl"]
    statement := "BaseException___traceback___get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:374-381"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_spec
    thm := some ``c_Objects_exceptions_c_BaseException___traceback___get_impl_L374_thm },
  { id := "c-wp-Objects-exceptions-c-BaseException-context-get-impl-L421"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseException___context___get_impl"]
    statement := "BaseException___context___get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:421-428"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseException___context___get_impl_L421_spec
    thm := some ``c_Objects_exceptions_c_BaseException___context___get_impl_L421_thm },
  { id := "c-wp-Objects-exceptions-c-BaseException-cause-get-impl-L465"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseException___cause___get_impl"]
    statement := "BaseException___cause___get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:465-472"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseException___cause___get_impl_L465_spec
    thm := some ``c_Objects_exceptions_c_BaseException___cause___get_impl_L465_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-GetTraceback-L515"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyException_GetTraceback"]
    statement := "PyException_GetTraceback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:515-522"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyException_GetTraceback_L515_spec
    thm := some ``c_Objects_exceptions_c_PyException_GetTraceback_L515_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-SetTraceback-L526"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyException_SetTraceback"]
    statement := "PyException_SetTraceback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:526-533"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyException_SetTraceback_L526_spec
    thm := some ``c_Objects_exceptions_c_PyException_SetTraceback_L526_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-GetCause-L536"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyException_GetCause"]
    statement := "PyException_GetCause satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:536-543"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyException_GetCause_L536_spec
    thm := some ``c_Objects_exceptions_c_PyException_GetCause_L536_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-GetContext-L557"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyException_GetContext"]
    statement := "PyException_GetContext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:557-564"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyException_GetContext_L557_spec
    thm := some ``c_Objects_exceptions_c_PyException_GetContext_L557_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-GetArgs-L576"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyException_GetArgs"]
    statement := "PyException_GetArgs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:576-583"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyException_GetArgs_L576_spec
    thm := some ``c_Objects_exceptions_c_PyException_GetArgs_L576_thm },
  { id := "c-wp-Objects-exceptions-c-PyExceptionClass-Name-L595"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyExceptionClass_Name"]
    statement := "PyExceptionClass_Name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:595-599"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyExceptionClass_Name_L595_spec
    thm := some ``c_Objects_exceptions_c_PyExceptionClass_Name_L595_thm }
]

end PyLean.CWP.CWave5f
