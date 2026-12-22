import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_elementtree.c:4080-4160` (`_elementtree_XMLParser__parse_whole_impl`). -/
def c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_XMLParser__parse_whole_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 4080
    lineEnd := 4160
    params := ["self", "file"]
    body := (.seq (.ifElse (.unop .not (.call "_check_xmlparser" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.callAssign "reader" "PyObject_GetAttrString" [(.var "file"), (.str "read")]) (.seq (.ifElse (.unop .not (.var "reader")) (.ret (.int 0)) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.assignLocal "first" (.int 1)) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "buffer" "PyObject_CallFunction" [(.var "reader"), (.str "i"), (.binop .mul (.int 64) (.int 1024))]) (.seq (.ifElse (.unop .not (.var "buffer")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reader")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "buffer"), (.unop .addr (.var "PyUnicode_Type"))]) (.seq (.ifElse (.binop .eq (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "buffer")]) (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) .nop) (.seq (.ifElse (.var "first") (.exprStmt (.call "SetEncoding" [(.field (.var "self") "parser"), (.str "utf-8")])) .nop) (.seq (.callAssign "temp" "PyUnicode_AsEncodedString" [(.var "buffer"), (.str "utf-8"), (.str "surrogatepass")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) (.seq (.ifElse (.unop .not (.var "temp")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reader")])) (.ret (.int 0))) .nop) (.assignLocal "buffer" (.var "temp"))))))) (.ifElse (.binop .or (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "buffer"), (.unop .addr (.var "PyBytes_Type"))])) (.binop .eq (.call "__cwp_PyBytes_GET_SIZE" [(.var "buffer")]) (.int 0))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) .nop)) (.seq (.callAssign "res" "expat_parse_large" [(.var "st"), (.var "self"), (.call "__cwp_PyBytes_AS_STRING" [(.var "buffer")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "buffer")]), (.int 0)]) (.seq (.assignLocal "first" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "buffer")])) (.seq (.ifElse (.unop .not (.var "res")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reader")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")]))))))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reader")])) (.seq (.callAssign "res" "expat_parse" [(.var "st"), (.var "self"), (.str ""), (.int 0), (.int 1)]) (.seq (.ifElse (.binop .and (.var "res") (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.call "treebuilder_done" [(.field (.var "self") "target")]))) .nop) (.ret (.var "res"))))))))))) }

def c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_file : CVal),
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_fn (fuel + 2)) [(CVal.ptr o_self), a_file] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_file, (CVal.str "read")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_fn (fuel + 2)) [(CVal.ptr o_self), a_file] h = (CVal.int 0))))

theorem c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_thm : c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_spec := by unfold c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_spec c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:4172-4277` (`_elementtree_XMLParser__setevents_impl`). -/
def c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_XMLParser__setevents_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 4172
    lineEnd := 4277
    params := ["self", "events_queue", "events_to_report"]
    body := (.seq (.ifElse (.unop .not (.call "_check_xmlparser" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "event handling only supported for ElementTree.TreeBuilder targets")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "target" (.field (.var "self") "target")) (.seq (.callAssign "events_append" "PyObject_GetAttrString" [(.var "events_queue"), (.str "append")]) (.seq (.ifElse (.binop .eq (.var "events_append") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "events_append")), (.var "events_append")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "target") "start_event_obj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "target") "end_event_obj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "target") "start_ns_event_obj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "target") "end_ns_event_obj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "target") "comment_event_obj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "target") "pi_event_obj"))])) (.seq (.ifElse (.binop .eq (.var "events_to_report") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignField (.var "target") "end_event_obj" (.call "PyUnicode_FromString" [(.str "end")])) (.seq (.ifElse (.binop .eq (.field (.var "target") "end_event_obj") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) .nop) (.seq (.ifElse (.unop .not (.call "PySequence_Fast" [(.var "events_to_report"), (.str "events must be a sequence")])) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "events_seq")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_SIZE" [(.var "events_seq")]) (.call "__cwp_PyTuple_GET_SIZE" [(.var "events_seq")]))) (.seq (.seq (.assignLocal "event_name_obj" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "events_seq")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_ITEM" [(.var "events_seq"), (.var "i")]) (.call "__cwp_PyTuple_GET_ITEM" [(.var "events_seq"), (.var "i")]))) (.seq (.assignLocal "event_name" (.int 0)) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "event_name_obj")]), (.binop .shl (.int 1) (.int 28))]) (.callAssign "event_name" "PyUnicode_AsUTF8" [(.var "event_name_obj")]) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "event_name_obj")]), (.binop .shl (.int 1) (.int 27))]) (.callAssign "event_name" "__cwp_PyBytes_AS_STRING" [(.var "event_name_obj")]) .nop)) (.seq (.ifElse (.binop .eq (.var "event_name") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "events_seq")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid events sequence")])) (.ret (.int 0)))) .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "event_name"), (.str "start")]) (.int 0)) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "start_event_obj")), (.call "__cwp_Py_NewRef" [(.var "event_name_obj")])])) (.ifElse (.binop .eq (.call "strcmp" [(.var "event_name"), (.str "end")]) (.int 0)) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "end_event_obj")), (.call "__cwp_Py_NewRef" [(.var "event_name_obj")])])) (.ifElse (.binop .eq (.call "strcmp" [(.var "event_name"), (.str "start-ns")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "start_ns_event_obj")), (.call "__cwp_Py_NewRef" [(.var "event_name_obj")])])) (.exprStmt (.call "SetNamespaceDeclHandler" [(.field (.var "self") "parser"), (.var "expat_start_ns_handler"), (.var "expat_end_ns_handler")]))) (.ifElse (.binop .eq (.call "strcmp" [(.var "event_name"), (.str "end-ns")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "end_ns_event_obj")), (.call "__cwp_Py_NewRef" [(.var "event_name_obj")])])) (.exprStmt (.call "SetNamespaceDeclHandler" [(.field (.var "self") "parser"), (.var "expat_start_ns_handler"), (.var "expat_end_ns_handler")]))) (.ifElse (.binop .eq (.call "strcmp" [(.var "event_name"), (.str "comment")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "comment_event_obj")), (.call "__cwp_Py_NewRef" [(.var "event_name_obj")])])) (.exprStmt (.call "SetCommentHandler" [(.field (.var "self") "parser"), (.var "expat_comment_handler")]))) (.ifElse (.binop .eq (.call "strcmp" [(.var "event_name"), (.str "pi")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "target") "pi_event_obj")), (.call "__cwp_Py_NewRef" [(.var "event_name_obj")])])) (.exprStmt (.call "SetProcessingInstructionHandler" [(.field (.var "self") "parser"), (.var "expat_pi_handler")]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "unknown event '%s'"), (.var "event_name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "events_seq")])) (.ret (.int 0)))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "events_seq")])) (.ret (.call "__cwp_Py_None" []))))))))))))))))))) }

def c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_events_queue : CVal) (a_events_to_report : CVal),
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_fn (fuel + 2)) [(CVal.ptr o_self), a_events_queue, a_events_to_report] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_self "target"), (fieldVal s_1.2 (s_1.2.fields o_self "state") "TreeBuilder_Type")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap (c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_fn (fuel + 2)) [(CVal.ptr o_self), a_events_queue, a_events_to_report] h).exc.isSome = true ∧ callCFuncRet (c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_fn (fuel + 2)) [(CVal.ptr o_self), a_events_queue, a_events_to_report] h = (CVal.int 0))))

theorem c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_thm : c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_spec := by unfold c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_spec c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_fn; c_wp_loop

