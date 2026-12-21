import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typevarobject.c:577-589` (`typevar_constraints`). -/
def c_Objects_typevarobject_c_typevar_constraints_L577_fn : CFunc :=
  { name := "typevar_constraints"
    pyFile := "Objects/typevarobject.c"
    lineStart := 577
    lineEnd := 589
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "constraints") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "constraints")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "evaluate_constraints") (.int 0)) (.ret (.call "PyTuple_New" [(.int 0)])) .nop) (.seq (.callAssign "constraints" "PyObject_CallNoArgs" [(.field (.var "self") "evaluate_constraints")]) (.seq (.assignField (.var "self") "constraints" (.call "_Py_XNewRef" [(.var "constraints")])) (.ret (.var "constraints"))))))) }

def c_Objects_typevarobject_c_typevar_constraints_L577_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "constraints") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_constraints_L577_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "constraints")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "constraints") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_constraints") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_constraints_L577_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyTuple_New" [(.int 0)] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "constraints") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_constraints") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_constraints_L577_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyObject_CallNoArgs" [(h.fields o_op "evaluate_constraints")] h).1))

theorem c_Objects_typevarobject_c_typevar_constraints_L577_thm : c_Objects_typevarobject_c_typevar_constraints_L577_spec := by unfold c_Objects_typevarobject_c_typevar_constraints_L577_spec c_Objects_typevarobject_c_typevar_constraints_L577_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:592-602` (`typevar_evaluate_bound`). -/
def c_Objects_typevarobject_c_typevar_evaluate_bound_L592_fn : CFunc :=
  { name := "typevar_evaluate_bound"
    pyFile := "Objects/typevarobject.c"
    lineStart := 592
    lineEnd := 602
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "evaluate_bound") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "evaluate_bound")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "bound") (.int 0)) (.ret (.call "constevaluator_alloc" [(.field (.var "self") "bound")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_typevarobject_c_typevar_evaluate_bound_L592_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "evaluate_bound") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_bound_L592_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "evaluate_bound")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_bound") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "bound") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_bound_L592_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "constevaluator_alloc" [(h.fields o_op "bound")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_bound") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "bound") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_bound_L592_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_typevarobject_c_typevar_evaluate_bound_L592_thm : c_Objects_typevarobject_c_typevar_evaluate_bound_L592_spec := by unfold c_Objects_typevarobject_c_typevar_evaluate_bound_L592_spec c_Objects_typevarobject_c_typevar_evaluate_bound_L592_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:605-615` (`typevar_evaluate_constraints`). -/
def c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_fn : CFunc :=
  { name := "typevar_evaluate_constraints"
    pyFile := "Objects/typevarobject.c"
    lineStart := 605
    lineEnd := 615
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "evaluate_constraints") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "evaluate_constraints")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "constraints") (.int 0)) (.ret (.call "constevaluator_alloc" [(.field (.var "self") "constraints")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "evaluate_constraints") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "evaluate_constraints")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_constraints") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "constraints") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "constevaluator_alloc" [(h.fields o_op "constraints")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_constraints") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "constraints") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_thm : c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_spec := by unfold c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_spec c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:618-628` (`typevar_evaluate_default`). -/
def c_Objects_typevarobject_c_typevar_evaluate_default_L618_fn : CFunc :=
  { name := "typevar_evaluate_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 618
    lineEnd := 628
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "evaluate_default") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "evaluate_default")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "default_value") (.int 0)) (.ret (.call "constevaluator_alloc" [(.field (.var "self") "default_value")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_typevarobject_c_typevar_evaluate_default_L618_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_default_L618_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "evaluate_default")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_default_L618_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "constevaluator_alloc" [(h.fields o_op "default_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_evaluate_default_L618_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_typevarobject_c_typevar_evaluate_default_L618_thm : c_Objects_typevarobject_c_typevar_evaluate_default_L618_spec := by unfold c_Objects_typevarobject_c_typevar_evaluate_default_L618_spec c_Objects_typevarobject_c_typevar_evaluate_default_L618_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:761-767` (`typevar_typing_subst_impl`). -/
def c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_fn : CFunc :=
  { name := "typevar_typing_subst_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 761
    lineEnd := 767
    params := ["self", "arg"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.var "self"), (.var "arg")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_typevar_subst"), (.var "args"), (.int 2)]) (.ret (.var "result")))) }

def c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_fn [a_self, a_arg] h = (defaultCEnv "call_typing_func_object" [(.str "_typevar_subst"), (.opaque "init_list" [a_self, a_arg]), (.int 2)] h).1

theorem c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_thm : c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_spec := by unfold c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_spec c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:835-839` (`typevar_reduce_impl`). -/
def c_Objects_typevarobject_c_typevar_reduce_impl_L835_fn : CFunc :=
  { name := "typevar_reduce_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 835
    lineEnd := 839
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.field (.var "self") "name")])) }

def c_Objects_typevarobject_c_typevar_reduce_impl_L835_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_typevarobject_c_typevar_reduce_impl_L835_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "name")] h).1

theorem c_Objects_typevarobject_c_typevar_reduce_impl_L835_thm : c_Objects_typevarobject_c_typevar_reduce_impl_L835_spec := by unfold c_Objects_typevarobject_c_typevar_reduce_impl_L835_spec c_Objects_typevarobject_c_typevar_reduce_impl_L835_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:848-856` (`typevar_has_default_impl`). -/
def c_Objects_typevarobject_c_typevar_has_default_impl_L848_fn : CFunc :=
  { name := "typevar_has_default_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 848
    lineEnd := 856
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "self") "evaluate_default") (.int 0)) (.binop .and (.binop .ne (.field (.var "self") "default_value") (.unop .addr (.var "_Py_NoDefaultStruct"))) (.binop .ne (.field (.var "self") "default_value") (.int 0)))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))) }

