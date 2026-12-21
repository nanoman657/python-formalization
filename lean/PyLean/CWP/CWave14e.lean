import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave14e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_pickle.c:1585-1599` (`_Unpickler_CopyLine`). -/
def c_Modules__pickle_c__Unpickler_CopyLine_L1585_fn : CFunc :=
  { name := "_Unpickler_CopyLine"
    pyFile := "Modules/_pickle.c"
    lineStart := 1585
    lineEnd := 1599
    params := ["self", "line", "len", "result"]
    body := (.seq (.callAssign "input_line" "PyMem_Realloc" [(.field (.var "self") "input_line"), (.binop .add (.var "len") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "input_line") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "input_line"), (.var "line"), (.var "len")])) (.seq (.assignIndex (.var "input_line") (.var "len") (.int 0)) (.seq (.assignField (.var "self") "input_line" (.var "input_line")) (.seq (.exprStmt (.field (.var "self") "input_line")) (.ret (.var "len")))))))) }

def c_Modules__pickle_c__Unpickler_CopyLine_L1585_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_line : CVal) (i_len : Int) (a_result : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_Realloc" [(h.fields o_self "input_line"), (evalBinOp .add (.int i_len) (.int 1))] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Unpickler_CopyLine_L1585_fn [(.ptr o_self), a_line, (.int i_len), a_result] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c__Unpickler_CopyLine_L1585_fn [(.ptr o_self), a_line, (.int i_len), a_result] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Realloc" [(h.fields o_self "input_line"), (evalBinOp .add (.int i_len) (.int 1))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__Unpickler_CopyLine_L1585_fn [(.ptr o_self), a_line, (.int i_len), a_result] h = (.int i_len)))

theorem c_Modules__pickle_c__Unpickler_CopyLine_L1585_thm : c_Modules__pickle_c__Unpickler_CopyLine_L1585_spec := by unfold c_Modules__pickle_c__Unpickler_CopyLine_L1585_spec c_Modules__pickle_c__Unpickler_CopyLine_L1585_fn; c_wp

/-- Mirror of `Modules/_pickle.c:6868-6874` (`load_appends`). -/
def c_Modules__pickle_c_load_appends_L6868_fn : CFunc :=
  { name := "load_appends"
    pyFile := "Modules/_pickle.c"
    lineStart := 6868
    lineEnd := 6874
    params := ["state", "self"]
    body := (.seq (.callAssign "i" "marker" [(.var "state"), (.var "self")]) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "do_append" [(.var "state"), (.var "self"), (.var "i")])))) }

def c_Modules__pickle_c_load_appends_L6868_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_self : CVal),
    (((evalBinOp .lt (defaultCEnv "marker" [a_state, a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_appends_L6868_fn [a_state, a_self] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "marker" [a_state, a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_appends_L6868_fn [a_state, a_self] h = (defaultCEnv "do_append" [a_state, a_self, (defaultCEnv "marker" [a_state, a_self] h).1] (defaultCEnv "marker" [a_state, a_self] h).2).1))

theorem c_Modules__pickle_c_load_appends_L6868_thm : c_Modules__pickle_c_load_appends_L6868_spec := by unfold c_Modules__pickle_c_load_appends_L6868_spec c_Modules__pickle_c_load_appends_L6868_fn; c_wp

/-- Mirror of `Modules/_pickle.c:7359-7368` (`_pickle_Unpickler_persistent_load_impl`). -/
def c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_fn : CFunc :=
  { name := "_pickle_Unpickler_persistent_load_impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 7359
    lineEnd := 7368
    params := ["self", "cls", "pid"]
    body := (.seq (.callAssign "st" "_Pickle_GetStateByClass" [(.var "cls")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "UnpicklingError"), (.str "A load persistent id instruction was encountered, but no persistent_load functio")])) (.ret (.int 0)))) }

def c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_pid : CVal),
    (callCFuncHeap c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_fn [a_self, a_cls, a_pid] h).exc.isSome = true ∧
    callCFuncRet c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_fn [a_self, a_cls, a_pid] h = (.int 0)

theorem c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_thm : c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_spec := by unfold c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_spec c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_fn; c_wp

/-- Mirror of `Modules/_pickle.c:7873-7877` (`Unpickler_get_memo`). -/
def c_Modules__pickle_c_Unpickler_get_memo_L7873_fn : CFunc :=
  { name := "Unpickler_get_memo"
    pyFile := "Modules/_pickle.c"
    lineStart := 7873
    lineEnd := 7877
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "UnpicklerMemoProxy_New" [(.var "self")]))) }

def c_Modules__pickle_c_Unpickler_get_memo_L7873_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules__pickle_c_Unpickler_get_memo_L7873_fn [a_op, a__unused_closure] h = (defaultCEnv "UnpicklerMemoProxy_New" [a_op] h).1

theorem c_Modules__pickle_c_Unpickler_get_memo_L7873_thm : c_Modules__pickle_c_Unpickler_get_memo_L7873_spec := by unfold c_Modules__pickle_c_Unpickler_get_memo_L7873_spec c_Modules__pickle_c_Unpickler_get_memo_L7873_fn; c_wp

/-- Mirror of `Modules/_pickle.c:7972-7984` (`Unpickler_setattr`). -/
def c_Modules__pickle_c_Unpickler_setattr_L7972_fn : CFunc :=
  { name := "Unpickler_setattr"
    pyFile := "Modules/_pickle.c"
    lineStart := 7972
    lineEnd := 7984
    params := ["self", "name", "value"]
    body := (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyUnicode_EqualToUTF8" [(.var "name"), (.str "persistent_load")])) (.seq (.assignLocal "obj" (.var "self")) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "value")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "obj") "persistent_load_attr")), (.var "value")])) (.ret (.int 0))))) .nop) (.ret (.call "PyObject_GenericSetAttr" [(.var "self"), (.var "name"), (.var "value")]))) }

def c_Modules__pickle_c_Unpickler_setattr_L7972_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_name : Nat) (o_value : Nat),
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(.ptr o_name), (.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).2).1)).truthy = true → (callCFuncRet c_Modules__pickle_c_Unpickler_setattr_L7972_fn [(.ptr o_self), (.ptr o_name), (.ptr o_value)] h = (.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).1 (defaultCEnv "PyUnicode_EqualToUTF8" [(.ptr o_name), (.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).2).1)).truthy = false → (callCFuncRet c_Modules__pickle_c_Unpickler_setattr_L7972_fn [(.ptr o_self), (.ptr o_name), (.ptr o_value)] h = (defaultCEnv "PyObject_GenericSetAttr" [(.ptr o_self), (.ptr o_name), (.ptr o_value)] (defaultCEnv "PyUnicode_EqualToUTF8" [(.ptr o_name), (.str "persistent_load")] (defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (.int 1) (.int 28))] h).2).2).1))

theorem c_Modules__pickle_c_Unpickler_setattr_L7972_thm : c_Modules__pickle_c_Unpickler_setattr_L7972_spec := by unfold c_Modules__pickle_c_Unpickler_setattr_L7972_spec c_Modules__pickle_c_Unpickler_setattr_L7972_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-pickle-c-Unpickler-CopyLine-L1585"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_CopyLine"]
    statement := "_Unpickler_CopyLine satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:1585-1599"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_CopyLine_L1585_spec
    thm := some ``c_Modules__pickle_c__Unpickler_CopyLine_L1585_thm },
  { id := "c-wp-Modules-pickle-c-load-appends-L6868"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_appends"]
    statement := "load_appends satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:6868-6874"
    status := .proven
    prop := ``c_Modules__pickle_c_load_appends_L6868_spec
    thm := some ``c_Modules__pickle_c_load_appends_L6868_thm },
  { id := "c-wp-Modules-pickle-c-pickle-Unpickler-persistent-load-impl-L7359"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_Unpickler_persistent_load_impl"]
    statement := "_pickle_Unpickler_persistent_load_impl satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_pickle.c:7359-7368"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_spec
    thm := some ``c_Modules__pickle_c__pickle_Unpickler_persistent_load_impl_L7359_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-get-memo-L7873"
    pyFile := "Modules/_pickle.c"
    pyFns := ["Unpickler_get_memo"]
    statement := "Unpickler_get_memo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:7873-7877"
    status := .proven
    prop := ``c_Modules__pickle_c_Unpickler_get_memo_L7873_spec
    thm := some ``c_Modules__pickle_c_Unpickler_get_memo_L7873_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-setattr-L7972"
    pyFile := "Modules/_pickle.c"
    pyFns := ["Unpickler_setattr"]
    statement := "Unpickler_setattr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:7972-7984"
    status := .proven
    prop := ``c_Modules__pickle_c_Unpickler_setattr_L7972_spec
    thm := some ``c_Modules__pickle_c_Unpickler_setattr_L7972_thm }
]

end PyLean.CWP.CWave14e
