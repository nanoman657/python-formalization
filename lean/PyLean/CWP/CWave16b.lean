import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave16b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:5918-5938` (`PyType_GetModule`). -/
def c_Objects_typeobject_c_PyType_GetModule_L5918_fn : CFunc :=
  { name := "PyType_GetModule"
    pyFile := "Objects/typeobject.c"
    lineStart := 5918
    lineEnd := 5938
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "_PyType_HasFeature" [(.var "type"), (.binop .shl (.int 1) (.int 9))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "PyType_GetModule: Type '%s' is not a heap type"), (.field (.var "type") "tp_name")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "et" (.var "type")) (.seq (.ifElse (.unop .not (.field (.var "et") "ht_module")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "PyType_GetModule: Type '%s' has no associated module"), (.field (.var "type") "tp_name")])) (.ret (.int 0))) .nop) (.ret (.field (.var "et") "ht_module")))))) }

def c_Objects_typeobject_c_PyType_GetModule_L5918_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_PyType_GetModule_L5918_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_PyType_GetModule_L5918_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).1)).truthy = false → ((evalUnOp .not ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).2.fields o_type "ht_module"))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_PyType_GetModule_L5918_fn [(CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_PyType_GetModule_L5918_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).1)).truthy = false → ((evalUnOp .not ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).2.fields o_type "ht_module"))).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_GetModule_L5918_fn [(CVal.ptr o_type)] h = ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).2.fields o_type "ht_module")))

theorem c_Objects_typeobject_c_PyType_GetModule_L5918_thm : c_Objects_typeobject_c_PyType_GetModule_L5918_spec := by unfold c_Objects_typeobject_c_PyType_GetModule_L5918_spec c_Objects_typeobject_c_PyType_GetModule_L5918_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5941-5948` (`PyType_GetModuleState_DuringGC`). -/
def c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_fn : CFunc :=
  { name := "PyType_GetModuleState_DuringGC"
    pyFile := "Objects/typeobject.c"
    lineStart := 5941
    lineEnd := 5948
    params := ["type"]
    body := (.seq (.callAssign "m" "PyType_GetModule_DuringGC" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyModule_GetState" [(.var "m")])))) }

def c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_GetModule_DuringGC" [a_type] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_fn [a_type] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GetModule_DuringGC" [a_type] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_fn [a_type] h = (defaultCEnv "_PyModule_GetState" [(defaultCEnv "PyType_GetModule_DuringGC" [a_type] h).1] (defaultCEnv "PyType_GetModule_DuringGC" [a_type] h).2).1))

theorem c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_thm : c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_spec := by unfold c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_spec c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5951-5958` (`PyType_GetModuleState`). -/
def c_Objects_typeobject_c_PyType_GetModuleState_L5951_fn : CFunc :=
  { name := "PyType_GetModuleState"
    pyFile := "Objects/typeobject.c"
    lineStart := 5951
    lineEnd := 5958
    params := ["type"]
    body := (.seq (.callAssign "m" "PyType_GetModule" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyModule_GetState" [(.var "m")])))) }

def c_Objects_typeobject_c_PyType_GetModuleState_L5951_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_GetModule" [a_type] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_GetModuleState_L5951_fn [a_type] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GetModule" [a_type] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_GetModuleState_L5951_fn [a_type] h = (defaultCEnv "_PyModule_GetState" [(defaultCEnv "PyType_GetModule" [a_type] h).1] (defaultCEnv "PyType_GetModule" [a_type] h).2).1))

theorem c_Objects_typeobject_c_PyType_GetModuleState_L5951_thm : c_Objects_typeobject_c_PyType_GetModuleState_L5951_spec := by unfold c_Objects_typeobject_c_PyType_GetModuleState_L5951_spec c_Objects_typeobject_c_PyType_GetModuleState_L5951_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6015-6018` (`PyType_GetModuleByToken`). -/
def c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_fn : CFunc :=
  { name := "PyType_GetModuleByToken"
    pyFile := "Objects/typeobject.c"
    lineStart := 6015
    lineEnd := 6018
    params := ["type", "token"]
    body := (.ret (.call "_Py_XNewRef" [(.call "PyType_GetModuleByDef" [(.var "type"), (.var "token")])])) }

def c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_token : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_fn [a_type, a_token] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "PyType_GetModuleByDef" [a_type, a_token] h).1] (defaultCEnv "PyType_GetModuleByDef" [a_type, a_token] h).2).1

theorem c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_thm : c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_spec := by unfold c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_spec c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6021-6032` (`PyType_GetModuleByDef`). -/
def c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_fn : CFunc :=
  { name := "PyType_GetModuleByDef"
    pyFile := "Objects/typeobject.c"
    lineStart := 6021
    lineEnd := 6032
    params := ["type", "def"]
    body := (.seq (.callAssign "mod" "PyType_GetModuleByToken_DuringGC" [(.var "type"), (.var "def")]) (.seq (.ifElse (.unop .not (.var "mod")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "PyType_GetModuleByDef: No superclass of '%s' has the given module"), (.field (.var "type") "tp_name")])) (.ret (.int 0))) .nop) (.ret (.var "mod")))) }

def c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_def : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_GetModuleByToken_DuringGC" [(CVal.ptr o_type), a_def] h).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_fn [(CVal.ptr o_type), a_def] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_fn [(CVal.ptr o_type), a_def] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_GetModuleByToken_DuringGC" [(CVal.ptr o_type), a_def] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_fn [(CVal.ptr o_type), a_def] h = (defaultCEnv "PyType_GetModuleByToken_DuringGC" [(CVal.ptr o_type), a_def] h).1))

theorem c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_thm : c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_spec := by unfold c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_spec c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6140-6144` (`PyObject_GetTypeData_DuringGC`). -/
def c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_fn : CFunc :=
  { name := "PyObject_GetTypeData_DuringGC"
    pyFile := "Objects/typeobject.c"
    lineStart := 6140
    lineEnd := 6144
    params := ["obj", "cls"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .add (.var "obj") (.call "_align_up" [(.field (.field (.var "cls") "tp_base") "tp_basicsize")])))) }

def c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (o_cls : Nat),
    callCFuncRet c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_fn [a_obj, (CVal.ptr o_cls)] h = (evalBinOp .add a_obj (defaultCEnv "_align_up" [(match (h.fields o_cls "tp_base") with | CVal.ptr o => (h.fields o "tp_basicsize", h) | _ => (CVal.opaque (toString "field:" ++ toString "tp_basicsize") [(h.fields o_cls "tp_base")], h)).1] h).1)