def c_Objects_typevarobject_c_typevar_has_default_impl_L848_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalBinOp .ne (h.fields o_self "evaluate_default") (.int 0)) (evalBinOp .and (evalBinOp .ne (h.fields o_self "default_value") (evalUnOp .addr .null)) (evalBinOp .ne (h.fields o_self "default_value") (.int 0))))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_has_default_impl_L848_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_self "evaluate_default") (.int 0)) (evalBinOp .and (evalBinOp .ne (h.fields o_self "default_value") (evalUnOp .addr .null)) (evalBinOp .ne (h.fields o_self "default_value") (.int 0))))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_has_default_impl_L848_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool false))))

theorem c_Objects_typevarobject_c_typevar_has_default_impl_L848_thm : c_Objects_typevarobject_c_typevar_has_default_impl_L848_spec := by unfold c_Objects_typevarobject_c_typevar_has_default_impl_L848_spec c_Objects_typevarobject_c_typevar_has_default_impl_L848_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:859-864` (`typevar_mro_entries`). -/
def c_Objects_typevarobject_c_typevar_mro_entries_L859_fn : CFunc :=
  { name := "typevar_mro_entries"
    pyFile := "Objects/typevarobject.c"
    lineStart := 859
    lineEnd := 864
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Cannot subclass an instance of TypeVar")])) (.ret (.int 0))) }

def c_Objects_typevarobject_c_typevar_mro_entries_L859_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_typevar_mro_entries_L859_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Objects_typevarobject_c_typevar_mro_entries_L859_fn [a_self, a_args] h = (.int 0)

theorem c_Objects_typevarobject_c_typevar_mro_entries_L859_thm : c_Objects_typevarobject_c_typevar_mro_entries_L859_spec := by unfold c_Objects_typevarobject_c_typevar_mro_entries_L859_spec c_Objects_typevarobject_c_typevar_mro_entries_L859_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:984-995` (`paramspecattr_richcompare`). -/
def c_Objects_typevarobject_c_paramspecattr_richcompare_L984_fn : CFunc :=
  { name := "paramspecattr_richcompare"
    pyFile := "Objects/typevarobject.c"
    lineStart := 984
    lineEnd := 995
    params := ["a", "b", "op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "a"), (.call "_Py_TYPE_impl" [(.var "b")])])) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "lhs" (.var "a")) (.seq (.assignLocal "rhs" (.var "b")) (.ret (.call "PyObject_RichCompare" [(.field (.var "lhs") "__origin__"), (.field (.var "rhs") "__origin__"), (.var "op")])))))) }

def c_Objects_typevarobject_c_paramspecattr_richcompare_L984_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_b : Nat) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_a), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).2).1)).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspecattr_richcompare_L984_fn [(.ptr o_a), (.ptr o_b), a_op] h = (evalUnOp .addr .null))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_a), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).2).1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_op (.int 2)) (evalBinOp .ne a_op (.int 3)))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspecattr_richcompare_L984_fn [(.ptr o_a), (.ptr o_b), a_op] h = (evalUnOp .addr .null))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_a), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).2).1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_op (.int 2)) (evalBinOp .ne a_op (.int 3)))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspecattr_richcompare_L984_fn [(.ptr o_a), (.ptr o_b), a_op] h = (defaultCEnv "PyObject_RichCompare" [((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_a), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).2).2.fields o_a "__origin__"), ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_a), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).2).2.fields o_b "__origin__"), a_op] (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_a), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_b)] h).2).2).1))

theorem c_Objects_typevarobject_c_paramspecattr_richcompare_L984_thm : c_Objects_typevarobject_c_paramspecattr_richcompare_L984_spec := by unfold c_Objects_typevarobject_c_paramspecattr_richcompare_L984_spec c_Objects_typevarobject_c_paramspecattr_richcompare_L984_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1003-1012` (`paramspecattr_new`). -/
def c_Objects_typevarobject_c_paramspecattr_new_L1003_fn : CFunc :=
  { name := "paramspecattr_new"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1003
    lineEnd := 1012
    params := ["tp", "origin"]
    body := (.seq (.callAssign "psa" "_PyObject_GC_New" [(.var "tp")]) (.seq (.ifElse (.binop .eq (.var "psa") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "psa") "__origin__" (.call "_Py_NewRef" [(.var "origin")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typevarobject.c"), (.int 1010), (.var "psa")])) (.ret (.var "psa")))))) }

def c_Objects_typevarobject_c_paramspecattr_new_L1003_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_origin : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [a_tp] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspecattr_new_L1003_fn [a_tp, a_origin] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [a_tp] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspecattr_new_L1003_fn [a_tp, a_origin] h = (defaultCEnv "_PyObject_GC_New" [a_tp] h).1))

theorem c_Objects_typevarobject_c_paramspecattr_new_L1003_thm : c_Objects_typevarobject_c_paramspecattr_new_L1003_spec := by unfold c_Objects_typevarobject_c_paramspecattr_new_L1003_spec c_Objects_typevarobject_c_paramspecattr_new_L1003_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1037-1041` (`paramspecargs_new_impl`). -/
def c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_fn : CFunc :=
  { name := "paramspecargs_new_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1037
    lineEnd := 1041
    params := ["type", "origin"]
    body := (.ret (.call "paramspecattr_new" [(.var "type"), (.var "origin")])) }

def c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_origin : CVal),
    callCFuncRet c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_fn [a_type, a_origin] h = (defaultCEnv "paramspecattr_new" [a_type, a_origin] h).1

