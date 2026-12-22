import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/specialize.c:2604-2635` (`_Py_Specialize_UnpackSequence`). -/
def c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn : CFunc :=
  { name := "_Py_Specialize_UnpackSequence"
    pyFile := "Python/specialize.c"
    lineStart := 2604
    lineEnd := 2635
    params := ["seq_st", "instr", "oparg"]
    body := (.seq (.callAssign "seq" "PyStackRef_AsPyObjectBorrow" [(.var "seq_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 118)) (.binop .div (.opaque "sizeof__PyUnpackSequenceCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "seq"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.ifElse (.binop .ne (.call "__cwp_PyTuple_GET_SIZE" [(.var "seq")]) (.var "oparg")) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void)) .nop) (.seq (.ifElse (.binop .eq (.call "__cwp_PyTuple_GET_SIZE" [(.var "seq")]) (.int 2)) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 218)])) (.ret .void)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 217)])) (.ret .void)))) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "seq"), (.unop .addr (.var "PyList_Type"))]) (.seq (.ifElse (.binop .ne (.call "__cwp_PyList_GET_SIZE" [(.var "seq")]) (.var "oparg")) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 216)])) (.ret .void))) .nop) (.exprStmt (.call "unspecialize" [(.var "instr")]))))))) }

def c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_spec : Prop :=
  ∀ (h : CHeap) (a_seq_st : CVal) (a_instr : CVal) (a_oparg : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_seq_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_1.1] s_2.2; ((s_2.1).truthy = true → ((evalBinOp .ne s_3.1 a_oparg)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_seq_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_1.1] s_3.2; ((s_2.1).truthy = true → ((evalBinOp .ne s_3.1 a_oparg)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 2))).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_seq_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [s_1.1] s_3.2; ((s_2.1).truthy = true → ((evalBinOp .ne s_3.1 a_oparg)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 2))).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_seq_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_1.1] s_3.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .ne s_4.1 a_oparg)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_seq_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_1.1] s_3.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → ((evalBinOp .ne s_4.1 a_oparg)).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_seq_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "unspecialize" [a_instr] s_3.2; ((s_2.1).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn [a_seq_st, a_instr, a_oparg] h).exc = (s_4.2).exc)))

theorem c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_thm : c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_spec := by unfold c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_spec c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2854-2869` (`check_type_always_true`). -/
def c_Python_specialize_c_check_type_always_true_L2854_fn : CFunc :=
  { name := "check_type_always_true"
    pyFile := "Python/specialize.c"
    lineStart := 2854
    lineEnd := 2869
    params := ["ty"]
    body := (.seq (.assignLocal "nb" (.field (.var "ty") "tp_as_number")) (.seq (.ifElse (.binop .and (.var "nb") (.field (.var "nb") "nb_bool")) (.ret (.int 15)) .nop) (.seq (.assignLocal "mp" (.field (.var "ty") "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "mp") (.field (.var "mp") "mp_length")) (.ret (.int 13)) .nop) (.seq (.assignLocal "sq" (.field (.var "ty") "tp_as_sequence")) (.seq (.ifElse (.binop .and (.var "sq") (.field (.var "sq") "sq_length")) (.ret (.int 16)) .nop) (.ret (.int 0)))))))) }

def c_Python_specialize_c_check_type_always_true_L2854_spec : Prop :=
  ∀ (h : CHeap) (o_ty : Nat),
    (((evalBinOp .and (h.fields o_ty "tp_as_number") (fieldVal h (h.fields o_ty "tp_as_number") "nb_bool"))).truthy = true → (callCFuncRet c_Python_specialize_c_check_type_always_true_L2854_fn [(CVal.ptr o_ty)] h = (CVal.int 15))) ∧
    (((evalBinOp .and (h.fields o_ty "tp_as_number") (fieldVal h (h.fields o_ty "tp_as_number") "nb_bool"))).truthy = false → ((evalBinOp .and (h.fields o_ty "tp_as_mapping") (fieldVal h (h.fields o_ty "tp_as_mapping") "mp_length"))).truthy = true → (callCFuncRet c_Python_specialize_c_check_type_always_true_L2854_fn [(CVal.ptr o_ty)] h = (CVal.int 13))) ∧
    (((evalBinOp .and (h.fields o_ty "tp_as_number") (fieldVal h (h.fields o_ty "tp_as_number") "nb_bool"))).truthy = false → ((evalBinOp .and (h.fields o_ty "tp_as_mapping") (fieldVal h (h.fields o_ty "tp_as_mapping") "mp_length"))).truthy = false → ((evalBinOp .and (h.fields o_ty "tp_as_sequence") (fieldVal h (h.fields o_ty "tp_as_sequence") "sq_length"))).truthy = true → (callCFuncRet c_Python_specialize_c_check_type_always_true_L2854_fn [(CVal.ptr o_ty)] h = (CVal.int 16))) ∧
    (((evalBinOp .and (h.fields o_ty "tp_as_number") (fieldVal h (h.fields o_ty "tp_as_number") "nb_bool"))).truthy = false → ((evalBinOp .and (h.fields o_ty "tp_as_mapping") (fieldVal h (h.fields o_ty "tp_as_mapping") "mp_length"))).truthy = false → ((evalBinOp .and (h.fields o_ty "tp_as_sequence") (fieldVal h (h.fields o_ty "tp_as_sequence") "sq_length"))).truthy = false → (callCFuncRet c_Python_specialize_c_check_type_always_true_L2854_fn [(CVal.ptr o_ty)] h = (CVal.int 0)))

theorem c_Python_specialize_c_check_type_always_true_L2854_thm : c_Python_specialize_c_check_type_always_true_L2854_spec := by unfold c_Python_specialize_c_check_type_always_true_L2854_spec c_Python_specialize_c_check_type_always_true_L2854_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2946-2964` (`_Py_Specialize_ContainsOp`). -/
def c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_fn : CFunc :=
  { name := "_Py_Specialize_ContainsOp"
    pyFile := "Python/specialize.c"
    lineStart := 2946
    lineEnd := 2964
    params := ["value_st", "instr"]
    body := (.seq (.callAssign "value" "PyStackRef_AsPyObjectBorrow" [(.var "value_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 55)) (.binop .div (.opaque "sizeof__PyCompareOpCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyDict_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 172)])) (.ret .void)) .nop) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PySet_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 173)])) (.ret .void)) .nop) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void))))))) }

def c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_spec : Prop :=
  ∀ (h : CHeap) (a_value_st : CVal) (a_instr : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_value_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_fn [a_value_st, a_instr] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_value_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .or s_4.1 s_5.1)).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_fn [a_value_st, a_instr] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_value_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .or s_4.1 s_5.1)).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_fn [a_value_st, a_instr] h = CVal.void)))

theorem c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_thm : c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_spec := by unfold c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_spec c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2985-3003` (`_Py_Specialize_Resume`). -/
def c_Python_specialize_c__Py_Specialize_Resume_L2985_fn : CFunc :=
  { name := "_Py_Specialize_Resume"
    pyFile := "Python/specialize.c"
    lineStart := 2985
    lineEnd := 3003
    params := ["instr", "tstate", "frame"]
    body := (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "tstate") "tracing") (.int 0)) (.binop .eq (.field (.field (.var "instr") "op") "code") (.int 128))) (.seq (.ifElse (.field (.field (.var "tstate") "interp") "jit") (.seq (.callAssign "co" "PyStackRef_AsPyObjectBorrow" [(.field (.var "frame") "f_executable")]) (.ifElse (.binop .and (.binop .and (.binop .ne (.var "co") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "co"), (.unop .addr (.var "PyCode_Type"))])) (.binop .eq (.binop .band (.field (.var "co") "co_flags") (.binop .bor (.binop .bor (.int 32) (.int 128)) (.int 512))) (.int 0))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 201)])) (.seq (.exprStmt (.call "set_counter" [(.binop .add (.var "instr") (.int 1)), (.call "initial_resume_backoff_counter" [(.unop .addr (.field (.field (.var "tstate") "interp") "opt_config"))])])) (.ret .void))) .nop)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 200)])) (.ret .void))) .nop) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void))) }

def c_Python_specialize_c__Py_Specialize_Resume_L2985_spec : Prop :=
  ∀ (h : CHeap) (o_instr : Nat) (o_tstate : Nat) (o_frame : Nat),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(h.fields o_frame "f_executable")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .eq (h.fields o_tstate "tracing") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 128)))).truthy = true → ((fieldVal h (h.fields o_tstate "interp") "jit")).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq (evalBinOp .band (fieldVal s_2.2 s_1.1 "co_flags") (evalBinOp .bor (evalBinOp .bor (CVal.int 32) (CVal.int 128)) (CVal.int 512))) (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_Resume_L2985_fn [(CVal.ptr o_instr), (CVal.ptr o_tstate), (CVal.ptr o_frame)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(h.fields o_frame "f_executable")] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .eq (h.fields o_tstate "tracing") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 128)))).truthy = true → ((fieldVal h (h.fields o_tstate "interp") "jit")).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1) (evalBinOp .eq (evalBinOp .band (fieldVal s_2.2 s_1.1 "co_flags") (evalBinOp .bor (evalBinOp .bor (CVal.int 32) (CVal.int 128)) (CVal.int 512))) (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_Resume_L2985_fn [(CVal.ptr o_instr), (CVal.ptr o_tstate), (CVal.ptr o_frame)] h = CVal.void))) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_tstate "tracing") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 128)))).truthy = true → ((fieldVal h (h.fields o_tstate "interp") "jit")).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_Resume_L2985_fn [(CVal.ptr o_instr), (CVal.ptr o_tstate), (CVal.ptr o_frame)] h = CVal.void)) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_tstate "tracing") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.fields o_instr "op") "code") (CVal.int 128)))).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_Resume_L2985_fn [(CVal.ptr o_instr), (CVal.ptr o_tstate), (CVal.ptr o_frame)] h = CVal.void))

