import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:684-690` (`integrate`). -/
def c_Modules__ctypes__ctypes_test_c_integrate_L684_fn (fuel : Nat) : CFunc :=
  { name := "integrate"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 684
    lineEnd := 690
    params := ["a", "b", "f", "nstep"]
    body := (.seq (.seq (.assignLocal "sum" (.opaque "float_0" [])) (.assignLocal "dx" (.binop .div (.binop .sub (.var "b") (.var "a")) (.var "nstep")))) (.seq (.seq (.assignLocal "x" (.binop .add (.var "a") (.binop .mul (.opaque "float_0.5" []) (.var "dx")))) (.whileLoop fuel (.binop .gt (.binop .mul (.binop .sub (.var "b") (.var "x")) (.binop .sub (.var "x") (.var "a"))) (.opaque "float_0" [])) (.seq (.assignLocal "sum" (.binop .add (.var "sum") (.call "f" [(.var "x")]))) (.assignLocal "x" (.binop .add (.var "x") (.var "dx")))))) (.ret (.binop .div (.var "sum") (.var "nstep"))))) }

def c_Modules__ctypes__ctypes_test_c_integrate_L684_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_a : CVal) (a_b : CVal) (a_f : CVal) (a_nstep : CVal),
    (((evalBinOp .gt (evalBinOp .mul (evalBinOp .sub a_b (evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep)))) (evalBinOp .sub (evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep))) a_a)) (CVal.opaque "float_0" []))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c_integrate_L684_fn (fuel + 2)) [a_a, a_b, a_f, a_nstep] h = (evalBinOp .div (CVal.opaque "float_0" []) a_nstep))) ∧
    (let s_1 := defaultCEnv "f" [(evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep)))] h; (((evalBinOp .gt (evalBinOp .mul (evalBinOp .sub a_b (evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep)))) (evalBinOp .sub (evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep))) a_a)) (CVal.opaque "float_0" []))).truthy = true → ((evalBinOp .gt (evalBinOp .mul (evalBinOp .sub a_b (evalBinOp .add (evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep))) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep))) (evalBinOp .sub (evalBinOp .add (evalBinOp .add a_a (evalBinOp .mul (CVal.opaque "float_0.5" []) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep))) (evalBinOp .div (evalBinOp .sub a_b a_a) a_nstep)) a_a)) (CVal.opaque "float_0" []))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_test_c_integrate_L684_fn (fuel + 2)) [a_a, a_b, a_f, a_nstep] h = (evalBinOp .div (evalBinOp .add (CVal.opaque "float_0" []) s_1.1) a_nstep))))

theorem c_Modules__ctypes__ctypes_test_c_integrate_L684_thm : c_Modules__ctypes__ctypes_test_c_integrate_L684_spec := by unfold c_Modules__ctypes__ctypes_test_c_integrate_L684_spec c_Modules__ctypes__ctypes_test_c_integrate_L684_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:194-199` (`add_to_shutdown_handles`). -/
def c_Modules__threadmodule_c_add_to_shutdown_handles_L194_fn : CFunc :=
  { name := "add_to_shutdown_handles"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 194
    lineEnd := 199
    params := ["state", "handle"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex")), (.int 0)])) (.seq (.exprStmt (.call "llist_insert_tail" [(.unop .addr (.field (.var "state") "shutdown_handles")), (.unop .addr (.field (.var "handle") "shutdown_node"))])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])))) }

def c_Modules__threadmodule_c_add_to_shutdown_handles_L194_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_handle : Nat),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "llist_insert_tail" [(evalUnOp .addr (s_1.2.fields o_state "shutdown_handles")), (evalUnOp .addr (s_1.2.fields o_handle "shutdown_node"))] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (evalUnOp .addr CVal.null) "interpreters") "mutex"))] s_2.2; ((callCFuncHeap c_Modules__threadmodule_c_add_to_shutdown_handles_L194_fn [(CVal.ptr o_state), (CVal.ptr o_handle)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__threadmodule_c_add_to_shutdown_handles_L194_fn [(CVal.ptr o_state), (CVal.ptr o_handle)] h).exc = (s_3.2).exc))

theorem c_Modules__threadmodule_c_add_to_shutdown_handles_L194_thm : c_Modules__threadmodule_c_add_to_shutdown_handles_L194_spec := by unfold c_Modules__threadmodule_c_add_to_shutdown_handles_L194_spec c_Modules__threadmodule_c_add_to_shutdown_handles_L194_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:202-210` (`clear_shutdown_handles`). -/
def c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn (fuel : Nat) : CFunc :=
  { name := "clear_shutdown_handles"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 202
    lineEnd := 210
    params := ["state"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "_next" (.field (.var "node") "next")) (.whileLoop fuel (.binop .ne (.var "node") (.unop .addr (.field (.var "state") "shutdown_handles"))) (.seq (.exprStmt (.call "llist_remove" [(.var "node")])) (.exprStmt (.field (.var "node") "next"))))) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])))) }

def c_Modules__threadmodule_c_clear_shutdown_handles_L202_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex"))] s_1.2; (((evalBinOp .ne CVal.null (evalUnOp .addr (s_1.2.fields o_state "shutdown_handles")))).truthy = false → ((callCFuncHeap (c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn (fuel + 2)) [(CVal.ptr o_state)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn (fuel + 2)) [(CVal.ptr o_state)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "llist_remove" [CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (evalUnOp .addr CVal.null) "interpreters") "mutex"))] s_2.2; (((evalBinOp .ne CVal.null (evalUnOp .addr (s_1.2.fields o_state "shutdown_handles")))).truthy = true → ((evalBinOp .ne CVal.null (evalUnOp .addr (s_2.2.fields o_state "shutdown_handles")))).truthy = false → ((callCFuncHeap (c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn (fuel + 2)) [(CVal.ptr o_state)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn (fuel + 2)) [(CVal.ptr o_state)] h).exc = (s_3.2).exc)))

theorem c_Modules__threadmodule_c_clear_shutdown_handles_L202_thm : c_Modules__threadmodule_c_clear_shutdown_handles_L202_spec := by unfold c_Modules__threadmodule_c_clear_shutdown_handles_L202_spec c_Modules__threadmodule_c_clear_shutdown_handles_L202_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:213-220` (`remove_from_shutdown_handles`). -/
def c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_fn : CFunc :=
  { name := "remove_from_shutdown_handles"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 213
    lineEnd := 220
    params := ["handle"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex")), (.int 0)])) (.seq (.ifElse (.binop .ne (.field (.field (.var "handle") "shutdown_node") "next") (.int 0)) (.exprStmt (.call "llist_remove" [(.unop .addr (.field (.var "handle") "shutdown_node"))])) .nop) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])))) }

def c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_spec : Prop :=
  ∀ (h : CHeap) (o_handle : Nat),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "llist_remove" [(evalUnOp .addr (s_1.2.fields o_handle "shutdown_node"))] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (evalUnOp .addr CVal.null) "interpreters") "mutex"))] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_handle "shutdown_node") "next") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_fn [(CVal.ptr o_handle)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_fn [(CVal.ptr o_handle)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex"))] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_handle "shutdown_node") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_fn [(CVal.ptr o_handle)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_fn [(CVal.ptr o_handle)] h).exc = (s_2.2).exc)))

theorem c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_thm : c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_spec := by unfold c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_spec c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:46-68` (`union_hash`). -/
def c_Objects_unionobject_c_union_hash_L46_fn (fuel : Nat) : CFunc :=
  { name := "union_hash"
    pyFile := "Objects/unionobject.c"
    lineStart := 46
    lineEnd := 68
    params := ["self"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.field (.var "alias") "unhashable_args") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.field (.var "alias") "unhashable_args")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "arg" (.index (.field (.field (.var "alias") "unhashable_args") "ob_item") (.var "i"))) (.seq (.callAssign "hash" "PyObject_Hash" [(.var "arg")]) (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "union contains %zd unhashable elements"), (.var "n")])) (.ret (.unop .neg (.int 1))))))) .nop) (.ret (.call "PyObject_Hash" [(.field (.var "alias") "hashable_args")])))) }

def c_Objects_unionobject_c_union_hash_L46_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "unhashable_args")] h; (((h.fields o_self "unhashable_args")).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_unionobject_c_union_hash_L46_fn (fuel + 2)) [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_unionobject_c_union_hash_L46_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "unhashable_args")] h; let s_2 := defaultCEnv "PyObject_Hash" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "unhashable_args") "ob_item") (CVal.int 0))] s_1.2; (((h.fields o_self "unhashable_args")).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_unionobject_c_union_hash_L46_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_self "unhashable_args")] h; let s_2 := defaultCEnv "PyObject_Hash" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "unhashable_args") "ob_item") (CVal.int 0))] s_1.2; (((h.fields o_self "unhashable_args")).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_unionobject_c_union_hash_L46_fn (fuel + 2)) [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_unionobject_c_union_hash_L46_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_Hash" [(h.fields o_self "hashable_args")] h; (((h.fields o_self "unhashable_args")).truthy = false → (callCFuncRet (c_Objects_unionobject_c_union_hash_L46_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_1.1)))

theorem c_Objects_unionobject_c_union_hash_L46_thm : c_Objects_unionobject_c_union_hash_L46_spec := by unfold c_Objects_unionobject_c_union_hash_L46_spec c_Objects_unionobject_c_union_hash_L46_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:208-229` (`unionbuilder_add_single`). -/
def c_Objects_unionobject_c_unionbuilder_add_single_L208_fn : CFunc :=
  { name := "unionbuilder_add_single"
    pyFile := "Objects/unionobject.c"
    lineStart := 208
    lineEnd := 229
    params := ["ub", "arg"]
    body := (.seq (.ifElse (.binop .eq (.var "arg") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "arg" (.unop .addr (.var "_PyNone_Type"))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "arg"), (.unop .addr (.var "_PyUnion_Type"))]) (.seq (.assignLocal "args" (.field (.var "arg") "args")) (.ret (.call "unionbuilder_add_tuple" [(.var "ub"), (.var "args")]))) .nop)) (.ifElse (.field (.var "ub") "is_checked") (.seq (.callAssign "type" "type_check" [(.var "arg"), (.str "Union[arg, ...]: each arg must be a type.")]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "unionbuilder_add_single_unchecked" [(.var "ub"), (.var "type")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "type")])) (.ret (.var "result")))))) (.ret (.call "unionbuilder_add_single_unchecked" [(.var "ub"), (.var "arg")])))) }