theorem c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_thm : c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_spec := by unfold c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_spec c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1044-1049` (`paramspecargs_mro_entries`). -/
def c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_fn : CFunc :=
  { name := "paramspecargs_mro_entries"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1044
    lineEnd := 1049
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Cannot subclass an instance of ParamSpecArgs")])) (.ret (.int 0))) }

def c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_fn [a_self, a_args] h = (.int 0)

theorem c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_thm : c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_spec := by unfold c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_spec c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:78-81` (`NoDefault_repr`). -/
def c_Objects_typevarobject_c_NoDefault_repr_L78_fn : CFunc :=
  { name := "NoDefault_repr"
    pyFile := "Objects/typevarobject.c"
    lineStart := 78
    lineEnd := 81
    params := ["op"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "typing.NoDefault")])) }

def c_Objects_typevarobject_c_NoDefault_repr_L78_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_typevarobject_c_NoDefault_repr_L78_fn [a_op] h = (defaultCEnv "PyUnicode_FromString" [(.str "typing.NoDefault")] h).1

theorem c_Objects_typevarobject_c_NoDefault_repr_L78_thm : c_Objects_typevarobject_c_NoDefault_repr_L78_spec := by unfold c_Objects_typevarobject_c_NoDefault_repr_L78_spec c_Objects_typevarobject_c_NoDefault_repr_L78_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:84-87` (`NoDefault_reduce`). -/
def c_Objects_typevarobject_c_NoDefault_reduce_L84_fn : CFunc :=
  { name := "NoDefault_reduce"
    pyFile := "Objects/typevarobject.c"
    lineStart := 84
    lineEnd := 87
    params := ["op", "_unused_ignored"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "NoDefault")])) }

def c_Objects_typevarobject_c_NoDefault_reduce_L84_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_typevarobject_c_NoDefault_reduce_L84_fn [a_op, a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(.str "NoDefault")] h).1

theorem c_Objects_typevarobject_c_NoDefault_reduce_L84_thm : c_Objects_typevarobject_c_NoDefault_reduce_L84_spec := by unfold c_Objects_typevarobject_c_NoDefault_reduce_L84_spec c_Objects_typevarobject_c_NoDefault_reduce_L84_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:95-102` (`nodefault_new`). -/
def c_Objects_typevarobject_c_nodefault_new_L95_fn : CFunc :=
  { name := "nodefault_new"
    pyFile := "Objects/typevarobject.c"
    lineStart := 95
    lineEnd := 102
    params := ["type", "args", "kwargs"]
    body := (.seq (.ifElse (.binop .or (.call "PyTuple_GET_SIZE" [(.var "args")]) (.binop .and (.var "kwargs") (.call "PyDict_GET_SIZE" [(.var "kwargs")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "NoDefaultType takes no arguments")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.var "_Py_NoDefaultStruct")))) }

def c_Objects_typevarobject_c_nodefault_new_L95_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_nodefault_new_L95_fn [a_type, a_args, a_kwargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_nodefault_new_L95_fn [a_type, a_args, a_kwargs] h = (.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_nodefault_new_L95_fn [a_type, a_args, a_kwargs] h = (evalUnOp .addr .null)))

theorem c_Objects_typevarobject_c_nodefault_new_L95_thm : c_Objects_typevarobject_c_nodefault_new_L95_spec := by unfold c_Objects_typevarobject_c_nodefault_new_L95_spec c_Objects_typevarobject_c_nodefault_new_L95_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:105-112` (`nodefault_dealloc`). -/
def c_Objects_typevarobject_c_nodefault_dealloc_L105_fn : CFunc :=
  { name := "nodefault_dealloc"
    pyFile := "Objects/typevarobject.c"
    lineStart := 105
    lineEnd := 112
    params := ["nodefault"]
    body := (.exprStmt (.call "_Py_SetImmortal" [(.var "nodefault")])) }

def c_Objects_typevarobject_c_nodefault_dealloc_L105_spec : Prop :=
  ∀ (h : CHeap) (a_nodefault : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_nodefault_dealloc_L105_fn [a_nodefault] h).fields = ((defaultCEnv "_Py_SetImmortal" [a_nodefault] h).2).fields ∧
    (callCFuncHeap c_Objects_typevarobject_c_nodefault_dealloc_L105_fn [a_nodefault] h).exc = ((defaultCEnv "_Py_SetImmortal" [a_nodefault] h).2).exc

theorem c_Objects_typevarobject_c_nodefault_dealloc_L105_thm : c_Objects_typevarobject_c_nodefault_dealloc_L105_spec := by unfold c_Objects_typevarobject_c_nodefault_dealloc_L105_spec c_Objects_typevarobject_c_nodefault_dealloc_L105_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:170-174` (`constevaluator_repr`). -/
def c_Objects_typevarobject_c_constevaluator_repr_L170_fn : CFunc :=
  { name := "constevaluator_repr"
    pyFile := "Objects/typevarobject.c"
    lineStart := 170
    lineEnd := 174
    params := ["self"]
    body := (.seq (.assignLocal "ce" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<constevaluator %R>"), (.field (.var "ce") "value")]))) }

def c_Objects_typevarobject_c_constevaluator_repr_L170_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_typevarobject_c_constevaluator_repr_L170_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<constevaluator %R>"), (h.fields o_self "value")] h).1

theorem c_Objects_typevarobject_c_constevaluator_repr_L170_thm : c_Objects_typevarobject_c_constevaluator_repr_L170_spec := by unfold c_Objects_typevarobject_c_constevaluator_repr_L170_spec c_Objects_typevarobject_c_constevaluator_repr_L170_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:336-351` (`call_typing_func_object`). -/
def c_Objects_typevarobject_c_call_typing_func_object_L336_fn : CFunc :=
  { name := "call_typing_func_object"
    pyFile := "Objects/typevarobject.c"
    lineStart := 336
    lineEnd := 351
    params := ["name", "args", "nargs"]
    body := (.seq (.callAssign "typing" "PyImport_ImportModule" [(.str "typing")]) (.seq (.ifElse (.binop .eq (.var "typing") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "func" "PyObject_GetAttrString" [(.var "typing"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typing")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyObject_Vectorcall" [(.var "func"), (.var "args"), (.var "nargs"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typing")])) (.ret (.var "result"))))))))) }

def c_Objects_typevarobject_c_call_typing_func_object_L336_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_args : CVal) (a_nargs : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_call_typing_func_object_L336_fn [a_name, a_args, a_nargs] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_call_typing_func_object_L336_fn [a_name, a_args, a_nargs] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_call_typing_func_object_L336_fn [a_name, a_args, a_nargs] h = (defaultCEnv "PyObject_Vectorcall" [(defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1, a_args, a_nargs, (.int 0)] (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, a_name] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).2).1))

theorem c_Objects_typevarobject_c_call_typing_func_object_L336_thm : c_Objects_typevarobject_c_call_typing_func_object_L336_spec := by unfold c_Objects_typevarobject_c_call_typing_func_object_L336_spec c_Objects_typevarobject_c_call_typing_func_object_L336_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:354-368` (`type_check`). -/
def c_Objects_typevarobject_c_type_check_L354_fn : CFunc :=
  { name := "type_check"
    pyFile := "Objects/typevarobject.c"
    lineStart := 354
    lineEnd := 368
    params := ["arg", "msg"]
    body := (.seq (.ifElse (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "_Py_NewRef" [(.call "_Py_TYPE_impl" [(.var "arg")])])) .nop) (.seq (.callAssign "message_str" "PyUnicode_FromString" [(.var "msg")]) (.seq (.ifElse (.binop .eq (.var "message_str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "arg"), (.var "message_str")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_type_check"), (.var "args"), (.int 2)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "message_str")])) (.ret (.var "result")))))))) }

