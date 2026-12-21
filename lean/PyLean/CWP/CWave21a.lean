import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave21a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_io/textio.c:3158-3162` (`_io_TextIOWrapper_fileno_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_fn : CFunc :=
  { name := "_io_TextIOWrapper_fileno_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3158
    lineEnd := 3162
    params := ["self"]
    body := (.ret (.call "buffer_callmethod_noargs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_fileno") "_ascii") "ob_base"))])) }

def c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_fn [a_self] h = (defaultCEnv "buffer_callmethod_noargs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_fileno") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_thm : c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_spec c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3170-3174` (`_io_TextIOWrapper_seekable_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_fn : CFunc :=
  { name := "_io_TextIOWrapper_seekable_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3170
    lineEnd := 3174
    params := ["self"]
    body := (.ret (.call "buffer_callmethod_noargs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_seekable") "_ascii") "ob_base"))])) }

def c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_fn [a_self] h = (defaultCEnv "buffer_callmethod_noargs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_seekable") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_thm : c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_spec c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3182-3186` (`_io_TextIOWrapper_readable_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_fn : CFunc :=
  { name := "_io_TextIOWrapper_readable_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3182
    lineEnd := 3186
    params := ["self"]
    body := (.ret (.call "buffer_callmethod_noargs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_readable") "_ascii") "ob_base"))])) }

def c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_fn [a_self] h = (defaultCEnv "buffer_callmethod_noargs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readable") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_thm : c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_spec c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3194-3198` (`_io_TextIOWrapper_writable_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_fn : CFunc :=
  { name := "_io_TextIOWrapper_writable_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3194
    lineEnd := 3198
    params := ["self"]
    body := (.ret (.call "buffer_callmethod_noargs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_writable") "_ascii") "ob_base"))])) }

def c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_fn [a_self] h = (defaultCEnv "buffer_callmethod_noargs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_writable") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_thm : c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_spec c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3206-3210` (`_io_TextIOWrapper_isatty_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_fn : CFunc :=
  { name := "_io_TextIOWrapper_isatty_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3206
    lineEnd := 3210
    params := ["self"]
    body := (.ret (.call "buffer_callmethod_noargs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_isatty") "_ascii") "ob_base"))])) }