/-- Mirror of `Modules/_functoolsmodule.c:592-675` (`partial_call`). -/
def c_Modules__functoolsmodule_c_partial_call_L592_fn (fuel : Nat) : CFunc :=
  { name := "partial_call"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 592
    lineEnd := 675
    params := ["self", "args", "kwargs"]
    body := (.seq (.assignLocal "pto" (.var "self")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyCallable_Check" [(.field (.var "pto") "fn")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.field (.var "pto") "args")]), (.binop .shl (.int 1) (.int 26))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.field (.var "pto") "kw")]), (.binop .shl (.int 1) (.int 29))])])) (.seq (.callAssign "nargs" "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.seq (.assignLocal "pto_phcount" (.field (.var "pto") "phcount")) (.seq (.ifElse (.binop .lt (.var "nargs") (.var "pto_phcount")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "missing positional arguments in 'partial' call; expected at least %zd, got %zd"), (.var "pto_phcount"), (.var "nargs")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "__cwp_PyDict_GET_SIZE" [(.field (.var "pto") "kw")]) (.int 0)) (.callAssign "tot_kw" "__cwp_Py_XNewRef" [(.var "kwargs")]) (.seq (.callAssign "tot_kw" "PyDict_Copy" [(.field (.var "pto") "kw")]) (.seq (.ifElse (.binop .eq (.var "tot_kw") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .ne (.var "kwargs") (.int 0)) (.ifElse (.binop .ne (.call "PyDict_Merge" [(.var "tot_kw"), (.var "kwargs"), (.int 1)]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tot_kw")])) (.ret (.int 0))) .nop) .nop)))) (.seq (.ifElse (.var "pto_phcount") (.seq (.callAssign "pto_nargs" "__cwp_PyTuple_GET_SIZE" [(.field (.var "pto") "args")]) (.seq (.assignLocal "tot_nargs" (.binop .sub (.binop .add (.var "pto_nargs") (.var "nargs")) (.var "pto_phcount"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "tot_nargs") (.int 0))])) (.seq (.callAssign "tot_args" "PyTuple_New" [(.var "tot_nargs")]) (.seq (.ifElse (.binop .eq (.var "tot_args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tot_kw")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "pto_args" (.field (.var "pto") "args")) (.seq (.assignLocal "j" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "pto_nargs")) (.seq (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "pto_args"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "item") (.field (.var "pto") "placeholder")) (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.var "j")]) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "item")])) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "tot_args"), (.var "i"), (.var "item")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "j") (.var "pto_phcount"))])) (.seq (.assignLocal "i" (.var "pto_nargs")) (.whileLoop fuel (.binop .lt (.var "i") (.var "tot_nargs")) (.seq (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.var "j")]) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "item")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "tot_args"), (.var "i"), (.var "item")])) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))))))))) (.seq (.callAssign "tot_args" "PySequence_Concat" [(.field (.var "pto") "args"), (.var "args")]) (.ifElse (.binop .eq (.var "tot_args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tot_kw")])) (.ret (.int 0))) .nop))) (.seq (.callAssign "res" "PyObject_Call" [(.field (.var "pto") "fn"), (.var "tot_args"), (.var "tot_kw")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tot_args")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tot_kw")])) (.ret (.var "res")))))))))))))) }

def c_Modules__functoolsmodule_c_partial_call_L592_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_args : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "PyCallable_Check" [(h.fields o_self "fn")] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [(s_1.2.fields o_self "args")] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "__cwp_Py_TYPE" [(s_3.2.fields o_self "kw")] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_4.2; let s_6 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [a_args] s_5.2; (((evalBinOp .lt s_6.1 (s_6.2.fields o_self "phcount"))).truthy = true → ((callCFuncHeap (c_Modules__functoolsmodule_c_partial_call_L592_fn (fuel + 2)) [(CVal.ptr o_self), a_args, a_kwargs] h).exc.isSome = true ∧ callCFuncRet (c_Modules__functoolsmodule_c_partial_call_L592_fn (fuel + 2)) [(CVal.ptr o_self), a_args, a_kwargs] h = (CVal.int 0))))

theorem c_Modules__functoolsmodule_c_partial_call_L592_thm : c_Modules__functoolsmodule_c_partial_call_L592_spec := by unfold c_Modules__functoolsmodule_c_partial_call_L592_spec c_Modules__functoolsmodule_c_partial_call_L592_fn; c_wp_loop

/-- Mirror of `Modules/_functoolsmodule.c:1088-1155` (`_functools_reduce_impl`). -/
def c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_fn (fuel : Nat) : CFunc :=
  { name := "_functools_reduce_impl"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1088
    lineEnd := 1155
    params := ["module", "func", "seq", "result"]
    body := (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "result")])) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "reduce() arg 2 must support iteration")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.call "PyTuple_New" [(.int 2)]) (.int 0)) .nop .nop) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.ifElse (.unop .not (.call "_PyObject_IsUniquelyReferenced" [(.var "args")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.ifElse (.binop .eq (.call "PyTuple_New" [(.int 2)]) (.int 0)) .nop .nop)) .nop) (.seq (.callAssign "op2" "PyIter_Next" [(.var "it")]) (.seq (.ifElse (.binop .eq (.var "op2") (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop .nop) .nop) (.ifElse (.binop .eq (.var "result") (.int 0)) (.assignLocal "result" (.var "op2")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "__cwp_Py_REFCNT" [(.var "args")]) (.int 1))])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.index (.field (.var "args") "ob_item") (.int 0))), (.var "result")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.index (.field (.var "args") "ob_item") (.int 1))), (.var "op2")])) (.seq (.ifElse (.binop .eq (.call "PyObject_Call" [(.var "func"), (.var "args"), (.int 0)]) (.int 0)) .nop .nop) (.exprStmt (.call "_PyTuple_Recycle" [(.var "args")])))))))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "reduce() of empty iterable with no initial value")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.ret (.var "result")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "args")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "result")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0)))))))))))))) }

def c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_func : CVal) (a_seq : CVal) (o_result : Nat),
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_seq] h; let s_2 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_1.2; (((evalBinOp .ne (CVal.ptr o_result) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet (c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_fn (fuel + 2)) [a_module, a_func, a_seq, (CVal.ptr o_result)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_seq] (h.incRef o_result); let s_2 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_1.2; (((evalBinOp .ne (CVal.ptr o_result) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet (c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_fn (fuel + 2)) [a_module, a_func, a_seq, (CVal.ptr o_result)] h = (CVal.int 0))))

theorem c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_thm : c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_spec := by unfold c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_spec c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:109-137` (`_release_xid_data`). -/
def c_Modules__interpchannelsmodule_c__release_xid_data_L109_fn : CFunc :=
  { name := "_release_xid_data"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 109
    lineEnd := 137
    params := ["data", "flags"]
    body := (.seq (.assignLocal "ignoreexc" (.binop .band (.var "flags") (.int 1))) (.seq (.ifElse (.var "ignoreexc") (.callAssign "exc" "PyErr_GetRaisedException" []) .nop) (.seq (.ifElse (.binop .band (.var "flags") (.int 2)) (.callAssign "res" "_PyXIData_ReleaseAndRawFree" [(.var "data")]) (.callAssign "res" "_PyXIData_Release" [(.var "data")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ifElse (.var "ignoreexc") (.exprStmt (.call "PyErr_Clear" [])) .nop) .nop) (.seq (.ifElse (.binop .band (.var "flags") (.int 2)) .nop .nop) (.seq (.ifElse (.var "ignoreexc") (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) .nop) (.ret (.var "res")))))))) }

def c_Modules__interpchannelsmodule_c__release_xid_data_L109_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "_PyXIData_Release" [a_data] h; (((evalBinOp .band a_flags (CVal.int 1))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = false → ((evalBinOp .band a_flags (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__release_xid_data_L109_fn [a_data, a_flags] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_data] h; (((evalBinOp .band a_flags (CVal.int 1))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = true → ((evalBinOp .band a_flags (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__release_xid_data_L109_fn [a_data, a_flags] h = s_1.1)))

theorem c_Modules__interpchannelsmodule_c__release_xid_data_L109_thm : c_Modules__interpchannelsmodule_c__release_xid_data_L109_spec := by unfold c_Modules__interpchannelsmodule_c__release_xid_data_L109_spec c_Modules__interpchannelsmodule_c__release_xid_data_L109_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:284-302` (`traverse_module_state`). -/
def c_Modules__interpchannelsmodule_c_traverse_module_state_L284_fn : CFunc :=
  { name := "traverse_module_state"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 284
    lineEnd := 302
    params := ["state", "visit", "arg"]
    body := (.seq (.ifElse (.field (.var "state") "send_channel_type") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "send_channel_type")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "recv_channel_type") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "recv_channel_type")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelInfoType") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelInfoType")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelIDType") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelIDType")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelNotFoundError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelNotFoundError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelClosedError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelClosedError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelEmptyError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelEmptyError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "ChannelNotEmptyError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "ChannelNotEmptyError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.ret (.int 0))))))))))) }

def c_Modules__interpchannelsmodule_c_traverse_module_state_L284_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_visit : CVal) (a_arg : CVal),
    (((h.fields o_state "send_channel_type")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "recv_channel_type")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "ChannelInfoType")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "ChannelIDType")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "ChannelError")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "ChannelNotFoundError")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "ChannelClosedError")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "ChannelEmptyError")).truthy = false → ((h.fields o_state "ChannelNotEmptyError")).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_traverse_module_state_L284_fn [(CVal.ptr o_state), a_visit, a_arg] h = (CVal.int 0)))

theorem c_Modules__interpchannelsmodule_c_traverse_module_state_L284_thm : c_Modules__interpchannelsmodule_c_traverse_module_state_L284_spec := by unfold c_Modules__interpchannelsmodule_c_traverse_module_state_L284_spec c_Modules__interpchannelsmodule_c_traverse_module_state_L284_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:305-322` (`clear_xid_types`). -/
def c_Modules__interpchannelsmodule_c_clear_xid_types_L305_fn : CFunc :=
  { name := "clear_xid_types"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 305
    lineEnd := 322
    params := ["state"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "state") "send_channel_type") (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "send_channel_type")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "send_channel_type"))]))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "state") "recv_channel_type") (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "recv_channel_type")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "recv_channel_type"))]))) .nop) (.ifElse (.binop .ne (.field (.var "state") "ChannelIDType") (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "ChannelIDType")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "ChannelIDType"))]))) .nop))) }

def c_Modules__interpchannelsmodule_c_clear_xid_types_L305_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((evalBinOp .ne (h.fields o_state "send_channel_type") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_state "recv_channel_type") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_state "ChannelIDType") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c_clear_xid_types_L305_fn [(CVal.ptr o_state)] h) = h)) ∧
    (let s_1 := defaultCEnv "clear_xid_class" [(h.fields o_state "ChannelIDType")] h; (((evalBinOp .ne (h.fields o_state "send_channel_type") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_state "recv_channel_type") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_state "ChannelIDType") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_clear_xid_types_L305_fn [(CVal.ptr o_state)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c_clear_xid_types_L305_fn [(CVal.ptr o_state)] h).exc = (s_1.2).exc)))

theorem c_Modules__interpchannelsmodule_c_clear_xid_types_L305_thm : c_Modules__interpchannelsmodule_c_clear_xid_types_L305_spec := by unfold c_Modules__interpchannelsmodule_c_clear_xid_types_L305_spec c_Modules__interpchannelsmodule_c_clear_xid_types_L305_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:363-392` (`exceptions_init`). -/
def c_Modules__interpchannelsmodule_c_exceptions_init_L363_fn : CFunc :=
  { name := "exceptions_init"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 363
    lineEnd := 392
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "ChannelError") (.int 0))])) (.seq (.assignField (.var "state") "ChannelError" (.call "add_new_exception" [(.var "mod"), (.str "_interpchannels.ChannelError"), (.var "PyExc_RuntimeError")])) (.ifElse (.binop .eq (.field (.var "state") "ChannelError") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "ChannelNotFoundError") (.int 0))])) (.seq (.assignField (.var "state") "ChannelNotFoundError" (.call "add_new_exception" [(.var "mod"), (.str "_interpchannels.ChannelNotFoundError"), (.field (.var "state") "ChannelError")])) (.ifElse (.binop .eq (.field (.var "state") "ChannelNotFoundError") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "ChannelClosedError") (.int 0))])) (.seq (.assignField (.var "state") "ChannelClosedError" (.call "add_new_exception" [(.var "mod"), (.str "_interpchannels.ChannelClosedError"), (.field (.var "state") "ChannelError")])) (.ifElse (.binop .eq (.field (.var "state") "ChannelClosedError") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "ChannelEmptyError") (.int 0))])) (.seq (.assignField (.var "state") "ChannelEmptyError" (.call "add_new_exception" [(.var "mod"), (.str "_interpchannels.ChannelEmptyError"), (.field (.var "state") "ChannelError")])) (.ifElse (.binop .eq (.field (.var "state") "ChannelEmptyError") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "ChannelNotEmptyError") (.int 0))])) (.seq (.assignField (.var "state") "ChannelNotEmptyError" (.call "add_new_exception" [(.var "mod"), (.str "_interpchannels.ChannelNotEmptyError"), (.field (.var "state") "ChannelError")])) (.ifElse (.binop .eq (.field (.var "state") "ChannelNotEmptyError") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.ret (.int 0))))))))) }