def c_Objects_typevarobject_c_type_check_L354_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_msg : CVal),
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_type_check_L354_fn [a_arg, a_msg] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [a_arg] h).1] (defaultCEnv "_Py_TYPE_impl" [a_arg] h).2).1)) ∧
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_msg] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_type_check_L354_fn [a_arg, a_msg] h = (.int 0))) ∧
    (((evalBinOp .eq a_arg (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_msg] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_type_check_L354_fn [a_arg, a_msg] h = (defaultCEnv "call_typing_func_object" [(.str "_type_check"), (.opaque "init_list" [a_arg, (defaultCEnv "PyUnicode_FromString" [a_msg] h).1]), (.int 2)] (defaultCEnv "PyUnicode_FromString" [a_msg] h).2).1))

theorem c_Objects_typevarobject_c_type_check_L354_thm : c_Objects_typevarobject_c_type_check_L354_spec := by unfold c_Objects_typevarobject_c_type_check_L354_spec c_Objects_typevarobject_c_type_check_L354_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:379-388` (`make_union`). -/
def c_Objects_typevarobject_c_make_union_L379_fn : CFunc :=
  { name := "make_union"
    pyFile := "Objects/typevarobject.c"
    lineStart := 379
    lineEnd := 388
    params := ["self", "other"]
    body := (.seq (.callAssign "args" "_PyTuple_FromPair" [(.var "self"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "u" "_Py_union_from_tuple" [(.var "args")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "u")))))) }

def c_Objects_typevarobject_c_make_union_L379_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [a_self, a_other] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_make_union_L379_fn [a_self, a_other] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [a_self, a_other] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_make_union_L379_fn [a_self, a_other] h = (defaultCEnv "_Py_union_from_tuple" [(defaultCEnv "_PyTuple_FromPair" [a_self, a_other] h).1] (defaultCEnv "_PyTuple_FromPair" [a_self, a_other] h).2).1))

theorem c_Objects_typevarobject_c_make_union_L379_thm : c_Objects_typevarobject_c_make_union_L379_spec := by unfold c_Objects_typevarobject_c_make_union_L379_spec c_Objects_typevarobject_c_make_union_L379_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:409-424` (`unpack`). -/
def c_Objects_typevarobject_c_unpack_L409_fn : CFunc :=
  { name := "unpack"
    pyFile := "Objects/typevarobject.c"
    lineStart := 409
    lineEnd := 424
    params := ["self"]
    body := (.seq (.callAssign "typing" "PyImport_ImportModule" [(.str "typing")]) (.seq (.ifElse (.binop .eq (.var "typing") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "unpack" "PyObject_GetAttrString" [(.var "typing"), (.str "Unpack")]) (.seq (.ifElse (.binop .eq (.var "unpack") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typing")])) (.ret (.int 0))) .nop) (.seq (.callAssign "unpacked" "PyObject_GetItem" [(.var "unpack"), (.var "self")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typing")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unpack")])) (.ret (.var "unpacked"))))))))) }

def c_Objects_typevarobject_c_unpack_L409_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_unpack_L409_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, (.str "Unpack")] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_unpack_L409_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, (.str "Unpack")] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_unpack_L409_fn [a_self] h = (defaultCEnv "PyObject_GetItem" [(defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, (.str "Unpack")] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).1, a_self] (defaultCEnv "PyObject_GetAttrString" [(defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).1, (.str "Unpack")] (defaultCEnv "PyImport_ImportModule" [(.str "typing")] h).2).2).1))

theorem c_Objects_typevarobject_c_unpack_L409_thm : c_Objects_typevarobject_c_unpack_L409_spec := by unfold c_Objects_typevarobject_c_unpack_L409_spec c_Objects_typevarobject_c_unpack_L409_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:547-559` (`typevar_bound`). -/
def c_Objects_typevarobject_c_typevar_bound_L547_fn : CFunc :=
  { name := "typevar_bound"
    pyFile := "Objects/typevarobject.c"
    lineStart := 547
    lineEnd := 559
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "bound") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "bound")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "evaluate_bound") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.callAssign "bound" "PyObject_CallNoArgs" [(.field (.var "self") "evaluate_bound")]) (.seq (.assignField (.var "self") "bound" (.call "_Py_XNewRef" [(.var "bound")])) (.ret (.var "bound"))))))) }

def c_Objects_typevarobject_c_typevar_bound_L547_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "bound") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_bound_L547_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "bound")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "bound") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_bound") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_bound_L547_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .ne (h.fields o_op "bound") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_bound") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_bound_L547_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyObject_CallNoArgs" [(h.fields o_op "evaluate_bound")] h).1))

theorem c_Objects_typevarobject_c_typevar_bound_L547_thm : c_Objects_typevarobject_c_typevar_bound_L547_spec := by unfold c_Objects_typevarobject_c_typevar_bound_L547_spec c_Objects_typevarobject_c_typevar_bound_L547_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:562-574` (`typevar_default`). -/
def c_Objects_typevarobject_c_typevar_default_L562_fn : CFunc :=
  { name := "typevar_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 562
    lineEnd := 574
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "default_value") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "default_value")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "evaluate_default") (.int 0)) (.ret (.unop .addr (.var "_Py_NoDefaultStruct"))) .nop) (.seq (.callAssign "default_value" "PyObject_CallNoArgs" [(.field (.var "self") "evaluate_default")]) (.seq (.assignField (.var "self") "default_value" (.call "_Py_XNewRef" [(.var "default_value")])) (.ret (.var "default_value"))))))) }