theorem c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_thm : c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_spec := by unfold c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_spec c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6147-6150` (`PyObject_GetTypeData`). -/
def c_Objects_typeobject_c_PyObject_GetTypeData_L6147_fn : CFunc :=
  { name := "PyObject_GetTypeData"
    pyFile := "Objects/typeobject.c"
    lineStart := 6147
    lineEnd := 6150
    params := ["obj", "cls"]
    body := (.ret (.call "PyObject_GetTypeData_DuringGC" [(.var "obj"), (.var "cls")])) }

def c_Objects_typeobject_c_PyObject_GetTypeData_L6147_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_cls : CVal),
    callCFuncRet c_Objects_typeobject_c_PyObject_GetTypeData_L6147_fn [a_obj, a_cls] h = (defaultCEnv "PyObject_GetTypeData_DuringGC" [a_obj, a_cls] h).1

theorem c_Objects_typeobject_c_PyObject_GetTypeData_L6147_thm : c_Objects_typeobject_c_PyObject_GetTypeData_L6147_spec := by unfold c_Objects_typeobject_c_PyObject_GetTypeData_L6147_spec c_Objects_typeobject_c_PyObject_GetTypeData_L6147_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6177-6180` (`PyObject_GetItemData_DuringGC`). -/
def c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_fn : CFunc :=
  { name := "PyObject_GetItemData_DuringGC"
    pyFile := "Objects/typeobject.c"
    lineStart := 6177
    lineEnd := 6180
    params := ["obj"]
    body := (.ret (.call "getitemdata" [(.var "obj"), (.int 0)])) }

def c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_fn [a_obj] h = (defaultCEnv "getitemdata" [a_obj, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_thm : c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_spec := by unfold c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_spec c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6183-6186` (`PyObject_GetItemData`). -/
def c_Objects_typeobject_c_PyObject_GetItemData_L6183_fn : CFunc :=
  { name := "PyObject_GetItemData"
    pyFile := "Objects/typeobject.c"
    lineStart := 6183
    lineEnd := 6186
    params := ["obj"]
    body := (.ret (.call "getitemdata" [(.var "obj"), (.int 1)])) }

def c_Objects_typeobject_c_PyObject_GetItemData_L6183_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_typeobject_c_PyObject_GetItemData_L6183_fn [a_obj] h = (defaultCEnv "getitemdata" [a_obj, (CVal.int 1)] h).1

theorem c_Objects_typeobject_c_PyObject_GetItemData_L6183_thm : c_Objects_typeobject_c_PyObject_GetItemData_L6183_spec := by unfold c_Objects_typeobject_c_PyObject_GetItemData_L6183_spec c_Objects_typeobject_c_PyObject_GetItemData_L6183_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6440-6443` (`_PyType_LookupRef`). -/
def c_Objects_typeobject_c__PyType_LookupRef_L6440_fn : CFunc :=
  { name := "_PyType_LookupRef"
    pyFile := "Objects/typeobject.c"
    lineStart := 6440
    lineEnd := 6443
    params := ["type", "name"]
    body := (.ret (.call "_PyType_LookupRefAndVersion" [(.var "type"), (.var "name"), (.int 0)])) }

def c_Objects_typeobject_c__PyType_LookupRef_L6440_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal),
    callCFuncRet c_Objects_typeobject_c__PyType_LookupRef_L6440_fn [a_type, a_name] h = (defaultCEnv "_PyType_LookupRefAndVersion" [a_type, a_name, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c__PyType_LookupRef_L6440_thm : c_Objects_typeobject_c__PyType_LookupRef_L6440_spec := by unfold c_Objects_typeobject_c__PyType_LookupRef_L6440_spec c_Objects_typeobject_c__PyType_LookupRef_L6440_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6448-6453` (`_PyType_Lookup`). -/
def c_Objects_typeobject_c__PyType_Lookup_L6448_fn : CFunc :=
  { name := "_PyType_Lookup"
    pyFile := "Objects/typeobject.c"
    lineStart := 6448
    lineEnd := 6453
    params := ["type", "name"]
    body := (.seq (.callAssign "res" "_PyType_LookupRefAndVersion" [(.var "type"), (.var "name"), (.int 0)]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "res")])) (.ret (.var "res")))) }

def c_Objects_typeobject_c__PyType_Lookup_L6448_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal),
    callCFuncRet c_Objects_typeobject_c__PyType_Lookup_L6448_fn [a_type, a_name] h = (defaultCEnv "_PyType_LookupRefAndVersion" [a_type, a_name, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c__PyType_Lookup_L6448_thm : c_Objects_typeobject_c__PyType_Lookup_L6448_spec := by unfold c_Objects_typeobject_c__PyType_Lookup_L6448_spec c_Objects_typeobject_c__PyType_Lookup_L6448_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6513-6528` (`_PyType_Validate`). -/
def c_Objects_typeobject_c__PyType_Validate_L6513_fn : CFunc :=
  { name := "_PyType_Validate"
    pyFile := "Objects/typeobject.c"
    lineStart := 6513
    lineEnd := 6528
    params := ["ty", "validate", "tp_version"]
    body := (.seq (.callAssign "err" "validate" [(.var "ty")]) (.seq (.ifElse (.unop .not (.var "err")) (.ifElse (.call "assign_version_tag" [(.call "_PyInterpreterState_GET" []), (.var "ty")]) (.exprStmt (.field (.var "ty") "tp_version_tag")) (.assignLocal "err" (.unop .neg (.int 1)))) .nop) (.ret (.var "err")))) }

def c_Objects_typeobject_c__PyType_Validate_L6513_spec : Prop :=
  ∀ (h : CHeap) (o_ty : Nat) (a_validate : CVal) (a_tp_version : CVal),
    (((evalUnOp .not (defaultCEnv "validate" [(CVal.ptr o_ty)] h).1)).truthy = true → ((defaultCEnv "assign_version_tag" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "validate" [(CVal.ptr o_ty)] h).2).1, (CVal.ptr o_ty)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "validate" [(CVal.ptr o_ty)] h).2).2).1).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_Validate_L6513_fn [(CVal.ptr o_ty), a_validate, a_tp_version] h = (defaultCEnv "validate" [(CVal.ptr o_ty)] h).1)) ∧
    (((evalUnOp .not (defaultCEnv "validate" [(CVal.ptr o_ty)] h).1)).truthy = true → ((defaultCEnv "assign_version_tag" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "validate" [(CVal.ptr o_ty)] h).2).1, (CVal.ptr o_ty)] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "validate" [(CVal.ptr o_ty)] h).2).2).1).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_Validate_L6513_fn [(CVal.ptr o_ty), a_validate, a_tp_version] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "validate" [(CVal.ptr o_ty)] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_Validate_L6513_fn [(CVal.ptr o_ty), a_validate, a_tp_version] h = (defaultCEnv "validate" [(CVal.ptr o_ty)] h).1))

