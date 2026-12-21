import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typevarobject.c:1859-1863` (`_Py_make_typevartuple`). -/
def c_Objects_typevarobject_c__Py_make_typevartuple_L1859_fn : CFunc :=
  { name := "_Py_make_typevartuple"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1859
    lineEnd := 1863
    params := ["_unused_ignored", "v"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "typevartuple_alloc" [(.var "v"), (.int 0), (.int 0), (.int 0), (.int 0), (.int 1), (.int 0)]))) }

def c_Objects_typevarobject_c__Py_make_typevartuple_L1859_spec : Prop :=
  ∀ (h : CHeap) (a__unused_ignored : CVal) (a_v : CVal),
    callCFuncRet c_Objects_typevarobject_c__Py_make_typevartuple_L1859_fn [a__unused_ignored, a_v] h = (defaultCEnv "typevartuple_alloc" [a_v, (.int 0), (.int 0), (.int 0), (.int 0), (.int 1), (.int 0)] h).1

theorem c_Objects_typevarobject_c__Py_make_typevartuple_L1859_thm : c_Objects_typevarobject_c__Py_make_typevartuple_L1859_spec := by unfold c_Objects_typevarobject_c__Py_make_typevartuple_L1859_spec c_Objects_typevarobject_c__Py_make_typevartuple_L1859_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1900-1920` (`typealias_get_value`). -/
def c_Objects_typevarobject_c_typealias_get_value_L1900_fn : CFunc :=
  { name := "typealias_get_value"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1900
    lineEnd := 1920
    params := ["ta"]
    body := (.seq (.callAssign "result" "_Py_XNewRef" [(.field (.var "ta") "value")]) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.ret (.var "result")) .nop) (.seq (.callAssign "result" "PyObject_CallNoArgs" [(.field (.var "ta") "compute_value")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "old_value" (.field (.var "ta") "value")) (.assignField (.var "ta") "value" (.call "_Py_NewRef" [(.var "result")]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_value")])) (.ret (.var "result")))))))) }

def c_Objects_typevarobject_c_typealias_get_value_L1900_spec : Prop :=
  ∀ (h : CHeap) (o_ta : Nat),
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_get_value_L1900_fn [(.ptr o_ta)] h = (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallNoArgs" [((defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).2.fields o_ta "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_get_value_L1900_fn [(.ptr o_ta)] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallNoArgs" [((defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).2.fields o_ta "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_get_value_L1900_fn [(.ptr o_ta)] h = (defaultCEnv "PyObject_CallNoArgs" [((defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).2.fields o_ta "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_ta "value")] h).2).1))

theorem c_Objects_typevarobject_c_typealias_get_value_L1900_thm : c_Objects_typevarobject_c_typealias_get_value_L1900_spec := by unfold c_Objects_typevarobject_c_typealias_get_value_L1900_spec c_Objects_typevarobject_c_typealias_get_value_L1900_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1923-1927` (`typealias_repr`). -/
def c_Objects_typevarobject_c_typealias_repr_L1923_fn : CFunc :=
  { name := "typealias_repr"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1923
    lineEnd := 1927
    params := ["self"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.ret (.call "_Py_NewRef" [(.field (.var "ta") "qualname")]))) }

def c_Objects_typevarobject_c_typealias_repr_L1923_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_typevarobject_c_typealias_repr_L1923_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "qualname")] h).1

theorem c_Objects_typevarobject_c_typealias_repr_L1923_thm : c_Objects_typevarobject_c_typealias_repr_L1923_spec := by unfold c_Objects_typevarobject_c_typealias_repr_L1923_spec c_Objects_typevarobject_c_typealias_repr_L1923_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1936-1940` (`typealias_value`). -/
def c_Objects_typevarobject_c_typealias_value_L1936_fn : CFunc :=
  { name := "typealias_value"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1936
    lineEnd := 1940
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.ret (.call "typealias_get_value" [(.var "ta")]))) }

def c_Objects_typevarobject_c_typealias_value_L1936_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_typevarobject_c_typealias_value_L1936_fn [a_self, a__unused_closure] h = (defaultCEnv "typealias_get_value" [a_self] h).1

theorem c_Objects_typevarobject_c_typealias_value_L1936_thm : c_Objects_typevarobject_c_typealias_value_L1936_spec := by unfold c_Objects_typevarobject_c_typealias_value_L1936_spec c_Objects_typevarobject_c_typealias_value_L1936_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1943-1951` (`typealias_evaluate_value`). -/
def c_Objects_typevarobject_c_typealias_evaluate_value_L1943_fn : CFunc :=
  { name := "typealias_evaluate_value"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1943
    lineEnd := 1951
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.seq (.ifElse (.binop .ne (.field (.var "ta") "compute_value") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "ta") "compute_value")])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "constevaluator_alloc" [(.field (.var "ta") "value")]))))) }

def c_Objects_typevarobject_c_typealias_evaluate_value_L1943_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_self "compute_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_evaluate_value_L1943_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "compute_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_self "compute_value") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_evaluate_value_L1943_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "constevaluator_alloc" [(h.fields o_self "value")] h).1))

theorem c_Objects_typevarobject_c_typealias_evaluate_value_L1943_thm : c_Objects_typevarobject_c_typealias_evaluate_value_L1943_spec := by unfold c_Objects_typevarobject_c_typealias_evaluate_value_L1943_spec c_Objects_typevarobject_c_typealias_evaluate_value_L1943_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1954-1961` (`typealias_parameters`). -/
def c_Objects_typevarobject_c_typealias_parameters_L1954_fn : CFunc :=
  { name := "typealias_parameters"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1954
    lineEnd := 1961
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "ta") "type_params") (.int 0)) (.ret (.call "PyTuple_New" [(.int 0)])) .nop) (.ret (.call "unpack_typevartuples" [(.field (.var "ta") "type_params")])))) }

def c_Objects_typevarobject_c_typealias_parameters_L1954_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    (((evalBinOp .eq (h.fields o_self "type_params") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_parameters_L1954_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "PyTuple_New" [(.int 0)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "type_params") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_parameters_L1954_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "unpack_typevartuples" [(h.fields o_self "type_params")] h).1))

