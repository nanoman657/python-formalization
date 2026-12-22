import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/bltinmodule.c:790-811` (`builtin_chr`). -/
def c_Python_bltinmodule_c_builtin_chr_L790_fn : CFunc :=
  { name := "builtin_chr"
    pyFile := "Python/bltinmodule.c"
    lineStart := 790
    lineEnd := 811
    params := ["module", "i"]
    body := (.seq (.callAssign "v" "PyLong_AsLongAndOverflow" [(.var "i"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "v") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "overflow") (.assignLocal "v" (.ite (.binop .lt (.var "overflow") (.int 0)) (.binop .sub (.unop .neg (.int 2147483647)) (.int 1)) (.int 2147483647))) (.ifElse (.binop .lt (.var "v") (.binop .sub (.unop .neg (.int 2147483647)) (.int 1))) (.assignLocal "v" (.binop .sub (.unop .neg (.int 2147483647)) (.int 1))) (.ifElse (.binop .gt (.var "v") (.int 2147483647)) (.assignLocal "v" (.int 2147483647)) .nop))) (.ret (.call "PyUnicode_FromOrdinal" [(.var "v")]))))) }

def c_Python_bltinmodule_c_builtin_chr_L790_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_i : CVal),
    (let s_1 := defaultCEnv "PyLong_AsLongAndOverflow" [a_i, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_chr_L790_fn [a_module, a_i] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLongAndOverflow" [a_i, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromOrdinal" [(evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1))] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → (CVal.null).truthy = false → ((evalBinOp .lt s_1.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_chr_L790_fn [a_module, a_i] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLongAndOverflow" [a_i, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromOrdinal" [(CVal.int 2147483647)] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → (CVal.null).truthy = false → ((evalBinOp .lt s_1.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 2147483647))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_chr_L790_fn [a_module, a_i] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLongAndOverflow" [a_i, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromOrdinal" [s_1.1] s_2.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → (CVal.null).truthy = false → ((evalBinOp .lt s_1.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 2147483647)) (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 2147483647))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_chr_L790_fn [a_module, a_i] h = s_3.1)))

theorem c_Python_bltinmodule_c_builtin_chr_L790_thm : c_Python_bltinmodule_c_builtin_chr_L790_spec := by unfold c_Python_bltinmodule_c_builtin_chr_L790_spec c_Python_bltinmodule_c_builtin_chr_L790_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1315-1334` (`builtin_getattr`). -/
def c_Python_bltinmodule_c_builtin_getattr_L1315_fn : CFunc :=
  { name := "builtin_getattr"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1315
    lineEnd := 1334
    params := ["self", "args", "nargs"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 2) (.var "nargs")) (.binop .le (.var "nargs") (.int 3))) (.call "_PyArg_CheckPositional" [(.str "getattr"), (.var "nargs"), (.int 2), (.int 3)]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "v" (.index (.var "args") (.int 0))) (.seq (.assignLocal "name" (.index (.var "args") (.int 1))) (.seq (.ifElse (.binop .gt (.var "nargs") (.int 2)) (.ifElse (.binop .eq (.call "PyObject_GetOptionalAttr" [(.var "v"), (.var "name"), (.unop .addr (.var "result"))]) (.int 0)) (.seq (.assignLocal "dflt" (.index (.var "args") (.int 2))) (.ret (.call "__cwp_Py_NewRef" [(.var "dflt")]))) .nop) (.callAssign "result" "PyObject_GetAttr" [(.var "v"), (.var "name")])) (.ret (.var "result")))))) }

def c_Python_bltinmodule_c_builtin_getattr_L1315_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "getattr"), a_nargs, (CVal.int 2), (CVal.int 3)] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 2) a_nargs) (evalBinOp .le a_nargs (CVal.int 3))) s_1.1))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_getattr_L1315_fn [a_self, (CVal.ptr o_args), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "getattr"), a_nargs, (CVal.int 2), (CVal.int 3)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(s_1.2.arr o_args 0), (s_1.2.arr o_args 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.arr o_args 2)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 2) a_nargs) (evalBinOp .le a_nargs (CVal.int 3))) s_1.1))).truthy = false → ((evalBinOp .gt a_nargs (CVal.int 2))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_getattr_L1315_fn [a_self, (CVal.ptr o_args), a_nargs] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "getattr"), a_nargs, (CVal.int 2), (CVal.int 3)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(s_1.2.arr o_args 0), (s_1.2.arr o_args 1), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 2) a_nargs) (evalBinOp .le a_nargs (CVal.int 3))) s_1.1))).truthy = false → ((evalBinOp .gt a_nargs (CVal.int 2))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_getattr_L1315_fn [a_self, (CVal.ptr o_args), a_nargs] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "getattr"), a_nargs, (CVal.int 2), (CVal.int 3)] h; let s_2 := defaultCEnv "PyObject_GetAttr" [(s_1.2.arr o_args 0), (s_1.2.arr o_args 1)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 2) a_nargs) (evalBinOp .le a_nargs (CVal.int 3))) s_1.1))).truthy = false → ((evalBinOp .gt a_nargs (CVal.int 2))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_getattr_L1315_fn [a_self, (CVal.ptr o_args), a_nargs] h = s_2.1)))

theorem c_Python_bltinmodule_c_builtin_getattr_L1315_thm : c_Python_bltinmodule_c_builtin_getattr_L1315_spec := by unfold c_Python_bltinmodule_c_builtin_getattr_L1315_spec c_Python_bltinmodule_c_builtin_getattr_L1315_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1356-1374` (`builtin_globals_impl`). -/
def c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn : CFunc :=
  { name := "builtin_globals_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1356
    lineEnd := 1374
    params := ["module"]
    body := (.seq (.ifElse (.binop .ne (.call "_PyEval_GetFrame" []) (.int 0)) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "globals") (.int 0))])) (.ret (.call "__cwp_Py_NewRef" [(.var "globals")])))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "globals" "_PyEval_GetGlobalsFromRunningMain" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "globals")])))))) }

def c_Python_bltinmodule_c_builtin_globals_impl_L1356_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyEval_GetFrame" [] h; let s_2 := defaultCEnv "PyEval_GetGlobals" [] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [s_2.1] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn [a_module] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetFrame" [] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_2.1] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetFrame" [] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_2.1] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn [a_module] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetFrame" [] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyEval_GetGlobalsFromRunningMain" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_NewRef" [s_3.1] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn [a_module] h = s_4.1)))

theorem c_Python_bltinmodule_c_builtin_globals_impl_L1356_thm : c_Python_bltinmodule_c_builtin_globals_impl_L1356_spec := by unfold c_Python_bltinmodule_c_builtin_globals_impl_L1356_spec c_Python_bltinmodule_c_builtin_globals_impl_L1356_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1662-1680` (`map_reduce`). -/
def c_Python_bltinmodule_c_map_reduce_L1662_fn (fuel : Nat) : CFunc :=
  { name := "map_reduce"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1662
    lineEnd := 1680
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "lz" (.var "self")) (.seq (.callAssign "numargs" "__cwp_PyTuple_GET_SIZE" [(.field (.var "lz") "iters")]) (.seq (.callAssign "args" "PyTuple_New" [(.binop .add (.var "numargs") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "args"), (.int 0), (.call "__cwp_Py_NewRef" [(.field (.var "lz") "func")])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "numargs")) (.seq (.seq (.callAssign "it" "__cwp_PyTuple_GET_ITEM" [(.field (.var "lz") "iters"), (.var "i")]) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "args"), (.binop .add (.var "i") (.int 1)), (.call "__cwp_Py_NewRef" [(.var "it")])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.field (.var "lz") "strict") (.ret (.call "Py_BuildValue" [(.str "ONO"), (.call "__cwp_Py_TYPE" [(.var "lz")]), (.var "args"), (.unop .addr (.bool true))])) .nop) (.ret (.call "Py_BuildValue" [(.str "ON"), (.call "__cwp_Py_TYPE" [(.var "lz")]), (.var "args")]))))))))) }

def c_Python_bltinmodule_c_map_reduce_L1662_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(h.fields o_self "iters")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_map_reduce_L1662_fn (fuel + 2)) [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(h.fields o_self "iters")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.fields o_self "func")] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_3.1] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "ONO"), (s_4.2.fields o_self "__type__"), s_2.1, (evalUnOp .addr (CVal.bool true))] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((s_4.2.fields o_self "strict")).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_map_reduce_L1662_fn (fuel + 2)) [(CVal.ptr o_self), a__unused_ignored] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(h.fields o_self "iters")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.fields o_self "func")] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_3.1] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "ON"), (s_4.2.fields o_self "__type__"), s_2.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((s_4.2.fields o_self "strict")).truthy = false → (callCFuncRet (c_Python_bltinmodule_c_map_reduce_L1662_fn (fuel + 2)) [(CVal.ptr o_self), a__unused_ignored] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(h.fields o_self "iters")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.fields o_self "func")] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(s_4.2.fields o_self "iters"), (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_NewRef" [s_5.1] s_5.2; let s_7 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "Py_BuildValue" [(CVal.str "ONO"), (s_7.2.fields o_self "__type__"), s_2.1, (evalUnOp .addr (CVal.bool true))] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → ((s_7.2.fields o_self "strict")).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_map_reduce_L1662_fn (fuel + 2)) [(CVal.ptr o_self), a__unused_ignored] h = s_8.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(h.fields o_self "iters")] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(s_2.2.fields o_self "func")] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(s_4.2.fields o_self "iters"), (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_NewRef" [s_5.1] s_5.2; let s_7 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "Py_BuildValue" [(CVal.str "ON"), (s_7.2.fields o_self "__type__"), s_2.1] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → ((s_7.2.fields o_self "strict")).truthy = false → (callCFuncRet (c_Python_bltinmodule_c_map_reduce_L1662_fn (fuel + 2)) [(CVal.ptr o_self), a__unused_ignored] h = s_8.1)))