theorem c_Python_specialize_c__Py_Specialize_Resume_L2985_thm : c_Python_specialize_c__Py_Specialize_Resume_L2985_spec := by unfold c_Python_specialize_c__Py_Specialize_Resume_L2985_spec c_Python_specialize_c__Py_Specialize_Resume_L2985_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:163-192` (`bind_tstate`). -/
def c_Python_pystate_c_bind_tstate_L163_fn : CFunc :=
  { name := "bind_tstate"
    pyFile := "Python/pystate.c"
    lineStart := 163
    lineEnd := 192
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.call "tstate_is_alive" [(.var "tstate")]) (.unop .not (.field (.field (.var "tstate") "_status") "bound")))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "tstate") "_status") "unbound"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "tstate") "_status") "bound_gilstate"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.call "gilstate_get" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "tstate") "_status") "active"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "thread_id") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "native_thread_id") (.int 0))])) (.seq (.assignField (.var "tstate") "thread_id" (.call "PyThread_get_thread_ident" [])) (.seq (.assignField (.var "tstate") "native_thread_id" (.call "PyThread_get_thread_native_id" [])) (.seq (.exprStmt (.call "tstate_mimalloc_bind" [(.var "tstate")])) (.assignField (.field (.var "tstate") "_status") "bound" (.int 1))))))))))))) }

def c_Python_pystate_c_bind_tstate_L163_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "tstate_is_alive" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "gilstate_get" [] s_1.2; let s_3 := defaultCEnv "PyThread_get_thread_ident" [] s_2.2; let s_4 := defaultCEnv "PyThread_get_thread_native_id" [] (s_3.2.setField o_tstate "thread_id" s_3.1); let s_5 := defaultCEnv "tstate_mimalloc_bind" [(CVal.ptr o_tstate)] (s_4.2.setField o_tstate "native_thread_id" s_4.1); ((callCFuncHeap c_Python_pystate_c_bind_tstate_L163_fn [(CVal.ptr o_tstate)] h).fields = ((setFieldVal s_5.2 (s_5.2.fields o_tstate "_status") "bound" (CVal.int 1))).fields ∧ (callCFuncHeap c_Python_pystate_c_bind_tstate_L163_fn [(CVal.ptr o_tstate)] h).exc = ((setFieldVal s_5.2 (s_5.2.fields o_tstate "_status") "bound" (CVal.int 1))).exc))

theorem c_Python_pystate_c_bind_tstate_L163_thm : c_Python_pystate_c_bind_tstate_L163_spec := by unfold c_Python_pystate_c_bind_tstate_L163_spec c_Python_pystate_c_bind_tstate_L163_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:236-252` (`bind_gilstate_tstate`). -/
def c_Python_pystate_c_bind_gilstate_tstate_L236_fn : CFunc :=
  { name := "bind_gilstate_tstate"
    pyFile := "Python/pystate.c"
    lineStart := 236
    lineEnd := 252
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "tstate_is_alive" [(.var "tstate")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "tstate_is_bound" [(.var "tstate")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "tstate") "_status") "bound_gilstate"))])) (.seq (.callAssign "tcur" "gilstate_get" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.var "tcur"))])) (.seq (.ifElse (.binop .ne (.var "tcur") (.int 0)) (.assignField (.field (.var "tcur") "_status") "bound_gilstate" (.int 0)) .nop) (.seq (.exprStmt (.call "gilstate_set" [(.var "tstate")])) (.assignField (.field (.var "tstate") "_status") "bound_gilstate" (.int 1)))))))))) }

def c_Python_pystate_c_bind_gilstate_tstate_L236_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "tstate_is_alive" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "gilstate_get" [] s_2.2; let s_4 := defaultCEnv "gilstate_set" [(CVal.ptr o_tstate)] (setFieldVal s_3.2 (fieldVal s_3.2 s_3.1 "_status") "bound_gilstate" (CVal.int 0)); (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_bind_gilstate_tstate_L236_fn [(CVal.ptr o_tstate)] h).fields = ((setFieldVal s_4.2 (s_4.2.fields o_tstate "_status") "bound_gilstate" (CVal.int 1))).fields ∧ (callCFuncHeap c_Python_pystate_c_bind_gilstate_tstate_L236_fn [(CVal.ptr o_tstate)] h).exc = ((setFieldVal s_4.2 (s_4.2.fields o_tstate "_status") "bound_gilstate" (CVal.int 1))).exc))) ∧
    (let s_1 := defaultCEnv "tstate_is_alive" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "tstate_is_bound" [(CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "gilstate_get" [] s_2.2; let s_4 := defaultCEnv "gilstate_set" [(CVal.ptr o_tstate)] s_3.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystate_c_bind_gilstate_tstate_L236_fn [(CVal.ptr o_tstate)] h).fields = ((setFieldVal s_4.2 (s_4.2.fields o_tstate "_status") "bound_gilstate" (CVal.int 1))).fields ∧ (callCFuncHeap c_Python_pystate_c_bind_gilstate_tstate_L236_fn [(CVal.ptr o_tstate)] h).exc = ((setFieldVal s_4.2 (s_4.2.fields o_tstate "_status") "bound_gilstate" (CVal.int 1))).exc)))

theorem c_Python_pystate_c_bind_gilstate_tstate_L236_thm : c_Python_pystate_c_bind_gilstate_tstate_L236_spec := by unfold c_Python_pystate_c_bind_gilstate_tstate_L236_spec c_Python_pystate_c_bind_gilstate_tstate_L236_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:1219-1233` (`_Py_GetMainModule`). -/
def c_Python_pystate_c__Py_GetMainModule_L1219_fn : CFunc :=
  { name := "_Py_GetMainModule"
    pyFile := "Python/pystate.c"
    lineStart := 1219
    lineEnd := 1233
    params := ["tstate"]
    body := (.seq (.callAssign "modules" "_PyImport_GetModulesRef" [(.field (.var "tstate") "interp")]) (.seq (.ifElse (.binop .eq (.var "modules") (.unop .addr (.opaque "Py_None" []))) (.ret (.var "modules")) .nop) (.seq (.assignLocal "module" (.int 0)) (.seq (.exprStmt (.call "PyMapping_GetOptionalItem" [(.var "modules"), (.unop .addr (.opaque "_Py_ID:__main__" [])), (.unop .addr (.var "module"))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "modules")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "module") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.var "module")))))))) }

def c_Python_pystate_c__Py_GetMainModule_L1219_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyImport_GetModulesRef" [(h.fields o_tstate "interp")] h; (((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_pystate_c__Py_GetMainModule_L1219_fn [(CVal.ptr o_tstate)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyImport_GetModulesRef" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "PyMapping_GetOptionalItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__main__" [])), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = true → (callCFuncRet c_Python_pystate_c__Py_GetMainModule_L1219_fn [(CVal.ptr o_tstate)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "_PyImport_GetModulesRef" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "PyMapping_GetOptionalItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__main__" [])), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = false → (callCFuncRet c_Python_pystate_c__Py_GetMainModule_L1219_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))))

theorem c_Python_pystate_c__Py_GetMainModule_L1219_thm : c_Python_pystate_c__Py_GetMainModule_L1219_spec := by unfold c_Python_pystate_c__Py_GetMainModule_L1219_spec c_Python_pystate_c__Py_GetMainModule_L1219_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:1236-1254` (`_Py_CheckMainModule`). -/
def c_Python_pystate_c__Py_CheckMainModule_L1236_fn : CFunc :=
  { name := "_Py_CheckMainModule"
    pyFile := "Python/pystate.c"
    lineStart := 1236
    lineEnd := 1254
    params := ["module"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "module") (.int 0)) (.binop .eq (.var "module") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "_PyErr_SetModuleNotFoundError" [(.unop .addr (.opaque "_Py_ID:__main__" []))])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "module"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.callAssign "msg" "PyUnicode_FromString" [(.str "invalid __main__ module")]) (.seq (.ifElse (.binop .ne (.var "msg") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetImportError" [(.var "msg"), (.unop .addr (.opaque "_Py_ID:__main__" [])), (.int 0)])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")]))) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0)))) }

def c_Python_pystate_c__Py_CheckMainModule_L1236_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_module) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_module) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_pystate_c__Py_CheckMainModule_L1236_fn [(CVal.ptr o_module)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_module) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_module) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Python_pystate_c__Py_CheckMainModule_L1236_fn [(CVal.ptr o_module)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "invalid __main__ module")] s_1.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_module) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_module) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__Py_CheckMainModule_L1236_fn [(CVal.ptr o_module)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(CVal.str "invalid __main__ module")] s_1.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_module) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_module) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c__Py_CheckMainModule_L1236_fn [(CVal.ptr o_module)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_module) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_module) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Python_pystate_c__Py_CheckMainModule_L1236_fn [(CVal.ptr o_module)] h = (CVal.int 0))))