def c_Modules__interpchannelsmodule_c_exceptions_init_L363_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_exceptions_init_L363_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "add_new_exception" [a_mod, (CVal.str "_interpchannels.ChannelError"), CVal.null] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "ChannelError" s_2.1) s_1.1 "ChannelError") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_exceptions_init_L363_fn [a_mod] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpchannelsmodule_c_exceptions_init_L363_thm : c_Modules__interpchannelsmodule_c_exceptions_init_L363_spec := by unfold c_Modules__interpchannelsmodule_c_exceptions_init_L363_spec c_Modules__interpchannelsmodule_c_exceptions_init_L363_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:395-442` (`handle_channel_error`). -/
def c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn : CFunc :=
  { name := "handle_channel_error"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 395
    lineEnd := 442
    params := ["err", "mod", "cid"]
    body := (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "err") (.int 0))])) (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 2))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ChannelNotFoundError"), (.str "channel %ld not found"), (.var "cid")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 3))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ChannelClosedError"), (.str "channel %ld is closed"), (.var "cid")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 10))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ChannelClosedError"), (.str "channel %ld has closed"), (.var "cid")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 4))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ChannelClosedError"), (.str "channel %ld is already closed"), (.var "cid")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 5))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ChannelEmptyError"), (.str "channel %ld is empty"), (.var "cid")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 6))) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ChannelNotEmptyError"), (.str "channel %ld may not be closed if not empty (try force=True)"), (.var "cid")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 8))) (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ChannelError"), (.str "can't initialize mutex for channel management")])) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 9))) (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ChannelError"), (.str "failed to get a channel ID")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])))))))))) (.ret (.int 1))))))) }

def c_Modules__interpchannelsmodule_c_handle_channel_error_L395_spec : Prop :=
  ∀ (h : CHeap) (a_err : CVal) (a_mod : CVal) (a_cid : CVal),
    (((evalBinOp .eq a_err (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn [a_err, a_mod, a_cid] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_err (CVal.int 0))).truthy = false → ((evalBinOp .eq a_err (evalUnOp .neg (CVal.int 2)))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn [a_err, a_mod, a_cid] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn [a_err, a_mod, a_cid] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_err (CVal.int 0))).truthy = false → ((evalBinOp .eq a_err (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .eq a_err (evalUnOp .neg (CVal.int 3)))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn [a_err, a_mod, a_cid] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn [a_err, a_mod, a_cid] h = (CVal.int 1)))

theorem c_Modules__interpchannelsmodule_c_handle_channel_error_L395_thm : c_Modules__interpchannelsmodule_c_handle_channel_error_L395_spec := by unfold c_Modules__interpchannelsmodule_c_handle_channel_error_L395_spec c_Modules__interpchannelsmodule_c_handle_channel_error_L395_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:754-784` (`_channelqueue_find`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_find_L754_fn (fuel : Nat) : CFunc :=
  { name := "_channelqueue_find"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 754
    lineEnd := 784
    params := ["queue", "itemid", "p_item", "p_prev"]
    body := (.seq (.assignLocal "prev" (.int 0)) (.seq (.assignLocal "item" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "queue") "first") (.int 0)) (.ifElse (.binop .eq (.call "_channelitem_ID" [(.field (.var "queue") "first")]) (.var "itemid")) (.assignLocal "item" (.field (.var "queue") "first")) (.seq (.assignLocal "prev" (.field (.var "queue") "first")) (.seq (.whileLoop fuel (.binop .ne (.field (.var "prev") "next") (.int 0)) (.seq (.ifElse (.binop .eq (.call "_channelitem_ID" [(.field (.var "prev") "next")]) (.var "itemid")) (.assignLocal "item" (.field (.var "prev") "next")) .nop) (.assignLocal "prev" (.field (.var "prev") "next")))) (.ifElse (.binop .eq (.var "item") (.int 0)) (.assignLocal "prev" (.int 0)) .nop)))) .nop) (.seq (.ifElse (.binop .ne (.var "p_item") (.int 0)) (.exprStmt (.var "item")) .nop) (.seq (.ifElse (.binop .ne (.var "p_prev") (.int 0)) (.exprStmt (.var "prev")) .nop) (.ret (.binop .ne (.var "item") (.int 0)))))))) }