def c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_fn [a_self] h = (defaultCEnv "buffer_callmethod_noargs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_isatty") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_thm : c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_spec c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3338-3342` (`_io_TextIOWrapper_name_get_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_fn : CFunc :=
  { name := "_io_TextIOWrapper_name_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3338
    lineEnd := 3342
    params := ["self"]
    body := (.ret (.call "buffer_getattr" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_name") "_ascii") "ob_base"))])) }

def c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_fn [a_self] h = (defaultCEnv "buffer_getattr" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_name") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_thm : c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_spec c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3351-3365` (`_io_TextIOWrapper_closed_get_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_fn : CFunc :=
  { name := "_io_TextIOWrapper_closed_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3351
    lineEnd := 3365
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.ret (.call "__cwp_Py_True" [])) .nop) (.ret (.call "buffer_getattr" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_closed") "_ascii") "ob_base"))]))) }

def c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_fn [(CVal.ptr o_self)] h = (CVal.bool true))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_fn [(CVal.ptr o_self)] h = (defaultCEnv "buffer_getattr" [(CVal.ptr o_self), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_closed") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_thm : c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_spec c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3374-3385` (`_io_TextIOWrapper_newlines_get_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn : CFunc :=
  { name := "_io_TextIOWrapper_newlines_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3374
    lineEnd := 3385
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "detached") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "underlying buffer has been detached")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "self") "decoder") (.int 0)) (.binop .eq (.call "PyObject_GetOptionalAttr" [(.field (.var "self") "decoder"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_newlines") "_ascii") "ob_base")), (.unop .addr (.var "res"))]) (.int 0))) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.var "res"))))) }

def c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_self "decoder") (CVal.int 0)) (evalBinOp .eq (defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_self "decoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_newlines") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" []))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_self "decoder") (CVal.int 0)) (evalBinOp .eq (defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_self "decoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_newlines") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn [(CVal.ptr o_self)] h = CVal.null))

theorem c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_thm : c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_spec c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:49-53` (`_unsupported`). -/
def c_Modules__io_textio_c__unsupported_L49_fn : CFunc :=
  { name := "_unsupported"
    pyFile := "Modules/_io/textio.c"
    lineStart := 49
    lineEnd := 53
    params := ["state", "message"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "unsupported_operation"), (.var "message")])) (.ret (.int 0))) }

def c_Modules__io_textio_c__unsupported_L49_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_message : CVal),
    (callCFuncHeap c_Modules__io_textio_c__unsupported_L49_fn [(CVal.ptr o_state), a_message] h).exc.isSome = true ∧
    callCFuncRet c_Modules__io_textio_c__unsupported_L49_fn [(CVal.ptr o_state), a_message] h = (CVal.int 0)

theorem c_Modules__io_textio_c__unsupported_L49_thm : c_Modules__io_textio_c__unsupported_L49_spec := by unfold c_Modules__io_textio_c__unsupported_L49_spec c_Modules__io_textio_c__unsupported_L49_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:301-313` (`check_decoded`). -/
def c_Modules__io_textio_c_check_decoded_L301_fn : CFunc :=
  { name := "check_decoded"
    pyFile := "Modules/_io/textio.c"
    lineStart := 301
    lineEnd := 313
    params := ["decoded"]
    body := (.seq (.ifElse (.binop .eq (.var "decoded") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "decoded")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "decoder should return a string result, not '%.200s'"), (.field (.call "__cwp_Py_TYPE" [(.var "decoded")]) "tp_name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "decoded")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0)))) }

def c_Modules__io_textio_c_check_decoded_L301_spec : Prop :=
  ∀ (h : CHeap) (o_decoded : Nat),
    (((evalBinOp .eq (CVal.ptr o_decoded) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_check_decoded_L301_fn [(CVal.ptr o_decoded)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_decoded) (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_decoded "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1)).truthy = true → ((callCFuncHeap c_Modules__io_textio_c_check_decoded_L301_fn [(CVal.ptr o_decoded)] h).refcnt o_decoded = h.refcnt o_decoded - 1 ∧ (callCFuncHeap c_Modules__io_textio_c_check_decoded_L301_fn [(CVal.ptr o_decoded)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c_check_decoded_L301_fn [(CVal.ptr o_decoded)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_decoded) (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_decoded "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1)).truthy = false → (callCFuncRet c_Modules__io_textio_c_check_decoded_L301_fn [(CVal.ptr o_decoded)] h = (CVal.int 0)))

theorem c_Modules__io_textio_c_check_decoded_L301_thm : c_Modules__io_textio_c_check_decoded_L301_spec := by unfold c_Modules__io_textio_c_check_decoded_L301_spec c_Modules__io_textio_c_check_decoded_L301_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:912-923` (`validate_newline`). -/
def c_Modules__io_textio_c_validate_newline_L912_fn : CFunc :=
  { name := "validate_newline"
    pyFile := "Modules/_io/textio.c"
    lineStart := 912
    lineEnd := 923
    params := ["newline"]
    body := (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .and (.var "newline") (.binop .ne (.index (.var "newline") (.int 0)) (.int 0))) (.unop .not (.binop .and (.binop .eq (.index (.var "newline") (.int 0)) (.int 10)) (.binop .eq (.index (.var "newline") (.int 1)) (.int 0))))) (.unop .not (.binop .and (.binop .eq (.index (.var "newline") (.int 0)) (.int 13)) (.binop .eq (.index (.var "newline") (.int 1)) (.int 0))))) (.unop .not (.binop .and (.binop .and (.binop .eq (.index (.var "newline") (.int 0)) (.int 13)) (.binop .eq (.index (.var "newline") (.int 1)) (.int 10))) (.binop .eq (.index (.var "newline") (.int 2)) (.int 0))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "illegal newline value: %s"), (.var "newline")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Modules__io_textio_c_validate_newline_L912_spec : Prop :=
  ∀ (h : CHeap) (o_newline : Nat),
    (((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .and (CVal.ptr o_newline) (evalBinOp .ne (h.arr o_newline 0) (CVal.int 0))) (evalUnOp .not (evalBinOp .and (evalBinOp .eq (h.arr o_newline 0) (CVal.int 10)) (evalBinOp .eq (h.arr o_newline 1) (CVal.int 0))))) (evalUnOp .not (evalBinOp .and (evalBinOp .eq (h.arr o_newline 0) (CVal.int 13)) (evalBinOp .eq (h.arr o_newline 1) (CVal.int 0))))) (evalUnOp .not (evalBinOp .and (evalBinOp .and (evalBinOp .eq (h.arr o_newline 0) (CVal.int 13)) (evalBinOp .eq (h.arr o_newline 1) (CVal.int 10))) (evalBinOp .eq (h.arr o_newline 2) (CVal.int 0)))))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c_validate_newline_L912_fn [(CVal.ptr o_newline)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c_validate_newline_L912_fn [(CVal.ptr o_newline)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .and (CVal.ptr o_newline) (evalBinOp .ne (h.arr o_newline 0) (CVal.int 0))) (evalUnOp .not (evalBinOp .and (evalBinOp .eq (h.arr o_newline 0) (CVal.int 10)) (evalBinOp .eq (h.arr o_newline 1) (CVal.int 0))))) (evalUnOp .not (evalBinOp .and (evalBinOp .eq (h.arr o_newline 0) (CVal.int 13)) (evalBinOp .eq (h.arr o_newline 1) (CVal.int 0))))) (evalUnOp .not (evalBinOp .and (evalBinOp .and (evalBinOp .eq (h.arr o_newline 0) (CVal.int 13)) (evalBinOp .eq (h.arr o_newline 1) (CVal.int 10))) (evalBinOp .eq (h.arr o_newline 2) (CVal.int 0)))))).truthy = false → (callCFuncRet c_Modules__io_textio_c_validate_newline_L912_fn [(CVal.ptr o_newline)] h = (CVal.int 0)))

theorem c_Modules__io_textio_c_validate_newline_L912_thm : c_Modules__io_textio_c_validate_newline_L912_spec := by unfold c_Modules__io_textio_c_validate_newline_L912_spec c_Modules__io_textio_c_validate_newline_L912_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:2545-2566` (`_textiowrapper_decoder_setstate`). -/
def c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_fn : CFunc :=
  { name := "_textiowrapper_decoder_setstate"
    pyFile := "Modules/_io/textio.c"
    lineStart := 2545
    lineEnd := 2566
    params := ["self", "cookie"]
    body := (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "cookie") "start_pos") (.int 0)) (.binop .eq (.field (.var "cookie") "dec_flags") (.int 0))) (.callAssign "res" "PyObject_CallMethodNoArgs" [(.field (.var "self") "decoder"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_reset") "_ascii") "ob_base"))]) (.callAssign "res" "_PyObject_CallMethod" [(.field (.var "self") "decoder"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_setstate") "_ascii") "ob_base")), (.str "((yi))"), (.str ""), (.field (.var "cookie") "dec_flags")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0))))) }