theorem c_Python_bltinmodule_c_map_reduce_L1662_thm : c_Python_bltinmodule_c_map_reduce_L1662_spec := by unfold c_Python_bltinmodule_c_map_reduce_L1662_spec c_Python_bltinmodule_c_map_reduce_L1662_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1898-1914` (`builtin_iter`). -/
def c_Python_bltinmodule_c_builtin_iter_L1898_fn : CFunc :=
  { name := "builtin_iter"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1898
    lineEnd := 1914
    params := ["self", "args", "nargs"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 1) (.var "nargs")) (.binop .le (.var "nargs") (.int 2))) (.call "_PyArg_CheckPositional" [(.str "iter"), (.var "nargs"), (.int 1), (.int 2)]))) (.ret (.int 0)) .nop) (.seq (.assignLocal "v" (.index (.var "args") (.int 0))) (.seq (.ifElse (.binop .eq (.var "nargs") (.int 1)) (.ret (.call "PyObject_GetIter" [(.var "v")])) .nop) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "v")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "iter(v, w): v must be callable")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "sentinel" (.index (.var "args") (.int 1))) (.ret (.call "PyCallIter_New" [(.var "v"), (.var "sentinel")]))))))) }

def c_Python_bltinmodule_c_builtin_iter_L1898_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "iter"), a_nargs, (CVal.int 1), (CVal.int 2)] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 2))) s_1.1))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_iter_L1898_fn [a_self, (CVal.ptr o_args), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "iter"), a_nargs, (CVal.int 1), (CVal.int 2)] h; let s_2 := defaultCEnv "PyObject_GetIter" [(s_1.2.arr o_args 0)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 2))) s_1.1))).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 1))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_iter_L1898_fn [a_self, (CVal.ptr o_args), a_nargs] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "iter"), a_nargs, (CVal.int 1), (CVal.int 2)] h; let s_2 := defaultCEnv "PyCallable_Check" [(s_1.2.arr o_args 0)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 2))) s_1.1))).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin_iter_L1898_fn [a_self, (CVal.ptr o_args), a_nargs] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin_iter_L1898_fn [a_self, (CVal.ptr o_args), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "iter"), a_nargs, (CVal.int 1), (CVal.int 2)] h; let s_2 := defaultCEnv "PyCallable_Check" [(s_1.2.arr o_args 0)] s_1.2; let s_3 := defaultCEnv "PyCallIter_New" [(s_1.2.arr o_args 0), (s_2.2.arr o_args 1)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 1) a_nargs) (evalBinOp .le a_nargs (CVal.int 2))) s_1.1))).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_iter_L1898_fn [a_self, (CVal.ptr o_args), a_nargs] h = s_3.1)))

theorem c_Python_bltinmodule_c_builtin_iter_L1898_thm : c_Python_bltinmodule_c_builtin_iter_L1898_spec := by unfold c_Python_bltinmodule_c_builtin_iter_L1898_spec c_Python_bltinmodule_c_builtin_iter_L1898_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1958-1985` (`builtin_anext_impl`). -/
def c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn : CFunc :=
  { name := "builtin_anext_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1958
    lineEnd := 1985
    params := ["module", "aiterator", "default_value"]
    body := (.seq (.callAssign "t" "__cwp_Py_TYPE" [(.var "aiterator")]) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "t") "tp_as_async") (.int 0)) (.binop .eq (.field (.field (.var "t") "tp_as_async") "am_anext") (.int 0))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%.200s' object is not an async iterator"), (.field (.var "t") "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "awaitable" "indirect_call" [(.var "aiterator")]) (.seq (.ifElse (.binop .eq (.var "awaitable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "default_value") (.int 0)) (.ret (.var "awaitable")) .nop) (.seq (.callAssign "new_awaitable" "PyAnextAwaitable_New" [(.var "awaitable"), (.var "default_value")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "awaitable")])) (.ret (.var "new_awaitable"))))))))) }

def c_Python_bltinmodule_c_builtin_anext_impl_L1958_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_aiterator : CVal) (a_default_value : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_aiterator] h; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_anext") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn [a_module, a_aiterator, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn [a_module, a_aiterator, a_default_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_aiterator] h; let s_2 := defaultCEnv "indirect_call" [a_aiterator] s_1.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_anext") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn [a_module, a_aiterator, a_default_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_aiterator] h; let s_2 := defaultCEnv "indirect_call" [a_aiterator] s_1.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_anext") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_default_value (CVal.int 0))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn [a_module, a_aiterator, a_default_value] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_aiterator] h; let s_2 := defaultCEnv "indirect_call" [a_aiterator] s_1.2; let s_3 := defaultCEnv "PyAnextAwaitable_New" [s_2.1, a_default_value] s_2.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_as_async") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tp_as_async") "am_anext") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_default_value (CVal.int 0))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn [a_module, a_aiterator, a_default_value] h = s_3.1)))

theorem c_Python_bltinmodule_c_builtin_anext_impl_L1958_thm : c_Python_bltinmodule_c_builtin_anext_impl_L1958_spec := by unfold c_Python_bltinmodule_c_builtin_anext_impl_L1958_spec c_Python_bltinmodule_c_builtin_anext_impl_L1958_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:2695-2712` (`builtin_round_impl`). -/
def c_Python_bltinmodule_c_builtin_round_impl_L2695_fn : CFunc :=
  { name := "builtin_round_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2695
    lineEnd := 2712
    params := ["module", "number", "ndigits"]
    body := (.seq (.ifElse (.binop .eq (.var "ndigits") (.unop .addr (.opaque "Py_None" []))) (.callAssign "result" "_PyObject_MaybeCallSpecialNoArgs" [(.var "number"), (.unop .addr (.opaque "_Py_ID:__round__" []))]) (.callAssign "result" "_PyObject_MaybeCallSpecialOneArg" [(.var "number"), (.unop .addr (.opaque "_Py_ID:__round__" [])), (.var "ndigits")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "result") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "type %.100s doesn't define __round__ method"), (.field (.call "__cwp_Py_TYPE" [(.var "number")]) "tp_name")])) .nop) (.ret (.var "result")))) }

def c_Python_bltinmodule_c_builtin_round_impl_L2695_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_number : Nat) (a_ndigits : CVal),
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [(CVal.ptr o_number), (evalUnOp .addr (CVal.opaque "_Py_ID:__round__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq a_ndigits (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin_round_impl_L2695_fn [a_module, (CVal.ptr o_number), a_ndigits] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin_round_impl_L2695_fn [a_module, (CVal.ptr o_number), a_ndigits] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialNoArgs" [(CVal.ptr o_number), (evalUnOp .addr (CVal.opaque "_Py_ID:__round__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq a_ndigits (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_round_impl_L2695_fn [a_module, (CVal.ptr o_number), a_ndigits] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [(CVal.ptr o_number), (evalUnOp .addr (CVal.opaque "_Py_ID:__round__" [])), a_ndigits] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq a_ndigits (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin_round_impl_L2695_fn [a_module, (CVal.ptr o_number), a_ndigits] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin_round_impl_L2695_fn [a_module, (CVal.ptr o_number), a_ndigits] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [(CVal.ptr o_number), (evalUnOp .addr (CVal.opaque "_Py_ID:__round__" [])), a_ndigits] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq a_ndigits (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Python_bltinmodule_c_builtin_round_impl_L2695_fn [a_module, (CVal.ptr o_number), a_ndigits] h = s_1.1)))

theorem c_Python_bltinmodule_c_builtin_round_impl_L2695_thm : c_Python_bltinmodule_c_builtin_round_impl_L2695_spec := by unfold c_Python_bltinmodule_c_builtin_round_impl_L2695_spec c_Python_bltinmodule_c_builtin_round_impl_L2695_fn; c_wp_loop

/-- Mirror of `Python/fileutils.c:3065-3101` (`_Py_closerange`). -/
def c_Python_fileutils_c__Py_closerange_L3065_fn (fuel : Nat) : CFunc :=
  { name := "_Py_closerange"
    pyFile := "Python/fileutils.c"
    lineStart := 3065
    lineEnd := 3101
    params := ["first", "last"]
    body := (.seq (.assignLocal "first" (.ite (.binop .gt (.var "first") (.int 0)) (.var "first") (.int 0))) (.ifElse (.binop .eq (.call "close_range" [(.var "first"), (.var "last"), (.int 0)]) (.int 0)) .nop (.ifElse (.binop .ge (.var "last") (.call "sysconf" [(.int 4)])) (.exprStmt (.call "closefrom" [(.var "first")])) (.seq (.assignLocal "i" (.var "first")) (.whileLoop fuel (.binop .le (.var "i") (.var "last")) (.seq (.exprStmt (.call "close" [(.var "i")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) }

def c_Python_fileutils_c__Py_closerange_L3065_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_first : CVal) (a_last : CVal),
    (let s_1 := defaultCEnv "close_range" [(if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1, a_last, (CVal.int 0)] (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "close_range" [(if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1, a_last, (CVal.int 0)] (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).2; let s_2 := defaultCEnv "sysconf" [(CVal.int 4)] s_1.2; let s_3 := defaultCEnv "closefrom" [(if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge a_last s_2.1)).truthy = true → ((callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "close_range" [(if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1, a_last, (CVal.int 0)] (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).2; let s_2 := defaultCEnv "sysconf" [(CVal.int 4)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge a_last s_2.1)).truthy = false → ((evalBinOp .le (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1 a_last)).truthy = false → ((callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "close_range" [(if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1, a_last, (CVal.int 0)] (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).2; let s_2 := defaultCEnv "sysconf" [(CVal.int 4)] s_1.2; let s_3 := defaultCEnv "close" [(if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge a_last s_2.1)).truthy = false → ((evalBinOp .le (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1 a_last)).truthy = true → ((evalBinOp .le (evalBinOp .add (if ((evalBinOp .gt a_first (CVal.int 0))).truthy then (a_first, h) else ((CVal.int 0), h)).1 (CVal.int 1)) a_last)).truthy = false → ((callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_fileutils_c__Py_closerange_L3065_fn (fuel + 2)) [a_first, a_last] h).exc = (s_3.2).exc)))

theorem c_Python_fileutils_c__Py_closerange_L3065_thm : c_Python_fileutils_c__Py_closerange_L3065_spec := by unfold c_Python_fileutils_c__Py_closerange_L3065_spec c_Python_fileutils_c__Py_closerange_L3065_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2246-2252` (`_validate_outer`). -/
def c_Modules__sre_sre_c__validate_outer_L2246_fn : CFunc :=
  { name := "_validate_outer"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2246
    lineEnd := 2252
    params := ["code", "end", "groups"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .lt (.var "groups") (.int 0)) (.binop .gt (.var "groups") (.binop .div (.int 2147483647) (.int 2)))) (.binop .ge (.var "code") (.var "end"))) (.binop .ne (.index (.var "end") (.unop .neg (.int 1))) (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "_validate_inner" [(.var "code"), (.binop .sub (.var "end") (.int 1)), (.var "groups")]))) }

def c_Modules__sre_sre_c__validate_outer_L2246_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_end : Nat) (a_groups : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .lt a_groups (CVal.int 0)) (evalBinOp .gt a_groups (evalBinOp .div (CVal.int 2147483647) (CVal.int 2)))) (evalBinOp .ge a_code (CVal.ptr o_end))) (evalBinOp .ne (indexVal h (CVal.ptr o_end) (evalUnOp .neg (CVal.int 1))) (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__sre_sre_c__validate_outer_L2246_fn [a_code, (CVal.ptr o_end), a_groups] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_validate_inner" [a_code, (evalBinOp .sub (CVal.ptr o_end) (CVal.int 1)), a_groups] h; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .lt a_groups (CVal.int 0)) (evalBinOp .gt a_groups (evalBinOp .div (CVal.int 2147483647) (CVal.int 2)))) (evalBinOp .ge a_code (CVal.ptr o_end))) (evalBinOp .ne (indexVal h (CVal.ptr o_end) (evalUnOp .neg (CVal.int 1))) (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__sre_sre_c__validate_outer_L2246_fn [a_code, (CVal.ptr o_end), a_groups] h = s_1.1)))

theorem c_Modules__sre_sre_c__validate_outer_L2246_thm : c_Modules__sre_sre_c__validate_outer_L2246_spec := by unfold c_Modules__sre_sre_c__validate_outer_L2246_spec c_Modules__sre_sre_c__validate_outer_L2246_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2255-2265` (`_validate`). -/
def c_Modules__sre_sre_c__validate_L2255_fn : CFunc :=
  { name := "_validate"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2255
    lineEnd := 2265
    params := ["self"]
    body := (.seq (.ifElse (.call "_validate_outer" [(.field (.var "self") "code"), (.binop .add (.field (.var "self") "code") (.field (.var "self") "codesize")), (.field (.var "self") "groups")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "invalid SRE code")])) (.ret (.int 0))) .nop) (.ret (.int 1))) }

def c_Modules__sre_sre_c__validate_L2255_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_validate_outer" [(h.fields o_self "code"), (evalBinOp .add (h.fields o_self "code") (h.fields o_self "codesize")), (h.fields o_self "groups")] h; ((s_1.1).truthy = true → ((callCFuncHeap c_Modules__sre_sre_c__validate_L2255_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sre_sre_c__validate_L2255_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_validate_outer" [(h.fields o_self "code"), (evalBinOp .add (h.fields o_self "code") (h.fields o_self "codesize")), (h.fields o_self "groups")] h; ((s_1.1).truthy = false → (callCFuncRet c_Modules__sre_sre_c__validate_L2255_fn [(CVal.ptr o_self)] h = (CVal.int 1))))

theorem c_Modules__sre_sre_c__validate_L2255_thm : c_Modules__sre_sre_c__validate_L2255_spec := by unfold c_Modules__sre_sre_c__validate_L2255_spec c_Modules__sre_sre_c__validate_L2255_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2390-2401` (`_sre_SRE_Match_expand_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_fn : CFunc :=
  { name := "_sre_SRE_Match_expand_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2390
    lineEnd := 2401
    params := ["self", "template"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.callAssign "filter" "compile_template" [(.var "module_state"), (.field (.var "self") "pattern"), (.var "template")]) (.seq (.ifElse (.binop .eq (.var "filter") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "expand_template" [(.var "filter"), (.var "self")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filter")])) (.ret (.var "result"))))))) }

def c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_template : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_GetModule" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_sre_module_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "compile_template" [s_3.1, (s_3.2.fields o_self "pattern"), a_template] s_3.2; (((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_fn [(CVal.ptr o_self), a_template] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_GetModule" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_sre_module_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "compile_template" [s_3.1, (s_3.2.fields o_self "pattern"), a_template] s_3.2; let s_5 := defaultCEnv "expand_template" [s_4.1, (CVal.ptr o_self)] s_4.2; (((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_fn [(CVal.ptr o_self), a_template] h = s_5.1)))

theorem c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_thm : c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_spec c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2709-2722` (`match_repr`). -/
def c_Modules__sre_sre_c_match_repr_L2709_fn : CFunc :=
  { name := "match_repr"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2709
    lineEnd := 2722
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "group0" "match_getslice_by_index" [(.var "self"), (.int 0), (.unop .addr (.opaque "Py_None" []))]) (.seq (.ifElse (.binop .eq (.var "group0") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "<%s object; span=(%zd, %zd), match=%.50R>"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.index (.field (.var "self") "mark") (.int 0)), (.index (.field (.var "self") "mark") (.int 1)), (.var "group0")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "group0")])) (.ret (.var "result"))))))) }