theorem c_Python_pystate_c__Py_CheckMainModule_L1236_thm : c_Python_pystate_c__Py_CheckMainModule_L1236_spec := by unfold c_Python_pystate_c__Py_CheckMainModule_L1236_spec c_Python_pystate_c__Py_CheckMainModule_L1236_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:1392-1404` (`interp_look_up_id`). -/
def c_Python_pystate_c_interp_look_up_id_L1392_fn (fuel : Nat) : CFunc :=
  { name := "interp_look_up_id"
    pyFile := "Python/pystate.c"
    lineStart := 1392
    lineEnd := 1404
    params := ["runtime", "requested_id"]
    body := (.seq (.assignLocal "interp" (.field (.field (.var "runtime") "interpreters") "head")) (.seq (.whileLoop fuel (.binop .ne (.var "interp") (.int 0)) (.seq (.assignLocal "id" (.field (.var "interp") "id")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "id") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "requested_id") (.var "id")) (.ret (.var "interp")) .nop) (.callAssign "interp" "PyInterpreterState_Next" [(.var "interp")]))))) (.ret (.int 0)))) }

def c_Python_pystate_c_interp_look_up_id_L1392_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_runtime : Nat) (a_requested_id : CVal),
    (((evalBinOp .ne (fieldVal h (h.fields o_runtime "interpreters") "head") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_interp_look_up_id_L1392_fn (fuel + 2)) [(CVal.ptr o_runtime), a_requested_id] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_runtime "interpreters") "head") (CVal.int 0))).truthy = true → ((evalBinOp .eq a_requested_id (fieldVal h (fieldVal h (h.fields o_runtime "interpreters") "head") "id"))).truthy = true → (callCFuncRet (c_Python_pystate_c_interp_look_up_id_L1392_fn (fuel + 2)) [(CVal.ptr o_runtime), a_requested_id] h = (fieldVal h (h.fields o_runtime "interpreters") "head"))) ∧
    (let s_1 := defaultCEnv "PyInterpreterState_Next" [(fieldVal h (h.fields o_runtime "interpreters") "head")] h; (((evalBinOp .ne (fieldVal h (h.fields o_runtime "interpreters") "head") (CVal.int 0))).truthy = true → ((evalBinOp .eq a_requested_id (fieldVal h (fieldVal h (h.fields o_runtime "interpreters") "head") "id"))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_interp_look_up_id_L1392_fn (fuel + 2)) [(CVal.ptr o_runtime), a_requested_id] h = (CVal.int 0))))

theorem c_Python_pystate_c_interp_look_up_id_L1392_thm : c_Python_pystate_c_interp_look_up_id_L1392_spec := by unfold c_Python_pystate_c_interp_look_up_id_L1392_spec c_Python_pystate_c_interp_look_up_id_L1392_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:1482-1500` (`alloc_threadstate`). -/
def c_Python_pystate_c_alloc_threadstate_L1482_fn : CFunc :=
  { name := "alloc_threadstate"
    pyFile := "Python/pystate.c"
    lineStart := 1482
    lineEnd := 1500
    params := ["interp"]
    body := (.seq (.callAssign "tstate" "_Py_atomic_exchange_ptr" [(.unop .addr (.field (.field (.var "interp") "threads") "preallocated")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.callAssign "tstate" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof__PyThreadStateImpl" [])]) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "reset_threadstate" [(.var "tstate")])))) .nop) (.seq (.assignField (.field (.var "tstate") "base") "interp" (.var "interp")) (.ret (.var "tstate"))))) }

def c_Python_pystate_c_alloc_threadstate_L1482_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "_Py_atomic_exchange_ptr" [(evalUnOp .addr (fieldVal h (h.fields o_interp "threads") "preallocated")), (CVal.int 0)] h; let s_2 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof__PyThreadStateImpl" [])] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_alloc_threadstate_L1482_fn [(CVal.ptr o_interp)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_exchange_ptr" [(evalUnOp .addr (fieldVal h (h.fields o_interp "threads") "preallocated")), (CVal.int 0)] h; let s_2 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof__PyThreadStateImpl" [])] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_alloc_threadstate_L1482_fn [(CVal.ptr o_interp)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_exchange_ptr" [(evalUnOp .addr (fieldVal h (h.fields o_interp "threads") "preallocated")), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_alloc_threadstate_L1482_fn [(CVal.ptr o_interp)] h = s_1.1)))

theorem c_Python_pystate_c_alloc_threadstate_L1482_thm : c_Python_pystate_c_alloc_threadstate_L1482_spec := by unfold c_Python_pystate_c_alloc_threadstate_L1482_spec c_Python_pystate_c_alloc_threadstate_L1482_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:1995-2009` (`zapthreads`). -/
def c_Python_pystate_c_zapthreads_L1995_fn (fuel : Nat) : CFunc :=
  { name := "zapthreads"
    pyFile := "Python/pystate.c"
    lineStart := 1995
    lineEnd := 2009
    params := ["interp"]
    body := (.whileLoop fuel (.binop .ne (.field (.field (.var "interp") "threads") "head") (.int 0)) (.seq (.ifElse (.binop .eq (.var "tstate") (.call "current_fast_get" [])) (.exprStmt (.call "_Py_FatalErrorFormat" [(.str "__func__"), (.str "tstate %p is still current"), (.var "tstate")])) .nop) (.seq (.exprStmt (.call "tstate_delete_common" [(.var "tstate"), (.int 0), (.int 0)])) (.exprStmt (.call "free_threadstate" [(.var "tstate")]))))) }

def c_Python_pystate_c_zapthreads_L1995_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_interp "threads") "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_pystate_c_zapthreads_L1995_fn (fuel + 2)) [(CVal.ptr o_interp)] h) = h)) ∧
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_Py_FatalErrorFormat" [(CVal.str "__func__"), (CVal.str "tstate %p is still current"), CVal.null] s_1.2; let s_3 := defaultCEnv "tstate_delete_common" [CVal.null, (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "free_threadstate" [CVal.null] s_3.2; (((evalBinOp .ne (fieldVal h (h.fields o_interp "threads") "head") (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null s_1.1)).truthy = true → ((evalBinOp .ne (fieldVal s_4.2 (s_4.2.fields o_interp "threads") "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_pystate_c_zapthreads_L1995_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_pystate_c_zapthreads_L1995_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "tstate_delete_common" [CVal.null, (CVal.int 0), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "free_threadstate" [CVal.null] s_2.2; (((evalBinOp .ne (fieldVal h (h.fields o_interp "threads") "head") (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null s_1.1)).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (s_3.2.fields o_interp "threads") "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_pystate_c_zapthreads_L1995_fn (fuel + 2)) [(CVal.ptr o_interp)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_pystate_c_zapthreads_L1995_fn (fuel + 2)) [(CVal.ptr o_interp)] h).exc = (s_3.2).exc)))

theorem c_Python_pystate_c_zapthreads_L1995_thm : c_Python_pystate_c_zapthreads_L1995_spec := by unfold c_Python_pystate_c_zapthreads_L1995_spec c_Python_pystate_c_zapthreads_L1995_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2352-2367` (`detach_thread`). -/
def c_Python_pystate_c_detach_thread_L2352_fn : CFunc :=
  { name := "detach_thread"
    pyFile := "Python/pystate.c"
    lineStart := 2352
    lineEnd := 2367
    params := ["tstate", "detached_state"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "tstate") "state"))]) (.int 1))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "tstate") (.call "current_fast_get" []))])) (.seq (.ifElse (.binop .ne (.field (.var "tstate") "critical_section") (.int 0)) (.exprStmt (.call "_PyCriticalSection_SuspendAll" [(.var "tstate")])) .nop) (.seq (.exprStmt (.call "tstate_deactivate" [(.var "tstate")])) (.seq (.exprStmt (.call "tstate_set_detached" [(.var "tstate"), (.var "detached_state")])) (.seq (.exprStmt (.call "current_fast_clear" [(.unop .addr (.var "_PyRuntime"))])) (.exprStmt (.call "_PyEval_ReleaseLock" [(.field (.var "tstate") "interp"), (.var "tstate"), (.int 0)])))))))) }

