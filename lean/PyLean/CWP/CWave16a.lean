import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave16a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:1557-1567` (`type_name`). -/
def c_Objects_typeobject_c_type_name_L1557_fn : CFunc :=
  { name := "type_name"
    pyFile := "Objects/typeobject.c"
    lineStart := 1557
    lineEnd := 1567
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9))) (.seq (.assignLocal "et" (.var "type")) (.ret (.call "_Py_NewRef" [(.field (.var "et") "ht_name")]))) (.ret (.call "PyUnicode_FromString" [(.call "_PyType_Name" [(.var "type")])])))) }

def c_Objects_typeobject_c_type_name_L1557_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a__unused_closure : CVal),
    (((evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_name_L1557_fn [(CVal.ptr o_tp), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_tp "ht_name")] h).1)) ∧
    (((evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_name_L1557_fn [(CVal.ptr o_tp), a__unused_closure] h = (defaultCEnv "PyUnicode_FromString" [(defaultCEnv "_PyType_Name" [(CVal.ptr o_tp)] h).1] (defaultCEnv "_PyType_Name" [(CVal.ptr o_tp)] h).2).1))

theorem c_Objects_typeobject_c_type_name_L1557_thm : c_Objects_typeobject_c_type_name_L1557_spec := by unfold c_Objects_typeobject_c_type_name_L1557_spec c_Objects_typeobject_c_type_name_L1557_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1570-1580` (`type_qualname`). -/
def c_Objects_typeobject_c_type_qualname_L1570_fn : CFunc :=
  { name := "type_qualname"
    pyFile := "Objects/typeobject.c"
    lineStart := 1570
    lineEnd := 1580
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9))) (.seq (.assignLocal "et" (.var "type")) (.ret (.call "_Py_NewRef" [(.field (.var "et") "ht_qualname")]))) (.ret (.call "PyUnicode_FromString" [(.call "_PyType_Name" [(.var "type")])])))) }

def c_Objects_typeobject_c_type_qualname_L1570_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a__unused_closure : CVal),
    (((evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_qualname_L1570_fn [(CVal.ptr o_tp), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_tp "ht_qualname")] h).1)) ∧
    (((evalBinOp .band (h.fields o_tp "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_qualname_L1570_fn [(CVal.ptr o_tp), a__unused_closure] h = (defaultCEnv "PyUnicode_FromString" [(defaultCEnv "_PyType_Name" [(CVal.ptr o_tp)] h).1] (defaultCEnv "_PyType_Name" [(CVal.ptr o_tp)] h).2).1))

theorem c_Objects_typeobject_c_type_qualname_L1570_thm : c_Objects_typeobject_c_type_qualname_L1570_spec := by unfold c_Objects_typeobject_c_type_qualname_L1570_spec c_Objects_typeobject_c_type_qualname_L1570_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1670-1674` (`type_get_module`). -/
def c_Objects_typeobject_c_type_get_module_L1670_fn : CFunc :=
  { name := "type_get_module"
    pyFile := "Objects/typeobject.c"
    lineStart := 1670
    lineEnd := 1674
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.ret (.call "type_module" [(.var "type")]))) }

def c_Objects_typeobject_c_type_get_module_L1670_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_typeobject_c_type_get_module_L1670_fn [a_tp, a__unused_closure] h = (defaultCEnv "type_module" [a_tp] h).1

theorem c_Objects_typeobject_c_type_get_module_L1670_thm : c_Objects_typeobject_c_type_get_module_L1670_spec := by unfold c_Objects_typeobject_c_type_get_module_L1670_spec c_Objects_typeobject_c_type_get_module_L1670_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1727-1730` (`PyType_GetFullyQualifiedName`). -/
def c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_fn : CFunc :=
  { name := "PyType_GetFullyQualifiedName"
    pyFile := "Objects/typeobject.c"
    lineStart := 1727
    lineEnd := 1730
    params := ["type"]
    body := (.ret (.call "_PyType_GetFullyQualifiedName" [(.var "type"), (.int 46)])) }

def c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_fn [a_type] h = (defaultCEnv "_PyType_GetFullyQualifiedName" [a_type, (CVal.int 46)] h).1

theorem c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_thm : c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_spec := by unfold c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_spec c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1797-1805` (`type_get_bases`). -/
def c_Objects_typeobject_c_type_get_bases_L1797_fn : CFunc :=
  { name := "type_get_bases"
    pyFile := "Objects/typeobject.c"
    lineStart := 1797
    lineEnd := 1805
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.callAssign "bases" "_PyType_GetBases" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "bases") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.var "bases"))))) }

def c_Objects_typeobject_c_type_get_bases_L1797_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyType_GetBases" [a_tp] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_get_bases_L1797_fn [a_tp, a__unused_closure] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyType_GetBases" [a_tp] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_get_bases_L1797_fn [a_tp, a__unused_closure] h = (defaultCEnv "_PyType_GetBases" [a_tp] h).1))

theorem c_Objects_typeobject_c_type_get_bases_L1797_thm : c_Objects_typeobject_c_type_get_bases_L1797_spec := by unfold c_Objects_typeobject_c_type_get_bases_L1797_spec c_Objects_typeobject_c_type_get_bases_L1797_fn; c_wp

/-- Mirror of `Objects/typeobject.c:1808-1816` (`type_get_mro`). -/
def c_Objects_typeobject_c_type_get_mro_L1808_fn : CFunc :=
  { name := "type_get_mro"
    pyFile := "Objects/typeobject.c"
    lineStart := 1808
    lineEnd := 1816
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.callAssign "mro" "lookup_tp_mro" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "mro") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "mro")]))))) }

def c_Objects_typeobject_c_type_get_mro_L1808_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "lookup_tp_mro" [a_tp] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_get_mro_L1808_fn [a_tp, a__unused_closure] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (defaultCEnv "lookup_tp_mro" [a_tp] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_get_mro_L1808_fn [a_tp, a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "lookup_tp_mro" [a_tp] h).1] (defaultCEnv "lookup_tp_mro" [a_tp] h).2).1))

theorem c_Objects_typeobject_c_type_get_mro_L1808_thm : c_Objects_typeobject_c_type_get_mro_L1808_spec := by unfold c_Objects_typeobject_c_type_get_mro_L1808_spec c_Objects_typeobject_c_type_get_mro_L1808_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2064-2076` (`type_set_bases`). -/
def c_Objects_typeobject_c_type_set_bases_L2064_fn : CFunc :=
  { name := "type_set_bases"
    pyFile := "Objects/typeobject.c"
    lineStart := 2064
    lineEnd := 2076
    params := ["tp", "new_bases", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.callAssign "res" "type_check_new_bases" [(.var "type"), (.var "new_bases"), (.unop .addr (.var "best_base"))]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.callAssign "res" "type_set_bases_unlocked" [(.var "type"), (.var "new_bases"), (.var "best_base")]) .nop) (.ret (.var "res"))))) }