def c_Modules__sre_sre_c_match_repr_L2709_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "match_getslice_by_index" [(CVal.ptr o_op), (CVal.int 0), (evalUnOp .addr (CVal.opaque "Py_None" []))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_match_repr_L2709_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "match_getslice_by_index" [(CVal.ptr o_op), (CVal.int 0), (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s object; span=(%zd, %zd), match=%.50R>"), (fieldVal s_2.2 s_2.1 "tp_name"), (indexVal s_2.2 (s_2.2.fields o_op "mark") (CVal.int 0)), (indexVal s_2.2 (s_2.2.fields o_op "mark") (CVal.int 1)), s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_match_repr_L2709_fn [(CVal.ptr o_op)] h = s_3.1)))

theorem c_Modules__sre_sre_c_match_repr_L2709_thm : c_Modules__sre_sre_c_match_repr_L2709_spec := by unfold c_Modules__sre_sre_c_match_repr_L2709_spec c_Modules__sre_sre_c_match_repr_L2709_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:2957-2983` (`pattern_scanner`). -/
def c_Modules__sre_sre_c_pattern_scanner_L2957_fn : CFunc :=
  { name := "pattern_scanner"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2957
    lineEnd := 2983
    params := ["module_state", "self", "string", "pos", "endpos"]
    body := (.seq (.callAssign "scanner" "_PyObject_GC_New" [(.field (.var "module_state") "Scanner_Type")]) (.seq (.ifElse (.unop .not (.var "scanner")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "scanner") "pattern" (.int 0)) (.seq (.assignField (.var "scanner") "executing" (.int 0)) (.seq (.ifElse (.unop .not (.call "state_init" [(.unop .addr (.field (.var "scanner") "state")), (.var "self"), (.var "string"), (.var "pos"), (.var "endpos")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "scanner")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "self")])) (.seq (.assignField (.var "scanner") "pattern" (.var "self")) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "scanner")])) (.ret (.var "scanner")))))))))) }

def c_Modules__sre_sre_c_pattern_scanner_L2957_spec : Prop :=
  ∀ (h : CHeap) (o_module_state : Nat) (a_self : CVal) (a_string : CVal) (a_pos : CVal) (a_endpos : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_module_state "Scanner_Type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_scanner_L2957_fn [(CVal.ptr o_module_state), a_self, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_module_state "Scanner_Type")] h; let s_2 := defaultCEnv "state_init" [(evalUnOp .addr (fieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "pattern" (CVal.int 0)) s_1.1 "executing" (CVal.int 0)) s_1.1 "state")), a_self, a_string, a_pos, a_endpos] (setFieldVal (setFieldVal s_1.2 s_1.1 "pattern" (CVal.int 0)) s_1.1 "executing" (CVal.int 0)); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_scanner_L2957_fn [(CVal.ptr o_module_state), a_self, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_module_state "Scanner_Type")] h; let s_2 := defaultCEnv "state_init" [(evalUnOp .addr (fieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "pattern" (CVal.int 0)) s_1.1 "executing" (CVal.int 0)) s_1.1 "state")), a_self, a_string, a_pos, a_endpos] (setFieldVal (setFieldVal s_1.2 s_1.1 "pattern" (CVal.int 0)) s_1.1 "executing" (CVal.int 0)); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__sre_sre_c_pattern_scanner_L2957_fn [(CVal.ptr o_module_state), a_self, a_string, a_pos, a_endpos] h = s_1.1)))

theorem c_Modules__sre_sre_c_pattern_scanner_L2957_thm : c_Modules__sre_sre_c_pattern_scanner_L2957_spec := by unfold c_Modules__sre_sre_c_pattern_scanner_L2957_spec c_Modules__sre_sre_c_pattern_scanner_L2957_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:3089-3111` (`pattern_hash`). -/
def c_Modules__sre_sre_c_pattern_hash_L3089_fn : CFunc :=
  { name := "pattern_hash"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 3089
    lineEnd := 3111
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "hash" "PyObject_Hash" [(.field (.var "self") "pattern")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "hash2" "Py_HashBuffer" [(.field (.var "self") "code"), (.binop .mul (.opaque "sizeof_" []) (.field (.var "self") "codesize"))]) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.var "hash2"))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "self") "flags"))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "self") "isbytes"))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "self") "codesize"))) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.assignLocal "hash" (.unop .neg (.int 2))) .nop) (.ret (.var "hash"))))))))))) }

def c_Modules__sre_sre_c_pattern_hash_L3089_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyObject_Hash" [(h.fields o_op "pattern")] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_hash_L3089_fn [(CVal.ptr o_op)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [(h.fields o_op "pattern")] h; let s_2 := defaultCEnv "Py_HashBuffer" [(s_1.2.fields o_op "code"), (evalBinOp .mul (CVal.opaque "sizeof_" []) (s_1.2.fields o_op "codesize"))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (evalBinOp .bxor (evalBinOp .bxor (evalBinOp .bxor (evalBinOp .bxor s_1.1 s_2.1) (s_2.2.fields o_op "flags")) (s_2.2.fields o_op "isbytes")) (s_2.2.fields o_op "codesize")) (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_hash_L3089_fn [(CVal.ptr o_op)] h = (evalUnOp .neg (CVal.int 2))))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [(h.fields o_op "pattern")] h; let s_2 := defaultCEnv "Py_HashBuffer" [(s_1.2.fields o_op "code"), (evalBinOp .mul (CVal.opaque "sizeof_" []) (s_1.2.fields o_op "codesize"))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (evalBinOp .bxor (evalBinOp .bxor (evalBinOp .bxor (evalBinOp .bxor s_1.1 s_2.1) (s_2.2.fields o_op "flags")) (s_2.2.fields o_op "isbytes")) (s_2.2.fields o_op "codesize")) (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_pattern_hash_L3089_fn [(CVal.ptr o_op)] h = (evalBinOp .bxor (evalBinOp .bxor (evalBinOp .bxor (evalBinOp .bxor s_1.1 s_2.1) (s_2.2.fields o_op "flags")) (s_2.2.fields o_op "isbytes")) (s_2.2.fields o_op "codesize")))))

theorem c_Modules__sre_sre_c_pattern_hash_L3089_thm : c_Modules__sre_sre_c_pattern_hash_L3089_spec := by unfold c_Modules__sre_sre_c_pattern_hash_L3089_spec c_Modules__sre_sre_c_pattern_hash_L3089_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:219-223` (`set_error`). -/
def c_Modules_pyexpat_c_set_error_L219_fn : CFunc :=
  { name := "set_error"
    pyFile := "Modules/pyexpat.c"
    lineStart := 219
    lineEnd := 223
    params := ["state", "self", "code"]
    body := (.seq (.seq (.assignLocal "parser" (.field (.var "self") "itself")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "parser") (.int 0))])) (.seq (.callAssign "lineno" "PyExpat_XML_GetCurrentLineNumber64" [(.var "parser")]) (.seq (.callAssign "column" "PyExpat_XML_GetCurrentColumnNumber64" [(.var "parser")]) (.exprStmt (.call "set_xml_error" [(.var "state"), (.var "code"), (.var "lineno"), (.var "column"), (.int 0)])))))) (.ret (.int 0))) }

def c_Modules_pyexpat_c_set_error_L219_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat) (a_code : CVal),
    (callCFuncRet c_Modules_pyexpat_c_set_error_L219_fn [a_state, (CVal.ptr o_self), a_code] h = (CVal.int 0))

theorem c_Modules_pyexpat_c_set_error_L219_thm : c_Modules_pyexpat_c_set_error_L219_spec := by unfold c_Modules_pyexpat_c_set_error_L219_spec c_Modules_pyexpat_c_set_error_L219_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:227-231` (`set_invalid_arg`). -/
def c_Modules_pyexpat_c_set_invalid_arg_L227_fn : CFunc :=
  { name := "set_invalid_arg"
    pyFile := "Modules/pyexpat.c"
    lineStart := 227
    lineEnd := 231
    params := ["state", "self", "errmsg"]
    body := (.seq (.seq (.assignLocal "parser" (.field (.var "self") "itself")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "parser") (.int 0))])) (.seq (.callAssign "lineno" "PyExpat_XML_GetCurrentLineNumber64" [(.var "parser")]) (.seq (.callAssign "column" "PyExpat_XML_GetCurrentColumnNumber64" [(.var "parser")]) (.exprStmt (.call "set_xml_error" [(.var "state"), (.int 41), (.var "lineno"), (.var "column"), (.var "errmsg")])))))) (.ret (.int 0))) }

def c_Modules_pyexpat_c_set_invalid_arg_L227_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat) (a_errmsg : CVal),
    (callCFuncRet c_Modules_pyexpat_c_set_invalid_arg_L227_fn [a_state, (CVal.ptr o_self), a_errmsg] h = (CVal.int 0))

