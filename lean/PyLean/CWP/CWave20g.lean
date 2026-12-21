import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/flowgraph.c:731-740` (`make_except_stack`). -/
def c_Python_flowgraph_c_make_except_stack_L731_fn : CFunc :=
  { name := "make_except_stack"
    pyFile := "Python/flowgraph.c"
    lineStart := 731
    lineEnd := 740
    params := []
    body := (.seq (.callAssign "new" "PyMem_Malloc" [(.opaque "sizeof_struct__PyCfgExceptStack" [])]) (.seq (.ifElse (.binop .eq (.var "new") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "depth" (.int 0)) (.seq (.assignIndex (.field (.var "new") "handlers") (.int 0) (.int 0)) (.ret (.var "new")))))) }

def c_Python_flowgraph_c_make_except_stack_L731_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct__PyCfgExceptStack" [])] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_make_except_stack_L731_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c_make_except_stack_L731_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct__PyCfgExceptStack" [])] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_make_except_stack_L731_fn [] h = (defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_struct__PyCfgExceptStack" [])] h).1))

theorem c_Python_flowgraph_c_make_except_stack_L731_thm : c_Python_flowgraph_c_make_except_stack_L731_spec := by unfold c_Python_flowgraph_c_make_except_stack_L731_spec c_Python_flowgraph_c_make_except_stack_L731_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:804-817` (`stackdepth_push`). -/
def c_Python_flowgraph_c_stackdepth_push_L804_fn : CFunc :=
  { name := "stackdepth_push"
    pyFile := "Python/flowgraph.c"
    lineStart := 804
    lineEnd := 817
    params := ["sp", "b", "depth"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .lt (.field (.var "b") "b_startdepth") (.int 0)) (.binop .eq (.field (.var "b") "b_startdepth") (.var "depth")))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Invalid CFG, inconsistent stackdepth")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.binop .lt (.field (.var "b") "b_startdepth") (.var "depth")) (.binop .lt (.field (.var "b") "b_startdepth") (.int 100))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "b") "b_startdepth") (.int 0))])) (.seq (.assignField (.var "b") "b_startdepth" (.var "depth")) (.exprStmt (.var "b")))) .nop) (.ret (.int 0)))) }