def c_Modules__interpchannelsmodule_c__channelqueue_find_L754_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_queue : Nat) (a_itemid : CVal) (a_p_item : CVal) (a_p_prev : CVal),
    (let s_1 := defaultCEnv "_channelitem_ID" [(h.fields o_queue "first")] h; (((evalBinOp .ne (h.fields o_queue "first") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 a_itemid)).truthy = true → ((evalBinOp .ne a_p_item (CVal.int 0))).truthy = true → ((evalBinOp .ne a_p_prev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelqueue_find_L754_fn (fuel + 2)) [(CVal.ptr o_queue), a_itemid, a_p_item, a_p_prev] h = (evalBinOp .ne (s_1.2.fields o_queue "first") (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_channelitem_ID" [(h.fields o_queue "first")] h; (((evalBinOp .ne (h.fields o_queue "first") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 a_itemid)).truthy = true → ((evalBinOp .ne a_p_item (CVal.int 0))).truthy = true → ((evalBinOp .ne a_p_prev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelqueue_find_L754_fn (fuel + 2)) [(CVal.ptr o_queue), a_itemid, a_p_item, a_p_prev] h = (evalBinOp .ne (s_1.2.fields o_queue "first") (CVal.int 0)))))

theorem c_Modules__interpchannelsmodule_c__channelqueue_find_L754_thm : c_Modules__interpchannelsmodule_c__channelqueue_find_L754_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_find_L754_spec c_Modules__interpchannelsmodule_c__channelqueue_find_L754_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:787-817` (`_channelqueue_remove`). -/
def c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_fn : CFunc :=
  { name := "_channelqueue_remove"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 787
    lineEnd := 817
    params := ["queue", "itemid", "p_data", "p_waiting"]
    body := (.seq (.assignLocal "prev" (.int 0)) (.seq (.assignLocal "item" (.int 0)) (.seq (.callAssign "found" "_channelqueue_find" [(.var "queue"), (.var "itemid"), (.unop .addr (.var "item")), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.unop .not (.var "found")) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "item") "waiting") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "item") "waiting") "received"))])) (.seq (.ifElse (.binop .eq (.var "prev") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "queue") "first") (.var "item"))])) (.assignField (.var "queue") "first" (.field (.var "item") "next"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "queue") "first") (.var "item"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "prev") "next") (.var "item"))])) (.assignField (.var "prev") "next" (.field (.var "item") "next"))))) (.seq (.assignField (.var "item") "next" (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "queue") "last") (.var "item")) (.assignField (.var "queue") "last" (.var "prev")) .nop) (.seq (.assignField (.var "queue") "count" (.binop .sub (.field (.var "queue") "count") (.int 1))) (.exprStmt (.call "_channelitem_popped" [(.var "item"), (.var "p_data"), (.var "p_waiting"), (.unop .addr (.var "unboundop"))])))))))))))) }

def c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_itemid : CVal) (a_p_data : CVal) (a_p_waiting : CVal),
    (let s_1 := defaultCEnv "_channelqueue_find" [(CVal.ptr o_queue), a_itemid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_fn [(CVal.ptr o_queue), a_itemid, a_p_data, a_p_waiting] h = CVal.void)))

theorem c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_thm : c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_spec := by unfold c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_spec c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1027-1054` (`_channelends_release_interpreter`). -/
def c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_fn : CFunc :=
  { name := "_channelends_release_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1027
    lineEnd := 1054
    params := ["ends", "interpid", "which"]
    body := (.seq (.ifElse (.binop .ge (.var "which") (.int 0)) (.seq (.callAssign "end" "_channelend_find" [(.field (.var "ends") "send"), (.var "interpid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .eq (.var "end") (.int 0)) (.seq (.callAssign "end" "_channelends_add" [(.var "ends"), (.var "prev"), (.var "interpid"), (.int 1)]) (.ifElse (.binop .eq (.var "end") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.exprStmt (.call "_channelends_release_end" [(.var "ends"), (.var "end"), (.int 1)])))) .nop) (.seq (.ifElse (.binop .le (.var "which") (.int 0)) (.seq (.callAssign "end" "_channelend_find" [(.field (.var "ends") "recv"), (.var "interpid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .eq (.var "end") (.int 0)) (.seq (.callAssign "end" "_channelends_add" [(.var "ends"), (.var "prev"), (.var "interpid"), (.int 0)]) (.ifElse (.binop .eq (.var "end") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.exprStmt (.call "_channelends_release_end" [(.var "ends"), (.var "end"), (.int 0)])))) .nop) (.ret (.int 0)))) }

def c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_spec : Prop :=
  ∀ (h : CHeap) (o_ends : Nat) (a_interpid : CVal) (a_which : CVal),
    (let s_1 := defaultCEnv "_channelend_find" [(h.fields o_ends "send"), a_interpid, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_channelends_add" [(CVal.ptr o_ends), CVal.null, a_interpid, (CVal.int 1)] s_1.2; (((evalBinOp .ge a_which (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_fn [(CVal.ptr o_ends), a_interpid, a_which] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_channelend_find" [(h.fields o_ends "send"), a_interpid, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_channelends_add" [(CVal.ptr o_ends), CVal.null, a_interpid, (CVal.int 1)] s_1.2; (((evalBinOp .ge a_which (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .le a_which (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_fn [(CVal.ptr o_ends), a_interpid, a_which] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_thm : c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_spec c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1150-1174` (`_channel_add`). -/
def c_Modules__interpchannelsmodule_c__channel_add_L1150_fn : CFunc :=
  { name := "_channel_add"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1150
    lineEnd := 1174
    params := ["chan", "interpid", "data", "waiting", "unboundop"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.ifElse (.unop .not (.field (.var "chan") "open")) (.assignLocal "res" (.unop .neg (.int 3))) .nop) (.seq (.ifElse (.binop .ne (.call "_channelends_associate" [(.field (.var "chan") "ends"), (.var "interpid"), (.int 1)]) (.int 0)) (.assignLocal "res" (.unop .neg (.int 4))) .nop) (.seq (.ifElse (.binop .ne (.call "_channelqueue_put" [(.field (.var "chan") "queue"), (.var "interpid"), (.var "data"), (.var "waiting"), (.var "unboundop")]) (.int 0)) .nop .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.ret (.var "res"))))))))) }

def c_Modules__interpchannelsmodule_c__channel_add_L1150_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat) (a_interpid : CVal) (a_data : CVal) (a_waiting : CVal) (a_unboundop : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_associate" [(s_1.2.fields o_chan "ends"), a_interpid, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_channelqueue_put" [(s_2.2.fields o_chan "queue"), a_interpid, a_data, a_waiting, a_unboundop] s_2.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_add_L1150_fn [(CVal.ptr o_chan), a_interpid, a_data, a_waiting, a_unboundop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_associate" [(s_1.2.fields o_chan "ends"), a_interpid, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_channelqueue_put" [(s_2.2.fields o_chan "queue"), a_interpid, a_data, a_waiting, a_unboundop] s_2.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_add_L1150_fn [(CVal.ptr o_chan), a_interpid, a_data, a_waiting, a_unboundop] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channel_add_L1150_thm : c_Modules__interpchannelsmodule_c__channel_add_L1150_spec := by unfold c_Modules__interpchannelsmodule_c__channel_add_L1150_spec c_Modules__interpchannelsmodule_c__channel_add_L1150_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1177-1209` (`_channel_next`). -/
def c_Modules__interpchannelsmodule_c__channel_next_L1177_fn : CFunc :=
  { name := "_channel_next"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1177
    lineEnd := 1209
    params := ["chan", "interpid", "p_data", "p_waiting", "p_unboundop"]
    body := (.seq (.assignLocal "err" (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.ifElse (.unop .not (.field (.var "chan") "open")) (.assignLocal "err" (.unop .neg (.int 3))) .nop) (.seq (.ifElse (.binop .ne (.call "_channelends_associate" [(.field (.var "chan") "ends"), (.var "interpid"), (.int 0)]) (.int 0)) (.assignLocal "err" (.unop .neg (.int 4))) .nop) (.seq (.callAssign "empty" "_channelqueue_get" [(.field (.var "chan") "queue"), (.var "p_data"), (.var "p_waiting"), (.var "p_unboundop")]) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.var "empty") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "empty") (.unop .neg (.int 5)))])) (.seq (.ifElse (.binop .ne (.field (.var "chan") "closing") (.int 0)) (.assignField (.var "chan") "open" (.int 0)) .nop) (.assignLocal "err" (.unop .neg (.int 5))))) .nop) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.seq (.ifElse (.binop .eq (.field (.field (.var "chan") "queue") "count") (.int 0)) (.exprStmt (.call "_channel_finish_closing" [(.var "chan")])) .nop) (.ret (.var "err"))))))))))) }

def c_Modules__interpchannelsmodule_c__channel_next_L1177_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat) (a_interpid : CVal) (a_p_data : CVal) (a_p_waiting : CVal) (a_p_unboundop : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_associate" [(s_1.2.fields o_chan "ends"), a_interpid, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_channelqueue_get" [(s_2.2.fields o_chan "queue"), a_p_data, a_p_waiting, a_p_unboundop] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; let s_5 := defaultCEnv "PyThread_release_lock" [(s_4.2.fields o_chan "mutex")] s_4.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = false → ((evalBinOp .eq (fieldVal s_5.2 (s_5.2.fields o_chan "queue") "count") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_next_L1177_fn [(CVal.ptr o_chan), a_interpid, a_p_data, a_p_waiting, a_p_unboundop] h = (evalUnOp .neg (CVal.int 4)))))

theorem c_Modules__interpchannelsmodule_c__channel_next_L1177_thm : c_Modules__interpchannelsmodule_c__channel_next_L1177_spec := by unfold c_Modules__interpchannelsmodule_c__channel_next_L1177_spec c_Modules__interpchannelsmodule_c__channel_next_L1177_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1410-1444` (`_channels_lookup`). -/
def c_Modules__interpchannelsmodule_c__channels_lookup_L1410_fn : CFunc :=
  { name := "_channels_lookup"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1410
    lineEnd := 1444
    params := ["channels", "cid", "pmutex", "res"]
    body := (.seq (.assignLocal "err" (.unop .neg (.int 1))) (.seq (.assignLocal "chan" (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.ifElse (.binop .ne (.var "pmutex") (.int 0)) (.exprStmt (.int 0)) .nop) (.seq (.callAssign "ref" "_channelref_find" [(.field (.var "channels") "head"), (.var "cid"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.assignLocal "err" (.unop .neg (.int 2))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "ref") "chan") (.int 0)) (.unop .not (.field (.field (.var "ref") "chan") "open"))) (.assignLocal "err" (.unop .neg (.int 3))) .nop) (.seq (.ifElse (.binop .ne (.var "pmutex") (.int 0)) (.exprStmt (.field (.var "channels") "mutex")) .nop) (.seq (.assignLocal "chan" (.field (.var "ref") "chan")) (.seq (.assignLocal "err" (.int 0)) (.seq (.ifElse (.binop .or (.binop .eq (.var "pmutex") (.int 0)) (.binop .eq (.unop .deref (.var "pmutex")) (.int 0))) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) .nop) (.seq (.exprStmt (.var "chan")) (.ret (.var "err")))))))))))))) }

