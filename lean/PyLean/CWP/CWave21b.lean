import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave21b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_io/bufferedio.c:723-728` (`_io__Buffered_isatty_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn : CFunc :=
  { name := "_io__Buffered_isatty_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 723
    lineEnd := 728
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_isatty") "_ascii") "ob_base"))]))) }

def c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_isatty") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_thm : c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_spec c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2358-2362` (`bufferedrwpair_read`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_fn : CFunc :=
  { name := "bufferedrwpair_read"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2358
    lineEnd := 2362
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_read") "_ascii") "ob_base")), (.var "args")]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_fn [(CVal.ptr o_op), a_args] h = (defaultCEnv "_forward_call" [(h.fields o_op "reader"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_read") "_ascii") "ob_base")), a_args] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_thm : c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_spec c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2365-2369` (`bufferedrwpair_peek`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_fn : CFunc :=
  { name := "bufferedrwpair_peek"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2365
    lineEnd := 2369
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_peek") "_ascii") "ob_base")), (.var "args")]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_fn [(CVal.ptr o_op), a_args] h = (defaultCEnv "_forward_call" [(h.fields o_op "reader"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_peek") "_ascii") "ob_base")), a_args] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_thm : c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_spec c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2372-2376` (`bufferedrwpair_read1`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_fn : CFunc :=
  { name := "bufferedrwpair_read1"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2372
    lineEnd := 2376
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_read1") "_ascii") "ob_base")), (.var "args")]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_fn [(CVal.ptr o_op), a_args] h = (defaultCEnv "_forward_call" [(h.fields o_op "reader"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_read1") "_ascii") "ob_base")), a_args] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_thm : c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_spec c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2379-2383` (`bufferedrwpair_readinto`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_fn : CFunc :=
  { name := "bufferedrwpair_readinto"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2379
    lineEnd := 2383
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_readinto") "_ascii") "ob_base")), (.var "args")]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_fn [(CVal.ptr o_op), a_args] h = (defaultCEnv "_forward_call" [(h.fields o_op "reader"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readinto") "_ascii") "ob_base")), a_args] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_thm : c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_spec c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2386-2390` (`bufferedrwpair_readinto1`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_fn : CFunc :=
  { name := "bufferedrwpair_readinto1"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2386
    lineEnd := 2390
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_readinto1") "_ascii") "ob_base")), (.var "args")]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_fn [(CVal.ptr o_op), a_args] h = (defaultCEnv "_forward_call" [(h.fields o_op "reader"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readinto1") "_ascii") "ob_base")), a_args] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_thm : c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_spec c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2393-2397` (`bufferedrwpair_write`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_fn : CFunc :=
  { name := "bufferedrwpair_write"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2393
    lineEnd := 2397
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "writer"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), (.var "args")]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_fn [(CVal.ptr o_op), a_args] h = (defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_write") "_ascii") "ob_base")), a_args] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_thm : c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_spec c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2400-2404` (`bufferedrwpair_flush`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_fn : CFunc :=
  { name := "bufferedrwpair_flush"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2400
    lineEnd := 2404
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "writer"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base")), (.int 0)]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_fn [(CVal.ptr o_op), a__unused_dummy] h = (defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_flush") "_ascii") "ob_base")), (CVal.int 0)] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_thm : c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_spec c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2407-2411` (`bufferedrwpair_readable`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_fn : CFunc :=
  { name := "bufferedrwpair_readable"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2407
    lineEnd := 2411
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_readable") "_ascii") "ob_base")), (.int 0)]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_fn [(CVal.ptr o_op), a__unused_dummy] h = (defaultCEnv "_forward_call" [(h.fields o_op "reader"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readable") "_ascii") "ob_base")), (CVal.int 0)] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_thm : c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_spec c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2414-2418` (`bufferedrwpair_writable`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_fn : CFunc :=
  { name := "bufferedrwpair_writable"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2414
    lineEnd := 2418
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_forward_call" [(.field (.var "self") "writer"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_writable") "_ascii") "ob_base")), (.int 0)]))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_fn [(CVal.ptr o_op), a__unused_dummy] h = (defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_writable") "_ascii") "ob_base")), (CVal.int 0)] h).1

theorem c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_thm : c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_spec c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_fn; c_wp_ext

/-- Mirror of `Modules/_io/bufferedio.c:2456-2465` (`bufferedrwpair_closed_get`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_fn : CFunc :=
  { name := "bufferedrwpair_closed_get"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2456
    lineEnd := 2465
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "writer") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "the BufferedRWPair object is being garbage-collected")])) (.ret (.int 0))) .nop) (.ret (.call "PyObject_GetAttr" [(.field (.var "self") "writer"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_closed") "_ascii") "ob_base"))])))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (((evalBinOp .eq (h.fields o_op "writer") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_fn [(CVal.ptr o_op), a__unused_dummy] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_fn [(CVal.ptr o_op), a__unused_dummy] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_op "writer") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_fn [(CVal.ptr o_op), a__unused_dummy] h = (defaultCEnv "PyObject_GetAttr" [(h.fields o_op "writer"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_closed") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_thm : c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_spec c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_fn; c_wp_ext

/-- Mirror of `Objects/abstract.c:83-86` (`_PyObject_HasLen`). -/
def c_Objects_abstract_c__PyObject_HasLen_L83_fn : CFunc :=
  { name := "_PyObject_HasLen"
    pyFile := "Objects/abstract.c"
    lineStart := 83
    lineEnd := 86
    params := ["o"]
    body := (.ret (.binop .or (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence") (.field (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_sequence") "sq_length")) (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_mapping") (.field (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_mapping") "mp_length")))) }

def c_Objects_abstract_c__PyObject_HasLen_L83_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (callCFuncHeap c_Objects_abstract_c__PyObject_HasLen_L83_fn [a_o] h).fields = ((defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Objects_abstract_c__PyObject_HasLen_L83_fn [a_o] h).exc = ((defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] (defaultCEnv "_Py_TYPE_impl" [a_o] h).2).2).2).2).exc

theorem c_Objects_abstract_c__PyObject_HasLen_L83_thm : c_Objects_abstract_c__PyObject_HasLen_L83_spec := by unfold c_Objects_abstract_c__PyObject_HasLen_L83_spec c_Objects_abstract_c__PyObject_HasLen_L83_fn; c_wp_ext

/-- Mirror of `Objects/abstract.c:2900-2912` (`PyIter_NextItem`). -/
def c_Objects_abstract_c_PyIter_NextItem_L2900_fn : CFunc :=
  { name := "PyIter_NextItem"
    pyFile := "Objects/abstract.c"
    lineStart := 2900
    lineEnd := 2912
    params := ["iter", "item"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.call "_Py_TYPE_impl" [(.var "iter")]) "tp_iternext") (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected an iterator, got '%T'"), (.var "iter")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.call "iternext" [(.var "iter"), (.var "item")]))))) }

def c_Objects_abstract_c_PyIter_NextItem_L2900_spec : Prop :=
  ∀ (h : CHeap) (a_iter : CVal) (a_item : CVal),
    (((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_iter] h).2 (defaultCEnv "_Py_TYPE_impl" [a_iter] h).1 "tp_iternext") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyIter_NextItem_L2900_fn [a_iter, a_item] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyIter_NextItem_L2900_fn [a_iter, a_item] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_iter] h).2 (defaultCEnv "_Py_TYPE_impl" [a_iter] h).1 "tp_iternext") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyIter_NextItem_L2900_fn [a_iter, a_item] h = (defaultCEnv "iternext" [a_iter, a_item] (defaultCEnv "_Py_TYPE_impl" [a_iter] h).2).1))