theorem c_Modules_pyexpat_c_set_invalid_arg_L227_thm : c_Modules_pyexpat_c_set_invalid_arg_L227_spec := by unfold c_Modules_pyexpat_c_set_invalid_arg_L227_spec c_Modules_pyexpat_c_set_invalid_arg_L227_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:280-306` (`repeat_pool_malloc`). -/
def c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn : CFunc :=
  { name := "repeat_pool_malloc"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 280
    lineEnd := 306
    params := ["state"]
    body := (.seq (.ifElse (.field (.var "state") "repeat_pool_unused") (.seq (.assignLocal "repeat" (.field (.var "state") "repeat_pool_unused")) (.assignField (.var "state") "repeat_pool_unused" (.field (.var "repeat") "pool_next"))) (.seq (.callAssign "repeat" "PyMem_Malloc" [(.opaque "sizeof_SRE_REPEAT" [])]) (.ifElse (.unop .not (.var "repeat")) (.ret (.int 0)) .nop))) (.seq (.assignLocal "temp" (.field (.var "state") "repeat_pool_used")) (.seq (.ifElse (.var "temp") (.assignField (.var "temp") "pool_prev" (.var "repeat")) .nop) (.seq (.assignField (.var "repeat") "pool_prev" (.int 0)) (.seq (.assignField (.var "repeat") "pool_next" (.var "temp")) (.seq (.assignField (.var "state") "repeat_pool_used" (.var "repeat")) (.ret (.var "repeat")))))))) }

def c_Modules__sre_sre_c_repeat_pool_malloc_L280_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (((h.fields o_state "repeat_pool_unused")).truthy = true → (((h.setField o_state "repeat_pool_unused" (fieldVal h (h.fields o_state "repeat_pool_unused") "pool_next")).fields o_state "repeat_pool_used")).truthy = true → (callCFuncRet c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn [(CVal.ptr o_state)] h = (h.fields o_state "repeat_pool_unused"))) ∧
    (((h.fields o_state "repeat_pool_unused")).truthy = true → (((h.setField o_state "repeat_pool_unused" (fieldVal h (h.fields o_state "repeat_pool_unused") "pool_next")).fields o_state "repeat_pool_used")).truthy = false → (callCFuncRet c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn [(CVal.ptr o_state)] h = (h.fields o_state "repeat_pool_unused"))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_SRE_REPEAT" [])] h; (((h.fields o_state "repeat_pool_unused")).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_SRE_REPEAT" [])] h; (((h.fields o_state "repeat_pool_unused")).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_state "repeat_pool_used")).truthy = true → (callCFuncRet c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn [(CVal.ptr o_state)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_SRE_REPEAT" [])] h; (((h.fields o_state "repeat_pool_unused")).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_state "repeat_pool_used")).truthy = false → (callCFuncRet c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn [(CVal.ptr o_state)] h = s_1.1)))

theorem c_Modules__sre_sre_c_repeat_pool_malloc_L280_thm : c_Modules__sre_sre_c_repeat_pool_malloc_L280_spec := by unfold c_Modules__sre_sre_c_repeat_pool_malloc_L280_spec c_Modules__sre_sre_c_repeat_pool_malloc_L280_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:502-537` (`getstring`). -/
def c_Modules__sre_sre_c_getstring_L502_fn : CFunc :=
  { name := "getstring"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 502
    lineEnd := 537
    params := ["string", "p_length", "p_isbytes", "p_charsize", "view"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "string")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.exprStmt (.call "PyUnicode_GET_LENGTH" [(.var "string")])) (.seq (.exprStmt (.field (.field (.var "string") "state") "kind")) (.seq (.exprStmt (.int 0)) (.ret (.call "_PyUnicode_DATA" [(.var "string")]))))) .nop) (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "string"), (.var "view"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected string or bytes-like object, got '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "string")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.field (.var "view") "len")) (.seq (.exprStmt (.int 1)) (.seq (.exprStmt (.int 1)) (.seq (.ifElse (.binop .eq (.field (.var "view") "buf") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Buffer is NULL")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.var "view")])) (.seq (.assignField (.var "view") "buf" (.int 0)) (.ret (.int 0))))) .nop) (.ret (.field (.var "view") "buf")))))))) }

def c_Modules__sre_sre_c_getstring_L502_spec : Prop :=
  ∀ (h : CHeap) (o_string : Nat) (a_p_length : CVal) (a_p_isbytes : CVal) (a_p_charsize : CVal) (o_view : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_string)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_string)] s_3.2; ((s_2.1).truthy = true → (callCFuncRet c_Modules__sre_sre_c_getstring_L502_fn [(CVal.ptr o_string), a_p_length, a_p_isbytes, a_p_charsize, (CVal.ptr o_view)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_string), (CVal.ptr o_view), (CVal.int 0)] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sre_sre_c_getstring_L502_fn [(CVal.ptr o_string), a_p_length, a_p_isbytes, a_p_charsize, (CVal.ptr o_view)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sre_sre_c_getstring_L502_fn [(CVal.ptr o_string), a_p_length, a_p_isbytes, a_p_charsize, (CVal.ptr o_view)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_string), (CVal.ptr o_view), (CVal.int 0)] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_3.2.fields o_view "buf") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sre_sre_c_getstring_L502_fn [(CVal.ptr o_string), a_p_length, a_p_isbytes, a_p_charsize, (CVal.ptr o_view)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sre_sre_c_getstring_L502_fn [(CVal.ptr o_string), a_p_length, a_p_isbytes, a_p_charsize, (CVal.ptr o_view)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_string), (CVal.ptr o_view), (CVal.int 0)] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_3.2.fields o_view "buf") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_getstring_L502_fn [(CVal.ptr o_string), a_p_length, a_p_isbytes, a_p_charsize, (CVal.ptr o_view)] h = (s_3.2.fields o_view "buf"))))

theorem c_Modules__sre_sre_c_getstring_L502_thm : c_Modules__sre_sre_c_getstring_L502_spec := by unfold c_Modules__sre_sre_c_getstring_L502_spec c_Modules__sre_sre_c_getstring_L502_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:782-811` (`_sre_SRE_Pattern_prefixmatch_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_fn : CFunc :=
  { name := "_sre_SRE_Pattern_prefixmatch_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 782
    lineEnd := 811
    params := ["self", "cls", "string", "pos", "endpos"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.seq (.ifElse (.unop .not (.call "state_init" [(.unop .addr (.var "state")), (.var "self"), (.var "string"), (.var "pos"), (.var "endpos")])) (.ret (.int 0)) .nop) (.seq (.assignField (.var "state") "ptr" (.field (.var "state") "start")) (.seq (.callAssign "status" "sre_match" [(.unop .addr (.var "state")), (.field (.var "self") "code")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "match" "pattern_new_match" [(.var "module_state"), (.var "self"), (.unop .addr (.var "state")), (.var "status")]) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.var "match"))))))))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_string : CVal) (a_pos : CVal) (a_endpos : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "sre_match" [(evalUnOp .addr CVal.null), ((setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")).fields o_self "code")] (setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")); let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "sre_match" [(evalUnOp .addr CVal.null), ((setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")).fields o_self "code")] (setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")); let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; let s_6 := defaultCEnv "pattern_new_match" [s_2.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null), s_4.1] s_5.2; (((evalUnOp .not s_3.1)).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = s_6.1)))

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_spec c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:827-857` (`_sre_SRE_Pattern_fullmatch_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_fn : CFunc :=
  { name := "_sre_SRE_Pattern_fullmatch_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 827
    lineEnd := 857
    params := ["self", "cls", "string", "pos", "endpos"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.seq (.ifElse (.unop .not (.call "state_init" [(.unop .addr (.var "state")), (.var "self"), (.var "string"), (.var "pos"), (.var "endpos")])) (.ret (.int 0)) .nop) (.seq (.assignField (.var "state") "ptr" (.field (.var "state") "start")) (.seq (.assignField (.var "state") "match_all" (.int 1)) (.seq (.callAssign "status" "sre_match" [(.unop .addr (.var "state")), (.field (.var "self") "code")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "match" "pattern_new_match" [(.var "module_state"), (.var "self"), (.unop .addr (.var "state")), (.var "status")]) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.var "match")))))))))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_string : CVal) (a_pos : CVal) (a_endpos : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "sre_match" [(evalUnOp .addr CVal.null), ((setFieldVal (setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")) CVal.null "match_all" (CVal.int 1)).fields o_self "code")] (setFieldVal (setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")) CVal.null "match_all" (CVal.int 1)); let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "sre_match" [(evalUnOp .addr CVal.null), ((setFieldVal (setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")) CVal.null "match_all" (CVal.int 1)).fields o_self "code")] (setFieldVal (setFieldVal s_3.2 CVal.null "ptr" (fieldVal s_3.2 CVal.null "start")) CVal.null "match_all" (CVal.int 1)); let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; let s_6 := defaultCEnv "pattern_new_match" [s_2.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null), s_4.1] s_5.2; (((evalUnOp .not s_3.1)).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = s_6.1)))

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_spec c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:875-903` (`_sre_SRE_Pattern_search_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_fn : CFunc :=
  { name := "_sre_SRE_Pattern_search_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 875
    lineEnd := 903
    params := ["self", "cls", "string", "pos", "endpos"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.seq (.ifElse (.unop .not (.call "state_init" [(.unop .addr (.var "state")), (.var "self"), (.var "string"), (.var "pos"), (.var "endpos")])) (.ret (.int 0)) .nop) (.seq (.callAssign "status" "sre_search" [(.unop .addr (.var "state")), (.field (.var "self") "code")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "match" "pattern_new_match" [(.var "module_state"), (.var "self"), (.unop .addr (.var "state")), (.var "status")]) (.seq (.exprStmt (.call "state_fini" [(.unop .addr (.var "state"))])) (.ret (.var "match")))))))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_string : CVal) (a_pos : CVal) (a_endpos : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "sre_search" [(evalUnOp .addr CVal.null), (s_3.2.fields o_self "code")] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalUnOp .not s_3.1)).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "state_init" [(evalUnOp .addr CVal.null), (CVal.ptr o_self), a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "sre_search" [(evalUnOp .addr CVal.null), (s_3.2.fields o_self "code")] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; let s_6 := defaultCEnv "pattern_new_match" [s_2.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null), s_4.1] s_5.2; (((evalUnOp .not s_3.1)).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_fn [(CVal.ptr o_self), a_cls, a_string, a_pos, a_endpos] h = s_6.1)))

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_spec c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1018-1041` (`_sre_SRE_Pattern_finditer_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_fn : CFunc :=
  { name := "_sre_SRE_Pattern_finditer_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1018
    lineEnd := 1041
    params := ["self", "cls", "string", "pos", "endpos"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.seq (.callAssign "scanner" "pattern_scanner" [(.var "module_state"), (.var "self"), (.var "string"), (.var "pos"), (.var "endpos")]) (.seq (.ifElse (.unop .not (.var "scanner")) (.ret (.int 0)) .nop) (.seq (.callAssign "search" "PyObject_GetAttrString" [(.var "scanner"), (.str "search")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "scanner")])) (.seq (.ifElse (.unop .not (.var "search")) (.ret (.int 0)) .nop) (.seq (.callAssign "iterator" "PyCallIter_New" [(.var "search"), (.unop .addr (.opaque "Py_None" []))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "search")])) (.ret (.var "iterator")))))))))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_string : CVal) (a_pos : CVal) (a_endpos : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "pattern_scanner" [s_2.1, a_self, a_string, a_pos, a_endpos] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_fn [a_self, a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "pattern_scanner" [s_2.1, a_self, a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "PyObject_GetAttrString" [s_3.1, (CVal.str "search")] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_fn [a_self, a_cls, a_string, a_pos, a_endpos] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; let s_2 := defaultCEnv "get_sre_module_state" [s_1.1] s_1.2; let s_3 := defaultCEnv "pattern_scanner" [s_2.1, a_self, a_string, a_pos, a_endpos] s_2.2; let s_4 := defaultCEnv "PyObject_GetAttrString" [s_3.1, (CVal.str "search")] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyCallIter_New" [s_4.1, (evalUnOp .addr (CVal.opaque "Py_None" []))] s_5.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_fn [a_self, a_cls, a_string, a_pos, a_endpos] h = s_6.1)))

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_spec c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_fn; c_wp_loop

/-- Mirror of `Modules/_sre/sre.c:1725-1774` (`_sre_template_impl`). -/
def c_Modules__sre_sre_c__sre_template_impl_L1725_fn (fuel : Nat) : CFunc :=
  { name := "_sre_template_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1725
    lineEnd := 1774
    params := ["module", "pattern", "template"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.var "module")]) (.seq (.assignLocal "self" (.int 0)) (.seq (.callAssign "n" "PyList_GET_SIZE" [(.var "template")]) (.seq (.ifElse (.binop .or (.binop .eq (.binop .band (.var "n") (.int 1)) (.int 0)) (.binop .lt (.var "n") (.int 1))) .nop .nop) (.seq (.assignLocal "n" (.binop .div (.var "n") (.int 2))) (.seq (.callAssign "self" "_PyObject_GC_NewVar" [(.field (.var "module_state") "Template_Type"), (.var "n")]) (.seq (.ifElse (.unop .not (.var "self")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "chunks" (.binop .add (.int 1) (.binop .mul (.int 2) (.var "n")))) (.seq (.assignField (.var "self") "literal" (.call "_Py_NewRef" [(.index (.field (.var "template") "ob_item") (.int 0))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "index" "PyLong_AsSsize_t" [(.index (.field (.var "template") "ob_item") (.binop .add (.binop .mul (.int 2) (.var "i")) (.int 1)))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "index") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "_Py_SET_SIZE_impl" [(.var "self"), (.var "i")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .lt (.var "index") (.int 0)) (.exprStmt (.call "_Py_SET_SIZE_impl" [(.var "self"), (.var "i")])) .nop) (.seq (.assignField (.index (.field (.var "self") "items") (.var "i")) "index" (.var "index")) (.seq (.assignLocal "literal" (.index (.field (.var "template") "ob_item") (.binop .add (.binop .mul (.int 2) (.var "i")) (.int 2)))) (.seq (.ifElse (.binop .or (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "literal")]), (.binop .shl (.int 1) (.int 28))]) (.unop .not (.call "PyUnicode_GET_LENGTH" [(.var "literal")]))) (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "literal")]), (.binop .shl (.int 1) (.int 27))]) (.unop .not (.call "PyBytes_GET_SIZE" [(.var "literal")])))) (.seq (.assignLocal "literal" (.int 0)) (.assignField (.var "self") "chunks" (.binop .sub (.field (.var "self") "chunks") (.int 1)))) .nop) (.assignField (.index (.field (.var "self") "items") (.var "i")) "literal" (.call "_Py_XNewRef" [(.var "literal")])))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.seq (.ret (.var "self")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "invalid template")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "self")])) (.ret (.int 0)))))))))))))))) }