def c_Python_pystate_c_detach_thread_L2352_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_detached_state : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (h.fields o_tstate "state"))] h; let s_2 := defaultCEnv "current_fast_get" [] s_1.2; let s_3 := defaultCEnv "_PyCriticalSection_SuspendAll" [(CVal.ptr o_tstate)] s_2.2; let s_4 := defaultCEnv "tstate_deactivate" [(CVal.ptr o_tstate)] s_3.2; let s_5 := defaultCEnv "tstate_set_detached" [(CVal.ptr o_tstate), a_detached_state] s_4.2; let s_6 := defaultCEnv "current_fast_clear" [(evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyEval_ReleaseLock" [(s_6.2.fields o_tstate "interp"), (CVal.ptr o_tstate), (CVal.int 0)] s_6.2; (((evalBinOp .ne (s_2.2.fields o_tstate "critical_section") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_detach_thread_L2352_fn [(CVal.ptr o_tstate), a_detached_state] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_pystate_c_detach_thread_L2352_fn [(CVal.ptr o_tstate), a_detached_state] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (h.fields o_tstate "state"))] h; let s_2 := defaultCEnv "current_fast_get" [] s_1.2; let s_3 := defaultCEnv "tstate_deactivate" [(CVal.ptr o_tstate)] s_2.2; let s_4 := defaultCEnv "tstate_set_detached" [(CVal.ptr o_tstate), a_detached_state] s_3.2; let s_5 := defaultCEnv "current_fast_clear" [(evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_PyEval_ReleaseLock" [(s_5.2.fields o_tstate "interp"), (CVal.ptr o_tstate), (CVal.int 0)] s_5.2; (((evalBinOp .ne (s_2.2.fields o_tstate "critical_section") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystate_c_detach_thread_L2352_fn [(CVal.ptr o_tstate), a_detached_state] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_pystate_c_detach_thread_L2352_fn [(CVal.ptr o_tstate), a_detached_state] h).exc = (s_6.2).exc)))

theorem c_Python_pystate_c_detach_thread_L2352_thm : c_Python_pystate_c_detach_thread_L2352_spec := by unfold c_Python_pystate_c_detach_thread_L2352_spec c_Python_pystate_c_detach_thread_L2352_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2428-2449` (`_PyThreadState_ResumeDetached`). -/
def c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel : Nat) : CFunc :=
  { name := "_PyThreadState_ResumeDetached"
    pyFile := "Python/pystate.c"
    lineStart := 2428
    lineEnd := 2449
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.call "_PyThreadState_GET" []))])) (.seq (.callAssign "state" "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "tstate") "state"))]) (.seq (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "state") (.int 2)) (.binop .eq (.var "state") (.int 4)))])) (.ifElse (.binop .eq (.var "state") (.int 4)) (.assignLocal "next_state" (.int 5)) (.assignLocal "next_state" (.int 0)))) (.whileLoop fuel (.unop .not (.call "_Py_atomic_compare_exchange_int" [(.unop .addr (.field (.var "tstate") "state")), (.unop .addr (.var "state")), (.var "next_state")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "state") (.int 2)) (.binop .eq (.var "state") (.int 4)))])) (.ifElse (.binop .eq (.var "state") (.int 4)) (.assignLocal "next_state" (.int 5)) (.assignLocal "next_state" (.int 0)))))) (.ifElse (.binop .eq (.var "state") (.int 4)) (.exprStmt (.call "_PyParkingLot_UnparkAll" [(.unop .addr (.field (.var "tstate") "state"))])) .nop)))) }

def c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (s_1.2.fields o_tstate "state"))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr (s_2.2.fields o_tstate "state")), (evalUnOp .addr s_2.1), (CVal.int 5)] s_2.2; let s_4 := defaultCEnv "_PyParkingLot_UnparkAll" [(evalUnOp .addr (s_3.2.fields o_tstate "state"))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = true → ((callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (s_1.2.fields o_tstate "state"))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr (s_2.2.fields o_tstate "state")), (evalUnOp .addr s_2.1), (CVal.int 5)] s_2.2; let s_4 := defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr (s_3.2.fields o_tstate "state")), (evalUnOp .addr s_2.1), (CVal.int 5)] s_3.2; let s_5 := defaultCEnv "_PyParkingLot_UnparkAll" [(evalUnOp .addr (s_4.2.fields o_tstate "state"))] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = true → ((callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (s_1.2.fields o_tstate "state"))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr (s_2.2.fields o_tstate "state")), (evalUnOp .addr s_2.1), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = false → ((callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (s_1.2.fields o_tstate "state"))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr (s_2.2.fields o_tstate "state")), (evalUnOp .addr s_2.1), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_Py_atomic_compare_exchange_int" [(evalUnOp .addr (s_3.2.fields o_tstate "state")), (evalUnOp .addr s_2.1), (CVal.int 0)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 4))).truthy = false → ((callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).exc = (s_4.2).exc)))

theorem c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_thm : c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_spec := by unfold c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_spec c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2487-2510` (`park_detached_threads`). -/
def c_Python_pystate_c_park_detached_threads_L2487_fn (fuel : Nat) : CFunc :=
  { name := "park_detached_threads"
    pyFile := "Python/pystate.c"
    lineStart := 2487
    lineEnd := 2510
    params := ["stw"]
    body := (.seq (.assignLocal "num_parked" (.int 0)) (.seq (.seq (.callAssign "i" "interp_for_stop_the_world" [(.var "stw")]) (.whileLoop fuel (.binop .ne (.var "i") (.int 0)) (.seq (.seq (.assignLocal "t" (.field (.field (.var "i") "threads") "head")) (.whileLoop fuel (.var "t") (.seq (.seq (.callAssign "state" "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "t") "state"))]) (.ifElse (.binop .eq (.var "state") (.int 0)) (.ifElse (.call "_Py_atomic_compare_exchange_int" [(.unop .addr (.field (.var "t") "state")), (.unop .addr (.var "state")), (.int 2)]) (.assignLocal "num_parked" (.binop .add (.var "num_parked") (.int 1))) .nop) (.ifElse (.binop .and (.binop .eq (.var "state") (.int 1)) (.binop .ne (.var "t") (.field (.var "stw") "requester"))) (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "t"), (.binop .shl (.int 1) (.int 5))])) .nop))) (.assignLocal "t" (.field (.var "t") "next"))))) (.assignLocal "i" (.ite (.field (.var "stw") "is_global") (.field (.var "i") "next") (.int 0)))))) (.seq (.assignField (.var "stw") "thread_countdown" (.binop .sub (.field (.var "stw") "thread_countdown") (.var "num_parked"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "stw") "thread_countdown") (.int 0))])) (.ret (.binop .and (.binop .gt (.var "num_parked") (.int 0)) (.binop .eq (.field (.var "stw") "thread_countdown") (.int 0)))))))) }

def c_Python_pystate_c_park_detached_threads_L2487_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_stw : Nat),
    (let s_1 := defaultCEnv "interp_for_stop_the_world" [(CVal.ptr o_stw)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_park_detached_threads_L2487_fn (fuel + 2)) [(CVal.ptr o_stw)] h = (evalBinOp .and (evalBinOp .gt (CVal.int 0) (CVal.int 0)) (evalBinOp .eq ((s_1.2.setField o_stw "thread_countdown" (evalBinOp .sub (s_1.2.fields o_stw "thread_countdown") (CVal.int 0))).fields o_stw "thread_countdown") (CVal.int 0)))))) ∧
    (let s_1 := defaultCEnv "interp_for_stop_the_world" [(CVal.ptr o_stw)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "threads") "head")).truthy = false → ((evalBinOp .ne (if ((s_1.2.fields o_stw "is_global")).truthy then ((fieldVal s_1.2 s_1.1 "next"), s_1.2) else ((CVal.int 0), s_1.2)).1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_park_detached_threads_L2487_fn (fuel + 2)) [(CVal.ptr o_stw)] h = (evalBinOp .and (evalBinOp .gt (CVal.int 0) (CVal.int 0)) (evalBinOp .eq (((if ((s_1.2.fields o_stw "is_global")).truthy then ((fieldVal s_1.2 s_1.1 "next"), s_1.2) else ((CVal.int 0), s_1.2)).2.setField o_stw "thread_countdown" (evalBinOp .sub ((if ((s_1.2.fields o_stw "is_global")).truthy then ((fieldVal s_1.2 s_1.1 "next"), s_1.2) else ((CVal.int 0), s_1.2)).2.fields o_stw "thread_countdown") (CVal.int 0))).fields o_stw "thread_countdown") (CVal.int 0))))))

theorem c_Python_pystate_c_park_detached_threads_L2487_thm : c_Python_pystate_c_park_detached_threads_L2487_spec := by unfold c_Python_pystate_c_park_detached_threads_L2487_spec c_Python_pystate_c_park_detached_threads_L2487_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2646-2681` (`PyThreadState_SetAsyncExc`). -/
def c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn (fuel : Nat) : CFunc :=
  { name := "PyThreadState_SetAsyncExc"
    pyFile := "Python/pystate.c"
    lineStart := 2646
    lineEnd := 2681
    params := ["id", "exc"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "tstate" (.int 0)) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "t" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "t") (.seq (.ifElse (.binop .eq (.field (.var "t") "thread_id") (.var "id")) (.assignLocal "tstate" (.var "t")) .nop) (.assignLocal "t" (.field (.var "t") "next"))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])) (.seq (.ifElse (.binop .ne (.var "tstate") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "exc")])) (.seq (.callAssign "old_exc" "_Py_atomic_exchange_ptr" [(.unop .addr (.field (.var "tstate") "async_exc")), (.var "exc")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_exc")])) (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 3))]))))) .nop) (.ret (.binop .ne (.var "tstate") (.int 0))))))))) }

def c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_id : CVal) (o_exc : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head")).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn (fuel + 2)) [a_id, (CVal.ptr o_exc)] h = (evalBinOp .ne (CVal.int 0) (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head")).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") "thread_id") a_id)).truthy = true → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") "next")).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn (fuel + 2)) [a_id, (CVal.ptr o_exc)] h = (evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head")).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") "thread_id") a_id)).truthy = true → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") "next")).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn (fuel + 2)) [a_id, (CVal.ptr o_exc)] h = (evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head")).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") "thread_id") a_id)).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "threads") "head") "next")).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn (fuel + 2)) [a_id, (CVal.ptr o_exc)] h = (evalBinOp .ne (CVal.int 0) (CVal.int 0)))))

theorem c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_thm : c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_spec := by unfold c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_spec c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3443-3461` (`try_acquire_interp_guard`). -/
def c_Python_pystate_c_try_acquire_interp_guard_L3443_fn (fuel : Nat) : CFunc :=
  { name := "try_acquire_interp_guard"
    pyFile := "Python/pystate.c"
    lineStart := 3443
    lineEnd := 3461
    params := ["interp", "guard"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.seq (.seq (.callAssign "expected" "_Py_atomic_load_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards"))]) (.ifElse (.binop .eq (.var "expected") (.int 18446744073709551615)) (.ret (.unop .neg (.int 1))) .nop)) (.whileLoop fuel (.binop .eq (.call "_Py_atomic_compare_exchange_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards")), (.unop .addr (.var "expected")), (.binop .add (.var "expected") (.int 1))]) (.int 0)) (.seq (.callAssign "expected" "_Py_atomic_load_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards"))]) (.ifElse (.binop .eq (.var "expected") (.int 18446744073709551615)) (.ret (.unop .neg (.int 1))) .nop)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.call "_Py_atomic_load_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards"))]) (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.call "_Py_atomic_load_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards"))]) (.int 18446744073709551615))])) (.seq (.assignField (.var "guard") "interp" (.var "interp")) (.ret (.int 0))))))) }