def c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_cookie : Nat),
    (((evalBinOp .and (evalBinOp .eq (h.fields o_cookie "start_pos") (CVal.int 0)) (evalBinOp .eq (h.fields o_cookie "dec_flags") (CVal.int 0)))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "decoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_reset") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_fn [(CVal.ptr o_self), (CVal.ptr o_cookie)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_cookie "start_pos") (CVal.int 0)) (evalBinOp .eq (h.fields o_cookie "dec_flags") (CVal.int 0)))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "decoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_reset") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_fn [(CVal.ptr o_self), (CVal.ptr o_cookie)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_cookie "start_pos") (CVal.int 0)) (evalBinOp .eq (h.fields o_cookie "dec_flags") (CVal.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_CallMethod" [(h.fields o_self "decoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_setstate") "_ascii") "ob_base")), (CVal.str "((yi))"), (CVal.str ""), (h.fields o_cookie "dec_flags")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_fn [(CVal.ptr o_self), (CVal.ptr o_cookie)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_cookie "start_pos") (CVal.int 0)) (evalBinOp .eq (h.fields o_cookie "dec_flags") (CVal.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_CallMethod" [(h.fields o_self "decoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_setstate") "_ascii") "ob_base")), (CVal.str "((yi))"), (CVal.str ""), (h.fields o_cookie "dec_flags")] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_fn [(CVal.ptr o_self), (CVal.ptr o_cookie)] h = (CVal.int 0)))

theorem c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_thm : c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_spec := by unfold c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_spec c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:2569-2585` (`_textiowrapper_encoder_reset`). -/
def c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_fn : CFunc :=
  { name := "_textiowrapper_encoder_reset"
    pyFile := "Modules/_io/textio.c"
    lineStart := 2569
    lineEnd := 2585
    params := ["self", "start_of_stream"]
    body := (.seq (.ifElse (.var "start_of_stream") (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.field (.var "self") "encoder"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_reset") "_ascii") "ob_base"))]) (.assignField (.var "self") "encoding_start_of_stream" (.int 1))) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.field (.var "self") "encoder"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_setstate") "_ascii") "ob_base")), (.call "_PyLong_GetZero" [])]) (.assignField (.var "self") "encoding_start_of_stream" (.int 0)))) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0))))) }

def c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_start_of_stream : CVal),
    ((a_start_of_stream).truthy = true → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "encoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_reset") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_fn [(CVal.ptr o_self), a_start_of_stream] h = (evalUnOp .neg (CVal.int 1)))) ∧
    ((a_start_of_stream).truthy = true → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "encoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_reset") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_fn [(CVal.ptr o_self), a_start_of_stream] h = (CVal.int 0))) ∧
    ((a_start_of_stream).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodOneArg" [(h.fields o_self "encoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_setstate") "_ascii") "ob_base")), (defaultCEnv "_PyLong_GetZero" [] h).1] (defaultCEnv "_PyLong_GetZero" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_fn [(CVal.ptr o_self), a_start_of_stream] h = (evalUnOp .neg (CVal.int 1)))) ∧
    ((a_start_of_stream).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallMethodOneArg" [(h.fields o_self "encoder"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_setstate") "_ascii") "ob_base")), (defaultCEnv "_PyLong_GetZero" [] h).1] (defaultCEnv "_PyLong_GetZero" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_fn [(CVal.ptr o_self), a_start_of_stream] h = (CVal.int 0)))

theorem c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_thm : c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_spec := by unfold c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_spec c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_fn; c_wp_ext

/-- Mirror of `Modules/_io/textio.c:3070-3080` (`_io_TextIOWrapper_truncate_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn : CFunc :=
  { name := "_io_TextIOWrapper_truncate_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3070
    lineEnd := 3080
    params := ["self", "pos"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "detached") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "underlying buffer has been detached")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "buffer_callmethod_onearg" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_truncate") "_ascii") "ob_base")), (.var "pos")]))))) }

