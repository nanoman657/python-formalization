import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave4f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pathconfig.c:324-328` (`Py_GetPythonHome`). -/
def c_Python_pathconfig_c_Py_GetPythonHome_L324_fn : CFunc :=
  { name := "Py_GetPythonHome"
    pyFile := "Python/pathconfig.c"
    lineStart := 324
    lineEnd := 328
    params := []
    body := (.ret (.field (.var "_Py_path_config") "home")) }

def c_Python_pathconfig_c_Py_GetPythonHome_L324_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pathconfig_c_Py_GetPythonHome_L324_fn [] h = (match .null with | CVal.ptr o => h.fields o "home" | v => CVal.opaque "field:home" [v])

theorem c_Python_pathconfig_c_Py_GetPythonHome_L324_thm : c_Python_pathconfig_c_Py_GetPythonHome_L324_spec := by unfold c_Python_pathconfig_c_Py_GetPythonHome_L324_spec c_Python_pathconfig_c_Py_GetPythonHome_L324_fn; c_wp

/-- Mirror of `Python/pathconfig.c:332-336` (`Py_GetProgramName`). -/
def c_Python_pathconfig_c_Py_GetProgramName_L332_fn : CFunc :=
  { name := "Py_GetProgramName"
    pyFile := "Python/pathconfig.c"
    lineStart := 332
    lineEnd := 336
    params := []
    body := (.ret (.field (.var "_Py_path_config") "program_name")) }

def c_Python_pathconfig_c_Py_GetProgramName_L332_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pathconfig_c_Py_GetProgramName_L332_fn [] h = (match .null with | CVal.ptr o => h.fields o "program_name" | v => CVal.opaque "field:program_name" [v])

theorem c_Python_pathconfig_c_Py_GetProgramName_L332_thm : c_Python_pathconfig_c_Py_GetProgramName_L332_spec := by unfold c_Python_pathconfig_c_Py_GetProgramName_L332_spec c_Python_pathconfig_c_Py_GetProgramName_L332_fn; c_wp

/-- Mirror of `Objects/capsule.c:25-40` (`_is_legal_capsule`). -/
def c_Objects_capsule_c__is_legal_capsule_L25_fn : CFunc :=
  { name := "_is_legal_capsule"
    pyFile := "Objects/capsule.c"
    lineStart := 25
    lineEnd := 40
    params := ["op", "invalid_capsule"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.var "op")) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyCapsule_Type"))]))) .nop .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "capsule") "pointer") (.int 0)) .nop .nop) (.seq (.ret (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.var "invalid_capsule")])) (.ret (.int 0))))))) }

def c_Objects_capsule_c__is_legal_capsule_L25_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_invalid_capsule : CVal),
    (((evalBinOp .or (evalUnOp .not (.ptr o_op)) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1))).truthy = true → ((evalBinOp .eq ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "pointer") (.int 0))).truthy = true → (callCFuncRet c_Objects_capsule_c__is_legal_capsule_L25_fn [(.ptr o_op), a_invalid_capsule] h = (.int 1))) ∧
    (((evalBinOp .or (evalUnOp .not (.ptr o_op)) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1))).truthy = true → ((evalBinOp .eq ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "pointer") (.int 0))).truthy = false → (callCFuncRet c_Objects_capsule_c__is_legal_capsule_L25_fn [(.ptr o_op), a_invalid_capsule] h = (.int 1))) ∧
    (((evalBinOp .or (evalUnOp .not (.ptr o_op)) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "pointer") (.int 0))).truthy = true → (callCFuncRet c_Objects_capsule_c__is_legal_capsule_L25_fn [(.ptr o_op), a_invalid_capsule] h = (.int 1))) ∧
    (((evalBinOp .or (evalUnOp .not (.ptr o_op)) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "pointer") (.int 0))).truthy = false → (callCFuncRet c_Objects_capsule_c__is_legal_capsule_L25_fn [(.ptr o_op), a_invalid_capsule] h = (.int 1)))

theorem c_Objects_capsule_c__is_legal_capsule_L25_thm : c_Objects_capsule_c__is_legal_capsule_L25_spec := by unfold c_Objects_capsule_c__is_legal_capsule_L25_spec c_Objects_capsule_c__is_legal_capsule_L25_fn; c_wp

/-- Mirror of `Objects/capsule.c:48-55` (`name_matches`). -/
def c_Objects_capsule_c_name_matches_L48_fn : CFunc :=
  { name := "name_matches"
    pyFile := "Objects/capsule.c"
    lineStart := 48
    lineEnd := 55
    params := ["name1", "name2"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.var "name1")) (.unop .not (.var "name2"))) (.ret (.binop .eq (.var "name1") (.var "name2"))) .nop) (.ret (.unop .not (.call "strcmp" [(.var "name1"), (.var "name2")])))) }

def c_Objects_capsule_c_name_matches_L48_spec : Prop :=
  ∀ (h : CHeap) (a_name1 : CVal) (a_name2 : CVal),
    (((evalBinOp .or (evalUnOp .not a_name1) (evalUnOp .not a_name2))).truthy = true → (callCFuncRet c_Objects_capsule_c_name_matches_L48_fn [a_name1, a_name2] h = (evalBinOp .eq a_name1 a_name2))) ∧
    (((evalBinOp .or (evalUnOp .not a_name1) (evalUnOp .not a_name2))).truthy = false → (callCFuncRet c_Objects_capsule_c_name_matches_L48_fn [a_name1, a_name2] h = (evalUnOp .not (defaultCEnv "strcmp" [a_name1, a_name2] h).1)))

theorem c_Objects_capsule_c_name_matches_L48_thm : c_Objects_capsule_c_name_matches_L48_spec := by unfold c_Objects_capsule_c_name_matches_L48_spec c_Objects_capsule_c_name_matches_L48_fn; c_wp

/-- Mirror of `Objects/capsule.c:87-95` (`PyCapsule_IsValid`). -/
def c_Objects_capsule_c_PyCapsule_IsValid_L87_fn : CFunc :=
  { name := "PyCapsule_IsValid"
    pyFile := "Objects/capsule.c"
    lineStart := 87
    lineEnd := 95
    params := ["op", "name"]
    body := (.seq (.assignLocal "capsule" (.var "op")) (.ret (.binop .and (.binop .and (.binop .and (.binop .ne (.var "capsule") (.int 0)) (.call "_Py_IS_TYPE_impl" [(.var "capsule"), (.unop .addr (.var "PyCapsule_Type"))])) (.binop .ne (.field (.var "capsule") "pointer") (.int 0))) (.call "name_matches" [(.field (.var "capsule") "name"), (.var "name")])))) }

def c_Objects_capsule_c_PyCapsule_IsValid_L87_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_name : CVal),
    callCFuncRet c_Objects_capsule_c_PyCapsule_IsValid_L87_fn [(.ptr o_op), a_name] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ne (.ptr o_op) (.int 0)) (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).1) (evalBinOp .ne ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "pointer") (.int 0))) (defaultCEnv "name_matches" [((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2.fields o_op "name"), a_name] (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_op), (evalUnOp .addr .null)] h).2).1)

theorem c_Objects_capsule_c_PyCapsule_IsValid_L87_thm : c_Objects_capsule_c_PyCapsule_IsValid_L87_spec := by unfold c_Objects_capsule_c_PyCapsule_IsValid_L87_spec c_Objects_capsule_c_PyCapsule_IsValid_L87_fn; c_wp

/-- Mirror of `Objects/capsule.c:99-112` (`PyCapsule_GetPointer`). -/
def c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn : CFunc :=
  { name := "PyCapsule_GetPointer"
    pyFile := "Objects/capsule.c"
    lineStart := 99
    lineEnd := 112
    params := ["op", "name"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.ifElse (.unop .not (.call "name_matches" [(.var "name"), (.field (.var "capsule") "name")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "PyCapsule_GetPointer called with incorrect name")])) (.ret (.int 0))) .nop) (.ret (.field (.var "capsule") "pointer"))))) }

def c_Objects_capsule_c_PyCapsule_GetPointer_L99_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_name : CVal),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn [(.ptr o_op), a_name] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "name_matches" [a_name, ((defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).2.fields o_op "name")] (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn [(.ptr o_op), a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn [(.ptr o_op), a_name] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "name_matches" [a_name, ((defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).2.fields o_op "name")] (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).2).1)).truthy = false → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn [(.ptr o_op), a_name] h = ((defaultCEnv "name_matches" [a_name, ((defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).2.fields o_op "name")] (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetPointer called with invalid PyCapsule object")] h).2).2.fields o_op "pointer")))

theorem c_Objects_capsule_c_PyCapsule_GetPointer_L99_thm : c_Objects_capsule_c_PyCapsule_GetPointer_L99_spec := by unfold c_Objects_capsule_c_PyCapsule_GetPointer_L99_spec c_Objects_capsule_c_PyCapsule_GetPointer_L99_fn; c_wp

/-- Mirror of `Objects/capsule.c:116-123` (`PyCapsule_GetName`). -/
def c_Objects_capsule_c_PyCapsule_GetName_L116_fn : CFunc :=
  { name := "PyCapsule_GetName"
    pyFile := "Objects/capsule.c"
    lineStart := 116
    lineEnd := 123
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_GetName called with invalid PyCapsule object")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.ret (.field (.var "capsule") "name")))) }

def c_Objects_capsule_c_PyCapsule_GetName_L116_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetName called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetName_L116_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetName called with invalid PyCapsule object")] h).1)).truthy = false → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetName_L116_fn [(.ptr o_op)] h = ((defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetName called with invalid PyCapsule object")] h).2.fields o_op "name")))

theorem c_Objects_capsule_c_PyCapsule_GetName_L116_thm : c_Objects_capsule_c_PyCapsule_GetName_L116_spec := by unfold c_Objects_capsule_c_PyCapsule_GetName_L116_spec c_Objects_capsule_c_PyCapsule_GetName_L116_fn; c_wp

/-- Mirror of `Objects/capsule.c:127-134` (`PyCapsule_GetDestructor`). -/
def c_Objects_capsule_c_PyCapsule_GetDestructor_L127_fn : CFunc :=
  { name := "PyCapsule_GetDestructor"
    pyFile := "Objects/capsule.c"
    lineStart := 127
    lineEnd := 134
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_GetDestructor called with invalid PyCapsule object")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.ret (.field (.var "capsule") "destructor")))) }

def c_Objects_capsule_c_PyCapsule_GetDestructor_L127_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetDestructor called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetDestructor_L127_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetDestructor called with invalid PyCapsule object")] h).1)).truthy = false → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetDestructor_L127_fn [(.ptr o_op)] h = ((defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetDestructor called with invalid PyCapsule object")] h).2.fields o_op "destructor")))

theorem c_Objects_capsule_c_PyCapsule_GetDestructor_L127_thm : c_Objects_capsule_c_PyCapsule_GetDestructor_L127_spec := by unfold c_Objects_capsule_c_PyCapsule_GetDestructor_L127_spec c_Objects_capsule_c_PyCapsule_GetDestructor_L127_fn; c_wp

/-- Mirror of `Objects/capsule.c:138-145` (`PyCapsule_GetContext`). -/
def c_Objects_capsule_c_PyCapsule_GetContext_L138_fn : CFunc :=
  { name := "PyCapsule_GetContext"
    pyFile := "Objects/capsule.c"
    lineStart := 138
    lineEnd := 145
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_GetContext called with invalid PyCapsule object")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.ret (.field (.var "capsule") "context")))) }

def c_Objects_capsule_c_PyCapsule_GetContext_L138_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetContext called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetContext_L138_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetContext called with invalid PyCapsule object")] h).1)).truthy = false → (callCFuncRet c_Objects_capsule_c_PyCapsule_GetContext_L138_fn [(.ptr o_op)] h = ((defaultCEnv "_is_legal_capsule" [(.ptr o_op), (.str "PyCapsule_GetContext called with invalid PyCapsule object")] h).2.fields o_op "context")))

theorem c_Objects_capsule_c_PyCapsule_GetContext_L138_thm : c_Objects_capsule_c_PyCapsule_GetContext_L138_spec := by unfold c_Objects_capsule_c_PyCapsule_GetContext_L138_spec c_Objects_capsule_c_PyCapsule_GetContext_L138_fn; c_wp

/-- Mirror of `Objects/capsule.c:299-315` (`capsule_repr`). -/
def c_Objects_capsule_c_capsule_repr_L299_fn : CFunc :=
  { name := "capsule_repr"
    pyFile := "Objects/capsule.c"
    lineStart := 299
    lineEnd := 315
    params := ["o"]
    body := (.seq (.assignLocal "capsule" (.var "o")) (.seq (.ifElse (.field (.var "capsule") "name") (.seq (.assignLocal "quote" (.str "\\\"")) (.assignLocal "name" (.field (.var "capsule") "name"))) (.seq (.assignLocal "quote" (.str "")) (.assignLocal "name" (.str "NULL")))) (.ret (.call "PyUnicode_FromFormat" [(.str "<capsule object %s%s%s at %p>"), (.var "quote"), (.var "name"), (.var "quote"), (.var "capsule")])))) }

def c_Objects_capsule_c_capsule_repr_L299_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat),
    (((h.fields o_o "name")).truthy = true → (callCFuncRet c_Objects_capsule_c_capsule_repr_L299_fn [(.ptr o_o)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<capsule object %s%s%s at %p>"), (.str "\\\""), (h.fields o_o "name"), (.str "\\\""), (.ptr o_o)] h).1)) ∧
    (((h.fields o_o "name")).truthy = false → (callCFuncRet c_Objects_capsule_c_capsule_repr_L299_fn [(.ptr o_o)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<capsule object %s%s%s at %p>"), (.str ""), (.str "NULL"), (.str ""), (.ptr o_o)] h).1))

theorem c_Objects_capsule_c_capsule_repr_L299_thm : c_Objects_capsule_c_capsule_repr_L299_spec := by unfold c_Objects_capsule_c_capsule_repr_L299_spec c_Objects_capsule_c_capsule_repr_L299_fn; c_wp

/-- Mirror of `Objects/capsule.c:319-329` (`capsule_traverse`). -/
def c_Objects_capsule_c_capsule_traverse_L319_fn : CFunc :=
  { name := "capsule_traverse"
    pyFile := "Objects/capsule.c"
    lineStart := 319
    lineEnd := 329
    params := ["self", "visit", "arg"]
    body := (.seq (.assignLocal "capsule" (.var "self")) (.seq (.ifElse (.binop .ne (.field (.var "capsule") "traverse_func") (.int 0)) (.ret (.call "traverse_func" [(.var "self"), (.var "visit"), (.var "arg")])) .nop) (.ret (.int 0)))) }

def c_Objects_capsule_c_capsule_traverse_L319_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_visit : CVal) (a_arg : CVal),
    (((evalBinOp .ne (h.fields o_self "traverse_func") (.int 0))).truthy = true → (callCFuncRet c_Objects_capsule_c_capsule_traverse_L319_fn [(.ptr o_self), a_visit, a_arg] h = (defaultCEnv "traverse_func" [(.ptr o_self), a_visit, a_arg] h).1)) ∧
    (((evalBinOp .ne (h.fields o_self "traverse_func") (.int 0))).truthy = false → (callCFuncRet c_Objects_capsule_c_capsule_traverse_L319_fn [(.ptr o_self), a_visit, a_arg] h = (.int 0)))

theorem c_Objects_capsule_c_capsule_traverse_L319_thm : c_Objects_capsule_c_capsule_traverse_L319_spec := by unfold c_Objects_capsule_c_capsule_traverse_L319_spec c_Objects_capsule_c_capsule_traverse_L319_fn; c_wp

/-- Mirror of `Objects/capsule.c:333-340` (`capsule_clear`). -/
def c_Objects_capsule_c_capsule_clear_L333_fn : CFunc :=
  { name := "capsule_clear"
    pyFile := "Objects/capsule.c"
    lineStart := 333
    lineEnd := 340
    params := ["self"]
    body := (.seq (.assignLocal "capsule" (.var "self")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "clear_func" [(.var "self")])))) }

def c_Objects_capsule_c_capsule_clear_L333_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_capsule_c_capsule_clear_L333_fn [a_self] h = (defaultCEnv "clear_func" [a_self] h).1

theorem c_Objects_capsule_c_capsule_clear_L333_thm : c_Objects_capsule_c_capsule_clear_L333_spec := by unfold c_Objects_capsule_c_capsule_clear_L333_spec c_Objects_capsule_c_capsule_clear_L333_fn; c_wp

/-- Mirror of `Python/legacy_tracing.c:152-175` (`_PyEval_SetOpcodeTrace`). -/
def c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_fn : CFunc :=
  { name := "_PyEval_SetOpcodeTrace"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 152
    lineEnd := 175
    params := ["frame", "enable"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "frame") (.int 0))])) (.seq (.callAssign "code" "_PyFrame_GetCode" [(.field (.var "frame") "f_frame")]) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "res" "set_opcode_trace_world_stopped" [(.var "code"), (.var "enable")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ret (.var "res")))))))) }

def c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat) (a_enable : CVal),
    callCFuncRet c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_fn [(.ptr o_frame), a_enable] h = (defaultCEnv "set_opcode_trace_world_stopped" [(defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h).1, a_enable] (defaultCEnv "_PyEval_StopTheWorld" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h).2).1] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "_PyFrame_GetCode" [(h.fields o_frame "f_frame")] h).2).2).2).1

theorem c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_thm : c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_spec := by unfold c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_spec c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_fn; c_wp

/-- Mirror of `Python/legacy_tracing.c:446-451` (`is_tstate_valid`). -/
def c_Python_legacy_tracing_c_is_tstate_valid_L446_fn : CFunc :=
  { name := "is_tstate_valid"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 446
    lineEnd := 451
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyMem_IsPtrFreed" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyMem_IsPtrFreed" [(.field (.var "tstate") "interp")]))])) (.ret (.int 1)))) }

def c_Python_legacy_tracing_c_is_tstate_valid_L446_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_legacy_tracing_c_is_tstate_valid_L446_fn [(.ptr o_tstate)] h = (.int 1)

theorem c_Python_legacy_tracing_c_is_tstate_valid_L446_thm : c_Python_legacy_tracing_c_is_tstate_valid_L446_spec := by unfold c_Python_legacy_tracing_c_is_tstate_valid_L446_spec c_Python_legacy_tracing_c_is_tstate_valid_L446_fn; c_wp

/-- Mirror of `Python/legacy_tracing.c:511-522` (`set_monitoring_profile_events`). -/
def c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_fn : CFunc :=
  { name := "set_monitoring_profile_events"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 511
    lineEnd := 522
    params := ["interp"]
    body := (.seq (.assignLocal "events" (.int 0)) (.seq (.ifElse (.field (.var "interp") "sys_profiling_threads") (.assignLocal "events" (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .shl (.int 1) (.int 0)) (.binop .shl (.int 1) (.int 1))) (.binop .shl (.int 1) (.int 2))) (.binop .shl (.int 1) (.int 3))) (.binop .shl (.int 1) (.int 4))) (.binop .shl (.int 1) (.int 13))) (.binop .shl (.int 1) (.int 14)))) .nop) (.ret (.call "_PyMonitoring_SetEvents" [(.int 6), (.var "events")])))) }

def c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((h.fields o_interp "sys_profiling_threads")).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_fn [(.ptr o_interp)] h = (defaultCEnv "_PyMonitoring_SetEvents" [(.int 6), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (.int 1) (.int 0)) (evalBinOp .shl (.int 1) (.int 1))) (evalBinOp .shl (.int 1) (.int 2))) (evalBinOp .shl (.int 1) (.int 3))) (evalBinOp .shl (.int 1) (.int 4))) (evalBinOp .shl (.int 1) (.int 13))) (evalBinOp .shl (.int 1) (.int 14)))] h).1)) ∧
    (((h.fields o_interp "sys_profiling_threads")).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_fn [(.ptr o_interp)] h = (defaultCEnv "_PyMonitoring_SetEvents" [(.int 6), (.int 0)] h).1))

theorem c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_thm : c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_spec := by unfold c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_spec c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_fn; c_wp

/-- Mirror of `Python/legacy_tracing.c:659-672` (`set_monitoring_trace_events`). -/
def c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_fn : CFunc :=
  { name := "set_monitoring_trace_events"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 659
    lineEnd := 672
    params := ["interp"]
    body := (.seq (.assignLocal "events" (.int 0)) (.seq (.ifElse (.field (.var "interp") "sys_tracing_threads") (.assignLocal "events" (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .shl (.int 1) (.int 0)) (.binop .shl (.int 1) (.int 1))) (.binop .shl (.int 1) (.int 2))) (.binop .shl (.int 1) (.int 3))) (.binop .shl (.int 1) (.int 11))) (.binop .shl (.int 1) (.int 5))) (.binop .shl (.int 1) (.int 7))) (.binop .shl (.int 1) (.int 13))) (.binop .shl (.int 1) (.int 14))) (.binop .shl (.int 1) (.int 10)))) .nop) (.ret (.call "_PyMonitoring_SetEvents" [(.int 7), (.var "events")])))) }

def c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((h.fields o_interp "sys_tracing_threads")).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_fn [(.ptr o_interp)] h = (defaultCEnv "_PyMonitoring_SetEvents" [(.int 7), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (.int 1) (.int 0)) (evalBinOp .shl (.int 1) (.int 1))) (evalBinOp .shl (.int 1) (.int 2))) (evalBinOp .shl (.int 1) (.int 3))) (evalBinOp .shl (.int 1) (.int 11))) (evalBinOp .shl (.int 1) (.int 5))) (evalBinOp .shl (.int 1) (.int 7))) (evalBinOp .shl (.int 1) (.int 13))) (evalBinOp .shl (.int 1) (.int 14))) (evalBinOp .shl (.int 1) (.int 10)))] h).1)) ∧
    (((h.fields o_interp "sys_tracing_threads")).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_fn [(.ptr o_interp)] h = (defaultCEnv "_PyMonitoring_SetEvents" [(.int 7), (.int 0)] h).1))

theorem c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_thm : c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_spec := by unfold c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_spec c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-pathconfig-c-Py-GetPythonHome-L324"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_GetPythonHome"]
    statement := "Py_GetPythonHome satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pathconfig.c:324-328"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_GetPythonHome_L324_spec
    thm := some ``c_Python_pathconfig_c_Py_GetPythonHome_L324_thm },
  { id := "c-wp-Python-pathconfig-c-Py-GetProgramName-L332"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_GetProgramName"]
    statement := "Py_GetProgramName satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pathconfig.c:332-336"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_GetProgramName_L332_spec
    thm := some ``c_Python_pathconfig_c_Py_GetProgramName_L332_thm },
  { id := "c-wp-Objects-capsule-c-is-legal-capsule-L25"
    pyFile := "Objects/capsule.c"
    pyFns := ["_is_legal_capsule"]
    statement := "_is_legal_capsule satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/capsule.c:25-40"
    status := .proven
    prop := ``c_Objects_capsule_c__is_legal_capsule_L25_spec
    thm := some ``c_Objects_capsule_c__is_legal_capsule_L25_thm },
  { id := "c-wp-Objects-capsule-c-name-matches-L48"
    pyFile := "Objects/capsule.c"
    pyFns := ["name_matches"]
    statement := "name_matches satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:48-55"
    status := .proven
    prop := ``c_Objects_capsule_c_name_matches_L48_spec
    thm := some ``c_Objects_capsule_c_name_matches_L48_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-IsValid-L87"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_IsValid"]
    statement := "PyCapsule_IsValid satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/capsule.c:87-95"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_IsValid_L87_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_IsValid_L87_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-GetPointer-L99"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_GetPointer"]
    statement := "PyCapsule_GetPointer satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/capsule.c:99-112"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_GetPointer_L99_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_GetPointer_L99_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-GetName-L116"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_GetName"]
    statement := "PyCapsule_GetName satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:116-123"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_GetName_L116_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_GetName_L116_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-GetDestructor-L127"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_GetDestructor"]
    statement := "PyCapsule_GetDestructor satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:127-134"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_GetDestructor_L127_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_GetDestructor_L127_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-GetContext-L138"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_GetContext"]
    statement := "PyCapsule_GetContext satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:138-145"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_GetContext_L138_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_GetContext_L138_thm },
  { id := "c-wp-Objects-capsule-c-capsule-repr-L299"
    pyFile := "Objects/capsule.c"
    pyFns := ["capsule_repr"]
    statement := "capsule_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:299-315"
    status := .proven
    prop := ``c_Objects_capsule_c_capsule_repr_L299_spec
    thm := some ``c_Objects_capsule_c_capsule_repr_L299_thm },
  { id := "c-wp-Objects-capsule-c-capsule-traverse-L319"
    pyFile := "Objects/capsule.c"
    pyFns := ["capsule_traverse"]
    statement := "capsule_traverse satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:319-329"
    status := .proven
    prop := ``c_Objects_capsule_c_capsule_traverse_L319_spec
    thm := some ``c_Objects_capsule_c_capsule_traverse_L319_thm },
  { id := "c-wp-Objects-capsule-c-capsule-clear-L333"
    pyFile := "Objects/capsule.c"
    pyFns := ["capsule_clear"]
    statement := "capsule_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/capsule.c:333-340"
    status := .proven
    prop := ``c_Objects_capsule_c_capsule_clear_L333_spec
    thm := some ``c_Objects_capsule_c_capsule_clear_L333_thm },
  { id := "c-wp-Python-legacy-tracing-c-PyEval-SetOpcodeTrace-L152"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["_PyEval_SetOpcodeTrace"]
    statement := "_PyEval_SetOpcodeTrace satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/legacy_tracing.c:152-175"
    status := .proven
    prop := ``c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_spec
    thm := some ``c_Python_legacy_tracing_c__PyEval_SetOpcodeTrace_L152_thm },
  { id := "c-wp-Python-legacy-tracing-c-is-tstate-valid-L446"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["is_tstate_valid"]
    statement := "is_tstate_valid satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/legacy_tracing.c:446-451"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_is_tstate_valid_L446_spec
    thm := some ``c_Python_legacy_tracing_c_is_tstate_valid_L446_thm },
  { id := "c-wp-Python-legacy-tracing-c-set-monitoring-profile-events-L511"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["set_monitoring_profile_events"]
    statement := "set_monitoring_profile_events satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/legacy_tracing.c:511-522"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_spec
    thm := some ``c_Python_legacy_tracing_c_set_monitoring_profile_events_L511_thm },
  { id := "c-wp-Python-legacy-tracing-c-set-monitoring-trace-events-L659"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["set_monitoring_trace_events"]
    statement := "set_monitoring_trace_events satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/legacy_tracing.c:659-672"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_spec
    thm := some ``c_Python_legacy_tracing_c_set_monitoring_trace_events_L659_thm }
]

end PyLean.CWP.CWave4f
