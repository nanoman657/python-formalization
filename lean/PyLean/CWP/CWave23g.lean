import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_pickle.c:5262-5278` (`_pickle_PicklerMemoProxy___reduce___impl`). -/
def c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_fn : CFunc :=
  { name := "_pickle_PicklerMemoProxy___reduce___impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 5262
    lineEnd := 5278
    params := ["self"]
    body := (.seq (.callAssign "contents" "_pickle_PicklerMemoProxy_copy_impl" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "contents") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dict_args" "PyTuple_New" [(.int 1)]) (.seq (.ifElse (.binop .eq (.var "dict_args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "contents")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "dict_args"), (.int 0), (.var "contents")])) (.ret (.call "_PyTuple_FromPairSteal" [(.call "__cwp_Py_NewRef" [(.unop .addr (.var "PyDict_Type"))]), (.var "dict_args")]))))))) }

def c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_pickle_PicklerMemoProxy_copy_impl" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_pickle_PicklerMemoProxy_copy_impl" [a_self] h; let s_2 := defaultCEnv "PyTuple_New" [(CVal.int 1)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_pickle_PicklerMemoProxy_copy_impl" [a_self] h; let s_2 := defaultCEnv "PyTuple_New" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyTuple_FromPairSteal" [s_4.1, s_2.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_fn [a_self] h = s_5.1)))

theorem c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_thm : c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_spec := by unfold c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_spec c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:5737-5763` (`load_float`). -/
def c_Modules__pickle_c_load_float_L5737_fn : CFunc :=
  { name := "load_float"
    pyFile := "Modules/_pickle.c"
    lineStart := 5737
    lineEnd := 5763
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .lt (.call "_Unpickler_Readline" [(.var "state"), (.var "self"), (.unop .addr (.var "s"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.var "len") (.int 2)) (.ret (.call "bad_readline" [(.var "state")])) .nop) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "d" "PyOS_string_to_double" [(.var "s"), (.unop .addr (.var "endptr")), (.var "PyExc_OverflowError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "d") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.index (.var "endptr") (.int 0)) (.int 10)) (.binop .ne (.index (.var "endptr") (.int 0)) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "could not convert string to float")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "value" "PyFloat_FromDouble" [(.var "d")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "Pdata_push" [(.field (.var "self") "stack"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))) }

def c_Modules__pickle_c_load_float_L5737_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "_Unpickler_Readline" [a_state, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_float_L5737_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__pickle_c_load_float_L5737_thm : c_Modules__pickle_c_load_float_L5737_spec := by unfold c_Modules__pickle_c_load_float_L5737_spec c_Modules__pickle_c_load_float_L5737_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:5961-5980` (`load_next_buffer`). -/
def c_Modules__pickle_c_load_next_buffer_L5961_fn : CFunc :=
  { name := "load_next_buffer"
    pyFile := "Modules/_pickle.c"
    lineStart := 5961
    lineEnd := 5980
    params := ["st", "self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "buffers") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "UnpicklingError"), (.str "pickle stream refers to out-of-band data but no *buffers* argument was given")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "buf" "PyIter_Next" [(.field (.var "self") "buffers")]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "UnpicklingError"), (.str "not enough out-of-band buffers")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "Pdata_push" [(.field (.var "self") "stack"), (.var "buf")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Modules__pickle_c_load_next_buffer_L5961_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "buffers") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_self "buffers")] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq (h.fields o_self "buffers") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_self "buffers")] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq (h.fields o_self "buffers") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_self "buffers")] h; let s_2 := defaultCEnv "Pdata_push" [(s_1.2.fields o_self "stack"), s_1.1] s_1.2; (((evalBinOp .eq (h.fields o_self "buffers") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_self "buffers")] h; let s_2 := defaultCEnv "Pdata_push" [(s_1.2.fields o_self "stack"), s_1.1] s_1.2; (((evalBinOp .eq (h.fields o_self "buffers") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_next_buffer_L5961_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__pickle_c_load_next_buffer_L5961_thm : c_Modules__pickle_c_load_next_buffer_L5961_spec := by unfold c_Modules__pickle_c_load_next_buffer_L5961_spec c_Modules__pickle_c_load_next_buffer_L5961_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:7119-7140` (`load_reduce`). -/
def c_Modules__pickle_c_load_reduce_L7119_fn : CFunc :=
  { name := "load_reduce"
    pyFile := "Modules/_pickle.c"
    lineStart := 7119
    lineEnd := 7140
    params := ["state", "self"]
    body := (.seq (.assignLocal "callable" (.int 0)) (.seq (.assignLocal "argtup" (.int 0)) (.seq (.assignLocal "obj" (.int 0)) (.seq (.callAssign "argtup" "Pdata_pop" [(.var "state"), (.field (.var "self") "stack")]) (.seq (.ifElse (.binop .eq (.var "argtup") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "callable" "Pdata_pop" [(.var "state"), (.field (.var "self") "stack")]) (.seq (.ifElse (.var "callable") (.seq (.callAssign "obj" "PyObject_CallObject" [(.var "callable"), (.var "argtup")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "callable")]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "argtup")])) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "Pdata_push" [(.field (.var "self") "stack"), (.var "obj")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))) }

def c_Modules__pickle_c_load_reduce_L7119_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "Pdata_pop" [a_state, (h.fields o_self "stack")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_reduce_L7119_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_state, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "Pdata_pop" [a_state, (s_1.2.fields o_self "stack")] s_1.2; let s_3 := defaultCEnv "PyObject_CallObject" [s_2.1, s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_reduce_L7119_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_state, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "Pdata_pop" [a_state, (s_1.2.fields o_self "stack")] s_1.2; let s_3 := defaultCEnv "PyObject_CallObject" [s_2.1, s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_4.2; let s_6 := defaultCEnv "Pdata_push" [(s_5.2.fields o_self "stack"), s_3.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_reduce_L7119_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_state, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "Pdata_pop" [a_state, (s_1.2.fields o_self "stack")] s_1.2; let s_3 := defaultCEnv "PyObject_CallObject" [s_2.1, s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_4.2; let s_6 := defaultCEnv "Pdata_push" [(s_5.2.fields o_self "stack"), s_3.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_reduce_L7119_fn [a_state, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_state, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "Pdata_pop" [a_state, (s_1.2.fields o_self "stack")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_reduce_L7119_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__pickle_c_load_reduce_L7119_thm : c_Modules__pickle_c_load_reduce_L7119_spec := by unfold c_Modules__pickle_c_load_reduce_L7119_spec c_Modules__pickle_c_load_reduce_L7119_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:7384-7403` (`_pickle_Unpickler_load_impl`). -/
def c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn : CFunc :=
  { name := "_pickle_Unpickler_load_impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 7384
    lineEnd := 7403
    params := ["self", "cls"]
    body := (.seq (.callAssign "st" "_Pickle_GetStateByClass" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.field (.var "self") "read") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "st") "UnpicklingError"), (.str "Unpickler.__init__() was not called by %s.__init__()"), (.field (.call "__cwp_Py_TYPE" [(.var "self")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.seq (.ifElse (.field (.var "self") "running") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Unpickler object is already used")])) (.ret (.int 0))) .nop) (.assignField (.var "self") "running" (.int 1))) (.seq (.callAssign "res" "load" [(.var "st"), (.var "self")]) (.seq (.assignField (.var "self") "running" (.int 0)) (.ret (.var "res"))))))) }

def c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "_Pickle_GetStateByClass" [a_cls] h; (((evalBinOp .eq (s_1.2.fields o_self "read") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn [(CVal.ptr o_self), a_cls] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Pickle_GetStateByClass" [a_cls] h; (((evalBinOp .eq (s_1.2.fields o_self "read") (CVal.int 0))).truthy = false → ((s_1.2.fields o_self "running")).truthy = true → ((callCFuncHeap c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn [(CVal.ptr o_self), a_cls] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Pickle_GetStateByClass" [a_cls] h; let s_2 := defaultCEnv "load" [s_1.1, (CVal.ptr o_self)] (s_1.2.setField o_self "running" (CVal.int 1)); (((evalBinOp .eq (s_1.2.fields o_self "read") (CVal.int 0))).truthy = false → ((s_1.2.fields o_self "running")).truthy = false → (callCFuncRet c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn [(CVal.ptr o_self), a_cls] h = s_2.1)))

theorem c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_thm : c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_spec := by unfold c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_spec c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:7724-7738` (`_pickle_UnpicklerMemoProxy_clear_impl`). -/
def c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_fn : CFunc :=
  { name := "_pickle_UnpicklerMemoProxy_clear_impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 7724
    lineEnd := 7738
    params := ["self"]
    body := (.seq (.assignLocal "unpickler" (.field (.var "self") "unpickler")) (.seq (.callAssign "memo" "_Unpickler_NewMemo" [(.field (.var "unpickler") "memo_size")]) (.seq (.ifElse (.binop .eq (.var "memo") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "memo_dict" (.field (.var "unpickler") "memo_dict")) (.seq (.assignField (.var "unpickler") "memo_dict" (.int 0)) (.seq (.assignField (.var "unpickler") "memo_len" (.int 0)) (.seq (.exprStmt (.call "_Unpickler_MemoCleanup" [(.var "unpickler"), (.var "memo")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "memo_dict")])) (.ret (.call "__cwp_Py_None" [])))))))))) }

def c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Unpickler_NewMemo" [(fieldVal h (h.fields o_self "unpickler") "memo_size")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Unpickler_NewMemo" [(fieldVal h (h.fields o_self "unpickler") "memo_size")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_thm : c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_spec := by unfold c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_spec c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:7785-7801` (`_pickle_UnpicklerMemoProxy___reduce___impl`). -/
def c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_fn : CFunc :=
  { name := "_pickle_UnpicklerMemoProxy___reduce___impl"
    pyFile := "Modules/_pickle.c"
    lineStart := 7785
    lineEnd := 7801
    params := ["self"]
    body := (.seq (.callAssign "contents" "_pickle_UnpicklerMemoProxy_copy_impl" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "contents") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "constructor_args" "PyTuple_New" [(.int 1)]) (.seq (.ifElse (.binop .eq (.var "constructor_args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "contents")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "constructor_args"), (.int 0), (.var "contents")])) (.ret (.call "_PyTuple_FromPairSteal" [(.call "__cwp_Py_NewRef" [(.unop .addr (.var "PyDict_Type"))]), (.var "constructor_args")]))))))) }

def c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_pickle_UnpicklerMemoProxy_copy_impl" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_pickle_UnpicklerMemoProxy_copy_impl" [a_self] h; let s_2 := defaultCEnv "PyTuple_New" [(CVal.int 1)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_pickle_UnpicklerMemoProxy_copy_impl" [a_self] h; let s_2 := defaultCEnv "PyTuple_New" [(CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyTuple_FromPairSteal" [s_4.1, s_2.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_fn [a_self] h = s_5.1)))

theorem c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_thm : c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_spec := by unfold c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_spec c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:144-158` (`basicblock_next_instr`). -/
def c_Python_flowgraph_c_basicblock_next_instr_L144_fn : CFunc :=
  { name := "basicblock_next_instr"
    pyFile := "Python/flowgraph.c"
    lineStart := 144
    lineEnd := 158
    params := ["b"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "b") (.int 0))])) (.seq (.assignLocal "array" (.opaque "init_list" [(.field (.var "b") "b_instr"), (.field (.var "b") "b_ialloc"), (.opaque "sizeof_cfg_instr" []), (.int 16)])) (.seq (.ifElse (.binop .eq (.call "_Py_CArray_EnsureCapacity" [(.unop .addr (.var "array")), (.binop .add (.field (.var "b") "b_iused") (.int 1))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "b") "b_instr" (.field (.var "array") "array")) (.seq (.assignField (.var "b") "b_ialloc" (.field (.var "array") "allocated_entries")) (.ret (.binop .add (.field (.var "b") "b_iused") (.int 1)))))))) }

def c_Python_flowgraph_c_basicblock_next_instr_L144_spec : Prop :=
  ∀ (h : CHeap) (o_b : Nat),
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)])), (evalBinOp .add (h.fields o_b "b_iused") (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_next_instr_L144_fn [(CVal.ptr o_b)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)])), (evalBinOp .add (h.fields o_b "b_iused") (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_basicblock_next_instr_L144_fn [(CVal.ptr o_b)] h).fields o_b "b_instr" = (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)]) "array") ∧ (callCFuncHeap c_Python_flowgraph_c_basicblock_next_instr_L144_fn [(CVal.ptr o_b)] h).fields o_b "b_ialloc" = (fieldVal (s_1.2.setField o_b "b_instr" (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)]) "array")) (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)]) "allocated_entries") ∧ (∀ f' : String, f' ≠ "b_ialloc" → f' ≠ "b_instr" → (callCFuncHeap c_Python_flowgraph_c_basicblock_next_instr_L144_fn [(CVal.ptr o_b)] h).fields o_b f' = h.fields o_b f') ∧ callCFuncRet c_Python_flowgraph_c_basicblock_next_instr_L144_fn [(CVal.ptr o_b)] h = (evalBinOp .add (((s_1.2.setField o_b "b_instr" (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)]) "array")).setField o_b "b_ialloc" (fieldVal (s_1.2.setField o_b "b_instr" (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)]) "array")) (CVal.opaque "init_list" [(h.fields o_b "b_instr"), (h.fields o_b "b_ialloc"), (CVal.opaque "sizeof_cfg_instr" []), (CVal.int 16)]) "allocated_entries")).fields o_b "b_iused") (CVal.int 1)))))

theorem c_Python_flowgraph_c_basicblock_next_instr_L144_thm : c_Python_flowgraph_c_basicblock_next_instr_L144_spec := by unfold c_Python_flowgraph_c_basicblock_next_instr_L144_spec c_Python_flowgraph_c_basicblock_next_instr_L144_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:190-211` (`basicblock_addop`). -/
def c_Python_flowgraph_c_basicblock_addop_L190_fn : CFunc :=
  { name := "basicblock_addop"
    pyFile := "Python/flowgraph.c"
    lineStart := 190
    lineEnd := 211
    params := ["b", "opcode", "oparg", "loc", "except"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .le (.var "opcode") (.int 254))) (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 261)) (.binop .eq (.var "opcode") (.int 266))) (.binop .eq (.var "opcode") (.int 256))) (.binop .eq (.var "opcode") (.int 257))) (.binop .eq (.var "opcode") (.int 260))) (.binop .eq (.var "opcode") (.int 258))) (.binop .eq (.var "opcode") (.int 259))) (.binop .eq (.var "opcode") (.int 264))) (.binop .eq (.var "opcode") (.int 263))) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 262))) (.int 0)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 76)) (.binop .eq (.var "opcode") (.int 74))) (.binop .eq (.var "opcode") (.int 75))))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 1)) (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 264)) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 263))))) (.binop .eq (.var "oparg") (.int 0)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "oparg")) (.binop .lt (.var "oparg") (.binop .shl (.int 1) (.int 30))))])) (.seq (.callAssign "off" "basicblock_next_instr" [(.var "b")]) (.seq (.ifElse (.binop .lt (.var "off") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "i" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "off")))) (.seq (.assignField (.var "i") "i_opcode" (.var "opcode")) (.seq (.assignField (.var "i") "i_oparg" (.var "oparg")) (.seq (.assignField (.var "i") "i_loc" (.var "loc")) (.seq (.assignField (.var "i") "i_except" (.var "except")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "i") "i_target") (.int 0))])) (.ret (.int 0)))))))))))))) }

def c_Python_flowgraph_c_basicblock_addop_L190_spec : Prop :=
  ∀ (h : CHeap) (o_b : Nat) (i_opcode : Int) (a_oparg : CVal) (a_loc : CVal) (a_except : CVal),
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_b)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_addop_L190_fn [(CVal.ptr o_b), (CVal.int i_opcode), a_oparg, a_loc, a_except] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_b)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_basicblock_addop_L190_fn [(CVal.ptr o_b), (CVal.int i_opcode), a_oparg, a_loc, a_except] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_basicblock_addop_L190_thm : c_Python_flowgraph_c_basicblock_addop_L190_spec := by unfold c_Python_flowgraph_c_basicblock_addop_L190_spec c_Python_flowgraph_c_basicblock_addop_L190_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:214-228` (`basicblock_add_jump`). -/
def c_Python_flowgraph_c_basicblock_add_jump_L214_fn : CFunc :=
  { name := "basicblock_add_jump"
    pyFile := "Python/flowgraph.c"
    lineStart := 214
    lineEnd := 228
    params := ["b", "opcode", "target", "loc", "except"]
    body := (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.seq (.ifElse (.binop .and (.var "last") (.call "is_jump" [(.var "last")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "basicblock_addop" [(.var "b"), (.var "opcode"), (.field (.field (.var "target") "b_label") "id"), (.var "loc"), (.var "except")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.var "last") (.binop .eq (.field (.var "last") "i_opcode") (.var "opcode")))])) (.seq (.assignField (.var "last") "i_target" (.var "target")) (.ret (.int 0)))))))) }