def c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_pos : CVal),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn [(CVal.ptr o_self), a_pos] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn [(CVal.ptr o_self), a_pos] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn [(CVal.ptr o_self), a_pos] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn [(CVal.ptr o_self), a_pos] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn [(CVal.ptr o_self), a_pos] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn [(CVal.ptr o_self), a_pos] h = (defaultCEnv "buffer_callmethod_onearg" [(CVal.ptr o_self), (evalUnOp .addr (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 (fieldVal (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_truncate") "_ascii") "ob_base")), a_pos] (defaultCEnv "_PyFile_Flush" [(CVal.ptr o_self)] h).2).1))

theorem c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_thm : c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_spec c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_fn; c_wp_ext

/-- Mirror of `Python/tracemalloc.c:103-115` (`get_reentrant`). -/
def c_Python_tracemalloc_c_get_reentrant_L103_fn : CFunc :=
  { name := "get_reentrant"
    pyFile := "Python/tracemalloc.c"
    lineStart := 103
    lineEnd := 115
    params := []
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyThread_tss_is_created" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key"))])])) (.seq (.callAssign "ptr" "PyThread_tss_get" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key"))]) (.ifElse (.binop .ne (.var "ptr") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "ptr") (.unop .addr (.bool true)))])) (.ret (.int 1))) (.ret (.int 0))))) }

def c_Python_tracemalloc_c_get_reentrant_L103_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .ne (defaultCEnv "PyThread_tss_get" [(evalUnOp .addr (fieldVal (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2 (fieldVal (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2 CVal.null "tracemalloc") "reentrant_key"))] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_get_reentrant_L103_fn [] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (defaultCEnv "PyThread_tss_get" [(evalUnOp .addr (fieldVal (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2 (fieldVal (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2 CVal.null "tracemalloc") "reentrant_key"))] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_tracemalloc_c_get_reentrant_L103_fn [] h = (CVal.int 0)))

theorem c_Python_tracemalloc_c_get_reentrant_L103_thm : c_Python_tracemalloc_c_get_reentrant_L103_spec := by unfold c_Python_tracemalloc_c_get_reentrant_L103_spec c_Python_tracemalloc_c_get_reentrant_L103_fn; c_wp_ext

/-- Mirror of `Python/tracemalloc.c:118-131` (`set_reentrant`). -/
def c_Python_tracemalloc_c_set_reentrant_L118_fn : CFunc :=
  { name := "set_reentrant"
    pyFile := "Python/tracemalloc.c"
    lineStart := 118
    lineEnd := 131
    params := ["reentrant"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "reentrant") (.int 0)) (.binop .eq (.var "reentrant") (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyThread_tss_is_created" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key"))])])) (.ifElse (.var "reentrant") (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "get_reentrant" []))])) (.exprStmt (.call "PyThread_tss_set" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key")), (.unop .addr (.bool true))]))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "get_reentrant" [])])) (.exprStmt (.call "PyThread_tss_set" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key")), (.int 0)])))))) }

def c_Python_tracemalloc_c_set_reentrant_L118_spec : Prop :=
  ∀ (h : CHeap) (a_reentrant : CVal),
    ((a_reentrant).truthy = true → ((callCFuncHeap c_Python_tracemalloc_c_set_reentrant_L118_fn [a_reentrant] h).fields = ((defaultCEnv "PyThread_tss_set" [(evalUnOp .addr (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 CVal.null "tracemalloc") "reentrant_key")), (evalUnOp .addr (CVal.bool true))] (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2).2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_set_reentrant_L118_fn [a_reentrant] h).exc = ((defaultCEnv "PyThread_tss_set" [(evalUnOp .addr (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 CVal.null "tracemalloc") "reentrant_key")), (evalUnOp .addr (CVal.bool true))] (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2).2).exc)) ∧
    ((a_reentrant).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c_set_reentrant_L118_fn [a_reentrant] h).fields = ((defaultCEnv "PyThread_tss_set" [(evalUnOp .addr (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 CVal.null "tracemalloc") "reentrant_key")), (CVal.int 0)] (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2).2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c_set_reentrant_L118_fn [a_reentrant] h).exc = ((defaultCEnv "PyThread_tss_set" [(evalUnOp .addr (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 (fieldVal (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2 CVal.null "tracemalloc") "reentrant_key")), (CVal.int 0)] (defaultCEnv "get_reentrant" [] (defaultCEnv "PyThread_tss_is_created" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "reentrant_key"))] h).2).2).2).exc))

theorem c_Python_tracemalloc_c_set_reentrant_L118_thm : c_Python_tracemalloc_c_set_reentrant_L118_spec := by unfold c_Python_tracemalloc_c_set_reentrant_L118_spec c_Python_tracemalloc_c_set_reentrant_L118_fn; c_wp_ext

/-- Mirror of `Python/tracemalloc.c:1187-1207` (`tracemalloc_get_traces_fill`). -/
def c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_fn : CFunc :=
  { name := "tracemalloc_get_traces_fill"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1187
    lineEnd := 1207
    params := ["traces", "key", "value", "user_data"]
    body := (.seq (.assignLocal "get_traces" (.var "user_data")) (.seq (.assignLocal "trace" (.var "value")) (.seq (.callAssign "tuple" "trace_to_pyobject" [(.field (.var "get_traces") "domain"), (.var "trace"), (.field (.var "get_traces") "tracebacks"), (.field (.var "get_traces") "filenames")]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.ret (.int 1)) .nop) (.seq (.callAssign "res" "PyList_Append" [(.field (.var "get_traces") "list"), (.var "tuple")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 1)) .nop) (.ret (.int 0))))))))) }