theorem c_Objects_typevarobject_c_typealias_parameters_L1954_thm : c_Objects_typevarobject_c_typealias_parameters_L1954_spec := by unfold c_Objects_typevarobject_c_typealias_parameters_L1954_spec c_Objects_typevarobject_c_typealias_parameters_L1954_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1964-1971` (`typealias_type_params`). -/
def c_Objects_typevarobject_c_typealias_type_params_L1964_fn : CFunc :=
  { name := "typealias_type_params"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1964
    lineEnd := 1971
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.var "ta") "type_params") (.int 0)) (.ret (.call "PyTuple_New" [(.int 0)])) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "ta") "type_params")])))) }

def c_Objects_typevarobject_c_typealias_type_params_L1964_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    (((evalBinOp .eq (h.fields o_self "type_params") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_type_params_L1964_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "PyTuple_New" [(.int 0)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "type_params") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_type_params_L1964_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "type_params")] h).1))

theorem c_Objects_typevarobject_c_typealias_type_params_L1964_thm : c_Objects_typevarobject_c_typealias_type_params_L1964_spec := by unfold c_Objects_typevarobject_c_typealias_type_params_L1964_spec c_Objects_typevarobject_c_typealias_type_params_L1964_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1974-1994` (`typealias_module`). -/
def c_Objects_typevarobject_c_typealias_module_L1974_fn : CFunc :=
  { name := "typealias_module"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1974
    lineEnd := 1994
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.seq (.callAssign "module" "_Py_XNewRef" [(.field (.var "ta") "module")]) (.seq (.ifElse (.binop .ne (.var "module") (.int 0)) (.ret (.var "module")) .nop) (.seq (.ifElse (.binop .ne (.field (.var "ta") "compute_value") (.int 0)) (.seq (.callAssign "mod" "PyFunction_GetModule" [(.field (.var "ta") "compute_value")]) (.ifElse (.binop .ne (.var "mod") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "mod")])) .nop)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_typevarobject_c_typealias_module_L1974_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_module_L1974_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).1 (.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value") (.int 0))).truthy = true → ((evalBinOp .ne (defaultCEnv "PyFunction_GetModule" [((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typealias_module_L1974_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "PyFunction_GetModule" [((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2).1] (defaultCEnv "PyFunction_GetModule" [((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).1 (.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value") (.int 0))).truthy = true → ((evalBinOp .ne (defaultCEnv "PyFunction_GetModule" [((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value")] (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_module_L1974_fn [(.ptr o_self), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).1 (.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_Py_XNewRef" [(h.fields o_self "module")] h).2.fields o_self "compute_value") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_module_L1974_fn [(.ptr o_self), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_typevarobject_c_typealias_module_L1974_thm : c_Objects_typevarobject_c_typealias_module_L1974_spec := by unfold c_Objects_typevarobject_c_typealias_module_L1974_spec c_Objects_typevarobject_c_typealias_module_L1974_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1997-2007` (`typealias_set_module`). -/
def c_Objects_typevarobject_c_typealias_set_module_L1997_fn : CFunc :=
  { name := "typealias_set_module"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1997
    lineEnd := 2007
    params := ["self", "value", "_unused_closure"]
    body := (.seq (.assignLocal "ta" (.var "self")) (.seq (.seq (.assignLocal "old" (.field (.var "ta") "module")) (.assignField (.var "ta") "module" (.call "_Py_XNewRef" [(.var "value")]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old")])) (.ret (.int 0))))) }

def c_Objects_typevarobject_c_typealias_set_module_L1997_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_typevarobject_c_typealias_set_module_L1997_fn [(.ptr o_self), a_value, a__unused_closure] h = (.int 0)

theorem c_Objects_typevarobject_c_typealias_set_module_L1997_thm : c_Objects_typevarobject_c_typealias_set_module_L1997_spec := by unfold c_Objects_typevarobject_c_typealias_set_module_L1997_spec c_Objects_typevarobject_c_typealias_set_module_L1997_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:2127-2131` (`typealias_reduce_impl`). -/
def c_Objects_typevarobject_c_typealias_reduce_impl_L2127_fn : CFunc :=
  { name := "typealias_reduce_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2127
    lineEnd := 2131
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.field (.var "self") "name")])) }

def c_Objects_typevarobject_c_typealias_reduce_impl_L2127_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_typevarobject_c_typealias_reduce_impl_L2127_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "name")] h).1