theorem c_Objects_typeobject_c__PyType_Validate_L6513_thm : c_Objects_typeobject_c__PyType_Validate_L6513_spec := by unfold c_Objects_typeobject_c__PyType_Validate_L6513_spec c_Objects_typeobject_c__PyType_Validate_L6513_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6554-6576` (`_PyType_SetFlagsRecursive`). -/
def c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_fn : CFunc :=
  { name := "_PyType_SetFlagsRecursive"
    pyFile := "Objects/typeobject.c"
    lineStart := 6554
    lineEnd := 6576
    params := ["self", "mask", "flags"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "PyType_HasFeature" [(.var "self"), (.binop .shl (.int 1) (.int 8))])) (.binop .ne (.binop .band (.field (.var "self") "tp_flags") (.var "mask")) (.var "flags"))) (.exprStmt (.call "type_modified_unlocked" [(.var "self")])) .nop) (.exprStmt (.call "set_flags_recursive" [(.var "self"), (.var "mask"), (.var "flags")]))) }

def c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_mask : CVal) (a_flags : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1) (evalBinOp .ne (evalBinOp .band ((defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2.fields o_self "tp_flags") a_mask) a_flags))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_fn [(CVal.ptr o_self), a_mask, a_flags] h).fields = ((defaultCEnv "set_flags_recursive" [(CVal.ptr o_self), a_mask, a_flags] (defaultCEnv "type_modified_unlocked" [(CVal.ptr o_self)] (defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2).2).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_fn [(CVal.ptr o_self), a_mask, a_flags] h).exc = ((defaultCEnv "set_flags_recursive" [(CVal.ptr o_self), a_mask, a_flags] (defaultCEnv "type_modified_unlocked" [(CVal.ptr o_self)] (defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2).2).2).exc)) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1) (evalBinOp .ne (evalBinOp .band ((defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2.fields o_self "tp_flags") a_mask) a_flags))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_fn [(CVal.ptr o_self), a_mask, a_flags] h).fields = ((defaultCEnv "set_flags_recursive" [(CVal.ptr o_self), a_mask, a_flags] (defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_fn [(CVal.ptr o_self), a_mask, a_flags] h).exc = ((defaultCEnv "set_flags_recursive" [(CVal.ptr o_self), a_mask, a_flags] (defaultCEnv "PyType_HasFeature" [(CVal.ptr o_self), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2).2).exc))

theorem c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_thm : c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_spec := by unfold c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_spec c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_fn; c_wp

/-- Mirror of `Objects/typeobject.c:563-567` (`PyType_GetDict`). -/
def c_Objects_typeobject_c_PyType_GetDict_L563_fn : CFunc :=
  { name := "PyType_GetDict"
    pyFile := "Objects/typeobject.c"
    lineStart := 563
    lineEnd := 567
    params := ["self"]
    body := (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "self")]) (.ret (.call "_Py_XNewRef" [(.var "dict")]))) }

def c_Objects_typeobject_c_PyType_GetDict_L563_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetDict_L563_fn [a_self] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "lookup_tp_dict" [a_self] h).1] (defaultCEnv "lookup_tp_dict" [a_self] h).2).1

theorem c_Objects_typeobject_c_PyType_GetDict_L563_thm : c_Objects_typeobject_c_PyType_GetDict_L563_spec := by unfold c_Objects_typeobject_c_PyType_GetDict_L563_spec c_Objects_typeobject_c_PyType_GetDict_L563_fn; c_wp

/-- Mirror of `Objects/typeobject.c:762-765` (`_PyType_LookupSubclasses`). -/
def c_Objects_typeobject_c__PyType_LookupSubclasses_L762_fn : CFunc :=
  { name := "_PyType_LookupSubclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 762
    lineEnd := 765
    params := ["self"]
    body := (.ret (.call "lookup_tp_subclasses" [(.var "self")])) }

def c_Objects_typeobject_c__PyType_LookupSubclasses_L762_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c__PyType_LookupSubclasses_L762_fn [a_self] h = (defaultCEnv "lookup_tp_subclasses" [a_self] h).1

theorem c_Objects_typeobject_c__PyType_LookupSubclasses_L762_thm : c_Objects_typeobject_c__PyType_LookupSubclasses_L762_spec := by unfold c_Objects_typeobject_c__PyType_LookupSubclasses_L762_spec c_Objects_typeobject_c__PyType_LookupSubclasses_L762_fn; c_wp

/-- Mirror of `Objects/typeobject.c:768-775` (`_PyType_InitSubclasses`). -/
def c_Objects_typeobject_c__PyType_InitSubclasses_L768_fn : CFunc :=
  { name := "_PyType_InitSubclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 768
    lineEnd := 775
    params := ["self"]
    body := (.seq (.callAssign "existing" "lookup_tp_subclasses" [(.var "self")]) (.seq (.ifElse (.binop .ne (.var "existing") (.int 0)) (.ret (.var "existing")) .nop) (.ret (.call "init_tp_subclasses" [(.var "self")])))) }

def c_Objects_typeobject_c__PyType_InitSubclasses_L768_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .ne (defaultCEnv "lookup_tp_subclasses" [a_self] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_InitSubclasses_L768_fn [a_self] h = (defaultCEnv "lookup_tp_subclasses" [a_self] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "lookup_tp_subclasses" [a_self] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_InitSubclasses_L768_fn [a_self] h = (defaultCEnv "init_tp_subclasses" [a_self] (defaultCEnv "lookup_tp_subclasses" [a_self] h).2).1))

theorem c_Objects_typeobject_c__PyType_InitSubclasses_L768_thm : c_Objects_typeobject_c__PyType_InitSubclasses_L768_spec := by unfold c_Objects_typeobject_c__PyType_InitSubclasses_L768_spec c_Objects_typeobject_c__PyType_InitSubclasses_L768_fn; c_wp

/-- Mirror of `Objects/typeobject.c:936-946` (`_PyType_DocWithoutSignature`). -/
def c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_fn : CFunc :=
  { name := "_PyType_DocWithoutSignature"
    pyFile := "Objects/typeobject.c"
    lineStart := 936
    lineEnd := 946
    params := ["name", "internal_doc"]
    body := (.seq (.callAssign "doc" "find_signature" [(.var "name"), (.var "internal_doc")]) (.seq (.ifElse (.var "doc") (.seq (.callAssign "doc" "skip_signature" [(.var "doc")]) (.ifElse (.var "doc") (.ret (.var "doc")) .nop)) .nop) (.ret (.var "internal_doc")))) }

def c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_internal_doc : CVal),
    (((defaultCEnv "find_signature" [a_name, a_internal_doc] h).1).truthy = true → ((defaultCEnv "skip_signature" [(defaultCEnv "find_signature" [a_name, a_internal_doc] h).1] (defaultCEnv "find_signature" [a_name, a_internal_doc] h).2).1).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_fn [a_name, a_internal_doc] h = (defaultCEnv "skip_signature" [(defaultCEnv "find_signature" [a_name, a_internal_doc] h).1] (defaultCEnv "find_signature" [a_name, a_internal_doc] h).2).1)) ∧
    (((defaultCEnv "find_signature" [a_name, a_internal_doc] h).1).truthy = true → ((defaultCEnv "skip_signature" [(defaultCEnv "find_signature" [a_name, a_internal_doc] h).1] (defaultCEnv "find_signature" [a_name, a_internal_doc] h).2).1).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_fn [a_name, a_internal_doc] h = a_internal_doc)) ∧
    (((defaultCEnv "find_signature" [a_name, a_internal_doc] h).1).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_fn [a_name, a_internal_doc] h = a_internal_doc))

theorem c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_thm : c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_spec := by unfold c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_spec c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_fn; c_wp

/-- Mirror of `Objects/typeobject.c:949-958` (`_PyType_GetDocFromInternalDoc`). -/
def c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_fn : CFunc :=
  { name := "_PyType_GetDocFromInternalDoc"
    pyFile := "Objects/typeobject.c"
    lineStart := 949
    lineEnd := 958
    params := ["name", "internal_doc"]
    body := (.seq (.callAssign "doc" "_PyType_DocWithoutSignature" [(.var "name"), (.var "internal_doc")]) (.seq (.ifElse (.binop .or (.unop .not (.var "doc")) (.binop .eq (.unop .deref (.var "doc")) (.int 0))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "PyUnicode_FromString" [(.var "doc")])))) }

def c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_internal_doc : CVal),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_PyType_DocWithoutSignature" [a_name, a_internal_doc] h).1) (evalBinOp .eq (evalUnOp .deref (defaultCEnv "_PyType_DocWithoutSignature" [a_name, a_internal_doc] h).1) (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_fn [a_name, a_internal_doc] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "_PyType_DocWithoutSignature" [a_name, a_internal_doc] h).1) (evalBinOp .eq (evalUnOp .deref (defaultCEnv "_PyType_DocWithoutSignature" [a_name, a_internal_doc] h).1) (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_fn [a_name, a_internal_doc] h = (defaultCEnv "PyUnicode_FromString" [(defaultCEnv "_PyType_DocWithoutSignature" [a_name, a_internal_doc] h).1] (defaultCEnv "_PyType_DocWithoutSignature" [a_name, a_internal_doc] h).2).1))

theorem c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_thm : c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_spec := by unfold c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_spec c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1064-1068` (`PyType_ClearCache`). -/
def c_Objects_typeobject_c_PyType_ClearCache_L1064_fn : CFunc :=
  { name := "PyType_ClearCache"
    pyFile := "Objects/typeobject.c"
    lineStart := 1064
    lineEnd := 1068
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "_PyType_ClearCache" [(.var "interp")]))) }