def c_Modules__sre_sre_c__sre_template_impl_L1725_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_pattern : CVal) (o_template : Nat),
    (let s_1 := defaultCEnv "get_sre_module_state" [a_module] h; let s_2 := defaultCEnv "PyList_GET_SIZE" [(CVal.ptr o_template)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_NewVar" [(fieldVal s_2.2 s_1.1 "Template_Type"), (evalBinOp .div s_2.1 (CVal.int 2))] s_2.2; (((evalBinOp .or (evalBinOp .eq (evalBinOp .band s_2.1 (CVal.int 1)) (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__sre_template_impl_L1725_fn (fuel + 2)) [a_module, a_pattern, (CVal.ptr o_template)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_sre_module_state" [a_module] h; let s_2 := defaultCEnv "PyList_GET_SIZE" [(CVal.ptr o_template)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_NewVar" [(fieldVal s_2.2 s_1.1 "Template_Type"), (evalBinOp .div s_2.1 (CVal.int 2))] s_2.2; (((evalBinOp .or (evalBinOp .eq (evalBinOp .band s_2.1 (CVal.int 1)) (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .div s_2.1 (CVal.int 2)))).truthy = false → (callCFuncRet (c_Modules__sre_sre_c__sre_template_impl_L1725_fn (fuel + 2)) [a_module, a_pattern, (CVal.ptr o_template)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "get_sre_module_state" [a_module] h; let s_2 := defaultCEnv "PyList_GET_SIZE" [(CVal.ptr o_template)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_NewVar" [(fieldVal s_2.2 s_1.1 "Template_Type"), (evalBinOp .div s_2.1 (CVal.int 2))] s_2.2; (((evalBinOp .or (evalBinOp .eq (evalBinOp .band s_2.1 (CVal.int 1)) (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__sre_sre_c__sre_template_impl_L1725_fn (fuel + 2)) [a_module, a_pattern, (CVal.ptr o_template)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_sre_module_state" [a_module] h; let s_2 := defaultCEnv "PyList_GET_SIZE" [(CVal.ptr o_template)] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_NewVar" [(fieldVal s_2.2 s_1.1 "Template_Type"), (evalBinOp .div s_2.1 (CVal.int 2))] s_2.2; (((evalBinOp .or (evalBinOp .eq (evalBinOp .band s_2.1 (CVal.int 1)) (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .div s_2.1 (CVal.int 2)))).truthy = false → (callCFuncRet (c_Modules__sre_sre_c__sre_template_impl_L1725_fn (fuel + 2)) [a_module, a_pattern, (CVal.ptr o_template)] h = s_3.1)))

theorem c_Modules__sre_sre_c__sre_template_impl_L1725_thm : c_Modules__sre_sre_c__sre_template_impl_L1725_spec := by unfold c_Modules__sre_sre_c__sre_template_impl_L1725_spec c_Modules__sre_sre_c__sre_template_impl_L1725_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:330-347` (`string_intern`). -/
def c_Modules_pyexpat_c_string_intern_L330_fn : CFunc :=
  { name := "string_intern"
    pyFile := "Modules/pyexpat.c"
    lineStart := 330
    lineEnd := 347
    params := ["self", "str"]
    body := (.seq (.callAssign "result" "conv_string_to_unicode" [(.var "str")]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.var "result")) .nop) (.seq (.ifElse (.unop .not (.field (.var "self") "intern")) (.ret (.var "result")) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.call "PyDict_GetItemRef" [(.field (.var "self") "intern"), (.var "result"), (.unop .addr (.var "value"))]) (.int 0)) (.binop .eq (.call "PyDict_SetItem" [(.field (.var "self") "intern"), (.var "result"), (.var "result")]) (.int 0))) (.ret (.var "result")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .ne (.var "value") (.int 0)) (.unop .not (.call "PyErr_Occurred" [])))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.ret (.var "value")))))))) }

def c_Modules_pyexpat_c_string_intern_L330_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_str : CVal),
    (let s_1 := defaultCEnv "conv_string_to_unicode" [a_str] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_pyexpat_c_string_intern_L330_fn [(CVal.ptr o_self), a_str] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "conv_string_to_unicode" [a_str] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "intern"))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_string_intern_L330_fn [(CVal.ptr o_self), a_str] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "conv_string_to_unicode" [a_str] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_self "intern"), s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [(s_2.2.fields o_self "intern"), s_1.1, s_1.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "intern"))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_string_intern_L330_fn [(CVal.ptr o_self), a_str] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "conv_string_to_unicode" [a_str] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_self "intern"), s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [(s_2.2.fields o_self "intern"), s_1.1, s_1.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "intern"))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) (evalBinOp .eq s_3.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_string_intern_L330_fn [(CVal.ptr o_self), a_str] h = CVal.null)))

theorem c_Modules_pyexpat_c_string_intern_L330_thm : c_Modules_pyexpat_c_string_intern_L330_spec := by unfold c_Modules_pyexpat_c_string_intern_L330_spec c_Modules_pyexpat_c_string_intern_L330_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:661-690` (`conv_content_model`). -/
def c_Modules_pyexpat_c_conv_content_model_L661_fn (fuel : Nat) : CFunc :=
  { name := "conv_content_model"
    pyFile := "Modules/pyexpat.c"
    lineStart := 661
    lineEnd := 690
    params := ["model", "conv_string"]
    body := (.seq (.ifElse (.call "_Py_EnterRecursiveCall" [(.str " in conv_content_model")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "children" "PyTuple_New" [(.field (.var "model") "numchildren")]) (.seq (.ifElse (.binop .ne (.var "children") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "model") "numchildren") (.int 2147483647))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "model") "numchildren")) (.seq (.seq (.callAssign "child" "conv_content_model" [(.unop .addr (.index (.field (.var "model") "children") (.var "i"))), (.var "conv_string")]) (.seq (.ifElse (.binop .eq (.var "child") (.int 0)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "children")])) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "children"), (.var "i"), (.var "child")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.callAssign "result" "Py_BuildValue" [(.str "(iiO&N)"), (.field (.var "model") "type"), (.field (.var "model") "quant"), (.var "conv_string"), (.field (.var "model") "name"), (.var "children")]))) .nop) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.ret (.var "result"))))))) }