def c_Python_pystate_c_try_acquire_interp_guard_L3443_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (o_guard : Nat),
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (h.fields o_interp "finalization_guards"))] h; (((evalBinOp .eq s_1.1 (CVal.int 18446744073709551615))).truthy = true → (callCFuncRet (c_Python_pystate_c_try_acquire_interp_guard_L3443_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_guard)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (h.fields o_interp "finalization_guards"))] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [(evalUnOp .addr (s_1.2.fields o_interp "finalization_guards")), (evalUnOp .addr s_1.1), (evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 18446744073709551615))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_try_acquire_interp_guard_L3443_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_guard)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (h.fields o_interp "finalization_guards"))] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [(evalUnOp .addr (s_1.2.fields o_interp "finalization_guards")), (evalUnOp .addr s_1.1), (evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (s_2.2.fields o_interp "finalization_guards"))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 18446744073709551615))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 18446744073709551615))).truthy = true → (callCFuncRet (c_Python_pystate_c_try_acquire_interp_guard_L3443_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_guard)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (h.fields o_interp "finalization_guards"))] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [(evalUnOp .addr (s_1.2.fields o_interp "finalization_guards")), (evalUnOp .addr s_1.1), (evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (s_2.2.fields o_interp "finalization_guards"))] s_2.2; let s_4 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [(evalUnOp .addr (s_3.2.fields o_interp "finalization_guards")), (evalUnOp .addr s_3.1), (evalBinOp .add s_3.1 (CVal.int 1))] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 18446744073709551615))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 18446744073709551615))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pystate_c_try_acquire_interp_guard_L3443_fn (fuel + 2)) [(CVal.ptr o_interp), (CVal.ptr o_guard)] h = (CVal.int 0))))

theorem c_Python_pystate_c_try_acquire_interp_guard_L3443_thm : c_Python_pystate_c_try_acquire_interp_guard_L3443_spec := by unfold c_Python_pystate_c_try_acquire_interp_guard_L3443_spec c_Python_pystate_c_try_acquire_interp_guard_L3443_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1078-1085` (`_asyncio_Future_set_exception_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_fn : CFunc :=
  { name := "_asyncio_Future_set_exception_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1078
    lineEnd := 1085
    params := ["self", "cls", "exception"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.ret (.call "future_set_exception" [(.var "state"), (.var "self"), (.var "exception")])))) }

def c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_exception : CVal),
    (let s_1 := defaultCEnv "get_asyncio_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_fn [(CVal.ptr o_self), a_cls, a_exception] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; let s_7 := defaultCEnv "future_set_exception" [s_1.1, (CVal.ptr o_self), a_exception] s_6.2; ((s_6.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_fn [(CVal.ptr o_self), a_cls, a_exception] h = s_7.1)))

theorem c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_thm : c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_spec c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1262-1269` (`_asyncio_Future_cancel_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_fn : CFunc :=
  { name := "_asyncio_Future_cancel_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1262
    lineEnd := 1269
    params := ["self", "cls", "msg"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.ret (.call "future_cancel" [(.var "state"), (.var "self"), (.var "msg")])))) }

def c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "get_asyncio_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_fn [(CVal.ptr o_self), a_cls, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; let s_7 := defaultCEnv "future_cancel" [s_1.1, (CVal.ptr o_self), a_msg] s_6.2; ((s_6.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_fn [(CVal.ptr o_self), a_cls, a_msg] h = s_7.1)))

theorem c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_thm : c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_spec c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1323-1329` (`_asyncio_Future_get_loop_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_fn : CFunc :=
  { name := "_asyncio_Future_get_loop_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1323
    lineEnd := 1329
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "fut_loop")])))) }

def c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "get_asyncio_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_NewRef" [(s_6.2.fields o_self "fut_loop")] s_6.2; ((s_6.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_fn [(CVal.ptr o_self), a_cls] h = s_7.1)))

theorem c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_thm : c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_spec c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1338-1360` (`_asyncio_Future__asyncio_awaited_by_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn : CFunc :=
  { name := "_asyncio_Future__asyncio_awaited_by_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1338
    lineEnd := 1360
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "fut_awaited_by") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.ifElse (.field (.var "self") "fut_awaited_by_is_set") (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "fut_awaited_by"), (.unop .addr (.var "PySet_Type"))])])) (.ret (.call "PyFrozenSet_New" [(.field (.var "self") "fut_awaited_by")]))) .nop) (.seq (.callAssign "set" "PyFrozenSet_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "set") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PySet_Add" [(.var "set"), (.field (.var "self") "fut_awaited_by")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "set")])) (.ret (.int 0))) .nop) (.ret (.var "set"))))))) }

def c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "fut_awaited_by") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" []))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(h.fields o_self "fut_awaited_by"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyFrozenSet_New" [(s_1.2.fields o_self "fut_awaited_by")] s_1.2; (((evalBinOp .eq (h.fields o_self "fut_awaited_by") (CVal.int 0))).truthy = false → ((h.fields o_self "fut_awaited_by_is_set")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn [(CVal.ptr o_self)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyFrozenSet_New" [(CVal.int 0)] h; (((evalBinOp .eq (h.fields o_self "fut_awaited_by") (CVal.int 0))).truthy = false → ((h.fields o_self "fut_awaited_by_is_set")).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyFrozenSet_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PySet_Add" [s_1.1, (s_1.2.fields o_self "fut_awaited_by")] s_1.2; (((evalBinOp .eq (h.fields o_self "fut_awaited_by") (CVal.int 0))).truthy = false → ((h.fields o_self "fut_awaited_by_is_set")).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyFrozenSet_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PySet_Add" [s_1.1, (s_1.2.fields o_self "fut_awaited_by")] s_1.2; (((evalBinOp .eq (h.fields o_self "fut_awaited_by") (CVal.int 0))).truthy = false → ((h.fields o_self "fut_awaited_by_is_set")).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn [(CVal.ptr o_self)] h = s_1.1)))

theorem c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_thm : c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_spec c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1412-1423` (`_asyncio_Future__log_traceback_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_fn : CFunc :=
  { name := "_asyncio_Future__log_traceback_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1412
    lineEnd := 1423
    params := ["self"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "self")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.ifElse (.field (.var "self") "fut_log_tb") (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))))) }

def c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = false → ((s_6.2.fields o_self "fut_log_tb")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_fn [(CVal.ptr o_self)] h = (CVal.bool true)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = false → ((s_6.2.fields o_self "fut_log_tb")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_fn [(CVal.ptr o_self)] h = (CVal.bool false))))

theorem c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_thm : c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_spec c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1543-1552` (`_asyncio_Future__exception_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_fn : CFunc :=
  { name := "_asyncio_Future__exception_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1543
    lineEnd := 1552
    params := ["self"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "self")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "self"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "self")]) (.ret (.int 0)) .nop)) (.seq (.ifElse (.binop .eq (.field (.var "self") "fut_exception") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "fut_exception")]))))) }

def c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; ((s_6.1).truthy = false → ((evalBinOp .eq (s_6.2.fields o_self "fut_exception") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_self), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_self)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_NewRef" [(s_6.2.fields o_self "fut_exception")] s_6.2; ((s_6.1).truthy = false → ((evalBinOp .eq (s_6.2.fields o_self "fut_exception") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_fn [(CVal.ptr o_self)] h = s_7.1)))

theorem c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_thm : c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_spec c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:1634-1640` (`FutureObj_repr`). -/
def c_Modules__asynciomodule_c_FutureObj_repr_L1634_fn : CFunc :=
  { name := "FutureObj_repr"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1634
    lineEnd := 1640
    params := ["op"]
    body := (.seq (.assignLocal "fut" (.var "op")) (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "fut")]) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "FutureType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "FutureType")])) (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "TaskType")])))])) (.ifElse (.call "future_ensure_alive" [(.var "fut")]) (.ret (.int 0)) .nop)) (.ret (.call "PyObject_CallOneArg" [(.field (.var "state") "asyncio_future_repr_func"), (.var "fut")]))))) }

def c_Modules__asynciomodule_c_FutureObj_repr_L1634_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_op), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_op), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_op), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_op), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_op)] s_5.2; ((s_6.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_FutureObj_repr_L1634_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_op), (fieldVal s_1.2 s_1.1 "FutureType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_op), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_op), (fieldVal s_3.2 s_1.1 "TaskType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_op), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "future_ensure_alive" [(CVal.ptr o_op)] s_5.2; let s_7 := defaultCEnv "PyObject_CallOneArg" [(fieldVal s_6.2 s_1.1 "asyncio_future_repr_func"), (CVal.ptr o_op)] s_6.2; ((s_6.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_FutureObj_repr_L1634_fn [(CVal.ptr o_op)] h = s_7.1)))

theorem c_Modules__asynciomodule_c_FutureObj_repr_L1634_thm : c_Modules__asynciomodule_c_FutureObj_repr_L1634_spec := by unfold c_Modules__asynciomodule_c_FutureObj_repr_L1634_spec c_Modules__asynciomodule_c_FutureObj_repr_L1634_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:2163-2177` (`TaskStepMethWrapper_new`). -/
def c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_fn : CFunc :=
  { name := "TaskStepMethWrapper_new"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2163
    lineEnd := 2177
    params := ["task", "arg"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "task")]) (.seq (.callAssign "o" "_PyObject_GC_New" [(.field (.var "state") "TaskStepMethWrapper_Type")]) (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "o") "sw_task" (.call "__cwp_Py_NewRef" [(.var "task")])) (.seq (.assignField (.var "o") "sw_arg" (.call "__cwp_Py_XNewRef" [(.var "arg")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "o")])) (.ret (.var "o")))))))) }

def c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_spec : Prop :=
  ∀ (h : CHeap) (o_task : Nat) (a_arg : CVal),
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_task)] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 s_1.1 "TaskStepMethWrapper_Type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_fn [(CVal.ptr o_task), a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state_by_def" [(CVal.ptr o_task)] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 s_1.1 "TaskStepMethWrapper_Type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_fn [(CVal.ptr o_task), a_arg] h = s_2.1)))