def c_Python_flowgraph_c_basicblock_add_jump_L214_spec : Prop :=
  ∀ (h : CHeap) (a_b : CVal) (a_opcode : CVal) (o_target : Nat) (a_loc : CVal) (a_except : CVal),
    (let s_1 := defaultCEnv "basicblock_last_instr" [a_b] h; let s_2 := defaultCEnv "is_jump" [s_1.1] s_1.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_add_jump_L214_fn [a_b, a_opcode, (CVal.ptr o_target), a_loc, a_except] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_last_instr" [a_b] h; let s_2 := defaultCEnv "is_jump" [s_1.1] s_1.2; let s_3 := defaultCEnv "basicblock_addop" [a_b, a_opcode, (fieldVal s_2.2 (s_2.2.fields o_target "b_label") "id"), a_loc, a_except] s_2.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_add_jump_L214_fn [a_b, a_opcode, (CVal.ptr o_target), a_loc, a_except] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_last_instr" [a_b] h; let s_2 := defaultCEnv "is_jump" [s_1.1] s_1.2; let s_3 := defaultCEnv "basicblock_addop" [a_b, a_opcode, (fieldVal s_2.2 (s_2.2.fields o_target "b_label") "id"), a_loc, a_except] s_2.2; (((evalBinOp .and s_1.1 s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_flowgraph_c_basicblock_add_jump_L214_fn [a_b, a_opcode, (CVal.ptr o_target), a_loc, a_except] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_basicblock_add_jump_L214_thm : c_Python_flowgraph_c_basicblock_add_jump_L214_spec := by unfold c_Python_flowgraph_c_basicblock_add_jump_L214_spec c_Python_flowgraph_c_basicblock_add_jump_L214_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:231-241` (`basicblock_append_instructions`). -/
def c_Python_flowgraph_c_basicblock_append_instructions_L231_fn (fuel : Nat) : CFunc :=
  { name := "basicblock_append_instructions"
    pyFile := "Python/flowgraph.c"
    lineStart := 231
    lineEnd := 241
    params := ["to", "from"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "from") "b_iused")) (.seq (.seq (.callAssign "n" "basicblock_next_instr" [(.var "to")]) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignIndex (.field (.var "to") "b_instr") (.var "n") (.index (.field (.var "from") "b_instr") (.var "i"))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_flowgraph_c_basicblock_append_instructions_L231_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_to : Nat) (o_from : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_from "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_append_instructions_L231_fn (fuel + 2)) [(CVal.ptr o_to), (CVal.ptr o_from)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_to)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_from "b_iused"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_basicblock_append_instructions_L231_fn (fuel + 2)) [(CVal.ptr o_to), (CVal.ptr o_from)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_to)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_from "b_iused"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((setIndexVal s_1.2 (s_1.2.fields o_to "b_instr") s_1.1 (indexVal s_1.2 (s_1.2.fields o_from "b_instr") (CVal.int 0))).fields o_from "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_append_instructions_L231_fn (fuel + 2)) [(CVal.ptr o_to), (CVal.ptr o_from)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_basicblock_append_instructions_L231_thm : c_Python_flowgraph_c_basicblock_append_instructions_L231_spec := by unfold c_Python_flowgraph_c_basicblock_append_instructions_L231_spec c_Python_flowgraph_c_basicblock_append_instructions_L231_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:244-249` (`basicblock_nofallthrough`). -/
def c_Python_flowgraph_c_basicblock_nofallthrough_L244_fn : CFunc :=
  { name := "basicblock_nofallthrough"
    pyFile := "Python/flowgraph.c"
    lineStart := 244
    lineEnd := 249
    params := ["b"]
    body := (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.ret (.binop .and (.var "last") (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 33)) (.binop .eq (.field (.var "last") "i_opcode") (.int 103))) (.binop .eq (.field (.var "last") "i_opcode") (.int 104))) (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 257)) (.binop .eq (.field (.var "last") "i_opcode") (.int 260))) (.binop .eq (.field (.var "last") "i_opcode") (.int 76))) (.binop .eq (.field (.var "last") "i_opcode") (.int 74))) (.binop .eq (.field (.var "last") "i_opcode") (.int 75))))))) }