def c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_spec : Prop :=
  ∀ (h : CHeap) (a_traces : CVal) (a_key : CVal) (a_value : CVal) (o_user_data : Nat),
    (((evalBinOp .eq (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_fn [a_traces, a_key, a_value, (CVal.ptr o_user_data)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Append" [((defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).2.fields o_user_data "list"), (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).1] (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_fn [a_traces, a_key, a_value, (CVal.ptr o_user_data)] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Append" [((defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).2.fields o_user_data "list"), (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).1] (defaultCEnv "trace_to_pyobject" [(h.fields o_user_data "domain"), a_value, (h.fields o_user_data "tracebacks"), (h.fields o_user_data "filenames")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_fn [a_traces, a_key, a_value, (CVal.ptr o_user_data)] h = (CVal.int 0)))

theorem c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_thm : c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_spec := by unfold c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_spec c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_fn; c_wp_ext

/-- Mirror of `Python/tracemalloc.c:1460-1466` (`_PyTraceMalloc_IsTracing`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_fn : CFunc :=
  { name := "_PyTraceMalloc_IsTracing"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1460
    lineEnd := 1466
    params := []
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.assignLocal "tracing" (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.var "tracing"))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_fn [] h = (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 CVal.null "tracemalloc") "config") "tracing")

theorem c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_thm : c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_spec c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_fn; c_wp_ext

/-- Mirror of `Python/tracemalloc.c:1469-1476` (`_PyTraceMalloc_ClearTraces`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_fn : CFunc :=
  { name := "_PyTraceMalloc_ClearTraces"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1469
    lineEnd := 1476
    params := []
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing") (.exprStmt (.call "tracemalloc_clear_traces_unlocked" [])) .nop) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])))) }

def c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_spec : Prop :=
  ∀ (h : CHeap),
    (((fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 CVal.null "tracemalloc") "config") "tracing")).truthy = true → ((callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_fn [] h).fields = ((defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (defaultCEnv "tracemalloc_clear_traces_unlocked" [] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2 (fieldVal (defaultCEnv "tracemalloc_clear_traces_unlocked" [] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2 CVal.null "tracemalloc") "tables_lock"))] (defaultCEnv "tracemalloc_clear_traces_unlocked" [] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2).2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_fn [] h).exc = ((defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (defaultCEnv "tracemalloc_clear_traces_unlocked" [] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2 (fieldVal (defaultCEnv "tracemalloc_clear_traces_unlocked" [] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2 CVal.null "tracemalloc") "tables_lock"))] (defaultCEnv "tracemalloc_clear_traces_unlocked" [] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2).2).exc)) ∧
    (((fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 CVal.null "tracemalloc") "config") "tracing")).truthy = false → ((callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_fn [] h).fields = ((defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 CVal.null "tracemalloc") "tables_lock"))] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_fn [] h).exc = ((defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 (fieldVal (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2 CVal.null "tracemalloc") "tables_lock"))] (defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h).2).2).exc))

theorem c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_thm : c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_spec c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_fn; c_wp_ext

/-- Mirror of `Modules/_asynciomodule.c:3685-3698` (`_asyncio_get_running_loop_impl`). -/
def c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_fn : CFunc :=
  { name := "_asyncio_get_running_loop_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3685
    lineEnd := 3698
    params := ["module"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.callAssign "loop" "__cwp_Py_XNewRef" [(.field (.var "ts") "asyncio_running_loop")]) (.seq (.ifElse (.binop .eq (.var "loop") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no running event loop")])) (.ret (.int 0))) .nop) (.ret (.var "loop"))))) }

def c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "asyncio_running_loop")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_fn [a_module] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_fn [a_module] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "asyncio_running_loop")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_fn [a_module] h = (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "asyncio_running_loop")] (defaultCEnv "_PyThreadState_GET" [] h).2).1))

theorem c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_thm : c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_spec := by unfold c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_spec c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_fn; c_wp_ext

/-- Mirror of `Modules/_asynciomodule.c:721-739` (`create_cancelled_error`). -/
def c_Modules__asynciomodule_c_create_cancelled_error_L721_fn : CFunc :=
  { name := "create_cancelled_error"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 721
    lineEnd := 739
    params := ["state", "fut"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "fut") "fut_cancelled_exc") (.int 0)) (.seq (.assignLocal "exc" (.field (.var "fut") "fut_cancelled_exc")) (.seq (.assignField (.var "fut") "fut_cancelled_exc" (.int 0)) (.ret (.var "exc")))) .nop) (.seq (.assignLocal "msg" (.field (.var "fut") "fut_cancel_msg")) (.seq (.ifElse (.binop .or (.binop .eq (.var "msg") (.int 0)) (.binop .eq (.var "msg") (.unop .addr (.opaque "Py_None" [])))) (.callAssign "exc" "PyObject_CallNoArgs" [(.field (.var "state") "asyncio_CancelledError")]) (.callAssign "exc" "PyObject_CallOneArg" [(.field (.var "state") "asyncio_CancelledError"), (.var "msg")])) (.ret (.var "exc"))))) }

def c_Modules__asynciomodule_c_create_cancelled_error_L721_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_fut : Nat),
    (((evalBinOp .ne (h.fields o_fut "fut_cancelled_exc") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_create_cancelled_error_L721_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h).fields o_fut "fut_cancelled_exc" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "fut_cancelled_exc" → (callCFuncHeap c_Modules__asynciomodule_c_create_cancelled_error_L721_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h).fields o_fut f' = h.fields o_fut f') ∧ callCFuncRet c_Modules__asynciomodule_c_create_cancelled_error_L721_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h = (h.fields o_fut "fut_cancelled_exc"))) ∧
    (((evalBinOp .ne (h.fields o_fut "fut_cancelled_exc") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_fut "fut_cancel_msg") (CVal.int 0)) (evalBinOp .eq (h.fields o_fut "fut_cancel_msg") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_create_cancelled_error_L721_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h = (defaultCEnv "PyObject_CallNoArgs" [(h.fields o_state "asyncio_CancelledError")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_fut "fut_cancelled_exc") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_fut "fut_cancel_msg") (CVal.int 0)) (evalBinOp .eq (h.fields o_fut "fut_cancel_msg") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_create_cancelled_error_L721_fn [(CVal.ptr o_state), (CVal.ptr o_fut)] h = (defaultCEnv "PyObject_CallOneArg" [(h.fields o_state "asyncio_CancelledError"), (h.fields o_fut "fut_cancel_msg")] h).1))

theorem c_Modules__asynciomodule_c_create_cancelled_error_L721_thm : c_Modules__asynciomodule_c_create_cancelled_error_L721_spec := by unfold c_Modules__asynciomodule_c_create_cancelled_error_L721_spec c_Modules__asynciomodule_c_create_cancelled_error_L721_fn; c_wp_ext