theorem c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_thm : c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_spec := by unfold c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_spec c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3711-3731` (`_asyncio__register_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_fn : CFunc :=
  { name := "_asyncio__register_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3711
    lineEnd := 3731
    params := ["module", "task"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "task"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "task"), (.field (.var "state") "TaskType")])) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "register_task" [(.var "ts"), (.var "task")])) (.ret (.call "__cwp_Py_None" [])))) .nop) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.field (.var "state") "non_asyncio_tasks"), (.unop .addr (.opaque "_Py_ID:add" [])), (.var "task")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_task : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 s_1.1 "non_asyncio_tasks"), (evalUnOp .addr (CVal.opaque "_Py_ID:add" [])), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_fn [a_module, (CVal.ptr o_task)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 s_1.1 "non_asyncio_tasks"), (evalUnOp .addr (CVal.opaque "_Py_ID:add" [])), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_thm : c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_spec := by unfold c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_spec c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3744-3762` (`_asyncio__register_eager_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_fn : CFunc :=
  { name := "_asyncio__register_eager_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3744
    lineEnd := 3762
    params := ["module", "task"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "task"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "task"), (.field (.var "state") "TaskType")])) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "register_task" [(.var "ts"), (.var "task")])) (.ret (.call "__cwp_Py_None" [])))) .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Add" [(.field (.var "state") "non_asyncio_eager_tasks"), (.var "task")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_task : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PySet_Add" [(fieldVal s_3.2 s_1.1 "non_asyncio_eager_tasks"), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_fn [a_module, (CVal.ptr o_task)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PySet_Add" [(fieldVal s_3.2 s_1.1 "non_asyncio_eager_tasks"), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_thm : c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_spec := by unfold c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_spec c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3776-3791` (`_asyncio__unregister_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_fn : CFunc :=
  { name := "_asyncio__unregister_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3776
    lineEnd := 3791
    params := ["module", "task"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "task"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "task"), (.field (.var "state") "TaskType")])) (.seq (.exprStmt (.call "unregister_task" [(.var "task")])) (.ret (.call "__cwp_Py_None" []))) .nop) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.field (.var "state") "non_asyncio_tasks"), (.unop .addr (.opaque "_Py_ID:discard" [])), (.var "task")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_task : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 s_1.1 "non_asyncio_tasks"), (evalUnOp .addr (CVal.opaque "_Py_ID:discard" [])), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_fn [a_module, (CVal.ptr o_task)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [(fieldVal s_3.2 s_1.1 "non_asyncio_tasks"), (evalUnOp .addr (CVal.opaque "_Py_ID:discard" [])), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_thm : c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_spec := by unfold c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_spec c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3804-3820` (`_asyncio__unregister_eager_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_fn : CFunc :=
  { name := "_asyncio__unregister_eager_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3804
    lineEnd := 3820
    params := ["module", "task"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "task"), (.field (.var "state") "TaskType")]) (.call "__cwp_PyObject_TypeCheck" [(.var "task"), (.field (.var "state") "TaskType")])) (.seq (.exprStmt (.call "unregister_task" [(.var "task")])) (.ret (.call "__cwp_Py_None" []))) .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Discard" [(.field (.var "state") "non_asyncio_eager_tasks"), (.var "task")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_task : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PySet_Discard" [(fieldVal s_3.2 s_1.1 "non_asyncio_eager_tasks"), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_fn [a_module, (CVal.ptr o_task)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_task), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_task), (fieldVal s_2.2 s_1.1 "TaskType")] s_2.2; let s_4 := defaultCEnv "PySet_Discard" [(fieldVal s_3.2 s_1.1 "non_asyncio_eager_tasks"), (CVal.ptr o_task)] s_3.2; (((evalBinOp .or s_2.1 s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_fn [a_module, (CVal.ptr o_task)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_thm : c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_spec := by unfold c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_spec c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:3992-4013` (`add_tasks_llist`). -/
def c_Modules__asynciomodule_c_add_tasks_llist_L3992_fn (fuel : Nat) : CFunc :=
  { name := "add_tasks_llist"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3992
    lineEnd := 4013
    params := ["head", "tasks"]
    body := (.seq (.seq (.assignLocal "_next" (.field (.var "node") "next")) (.whileLoop fuel (.binop .ne (.var "node") (.var "head")) (.seq (.seq (.assignLocal "task" (.binop .sub (.var "node") (.opaque "OffsetOfExpr" []))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "task") "task_state") (.int 0))])) (.ifElse (.call "_Py_TryIncref" [(.var "task")]) (.ifElse (.binop .lt (.call "_PyList_AppendTakeRef" [(.var "tasks"), (.var "task")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop))) (.exprStmt (.field (.var "node") "next"))))) (.ret (.int 0))) }

def c_Modules__asynciomodule_c_add_tasks_llist_L3992_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_head : CVal) (a_tasks : CVal),
    (((evalBinOp .ne CVal.null a_head)).truthy = false → (callCFuncRet (c_Modules__asynciomodule_c_add_tasks_llist_L3992_fn (fuel + 2)) [a_head, a_tasks] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TryIncref" [(evalBinOp .sub CVal.null (CVal.opaque "OffsetOfExpr" []))] h; let s_2 := defaultCEnv "_PyList_AppendTakeRef" [a_tasks, (evalBinOp .sub CVal.null (CVal.opaque "OffsetOfExpr" []))] s_1.2; (((evalBinOp .ne CVal.null a_head)).truthy = true → (s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__asynciomodule_c_add_tasks_llist_L3992_fn (fuel + 2)) [a_head, a_tasks] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__asynciomodule_c_add_tasks_llist_L3992_thm : c_Modules__asynciomodule_c_add_tasks_llist_L3992_spec := by unfold c_Modules__asynciomodule_c_add_tasks_llist_L3992_spec c_Modules__asynciomodule_c_add_tasks_llist_L3992_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:4016-4041` (`add_tasks_interp`). -/
def c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn (fuel : Nat) : CFunc :=
  { name := "add_tasks_interp"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 4016
    lineEnd := 4041
    params := ["interp", "tasks"]
    body := (.seq (.assignLocal "head" (.unop .addr (.field (.var "interp") "asyncio_tasks_head"))) (.seq (.ifElse (.binop .lt (.call "add_tasks_llist" [(.var "head"), (.var "tasks")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "ret" (.int 0)) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "p" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "p") (.seq (.seq (.assignLocal "ts" (.var "p")) (.seq (.assignLocal "head" (.unop .addr (.field (.var "ts") "asyncio_tasks_head"))) (.ifElse (.binop .lt (.call "add_tasks_llist" [(.var "head"), (.var "tasks")]) (.int 0)) (.assignLocal "ret" (.unop .neg (.int 1))) .nop))) (.assignLocal "p" (.field (.var "p") "next"))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])) (.ret (.var "ret")))))))) }

def c_Modules__asynciomodule_c_add_tasks_interp_L4016_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_tasks : CVal),
    (let s_1 := defaultCEnv "add_tasks_llist" [(evalUnOp .addr (h.fields o_interp "asyncio_tasks_head")), a_tasks] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn (fuel + 2)) [(CVal.ptr o_interp), a_tasks] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_tasks_llist" [(evalUnOp .addr (h.fields o_interp "asyncio_tasks_head")), a_tasks] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head")).truthy = false → (callCFuncRet (c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn (fuel + 2)) [(CVal.ptr o_interp), a_tasks] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "add_tasks_llist" [(evalUnOp .addr (h.fields o_interp "asyncio_tasks_head")), a_tasks] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "add_tasks_llist" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head") "asyncio_tasks_head")), a_tasks] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head")).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((fieldVal s_3.2 (fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head") "next")).truthy = false → (callCFuncRet (c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn (fuel + 2)) [(CVal.ptr o_interp), a_tasks] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_tasks_llist" [(evalUnOp .addr (h.fields o_interp "asyncio_tasks_head")), a_tasks] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "add_tasks_llist" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head") "asyncio_tasks_head")), a_tasks] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head")).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((fieldVal s_3.2 (fieldVal s_2.2 (s_2.2.fields o_interp "threads") "head") "next")).truthy = false → (callCFuncRet (c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn (fuel + 2)) [(CVal.ptr o_interp), a_tasks] h = (CVal.int 0))))