def c_Python_flowgraph_c_stackdepth_push_L804_spec : Prop :=
  ∀ (h : CHeap) (a_sp : CVal) (o_b : Nat) (a_depth : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .lt (h.fields o_b "b_startdepth") (CVal.int 0)) (evalBinOp .eq (h.fields o_b "b_startdepth") a_depth)))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_stackdepth_push_L804_fn [a_sp, (CVal.ptr o_b), a_depth] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c_stackdepth_push_L804_fn [a_sp, (CVal.ptr o_b), a_depth] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .lt (h.fields o_b "b_startdepth") (CVal.int 0)) (evalBinOp .eq (h.fields o_b "b_startdepth") a_depth)))).truthy = false → ((evalBinOp .and (evalBinOp .lt (h.fields o_b "b_startdepth") a_depth) (evalBinOp .lt (h.fields o_b "b_startdepth") (CVal.int 100)))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_stackdepth_push_L804_fn [a_sp, (CVal.ptr o_b), a_depth] h).fields o_b "b_startdepth" = a_depth ∧ (∀ f' : String, f' ≠ "b_startdepth" → (callCFuncHeap c_Python_flowgraph_c_stackdepth_push_L804_fn [a_sp, (CVal.ptr o_b), a_depth] h).fields o_b f' = h.fields o_b f') ∧ callCFuncRet c_Python_flowgraph_c_stackdepth_push_L804_fn [a_sp, (CVal.ptr o_b), a_depth] h = (CVal.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .lt (h.fields o_b "b_startdepth") (CVal.int 0)) (evalBinOp .eq (h.fields o_b "b_startdepth") a_depth)))).truthy = false → ((evalBinOp .and (evalBinOp .lt (h.fields o_b "b_startdepth") a_depth) (evalBinOp .lt (h.fields o_b "b_startdepth") (CVal.int 100)))).truthy = false → (callCFuncRet c_Python_flowgraph_c_stackdepth_push_L804_fn [a_sp, (CVal.ptr o_b), a_depth] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_stackdepth_push_L804_thm : c_Python_flowgraph_c_stackdepth_push_L804_spec := by unfold c_Python_flowgraph_c_stackdepth_push_L804_spec c_Python_flowgraph_c_stackdepth_push_L804_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:3196-3201` (`symtable_visit_setcomp`). -/
def c_Python_symtable_c_symtable_visit_setcomp_L3196_fn : CFunc :=
  { name := "symtable_visit_setcomp"
    pyFile := "Python/symtable.c"
    lineStart := 3196
    lineEnd := 3201
    params := ["st", "e"]
    body := (.ret (.call "symtable_handle_comprehension" [(.var "st"), (.var "e"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_setcomp") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "SetComp") "generators"), (.field (.field (.field (.var "e") "v") "SetComp") "elt"), (.int 0)])) }

def c_Python_symtable_c_symtable_visit_setcomp_L3196_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_e : Nat),
    callCFuncRet c_Python_symtable_c_symtable_visit_setcomp_L3196_fn [a_st, (CVal.ptr o_e)] h = (defaultCEnv "symtable_handle_comprehension" [a_st, (CVal.ptr o_e), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_setcomp") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "SetComp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "SetComp") "elt"), (CVal.int 0)] h).1

theorem c_Python_symtable_c_symtable_visit_setcomp_L3196_thm : c_Python_symtable_c_symtable_visit_setcomp_L3196_spec := by unfold c_Python_symtable_c_symtable_visit_setcomp_L3196_spec c_Python_symtable_c_symtable_visit_setcomp_L3196_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:3204-3210` (`symtable_visit_dictcomp`). -/
def c_Python_symtable_c_symtable_visit_dictcomp_L3204_fn : CFunc :=
  { name := "symtable_visit_dictcomp"
    pyFile := "Python/symtable.c"
    lineStart := 3204
    lineEnd := 3210
    params := ["st", "e"]
    body := (.ret (.call "symtable_handle_comprehension" [(.var "st"), (.var "e"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_dictcomp") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "DictComp") "generators"), (.field (.field (.field (.var "e") "v") "DictComp") "key"), (.field (.field (.field (.var "e") "v") "DictComp") "value")])) }

def c_Python_symtable_c_symtable_visit_dictcomp_L3204_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_e : Nat),
    callCFuncRet c_Python_symtable_c_symtable_visit_dictcomp_L3204_fn [a_st, (CVal.ptr o_e)] h = (defaultCEnv "symtable_handle_comprehension" [a_st, (CVal.ptr o_e), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_dictcomp") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "DictComp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "DictComp") "key"), (fieldVal h (fieldVal h (h.fields o_e "v") "DictComp") "value")] h).1

theorem c_Python_symtable_c_symtable_visit_dictcomp_L3204_thm : c_Python_symtable_c_symtable_visit_dictcomp_L3204_spec := by unfold c_Python_symtable_c_symtable_visit_dictcomp_L3204_spec c_Python_symtable_c_symtable_visit_dictcomp_L3204_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-flowgraph-c-make-except-stack-L731"
    pyFile := "Python/flowgraph.c"
    pyFns := ["make_except_stack"]
    statement := "make_except_stack satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:731-740"
    status := .proven
    prop := ``c_Python_flowgraph_c_make_except_stack_L731_spec
    thm := some ``c_Python_flowgraph_c_make_except_stack_L731_thm },
  { id := "c-wp-Python-flowgraph-c-stackdepth-push-L804"
    pyFile := "Python/flowgraph.c"
    pyFns := ["stackdepth_push"]
    statement := "stackdepth_push satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:804-817"
    status := .proven
    prop := ``c_Python_flowgraph_c_stackdepth_push_L804_spec
    thm := some ``c_Python_flowgraph_c_stackdepth_push_L804_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-setcomp-L3196"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_setcomp"]
    statement := "symtable_visit_setcomp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:3196-3201"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_setcomp_L3196_spec
    thm := some ``c_Python_symtable_c_symtable_visit_setcomp_L3196_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-dictcomp-L3204"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_dictcomp"]
    statement := "symtable_visit_dictcomp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:3204-3210"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_dictcomp_L3204_spec
    thm := some ``c_Python_symtable_c_symtable_visit_dictcomp_L3204_thm }
]

end PyLean.CWP.CWave20g