def c_Objects_unionobject_c_unionbuilder_add_single_L208_spec : Prop :=
  ∀ (h : CHeap) (o_ub : Nat) (o_arg : Nat),
    (let s_1 := defaultCEnv "type_check" [(evalUnOp .addr CVal.null), (CVal.str "Union[arg, ...]: each arg must be a type.")] h; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((h.fields o_ub "is_checked")).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "type_check" [(evalUnOp .addr CVal.null), (CVal.str "Union[arg, ...]: each arg must be a type.")] h; let s_2 := defaultCEnv "unionbuilder_add_single_unchecked" [(CVal.ptr o_ub), s_1.1] s_1.2; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((h.fields o_ub "is_checked")).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "unionbuilder_add_single_unchecked" [(CVal.ptr o_ub), (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((h.fields o_ub "is_checked")).truthy = false → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "unionbuilder_add_tuple" [(CVal.ptr o_ub), (s_1.2.fields o_arg "args")] s_1.2; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "type_check" [(CVal.ptr o_arg), (CVal.str "Union[arg, ...]: each arg must be a type.")] s_1.2; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((s_1.2.fields o_ub "is_checked")).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "type_check" [(CVal.ptr o_arg), (CVal.str "Union[arg, ...]: each arg must be a type.")] s_1.2; let s_3 := defaultCEnv "unionbuilder_add_single_unchecked" [(CVal.ptr o_ub), s_2.1] s_2.2; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((s_1.2.fields o_ub "is_checked")).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "unionbuilder_add_single_unchecked" [(CVal.ptr o_ub), (CVal.ptr o_arg)] s_1.2; (((evalBinOp .eq (CVal.ptr o_arg) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((s_1.2.fields o_ub "is_checked")).truthy = false → (callCFuncRet c_Objects_unionobject_c_unionbuilder_add_single_L208_fn [(CVal.ptr o_ub), (CVal.ptr o_arg)] h = s_2.1)))

theorem c_Objects_unionobject_c_unionbuilder_add_single_L208_thm : c_Objects_unionobject_c_unionbuilder_add_single_L208_spec := by unfold c_Objects_unionobject_c_unionbuilder_add_single_L208_spec c_Objects_unionobject_c_unionbuilder_add_single_L208_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:232-241` (`unionbuilder_add_tuple`). -/
def c_Objects_unionobject_c_unionbuilder_add_tuple_L232_fn (fuel : Nat) : CFunc :=
  { name := "unionbuilder_add_tuple"
    pyFile := "Objects/unionobject.c"
    lineStart := 232
    lineEnd := 241
    params := ["ub", "tuple"]
    body := (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "tuple")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.ifElse (.unop .not (.call "unionbuilder_add_single" [(.var "ub"), (.index (.field (.var "tuple") "ob_item") (.var "i"))])) (.ret (.int 0)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1)))) }

def c_Objects_unionobject_c_unionbuilder_add_tuple_L232_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ub : CVal) (o_tuple : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unionobject_c_unionbuilder_add_tuple_L232_fn (fuel + 2)) [a_ub, (CVal.ptr o_tuple)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] h; let s_2 := defaultCEnv "unionbuilder_add_single" [a_ub, (indexVal s_1.2 (s_1.2.fields o_tuple "ob_item") (CVal.int 0))] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Objects_unionobject_c_unionbuilder_add_tuple_L232_fn (fuel + 2)) [a_ub, (CVal.ptr o_tuple)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] h; let s_2 := defaultCEnv "unionbuilder_add_single" [a_ub, (indexVal s_1.2 (s_1.2.fields o_tuple "ob_item") (CVal.int 0))] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unionobject_c_unionbuilder_add_tuple_L232_fn (fuel + 2)) [a_ub, (CVal.ptr o_tuple)] h = (CVal.int 1))))

theorem c_Objects_unionobject_c_unionbuilder_add_tuple_L232_thm : c_Objects_unionobject_c_unionbuilder_add_tuple_L232_spec := by unfold c_Objects_unionobject_c_unionbuilder_add_tuple_L232_spec c_Objects_unionobject_c_unionbuilder_add_tuple_L232_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:244-255` (`is_unionable`). -/
def c_Objects_unionobject_c_is_unionable_L244_fn : CFunc :=
  { name := "is_unionable"
    pyFile := "Objects/unionobject.c"
    lineStart := 244
    lineEnd := 255
    params := ["obj"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.call "PyType_Check" [(.var "obj")])) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PySentinel_Type"))])) (.call "PyObject_TypeCheck" [(.var "obj"), (.unop .addr (.var "Py_GenericAliasType"))])) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "_PyUnion_Type"))])) (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "_PyTypeAlias_Type"))])) (.ret (.int 1)) .nop) (.ret (.int 0))) }

def c_Objects_unionobject_c_is_unionable_L244_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [a_obj] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_obj, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (evalUnOp .addr (CVal.opaque "Py_None" []))) s_1.1) s_2.1) s_3.1) s_4.1) s_5.1)).truthy = true → (callCFuncRet c_Objects_unionobject_c_is_unionable_L244_fn [a_obj] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_obj] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_obj, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (evalUnOp .addr (CVal.opaque "Py_None" []))) s_1.1) s_2.1) s_3.1) s_4.1) s_5.1)).truthy = false → (callCFuncRet c_Objects_unionobject_c_is_unionable_L244_fn [a_obj] h = (CVal.int 0))))

theorem c_Objects_unionobject_c_is_unionable_L244_thm : c_Objects_unionobject_c_is_unionable_L244_spec := by unfold c_Objects_unionobject_c_is_unionable_L244_spec c_Objects_unionobject_c_is_unionable_L244_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:258-277` (`_Py_union_type_or`). -/
def c_Objects_unionobject_c__Py_union_type_or_L258_fn : CFunc :=
  { name := "_Py_union_type_or"
    pyFile := "Objects/unionobject.c"
    lineStart := 258
    lineEnd := 277
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "is_unionable" [(.var "self")])) (.unop .not (.call "is_unionable" [(.var "other")]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.ifElse (.unop .not (.call "unionbuilder_init" [(.unop .addr (.var "ub")), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "unionbuilder_add_single" [(.unop .addr (.var "ub")), (.var "self")])) (.unop .not (.call "unionbuilder_add_single" [(.unop .addr (.var "ub")), (.var "other")]))) (.seq (.exprStmt (.call "unionbuilder_finalize" [(.unop .addr (.var "ub"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "new_union" "make_union" [(.unop .addr (.var "ub"))]) (.ret (.var "new_union")))))) }

def c_Objects_unionobject_c__Py_union_type_or_L258_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (let s_1 := defaultCEnv "is_unionable" [a_self] h; let s_2 := defaultCEnv "is_unionable" [a_other] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Objects_unionobject_c__Py_union_type_or_L258_fn [a_self, a_other] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "is_unionable" [a_self] h; let s_2 := defaultCEnv "is_unionable" [a_other] s_1.2; let s_3 := defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_unionobject_c__Py_union_type_or_L258_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "is_unionable" [a_self] h; let s_2 := defaultCEnv "is_unionable" [a_other] s_1.2; let s_3 := defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_self] s_3.2; let s_5 := defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_other] s_4.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .or (evalUnOp .not s_4.1) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet c_Objects_unionobject_c__Py_union_type_or_L258_fn [a_self, a_other] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "is_unionable" [a_self] h; let s_2 := defaultCEnv "is_unionable" [a_other] s_1.2; let s_3 := defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_self] s_3.2; let s_5 := defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_other] s_4.2; let s_6 := defaultCEnv "make_union" [(evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .or (evalUnOp .not s_4.1) (evalUnOp .not s_5.1))).truthy = false → (callCFuncRet c_Objects_unionobject_c__Py_union_type_or_L258_fn [a_self, a_other] h = s_6.1)))

theorem c_Objects_unionobject_c__Py_union_type_or_L258_thm : c_Objects_unionobject_c__Py_union_type_or_L258_spec := by unfold c_Objects_unionobject_c__Py_union_type_or_L258_spec c_Objects_unionobject_c__Py_union_type_or_L258_fn; c_wp_loop

/-- Mirror of `Objects/unionobject.c:342-357` (`union_getitem`). -/
def c_Objects_unionobject_c_union_getitem_L342_fn : CFunc :=
  { name := "union_getitem"
    pyFile := "Objects/unionobject.c"
    lineStart := 342
    lineEnd := 357
    params := ["self", "item"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.binop .lt (.call "union_init_parameters" [(.var "alias")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newargs" "_Py_subs_parameters" [(.var "self"), (.field (.var "alias") "args"), (.field (.var "alias") "parameters"), (.var "item")]) (.seq (.ifElse (.binop .eq (.var "newargs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "_Py_union_from_tuple" [(.var "newargs")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.ret (.var "res")))))))) }

def c_Objects_unionobject_c_union_getitem_L342_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_item : CVal),
    (let s_1 := defaultCEnv "union_init_parameters" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_getitem_L342_fn [(CVal.ptr o_self), a_item] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "union_init_parameters" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_subs_parameters" [(CVal.ptr o_self), (s_1.2.fields o_self "args"), (s_1.2.fields o_self "parameters"), a_item] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_getitem_L342_fn [(CVal.ptr o_self), a_item] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "union_init_parameters" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_subs_parameters" [(CVal.ptr o_self), (s_1.2.fields o_self "args"), (s_1.2.fields o_self "parameters"), a_item] s_1.2; let s_3 := defaultCEnv "_Py_union_from_tuple" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_union_getitem_L342_fn [(CVal.ptr o_self), a_item] h = s_3.1)))

theorem c_Objects_unionobject_c_union_getitem_L342_thm : c_Objects_unionobject_c_union_getitem_L342_spec := by unfold c_Objects_unionobject_c_union_getitem_L342_spec c_Objects_unionobject_c_union_getitem_L342_fn; c_wp_loop

/-- Mirror of `Python/jit_unwind.c:138-149` (`elfctx_append_string`). -/
def c_Python_jit_unwind_c_elfctx_append_string_L138_fn (fuel : Nat) : CFunc :=
  { name := "elfctx_append_string"
    pyFile := "Python/jit_unwind.c"
    lineStart := 138
    lineEnd := 149
    params := ["ctx", "str"]
    body := (.seq (.assignLocal "p" (.field (.var "ctx") "p")) (.seq (.assignLocal "ofs" (.binop .sub (.var "p") (.field (.var "ctx") "startp"))) (.seq (.seq (.exprStmt (.unop .deref (.var "str"))) (.whileLoop fuel (.unop .deref (.binop .add (.var "str") (.int 1))) (.exprStmt (.unop .deref (.var "str"))))) (.seq (.assignField (.var "ctx") "p" (.var "p")) (.ret (.var "ofs")))))) }

def c_Python_jit_unwind_c_elfctx_append_string_L138_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat) (a_str : CVal),
    (((evalUnOp .deref (evalBinOp .add a_str (CVal.int 1)))).truthy = false → ((callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_string_L138_fn (fuel + 2)) [(CVal.ptr o_ctx), a_str] h).fields o_ctx "p" = (h.fields o_ctx "p") ∧ (∀ f' : String, f' ≠ "p" → (callCFuncHeap (c_Python_jit_unwind_c_elfctx_append_string_L138_fn (fuel + 2)) [(CVal.ptr o_ctx), a_str] h).fields o_ctx f' = h.fields o_ctx f') ∧ callCFuncRet (c_Python_jit_unwind_c_elfctx_append_string_L138_fn (fuel + 2)) [(CVal.ptr o_ctx), a_str] h = (evalBinOp .sub (h.fields o_ctx "p") (h.fields o_ctx "startp"))))

theorem c_Python_jit_unwind_c_elfctx_append_string_L138_thm : c_Python_jit_unwind_c_elfctx_append_string_L138_spec := by unfold c_Python_jit_unwind_c_elfctx_append_string_L138_spec c_Python_jit_unwind_c_elfctx_append_string_L138_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:140-155` (`_Py_hashtable_get_entry_generic`). -/
def c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hashtable_get_entry_generic"
    pyFile := "Python/hashtable.c"
    lineStart := 140
    lineEnd := 155
    params := ["ht", "key"]
    body := (.seq (.callAssign "key_hash" "hash_func" [(.var "key")]) (.seq (.assignLocal "index" (.binop .band (.var "key_hash") (.binop .sub (.field (.var "ht") "nbuckets") (.int 1)))) (.seq (.assignLocal "entry" (.field (.unop .addr (.index (.field (.var "ht") "buckets") (.var "index"))) "head")) (.seq (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "entry") "key_hash") (.var "key_hash")) (.call "compare_func" [(.var "key"), (.field (.var "entry") "key")])) .nop .nop) (.assignLocal "entry" (.field (.var "entry") "next"))))) (.ret (.var "entry")))))) }

def c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ht : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "hash_func" [a_key] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ht "buckets") (evalBinOp .band s_1.1 (evalBinOp .sub (s_1.2.fields o_ht "nbuckets") (CVal.int 1))))) "head") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_fn (fuel + 2)) [(CVal.ptr o_ht), a_key] h = (CVal.int 0))))