def c_Python_flowgraph_c_basicblock_nofallthrough_L244_spec : Prop :=
  ∀ (h : CHeap) (a_b : CVal),
    (let s_1 := defaultCEnv "basicblock_last_instr" [a_b] h; (callCFuncRet c_Python_flowgraph_c_basicblock_nofallthrough_L244_fn [a_b] h = (evalBinOp .and s_1.1 (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 33)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 103))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 104))) (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 257)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 260))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 76))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 74))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 75)))))))

theorem c_Python_flowgraph_c_basicblock_nofallthrough_L244_thm : c_Python_flowgraph_c_basicblock_nofallthrough_L244_spec := by unfold c_Python_flowgraph_c_basicblock_nofallthrough_L244_spec c_Python_flowgraph_c_basicblock_nofallthrough_L244_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:272-279` (`basicblock_insert_instruction`). -/
def c_Python_flowgraph_c_basicblock_insert_instruction_L272_fn (fuel : Nat) : CFunc :=
  { name := "basicblock_insert_instruction"
    pyFile := "Python/flowgraph.c"
    lineStart := 272
    lineEnd := 279
    params := ["block", "pos", "instr"]
    body := (.seq (.ifElse (.binop .eq (.call "basicblock_next_instr" [(.var "block")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.binop .sub (.field (.var "block") "b_iused") (.int 1))) (.whileLoop fuel (.binop .gt (.var "i") (.var "pos")) (.seq (.assignIndex (.field (.var "block") "b_instr") (.var "i") (.index (.field (.var "block") "b_instr") (.binop .sub (.var "i") (.int 1)))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.seq (.assignIndex (.field (.var "block") "b_instr") (.var "pos") (.unop .deref (.var "instr"))) (.ret (.int 0))))) }

def c_Python_flowgraph_c_basicblock_insert_instruction_L272_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_block : Nat) (i_pos : Int) (a_instr : CVal),
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_block)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_basicblock_insert_instruction_L272_fn (fuel + 2)) [(CVal.ptr o_block), (CVal.int i_pos), a_instr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_block)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (s_1.2.fields o_block "b_iused") (CVal.int 1)) (CVal.int i_pos))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_insert_instruction_L272_fn (fuel + 2)) [(CVal.ptr o_block), (CVal.int i_pos), a_instr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "basicblock_next_instr" [(CVal.ptr o_block)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (s_1.2.fields o_block "b_iused") (CVal.int 1)) (CVal.int i_pos))).truthy = true → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub (s_1.2.fields o_block "b_iused") (CVal.int 1)) (CVal.int 1)) (CVal.int i_pos))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_insert_instruction_L272_fn (fuel + 2)) [(CVal.ptr o_block), (CVal.int i_pos), a_instr] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_basicblock_insert_instruction_L272_thm : c_Python_flowgraph_c_basicblock_insert_instruction_L272_spec := by unfold c_Python_flowgraph_c_basicblock_insert_instruction_L272_spec c_Python_flowgraph_c_basicblock_insert_instruction_L272_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:360-367` (`basicblock_has_eval_break`). -/
def c_Python_flowgraph_c_basicblock_has_eval_break_L360_fn (fuel : Nat) : CFunc :=
  { name := "basicblock_has_eval_break"
    pyFile := "Python/flowgraph.c"
    lineStart := 360
    lineEnd := 367
    params := ["b"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.ifElse (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.index (.field (.var "b") "b_instr") (.var "i")) "i_opcode")) "flags") (.int 64)) (.ret (.int 1)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_flowgraph_c_basicblock_has_eval_break_L360_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_b : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_b "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_has_eval_break_L360_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_b "b_iused"))).truthy = true → ((evalBinOp .band (fieldVal h (indexVal h CVal.null (fieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int 0)) "i_opcode")) "flags") (CVal.int 64))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_basicblock_has_eval_break_L360_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_b "b_iused"))).truthy = true → ((evalBinOp .band (fieldVal h (indexVal h CVal.null (fieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int 0)) "i_opcode")) "flags") (CVal.int 64))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_b "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_has_eval_break_L360_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_basicblock_has_eval_break_L360_thm : c_Python_flowgraph_c_basicblock_has_eval_break_L360_spec := by unfold c_Python_flowgraph_c_basicblock_has_eval_break_L360_spec c_Python_flowgraph_c_basicblock_has_eval_break_L360_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:370-387` (`cfg_builder_current_block_is_terminated`). -/
def c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_fn : CFunc :=
  { name := "cfg_builder_current_block_is_terminated"
    pyFile := "Python/flowgraph.c"
    lineStart := 370
    lineEnd := 387
    params := ["g"]
    body := (.seq (.callAssign "last" "basicblock_last_instr" [(.field (.var "g") "g_curblock")]) (.seq (.ifElse (.binop .and (.var "last") (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "last") "i_opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 33)) (.binop .eq (.field (.var "last") "i_opcode") (.int 103))) (.binop .eq (.field (.var "last") "i_opcode") (.int 104))))) (.ret (.int 1)) .nop) (.seq (.ifElse (.unop .not (.binop .eq (.field (.field (.var "g") "g_current_label") "id") (.field (.opaque "compound_lit" []) "id"))) (.ifElse (.binop .or (.var "last") (.unop .not (.binop .eq (.field (.field (.field (.var "g") "g_curblock") "b_label") "id") (.field (.opaque "compound_lit" []) "id")))) (.ret (.int 1)) (.seq (.assignField (.field (.var "g") "g_curblock") "b_label" (.field (.var "g") "g_current_label")) (.assignField (.var "g") "g_current_label" (.opaque "compound_lit" [])))) .nop) (.ret (.int 0))))) }

def c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (let s_1 := defaultCEnv "basicblock_last_instr" [(h.fields o_g "g_curblock")] h; (((evalBinOp .and s_1.1 (evalBinOp .or (evalBinOp .band (fieldVal s_1.2 (indexVal s_1.2 CVal.null (fieldVal s_1.2 s_1.1 "i_opcode")) "flags") (CVal.int 8)) (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 33)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 103))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 104)))))).truthy = true → (callCFuncRet c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_fn [(CVal.ptr o_g)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "basicblock_last_instr" [(h.fields o_g "g_curblock")] h; (((evalBinOp .and s_1.1 (evalBinOp .or (evalBinOp .band (fieldVal s_1.2 (indexVal s_1.2 CVal.null (fieldVal s_1.2 s_1.1 "i_opcode")) "flags") (CVal.int 8)) (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 33)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 103))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 104)))))).truthy = false → ((evalUnOp .not (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_g "g_current_label") "id") (fieldVal s_1.2 (CVal.opaque "compound_lit" []) "id")))).truthy = true → ((evalBinOp .or s_1.1 (evalUnOp .not (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_g "g_curblock") "b_label") "id") (fieldVal s_1.2 (CVal.opaque "compound_lit" []) "id"))))).truthy = true → (callCFuncRet c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_fn [(CVal.ptr o_g)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "basicblock_last_instr" [(h.fields o_g "g_curblock")] h; (((evalBinOp .and s_1.1 (evalBinOp .or (evalBinOp .band (fieldVal s_1.2 (indexVal s_1.2 CVal.null (fieldVal s_1.2 s_1.1 "i_opcode")) "flags") (CVal.int 8)) (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 33)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 103))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 104)))))).truthy = false → ((evalUnOp .not (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_g "g_current_label") "id") (fieldVal s_1.2 (CVal.opaque "compound_lit" []) "id")))).truthy = true → ((evalBinOp .or s_1.1 (evalUnOp .not (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_g "g_curblock") "b_label") "id") (fieldVal s_1.2 (CVal.opaque "compound_lit" []) "id"))))).truthy = false → (callCFuncRet c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_fn [(CVal.ptr o_g)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "basicblock_last_instr" [(h.fields o_g "g_curblock")] h; (((evalBinOp .and s_1.1 (evalBinOp .or (evalBinOp .band (fieldVal s_1.2 (indexVal s_1.2 CVal.null (fieldVal s_1.2 s_1.1 "i_opcode")) "flags") (CVal.int 8)) (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 33)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 103))) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "i_opcode") (CVal.int 104)))))).truthy = false → ((evalUnOp .not (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_g "g_current_label") "id") (fieldVal s_1.2 (CVal.opaque "compound_lit" []) "id")))).truthy = false → (callCFuncRet c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_fn [(CVal.ptr o_g)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_thm : c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_spec := by unfold c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_spec c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:636-645` (`get_max_label`). -/
def c_Python_flowgraph_c_get_max_label_L636_fn (fuel : Nat) : CFunc :=
  { name := "get_max_label"
    pyFile := "Python/flowgraph.c"
    lineStart := 636
    lineEnd := 645
    params := ["entryblock"]
    body := (.seq (.assignLocal "lbl" (.unop .neg (.int 1))) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.ifElse (.binop .gt (.field (.field (.var "b") "b_label") "id") (.var "lbl")) (.assignLocal "lbl" (.field (.field (.var "b") "b_label") "id")) .nop) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.var "lbl")))) }