theorem c_Modules__asynciomodule_c_add_tasks_interp_L4016_thm : c_Modules__asynciomodule_c_add_tasks_interp_L4016_spec := by unfold c_Modules__asynciomodule_c_add_tasks_interp_L4016_spec c_Modules__asynciomodule_c_add_tasks_interp_L4016_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:4162-4177` (`_asyncio_future_add_to_awaited_by_impl`). -/
def c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_fn : CFunc :=
  { name := "_asyncio_future_add_to_awaited_by_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 4162
    lineEnd := 4177
    params := ["module", "fut", "waiter"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .and (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "TaskType")])) (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "waiter"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "waiter"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "waiter"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "waiter"), (.field (.var "state") "TaskType")]))) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "fut")])) (.seq (.callAssign "res" "future_awaited_by_add" [(.var "state"), (.var "fut"), (.var "waiter")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ifElse (.var "res") (.ret (.int 0)) .nop)))) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_fut : Nat) (o_waiter : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_5.2 s_1.1 "TaskType")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_6.2 s_1.1 "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_7.2 s_1.1 "FutureType")] s_7.2; let s_9 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_8.2 s_1.1 "TaskType")] s_8.2; let s_10 := defaultCEnv "future_awaited_by_add" [s_1.1, (CVal.ptr o_fut), (CVal.ptr o_waiter)] s_9.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_6.1 s_7.1) s_8.1) s_9.1))).truthy = true → (s_10.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_fn [a_module, (CVal.ptr o_fut), (CVal.ptr o_waiter)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_5.2 s_1.1 "TaskType")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_6.2 s_1.1 "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_7.2 s_1.1 "FutureType")] s_7.2; let s_9 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_8.2 s_1.1 "TaskType")] s_8.2; let s_10 := defaultCEnv "future_awaited_by_add" [s_1.1, (CVal.ptr o_fut), (CVal.ptr o_waiter)] s_9.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_6.1 s_7.1) s_8.1) s_9.1))).truthy = true → (s_10.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_fn [a_module, (CVal.ptr o_fut), (CVal.ptr o_waiter)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_5.2 s_1.1 "TaskType")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_6.2 s_1.1 "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_7.2 s_1.1 "FutureType")] s_7.2; let s_9 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_8.2 s_1.1 "TaskType")] s_8.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_6.1 s_7.1) s_8.1) s_9.1))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_fn [a_module, (CVal.ptr o_fut), (CVal.ptr o_waiter)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_thm : c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_spec := by unfold c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_spec c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_fn; c_wp_loop

/-- Mirror of `Modules/_asynciomodule.c:4189-4204` (`_asyncio_future_discard_from_awaited_by_impl`). -/
def c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_fn : CFunc :=
  { name := "_asyncio_future_discard_from_awaited_by_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 4189
    lineEnd := 4204
    params := ["module", "fut", "waiter"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.seq (.ifElse (.binop .and (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "fut"), (.field (.var "state") "TaskType")])) (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "waiter"), (.field (.var "state") "TaskType")]) (.call "__cwp_Py_IS_TYPE" [(.var "waiter"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "waiter"), (.field (.var "state") "FutureType")])) (.call "__cwp_PyObject_TypeCheck" [(.var "waiter"), (.field (.var "state") "TaskType")]))) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "fut")])) (.seq (.callAssign "res" "future_awaited_by_discard" [(.var "state"), (.var "fut"), (.var "waiter")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ifElse (.var "res") (.ret (.int 0)) .nop)))) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_fut : Nat) (o_waiter : Nat),
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_5.2 s_1.1 "TaskType")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_6.2 s_1.1 "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_7.2 s_1.1 "FutureType")] s_7.2; let s_9 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_8.2 s_1.1 "TaskType")] s_8.2; let s_10 := defaultCEnv "future_awaited_by_discard" [s_1.1, (CVal.ptr o_fut), (CVal.ptr o_waiter)] s_9.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_6.1 s_7.1) s_8.1) s_9.1))).truthy = true → (s_10.1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_fn [a_module, (CVal.ptr o_fut), (CVal.ptr o_waiter)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_5.2 s_1.1 "TaskType")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_6.2 s_1.1 "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_7.2 s_1.1 "FutureType")] s_7.2; let s_9 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_8.2 s_1.1 "TaskType")] s_8.2; let s_10 := defaultCEnv "future_awaited_by_discard" [s_1.1, (CVal.ptr o_fut), (CVal.ptr o_waiter)] s_9.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_6.1 s_7.1) s_8.1) s_9.1))).truthy = true → (s_10.1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_fn [a_module, (CVal.ptr o_fut), (CVal.ptr o_waiter)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_asyncio_state" [a_module] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_1.2 s_1.1 "TaskType")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_fut), (fieldVal s_2.2 s_1.1 "FutureType")] s_2.2; let s_4 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_3.2 s_1.1 "FutureType")] s_3.2; let s_5 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_fut), (fieldVal s_4.2 s_1.1 "TaskType")] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_5.2 s_1.1 "TaskType")] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_waiter), (fieldVal s_6.2 s_1.1 "FutureType")] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_7.2 s_1.1 "FutureType")] s_7.2; let s_9 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_waiter), (fieldVal s_8.2 s_1.1 "TaskType")] s_8.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) (evalBinOp .or (evalBinOp .or (evalBinOp .or s_6.1 s_7.1) s_8.1) s_9.1))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_fn [a_module, (CVal.ptr o_fut), (CVal.ptr o_waiter)] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_thm : c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_spec := by unfold c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_spec c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3486-3498` (`release_interp_guard`). -/
def c_Python_pystate_c_release_interp_guard_L3486_fn : CFunc :=
  { name := "release_interp_guard"
    pyFile := "Python/pystate.c"
    lineStart := 3486
    lineEnd := 3498
    params := ["guard"]
    body := (.seq (.assignLocal "interp" (.field (.var "guard") "interp")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.call "_Py_atomic_load_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards"))]) (.int 18446744073709551615))])) (.seq (.callAssign "old_value" "_Py_atomic_add_uintptr" [(.unop .addr (.field (.var "interp") "finalization_guards")), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "old_value") (.int 1)) (.exprStmt (.call "_PyParkingLot_UnparkAll" [(.unop .addr (.field (.var "interp") "finalization_guards"))])) .nop) (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "old_value") (.int 0))]))))))) }

def c_Python_pystate_c_release_interp_guard_L3486_spec : Prop :=
  ∀ (h : CHeap) (o_guard : Nat),
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (fieldVal h (h.fields o_guard "interp") "finalization_guards"))] h; let s_2 := defaultCEnv "_Py_atomic_add_uintptr" [(evalUnOp .addr (fieldVal s_1.2 (h.fields o_guard "interp") "finalization_guards")), (evalUnOp .neg (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "_PyParkingLot_UnparkAll" [(evalUnOp .addr (fieldVal s_2.2 (h.fields o_guard "interp") "finalization_guards"))] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = true → ((callCFuncHeap c_Python_pystate_c_release_interp_guard_L3486_fn [(CVal.ptr o_guard)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_pystate_c_release_interp_guard_L3486_fn [(CVal.ptr o_guard)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr" [(evalUnOp .addr (fieldVal h (h.fields o_guard "interp") "finalization_guards"))] h; let s_2 := defaultCEnv "_Py_atomic_add_uintptr" [(evalUnOp .addr (fieldVal s_1.2 (h.fields o_guard "interp") "finalization_guards")), (evalUnOp .neg (CVal.int 1))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = false → ((callCFuncHeap c_Python_pystate_c_release_interp_guard_L3486_fn [(CVal.ptr o_guard)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_pystate_c_release_interp_guard_L3486_fn [(CVal.ptr o_guard)] h).exc = (s_2.2).exc)))

theorem c_Python_pystate_c_release_interp_guard_L3486_thm : c_Python_pystate_c_release_interp_guard_L3486_spec := by unfold c_Python_pystate_c_release_interp_guard_L3486_spec c_Python_pystate_c_release_interp_guard_L3486_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3546-3580` (`PyInterpreterGuard_FromView`). -/
def c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_fn : CFunc :=
  { name := "PyInterpreterGuard_FromView"
    pyFile := "Python/pystate.c"
    lineStart := 3546
    lineEnd := 3580
    params := ["view"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "view") (.int 0))])) (.seq (.assignLocal "interp_id" (.field (.var "view") "id")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "interp_id") (.int 0))])) (.seq (.callAssign "guard" "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])]) (.seq (.ifElse (.binop .eq (.var "guard") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "runtime" (.unop .addr (.var "_PyRuntime"))) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.callAssign "interp" "interp_look_up_id" [(.var "runtime"), (.var "interp_id")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "guard")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "result" "try_acquire_interp_guard" [(.var "interp"), (.var "guard")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "guard")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "guard") "interp") (.int 0))])) (.ret (.var "guard"))))))))))))))) }

def c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_spec : Prop :=
  ∀ (h : CHeap) (o_view : Nat),
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof_PyInterpreterGuard" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_fn [(CVal.ptr o_view)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof_PyInterpreterGuard" [])] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "interp_look_up_id" [(evalUnOp .addr CVal.null), (h.fields o_view "id")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_fn [(CVal.ptr o_view)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof_PyInterpreterGuard" [])] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "interp_look_up_id" [(evalUnOp .addr CVal.null), (h.fields o_view "id")] s_2.2; let s_4 := defaultCEnv "try_acquire_interp_guard" [s_3.1, s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_fn [(CVal.ptr o_view)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof_PyInterpreterGuard" [])] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "interp_look_up_id" [(evalUnOp .addr CVal.null), (h.fields o_view "id")] s_2.2; let s_4 := defaultCEnv "try_acquire_interp_guard" [s_3.1, s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_fn [(CVal.ptr o_view)] h = s_1.1)))

theorem c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_thm : c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_spec := by unfold c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_spec c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3638-3665` (`PyThreadState_EnsureFromView`). -/
def c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn : CFunc :=
  { name := "PyThreadState_EnsureFromView"
    pyFile := "Python/pystate.c"
    lineStart := 3638
    lineEnd := 3665
    params := ["view"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "view") (.int 0))])) (.seq (.callAssign "guard" "PyInterpreterGuard_FromView" [(.var "view")]) (.seq (.ifElse (.binop .eq (.var "guard") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyThreadState_Ensure" [(.var "guard")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyInterpreterGuard_Close" [(.var "guard")])) (.ret (.int 0))) .nop) (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.ifElse (.binop .ne (.field (.field (.var "tstate") "ensure") "owned_guard") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "tstate") "ensure") "owned_guard") "interp") (.field (.var "guard") "interp"))])) (.exprStmt (.call "PyInterpreterGuard_Close" [(.var "guard")]))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "tstate") "ensure") "owned_guard") (.int 0))])) (.assignField (.field (.var "tstate") "ensure") "owned_guard" (.var "guard")))) (.ret (.var "result")))))))))) }

def c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_spec : Prop :=
  ∀ (h : CHeap) (a_view : CVal),
    (let s_1 := defaultCEnv "PyInterpreterGuard_FromView" [a_view] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn [a_view] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyInterpreterGuard_FromView" [a_view] h; let s_2 := defaultCEnv "PyThreadState_Ensure" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn [a_view] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyInterpreterGuard_FromView" [a_view] h; let s_2 := defaultCEnv "PyThreadState_Ensure" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_fast_get" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "ensure") "owned_guard") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn [a_view] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyInterpreterGuard_FromView" [a_view] h; let s_2 := defaultCEnv "PyThreadState_Ensure" [s_1.1] s_1.2; let s_3 := defaultCEnv "current_fast_get" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "ensure") "owned_guard") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn [a_view] h = s_2.1)))