/-- Mirror of `Modules/_asynciomodule.c:2191-2200` (`register_task`). -/
def c_Modules__asynciomodule_c_register_task_L2191_fn : CFunc :=
  { name := "register_task"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2191
    lineEnd := 2200
    params := ["ts", "task"]
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "task") "task_node") "next") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "task") "task_node") "prev") (.int 0))])) (.ret .void)) .nop) (.seq (.assignLocal "head" (.unop .addr (.field (.var "ts") "asyncio_tasks_head"))) (.exprStmt (.call "llist_insert_tail" [(.var "head"), (.unop .addr (.field (.var "task") "task_node"))])))) }

def c_Modules__asynciomodule_c_register_task_L2191_spec : Prop :=
  ∀ (h : CHeap) (o_ts : Nat) (o_task : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_task "task_node") "next") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_register_task_L2191_fn [(CVal.ptr o_ts), (CVal.ptr o_task)] h = CVal.void)) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_task "task_node") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__asynciomodule_c_register_task_L2191_fn [(CVal.ptr o_ts), (CVal.ptr o_task)] h).fields = ((defaultCEnv "llist_insert_tail" [(evalUnOp .addr (h.fields o_ts "asyncio_tasks_head")), (evalUnOp .addr (h.fields o_task "task_node"))] h).2).fields ∧ (callCFuncHeap c_Modules__asynciomodule_c_register_task_L2191_fn [(CVal.ptr o_ts), (CVal.ptr o_task)] h).exc = ((defaultCEnv "llist_insert_tail" [(evalUnOp .addr (h.fields o_ts "asyncio_tasks_head")), (evalUnOp .addr (h.fields o_task "task_node"))] h).2).exc))

theorem c_Modules__asynciomodule_c_register_task_L2191_thm : c_Modules__asynciomodule_c_register_task_L2191_spec := by unfold c_Modules__asynciomodule_c_register_task_L2191_spec c_Modules__asynciomodule_c_register_task_L2191_fn; c_wp_ext

/-- Mirror of `Modules/_asynciomodule.c:2203-2211` (`unregister_task_safe`). -/
def c_Modules__asynciomodule_c_unregister_task_safe_L2203_fn : CFunc :=
  { name := "unregister_task_safe"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2203
    lineEnd := 2211
    params := ["task"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "task") "task_node") "next") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "task") "task_node") "prev") (.int 0))])) (.ret .void)) .nop) (.exprStmt (.call "llist_remove" [(.unop .addr (.field (.var "task") "task_node"))]))) }

def c_Modules__asynciomodule_c_unregister_task_safe_L2203_spec : Prop :=
  ∀ (h : CHeap) (o_task : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_task "task_node") "next") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_unregister_task_safe_L2203_fn [(CVal.ptr o_task)] h = CVal.void)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_task "task_node") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__asynciomodule_c_unregister_task_safe_L2203_fn [(CVal.ptr o_task)] h).fields = ((defaultCEnv "llist_remove" [(evalUnOp .addr (h.fields o_task "task_node"))] h).2).fields ∧ (callCFuncHeap c_Modules__asynciomodule_c_unregister_task_safe_L2203_fn [(CVal.ptr o_task)] h).exc = ((defaultCEnv "llist_remove" [(evalUnOp .addr (h.fields o_task "task_node"))] h).2).exc))

theorem c_Modules__asynciomodule_c_unregister_task_safe_L2203_thm : c_Modules__asynciomodule_c_unregister_task_safe_L2203_spec := by unfold c_Modules__asynciomodule_c_unregister_task_safe_L2203_spec c_Modules__asynciomodule_c_unregister_task_safe_L2203_fn; c_wp_ext

/-- Mirror of `Modules/_asynciomodule.c:2819-2834` (`_asyncio_Task_get_name_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_fn : CFunc :=
  { name := "_asyncio_Task_get_name_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2819
    lineEnd := 2834
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "task_name") (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "task_name"), (.unop .addr (.var "PyLong_Type"))]) (.seq (.callAssign "name" "PyUnicode_FromFormat" [(.str "Task-%S"), (.field (.var "self") "task_name")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "self") "task_name")), (.var "name")])))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "task_name")]))) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_name")).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Task-%S"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2.fields o_self "task_name")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((h.fields o_self "task_name")).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Task-%S"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2.fields o_self "task_name")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Task-%S"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2.fields o_self "task_name")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2).2.fields o_self "task_name")] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Task-%S"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2.fields o_self "task_name")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((h.fields o_self "task_name")).truthy = true → ((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_fn [(CVal.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2.fields o_self "task_name")] (defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "task_name"), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((h.fields o_self "task_name")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_thm : c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_spec c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_fn; c_wp_ext

/-- Mirror of `Modules/_asynciomodule.c:3620-3630` (`_asyncio__get_running_loop_impl`). -/
def c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_fn : CFunc :=
  { name := "_asyncio__get_running_loop_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3620
    lineEnd := 3630
    params := ["module"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.callAssign "loop" "__cwp_Py_XNewRef" [(.field (.var "ts") "asyncio_running_loop")]) (.seq (.ifElse (.binop .eq (.var "loop") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.var "loop"))))) }

def c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "asyncio_running_loop")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_fn [a_module] h = (CVal.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "asyncio_running_loop")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_fn [a_module] h = (defaultCEnv "__cwp_Py_XNewRef" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "asyncio_running_loop")] (defaultCEnv "_PyThreadState_GET" [] h).2).1))

theorem c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_thm : c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_spec := by unfold c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_spec c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:114-118` (`bufferediobase_unsupported`). -/
def c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_fn : CFunc :=
  { name := "bufferediobase_unsupported"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 114
    lineEnd := 118
    params := ["state", "message"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "unsupported_operation"), (.var "message")])) (.ret (.int 0))) }