def c_Objects_typeobject_c_type_set_bases_L2064_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_new_bases : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "type_check_new_bases" [a_tp, a_new_bases, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_set_bases_L2064_fn [a_tp, a_new_bases, a__unused_closure] h = (defaultCEnv "type_set_bases_unlocked" [a_tp, a_new_bases, CVal.null] (defaultCEnv "type_check_new_bases" [a_tp, a_new_bases, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "type_check_new_bases" [a_tp, a_new_bases, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_set_bases_L2064_fn [a_tp, a_new_bases, a__unused_closure] h = (defaultCEnv "type_check_new_bases" [a_tp, a_new_bases, (evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_typeobject_c_type_set_bases_L2064_thm : c_Objects_typeobject_c_type_set_bases_L2064_spec := by unfold c_Objects_typeobject_c_type_set_bases_L2064_spec c_Objects_typeobject_c_type_set_bases_L2064_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2079-2087` (`type_dict`). -/
def c_Objects_typeobject_c_type_dict_L2079_fn : CFunc :=
  { name := "type_dict"
    pyFile := "Objects/typeobject.c"
    lineStart := 2079
    lineEnd := 2087
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.callAssign "dict" "lookup_tp_dict" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "PyDictProxy_New" [(.var "dict")]))))) }

def c_Objects_typeobject_c_type_dict_L2079_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "lookup_tp_dict" [a_tp] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_dict_L2079_fn [a_tp, a__unused_closure] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (defaultCEnv "lookup_tp_dict" [a_tp] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_dict_L2079_fn [a_tp, a__unused_closure] h = (defaultCEnv "PyDictProxy_New" [(defaultCEnv "lookup_tp_dict" [a_tp] h).1] (defaultCEnv "lookup_tp_dict" [a_tp] h).2).1))

theorem c_Objects_typeobject_c_type_dict_L2079_thm : c_Objects_typeobject_c_type_dict_L2079_spec := by unfold c_Objects_typeobject_c_type_dict_L2079_spec c_Objects_typeobject_c_type_dict_L2079_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2111-2115` (`type_get_text_signature`). -/
def c_Objects_typeobject_c_type_get_text_signature_L2111_fn : CFunc :=
  { name := "type_get_text_signature"
    pyFile := "Objects/typeobject.c"
    lineStart := 2111
    lineEnd := 2115
    params := ["tp", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.ret (.call "_PyType_GetTextSignatureFromInternalDoc" [(.field (.var "type") "tp_name"), (.field (.var "type") "tp_doc"), (.int 0)]))) }

def c_Objects_typeobject_c_type_get_text_signature_L2111_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Objects_typeobject_c_type_get_text_signature_L2111_fn [(CVal.ptr o_tp), a__unused_closure] h = (defaultCEnv "_PyType_GetTextSignatureFromInternalDoc" [(h.fields o_tp "tp_name"), (h.fields o_tp "tp_doc"), (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_type_get_text_signature_L2111_thm : c_Objects_typeobject_c_type_get_text_signature_L2111_spec := by unfold c_Objects_typeobject_c_type_get_text_signature_L2111_spec c_Objects_typeobject_c_type_get_text_signature_L2111_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2393-2397` (`type___instancecheck___impl`). -/
def c_Objects_typeobject_c_type___instancecheck___impl_L2393_fn : CFunc :=
  { name := "type___instancecheck___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 2393
    lineEnd := 2397
    params := ["self", "instance"]
    body := (.ret (.call "_PyObject_RealIsInstance" [(.var "instance"), (.var "self")])) }

def c_Objects_typeobject_c_type___instancecheck___impl_L2393_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_instance : CVal),
    callCFuncRet c_Objects_typeobject_c_type___instancecheck___impl_L2393_fn [a_self, a_instance] h = (defaultCEnv "_PyObject_RealIsInstance" [a_instance, a_self] h).1

theorem c_Objects_typeobject_c_type___instancecheck___impl_L2393_thm : c_Objects_typeobject_c_type___instancecheck___impl_L2393_spec := by unfold c_Objects_typeobject_c_type___instancecheck___impl_L2393_spec c_Objects_typeobject_c_type___instancecheck___impl_L2393_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2409-2413` (`type___subclasscheck___impl`). -/
def c_Objects_typeobject_c_type___subclasscheck___impl_L2409_fn : CFunc :=
  { name := "type___subclasscheck___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 2409
    lineEnd := 2413
    params := ["self", "subclass"]
    body := (.ret (.call "_PyObject_RealIsSubclass" [(.var "subclass"), (.var "self")])) }

def c_Objects_typeobject_c_type___subclasscheck___impl_L2409_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_subclass : CVal),
    callCFuncRet c_Objects_typeobject_c_type___subclasscheck___impl_L2409_fn [a_self, a_subclass] h = (defaultCEnv "_PyObject_RealIsSubclass" [a_subclass, a_self] h).1

theorem c_Objects_typeobject_c_type___subclasscheck___impl_L2409_thm : c_Objects_typeobject_c_type___subclasscheck___impl_L2409_spec := by unfold c_Objects_typeobject_c_type___subclasscheck___impl_L2409_spec c_Objects_typeobject_c_type___subclasscheck___impl_L2409_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2611-2614` (`PyType_GenericNew`). -/
def c_Objects_typeobject_c_PyType_GenericNew_L2611_fn : CFunc :=
  { name := "PyType_GenericNew"
    pyFile := "Objects/typeobject.c"
    lineStart := 2611
    lineEnd := 2614
    params := ["type", "args", "kwds"]
    body := (.ret (.call "tp_alloc" [(.var "type"), (.int 0)])) }

def c_Objects_typeobject_c_PyType_GenericNew_L2611_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GenericNew_L2611_fn [a_type, a_args, a_kwds] h = (defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_PyType_GenericNew_L2611_thm : c_Objects_typeobject_c_PyType_GenericNew_L2611_spec := by unfold c_Objects_typeobject_c_PyType_GenericNew_L2611_spec c_Objects_typeobject_c_PyType_GenericNew_L2611_fn; c_wp

/-- Mirror of `Objects/typeobject.c:2969-2972` (`PyType_IsSubtype`). -/
def c_Objects_typeobject_c_PyType_IsSubtype_L2969_fn : CFunc :=
  { name := "PyType_IsSubtype"
    pyFile := "Objects/typeobject.c"
    lineStart := 2969
    lineEnd := 2972
    params := ["a", "b"]
    body := (.ret (.call "is_subtype_with_mro" [(.field (.var "a") "tp_mro"), (.var "a"), (.var "b")])) }

def c_Objects_typeobject_c_PyType_IsSubtype_L2969_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_b : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_IsSubtype_L2969_fn [(CVal.ptr o_a), a_b] h = (defaultCEnv "is_subtype_with_mro" [(h.fields o_a "tp_mro"), (CVal.ptr o_a), a_b] h).1

theorem c_Objects_typeobject_c_PyType_IsSubtype_L2969_thm : c_Objects_typeobject_c_PyType_IsSubtype_L2969_spec := by unfold c_Objects_typeobject_c_PyType_IsSubtype_L2969_spec c_Objects_typeobject_c_PyType_IsSubtype_L2969_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3079-3082` (`lookup_method`). -/
def c_Objects_typeobject_c_lookup_method_L3079_fn : CFunc :=
  { name := "lookup_method"
    pyFile := "Objects/typeobject.c"
    lineStart := 3079
    lineEnd := 3082
    params := ["self", "attr", "out"]
    body := (.ret (.call "lookup_method_ex" [(.var "self"), (.var "attr"), (.var "out"), (.int 1)])) }

def c_Objects_typeobject_c_lookup_method_L3079_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr : CVal) (a_out : CVal),
    callCFuncRet c_Objects_typeobject_c_lookup_method_L3079_fn [a_self, a_attr, a_out] h = (defaultCEnv "lookup_method_ex" [a_self, a_attr, a_out, (CVal.int 1)] h).1

theorem c_Objects_typeobject_c_lookup_method_L3079_thm : c_Objects_typeobject_c_lookup_method_L3079_spec := by unfold c_Objects_typeobject_c_lookup_method_L3079_spec c_Objects_typeobject_c_lookup_method_L3079_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3101-3109` (`call_unbound_noarg`). -/
def c_Objects_typeobject_c_call_unbound_noarg_L3101_fn : CFunc :=
  { name := "call_unbound_noarg"
    pyFile := "Objects/typeobject.c"
    lineStart := 3101
    lineEnd := 3109
    params := ["unbound", "func", "self"]
    body := (.ifElse (.var "unbound") (.ret (.call "PyObject_CallOneArg" [(.var "func"), (.var "self")])) (.ret (.call "_PyObject_CallNoArgs" [(.var "func")]))) }

def c_Objects_typeobject_c_call_unbound_noarg_L3101_spec : Prop :=
  ∀ (h : CHeap) (a_unbound : CVal) (a_func : CVal) (a_self : CVal),
    ((a_unbound).truthy = true → (callCFuncRet c_Objects_typeobject_c_call_unbound_noarg_L3101_fn [a_unbound, a_func, a_self] h = (defaultCEnv "PyObject_CallOneArg" [a_func, a_self] h).1)) ∧
    ((a_unbound).truthy = false → (callCFuncRet c_Objects_typeobject_c_call_unbound_noarg_L3101_fn [a_unbound, a_func, a_self] h = (defaultCEnv "_PyObject_CallNoArgs" [a_func] h).1))

theorem c_Objects_typeobject_c_call_unbound_noarg_L3101_thm : c_Objects_typeobject_c_call_unbound_noarg_L3101_spec := by unfold c_Objects_typeobject_c_call_unbound_noarg_L3101_spec c_Objects_typeobject_c_call_unbound_noarg_L3101_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3246-3249` (`_PyObject_MaybeCallSpecialNoArgs`). -/
def c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_fn : CFunc :=
  { name := "_PyObject_MaybeCallSpecialNoArgs"
    pyFile := "Objects/typeobject.c"
    lineStart := 3246
    lineEnd := 3249
    params := ["self", "attr"]
    body := (.ret (.call "maybe_call_special_no_args" [(.var "self"), (.var "attr"), (.int 0)])) }

def c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr : CVal),
    callCFuncRet c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_fn [a_self, a_attr] h = (defaultCEnv "maybe_call_special_no_args" [a_self, a_attr, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_thm : c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_spec := by unfold c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_spec c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3252-3255` (`_PyObject_MaybeCallSpecialOneArg`). -/
def c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_fn : CFunc :=
  { name := "_PyObject_MaybeCallSpecialOneArg"
    pyFile := "Objects/typeobject.c"
    lineStart := 3252
    lineEnd := 3255
    params := ["self", "attr", "arg"]
    body := (.ret (.call "maybe_call_special_one_arg" [(.var "self"), (.var "attr"), (.var "arg"), (.int 0)])) }

def c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_attr : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_fn [a_self, a_attr, a_arg] h = (defaultCEnv "maybe_call_special_one_arg" [a_self, a_attr, a_arg, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_thm : c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_spec := by unfold c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_spec c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3559-3566` (`mro_implementation`). -/
def c_Objects_typeobject_c_mro_implementation_L3559_fn : CFunc :=
  { name := "mro_implementation"
    pyFile := "Objects/typeobject.c"
    lineStart := 3559
    lineEnd := 3566
    params := ["type"]
    body := (.seq (.callAssign "mro" "mro_implementation_unlocked" [(.var "type")]) (.ret (.var "mro"))) }

def c_Objects_typeobject_c_mro_implementation_L3559_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_typeobject_c_mro_implementation_L3559_fn [a_type] h = (defaultCEnv "mro_implementation_unlocked" [a_type] h).1

theorem c_Objects_typeobject_c_mro_implementation_L3559_thm : c_Objects_typeobject_c_mro_implementation_L3559_spec := by unfold c_Objects_typeobject_c_mro_implementation_L3559_spec c_Objects_typeobject_c_mro_implementation_L3559_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3802-3808` (`shape_differs`). -/
def c_Objects_typeobject_c_shape_differs_L3802_fn : CFunc :=
  { name := "shape_differs"
    pyFile := "Objects/typeobject.c"
    lineStart := 3802
    lineEnd := 3808
    params := ["t1", "t2"]
    body := (.ret (.binop .or (.binop .ne (.field (.var "t1") "tp_basicsize") (.field (.var "t2") "tp_basicsize")) (.binop .ne (.field (.var "t1") "tp_itemsize") (.field (.var "t2") "tp_itemsize")))) }

def c_Objects_typeobject_c_shape_differs_L3802_spec : Prop :=
  ∀ (h : CHeap) (o_t1 : Nat) (o_t2 : Nat),
    callCFuncRet c_Objects_typeobject_c_shape_differs_L3802_fn [(CVal.ptr o_t1), (CVal.ptr o_t2)] h = (evalBinOp .or (evalBinOp .ne (h.fields o_t1 "tp_basicsize") (h.fields o_t2 "tp_basicsize")) (evalBinOp .ne (h.fields o_t1 "tp_itemsize") (h.fields o_t2 "tp_itemsize")))

theorem c_Objects_typeobject_c_shape_differs_L3802_thm : c_Objects_typeobject_c_shape_differs_L3802_spec := by unfold c_Objects_typeobject_c_shape_differs_L3802_spec c_Objects_typeobject_c_shape_differs_L3802_fn; c_wp

/-- Mirror of `Objects/typeobject.c:3811-3827` (`solid_base`). -/
def c_Objects_typeobject_c_solid_base_L3811_fn : CFunc :=
  { name := "solid_base"
    pyFile := "Objects/typeobject.c"
    lineStart := 3811
    lineEnd := 3827
    params := ["type"]
    body := (.seq (.ifElse (.field (.var "type") "tp_base") (.callAssign "base" "solid_base" [(.field (.var "type") "tp_base")]) (.assignLocal "base" (.unop .addr (.var "PyBaseObject_Type")))) (.ifElse (.call "shape_differs" [(.var "type"), (.var "base")]) (.ret (.var "type")) (.ret (.var "base")))) }

def c_Objects_typeobject_c_solid_base_L3811_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((h.fields o_type "tp_base")).truthy = true → ((defaultCEnv "shape_differs" [(CVal.ptr o_type), (defaultCEnv "solid_base" [(h.fields o_type "tp_base")] h).1] (defaultCEnv "solid_base" [(h.fields o_type "tp_base")] h).2).1).truthy = true → (callCFuncRet c_Objects_typeobject_c_solid_base_L3811_fn [(CVal.ptr o_type)] h = (CVal.ptr o_type))) ∧
    (((h.fields o_type "tp_base")).truthy = true → ((defaultCEnv "shape_differs" [(CVal.ptr o_type), (defaultCEnv "solid_base" [(h.fields o_type "tp_base")] h).1] (defaultCEnv "solid_base" [(h.fields o_type "tp_base")] h).2).1).truthy = false → (callCFuncRet c_Objects_typeobject_c_solid_base_L3811_fn [(CVal.ptr o_type)] h = (defaultCEnv "solid_base" [(h.fields o_type "tp_base")] h).1)) ∧
    (((h.fields o_type "tp_base")).truthy = false → ((defaultCEnv "shape_differs" [(CVal.ptr o_type), (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Objects_typeobject_c_solid_base_L3811_fn [(CVal.ptr o_type)] h = (CVal.ptr o_type))) ∧
    (((h.fields o_type "tp_base")).truthy = false → ((defaultCEnv "shape_differs" [(CVal.ptr o_type), (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Objects_typeobject_c_solid_base_L3811_fn [(CVal.ptr o_type)] h = (evalUnOp .addr CVal.null)))

theorem c_Objects_typeobject_c_solid_base_L3811_thm : c_Objects_typeobject_c_solid_base_L3811_spec := by unfold c_Objects_typeobject_c_solid_base_L3811_spec c_Objects_typeobject_c_solid_base_L3811_fn; c_wp

/-- Mirror of `Objects/typeobject.c:4029-4034` (`raise_dict_descr_error`). -/
def c_Objects_typeobject_c_raise_dict_descr_error_L4029_fn : CFunc :=
  { name := "raise_dict_descr_error"
    pyFile := "Objects/typeobject.c"
    lineStart := 4029
    lineEnd := 4034
    params := ["obj"]
    body := (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "this __dict__ descriptor does not support '%.200s' objects"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) }

def c_Objects_typeobject_c_raise_dict_descr_error_L4029_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (callCFuncHeap c_Objects_typeobject_c_raise_dict_descr_error_L4029_fn [a_obj] h).exc.isSome = true

theorem c_Objects_typeobject_c_raise_dict_descr_error_L4029_thm : c_Objects_typeobject_c_raise_dict_descr_error_L4029_spec := by unfold c_Objects_typeobject_c_raise_dict_descr_error_L4029_spec c_Objects_typeobject_c_raise_dict_descr_error_L4029_fn; c_wp

/-- Mirror of `Objects/typeobject.c:4175-4194` (`type_init`). -/
def c_Objects_typeobject_c_type_init_L4175_fn : CFunc :=
  { name := "type_init"
    pyFile := "Objects/typeobject.c"
    lineStart := 4175
    lineEnd := 4194
    params := ["cls", "args", "kwds"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "kwds") (.int 0)) (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 1))) (.binop .ne (.call "PyDict_GET_SIZE" [(.var "kwds")]) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "type.__init__() takes no keyword arguments")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 1)) (.binop .ne (.call "PyTuple_GET_SIZE" [(.var "args")]) (.int 3))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "type.__init__() takes 1 or 3 arguments")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_type_init_L4175_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .eq (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (CVal.int 1))) (evalBinOp .ne (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1 (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_init_L4175_fn [a_cls, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_init_L4175_fn [a_cls, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .eq (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (CVal.int 1))) (evalBinOp .ne (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1 (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "PyTuple_GET_SIZE" [a_args] (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).2).1 (CVal.int 1)) (evalBinOp .ne (defaultCEnv "PyTuple_GET_SIZE" [a_args] (defaultCEnv "PyTuple_GET_SIZE" [a_args] (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).2).2).1 (CVal.int 3)))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_init_L4175_fn [a_cls, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_init_L4175_fn [a_cls, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .eq (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (CVal.int 1))) (evalBinOp .ne (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1 (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "PyTuple_GET_SIZE" [a_args] (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).2).1 (CVal.int 1)) (evalBinOp .ne (defaultCEnv "PyTuple_GET_SIZE" [a_args] (defaultCEnv "PyTuple_GET_SIZE" [a_args] (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).2).2).1 (CVal.int 3)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_init_L4175_fn [a_cls, a_args, a_kwds] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type_init_L4175_thm : c_Objects_typeobject_c_type_init_L4175_spec := by unfold c_Objects_typeobject_c_type_init_L4175_spec c_Objects_typeobject_c_type_init_L4175_fn; c_wp

/-- Mirror of `Objects/typeobject.c:4198-4201` (`PyType_GetFlags`). -/
def c_Objects_typeobject_c_PyType_GetFlags_L4198_fn : CFunc :=
  { name := "PyType_GetFlags"
    pyFile := "Objects/typeobject.c"
    lineStart := 4198
    lineEnd := 4201
    params := ["type"]
    body := (.ret (.field (.var "type") "tp_flags")) }

def c_Objects_typeobject_c_PyType_GetFlags_L4198_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    callCFuncRet c_Objects_typeobject_c_PyType_GetFlags_L4198_fn [(CVal.ptr o_type)] h = (h.fields o_type "tp_flags")

theorem c_Objects_typeobject_c_PyType_GetFlags_L4198_thm : c_Objects_typeobject_c_PyType_GetFlags_L4198_spec := by unfold c_Objects_typeobject_c_PyType_GetFlags_L4198_spec c_Objects_typeobject_c_PyType_GetFlags_L4198_fn; c_wp

/-- Mirror of `Objects/typeobject.c:4205-4208` (`PyType_SUPPORTS_WEAKREFS`). -/
def c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_fn : CFunc :=
  { name := "PyType_SUPPORTS_WEAKREFS"
    pyFile := "Objects/typeobject.c"
    lineStart := 4205
    lineEnd := 4208
    params := ["type"]
    body := (.ret (.call "_PyType_SUPPORTS_WEAKREFS" [(.var "type")])) }

def c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_fn [a_type] h = (defaultCEnv "_PyType_SUPPORTS_WEAKREFS" [a_type] h).1

theorem c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_thm : c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_spec := by unfold c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_spec c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5173-5187` (`type_vectorcall`). -/
def c_Objects_typeobject_c_type_vectorcall_L5173_fn : CFunc :=
  { name := "type_vectorcall"
    pyFile := "Objects/typeobject.c"
    lineStart := 5173
    lineEnd := 5187
    params := ["metatype", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "nargs") (.int 1)) (.binop .eq (.var "metatype") (.unop .addr (.var "PyType_Type")))) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwnames") (.int 0)) (.call "_PyArg_NoKwnames" [(.str "type"), (.var "kwnames")]))) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.call "_Py_TYPE_impl" [(.index (.var "args") (.int 0))])]))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyObject_MakeTpCall" [(.var "tstate"), (.var "metatype"), (.var "args"), (.var "nargs"), (.var "kwnames")]))))) }

def c_Objects_typeobject_c_type_vectorcall_L5173_spec : Prop :=
  ∀ (h : CHeap) (a_metatype : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).1 (CVal.int 1)) (evalBinOp .eq a_metatype (evalUnOp .addr CVal.null)))).truthy = true → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) (defaultCEnv "_PyArg_NoKwnames" [(CVal.str "type"), a_kwnames] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).1))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_vectorcall_L5173_fn [a_metatype, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).1 (CVal.int 1)) (evalBinOp .eq a_metatype (evalUnOp .addr CVal.null)))).truthy = true → ((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) (defaultCEnv "_PyArg_NoKwnames" [(CVal.str "type"), a_kwnames] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_vectorcall_L5173_fn [a_metatype, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [((defaultCEnv "_PyArg_NoKwnames" [(CVal.str "type"), a_kwnames] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2.arr o_args 0)] (defaultCEnv "_PyArg_NoKwnames" [(CVal.str "type"), a_kwnames] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2).1] (defaultCEnv "_Py_TYPE_impl" [((defaultCEnv "_PyArg_NoKwnames" [(CVal.str "type"), a_kwnames] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2.arr o_args 0)] (defaultCEnv "_PyArg_NoKwnames" [(CVal.str "type"), a_kwnames] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).1 (CVal.int 1)) (evalBinOp .eq a_metatype (evalUnOp .addr CVal.null)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_vectorcall_L5173_fn [a_metatype, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (defaultCEnv "_PyObject_MakeTpCall" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).1, a_metatype, (CVal.ptr o_args), (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).1, a_kwnames] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h).2).2).1))