theorem c_Objects_abstract_c_PyIter_NextItem_L2900_thm : c_Objects_abstract_c_PyIter_NextItem_L2900_spec := by unfold c_Objects_abstract_c_PyIter_NextItem_L2900_spec c_Objects_abstract_c_PyIter_NextItem_L2900_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:568-579` (`framelocalsproxy_inplace_or`). -/
def c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_fn : CFunc :=
  { name := "framelocalsproxy_inplace_or"
    pyFile := "Objects/frameobject.c"
    lineStart := 568
    lineEnd := 579
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .and (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "other")]), (.binop .shl (.int 1) (.int 29))])) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyFrameLocalsProxy_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.ifElse (.binop .lt (.call "framelocalsproxy_merge" [(.var "self"), (.var "other")]) (.int 0)) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.ret (.call "_Py_NewRef" [(.var "self")])))) }

def c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).1) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_fn [a_self, a_other] h = (evalUnOp .addr CVal.null))) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).1) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).2).1))).truthy = false → ((evalBinOp .lt (defaultCEnv "framelocalsproxy_merge" [a_self, a_other] (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_fn [a_self, a_other] h = (evalUnOp .addr CVal.null))) ∧
    (((evalBinOp .and (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).1) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).2).1))).truthy = false → ((evalBinOp .lt (defaultCEnv "framelocalsproxy_merge" [a_self, a_other] (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_fn [a_self, a_other] h = (defaultCEnv "_Py_NewRef" [a_self] (defaultCEnv "framelocalsproxy_merge" [a_self, a_other] (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr CVal.null)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_other] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_other] h).2).2).2).2).1))

theorem c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_thm : c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_spec c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:694-712` (`framelocalsproxy_contains`). -/
def c_Objects_frameobject_c_framelocalsproxy_contains_L694_fn : CFunc :=
  { name := "framelocalsproxy_contains"
    pyFile := "Objects/frameobject.c"
    lineStart := 694
    lineEnd := 712
    params := ["self", "key"]
    body := (.seq (.assignLocal "frame" (.field (.var "self") "frame")) (.seq (.callAssign "i" "framelocalsproxy_getkeyindex" [(.var "frame"), (.var "key"), (.int 1), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "i") (.unop .neg (.int 2))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ge (.var "i") (.int 0)) (.ret (.int 1)) .nop) (.seq (.assignLocal "extra" (.field (.var "frame") "f_extra_locals")) (.seq (.ifElse (.binop .ne (.var "extra") (.int 0)) (.ret (.call "PyDict_Contains" [(.var "extra"), (.var "key")])) .nop) (.ret (.int 0)))))))) }

def c_Objects_frameobject_c_framelocalsproxy_contains_L694_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_contains_L694_fn [(CVal.ptr o_self), a_key] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_contains_L694_fn [(CVal.ptr o_self), a_key] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_contains_L694_fn [(CVal.ptr o_self), a_key] h = (defaultCEnv "PyDict_Contains" [(fieldVal (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).2 (h.fields o_self "frame") "f_extra_locals"), a_key] (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ge (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "framelocalsproxy_getkeyindex" [(h.fields o_self "frame"), a_key, (CVal.int 1), (CVal.int 0)] h).2 (h.fields o_self "frame") "f_extra_locals") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_contains_L694_fn [(CVal.ptr o_self), a_key] h = (CVal.int 0)))