def c_Python_flowgraph_c_get_max_label_L636_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_get_max_label_L636_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .gt (fieldVal h (h.fields o_entryblock "b_label") "id") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .ne (h.fields o_entryblock "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_get_max_label_L636_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (fieldVal h (h.fields o_entryblock "b_label") "id"))) ∧
    (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .gt (fieldVal h (h.fields o_entryblock "b_label") "id") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne (h.fields o_entryblock "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_get_max_label_L636_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_flowgraph_c_get_max_label_L636_thm : c_Python_flowgraph_c_get_max_label_L636_spec := by unfold c_Python_flowgraph_c_get_max_label_L636_spec c_Python_flowgraph_c_get_max_label_L636_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:649-679` (`translate_jump_labels_to_targets`). -/
def c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_fn (fuel : Nat) : CFunc :=
  { name := "translate_jump_labels_to_targets"
    pyFile := "Python/flowgraph.c"
    lineStart := 649
    lineEnd := 679
    params := ["entryblock"]
    body := (.seq (.callAssign "max_label" "get_max_label" [(.var "entryblock")]) (.seq (.assignLocal "mapsize" (.binop .mul (.opaque "sizeof_basicblock__" []) (.binop .add (.var "max_label") (.int 1)))) (.seq (.callAssign "label2block" "PyMem_Malloc" [(.var "mapsize")]) (.seq (.ifElse (.unop .not (.var "label2block")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "memset" [(.var "label2block"), (.int 0), (.var "mapsize")])) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.ifElse (.binop .ge (.field (.field (.var "b") "b_label") "id") (.int 0)) (.assignIndex (.var "label2block") (.field (.field (.var "b") "b_label") "id") (.var "b")) .nop) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "instr") "i_target") (.int 0))])) (.ifElse (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 264)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 265))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 263)))) (.seq (.assignLocal "lbl" (.field (.var "instr") "i_oparg")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "lbl") (.int 0)) (.binop .le (.var "lbl") (.var "max_label")))])) (.seq (.assignField (.var "instr") "i_target" (.index (.var "label2block") (.var "lbl"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "instr") "i_target") (.int 0))])) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "instr") "i_target") "b_label") "id") (.var "lbl"))])))))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "label2block")])) (.ret (.int 0)))))))))) }

def c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (let s_1 := defaultCEnv "get_max_label" [(CVal.ptr o_entryblock)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.opaque "sizeof_basicblock__" []) (evalBinOp .add s_1.1 (CVal.int 1)))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_max_label" [(CVal.ptr o_entryblock)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.opaque "sizeof_basicblock__" []) (evalBinOp .add s_1.1 (CVal.int 1)))] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_thm : c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_spec := by unfold c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_spec c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:682-697` (`mark_except_handlers`). -/
def c_Python_flowgraph_c_mark_except_handlers_L682_fn (fuel : Nat) : CFunc :=
  { name := "mark_except_handlers"
    pyFile := "Python/flowgraph.c"
    lineStart := 682
    lineEnd := 697
    params := ["entryblock"]
    body := (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "b") "b_except_handler"))])) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.ifElse (.call "is_block_push" [(.var "instr")]) (.assignField (.field (.var "instr") "i_target") "b_except_handler" (.int 1)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.int 0)))) }

def c_Python_flowgraph_c_mark_except_handlers_L682_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_mark_except_handlers_L682_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_mark_except_handlers_L682_thm : c_Python_flowgraph_c_mark_except_handlers_L682_spec := by unfold c_Python_flowgraph_c_mark_except_handlers_L682_spec c_Python_flowgraph_c_mark_except_handlers_L682_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:754-765` (`make_cfg_traversal_stack`). -/
def c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel : Nat) : CFunc :=
  { name := "make_cfg_traversal_stack"
    pyFile := "Python/flowgraph.c"
    lineStart := 754
    lineEnd := 765
    params := ["entryblock"]
    body := (.seq (.assignLocal "nblocks" (.int 0)) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignField (.var "b") "b_visited" (.int 0)) (.assignLocal "nblocks" (.binop .add (.var "nblocks") (.int 1)))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.callAssign "stack" "PyMem_Malloc" [(.binop .mul (.opaque "sizeof_basicblock__" []) (.var "nblocks"))]) (.seq (.ifElse (.unop .not (.var "stack")) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.ret (.var "stack")))))) }

def c_Python_flowgraph_c_make_cfg_traversal_stack_L754_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.opaque "sizeof_basicblock__" []) (CVal.int 0))] h; (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.opaque "sizeof_basicblock__" []) (CVal.int 0))] h; (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet (c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.opaque "sizeof_basicblock__" []) (evalBinOp .add (CVal.int 0) (CVal.int 1)))] (h.setField o_entryblock "b_visited" (CVal.int 0)); (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .ne ((h.setField o_entryblock "b_visited" (CVal.int 0)).fields o_entryblock "b_next") (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (CVal.opaque "sizeof_basicblock__" []) (evalBinOp .add (CVal.int 0) (CVal.int 1)))] (h.setField o_entryblock "b_visited" (CVal.int 0)); (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .ne ((h.setField o_entryblock "b_visited" (CVal.int 0)).fields o_entryblock "b_next") (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet (c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = s_1.1)))

theorem c_Python_flowgraph_c_make_cfg_traversal_stack_L754_thm : c_Python_flowgraph_c_make_cfg_traversal_stack_L754_spec := by unfold c_Python_flowgraph_c_make_cfg_traversal_stack_L754_spec c_Python_flowgraph_c_make_cfg_traversal_stack_L754_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:781-802` (`get_stack_effects`). -/
def c_Python_flowgraph_c_get_stack_effects_L781_fn : CFunc :=
  { name := "get_stack_effects"
    pyFile := "Python/flowgraph.c"
    lineStart := 781
    lineEnd := 802
    params := ["opcode", "oparg", "jump", "effects"]
    body := (.seq (.ifElse (.binop .lt (.var "opcode") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .le (.var "opcode") (.int 254)) (.binop .ne (.index (.var "_PyOpcode_Deopt") (.var "opcode")) (.var "opcode"))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "popped" "_PyOpcode_num_popped" [(.var "opcode"), (.var "oparg")]) (.seq (.callAssign "pushed" "_PyOpcode_num_pushed" [(.var "opcode"), (.var "oparg")]) (.seq (.ifElse (.binop .or (.binop .lt (.var "popped") (.int 0)) (.binop .lt (.var "pushed") (.int 0))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 264)) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 263))) (.unop .not (.var "jump"))) (.seq (.assignField (.var "effects") "net" (.int 0)) (.ret (.int 0))) .nop) (.seq (.assignField (.var "effects") "net" (.binop .sub (.var "pushed") (.var "popped"))) (.ret (.int 0))))))))) }

def c_Python_flowgraph_c_get_stack_effects_L781_spec : Prop :=
  ∀ (h : CHeap) (i_opcode : Int) (a_oparg : CVal) (a_jump : CVal) (o_effects : Nat),
    (((evalBinOp .lt (CVal.int i_opcode) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_get_stack_effects_L781_fn [(CVal.int i_opcode), a_oparg, a_jump, (CVal.ptr o_effects)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int i_opcode) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .le (CVal.int i_opcode) (CVal.int 254)) (evalBinOp .ne (indexVal h CVal.null (CVal.int i_opcode)) (CVal.int i_opcode)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_get_stack_effects_L781_fn [(CVal.int i_opcode), a_oparg, a_jump, (CVal.ptr o_effects)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyOpcode_num_popped" [(CVal.int i_opcode), a_oparg] h; let s_2 := defaultCEnv "_PyOpcode_num_pushed" [(CVal.int i_opcode), a_oparg] s_1.2; (((evalBinOp .lt (CVal.int i_opcode) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .le (CVal.int i_opcode) (CVal.int 254)) (evalBinOp .ne (indexVal h CVal.null (CVal.int i_opcode)) (CVal.int i_opcode)))).truthy = false → ((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_get_stack_effects_L781_fn [(CVal.int i_opcode), a_oparg, a_jump, (CVal.ptr o_effects)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyOpcode_num_popped" [(CVal.int i_opcode), a_oparg] h; let s_2 := defaultCEnv "_PyOpcode_num_pushed" [(CVal.int i_opcode), a_oparg] s_1.2; (((evalBinOp .lt (CVal.int i_opcode) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .le (CVal.int i_opcode) (CVal.int 254)) (evalBinOp .ne (indexVal h CVal.null (CVal.int i_opcode)) (CVal.int i_opcode)))).truthy = false → ((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.int i_opcode) (CVal.int 264)) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 265))) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 263))) (evalUnOp .not a_jump))).truthy = true → (callCFuncRet c_Python_flowgraph_c_get_stack_effects_L781_fn [(CVal.int i_opcode), a_oparg, a_jump, (CVal.ptr o_effects)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyOpcode_num_popped" [(CVal.int i_opcode), a_oparg] h; let s_2 := defaultCEnv "_PyOpcode_num_pushed" [(CVal.int i_opcode), a_oparg] s_1.2; (((evalBinOp .lt (CVal.int i_opcode) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .le (CVal.int i_opcode) (CVal.int 254)) (evalBinOp .ne (indexVal h CVal.null (CVal.int i_opcode)) (CVal.int i_opcode)))).truthy = false → ((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.int i_opcode) (CVal.int 264)) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 265))) (evalBinOp .eq (CVal.int i_opcode) (CVal.int 263))) (evalUnOp .not a_jump))).truthy = false → (callCFuncRet c_Python_flowgraph_c_get_stack_effects_L781_fn [(CVal.int i_opcode), a_oparg, a_jump, (CVal.ptr o_effects)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_get_stack_effects_L781_thm : c_Python_flowgraph_c_get_stack_effects_L781_spec := by unfold c_Python_flowgraph_c_get_stack_effects_L781_spec c_Python_flowgraph_c_get_stack_effects_L781_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1122-1130` (`remove_redundant_nops`). -/
def c_Python_flowgraph_c_remove_redundant_nops_L1122_fn (fuel : Nat) : CFunc :=
  { name := "remove_redundant_nops"
    pyFile := "Python/flowgraph.c"
    lineStart := 1122
    lineEnd := 1130
    params := ["g"]
    body := (.seq (.assignLocal "changes" (.int 0)) (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.callAssign "change" "basicblock_remove_redundant_nops" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "change") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "changes" (.binop .add (.var "changes") (.var "change"))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.var "changes")))) }