def c_Modules__interpchannelsmodule_c__channels_lookup_L1410_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_cid : CVal) (a_pmutex : CVal) (a_res : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (CVal.int 0)] s_1.2; (((evalBinOp .ne a_pmutex (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (fieldVal s_2.2 s_2.1 "chan") (CVal.int 0)) (evalUnOp .not (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "chan") "open")))).truthy = true → ((evalBinOp .ne a_pmutex (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_pmutex (CVal.int 0)) (evalBinOp .eq (evalUnOp .deref a_pmutex) (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_lookup_L1410_fn [(CVal.ptr o_channels), a_cid, a_pmutex, a_res] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channels_lookup_L1410_thm : c_Modules__interpchannelsmodule_c__channels_lookup_L1410_spec := by unfold c_Modules__interpchannelsmodule_c__channels_lookup_L1410_spec c_Modules__interpchannelsmodule_c__channels_lookup_L1410_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1479-1541` (`_channels_close`). -/
def c_Modules__interpchannelsmodule_c__channels_close_L1479_fn : CFunc :=
  { name := "_channels_close"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1479
    lineEnd := 1541
    params := ["channels", "cid", "pchan", "end", "force"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.ifElse (.binop .ne (.var "pchan") (.int 0)) (.exprStmt (.int 0)) .nop) (.seq (.callAssign "ref" "_channelref_find" [(.field (.var "channels") "head"), (.var "cid"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.assignLocal "res" (.unop .neg (.int 2))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "ref") "chan") (.int 0)) (.assignLocal "res" (.unop .neg (.int 3))) (.ifElse (.binop .and (.binop .and (.unop .not (.var "force")) (.binop .eq (.var "end") (.int 1))) (.binop .ne (.field (.field (.var "ref") "chan") "closing") (.int 0))) (.assignLocal "res" (.unop .neg (.int 3))) (.seq (.callAssign "err" "_channel_release_all" [(.field (.var "ref") "chan"), (.var "end"), (.var "force")]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ifElse (.binop .and (.binop .eq (.var "end") (.int 1)) (.binop .eq (.var "err") (.unop .neg (.int 6)))) (.seq (.ifElse (.binop .ne (.field (.field (.var "ref") "chan") "closing") (.int 0)) (.assignLocal "res" (.unop .neg (.int 3))) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "err" "_channel_set_closing" [(.var "ref"), (.field (.var "channels") "mutex")]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.assignLocal "res" (.var "err")) .nop) (.seq (.ifElse (.binop .ne (.var "pchan") (.int 0)) (.exprStmt (.field (.var "ref") "chan")) .nop) (.assignLocal "res" (.int 0))))))) (.assignLocal "res" (.var "err"))) .nop) (.seq (.ifElse (.binop .ne (.var "pchan") (.int 0)) (.exprStmt (.field (.var "ref") "chan")) (.exprStmt (.call "_channel_free" [(.field (.var "ref") "chan")]))) (.assignField (.var "ref") "chan" (.int 0))))))) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) (.ret (.var "res")))))))))) }

def c_Modules__interpchannelsmodule_c__channels_close_L1479_spec : Prop :=
  ∀ (h : CHeap) (o_channels : Nat) (a_cid : CVal) (a_pchan : CVal) (a_end : CVal) (a_force : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (CVal.int 0)] s_1.2; (((evalBinOp .ne a_pchan (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "chan") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_close_L1479_fn [(CVal.ptr o_channels), a_cid, a_pchan, a_end, a_force] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelref_find" [(s_1.2.fields o_channels "head"), a_cid, (CVal.int 0)] s_1.2; (((evalBinOp .ne a_pchan (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "chan") (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalUnOp .not a_force) (evalBinOp .eq a_end (CVal.int 1))) (evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "chan") "closing") (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channels_close_L1479_fn [(CVal.ptr o_channels), a_cid, a_pchan, a_end, a_force] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channels_close_L1479_thm : c_Modules__interpchannelsmodule_c__channels_close_L1479_spec := by unfold c_Modules__interpchannelsmodule_c__channels_close_L1479_spec c_Modules__interpchannelsmodule_c__channels_close_L1479_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1637-1661` (`_channels_list_all`). -/
def c_Modules__interpchannelsmodule_c__channels_list_all_L1637_fn (fuel : Nat) : CFunc :=
  { name := "_channels_list_all"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1637
    lineEnd := 1661
    params := ["channels", "count"]
    body := (.seq (.assignLocal "cids" (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.assignLocal "ids" (.ite (.binop .gt (.field (.var "channels") "numopen") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_struct_channel_id_and_info" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.field (.var "channels") "numopen") (.opaque "sizeof_struct_channel_id_and_info" []))]))) (.seq (.ifElse (.binop .eq (.var "ids") (.int 0)) .nop .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.seq (.assignLocal "ref" (.field (.var "channels") "head")) (.whileLoop fuel (.binop .ne (.var "ref") (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "ref") "chan") (.int 0)) (.assignIndex (.var "ids") (.binop .add (.var "i") (.int 1)) (.opaque "compound_lit" [])) .nop) (.assignLocal "ref" (.field (.var "ref") "next"))))) (.seq (.exprStmt (.var "i")) (.seq (.assignLocal "cids" (.var "ids")) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) (.ret (.var "cids"))))))))))) }

def c_Modules__interpchannelsmodule_c__channels_list_all_L1637_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_channels : Nat) (a_count : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_channels "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (s_1.2.fields o_channels "numopen") (CVal.opaque "sizeof_struct_channel_id_and_info" []))] s_1.2; (((evalBinOp .eq (if ((evalBinOp .gt (s_1.2.fields o_channels "numopen") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_channel_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne ((if ((evalBinOp .gt (s_1.2.fields o_channels "numopen") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_channel_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).2.fields o_channels "head") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channels_list_all_L1637_fn (fuel + 2)) [(CVal.ptr o_channels), a_count] h = (if ((evalBinOp .gt (s_1.2.fields o_channels "numopen") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_struct_channel_id_and_info" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1)))

theorem c_Modules__interpchannelsmodule_c__channels_list_all_L1637_thm : c_Modules__interpchannelsmodule_c__channels_list_all_L1637_spec := by unfold c_Modules__interpchannelsmodule_c__channels_list_all_L1637_spec c_Modules__interpchannelsmodule_c__channels_list_all_L1637_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1686-1709` (`_channel_set_closing`). -/
def c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_fn : CFunc :=
  { name := "_channel_set_closing"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1686
    lineEnd := 1709
    params := ["ref", "mutex"]
    body := (.seq (.assignLocal "chan" (.field (.var "ref") "chan")) (.seq (.ifElse (.binop .eq (.var "chan") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.ifElse (.binop .ne (.field (.var "chan") "closing") (.int 0)) (.assignLocal "res" (.unop .neg (.int 3))) .nop) (.seq (.assignField (.var "chan") "closing" (.call "PyMem_RawMalloc" [(.opaque "sizeof_struct__channel_closing" [])])) (.seq (.ifElse (.binop .eq (.field (.var "chan") "closing") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignField (.field (.var "chan") "closing") "ref" (.var "ref")) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.ret (.var "res")))))))))))) }

def c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_spec : Prop :=
  ∀ (h : CHeap) (o_ref : Nat) (a_mutex : CVal),
    (((evalBinOp .eq (h.fields o_ref "chan") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_fn [(CVal.ptr o_ref), a_mutex] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(fieldVal h (h.fields o_ref "chan") "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof_struct__channel_closing" [])] s_1.2; (((evalBinOp .eq (h.fields o_ref "chan") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_ref "chan") "closing") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 (h.fields o_ref "chan") "closing" s_2.1) (h.fields o_ref "chan") "closing") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_fn [(CVal.ptr o_ref), a_mutex] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_thm : c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_spec := by unfold c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_spec c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1777-1822` (`channel_send`). -/
def c_Modules__interpchannelsmodule_c_channel_send_L1777_fn : CFunc :=
  { name := "channel_send"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1777
    lineEnd := 1822
    params := ["channels", "cid", "obj", "waiting", "unboundop", "fallback"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.seq (.assignLocal "mutex" (.int 0)) (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.unop .addr (.var "mutex")), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "chan") (.int 0))])) (.seq (.ifElse (.binop .ne (.field (.var "chan") "closing") (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.ret (.unop .neg (.int 3)))) .nop) (.seq (.callAssign "data" "_PyXIData_New" []) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.call "_PyObject_GetXIData" [(.var "tstate"), (.var "obj"), (.var "fallback"), (.var "data")]) (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "data")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "res" "_channel_add" [(.var "chan"), (.var "interpid"), (.var "data"), (.var "waiting"), (.var "unboundop")]) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "_release_xid_data" [(.var "data"), (.int 0)])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "data")])) (.ret (.var "res")))) .nop) (.ret (.int 0))))))))))))))))) }

def c_Modules__interpchannelsmodule_c_channel_send_L1777_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_obj : CVal) (a_waiting : CVal) (a_unboundop : CVal) (a_fallback : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyInterpreterState_GetID" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_send_L1777_fn [a_channels, a_cid, a_obj, a_waiting, a_unboundop, a_fallback] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyInterpreterState_GetID" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (CVal.int 0) "closing") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_send_L1777_fn [a_channels, a_cid, a_obj, a_waiting, a_unboundop, a_fallback] h = (evalUnOp .neg (CVal.int 3)))))

theorem c_Modules__interpchannelsmodule_c_channel_send_L1777_thm : c_Modules__interpchannelsmodule_c_channel_send_L1777_spec := by unfold c_Modules__interpchannelsmodule_c_channel_send_L1777_spec c_Modules__interpchannelsmodule_c_channel_send_L1777_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1848-1897` (`channel_send_wait`). -/
def c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_fn : CFunc :=
  { name := "channel_send_wait"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1848
    lineEnd := 1897
    params := ["channels", "cid", "obj", "unboundop", "timeout", "fallback"]
    body := (.seq (.ifElse (.binop .lt (.call "_waiting_init" [(.unop .addr (.var "waiting"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "channel_send" [(.var "channels"), (.var "cid"), (.var "obj"), (.unop .addr (.var "waiting")), (.var "unboundop"), (.var "fallback")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "waiting") "status") (.int 0))])) .nop) (.seq (.ifElse (.binop .lt (.call "wait_for_lock" [(.field (.var "waiting") "mutex"), (.var "timeout")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "_waiting_finish_releasing" [(.unop .addr (.var "waiting"))])) (.seq (.exprStmt (.call "channel_clear_sent" [(.var "channels"), (.var "cid"), (.unop .addr (.var "waiting"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "waiting") "status") (.int 3))])) (.seq (.ifElse (.unop .not (.field (.var "waiting") "received")) (.assignLocal "res" (.unop .neg (.int 1))) .nop) (.exprStmt (.call "PyErr_Clear" []))))))) (.seq (.exprStmt (.call "_waiting_finish_releasing" [(.unop .addr (.var "waiting"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "waiting") "status") (.int 3))])) (.ifElse (.unop .not (.field (.var "waiting") "received")) (.assignLocal "res" (.unop .neg (.int 10))) .nop)))) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "_waiting_clear" [(.unop .addr (.var "waiting"))])) (.ret (.var "res")))))))) }

def c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_obj : CVal) (a_unboundop : CVal) (a_timeout : CVal) (a_fallback : CVal),
    (let s_1 := defaultCEnv "_waiting_init" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_fn [a_channels, a_cid, a_obj, a_unboundop, a_timeout, a_fallback] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_waiting_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "channel_send" [a_channels, a_cid, a_obj, (evalUnOp .addr CVal.null), a_unboundop, a_fallback] s_1.2; let s_3 := defaultCEnv "wait_for_lock" [(fieldVal s_2.2 CVal.null "mutex"), a_timeout] s_2.2; let s_4 := defaultCEnv "_waiting_finish_releasing" [(evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal s_4.2 CVal.null "received"))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_fn [a_channels, a_cid, a_obj, a_unboundop, a_timeout, a_fallback] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_thm : c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_spec := by unfold c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_spec c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1903-1973` (`channel_recv`). -/
def c_Modules__interpchannelsmodule_c_channel_recv_L1903_fn : CFunc :=
  { name := "channel_recv"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1903
    lineEnd := 1973
    params := ["channels", "cid", "res", "p_unboundop"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.callAssign "interp" "_get_current_interp" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.seq (.assignLocal "mutex" (.int 0)) (.seq (.assignLocal "chan" (.int 0)) (.seq (.callAssign "err" "_channels_lookup" [(.var "channels"), (.var "cid"), (.unop .addr (.var "mutex")), (.unop .addr (.var "chan"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "chan") (.int 0))])) (.seq (.assignLocal "data" (.int 0)) (.seq (.assignLocal "waiting" (.int 0)) (.seq (.callAssign "err" "_channel_next" [(.var "chan"), (.var "interpid"), (.unop .addr (.var "data")), (.unop .addr (.var "waiting")), (.var "p_unboundop")]) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "mutex")])) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.ret (.var "err")) (.ifElse (.binop .eq (.var "data") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.int 0)) (.ret (.int 0)))) .nop)) (.seq (.callAssign "obj" "_PyXIData_NewObject" [(.var "data")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "_release_xid_data" [(.var "data"), (.binop .bor (.int 1) (.int 2))])) (.seq (.ifElse (.binop .ne (.var "waiting") (.int 0)) (.exprStmt (.call "_waiting_release" [(.var "waiting"), (.int 0)])) .nop) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.callAssign "release_res" "_release_xid_data" [(.var "data"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "release_res") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.seq (.ifElse (.binop .ne (.var "waiting") (.int 0)) (.exprStmt (.call "_waiting_release" [(.var "waiting"), (.int 0)])) .nop) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.ifElse (.binop .ne (.var "waiting") (.int 0)) (.exprStmt (.call "_waiting_release" [(.var "waiting"), (.int 1)])) .nop) (.seq (.exprStmt (.var "obj")) (.ret (.int 0)))))))))))))))))))))) }