theorem c_Objects_frameobject_c_framelocalsproxy_contains_L694_thm : c_Objects_frameobject_c_framelocalsproxy_contains_L694_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_contains_L694_spec c_Objects_frameobject_c_framelocalsproxy_contains_L694_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:1063-1071` (`frame_globals_get_impl`). -/
def c_Objects_frameobject_c_frame_globals_get_impl_L1063_fn : CFunc :=
  { name := "frame_globals_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1063
    lineEnd := 1071
    params := ["self"]
    body := (.seq (.assignLocal "globals" (.field (.field (.var "self") "f_frame") "f_globals")) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.assignLocal "globals" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "globals")])))) }

def c_Objects_frameobject_c_frame_globals_get_impl_L1063_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "f_globals") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_globals_get_impl_L1063_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "f_globals") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_globals_get_impl_L1063_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(fieldVal h (h.fields o_self "f_frame") "f_globals")] h).1))

theorem c_Objects_frameobject_c_frame_globals_get_impl_L1063_thm : c_Objects_frameobject_c_frame_globals_get_impl_L1063_spec := by unfold c_Objects_frameobject_c_frame_globals_get_impl_L1063_spec c_Objects_frameobject_c_frame_globals_get_impl_L1063_fn; c_wp_ext

/-- Mirror of `Objects/abstract.c:341-355` (`PyObject_CheckReadBuffer`). -/
def c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn : CFunc :=
  { name := "PyObject_CheckReadBuffer"
    pyFile := "Objects/abstract.c"
    lineStart := 341
    lineEnd := 355
    params := ["obj"]
    body := (.seq (.assignLocal "pb" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_as_buffer")) (.seq (.ifElse (.binop .or (.binop .eq (.var "pb") (.int 0)) (.binop .eq (.field (.var "pb") "bf_getbuffer") (.int 0))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "indirect_call" [(.var "obj"), (.unop .addr (.var "view")), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.int 1)))))) }

def c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn [a_obj] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "indirect_call" [a_obj, (evalUnOp .addr CVal.null), (CVal.int 0)] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn [a_obj] h).exc = none ∧ callCFuncRet c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn [a_obj] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_as_buffer") (CVal.int 0)) (evalBinOp .eq (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2 (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 "tp_as_buffer") "bf_getbuffer") (CVal.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "indirect_call" [a_obj, (evalUnOp .addr CVal.null), (CVal.int 0)] (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn [a_obj] h = (CVal.int 1)))

theorem c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_thm : c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_spec := by unfold c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_spec c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_fn; c_wp_ext

/-- Mirror of `Objects/abstract.c:817-829` (`PyBuffer_Release`). -/
def c_Objects_abstract_c_PyBuffer_Release_L817_fn : CFunc :=
  { name := "PyBuffer_Release"
    pyFile := "Objects/abstract.c"
    lineStart := 817
    lineEnd := 829
    params := ["view"]
    body := (.seq (.assignLocal "obj" (.field (.var "view") "obj")) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "pb" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_as_buffer")) (.seq (.ifElse (.binop .and (.var "pb") (.field (.var "pb") "bf_releasebuffer")) (.exprStmt (.call "bf_releasebuffer" [(.var "obj"), (.var "view")])) .nop) (.seq (.assignField (.var "view") "obj" (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "obj")]))))))) }

def c_Objects_abstract_c_PyBuffer_Release_L817_spec : Prop :=
  ∀ (h : CHeap) (o_view : Nat),
    (((evalBinOp .eq (h.fields o_view "obj") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyBuffer_Release_L817_fn [(CVal.ptr o_view)] h = CVal.void)) ∧
    (((evalBinOp .eq (h.fields o_view "obj") (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2 (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).1 "tp_as_buffer") (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2 (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).1 "tp_as_buffer") "bf_releasebuffer"))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyBuffer_Release_L817_fn [(CVal.ptr o_view)] h).fields = ((defaultCEnv "Py_DECREF" [(h.fields o_view "obj")] ((defaultCEnv "bf_releasebuffer" [(h.fields o_view "obj"), (CVal.ptr o_view)] (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2).2.setField o_view "obj" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Objects_abstract_c_PyBuffer_Release_L817_fn [(CVal.ptr o_view)] h).exc = ((defaultCEnv "Py_DECREF" [(h.fields o_view "obj")] ((defaultCEnv "bf_releasebuffer" [(h.fields o_view "obj"), (CVal.ptr o_view)] (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2).2.setField o_view "obj" (CVal.int 0))).2).exc)) ∧
    (((evalBinOp .eq (h.fields o_view "obj") (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2 (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).1 "tp_as_buffer") (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2 (defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).1 "tp_as_buffer") "bf_releasebuffer"))).truthy = false → ((callCFuncHeap c_Objects_abstract_c_PyBuffer_Release_L817_fn [(CVal.ptr o_view)] h).fields = ((defaultCEnv "Py_DECREF" [(h.fields o_view "obj")] ((defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2.setField o_view "obj" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Objects_abstract_c_PyBuffer_Release_L817_fn [(CVal.ptr o_view)] h).exc = ((defaultCEnv "Py_DECREF" [(h.fields o_view "obj")] ((defaultCEnv "_Py_TYPE_impl" [(h.fields o_view "obj")] h).2.setField o_view "obj" (CVal.int 0))).2).exc))

theorem c_Objects_abstract_c_PyBuffer_Release_L817_thm : c_Objects_abstract_c_PyBuffer_Release_L817_spec := by unfold c_Objects_abstract_c_PyBuffer_Release_L817_spec c_Objects_abstract_c_PyBuffer_Release_L817_fn; c_wp_ext

/-- Mirror of `Objects/abstract.c:913-919` (`PyNumber_Check`). -/
def c_Objects_abstract_c_PyNumber_Check_L913_fn : CFunc :=
  { name := "PyNumber_Check"
    pyFile := "Objects/abstract.c"
    lineStart := 913
    lineEnd := 919
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "nb" (.field (.call "_Py_TYPE_impl" [(.var "o")]) "tp_as_number")) (.ret (.binop .and (.var "nb") (.binop .or (.binop .or (.binop .or (.field (.var "nb") "nb_index") (.field (.var "nb") "nb_int")) (.field (.var "nb") "nb_float")) (.call "PyObject_TypeCheck" [(.var "o"), (.unop .addr (.var "PyComplex_Type"))])))))) }

def c_Objects_abstract_c_PyNumber_Check_L913_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (((evalBinOp .eq a_o (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_Check_L913_fn [a_o] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_o (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyNumber_Check_L913_fn [a_o] h = (evalBinOp .and (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (defaultCEnv "_Py_TYPE_impl" [a_o] h).1 "tp_as_number") (evalBinOp .or (evalBinOp .or (evalBinOp .or (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (defaultCEnv "_Py_TYPE_impl" [a_o] h).1 "tp_as_number") "nb_index") (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (defaultCEnv "_Py_TYPE_impl" [a_o] h).1 "tp_as_number") "nb_int")) (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (fieldVal (defaultCEnv "_Py_TYPE_impl" [a_o] h).2 (defaultCEnv "_Py_TYPE_impl" [a_o] h).1 "tp_as_number") "nb_float")) (defaultCEnv "PyObject_TypeCheck" [a_o, (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_TYPE_impl" [a_o] h).2).1))))

theorem c_Objects_abstract_c_PyNumber_Check_L913_thm : c_Objects_abstract_c_PyNumber_Check_L913_spec := by unfold c_Objects_abstract_c_PyNumber_Check_L913_spec c_Objects_abstract_c_PyNumber_Check_L913_fn; c_wp_ext

/-- Mirror of `Objects/abstract.c:1681-1687` (`PySequence_Check`). -/
def c_Objects_abstract_c_PySequence_Check_L1681_fn : CFunc :=
  { name := "PySequence_Check"
    pyFile := "Objects/abstract.c"
    lineStart := 1681
    lineEnd := 1687
    params := ["s"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "s")]), (.binop .shl (.int 1) (.int 29))]) (.ret (.int 0)) .nop) (.ret (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_sequence") (.binop .ne (.field (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_as_sequence") "sq_item") (.int 0))))) }

def c_Objects_abstract_c_PySequence_Check_L1681_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).1).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_Check_L1681_fn [a_s] h = (CVal.int 0))) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).1).truthy = false → ((callCFuncHeap c_Objects_abstract_c_PySequence_Check_L1681_fn [a_s] h).fields = ((defaultCEnv "_Py_TYPE_impl" [a_s] (defaultCEnv "_Py_TYPE_impl" [a_s] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).2).2).2).fields ∧ (callCFuncHeap c_Objects_abstract_c_PySequence_Check_L1681_fn [a_s] h).exc = ((defaultCEnv "_Py_TYPE_impl" [a_s] (defaultCEnv "_Py_TYPE_impl" [a_s] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_s] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_s] h).2).2).2).2).exc))

theorem c_Objects_abstract_c_PySequence_Check_L1681_thm : c_Objects_abstract_c_PySequence_Check_L1681_spec := by unfold c_Objects_abstract_c_PySequence_Check_L1681_spec c_Objects_abstract_c_PySequence_Check_L1681_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:2395-2411` (`PyFrame_GetBack`). -/
def c_Objects_frameobject_c_PyFrame_GetBack_L2395_fn : CFunc :=
  { name := "PyFrame_GetBack"
    pyFile := "Objects/frameobject.c"
    lineStart := 2395
    lineEnd := 2411
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "back" (.field (.var "frame") "f_back")) (.seq (.ifElse (.binop .eq (.var "back") (.int 0)) (.seq (.assignLocal "prev" (.field (.field (.var "frame") "f_frame") "previous")) (.seq (.callAssign "prev" "_PyFrame_GetFirstComplete" [(.var "prev")]) (.ifElse (.var "prev") (.seq (.callAssign "back" "_PyFrame_GetFrameObject" [(.var "prev")]) (.ifElse (.binop .eq (.var "back") (.int 0)) (.ret (.int 0)) .nop)) .nop))) .nop) (.ret (.call "_Py_XNewRef" [(.var "back")])))))) }