theorem c_Objects_typeobject_c_type_vectorcall_L5173_thm : c_Objects_typeobject_c_type_vectorcall_L5173_spec := by unfold c_Objects_typeobject_c_type_vectorcall_L5173_spec c_Objects_typeobject_c_type_vectorcall_L5173_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5850-5853` (`PyType_FromSlots`). -/
def c_Objects_typeobject_c_PyType_FromSlots_L5850_fn : CFunc :=
  { name := "PyType_FromSlots"
    pyFile := "Objects/typeobject.c"
    lineStart := 5850
    lineEnd := 5853
    params := ["slots"]
    body := (.ret (.call "type_from_slots_or_spec" [(.var "slots"), (.int 0), (.int 0), (.int 0), (.int 0)])) }

def c_Objects_typeobject_c_PyType_FromSlots_L5850_spec : Prop :=
  ∀ (h : CHeap) (a_slots : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_FromSlots_L5850_fn [a_slots] h = (defaultCEnv "type_from_slots_or_spec" [a_slots, (CVal.int 0), (CVal.int 0), (CVal.int 0), (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_PyType_FromSlots_L5850_thm : c_Objects_typeobject_c_PyType_FromSlots_L5850_spec := by unfold c_Objects_typeobject_c_PyType_FromSlots_L5850_spec c_Objects_typeobject_c_PyType_FromSlots_L5850_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5856-5861` (`PyType_FromMetaclass`). -/