theorem c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_thm : c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_spec := by unfold c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_spec c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:162-178` (`_Py_hashtable_get_entry_ptr`). -/
def c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hashtable_get_entry_ptr"
    pyFile := "Python/hashtable.c"
    lineStart := 162
    lineEnd := 178
    params := ["ht", "key"]
    body := (.seq (.callAssign "key_hash" "_Py_hashtable_hash_ptr" [(.var "key")]) (.seq (.assignLocal "index" (.binop .band (.var "key_hash") (.binop .sub (.field (.var "ht") "nbuckets") (.int 1)))) (.seq (.assignLocal "entry" (.field (.unop .addr (.index (.field (.var "ht") "buckets") (.var "index"))) "head")) (.seq (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "entry") "key") (.var "key")) .nop .nop) (.assignLocal "entry" (.field (.var "entry") "next"))))) (.ret (.var "entry")))))) }

def c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ht : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "_Py_hashtable_hash_ptr" [a_key] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ht "buckets") (evalBinOp .band s_1.1 (evalBinOp .sub (s_1.2.fields o_ht "nbuckets") (CVal.int 1))))) "head") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_fn (fuel + 2)) [(CVal.ptr o_ht), a_key] h = (CVal.int 0))))

theorem c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_thm : c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_spec := by unfold c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_spec c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:182-213` (`_Py_hashtable_steal`). -/
def c_Python_hashtable_c__Py_hashtable_steal_L182_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hashtable_steal"
    pyFile := "Python/hashtable.c"
    lineStart := 182
    lineEnd := 213
    params := ["ht", "key"]
    body := (.seq (.callAssign "key_hash" "hash_func" [(.var "key")]) (.seq (.assignLocal "index" (.binop .band (.var "key_hash") (.binop .sub (.field (.var "ht") "nbuckets") (.int 1)))) (.seq (.assignLocal "entry" (.field (.unop .addr (.index (.field (.var "ht") "buckets") (.var "index"))) "head")) (.seq (.assignLocal "previous" (.int 0)) (.seq (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "entry") "key_hash") (.var "key_hash")) (.call "compare_func" [(.var "key"), (.field (.var "entry") "key")])) .nop .nop) (.seq (.assignLocal "previous" (.var "entry")) (.assignLocal "entry" (.field (.var "entry") "next")))))) (.seq (.exprStmt (.call "_Py_slist_remove" [(.unop .addr (.index (.field (.var "ht") "buckets") (.var "index"))), (.var "previous"), (.var "entry")])) (.seq (.assignField (.var "ht") "nentries" (.binop .sub (.field (.var "ht") "nentries") (.int 1))) (.seq (.assignLocal "value" (.field (.var "entry") "value")) (.seq (.exprStmt (.call "free" [(.var "entry")])) (.seq (.ifElse (.binop .lt (.binop .div (.field (.var "ht") "nentries") (.field (.var "ht") "nbuckets")) (.opaque "float_0.10000000000000001" [])) (.exprStmt (.call "hashtable_rehash" [(.var "ht")])) .nop) (.ret (.var "value")))))))))))) }

def c_Python_hashtable_c__Py_hashtable_steal_L182_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ht : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "hash_func" [a_key] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ht "buckets") (evalBinOp .band s_1.1 (evalBinOp .sub (s_1.2.fields o_ht "nbuckets") (CVal.int 1))))) "head") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hashtable_c__Py_hashtable_steal_L182_fn (fuel + 2)) [(CVal.ptr o_ht), a_key] h = (CVal.int 0))))

theorem c_Python_hashtable_c__Py_hashtable_steal_L182_thm : c_Python_hashtable_c__Py_hashtable_steal_L182_spec := by unfold c_Python_hashtable_c__Py_hashtable_steal_L182_spec c_Python_hashtable_c__Py_hashtable_steal_L182_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:268-283` (`_Py_hashtable_foreach`). -/
def c_Python_hashtable_c__Py_hashtable_foreach_L268_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hashtable_foreach"
    pyFile := "Python/hashtable.c"
    lineStart := 268
    lineEnd := 283
    params := ["ht", "func", "user_data"]
    body := (.seq (.seq (.assignLocal "hv" (.int 0)) (.whileLoop fuel (.binop .lt (.var "hv") (.field (.var "ht") "nbuckets")) (.seq (.seq (.assignLocal "entry" (.field (.unop .addr (.index (.field (.var "ht") "buckets") (.var "hv"))) "head")) (.whileLoop fuel (.binop .ne (.var "entry") (.int 0)) (.seq (.callAssign "res" "func" [(.var "ht"), (.field (.var "entry") "key"), (.field (.var "entry") "value"), (.var "user_data")]) (.seq (.ifElse (.var "res") (.ret (.var "res")) .nop) (.assignLocal "entry" (.field (.var "entry") "next")))))) (.assignLocal "hv" (.binop .add (.var "hv") (.int 1)))))) (.ret (.int 0))) }

def c_Python_hashtable_c__Py_hashtable_foreach_L268_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ht : Nat) (a_func : CVal) (a_user_data : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_ht "nbuckets"))).truthy = false → (callCFuncRet (c_Python_hashtable_c__Py_hashtable_foreach_L268_fn (fuel + 2)) [(CVal.ptr o_ht), a_func, a_user_data] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_ht "nbuckets"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_ht "buckets") (CVal.int 0))) "head") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_ht "nbuckets"))).truthy = false → (callCFuncRet (c_Python_hashtable_c__Py_hashtable_foreach_L268_fn (fuel + 2)) [(CVal.ptr o_ht), a_func, a_user_data] h = (CVal.int 0)))

theorem c_Python_hashtable_c__Py_hashtable_foreach_L268_thm : c_Python_hashtable_c__Py_hashtable_foreach_L268_spec := by unfold c_Python_hashtable_c__Py_hashtable_foreach_L268_spec c_Python_hashtable_c__Py_hashtable_foreach_L268_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:287-319` (`hashtable_rehash`). -/
def c_Python_hashtable_c_hashtable_rehash_L287_fn (fuel : Nat) : CFunc :=
  { name := "hashtable_rehash"
    pyFile := "Python/hashtable.c"
    lineStart := 287
    lineEnd := 319
    params := ["ht"]
    body := (.seq (.callAssign "new_size" "round_size" [(.binop .div (.binop .mul (.field (.var "ht") "nentries") (.opaque "float_2" [])) (.binop .add (.opaque "float_0.10000000000000001" []) (.opaque "float_0.5" [])))]) (.seq (.ifElse (.binop .eq (.var "new_size") (.field (.var "ht") "nbuckets")) (.ret (.int 0)) .nop) (.seq (.assignLocal "buckets_size" (.binop .mul (.var "new_size") (.opaque "sizeof_" []))) (.seq (.callAssign "new_buckets" "malloc" [(.var "buckets_size")]) (.seq (.ifElse (.binop .eq (.var "new_buckets") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "memset" [(.var "new_buckets"), (.int 0), (.var "buckets_size")])) (.seq (.seq (.assignLocal "bucket" (.int 0)) (.whileLoop fuel (.binop .lt (.var "bucket") (.field (.var "ht") "nbuckets")) (.seq (.seq (.assignLocal "entry" (.field (.unop .addr (.index (.field (.var "ht") "buckets") (.var "bucket"))) "head")) (.whileLoop fuel (.binop .ne (.var "entry") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "hash_func" [(.field (.var "entry") "key")]) (.field (.var "entry") "key_hash"))])) (.seq (.assignLocal "next" (.field (.var "entry") "next")) (.seq (.assignLocal "entry_index" (.binop .band (.field (.var "entry") "key_hash") (.binop .sub (.var "new_size") (.int 1)))) (.seq (.exprStmt (.call "_Py_slist_prepend" [(.unop .addr (.index (.var "new_buckets") (.var "entry_index"))), (.var "entry")])) (.assignLocal "entry" (.var "next")))))))) (.assignLocal "bucket" (.binop .add (.var "bucket") (.int 1)))))) (.seq (.exprStmt (.call "free" [(.field (.var "ht") "buckets")])) (.seq (.assignField (.var "ht") "nbuckets" (.var "new_size")) (.seq (.assignField (.var "ht") "buckets" (.var "new_buckets")) (.ret (.int 0)))))))))))) }