def c_Python_flowgraph_c_remove_redundant_nops_L1122_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_L1122_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "basicblock_remove_redundant_nops" [(h.fields o_g "g_entryblock")] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_L1122_fn (fuel + 2)) [(CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_remove_redundant_nops" [(h.fields o_g "g_entryblock")] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_L1122_fn (fuel + 2)) [(CVal.ptr o_g)] h = (evalBinOp .add (CVal.int 0) s_1.1))))

theorem c_Python_flowgraph_c_remove_redundant_nops_L1122_thm : c_Python_flowgraph_c_remove_redundant_nops_L1122_spec := by unfold c_Python_flowgraph_c_remove_redundant_nops_L1122_spec c_Python_flowgraph_c_remove_redundant_nops_L1122_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1179-1210` (`remove_redundant_jumps`). -/
def c_Python_flowgraph_c_remove_redundant_jumps_L1179_fn (fuel : Nat) : CFunc :=
  { name := "remove_redundant_jumps"
    pyFile := "Python/flowgraph.c"
    lineStart := 1179
    lineEnd := 1210
    params := ["g"]
    body := (.seq (.assignLocal "changes" (.int 0)) (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "last") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 76)) (.binop .eq (.field (.var "last") "i_opcode") (.int 74))) (.binop .eq (.field (.var "last") "i_opcode") (.int 75))))])) (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 257)) (.binop .eq (.field (.var "last") "i_opcode") (.int 260))) (.binop .eq (.field (.var "last") "i_opcode") (.int 76))) (.binop .eq (.field (.var "last") "i_opcode") (.int 74))) (.binop .eq (.field (.var "last") "i_opcode") (.int 75))) (.seq (.callAssign "jump_target" "next_nonempty_block" [(.field (.var "last") "i_target")]) (.seq (.ifElse (.binop .eq (.var "jump_target") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "jump with NULL target")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "next" "next_nonempty_block" [(.field (.var "b") "b_next")]) (.ifElse (.binop .eq (.var "jump_target") (.var "next")) (.seq (.assignLocal "changes" (.binop .add (.var "changes") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "last")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0)))))) .nop)))) .nop)))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.var "changes")))) }

def c_Python_flowgraph_c_remove_redundant_jumps_L1179_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_jumps_L1179_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_remove_redundant_jumps_L1179_thm : c_Python_flowgraph_c_remove_redundant_jumps_L1179_spec := by unfold c_Python_flowgraph_c_remove_redundant_jumps_L1179_spec c_Python_flowgraph_c_remove_redundant_jumps_L1179_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1213-1220` (`basicblock_has_no_lineno`). -/
def c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_fn (fuel : Nat) : CFunc :=
  { name := "basicblock_has_no_lineno"
    pyFile := "Python/flowgraph.c"
    lineStart := 1213
    lineEnd := 1220
    params := ["b"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.ifElse (.binop .ge (.field (.field (.index (.field (.var "b") "b_instr") (.var "i")) "i_loc") "lineno") (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_b : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_b "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_b "b_iused"))).truthy = true → ((evalBinOp .ge (fieldVal h (fieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int 0)) "i_loc") "lineno") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_b "b_iused"))).truthy = true → ((evalBinOp .ge (fieldVal h (fieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int 0)) "i_loc") "lineno") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_b "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.int 1)))

theorem c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_thm : c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_spec := by unfold c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_spec c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:406-421` (`cfg_builder_check`). -/
def c_Python_flowgraph_c_cfg_builder_check_L406_fn (fuel : Nat) : CFunc :=
  { name := "cfg_builder_check"
    pyFile := "Python/flowgraph.c"
    lineStart := 406
    lineEnd := 421
    params := ["g"]
    body := (.seq (.seq (.assignLocal "block" (.field (.var "g") "g_block_list")) (.whileLoop fuel (.binop .ne (.var "block") (.int 0)) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyMem_IsPtrFreed" [(.var "block")]))])) (.ifElse (.binop .ne (.field (.var "block") "b_instr") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "block") "b_ialloc") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "block") "b_iused") (.int 0))])) (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "block") "b_ialloc") (.field (.var "block") "b_iused"))])))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "block") "b_iused") (.int 0))])) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "block") "b_ialloc") (.int 0))]))))) (.assignLocal "block" (.field (.var "block") "b_list"))))) (.ret (.int 1))) }

def c_Python_flowgraph_c_cfg_builder_check_L406_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_cfg_builder_check_L406_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_PyMem_IsPtrFreed" [(h.fields o_g "g_block_list")] h; (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_g "g_block_list") "b_instr") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_g "g_block_list") "b_list") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_cfg_builder_check_L406_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyMem_IsPtrFreed" [(h.fields o_g "g_block_list")] h; (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_g "g_block_list") "b_instr") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_g "g_block_list") "b_list") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_cfg_builder_check_L406_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 1))))

theorem c_Python_flowgraph_c_cfg_builder_check_L406_thm : c_Python_flowgraph_c_cfg_builder_check_L406_spec := by unfold c_Python_flowgraph_c_cfg_builder_check_L406_spec c_Python_flowgraph_c_cfg_builder_check_L406_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:454-470` (`_PyCfgBuilder_Free`). -/
def c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel : Nat) : CFunc :=
  { name := "_PyCfgBuilder_Free"
    pyFile := "Python/flowgraph.c"
    lineStart := 454
    lineEnd := 470
    params := ["g"]
    body := (.seq (.ifElse (.binop .eq (.var "g") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "cfg_builder_check" [(.var "g")])])) (.seq (.assignLocal "b" (.field (.var "g") "g_block_list")) (.seq (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.ifElse (.field (.var "b") "b_instr") (.exprStmt (.call "PyMem_Free" [(.field (.var "b") "b_instr")])) .nop) (.seq (.assignLocal "next" (.field (.var "b") "b_list")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "b")])) (.assignLocal "b" (.var "next")))))) (.exprStmt (.call "PyMem_Free" [(.var "g")])))))) }

def c_Python_flowgraph_c__PyCfgBuilder_Free_L454_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .eq (CVal.ptr o_g) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "cfg_builder_check" [(CVal.ptr o_g)] h; (((evalBinOp .eq (CVal.ptr o_g) (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_g "g_block_list") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "cfg_builder_check" [(CVal.ptr o_g)] h; (((evalBinOp .eq (CVal.ptr o_g) (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_g "g_block_list") (CVal.int 0))).truthy = true → ((fieldVal s_1.2 (s_1.2.fields o_g "g_block_list") "b_instr")).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_g "g_block_list") "b_list") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "cfg_builder_check" [(CVal.ptr o_g)] h; (((evalBinOp .eq (CVal.ptr o_g) (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_g "g_block_list") (CVal.int 0))).truthy = true → ((fieldVal s_1.2 (s_1.2.fields o_g "g_block_list") "b_instr")).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_g "g_block_list") "b_list") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn (fuel + 2)) [(CVal.ptr o_g)] h).exc = (s_1.2).exc)))

theorem c_Python_flowgraph_c__PyCfgBuilder_Free_L454_thm : c_Python_flowgraph_c__PyCfgBuilder_Free_L454_spec := by unfold c_Python_flowgraph_c__PyCfgBuilder_Free_L454_spec c_Python_flowgraph_c__PyCfgBuilder_Free_L454_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:473-484` (`_PyCfgBuilder_CheckSize`). -/
def c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel : Nat) : CFunc :=
  { name := "_PyCfgBuilder_CheckSize"
    pyFile := "Python/flowgraph.c"
    lineStart := 473
    lineEnd := 484
    params := ["g"]
    body := (.seq (.assignLocal "nblocks" (.int 0)) (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_block_list")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.assignLocal "nblocks" (.binop .add (.var "nblocks") (.int 1))) (.assignLocal "b" (.field (.var "b") "b_list"))))) (.seq (.ifElse (.binop .gt (.var "nblocks") (.binop .div (.int 18446744073709551615) (.opaque "sizeof_basicblock__" []))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = false → ((evalBinOp .gt (CVal.int 0) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_basicblock__" [])))).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel + 2)) [(CVal.ptr o_g)] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel + 2)) [(CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = false → ((evalBinOp .gt (CVal.int 0) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_basicblock__" [])))).truthy = false → (callCFuncRet (c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal h (h.fields o_g "g_block_list") "b_list") (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_basicblock__" [])))).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel + 2)) [(CVal.ptr o_g)] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel + 2)) [(CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_g "g_block_list") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal h (h.fields o_g "g_block_list") "b_list") (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (CVal.int 18446744073709551615) (CVal.opaque "sizeof_basicblock__" [])))).truthy = false → (callCFuncRet (c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_thm : c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_spec := by unfold c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_spec c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:502-508` (`next_nonempty_block`). -/
def c_Python_flowgraph_c_next_nonempty_block_L502_fn (fuel : Nat) : CFunc :=
  { name := "next_nonempty_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 502
    lineEnd := 508
    params := ["b"]
    body := (.seq (.whileLoop fuel (.binop .and (.var "b") (.binop .eq (.field (.var "b") "b_iused") (.int 0))) (.assignLocal "b" (.field (.var "b") "b_next"))) (.ret (.var "b"))) }