theorem c_Objects_typevarobject_c_typealias_reduce_impl_L2127_thm : c_Objects_typevarobject_c_typealias_reduce_impl_L2127_spec := by unfold c_Objects_typevarobject_c_typealias_reduce_impl_L2127_spec c_Objects_typevarobject_c_typealias_reduce_impl_L2127_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:2134-2143` (`typealias_subscript`). -/
def c_Objects_typevarobject_c_typealias_subscript_L2134_fn : CFunc :=
  { name := "typealias_subscript"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2134
    lineEnd := 2143
    params := ["op", "args"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "type_params") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Only generic type aliases are subscriptable")])) (.ret (.int 0))) .nop) (.ret (.call "Py_GenericAlias" [(.var "op"), (.var "args")])))) }

def c_Objects_typevarobject_c_typealias_subscript_L2134_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_args : CVal),
    (((evalBinOp .eq (h.fields o_op "type_params") (.int 0))).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_typealias_subscript_L2134_fn [(.ptr o_op), a_args] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_typealias_subscript_L2134_fn [(.ptr o_op), a_args] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_op "type_params") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typealias_subscript_L2134_fn [(.ptr o_op), a_args] h = (defaultCEnv "Py_GenericAlias" [(.ptr o_op), a_args] h).1))

theorem c_Objects_typevarobject_c_typealias_subscript_L2134_thm : c_Objects_typevarobject_c_typealias_subscript_L2134_spec := by unfold c_Objects_typevarobject_c_typealias_subscript_L2134_spec c_Objects_typevarobject_c_typealias_subscript_L2134_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1421-1426` (`paramspec_mro_entries`). -/
def c_Objects_typevarobject_c_paramspec_mro_entries_L1421_fn : CFunc :=
  { name := "paramspec_mro_entries"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1421
    lineEnd := 1426
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Cannot subclass an instance of ParamSpec")])) (.ret (.int 0))) }

def c_Objects_typevarobject_c_paramspec_mro_entries_L1421_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_paramspec_mro_entries_L1421_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Objects_typevarobject_c_paramspec_mro_entries_L1421_fn [a_self, a_args] h = (.int 0)

theorem c_Objects_typevarobject_c_paramspec_mro_entries_L1421_thm : c_Objects_typevarobject_c_paramspec_mro_entries_L1421_spec := by unfold c_Objects_typevarobject_c_paramspec_mro_entries_L1421_spec c_Objects_typevarobject_c_paramspec_mro_entries_L1421_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1535-1550` (`unpack_iter`). -/
def c_Objects_typevarobject_c_unpack_iter_L1535_fn : CFunc :=
  { name := "unpack_iter"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1535
    lineEnd := 1550
    params := ["self"]
    body := (.seq (.callAssign "unpacked" "unpack" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "unpacked") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tuple" "PyTuple_Pack" [(.int 1), (.var "unpacked")]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unpacked")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyObject_GetIter" [(.var "tuple")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unpacked")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tuple")])) (.ret (.var "result"))))))))) }

def c_Objects_typevarobject_c_unpack_iter_L1535_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "unpack" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_unpack_iter_L1535_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "unpack" [a_self] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyTuple_Pack" [(.int 1), (defaultCEnv "unpack" [a_self] h).1] (defaultCEnv "unpack" [a_self] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_unpack_iter_L1535_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "unpack" [a_self] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyTuple_Pack" [(.int 1), (defaultCEnv "unpack" [a_self] h).1] (defaultCEnv "unpack" [a_self] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_unpack_iter_L1535_fn [a_self] h = (defaultCEnv "PyObject_GetIter" [(defaultCEnv "PyTuple_Pack" [(.int 1), (defaultCEnv "unpack" [a_self] h).1] (defaultCEnv "unpack" [a_self] h).2).1] (defaultCEnv "PyTuple_Pack" [(.int 1), (defaultCEnv "unpack" [a_self] h).1] (defaultCEnv "unpack" [a_self] h).2).2).1))

theorem c_Objects_typevarobject_c_unpack_iter_L1535_thm : c_Objects_typevarobject_c_unpack_iter_L1535_spec := by unfold c_Objects_typevarobject_c_unpack_iter_L1535_spec c_Objects_typevarobject_c_unpack_iter_L1535_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1617-1638` (`typevartuple_impl`). -/
def c_Objects_typevarobject_c_typevartuple_impl_L1617_fn : CFunc :=
  { name := "typevartuple_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1617
    lineEnd := 1638
    params := ["type", "name", "bound", "covariant", "contravariant", "infer_variance", "default_value"]
    body := (.seq (.ifElse (.binop .and (.var "covariant") (.var "contravariant")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Bivariant types are not supported.")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.var "infer_variance") (.binop .or (.var "covariant") (.var "contravariant"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Variance cannot be specified with infer_variance.")])) (.ret (.int 0))) .nop) (.seq (.callAssign "module" "caller" []) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "typevartuple_alloc" [(.var "name"), (.var "bound"), (.var "default_value"), (.var "covariant"), (.var "contravariant"), (.var "infer_variance"), (.var "module")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module")])) (.ret (.var "result")))))))) }

def c_Objects_typevarobject_c_typevartuple_impl_L1617_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (a_bound : CVal) (a_covariant : CVal) (a_contravariant : CVal) (a_infer_variance : CVal) (a_default_value : CVal),
    (((evalBinOp .and a_covariant a_contravariant)).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_typevartuple_impl_L1617_fn [a_type, a_name, a_bound, a_covariant, a_contravariant, a_infer_variance, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_typevartuple_impl_L1617_fn [a_type, a_name, a_bound, a_covariant, a_contravariant, a_infer_variance, a_default_value] h = (.int 0))) ∧
    (((evalBinOp .and a_covariant a_contravariant)).truthy = false → ((evalBinOp .and a_infer_variance (evalBinOp .or a_covariant a_contravariant))).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_typevartuple_impl_L1617_fn [a_type, a_name, a_bound, a_covariant, a_contravariant, a_infer_variance, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_typevartuple_impl_L1617_fn [a_type, a_name, a_bound, a_covariant, a_contravariant, a_infer_variance, a_default_value] h = (.int 0))) ∧
    (((evalBinOp .and a_covariant a_contravariant)).truthy = false → ((evalBinOp .and a_infer_variance (evalBinOp .or a_covariant a_contravariant))).truthy = false → ((evalBinOp .eq (defaultCEnv "caller" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_impl_L1617_fn [a_type, a_name, a_bound, a_covariant, a_contravariant, a_infer_variance, a_default_value] h = (.int 0))) ∧
    (((evalBinOp .and a_covariant a_contravariant)).truthy = false → ((evalBinOp .and a_infer_variance (evalBinOp .or a_covariant a_contravariant))).truthy = false → ((evalBinOp .eq (defaultCEnv "caller" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevartuple_impl_L1617_fn [a_type, a_name, a_bound, a_covariant, a_contravariant, a_infer_variance, a_default_value] h = (defaultCEnv "typevartuple_alloc" [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, (defaultCEnv "caller" [] h).1] (defaultCEnv "caller" [] h).2).1))

theorem c_Objects_typevarobject_c_typevartuple_impl_L1617_thm : c_Objects_typevarobject_c_typevartuple_impl_L1617_spec := by unfold c_Objects_typevarobject_c_typevartuple_impl_L1617_spec c_Objects_typevarobject_c_typevartuple_impl_L1617_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1649-1654` (`typevartuple_typing_subst_impl`). -/
def c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_fn : CFunc :=
  { name := "typevartuple_typing_subst_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1649
    lineEnd := 1654
    params := ["self", "arg"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Substitution of bare TypeVarTuple is not supported")])) (.ret (.int 0))) }

def c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_arg : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_fn [a_self, a_arg] h).exc.isSome = true ∧
    callCFuncRet c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_fn [a_self, a_arg] h = (.int 0)

theorem c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_thm : c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_spec := by unfold c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_spec c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1666-1674` (`typevartuple_typing_prepare_subst_impl`). -/
def c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_fn : CFunc :=
  { name := "typevartuple_typing_prepare_subst_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1666
    lineEnd := 1674
    params := ["self", "alias", "args"]
    body := (.seq (.assignLocal "args_array" (.opaque "init_list" [(.var "self"), (.var "alias"), (.var "args")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_typevartuple_prepare_subst"), (.var "args_array"), (.int 3)]) (.ret (.var "result")))) }

def c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_alias : CVal) (a_args : CVal),
    callCFuncRet c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_fn [a_self, a_alias, a_args] h = (defaultCEnv "call_typing_func_object" [(.str "_typevartuple_prepare_subst"), (.opaque "init_list" [a_self, a_alias, a_args]), (.int 3)] h).1

theorem c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_thm : c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_spec := by unfold c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_spec c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1682-1686` (`typevartuple_reduce_impl`). -/
def c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_fn : CFunc :=
  { name := "typevartuple_reduce_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1682
    lineEnd := 1686
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.field (.var "self") "name")])) }

def c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "name")] h).1

theorem c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_thm : c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_spec := by unfold c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_spec c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1695-1703` (`typevartuple_has_default_impl`). -/
def c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_fn : CFunc :=
  { name := "typevartuple_has_default_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1695
    lineEnd := 1703
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "self") "evaluate_default") (.int 0)) (.binop .and (.binop .ne (.field (.var "self") "default_value") (.unop .addr (.var "_Py_NoDefaultStruct"))) (.binop .ne (.field (.var "self") "default_value") (.int 0)))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))) }

def c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalBinOp .ne (h.fields o_self "evaluate_default") (.int 0)) (evalBinOp .and (evalBinOp .ne (h.fields o_self "default_value") (evalUnOp .addr .null)) (evalBinOp .ne (h.fields o_self "default_value") (.int 0))))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_self "evaluate_default") (.int 0)) (evalBinOp .and (evalBinOp .ne (h.fields o_self "default_value") (evalUnOp .addr .null)) (evalBinOp .ne (h.fields o_self "default_value") (.int 0))))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool false))))