def c_Modules_pyexpat_c_conv_content_model_L661_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_model : Nat) (a_conv_string : CVal),
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " in conv_content_model")] h; ((s_1.1).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_conv_content_model_L661_fn (fuel + 2)) [(CVal.ptr o_model), a_conv_string] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " in conv_content_model")] h; let s_2 := defaultCEnv "PyTuple_New" [(s_1.2.fields o_model "numchildren")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(iiO&N)"), (s_2.2.fields o_model "type"), (s_2.2.fields o_model "quant"), a_conv_string, (s_2.2.fields o_model "name"), s_2.1] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_model "numchildren"))).truthy = false → (callCFuncRet (c_Modules_pyexpat_c_conv_content_model_L661_fn (fuel + 2)) [(CVal.ptr o_model), a_conv_string] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " in conv_content_model")] h; let s_2 := defaultCEnv "PyTuple_New" [(s_1.2.fields o_model "numchildren")] s_1.2; let s_3 := defaultCEnv "conv_content_model" [(evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_model "children") (CVal.int 0))), a_conv_string] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XDECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_3.1] s_4.2; let s_6 := defaultCEnv "Py_BuildValue" [(CVal.str "(iiO&N)"), (s_5.2.fields o_model "type"), (s_5.2.fields o_model "quant"), a_conv_string, (s_5.2.fields o_model "name"), s_2.1] s_5.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_model "numchildren"))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_5.2.fields o_model "numchildren"))).truthy = false → (callCFuncRet (c_Modules_pyexpat_c_conv_content_model_L661_fn (fuel + 2)) [(CVal.ptr o_model), a_conv_string] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " in conv_content_model")] h; let s_2 := defaultCEnv "PyTuple_New" [(s_1.2.fields o_model "numchildren")] s_1.2; let s_3 := defaultCEnv "conv_content_model" [(evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_model "children") (CVal.int 0))), a_conv_string] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_3.1] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "(iiO&N)"), (s_4.2.fields o_model "type"), (s_4.2.fields o_model "quant"), a_conv_string, (s_4.2.fields o_model "name"), s_2.1] s_4.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_model "numchildren"))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_4.2.fields o_model "numchildren"))).truthy = false → (callCFuncRet (c_Modules_pyexpat_c_conv_content_model_L661_fn (fuel + 2)) [(CVal.ptr o_model), a_conv_string] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_EnterRecursiveCall" [(CVal.str " in conv_content_model")] h; let s_2 := defaultCEnv "PyTuple_New" [(s_1.2.fields o_model "numchildren")] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_pyexpat_c_conv_content_model_L661_fn (fuel + 2)) [(CVal.ptr o_model), a_conv_string] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_conv_content_model_L661_thm : c_Modules_pyexpat_c_conv_content_model_L661_spec := by unfold c_Modules_pyexpat_c_conv_content_model_L661_spec c_Modules_pyexpat_c_conv_content_model_L661_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1273-1285` (`pyexpat_xmlparser_UseForeignDTD_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_fn : CFunc :=
  { name := "pyexpat_xmlparser_UseForeignDTD_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1273
    lineEnd := 1285
    params := ["self", "cls", "flag"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "rc" "PyExpat_XML_UseForeignDTD" [(.field (.var "self") "itself"), (.ite (.var "flag") (.int 1) (.int 0))]) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.ret (.call "set_error" [(.var "state"), (.var "self"), (.var "rc")])) .nop) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_flag : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyExpat_XML_UseForeignDTD" [(s_1.2.fields o_self "itself"), (if (a_flag).truthy then ((CVal.int 1), s_1.2) else ((CVal.int 0), s_1.2)).1] (if (a_flag).truthy then ((CVal.int 1), s_1.2) else ((CVal.int 0), s_1.2)).2; let s_3 := defaultCEnv "set_error" [s_1.1, (CVal.ptr o_self), s_2.1] s_2.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_fn [(CVal.ptr o_self), a_cls, a_flag] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyExpat_XML_UseForeignDTD" [(s_1.2.fields o_self "itself"), (if (a_flag).truthy then ((CVal.int 1), s_1.2) else ((CVal.int 0), s_1.2)).1] (if (a_flag).truthy then ((CVal.int 1), s_1.2) else ((CVal.int 0), s_1.2)).2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_fn [(CVal.ptr o_self), a_cls, a_flag] h = (CVal.opaque "Py_None" []))))

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_spec c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1307-1329` (`set_maximum_amplification`). -/
def c_Modules_pyexpat_c_set_maximum_amplification_L1307_fn : CFunc :=
  { name := "set_maximum_amplification"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1307
    lineEnd := 1329
    params := ["self", "cls", "max_factor", "setter"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "self") "itself") (.int 0))])) (.seq (.ifElse (.binop .eq (.call "setter" [(.field (.var "self") "itself"), (.var "max_factor")]) (.int 1)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.assignLocal "message" (.ite (.binop .or (.call "__builtin_isnan" [(.var "max_factor")]) (.binop .lt (.var "max_factor") (.opaque "float_1" []))) (.str "'max_factor' must be at least 1.0") (.str "parser must be a root parser"))) (.ret (.call "set_invalid_arg" [(.var "state"), (.var "self"), (.var "message")])))))) }

def c_Modules_pyexpat_c_set_maximum_amplification_L1307_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_max_factor : CVal) (a_setter : CVal),
    (let s_1 := defaultCEnv "setter" [(h.fields o_self "itself"), a_max_factor] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_set_maximum_amplification_L1307_fn [(CVal.ptr o_self), a_cls, a_max_factor, a_setter] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "setter" [(h.fields o_self "itself"), a_max_factor] h; let s_2 := defaultCEnv "PyType_GetModuleState" [a_cls] s_1.2; let s_3 := defaultCEnv "__builtin_isnan" [a_max_factor] s_2.2; let s_4 := defaultCEnv "set_invalid_arg" [s_2.1, (CVal.ptr o_self), (if ((evalBinOp .or s_3.1 (evalBinOp .lt a_max_factor (CVal.opaque "float_1" [])))).truthy then ((CVal.str "'max_factor' must be at least 1.0"), s_3.2) else ((CVal.str "parser must be a root parser"), s_3.2)).1] (if ((evalBinOp .or s_3.1 (evalBinOp .lt a_max_factor (CVal.opaque "float_1" [])))).truthy then ((CVal.str "'max_factor' must be at least 1.0"), s_3.2) else ((CVal.str "parser must be a root parser"), s_3.2)).2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_set_maximum_amplification_L1307_fn [(CVal.ptr o_self), a_cls, a_max_factor, a_setter] h = s_4.1)))

theorem c_Modules_pyexpat_c_set_maximum_amplification_L1307_thm : c_Modules_pyexpat_c_set_maximum_amplification_L1307_spec := by unfold c_Modules_pyexpat_c_set_maximum_amplification_L1307_spec c_Modules_pyexpat_c_set_maximum_amplification_L1307_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2072-2095` (`init_handler_descrs`). -/
def c_Modules_pyexpat_c_init_handler_descrs_L2072_fn (fuel : Nat) : CFunc :=
  { name := "init_handler_descrs"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2072
    lineEnd := 2095
    params := ["state"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "state") "xml_parse_type") "tp_version_tag") (.int 0))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "handler_info") (.var "i")) "name") (.int 0)) (.seq (.seq (.assignLocal "hi" (.unop .addr (.index (.var "handler_info") (.var "i")))) (.seq (.assignField (.field (.var "hi") "getset") "name" (.field (.var "hi") "name")) (.seq (.assignField (.field (.var "hi") "getset") "get" (.var "xmlparse_handler_getter")) (.seq (.assignField (.field (.var "hi") "getset") "set" (.var "xmlparse_handler_setter")) (.seq (.assignField (.field (.var "hi") "getset") "closure" (.unop .addr (.index (.var "handler_info") (.var "i")))) (.seq (.callAssign "descr" "PyDescr_NewGetSet" [(.field (.var "state") "xml_parse_type"), (.unop .addr (.field (.var "hi") "getset"))]) (.seq (.ifElse (.binop .eq (.var "descr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetDefaultRef" [(.field (.field (.var "state") "xml_parse_type") "tp_dict"), (.field (.var "descr") "d_name"), (.var "descr"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descr")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descr")])))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Modules_pyexpat_c_init_handler_descrs_L2072_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat),
    (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_pyexpat_c_init_handler_descrs_L2072_fn (fuel + 2)) [(CVal.ptr o_state)] h = (CVal.int 0)))

theorem c_Modules_pyexpat_c_init_handler_descrs_L2072_thm : c_Modules_pyexpat_c_init_handler_descrs_L2072_spec := by unfold c_Modules_pyexpat_c_init_handler_descrs_L2072_spec c_Modules_pyexpat_c_init_handler_descrs_L2072_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2098-2126` (`add_submodule`). -/
def c_Modules_pyexpat_c_add_submodule_L2098_fn : CFunc :=
  { name := "add_submodule"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2098
    lineEnd := 2126
    params := ["mod", "fullname"]
    body := (.seq (.assignLocal "name" (.binop .add (.call "strrchr" [(.var "fullname"), (.int 46)]) (.int 1))) (.seq (.callAssign "submodule" "PyModule_New" [(.var "fullname")]) (.seq (.ifElse (.binop .eq (.var "submodule") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod_name" "PyUnicode_FromString" [(.var "fullname")]) (.seq (.ifElse (.binop .eq (.var "mod_name") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "submodule")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyImport_SetModule" [(.var "mod_name"), (.var "submodule")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "submodule")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod_name")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod_name")])) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "mod"), (.var "name"), (.var "submodule")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "submodule")))))))))) }

def c_Modules_pyexpat_c_add_submodule_L2098_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_fullname : CVal),
    (let s_1 := defaultCEnv "strrchr" [a_fullname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyModule_New" [a_fullname] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_submodule_L2098_fn [a_mod, a_fullname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_fullname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyModule_New" [a_fullname] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [a_fullname] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_submodule_L2098_fn [a_mod, a_fullname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_fullname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyModule_New" [a_fullname] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [a_fullname] s_2.2; let s_4 := defaultCEnv "_PyImport_SetModule" [s_3.1, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_submodule_L2098_fn [a_mod, a_fullname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_fullname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyModule_New" [a_fullname] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [a_fullname] s_2.2; let s_4 := defaultCEnv "_PyImport_SetModule" [s_3.1, s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyModule_Add" [a_mod, (evalBinOp .add s_1.1 (CVal.int 1)), s_2.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_submodule_L2098_fn [a_mod, a_fullname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strrchr" [a_fullname, (CVal.int 46)] h; let s_2 := defaultCEnv "PyModule_New" [a_fullname] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [a_fullname] s_2.2; let s_4 := defaultCEnv "_PyImport_SetModule" [s_3.1, s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyModule_Add" [a_mod, (evalBinOp .add s_1.1 (CVal.int 1)), s_2.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_add_submodule_L2098_fn [a_mod, a_fullname] h = s_2.1)))

theorem c_Modules_pyexpat_c_add_submodule_L2098_thm : c_Modules_pyexpat_c_add_submodule_L2098_spec := by unfold c_Modules_pyexpat_c_add_submodule_L2098_spec c_Modules_pyexpat_c_add_submodule_L2098_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2599-2613` (`clear_handlers`). -/
def c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel : Nat) : CFunc :=
  { name := "clear_handlers"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2599
    lineEnd := 2613
    params := ["self", "initial"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "handlers") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "handler_info") (.var "i")) "name") (.int 0)) (.seq (.ifElse (.var "initial") (.assignIndex (.field (.var "self") "handlers") (.var "i") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.index (.field (.var "self") "handlers") (.var "i")))])) (.exprStmt (.call "CALL_XML_HANDLER_SETTER" [(.unop .addr (.index (.var "handler_info") (.var "i"))), (.field (.var "self") "itself"), (.int 0)])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) }

def c_Modules_pyexpat_c_clear_handlers_L2599_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_initial : CVal),
    (((evalBinOp .eq (h.fields o_self "handlers") (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel + 2)) [(CVal.ptr o_self), a_initial] h = CVal.void)) ∧
    (((evalBinOp .eq (h.fields o_self "handlers") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel + 2)) [(CVal.ptr o_self), a_initial] h) = h)) ∧
    (((evalBinOp .eq (h.fields o_self "handlers") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → (a_initial).truthy = true → ((evalBinOp .ne (fieldVal (setIndexVal h (h.fields o_self "handlers") (CVal.int 0) (CVal.int 0)) (indexVal (setIndexVal h (h.fields o_self "handlers") (CVal.int 0) (CVal.int 0)) CVal.null (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel + 2)) [(CVal.ptr o_self), a_initial] h).fields = ((setIndexVal h (h.fields o_self "handlers") (CVal.int 0) (CVal.int 0))).fields ∧ (callCFuncHeap (c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel + 2)) [(CVal.ptr o_self), a_initial] h).exc = ((setIndexVal h (h.fields o_self "handlers") (CVal.int 0) (CVal.int 0))).exc)) ∧
    (let s_1 := defaultCEnv "CALL_XML_HANDLER_SETTER" [(evalUnOp .addr (indexVal h CVal.null (CVal.int 0))), (h.fields o_self "itself"), (CVal.int 0)] h; (((evalBinOp .eq (h.fields o_self "handlers") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → (a_initial).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 CVal.null (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel + 2)) [(CVal.ptr o_self), a_initial] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules_pyexpat_c_clear_handlers_L2599_fn (fuel + 2)) [(CVal.ptr o_self), a_initial] h).exc = (s_1.2).exc)))

theorem c_Modules_pyexpat_c_clear_handlers_L2599_thm : c_Modules_pyexpat_c_clear_handlers_L2599_spec := by unfold c_Modules_pyexpat_c_clear_handlers_L2599_spec c_Modules_pyexpat_c_clear_handlers_L2599_fn; c_wp_loop