def c_Python_flowgraph_c_next_nonempty_block_L502_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_b : Nat),
    (((evalBinOp .and (CVal.ptr o_b) (evalBinOp .eq (h.fields o_b "b_iused") (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_next_nonempty_block_L502_fn (fuel + 2)) [(CVal.ptr o_b)] h = (CVal.ptr o_b))) ∧
    (((evalBinOp .and (CVal.ptr o_b) (evalBinOp .eq (h.fields o_b "b_iused") (CVal.int 0)))).truthy = true → ((evalBinOp .and (h.fields o_b "b_next") (evalBinOp .eq (fieldVal h (h.fields o_b "b_next") "b_iused") (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_next_nonempty_block_L502_fn (fuel + 2)) [(CVal.ptr o_b)] h = (h.fields o_b "b_next")))

theorem c_Python_flowgraph_c_next_nonempty_block_L502_thm : c_Python_flowgraph_c_next_nonempty_block_L502_spec := by unfold c_Python_flowgraph_c_next_nonempty_block_L502_spec c_Python_flowgraph_c_next_nonempty_block_L502_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:524-542` (`no_redundant_jumps`). -/
def c_Python_flowgraph_c_no_redundant_jumps_L524_fn (fuel : Nat) : CFunc :=
  { name := "no_redundant_jumps"
    pyFile := "Python/flowgraph.c"
    lineStart := 524
    lineEnd := 542
    params := ["g"]
    body := (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.ifElse (.binop .ne (.var "last") (.int 0)) (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 257)) (.binop .eq (.field (.var "last") "i_opcode") (.int 260))) (.binop .eq (.field (.var "last") "i_opcode") (.int 76))) (.binop .eq (.field (.var "last") "i_opcode") (.int 74))) (.binop .eq (.field (.var "last") "i_opcode") (.int 75))) (.seq (.callAssign "next" "next_nonempty_block" [(.field (.var "b") "b_next")]) (.seq (.callAssign "jump_target" "next_nonempty_block" [(.field (.var "last") "i_target")]) (.ifElse (.binop .eq (.var "jump_target") (.var "next")) (.seq (.exprStmt (.call "__cwp_assert" [(.var "next")])) (.ifElse (.binop .eq (.field (.field (.var "last") "i_loc") "lineno") (.field (.field (.index (.field (.var "next") "b_instr") (.int 0)) "i_loc") "lineno")) (.seq (.exprStmt (.call "__cwp_assert" [(.int 0)])) (.ret (.int 0))) .nop)) .nop))) .nop) .nop)) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.int 1))) }

def c_Python_flowgraph_c_no_redundant_jumps_L524_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_no_redundant_jumps_L524_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 1)))

theorem c_Python_flowgraph_c_no_redundant_jumps_L524_thm : c_Python_flowgraph_c_no_redundant_jumps_L524_spec := by unfold c_Python_flowgraph_c_no_redundant_jumps_L524_spec c_Python_flowgraph_c_no_redundant_jumps_L524_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:604-615` (`normalize_jumps`). -/
def c_Python_flowgraph_c_normalize_jumps_L604_fn (fuel : Nat) : CFunc :=
  { name := "normalize_jumps"
    pyFile := "Python/flowgraph.c"
    lineStart := 604
    lineEnd := 615
    params := ["g"]
    body := (.seq (.assignLocal "entryblock" (.field (.var "g") "g_entryblock")) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.assignField (.var "b") "b_visited" (.int 0)) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignField (.var "b") "b_visited" (.int 1)) (.ifElse (.binop .eq (.call "normalize_jumps_in_block" [(.var "g"), (.var "b")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.int 0))))) }

def c_Python_flowgraph_c_normalize_jumps_L604_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_normalize_jumps_L604_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_normalize_jumps_L604_thm : c_Python_flowgraph_c_normalize_jumps_L604_spec := by unfold c_Python_flowgraph_c_normalize_jumps_L604_spec c_Python_flowgraph_c_normalize_jumps_L604_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:618-633` (`check_cfg`). -/
def c_Python_flowgraph_c_check_cfg_L618_fn (fuel : Nat) : CFunc :=
  { name := "check_cfg"
    pyFile := "Python/flowgraph.c"
    lineStart := 618
    lineEnd := 633
    params := ["g"]
    body := (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "opcode" (.field (.index (.field (.var "b") "b_instr") (.var "i")) "i_opcode")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 76)) (.binop .eq (.var "opcode") (.int 74))) (.binop .eq (.var "opcode") (.int 75))))])) (.ifElse (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 33)) (.binop .eq (.var "opcode") (.int 103))) (.binop .eq (.var "opcode") (.int 104)))) (.ifElse (.binop .ne (.var "i") (.binop .sub (.field (.var "b") "b_iused") (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "malformed control flow graph.")])) (.ret (.unop .neg (.int 1)))) .nop) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.int 0))) }

def c_Python_flowgraph_c_check_cfg_L618_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_check_cfg_L618_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_g "g_entryblock") "b_iused"))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_check_cfg_L618_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_check_cfg_L618_thm : c_Python_flowgraph_c_check_cfg_L618_spec := by unfold c_Python_flowgraph_c_check_cfg_L618_spec c_Python_flowgraph_c_check_cfg_L618_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:2192-2210` (`next_swappable_instruction`). -/
def c_Python_flowgraph_c_next_swappable_instruction_L2192_fn (fuel : Nat) : CFunc :=
  { name := "next_swappable_instruction"
    pyFile := "Python/flowgraph.c"
    lineStart := 2192
    lineEnd := 2210
    params := ["block", "i", "lineno"]
    body := (.seq (.whileLoop fuel (.binop .lt (.binop .add (.var "i") (.int 1)) (.field (.var "block") "b_iused")) (.seq (.assignLocal "instruction" (.unop .addr (.index (.field (.var "block") "b_instr") (.var "i")))) (.seq (.ifElse (.binop .and (.binop .le (.int 0) (.var "lineno")) (.binop .ne (.field (.field (.var "instruction") "i_loc") "lineno") (.var "lineno"))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "instruction") "i_opcode") (.int 25)) .nop .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.field (.var "instruction") "i_opcode") (.int 111)) (.binop .eq (.field (.var "instruction") "i_opcode") (.int 266))) (.binop .eq (.field (.var "instruction") "i_opcode") (.int 29))) (.ret (.var "i")) .nop) (.ret (.unop .neg (.int 1)))))))) (.ret (.unop .neg (.int 1)))) }

def c_Python_flowgraph_c_next_swappable_instruction_L2192_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_block : Nat) (i_i : Int) (a_lineno : CVal),
    (((evalBinOp .lt (evalBinOp .add (CVal.int i_i) (CVal.int 1)) (h.fields o_block "b_iused"))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_next_swappable_instruction_L2192_fn (fuel + 2)) [(CVal.ptr o_block), (CVal.int i_i), a_lineno] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_flowgraph_c_next_swappable_instruction_L2192_thm : c_Python_flowgraph_c_next_swappable_instruction_L2192_spec := by unfold c_Python_flowgraph_c_next_swappable_instruction_L2192_spec c_Python_flowgraph_c_next_swappable_instruction_L2192_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:2644-2657` (`remove_redundant_nops_and_jumps`). -/
def c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel : Nat) : CFunc :=
  { name := "remove_redundant_nops_and_jumps"
    pyFile := "Python/flowgraph.c"
    lineStart := 2644
    lineEnd := 2657
    params := ["g"]
    body := (.seq (.seq (.seq (.callAssign "removed_nops" "remove_redundant_nops" [(.var "g")]) (.seq (.ifElse (.binop .eq (.var "removed_nops") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "removed_jumps" "remove_redundant_jumps" [(.var "g")]) (.ifElse (.binop .eq (.var "removed_jumps") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.whileLoop fuel (.binop .gt (.binop .add (.var "removed_nops") (.var "removed_jumps")) (.int 0)) (.seq (.callAssign "removed_nops" "remove_redundant_nops" [(.var "g")]) (.seq (.ifElse (.binop .eq (.var "removed_nops") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "removed_jumps" "remove_redundant_jumps" [(.var "g")]) (.ifElse (.binop .eq (.var "removed_jumps") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))) (.ret (.int 0))) }

def c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_g : CVal),
    (let s_1 := defaultCEnv "remove_redundant_nops" [a_g] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel + 2)) [a_g] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops" [a_g] h; let s_2 := defaultCEnv "remove_redundant_jumps" [a_g] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel + 2)) [a_g] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops" [a_g] h; let s_2 := defaultCEnv "remove_redundant_jumps" [a_g] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .add s_1.1 s_2.1) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel + 2)) [a_g] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops" [a_g] h; let s_2 := defaultCEnv "remove_redundant_jumps" [a_g] s_1.2; let s_3 := defaultCEnv "remove_redundant_nops" [a_g] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .add s_1.1 s_2.1) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel + 2)) [a_g] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops" [a_g] h; let s_2 := defaultCEnv "remove_redundant_jumps" [a_g] s_1.2; let s_3 := defaultCEnv "remove_redundant_nops" [a_g] s_2.2; let s_4 := defaultCEnv "remove_redundant_jumps" [a_g] s_3.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .add s_1.1 s_2.1) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel + 2)) [a_g] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops" [a_g] h; let s_2 := defaultCEnv "remove_redundant_jumps" [a_g] s_1.2; let s_3 := defaultCEnv "remove_redundant_nops" [a_g] s_2.2; let s_4 := defaultCEnv "remove_redundant_jumps" [a_g] s_3.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .add s_1.1 s_2.1) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (evalBinOp .add s_3.1 s_4.1) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn (fuel + 2)) [a_g] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_thm : c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_spec := by unfold c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_spec c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:2703-2732` (`insert_superinstructions`). -/
def c_Python_flowgraph_c_insert_superinstructions_L2703_fn (fuel : Nat) : CFunc :=
  { name := "insert_superinstructions"
    pyFile := "Python/flowgraph.c"
    lineStart := 2703
    lineEnd := 2732
    params := ["g"]
    body := (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "inst" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.assignLocal "nextop" (.ite (.binop .lt (.binop .add (.var "i") (.int 1)) (.field (.var "b") "b_iused")) (.field (.index (.field (.var "b") "b_instr") (.binop .add (.var "i") (.int 1))) "i_opcode") (.int 0))) (.switch (.field (.var "inst") "i_opcode") [(83, (.ifElse (.binop .eq (.var "nextop") (.int 83)) (.exprStmt (.call "make_super_instruction" [(.var "inst"), (.unop .addr (.index (.field (.var "b") "b_instr") (.binop .add (.var "i") (.int 1)))), (.int 88)])) .nop)), (111, (.switch (.var "nextop") [(83, (.exprStmt (.call "make_super_instruction" [(.var "inst"), (.unop .addr (.index (.field (.var "b") "b_instr") (.binop .add (.var "i") (.int 1)))), (.int 112)]))), (111, (.exprStmt (.call "make_super_instruction" [(.var "inst"), (.unop .addr (.index (.field (.var "b") "b_instr") (.binop .add (.var "i") (.int 1)))), (.int 113)])))] .nop))] .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.callAssign "res" "remove_redundant_nops" [(.var "g")]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "no_redundant_nops" [(.var "g")])])) (.ret (.var "res"))))) }

