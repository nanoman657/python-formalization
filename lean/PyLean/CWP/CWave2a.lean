import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave2a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_typingmodule.c:31-35` (`_typing__idfunc`). -/
def c_Modules__typingmodule_c__typing__idfunc_L31_fn : CFunc :=
  { name := "_typing__idfunc"
    pyFile := "Modules/_typingmodule.c"
    lineStart := 31
    lineEnd := 35
    params := ["module", "x"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.var "x")])) }

def c_Modules__typingmodule_c__typing__idfunc_L31_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_x : Nat),
    callCFuncRet c_Modules__typingmodule_c__typing__idfunc_L31_fn [a_module, (.ptr o_x)] h = (.ptr o_x)

theorem c_Modules__typingmodule_c__typing__idfunc_L31_thm : c_Modules__typingmodule_c__typing__idfunc_L31_spec := by unfold c_Modules__typingmodule_c__typing__idfunc_L31_spec c_Modules__typingmodule_c__typing__idfunc_L31_fn; c_wp

/-- Mirror of `Python/_contextvars.c:16-20` (`_contextvars_copy_context_impl`). -/
def c_Python__contextvars_c__contextvars_copy_context_impl_L16_fn : CFunc :=
  { name := "_contextvars_copy_context_impl"
    pyFile := "Python/_contextvars.c"
    lineStart := 16
    lineEnd := 20
    params := ["module"]
    body := (.ret (.call "PyContext_CopyCurrent" [])) }

def c_Python__contextvars_c__contextvars_copy_context_impl_L16_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python__contextvars_c__contextvars_copy_context_impl_L16_fn [a_module] h = (defaultCEnv "PyContext_CopyCurrent" [] h).1

theorem c_Python__contextvars_c__contextvars_copy_context_impl_L16_thm : c_Python__contextvars_c__contextvars_copy_context_impl_L16_spec := by unfold c_Python__contextvars_c__contextvars_copy_context_impl_L16_spec c_Python__contextvars_c__contextvars_copy_context_impl_L16_fn; c_wp

/-- Mirror of `Python/gc_gil.c:12-15` (`_PyGC_ClearAllFreeLists`). -/
def c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_fn : CFunc :=
  { name := "_PyGC_ClearAllFreeLists"
    pyFile := "Python/gc_gil.c"
    lineStart := 12
    lineEnd := 15
    params := ["interp"]
    body := (.exprStmt (.call "_PyObject_ClearFreeLists" [(.unop .addr (.field (.field (.var "interp") "object_state") "freelists")), (.int 0)])) }

def c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "_PyObject_ClearFreeLists" [(evalUnOp .addr (match (h.fields o_interp "object_state") with | CVal.ptr o => h.fields o "freelists" | v => CVal.opaque "field:freelists" [v])), (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "_PyObject_ClearFreeLists" [(evalUnOp .addr (match (h.fields o_interp "object_state") with | CVal.ptr o => h.fields o "freelists" | v => CVal.opaque "field:freelists" [v])), (.int 0)] h).2).exc

theorem c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_thm : c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_spec := by unfold c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_spec c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_fn; c_wp

/-- Mirror of `Python/pyfpe.c:15-18` (`PyFPE_dummy`). -/
def c_Python_pyfpe_c_PyFPE_dummy_L15_fn : CFunc :=
  { name := "PyFPE_dummy"
    pyFile := "Python/pyfpe.c"
    lineStart := 15
    lineEnd := 18
    params := ["dummy"]
    body := (.ret (.opaque "float_1" [])) }

def c_Python_pyfpe_c_PyFPE_dummy_L15_spec : Prop :=
  ∀ (h : CHeap) (a_dummy : CVal),
    callCFuncRet c_Python_pyfpe_c_PyFPE_dummy_L15_fn [a_dummy] h = (.opaque "float_1" [])

theorem c_Python_pyfpe_c_PyFPE_dummy_L15_thm : c_Python_pyfpe_c_PyFPE_dummy_L15_spec := by unfold c_Python_pyfpe_c_PyFPE_dummy_L15_spec c_Python_pyfpe_c_PyFPE_dummy_L15_fn; c_wp

/-- Mirror of `Modules/_collectionsmodule.c:2046-2051` (`dequeiter_len`). -/
def c_Modules__collectionsmodule_c_dequeiter_len_L2046_fn : CFunc :=
  { name := "dequeiter_len"
    pyFile := "Modules/_collectionsmodule.c"
    lineStart := 2046
    lineEnd := 2051
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "it" (.var "op")) (.seq (.assignLocal "len" (.field (.var "it") "counter")) (.ret (.call "PyLong_FromSsize_t" [(.var "len")])))) }

def c_Modules__collectionsmodule_c_dequeiter_len_L2046_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    callCFuncRet c_Modules__collectionsmodule_c_dequeiter_len_L2046_fn [(.ptr o_op), a__unused_dummy] h = (defaultCEnv "PyLong_FromSsize_t" [(h.fields o_op "counter")] h).1

theorem c_Modules__collectionsmodule_c_dequeiter_len_L2046_thm : c_Modules__collectionsmodule_c_dequeiter_len_L2046_spec := by unfold c_Modules__collectionsmodule_c_dequeiter_len_L2046_spec c_Modules__collectionsmodule_c_dequeiter_len_L2046_fn; c_wp

/-- Mirror of `Modules/_io/bytesio.c:1134-1141` (`bytesio_sizeof`). -/
def c_Modules__io_bytesio_c_bytesio_sizeof_L1134_fn : CFunc :=
  { name := "bytesio_sizeof"
    pyFile := "Modules/_io/bytesio.c"
    lineStart := 1134
    lineEnd := 1141
    params := ["op", "_unused_dummy"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "op")])) (.seq (.callAssign "ret" "bytesio_sizeof_lock_held" [(.var "op")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "ret"))))) }

def c_Modules__io_bytesio_c_bytesio_sizeof_L1134_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_dummy : CVal),
    callCFuncRet c_Modules__io_bytesio_c_bytesio_sizeof_L1134_fn [a_op, a__unused_dummy] h = (defaultCEnv "bytesio_sizeof_lock_held" [a_op] h).1

theorem c_Modules__io_bytesio_c_bytesio_sizeof_L1134_thm : c_Modules__io_bytesio_c_bytesio_sizeof_L1134_spec := by unfold c_Modules__io_bytesio_c_bytesio_sizeof_L1134_spec c_Modules__io_bytesio_c_bytesio_sizeof_L1134_fn; c_wp

/-- Mirror of `Modules/_sqlite/prepare_protocol.c:34-37` (`pysqlite_prepare_protocol_init`). -/
def c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_fn : CFunc :=
  { name := "pysqlite_prepare_protocol_init"
    pyFile := "Modules/_sqlite/prepare_protocol.c"
    lineStart := 34
    lineEnd := 37
    params := ["self", "args", "kwargs"]
    body := (.ret (.int 0)) }

def c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwargs : CVal),
    callCFuncRet c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_fn [a_self, a_args, a_kwargs] h = (.int 0)

theorem c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_thm : c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_spec := by unfold c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_spec c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_fn; c_wp

/-- Mirror of `Modules/_sqlite/prepare_protocol.c:67-76` (`pysqlite_prepare_protocol_setup_types`). -/
def c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_fn : CFunc :=
  { name := "pysqlite_prepare_protocol_setup_types"
    pyFile := "Modules/_sqlite/prepare_protocol.c"
    lineStart := 67
    lineEnd := 76
    params := ["module"]
    body := (.seq (.callAssign "type" "PyType_FromModuleAndSpec" [(.var "module"), (.unop .addr (.var "type_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "PrepareProtocolType" (.var "type")) (.ret (.int 0)))))) }

def c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_fn [a_module] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_fn [a_module] h = (.int 0)))

theorem c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_thm : c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_spec := by unfold c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_spec c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_fn; c_wp

/-- Mirror of `Modules/getpath_noop.c:8-11` (`_PyConfig_InitPathConfig`). -/
def c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_fn : CFunc :=
  { name := "_PyConfig_InitPathConfig"
    pyFile := "Modules/getpath_noop.c"
    lineStart := 8
    lineEnd := 11
    params := ["config", "compute_path_config"]
    body := (.ret (.call "PyStatus_Error" [(.str "path configuration is unsupported")])) }

def c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal) (a_compute_path_config : CVal),
    callCFuncRet c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_fn [a_config, a_compute_path_config] h = (defaultCEnv "PyStatus_Error" [(.str "path configuration is unsupported")] h).1

theorem c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_thm : c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_spec := by unfold c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_spec c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_fn; c_wp

/-- Mirror of `Modules/getpath_noop.c:16-21` (`_Py_Get_Getpath_CodeObject`). -/
def c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_fn : CFunc :=
  { name := "_Py_Get_Getpath_CodeObject"
    pyFile := "Modules/getpath_noop.c"
    lineStart := 16
    lineEnd := 21
    params := []
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "path configuration is unsupported")])) (.ret (.int 0))) }

def c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_fn [] h).exc.isSome = true ∧
    callCFuncRet c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_fn [] h = (.int 0)

theorem c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_thm : c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_spec := by unfold c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_spec c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_fn; c_wp

/-- Mirror of `Objects/rangeobject.c:406-416` (`range_item`). -/
def c_Objects_rangeobject_c_range_item_L406_fn : CFunc :=
  { name := "range_item"
    pyFile := "Objects/rangeobject.c"
    lineStart := 406
    lineEnd := 416
    params := ["op", "i"]
    body := (.seq (.assignLocal "r" (.var "op")) (.seq (.callAssign "arg" "PyLong_FromSsize_t" [(.var "i")]) (.seq (.ifElse (.unop .not (.var "arg")) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "compute_range_item" [(.var "r"), (.var "arg")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "arg")])) (.ret (.var "res"))))))) }

def c_Objects_rangeobject_c_range_item_L406_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_i : CVal),
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i] h).1)).truthy = true → (callCFuncRet c_Objects_rangeobject_c_range_item_L406_fn [a_op, a_i] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i] h).1)).truthy = false → (callCFuncRet c_Objects_rangeobject_c_range_item_L406_fn [a_op, a_i] h = (defaultCEnv "compute_range_item" [a_op, (defaultCEnv "PyLong_FromSsize_t" [a_i] h).1] (defaultCEnv "PyLong_FromSsize_t" [a_i] h).2).1))

theorem c_Objects_rangeobject_c_range_item_L406_thm : c_Objects_rangeobject_c_range_item_L406_spec := by unfold c_Objects_rangeobject_c_range_item_L406_spec c_Objects_rangeobject_c_range_item_L406_fn; c_wp

/-- Mirror of `Objects/rangeobject.c:699-717` (`range_repr`). -/
def c_Objects_rangeobject_c_range_repr_L699_fn : CFunc :=
  { name := "range_repr"
    pyFile := "Objects/rangeobject.c"
    lineStart := 699
    lineEnd := 717
    params := ["op"]
    body := (.seq (.assignLocal "r" (.var "op")) (.seq (.callAssign "istep" "PyNumber_AsSsize_t" [(.field (.var "r") "step"), (.int 0)]) (.seq (.ifElse (.binop .and (.binop .eq (.var "istep") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.ifElse (.binop .eq (.var "istep") (.int 1)) (.ret (.call "PyUnicode_FromFormat" [(.str "range(%R, %R)"), (.field (.var "r") "start"), (.field (.var "r") "stop")])) (.ret (.call "PyUnicode_FromFormat" [(.str "range(%R, %R, %R)"), (.field (.var "r") "start"), (.field (.var "r") "stop"), (.field (.var "r") "step")])))))) }

def c_Objects_rangeobject_c_range_repr_L699_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).1)).truthy = true → (callCFuncRet c_Objects_rangeobject_c_range_repr_L699_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).1 (.int 1))).truthy = true → (callCFuncRet c_Objects_rangeobject_c_range_repr_L699_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "range(%R, %R)"), ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2.fields o_op "start"), ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2.fields o_op "stop")] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).1 (.int 1))).truthy = false → (callCFuncRet c_Objects_rangeobject_c_range_repr_L699_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "range(%R, %R, %R)"), ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2.fields o_op "start"), ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2.fields o_op "stop"), ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2.fields o_op "step")] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyNumber_AsSsize_t" [(h.fields o_op "step"), (.int 0)] h).2).2).1))

theorem c_Objects_rangeobject_c_range_repr_L699_thm : c_Objects_rangeobject_c_range_repr_L699_spec := by unfold c_Objects_rangeobject_c_range_repr_L699_spec c_Objects_rangeobject_c_range_repr_L699_fn; c_wp

/-- Mirror of `Python/mysnprintf.c:41-50` (`PyOS_snprintf`). -/
def c_Python_mysnprintf_c_PyOS_snprintf_L41_fn : CFunc :=
  { name := "PyOS_snprintf"
    pyFile := "Python/mysnprintf.c"
    lineStart := 41
    lineEnd := 50
    params := ["str", "size", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "rc" "PyOS_vsnprintf" [(.var "str"), (.var "size"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "rc"))))) }

def c_Python_mysnprintf_c_PyOS_snprintf_L41_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_size : CVal) (a_format : CVal),
    callCFuncRet c_Python_mysnprintf_c_PyOS_snprintf_L41_fn [a_str, a_size, a_format] h = (defaultCEnv "PyOS_vsnprintf" [a_str, a_size, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Python_mysnprintf_c_PyOS_snprintf_L41_thm : c_Python_mysnprintf_c_PyOS_snprintf_L41_spec := by unfold c_Python_mysnprintf_c_PyOS_snprintf_L41_spec c_Python_mysnprintf_c_PyOS_snprintf_L41_fn; c_wp

/-- Mirror of `Modules/_sqlite/microprotocols.c:52-69` (`pysqlite_microprotocols_add`). -/
def c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_fn : CFunc :=
  { name := "pysqlite_microprotocols_add"
    pyFile := "Modules/_sqlite/microprotocols.c"
    lineStart := 52
    lineEnd := 69
    params := ["state", "type", "proto", "cast"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "type") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "proto") (.int 0))])) (.seq (.callAssign "key" "PyTuple_Pack" [(.int 2), (.var "type"), (.var "proto")]) (.seq (.ifElse (.unop .not (.var "key")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "rc" "PyDict_SetItem" [(.field (.var "state") "psyco_adapters"), (.var "key"), (.var "cast")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.var "rc")))))))) }

def c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_type : CVal) (a_proto : CVal) (a_cast : CVal),
    (((evalUnOp .not (defaultCEnv "PyTuple_Pack" [(.int 2), a_type, a_proto] h).1)).truthy = true → (callCFuncRet c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_fn [(.ptr o_state), a_type, a_proto, a_cast] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyTuple_Pack" [(.int 2), a_type, a_proto] h).1)).truthy = false → (callCFuncRet c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_fn [(.ptr o_state), a_type, a_proto, a_cast] h = (defaultCEnv "PyDict_SetItem" [((defaultCEnv "PyTuple_Pack" [(.int 2), a_type, a_proto] h).2.fields o_state "psyco_adapters"), (defaultCEnv "PyTuple_Pack" [(.int 2), a_type, a_proto] h).1, a_cast] (defaultCEnv "PyTuple_Pack" [(.int 2), a_type, a_proto] h).2).1))

theorem c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_thm : c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_spec := by unfold c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_spec c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_fn; c_wp

/-- Mirror of `Modules/_sqlite/statement.c:210-219` (`pysqlite_statement_setup_types`). -/
def c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_fn : CFunc :=
  { name := "pysqlite_statement_setup_types"
    pyFile := "Modules/_sqlite/statement.c"
    lineStart := 210
    lineEnd := 219
    params := ["module"]
    body := (.seq (.callAssign "type" "PyType_FromModuleAndSpec" [(.var "module"), (.unop .addr (.var "stmt_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "StatementType" (.var "type")) (.ret (.int 0)))))) }

def c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_fn [a_module] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_fn [a_module] h = (.int 0)))

theorem c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_thm : c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_spec := by unfold c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_spec c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_fn; c_wp

/-- Mirror of `Objects/unicodectype.c:151-156` (`_PyUnicode_IsPrintable`). -/
def c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_fn : CFunc :=
  { name := "_PyUnicode_IsPrintable"
    pyFile := "Objects/unicodectype.c"
    lineStart := 151
    lineEnd := 156
    params := ["ch"]
    body := (.seq (.callAssign "ctype" "gettyperecord" [(.var "ch")]) (.ret (.binop .ne (.binop .band (.field (.var "ctype") "flags") (.int 1024)) (.int 0)))) }

def c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_fn [a_ch] h = (evalBinOp .ne (evalBinOp .band (match (defaultCEnv "gettyperecord" [a_ch] h).1 with | CVal.ptr o => (defaultCEnv "gettyperecord" [a_ch] h).2.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 1024)) (.int 0))

theorem c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_thm : c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_spec := by unfold c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_spec c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_fn; c_wp

/-- Mirror of `Objects/unicodectype.c:272-277` (`_PyUnicode_IsCaseIgnorable`). -/
def c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_fn : CFunc :=
  { name := "_PyUnicode_IsCaseIgnorable"
    pyFile := "Objects/unicodectype.c"
    lineStart := 272
    lineEnd := 277
    params := ["ch"]
    body := (.seq (.callAssign "ctype" "gettyperecord" [(.var "ch")]) (.ret (.binop .ne (.binop .band (.field (.var "ctype") "flags") (.int 4096)) (.int 0)))) }

def c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_fn [a_ch] h = (evalBinOp .ne (evalBinOp .band (match (defaultCEnv "gettyperecord" [a_ch] h).1 with | CVal.ptr o => (defaultCEnv "gettyperecord" [a_ch] h).2.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 4096)) (.int 0))

theorem c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_thm : c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_spec := by unfold c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_spec c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_fn; c_wp

/-- Mirror of `Objects/unicodectype.c:282-287` (`_PyUnicode_IsAlpha`). -/
def c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_fn : CFunc :=
  { name := "_PyUnicode_IsAlpha"
    pyFile := "Objects/unicodectype.c"
    lineStart := 282
    lineEnd := 287
    params := ["ch"]
    body := (.seq (.callAssign "ctype" "gettyperecord" [(.var "ch")]) (.ret (.binop .ne (.binop .band (.field (.var "ctype") "flags") (.int 1)) (.int 0)))) }

def c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_fn [a_ch] h = (evalBinOp .ne (evalBinOp .band (match (defaultCEnv "gettyperecord" [a_ch] h).1 with | CVal.ptr o => (defaultCEnv "gettyperecord" [a_ch] h).2.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 1)) (.int 0))

theorem c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_thm : c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_spec := by unfold c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_spec c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_fn; c_wp

/-- Mirror of `Parser/peg_api.c:6-17` (`_PyParser_ASTFromString`). -/
def c_Parser_peg_api_c__PyParser_ASTFromString_L6_fn : CFunc :=
  { name := "_PyParser_ASTFromString"
    pyFile := "Parser/peg_api.c"
    lineStart := 6
    lineEnd := 17
    params := ["str", "filename", "mode", "flags", "arena", "module"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "compile"), (.str "yO"), (.var "str"), (.var "filename")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "_PyPegen_run_parser_from_string" [(.var "str"), (.var "mode"), (.var "filename"), (.var "flags"), (.var "arena"), (.var "module")]) (.ret (.var "result")))) }

def c_Parser_peg_api_c__PyParser_ASTFromString_L6_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_filename : CVal) (a_mode : CVal) (a_flags : CVal) (a_arena : CVal) (a_module : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "yO"), a_str, a_filename] h).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_peg_api_c__PyParser_ASTFromString_L6_fn [a_str, a_filename, a_mode, a_flags, a_arena, a_module] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "yO"), a_str, a_filename] h).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_peg_api_c__PyParser_ASTFromString_L6_fn [a_str, a_filename, a_mode, a_flags, a_arena, a_module] h = (defaultCEnv "_PyPegen_run_parser_from_string" [a_str, a_mode, a_filename, a_flags, a_arena, a_module] (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "yO"), a_str, a_filename] h).2).1))

theorem c_Parser_peg_api_c__PyParser_ASTFromString_L6_thm : c_Parser_peg_api_c__PyParser_ASTFromString_L6_spec := by unfold c_Parser_peg_api_c__PyParser_ASTFromString_L6_spec c_Parser_peg_api_c__PyParser_ASTFromString_L6_fn; c_wp

/-- Mirror of `Parser/peg_api.c:20-29` (`_PyParser_ASTFromFile`). -/
def c_Parser_peg_api_c__PyParser_ASTFromFile_L20_fn : CFunc :=
  { name := "_PyParser_ASTFromFile"
    pyFile := "Parser/peg_api.c"
    lineStart := 20
    lineEnd := 29
    params := ["fp", "filename_ob", "enc", "mode", "ps1", "ps2", "flags", "errcode", "arena"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "compile"), (.str "OO"), (.unop .addr (.opaque "Py_None" [])), (.var "filename_ob")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyPegen_run_parser_from_file_pointer" [(.var "fp"), (.var "mode"), (.var "filename_ob"), (.var "enc"), (.var "ps1"), (.var "ps2"), (.var "flags")]))) }

def c_Parser_peg_api_c__PyParser_ASTFromFile_L20_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename_ob : CVal) (a_enc : CVal) (a_mode : CVal) (a_ps1 : CVal) (a_ps2 : CVal) (a_flags : CVal) (a_errcode : CVal) (a_arena : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "OO"), (evalUnOp .addr (.opaque "Py_None" [])), a_filename_ob] h).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_peg_api_c__PyParser_ASTFromFile_L20_fn [a_fp, a_filename_ob, a_enc, a_mode, a_ps1, a_ps2, a_flags, a_errcode, a_arena] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "OO"), (evalUnOp .addr (.opaque "Py_None" [])), a_filename_ob] h).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_peg_api_c__PyParser_ASTFromFile_L20_fn [a_fp, a_filename_ob, a_enc, a_mode, a_ps1, a_ps2, a_flags, a_errcode, a_arena] h = (defaultCEnv "_PyPegen_run_parser_from_file_pointer" [a_fp, a_mode, a_filename_ob, a_enc, a_ps1, a_ps2, a_flags] (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "OO"), (evalUnOp .addr (.opaque "Py_None" [])), a_filename_ob] h).2).1))

theorem c_Parser_peg_api_c__PyParser_ASTFromFile_L20_thm : c_Parser_peg_api_c__PyParser_ASTFromFile_L20_spec := by unfold c_Parser_peg_api_c__PyParser_ASTFromFile_L20_spec c_Parser_peg_api_c__PyParser_ASTFromFile_L20_fn; c_wp

/-- Mirror of `Parser/peg_api.c:32-42` (`_PyParser_InteractiveASTFromFile`). -/
def c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_fn : CFunc :=
  { name := "_PyParser_InteractiveASTFromFile"
    pyFile := "Parser/peg_api.c"
    lineStart := 32
    lineEnd := 42
    params := ["fp", "filename_ob", "enc", "mode", "ps1", "ps2", "flags", "errcode", "interactive_src", "arena"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "compile"), (.str "OO"), (.unop .addr (.opaque "Py_None" [])), (.var "filename_ob")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyPegen_run_parser_from_file_pointer" [(.var "fp"), (.var "mode"), (.var "filename_ob"), (.var "enc"), (.var "ps1"), (.var "ps2"), (.var "flags")]))) }

def c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename_ob : CVal) (a_enc : CVal) (a_mode : CVal) (a_ps1 : CVal) (a_ps2 : CVal) (a_flags : CVal) (a_errcode : CVal) (a_interactive_src : CVal) (a_arena : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "OO"), (evalUnOp .addr (.opaque "Py_None" [])), a_filename_ob] h).1 (.int 0))).truthy = true → (callCFuncRet c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_fn [a_fp, a_filename_ob, a_enc, a_mode, a_ps1, a_ps2, a_flags, a_errcode, a_interactive_src, a_arena] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "OO"), (evalUnOp .addr (.opaque "Py_None" [])), a_filename_ob] h).1 (.int 0))).truthy = false → (callCFuncRet c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_fn [a_fp, a_filename_ob, a_enc, a_mode, a_ps1, a_ps2, a_flags, a_errcode, a_interactive_src, a_arena] h = (defaultCEnv "_PyPegen_run_parser_from_file_pointer" [a_fp, a_mode, a_filename_ob, a_enc, a_ps1, a_ps2, a_flags] (defaultCEnv "PySys_Audit" [(.str "compile"), (.str "OO"), (evalUnOp .addr (.opaque "Py_None" [])), a_filename_ob] h).2).1))

theorem c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_thm : c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_spec := by unfold c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_spec c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-typingmodule-c-typing-idfunc-L31"
    pyFile := "Modules/_typingmodule.c"
    pyFns := ["_typing__idfunc"]
    statement := "_typing__idfunc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_typingmodule.c:31-35"
    status := .proven
    prop := ``c_Modules__typingmodule_c__typing__idfunc_L31_spec
    thm := some ``c_Modules__typingmodule_c__typing__idfunc_L31_thm },
  { id := "c-wp-Python-contextvars-c-contextvars-copy-context-impl-L16"
    pyFile := "Python/_contextvars.c"
    pyFns := ["_contextvars_copy_context_impl"]
    statement := "_contextvars_copy_context_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/_contextvars.c:16-20"
    status := .proven
    prop := ``c_Python__contextvars_c__contextvars_copy_context_impl_L16_spec
    thm := some ``c_Python__contextvars_c__contextvars_copy_context_impl_L16_thm },
  { id := "c-wp-Python-gc-gil-c-PyGC-ClearAllFreeLists-L12"
    pyFile := "Python/gc_gil.c"
    pyFns := ["_PyGC_ClearAllFreeLists"]
    statement := "_PyGC_ClearAllFreeLists satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/gc_gil.c:12-15"
    status := .proven
    prop := ``c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_spec
    thm := some ``c_Python_gc_gil_c__PyGC_ClearAllFreeLists_L12_thm },
  { id := "c-wp-Python-pyfpe-c-PyFPE-dummy-L15"
    pyFile := "Python/pyfpe.c"
    pyFns := ["PyFPE_dummy"]
    statement := "PyFPE_dummy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pyfpe.c:15-18"
    status := .proven
    prop := ``c_Python_pyfpe_c_PyFPE_dummy_L15_spec
    thm := some ``c_Python_pyfpe_c_PyFPE_dummy_L15_thm },
  { id := "c-wp-Modules-collectionsmodule-c-dequeiter-len-L2046"
    pyFile := "Modules/_collectionsmodule.c"
    pyFns := ["dequeiter_len"]
    statement := "dequeiter_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_collectionsmodule.c:2046-2051"
    status := .proven
    prop := ``c_Modules__collectionsmodule_c_dequeiter_len_L2046_spec
    thm := some ``c_Modules__collectionsmodule_c_dequeiter_len_L2046_thm },
  { id := "c-wp-Modules-io-bytesio-c-bytesio-sizeof-L1134"
    pyFile := "Modules/_io/bytesio.c"
    pyFns := ["bytesio_sizeof"]
    statement := "bytesio_sizeof satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bytesio.c:1134-1141"
    status := .proven
    prop := ``c_Modules__io_bytesio_c_bytesio_sizeof_L1134_spec
    thm := some ``c_Modules__io_bytesio_c_bytesio_sizeof_L1134_thm },
  { id := "c-wp-Modules-sqlite-prepare-protocol-c-pysqlite-prepare-protocol-init-L34"
    pyFile := "Modules/_sqlite/prepare_protocol.c"
    pyFns := ["pysqlite_prepare_protocol_init"]
    statement := "pysqlite_prepare_protocol_init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/prepare_protocol.c:34-37"
    status := .proven
    prop := ``c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_spec
    thm := some ``c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_init_L34_thm },
  { id := "c-wp-Modules-sqlite-prepare-protocol-c-pysqlite-prepare-protocol-setup-types-L67"
    pyFile := "Modules/_sqlite/prepare_protocol.c"
    pyFns := ["pysqlite_prepare_protocol_setup_types"]
    statement := "pysqlite_prepare_protocol_setup_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/prepare_protocol.c:67-76"
    status := .proven
    prop := ``c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_spec
    thm := some ``c_Modules__sqlite_prepare_protocol_c_pysqlite_prepare_protocol_setup_types_L67_thm },
  { id := "c-wp-Modules-getpath-noop-c-PyConfig-InitPathConfig-L8"
    pyFile := "Modules/getpath_noop.c"
    pyFns := ["_PyConfig_InitPathConfig"]
    statement := "_PyConfig_InitPathConfig satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/getpath_noop.c:8-11"
    status := .proven
    prop := ``c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_spec
    thm := some ``c_Modules_getpath_noop_c__PyConfig_InitPathConfig_L8_thm },
  { id := "c-wp-Modules-getpath-noop-c-Py-Get-Getpath-CodeObject-L16"
    pyFile := "Modules/getpath_noop.c"
    pyFns := ["_Py_Get_Getpath_CodeObject"]
    statement := "_Py_Get_Getpath_CodeObject satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/getpath_noop.c:16-21"
    status := .proven
    prop := ``c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_spec
    thm := some ``c_Modules_getpath_noop_c__Py_Get_Getpath_CodeObject_L16_thm },
  { id := "c-wp-Objects-rangeobject-c-range-item-L406"
    pyFile := "Objects/rangeobject.c"
    pyFns := ["range_item"]
    statement := "range_item satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/rangeobject.c:406-416"
    status := .proven
    prop := ``c_Objects_rangeobject_c_range_item_L406_spec
    thm := some ``c_Objects_rangeobject_c_range_item_L406_thm },
  { id := "c-wp-Objects-rangeobject-c-range-repr-L699"
    pyFile := "Objects/rangeobject.c"
    pyFns := ["range_repr"]
    statement := "range_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/rangeobject.c:699-717"
    status := .proven
    prop := ``c_Objects_rangeobject_c_range_repr_L699_spec
    thm := some ``c_Objects_rangeobject_c_range_repr_L699_thm },
  { id := "c-wp-Python-mysnprintf-c-PyOS-snprintf-L41"
    pyFile := "Python/mysnprintf.c"
    pyFns := ["PyOS_snprintf"]
    statement := "PyOS_snprintf satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/mysnprintf.c:41-50"
    status := .proven
    prop := ``c_Python_mysnprintf_c_PyOS_snprintf_L41_spec
    thm := some ``c_Python_mysnprintf_c_PyOS_snprintf_L41_thm },
  { id := "c-wp-Modules-sqlite-microprotocols-c-pysqlite-microprotocols-add-L52"
    pyFile := "Modules/_sqlite/microprotocols.c"
    pyFns := ["pysqlite_microprotocols_add"]
    statement := "pysqlite_microprotocols_add satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/microprotocols.c:52-69"
    status := .proven
    prop := ``c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_spec
    thm := some ``c_Modules__sqlite_microprotocols_c_pysqlite_microprotocols_add_L52_thm },
  { id := "c-wp-Modules-sqlite-statement-c-pysqlite-statement-setup-types-L210"
    pyFile := "Modules/_sqlite/statement.c"
    pyFns := ["pysqlite_statement_setup_types"]
    statement := "pysqlite_statement_setup_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/statement.c:210-219"
    status := .proven
    prop := ``c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_spec
    thm := some ``c_Modules__sqlite_statement_c_pysqlite_statement_setup_types_L210_thm },
  { id := "c-wp-Objects-unicodectype-c-PyUnicode-IsPrintable-L151"
    pyFile := "Objects/unicodectype.c"
    pyFns := ["_PyUnicode_IsPrintable"]
    statement := "_PyUnicode_IsPrintable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodectype.c:151-156"
    status := .proven
    prop := ``c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_spec
    thm := some ``c_Objects_unicodectype_c__PyUnicode_IsPrintable_L151_thm },
  { id := "c-wp-Objects-unicodectype-c-PyUnicode-IsCaseIgnorable-L272"
    pyFile := "Objects/unicodectype.c"
    pyFns := ["_PyUnicode_IsCaseIgnorable"]
    statement := "_PyUnicode_IsCaseIgnorable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodectype.c:272-277"
    status := .proven
    prop := ``c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_spec
    thm := some ``c_Objects_unicodectype_c__PyUnicode_IsCaseIgnorable_L272_thm },
  { id := "c-wp-Objects-unicodectype-c-PyUnicode-IsAlpha-L282"
    pyFile := "Objects/unicodectype.c"
    pyFns := ["_PyUnicode_IsAlpha"]
    statement := "_PyUnicode_IsAlpha satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodectype.c:282-287"
    status := .proven
    prop := ``c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_spec
    thm := some ``c_Objects_unicodectype_c__PyUnicode_IsAlpha_L282_thm },
  { id := "c-wp-Parser-peg-api-c-PyParser-ASTFromString-L6"
    pyFile := "Parser/peg_api.c"
    pyFns := ["_PyParser_ASTFromString"]
    statement := "_PyParser_ASTFromString satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/peg_api.c:6-17"
    status := .proven
    prop := ``c_Parser_peg_api_c__PyParser_ASTFromString_L6_spec
    thm := some ``c_Parser_peg_api_c__PyParser_ASTFromString_L6_thm },
  { id := "c-wp-Parser-peg-api-c-PyParser-ASTFromFile-L20"
    pyFile := "Parser/peg_api.c"
    pyFns := ["_PyParser_ASTFromFile"]
    statement := "_PyParser_ASTFromFile satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/peg_api.c:20-29"
    status := .proven
    prop := ``c_Parser_peg_api_c__PyParser_ASTFromFile_L20_spec
    thm := some ``c_Parser_peg_api_c__PyParser_ASTFromFile_L20_thm },
  { id := "c-wp-Parser-peg-api-c-PyParser-InteractiveASTFromFile-L32"
    pyFile := "Parser/peg_api.c"
    pyFns := ["_PyParser_InteractiveASTFromFile"]
    statement := "_PyParser_InteractiveASTFromFile satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/peg_api.c:32-42"
    status := .proven
    prop := ``c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_spec
    thm := some ``c_Parser_peg_api_c__PyParser_InteractiveASTFromFile_L32_thm }
]

end PyLean.CWP.CWave2a