def c_Objects_typeobject_c_PyType_ClearCache_L1064_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_typeobject_c_PyType_ClearCache_L1064_fn [] h = (defaultCEnv "_PyType_ClearCache" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Objects_typeobject_c_PyType_ClearCache_L1064_thm : c_Objects_typeobject_c_PyType_ClearCache_L1064_spec := by unfold c_Objects_typeobject_c_PyType_ClearCache_L1064_spec c_Objects_typeobject_c_PyType_ClearCache_L1064_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1134-1151` (`PyType_Watch`). -/
def c_Objects_typeobject_c_PyType_Watch_L1134_fn : CFunc :=
  { name := "PyType_Watch"
    pyFile := "Objects/typeobject.c"
    lineStart := 1134
    lineEnd := 1151
    params := ["watcher_id", "obj"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "obj")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Cannot watch non-type")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "type" (.var "obj")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .lt (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "assign_version_tag" [(.var "interp"), (.var "type")])) (.seq (.assignField (.var "type") "tp_watched" (.binop .bor (.field (.var "type") "tp_watched") (.binop .shl (.int 1) (.var "watcher_id")))) (.ret (.int 0)))))))) }

def c_Objects_typeobject_c_PyType_Watch_L1134_spec : Prop :=
  ∀ (h : CHeap) (a_watcher_id : CVal) (o_obj : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_PyType_Watch_L1134_fn [a_watcher_id, (CVal.ptr o_obj)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_PyType_Watch_L1134_fn [a_watcher_id, (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_Watch_L1134_fn [a_watcher_id, (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_Watch_L1134_fn [a_watcher_id, (CVal.ptr o_obj)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_PyType_Watch_L1134_thm : c_Objects_typeobject_c_PyType_Watch_L1134_spec := by unfold c_Objects_typeobject_c_PyType_Watch_L1134_spec c_Objects_typeobject_c_PyType_Watch_L1134_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1154-1167` (`PyType_Unwatch`). -/
def c_Objects_typeobject_c_PyType_Unwatch_L1154_fn : CFunc :=
  { name := "PyType_Unwatch"
    pyFile := "Objects/typeobject.c"
    lineStart := 1154
    lineEnd := 1167
    params := ["watcher_id", "obj"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "obj")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Cannot watch non-type")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "type" (.var "obj")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "validate_watcher_id" [(.var "interp"), (.var "watcher_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "type") "tp_watched" (.binop .band (.field (.var "type") "tp_watched") (.unop .bnot (.binop .shl (.int 1) (.var "watcher_id"))))) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_PyType_Unwatch_L1154_spec : Prop :=
  ∀ (h : CHeap) (a_watcher_id : CVal) (o_obj : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_PyType_Unwatch_L1154_fn [a_watcher_id, (CVal.ptr o_obj)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_PyType_Unwatch_L1154_fn [a_watcher_id, (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).1)).truthy = false → ((defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).2).1).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_Unwatch_L1154_fn [a_watcher_id, (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).1)).truthy = false → ((defaultCEnv "validate_watcher_id" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).1, a_watcher_id] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PyType_Check" [(CVal.ptr o_obj)] h).2).2).1).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_Unwatch_L1154_fn [a_watcher_id, (CVal.ptr o_obj)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_PyType_Unwatch_L1154_thm : c_Objects_typeobject_c_PyType_Unwatch_L1154_spec := by unfold c_Objects_typeobject_c_PyType_Unwatch_L1154_spec c_Objects_typeobject_c_PyType_Unwatch_L1154_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1279-1289` (`PyType_Modified`). -/