def c_Objects_frameobject_c_PyFrame_GetBack_L2395_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    (((evalBinOp .eq (h.fields o_frame "f_back") (CVal.int 0))).truthy = true → ((defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1] (defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetBack_L2395_fn [(CVal.ptr o_frame)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_frame "f_back") (CVal.int 0))).truthy = true → ((defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1] (defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetBack_L2395_fn [(CVal.ptr o_frame)] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1] (defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).2).1] (defaultCEnv "_PyFrame_GetFrameObject" [(defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1] (defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).2).2).1)) ∧
    (((evalBinOp .eq (h.fields o_frame "f_back") (CVal.int 0))).truthy = true → ((defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).1).truthy = false → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetBack_L2395_fn [(CVal.ptr o_frame)] h = (defaultCEnv "_Py_XNewRef" [(h.fields o_frame "f_back")] (defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal h (h.fields o_frame "f_frame") "previous")] h).2).1)) ∧
    (((evalBinOp .eq (h.fields o_frame "f_back") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_PyFrame_GetBack_L2395_fn [(CVal.ptr o_frame)] h = (defaultCEnv "_Py_XNewRef" [(h.fields o_frame "f_back")] h).1))

theorem c_Objects_frameobject_c_PyFrame_GetBack_L2395_thm : c_Objects_frameobject_c_PyFrame_GetBack_L2395_spec := by unfold c_Objects_frameobject_c_PyFrame_GetBack_L2395_spec c_Objects_frameobject_c_PyFrame_GetBack_L2395_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:2435-2444` (`PyFrame_GetLasti`). -/
def c_Objects_frameobject_c_PyFrame_GetLasti_L2435_fn : CFunc :=
  { name := "PyFrame_GetLasti"
    pyFile := "Objects/frameobject.c"
    lineStart := 2435
    lineEnd := 2444
    params := ["frame"]
    body := (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "lasti" (.binop .sub (.field (.field (.var "frame") "f_frame") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.field (.var "frame") "f_frame")]))) (.assignLocal "ret" (.ite (.binop .lt (.var "lasti") (.int 0)) (.unop .neg (.int 1)) (.binop .mul (.var "lasti") (.opaque "sizeof__Py_CODEUNIT" [])))))) (.ret (.var "ret"))) }

def c_Objects_frameobject_c_PyFrame_GetLasti_L2435_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    callCFuncRet c_Objects_frameobject_c_PyFrame_GetLasti_L2435_fn [(CVal.ptr o_frame)] h = (if ((evalBinOp .lt (evalBinOp .sub (fieldVal h (h.fields o_frame "f_frame") "instr_ptr") (defaultCEnv "_PyFrame_GetBytecode" [(h.fields o_frame "f_frame")] h).1) (CVal.int 0))).truthy then ((evalUnOp .neg (CVal.int 1)), (defaultCEnv "_PyFrame_GetBytecode" [(h.fields o_frame "f_frame")] h).2) else ((evalBinOp .mul (evalBinOp .sub (fieldVal h (h.fields o_frame "f_frame") "instr_ptr") (defaultCEnv "_PyFrame_GetBytecode" [(h.fields o_frame "f_frame")] h).1) (CVal.opaque "sizeof__Py_CODEUNIT" [])), (defaultCEnv "_PyFrame_GetBytecode" [(h.fields o_frame "f_frame")] h).2)).1

theorem c_Objects_frameobject_c_PyFrame_GetLasti_L2435_thm : c_Objects_frameobject_c_PyFrame_GetLasti_L2435_spec := by unfold c_Objects_frameobject_c_PyFrame_GetLasti_L2435_spec c_Objects_frameobject_c_PyFrame_GetLasti_L2435_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:1082-1090` (`frame_builtins_get_impl`). -/
def c_Objects_frameobject_c_frame_builtins_get_impl_L1082_fn : CFunc :=
  { name := "frame_builtins_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1082
    lineEnd := 1090
    params := ["self"]
    body := (.seq (.assignLocal "builtins" (.field (.field (.var "self") "f_frame") "f_builtins")) (.seq (.ifElse (.binop .eq (.var "builtins") (.int 0)) (.assignLocal "builtins" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "builtins")])))) }

def c_Objects_frameobject_c_frame_builtins_get_impl_L1082_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "f_builtins") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_builtins_get_impl_L1082_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h).1)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "f_builtins") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_builtins_get_impl_L1082_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(fieldVal h (h.fields o_self "f_frame") "f_builtins")] h).1))