/-- Mirror of `Modules/_io/textio.c:248-268` (`_io_IncrementalNewlineDecoder___init___impl`). -/
def c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn : CFunc :=
  { name := "_io_IncrementalNewlineDecoder___init___impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 248
    lineEnd := 268
    params := ["self", "decoder", "translate", "errors"]
    body := (.seq (.ifElse (.binop .eq (.var "errors") (.int 0)) (.assignLocal "errors" (.unop .addr (.opaque "_Py_ID:strict" []))) (.callAssign "errors" "__cwp_Py_NewRef" [(.var "errors")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "errors")), (.var "errors")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "decoder")), (.call "__cwp_Py_NewRef" [(.var "decoder")])])) (.seq (.assignField (.var "self") "translate" (.ite (.var "translate") (.int 1) (.int 0))) (.seq (.assignField (.var "self") "seennl" (.int 0)) (.seq (.assignField (.var "self") "pendingcr" (.int 0)) (.ret (.int 0)))))))) }

def c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_decoder : Nat) (a_translate : CVal) (a_errors : CVal),
    (((evalBinOp .eq a_errors (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn [(CVal.ptr o_self), (CVal.ptr o_decoder), a_translate, a_errors] h).fields o_self "translate" = (if (a_translate).truthy then ((CVal.int 1), (h.incRef o_decoder)) else ((CVal.int 0), (h.incRef o_decoder))).1 ∧ (callCFuncHeap c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn [(CVal.ptr o_self), (CVal.ptr o_decoder), a_translate, a_errors] h).fields o_self "seennl" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn [(CVal.ptr o_self), (CVal.ptr o_decoder), a_translate, a_errors] h).fields o_self "pendingcr" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "pendingcr" → f' ≠ "seennl" → f' ≠ "translate" → (callCFuncHeap c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn [(CVal.ptr o_self), (CVal.ptr o_decoder), a_translate, a_errors] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn [(CVal.ptr o_self), (CVal.ptr o_decoder), a_translate, a_errors] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_errors (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn [(CVal.ptr o_self), (CVal.ptr o_decoder), a_translate, a_errors] h = (CVal.int 0)))

theorem c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_thm : c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_spec := by unfold c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_spec c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_fn; c_wp_loop

/-- Mirror of `Modules/_io/textio.c:639-663` (`incrementalnewlinedecoder_newlines_get`). -/
def c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn : CFunc :=
  { name := "incrementalnewlinedecoder_newlines_get"
    pyFile := "Modules/_io/textio.c"
    lineStart := 639
    lineEnd := 663
    params := ["op", "_unused_context"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "errors") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "IncrementalNewlineDecoder.__init__() not called")])) (.ret (.int 0))) .nop) (.switch (.field (.var "self") "seennl") [(1, (.ret (.call "PyUnicode_FromString" [(.str "\\r")]))), (2, (.ret (.call "PyUnicode_FromString" [(.str "\\n")]))), (4, (.ret (.call "PyUnicode_FromString" [(.str "\\r\\n")])))] (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_context : CVal),
    (((evalBinOp .eq (h.fields o_op "errors") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn [(CVal.ptr o_op), a__unused_context] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn [(CVal.ptr o_op), a__unused_context] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "\\r")] h; (((evalBinOp .eq (h.fields o_op "errors") (CVal.int 0))).truthy = false → (h.fields o_op "seennl") = CVal.int 1 → (callCFuncRet c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn [(CVal.ptr o_op), a__unused_context] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "\\n")] h; (((evalBinOp .eq (h.fields o_op "errors") (CVal.int 0))).truthy = false → (h.fields o_op "seennl") = CVal.int 2 → (callCFuncRet c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn [(CVal.ptr o_op), a__unused_context] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "\\r\\n")] h; (((evalBinOp .eq (h.fields o_op "errors") (CVal.int 0))).truthy = false → (h.fields o_op "seennl") = CVal.int 4 → (callCFuncRet c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn [(CVal.ptr o_op), a__unused_context] h = s_1.1))) ∧
    (((evalBinOp .eq (h.fields o_op "errors") (CVal.int 0))).truthy = false → (∀ k ∈ [1, 2, 4], (h.fields o_op "seennl") ≠ CVal.int k) → (callCFuncRet c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn [(CVal.ptr o_op), a__unused_context] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_thm : c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_spec := by unfold c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_spec c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_fn; c_wp_loop

/-- Mirror of `Modules/_io/textio.c:999-1015` (`_textiowrapper_decode`). -/
def c_Modules__io_textio_c__textiowrapper_decode_L999_fn : CFunc :=
  { name := "_textiowrapper_decode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 999
    lineEnd := 1015
    params := ["state", "decoder", "bytes", "eof"]
    body := (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "decoder"), (.field (.var "state") "PyIncrementalNewlineDecoder_Type")]) (.callAssign "chars" "_PyIncrementalNewlineDecoder_decode" [(.var "decoder"), (.var "bytes"), (.var "eof")]) (.callAssign "chars" "PyObject_CallMethodObjArgs" [(.var "decoder"), (.unop .addr (.opaque "_Py_ID:decode" [])), (.var "bytes"), (.ite (.var "eof") (.unop .addr (.bool true)) (.unop .addr (.bool false))), (.int 0)])) (.seq (.ifElse (.binop .lt (.call "check_decoded" [(.var "chars")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "chars")))) }

def c_Modules__io_textio_c__textiowrapper_decode_L999_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_decoder : Nat) (a_bytes : CVal) (a_eof : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_decoder), (h.fields o_state "PyIncrementalNewlineDecoder_Type")] h; let s_2 := defaultCEnv "_PyIncrementalNewlineDecoder_decode" [(CVal.ptr o_decoder), a_bytes, a_eof] s_1.2; let s_3 := defaultCEnv "check_decoded" [s_2.1] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decode_L999_fn [(CVal.ptr o_state), (CVal.ptr o_decoder), a_bytes, a_eof] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_decoder), (h.fields o_state "PyIncrementalNewlineDecoder_Type")] h; let s_2 := defaultCEnv "_PyIncrementalNewlineDecoder_decode" [(CVal.ptr o_decoder), a_bytes, a_eof] s_1.2; let s_3 := defaultCEnv "check_decoded" [s_2.1] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decode_L999_fn [(CVal.ptr o_state), (CVal.ptr o_decoder), a_bytes, a_eof] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_decoder), (h.fields o_state "PyIncrementalNewlineDecoder_Type")] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [(CVal.ptr o_decoder), (evalUnOp .addr (CVal.opaque "_Py_ID:decode" [])), a_bytes, (if (a_eof).truthy then ((evalUnOp .addr (CVal.bool true)), s_1.2) else ((evalUnOp .addr (CVal.bool false)), s_1.2)).1, (CVal.int 0)] (if (a_eof).truthy then ((evalUnOp .addr (CVal.bool true)), s_1.2) else ((evalUnOp .addr (CVal.bool false)), s_1.2)).2; let s_3 := defaultCEnv "check_decoded" [s_2.1] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decode_L999_fn [(CVal.ptr o_state), (CVal.ptr o_decoder), a_bytes, a_eof] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_decoder), (h.fields o_state "PyIncrementalNewlineDecoder_Type")] h; let s_2 := defaultCEnv "PyObject_CallMethodObjArgs" [(CVal.ptr o_decoder), (evalUnOp .addr (CVal.opaque "_Py_ID:decode" [])), a_bytes, (if (a_eof).truthy then ((evalUnOp .addr (CVal.bool true)), s_1.2) else ((evalUnOp .addr (CVal.bool false)), s_1.2)).1, (CVal.int 0)] (if (a_eof).truthy then ((evalUnOp .addr (CVal.bool true)), s_1.2) else ((evalUnOp .addr (CVal.bool false)), s_1.2)).2; let s_3 := defaultCEnv "check_decoded" [s_2.1] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__textiowrapper_decode_L999_fn [(CVal.ptr o_state), (CVal.ptr o_decoder), a_bytes, a_eof] h = s_2.1)))

theorem c_Modules__io_textio_c__textiowrapper_decode_L999_thm : c_Modules__io_textio_c__textiowrapper_decode_L999_spec := by unfold c_Modules__io_textio_c__textiowrapper_decode_L999_spec c_Modules__io_textio_c__textiowrapper_decode_L999_fn; c_wp_loop

/-- Mirror of `Modules/_io/textio.c:1095-1125` (`io_check_errors`). -/
def c_Modules__io_textio_c_io_check_errors_L1095_fn : CFunc :=
  { name := "io_check_errors"
    pyFile := "Modules/_io/textio.c"
    lineStart := 1095
    lineEnd := 1125
    params := ["errors"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "errors") (.int 0)) (.binop .ne (.var "errors") (.unop .addr (.opaque "Py_None" []))))])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.unop .not (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "dev_mode")) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.field (.field (.field (.var "interp") "unicode") "fs_codec") "encoding")) (.ret (.int 0)) .nop) (.seq (.callAssign "name" "_PyUnicode_AsUTF8NoNUL" [(.var "errors")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "handler" "PyCodec_LookupError" [(.var "name")]) (.seq (.ifElse (.binop .ne (.var "handler") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "handler")])) (.ret (.int 0))) .nop) (.ret (.unop .neg (.int 1))))))))))) }

def c_Modules__io_textio_c_io_check_errors_L1095_spec : Prop :=
  ∀ (h : CHeap) (a_errors : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; (((evalUnOp .not (fieldVal s_2.2 s_2.1 "dev_mode"))).truthy = true → (callCFuncRet c_Modules__io_textio_c_io_check_errors_L1095_fn [a_errors] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; (((evalUnOp .not (fieldVal s_2.2 s_2.1 "dev_mode"))).truthy = false → ((evalUnOp .not (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "unicode") "fs_codec") "encoding"))).truthy = true → (callCFuncRet c_Modules__io_textio_c_io_check_errors_L1095_fn [a_errors] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_errors] s_2.2; (((evalUnOp .not (fieldVal s_2.2 s_2.1 "dev_mode"))).truthy = false → ((evalUnOp .not (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "unicode") "fs_codec") "encoding"))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_io_check_errors_L1095_fn [a_errors] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_errors] s_2.2; let s_4 := defaultCEnv "PyCodec_LookupError" [s_3.1] s_3.2; (((evalUnOp .not (fieldVal s_2.2 s_2.1 "dev_mode"))).truthy = false → ((evalUnOp .not (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "unicode") "fs_codec") "encoding"))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_io_check_errors_L1095_fn [a_errors] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_errors] s_2.2; let s_4 := defaultCEnv "PyCodec_LookupError" [s_3.1] s_3.2; (((evalUnOp .not (fieldVal s_2.2 s_2.1 "dev_mode"))).truthy = false → ((evalUnOp .not (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "unicode") "fs_codec") "encoding"))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c_io_check_errors_L1095_fn [a_errors] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__io_textio_c_io_check_errors_L1095_thm : c_Modules__io_textio_c_io_check_errors_L1095_spec := by unfold c_Modules__io_textio_c_io_check_errors_L1095_spec c_Modules__io_textio_c_io_check_errors_L1095_fn; c_wp_loop