def c_Objects_typeobject_c_PyType_Modified_L1279_fn : CFunc :=
  { name := "PyType_Modified"
    pyFile := "Objects/typeobject.c"
    lineStart := 1279
    lineEnd := 1289
    params := ["type"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "type") "tp_version_tag") (.int 0)) (.ret .void) .nop) (.exprStmt (.call "type_modified_unlocked" [(.var "type")]))) }

def c_Objects_typeobject_c_PyType_Modified_L1279_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalBinOp .eq (h.fields o_type "tp_version_tag") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_Modified_L1279_fn [(CVal.ptr o_type)] h = CVal.void)) ∧
    (((evalBinOp .eq (h.fields o_type "tp_version_tag") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_PyType_Modified_L1279_fn [(CVal.ptr o_type)] h).fields = ((defaultCEnv "type_modified_unlocked" [(CVal.ptr o_type)] h).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_PyType_Modified_L1279_fn [(CVal.ptr o_type)] h).exc = ((defaultCEnv "type_modified_unlocked" [(CVal.ptr o_type)] h).2).exc))

theorem c_Objects_typeobject_c_PyType_Modified_L1279_thm : c_Objects_typeobject_c_PyType_Modified_L1279_spec := by unfold c_Objects_typeobject_c_PyType_Modified_L1279_spec c_Objects_typeobject_c_PyType_Modified_L1279_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1519-1540` (`check_set_special_type_attr`). -/
def c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn : CFunc :=
  { name := "check_set_special_type_attr"
    pyFile := "Objects/typeobject.c"
    lineStart := 1519
    lineEnd := 1540
    params := ["type", "value", "name"]
    body := (.seq (.ifElse (.unop .not (.var "value")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot delete '%s' attribute of type '%s'"), (.var "name"), (.field (.var "type") "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "_PyType_HasFeature" [(.var "type"), (.binop .shl (.int 1) (.int 8))]) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot set '%s' attribute of immutable type '%s'"), (.var "name"), (.field (.var "type") "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__setattr__"), (.str "OsO"), (.var "type"), (.var "name"), (.var "value")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 1))))) }

def c_Objects_typeobject_c_check_set_special_type_attr_L1519_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_value : CVal) (a_name : CVal),
    (((evalUnOp .not a_value)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn [(CVal.ptr o_type), a_value, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn [(CVal.ptr o_type), a_value, a_name] h = (CVal.int 0))) ∧
    (((evalUnOp .not a_value)).truthy = false → ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn [(CVal.ptr o_type), a_value, a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn [(CVal.ptr o_type), a_value, a_name] h = (CVal.int 0))) ∧
    (((evalUnOp .not a_value)).truthy = false → ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "object.__setattr__"), (CVal.str "OsO"), (CVal.ptr o_type), a_name, a_value] (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn [(CVal.ptr o_type), a_value, a_name] h = (CVal.int 0))) ∧
    (((evalUnOp .not a_value)).truthy = false → ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).1).truthy = false → ((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "object.__setattr__"), (CVal.str "OsO"), (CVal.ptr o_type), a_name, a_value] (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn [(CVal.ptr o_type), a_value, a_name] h = (CVal.int 1)))

theorem c_Objects_typeobject_c_check_set_special_type_attr_L1519_thm : c_Objects_typeobject_c_check_set_special_type_attr_L1519_spec := by unfold c_Objects_typeobject_c_check_set_special_type_attr_L1519_spec c_Objects_typeobject_c_check_set_special_type_attr_L1519_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1543-1554` (`_PyType_Name`). -/
def c_Objects_typeobject_c__PyType_Name_L1543_fn : CFunc :=
  { name := "_PyType_Name"
    pyFile := "Objects/typeobject.c"
    lineStart := 1543
    lineEnd := 1554
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "s" "strrchr" [(.field (.var "type") "tp_name"), (.int 46)]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.assignLocal "s" (.field (.var "type") "tp_name")) (.assignLocal "s" (.binop .add (.var "s") (.int 1)))) (.ret (.var "s"))))) }