theorem c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_thm : c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_spec := by unfold c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_spec c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-specialize-c-Py-Specialize-UnpackSequence-L2604"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_UnpackSequence"]
    statement := "_Py_Specialize_UnpackSequence satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/specialize.c:2604-2635"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_UnpackSequence_L2604_thm },
  { id := "c-wp-Python-specialize-c-check-type-always-true-L2854"
    pyFile := "Python/specialize.c"
    pyFns := ["check_type_always_true"]
    statement := "check_type_always_true satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/specialize.c:2854-2869"
    status := .proven
    prop := ``c_Python_specialize_c_check_type_always_true_L2854_spec
    thm := some ``c_Python_specialize_c_check_type_always_true_L2854_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-ContainsOp-L2946"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_ContainsOp"]
    statement := "_Py_Specialize_ContainsOp satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/specialize.c:2946-2964"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_ContainsOp_L2946_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-Resume-L2985"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_Resume"]
    statement := "_Py_Specialize_Resume satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/specialize.c:2985-3003"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_Resume_L2985_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_Resume_L2985_thm },
  { id := "c-wp-Python-pystate-c-bind-tstate-L163"
    pyFile := "Python/pystate.c"
    pyFns := ["bind_tstate"]
    statement := "bind_tstate satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:163-192"
    status := .proven
    prop := ``c_Python_pystate_c_bind_tstate_L163_spec
    thm := some ``c_Python_pystate_c_bind_tstate_L163_thm },
  { id := "c-wp-Python-pystate-c-bind-gilstate-tstate-L236"
    pyFile := "Python/pystate.c"
    pyFns := ["bind_gilstate_tstate"]
    statement := "bind_gilstate_tstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:236-252"
    status := .proven
    prop := ``c_Python_pystate_c_bind_gilstate_tstate_L236_spec
    thm := some ``c_Python_pystate_c_bind_gilstate_tstate_L236_thm },
  { id := "c-wp-Python-pystate-c-Py-GetMainModule-L1219"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_GetMainModule"]
    statement := "_Py_GetMainModule satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:1219-1233"
    status := .proven
    prop := ``c_Python_pystate_c__Py_GetMainModule_L1219_spec
    thm := some ``c_Python_pystate_c__Py_GetMainModule_L1219_thm },
  { id := "c-wp-Python-pystate-c-Py-CheckMainModule-L1236"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_CheckMainModule"]
    statement := "_Py_CheckMainModule satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/pystate.c:1236-1254"
    status := .proven
    prop := ``c_Python_pystate_c__Py_CheckMainModule_L1236_spec
    thm := some ``c_Python_pystate_c__Py_CheckMainModule_L1236_thm },
  { id := "c-wp-Python-pystate-c-interp-look-up-id-L1392"
    pyFile := "Python/pystate.c"
    pyFns := ["interp_look_up_id"]
    statement := "interp_look_up_id satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/pystate.c:1392-1404"
    status := .proven
    prop := ``c_Python_pystate_c_interp_look_up_id_L1392_spec
    thm := some ``c_Python_pystate_c_interp_look_up_id_L1392_thm },
  { id := "c-wp-Python-pystate-c-alloc-threadstate-L1482"
    pyFile := "Python/pystate.c"
    pyFns := ["alloc_threadstate"]
    statement := "alloc_threadstate satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:1482-1500"
    status := .proven
    prop := ``c_Python_pystate_c_alloc_threadstate_L1482_spec
    thm := some ``c_Python_pystate_c_alloc_threadstate_L1482_thm },
  { id := "c-wp-Python-pystate-c-zapthreads-L1995"
    pyFile := "Python/pystate.c"
    pyFns := ["zapthreads"]
    statement := "zapthreads satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/pystate.c:1995-2009"
    status := .proven
    prop := ``c_Python_pystate_c_zapthreads_L1995_spec
    thm := some ``c_Python_pystate_c_zapthreads_L1995_thm },
  { id := "c-wp-Python-pystate-c-detach-thread-L2352"
    pyFile := "Python/pystate.c"
    pyFns := ["detach_thread"]
    statement := "detach_thread satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:2352-2367"
    status := .proven
    prop := ``c_Python_pystate_c_detach_thread_L2352_spec
    thm := some ``c_Python_pystate_c_detach_thread_L2352_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-ResumeDetached-L2428"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_ResumeDetached"]
    statement := "_PyThreadState_ResumeDetached satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/pystate.c:2428-2449"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_spec
    thm := some ``c_Python_pystate_c__PyThreadState_ResumeDetached_L2428_thm },
  { id := "c-wp-Python-pystate-c-park-detached-threads-L2487"
    pyFile := "Python/pystate.c"
    pyFns := ["park_detached_threads"]
    statement := "park_detached_threads satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pystate.c:2487-2510"
    status := .proven
    prop := ``c_Python_pystate_c_park_detached_threads_L2487_spec
    thm := some ``c_Python_pystate_c_park_detached_threads_L2487_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-SetAsyncExc-L2646"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_SetAsyncExc"]
    statement := "PyThreadState_SetAsyncExc satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/pystate.c:2646-2681"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_spec
    thm := some ``c_Python_pystate_c_PyThreadState_SetAsyncExc_L2646_thm },
  { id := "c-wp-Python-pystate-c-try-acquire-interp-guard-L3443"
    pyFile := "Python/pystate.c"
    pyFns := ["try_acquire_interp_guard"]
    statement := "try_acquire_interp_guard satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/pystate.c:3443-3461"
    status := .proven
    prop := ``c_Python_pystate_c_try_acquire_interp_guard_L3443_spec
    thm := some ``c_Python_pystate_c_try_acquire_interp_guard_L3443_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-set-exception-impl-L1078"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future_set_exception_impl"]
    statement := "_asyncio_Future_set_exception_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1078-1085"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future_set_exception_impl_L1078_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-cancel-impl-L1262"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future_cancel_impl"]
    statement := "_asyncio_Future_cancel_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1262-1269"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future_cancel_impl_L1262_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-get-loop-impl-L1323"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future_get_loop_impl"]
    statement := "_asyncio_Future_get_loop_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1323-1329"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future_get_loop_impl_L1323_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-asyncio-awaited-by-get-impl-L1338"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__asyncio_awaited_by_get_impl"]
    statement := "_asyncio_Future__asyncio_awaited_by_get_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_asynciomodule.c:1338-1360"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__asyncio_awaited_by_get_impl_L1338_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-log-traceback-get-impl-L1412"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__log_traceback_get_impl"]
    statement := "_asyncio_Future__log_traceback_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:1412-1423"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__log_traceback_get_impl_L1412_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-exception-get-impl-L1543"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__exception_get_impl"]
    statement := "_asyncio_Future__exception_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:1543-1552"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__exception_get_impl_L1543_thm },
  { id := "c-wp-Modules-asynciomodule-c-FutureObj-repr-L1634"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["FutureObj_repr"]
    statement := "FutureObj_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1634-1640"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_FutureObj_repr_L1634_spec
    thm := some ``c_Modules__asynciomodule_c_FutureObj_repr_L1634_thm },
  { id := "c-wp-Modules-asynciomodule-c-TaskStepMethWrapper-new-L2163"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["TaskStepMethWrapper_new"]
    statement := "TaskStepMethWrapper_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2163-2177"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_spec
    thm := some ``c_Modules__asynciomodule_c_TaskStepMethWrapper_new_L2163_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-register-task-impl-L3711"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__register_task_impl"]
    statement := "_asyncio__register_task_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:3711-3731"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__register_task_impl_L3711_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-register-eager-task-impl-L3744"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__register_eager_task_impl"]
    statement := "_asyncio__register_eager_task_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:3744-3762"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__register_eager_task_impl_L3744_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-unregister-task-impl-L3776"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__unregister_task_impl"]
    statement := "_asyncio__unregister_task_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:3776-3791"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__unregister_task_impl_L3776_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-unregister-eager-task-impl-L3804"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__unregister_eager_task_impl"]
    statement := "_asyncio__unregister_eager_task_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:3804-3820"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__unregister_eager_task_impl_L3804_thm },
  { id := "c-wp-Modules-asynciomodule-c-add-tasks-llist-L3992"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["add_tasks_llist"]
    statement := "add_tasks_llist satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_asynciomodule.c:3992-4013"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_add_tasks_llist_L3992_spec
    thm := some ``c_Modules__asynciomodule_c_add_tasks_llist_L3992_thm },
  { id := "c-wp-Modules-asynciomodule-c-add-tasks-interp-L4016"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["add_tasks_interp"]
    statement := "add_tasks_interp satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_asynciomodule.c:4016-4041"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_add_tasks_interp_L4016_spec
    thm := some ``c_Modules__asynciomodule_c_add_tasks_interp_L4016_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-future-add-to-awaited-by-impl-L4162"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_future_add_to_awaited_by_impl"]
    statement := "_asyncio_future_add_to_awaited_by_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:4162-4177"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_future_add_to_awaited_by_impl_L4162_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-future-discard-from-awaited-by-impl-L4189"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_future_discard_from_awaited_by_impl"]
    statement := "_asyncio_future_discard_from_awaited_by_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:4189-4204"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_future_discard_from_awaited_by_impl_L4189_thm },
  { id := "c-wp-Python-pystate-c-release-interp-guard-L3486"
    pyFile := "Python/pystate.c"
    pyFns := ["release_interp_guard"]
    statement := "release_interp_guard satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:3486-3498"
    status := .proven
    prop := ``c_Python_pystate_c_release_interp_guard_L3486_spec
    thm := some ``c_Python_pystate_c_release_interp_guard_L3486_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterGuard-FromView-L3546"
    pyFile := "Python/pystate.c"
    pyFns := ["PyInterpreterGuard_FromView"]
    statement := "PyInterpreterGuard_FromView satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pystate.c:3546-3580"
    status := .proven
    prop := ``c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_spec
    thm := some ``c_Python_pystate_c_PyInterpreterGuard_FromView_L3546_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-EnsureFromView-L3638"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_EnsureFromView"]
    statement := "PyThreadState_EnsureFromView satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pystate.c:3638-3665"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_spec
    thm := some ``c_Python_pystate_c_PyThreadState_EnsureFromView_L3638_thm }
]

end PyLean.CWP.CWave25b