def c_Objects_typevarobject_c_typevar_default_L562_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_default_L562_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "default_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_default") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_typevar_default_L562_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr .null))) ∧
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_default") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_typevar_default_L562_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyObject_CallNoArgs" [(h.fields o_op "evaluate_default")] h).1))

theorem c_Objects_typevarobject_c_typevar_default_L562_thm : c_Objects_typevarobject_c_typevar_default_L562_spec := by unfold c_Objects_typevarobject_c_typevar_default_L562_spec c_Objects_typevarobject_c_typevar_default_L562_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1117-1121` (`paramspeckwargs_new_impl`). -/
def c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_fn : CFunc :=
  { name := "paramspeckwargs_new_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1117
    lineEnd := 1121
    params := ["type", "origin"]
    body := (.ret (.call "paramspecattr_new" [(.var "type"), (.var "origin")])) }

def c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_origin : CVal),
    callCFuncRet c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_fn [a_type, a_origin] h = (defaultCEnv "paramspecattr_new" [a_type, a_origin] h).1

theorem c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_thm : c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_spec := by unfold c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_spec c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1124-1129` (`paramspeckwargs_mro_entries`). -/
def c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_fn : CFunc :=
  { name := "paramspeckwargs_mro_entries"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1124
    lineEnd := 1129
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Cannot subclass an instance of ParamSpecKwargs")])) (.ret (.int 0))) }

def c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_fn [a_self, a_args] h = (.int 0)

theorem c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_thm : c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_spec := by unfold c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_spec c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1240-1244` (`paramspec_args`). -/
def c_Objects_typevarobject_c_paramspec_args_L1240_fn : CFunc :=
  { name := "paramspec_args"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1240
    lineEnd := 1244
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "paramspecargs_type")) (.ret (.call "paramspecattr_new" [(.var "tp"), (.var "self")]))) }

def c_Objects_typevarobject_c_paramspec_args_L1240_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_typevarobject_c_paramspec_args_L1240_fn [a_self, a__unused_closure] h = (defaultCEnv "paramspecattr_new" [(match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "cached_objects" | v => CVal.opaque "field:cached_objects" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "paramspecargs_type" | v => CVal.opaque "field:paramspecargs_type" [v]), a_self] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Objects_typevarobject_c_paramspec_args_L1240_thm : c_Objects_typevarobject_c_paramspec_args_L1240_spec := by unfold c_Objects_typevarobject_c_paramspec_args_L1240_spec c_Objects_typevarobject_c_paramspec_args_L1240_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1247-1251` (`paramspec_kwargs`). -/
def c_Objects_typevarobject_c_paramspec_kwargs_L1247_fn : CFunc :=
  { name := "paramspec_kwargs"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1247
    lineEnd := 1251
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "tp" (.field (.field (.call "_PyInterpreterState_GET" []) "cached_objects") "paramspeckwargs_type")) (.ret (.call "paramspecattr_new" [(.var "tp"), (.var "self")]))) }