def c_Objects_typeobject_c__PyType_Name_L1543_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalBinOp .eq (defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_Name_L1543_fn [(CVal.ptr o_type)] h = ((defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h).2.fields o_type "tp_name"))) ∧
    (((evalBinOp .eq (defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c__PyType_Name_L1543_fn [(CVal.ptr o_type)] h = (evalBinOp .add (defaultCEnv "strrchr" [(h.fields o_type "tp_name"), (CVal.int 46)] h).1 (CVal.int 1))))

theorem c_Objects_typeobject_c__PyType_Name_L1543_thm : c_Objects_typeobject_c__PyType_Name_L1543_spec := by unfold c_Objects_typeobject_c__PyType_Name_L1543_spec c_Objects_typeobject_c__PyType_Name_L1543_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8390-8405` (`_common_reduce`). -/
def c_Objects_typeobject_c__common_reduce_L8390_fn : CFunc :=
  { name := "_common_reduce"
    pyFile := "Objects/typeobject.c"
    lineStart := 8390
    lineEnd := 8405
    params := ["self", "proto"]
    body := (.seq (.ifElse (.binop .ge (.var "proto") (.int 2)) (.ret (.call "reduce_newobj" [(.var "self")])) .nop) (.seq (.callAssign "copyreg" "import_copyreg" []) (.seq (.ifElse (.unop .not (.var "copyreg")) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_CallMethod" [(.var "copyreg"), (.str "_reduce_ex"), (.str "Oi"), (.var "self"), (.var "proto")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "copyreg")])) (.ret (.var "res"))))))) }

def c_Objects_typeobject_c__common_reduce_L8390_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_proto : CVal),
    (((evalBinOp .ge a_proto (CVal.int 2))).truthy = true → (callCFuncRet c_Objects_typeobject_c__common_reduce_L8390_fn [a_self, a_proto] h = (defaultCEnv "reduce_newobj" [a_self] h).1)) ∧
    (((evalBinOp .ge a_proto (CVal.int 2))).truthy = false → ((evalUnOp .not (defaultCEnv "import_copyreg" [] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c__common_reduce_L8390_fn [a_self, a_proto] h = (CVal.int 0))) ∧
    (((evalBinOp .ge a_proto (CVal.int 2))).truthy = false → ((evalUnOp .not (defaultCEnv "import_copyreg" [] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c__common_reduce_L8390_fn [a_self, a_proto] h = (defaultCEnv "PyObject_CallMethod" [(defaultCEnv "import_copyreg" [] h).1, (CVal.str "_reduce_ex"), (CVal.str "Oi"), a_self, a_proto] (defaultCEnv "import_copyreg" [] h).2).1))

theorem c_Objects_typeobject_c__common_reduce_L8390_thm : c_Objects_typeobject_c__common_reduce_L8390_spec := by unfold c_Objects_typeobject_c__common_reduce_L8390_spec c_Objects_typeobject_c__common_reduce_L8390_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8414-8418` (`object___reduce___impl`). -/
def c_Objects_typeobject_c_object___reduce___impl_L8414_fn : CFunc :=
  { name := "object___reduce___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 8414
    lineEnd := 8418
    params := ["self"]
    body := (.ret (.call "_common_reduce" [(.var "self"), (.int 0)])) }

def c_Objects_typeobject_c_object___reduce___impl_L8414_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_object___reduce___impl_L8414_fn [a_self] h = (defaultCEnv "_common_reduce" [a_self, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_object___reduce___impl_L8414_thm : c_Objects_typeobject_c_object___reduce___impl_L8414_spec := by unfold c_Objects_typeobject_c_object___reduce___impl_L8414_spec c_Objects_typeobject_c_object___reduce___impl_L8414_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8464-8467` (`object_subclasshook`). -/
def c_Objects_typeobject_c_object_subclasshook_L8464_fn : CFunc :=
  { name := "object_subclasshook"
    pyFile := "Objects/typeobject.c"
    lineStart := 8464
    lineEnd := 8467
    params := ["cls", "args"]
    body := (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) }

def c_Objects_typeobject_c_object_subclasshook_L8464_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_args : CVal),
    callCFuncRet c_Objects_typeobject_c_object_subclasshook_L8464_fn [a_cls, a_args] h = (evalUnOp .addr CVal.null)

theorem c_Objects_typeobject_c_object_subclasshook_L8464_thm : c_Objects_typeobject_c_object_subclasshook_L8464_spec := by unfold c_Objects_typeobject_c_object_subclasshook_L8464_spec c_Objects_typeobject_c_object_subclasshook_L8464_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8478-8481` (`object_init_subclass`). -/
def c_Objects_typeobject_c_object_init_subclass_L8478_fn : CFunc :=
  { name := "object_init_subclass"
    pyFile := "Objects/typeobject.c"
    lineStart := 8478
    lineEnd := 8481
    params := ["cls", "arg"]
    body := (.ret (.unop .addr (.opaque "Py_None" []))) }

def c_Objects_typeobject_c_object_init_subclass_L8478_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_typeobject_c_object_init_subclass_L8478_fn [a_cls, a_arg] h = (evalUnOp .addr (CVal.opaque "Py_None" []))

theorem c_Objects_typeobject_c_object_init_subclass_L8478_thm : c_Objects_typeobject_c_object_init_subclass_L8478_spec := by unfold c_Objects_typeobject_c_object_init_subclass_L8478_spec c_Objects_typeobject_c_object_init_subclass_L8478_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8724-8727` (`_PyType_AddMethod`). -/
def c_Objects_typeobject_c__PyType_AddMethod_L8724_fn : CFunc :=
  { name := "_PyType_AddMethod"
    pyFile := "Objects/typeobject.c"
    lineStart := 8724
    lineEnd := 8727
    params := ["type", "meth"]
    body := (.ret (.call "type_add_method" [(.var "type"), (.var "meth")])) }

def c_Objects_typeobject_c__PyType_AddMethod_L8724_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_meth : CVal),
    callCFuncRet c_Objects_typeobject_c__PyType_AddMethod_L8724_fn [a_type, a_meth] h = (defaultCEnv "type_add_method" [a_type, a_meth] h).1

theorem c_Objects_typeobject_c__PyType_AddMethod_L8724_thm : c_Objects_typeobject_c__PyType_AddMethod_L8724_spec := by unfold c_Objects_typeobject_c__PyType_AddMethod_L8724_spec c_Objects_typeobject_c__PyType_AddMethod_L8724_fn; c_wp

/-- Mirror of `Objects/typeobject.c:9138-9153` (`type_ready_set_type`). -/
def c_Objects_typeobject_c_type_ready_set_type_L9138_fn : CFunc :=
  { name := "type_ready_set_type"
    pyFile := "Objects/typeobject.c"
    lineStart := 9138
    lineEnd := 9153
    params := ["type"]
    body := (.seq (.assignLocal "base" (.field (.var "type") "tp_base")) (.seq (.ifElse (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "type"), (.int 0)]) (.binop .ne (.var "base") (.int 0))) (.exprStmt (.call "Py_SET_TYPE" [(.var "type"), (.call "_Py_TYPE_impl" [(.var "base")])])) .nop) (.ret (.int 0)))) }

def c_Objects_typeobject_c_type_ready_set_type_L9138_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_type), (CVal.int 0)] h).1 (evalBinOp .ne (h.fields o_type "tp_base") (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_set_type_L9138_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_type), (CVal.int 0)] h).1 (evalBinOp .ne (h.fields o_type "tp_base") (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_set_type_L9138_fn [(CVal.ptr o_type)] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_ready_set_type_L9138_thm : c_Objects_typeobject_c_type_ready_set_type_L9138_spec := by unfold c_Objects_typeobject_c_type_ready_set_type_L9138_spec c_Objects_typeobject_c_type_ready_set_type_L9138_fn; c_wp

/-- Mirror of `Objects/typeobject.c:9185-9197` (`type_ready_set_dict`). -/
def c_Objects_typeobject_c_type_ready_set_dict_L9185_fn : CFunc :=
  { name := "type_ready_set_dict"
    pyFile := "Objects/typeobject.c"
    lineStart := 9185
    lineEnd := 9197
    params := ["type"]
    body := (.seq (.ifElse (.binop .ne (.call "lookup_tp_dict" [(.var "type")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "set_tp_dict" [(.var "type"), (.var "dict")])) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_type_ready_set_dict_L9185_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (((evalBinOp .ne (defaultCEnv "lookup_tp_dict" [a_type] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_set_dict_L9185_fn [a_type] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "lookup_tp_dict" [a_type] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_New" [] (defaultCEnv "lookup_tp_dict" [a_type] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_ready_set_dict_L9185_fn [a_type] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "lookup_tp_dict" [a_type] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_New" [] (defaultCEnv "lookup_tp_dict" [a_type] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_set_dict_L9185_fn [a_type] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_ready_set_dict_L9185_thm : c_Objects_typeobject_c_type_ready_set_dict_L9185_spec := by unfold c_Objects_typeobject_c_type_ready_set_dict_L9185_spec c_Objects_typeobject_c_type_ready_set_dict_L9185_fn; c_wp

/-- Mirror of `Objects/typeobject.c:9928-9946` (`check_pow_args`). -/
def c_Objects_typeobject_c_check_pow_args_L9928_fn : CFunc :=
  { name := "check_pow_args"
    pyFile := "Objects/typeobject.c"
    lineStart := 9928
    lineEnd := 9946
    params := ["ob"]
    body := (.seq (.assignLocal "min" (.int 1)) (.seq (.assignLocal "max" (.int 2)) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "ob"), (.unop .addr (.var "PyTuple_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyArg_UnpackTuple() argument list is not a tuple")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "size" "PyTuple_GET_SIZE" [(.var "ob")]) (.seq (.ifElse (.binop .and (.binop .ge (.var "size") (.var "min")) (.binop .le (.var "size") (.var "max"))) (.ret (.var "size")) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected %d or %d arguments, got %zd"), (.var "min"), (.var "max"), (.call "PyTuple_GET_SIZE" [(.var "ob")])])) (.ret (.unop .neg (.int 1))))))))) }

def c_Objects_typeobject_c_check_pow_args_L9928_spec : Prop :=
  ∀ (h : CHeap) (a_ob : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_check_pow_args_L9928_fn [a_ob] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_check_pow_args_L9928_fn [a_ob] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .ge (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 1)) (evalBinOp .le (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_check_pow_args_L9928_fn [a_ob] h = (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .ge (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 1)) (evalBinOp .le (defaultCEnv "PyTuple_GET_SIZE" [a_ob] (defaultCEnv "_Py_IS_TYPE_impl" [a_ob, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 2)))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_check_pow_args_L9928_fn [a_ob] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_check_pow_args_L9928_fn [a_ob] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_typeobject_c_check_pow_args_L9928_thm : c_Objects_typeobject_c_check_pow_args_L9928_spec := by unfold c_Objects_typeobject_c_check_pow_args_L9928_spec c_Objects_typeobject_c_check_pow_args_L9928_fn; c_wp

/-- Mirror of `Objects/typeobject.c:9957-9968` (`wrap_lenfunc`). -/
def c_Objects_typeobject_c_wrap_lenfunc_L9957_fn : CFunc :=
  { name := "wrap_lenfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 9957
    lineEnd := 9968
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "res")])))))) }

def c_Objects_typeobject_c_wrap_lenfunc_L9957_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_lenfunc_L9957_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_lenfunc_L9957_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_lenfunc_L9957_fn [a_self, a_args, a_wrapped] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).2).1))

theorem c_Objects_typeobject_c_wrap_lenfunc_L9957_thm : c_Objects_typeobject_c_wrap_lenfunc_L9957_spec := by unfold c_Objects_typeobject_c_wrap_lenfunc_L9957_spec c_Objects_typeobject_c_wrap_lenfunc_L9957_fn; c_wp

/-- Mirror of `Objects/typeobject.c:9971-9982` (`wrap_inquirypred`). -/
def c_Objects_typeobject_c_wrap_inquirypred_L9971_fn : CFunc :=
  { name := "wrap_inquirypred"
    pyFile := "Objects/typeobject.c"
    lineStart := 9971
    lineEnd := 9982
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyBool_FromLong" [(.var "res")])))))) }

def c_Objects_typeobject_c_wrap_inquirypred_L9971_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_inquirypred_L9971_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_inquirypred_L9971_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_inquirypred_L9971_fn [a_self, a_args, a_wrapped] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).2).1))

theorem c_Objects_typeobject_c_wrap_inquirypred_L9971_thm : c_Objects_typeobject_c_wrap_inquirypred_L9971_spec := by unfold c_Objects_typeobject_c_wrap_inquirypred_L9971_spec c_Objects_typeobject_c_wrap_inquirypred_L9971_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10063-10070` (`wrap_unaryfunc`). -/
def c_Objects_typeobject_c_wrap_unaryfunc_L10063_fn : CFunc :=
  { name := "wrap_unaryfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10063
    lineEnd := 10070
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 0)])) (.ret (.int 0)) .nop) (.ret (.call "indirect_call" [(.var "self")])))) }