theorem c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_thm : c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_spec := by unfold c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_spec c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1706-1711` (`typevartuple_mro_entries`). -/
def c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_fn : CFunc :=
  { name := "typevartuple_mro_entries"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1706
    lineEnd := 1711
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Cannot subclass an instance of TypeVarTuple")])) (.ret (.int 0))) }

def c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_fn [a_self, a_args] h = (.int 0)

theorem c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_thm : c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_spec := by unfold c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_spec c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1738-1750` (`typevartuple_default`). -/
def c_Objects_typevarobject_c_typevartuple_default_L1738_fn : CFunc :=
  { name := "typevartuple_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1738
    lineEnd := 1750
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "default_value") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "default_value")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "evaluate_default") (.int 0)) (.ret (.unop .addr (.var "_Py_NoDefaultStruct"))) .nop) (.seq (.callAssign "default_value" "PyObject_CallNoArgs" [(.field (.var "self") "evaluate_default")]) (.seq (.assignField (.var "self") "default_value" (.call "_Py_XNewRef" [(.var "default_value")])) (.ret (.var "default_value"))))))) }

def c_Objects_typevarobject_c_typevartuple_default_L1738_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_default_L1738_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "default_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_default") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_default_L1738_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr .null))) ∧
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_default") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevartuple_default_L1738_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyObject_CallNoArgs" [(h.fields o_op "evaluate_default")] h).1))

theorem c_Objects_typevarobject_c_typevartuple_default_L1738_thm : c_Objects_typevarobject_c_typevartuple_default_L1738_spec := by unfold c_Objects_typevarobject_c_typevartuple_default_L1738_spec c_Objects_typevarobject_c_typevartuple_default_L1738_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1753-1763` (`typevartuple_evaluate_default`). -/
def c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_fn : CFunc :=
  { name := "typevartuple_evaluate_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1753
    lineEnd := 1763
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "evaluate_default") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "evaluate_default")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "default_value") (.int 0)) (.ret (.call "constevaluator_alloc" [(.field (.var "self") "default_value")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "evaluate_default")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "constevaluator_alloc" [(h.fields o_op "default_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_thm : c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_spec := by unfold c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_spec c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1845-1849` (`_Py_make_typevar`). -/
def c_Objects_typevarobject_c__Py_make_typevar_L1845_fn : CFunc :=
  { name := "_Py_make_typevar"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1845
    lineEnd := 1849
    params := ["name", "evaluate_bound", "evaluate_constraints"]
    body := (.ret (.call "typevar_alloc" [(.var "name"), (.int 0), (.var "evaluate_bound"), (.int 0), (.var "evaluate_constraints"), (.int 0), (.int 0)])) }

def c_Objects_typevarobject_c__Py_make_typevar_L1845_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_evaluate_bound : CVal) (a_evaluate_constraints : CVal),
    callCFuncRet c_Objects_typevarobject_c__Py_make_typevar_L1845_fn [a_name, a_evaluate_bound, a_evaluate_constraints] h = (defaultCEnv "typevar_alloc" [a_name, (.int 0), a_evaluate_bound, (.int 0), a_evaluate_constraints, (.int 0), (.int 0)] h).1