def c_Python_flowgraph_c_insert_superinstructions_L2703_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (let s_1 := defaultCEnv "remove_redundant_nops" [(CVal.ptr o_g)] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_insert_superinstructions_L2703_fn (fuel + 2)) [(CVal.ptr o_g)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops" [(CVal.ptr o_g)] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_g "g_entryblock") "b_iused"))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_insert_superinstructions_L2703_fn (fuel + 2)) [(CVal.ptr o_g)] h = s_1.1)))

theorem c_Python_flowgraph_c_insert_superinstructions_L2703_thm : c_Python_flowgraph_c_insert_superinstructions_L2703_spec := by unfold c_Python_flowgraph_c_insert_superinstructions_L2703_spec c_Python_flowgraph_c_insert_superinstructions_L2703_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:2752-2767` (`ref_stack_push`). -/
def c_Python_flowgraph_c_ref_stack_push_L2752_fn : CFunc :=
  { name := "ref_stack_push"
    pyFile := "Python/flowgraph.c"
    lineStart := 2752
    lineEnd := 2767
    params := ["stack", "r"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "stack") "size") (.field (.var "stack") "capacity")) (.seq (.callAssign "new_cap" "__cwp_Py_MAX" [(.int 32), (.binop .mul (.field (.var "stack") "capacity") (.int 2))]) (.seq (.callAssign "refs" "PyMem_Realloc" [(.field (.var "stack") "refs"), (.binop .mul (.opaque "sizeof_" []) (.var "new_cap"))]) (.seq (.ifElse (.binop .eq (.var "refs") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "stack") "refs" (.var "refs")) (.assignField (.var "stack") "capacity" (.var "new_cap")))))) .nop) (.seq (.assignIndex (.field (.var "stack") "refs") (.field (.var "stack") "size") (.var "r")) (.seq (.assignField (.var "stack") "size" (.binop .add (.field (.var "stack") "size") (.int 1))) (.ret (.int 0))))) }

def c_Python_flowgraph_c_ref_stack_push_L2752_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat) (a_r : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_MAX" [(CVal.int 32), (evalBinOp .mul (h.fields o_stack "capacity") (CVal.int 2))] h; let s_2 := defaultCEnv "PyMem_Realloc" [(s_1.2.fields o_stack "refs"), (evalBinOp .mul (CVal.opaque "sizeof_" []) s_1.1)] s_1.2; (((evalBinOp .eq (h.fields o_stack "size") (h.fields o_stack "capacity"))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_ref_stack_push_L2752_fn [(CVal.ptr o_stack), a_r] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c_ref_stack_push_L2752_fn [(CVal.ptr o_stack), a_r] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_MAX" [(CVal.int 32), (evalBinOp .mul (h.fields o_stack "capacity") (CVal.int 2))] h; let s_2 := defaultCEnv "PyMem_Realloc" [(s_1.2.fields o_stack "refs"), (evalBinOp .mul (CVal.opaque "sizeof_" []) s_1.1)] s_1.2; (((evalBinOp .eq (h.fields o_stack "size") (h.fields o_stack "capacity"))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_ref_stack_push_L2752_fn [(CVal.ptr o_stack), a_r] h = (CVal.int 0)))) ∧
    (((evalBinOp .eq (h.fields o_stack "size") (h.fields o_stack "capacity"))).truthy = false → (callCFuncRet c_Python_flowgraph_c_ref_stack_push_L2752_fn [(CVal.ptr o_stack), a_r] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_ref_stack_push_L2752_thm : c_Python_flowgraph_c_ref_stack_push_L2752_spec := by unfold c_Python_flowgraph_c_ref_stack_push_L2752_spec c_Python_flowgraph_c_ref_stack_push_L2752_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:2822-2831` (`kill_local`). -/
def c_Python_flowgraph_c_kill_local_L2822_fn (fuel : Nat) : CFunc :=
  { name := "kill_local"
    pyFile := "Python/flowgraph.c"
    lineStart := 2822
    lineEnd := 2831
    params := ["instr_flags", "refs", "local"]
    body := (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "refs") "size")) (.seq (.seq (.callAssign "r" "ref_stack_at" [(.var "refs"), (.var "i")]) (.ifElse (.binop .eq (.field (.var "r") "local") (.var "local")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "r") "instr") (.int 0))])) (.assignIndex (.var "instr_flags") (.field (.var "r") "instr") (.binop .bor (.index (.var "instr_flags") (.field (.var "r") "instr")) (.int 1)))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) }

def c_Python_flowgraph_c_kill_local_L2822_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_instr_flags : Nat) (o_refs : Nat) (a_local : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_refs "size"))).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c_kill_local_L2822_fn (fuel + 2)) [(CVal.ptr o_instr_flags), (CVal.ptr o_refs), a_local] h) = h)) ∧
    (let s_1 := defaultCEnv "ref_stack_at" [(CVal.ptr o_refs), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_refs "size"))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "local") a_local)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((setIndexVal s_1.2 (CVal.ptr o_instr_flags) (fieldVal s_1.2 s_1.1 "instr") (evalBinOp .bor (indexVal s_1.2 (CVal.ptr o_instr_flags) (fieldVal s_1.2 s_1.1 "instr")) (CVal.int 1))).fields o_refs "size"))).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c_kill_local_L2822_fn (fuel + 2)) [(CVal.ptr o_instr_flags), (CVal.ptr o_refs), a_local] h).fields = ((setIndexVal s_1.2 (CVal.ptr o_instr_flags) (fieldVal s_1.2 s_1.1 "instr") (evalBinOp .bor (indexVal s_1.2 (CVal.ptr o_instr_flags) (fieldVal s_1.2 s_1.1 "instr")) (CVal.int 1)))).fields ∧ (callCFuncHeap (c_Python_flowgraph_c_kill_local_L2822_fn (fuel + 2)) [(CVal.ptr o_instr_flags), (CVal.ptr o_refs), a_local] h).exc = ((setIndexVal s_1.2 (CVal.ptr o_instr_flags) (fieldVal s_1.2 s_1.1 "instr") (evalBinOp .bor (indexVal s_1.2 (CVal.ptr o_instr_flags) (fieldVal s_1.2 s_1.1 "instr")) (CVal.int 1)))).exc))) ∧
    (let s_1 := defaultCEnv "ref_stack_at" [(CVal.ptr o_refs), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_refs "size"))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "local") a_local)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_1.2.fields o_refs "size"))).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c_kill_local_L2822_fn (fuel + 2)) [(CVal.ptr o_instr_flags), (CVal.ptr o_refs), a_local] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_flowgraph_c_kill_local_L2822_fn (fuel + 2)) [(CVal.ptr o_instr_flags), (CVal.ptr o_refs), a_local] h).exc = (s_1.2).exc)))