def c_Objects_typevarobject_c_paramspec_kwargs_L1247_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Objects_typevarobject_c_paramspec_kwargs_L1247_fn [a_self, a__unused_closure] h = (defaultCEnv "paramspecattr_new" [(match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "cached_objects" | v => CVal.opaque "field:cached_objects" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "paramspeckwargs_type" | v => CVal.opaque "field:paramspeckwargs_type" [v]), a_self] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Objects_typevarobject_c_paramspec_kwargs_L1247_thm : c_Objects_typevarobject_c_paramspec_kwargs_L1247_spec := by unfold c_Objects_typevarobject_c_paramspec_kwargs_L1247_spec c_Objects_typevarobject_c_paramspec_kwargs_L1247_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1254-1266` (`paramspec_default`). -/
def c_Objects_typevarobject_c_paramspec_default_L1254_fn : CFunc :=
  { name := "paramspec_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1254
    lineEnd := 1266
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "default_value") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "default_value")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "evaluate_default") (.int 0)) (.ret (.unop .addr (.var "_Py_NoDefaultStruct"))) .nop) (.seq (.callAssign "default_value" "PyObject_CallNoArgs" [(.field (.var "self") "evaluate_default")]) (.seq (.assignField (.var "self") "default_value" (.call "_Py_XNewRef" [(.var "default_value")])) (.ret (.var "default_value"))))))) }

def c_Objects_typevarobject_c_paramspec_default_L1254_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_default_L1254_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "default_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_default") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_default_L1254_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr .null))) ∧
    (((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_op "evaluate_default") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspec_default_L1254_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyObject_CallNoArgs" [(h.fields o_op "evaluate_default")] h).1))

theorem c_Objects_typevarobject_c_paramspec_default_L1254_thm : c_Objects_typevarobject_c_paramspec_default_L1254_spec := by unfold c_Objects_typevarobject_c_paramspec_default_L1254_spec c_Objects_typevarobject_c_paramspec_default_L1254_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1269-1279` (`paramspec_evaluate_default`). -/
def c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_fn : CFunc :=
  { name := "paramspec_evaluate_default"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1269
    lineEnd := 1279
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "evaluate_default") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "evaluate_default")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "default_value") (.int 0)) (.ret (.call "constevaluator_alloc" [(.field (.var "self") "default_value")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "evaluate_default")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "constevaluator_alloc" [(h.fields o_op "default_value")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "evaluate_default") (.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_op "default_value") (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_fn [(.ptr o_op), a__unused_closure] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_thm : c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_spec := by unfold c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_spec c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1331-1352` (`paramspec_new_impl`). -/
def c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn : CFunc :=
  { name := "paramspec_new_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1331
    lineEnd := 1352
    params := ["type", "name", "bound", "default_value", "covariant", "contravariant", "infer_variance"]
    body := (.seq (.ifElse (.binop .and (.var "covariant") (.var "contravariant")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Bivariant types are not supported.")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.var "infer_variance") (.binop .or (.var "covariant") (.var "contravariant"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Variance cannot be specified with infer_variance.")])) (.ret (.int 0))) .nop) (.seq (.callAssign "module" "caller" []) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "ps" "paramspec_alloc" [(.var "name"), (.var "bound"), (.var "default_value"), (.var "covariant"), (.var "contravariant"), (.var "infer_variance"), (.var "module")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module")])) (.ret (.var "ps")))))))) }

def c_Objects_typevarobject_c_paramspec_new_impl_L1331_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (a_bound : CVal) (a_default_value : CVal) (a_covariant : CVal) (a_contravariant : CVal) (a_infer_variance : CVal),
    (((evalBinOp .and a_covariant a_contravariant)).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn [a_type, a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn [a_type, a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance] h = (.int 0))) ∧
    (((evalBinOp .and a_covariant a_contravariant)).truthy = false → ((evalBinOp .and a_infer_variance (evalBinOp .or a_covariant a_contravariant))).truthy = true → ((callCFuncHeap c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn [a_type, a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance] h).exc.isSome = true ∧ callCFuncRet c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn [a_type, a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance] h = (.int 0))) ∧
    (((evalBinOp .and a_covariant a_contravariant)).truthy = false → ((evalBinOp .and a_infer_variance (evalBinOp .or a_covariant a_contravariant))).truthy = false → ((evalBinOp .eq (defaultCEnv "caller" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn [a_type, a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance] h = (.int 0))) ∧
    (((evalBinOp .and a_covariant a_contravariant)).truthy = false → ((evalBinOp .and a_infer_variance (evalBinOp .or a_covariant a_contravariant))).truthy = false → ((evalBinOp .eq (defaultCEnv "caller" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn [a_type, a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance] h = (defaultCEnv "paramspec_alloc" [a_name, a_bound, a_default_value, a_covariant, a_contravariant, a_infer_variance, (defaultCEnv "caller" [] h).1] (defaultCEnv "caller" [] h).2).1))

theorem c_Objects_typevarobject_c_paramspec_new_impl_L1331_thm : c_Objects_typevarobject_c_paramspec_new_impl_L1331_spec := by unfold c_Objects_typevarobject_c_paramspec_new_impl_L1331_spec c_Objects_typevarobject_c_paramspec_new_impl_L1331_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1364-1370` (`paramspec_typing_subst_impl`). -/
def c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_fn : CFunc :=
  { name := "paramspec_typing_subst_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1364
    lineEnd := 1370
    params := ["self", "arg"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.var "self"), (.var "arg")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_paramspec_subst"), (.var "args"), (.int 2)]) (.ret (.var "result")))) }

def c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_fn [a_self, a_arg] h = (defaultCEnv "call_typing_func_object" [(.str "_paramspec_subst"), (.opaque "init_list" [a_self, a_arg]), (.int 2)] h).1

theorem c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_thm : c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_spec := by unfold c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_spec c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1382-1390` (`paramspec_typing_prepare_subst_impl`). -/
def c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_fn : CFunc :=
  { name := "paramspec_typing_prepare_subst_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1382
    lineEnd := 1390
    params := ["self", "alias", "args"]
    body := (.seq (.assignLocal "args_array" (.opaque "init_list" [(.var "self"), (.var "alias"), (.var "args")])) (.seq (.callAssign "result" "call_typing_func_object" [(.str "_paramspec_prepare_subst"), (.var "args_array"), (.int 3)]) (.ret (.var "result")))) }

def c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_alias : CVal) (a_args : CVal),
    callCFuncRet c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_fn [a_self, a_alias, a_args] h = (defaultCEnv "call_typing_func_object" [(.str "_paramspec_prepare_subst"), (.opaque "init_list" [a_self, a_alias, a_args]), (.int 3)] h).1

theorem c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_thm : c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_spec := by unfold c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_spec c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1398-1402` (`paramspec_reduce_impl`). -/
def c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_fn : CFunc :=
  { name := "paramspec_reduce_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1398
    lineEnd := 1402
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.field (.var "self") "name")])) }

def c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_fn [(.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "name")] h).1