theorem c_Objects_typevarobject_c__Py_make_typevar_L1845_thm : c_Objects_typevarobject_c__Py_make_typevar_L1845_spec := by unfold c_Objects_typevarobject_c__Py_make_typevar_L1845_spec c_Objects_typevarobject_c__Py_make_typevar_L1845_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:2349-2353` (`generic_init_subclass`). -/
def c_Objects_typevarobject_c_generic_init_subclass_L2349_fn : CFunc :=
  { name := "generic_init_subclass"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2349
    lineEnd := 2353
    params := ["cls", "args", "kwargs"]
    body := (.ret (.call "call_typing_args_kwargs" [(.str "_generic_init_subclass"), (.var "cls"), (.var "args"), (.var "kwargs")])) }

def c_Objects_typevarobject_c_generic_init_subclass_L2349_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_args : CVal) (a_kwargs : CVal),
    callCFuncRet c_Objects_typevarobject_c_generic_init_subclass_L2349_fn [a_cls, a_args, a_kwargs] h = (defaultCEnv "call_typing_args_kwargs" [(.str "_generic_init_subclass"), a_cls, a_args, a_kwargs] h).1

theorem c_Objects_typevarobject_c_generic_init_subclass_L2349_thm : c_Objects_typevarobject_c_generic_init_subclass_L2349_spec := by unfold c_Objects_typevarobject_c_generic_init_subclass_L2349_spec c_Objects_typevarobject_c_generic_init_subclass_L2349_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:2356-2360` (`generic_class_getitem`). -/
def c_Objects_typevarobject_c_generic_class_getitem_L2356_fn : CFunc :=
  { name := "generic_class_getitem"
    pyFile := "Objects/typevarobject.c"
    lineStart := 2356
    lineEnd := 2360
    params := ["cls", "args", "kwargs"]
    body := (.ret (.call "call_typing_args_kwargs" [(.str "_generic_class_getitem"), (.var "cls"), (.var "args"), (.var "kwargs")])) }

def c_Objects_typevarobject_c_generic_class_getitem_L2356_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_args : CVal) (a_kwargs : CVal),
    callCFuncRet c_Objects_typevarobject_c_generic_class_getitem_L2356_fn [a_cls, a_args, a_kwargs] h = (defaultCEnv "call_typing_args_kwargs" [(.str "_generic_class_getitem"), a_cls, a_args, a_kwargs] h).1

theorem c_Objects_typevarobject_c_generic_class_getitem_L2356_thm : c_Objects_typevarobject_c_generic_class_getitem_L2356_spec := by unfold c_Objects_typevarobject_c_generic_class_getitem_L2356_spec c_Objects_typevarobject_c_generic_class_getitem_L2356_fn; c_wp

/-- Mirror of `Python/pystate.c:84-87` (`current_fast_get`). -/
def c_Python_pystate_c_current_fast_get_L84_fn : CFunc :=
  { name := "current_fast_get"
    pyFile := "Python/pystate.c"
    lineStart := 84
    lineEnd := 87
    params := []
    body := (.ret (.var "_Py_tss_tstate")) }

def c_Python_pystate_c_current_fast_get_L84_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c_current_fast_get_L84_fn [] h = .null

theorem c_Python_pystate_c_current_fast_get_L84_thm : c_Python_pystate_c_current_fast_get_L84_spec := by unfold c_Python_pystate_c_current_fast_get_L84_spec c_Python_pystate_c_current_fast_get_L84_fn; c_wp

/-- Mirror of `Python/pystate.c:111-114` (`_PyThreadState_GetCurrent`). -/
def c_Python_pystate_c__PyThreadState_GetCurrent_L111_fn : CFunc :=
  { name := "_PyThreadState_GetCurrent"
    pyFile := "Python/pystate.c"
    lineStart := 111
    lineEnd := 114
    params := []
    body := (.ret (.call "current_fast_get" [])) }

def c_Python_pystate_c__PyThreadState_GetCurrent_L111_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c__PyThreadState_GetCurrent_L111_fn [] h = (defaultCEnv "current_fast_get" [] h).1

theorem c_Python_pystate_c__PyThreadState_GetCurrent_L111_thm : c_Python_pystate_c__PyThreadState_GetCurrent_L111_spec := by unfold c_Python_pystate_c__PyThreadState_GetCurrent_L111_spec c_Python_pystate_c__PyThreadState_GetCurrent_L111_fn; c_wp

/-- Mirror of `Python/pystate.c:128-131` (`gilstate_get`). -/
def c_Python_pystate_c_gilstate_get_L128_fn : CFunc :=
  { name := "gilstate_get"
    pyFile := "Python/pystate.c"
    lineStart := 128
    lineEnd := 131
    params := []
    body := (.ret (.var "_Py_tss_gilstate")) }

def c_Python_pystate_c_gilstate_get_L128_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c_gilstate_get_L128_fn [] h = .null

theorem c_Python_pystate_c_gilstate_get_L128_thm : c_Python_pystate_c_gilstate_get_L128_spec := by unfold c_Python_pystate_c_gilstate_get_L128_spec c_Python_pystate_c_gilstate_get_L128_fn; c_wp

/-- Mirror of `Python/pystate.c:281-289` (`holds_gil`). -/
def c_Python_pystate_c_holds_gil_L281_fn : CFunc :=
  { name := "holds_gil"
    pyFile := "Python/pystate.c"
    lineStart := 281
    lineEnd := 289
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "tstate") (.call "gilstate_get" []))])) (.ret (.binop .eq (.var "tstate") (.call "current_fast_get" []))))) }

def c_Python_pystate_c_holds_gil_L281_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    callCFuncRet c_Python_pystate_c_holds_gil_L281_fn [a_tstate] h = (evalBinOp .eq a_tstate (defaultCEnv "current_fast_get" [] h).1)

theorem c_Python_pystate_c_holds_gil_L281_thm : c_Python_pystate_c_holds_gil_L281_spec := by unfold c_Python_pystate_c_holds_gil_L281_spec c_Python_pystate_c_holds_gil_L281_fn; c_wp

/-- Mirror of `Python/pystate.c:524-528` (`is_env_enabled`). -/
def c_Python_pystate_c_is_env_enabled_L524_fn : CFunc :=
  { name := "is_env_enabled"
    pyFile := "Python/pystate.c"
    lineStart := 524
    lineEnd := 528
    params := ["env_name"]
    body := (.seq (.callAssign "env" "Py_GETENV" [(.var "env_name")]) (.ret (.binop .and (.binop .and (.var "env") (.binop .ne (.unop .deref (.var "env")) (.int 0))) (.binop .ne (.unop .deref (.var "env")) (.int 48))))) }

