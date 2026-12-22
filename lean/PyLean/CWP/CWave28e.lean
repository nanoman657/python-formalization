import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave28e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/stringlib/partition.h:69-124` (`stringlib_rpartition`). -/
def c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn : CFunc :=
  { name := "stringlib_rpartition"
    pyFile := "Objects/stringlib/partition.h"
    lineStart := 69
    lineEnd := 124
    params := ["str_obj", "str", "str_len", "sep_obj", "sep", "sep_len"]
    body := (.seq (.ifElse (.binop .eq (.var "sep_len") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "empty separator")])) (.ret (.int 0))) .nop) (.seq (.callAssign "out" "PyTuple_New" [(.int 3)]) (.seq (.ifElse (.unop .not (.var "out")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "pos") (.int 0)) (.seq (.callAssign "empty" "STRINGLIB_GET_EMPTY" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "empty") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "empty")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 0), (.var "empty")])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "empty")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 1), (.var "empty")])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "str_obj")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 2), (.var "str_obj")])) (.ret (.var "out")))))))))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 0), (.call "_PyUnicode_FromASCII" [(.var "str"), (.var "pos")])])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "sep_obj")])) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 1), (.var "sep_obj")])) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.var "sep_len"))) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "out"), (.int 2), (.call "_PyUnicode_FromASCII" [(.binop .add (.var "str") (.var "pos")), (.binop .sub (.var "str_len") (.var "pos"))])])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "out")])) (.ret (.int 0))) .nop) (.ret (.var "out")))))))))))) }

def c_Objects_stringlib_partition_h_stringlib_rpartition_L69_spec : Prop :=
  ∀ (h : CHeap) (o_str_obj : Nat) (a_str : CVal) (a_str_len : CVal) (o_sep_obj : Nat) (a_sep : CVal) (a_sep_len : CVal),
    (((evalBinOp .eq a_sep_len (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn [(CVal.ptr o_str_obj), a_str, a_str_len, (CVal.ptr o_sep_obj), a_sep, a_sep_len] h).exc.isSome = true ∧ callCFuncRet c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn [(CVal.ptr o_str_obj), a_str, a_str_len, (CVal.ptr o_sep_obj), a_sep, a_sep_len] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 3)] h; (((evalBinOp .eq a_sep_len (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn [(CVal.ptr o_str_obj), a_str, a_str_len, (CVal.ptr o_sep_obj), a_sep, a_sep_len] h = (CVal.int 0))))

theorem c_Objects_stringlib_partition_h_stringlib_rpartition_L69_thm : c_Objects_stringlib_partition_h_stringlib_rpartition_L69_spec := by unfold c_Objects_stringlib_partition_h_stringlib_rpartition_L69_spec c_Objects_stringlib_partition_h_stringlib_rpartition_L69_fn; c_wp_loop

/-- Mirror of `Python/pyarena.c:74-87` (`block_new`). -/
def c_Python_pyarena_c_block_new_L74_fn : CFunc :=
  { name := "block_new"
    pyFile := "Python/pyarena.c"
    lineStart := 74
    lineEnd := 87
    params := ["size"]
    body := (.seq (.callAssign "b" "PyMem_Malloc" [(.binop .add (.opaque "sizeof_block" []) (.var "size"))]) (.seq (.ifElse (.unop .not (.var "b")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "b") "ab_size" (.var "size")) (.seq (.assignField (.var "b") "ab_mem" (.binop .add (.var "b") (.int 1))) (.seq (.assignField (.var "b") "ab_next" (.int 0)) (.seq (.assignField (.var "b") "ab_offset" (.binop .sub (.binop .band (.binop .add (.field (.var "b") "ab_mem") (.binop .sub (.int 8) (.int 1))) (.unop .bnot (.binop .sub (.int 8) (.int 1)))) (.field (.var "b") "ab_mem"))) (.ret (.var "b")))))))) }

def c_Python_pyarena_c_block_new_L74_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (CVal.opaque "sizeof_block" []) a_size)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_pyarena_c_block_new_L74_fn [a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (CVal.opaque "sizeof_block" []) a_size)] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Python_pyarena_c_block_new_L74_fn [a_size] h = s_1.1)))

theorem c_Python_pyarena_c_block_new_L74_thm : c_Python_pyarena_c_block_new_L74_spec := by unfold c_Python_pyarena_c_block_new_L74_spec c_Python_pyarena_c_block_new_L74_fn; c_wp_loop

/-- Mirror of `Python/pyarena.c:125-151` (`_PyArena_New`). -/
def c_Python_pyarena_c__PyArena_New_L125_fn : CFunc :=
  { name := "_PyArena_New"
    pyFile := "Python/pyarena.c"
    lineStart := 125
    lineEnd := 151
    params := []
    body := (.seq (.callAssign "arena" "PyMem_Malloc" [(.opaque "sizeof_PyArena" [])]) (.seq (.ifElse (.unop .not (.var "arena")) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignField (.var "arena") "a_head" (.call "block_new" [(.int 8192)])) (.seq (.assignField (.var "arena") "a_cur" (.field (.var "arena") "a_head")) (.seq (.ifElse (.unop .not (.field (.var "arena") "a_head")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "arena")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.assignField (.var "arena") "a_objects" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.unop .not (.field (.var "arena") "a_objects")) (.seq (.exprStmt (.call "block_free" [(.field (.var "arena") "a_head")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "arena")])) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.ret (.var "arena"))))))))) }

def c_Python_pyarena_c__PyArena_New_L125_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_PyArena" [])] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_pyarena_c__PyArena_New_L125_fn [] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_PyArena" [])] h; let s_2 := defaultCEnv "block_new" [(CVal.int 8192)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_cur" (fieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_head")) s_1.1 "a_head"))).truthy = true → (callCFuncRet c_Python_pyarena_c__PyArena_New_L125_fn [] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_PyArena" [])] h; let s_2 := defaultCEnv "block_new" [(CVal.int 8192)] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_cur" (fieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_head")); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_cur" (fieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_head")) s_1.1 "a_head"))).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_3.2 s_1.1 "a_objects" s_3.1) s_1.1 "a_objects"))).truthy = true → (callCFuncRet c_Python_pyarena_c__PyArena_New_L125_fn [] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof_PyArena" [])] h; let s_2 := defaultCEnv "block_new" [(CVal.int 8192)] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_cur" (fieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_head")); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_cur" (fieldVal (setFieldVal s_2.2 s_1.1 "a_head" s_2.1) s_1.1 "a_head")) s_1.1 "a_head"))).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_3.2 s_1.1 "a_objects" s_3.1) s_1.1 "a_objects"))).truthy = false → (callCFuncRet c_Python_pyarena_c__PyArena_New_L125_fn [] h = s_1.1)))

theorem c_Python_pyarena_c__PyArena_New_L125_thm : c_Python_pyarena_c__PyArena_New_L125_spec := by unfold c_Python_pyarena_c__PyArena_New_L125_spec c_Python_pyarena_c__PyArena_New_L125_fn; c_wp_loop

/-- Mirror of `Python/pystrhex.c:65-111` (`_Py_hexlify_simd`). -/
def c_Python_pystrhex_c__Py_hexlify_simd_L65_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hexlify_simd"
    pyFile := "Python/pystrhex.c"
    lineStart := 65
    lineEnd := 111
    params := ["src", "dst", "len"]
    body := (.seq (.callAssign "mask_0f" "v16u8_splat" [(.int 15)]) (.seq (.callAssign "ascii_0" "v16u8_splat" [(.int 48)]) (.seq (.callAssign "offset" "v16u8_splat" [(.binop .sub (.binop .sub (.int 97) (.int 48)) (.int 10))]) (.seq (.callAssign "four" "v16u8_splat" [(.int 4)]) (.seq (.callAssign "nine" "v16s8_splat" [(.int 9)]) (.seq (.assignLocal "i" (.int 0)) (.seq (.seq .nop (.whileLoop fuel (.binop .le (.binop .add (.var "i") (.int 16)) (.var "len")) (.seq (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "data")), (.binop .add (.var "src") (.var "i")), (.int 16)])) (.seq (.assignLocal "hi" (.binop .band (.binop .shr (.var "data") (.var "four")) (.var "mask_0f"))) (.seq (.assignLocal "lo" (.binop .band (.var "data") (.var "mask_0f"))) (.seq (.assignLocal "hi_gt9" (.binop .gt (.var "hi") (.var "nine"))) (.seq (.assignLocal "lo_gt9" (.binop .gt (.var "lo") (.var "nine"))) (.seq (.assignLocal "hi" (.binop .add (.binop .add (.var "hi") (.var "ascii_0")) (.binop .band (.var "hi_gt9") (.var "offset")))) (.seq (.assignLocal "lo" (.binop .add (.binop .add (.var "lo") (.var "ascii_0")) (.binop .band (.var "lo_gt9") (.var "offset")))) (.seq (.assignLocal "result0" (.opaque "ShuffleVectorExpr" [])) (.seq (.assignLocal "result1" (.opaque "ShuffleVectorExpr" [])) (.seq (.exprStmt (.call "memcpy" [(.var "dst"), (.unop .addr (.var "result0")), (.int 16)])) (.exprStmt (.call "memcpy" [(.binop .add (.var "dst") (.int 16)), (.unop .addr (.var "result1")), (.int 16)])))))))))))) (.exprStmt (.opaque "CompoundAssignOperator" []))))) (.exprStmt (.call "_Py_hexlify_scalar" [(.binop .add (.var "src") (.var "i")), (.var "dst"), (.binop .sub (.var "len") (.var "i"))]))))))))) }

def c_Python_pystrhex_c__Py_hexlify_simd_L65_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_src : CVal) (a_dst : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "v16u8_splat" [(CVal.int 15)] h; let s_2 := defaultCEnv "v16u8_splat" [(CVal.int 48)] s_1.2; let s_3 := defaultCEnv "v16u8_splat" [(evalBinOp .sub (evalBinOp .sub (CVal.int 97) (CVal.int 48)) (CVal.int 10))] s_2.2; let s_4 := defaultCEnv "v16u8_splat" [(CVal.int 4)] s_3.2; let s_5 := defaultCEnv "v16s8_splat" [(CVal.int 9)] s_4.2; let s_6 := defaultCEnv "_Py_hexlify_scalar" [(evalBinOp .add a_src (CVal.int 0)), a_dst, (evalBinOp .sub a_len (CVal.int 0))] s_5.2; (((evalBinOp .le (evalBinOp .add (CVal.int 0) (CVal.int 16)) a_len)).truthy = false → ((callCFuncHeap (c_Python_pystrhex_c__Py_hexlify_simd_L65_fn (fuel + 2)) [a_src, a_dst, a_len] h).fields = (s_6.2).fields ∧ (callCFuncHeap (c_Python_pystrhex_c__Py_hexlify_simd_L65_fn (fuel + 2)) [a_src, a_dst, a_len] h).exc = (s_6.2).exc)))

theorem c_Python_pystrhex_c__Py_hexlify_simd_L65_thm : c_Python_pystrhex_c__Py_hexlify_simd_L65_spec := by unfold c_Python_pystrhex_c__Py_hexlify_simd_L65_spec c_Python_pystrhex_c__Py_hexlify_simd_L65_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/object_reading.c:31-39` (`read_py_ptr`). -/
def c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn : CFunc :=
  { name := "read_py_ptr"
    pyFile := "Modules/_remote_debugging/object_reading.c"
    lineStart := 31
    lineEnd := 39
    params := ["unwinder", "address", "ptr_addr"]
    body := (.seq (.ifElse (.call "read_ptr" [(.var "unwinder"), (.var "address"), (.var "ptr_addr")]) (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .and (.field (.var "unwinder") "debug") (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" []))) (.ifElse (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" [])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_RuntimeError"), (.str "Failed to read Python pointer")])) (.exprStmt (.call "_PyErr_FormatFromCause" [(.var "PyExc_RuntimeError"), (.str "Failed to read Python pointer")])))) .nop) .nop)) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_spec : Prop :=
  ∀ (h : CHeap) (o_unwinder : Nat) (a_address : CVal) (a_ptr_addr : CVal),
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h; let s_2 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GET" [] s_3.2; let s_5 := defaultCEnv "_PyErr_Occurred" [s_4.1] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .and (s_1.2.fields o_unwinder "debug") (evalUnOp .not s_2.1))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h; let s_2 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GET" [] s_3.2; let s_5 := defaultCEnv "_PyErr_Occurred" [s_4.1] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .and (s_1.2.fields o_unwinder "debug") (evalUnOp .not s_2.1))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h; let s_2 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (s_1.2.fields o_unwinder "debug") (evalUnOp .not s_2.1))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h; let s_2 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .and (s_1.2.fields o_unwinder "debug") (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_ptr" [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h; ((s_1.1).truthy = false → (callCFuncRet c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn [(CVal.ptr o_unwinder), a_address, a_ptr_addr] h = (CVal.int 0))))

theorem c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_thm : c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_spec := by unfold c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_spec c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/statement.c:148-193` (`lstrip_sql`). -/
def c_Modules__sqlite_statement_c_lstrip_sql_L148_fn (fuel : Nat) : CFunc :=
  { name := "lstrip_sql"
    pyFile := "Modules/_sqlite/statement.c"
    lineStart := 148
    lineEnd := 193
    params := ["sql"]
    body := (.seq (.seq (.assignLocal "pos" (.var "sql")) (.whileLoop fuel (.unop .deref (.var "pos")) (.seq (.switch (.unop .deref (.var "pos")) [(32, .nop), (45, (.seq (.ifElse (.binop .eq (.index (.var "pos") (.int 1)) (.int 45)) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.int 2))) (.seq (.whileLoop fuel (.binop .and (.index (.var "pos") (.int 0)) (.binop .ne (.index (.var "pos") (.int 0)) (.int 10))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))) (.ifElse (.binop .eq (.index (.var "pos") (.int 0)) (.int 0)) (.ret (.int 0)) .nop))) .nop) (.ret (.var "pos")))), (47, (.seq (.ifElse (.binop .eq (.index (.var "pos") (.int 1)) (.int 42)) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.int 2))) (.seq (.whileLoop fuel (.binop .and (.index (.var "pos") (.int 0)) (.binop .or (.binop .ne (.index (.var "pos") (.int 0)) (.int 42)) (.binop .ne (.index (.var "pos") (.int 1)) (.int 47)))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))) (.seq (.ifElse (.binop .eq (.index (.var "pos") (.int 0)) (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) .nop) (.ret (.var "pos"))))] (.ret (.var "pos"))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__sqlite_statement_c_lstrip_sql_L148_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_sql : Nat),
    (((evalUnOp .deref (CVal.ptr o_sql))).truthy = false → (callCFuncRet (c_Modules__sqlite_statement_c_lstrip_sql_L148_fn (fuel + 2)) [(CVal.ptr o_sql)] h = (CVal.int 0)))

theorem c_Modules__sqlite_statement_c_lstrip_sql_L148_thm : c_Modules__sqlite_statement_c_lstrip_sql_L148_spec := by unfold c_Modules__sqlite_statement_c_lstrip_sql_L148_spec c_Modules__sqlite_statement_c_lstrip_sql_L148_fn; c_wp_loop

/-- Mirror of `Modules/_sysconfig.c:42-82` (`_sysconfig_config_vars_impl`). -/
def c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_fn : CFunc :=
  { name := "_sysconfig_config_vars_impl"
    pyFile := "Modules/_sysconfig.c"
    lineStart := 42
    lineEnd := 82
    params := ["module"]
    body := (.seq (.callAssign "config" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "config") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "py_gil_disabled" "_PyLong_GetZero" []) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "config"), (.str "Py_GIL_DISABLED"), (.var "py_gil_disabled")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "config")])) (.ret (.int 0))) .nop) (.seq (.callAssign "py_debug" "_PyLong_GetZero" []) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "config"), (.str "Py_DEBUG"), (.var "py_debug")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "config")])) (.ret (.int 0))) .nop) (.ret (.var "config")))))))) }

def c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_New" [] h; let s_2 := defaultCEnv "_PyLong_GetZero" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "Py_GIL_DISABLED"), s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_New" [] h; let s_2 := defaultCEnv "_PyLong_GetZero" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "Py_GIL_DISABLED"), s_2.1] s_2.2; let s_4 := defaultCEnv "_PyLong_GetZero" [] s_3.2; let s_5 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "Py_DEBUG"), s_4.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_New" [] h; let s_2 := defaultCEnv "_PyLong_GetZero" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "Py_GIL_DISABLED"), s_2.1] s_2.2; let s_4 := defaultCEnv "_PyLong_GetZero" [] s_3.2; let s_5 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "Py_DEBUG"), s_4.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_fn [a_module] h = s_1.1)))

theorem c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_thm : c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_spec := by unfold c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_spec c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_fn; c_wp_loop

/-- Mirror of `Objects/cellobject.c:97-115` (`cell_richcompare`). -/
def c_Objects_cellobject_c_cell_richcompare_L97_fn : CFunc :=
  { name := "cell_richcompare"
    pyFile := "Objects/cellobject.c"
    lineStart := 97
    lineEnd := 115
    params := ["a", "b", "op"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "a"), (.unop .addr (.var "PyCell_Type"))])) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "b"), (.unop .addr (.var "PyCell_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.callAssign "a_ref" "PyCell_GetRef" [(.var "a")]) (.seq (.callAssign "b_ref" "PyCell_GetRef" [(.var "b")]) (.seq (.callAssign "res" "cell_compare_impl" [(.var "a_ref"), (.var "b_ref"), (.var "op")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "a_ref")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "b_ref")])) (.ret (.var "res"))))))))) }

def c_Objects_cellobject_c_cell_richcompare_L97_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal) (a_op : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_a, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Objects_cellobject_c_cell_richcompare_L97_fn [a_a, a_b, a_op] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_a, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_b, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyCell_GetRef" [a_a] s_2.2; let s_4 := defaultCEnv "PyCell_GetRef" [a_b] s_3.2; let s_5 := defaultCEnv "cell_compare_impl" [s_3.1, s_4.1, a_op] s_4.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_cellobject_c_cell_richcompare_L97_fn [a_a, a_b, a_op] h = s_5.1)))

theorem c_Objects_cellobject_c_cell_richcompare_L97_thm : c_Objects_cellobject_c_cell_richcompare_L97_spec := by unfold c_Objects_cellobject_c_cell_richcompare_L97_spec c_Objects_cellobject_c_cell_richcompare_L97_fn; c_wp_loop

/-- Mirror of `Parser/tokenizer/utf8_tokenizer.c:8-27` (`tok_underflow_string`). -/
def c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn : CFunc :=
  { name := "tok_underflow_string"
    pyFile := "Parser/tokenizer/utf8_tokenizer.c"
    lineStart := 8
    lineEnd := 27
    params := ["tok"]
    body := (.seq (.callAssign "end" "strchr" [(.field (.var "tok") "inp"), (.int 10)]) (.seq (.ifElse (.binop .ne (.var "end") (.int 0)) (.assignLocal "end" (.binop .add (.var "end") (.int 1))) (.seq (.callAssign "end" "strchr" [(.field (.var "tok") "inp"), (.int 0)]) (.ifElse (.binop .eq (.var "end") (.field (.var "tok") "inp")) (.seq (.assignField (.var "tok") "done" (.int 11)) (.ret (.int 0))) .nop))) (.seq (.ifElse (.binop .eq (.field (.var "tok") "start") (.int 0)) (.assignField (.var "tok") "buf" (.field (.var "tok") "cur")) .nop) (.seq (.assignField (.var "tok") "line_start" (.field (.var "tok") "cur")) (.seq (.assignField (.var "tok") "lineno" (.binop .add (.field (.var "tok") "lineno") (.int 1))) (.seq (.assignField (.var "tok") "col_offset" (.int 0)) (.seq (.assignField (.var "tok") "inp" (.var "end")) (.ret (.int 1))))))))) }

def c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_tok "start") (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_tok "start") (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; let s_2 := defaultCEnv "strchr" [(s_1.2.fields o_tok "inp"), (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_tok "inp"))).truthy = true → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; let s_2 := defaultCEnv "strchr" [(s_1.2.fields o_tok "inp"), (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_tok "inp"))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_tok "start") (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strchr" [(h.fields o_tok "inp"), (CVal.int 10)] h; let s_2 := defaultCEnv "strchr" [(s_1.2.fields o_tok "inp"), (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_tok "inp"))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_tok "start") (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn [(CVal.ptr o_tok)] h = (CVal.int 1))))

theorem c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_thm : c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_spec := by unfold c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_spec c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_fn; c_wp_loop

/-- Mirror of `Parser/tokenizer/utf8_tokenizer.c:31-55` (`_PyTokenizer_FromUTF8`). -/
def c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_fn : CFunc :=
  { name := "_PyTokenizer_FromUTF8"
    pyFile := "Parser/tokenizer/utf8_tokenizer.c"
    lineStart := 31
    lineEnd := 55
    params := ["str", "exec_input", "preserve_crlf"]
    body := (.seq (.callAssign "tok" "_PyTokenizer_tok_new" []) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "tok") "input" (.call "_PyTokenizer_translate_newlines" [(.var "str"), (.var "exec_input"), (.var "preserve_crlf"), (.var "tok")])) (.seq (.ifElse (.binop .eq (.var "translated") (.int 0)) (.seq (.exprStmt (.call "_PyTokenizer_Free" [(.var "tok")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "tok") "decoding_state" (.int 2)) (.seq (.assignField (.var "tok") "enc" (.int 0)) (.seq (.assignField (.var "tok") "str" (.var "translated")) (.seq (.assignField (.var "tok") "encoding" (.call "_PyTokenizer_new_string" [(.str "utf-8"), (.int 5), (.var "tok")])) (.seq (.ifElse (.unop .not (.field (.var "tok") "encoding")) (.seq (.exprStmt (.call "_PyTokenizer_Free" [(.var "tok")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "tok") "buf" (.var "translated")) (.seq (.assignField (.var "tok") "end" (.var "translated")) (.seq (.assignField (.var "tok") "underflow" (.unop .addr (.var "tok_underflow_string"))) (.ret (.var "tok")))))))))))))) }

def c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_exec_input : CVal) (a_preserve_crlf : CVal),
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_fn [a_str, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "_PyTokenizer_translate_newlines" [a_str, a_exec_input, a_preserve_crlf, s_1.1] s_1.2; let s_3 := defaultCEnv "_PyTokenizer_new_string" [(CVal.str "utf-8"), (CVal.int 5), s_1.1] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "input" s_2.1) s_1.1 "decoding_state" (CVal.int 2)) s_1.1 "enc" (CVal.int 0)) s_1.1 "str" CVal.null); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_3.2 s_1.1 "encoding" s_3.1) s_1.1 "encoding"))).truthy = true → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_fn [a_str, a_exec_input, a_preserve_crlf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyTokenizer_tok_new" [] h; let s_2 := defaultCEnv "_PyTokenizer_translate_newlines" [a_str, a_exec_input, a_preserve_crlf, s_1.1] s_1.2; let s_3 := defaultCEnv "_PyTokenizer_new_string" [(CVal.str "utf-8"), (CVal.int 5), s_1.1] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_2.2 s_1.1 "input" s_2.1) s_1.1 "decoding_state" (CVal.int 2)) s_1.1 "enc" (CVal.int 0)) s_1.1 "str" CVal.null); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_3.2 s_1.1 "encoding" s_3.1) s_1.1 "encoding"))).truthy = false → (callCFuncRet c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_fn [a_str, a_exec_input, a_preserve_crlf] h = s_1.1)))

theorem c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_thm : c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_spec := by unfold c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_spec c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_fn; c_wp_loop

/-- Mirror of `Python/parking_lot.c:260-275` (`dequeue`). -/
def c_Python_parking_lot_c_dequeue_L260_fn (fuel : Nat) : CFunc :=
  { name := "dequeue"
    pyFile := "Python/parking_lot.c"
    lineStart := 260
    lineEnd := 275
    params := ["bucket", "address"]
    body := (.seq (.assignLocal "root" (.unop .addr (.field (.var "bucket") "root"))) (.seq (.seq (.assignLocal "node" (.field (.var "root") "next")) (.whileLoop fuel (.binop .ne (.var "node") (.var "root")) (.seq (.seq (.assignLocal "wait" (.binop .sub (.var "node") (.opaque "OffsetOfExpr" []))) (.ifElse (.binop .eq (.field (.var "wait") "addr") (.var "address")) (.seq (.exprStmt (.call "llist_remove" [(.var "node")])) (.seq (.assignField (.var "bucket") "num_waiters" (.binop .sub (.field (.var "bucket") "num_waiters") (.int 1))) (.seq (.assignField (.var "wait") "is_unparking" (.int 1)) (.ret (.var "wait"))))) .nop)) (.assignLocal "node" (.field (.var "node") "next"))))) (.ret (.int 0)))) }

def c_Python_parking_lot_c_dequeue_L260_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bucket : Nat) (a_address : CVal),
    (((evalBinOp .ne (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") (evalUnOp .addr (h.fields o_bucket "root")))).truthy = false → (callCFuncRet (c_Python_parking_lot_c_dequeue_L260_fn (fuel + 2)) [(CVal.ptr o_bucket), a_address] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") (evalUnOp .addr (h.fields o_bucket "root")))).truthy = true → ((evalBinOp .eq (fieldVal h (evalBinOp .sub (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") (CVal.opaque "OffsetOfExpr" [])) "addr") a_address)).truthy = true → (callCFuncRet (c_Python_parking_lot_c_dequeue_L260_fn (fuel + 2)) [(CVal.ptr o_bucket), a_address] h = (evalBinOp .sub (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") (CVal.opaque "OffsetOfExpr" [])))) ∧
    (((evalBinOp .ne (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") (evalUnOp .addr (h.fields o_bucket "root")))).truthy = true → ((evalBinOp .eq (fieldVal h (evalBinOp .sub (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") (CVal.opaque "OffsetOfExpr" [])) "addr") a_address)).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (h.fields o_bucket "root")) "next") "next") (evalUnOp .addr (h.fields o_bucket "root")))).truthy = false → (callCFuncRet (c_Python_parking_lot_c_dequeue_L260_fn (fuel + 2)) [(CVal.ptr o_bucket), a_address] h = (CVal.int 0)))

theorem c_Python_parking_lot_c_dequeue_L260_thm : c_Python_parking_lot_c_dequeue_L260_spec := by unfold c_Python_parking_lot_c_dequeue_L260_spec c_Python_parking_lot_c_dequeue_L260_fn; c_wp_loop

/-- Mirror of `Python/pystrcmp.c:7-19` (`PyOS_mystrnicmp`). -/
def c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_fn (fuel : Nat) : CFunc :=
  { name := "PyOS_mystrnicmp"
    pyFile := "Python/pystrcmp.c"
    lineStart := 7
    lineEnd := 19
    params := ["s1", "s2", "size"]
    body := (.seq (.ifElse (.binop .eq (.var "size") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "p1" (.var "s1")) (.seq (.assignLocal "p2" (.var "s2")) (.seq (.seq .nop (.whileLoop fuel (.binop .and (.binop .and (.binop .and (.binop .gt (.binop .sub (.var "size") (.int 1)) (.int 0)) (.unop .deref (.var "p1"))) (.unop .deref (.var "p2"))) (.binop .eq (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p1")) (.int 255))) (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p2")) (.int 255))))) (.exprStmt (.binop .add (.var "p2") (.int 1))))) (.ret (.binop .sub (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p1")) (.int 255))) (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p2")) (.int 255))))))))) }

def c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s1 : CVal) (a_s2 : CVal) (a_size : CVal),
    (((evalBinOp .eq a_size (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_fn (fuel + 2)) [a_s1, a_s2, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_size (CVal.int 1)) (CVal.int 0)) (evalUnOp .deref a_s1)) (evalUnOp .deref a_s2)) (evalBinOp .eq (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s1) (CVal.int 255))) (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s2) (CVal.int 255)))))).truthy = false → (callCFuncRet (c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_fn (fuel + 2)) [a_s1, a_s2, a_size] h = (evalBinOp .sub (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s1) (CVal.int 255))) (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s2) (CVal.int 255))))))

theorem c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_thm : c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_spec := by unfold c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_spec c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_fn; c_wp_loop

/-- Mirror of `Python/pystrcmp.c:22-30` (`PyOS_mystricmp`). -/
def c_Python_pystrcmp_c_PyOS_mystricmp_L22_fn (fuel : Nat) : CFunc :=
  { name := "PyOS_mystricmp"
    pyFile := "Python/pystrcmp.c"
    lineStart := 22
    lineEnd := 30
    params := ["s1", "s2"]
    body := (.seq (.assignLocal "p1" (.var "s1")) (.seq (.assignLocal "p2" (.var "s2")) (.seq (.seq .nop (.whileLoop fuel (.binop .and (.binop .and (.unop .deref (.var "p1")) (.unop .deref (.var "p2"))) (.binop .eq (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p1")) (.int 255))) (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p2")) (.int 255))))) (.exprStmt (.binop .add (.var "p2") (.int 1))))) (.ret (.binop .sub (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p1")) (.int 255))) (.index (.var "_Py_ctype_tolower") (.binop .band (.unop .deref (.var "p2")) (.int 255)))))))) }

def c_Python_pystrcmp_c_PyOS_mystricmp_L22_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s1 : CVal) (a_s2 : CVal),
    (((evalBinOp .and (evalBinOp .and (evalUnOp .deref a_s1) (evalUnOp .deref a_s2)) (evalBinOp .eq (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s1) (CVal.int 255))) (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s2) (CVal.int 255)))))).truthy = false → (callCFuncRet (c_Python_pystrcmp_c_PyOS_mystricmp_L22_fn (fuel + 2)) [a_s1, a_s2] h = (evalBinOp .sub (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s1) (CVal.int 255))) (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_s2) (CVal.int 255))))))

theorem c_Python_pystrcmp_c_PyOS_mystricmp_L22_thm : c_Python_pystrcmp_c_PyOS_mystricmp_L22_spec := by unfold c_Python_pystrcmp_c_PyOS_mystricmp_L22_spec c_Python_pystrcmp_c_PyOS_mystricmp_L22_fn; c_wp_loop

/-- Mirror of `Modules/_io/bytesio.c:1117-1131` (`bytesio_sizeof_lock_held`). -/
def c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_fn : CFunc :=
  { name := "bytesio_sizeof_lock_held"
    pyFile := "Modules/_io/bytesio.c"
    lineStart := 1117
    lineEnd := 1131
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "res" "_PyObject_SIZE" [(.call "__cwp_Py_TYPE" [(.var "self")])]) (.seq (.ifElse (.binop .and (.field (.var "self") "buf") (.unop .not (.unop .not (.call "_PyObject_IsUniquelyReferenced" [(.field (.var "self") "buf")])))) (.seq (.callAssign "s" "_PySys_GetSizeOf" [(.field (.var "self") "buf")]) (.seq (.ifElse (.binop .eq (.var "s") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.assignLocal "res" (.binop .add (.var "res") (.var "s"))))) .nop) (.ret (.call "PyLong_FromSize_t" [(.var "res")]))))) }

def c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "_PyObject_SIZE" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_PyObject_IsUniquelyReferenced" [(s_1.2.fields o_op "buf")] s_1.2; let s_3 := defaultCEnv "_PySys_GetSizeOf" [(s_2.2.fields o_op "buf")] s_2.2; (((evalBinOp .and (s_1.2.fields o_op "buf") (evalUnOp .not (evalUnOp .not s_2.1)))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_SIZE" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_PyObject_IsUniquelyReferenced" [(s_1.2.fields o_op "buf")] s_1.2; let s_3 := defaultCEnv "_PySys_GetSizeOf" [(s_2.2.fields o_op "buf")] s_2.2; let s_4 := defaultCEnv "PyLong_FromSize_t" [(evalBinOp .add s_1.1 s_3.1)] s_3.2; (((evalBinOp .and (s_1.2.fields o_op "buf") (evalUnOp .not (evalUnOp .not s_2.1)))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_fn [(CVal.ptr o_op)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_SIZE" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "_PyObject_IsUniquelyReferenced" [(s_1.2.fields o_op "buf")] s_1.2; let s_3 := defaultCEnv "PyLong_FromSize_t" [s_1.1] s_2.2; (((evalBinOp .and (s_1.2.fields o_op "buf") (evalUnOp .not (evalUnOp .not s_2.1)))).truthy = false → (callCFuncRet c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_fn [(CVal.ptr o_op)] h = s_3.1)))

theorem c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_thm : c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_spec := by unfold c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_spec c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_fn; c_wp_loop

/-- Mirror of `Modules/errnomodule.c:59-86` (`_add_errcode`). -/
def c_Modules_errnomodule_c__add_errcode_L59_fn : CFunc :=
  { name := "_add_errcode"
    pyFile := "Modules/errnomodule.c"
    lineStart := 59
    lineEnd := 86
    params := ["module_dict", "error_dict", "name_str", "code_int"]
    body := (.seq (.callAssign "name" "PyUnicode_FromString" [(.var "name_str")]) (.seq (.ifElse (.unop .not (.var "name")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "code" "PyLong_FromLong" [(.var "code_int")]) (.seq (.ifElse (.unop .not (.var "code")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "ret" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "module_dict"), (.var "name"), (.var "code")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "error_dict"), (.var "code"), (.var "name")]) (.int 0)) .nop .nop) (.seq (.assignLocal "ret" (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "code")])) (.ret (.var "ret")))))))))))) }

def c_Modules_errnomodule_c__add_errcode_L59_spec : Prop :=
  ∀ (h : CHeap) (a_module_dict : CVal) (a_error_dict : CVal) (a_name_str : CVal) (a_code_int : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name_str] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_errnomodule_c__add_errcode_L59_fn [a_module_dict, a_error_dict, a_name_str, a_code_int] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name_str] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_code_int] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_errnomodule_c__add_errcode_L59_fn [a_module_dict, a_error_dict, a_name_str, a_code_int] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name_str] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_code_int] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_module_dict, s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_error_dict, s_2.1, s_1.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_errnomodule_c__add_errcode_L59_fn [a_module_dict, a_error_dict, a_name_str, a_code_int] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name_str] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_code_int] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_module_dict, s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_error_dict, s_2.1, s_1.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_errnomodule_c__add_errcode_L59_fn [a_module_dict, a_error_dict, a_name_str, a_code_int] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name_str] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_code_int] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_module_dict, s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_error_dict, s_2.1, s_1.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_errnomodule_c__add_errcode_L59_fn [a_module_dict, a_error_dict, a_name_str, a_code_int] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name_str] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_code_int] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_module_dict, s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_error_dict, s_2.1, s_1.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_errnomodule_c__add_errcode_L59_fn [a_module_dict, a_error_dict, a_name_str, a_code_int] h = (CVal.int 0))))

theorem c_Modules_errnomodule_c__add_errcode_L59_thm : c_Modules_errnomodule_c__add_errcode_L59_spec := by unfold c_Modules_errnomodule_c__add_errcode_L59_spec c_Modules_errnomodule_c__add_errcode_L59_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/eq.h:6-22` (`unicode_eq`). -/
def c_Objects_stringlib_eq_h_unicode_eq_L6_fn : CFunc :=
  { name := "unicode_eq"
    pyFile := "Objects/stringlib/eq.h"
    lineStart := 6
    lineEnd := 22
    params := ["str1", "str2"]
    body := (.seq (.callAssign "len" "__cwp_PyUnicode_GET_LENGTH" [(.var "str1")]) (.seq (.ifElse (.binop .ne (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "str2")]) (.var "len")) (.ret (.int 0)) .nop) (.seq (.assignLocal "kind" (.field (.field (.var "str1") "state") "kind")) (.seq (.ifElse (.binop .ne (.field (.field (.var "str2") "state") "kind") (.var "kind")) (.ret (.int 0)) .nop) (.seq (.callAssign "data1" "_PyUnicode_DATA" [(.var "str1")]) (.seq (.callAssign "data2" "_PyUnicode_DATA" [(.var "str2")]) (.ret (.binop .eq (.call "memcmp" [(.var "data1"), (.var "data2"), (.binop .mul (.var "len") (.var "kind"))]) (.int 0))))))))) }

def c_Objects_stringlib_eq_h_unicode_eq_L6_spec : Prop :=
  ∀ (h : CHeap) (o_str1 : Nat) (o_str2 : Nat),
    (((evalBinOp .ne (h.fields o_str2 "__size__") (h.fields o_str1 "__size__"))).truthy = true → (callCFuncRet c_Objects_stringlib_eq_h_unicode_eq_L6_fn [(CVal.ptr o_str1), (CVal.ptr o_str2)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_str2 "__size__") (h.fields o_str1 "__size__"))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_str2 "state") "kind") (fieldVal h (h.fields o_str1 "state") "kind"))).truthy = true → (callCFuncRet c_Objects_stringlib_eq_h_unicode_eq_L6_fn [(CVal.ptr o_str1), (CVal.ptr o_str2)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_str1)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_str2)] s_1.2; let s_3 := defaultCEnv "memcmp" [s_1.1, s_2.1, (evalBinOp .mul (h.fields o_str1 "__size__") (fieldVal h (h.fields o_str1 "state") "kind"))] s_2.2; (((evalBinOp .ne (h.fields o_str2 "__size__") (h.fields o_str1 "__size__"))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_str2 "state") "kind") (fieldVal h (h.fields o_str1 "state") "kind"))).truthy = false → (callCFuncRet c_Objects_stringlib_eq_h_unicode_eq_L6_fn [(CVal.ptr o_str1), (CVal.ptr o_str2)] h = (evalBinOp .eq s_3.1 (CVal.int 0)))))