def c_Objects_typeobject_c_wrap_unaryfunc_L10063_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_unaryfunc_L10063_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_unaryfunc_L10063_fn [a_self, a_args, a_wrapped] h = (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1))

theorem c_Objects_typeobject_c_wrap_unaryfunc_L10063_thm : c_Objects_typeobject_c_wrap_unaryfunc_L10063_spec := by unfold c_Objects_typeobject_c_wrap_unaryfunc_L10063_spec c_Objects_typeobject_c_wrap_unaryfunc_L10063_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-PyType-GetModule-L5918"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModule"]
    statement := "PyType_GetModule satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:5918-5938"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModule_L5918_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModule_L5918_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetModuleState-DuringGC-L5941"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModuleState_DuringGC"]
    statement := "PyType_GetModuleState_DuringGC satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:5941-5948"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModuleState_DuringGC_L5941_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetModuleState-L5951"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModuleState"]
    statement := "PyType_GetModuleState satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:5951-5958"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModuleState_L5951_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModuleState_L5951_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetModuleByToken-L6015"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModuleByToken"]
    statement := "PyType_GetModuleByToken satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6015-6018"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModuleByToken_L6015_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetModuleByDef-L6021"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModuleByDef"]
    statement := "PyType_GetModuleByDef satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:6021-6032"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModuleByDef_L6021_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-GetTypeData-DuringGC-L6140"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyObject_GetTypeData_DuringGC"]
    statement := "PyObject_GetTypeData_DuringGC satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6140-6144"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_spec
    thm := some ``c_Objects_typeobject_c_PyObject_GetTypeData_DuringGC_L6140_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-GetTypeData-L6147"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyObject_GetTypeData"]
    statement := "PyObject_GetTypeData satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6147-6150"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyObject_GetTypeData_L6147_spec
    thm := some ``c_Objects_typeobject_c_PyObject_GetTypeData_L6147_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-GetItemData-DuringGC-L6177"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyObject_GetItemData_DuringGC"]
    statement := "PyObject_GetItemData_DuringGC satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6177-6180"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_spec
    thm := some ``c_Objects_typeobject_c_PyObject_GetItemData_DuringGC_L6177_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-GetItemData-L6183"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyObject_GetItemData"]
    statement := "PyObject_GetItemData satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6183-6186"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyObject_GetItemData_L6183_spec
    thm := some ``c_Objects_typeobject_c_PyObject_GetItemData_L6183_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-LookupRef-L6440"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_LookupRef"]
    statement := "_PyType_LookupRef satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6440-6443"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_LookupRef_L6440_spec
    thm := some ``c_Objects_typeobject_c__PyType_LookupRef_L6440_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Lookup-L6448"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_Lookup"]
    statement := "_PyType_Lookup satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6448-6453"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_Lookup_L6448_spec
    thm := some ``c_Objects_typeobject_c__PyType_Lookup_L6448_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Validate-L6513"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_Validate"]
    statement := "_PyType_Validate satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:6513-6528"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_Validate_L6513_spec
    thm := some ``c_Objects_typeobject_c__PyType_Validate_L6513_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-SetFlagsRecursive-L6554"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_SetFlagsRecursive"]
    statement := "_PyType_SetFlagsRecursive satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:6554-6576"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_spec
    thm := some ``c_Objects_typeobject_c__PyType_SetFlagsRecursive_L6554_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetDict-L563"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetDict"]
    statement := "PyType_GetDict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:563-567"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetDict_L563_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetDict_L563_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-LookupSubclasses-L762"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_LookupSubclasses"]
    statement := "_PyType_LookupSubclasses satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:762-765"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_LookupSubclasses_L762_spec
    thm := some ``c_Objects_typeobject_c__PyType_LookupSubclasses_L762_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-InitSubclasses-L768"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_InitSubclasses"]
    statement := "_PyType_InitSubclasses satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:768-775"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_InitSubclasses_L768_spec
    thm := some ``c_Objects_typeobject_c__PyType_InitSubclasses_L768_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-DocWithoutSignature-L936"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_DocWithoutSignature"]
    statement := "_PyType_DocWithoutSignature satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:936-946"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_spec
    thm := some ``c_Objects_typeobject_c__PyType_DocWithoutSignature_L936_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetDocFromInternalDoc-L949"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_GetDocFromInternalDoc"]
    statement := "_PyType_GetDocFromInternalDoc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:949-958"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_spec
    thm := some ``c_Objects_typeobject_c__PyType_GetDocFromInternalDoc_L949_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-ClearCache-L1064"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_ClearCache"]
    statement := "PyType_ClearCache satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:1064-1068"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_ClearCache_L1064_spec
    thm := some ``c_Objects_typeobject_c_PyType_ClearCache_L1064_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Watch-L1134"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_Watch"]
    statement := "PyType_Watch satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:1134-1151"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_Watch_L1134_spec
    thm := some ``c_Objects_typeobject_c_PyType_Watch_L1134_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Unwatch-L1154"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_Unwatch"]
    statement := "PyType_Unwatch satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:1154-1167"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_Unwatch_L1154_spec
    thm := some ``c_Objects_typeobject_c_PyType_Unwatch_L1154_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Modified-L1279"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_Modified"]
    statement := "PyType_Modified satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1279-1289"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_Modified_L1279_spec
    thm := some ``c_Objects_typeobject_c_PyType_Modified_L1279_thm },
  { id := "c-wp-Objects-typeobject-c-check-set-special-type-attr-L1519"
    pyFile := "Objects/typeobject.c"
    pyFns := ["check_set_special_type_attr"]
    statement := "check_set_special_type_attr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:1519-1540"
    status := .proven
    prop := ``c_Objects_typeobject_c_check_set_special_type_attr_L1519_spec
    thm := some ``c_Objects_typeobject_c_check_set_special_type_attr_L1519_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-Name-L1543"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_Name"]
    statement := "_PyType_Name satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1543-1554"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_Name_L1543_spec
    thm := some ``c_Objects_typeobject_c__PyType_Name_L1543_thm },
  { id := "c-wp-Objects-typeobject-c-common-reduce-L8390"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_common_reduce"]
    statement := "_common_reduce satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:8390-8405"
    status := .proven
    prop := ``c_Objects_typeobject_c__common_reduce_L8390_spec
    thm := some ``c_Objects_typeobject_c__common_reduce_L8390_thm },
  { id := "c-wp-Objects-typeobject-c-object-reduce-impl-L8414"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object___reduce___impl"]
    statement := "object___reduce___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:8414-8418"
    status := .proven
    prop := ``c_Objects_typeobject_c_object___reduce___impl_L8414_spec
    thm := some ``c_Objects_typeobject_c_object___reduce___impl_L8414_thm },
  { id := "c-wp-Objects-typeobject-c-object-subclasshook-L8464"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object_subclasshook"]
    statement := "object_subclasshook satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:8464-8467"
    status := .proven
    prop := ``c_Objects_typeobject_c_object_subclasshook_L8464_spec
    thm := some ``c_Objects_typeobject_c_object_subclasshook_L8464_thm },
  { id := "c-wp-Objects-typeobject-c-object-init-subclass-L8478"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object_init_subclass"]
    statement := "object_init_subclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:8478-8481"
    status := .proven
    prop := ``c_Objects_typeobject_c_object_init_subclass_L8478_spec
    thm := some ``c_Objects_typeobject_c_object_init_subclass_L8478_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-AddMethod-L8724"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_AddMethod"]
    statement := "_PyType_AddMethod satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:8724-8727"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_AddMethod_L8724_spec
    thm := some ``c_Objects_typeobject_c__PyType_AddMethod_L8724_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-set-type-L9138"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_set_type"]
    statement := "type_ready_set_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:9138-9153"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_set_type_L9138_spec
    thm := some ``c_Objects_typeobject_c_type_ready_set_type_L9138_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-set-dict-L9185"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_set_dict"]
    statement := "type_ready_set_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:9185-9197"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_set_dict_L9185_spec
    thm := some ``c_Objects_typeobject_c_type_ready_set_dict_L9185_thm },
  { id := "c-wp-Objects-typeobject-c-check-pow-args-L9928"
    pyFile := "Objects/typeobject.c"
    pyFns := ["check_pow_args"]
    statement := "check_pow_args satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:9928-9946"
    status := .proven
    prop := ``c_Objects_typeobject_c_check_pow_args_L9928_spec
    thm := some ``c_Objects_typeobject_c_check_pow_args_L9928_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-lenfunc-L9957"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_lenfunc"]
    statement := "wrap_lenfunc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:9957-9968"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_lenfunc_L9957_spec
    thm := some ``c_Objects_typeobject_c_wrap_lenfunc_L9957_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-inquirypred-L9971"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_inquirypred"]
    statement := "wrap_inquirypred satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:9971-9982"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_inquirypred_L9971_spec
    thm := some ``c_Objects_typeobject_c_wrap_inquirypred_L9971_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-unaryfunc-L10063"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_unaryfunc"]
    statement := "wrap_unaryfunc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:10063-10070"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_unaryfunc_L10063_spec
    thm := some ``c_Objects_typeobject_c_wrap_unaryfunc_L10063_thm }
]

end PyLean.CWP.CWave16b