def c_Python_hashtable_c_hashtable_rehash_L287_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ht : Nat),
    (let s_1 := defaultCEnv "round_size" [(evalBinOp .div (evalBinOp .mul (h.fields o_ht "nentries") (CVal.opaque "float_2" [])) (evalBinOp .add (CVal.opaque "float_0.10000000000000001" []) (CVal.opaque "float_0.5" [])))] h; (((evalBinOp .eq s_1.1 (s_1.2.fields o_ht "nbuckets"))).truthy = true → (callCFuncRet (c_Python_hashtable_c_hashtable_rehash_L287_fn (fuel + 2)) [(CVal.ptr o_ht)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "round_size" [(evalBinOp .div (evalBinOp .mul (h.fields o_ht "nentries") (CVal.opaque "float_2" [])) (evalBinOp .add (CVal.opaque "float_0.10000000000000001" []) (CVal.opaque "float_0.5" [])))] h; let s_2 := defaultCEnv "malloc" [(evalBinOp .mul s_1.1 (CVal.opaque "sizeof_" []))] s_1.2; (((evalBinOp .eq s_1.1 (s_1.2.fields o_ht "nbuckets"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hashtable_c_hashtable_rehash_L287_fn (fuel + 2)) [(CVal.ptr o_ht)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "round_size" [(evalBinOp .div (evalBinOp .mul (h.fields o_ht "nentries") (CVal.opaque "float_2" [])) (evalBinOp .add (CVal.opaque "float_0.10000000000000001" []) (CVal.opaque "float_0.5" [])))] h; let s_2 := defaultCEnv "malloc" [(evalBinOp .mul s_1.1 (CVal.opaque "sizeof_" []))] s_1.2; let s_3 := defaultCEnv "memset" [s_2.1, (CVal.int 0), (evalBinOp .mul s_1.1 (CVal.opaque "sizeof_" []))] s_2.2; (((evalBinOp .eq s_1.1 (s_1.2.fields o_ht "nbuckets"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_ht "nbuckets"))).truthy = false → (callCFuncRet (c_Python_hashtable_c_hashtable_rehash_L287_fn (fuel + 2)) [(CVal.ptr o_ht)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "round_size" [(evalBinOp .div (evalBinOp .mul (h.fields o_ht "nentries") (CVal.opaque "float_2" [])) (evalBinOp .add (CVal.opaque "float_0.10000000000000001" []) (CVal.opaque "float_0.5" [])))] h; let s_2 := defaultCEnv "malloc" [(evalBinOp .mul s_1.1 (CVal.opaque "sizeof_" []))] s_1.2; let s_3 := defaultCEnv "memset" [s_2.1, (CVal.int 0), (evalBinOp .mul s_1.1 (CVal.opaque "sizeof_" []))] s_2.2; (((evalBinOp .eq s_1.1 (s_1.2.fields o_ht "nbuckets"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_ht "nbuckets"))).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 (evalUnOp .addr (indexVal s_3.2 (s_3.2.fields o_ht "buckets") (CVal.int 0))) "head") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_3.2.fields o_ht "nbuckets"))).truthy = false → (callCFuncRet (c_Python_hashtable_c_hashtable_rehash_L287_fn (fuel + 2)) [(CVal.ptr o_ht)] h = (CVal.int 0))))

theorem c_Python_hashtable_c_hashtable_rehash_L287_thm : c_Python_hashtable_c_hashtable_rehash_L287_spec := by unfold c_Python_hashtable_c_hashtable_rehash_L287_spec c_Python_hashtable_c_hashtable_rehash_L287_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:392-407` (`_Py_hashtable_clear`). -/
def c_Python_hashtable_c__Py_hashtable_clear_L392_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hashtable_clear"
    pyFile := "Python/hashtable.c"
    lineStart := 392
    lineEnd := 407
    params := ["ht"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ht") "nbuckets")) (.seq (.seq (.assignLocal "entry" (.field (.unop .addr (.index (.field (.var "ht") "buckets") (.var "i"))) "head")) (.seq (.whileLoop fuel (.binop .ne (.var "entry") (.int 0)) (.seq (.assignLocal "next" (.field (.var "entry") "next")) (.seq (.exprStmt (.call "_Py_hashtable_destroy_entry" [(.var "ht"), (.var "entry")])) (.assignLocal "entry" (.var "next"))))) (.exprStmt (.call "_Py_slist_init" [(.unop .addr (.index (.field (.var "ht") "buckets") (.var "i")))])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "ht") "nentries" (.int 0)) (.exprStmt (.call "hashtable_rehash" [(.var "ht")])))) }

def c_Python_hashtable_c__Py_hashtable_clear_L392_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ht : Nat),
    (let s_1 := defaultCEnv "hashtable_rehash" [(CVal.ptr o_ht)] (h.setField o_ht "nentries" (CVal.int 0)); (((evalBinOp .lt (CVal.int 0) (h.fields o_ht "nbuckets"))).truthy = false → ((callCFuncHeap (c_Python_hashtable_c__Py_hashtable_clear_L392_fn (fuel + 2)) [(CVal.ptr o_ht)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_hashtable_c__Py_hashtable_clear_L392_fn (fuel + 2)) [(CVal.ptr o_ht)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_slist_init" [(evalUnOp .addr (indexVal h (h.fields o_ht "buckets") (CVal.int 0)))] h; let s_2 := defaultCEnv "hashtable_rehash" [(CVal.ptr o_ht)] (s_1.2.setField o_ht "nentries" (CVal.int 0)); (((evalBinOp .lt (CVal.int 0) (h.fields o_ht "nbuckets"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_ht "buckets") (CVal.int 0))) "head") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_1.2.fields o_ht "nbuckets"))).truthy = false → ((callCFuncHeap (c_Python_hashtable_c__Py_hashtable_clear_L392_fn (fuel + 2)) [(CVal.ptr o_ht)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_hashtable_c__Py_hashtable_clear_L392_fn (fuel + 2)) [(CVal.ptr o_ht)] h).exc = (s_2.2).exc)))

theorem c_Python_hashtable_c__Py_hashtable_clear_L392_thm : c_Python_hashtable_c__Py_hashtable_clear_L392_spec := by unfold c_Python_hashtable_c__Py_hashtable_clear_L392_spec c_Python_hashtable_c__Py_hashtable_clear_L392_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1469-1500` (`create_sentinel_wr`). -/
def c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn : CFunc :=
  { name := "create_sentinel_wr"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1469
    lineEnd := 1500
    params := ["self"]
    body := (.seq (.assignLocal "wr_callback_def" (.opaque "init_list" [(.str "clear_locals"), (.var "clear_locals"), (.int 8), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.callAssign "self_wr" "PyWeakref_NewRef" [(.var "self"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self_wr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "args" "_PyTuple_FromPairSteal" [(.var "self_wr"), (.call "_Py_NewRef" [(.field (.var "tstate") "threading_local_key")])]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "cb" "PyCMethod_New" [(.unop .addr (.var "wr_callback_def")), (.var "args"), (.int 0), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.seq (.ifElse (.binop .eq (.var "cb") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "wr" "PyWeakref_NewRef" [(.field (.var "tstate") "threading_local_sentinel"), (.var "cb")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cb")])) (.ret (.var "wr"))))))))))))) }

def c_Modules__threadmodule_c_create_sentinel_wr_L1469_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_self, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_self, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(fieldVal s_2.2 s_1.1 "threading_local_key")] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromPairSteal" [s_2.1, s_3.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_self, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(fieldVal s_2.2 s_1.1 "threading_local_key")] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromPairSteal" [s_2.1, s_3.1] s_3.2; let s_5 := defaultCEnv "PyCMethod_New" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.str "clear_locals"), CVal.null, (CVal.int 8), (CVal.opaque "ImplicitValueInitExpr" [])])), s_4.1, (CVal.int 0), (CVal.int 0)] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "PyWeakref_NewRef" [a_self, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(fieldVal s_2.2 s_1.1 "threading_local_key")] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromPairSteal" [s_2.1, s_3.1] s_3.2; let s_5 := defaultCEnv "PyCMethod_New" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.str "clear_locals"), CVal.null, (CVal.int 8), (CVal.opaque "ImplicitValueInitExpr" [])])), s_4.1, (CVal.int 0), (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [s_4.1] s_5.2; let s_7 := defaultCEnv "PyWeakref_NewRef" [(fieldVal s_6.2 s_1.1 "threading_local_sentinel"), s_5.1] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn [a_self] h = s_7.1)))

theorem c_Modules__threadmodule_c_create_sentinel_wr_L1469_thm : c_Modules__threadmodule_c_create_sentinel_wr_L1469_spec := by unfold c_Modules__threadmodule_c_create_sentinel_wr_L1469_spec c_Modules__threadmodule_c_create_sentinel_wr_L1469_fn; c_wp_loop

/-- Mirror of `Modules/_threadmodule.c:1607-1628` (`create_localdummies`). -/
def c_Modules__threadmodule_c_create_localdummies_L1607_fn : CFunc :=
  { name := "create_localdummies"
    pyFile := "Modules/_threadmodule.c"
    lineStart := 1607
    lineEnd := 1628
    params := ["state"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .ne (.field (.var "tstate") "threading_local_key") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "ld_type" (.field (.var "state") "local_dummy_type")) (.seq (.assignField (.var "tstate") "threading_local_key" (.call "tp_alloc" [(.var "ld_type"), (.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "tstate") "threading_local_key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "tstate") "threading_local_sentinel" (.call "tp_alloc" [(.var "ld_type"), (.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "tstate") "threading_local_sentinel") (.int 0)) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "tstate") "threading_local_key"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))))) }

def c_Modules__threadmodule_c_create_localdummies_L1607_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "threading_local_key") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_create_localdummies_L1607_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1) s_1.1 "threading_local_key") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_create_localdummies_L1607_fn [(CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1); (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1) s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "threading_local_sentinel" s_3.1) s_1.1 "threading_local_sentinel") (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal (setFieldVal s_3.2 s_1.1 "threading_local_sentinel" s_3.1) s_1.1 "threading_local_key"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__threadmodule_c_create_localdummies_L1607_fn [(CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1); (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1) s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "threading_local_sentinel" s_3.1) s_1.1 "threading_local_sentinel") (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal (setFieldVal s_3.2 s_1.1 "threading_local_sentinel" s_3.1) s_1.1 "threading_local_key"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_create_localdummies_L1607_fn [(CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "tp_alloc" [(s_1.2.fields o_state "local_dummy_type"), (CVal.int 0)] (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1); (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "threading_local_key" s_2.1) s_1.1 "threading_local_key") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "threading_local_sentinel" s_3.1) s_1.1 "threading_local_sentinel") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__threadmodule_c_create_localdummies_L1607_fn [(CVal.ptr o_state)] h = (CVal.int 0))))

theorem c_Modules__threadmodule_c_create_localdummies_L1607_thm : c_Modules__threadmodule_c_create_localdummies_L1607_spec := by unfold c_Modules__threadmodule_c_create_localdummies_L1607_spec c_Modules__threadmodule_c_create_localdummies_L1607_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/unicode_format.h:214-238` (`_FieldNameIterator_attr`). -/
def c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_fn (fuel : Nat) : CFunc :=
  { name := "_FieldNameIterator_attr"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 214
    lineEnd := 238
    params := ["self", "name"]
    body := (.seq (.exprStmt (.opaque "CXXDependentScopeMemberExpr" [])) (.seq (.exprStmt (.opaque "CXXDependentScopeMemberExpr" [])) (.seq (.whileLoop fuel (.binop .lt (.opaque "CXXDependentScopeMemberExpr" []) (.opaque "CXXDependentScopeMemberExpr" [])) (.switch (.opaque "RecoveryExpr" []) [(91, .nop)] .nop)) (.seq (.exprStmt (.opaque "CXXDependentScopeMemberExpr" [])) (.ret (.int 1)))))) }

def c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_name : CVal),
    (((evalBinOp .lt (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.opaque "CXXDependentScopeMemberExpr" []))).truthy = false → (callCFuncRet (c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_fn (fuel + 2)) [a_self, a_name] h = (CVal.int 1)))

theorem c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_thm : c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_spec := by unfold c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_spec c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/unicode_format.h:241-271` (`_FieldNameIterator_item`). -/
def c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_fn (fuel : Nat) : CFunc :=
  { name := "_FieldNameIterator_item"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 241
    lineEnd := 271
    params := ["self", "name"]
    body := (.seq (.assignLocal "bracket_seen" (.int 0)) (.seq (.exprStmt (.opaque "CXXDependentScopeMemberExpr" [])) (.seq (.exprStmt (.opaque "CXXDependentScopeMemberExpr" [])) (.seq (.whileLoop fuel (.binop .lt (.opaque "CXXDependentScopeMemberExpr" []) (.opaque "CXXDependentScopeMemberExpr" [])) (.switch (.opaque "RecoveryExpr" []) [(93, (.assignLocal "bracket_seen" (.int 1)))] .nop)) (.seq (.ifElse (.unop .not (.var "bracket_seen")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.binop .sub (.opaque "CXXDependentScopeMemberExpr" []) (.int 1))) (.ret (.int 1)))))))) }

def c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_name : CVal),
    (((evalBinOp .lt (CVal.opaque "CXXDependentScopeMemberExpr" []) (CVal.opaque "CXXDependentScopeMemberExpr" []))).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_fn (fuel + 2)) [a_self, a_name] h = (CVal.int 0)))

theorem c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_thm : c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_spec := by unfold c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_spec c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/unicode_format.h:1240-1284` (`formatter_field_name_split`). -/
def c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn : CFunc :=
  { name := "formatter_field_name_split"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 1240
    lineEnd := 1284
    params := ["Py_UNUSED", "self"]
    body := (.seq (.ifElse (.unop .not (.call "PyUnicode_Check" [(.opaque "RecoveryExpr" [])])) (.ret (.int 0)) .nop) (.seq (.callAssign "it" "PyObject_New" [(.opaque "RecoveryExpr" []), (.unop .addr (.opaque "RecoveryExpr" []))]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_NewRef" [(.opaque "RecoveryExpr" [])])) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.seq (.ifElse (.opaque "RecoveryExpr" []) .nop .nop) (.exprStmt (.call "Py_XDECREF" [(.var "it")])))))))) }

def c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_spec : Prop :=
  ∀ (h : CHeap) (a_Py_UNUSED : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "PyUnicode_Check" [(CVal.opaque "RecoveryExpr" [])] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn [a_Py_UNUSED, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Check" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "PyObject_New" [(CVal.opaque "RecoveryExpr" []), (evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn [a_Py_UNUSED, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Check" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "PyObject_New" [(CVal.opaque "RecoveryExpr" []), (evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; let s_3 := defaultCEnv "Py_NewRef" [(CVal.opaque "RecoveryExpr" [])] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn [a_Py_UNUSED, a_self] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn [a_Py_UNUSED, a_self] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Check" [(CVal.opaque "RecoveryExpr" [])] h; let s_2 := defaultCEnv "PyObject_New" [(CVal.opaque "RecoveryExpr" []), (evalUnOp .addr (CVal.opaque "RecoveryExpr" []))] s_1.2; let s_3 := defaultCEnv "Py_NewRef" [(CVal.opaque "RecoveryExpr" [])] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn [a_Py_UNUSED, a_self] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn [a_Py_UNUSED, a_self] h).exc = (s_4.2).exc)))

theorem c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_thm : c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_spec := by unfold c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_spec c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_fn; c_wp_loop

/-- Mirror of `Python/hashtable.c:108-117` (`round_size`). -/
def c_Python_hashtable_c_round_size_L108_fn (fuel : Nat) : CFunc :=
  { name := "round_size"
    pyFile := "Python/hashtable.c"
    lineStart := 108
    lineEnd := 117
    params := ["s"]
    body := (.seq (.ifElse (.binop .lt (.var "s") (.int 16)) (.ret (.int 16)) .nop) (.seq (.assignLocal "i" (.int 1)) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "s")) (.assignLocal "i" (.binop .shl (.var "i") (.int 1)))) (.ret (.var "i"))))) }

def c_Python_hashtable_c_round_size_L108_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal),
    (((evalBinOp .lt a_s (CVal.int 16))).truthy = true → (callCFuncRet (c_Python_hashtable_c_round_size_L108_fn (fuel + 2)) [a_s] h = (CVal.int 16))) ∧
    (((evalBinOp .lt a_s (CVal.int 16))).truthy = false → ((evalBinOp .lt (CVal.int 1) a_s)).truthy = false → (callCFuncRet (c_Python_hashtable_c_round_size_L108_fn (fuel + 2)) [a_s] h = (CVal.int 1))) ∧
    (((evalBinOp .lt a_s (CVal.int 16))).truthy = false → ((evalBinOp .lt (CVal.int 1) a_s)).truthy = true → ((evalBinOp .lt (evalBinOp .shl (CVal.int 1) (CVal.int 1)) a_s)).truthy = false → (callCFuncRet (c_Python_hashtable_c_round_size_L108_fn (fuel + 2)) [a_s] h = (evalBinOp .shl (CVal.int 1) (CVal.int 1))))

theorem c_Python_hashtable_c_round_size_L108_thm : c_Python_hashtable_c_round_size_L108_spec := by unfold c_Python_hashtable_c_round_size_L108_spec c_Python_hashtable_c_round_size_L108_fn; c_wp_loop

/-- Mirror of `Python/jit.c:66-80` (`address_in_executor_array`). -/
def c_Python_jit_c_address_in_executor_array_L66_fn (fuel : Nat) : CFunc :=
  { name := "address_in_executor_array"
    pyFile := "Python/jit.c"
    lineStart := 66
    lineEnd := 80
    params := ["ptrs", "count", "addr"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.assignLocal "exec" (.index (.var "ptrs") (.var "i"))) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "exec") "jit_code") (.int 0)) (.binop .eq (.field (.var "exec") "jit_size") (.int 0))) .nop .nop) (.seq (.assignLocal "start" (.field (.var "exec") "jit_code")) (.seq (.assignLocal "end" (.binop .add (.var "start") (.field (.var "exec") "jit_size"))) (.ifElse (.binop .and (.binop .ge (.var "addr") (.var "start")) (.binop .lt (.var "addr") (.var "end"))) (.ret (.int 1)) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_jit_c_address_in_executor_array_L66_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ptrs : Nat) (a_count : CVal) (a_addr : CVal),
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = false → (callCFuncRet (c_Python_jit_c_address_in_executor_array_L66_fn (fuel + 2)) [(CVal.ptr o_ptrs), a_count, a_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = true → ((evalBinOp .or (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_code") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_size") (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .ge a_addr (fieldVal h (h.arr o_ptrs 0) "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (fieldVal h (h.arr o_ptrs 0) "jit_code") (fieldVal h (h.arr o_ptrs 0) "jit_size"))))).truthy = true → (callCFuncRet (c_Python_jit_c_address_in_executor_array_L66_fn (fuel + 2)) [(CVal.ptr o_ptrs), a_count, a_addr] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = true → ((evalBinOp .or (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_code") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_size") (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .ge a_addr (fieldVal h (h.arr o_ptrs 0) "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (fieldVal h (h.arr o_ptrs 0) "jit_code") (fieldVal h (h.arr o_ptrs 0) "jit_size"))))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_count)).truthy = false → (callCFuncRet (c_Python_jit_c_address_in_executor_array_L66_fn (fuel + 2)) [(CVal.ptr o_ptrs), a_count, a_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = true → ((evalBinOp .or (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_code") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_size") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ge a_addr (fieldVal h (h.arr o_ptrs 0) "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (fieldVal h (h.arr o_ptrs 0) "jit_code") (fieldVal h (h.arr o_ptrs 0) "jit_size"))))).truthy = true → (callCFuncRet (c_Python_jit_c_address_in_executor_array_L66_fn (fuel + 2)) [(CVal.ptr o_ptrs), a_count, a_addr] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = true → ((evalBinOp .or (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_code") (CVal.int 0)) (evalBinOp .eq (fieldVal h (h.arr o_ptrs 0) "jit_size") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ge a_addr (fieldVal h (h.arr o_ptrs 0) "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (fieldVal h (h.arr o_ptrs 0) "jit_code") (fieldVal h (h.arr o_ptrs 0) "jit_size"))))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_count)).truthy = false → (callCFuncRet (c_Python_jit_c_address_in_executor_array_L66_fn (fuel + 2)) [(CVal.ptr o_ptrs), a_count, a_addr] h = (CVal.int 0)))

theorem c_Python_jit_c_address_in_executor_array_L66_thm : c_Python_jit_c_address_in_executor_array_L66_spec := by unfold c_Python_jit_c_address_in_executor_array_L66_spec c_Python_jit_c_address_in_executor_array_L66_fn; c_wp_loop

/-- Mirror of `Python/jit.c:83-99` (`address_in_executor_list`). -/
def c_Python_jit_c_address_in_executor_list_L83_fn (fuel : Nat) : CFunc :=
  { name := "address_in_executor_list"
    pyFile := "Python/jit.c"
    lineStart := 83
    lineEnd := 99
    params := ["head", "addr"]
    body := (.seq (.seq (.assignLocal "exec" (.var "head")) (.whileLoop fuel (.binop .ne (.var "exec") (.int 0)) (.seq (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "exec") "jit_code") (.int 0)) (.binop .eq (.field (.var "exec") "jit_size") (.int 0))) .nop .nop) (.seq (.assignLocal "start" (.field (.var "exec") "jit_code")) (.seq (.assignLocal "end" (.binop .add (.var "start") (.field (.var "exec") "jit_size"))) (.ifElse (.binop .and (.binop .ge (.var "addr") (.var "start")) (.binop .lt (.var "addr") (.var "end"))) (.ret (.int 1)) .nop)))) (.assignLocal "exec" (.field (.field (.field (.var "exec") "vm_data") "links") "next"))))) (.ret (.int 0))) }

def c_Python_jit_c_address_in_executor_list_L83_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_head : Nat) (a_addr : CVal),
    (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_jit_c_address_in_executor_list_L83_fn (fuel + 2)) [(CVal.ptr o_head), a_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.fields o_head "jit_code") (CVal.int 0)) (evalBinOp .eq (h.fields o_head "jit_size") (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .ge a_addr (h.fields o_head "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (h.fields o_head "jit_code") (h.fields o_head "jit_size"))))).truthy = true → (callCFuncRet (c_Python_jit_c_address_in_executor_list_L83_fn (fuel + 2)) [(CVal.ptr o_head), a_addr] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.fields o_head "jit_code") (CVal.int 0)) (evalBinOp .eq (h.fields o_head "jit_size") (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .ge a_addr (h.fields o_head "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (h.fields o_head "jit_code") (h.fields o_head "jit_size"))))).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_head "vm_data") "links") "next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_jit_c_address_in_executor_list_L83_fn (fuel + 2)) [(CVal.ptr o_head), a_addr] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.fields o_head "jit_code") (CVal.int 0)) (evalBinOp .eq (h.fields o_head "jit_size") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ge a_addr (h.fields o_head "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (h.fields o_head "jit_code") (h.fields o_head "jit_size"))))).truthy = true → (callCFuncRet (c_Python_jit_c_address_in_executor_list_L83_fn (fuel + 2)) [(CVal.ptr o_head), a_addr] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (CVal.ptr o_head) (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.fields o_head "jit_code") (CVal.int 0)) (evalBinOp .eq (h.fields o_head "jit_size") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ge a_addr (h.fields o_head "jit_code")) (evalBinOp .lt a_addr (evalBinOp .add (h.fields o_head "jit_code") (h.fields o_head "jit_size"))))).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_head "vm_data") "links") "next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_jit_c_address_in_executor_list_L83_fn (fuel + 2)) [(CVal.ptr o_head), a_addr] h = (CVal.int 0)))

theorem c_Python_jit_c_address_in_executor_list_L83_thm : c_Python_jit_c_address_in_executor_list_L83_spec := by unfold c_Python_jit_c_address_in_executor_list_L83_spec c_Python_jit_c_address_in_executor_list_L83_fn; c_wp_loop

/-- Mirror of `Python/jit.c:117-143` (`jit_alloc`). -/
def c_Python_jit_c_jit_alloc_L117_fn : CFunc :=
  { name := "jit_alloc"
    pyFile := "Python/jit.c"
    lineStart := 117
    lineEnd := 143
    params := ["size"]
    body := (.seq (.ifElse (.binop .gt (.var "size") (.binop .sub (.binop .shl (.int 1) (.int 20)) (.int 1))) (.seq (.exprStmt (.call "jit_error" [(.str "code too big; refactor bytecodes.c to keep uop size down, or reduce maximum trac")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "flags" (.binop .bor (.int 32) (.int 2))) (.seq (.assignLocal "prot" (.binop .bor (.int 1) (.int 2))) (.seq (.callAssign "memory" "mmap" [(.int 0), (.var "size"), (.var "prot"), (.var "flags"), (.unop .neg (.int 1)), (.int 0)]) (.seq (.assignLocal "failed" (.binop .eq (.var "memory") (.unop .neg (.int 1)))) (.seq (.ifElse (.unop .not (.var "failed")) (.exprStmt (.call "_PyAnnotateMemoryMap" [(.var "memory"), (.var "size"), (.str "cpython:jit")])) .nop) (.seq (.ifElse (.var "failed") (.seq (.exprStmt (.call "jit_error" [(.str "unable to allocate memory")])) (.ret (.int 0))) .nop) (.ret (.var "memory"))))))))))) }

def c_Python_jit_c_jit_alloc_L117_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    (((evalBinOp .gt a_size (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 20)) (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_jit_c_jit_alloc_L117_fn [a_size] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "mmap" [(CVal.int 0), a_size, (evalBinOp .bor (CVal.int 1) (CVal.int 2)), (evalBinOp .bor (CVal.int 32) (CVal.int 2)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] h; (((evalBinOp .gt a_size (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 20)) (CVal.int 1)))).truthy = false → ((evalUnOp .not (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_jit_c_jit_alloc_L117_fn [a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "mmap" [(CVal.int 0), a_size, (evalBinOp .bor (CVal.int 1) (CVal.int 2)), (evalBinOp .bor (CVal.int 32) (CVal.int 2)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] h; (((evalBinOp .gt a_size (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 20)) (CVal.int 1)))).truthy = false → ((evalUnOp .not (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_jit_c_jit_alloc_L117_fn [a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "mmap" [(CVal.int 0), a_size, (evalBinOp .bor (CVal.int 1) (CVal.int 2)), (evalBinOp .bor (CVal.int 32) (CVal.int 2)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] h; (((evalBinOp .gt a_size (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 20)) (CVal.int 1)))).truthy = false → ((evalUnOp .not (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_jit_c_jit_alloc_L117_fn [a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "mmap" [(CVal.int 0), a_size, (evalBinOp .bor (CVal.int 1) (CVal.int 2)), (evalBinOp .bor (CVal.int 32) (CVal.int 2)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] h; (((evalBinOp .gt a_size (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 20)) (CVal.int 1)))).truthy = false → ((evalUnOp .not (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_jit_c_jit_alloc_L117_fn [a_size] h = s_1.1)))

theorem c_Python_jit_c_jit_alloc_L117_thm : c_Python_jit_c_jit_alloc_L117_spec := by unfold c_Python_jit_c_jit_alloc_L117_spec c_Python_jit_c_jit_alloc_L117_fn; c_wp_loop

/-- Mirror of `Python/jit.c:146-161` (`jit_free`). -/
def c_Python_jit_c_jit_free_L146_fn : CFunc :=
  { name := "jit_free"
    pyFile := "Python/jit.c"
    lineStart := 146
    lineEnd := 161
    params := ["memory", "size"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "failed" "munmap" [(.var "memory"), (.var "size")]) (.seq (.ifElse (.var "failed") (.seq (.exprStmt (.call "jit_error" [(.str "unable to free memory")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.callAssign "s" "_PyThreadState_GetStatsFast" []) (.ifElse (.binop .ne (.var "s") (.int 0)) (.assignField (.field (.var "s") "optimization_stats") "jit_freed_memory_size" (.binop .add (.field (.field (.var "s") "optimization_stats") "jit_freed_memory_size") (.var "size"))) .nop)) (.ret (.int 0))))))) }

def c_Python_jit_c_jit_free_L146_spec : Prop :=
  ∀ (h : CHeap) (a_memory : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "munmap" [a_memory, a_size] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_jit_c_jit_free_L146_fn [a_memory, a_size] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "munmap" [a_memory, a_size] h; let s_2 := defaultCEnv "_PyThreadState_GetStatsFast" [] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_jit_c_jit_free_L146_fn [a_memory, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "munmap" [a_memory, a_size] h; let s_2 := defaultCEnv "_PyThreadState_GetStatsFast" [] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_jit_c_jit_free_L146_fn [a_memory, a_size] h = (CVal.int 0))))

theorem c_Python_jit_c_jit_free_L146_thm : c_Python_jit_c_jit_free_L146_spec := by unfold c_Python_jit_c_jit_free_L146_spec c_Python_jit_c_jit_free_L146_fn; c_wp_loop

/-- Mirror of `Python/jit.c:273-288` (`get_symbol_slot`). -/
def c_Python_jit_c_get_symbol_slot_L273_fn (fuel : Nat) : CFunc :=
  { name := "get_symbol_slot"
    pyFile := "Python/jit.c"
    lineStart := 273
    lineEnd := 288
    params := ["ordinal", "state", "size"]
    body := (.seq (.assignLocal "symbol_mask" (.binop .shl (.int 1) (.binop .mod (.var "ordinal") (.int 32)))) (.seq (.assignLocal "state_mask" (.index (.field (.var "state") "mask") (.binop .div (.var "ordinal") (.int 32)))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "index" "_Py_popcount32" [(.binop .band (.var "state_mask") (.binop .sub (.var "symbol_mask") (.int 1)))]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.var "ordinal") (.int 32))) (.seq (.assignLocal "index" (.binop .add (.var "index") (.call "_Py_popcount32" [(.index (.field (.var "state") "mask") (.var "i"))]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "slot" (.binop .add (.field (.var "state") "mem") (.binop .mul (.var "index") (.var "size")))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "slot"))))))))) }

def c_Python_jit_c_get_symbol_slot_L273_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ordinal : CVal) (o_state : Nat) (a_size : CVal),
    (let s_1 := defaultCEnv "_Py_popcount32" [(evalBinOp .band (indexVal h (h.fields o_state "mask") (evalBinOp .div a_ordinal (CVal.int 32))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (evalBinOp .mod a_ordinal (CVal.int 32))) (CVal.int 1)))] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div a_ordinal (CVal.int 32)))).truthy = false → (callCFuncRet (c_Python_jit_c_get_symbol_slot_L273_fn (fuel + 2)) [a_ordinal, (CVal.ptr o_state), a_size] h = (evalBinOp .add (s_1.2.fields o_state "mem") (evalBinOp .mul s_1.1 a_size))))) ∧
    (let s_1 := defaultCEnv "_Py_popcount32" [(evalBinOp .band (indexVal h (h.fields o_state "mask") (evalBinOp .div a_ordinal (CVal.int 32))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (evalBinOp .mod a_ordinal (CVal.int 32))) (CVal.int 1)))] h; let s_2 := defaultCEnv "_Py_popcount32" [(indexVal s_1.2 (s_1.2.fields o_state "mask") (CVal.int 0))] s_1.2; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div a_ordinal (CVal.int 32)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div a_ordinal (CVal.int 32)))).truthy = false → (callCFuncRet (c_Python_jit_c_get_symbol_slot_L273_fn (fuel + 2)) [a_ordinal, (CVal.ptr o_state), a_size] h = (evalBinOp .add (s_2.2.fields o_state "mem") (evalBinOp .mul (evalBinOp .add s_1.1 s_2.1) a_size)))))

theorem c_Python_jit_c_get_symbol_slot_L273_thm : c_Python_jit_c_get_symbol_slot_L273_spec := by unfold c_Python_jit_c_get_symbol_slot_L273_spec c_Python_jit_c_get_symbol_slot_L273_fn; c_wp_loop

/-- Mirror of `Python/jit.c:572-600` (`patch_aarch64_trampoline`). -/
def c_Python_jit_c_patch_aarch64_trampoline_L572_fn : CFunc :=
  { name := "patch_aarch64_trampoline"
    pyFile := "Python/jit.c"
    lineStart := 572
    lineEnd := 600
    params := ["location", "ordinal", "state"]
    body := (.seq (.assignLocal "range" (.binop .sub (.var "value") (.var "location"))) (.seq (.ifElse (.binop .and (.binop .ge (.var "range") (.unop .neg (.binop .shl (.int 1) (.int 27)))) (.binop .lt (.var "range") (.binop .shl (.int 1) (.int 27)))) (.seq (.exprStmt (.call "patch_aarch64_26r" [(.var "location"), (.var "value")])) (.ret .void)) .nop) (.seq (.callAssign "p" "get_symbol_slot" [(.var "ordinal"), (.unop .addr (.field (.var "state") "trampolines")), (.int 0)]) (.seq (.assignIndex (.var "p") (.int 0) (.int 1476395080)) (.seq (.assignIndex (.var "p") (.int 1) (.int 3592356096)) (.seq (.assignIndex (.var "p") (.int 2) (.binop .band (.var "value") (.int 4294967295))) (.seq (.assignIndex (.var "p") (.int 3) (.binop .shr (.var "value") (.int 32))) (.exprStmt (.call "patch_aarch64_26r" [(.var "location"), (.var "p")]))))))))) }

def c_Python_jit_c_patch_aarch64_trampoline_L572_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_ordinal : CVal) (o_state : Nat),
    (((evalBinOp .and (evalBinOp .ge (evalBinOp .sub CVal.null a_location) (evalUnOp .neg (evalBinOp .shl (CVal.int 1) (CVal.int 27)))) (evalBinOp .lt (evalBinOp .sub CVal.null a_location) (evalBinOp .shl (CVal.int 1) (CVal.int 27))))).truthy = true → (callCFuncRet c_Python_jit_c_patch_aarch64_trampoline_L572_fn [a_location, a_ordinal, (CVal.ptr o_state)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "trampolines")), (CVal.int 0)] h; let s_2 := defaultCEnv "patch_aarch64_26r" [a_location, s_1.1] (setIndexVal (setIndexVal (setIndexVal (setIndexVal s_1.2 s_1.1 (CVal.int 0) (CVal.int 1476395080)) s_1.1 (CVal.int 1) (CVal.int 3592356096)) s_1.1 (CVal.int 2) (evalBinOp .band CVal.null (CVal.int 4294967295))) s_1.1 (CVal.int 3) (evalBinOp .shr CVal.null (CVal.int 32))); (((evalBinOp .and (evalBinOp .ge (evalBinOp .sub CVal.null a_location) (evalUnOp .neg (evalBinOp .shl (CVal.int 1) (CVal.int 27)))) (evalBinOp .lt (evalBinOp .sub CVal.null a_location) (evalBinOp .shl (CVal.int 1) (CVal.int 27))))).truthy = false → ((callCFuncHeap c_Python_jit_c_patch_aarch64_trampoline_L572_fn [a_location, a_ordinal, (CVal.ptr o_state)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_jit_c_patch_aarch64_trampoline_L572_fn [a_location, a_ordinal, (CVal.ptr o_state)] h).exc = (s_2.2).exc)))

theorem c_Python_jit_c_patch_aarch64_trampoline_L572_thm : c_Python_jit_c_patch_aarch64_trampoline_L572_spec := by unfold c_Python_jit_c_patch_aarch64_trampoline_L572_spec c_Python_jit_c_patch_aarch64_trampoline_L572_fn; c_wp_loop

/-- Mirror of `Python/jit.c:604-631` (`patch_x86_64_trampoline`). -/
def c_Python_jit_c_patch_x86_64_trampoline_L604_fn : CFunc :=
  { name := "patch_x86_64_trampoline"
    pyFile := "Python/jit.c"
    lineStart := 604
    lineEnd := 631
    params := ["location", "ordinal", "state"]
    body := (.seq (.assignLocal "range" (.binop .sub (.binop .sub (.var "value") (.int 4)) (.var "location"))) (.seq (.ifElse (.binop .and (.binop .ge (.var "range") (.unop .neg (.binop .shl (.int 1) (.int 31)))) (.binop .lt (.var "range") (.binop .shl (.int 1) (.int 31)))) (.seq (.exprStmt (.call "patch_32r" [(.var "location"), (.binop .sub (.var "value") (.int 4))])) (.ret .void)) .nop) (.seq (.callAssign "trampoline" "get_symbol_slot" [(.var "ordinal"), (.unop .addr (.field (.var "state") "trampolines")), (.int 0)]) (.seq (.assignIndex (.var "trampoline") (.int 0) (.int 255)) (.seq (.assignIndex (.var "trampoline") (.int 1) (.int 37)) (.seq (.exprStmt (.call "memset" [(.binop .add (.var "trampoline") (.int 2)), (.int 0), (.int 4)])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "trampoline") (.int 6)), (.unop .addr (.var "value")), (.int 8)])) (.exprStmt (.call "patch_32r" [(.var "location"), (.binop .sub (.var "trampoline") (.int 4))]))))))))) }

def c_Python_jit_c_patch_x86_64_trampoline_L604_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_ordinal : CVal) (o_state : Nat),
    (((evalBinOp .and (evalBinOp .ge (evalBinOp .sub (evalBinOp .sub CVal.null (CVal.int 4)) a_location) (evalUnOp .neg (evalBinOp .shl (CVal.int 1) (CVal.int 31)))) (evalBinOp .lt (evalBinOp .sub (evalBinOp .sub CVal.null (CVal.int 4)) a_location) (evalBinOp .shl (CVal.int 1) (CVal.int 31))))).truthy = true → (callCFuncRet c_Python_jit_c_patch_x86_64_trampoline_L604_fn [a_location, a_ordinal, (CVal.ptr o_state)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "trampolines")), (CVal.int 0)] h; let s_2 := defaultCEnv "memset" [(evalBinOp .add s_1.1 (CVal.int 2)), (CVal.int 0), (CVal.int 4)] (setIndexVal (setIndexVal s_1.2 s_1.1 (CVal.int 0) (CVal.int 255)) s_1.1 (CVal.int 1) (CVal.int 37)); let s_3 := defaultCEnv "memcpy" [(evalBinOp .add s_1.1 (CVal.int 6)), (evalUnOp .addr CVal.null), (CVal.int 8)] s_2.2; let s_4 := defaultCEnv "patch_32r" [a_location, (evalBinOp .sub s_1.1 (CVal.int 4))] s_3.2; (((evalBinOp .and (evalBinOp .ge (evalBinOp .sub (evalBinOp .sub CVal.null (CVal.int 4)) a_location) (evalUnOp .neg (evalBinOp .shl (CVal.int 1) (CVal.int 31)))) (evalBinOp .lt (evalBinOp .sub (evalBinOp .sub CVal.null (CVal.int 4)) a_location) (evalBinOp .shl (CVal.int 1) (CVal.int 31))))).truthy = false → ((callCFuncHeap c_Python_jit_c_patch_x86_64_trampoline_L604_fn [a_location, a_ordinal, (CVal.ptr o_state)] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_jit_c_patch_x86_64_trampoline_L604_fn [a_location, a_ordinal, (CVal.ptr o_state)] h).exc = (s_4.2).exc)))

theorem c_Python_jit_c_patch_x86_64_trampoline_L604_thm : c_Python_jit_c_patch_x86_64_trampoline_L604_spec := by unfold c_Python_jit_c_patch_x86_64_trampoline_L604_spec c_Python_jit_c_patch_x86_64_trampoline_L604_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:31-50` (`call_profile_func`). -/
def c_Python_legacy_tracing_c_call_profile_func_L31_fn : CFunc :=
  { name := "call_profile_func"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 31
    lineEnd := 50
    params := ["self", "arg"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.field (.var "tstate") "c_profilefunc") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.callAssign "frame" "PyEval_GetFrame" []) (.seq (.ifElse (.binop .eq (.var "frame") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Missing frame when calling profile function.")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "frame")])) (.seq (.callAssign "err" "c_profilefunc" [(.field (.var "tstate") "c_profileobj"), (.var "frame"), (.field (.var "self") "event"), (.var "arg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "frame")])) (.seq (.ifElse (.var "err") (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))))) }

def c_Python_legacy_tracing_c_call_profile_func_L31_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_arg : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "c_profilefunc") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_call_profile_func_L31_fn [(CVal.ptr o_self), a_arg] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyEval_GetFrame" [] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "c_profilefunc") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_legacy_tracing_c_call_profile_func_L31_fn [(CVal.ptr o_self), a_arg] h).exc.isSome = true ∧ callCFuncRet c_Python_legacy_tracing_c_call_profile_func_L31_fn [(CVal.ptr o_self), a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyEval_GetFrame" [] s_1.2; let s_3 := defaultCEnv "__cwp_Py_INCREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "c_profilefunc" [(fieldVal s_3.2 s_1.1 "c_profileobj"), s_2.1, (s_3.2.fields o_self "event"), a_arg] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "c_profilefunc") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_call_profile_func_L31_fn [(CVal.ptr o_self), a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyEval_GetFrame" [] s_1.2; let s_3 := defaultCEnv "__cwp_Py_INCREF" [s_2.1] s_2.2; let s_4 := defaultCEnv "c_profilefunc" [(fieldVal s_3.2 s_1.1 "c_profileobj"), s_2.1, (s_3.2.fields o_self "event"), a_arg] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "c_profilefunc") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_call_profile_func_L31_fn [(CVal.ptr o_self), a_arg] h = (CVal.opaque "Py_None" []))))