theorem c_Objects_frameobject_c_frame_builtins_get_impl_L1082_thm : c_Objects_frameobject_c_frame_builtins_get_impl_L1082_spec := by unfold c_Objects_frameobject_c_frame_builtins_get_impl_L1082_spec c_Objects_frameobject_c_frame_builtins_get_impl_L1082_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:1621-1629` (`frame_is_suspended`). -/
def c_Objects_frameobject_c_frame_is_suspended_L1621_fn : CFunc :=
  { name := "frame_is_suspended"
    pyFile := "Objects/frameobject.c"
    lineStart := 1621
    lineEnd := 1629
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.field (.var "frame") "f_frame") "owner") (.int 1)) (.seq (.callAssign "gen" "_PyGen_GetGeneratorFromFrame" [(.field (.var "frame") "f_frame")]) (.ret (.binop .and (.binop .ge (.field (.var "gen") "gi_frame_state") (.int 1)) (.binop .le (.field (.var "gen") "gi_frame_state") (.int 3))))) .nop) (.ret (.int 0)))) }

def c_Objects_frameobject_c_frame_is_suspended_L1621_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_frame "f_frame") "owner") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_is_suspended_L1621_fn [(CVal.ptr o_frame)] h = (evalBinOp .and (evalBinOp .ge (fieldVal (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_frame "f_frame")] h).2 (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_frame "f_frame")] h).1 "gi_frame_state") (CVal.int 1)) (evalBinOp .le (fieldVal (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_frame "f_frame")] h).2 (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_frame "f_frame")] h).1 "gi_frame_state") (CVal.int 3))))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_frame "f_frame") "owner") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_is_suspended_L1621_fn [(CVal.ptr o_frame)] h = (CVal.int 0)))

theorem c_Objects_frameobject_c_frame_is_suspended_L1621_thm : c_Objects_frameobject_c_frame_is_suspended_L1621_spec := by unfold c_Objects_frameobject_c_frame_is_suspended_L1621_spec c_Objects_frameobject_c_frame_is_suspended_L1621_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:1899-1907` (`frame_generator_get_impl`). -/
def c_Objects_frameobject_c_frame_generator_get_impl_L1899_fn : CFunc :=
  { name := "frame_generator_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1899
    lineEnd := 1907
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "f_frame") "owner") (.int 1)) (.seq (.callAssign "gen" "_PyGen_GetGeneratorFromFrame" [(.field (.var "self") "f_frame")]) (.ret (.call "_Py_NewRef" [(.var "gen")]))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_frameobject_c_frame_generator_get_impl_L1899_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_generator_get_impl_L1899_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_self "f_frame")] h).1] (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_self "f_frame")] h).2).1)) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_generator_get_impl_L1899_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_frameobject_c_frame_generator_get_impl_L1899_thm : c_Objects_frameobject_c_frame_generator_get_impl_L1899_spec := by unfold c_Objects_frameobject_c_frame_generator_get_impl_L1899_spec c_Objects_frameobject_c_frame_generator_get_impl_L1899_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:2006-2025` (`frame_clear_impl`). -/
def c_Objects_frameobject_c_frame_clear_impl_L2006_fn : CFunc :=
  { name := "frame_clear_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 2006
    lineEnd := 2025
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "f_frame") "owner") (.int 1)) (.seq (.callAssign "gen" "_PyGen_GetGeneratorFromFrame" [(.field (.var "self") "f_frame")]) (.ifElse (.binop .lt (.call "_PyGen_ClearFrame" [(.var "gen")]) (.int 0)) (.ret (.int 0)) .nop)) (.ifElse (.binop .eq (.field (.field (.var "self") "f_frame") "owner") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot clear an executing frame")])) (.ret (.int 0))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "frame_tp_clear" [(.var "self")]))))) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_frameobject_c_frame_clear_impl_L2006_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 1))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyGen_ClearFrame" [(defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_self "f_frame")] h).1] (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_self "f_frame")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_frame_clear_impl_L2006_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 1))).truthy = true → ((evalBinOp .lt (defaultCEnv "_PyGen_ClearFrame" [(defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_self "f_frame")] h).1] (defaultCEnv "_PyGen_GetGeneratorFromFrame" [(h.fields o_self "f_frame")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_clear_impl_L2006_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_frame_clear_impl_L2006_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_frame_clear_impl_L2006_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_self "f_frame") "owner") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_frame_clear_impl_L2006_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_frameobject_c_frame_clear_impl_L2006_thm : c_Objects_frameobject_c_frame_clear_impl_L2006_spec := by unfold c_Objects_frameobject_c_frame_clear_impl_L2006_spec c_Objects_frameobject_c_frame_clear_impl_L2006_fn; c_wp_ext

/-- Mirror of `Objects/frameobject.c:2373-2379` (`_PyFrame_IsEntryFrame`). -/
def c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_fn : CFunc :=
  { name := "_PyFrame_IsEntryFrame"
    pyFile := "Objects/frameobject.c"
    lineStart := 2373
    lineEnd := 2379
    params := ["frame"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "f" (.field (.var "frame") "f_frame")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.binop .and (.field (.var "f") "previous") (.binop .eq (.field (.field (.var "f") "previous") "owner") (.int 3))))))) }

def c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    callCFuncRet c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_fn [(CVal.ptr o_frame)] h = (evalBinOp .and (fieldVal h (h.fields o_frame "f_frame") "previous") (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_frame "f_frame") "previous") "owner") (CVal.int 3)))

theorem c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_thm : c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_spec := by unfold c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_spec c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:1845-1862` (`hamt_node_array_find`). -/
def c_Python_hamt_c_hamt_node_array_find_L1845_fn : CFunc :=
  { name := "hamt_node_array_find"
    pyFile := "Python/hamt.c"
    lineStart := 1845
    lineEnd := 1862
    params := ["self", "shift", "hash", "key", "val"]
    body := (.seq (.callAssign "idx" "hamt_mask" [(.var "hash"), (.var "shift")]) (.seq (.assignLocal "node" (.index (.field (.var "self") "a_array") (.var "idx"))) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 1)) .nop) (.ret (.call "hamt_node_find" [(.var "node"), (.binop .add (.var "shift") (.int 5)), (.var "hash"), (.var "key"), (.var "val")]))))) }