def c_Objects_typeobject_c_PyType_FromMetaclass_L5856_fn : CFunc :=
  { name := "PyType_FromMetaclass"
    pyFile := "Objects/typeobject.c"
    lineStart := 5856
    lineEnd := 5861
    params := ["metaclass", "module", "spec", "bases"]
    body := (.ret (.call "type_from_slots_or_spec" [(.int 0), (.var "spec"), (.var "metaclass"), (.var "module"), (.var "bases")])) }

def c_Objects_typeobject_c_PyType_FromMetaclass_L5856_spec : Prop :=
  ∀ (h : CHeap) (a_metaclass : CVal) (a_module : CVal) (a_spec : CVal) (a_bases : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_FromMetaclass_L5856_fn [a_metaclass, a_module, a_spec, a_bases] h = (defaultCEnv "type_from_slots_or_spec" [(CVal.int 0), a_spec, a_metaclass, a_module, a_bases] h).1

theorem c_Objects_typeobject_c_PyType_FromMetaclass_L5856_thm : c_Objects_typeobject_c_PyType_FromMetaclass_L5856_spec := by unfold c_Objects_typeobject_c_PyType_FromMetaclass_L5856_spec c_Objects_typeobject_c_PyType_FromMetaclass_L5856_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5864-5867` (`PyType_FromModuleAndSpec`). -/
def c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_fn : CFunc :=
  { name := "PyType_FromModuleAndSpec"
    pyFile := "Objects/typeobject.c"
    lineStart := 5864
    lineEnd := 5867
    params := ["module", "spec", "bases"]
    body := (.ret (.call "type_from_slots_or_spec" [(.int 0), (.var "spec"), (.int 0), (.var "module"), (.var "bases")])) }

def c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_spec : CVal) (a_bases : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_fn [a_module, a_spec, a_bases] h = (defaultCEnv "type_from_slots_or_spec" [(CVal.int 0), a_spec, (CVal.int 0), a_module, a_bases] h).1

theorem c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_thm : c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_spec := by unfold c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_spec c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5870-5873` (`PyType_FromSpecWithBases`). -/
def c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_fn : CFunc :=
  { name := "PyType_FromSpecWithBases"
    pyFile := "Objects/typeobject.c"
    lineStart := 5870
    lineEnd := 5873
    params := ["spec", "bases"]
    body := (.ret (.call "type_from_slots_or_spec" [(.int 0), (.var "spec"), (.int 0), (.int 0), (.var "bases")])) }

def c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal) (a_bases : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_fn [a_spec, a_bases] h = (defaultCEnv "type_from_slots_or_spec" [(CVal.int 0), a_spec, (CVal.int 0), (CVal.int 0), a_bases] h).1

theorem c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_thm : c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_spec := by unfold c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_spec c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5876-5879` (`PyType_FromSpec`). -/
def c_Objects_typeobject_c_PyType_FromSpec_L5876_fn : CFunc :=
  { name := "PyType_FromSpec"
    pyFile := "Objects/typeobject.c"
    lineStart := 5876
    lineEnd := 5879
    params := ["spec"]
    body := (.ret (.call "type_from_slots_or_spec" [(.int 0), (.var "spec"), (.int 0), (.int 0), (.int 0)])) }

def c_Objects_typeobject_c_PyType_FromSpec_L5876_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_FromSpec_L5876_fn [a_spec] h = (defaultCEnv "type_from_slots_or_spec" [(CVal.int 0), a_spec, (CVal.int 0), (CVal.int 0), (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_PyType_FromSpec_L5876_thm : c_Objects_typeobject_c_PyType_FromSpec_L5876_spec := by unfold c_Objects_typeobject_c_PyType_FromSpec_L5876_spec c_Objects_typeobject_c_PyType_FromSpec_L5876_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5882-5885` (`PyType_GetName`). -/
def c_Objects_typeobject_c_PyType_GetName_L5882_fn : CFunc :=
  { name := "PyType_GetName"
    pyFile := "Objects/typeobject.c"
    lineStart := 5882
    lineEnd := 5885
    params := ["type"]
    body := (.ret (.call "type_name" [(.var "type"), (.int 0)])) }

def c_Objects_typeobject_c_PyType_GetName_L5882_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetName_L5882_fn [a_type] h = (defaultCEnv "type_name" [a_type, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_PyType_GetName_L5882_thm : c_Objects_typeobject_c_PyType_GetName_L5882_spec := by unfold c_Objects_typeobject_c_PyType_GetName_L5882_spec c_Objects_typeobject_c_PyType_GetName_L5882_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5888-5891` (`PyType_GetQualName`). -/
def c_Objects_typeobject_c_PyType_GetQualName_L5888_fn : CFunc :=
  { name := "PyType_GetQualName"
    pyFile := "Objects/typeobject.c"
    lineStart := 5888
    lineEnd := 5891
    params := ["type"]
    body := (.ret (.call "type_qualname" [(.var "type"), (.int 0)])) }

def c_Objects_typeobject_c_PyType_GetQualName_L5888_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetQualName_L5888_fn [a_type] h = (defaultCEnv "type_qualname" [a_type, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_PyType_GetQualName_L5888_thm : c_Objects_typeobject_c_PyType_GetQualName_L5888_spec := by unfold c_Objects_typeobject_c_PyType_GetQualName_L5888_spec c_Objects_typeobject_c_PyType_GetQualName_L5888_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5894-5897` (`PyType_GetModuleName`). -/
def c_Objects_typeobject_c_PyType_GetModuleName_L5894_fn : CFunc :=
  { name := "PyType_GetModuleName"
    pyFile := "Objects/typeobject.c"
    lineStart := 5894
    lineEnd := 5897
    params := ["type"]
    body := (.ret (.call "type_module" [(.var "type")])) }

def c_Objects_typeobject_c_PyType_GetModuleName_L5894_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetModuleName_L5894_fn [a_type] h = (defaultCEnv "type_module" [a_type] h).1

theorem c_Objects_typeobject_c_PyType_GetModuleName_L5894_thm : c_Objects_typeobject_c_PyType_GetModuleName_L5894_spec := by unfold c_Objects_typeobject_c_PyType_GetModuleName_L5894_spec c_Objects_typeobject_c_PyType_GetModuleName_L5894_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5900-5904` (`PyType_GetSlot`). -/
def c_Objects_typeobject_c_PyType_GetSlot_L5900_fn : CFunc :=
  { name := "PyType_GetSlot"
    pyFile := "Objects/typeobject.c"
    lineStart := 5900
    lineEnd := 5904
    params := ["type", "slot_in"]
    body := (.seq (.callAssign "slot" "_PySlot_resolve_type_slot" [(.var "slot_in")]) (.ret (.call "_PySlot_type_getslot" [(.var "type"), (.var "slot")]))) }

def c_Objects_typeobject_c_PyType_GetSlot_L5900_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_slot_in : CVal),
    callCFuncRet c_Objects_typeobject_c_PyType_GetSlot_L5900_fn [a_type, a_slot_in] h = (defaultCEnv "_PySlot_type_getslot" [a_type, (defaultCEnv "_PySlot_resolve_type_slot" [a_slot_in] h).1] (defaultCEnv "_PySlot_resolve_type_slot" [a_slot_in] h).2).1

theorem c_Objects_typeobject_c_PyType_GetSlot_L5900_thm : c_Objects_typeobject_c_PyType_GetSlot_L5900_spec := by unfold c_Objects_typeobject_c_PyType_GetSlot_L5900_spec c_Objects_typeobject_c_PyType_GetSlot_L5900_fn; c_wp

/-- Mirror of `Objects/typeobject.c:5907-5915` (`PyType_GetModule_DuringGC`). -/
def c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_fn : CFunc :=
  { name := "PyType_GetModule_DuringGC"
    pyFile := "Objects/typeobject.c"
    lineStart := 5907
    lineEnd := 5915
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "_PyType_HasFeature" [(.var "type"), (.binop .shl (.int 1) (.int 9))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "et" (.var "type")) (.ret (.field (.var "et") "ht_module"))))) }

def c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_fn [(CVal.ptr o_type)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_fn [(CVal.ptr o_type)] h = ((defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_type), (evalBinOp .shl (CVal.int 1) (CVal.int 9))] h).2.fields o_type "ht_module")))

theorem c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_thm : c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_spec := by unfold c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_spec c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-type-name-L1557"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_name"]
    statement := "type_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1557-1567"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_name_L1557_spec
    thm := some ``c_Objects_typeobject_c_type_name_L1557_thm },
  { id := "c-wp-Objects-typeobject-c-type-qualname-L1570"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_qualname"]
    statement := "type_qualname satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1570-1580"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_qualname_L1570_spec
    thm := some ``c_Objects_typeobject_c_type_qualname_L1570_thm },
  { id := "c-wp-Objects-typeobject-c-type-get-module-L1670"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_get_module"]
    statement := "type_get_module satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:1670-1674"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_get_module_L1670_spec
    thm := some ``c_Objects_typeobject_c_type_get_module_L1670_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetFullyQualifiedName-L1727"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetFullyQualifiedName"]
    statement := "PyType_GetFullyQualifiedName satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:1727-1730"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetFullyQualifiedName_L1727_thm },
  { id := "c-wp-Objects-typeobject-c-type-get-bases-L1797"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_get_bases"]
    statement := "type_get_bases satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1797-1805"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_get_bases_L1797_spec
    thm := some ``c_Objects_typeobject_c_type_get_bases_L1797_thm },
  { id := "c-wp-Objects-typeobject-c-type-get-mro-L1808"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_get_mro"]
    statement := "type_get_mro satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:1808-1816"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_get_mro_L1808_spec
    thm := some ``c_Objects_typeobject_c_type_get_mro_L1808_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-bases-L2064"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_bases"]
    statement := "type_set_bases satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:2064-2076"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_bases_L2064_spec
    thm := some ``c_Objects_typeobject_c_type_set_bases_L2064_thm },
  { id := "c-wp-Objects-typeobject-c-type-dict-L2079"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_dict"]
    statement := "type_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:2079-2087"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_dict_L2079_spec
    thm := some ``c_Objects_typeobject_c_type_dict_L2079_thm },
  { id := "c-wp-Objects-typeobject-c-type-get-text-signature-L2111"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_get_text_signature"]
    statement := "type_get_text_signature satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:2111-2115"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_get_text_signature_L2111_spec
    thm := some ``c_Objects_typeobject_c_type_get_text_signature_L2111_thm },
  { id := "c-wp-Objects-typeobject-c-type-instancecheck-impl-L2393"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type___instancecheck___impl"]
    statement := "type___instancecheck___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:2393-2397"
    status := .proven
    prop := ``c_Objects_typeobject_c_type___instancecheck___impl_L2393_spec
    thm := some ``c_Objects_typeobject_c_type___instancecheck___impl_L2393_thm },
  { id := "c-wp-Objects-typeobject-c-type-subclasscheck-impl-L2409"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type___subclasscheck___impl"]
    statement := "type___subclasscheck___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:2409-2413"
    status := .proven
    prop := ``c_Objects_typeobject_c_type___subclasscheck___impl_L2409_spec
    thm := some ``c_Objects_typeobject_c_type___subclasscheck___impl_L2409_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GenericNew-L2611"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GenericNew"]
    statement := "PyType_GenericNew satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:2611-2614"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GenericNew_L2611_spec
    thm := some ``c_Objects_typeobject_c_PyType_GenericNew_L2611_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-IsSubtype-L2969"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_IsSubtype"]
    statement := "PyType_IsSubtype satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:2969-2972"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_IsSubtype_L2969_spec
    thm := some ``c_Objects_typeobject_c_PyType_IsSubtype_L2969_thm },
  { id := "c-wp-Objects-typeobject-c-lookup-method-L3079"
    pyFile := "Objects/typeobject.c"
    pyFns := ["lookup_method"]
    statement := "lookup_method satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:3079-3082"
    status := .proven
    prop := ``c_Objects_typeobject_c_lookup_method_L3079_spec
    thm := some ``c_Objects_typeobject_c_lookup_method_L3079_thm },
  { id := "c-wp-Objects-typeobject-c-call-unbound-noarg-L3101"
    pyFile := "Objects/typeobject.c"
    pyFns := ["call_unbound_noarg"]
    statement := "call_unbound_noarg satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:3101-3109"
    status := .proven
    prop := ``c_Objects_typeobject_c_call_unbound_noarg_L3101_spec
    thm := some ``c_Objects_typeobject_c_call_unbound_noarg_L3101_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-MaybeCallSpecialNoArgs-L3246"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyObject_MaybeCallSpecialNoArgs"]
    statement := "_PyObject_MaybeCallSpecialNoArgs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:3246-3249"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_spec
    thm := some ``c_Objects_typeobject_c__PyObject_MaybeCallSpecialNoArgs_L3246_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-MaybeCallSpecialOneArg-L3252"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyObject_MaybeCallSpecialOneArg"]
    statement := "_PyObject_MaybeCallSpecialOneArg satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:3252-3255"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_spec
    thm := some ``c_Objects_typeobject_c__PyObject_MaybeCallSpecialOneArg_L3252_thm },
  { id := "c-wp-Objects-typeobject-c-mro-implementation-L3559"
    pyFile := "Objects/typeobject.c"
    pyFns := ["mro_implementation"]
    statement := "mro_implementation satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:3559-3566"
    status := .proven
    prop := ``c_Objects_typeobject_c_mro_implementation_L3559_spec
    thm := some ``c_Objects_typeobject_c_mro_implementation_L3559_thm },
  { id := "c-wp-Objects-typeobject-c-shape-differs-L3802"
    pyFile := "Objects/typeobject.c"
    pyFns := ["shape_differs"]
    statement := "shape_differs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:3802-3808"
    status := .proven
    prop := ``c_Objects_typeobject_c_shape_differs_L3802_spec
    thm := some ``c_Objects_typeobject_c_shape_differs_L3802_thm },
  { id := "c-wp-Objects-typeobject-c-solid-base-L3811"
    pyFile := "Objects/typeobject.c"
    pyFns := ["solid_base"]
    statement := "solid_base satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typeobject.c:3811-3827"
    status := .proven
    prop := ``c_Objects_typeobject_c_solid_base_L3811_spec
    thm := some ``c_Objects_typeobject_c_solid_base_L3811_thm },
  { id := "c-wp-Objects-typeobject-c-raise-dict-descr-error-L4029"
    pyFile := "Objects/typeobject.c"
    pyFns := ["raise_dict_descr_error"]
    statement := "raise_dict_descr_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:4029-4034"
    status := .proven
    prop := ``c_Objects_typeobject_c_raise_dict_descr_error_L4029_spec
    thm := some ``c_Objects_typeobject_c_raise_dict_descr_error_L4029_thm },
  { id := "c-wp-Objects-typeobject-c-type-init-L4175"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_init"]
    statement := "type_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:4175-4194"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_init_L4175_spec
    thm := some ``c_Objects_typeobject_c_type_init_L4175_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetFlags-L4198"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetFlags"]
    statement := "PyType_GetFlags satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:4198-4201"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetFlags_L4198_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetFlags_L4198_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-SUPPORTS-WEAKREFS-L4205"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_SUPPORTS_WEAKREFS"]
    statement := "PyType_SUPPORTS_WEAKREFS satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:4205-4208"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_spec
    thm := some ``c_Objects_typeobject_c_PyType_SUPPORTS_WEAKREFS_L4205_thm },
  { id := "c-wp-Objects-typeobject-c-type-vectorcall-L5173"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_vectorcall"]
    statement := "type_vectorcall satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:5173-5187"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_vectorcall_L5173_spec
    thm := some ``c_Objects_typeobject_c_type_vectorcall_L5173_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-FromSlots-L5850"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_FromSlots"]
    statement := "PyType_FromSlots satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5850-5853"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_FromSlots_L5850_spec
    thm := some ``c_Objects_typeobject_c_PyType_FromSlots_L5850_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-FromMetaclass-L5856"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_FromMetaclass"]
    statement := "PyType_FromMetaclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5856-5861"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_FromMetaclass_L5856_spec
    thm := some ``c_Objects_typeobject_c_PyType_FromMetaclass_L5856_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-FromModuleAndSpec-L5864"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_FromModuleAndSpec"]
    statement := "PyType_FromModuleAndSpec satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5864-5867"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_spec
    thm := some ``c_Objects_typeobject_c_PyType_FromModuleAndSpec_L5864_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-FromSpecWithBases-L5870"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_FromSpecWithBases"]
    statement := "PyType_FromSpecWithBases satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5870-5873"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_spec
    thm := some ``c_Objects_typeobject_c_PyType_FromSpecWithBases_L5870_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-FromSpec-L5876"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_FromSpec"]
    statement := "PyType_FromSpec satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5876-5879"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_FromSpec_L5876_spec
    thm := some ``c_Objects_typeobject_c_PyType_FromSpec_L5876_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetName-L5882"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetName"]
    statement := "PyType_GetName satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5882-5885"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetName_L5882_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetName_L5882_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetQualName-L5888"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetQualName"]
    statement := "PyType_GetQualName satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5888-5891"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetQualName_L5888_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetQualName_L5888_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetModuleName-L5894"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModuleName"]
    statement := "PyType_GetModuleName satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5894-5897"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModuleName_L5894_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModuleName_L5894_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetSlot-L5900"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetSlot"]
    statement := "PyType_GetSlot satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:5900-5904"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetSlot_L5900_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetSlot_L5900_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-GetModule-DuringGC-L5907"
    pyFile := "Objects/typeobject.c"
    pyFns := ["PyType_GetModule_DuringGC"]
    statement := "PyType_GetModule_DuringGC satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:5907-5915"
    status := .proven
    prop := ``c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_spec
    thm := some ``c_Objects_typeobject_c_PyType_GetModule_DuringGC_L5907_thm }
]

end PyLean.CWP.CWave16a