theorem c_Python_legacy_tracing_c_call_profile_func_L31_thm : c_Python_legacy_tracing_c_call_profile_func_L31_spec := by unfold c_Python_legacy_tracing_c_call_profile_func_L31_spec c_Python_legacy_tracing_c_call_profile_func_L31_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:423-438` (`set_callbacks`). -/
def c_Python_legacy_tracing_c_set_callbacks_L423_fn : CFunc :=
  { name := "set_callbacks"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 423
    lineEnd := 438
    params := ["tool", "vectorcall", "legacy_event", "event1", "event2"]
    body := (.seq (.callAssign "callback" "_PyObject_New" [(.unop .addr (.var "_PyLegacyEventHandler_Type"))]) (.seq (.ifElse (.binop .eq (.var "callback") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "callback") "vectorcall" (.var "vectorcall")) (.seq (.assignField (.var "callback") "event" (.var "legacy_event")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.call "_PyMonitoring_RegisterCallback" [(.var "tool"), (.var "event1"), (.var "callback")])])) (.seq (.ifElse (.binop .ge (.var "event2") (.int 0)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.call "_PyMonitoring_RegisterCallback" [(.var "tool"), (.var "event2"), (.var "callback")])])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "callback")])) (.ret (.int 0))))))))) }

def c_Python_legacy_tracing_c_set_callbacks_L423_spec : Prop :=
  ∀ (h : CHeap) (a_tool : CVal) (a_vectorcall : CVal) (a_legacy_event : CVal) (a_event1 : CVal) (a_event2 : CVal),
    (let s_1 := defaultCEnv "_PyObject_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_callbacks_L423_fn [a_tool, a_vectorcall, a_legacy_event, a_event1, a_event2] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge a_event2 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_callbacks_L423_fn [a_tool, a_vectorcall, a_legacy_event, a_event1, a_event2] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ge a_event2 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_set_callbacks_L423_fn [a_tool, a_vectorcall, a_legacy_event, a_event1, a_event2] h = (CVal.int 0))))

theorem c_Python_legacy_tracing_c_set_callbacks_L423_thm : c_Python_legacy_tracing_c_set_callbacks_L423_spec := by unfold c_Python_legacy_tracing_c_set_callbacks_L423_spec c_Python_legacy_tracing_c_set_callbacks_L423_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:525-550` (`_PyEval_SetProfile`). -/
def c_Python_legacy_tracing_c__PyEval_SetProfile_L525_fn : CFunc :=
  { name := "_PyEval_SetProfile"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 525
    lineEnd := 550
    params := ["tstate", "func", "arg"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_tstate_valid" [(.var "tstate")])])) (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.callAssign "current_tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "current_tstate"), (.str "sys.setprofile"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.ifElse (.binop .lt (.call "_PyOnceFlag_CallOnce" [(.unop .addr (.field (.var "interp") "sys_profile_once_flag")), (.var "setup_profile_callbacks"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "old_profileobj" "swap_profile_func_arg" [(.var "tstate"), (.var "func"), (.var "arg")]) (.seq (.callAssign "ret" "set_monitoring_profile_events" [(.var "interp")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_profileobj")])) (.ret (.var "ret"))))))))))))) }

def c_Python_legacy_tracing_c__PyEval_SetProfile_L525_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_func : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "is_tstate_valid" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PySys_Audit" [s_3.1, (CVal.str "sys.setprofile"), (CVal.int 0)] s_3.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c__PyEval_SetProfile_L525_fn [(CVal.ptr o_tstate), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "is_tstate_valid" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PySys_Audit" [s_3.1, (CVal.str "sys.setprofile"), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (fieldVal s_4.2 (s_4.2.fields o_tstate "interp") "sys_profile_once_flag")), CVal.null, (CVal.int 0)] s_4.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c__PyEval_SetProfile_L525_fn [(CVal.ptr o_tstate), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "is_tstate_valid" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PySys_Audit" [s_3.1, (CVal.str "sys.setprofile"), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (fieldVal s_4.2 (s_4.2.fields o_tstate "interp") "sys_profile_once_flag")), CVal.null, (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "_PyEval_StopTheWorld" [(s_4.2.fields o_tstate "interp")] s_5.2; let s_7 := defaultCEnv "swap_profile_func_arg" [(CVal.ptr o_tstate), a_func, a_arg] s_6.2; let s_8 := defaultCEnv "set_monitoring_profile_events" [(s_4.2.fields o_tstate "interp")] s_7.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_legacy_tracing_c__PyEval_SetProfile_L525_fn [(CVal.ptr o_tstate), a_func, a_arg] h = s_8.1)))

theorem c_Python_legacy_tracing_c__PyEval_SetProfile_L525_thm : c_Python_legacy_tracing_c__PyEval_SetProfile_L525_spec := by unfold c_Python_legacy_tracing_c__PyEval_SetProfile_L525_spec c_Python_legacy_tracing_c__PyEval_SetProfile_L525_fn; c_wp_loop

/-- Mirror of `Modules/_localemodule.c:195-203` (`is_all_ascii`). -/
def c_Modules__localemodule_c_is_all_ascii_L195_fn (fuel : Nat) : CFunc :=
  { name := "is_all_ascii"
    pyFile := "Modules/_localemodule.c"
    lineStart := 195
    lineEnd := 203
    params := ["str"]
    body := (.seq (.seq .nop (.whileLoop fuel (.unop .deref (.var "str")) (.seq (.ifElse (.binop .gt (.unop .deref (.var "str")) (.int 127)) (.ret (.int 0)) .nop) (.assignLocal "str" (.binop .add (.var "str") (.int 1)))))) (.ret (.int 1))) }

def c_Modules__localemodule_c_is_all_ascii_L195_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_str : CVal),
    (((evalUnOp .deref a_str)).truthy = false → (callCFuncRet (c_Modules__localemodule_c_is_all_ascii_L195_fn (fuel + 2)) [a_str] h = (CVal.int 1))) ∧
    (((evalUnOp .deref a_str)).truthy = true → ((evalBinOp .gt (evalUnOp .deref a_str) (CVal.int 127))).truthy = true → (callCFuncRet (c_Modules__localemodule_c_is_all_ascii_L195_fn (fuel + 2)) [a_str] h = (CVal.int 0))) ∧
    (((evalUnOp .deref a_str)).truthy = true → ((evalBinOp .gt (evalUnOp .deref a_str) (CVal.int 127))).truthy = false → ((evalUnOp .deref (evalBinOp .add a_str (CVal.int 1)))).truthy = false → (callCFuncRet (c_Modules__localemodule_c_is_all_ascii_L195_fn (fuel + 2)) [a_str] h = (CVal.int 1)))

theorem c_Modules__localemodule_c_is_all_ascii_L195_thm : c_Modules__localemodule_c_is_all_ascii_L195_spec := by unfold c_Modules__localemodule_c_is_all_ascii_L195_spec c_Modules__localemodule_c_is_all_ascii_L195_fn; c_wp_loop

/-- Mirror of `Modules/_localemodule.c:678-702` (`change_locale`). -/
def c_Modules__localemodule_c_change_locale_L678_fn : CFunc :=
  { name := "change_locale"
    pyFile := "Modules/_localemodule.c"
    lineStart := 678
    lineEnd := 702
    params := ["category", "oldloc"]
    body := (.seq (.exprStmt (.call "setlocale" [(.int 0), (.int 0)])) (.seq (.ifElse (.unop .not (.unop .deref (.var "oldloc"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "failed to get LC_CTYPE locale")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "_PyMem_Strdup" [(.unop .deref (.var "oldloc"))])) (.seq (.ifElse (.unop .not (.unop .deref (.var "oldloc"))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "loc" "setlocale" [(.var "category"), (.int 0)]) (.seq (.ifElse (.binop .or (.binop .eq (.var "loc") (.int 0)) (.binop .eq (.call "strcmp" [(.var "loc"), (.unop .deref (.var "oldloc"))]) (.int 0))) (.seq (.exprStmt (.call "PyMem_Free" [(.unop .deref (.var "oldloc"))])) (.seq (.exprStmt (.int 0)) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "setlocale" [(.int 0), (.var "loc")])) (.ret (.int 1))))))))) }

def c_Modules__localemodule_c_change_locale_L678_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_oldloc : CVal),
    (((evalUnOp .not (evalUnOp .deref a_oldloc))).truthy = true → ((callCFuncHeap c_Modules__localemodule_c_change_locale_L678_fn [a_category, a_oldloc] h).exc.isSome = true ∧ callCFuncRet c_Modules__localemodule_c_change_locale_L678_fn [a_category, a_oldloc] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "setlocale" [(CVal.int 0), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMem_Strdup" [(evalUnOp .deref a_oldloc)] s_1.2; let s_3 := defaultCEnv "setlocale" [a_category, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "strcmp" [s_3.1, (evalUnOp .deref a_oldloc)] s_3.2; (((evalUnOp .not (evalUnOp .deref a_oldloc))).truthy = false → ((evalUnOp .not (evalUnOp .deref a_oldloc))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__localemodule_c_change_locale_L678_fn [a_category, a_oldloc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "setlocale" [(CVal.int 0), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMem_Strdup" [(evalUnOp .deref a_oldloc)] s_1.2; let s_3 := defaultCEnv "setlocale" [a_category, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "strcmp" [s_3.1, (evalUnOp .deref a_oldloc)] s_3.2; (((evalUnOp .not (evalUnOp .deref a_oldloc))).truthy = false → ((evalUnOp .not (evalUnOp .deref a_oldloc))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq s_4.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__localemodule_c_change_locale_L678_fn [a_category, a_oldloc] h = (CVal.int 1))))

theorem c_Modules__localemodule_c_change_locale_L678_thm : c_Modules__localemodule_c_change_locale_L678_spec := by unfold c_Modules__localemodule_c_change_locale_L678_spec c_Modules__localemodule_c_change_locale_L678_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-ctypes-ctypes-test-c-integrate-L684"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["integrate"]
    statement := "integrate satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:684-690"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c_integrate_L684_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c_integrate_L684_thm },
  { id := "c-wp-Modules-threadmodule-c-add-to-shutdown-handles-L194"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["add_to_shutdown_handles"]
    statement := "add_to_shutdown_handles satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_threadmodule.c:194-199"
    status := .proven
    prop := ``c_Modules__threadmodule_c_add_to_shutdown_handles_L194_spec
    thm := some ``c_Modules__threadmodule_c_add_to_shutdown_handles_L194_thm },
  { id := "c-wp-Modules-threadmodule-c-clear-shutdown-handles-L202"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["clear_shutdown_handles"]
    statement := "clear_shutdown_handles satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_threadmodule.c:202-210"
    status := .proven
    prop := ``c_Modules__threadmodule_c_clear_shutdown_handles_L202_spec
    thm := some ``c_Modules__threadmodule_c_clear_shutdown_handles_L202_thm },
  { id := "c-wp-Modules-threadmodule-c-remove-from-shutdown-handles-L213"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["remove_from_shutdown_handles"]
    statement := "remove_from_shutdown_handles satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_threadmodule.c:213-220"
    status := .proven
    prop := ``c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_spec
    thm := some ``c_Modules__threadmodule_c_remove_from_shutdown_handles_L213_thm },
  { id := "c-wp-Objects-unionobject-c-union-hash-L46"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_hash"]
    statement := "union_hash satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/unionobject.c:46-68"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_hash_L46_spec
    thm := some ``c_Objects_unionobject_c_union_hash_L46_thm },
  { id := "c-wp-Objects-unionobject-c-unionbuilder-add-single-L208"
    pyFile := "Objects/unionobject.c"
    pyFns := ["unionbuilder_add_single"]
    statement := "unionbuilder_add_single satisfies exact postconditions on all 7 branch path(s)"
    source := "Objects/unionobject.c:208-229"
    status := .proven
    prop := ``c_Objects_unionobject_c_unionbuilder_add_single_L208_spec
    thm := some ``c_Objects_unionobject_c_unionbuilder_add_single_L208_thm },
  { id := "c-wp-Objects-unionobject-c-unionbuilder-add-tuple-L232"
    pyFile := "Objects/unionobject.c"
    pyFns := ["unionbuilder_add_tuple"]
    statement := "unionbuilder_add_tuple satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/unionobject.c:232-241"
    status := .proven
    prop := ``c_Objects_unionobject_c_unionbuilder_add_tuple_L232_spec
    thm := some ``c_Objects_unionobject_c_unionbuilder_add_tuple_L232_thm },
  { id := "c-wp-Objects-unionobject-c-is-unionable-L244"
    pyFile := "Objects/unionobject.c"
    pyFns := ["is_unionable"]
    statement := "is_unionable satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unionobject.c:244-255"
    status := .proven
    prop := ``c_Objects_unionobject_c_is_unionable_L244_spec
    thm := some ``c_Objects_unionobject_c_is_unionable_L244_thm },
  { id := "c-wp-Objects-unionobject-c-Py-union-type-or-L258"
    pyFile := "Objects/unionobject.c"
    pyFns := ["_Py_union_type_or"]
    statement := "_Py_union_type_or satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unionobject.c:258-277"
    status := .proven
    prop := ``c_Objects_unionobject_c__Py_union_type_or_L258_spec
    thm := some ``c_Objects_unionobject_c__Py_union_type_or_L258_thm },
  { id := "c-wp-Objects-unionobject-c-union-getitem-L342"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_getitem"]
    statement := "union_getitem satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unionobject.c:342-357"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_getitem_L342_spec
    thm := some ``c_Objects_unionobject_c_union_getitem_L342_thm },
  { id := "c-wp-Python-jit-unwind-c-elfctx-append-string-L138"
    pyFile := "Python/jit_unwind.c"
    pyFns := ["elfctx_append_string"]
    statement := "elfctx_append_string satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/jit_unwind.c:138-149"
    status := .proven
    prop := ``c_Python_jit_unwind_c_elfctx_append_string_L138_spec
    thm := some ``c_Python_jit_unwind_c_elfctx_append_string_L138_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-get-entry-generic-L140"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_get_entry_generic"]
    statement := "_Py_hashtable_get_entry_generic satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/hashtable.c:140-155"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_get_entry_generic_L140_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-get-entry-ptr-L162"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_get_entry_ptr"]
    statement := "_Py_hashtable_get_entry_ptr satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/hashtable.c:162-178"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_get_entry_ptr_L162_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-steal-L182"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_steal"]
    statement := "_Py_hashtable_steal satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/hashtable.c:182-213"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_steal_L182_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_steal_L182_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-foreach-L268"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_foreach"]
    statement := "_Py_hashtable_foreach satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/hashtable.c:268-283"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_foreach_L268_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_foreach_L268_thm },
  { id := "c-wp-Python-hashtable-c-hashtable-rehash-L287"
    pyFile := "Python/hashtable.c"
    pyFns := ["hashtable_rehash"]
    statement := "hashtable_rehash satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/hashtable.c:287-319"
    status := .proven
    prop := ``c_Python_hashtable_c_hashtable_rehash_L287_spec
    thm := some ``c_Python_hashtable_c_hashtable_rehash_L287_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-clear-L392"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_clear"]
    statement := "_Py_hashtable_clear satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/hashtable.c:392-407"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_clear_L392_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_clear_L392_thm },
  { id := "c-wp-Modules-threadmodule-c-create-sentinel-wr-L1469"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["create_sentinel_wr"]
    statement := "create_sentinel_wr satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_threadmodule.c:1469-1500"
    status := .proven
    prop := ``c_Modules__threadmodule_c_create_sentinel_wr_L1469_spec
    thm := some ``c_Modules__threadmodule_c_create_sentinel_wr_L1469_thm },
  { id := "c-wp-Modules-threadmodule-c-create-localdummies-L1607"
    pyFile := "Modules/_threadmodule.c"
    pyFns := ["create_localdummies"]
    statement := "create_localdummies satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_threadmodule.c:1607-1628"
    status := .proven
    prop := ``c_Modules__threadmodule_c_create_localdummies_L1607_spec
    thm := some ``c_Modules__threadmodule_c_create_localdummies_L1607_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-FieldNameIterator-attr-L214"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["_FieldNameIterator_attr"]
    statement := "_FieldNameIterator_attr satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/stringlib/unicode_format.h:214-238"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_spec
    thm := some ``c_Objects_stringlib_unicode_format_h__FieldNameIterator_attr_L214_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-FieldNameIterator-item-L241"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["_FieldNameIterator_item"]
    statement := "_FieldNameIterator_item satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/stringlib/unicode_format.h:241-271"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_spec
    thm := some ``c_Objects_stringlib_unicode_format_h__FieldNameIterator_item_L241_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-formatter-field-name-split-L1240"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["formatter_field_name_split"]
    statement := "formatter_field_name_split satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:1240-1284"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_formatter_field_name_split_L1240_thm },
  { id := "c-wp-Python-hashtable-c-round-size-L108"
    pyFile := "Python/hashtable.c"
    pyFns := ["round_size"]
    statement := "round_size satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/hashtable.c:108-117"
    status := .proven
    prop := ``c_Python_hashtable_c_round_size_L108_spec
    thm := some ``c_Python_hashtable_c_round_size_L108_thm },
  { id := "c-wp-Python-jit-c-address-in-executor-array-L66"
    pyFile := "Python/jit.c"
    pyFns := ["address_in_executor_array"]
    statement := "address_in_executor_array satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/jit.c:66-80"
    status := .proven
    prop := ``c_Python_jit_c_address_in_executor_array_L66_spec
    thm := some ``c_Python_jit_c_address_in_executor_array_L66_thm },
  { id := "c-wp-Python-jit-c-address-in-executor-list-L83"
    pyFile := "Python/jit.c"
    pyFns := ["address_in_executor_list"]
    statement := "address_in_executor_list satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/jit.c:83-99"
    status := .proven
    prop := ``c_Python_jit_c_address_in_executor_list_L83_spec
    thm := some ``c_Python_jit_c_address_in_executor_list_L83_thm },
  { id := "c-wp-Python-jit-c-jit-alloc-L117"
    pyFile := "Python/jit.c"
    pyFns := ["jit_alloc"]
    statement := "jit_alloc satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/jit.c:117-143"
    status := .proven
    prop := ``c_Python_jit_c_jit_alloc_L117_spec
    thm := some ``c_Python_jit_c_jit_alloc_L117_thm },
  { id := "c-wp-Python-jit-c-jit-free-L146"
    pyFile := "Python/jit.c"
    pyFns := ["jit_free"]
    statement := "jit_free satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/jit.c:146-161"
    status := .proven
    prop := ``c_Python_jit_c_jit_free_L146_spec
    thm := some ``c_Python_jit_c_jit_free_L146_thm },
  { id := "c-wp-Python-jit-c-get-symbol-slot-L273"
    pyFile := "Python/jit.c"
    pyFns := ["get_symbol_slot"]
    statement := "get_symbol_slot satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/jit.c:273-288"
    status := .proven
    prop := ``c_Python_jit_c_get_symbol_slot_L273_spec
    thm := some ``c_Python_jit_c_get_symbol_slot_L273_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-trampoline-L572"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_trampoline"]
    statement := "patch_aarch64_trampoline satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit.c:572-600"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_trampoline_L572_spec
    thm := some ``c_Python_jit_c_patch_aarch64_trampoline_L572_thm },
  { id := "c-wp-Python-jit-c-patch-x86-64-trampoline-L604"
    pyFile := "Python/jit.c"
    pyFns := ["patch_x86_64_trampoline"]
    statement := "patch_x86_64_trampoline satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit.c:604-631"
    status := .proven
    prop := ``c_Python_jit_c_patch_x86_64_trampoline_L604_spec
    thm := some ``c_Python_jit_c_patch_x86_64_trampoline_L604_thm },
  { id := "c-wp-Python-legacy-tracing-c-call-profile-func-L31"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["call_profile_func"]
    statement := "call_profile_func satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/legacy_tracing.c:31-50"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_call_profile_func_L31_spec
    thm := some ``c_Python_legacy_tracing_c_call_profile_func_L31_thm },
  { id := "c-wp-Python-legacy-tracing-c-set-callbacks-L423"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["set_callbacks"]
    statement := "set_callbacks satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/legacy_tracing.c:423-438"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_set_callbacks_L423_spec
    thm := some ``c_Python_legacy_tracing_c_set_callbacks_L423_thm },
  { id := "c-wp-Python-legacy-tracing-c-PyEval-SetProfile-L525"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["_PyEval_SetProfile"]
    statement := "_PyEval_SetProfile satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/legacy_tracing.c:525-550"
    status := .proven
    prop := ``c_Python_legacy_tracing_c__PyEval_SetProfile_L525_spec
    thm := some ``c_Python_legacy_tracing_c__PyEval_SetProfile_L525_thm },
  { id := "c-wp-Modules-localemodule-c-is-all-ascii-L195"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["is_all_ascii"]
    statement := "is_all_ascii satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_localemodule.c:195-203"
    status := .proven
    prop := ``c_Modules__localemodule_c_is_all_ascii_L195_spec
    thm := some ``c_Modules__localemodule_c_is_all_ascii_L195_thm },
  { id := "c-wp-Modules-localemodule-c-change-locale-L678"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["change_locale"]
    statement := "change_locale satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_localemodule.c:678-702"
    status := .proven
    prop := ``c_Modules__localemodule_c_change_locale_L678_spec
    thm := some ``c_Modules__localemodule_c_change_locale_L678_thm }
]

end PyLean.CWP.CWave27f