def c_Python_pystate_c_is_env_enabled_L524_spec : Prop :=
  ∀ (h : CHeap) (a_env_name : CVal),
    callCFuncRet c_Python_pystate_c_is_env_enabled_L524_fn [a_env_name] h = (evalBinOp .and (evalBinOp .and (defaultCEnv "Py_GETENV" [a_env_name] h).1 (evalBinOp .ne (evalUnOp .deref (defaultCEnv "Py_GETENV" [a_env_name] h).1) (.int 0))) (evalBinOp .ne (evalUnOp .deref (defaultCEnv "Py_GETENV" [a_env_name] h).1) (.int 48)))

theorem c_Python_pystate_c_is_env_enabled_L524_thm : c_Python_pystate_c_is_env_enabled_L524_spec := by unfold c_Python_pystate_c_is_env_enabled_L524_spec c_Python_pystate_c_is_env_enabled_L524_fn; c_wp

/-- Mirror of `Python/pystate.c:531-535` (`is_env_disabled`). -/
def c_Python_pystate_c_is_env_disabled_L531_fn : CFunc :=
  { name := "is_env_disabled"
    pyFile := "Python/pystate.c"
    lineStart := 531
    lineEnd := 535
    params := ["env_name"]
    body := (.seq (.callAssign "env" "Py_GETENV" [(.var "env_name")]) (.ret (.binop .and (.binop .ne (.var "env") (.int 0)) (.binop .eq (.unop .deref (.var "env")) (.int 48))))) }

def c_Python_pystate_c_is_env_disabled_L531_spec : Prop :=
  ∀ (h : CHeap) (a_env_name : CVal),
    callCFuncRet c_Python_pystate_c_is_env_disabled_L531_fn [a_env_name] h = (evalBinOp .and (evalBinOp .ne (defaultCEnv "Py_GETENV" [a_env_name] h).1 (.int 0)) (evalBinOp .eq (evalUnOp .deref (defaultCEnv "Py_GETENV" [a_env_name] h).1) (.int 48)))

theorem c_Python_pystate_c_is_env_disabled_L531_thm : c_Python_pystate_c_is_env_disabled_L531_spec := by unfold c_Python_pystate_c_is_env_disabled_L531_spec c_Python_pystate_c_is_env_disabled_L531_fn; c_wp

/-- Mirror of `Python/pystate.c:1101-1104` (`set_main_thread`). -/
def c_Python_pystate_c_set_main_thread_L1101_fn : CFunc :=
  { name := "set_main_thread"
    pyFile := "Python/pystate.c"
    lineStart := 1101
    lineEnd := 1104
    params := ["interp", "tstate"]
    body := (.exprStmt (.call "_Py_atomic_store_ptr_relaxed" [(.unop .addr (.field (.field (.var "interp") "threads") "main")), (.var "tstate")])) }

def c_Python_pystate_c_set_main_thread_L1101_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_tstate : CVal),
    (callCFuncHeap c_Python_pystate_c_set_main_thread_L1101_fn [(.ptr o_interp), a_tstate] h).fields = ((defaultCEnv "_Py_atomic_store_ptr_relaxed" [(evalUnOp .addr (match (h.fields o_interp "threads") with | CVal.ptr o => h.fields o "main" | v => CVal.opaque "field:main" [v])), a_tstate] h).2).fields ∧
    (callCFuncHeap c_Python_pystate_c_set_main_thread_L1101_fn [(.ptr o_interp), a_tstate] h).exc = ((defaultCEnv "_Py_atomic_store_ptr_relaxed" [(evalUnOp .addr (match (h.fields o_interp "threads") with | CVal.ptr o => h.fields o "main" | v => CVal.opaque "field:main" [v])), a_tstate] h).2).exc

theorem c_Python_pystate_c_set_main_thread_L1101_thm : c_Python_pystate_c_set_main_thread_L1101_spec := by unfold c_Python_pystate_c_set_main_thread_L1101_spec c_Python_pystate_c_set_main_thread_L1101_fn; c_wp

/-- Mirror of `Python/pystate.c:1113-1116` (`_PyErr_SetInterpreterAlreadyRunning`). -/
def c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_fn : CFunc :=
  { name := "_PyErr_SetInterpreterAlreadyRunning"
    pyFile := "Python/pystate.c"
    lineStart := 1113
    lineEnd := 1116
    params := []
    body := (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "interpreter already running")])) }

def c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_fn [] h).exc.isSome = true

theorem c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_thm : c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_spec := by unfold c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_spec c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_fn; c_wp

/-- Mirror of `Python/pystate.c:1160-1166` (`_PyThreadState_IsRunningMain`). -/
def c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_fn : CFunc :=
  { name := "_PyThreadState_IsRunningMain"
    pyFile := "Python/pystate.c"
    lineStart := 1160
    lineEnd := 1166
    params := ["tstate"]
    body := (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.ret (.binop .eq (.call "get_main_thread" [(.var "interp")]) (.var "tstate")))) }

def c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_fn [(.ptr o_tstate)] h = (evalBinOp .eq (defaultCEnv "get_main_thread" [(h.fields o_tstate "interp")] h).1 (.ptr o_tstate))

theorem c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_thm : c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_spec := by unfold c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_spec c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_fn; c_wp