def c_Python_hamt_c_hamt_node_array_find_L1845_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (a_key : CVal) (a_val : CVal),
    (((evalBinOp .eq (indexVal (defaultCEnv "hamt_mask" [a_hash, a_shift] h).2 ((defaultCEnv "hamt_mask" [a_hash, a_shift] h).2.fields o_self "a_array") (defaultCEnv "hamt_mask" [a_hash, a_shift] h).1) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_array_find_L1845_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = (CVal.int 1))) ∧
    (((evalBinOp .eq (indexVal (defaultCEnv "hamt_mask" [a_hash, a_shift] h).2 ((defaultCEnv "hamt_mask" [a_hash, a_shift] h).2.fields o_self "a_array") (defaultCEnv "hamt_mask" [a_hash, a_shift] h).1) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_node_array_find_L1845_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = (defaultCEnv "hamt_node_find" [(indexVal (defaultCEnv "hamt_mask" [a_hash, a_shift] h).2 ((defaultCEnv "hamt_mask" [a_hash, a_shift] h).2.fields o_self "a_array") (defaultCEnv "hamt_mask" [a_hash, a_shift] h).1), (evalBinOp .add a_shift (CVal.int 5)), a_hash, a_key, a_val] (defaultCEnv "hamt_mask" [a_hash, a_shift] h).2).1))

theorem c_Python_hamt_c_hamt_node_array_find_L1845_thm : c_Python_hamt_c_hamt_node_array_find_L1845_spec := by unfold c_Python_hamt_c_hamt_node_array_find_L1845_spec c_Python_hamt_c_hamt_node_array_find_L1845_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:2186-2206` (`hamt_iterator_next`). -/
def c_Python_hamt_c_hamt_iterator_next_L2186_fn : CFunc :=
  { name := "hamt_iterator_next"
    pyFile := "Python/hamt.c"
    lineStart := 2186
    lineEnd := 2206
    params := ["iter", "key", "val"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "iter") "i_level") (.int 0)) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "iter") "i_level") (.int 8))])) (.seq (.assignLocal "current" (.index (.field (.var "iter") "i_nodes") (.field (.var "iter") "i_level"))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "current"), (.unop .addr (.var "_PyHamt_BitmapNode_Type"))]) (.ret (.call "hamt_iterator_bitmap_next" [(.var "iter"), (.var "key"), (.var "val")])) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "current"), (.unop .addr (.var "_PyHamt_ArrayNode_Type"))]) (.ret (.call "hamt_iterator_array_next" [(.var "iter"), (.var "key"), (.var "val")])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "current"), (.unop .addr (.var "_PyHamt_CollisionNode_Type"))])])) (.ret (.call "hamt_iterator_collision_next" [(.var "iter"), (.var "key"), (.var "val")])))))))) }

def c_Python_hamt_c_hamt_iterator_next_L2186_spec : Prop :=
  ∀ (h : CHeap) (o_iter : Nat) (a_key : CVal) (a_val : CVal),
    (((evalBinOp .lt (h.fields o_iter "i_level") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_iterator_next_L2186_fn [(CVal.ptr o_iter), a_key, a_val] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (h.fields o_iter "i_level") (CVal.int 0))).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_iterator_next_L2186_fn [(CVal.ptr o_iter), a_key, a_val] h = (defaultCEnv "hamt_iterator_bitmap_next" [(CVal.ptr o_iter), a_key, a_val] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .lt (h.fields o_iter "i_level") (CVal.int 0))).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).2).1).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_iterator_next_L2186_fn [(CVal.ptr o_iter), a_key, a_val] h = (defaultCEnv "hamt_iterator_array_next" [(CVal.ptr o_iter), a_key, a_val] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((evalBinOp .lt (h.fields o_iter "i_level") (CVal.int 0))).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).2).1).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_iterator_next_L2186_fn [(CVal.ptr o_iter), a_key, a_val] h = (defaultCEnv "hamt_iterator_collision_next" [(CVal.ptr o_iter), a_key, a_val] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] (defaultCEnv "__cwp_Py_IS_TYPE" [(indexVal h (h.fields o_iter "i_nodes") (h.fields o_iter "i_level")), (evalUnOp .addr CVal.null)] h).2).2).2).1))

theorem c_Python_hamt_c_hamt_iterator_next_L2186_thm : c_Python_hamt_c_hamt_iterator_next_L2186_spec := by unfold c_Python_hamt_c_hamt_iterator_next_L2186_spec c_Python_hamt_c_hamt_iterator_next_L2186_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:2307-2320` (`_PyHamt_Find`). -/
def c_Python_hamt_c__PyHamt_Find_L2307_fn : CFunc :=
  { name := "_PyHamt_Find"
    pyFile := "Python/hamt.c"
    lineStart := 2307
    lineEnd := 2320
    params := ["o", "key", "val"]
    body := (.seq (.callAssign "res" "hamt_find" [(.var "o"), (.var "key"), (.var "val")]) (.switch (.var "res") [(0, (.ret (.unop .neg (.int 1)))), (1, (.ret (.int 0))), (2, (.ret (.int 1)))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))) }

def c_Python_hamt_c__PyHamt_Find_L2307_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_key : CVal) (a_val : CVal),
    ((defaultCEnv "hamt_find" [a_o, a_key, a_val] h).1 = CVal.int 0 → (callCFuncRet c_Python_hamt_c__PyHamt_Find_L2307_fn [a_o, a_key, a_val] h = (evalUnOp .neg (CVal.int 1)))) ∧
    ((defaultCEnv "hamt_find" [a_o, a_key, a_val] h).1 = CVal.int 1 → (callCFuncRet c_Python_hamt_c__PyHamt_Find_L2307_fn [a_o, a_key, a_val] h = (CVal.int 0))) ∧
    ((defaultCEnv "hamt_find" [a_o, a_key, a_val] h).1 = CVal.int 2 → (callCFuncRet c_Python_hamt_c__PyHamt_Find_L2307_fn [a_o, a_key, a_val] h = (CVal.int 1))) ∧
    ((∀ k ∈ [0, 1, 2], (defaultCEnv "hamt_find" [a_o, a_key, a_val] h).1 ≠ CVal.int k) → ((callCFuncHeap c_Python_hamt_c__PyHamt_Find_L2307_fn [a_o, a_key, a_val] h).fields = ((defaultCEnv "hamt_find" [a_o, a_key, a_val] h).2).fields ∧ (callCFuncHeap c_Python_hamt_c__PyHamt_Find_L2307_fn [a_o, a_key, a_val] h).exc = ((defaultCEnv "hamt_find" [a_o, a_key, a_val] h).2).exc))

theorem c_Python_hamt_c__PyHamt_Find_L2307_thm : c_Python_hamt_c__PyHamt_Find_L2307_spec := by unfold c_Python_hamt_c__PyHamt_Find_L2307_spec c_Python_hamt_c__PyHamt_Find_L2307_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:2394-2406` (`hamt_alloc`). -/
def c_Python_hamt_c_hamt_alloc_L2394_fn : CFunc :=
  { name := "hamt_alloc"
    pyFile := "Python/hamt.c"
    lineStart := 2394
    lineEnd := 2406
    params := []
    body := (.seq (.callAssign "o" "_PyObject_GC_New" [(.unop .addr (.var "_PyHamt_Type"))]) (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "o") "h_count" (.int 0)) (.seq (.assignField (.var "o") "h_root" (.int 0)) (.seq (.assignField (.var "o") "h_weakreflist" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "o")])) (.ret (.var "o")))))))) }

def c_Python_hamt_c_hamt_alloc_L2394_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_alloc_L2394_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_alloc_L2394_fn [] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1))

theorem c_Python_hamt_c_hamt_alloc_L2394_thm : c_Python_hamt_c_hamt_alloc_L2394_spec := by unfold c_Python_hamt_c_hamt_alloc_L2394_spec c_Python_hamt_c_hamt_alloc_L2394_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:2478-2498` (`hamt_baseiter_tp_iternext`). -/
def c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn : CFunc :=
  { name := "hamt_baseiter_tp_iternext"
    pyFile := "Python/hamt.c"
    lineStart := 2478
    lineEnd := 2498
    params := ["op"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.callAssign "res" "hamt_iterator_next" [(.unop .addr (.field (.var "it") "hi_iter")), (.unop .addr (.var "key")), (.unop .addr (.var "val"))]) (.switch (.var "res") [(1, (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_StopIteration")])) (.ret (.int 0)))), (0, (.ret (.call "indirect_call" [(.var "key"), (.var "val")])))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    ((defaultCEnv "hamt_iterator_next" [(evalUnOp .addr (h.fields o_op "hi_iter")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1 = CVal.int 1 → ((callCFuncHeap c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn [(CVal.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((defaultCEnv "hamt_iterator_next" [(evalUnOp .addr (h.fields o_op "hi_iter")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1 = CVal.int 0 → (callCFuncRet c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn [(CVal.ptr o_op)] h = (defaultCEnv "indirect_call" [CVal.null, CVal.null] (defaultCEnv "hamt_iterator_next" [(evalUnOp .addr (h.fields o_op "hi_iter")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    ((∀ k ∈ [1, 0], (defaultCEnv "hamt_iterator_next" [(evalUnOp .addr (h.fields o_op "hi_iter")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1 ≠ CVal.int k) → ((callCFuncHeap c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn [(CVal.ptr o_op)] h).fields = ((defaultCEnv "hamt_iterator_next" [(evalUnOp .addr (h.fields o_op "hi_iter")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).fields ∧ (callCFuncHeap c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn [(CVal.ptr o_op)] h).exc = ((defaultCEnv "hamt_iterator_next" [(evalUnOp .addr (h.fields o_op "hi_iter")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).exc))

theorem c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_thm : c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_spec := by unfold c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_spec c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:2516-2530` (`hamt_baseiter_new`). -/
def c_Python_hamt_c_hamt_baseiter_new_L2516_fn : CFunc :=
  { name := "hamt_baseiter_new"
    pyFile := "Python/hamt.c"
    lineStart := 2516
    lineEnd := 2530
    params := ["type", "yield", "o"]
    body := (.seq (.callAssign "it" "_PyObject_GC_New" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "it") "hi_obj" (.call "__cwp_Py_NewRef" [(.var "o")])) (.seq (.assignField (.var "it") "hi_yield" (.var "yield")) (.seq (.exprStmt (.call "hamt_iterator_init" [(.unop .addr (.field (.var "it") "hi_iter")), (.field (.var "o") "h_root")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "it")])) (.ret (.var "it")))))))) }

def c_Python_hamt_c_hamt_baseiter_new_L2516_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_yield : CVal) (o_o : Nat),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [a_type] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_baseiter_new_L2516_fn [a_type, a_yield, (CVal.ptr o_o)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [a_type] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_baseiter_new_L2516_fn [a_type, a_yield, (CVal.ptr o_o)] h = (defaultCEnv "_PyObject_GC_New" [a_type] h).1))

theorem c_Python_hamt_c_hamt_baseiter_new_L2516_thm : c_Python_hamt_c_hamt_baseiter_new_L2516_spec := by unfold c_Python_hamt_c_hamt_baseiter_new_L2516_spec c_Python_hamt_c_hamt_baseiter_new_L2516_fn; c_wp_ext

/-- Mirror of `Python/hamt.c:2703-2719` (`hamt_tp_subscript`). -/
def c_Python_hamt_c_hamt_tp_subscript_L2703_fn : CFunc :=
  { name := "hamt_tp_subscript"
    pyFile := "Python/hamt.c"
    lineStart := 2703
    lineEnd := 2719
    params := ["op", "key"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "res" "hamt_find" [(.var "self"), (.var "key"), (.unop .addr (.var "val"))]) (.switch (.var "res") [(0, (.ret (.int 0))), (2, (.ret (.call "__cwp_Py_NewRef" [(.var "val")]))), (1, (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_KeyError"), (.var "key")])) (.ret (.int 0))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_hamt_c_hamt_tp_subscript_L2703_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_key : CVal),
    ((defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).1 = CVal.int 0 → (callCFuncRet c_Python_hamt_c_hamt_tp_subscript_L2703_fn [a_op, a_key] h = (CVal.int 0))) ∧
    ((defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).1 = CVal.int 2 → (callCFuncRet c_Python_hamt_c_hamt_tp_subscript_L2703_fn [a_op, a_key] h = (defaultCEnv "__cwp_Py_NewRef" [CVal.null] (defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    ((defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).1 = CVal.int 1 → ((callCFuncHeap c_Python_hamt_c_hamt_tp_subscript_L2703_fn [a_op, a_key] h).exc.isSome = true ∧ callCFuncRet c_Python_hamt_c_hamt_tp_subscript_L2703_fn [a_op, a_key] h = (CVal.int 0))) ∧
    ((∀ k ∈ [0, 2, 1], (defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).1 ≠ CVal.int k) → ((callCFuncHeap c_Python_hamt_c_hamt_tp_subscript_L2703_fn [a_op, a_key] h).fields = ((defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).2).fields ∧ (callCFuncHeap c_Python_hamt_c_hamt_tp_subscript_L2703_fn [a_op, a_key] h).exc = ((defaultCEnv "hamt_find" [a_op, a_key, (evalUnOp .addr CVal.null)] h).2).exc))

theorem c_Python_hamt_c_hamt_tp_subscript_L2703_thm : c_Python_hamt_c_hamt_tp_subscript_L2703_spec := by unfold c_Python_hamt_c_hamt_tp_subscript_L2703_spec c_Python_hamt_c_hamt_tp_subscript_L2703_fn; c_wp_ext

/-- Mirror of `Objects/setobject.c:1449-1464` (`frozenset_new`). -/
def c_Objects_setobject_c_frozenset_new_L1449_fn : CFunc :=
  { name := "frozenset_new"
    pyFile := "Objects/setobject.c"
    lineStart := 1449
    lineEnd := 1464
    params := ["type", "args", "kwds"]
    body := (.seq (.assignLocal "iterable" (.int 0)) (.seq (.ifElse (.binop .and (.binop .or (.binop .eq (.var "type") (.unop .addr (.var "PyFrozenSet_Type"))) (.binop .eq (.field (.var "type") "tp_init") (.field (.var "PyFrozenSet_Type") "tp_init"))) (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "frozenset"), (.var "kwds")])))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.field (.var "type") "tp_name"), (.int 0), (.int 1), (.unop .addr (.var "iterable"))])) (.ret (.int 0)) .nop) (.ret (.call "make_new_frozenset" [(.var "type"), (.var "iterable")]))))) }

def c_Objects_setobject_c_frozenset_new_L1449_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (CVal.ptr o_type) (evalUnOp .addr CVal.null)) (evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).1)))).truthy = true → (callCFuncRet c_Objects_setobject_c_frozenset_new_L1449_fn [(CVal.ptr o_type), a_args, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (CVal.ptr o_type) (evalUnOp .addr CVal.null)) (evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).1)))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, ((defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).2.fields o_type "tp_name"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).2).1)).truthy = true → (callCFuncRet c_Objects_setobject_c_frozenset_new_L1449_fn [(CVal.ptr o_type), a_args, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (CVal.ptr o_type) (evalUnOp .addr CVal.null)) (evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).1)))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, ((defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).2.fields o_type "tp_name"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).2).1)).truthy = false → (callCFuncRet c_Objects_setobject_c_frozenset_new_L1449_fn [(CVal.ptr o_type), a_args, a_kwds] h = (defaultCEnv "make_new_frozenset" [(CVal.ptr o_type), (CVal.int 0)] (defaultCEnv "PyArg_UnpackTuple" [a_args, ((defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).2.fields o_type "tp_name"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] (defaultCEnv "_PyArg_NoKeywords" [(CVal.str "frozenset"), a_kwds] h).2).2).1))

theorem c_Objects_setobject_c_frozenset_new_L1449_thm : c_Objects_setobject_c_frozenset_new_L1449_spec := by unfold c_Objects_setobject_c_frozenset_new_L1449_spec c_Objects_setobject_c_frozenset_new_L1449_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-isatty-impl-L723"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_isatty_impl"]
    statement := "_io__Buffered_isatty_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:723-728"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_isatty_impl_L723_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-read-L2358"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_read"]
    statement := "bufferedrwpair_read satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2358-2362"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_read_L2358_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-peek-L2365"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_peek"]
    statement := "bufferedrwpair_peek satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2365-2369"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_peek_L2365_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-read1-L2372"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_read1"]
    statement := "bufferedrwpair_read1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2372-2376"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_read1_L2372_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-readinto-L2379"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_readinto"]
    statement := "bufferedrwpair_readinto satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2379-2383"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_readinto_L2379_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-readinto1-L2386"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_readinto1"]
    statement := "bufferedrwpair_readinto1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2386-2390"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_readinto1_L2386_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-write-L2393"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_write"]
    statement := "bufferedrwpair_write satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2393-2397"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_write_L2393_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-flush-L2400"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_flush"]
    statement := "bufferedrwpair_flush satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2400-2404"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_flush_L2400_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-readable-L2407"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_readable"]
    statement := "bufferedrwpair_readable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2407-2411"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_readable_L2407_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-writable-L2414"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_writable"]
    statement := "bufferedrwpair_writable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:2414-2418"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_writable_L2414_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-closed-get-L2456"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_closed_get"]
    statement := "bufferedrwpair_closed_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/bufferedio.c:2456-2465"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_closed_get_L2456_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-HasLen-L83"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyObject_HasLen"]
    statement := "_PyObject_HasLen satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/abstract.c:83-86"
    status := .proven
    prop := ``c_Objects_abstract_c__PyObject_HasLen_L83_spec
    thm := some ``c_Objects_abstract_c__PyObject_HasLen_L83_thm },
  { id := "c-wp-Objects-abstract-c-PyIter-NextItem-L2900"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyIter_NextItem"]
    statement := "PyIter_NextItem satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/abstract.c:2900-2912"
    status := .proven
    prop := ``c_Objects_abstract_c_PyIter_NextItem_L2900_spec
    thm := some ``c_Objects_abstract_c_PyIter_NextItem_L2900_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-inplace-or-L568"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_inplace_or"]
    statement := "framelocalsproxy_inplace_or satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/frameobject.c:568-579"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_inplace_or_L568_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-contains-L694"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_contains"]
    statement := "framelocalsproxy_contains satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/frameobject.c:694-712"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_contains_L694_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_contains_L694_thm },
  { id := "c-wp-Objects-frameobject-c-frame-globals-get-impl-L1063"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_globals_get_impl"]
    statement := "frame_globals_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1063-1071"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_globals_get_impl_L1063_spec
    thm := some ``c_Objects_frameobject_c_frame_globals_get_impl_L1063_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-CheckReadBuffer-L341"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_CheckReadBuffer"]
    statement := "PyObject_CheckReadBuffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:341-355"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_spec
    thm := some ``c_Objects_abstract_c_PyObject_CheckReadBuffer_L341_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-Release-L817"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyBuffer_Release"]
    statement := "PyBuffer_Release satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:817-829"
    status := .proven
    prop := ``c_Objects_abstract_c_PyBuffer_Release_L817_spec
    thm := some ``c_Objects_abstract_c_PyBuffer_Release_L817_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-Check-L913"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_Check"]
    statement := "PyNumber_Check satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/abstract.c:913-919"
    status := .proven
    prop := ``c_Objects_abstract_c_PyNumber_Check_L913_spec
    thm := some ``c_Objects_abstract_c_PyNumber_Check_L913_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Check-L1681"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Check"]
    statement := "PySequence_Check satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/abstract.c:1681-1687"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Check_L1681_spec
    thm := some ``c_Objects_abstract_c_PySequence_Check_L1681_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetBack-L2395"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetBack"]
    statement := "PyFrame_GetBack satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/frameobject.c:2395-2411"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetBack_L2395_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetBack_L2395_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-GetLasti-L2435"
    pyFile := "Objects/frameobject.c"
    pyFns := ["PyFrame_GetLasti"]
    statement := "PyFrame_GetLasti satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2435-2444"
    status := .proven
    prop := ``c_Objects_frameobject_c_PyFrame_GetLasti_L2435_spec
    thm := some ``c_Objects_frameobject_c_PyFrame_GetLasti_L2435_thm },
  { id := "c-wp-Objects-frameobject-c-frame-builtins-get-impl-L1082"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_builtins_get_impl"]
    statement := "frame_builtins_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1082-1090"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_builtins_get_impl_L1082_spec
    thm := some ``c_Objects_frameobject_c_frame_builtins_get_impl_L1082_thm },
  { id := "c-wp-Objects-frameobject-c-frame-is-suspended-L1621"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_is_suspended"]
    statement := "frame_is_suspended satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1621-1629"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_is_suspended_L1621_spec
    thm := some ``c_Objects_frameobject_c_frame_is_suspended_L1621_thm },
  { id := "c-wp-Objects-frameobject-c-frame-generator-get-impl-L1899"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_generator_get_impl"]
    statement := "frame_generator_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:1899-1907"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_generator_get_impl_L1899_spec
    thm := some ``c_Objects_frameobject_c_frame_generator_get_impl_L1899_thm },
  { id := "c-wp-Objects-frameobject-c-frame-clear-impl-L2006"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_clear_impl"]
    statement := "frame_clear_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/frameobject.c:2006-2025"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_clear_impl_L2006_spec
    thm := some ``c_Objects_frameobject_c_frame_clear_impl_L2006_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrame-IsEntryFrame-L2373"
    pyFile := "Objects/frameobject.c"
    pyFns := ["_PyFrame_IsEntryFrame"]
    statement := "_PyFrame_IsEntryFrame satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:2373-2379"
    status := .proven
    prop := ``c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_spec
    thm := some ``c_Objects_frameobject_c__PyFrame_IsEntryFrame_L2373_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-array-find-L1845"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_array_find"]
    statement := "hamt_node_array_find satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:1845-1862"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_array_find_L1845_spec
    thm := some ``c_Python_hamt_c_hamt_node_array_find_L1845_thm },
  { id := "c-wp-Python-hamt-c-hamt-iterator-next-L2186"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_iterator_next"]
    statement := "hamt_iterator_next satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/hamt.c:2186-2206"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_iterator_next_L2186_spec
    thm := some ``c_Python_hamt_c_hamt_iterator_next_L2186_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-Find-L2307"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_Find"]
    statement := "_PyHamt_Find satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/hamt.c:2307-2320"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_Find_L2307_spec
    thm := some ``c_Python_hamt_c__PyHamt_Find_L2307_thm },
  { id := "c-wp-Python-hamt-c-hamt-alloc-L2394"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_alloc"]
    statement := "hamt_alloc satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:2394-2406"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_alloc_L2394_spec
    thm := some ``c_Python_hamt_c_hamt_alloc_L2394_thm },
  { id := "c-wp-Python-hamt-c-hamt-baseiter-tp-iternext-L2478"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_baseiter_tp_iternext"]
    statement := "hamt_baseiter_tp_iternext satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/hamt.c:2478-2498"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_spec
    thm := some ``c_Python_hamt_c_hamt_baseiter_tp_iternext_L2478_thm },
  { id := "c-wp-Python-hamt-c-hamt-baseiter-new-L2516"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_baseiter_new"]
    statement := "hamt_baseiter_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hamt.c:2516-2530"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_baseiter_new_L2516_spec
    thm := some ``c_Python_hamt_c_hamt_baseiter_new_L2516_thm },
  { id := "c-wp-Python-hamt-c-hamt-tp-subscript-L2703"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_tp_subscript"]
    statement := "hamt_tp_subscript satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/hamt.c:2703-2719"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_tp_subscript_L2703_spec
    thm := some ``c_Python_hamt_c_hamt_tp_subscript_L2703_thm },
  { id := "c-wp-Objects-setobject-c-frozenset-new-L1449"
    pyFile := "Objects/setobject.c"
    pyFns := ["frozenset_new"]
    statement := "frozenset_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:1449-1464"
    status := .proven
    prop := ``c_Objects_setobject_c_frozenset_new_L1449_spec
    thm := some ``c_Objects_setobject_c_frozenset_new_L1449_thm }
]

end PyLean.CWP.CWave21b
