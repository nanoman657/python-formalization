import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/exceptions.c:1136-1148` (`BaseExceptionGroup_derive_impl`). -/
def c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_fn : CFunc :=
  { name := "BaseExceptionGroup_derive_impl"
    pyFile := "Objects/exceptions.c"
    lineStart := 1136
    lineEnd := 1148
    params := ["self", "excs"]
    body := (.seq (.callAssign "init_args" "_PyTuple_FromPair" [(.field (.var "self") "msg"), (.var "excs")]) (.seq (.ifElse (.unop .not (.var "init_args")) (.ret (.int 0)) .nop) (.seq (.callAssign "eg" "PyObject_CallObject" [(.var "PyExc_BaseExceptionGroup"), (.var "init_args")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "init_args")])) (.ret (.var "eg")))))) }

def c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_excs : CVal),
    (((evalUnOp .not (defaultCEnv "_PyTuple_FromPair" [(h.fields o_self "msg"), a_excs] h).1)).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_fn [(.ptr o_self), a_excs] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyTuple_FromPair" [(h.fields o_self "msg"), a_excs] h).1)).truthy = false → (callCFuncRet c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_fn [(.ptr o_self), a_excs] h = (defaultCEnv "PyObject_CallObject" [.null, (defaultCEnv "_PyTuple_FromPair" [(h.fields o_self "msg"), a_excs] h).1] (defaultCEnv "_PyTuple_FromPair" [(h.fields o_self "msg"), a_excs] h).2).1))

theorem c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_thm : c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_spec := by unfold c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_spec c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_fn; c_wp

/-- Mirror of `Objects/exceptions.c:3931-3937` (`PyUnicodeDecodeError_Create`). -/
def c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_fn : CFunc :=
  { name := "PyUnicodeDecodeError_Create"
    pyFile := "Objects/exceptions.c"
    lineStart := 3931
    lineEnd := 3937
    params := ["encoding", "object", "length", "start", "end", "reason"]
    body := (.ret (.call "PyObject_CallFunction" [(.var "PyExc_UnicodeDecodeError"), (.str "sy#nns"), (.var "encoding"), (.var "object"), (.var "length"), (.var "start"), (.var "end")])) }

def c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_spec : Prop :=
  ∀ (h : CHeap) (a_encoding : CVal) (a_object : CVal) (a_length : CVal) (a_start : CVal) (a_end : CVal) (a_reason : CVal),
    callCFuncRet c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_fn [a_encoding, a_object, a_length, a_start, a_end, a_reason] h = (defaultCEnv "PyObject_CallFunction" [.null, (.str "sy#nns"), a_encoding, a_object, a_length, a_start, a_end] h).1

theorem c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_thm : c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_spec := by unfold c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_spec c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_fn; c_wp

/-- Mirror of `Objects/exceptions.c:4037-4043` (`_PyUnicodeTranslateError_Create`). -/
def c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_fn : CFunc :=
  { name := "_PyUnicodeTranslateError_Create"
    pyFile := "Objects/exceptions.c"
    lineStart := 4037
    lineEnd := 4043
    params := ["object", "start", "end", "reason"]
    body := (.ret (.call "PyObject_CallFunction" [(.var "PyExc_UnicodeTranslateError"), (.str "Onns"), (.var "object"), (.var "start"), (.var "end"), (.var "reason")])) }

def c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_spec : Prop :=
  ∀ (h : CHeap) (a_object : CVal) (a_start : CVal) (a_end : CVal) (a_reason : CVal),
    callCFuncRet c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_fn [a_object, a_start, a_end, a_reason] h = (defaultCEnv "PyObject_CallFunction" [.null, (.str "Onns"), a_object, a_start, a_end, a_reason] h).1

theorem c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_thm : c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_spec := by unfold c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_spec c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_fn; c_wp

/-- Mirror of `Objects/exceptions.c:4646-4658` (`_PyException_AddNote`). -/
def c_Objects_exceptions_c__PyException_AddNote_L4646_fn : CFunc :=
  { name := "_PyException_AddNote"
    pyFile := "Objects/exceptions.c"
    lineStart := 4646
    lineEnd := 4658
    params := ["exc", "note"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "exc")]), (.binop .shl (.int 1) (.int 30))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "exc must be an exception, not '%s'"), (.field (.call "_Py_TYPE_impl" [(.var "exc")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "r" "BaseException_add_note" [(.var "exc"), (.var "note")]) (.seq (.assignLocal "res" (.ite (.binop .eq (.var "r") (.int 0)) (.unop .neg (.int 1)) (.int 0))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "r")])) (.ret (.var "res")))))) }

def c_Objects_exceptions_c__PyException_AddNote_L4646_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_note : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_exc] h).1, (evalBinOp .shl (.int 1) (.int 30))] (defaultCEnv "_Py_TYPE_impl" [a_exc] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_exceptions_c__PyException_AddNote_L4646_fn [a_exc, a_note] h).exc.isSome = true ∧ callCFuncRet c_Objects_exceptions_c__PyException_AddNote_L4646_fn [a_exc, a_note] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_exc] h).1, (evalBinOp .shl (.int 1) (.int 30))] (defaultCEnv "_Py_TYPE_impl" [a_exc] h).2).1)).truthy = false → (callCFuncRet c_Objects_exceptions_c__PyException_AddNote_L4646_fn [a_exc, a_note] h = (if ((evalBinOp .eq (defaultCEnv "BaseException_add_note" [a_exc, a_note] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_exc] h).1, (evalBinOp .shl (.int 1) (.int 30))] (defaultCEnv "_Py_TYPE_impl" [a_exc] h).2).2).1 (.int 0))).truthy then (evalUnOp .neg (.int 1)) else (.int 0))))

theorem c_Objects_exceptions_c__PyException_AddNote_L4646_thm : c_Objects_exceptions_c__PyException_AddNote_L4646_spec := by unfold c_Objects_exceptions_c__PyException_AddNote_L4646_spec c_Objects_exceptions_c__PyException_AddNote_L4646_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-exceptions-c-BaseExceptionGroup-derive-impl-L1136"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseExceptionGroup_derive_impl"]
    statement := "BaseExceptionGroup_derive_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:1136-1148"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_spec
    thm := some ``c_Objects_exceptions_c_BaseExceptionGroup_derive_impl_L1136_thm },
  { id := "c-wp-Objects-exceptions-c-PyUnicodeDecodeError-Create-L3931"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyUnicodeDecodeError_Create"]
    statement := "PyUnicodeDecodeError_Create satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:3931-3937"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_spec
    thm := some ``c_Objects_exceptions_c_PyUnicodeDecodeError_Create_L3931_thm },
  { id := "c-wp-Objects-exceptions-c-PyUnicodeTranslateError-Create-L4037"
    pyFile := "Objects/exceptions.c"
    pyFns := ["_PyUnicodeTranslateError_Create"]
    statement := "_PyUnicodeTranslateError_Create satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/exceptions.c:4037-4043"
    status := .proven
    prop := ``c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_spec
    thm := some ``c_Objects_exceptions_c__PyUnicodeTranslateError_Create_L4037_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-AddNote-L4646"
    pyFile := "Objects/exceptions.c"
    pyFns := ["_PyException_AddNote"]
    statement := "_PyException_AddNote satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:4646-4658"
    status := .proven
    prop := ``c_Objects_exceptions_c__PyException_AddNote_L4646_spec
    thm := some ``c_Objects_exceptions_c__PyException_AddNote_L4646_thm }
]

end PyLean.CWP.CWave5g