/-- Mirror of `Modules/_io/textio.c:2506-2527` (`textiowrapper_parse_cookie`). -/
def c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_fn : CFunc :=
  { name := "textiowrapper_parse_cookie"
    pyFile := "Modules/_io/textio.c"
    lineStart := 2506
    lineEnd := 2527
    params := ["cookie", "cookieObj"]
    body := (.seq (.callAssign "cookieLong" "PyNumber_Long" [(.var "cookieObj")]) (.seq (.ifElse (.binop .eq (.var "cookieLong") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyLong_AsByteArray" [(.var "cookieLong"), (.var "buffer"), (.opaque "sizeof_" []), (.int 1), (.int 0), (.int 1)]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cookieLong")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cookieLong")])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.field (.var "cookie") "start_pos")), (.binop .add (.var "buffer") (.int 0)), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.field (.var "cookie") "dec_flags")), (.binop .add (.var "buffer") (.opaque "sizeof_Py_off_t" [])), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.field (.var "cookie") "bytes_to_feed")), (.binop .add (.var "buffer") (.binop .add (.opaque "sizeof_Py_off_t" []) (.opaque "sizeof_int" []))), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.field (.var "cookie") "chars_to_skip")), (.binop .add (.var "buffer") (.binop .add (.opaque "sizeof_Py_off_t" []) (.binop .mul (.int 2) (.opaque "sizeof_int" [])))), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.field (.var "cookie") "need_eof")), (.binop .add (.var "buffer") (.binop .add (.opaque "sizeof_Py_off_t" []) (.binop .mul (.int 3) (.opaque "sizeof_int" [])))), (.opaque "sizeof_" [])])) (.ret (.int 0))))))))))) }

def c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_spec : Prop :=
  ∀ (h : CHeap) (o_cookie : Nat) (a_cookieObj : CVal),
    (let s_1 := defaultCEnv "PyNumber_Long" [a_cookieObj] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_fn [(CVal.ptr o_cookie), a_cookieObj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyNumber_Long" [a_cookieObj] h; let s_2 := defaultCEnv "_PyLong_AsByteArray" [s_1.1, CVal.null, (CVal.opaque "sizeof_" []), (CVal.int 1), (CVal.int 0), (CVal.int 1)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_fn [(CVal.ptr o_cookie), a_cookieObj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyNumber_Long" [a_cookieObj] h; let s_2 := defaultCEnv "_PyLong_AsByteArray" [s_1.1, CVal.null, (CVal.opaque "sizeof_" []), (CVal.int 1), (CVal.int 0), (CVal.int 1)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_fn [(CVal.ptr o_cookie), a_cookieObj] h = (CVal.int 0))))

theorem c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_thm : c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_spec := by unfold c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_spec c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-bltinmodule-c-builtin-chr-L790"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_chr"]
    statement := "builtin_chr satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:790-811"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_chr_L790_spec
    thm := some ``c_Python_bltinmodule_c_builtin_chr_L790_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-getattr-L1315"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_getattr"]
    statement := "builtin_getattr satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:1315-1334"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_getattr_L1315_spec
    thm := some ``c_Python_bltinmodule_c_builtin_getattr_L1315_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-globals-impl-L1356"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_globals_impl"]
    statement := "builtin_globals_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:1356-1374"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_globals_impl_L1356_spec
    thm := some ``c_Python_bltinmodule_c_builtin_globals_impl_L1356_thm },
  { id := "c-wp-Python-bltinmodule-c-map-reduce-L1662"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["map_reduce"]
    statement := "map_reduce satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/bltinmodule.c:1662-1680"
    status := .proven
    prop := ``c_Python_bltinmodule_c_map_reduce_L1662_spec
    thm := some ``c_Python_bltinmodule_c_map_reduce_L1662_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-iter-L1898"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_iter"]
    statement := "builtin_iter satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:1898-1914"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_iter_L1898_spec
    thm := some ``c_Python_bltinmodule_c_builtin_iter_L1898_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-anext-impl-L1958"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_anext_impl"]
    statement := "builtin_anext_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:1958-1985"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_anext_impl_L1958_spec
    thm := some ``c_Python_bltinmodule_c_builtin_anext_impl_L1958_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-round-impl-L2695"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_round_impl"]
    statement := "builtin_round_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/bltinmodule.c:2695-2712"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_round_impl_L2695_spec
    thm := some ``c_Python_bltinmodule_c_builtin_round_impl_L2695_thm },
  { id := "c-wp-Python-fileutils-c-Py-closerange-L3065"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_closerange"]
    statement := "_Py_closerange satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/fileutils.c:3065-3101"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_closerange_L3065_spec
    thm := some ``c_Python_fileutils_c__Py_closerange_L3065_thm },
  { id := "c-wp-Modules-sre-sre-c-validate-outer-L2246"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_validate_outer"]
    statement := "_validate_outer satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2246-2252"
    status := .proven
    prop := ``c_Modules__sre_sre_c__validate_outer_L2246_spec
    thm := some ``c_Modules__sre_sre_c__validate_outer_L2246_thm },
  { id := "c-wp-Modules-sre-sre-c-validate-L2255"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_validate"]
    statement := "_validate satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2255-2265"
    status := .proven
    prop := ``c_Modules__sre_sre_c__validate_L2255_spec
    thm := some ``c_Modules__sre_sre_c__validate_L2255_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Match-expand-impl-L2390"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Match_expand_impl"]
    statement := "_sre_SRE_Match_expand_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2390-2401"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Match_expand_impl_L2390_thm },
  { id := "c-wp-Modules-sre-sre-c-match-repr-L2709"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["match_repr"]
    statement := "match_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2709-2722"
    status := .proven
    prop := ``c_Modules__sre_sre_c_match_repr_L2709_spec
    thm := some ``c_Modules__sre_sre_c_match_repr_L2709_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-scanner-L2957"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_scanner"]
    statement := "pattern_scanner satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:2957-2983"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_scanner_L2957_spec
    thm := some ``c_Modules__sre_sre_c_pattern_scanner_L2957_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-hash-L3089"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_hash"]
    statement := "pattern_hash satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:3089-3111"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_hash_L3089_spec
    thm := some ``c_Modules__sre_sre_c_pattern_hash_L3089_thm },
  { id := "c-wp-Modules-pyexpat-c-set-error-L219"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_error"]
    statement := "set_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:219-223"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_error_L219_spec
    thm := some ``c_Modules_pyexpat_c_set_error_L219_thm },
  { id := "c-wp-Modules-pyexpat-c-set-invalid-arg-L227"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_invalid_arg"]
    statement := "set_invalid_arg satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:227-231"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_invalid_arg_L227_spec
    thm := some ``c_Modules_pyexpat_c_set_invalid_arg_L227_thm },
  { id := "c-wp-Modules-sre-sre-c-repeat-pool-malloc-L280"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["repeat_pool_malloc"]
    statement := "repeat_pool_malloc satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sre/sre.c:280-306"
    status := .proven
    prop := ``c_Modules__sre_sre_c_repeat_pool_malloc_L280_spec
    thm := some ``c_Modules__sre_sre_c_repeat_pool_malloc_L280_thm },
  { id := "c-wp-Modules-sre-sre-c-getstring-L502"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["getstring"]
    statement := "getstring satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sre/sre.c:502-537"
    status := .proven
    prop := ``c_Modules__sre_sre_c_getstring_L502_spec
    thm := some ``c_Modules__sre_sre_c_getstring_L502_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-prefixmatch-impl-L782"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_prefixmatch_impl"]
    statement := "_sre_SRE_Pattern_prefixmatch_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:782-811"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_prefixmatch_impl_L782_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-fullmatch-impl-L827"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_fullmatch_impl"]
    statement := "_sre_SRE_Pattern_fullmatch_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:827-857"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_fullmatch_impl_L827_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-search-impl-L875"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_search_impl"]
    statement := "_sre_SRE_Pattern_search_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:875-903"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_search_impl_L875_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-finditer-impl-L1018"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_finditer_impl"]
    statement := "_sre_SRE_Pattern_finditer_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:1018-1041"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_finditer_impl_L1018_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-template-impl-L1725"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_template_impl"]
    statement := "_sre_template_impl satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_sre/sre.c:1725-1774"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_template_impl_L1725_spec
    thm := some ``c_Modules__sre_sre_c__sre_template_impl_L1725_thm },
  { id := "c-wp-Modules-pyexpat-c-string-intern-L330"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["string_intern"]
    statement := "string_intern satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/pyexpat.c:330-347"
    status := .proven
    prop := ``c_Modules_pyexpat_c_string_intern_L330_spec
    thm := some ``c_Modules_pyexpat_c_string_intern_L330_thm },
  { id := "c-wp-Modules-pyexpat-c-conv-content-model-L661"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["conv_content_model"]
    statement := "conv_content_model satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/pyexpat.c:661-690"
    status := .proven
    prop := ``c_Modules_pyexpat_c_conv_content_model_L661_spec
    thm := some ``c_Modules_pyexpat_c_conv_content_model_L661_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-UseForeignDTD-impl-L1273"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_UseForeignDTD_impl"]
    statement := "pyexpat_xmlparser_UseForeignDTD_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:1273-1285"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_UseForeignDTD_impl_L1273_thm },
  { id := "c-wp-Modules-pyexpat-c-set-maximum-amplification-L1307"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_maximum_amplification"]
    statement := "set_maximum_amplification satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:1307-1329"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_maximum_amplification_L1307_spec
    thm := some ``c_Modules_pyexpat_c_set_maximum_amplification_L1307_thm },
  { id := "c-wp-Modules-pyexpat-c-init-handler-descrs-L2072"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["init_handler_descrs"]
    statement := "init_handler_descrs satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/pyexpat.c:2072-2095"
    status := .proven
    prop := ``c_Modules_pyexpat_c_init_handler_descrs_L2072_spec
    thm := some ``c_Modules_pyexpat_c_init_handler_descrs_L2072_thm },
  { id := "c-wp-Modules-pyexpat-c-add-submodule-L2098"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["add_submodule"]
    statement := "add_submodule satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/pyexpat.c:2098-2126"
    status := .proven
    prop := ``c_Modules_pyexpat_c_add_submodule_L2098_spec
    thm := some ``c_Modules_pyexpat_c_add_submodule_L2098_thm },
  { id := "c-wp-Modules-pyexpat-c-clear-handlers-L2599"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["clear_handlers"]
    statement := "clear_handlers satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/pyexpat.c:2599-2613"
    status := .proven
    prop := ``c_Modules_pyexpat_c_clear_handlers_L2599_spec
    thm := some ``c_Modules_pyexpat_c_clear_handlers_L2599_thm },
  { id := "c-wp-Modules-io-textio-c-io-IncrementalNewlineDecoder-init-impl-L248"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_IncrementalNewlineDecoder___init___impl"]
    statement := "_io_IncrementalNewlineDecoder___init___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:248-268"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_spec
    thm := some ``c_Modules__io_textio_c__io_IncrementalNewlineDecoder___init___impl_L248_thm },
  { id := "c-wp-Modules-io-textio-c-incrementalnewlinedecoder-newlines-get-L639"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["incrementalnewlinedecoder_newlines_get"]
    statement := "incrementalnewlinedecoder_newlines_get satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_io/textio.c:639-663"
    status := .proven
    prop := ``c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_spec
    thm := some ``c_Modules__io_textio_c_incrementalnewlinedecoder_newlines_get_L639_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-decode-L999"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_textiowrapper_decode"]
    statement := "_textiowrapper_decode satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/textio.c:999-1015"
    status := .proven
    prop := ``c_Modules__io_textio_c__textiowrapper_decode_L999_spec
    thm := some ``c_Modules__io_textio_c__textiowrapper_decode_L999_thm },
  { id := "c-wp-Modules-io-textio-c-io-check-errors-L1095"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["io_check_errors"]
    statement := "io_check_errors satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_io/textio.c:1095-1125"
    status := .proven
    prop := ``c_Modules__io_textio_c_io_check_errors_L1095_spec
    thm := some ``c_Modules__io_textio_c_io_check_errors_L1095_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-parse-cookie-L2506"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["textiowrapper_parse_cookie"]
    statement := "textiowrapper_parse_cookie satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:2506-2527"
    status := .proven
    prop := ``c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_spec
    thm := some ``c_Modules__io_textio_c_textiowrapper_parse_cookie_L2506_thm }
]

end PyLean.CWP.CWave25g