def c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_message : CVal),
    (callCFuncHeap c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_fn [(CVal.ptr o_state), a_message] h).exc.isSome = true ∧
    callCFuncRet c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_fn [(CVal.ptr o_state), a_message] h = (CVal.int 0)

theorem c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_thm : c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_spec := by unfold c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_spec c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:486-498` (`_io__Buffered__dealloc_warn_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn : CFunc :=
  { name := "_io__Buffered__dealloc_warn_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 486
    lineEnd := 498
    params := ["self", "source"]
    body := (.seq (.ifElse (.binop .and (.field (.var "self") "ok") (.field (.var "self") "raw")) (.seq (.callAssign "r" "PyObject_CallMethodOneArg" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py__dealloc_warn") "_ascii") "ob_base")), (.var "source")]) (.ifElse (.var "r") (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.exprStmt (.call "PyErr_Clear" [])))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_source : CVal),
    (((evalBinOp .and (h.fields o_self "ok") (h.fields o_self "raw"))).truthy = true → ((defaultCEnv "PyObject_CallMethodOneArg" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__dealloc_warn") "_ascii") "ob_base")), a_source] h).1).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn [(CVal.ptr o_self), a_source] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (h.fields o_self "ok") (h.fields o_self "raw"))).truthy = true → ((defaultCEnv "PyObject_CallMethodOneArg" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__dealloc_warn") "_ascii") "ob_base")), a_source] h).1).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn [(CVal.ptr o_self), a_source] h).exc = none ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn [(CVal.ptr o_self), a_source] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (h.fields o_self "ok") (h.fields o_self "raw"))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn [(CVal.ptr o_self), a_source] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_thm : c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_spec c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:513-518` (`_io__Buffered_simple_flush_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn : CFunc :=
  { name := "_io__Buffered_simple_flush_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 513
    lineEnd := 518
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_thm : c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_spec c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:541-546` (`_io__Buffered_closed_get_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn : CFunc :=
  { name := "_io__Buffered_closed_get_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 541
    lineEnd := 546
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_GetAttr" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_closed") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_GetAttr" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_closed") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_thm : c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_spec c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:640-645` (`_io__Buffered_seekable_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn : CFunc :=
  { name := "_io__Buffered_seekable_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 640
    lineEnd := 645
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_seekable") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_seekable") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_thm : c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_spec c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:653-658` (`_io__Buffered_readable_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn : CFunc :=
  { name := "_io__Buffered_readable_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 653
    lineEnd := 658
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_readable") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readable") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_thm : c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_spec c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:666-671` (`_io__Buffered_writable_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn : CFunc :=
  { name := "_io__Buffered_writable_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 666
    lineEnd := 671
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_writable") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_writable") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_thm : c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_spec c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:681-686` (`_io__Buffered_name_get_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn : CFunc :=
  { name := "_io__Buffered_name_get_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 681
    lineEnd := 686
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_GetAttr" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_name") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_GetAttr" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_name") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_thm : c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_spec c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:695-700` (`_io__Buffered_mode_get_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn : CFunc :=
  { name := "_io__Buffered_mode_get_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 695
    lineEnd := 700
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_GetAttr" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_mode") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_GetAttr" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_mode") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_thm : c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_spec c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:710-715` (`_io__Buffered_fileno_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn : CFunc :=
  { name := "_io__Buffered_fileno_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 710
    lineEnd := 715
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_fileno") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_fileno") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_thm : c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_spec c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-fileno-impl-L3158"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_fileno_impl"]
    statement := "_io_TextIOWrapper_fileno_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3158-3162"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_fileno_impl_L3158_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-seekable-impl-L3170"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_seekable_impl"]
    statement := "_io_TextIOWrapper_seekable_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3170-3174"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_seekable_impl_L3170_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-readable-impl-L3182"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_readable_impl"]
    statement := "_io_TextIOWrapper_readable_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3182-3186"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_readable_impl_L3182_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-writable-impl-L3194"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_writable_impl"]
    statement := "_io_TextIOWrapper_writable_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3194-3198"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_writable_impl_L3194_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-isatty-impl-L3206"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_isatty_impl"]
    statement := "_io_TextIOWrapper_isatty_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3206-3210"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_isatty_impl_L3206_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-name-get-impl-L3338"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_name_get_impl"]
    statement := "_io_TextIOWrapper_name_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3338-3342"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_name_get_impl_L3338_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-closed-get-impl-L3351"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_closed_get_impl"]
    statement := "_io_TextIOWrapper_closed_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:3351-3365"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_closed_get_impl_L3351_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-newlines-get-impl-L3374"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_newlines_get_impl"]
    statement := "_io_TextIOWrapper_newlines_get_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/textio.c:3374-3385"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_newlines_get_impl_L3374_thm },
  { id := "c-wp-Modules-io-textio-c-unsupported-L49"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_unsupported"]
    statement := "_unsupported satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/textio.c:49-53"
    status := .proven
    prop := ``c_Modules__io_textio_c__unsupported_L49_spec
    thm := some ``c_Modules__io_textio_c__unsupported_L49_thm },
  { id := "c-wp-Modules-io-textio-c-check-decoded-L301"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["check_decoded"]
    statement := "check_decoded satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:301-313"
    status := .proven
    prop := ``c_Modules__io_textio_c_check_decoded_L301_spec
    thm := some ``c_Modules__io_textio_c_check_decoded_L301_thm },
  { id := "c-wp-Modules-io-textio-c-validate-newline-L912"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["validate_newline"]
    statement := "validate_newline satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:912-923"
    status := .proven
    prop := ``c_Modules__io_textio_c_validate_newline_L912_spec
    thm := some ``c_Modules__io_textio_c_validate_newline_L912_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-decoder-setstate-L2545"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_textiowrapper_decoder_setstate"]
    statement := "_textiowrapper_decoder_setstate satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/textio.c:2545-2566"
    status := .proven
    prop := ``c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_spec
    thm := some ``c_Modules__io_textio_c__textiowrapper_decoder_setstate_L2545_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-encoder-reset-L2569"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_textiowrapper_encoder_reset"]
    statement := "_textiowrapper_encoder_reset satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/textio.c:2569-2585"
    status := .proven
    prop := ``c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_spec
    thm := some ``c_Modules__io_textio_c__textiowrapper_encoder_reset_L2569_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-truncate-impl-L3070"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_truncate_impl"]
    statement := "_io_TextIOWrapper_truncate_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/textio.c:3070-3080"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_truncate_impl_L3070_thm },
  { id := "c-wp-Python-tracemalloc-c-get-reentrant-L103"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["get_reentrant"]
    statement := "get_reentrant satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:103-115"
    status := .proven
    prop := ``c_Python_tracemalloc_c_get_reentrant_L103_spec
    thm := some ``c_Python_tracemalloc_c_get_reentrant_L103_thm },
  { id := "c-wp-Python-tracemalloc-c-set-reentrant-L118"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["set_reentrant"]
    statement := "set_reentrant satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:118-131"
    status := .proven
    prop := ``c_Python_tracemalloc_c_set_reentrant_L118_spec
    thm := some ``c_Python_tracemalloc_c_set_reentrant_L118_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-get-traces-fill-L1187"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_get_traces_fill"]
    statement := "tracemalloc_get_traces_fill satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/tracemalloc.c:1187-1207"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_get_traces_fill_L1187_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-IsTracing-L1460"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_IsTracing"]
    statement := "_PyTraceMalloc_IsTracing satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/tracemalloc.c:1460-1466"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_IsTracing_L1460_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-ClearTraces-L1469"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_ClearTraces"]
    statement := "_PyTraceMalloc_ClearTraces satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/tracemalloc.c:1469-1476"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_ClearTraces_L1469_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-get-running-loop-impl-L3685"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_get_running_loop_impl"]
    statement := "_asyncio_get_running_loop_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:3685-3698"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_get_running_loop_impl_L3685_thm },
  { id := "c-wp-Modules-asynciomodule-c-create-cancelled-error-L721"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["create_cancelled_error"]
    statement := "create_cancelled_error satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:721-739"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_create_cancelled_error_L721_spec
    thm := some ``c_Modules__asynciomodule_c_create_cancelled_error_L721_thm },
  { id := "c-wp-Modules-asynciomodule-c-register-task-L2191"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["register_task"]
    statement := "register_task satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2191-2200"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_register_task_L2191_spec
    thm := some ``c_Modules__asynciomodule_c_register_task_L2191_thm },
  { id := "c-wp-Modules-asynciomodule-c-unregister-task-safe-L2203"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["unregister_task_safe"]
    statement := "unregister_task_safe satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2203-2211"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_unregister_task_safe_L2203_spec
    thm := some ``c_Modules__asynciomodule_c_unregister_task_safe_L2203_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-get-name-impl-L2819"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_get_name_impl"]
    statement := "_asyncio_Task_get_name_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_asynciomodule.c:2819-2834"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_get_name_impl_L2819_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-get-running-loop-impl-L3620"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__get_running_loop_impl"]
    statement := "_asyncio__get_running_loop_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:3620-3630"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__get_running_loop_impl_L3620_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferediobase-unsupported-L114"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferediobase_unsupported"]
    statement := "bufferediobase_unsupported satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/bufferedio.c:114-118"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferediobase_unsupported_L114_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-dealloc-warn-impl-L486"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered__dealloc_warn_impl"]
    statement := "_io__Buffered__dealloc_warn_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:486-498"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered__dealloc_warn_impl_L486_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-simple-flush-impl-L513"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_simple_flush_impl"]
    statement := "_io__Buffered_simple_flush_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:513-518"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_simple_flush_impl_L513_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-closed-get-impl-L541"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_closed_get_impl"]
    statement := "_io__Buffered_closed_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:541-546"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_closed_get_impl_L541_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-seekable-impl-L640"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_seekable_impl"]
    statement := "_io__Buffered_seekable_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:640-645"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_seekable_impl_L640_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-readable-impl-L653"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_readable_impl"]
    statement := "_io__Buffered_readable_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:653-658"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_readable_impl_L653_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-writable-impl-L666"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_writable_impl"]
    statement := "_io__Buffered_writable_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:666-671"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_writable_impl_L666_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-name-get-impl-L681"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_name_get_impl"]
    statement := "_io__Buffered_name_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:681-686"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_name_get_impl_L681_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-mode-get-impl-L695"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_mode_get_impl"]
    statement := "_io__Buffered_mode_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:695-700"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_mode_get_impl_L695_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-fileno-impl-L710"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_fileno_impl"]
    statement := "_io__Buffered_fileno_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:710-715"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_fileno_impl_L710_thm }
]

end PyLean.CWP.CWave21a