/-- Mirror of `Python/pystate.c:1190-1199` (`check_interpreter_whence`). -/
def c_Python_pystate_c_check_interpreter_whence_L1190_fn : CFunc :=
  { name := "check_interpreter_whence"
    pyFile := "Python/pystate.c"
    lineStart := 1190
    lineEnd := 1199
    params := ["whence"]
    body := (.seq (.ifElse (.binop .lt (.var "whence") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "whence") (.int 5)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_pystate_c_check_interpreter_whence_L1190_spec : Prop :=
  ∀ (h : CHeap) (a_whence : CVal),
    (((evalBinOp .lt a_whence (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_check_interpreter_whence_L1190_fn [a_whence] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt a_whence (.int 0))).truthy = false → ((evalBinOp .gt a_whence (.int 5))).truthy = true → (callCFuncRet c_Python_pystate_c_check_interpreter_whence_L1190_fn [a_whence] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt a_whence (.int 0))).truthy = false → ((evalBinOp .gt a_whence (.int 5))).truthy = false → (callCFuncRet c_Python_pystate_c_check_interpreter_whence_L1190_fn [a_whence] h = (.int 0)))

theorem c_Python_pystate_c_check_interpreter_whence_L1190_thm : c_Python_pystate_c_check_interpreter_whence_L1190_spec := by unfold c_Python_pystate_c_check_interpreter_whence_L1190_spec c_Python_pystate_c_check_interpreter_whence_L1190_fn; c_wp

/-- Mirror of `Python/pystate.c:1459-1470` (`allocate_chunk`). -/
def c_Python_pystate_c_allocate_chunk_L1459_fn : CFunc :=
  { name := "allocate_chunk"
    pyFile := "Python/pystate.c"
    lineStart := 1459
    lineEnd := 1470
    params := ["size_in_bytes", "previous"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .mod (.var "size_in_bytes") (.opaque "sizeof_PyObject___" [])) (.int 0))])) (.seq (.callAssign "res" "_PyObject_VirtualAlloc" [(.var "size_in_bytes")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "res") "previous" (.var "previous")) (.seq (.assignField (.var "res") "size" (.var "size_in_bytes")) (.seq (.assignField (.var "res") "top" (.int 0)) (.ret (.var "res")))))))) }

def c_Python_pystate_c_allocate_chunk_L1459_spec : Prop :=
  ∀ (h : CHeap) (a_size_in_bytes : CVal) (a_previous : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_VirtualAlloc" [a_size_in_bytes] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_allocate_chunk_L1459_fn [a_size_in_bytes, a_previous] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_VirtualAlloc" [a_size_in_bytes] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_allocate_chunk_L1459_fn [a_size_in_bytes, a_previous] h = (defaultCEnv "_PyObject_VirtualAlloc" [a_size_in_bytes] h).1))