def c_Modules__interpchannelsmodule_c_channel_recv_L1903_spec : Prop :=
  ∀ (h : CHeap) (a_channels : CVal) (a_cid : CVal) (a_res : CVal) (a_p_unboundop : CVal),
    (let s_1 := defaultCEnv "_get_current_interp" [] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_recv_L1903_fn [a_channels, a_cid, a_res, a_p_unboundop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_interp" [] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_recv_L1903_fn [a_channels, a_cid, a_res, a_p_unboundop] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_get_current_interp" [] h; let s_2 := defaultCEnv "PyInterpreterState_GetID" [s_1.1] s_1.2; let s_3 := defaultCEnv "_channels_lookup" [a_channels, a_cid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channel_recv_L1903_fn [a_channels, a_cid, a_res, a_p_unboundop] h = s_3.1)))

theorem c_Modules__interpchannelsmodule_c_channel_recv_L1903_thm : c_Modules__interpchannelsmodule_c_channel_recv_L1903_spec := by unfold c_Modules__interpchannelsmodule_c_channel_recv_L1903_spec c_Modules__interpchannelsmodule_c_channel_recv_L1903_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2090-2201` (`_channel_get_info`). -/
def c_Modules__interpchannelsmodule_c__channel_get_info_L2090_fn (fuel : Nat) : CFunc :=
  { name := "_channel_get_info"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2090
    lineEnd := 2201
    params := ["channels", "cid", "info"]
    body := (.seq (.assignLocal "err" (.int 0)) (.seq (.exprStmt (.opaque "compound_lit" [])) (.seq (.callAssign "interp" "_get_current_interp" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "channels") "mutex"), (.int 1)])) (.seq (.callAssign "ref" "_channelref_find" [(.field (.var "channels") "head"), (.var "cid"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.assignLocal "err" (.unop .neg (.int 2))) .nop) (.seq (.assignLocal "chan" (.field (.var "ref") "chan")) (.seq (.ifElse (.binop .eq (.var "chan") (.int 0)) (.assignField (.field (.var "info") "status") "closed" (.int 1)) .nop) (.seq (.ifElse (.unop .not (.field (.var "chan") "open")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "chan") "queue") "count") (.int 0))])) (.assignField (.field (.var "info") "status") "closed" (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "chan") "closing") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.field (.var "chan") "queue") "count") (.int 0))])) (.assignField (.field (.var "info") "status") "closed" (.unop .neg (.int 1)))) (.assignField (.field (.var "info") "status") "closed" (.int 0))) (.seq (.assignField (.var "info") "count" (.field (.field (.var "chan") "queue") "count")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "info") "status") "cur") "send") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "info") "status") "cur") "recv") (.int 0))])) (.seq (.assignLocal "send" (.field (.field (.var "chan") "ends") "send")) (.seq (.whileLoop fuel (.binop .ne (.var "send") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "send") "interpid") (.var "interpid")) (.assignField (.field (.field (.var "info") "status") "cur") "send" (.ite (.field (.var "send") "open") (.int 1) (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.field (.var "send") "open") (.assignField (.field (.field (.var "info") "status") "all") "nsend_only" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nsend_only") (.int 1))) (.assignField (.field (.field (.var "info") "status") "all") "nsend_only_released" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nsend_only_released") (.int 1)))) (.assignLocal "send" (.field (.var "send") "next"))))) (.seq (.assignLocal "recv" (.field (.field (.var "chan") "ends") "recv")) (.seq (.whileLoop fuel (.binop .ne (.var "recv") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "recv") "interpid") (.var "interpid")) (.assignField (.field (.field (.var "info") "status") "cur") "recv" (.ite (.field (.var "recv") "open") (.int 1) (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "send" (.field (.field (.var "chan") "ends") "send")) (.seq (.whileLoop fuel (.binop .ne (.var "send") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "send") "interpid") (.field (.var "recv") "interpid")) .nop .nop) (.assignLocal "send" (.field (.var "send") "next")))) (.seq (.ifElse (.binop .eq (.var "send") (.int 0)) (.ifElse (.field (.var "recv") "open") (.assignField (.field (.field (.var "info") "status") "all") "nrecv_only" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nrecv_only") (.int 1))) (.assignField (.field (.field (.var "info") "status") "all") "nrecv_only_released" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nrecv_only_released") (.int 1)))) (.ifElse (.field (.var "recv") "open") (.ifElse (.field (.var "send") "open") (.seq (.assignField (.field (.field (.var "info") "status") "all") "nboth" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nboth") (.int 1))) (.assignField (.field (.field (.var "info") "status") "all") "nsend_only" (.binop .sub (.field (.field (.field (.var "info") "status") "all") "nsend_only") (.int 1)))) (.seq (.assignField (.field (.field (.var "info") "status") "all") "nboth_recv_released" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nboth_recv_released") (.int 1))) (.assignField (.field (.field (.var "info") "status") "all") "nsend_only_released" (.binop .sub (.field (.field (.field (.var "info") "status") "all") "nsend_only_released") (.int 1))))) (.ifElse (.field (.var "send") "open") (.seq (.assignField (.field (.field (.var "info") "status") "all") "nboth_send_released" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nboth_send_released") (.int 1))) (.assignField (.field (.field (.var "info") "status") "all") "nsend_only" (.binop .sub (.field (.field (.field (.var "info") "status") "all") "nsend_only") (.int 1)))) (.seq (.assignField (.field (.field (.var "info") "status") "all") "nboth_released" (.binop .add (.field (.field (.field (.var "info") "status") "all") "nboth_released") (.int 1))) (.assignField (.field (.field (.var "info") "status") "all") "nsend_only_released" (.binop .sub (.field (.field (.field (.var "info") "status") "all") "nsend_only_released") (.int 1))))))) (.assignLocal "recv" (.field (.var "recv") "next"))))))) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "channels") "mutex")])) (.ret (.var "err")))))))))))))))))))))) }

def c_Modules__interpchannelsmodule_c__channel_get_info_L2090_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_channels : Nat) (a_cid : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "_get_current_interp" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channel_get_info_L2090_fn (fuel + 2)) [(CVal.ptr o_channels), a_cid, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpchannelsmodule_c__channel_get_info_L2090_thm : c_Modules__interpchannelsmodule_c__channel_get_info_L2090_spec := by unfold c_Modules__interpchannelsmodule_c__channel_get_info_L2090_spec c_Modules__interpchannelsmodule_c__channel_get_info_L2090_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2245-2291` (`new_channel_info`). -/
def c_Modules__interpchannelsmodule_c_new_channel_info_L2245_fn : CFunc :=
  { name := "new_channel_info"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2245
    lineEnd := 2291
    params := ["mod", "info"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "ChannelInfoType") (.int 0))])) (.seq (.callAssign "self" "PyStructSequence_New" [(.field (.var "state") "ChannelInfoType")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.var "info") "status") "closed") (.int 0)) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.var "info") "status") "closed") (.unop .neg (.int 1))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.var "info") "status") "closed") (.int 1)) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.var "info") "count")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nsend_only")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nsend_only_released")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nrecv_only")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nrecv_only_released")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nboth")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nboth_released")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nboth_send_released")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.seq (.callAssign "obj" "PyLong_FromLongLong" [(.field (.field (.field (.var "info") "status") "all") "nboth_recv_released")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "self"))])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.var "obj")])))) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.field (.var "info") "status") "cur") "send") (.int 1)) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.field (.var "info") "status") "cur") "send") (.unop .neg (.int 1))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.field (.var "info") "status") "cur") "recv") (.int 1)) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "self"), (.binop .add (.var "pos") (.int 1)), (.call "__cwp_Py_NewRef" [(.ite (.binop .eq (.field (.field (.field (.var "info") "status") "cur") "recv") (.unop .neg (.int 1))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.var "self"))))))))))))))))))))))))) }