theorem c_Objects_stringlib_eq_h_unicode_eq_L6_thm : c_Objects_stringlib_eq_h_unicode_eq_L6_spec := by unfold c_Objects_stringlib_eq_h_unicode_eq_L6_spec c_Objects_stringlib_eq_h_unicode_eq_L6_fn; c_wp_loop

/-- Mirror of `Python/jit_publish.c:77-113` (`_PyJit_RegisterCode`). -/
def c_Python_jit_publish_c__PyJit_RegisterCode_L77_fn : CFunc :=
  { name := "_PyJit_RegisterCode"
    pyFile := "Python/jit_publish.c"
    lineStart := 77
    lineEnd := 113
    params := ["code_addr", "code_size", "entry", "filename"]
    body := (.seq (.exprStmt (.call "jit_register_perf_code" [(.var "code_addr"), (.var "code_size"), (.var "entry"), (.var "filename")])) (.seq (.callAssign "registration" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof_" [])]) (.seq (.ifElse (.binop .eq (.var "registration") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "any_registered" (.int 0)) (.seq (.exprStmt (.call "jit_register_gdb_code" [(.var "registration"), (.var "code_addr"), (.var "code_size"), (.var "entry"), (.var "filename")])) (.seq (.assignLocal "any_registered" (.binop .bor (.var "any_registered") (.binop .ne (.field (.var "registration") "gdb_handle") (.int 0)))) (.seq (.exprStmt (.call "jit_register_gnu_backtrace_code" [(.var "registration"), (.var "code_addr"), (.var "code_size")])) (.seq (.assignLocal "any_registered" (.binop .bor (.var "any_registered") (.binop .ne (.field (.var "registration") "gnu_backtrace_handle") (.int 0)))) (.seq (.ifElse (.unop .not (.var "any_registered")) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "registration")])) (.ret (.int 0))) .nop) (.ret (.var "registration"))))))))))) }

def c_Python_jit_publish_c__PyJit_RegisterCode_L77_spec : Prop :=
  ∀ (h : CHeap) (a_code_addr : CVal) (a_code_size : CVal) (a_entry : CVal) (a_filename : CVal),
    (let s_1 := defaultCEnv "jit_register_perf_code" [a_code_addr, a_code_size, a_entry, a_filename] h; let s_2 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_" [])] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_jit_publish_c__PyJit_RegisterCode_L77_fn [a_code_addr, a_code_size, a_entry, a_filename] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "jit_register_perf_code" [a_code_addr, a_code_size, a_entry, a_filename] h; let s_2 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_" [])] s_1.2; let s_3 := defaultCEnv "jit_register_gdb_code" [s_2.1, a_code_addr, a_code_size, a_entry, a_filename] s_2.2; let s_4 := defaultCEnv "jit_register_gnu_backtrace_code" [s_2.1, a_code_addr, a_code_size] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .bor (evalBinOp .bor (CVal.int 0) (evalBinOp .ne (fieldVal s_3.2 s_2.1 "gdb_handle") (CVal.int 0))) (evalBinOp .ne (fieldVal s_4.2 s_2.1 "gnu_backtrace_handle") (CVal.int 0))))).truthy = true → (callCFuncRet c_Python_jit_publish_c__PyJit_RegisterCode_L77_fn [a_code_addr, a_code_size, a_entry, a_filename] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "jit_register_perf_code" [a_code_addr, a_code_size, a_entry, a_filename] h; let s_2 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_" [])] s_1.2; let s_3 := defaultCEnv "jit_register_gdb_code" [s_2.1, a_code_addr, a_code_size, a_entry, a_filename] s_2.2; let s_4 := defaultCEnv "jit_register_gnu_backtrace_code" [s_2.1, a_code_addr, a_code_size] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .bor (evalBinOp .bor (CVal.int 0) (evalBinOp .ne (fieldVal s_3.2 s_2.1 "gdb_handle") (CVal.int 0))) (evalBinOp .ne (fieldVal s_4.2 s_2.1 "gnu_backtrace_handle") (CVal.int 0))))).truthy = false → (callCFuncRet c_Python_jit_publish_c__PyJit_RegisterCode_L77_fn [a_code_addr, a_code_size, a_entry, a_filename] h = s_2.1)))

theorem c_Python_jit_publish_c__PyJit_RegisterCode_L77_thm : c_Python_jit_publish_c__PyJit_RegisterCode_L77_spec := by unfold c_Python_jit_publish_c__PyJit_RegisterCode_L77_spec c_Python_jit_publish_c__PyJit_RegisterCode_L77_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-stringlib-partition-h-stringlib-rpartition-L69"
    pyFile := "Objects/stringlib/partition.h"
    pyFns := ["stringlib_rpartition"]
    statement := "stringlib_rpartition satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/partition.h:69-124"
    status := .proven
    prop := ``c_Objects_stringlib_partition_h_stringlib_rpartition_L69_spec
    thm := some ``c_Objects_stringlib_partition_h_stringlib_rpartition_L69_thm },
  { id := "c-wp-Python-pyarena-c-block-new-L74"
    pyFile := "Python/pyarena.c"
    pyFns := ["block_new"]
    statement := "block_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pyarena.c:74-87"
    status := .proven
    prop := ``c_Python_pyarena_c_block_new_L74_spec
    thm := some ``c_Python_pyarena_c_block_new_L74_thm },
  { id := "c-wp-Python-pyarena-c-PyArena-New-L125"
    pyFile := "Python/pyarena.c"
    pyFns := ["_PyArena_New"]
    statement := "_PyArena_New satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pyarena.c:125-151"
    status := .proven
    prop := ``c_Python_pyarena_c__PyArena_New_L125_spec
    thm := some ``c_Python_pyarena_c__PyArena_New_L125_thm },
  { id := "c-wp-Python-pystrhex-c-Py-hexlify-simd-L65"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_hexlify_simd"]
    statement := "_Py_hexlify_simd satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/pystrhex.c:65-111"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_hexlify_simd_L65_spec
    thm := some ``c_Python_pystrhex_c__Py_hexlify_simd_L65_thm },
  { id := "c-wp-Modules-remote-debugging-object-reading-c-read-py-ptr-L31"
    pyFile := "Modules/_remote_debugging/object_reading.c"
    pyFns := ["read_py_ptr"]
    statement := "read_py_ptr satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_remote_debugging/object_reading.c:31-39"
    status := .proven
    prop := ``c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_spec
    thm := some ``c_Modules__remote_debugging_object_reading_c_read_py_ptr_L31_thm },
  { id := "c-wp-Modules-sqlite-statement-c-lstrip-sql-L148"
    pyFile := "Modules/_sqlite/statement.c"
    pyFns := ["lstrip_sql"]
    statement := "lstrip_sql satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_sqlite/statement.c:148-193"
    status := .proven
    prop := ``c_Modules__sqlite_statement_c_lstrip_sql_L148_spec
    thm := some ``c_Modules__sqlite_statement_c_lstrip_sql_L148_thm },
  { id := "c-wp-Modules-sysconfig-c-sysconfig-config-vars-impl-L42"
    pyFile := "Modules/_sysconfig.c"
    pyFns := ["_sysconfig_config_vars_impl"]
    statement := "_sysconfig_config_vars_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sysconfig.c:42-82"
    status := .proven
    prop := ``c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_spec
    thm := some ``c_Modules__sysconfig_c__sysconfig_config_vars_impl_L42_thm },
  { id := "c-wp-Objects-cellobject-c-cell-richcompare-L97"
    pyFile := "Objects/cellobject.c"
    pyFns := ["cell_richcompare"]
    statement := "cell_richcompare satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/cellobject.c:97-115"
    status := .proven
    prop := ``c_Objects_cellobject_c_cell_richcompare_L97_spec
    thm := some ``c_Objects_cellobject_c_cell_richcompare_L97_thm },
  { id := "c-wp-Parser-tokenizer-utf8-tokenizer-c-tok-underflow-string-L8"
    pyFile := "Parser/tokenizer/utf8_tokenizer.c"
    pyFns := ["tok_underflow_string"]
    statement := "tok_underflow_string satisfies exact postconditions on all 5 branch path(s)"
    source := "Parser/tokenizer/utf8_tokenizer.c:8-27"
    status := .proven
    prop := ``c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_spec
    thm := some ``c_Parser_tokenizer_utf8_tokenizer_c_tok_underflow_string_L8_thm },
  { id := "c-wp-Parser-tokenizer-utf8-tokenizer-c-PyTokenizer-FromUTF8-L31"
    pyFile := "Parser/tokenizer/utf8_tokenizer.c"
    pyFns := ["_PyTokenizer_FromUTF8"]
    statement := "_PyTokenizer_FromUTF8 satisfies exact postconditions on all 3 branch path(s)"
    source := "Parser/tokenizer/utf8_tokenizer.c:31-55"
    status := .proven
    prop := ``c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_spec
    thm := some ``c_Parser_tokenizer_utf8_tokenizer_c__PyTokenizer_FromUTF8_L31_thm },
  { id := "c-wp-Python-parking-lot-c-dequeue-L260"
    pyFile := "Python/parking_lot.c"
    pyFns := ["dequeue"]
    statement := "dequeue satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/parking_lot.c:260-275"
    status := .proven
    prop := ``c_Python_parking_lot_c_dequeue_L260_spec
    thm := some ``c_Python_parking_lot_c_dequeue_L260_thm },
  { id := "c-wp-Python-pystrcmp-c-PyOS-mystrnicmp-L7"
    pyFile := "Python/pystrcmp.c"
    pyFns := ["PyOS_mystrnicmp"]
    statement := "PyOS_mystrnicmp satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pystrcmp.c:7-19"
    status := .proven
    prop := ``c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_spec
    thm := some ``c_Python_pystrcmp_c_PyOS_mystrnicmp_L7_thm },
  { id := "c-wp-Python-pystrcmp-c-PyOS-mystricmp-L22"
    pyFile := "Python/pystrcmp.c"
    pyFns := ["PyOS_mystricmp"]
    statement := "PyOS_mystricmp satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/pystrcmp.c:22-30"
    status := .proven
    prop := ``c_Python_pystrcmp_c_PyOS_mystricmp_L22_spec
    thm := some ``c_Python_pystrcmp_c_PyOS_mystricmp_L22_thm },
  { id := "c-wp-Modules-io-bytesio-c-bytesio-sizeof-lock-held-L1117"
    pyFile := "Modules/_io/bytesio.c"
    pyFns := ["bytesio_sizeof_lock_held"]
    statement := "bytesio_sizeof_lock_held satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bytesio.c:1117-1131"
    status := .proven
    prop := ``c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_spec
    thm := some ``c_Modules__io_bytesio_c_bytesio_sizeof_lock_held_L1117_thm },
  { id := "c-wp-Modules-errnomodule-c-add-errcode-L59"
    pyFile := "Modules/errnomodule.c"
    pyFns := ["_add_errcode"]
    statement := "_add_errcode satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/errnomodule.c:59-86"
    status := .proven
    prop := ``c_Modules_errnomodule_c__add_errcode_L59_spec
    thm := some ``c_Modules_errnomodule_c__add_errcode_L59_thm },
  { id := "c-wp-Objects-stringlib-eq-h-unicode-eq-L6"
    pyFile := "Objects/stringlib/eq.h"
    pyFns := ["unicode_eq"]
    statement := "unicode_eq satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/stringlib/eq.h:6-22"
    status := .proven
    prop := ``c_Objects_stringlib_eq_h_unicode_eq_L6_spec
    thm := some ``c_Objects_stringlib_eq_h_unicode_eq_L6_thm },
  { id := "c-wp-Python-jit-publish-c-PyJit-RegisterCode-L77"
    pyFile := "Python/jit_publish.c"
    pyFns := ["_PyJit_RegisterCode"]
    statement := "_PyJit_RegisterCode satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/jit_publish.c:77-113"
    status := .proven
    prop := ``c_Python_jit_publish_c__PyJit_RegisterCode_L77_spec
    thm := some ``c_Python_jit_publish_c__PyJit_RegisterCode_L77_thm }
]

end PyLean.CWP.CWave28e