theorem c_Python_pystate_c_allocate_chunk_L1459_thm : c_Python_pystate_c_allocate_chunk_L1459_spec := by unfold c_Python_pystate_c_allocate_chunk_L1459_spec c_Python_pystate_c_allocate_chunk_L1459_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-typevarobject-c-Py-make-typevartuple-L1859"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["_Py_make_typevartuple"]
    statement := "_Py_make_typevartuple satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1859-1863"
    status := .proven
    prop := ``c_Objects_typevarobject_c__Py_make_typevartuple_L1859_spec
    thm := some ``c_Objects_typevarobject_c__Py_make_typevartuple_L1859_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-get-value-L1900"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_get_value"]
    statement := "typealias_get_value satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:1900-1920"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_get_value_L1900_spec
    thm := some ``c_Objects_typevarobject_c_typealias_get_value_L1900_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-repr-L1923"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_repr"]
    statement := "typealias_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1923-1927"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_repr_L1923_spec
    thm := some ``c_Objects_typevarobject_c_typealias_repr_L1923_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-value-L1936"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_value"]
    statement := "typealias_value satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1936-1940"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_value_L1936_spec
    thm := some ``c_Objects_typevarobject_c_typealias_value_L1936_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-evaluate-value-L1943"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_evaluate_value"]
    statement := "typealias_evaluate_value satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1943-1951"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_evaluate_value_L1943_spec
    thm := some ``c_Objects_typevarobject_c_typealias_evaluate_value_L1943_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-parameters-L1954"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_parameters"]
    statement := "typealias_parameters satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1954-1961"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_parameters_L1954_spec
    thm := some ``c_Objects_typevarobject_c_typealias_parameters_L1954_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-type-params-L1964"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_type_params"]
    statement := "typealias_type_params satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1964-1971"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_type_params_L1964_spec
    thm := some ``c_Objects_typevarobject_c_typealias_type_params_L1964_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-module-L1974"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_module"]
    statement := "typealias_module satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:1974-1994"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_module_L1974_spec
    thm := some ``c_Objects_typevarobject_c_typealias_module_L1974_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-set-module-L1997"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_set_module"]
    statement := "typealias_set_module satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1997-2007"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_set_module_L1997_spec
    thm := some ``c_Objects_typevarobject_c_typealias_set_module_L1997_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-reduce-impl-L2127"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_reduce_impl"]
    statement := "typealias_reduce_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:2127-2131"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_reduce_impl_L2127_spec
    thm := some ``c_Objects_typevarobject_c_typealias_reduce_impl_L2127_thm },
  { id := "c-wp-Objects-typevarobject-c-typealias-subscript-L2134"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typealias_subscript"]
    statement := "typealias_subscript satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:2134-2143"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typealias_subscript_L2134_spec
    thm := some ``c_Objects_typevarobject_c_typealias_subscript_L2134_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-mro-entries-L1421"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_mro_entries"]
    statement := "paramspec_mro_entries satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:1421-1426"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_mro_entries_L1421_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_mro_entries_L1421_thm },
  { id := "c-wp-Objects-typevarobject-c-unpack-iter-L1535"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["unpack_iter"]
    statement := "unpack_iter satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:1535-1550"
    status := .proven
    prop := ``c_Objects_typevarobject_c_unpack_iter_L1535_spec
    thm := some ``c_Objects_typevarobject_c_unpack_iter_L1535_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-impl-L1617"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_impl"]
    statement := "typevartuple_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:1617-1638"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_impl_L1617_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_impl_L1617_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-typing-subst-impl-L1649"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_typing_subst_impl"]
    statement := "typevartuple_typing_subst_impl satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:1649-1654"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_typing_subst_impl_L1649_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-typing-prepare-subst-impl-L1666"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_typing_prepare_subst_impl"]
    statement := "typevartuple_typing_prepare_subst_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1666-1674"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_typing_prepare_subst_impl_L1666_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-reduce-impl-L1682"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_reduce_impl"]
    statement := "typevartuple_reduce_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1682-1686"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_reduce_impl_L1682_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-has-default-impl-L1695"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_has_default_impl"]
    statement := "typevartuple_has_default_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1695-1703"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_has_default_impl_L1695_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-mro-entries-L1706"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_mro_entries"]
    statement := "typevartuple_mro_entries satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:1706-1711"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_mro_entries_L1706_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-default-L1738"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_default"]
    statement := "typevartuple_default satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:1738-1750"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_default_L1738_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_default_L1738_thm },
  { id := "c-wp-Objects-typevarobject-c-typevartuple-evaluate-default-L1753"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevartuple_evaluate_default"]
    statement := "typevartuple_evaluate_default satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:1753-1763"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_spec
    thm := some ``c_Objects_typevarobject_c_typevartuple_evaluate_default_L1753_thm },
  { id := "c-wp-Objects-typevarobject-c-Py-make-typevar-L1845"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["_Py_make_typevar"]
    statement := "_Py_make_typevar satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1845-1849"
    status := .proven
    prop := ``c_Objects_typevarobject_c__Py_make_typevar_L1845_spec
    thm := some ``c_Objects_typevarobject_c__Py_make_typevar_L1845_thm },
  { id := "c-wp-Objects-typevarobject-c-generic-init-subclass-L2349"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["generic_init_subclass"]
    statement := "generic_init_subclass satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:2349-2353"
    status := .proven
    prop := ``c_Objects_typevarobject_c_generic_init_subclass_L2349_spec
    thm := some ``c_Objects_typevarobject_c_generic_init_subclass_L2349_thm },
  { id := "c-wp-Objects-typevarobject-c-generic-class-getitem-L2356"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["generic_class_getitem"]
    statement := "generic_class_getitem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:2356-2360"
    status := .proven
    prop := ``c_Objects_typevarobject_c_generic_class_getitem_L2356_spec
    thm := some ``c_Objects_typevarobject_c_generic_class_getitem_L2356_thm },
  { id := "c-wp-Python-pystate-c-current-fast-get-L84"
    pyFile := "Python/pystate.c"
    pyFns := ["current_fast_get"]
    statement := "current_fast_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:84-87"
    status := .proven
    prop := ``c_Python_pystate_c_current_fast_get_L84_spec
    thm := some ``c_Python_pystate_c_current_fast_get_L84_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-GetCurrent-L111"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_GetCurrent"]
    statement := "_PyThreadState_GetCurrent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:111-114"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_GetCurrent_L111_spec
    thm := some ``c_Python_pystate_c__PyThreadState_GetCurrent_L111_thm },
  { id := "c-wp-Python-pystate-c-gilstate-get-L128"
    pyFile := "Python/pystate.c"
    pyFns := ["gilstate_get"]
    statement := "gilstate_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:128-131"
    status := .proven
    prop := ``c_Python_pystate_c_gilstate_get_L128_spec
    thm := some ``c_Python_pystate_c_gilstate_get_L128_thm },
  { id := "c-wp-Python-pystate-c-holds-gil-L281"
    pyFile := "Python/pystate.c"
    pyFns := ["holds_gil"]
    statement := "holds_gil satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:281-289"
    status := .proven
    prop := ``c_Python_pystate_c_holds_gil_L281_spec
    thm := some ``c_Python_pystate_c_holds_gil_L281_thm },
  { id := "c-wp-Python-pystate-c-is-env-enabled-L524"
    pyFile := "Python/pystate.c"
    pyFns := ["is_env_enabled"]
    statement := "is_env_enabled satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:524-528"
    status := .proven
    prop := ``c_Python_pystate_c_is_env_enabled_L524_spec
    thm := some ``c_Python_pystate_c_is_env_enabled_L524_thm },
  { id := "c-wp-Python-pystate-c-is-env-disabled-L531"
    pyFile := "Python/pystate.c"
    pyFns := ["is_env_disabled"]
    statement := "is_env_disabled satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:531-535"
    status := .proven
    prop := ``c_Python_pystate_c_is_env_disabled_L531_spec
    thm := some ``c_Python_pystate_c_is_env_disabled_L531_thm },
  { id := "c-wp-Python-pystate-c-set-main-thread-L1101"
    pyFile := "Python/pystate.c"
    pyFns := ["set_main_thread"]
    statement := "set_main_thread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:1101-1104"
    status := .proven
    prop := ``c_Python_pystate_c_set_main_thread_L1101_spec
    thm := some ``c_Python_pystate_c_set_main_thread_L1101_thm },
  { id := "c-wp-Python-pystate-c-PyErr-SetInterpreterAlreadyRunning-L1113"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyErr_SetInterpreterAlreadyRunning"]
    statement := "_PyErr_SetInterpreterAlreadyRunning satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:1113-1116"
    status := .proven
    prop := ``c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_spec
    thm := some ``c_Python_pystate_c__PyErr_SetInterpreterAlreadyRunning_L1113_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-IsRunningMain-L1160"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_IsRunningMain"]
    statement := "_PyThreadState_IsRunningMain satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:1160-1166"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_spec
    thm := some ``c_Python_pystate_c__PyThreadState_IsRunningMain_L1160_thm },
  { id := "c-wp-Python-pystate-c-check-interpreter-whence-L1190"
    pyFile := "Python/pystate.c"
    pyFns := ["check_interpreter_whence"]
    statement := "check_interpreter_whence satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:1190-1199"
    status := .proven
    prop := ``c_Python_pystate_c_check_interpreter_whence_L1190_spec
    thm := some ``c_Python_pystate_c_check_interpreter_whence_L1190_thm },
  { id := "c-wp-Python-pystate-c-allocate-chunk-L1459"
    pyFile := "Python/pystate.c"
    pyFns := ["allocate_chunk"]
    statement := "allocate_chunk satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:1459-1470"
    status := .proven
    prop := ``c_Python_pystate_c_allocate_chunk_L1459_spec
    thm := some ``c_Python_pystate_c_allocate_chunk_L1459_thm }
]

end PyLean.CWP.CWave12b