def c_Modules__interpchannelsmodule_c_new_channel_info_L2245_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_new_channel_info_L2245_fn [a_mod, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "PyStructSequence_New" [(fieldVal s_1.2 s_1.1 "ChannelInfoType")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_new_channel_info_L2245_fn [a_mod, (CVal.ptr o_info)] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_new_channel_info_L2245_thm : c_Modules__interpchannelsmodule_c_new_channel_info_L2245_spec := by unfold c_Modules__interpchannelsmodule_c_new_channel_info_L2245_spec c_Modules__interpchannelsmodule_c_new_channel_info_L2245_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2379-2431` (`_channelid_new`). -/
def c_Modules__interpchannelsmodule_c__channelid_new_L2379_fn : CFunc :=
  { name := "_channelid_new"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2379
    lineEnd := 2431
    params := ["mod", "cls", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "id"), (.str "send"), (.str "recv"), (.str "force")])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "mod"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "send" (.unop .neg (.int 1))) (.seq (.assignLocal "recv" (.unop .neg (.int 1))) (.seq (.assignLocal "force" (.int 0)) (.seq (.assignLocal "resolve" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&|$pppp:ChannelID.__new__"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "send"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.assignLocal "end" (.field (.var "cid_data") "end")) (.seq (.ifElse (.binop .and (.binop .eq (.var "send") (.int 0)) (.binop .eq (.var "recv") (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "'send' and 'recv' cannot both be False")])) (.ret (.int 0))) (.ifElse (.binop .eq (.var "send") (.int 1)) (.ifElse (.binop .or (.binop .eq (.var "recv") (.int 0)) (.binop .eq (.var "recv") (.unop .neg (.int 1)))) (.assignLocal "end" (.int 1)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "recv") (.int 1))])) (.assignLocal "end" (.int 0)))) (.ifElse (.binop .eq (.var "recv") (.int 1)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "send") (.int 0)) (.binop .eq (.var "send") (.unop .neg (.int 1))))])) (.assignLocal "end" (.unop .neg (.int 1)))) .nop))) (.seq (.assignLocal "cidobj" (.int 0)) (.seq (.callAssign "err" "newchannelid" [(.var "cls"), (.var "cid"), (.var "end"), (.call "_global_channels" []), (.var "force"), (.var "resolve"), (.unop .addr (.var "cidobj"))]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "mod"), (.var "cid")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "cidobj") (.int 0))])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cidobj") (.int 0))])) (.ret (.var "cidobj")))))))))))))))) }

def c_Modules__interpchannelsmodule_c__channelid_new_L2379_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_cls : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|$pppp:ChannelID.__new__"), (CVal.opaque "init_list" [(CVal.str "id"), (CVal.str "send"), (CVal.str "recv"), (CVal.str "force")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_mod, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelid_new_L2379_fn [a_mod, a_cls, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channelid_new_L2379_thm : c_Modules__interpchannelsmodule_c__channelid_new_L2379_spec := by unfold c_Modules__interpchannelsmodule_c__channelid_new_L2379_spec c_Modules__interpchannelsmodule_c__channelid_new_L2379_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2501-2561` (`channelid_richcompare`). -/
def c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_fn : CFunc :=
  { name := "channelid_richcompare"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2501
    lineEnd := 2561
    params := ["self", "other", "op"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3))) (.ret (.call "__cwp_Py_NotImplemented" [])) .nop) (.seq (.callAssign "mod" "get_module_from_type" [(.call "__cwp_Py_TYPE" [(.var "self")])]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "ChannelIDType")])) (.callAssign "res" "__cwp_Py_NewRef" [(.unop .addr (.var "_Py_NotImplementedStruct"))]) .nop) (.seq (.assignLocal "cidobj" (.var "self")) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "other"), (.field (.var "state") "ChannelIDType")]) (.seq (.assignLocal "othercidobj" (.var "other")) (.assignLocal "equal" (.binop .and (.binop .eq (.field (.var "cidobj") "end") (.field (.var "othercidobj") "end")) (.binop .eq (.field (.var "cidobj") "cid") (.field (.var "othercidobj") "cid"))))) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "other")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "othercid" "PyLong_AsLongLongAndOverflow" [(.var "other"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "othercid") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) .nop .nop) (.assignLocal "equal" (.binop .and (.binop .and (.unop .not (.var "overflow")) (.binop .ge (.var "othercid") (.int 0))) (.binop .eq (.field (.var "cidobj") "cid") (.var "othercid")))))) (.ifElse (.call "PyNumber_Check" [(.var "other")]) (.seq (.callAssign "pyid" "PyLong_FromLongLong" [(.field (.var "cidobj") "cid")]) (.seq (.ifElse (.binop .eq (.var "pyid") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyObject_RichCompare" [(.var "pyid"), (.var "other"), (.var "op")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pyid")]))))) (.callAssign "res" "__cwp_Py_NewRef" [(.unop .addr (.var "_Py_NotImplementedStruct"))])))) (.seq (.ifElse (.binop .or (.binop .and (.binop .eq (.var "op") (.int 2)) (.var "equal")) (.binop .and (.binop .eq (.var "op") (.int 3)) (.unop .not (.var "equal")))) (.callAssign "res" "__cwp_Py_NewRef" [(.unop .addr (.bool true))]) (.callAssign "res" "__cwp_Py_NewRef" [(.unop .addr (.bool false))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.var "res"))))))))))))) }

def c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_other : Nat) (a_op : CVal),
    (((evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_fn [(CVal.ptr o_self), (CVal.ptr o_other), a_op] h = (CVal.opaque "Py_NotImplemented" []))) ∧
    (let s_1 := defaultCEnv "get_module_from_type" [(h.fields o_self "__type__")] h; (((evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_fn [(CVal.ptr o_self), (CVal.ptr o_other), a_op] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_thm : c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_spec := by unfold c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_spec c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2587-2632` (`_channelid_from_xid`). -/
def c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_fn : CFunc :=
  { name := "_channelid_from_xid"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2587
    lineEnd := 2632
    params := ["data"]
    body := (.seq (.assignLocal "xid" (.field (.var "data") "data")) (.seq (.assignLocal "cidobj" (.int 0)) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "_interpchannels")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" [])))])) (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) .nop .nop) (.seq (.callAssign "err" "newchannelid" [(.field (.var "state") "ChannelIDType"), (.field (.var "xid") "cid"), (.field (.var "xid") "end"), (.call "_global_channels" []), (.int 0), (.int 0), (.unop .addr (.var "cidobj"))]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "cidobj") (.int 0))])) (.exprStmt (.call "handle_channel_error" [(.var "err"), (.var "mod"), (.field (.var "xid") "cid")]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cidobj") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "xid") "end") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.field (.var "xid") "resolve")) .nop .nop) (.seq (.callAssign "chan" "_channelobj_from_cidobj" [(.var "cidobj"), (.field (.var "xid") "end")]) (.seq (.ifElse (.binop .eq (.var "chan") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cidobj")])) (.seq (.assignLocal "cidobj" (.var "chan")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.var "cidobj"))))))))))))))))))) }

def c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_spec : Prop :=
  ∀ (h : CHeap) (o_data : Nat),
    (let s_1 := defaultCEnv "PyImport_ImportModule" [(CVal.str "_interpchannels")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModule" [(CVal.str "_interpchannels")] h; let s_2 := defaultCEnv "get_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "_global_channels" [] s_2.2; let s_4 := defaultCEnv "newchannelid" [(fieldVal s_2.2 s_2.1 "ChannelIDType"), (fieldVal s_2.2 (h.fields o_data "data") "cid"), (fieldVal s_2.2 (h.fields o_data "data") "end"), s_3.1, (CVal.int 0), (CVal.int 0), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "handle_channel_error" [s_4.1, s_1.1, (fieldVal s_4.2 (h.fields o_data "data") "cid")] s_4.2; let s_6 := defaultCEnv "_channelobj_from_cidobj" [(CVal.int 0), (fieldVal s_5.2 (h.fields o_data "data") "end")] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_5.2 (h.fields o_data "data") "end") (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal s_5.2 (h.fields o_data "data") "resolve"))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_fn [(CVal.ptr o_data)] h = s_6.1)))

theorem c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_thm : c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_spec := by unfold c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_spec c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2823-2856` (`set_channelend_types`). -/
def c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_fn : CFunc :=
  { name := "set_channelend_types"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2823
    lineEnd := 2856
    params := ["mod", "send", "recv"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "state") "send_channel_type") (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "send_channel_type")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "send_channel_type"))]))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "state") "recv_channel_type") (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "recv_channel_type")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "recv_channel_type"))]))) .nop) (.seq (.assignField (.var "state") "send_channel_type" (.call "__cwp_Py_NewRef" [(.var "send")])) (.seq (.assignField (.var "state") "recv_channel_type" (.call "__cwp_Py_NewRef" [(.var "recv")])) (.seq (.ifElse (.binop .lt (.call "ensure_xid_class" [(.var "send"), (.opaque "compound_lit" [])]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "send_channel_type"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "recv_channel_type"))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .lt (.call "ensure_xid_class" [(.var "recv"), (.opaque "compound_lit" [])]) (.int 0)) (.seq (.exprStmt (.call "clear_xid_class" [(.field (.var "state") "send_channel_type")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "send_channel_type"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "recv_channel_type"))])) (.ret (.unop .neg (.int 1)))))) .nop) (.ret (.int 0)))))))))) }