theorem c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_thm : c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_spec := by unfold c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_spec c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1410-1418` (`paramspec_has_default_impl`). -/
def c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_fn : CFunc :=
  { name := "paramspec_has_default_impl"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1410
    lineEnd := 1418
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "self") "evaluate_default") (.int 0)) (.binop .and (.binop .ne (.field (.var "self") "default_value") (.unop .addr (.var "_Py_NoDefaultStruct"))) (.binop .ne (.field (.var "self") "default_value") (.int 0)))) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))) }

def c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalBinOp .ne (h.fields o_self "evaluate_default") (.int 0)) (evalBinOp .and (evalBinOp .ne (h.fields o_self "default_value") (evalUnOp .addr .null)) (evalBinOp .ne (h.fields o_self "default_value") (.int 0))))).truthy = true → (callCFuncRet c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool true)))) ∧
    (((evalBinOp .or (evalBinOp .ne (h.fields o_self "evaluate_default") (.int 0)) (evalBinOp .and (evalBinOp .ne (h.fields o_self "default_value") (evalUnOp .addr .null)) (evalBinOp .ne (h.fields o_self "default_value") (.int 0))))).truthy = false → (callCFuncRet c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_fn [(.ptr o_self)] h = (evalUnOp .addr (.bool false))))

theorem c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_thm : c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_spec := by unfold c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_spec c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_fn; c_wp

/-- Mirror of `Objects/typevarobject.c:1852-1856` (`_Py_make_paramspec`). -/
def c_Objects_typevarobject_c__Py_make_paramspec_L1852_fn : CFunc :=
  { name := "_Py_make_paramspec"
    pyFile := "Objects/typevarobject.c"
    lineStart := 1852
    lineEnd := 1856
    params := ["_unused_ignored", "v"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "paramspec_alloc" [(.var "v"), (.int 0), (.int 0), (.int 0), (.int 0), (.int 1), (.int 0)]))) }

def c_Objects_typevarobject_c__Py_make_paramspec_L1852_spec : Prop :=
  ∀ (h : CHeap) (a__unused_ignored : CVal) (a_v : CVal),
    callCFuncRet c_Objects_typevarobject_c__Py_make_paramspec_L1852_fn [a__unused_ignored, a_v] h = (defaultCEnv "paramspec_alloc" [a_v, (.int 0), (.int 0), (.int 0), (.int 0), (.int 1), (.int 0)] h).1

theorem c_Objects_typevarobject_c__Py_make_paramspec_L1852_thm : c_Objects_typevarobject_c__Py_make_paramspec_L1852_spec := by unfold c_Objects_typevarobject_c__Py_make_paramspec_L1852_spec c_Objects_typevarobject_c__Py_make_paramspec_L1852_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-typevarobject-c-typevar-constraints-L577"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_constraints"]
    statement := "typevar_constraints satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:577-589"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_constraints_L577_spec
    thm := some ``c_Objects_typevarobject_c_typevar_constraints_L577_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-evaluate-bound-L592"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_evaluate_bound"]
    statement := "typevar_evaluate_bound satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:592-602"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_evaluate_bound_L592_spec
    thm := some ``c_Objects_typevarobject_c_typevar_evaluate_bound_L592_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-evaluate-constraints-L605"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_evaluate_constraints"]
    statement := "typevar_evaluate_constraints satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:605-615"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_spec
    thm := some ``c_Objects_typevarobject_c_typevar_evaluate_constraints_L605_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-evaluate-default-L618"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_evaluate_default"]
    statement := "typevar_evaluate_default satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:618-628"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_evaluate_default_L618_spec
    thm := some ``c_Objects_typevarobject_c_typevar_evaluate_default_L618_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-typing-subst-impl-L761"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_typing_subst_impl"]
    statement := "typevar_typing_subst_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:761-767"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_spec
    thm := some ``c_Objects_typevarobject_c_typevar_typing_subst_impl_L761_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-reduce-impl-L835"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_reduce_impl"]
    statement := "typevar_reduce_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:835-839"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_reduce_impl_L835_spec
    thm := some ``c_Objects_typevarobject_c_typevar_reduce_impl_L835_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-has-default-impl-L848"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_has_default_impl"]
    statement := "typevar_has_default_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:848-856"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_has_default_impl_L848_spec
    thm := some ``c_Objects_typevarobject_c_typevar_has_default_impl_L848_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-mro-entries-L859"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_mro_entries"]
    statement := "typevar_mro_entries satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:859-864"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_mro_entries_L859_spec
    thm := some ``c_Objects_typevarobject_c_typevar_mro_entries_L859_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspecattr-richcompare-L984"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspecattr_richcompare"]
    statement := "paramspecattr_richcompare satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:984-995"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspecattr_richcompare_L984_spec
    thm := some ``c_Objects_typevarobject_c_paramspecattr_richcompare_L984_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspecattr-new-L1003"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspecattr_new"]
    statement := "paramspecattr_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1003-1012"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspecattr_new_L1003_spec
    thm := some ``c_Objects_typevarobject_c_paramspecattr_new_L1003_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspecargs-new-impl-L1037"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspecargs_new_impl"]
    statement := "paramspecargs_new_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1037-1041"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_spec
    thm := some ``c_Objects_typevarobject_c_paramspecargs_new_impl_L1037_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspecargs-mro-entries-L1044"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspecargs_mro_entries"]
    statement := "paramspecargs_mro_entries satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:1044-1049"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_spec
    thm := some ``c_Objects_typevarobject_c_paramspecargs_mro_entries_L1044_thm },
  { id := "c-wp-Objects-typevarobject-c-NoDefault-repr-L78"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["NoDefault_repr"]
    statement := "NoDefault_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:78-81"
    status := .proven
    prop := ``c_Objects_typevarobject_c_NoDefault_repr_L78_spec
    thm := some ``c_Objects_typevarobject_c_NoDefault_repr_L78_thm },
  { id := "c-wp-Objects-typevarobject-c-NoDefault-reduce-L84"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["NoDefault_reduce"]
    statement := "NoDefault_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:84-87"
    status := .proven
    prop := ``c_Objects_typevarobject_c_NoDefault_reduce_L84_spec
    thm := some ``c_Objects_typevarobject_c_NoDefault_reduce_L84_thm },
  { id := "c-wp-Objects-typevarobject-c-nodefault-new-L95"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["nodefault_new"]
    statement := "nodefault_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:95-102"
    status := .proven
    prop := ``c_Objects_typevarobject_c_nodefault_new_L95_spec
    thm := some ``c_Objects_typevarobject_c_nodefault_new_L95_thm },
  { id := "c-wp-Objects-typevarobject-c-nodefault-dealloc-L105"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["nodefault_dealloc"]
    statement := "nodefault_dealloc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:105-112"
    status := .proven
    prop := ``c_Objects_typevarobject_c_nodefault_dealloc_L105_spec
    thm := some ``c_Objects_typevarobject_c_nodefault_dealloc_L105_thm },
  { id := "c-wp-Objects-typevarobject-c-constevaluator-repr-L170"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["constevaluator_repr"]
    statement := "constevaluator_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:170-174"
    status := .proven
    prop := ``c_Objects_typevarobject_c_constevaluator_repr_L170_spec
    thm := some ``c_Objects_typevarobject_c_constevaluator_repr_L170_thm },
  { id := "c-wp-Objects-typevarobject-c-call-typing-func-object-L336"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["call_typing_func_object"]
    statement := "call_typing_func_object satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:336-351"
    status := .proven
    prop := ``c_Objects_typevarobject_c_call_typing_func_object_L336_spec
    thm := some ``c_Objects_typevarobject_c_call_typing_func_object_L336_thm },
  { id := "c-wp-Objects-typevarobject-c-type-check-L354"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["type_check"]
    statement := "type_check satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:354-368"
    status := .proven
    prop := ``c_Objects_typevarobject_c_type_check_L354_spec
    thm := some ``c_Objects_typevarobject_c_type_check_L354_thm },
  { id := "c-wp-Objects-typevarobject-c-make-union-L379"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["make_union"]
    statement := "make_union satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:379-388"
    status := .proven
    prop := ``c_Objects_typevarobject_c_make_union_L379_spec
    thm := some ``c_Objects_typevarobject_c_make_union_L379_thm },
  { id := "c-wp-Objects-typevarobject-c-unpack-L409"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["unpack"]
    statement := "unpack satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:409-424"
    status := .proven
    prop := ``c_Objects_typevarobject_c_unpack_L409_spec
    thm := some ``c_Objects_typevarobject_c_unpack_L409_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-bound-L547"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_bound"]
    statement := "typevar_bound satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:547-559"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_bound_L547_spec
    thm := some ``c_Objects_typevarobject_c_typevar_bound_L547_thm },
  { id := "c-wp-Objects-typevarobject-c-typevar-default-L562"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["typevar_default"]
    statement := "typevar_default satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:562-574"
    status := .proven
    prop := ``c_Objects_typevarobject_c_typevar_default_L562_spec
    thm := some ``c_Objects_typevarobject_c_typevar_default_L562_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspeckwargs-new-impl-L1117"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspeckwargs_new_impl"]
    statement := "paramspeckwargs_new_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1117-1121"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_spec
    thm := some ``c_Objects_typevarobject_c_paramspeckwargs_new_impl_L1117_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspeckwargs-mro-entries-L1124"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspeckwargs_mro_entries"]
    statement := "paramspeckwargs_mro_entries satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typevarobject.c:1124-1129"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_spec
    thm := some ``c_Objects_typevarobject_c_paramspeckwargs_mro_entries_L1124_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-args-L1240"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_args"]
    statement := "paramspec_args satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1240-1244"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_args_L1240_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_args_L1240_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-kwargs-L1247"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_kwargs"]
    statement := "paramspec_kwargs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1247-1251"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_kwargs_L1247_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_kwargs_L1247_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-default-L1254"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_default"]
    statement := "paramspec_default satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:1254-1266"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_default_L1254_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_default_L1254_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-evaluate-default-L1269"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_evaluate_default"]
    statement := "paramspec_evaluate_default satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typevarobject.c:1269-1279"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_evaluate_default_L1269_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-new-impl-L1331"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_new_impl"]
    statement := "paramspec_new_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/typevarobject.c:1331-1352"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_new_impl_L1331_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_new_impl_L1331_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-typing-subst-impl-L1364"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_typing_subst_impl"]
    statement := "paramspec_typing_subst_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1364-1370"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_typing_subst_impl_L1364_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-typing-prepare-subst-impl-L1382"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_typing_prepare_subst_impl"]
    statement := "paramspec_typing_prepare_subst_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1382-1390"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_typing_prepare_subst_impl_L1382_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-reduce-impl-L1398"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_reduce_impl"]
    statement := "paramspec_reduce_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1398-1402"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_reduce_impl_L1398_thm },
  { id := "c-wp-Objects-typevarobject-c-paramspec-has-default-impl-L1410"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["paramspec_has_default_impl"]
    statement := "paramspec_has_default_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typevarobject.c:1410-1418"
    status := .proven
    prop := ``c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_spec
    thm := some ``c_Objects_typevarobject_c_paramspec_has_default_impl_L1410_thm },
  { id := "c-wp-Objects-typevarobject-c-Py-make-paramspec-L1852"
    pyFile := "Objects/typevarobject.c"
    pyFns := ["_Py_make_paramspec"]
    statement := "_Py_make_paramspec satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typevarobject.c:1852-1856"
    status := .proven
    prop := ``c_Objects_typevarobject_c__Py_make_paramspec_L1852_spec
    thm := some ``c_Objects_typevarobject_c__Py_make_paramspec_L1852_thm }
]

end PyLean.CWP.CWave12a