theorem c_Python_flowgraph_c_kill_local_L2822_thm : c_Python_flowgraph_c_kill_local_L2822_spec := by unfold c_Python_flowgraph_c_kill_local_L2822_spec c_Python_flowgraph_c_kill_local_L2822_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-pickle-c-pickle-PicklerMemoProxy-reduce-impl-L5262"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_PicklerMemoProxy___reduce___impl"]
    statement := "_pickle_PicklerMemoProxy___reduce___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:5262-5278"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_spec
    thm := some ``c_Modules__pickle_c__pickle_PicklerMemoProxy___reduce___impl_L5262_thm },
  { id := "c-wp-Modules-pickle-c-load-float-L5737"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_float"]
    statement := "load_float satisfies exact postconditions on all 1 branch path(s)"
    source := "Modules/_pickle.c:5737-5763"
    status := .proven
    prop := ``c_Modules__pickle_c_load_float_L5737_spec
    thm := some ``c_Modules__pickle_c_load_float_L5737_thm },
  { id := "c-wp-Modules-pickle-c-load-next-buffer-L5961"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_next_buffer"]
    statement := "load_next_buffer satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_pickle.c:5961-5980"
    status := .proven
    prop := ``c_Modules__pickle_c_load_next_buffer_L5961_spec
    thm := some ``c_Modules__pickle_c_load_next_buffer_L5961_thm },
  { id := "c-wp-Modules-pickle-c-load-reduce-L7119"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_reduce"]
    statement := "load_reduce satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_pickle.c:7119-7140"
    status := .proven
    prop := ``c_Modules__pickle_c_load_reduce_L7119_spec
    thm := some ``c_Modules__pickle_c_load_reduce_L7119_thm },
  { id := "c-wp-Modules-pickle-c-pickle-Unpickler-load-impl-L7384"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_Unpickler_load_impl"]
    statement := "_pickle_Unpickler_load_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:7384-7403"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_spec
    thm := some ``c_Modules__pickle_c__pickle_Unpickler_load_impl_L7384_thm },
  { id := "c-wp-Modules-pickle-c-pickle-UnpicklerMemoProxy-clear-impl-L7724"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_UnpicklerMemoProxy_clear_impl"]
    statement := "_pickle_UnpicklerMemoProxy_clear_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:7724-7738"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_spec
    thm := some ``c_Modules__pickle_c__pickle_UnpicklerMemoProxy_clear_impl_L7724_thm },
  { id := "c-wp-Modules-pickle-c-pickle-UnpicklerMemoProxy-reduce-impl-L7785"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_pickle_UnpicklerMemoProxy___reduce___impl"]
    statement := "_pickle_UnpicklerMemoProxy___reduce___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:7785-7801"
    status := .proven
    prop := ``c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_spec
    thm := some ``c_Modules__pickle_c__pickle_UnpicklerMemoProxy___reduce___impl_L7785_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-next-instr-L144"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_next_instr"]
    statement := "basicblock_next_instr satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:144-158"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_next_instr_L144_spec
    thm := some ``c_Python_flowgraph_c_basicblock_next_instr_L144_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-addop-L190"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_addop"]
    statement := "basicblock_addop satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:190-211"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_addop_L190_spec
    thm := some ``c_Python_flowgraph_c_basicblock_addop_L190_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-add-jump-L214"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_add_jump"]
    statement := "basicblock_add_jump satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:214-228"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_add_jump_L214_spec
    thm := some ``c_Python_flowgraph_c_basicblock_add_jump_L214_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-append-instructions-L231"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_append_instructions"]
    statement := "basicblock_append_instructions satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:231-241"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_append_instructions_L231_spec
    thm := some ``c_Python_flowgraph_c_basicblock_append_instructions_L231_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-nofallthrough-L244"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_nofallthrough"]
    statement := "basicblock_nofallthrough satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:244-249"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_nofallthrough_L244_spec
    thm := some ``c_Python_flowgraph_c_basicblock_nofallthrough_L244_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-insert-instruction-L272"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_insert_instruction"]
    statement := "basicblock_insert_instruction satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:272-279"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_insert_instruction_L272_spec
    thm := some ``c_Python_flowgraph_c_basicblock_insert_instruction_L272_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-has-eval-break-L360"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_has_eval_break"]
    statement := "basicblock_has_eval_break satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:360-367"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_has_eval_break_L360_spec
    thm := some ``c_Python_flowgraph_c_basicblock_has_eval_break_L360_thm },
  { id := "c-wp-Python-flowgraph-c-cfg-builder-current-block-is-terminated-L370"
    pyFile := "Python/flowgraph.c"
    pyFns := ["cfg_builder_current_block_is_terminated"]
    statement := "cfg_builder_current_block_is_terminated satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/flowgraph.c:370-387"
    status := .proven
    prop := ``c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_spec
    thm := some ``c_Python_flowgraph_c_cfg_builder_current_block_is_terminated_L370_thm },
  { id := "c-wp-Python-flowgraph-c-get-max-label-L636"
    pyFile := "Python/flowgraph.c"
    pyFns := ["get_max_label"]
    statement := "get_max_label satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:636-645"
    status := .proven
    prop := ``c_Python_flowgraph_c_get_max_label_L636_spec
    thm := some ``c_Python_flowgraph_c_get_max_label_L636_thm },
  { id := "c-wp-Python-flowgraph-c-translate-jump-labels-to-targets-L649"
    pyFile := "Python/flowgraph.c"
    pyFns := ["translate_jump_labels_to_targets"]
    statement := "translate_jump_labels_to_targets satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:649-679"
    status := .proven
    prop := ``c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_spec
    thm := some ``c_Python_flowgraph_c_translate_jump_labels_to_targets_L649_thm },
  { id := "c-wp-Python-flowgraph-c-mark-except-handlers-L682"
    pyFile := "Python/flowgraph.c"
    pyFns := ["mark_except_handlers"]
    statement := "mark_except_handlers satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/flowgraph.c:682-697"
    status := .proven
    prop := ``c_Python_flowgraph_c_mark_except_handlers_L682_spec
    thm := some ``c_Python_flowgraph_c_mark_except_handlers_L682_thm },
  { id := "c-wp-Python-flowgraph-c-make-cfg-traversal-stack-L754"
    pyFile := "Python/flowgraph.c"
    pyFns := ["make_cfg_traversal_stack"]
    statement := "make_cfg_traversal_stack satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/flowgraph.c:754-765"
    status := .proven
    prop := ``c_Python_flowgraph_c_make_cfg_traversal_stack_L754_spec
    thm := some ``c_Python_flowgraph_c_make_cfg_traversal_stack_L754_thm },
  { id := "c-wp-Python-flowgraph-c-get-stack-effects-L781"
    pyFile := "Python/flowgraph.c"
    pyFns := ["get_stack_effects"]
    statement := "get_stack_effects satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/flowgraph.c:781-802"
    status := .proven
    prop := ``c_Python_flowgraph_c_get_stack_effects_L781_spec
    thm := some ``c_Python_flowgraph_c_get_stack_effects_L781_thm },
  { id := "c-wp-Python-flowgraph-c-remove-redundant-nops-L1122"
    pyFile := "Python/flowgraph.c"
    pyFns := ["remove_redundant_nops"]
    statement := "remove_redundant_nops satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:1122-1130"
    status := .proven
    prop := ``c_Python_flowgraph_c_remove_redundant_nops_L1122_spec
    thm := some ``c_Python_flowgraph_c_remove_redundant_nops_L1122_thm },
  { id := "c-wp-Python-flowgraph-c-remove-redundant-jumps-L1179"
    pyFile := "Python/flowgraph.c"
    pyFns := ["remove_redundant_jumps"]
    statement := "remove_redundant_jumps satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/flowgraph.c:1179-1210"
    status := .proven
    prop := ``c_Python_flowgraph_c_remove_redundant_jumps_L1179_spec
    thm := some ``c_Python_flowgraph_c_remove_redundant_jumps_L1179_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-has-no-lineno-L1213"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_has_no_lineno"]
    statement := "basicblock_has_no_lineno satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:1213-1220"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_spec
    thm := some ``c_Python_flowgraph_c_basicblock_has_no_lineno_L1213_thm },
  { id := "c-wp-Python-flowgraph-c-cfg-builder-check-L406"
    pyFile := "Python/flowgraph.c"
    pyFns := ["cfg_builder_check"]
    statement := "cfg_builder_check satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:406-421"
    status := .proven
    prop := ``c_Python_flowgraph_c_cfg_builder_check_L406_spec
    thm := some ``c_Python_flowgraph_c_cfg_builder_check_L406_thm },
  { id := "c-wp-Python-flowgraph-c-PyCfgBuilder-Free-L454"
    pyFile := "Python/flowgraph.c"
    pyFns := ["_PyCfgBuilder_Free"]
    statement := "_PyCfgBuilder_Free satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/flowgraph.c:454-470"
    status := .proven
    prop := ``c_Python_flowgraph_c__PyCfgBuilder_Free_L454_spec
    thm := some ``c_Python_flowgraph_c__PyCfgBuilder_Free_L454_thm },
  { id := "c-wp-Python-flowgraph-c-PyCfgBuilder-CheckSize-L473"
    pyFile := "Python/flowgraph.c"
    pyFns := ["_PyCfgBuilder_CheckSize"]
    statement := "_PyCfgBuilder_CheckSize satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/flowgraph.c:473-484"
    status := .proven
    prop := ``c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_spec
    thm := some ``c_Python_flowgraph_c__PyCfgBuilder_CheckSize_L473_thm },
  { id := "c-wp-Python-flowgraph-c-next-nonempty-block-L502"
    pyFile := "Python/flowgraph.c"
    pyFns := ["next_nonempty_block"]
    statement := "next_nonempty_block satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:502-508"
    status := .proven
    prop := ``c_Python_flowgraph_c_next_nonempty_block_L502_spec
    thm := some ``c_Python_flowgraph_c_next_nonempty_block_L502_thm },
  { id := "c-wp-Python-flowgraph-c-no-redundant-jumps-L524"
    pyFile := "Python/flowgraph.c"
    pyFns := ["no_redundant_jumps"]
    statement := "no_redundant_jumps satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/flowgraph.c:524-542"
    status := .proven
    prop := ``c_Python_flowgraph_c_no_redundant_jumps_L524_spec
    thm := some ``c_Python_flowgraph_c_no_redundant_jumps_L524_thm },
  { id := "c-wp-Python-flowgraph-c-normalize-jumps-L604"
    pyFile := "Python/flowgraph.c"
    pyFns := ["normalize_jumps"]
    statement := "normalize_jumps satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/flowgraph.c:604-615"
    status := .proven
    prop := ``c_Python_flowgraph_c_normalize_jumps_L604_spec
    thm := some ``c_Python_flowgraph_c_normalize_jumps_L604_thm },
  { id := "c-wp-Python-flowgraph-c-check-cfg-L618"
    pyFile := "Python/flowgraph.c"
    pyFns := ["check_cfg"]
    statement := "check_cfg satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:618-633"
    status := .proven
    prop := ``c_Python_flowgraph_c_check_cfg_L618_spec
    thm := some ``c_Python_flowgraph_c_check_cfg_L618_thm },
  { id := "c-wp-Python-flowgraph-c-next-swappable-instruction-L2192"
    pyFile := "Python/flowgraph.c"
    pyFns := ["next_swappable_instruction"]
    statement := "next_swappable_instruction satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/flowgraph.c:2192-2210"
    status := .proven
    prop := ``c_Python_flowgraph_c_next_swappable_instruction_L2192_spec
    thm := some ``c_Python_flowgraph_c_next_swappable_instruction_L2192_thm },
  { id := "c-wp-Python-flowgraph-c-remove-redundant-nops-and-jumps-L2644"
    pyFile := "Python/flowgraph.c"
    pyFns := ["remove_redundant_nops_and_jumps"]
    statement := "remove_redundant_nops_and_jumps satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Python/flowgraph.c:2644-2657"
    status := .proven
    prop := ``c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_spec
    thm := some ``c_Python_flowgraph_c_remove_redundant_nops_and_jumps_L2644_thm },
  { id := "c-wp-Python-flowgraph-c-insert-superinstructions-L2703"
    pyFile := "Python/flowgraph.c"
    pyFns := ["insert_superinstructions"]
    statement := "insert_superinstructions satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:2703-2732"
    status := .proven
    prop := ``c_Python_flowgraph_c_insert_superinstructions_L2703_spec
    thm := some ``c_Python_flowgraph_c_insert_superinstructions_L2703_thm },
  { id := "c-wp-Python-flowgraph-c-ref-stack-push-L2752"
    pyFile := "Python/flowgraph.c"
    pyFns := ["ref_stack_push"]
    statement := "ref_stack_push satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:2752-2767"
    status := .proven
    prop := ``c_Python_flowgraph_c_ref_stack_push_L2752_spec
    thm := some ``c_Python_flowgraph_c_ref_stack_push_L2752_thm },
  { id := "c-wp-Python-flowgraph-c-kill-local-L2822"
    pyFile := "Python/flowgraph.c"
    pyFns := ["kill_local"]
    statement := "kill_local satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:2822-2831"
    status := .proven
    prop := ``c_Python_flowgraph_c_kill_local_L2822_spec
    thm := some ``c_Python_flowgraph_c_kill_local_L2822_thm }
]

end PyLean.CWP.CWave23g