def c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (o_send : Nat) (o_recv : Nat),
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_fn [a_mod, (CVal.ptr o_send), (CVal.ptr o_recv)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state" [a_mod] h; let s_2 := defaultCEnv "clear_xid_class" [(fieldVal s_1.2 s_1.1 "send_channel_type")] s_1.2; let s_3 := defaultCEnv "ensure_xid_class" [(CVal.ptr o_send), (CVal.opaque "compound_lit" [])] (setFieldVal ((setFieldVal (s_2.2.incRef o_send) s_1.1 "send_channel_type" (CVal.ptr o_send)).incRef o_recv) s_1.1 "recv_channel_type" (CVal.ptr o_recv)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 s_1.1 "send_channel_type") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 s_1.1 "recv_channel_type") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_fn [a_mod, (CVal.ptr o_send), (CVal.ptr o_recv)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_thm : c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_spec := by unfold c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_spec c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:2925-2970` (`channelsmod_create`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_fn : CFunc :=
  { name := "channelsmod_create"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 2925
    lineEnd := 2970
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "unboundop"), (.str "fallback"), (.int 0)])) (.seq (.assignLocal "unboundarg" (.unop .neg (.int 1))) (.seq (.assignLocal "fallbackarg" (.unop .neg (.int 1))) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "|ii:create"), (.var "kwlist"), (.unop .addr (.var "unboundarg")), (.unop .addr (.var "fallbackarg"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "defaults" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "resolve_unboundop" [(.var "unboundarg"), (.int 3), (.unop .addr (.field (.var "defaults") "unboundop"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_fallback" [(.var "fallbackarg"), (.int 1), (.unop .addr (.field (.var "defaults") "fallback"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "cid" "channel_create" [(.unop .addr (.field (.var "_globals") "channels")), (.var "defaults")]) (.seq (.ifElse (.binop .lt (.var "cid") (.int 0)) (.seq (.exprStmt (.call "handle_channel_error" [(.var "cid"), (.var "self"), (.var "cid")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "cidobj" (.int 0)) (.seq (.callAssign "err" "newchannelid" [(.field (.var "state") "ChannelIDType"), (.var "cid"), (.int 0), (.unop .addr (.field (.var "_globals") "channels")), (.int 0), (.int 0), (.unop .addr (.var "cidobj"))]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "cidobj") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "channel_destroy" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid")])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cidobj") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "cidobj") "channels") (.int 0))])) (.ret (.var "cidobj")))))))))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "|ii:create"), (CVal.opaque "init_list" [(CVal.str "unboundop"), (CVal.str "fallback"), (CVal.int 0)]), (evalUnOp .addr (evalUnOp .neg (CVal.int 1))), (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "|ii:create"), (CVal.opaque "init_list" [(CVal.str "unboundop"), (CVal.str "fallback"), (CVal.int 0)]), (evalUnOp .addr (evalUnOp .neg (CVal.int 1))), (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; let s_2 := defaultCEnv "resolve_unboundop" [(evalUnOp .neg (CVal.int 1)), (CVal.int 3), (evalUnOp .addr (fieldVal s_1.2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "unboundop"))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_thm : c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_spec c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3005-3053` (`channelsmod_list_all`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_fn (fuel : Nat) : CFunc :=
  { name := "channelsmod_list_all"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3005
    lineEnd := 3053
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "count" (.int 0)) (.seq (.callAssign "cids" "_channels_list_all" [(.unop .addr (.field (.var "_globals") "channels")), (.unop .addr (.var "count"))]) (.seq (.ifElse (.binop .eq (.var "cids") (.int 0)) (.seq (.ifElse (.binop .eq (.var "count") (.int 0)) (.ret (.call "PyList_New" [(.int 0)])) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "ids" "PyList_New" [(.var "count")]) (.seq (.ifElse (.binop .eq (.var "ids") (.int 0)) .nop .nop) (.seq (.callAssign "state" "get_module_state" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ids")])) (.assignLocal "ids" (.int 0))) .nop) (.seq (.assignLocal "cur" (.var "cids")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.assignLocal "cidobj" (.int 0)) (.seq (.callAssign "err" "newchannelid" [(.field (.var "state") "ChannelIDType"), (.field (.var "cur") "id"), (.int 0), (.unop .addr (.field (.var "_globals") "channels")), (.int 0), (.int 0), (.unop .addr (.var "cidobj"))]) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.field (.var "cur") "id")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "cidobj") (.int 0))])) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "ids")), (.int 0)]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cidobj") (.int 0))])) (.seq (.callAssign "item" "Py_BuildValue" [(.str "Oii"), (.var "cidobj"), (.field (.field (.var "cur") "defaults") "unboundop"), (.field (.field (.var "cur") "defaults") "fallback")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cidobj")])) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "ids")), (.int 0)])) .nop) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "ids"), (.var "i"), (.var "item")]))))))))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "cids")])) (.ret (.var "ids")))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_channels_list_all" [(evalUnOp .addr (fieldVal h CVal.null "channels")), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_fn (fuel + 2)) [a_self, a__unused_ignored] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_channels_list_all" [(evalUnOp .addr (fieldVal h CVal.null "channels")), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "get_module_state" [a_self] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_fn (fuel + 2)) [a_self, a__unused_ignored] h = s_2.1)))

theorem c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_thm : c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_spec c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3061-3115` (`channelsmod_list_interpreters`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_fn (fuel : Nat) : CFunc :=
  { name := "channelsmod_list_interpreters"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3061
    lineEnd := 3115
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.str "send"), (.int 0)])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "send" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&$p:channel_list_interpreters"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "send"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.callAssign "ids" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "ids") (.int 0)) .nop .nop) (.seq (.callAssign "interp" "PyInterpreterState_Head" []) (.seq (.whileLoop fuel (.binop .ne (.var "interp") (.int 0)) (.seq (.callAssign "interpid" "PyInterpreterState_GetID" [(.var "interp")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "interpid") (.int 0))])) (.seq (.callAssign "res" "channel_is_associated" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.var "interpid"), (.var "send")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.exprStmt (.call "handle_channel_error" [(.var "res"), (.var "self"), (.var "cid")])) .nop) (.seq (.ifElse (.var "res") (.seq (.callAssign "interpid_obj" "_PyInterpreterState_GetIDObject" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.var "interpid_obj") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyList_Insert" [(.var "ids"), (.int 0), (.var "interpid_obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "interpid_obj")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))))) .nop) (.callAssign "interp" "PyInterpreterState_Next" [(.var "interp")]))))))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "ids"))])) (.ret (.var "ids")))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&$p:channel_list_interpreters"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_fn (fuel + 2)) [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&$p:channel_list_interpreters"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "send"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyInterpreterState_Head" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_fn (fuel + 2)) [a_self, a_args, a_kwds] h = s_2.1)))

theorem c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_thm : c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_spec c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-elementtree-c-elementtree-XMLParser-parse-whole-impl-L4080"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_XMLParser__parse_whole_impl"]
    statement := "_elementtree_XMLParser__parse_whole_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:4080-4160"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_spec
    thm := some ``c_Modules__elementtree_c__elementtree_XMLParser__parse_whole_impl_L4080_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-XMLParser-setevents-impl-L4172"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_XMLParser__setevents_impl"]
    statement := "_elementtree_XMLParser__setevents_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:4172-4277"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_spec
    thm := some ``c_Modules__elementtree_c__elementtree_XMLParser__setevents_impl_L4172_thm },
  { id := "c-wp-Modules-functoolsmodule-c-partial-call-L592"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["partial_call"]
    statement := "partial_call satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_functoolsmodule.c:592-675"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_partial_call_L592_spec
    thm := some ``c_Modules__functoolsmodule_c_partial_call_L592_thm },
  { id := "c-wp-Modules-functoolsmodule-c-functools-reduce-impl-L1088"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["_functools_reduce_impl"]
    statement := "_functools_reduce_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_functoolsmodule.c:1088-1155"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_spec
    thm := some ``c_Modules__functoolsmodule_c__functools_reduce_impl_L1088_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-release-xid-data-L109"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_release_xid_data"]
    statement := "_release_xid_data satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:109-137"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__release_xid_data_L109_spec
    thm := some ``c_Modules__interpchannelsmodule_c__release_xid_data_L109_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-traverse-module-state-L284"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["traverse_module_state"]
    statement := "traverse_module_state satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:284-302"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_traverse_module_state_L284_spec
    thm := some ``c_Modules__interpchannelsmodule_c_traverse_module_state_L284_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-clear-xid-types-L305"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["clear_xid_types"]
    statement := "clear_xid_types satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:305-322"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_clear_xid_types_L305_spec
    thm := some ``c_Modules__interpchannelsmodule_c_clear_xid_types_L305_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-exceptions-init-L363"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["exceptions_init"]
    statement := "exceptions_init satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:363-392"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_exceptions_init_L363_spec
    thm := some ``c_Modules__interpchannelsmodule_c_exceptions_init_L363_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-handle-channel-error-L395"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["handle_channel_error"]
    statement := "handle_channel_error satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:395-442"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_handle_channel_error_L395_spec
    thm := some ``c_Modules__interpchannelsmodule_c_handle_channel_error_L395_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-find-L754"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_find"]
    statement := "_channelqueue_find satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:754-784"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_find_L754_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_find_L754_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelqueue-remove-L787"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelqueue_remove"]
    statement := "_channelqueue_remove satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:787-817"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelqueue_remove_L787_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-release-interpreter-L1027"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_release_interpreter"]
    statement := "_channelends_release_interpreter satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1027-1054"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_release_interpreter_L1027_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-add-L1150"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_add"]
    statement := "_channel_add satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1150-1174"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_add_L1150_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_add_L1150_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-next-L1177"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_next"]
    statement := "_channel_next satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1177-1209"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_next_L1177_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_next_L1177_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-lookup-L1410"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_lookup"]
    statement := "_channels_lookup satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1410-1444"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_lookup_L1410_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_lookup_L1410_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-close-L1479"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_close"]
    statement := "_channels_close satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1479-1541"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_close_L1479_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_close_L1479_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channels-list-all-L1637"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channels_list_all"]
    statement := "_channels_list_all satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:1637-1661"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channels_list_all_L1637_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channels_list_all_L1637_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-set-closing-L1686"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_set_closing"]
    statement := "_channel_set_closing satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1686-1709"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_set_closing_L1686_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-send-L1777"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_send"]
    statement := "channel_send satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1777-1822"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_send_L1777_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_send_L1777_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-send-wait-L1848"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_send_wait"]
    statement := "channel_send_wait satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1848-1897"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_send_wait_L1848_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-recv-L1903"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channel_recv"]
    statement := "channel_recv satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1903-1973"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channel_recv_L1903_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channel_recv_L1903_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-get-info-L2090"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_get_info"]
    statement := "_channel_get_info satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_interpchannelsmodule.c:2090-2201"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_get_info_L2090_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_get_info_L2090_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-new-channel-info-L2245"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["new_channel_info"]
    statement := "new_channel_info satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2245-2291"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_new_channel_info_L2245_spec
    thm := some ``c_Modules__interpchannelsmodule_c_new_channel_info_L2245_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-new-L2379"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelid_new"]
    statement := "_channelid_new satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2379-2431"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelid_new_L2379_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelid_new_L2379_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-richcompare-L2501"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelid_richcompare"]
    statement := "channelid_richcompare satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2501-2561"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelid_richcompare_L2501_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelid-from-xid-L2587"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelid_from_xid"]
    statement := "_channelid_from_xid satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2587-2632"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelid_from_xid_L2587_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-set-channelend-types-L2823"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["set_channelend_types"]
    statement := "set_channelend_types satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2823-2856"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_spec
    thm := some ``c_Modules__interpchannelsmodule_c_set_channelend_types_L2823_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-create-L2925"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_create"]
    statement := "channelsmod_create satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:2925-2970"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_create_L2925_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-list-all-L3005"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_list_all"]
    statement := "channelsmod_list_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:3005-3053"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_list_all_L3005_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-list-interpreters-L3061"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_list_interpreters"]
    statement := "channelsmod_list_interpreters satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:3061-3115"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_list_interpreters_L3061_thm }
]

end PyLean.CWP.CWave29e
