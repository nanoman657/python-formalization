import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave6a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:139-144` (`writer_write_varint_u32`). -/
def c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_fn : CFunc :=
  { name := "writer_write_varint_u32"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 139
    lineEnd := 144
    params := ["writer", "value"]
    body := (.seq (.callAssign "len" "encode_varint_u32" [(.var "buf"), (.var "value")]) (.ret (.call "writer_write_bytes" [(.var "writer"), (.var "buf"), (.var "len")]))) }

def c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_value : CVal),
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_fn [a_writer, a_value] h = (defaultCEnv "writer_write_bytes" [a_writer, .null, (defaultCEnv "encode_varint_u32" [.null, a_value] h).1] (defaultCEnv "encode_varint_u32" [.null, a_value] h).2).1

theorem c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_thm : c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_spec c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:152-159` (`binary_io_zstd_available`). -/
def c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_fn : CFunc :=
  { name := "binary_io_zstd_available"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 152
    lineEnd := 159
    params := []
    body := (.ret (.int 0)) }

def c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_fn [] h = (.int 0)

theorem c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_thm : c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_spec c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:162-169` (`binary_io_get_best_compression`). -/
def c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_fn : CFunc :=
  { name := "binary_io_get_best_compression"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 162
    lineEnd := 169
    params := []
    body := (.ret (.int 0)) }

def c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_fn [] h = (.int 0)

theorem c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_thm : c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_spec c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:176-212` (`writer_init_zstd`). -/
def c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_fn : CFunc :=
  { name := "writer_init_zstd"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 176
    lineEnd := 212
    params := ["writer"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "zstd compression requested but not available (HAVE_ZSTD not defined)")])) (.ret (.unop .neg (.int 1)))) }

def c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal),
    (callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_fn [a_writer] h).exc.isSome = true ∧
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_fn [a_writer] h = (evalUnOp .neg (.int 1))

theorem c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_thm : c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_spec c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:293-302` (`string_hash_func`). -/
def c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_fn : CFunc :=
  { name := "string_hash_func"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 293
    lineEnd := 302
    params := ["key"]
    body := (.seq (.assignLocal "str" (.var "key")) (.seq (.callAssign "hash" "PyObject_Hash" [(.var "str")]) (.seq (.ifElse (.binop .eq (.var "hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.ret (.var "hash"))))) }

def c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_fn [a_key] h).exc = none ∧ callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_fn [a_key] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [a_key] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_fn [a_key] h = (defaultCEnv "PyObject_Hash" [a_key] h).1))

theorem c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_thm : c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_spec c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:305-318` (`string_compare_func`). -/
def c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn : CFunc :=
  { name := "string_compare_func"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 305
    lineEnd := 318
    params := ["key1", "key2"]
    body := (.seq (.assignLocal "str1" (.var "key1")) (.seq (.assignLocal "str2" (.var "key2")) (.seq (.ifElse (.binop .eq (.var "str1") (.var "str2")) (.ret (.int 1)) .nop) (.seq (.callAssign "result" "PyObject_RichCompareBool" [(.var "str1"), (.var "str2"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.ret (.var "result"))))))) }

def c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_spec : Prop :=
  ∀ (h : CHeap) (a_key1 : CVal) (a_key2 : CVal),
    (((evalBinOp .eq a_key1 a_key2)).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn [a_key1, a_key2] h = (.int 1))) ∧
    (((evalBinOp .eq a_key1 a_key2)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_RichCompareBool" [a_key1, a_key2, (.int 2)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn [a_key1, a_key2] h).exc = none ∧ callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn [a_key1, a_key2] h = (.int 0))) ∧
    (((evalBinOp .eq a_key1 a_key2)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_RichCompareBool" [a_key1, a_key2, (.int 2)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn [a_key1, a_key2] h = (defaultCEnv "PyObject_RichCompareBool" [a_key1, a_key2, (.int 2)] h).1))

theorem c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_thm : c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_spec c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:321-324` (`string_key_destroy`). -/
def c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_fn : CFunc :=
  { name := "string_key_destroy"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 321
    lineEnd := 324
    params := ["key"]
    body := (.exprStmt (.call "Py_XDECREF" [(.var "key")])) }

def c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    (callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_fn [a_key] h).fields = ((defaultCEnv "Py_XDECREF" [a_key] h).2).fields ∧
    (callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_fn [a_key] h).exc = ((defaultCEnv "Py_XDECREF" [a_key] h).2).exc

theorem c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_thm : c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_spec c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:327-347` (`frame_key_hash_func`). -/
def c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_fn : CFunc :=
  { name := "frame_key_hash_func"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 327
    lineEnd := 347
    params := ["key"]
    body := (.seq (.assignLocal "fk" (.var "key")) (.seq (.assignLocal "hash" (.int 2166136261)) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "filename_idx"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "funcname_idx"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "lineno"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "end_lineno"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "column"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "end_column"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.seq (.assignLocal "hash" (.binop .bxor (.var "hash") (.field (.var "fk") "opcode"))) (.seq (.assignLocal "hash" (.binop .mul (.var "hash") (.int 16777619))) (.ret (.var "hash")))))))))))))))))) }

def c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_spec : Prop :=
  ∀ (h : CHeap) (o_key : Nat),
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_fn [(.ptr o_key)] h = (evalBinOp .mul (evalBinOp .bxor (evalBinOp .mul (evalBinOp .bxor (evalBinOp .mul (evalBinOp .bxor (evalBinOp .mul (evalBinOp .bxor (evalBinOp .mul (evalBinOp .bxor (evalBinOp .mul (evalBinOp .bxor (evalBinOp .mul (evalBinOp .bxor (.int 2166136261) (h.fields o_key "filename_idx")) (.int 16777619)) (h.fields o_key "funcname_idx")) (.int 16777619)) (h.fields o_key "lineno")) (.int 16777619)) (h.fields o_key "end_lineno")) (.int 16777619)) (h.fields o_key "column")) (.int 16777619)) (h.fields o_key "end_column")) (.int 16777619)) (h.fields o_key "opcode")) (.int 16777619))

theorem c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_thm : c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_spec c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:364-367` (`frame_key_destroy`). -/
def c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_fn : CFunc :=
  { name := "frame_key_destroy"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 364
    lineEnd := 367
    params := ["key"]
    body := (.exprStmt (.call "PyMem_Free" [(.var "key")])) }

def c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    (callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_fn [a_key] h).fields = ((defaultCEnv "PyMem_Free" [a_key] h).2).fields ∧
    (callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_fn [a_key] h).exc = ((defaultCEnv "PyMem_Free" [a_key] h).2).exc

theorem c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_thm : c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_spec c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_fn; c_wp

/-- Mirror of `Modules/sha2module.c:71-76` (`sha2_get_state`). -/
def c_Modules_sha2module_c_sha2_get_state_L71_fn : CFunc :=
  { name := "sha2_get_state"
    pyFile := "Modules/sha2module.c"
    lineStart := 71
    lineEnd := 76
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_sha2module_c_sha2_get_state_L71_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_sha2module_c_sha2_get_state_L71_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules_sha2module_c_sha2_get_state_L71_thm : c_Modules_sha2module_c_sha2_get_state_L71_spec := by unfold c_Modules_sha2module_c_sha2_get_state_L71_spec c_Modules_sha2module_c_sha2_get_state_L71_fn; c_wp

/-- Mirror of `Modules/sha2module.c:454-457` (`SHA256_get_block_size`). -/
def c_Modules_sha2module_c_SHA256_get_block_size_L454_fn : CFunc :=
  { name := "SHA256_get_block_size"
    pyFile := "Modules/sha2module.c"
    lineStart := 454
    lineEnd := 457
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 64)])) }

def c_Modules_sha2module_c_SHA256_get_block_size_L454_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha2module_c_SHA256_get_block_size_L454_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 64)] h).1

theorem c_Modules_sha2module_c_SHA256_get_block_size_L454_thm : c_Modules_sha2module_c_SHA256_get_block_size_L454_spec := by unfold c_Modules_sha2module_c_SHA256_get_block_size_L454_spec c_Modules_sha2module_c_SHA256_get_block_size_L454_fn; c_wp

/-- Mirror of `Modules/sha2module.c:460-463` (`SHA512_get_block_size`). -/
def c_Modules_sha2module_c_SHA512_get_block_size_L460_fn : CFunc :=
  { name := "SHA512_get_block_size"
    pyFile := "Modules/sha2module.c"
    lineStart := 460
    lineEnd := 463
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 128)])) }

def c_Modules_sha2module_c_SHA512_get_block_size_L460_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha2module_c_SHA512_get_block_size_L460_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 128)] h).1

theorem c_Modules_sha2module_c_SHA512_get_block_size_L460_thm : c_Modules_sha2module_c_SHA512_get_block_size_L460_spec := by unfold c_Modules_sha2module_c_SHA512_get_block_size_L460_spec c_Modules_sha2module_c_SHA512_get_block_size_L460_fn; c_wp

/-- Mirror of `Modules/sha2module.c:466-470` (`SHA256_get_digest_size`). -/
def c_Modules_sha2module_c_SHA256_get_digest_size_L466_fn : CFunc :=
  { name := "SHA256_get_digest_size"
    pyFile := "Modules/sha2module.c"
    lineStart := 466
    lineEnd := 470
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "digestsize")]))) }

def c_Modules_sha2module_c_SHA256_get_digest_size_L466_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha2module_c_SHA256_get_digest_size_L466_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "digestsize")] h).1

theorem c_Modules_sha2module_c_SHA256_get_digest_size_L466_thm : c_Modules_sha2module_c_SHA256_get_digest_size_L466_spec := by unfold c_Modules_sha2module_c_SHA256_get_digest_size_L466_spec c_Modules_sha2module_c_SHA256_get_digest_size_L466_fn; c_wp

/-- Mirror of `Modules/sha2module.c:473-477` (`SHA512_get_digest_size`). -/
def c_Modules_sha2module_c_SHA512_get_digest_size_L473_fn : CFunc :=
  { name := "SHA512_get_digest_size"
    pyFile := "Modules/sha2module.c"
    lineStart := 473
    lineEnd := 477
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "digestsize")]))) }

def c_Modules_sha2module_c_SHA512_get_digest_size_L473_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha2module_c_SHA512_get_digest_size_L473_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "digestsize")] h).1

theorem c_Modules_sha2module_c_SHA512_get_digest_size_L473_thm : c_Modules_sha2module_c_SHA512_get_digest_size_L473_spec := by unfold c_Modules_sha2module_c_SHA512_get_digest_size_L473_spec c_Modules_sha2module_c_SHA512_get_digest_size_L473_fn; c_wp

/-- Mirror of `Modules/sha2module.c:480-487` (`SHA256_get_name`). -/
def c_Modules_sha2module_c_SHA256_get_name_L480_fn : CFunc :=
  { name := "SHA256_get_name"
    pyFile := "Modules/sha2module.c"
    lineStart := 480
    lineEnd := 487
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "digestsize") (.int 28)) (.ret (.call "PyUnicode_FromStringAndSize" [(.str "sha224"), (.int 6)])) .nop) (.ret (.call "PyUnicode_FromStringAndSize" [(.str "sha256"), (.int 6)])))) }

def c_Modules_sha2module_c_SHA256_get_name_L480_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .eq (h.fields o_op "digestsize") (.int 28))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256_get_name_L480_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyUnicode_FromStringAndSize" [(.str "sha224"), (.int 6)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_op "digestsize") (.int 28))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA256_get_name_L480_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyUnicode_FromStringAndSize" [(.str "sha256"), (.int 6)] h).1))

theorem c_Modules_sha2module_c_SHA256_get_name_L480_thm : c_Modules_sha2module_c_SHA256_get_name_L480_spec := by unfold c_Modules_sha2module_c_SHA256_get_name_L480_spec c_Modules_sha2module_c_SHA256_get_name_L480_fn; c_wp

/-- Mirror of `Modules/sha2module.c:490-497` (`SHA512_get_name`). -/
def c_Modules_sha2module_c_SHA512_get_name_L490_fn : CFunc :=
  { name := "SHA512_get_name"
    pyFile := "Modules/sha2module.c"
    lineStart := 490
    lineEnd := 497
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "digestsize") (.int 64)) (.ret (.call "PyUnicode_FromStringAndSize" [(.str "sha512"), (.int 6)])) .nop) (.ret (.call "PyUnicode_FromStringAndSize" [(.str "sha384"), (.int 6)])))) }

def c_Modules_sha2module_c_SHA512_get_name_L490_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalBinOp .eq (h.fields o_op "digestsize") (.int 64))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512_get_name_L490_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyUnicode_FromStringAndSize" [(.str "sha512"), (.int 6)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_op "digestsize") (.int 64))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA512_get_name_L490_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyUnicode_FromStringAndSize" [(.str "sha384"), (.int 6)] h).1))

theorem c_Modules_sha2module_c_SHA512_get_name_L490_thm : c_Modules_sha2module_c_SHA512_get_name_L490_spec := by unfold c_Modules_sha2module_c_SHA512_get_name_L490_spec c_Modules_sha2module_c_SHA512_get_name_L490_fn; c_wp

/-- Mirror of `Modules/sha2module.c:833-836` (`_sha2_free`). -/
def c_Modules_sha2module_c__sha2_free_L833_fn : CFunc :=
  { name := "_sha2_free"
    pyFile := "Modules/sha2module.c"
    lineStart := 833
    lineEnd := 836
    params := ["module"]
    body := (.exprStmt (.call "_sha2_clear" [(.var "module")])) }

def c_Modules_sha2module_c__sha2_free_L833_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_sha2module_c__sha2_free_L833_fn [a_module] h).fields = ((defaultCEnv "_sha2_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_sha2module_c__sha2_free_L833_fn [a_module] h).exc = ((defaultCEnv "_sha2_clear" [a_module] h).2).exc

theorem c_Modules_sha2module_c__sha2_free_L833_thm : c_Modules_sha2module_c__sha2_free_L833_spec := by unfold c_Modules_sha2module_c__sha2_free_L833_spec c_Modules_sha2module_c__sha2_free_L833_fn; c_wp

/-- Mirror of `Python/traceback.c:113-127` (`tb_new_impl`). -/
def c_Python_traceback_c_tb_new_impl_L113_fn : CFunc :=
  { name := "tb_new_impl"
    pyFile := "Python/traceback.c"
    lineStart := 113
    lineEnd := 127
    params := ["type", "tb_next", "tb_frame", "tb_lasti", "tb_lineno"]
    body := (.seq (.ifElse (.binop .eq (.var "tb_next") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "tb_next" (.int 0)) (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "tb_next"), (.unop .addr (.var "PyTraceBack_Type"))])) (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected traceback object or None, got '%s'"), (.field (.call "__cwp_Py_TYPE" [(.var "tb_next")]) "tp_name")])) .nop)) (.ret (.call "tb_create_raw" [(.var "tb_next"), (.var "tb_frame"), (.var "tb_lasti"), (.var "tb_lineno")]))) }

def c_Python_traceback_c_tb_new_impl_L113_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_tb_next : Nat) (a_tb_frame : CVal) (a_tb_lasti : CVal) (a_tb_lineno : CVal),
    (((evalBinOp .eq (.ptr o_tb_next) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_new_impl_L113_fn [a_type, (.ptr o_tb_next), a_tb_frame, a_tb_lasti, a_tb_lineno] h = (defaultCEnv "tb_create_raw" [(.int 0), a_tb_frame, a_tb_lasti, a_tb_lineno] h).1)) ∧
    (((evalBinOp .eq (.ptr o_tb_next) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_tb_next), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Python_traceback_c_tb_new_impl_L113_fn [a_type, (.ptr o_tb_next), a_tb_frame, a_tb_lasti, a_tb_lineno] h = (defaultCEnv "PyErr_Format" [.null, (.str "expected traceback object or None, got '%s'"), (match ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_tb_next), (evalUnOp .addr .null)] h).2.fields o_tb_next "__type__") with | CVal.ptr o => (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_tb_next), (evalUnOp .addr .null)] h).2.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v])] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_tb_next), (evalUnOp .addr .null)] h).2).1)) ∧
    (((evalBinOp .eq (.ptr o_tb_next) (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_tb_next), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Python_traceback_c_tb_new_impl_L113_fn [a_type, (.ptr o_tb_next), a_tb_frame, a_tb_lasti, a_tb_lineno] h = (defaultCEnv "tb_create_raw" [(.ptr o_tb_next), a_tb_frame, a_tb_lasti, a_tb_lineno] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_tb_next), (evalUnOp .addr .null)] h).2).1))

theorem c_Python_traceback_c_tb_new_impl_L113_thm : c_Python_traceback_c_tb_new_impl_L113_spec := by unfold c_Python_traceback_c_tb_new_impl_L113_spec c_Python_traceback_c_tb_new_impl_L113_fn; c_wp

/-- Mirror of `Python/traceback.c:130-134` (`tb_dir`). -/
def c_Python_traceback_c_tb_dir_L130_fn : CFunc :=
  { name := "tb_dir"
    pyFile := "Python/traceback.c"
    lineStart := 130
    lineEnd := 134
    params := ["_unused_self", "_unused_ignored"]
    body := (.ret (.call "Py_BuildValue" [(.str "[ssss]"), (.str "tb_frame"), (.str "tb_next"), (.str "tb_lasti"), (.str "tb_lineno")])) }

def c_Python_traceback_c_tb_dir_L130_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Python_traceback_c_tb_dir_L130_fn [a__unused_self, a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "[ssss]"), (.str "tb_frame"), (.str "tb_next"), (.str "tb_lasti"), (.str "tb_lineno")] h).1

theorem c_Python_traceback_c_tb_dir_L130_thm : c_Python_traceback_c_tb_dir_L130_spec := by unfold c_Python_traceback_c_tb_dir_L130_spec c_Python_traceback_c_tb_dir_L130_fn; c_wp

/-- Mirror of `Python/traceback.c:143-151` (`traceback_tb_next_get_impl`). -/
def c_Python_traceback_c_traceback_tb_next_get_impl_L143_fn : CFunc :=
  { name := "traceback_tb_next_get_impl"
    pyFile := "Python/traceback.c"
    lineStart := 143
    lineEnd := 151
    params := ["self"]
    body := (.seq (.assignLocal "ret" (.field (.var "self") "tb_next")) (.seq (.ifElse (.unop .not (.var "ret")) (.assignLocal "ret" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "ret")])))) }

def c_Python_traceback_c_traceback_tb_next_get_impl_L143_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "tb_next"))).truthy = true → (callCFuncRet c_Python_traceback_c_traceback_tb_next_get_impl_L143_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] h).1)) ∧
    (((evalUnOp .not (h.fields o_self "tb_next"))).truthy = false → (callCFuncRet c_Python_traceback_c_traceback_tb_next_get_impl_L143_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "tb_next")] h).1))

theorem c_Python_traceback_c_traceback_tb_next_get_impl_L143_thm : c_Python_traceback_c_traceback_tb_next_get_impl_L143_spec := by unfold c_Python_traceback_c_traceback_tb_next_get_impl_L143_spec c_Python_traceback_c_traceback_tb_next_get_impl_L143_fn; c_wp

/-- Mirror of `Python/traceback.c:163-174` (`tb_lineno_get`). -/
def c_Python_traceback_c_tb_lineno_get_L163_fn : CFunc :=
  { name := "tb_lineno_get"
    pyFile := "Python/traceback.c"
    lineStart := 163
    lineEnd := 174
    params := ["op", "_unused__"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "lineno" (.field (.var "self") "tb_lineno")) (.seq (.ifElse (.binop .eq (.var "lineno") (.unop .neg (.int 1))) (.seq (.callAssign "lineno" "tb_get_lineno" [(.var "op")]) (.ifElse (.binop .lt (.var "lineno") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop)) .nop) (.ret (.call "PyLong_FromLong" [(.var "lineno")]))))) }

def c_Python_traceback_c_tb_lineno_get_L163_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused__ : CVal),
    (((evalBinOp .eq (h.fields o_op "tb_lineno") (evalUnOp .neg (.int 1)))).truthy = true → ((evalBinOp .lt (defaultCEnv "tb_get_lineno" [(.ptr o_op)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c_tb_lineno_get_L163_fn [(.ptr o_op), a__unused__] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (h.fields o_op "tb_lineno") (evalUnOp .neg (.int 1)))).truthy = true → ((evalBinOp .lt (defaultCEnv "tb_get_lineno" [(.ptr o_op)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_traceback_c_tb_lineno_get_L163_fn [(.ptr o_op), a__unused__] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "tb_get_lineno" [(.ptr o_op)] h).1] (defaultCEnv "tb_get_lineno" [(.ptr o_op)] h).2).1)) ∧
    (((evalBinOp .eq (h.fields o_op "tb_lineno") (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_traceback_c_tb_lineno_get_L163_fn [(.ptr o_op), a__unused__] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "tb_lineno")] h).1))

theorem c_Python_traceback_c_tb_lineno_get_L163_thm : c_Python_traceback_c_tb_lineno_get_L163_spec := by unfold c_Python_traceback_c_tb_lineno_get_L163_spec c_Python_traceback_c_tb_lineno_get_L163_fn; c_wp

/-- Mirror of `Python/traceback.c:637-641` (`_Py_DisplaySourceLine`). -/
def c_Python_traceback_c__Py_DisplaySourceLine_L637_fn : CFunc :=
  { name := "_Py_DisplaySourceLine"
    pyFile := "Python/traceback.c"
    lineStart := 637
    lineEnd := 641
    params := ["f", "filename", "lineno", "indent", "truncation", "line"]
    body := (.ret (.call "display_source_line" [(.var "f"), (.var "filename"), (.var "lineno"), (.var "indent"), (.var "truncation"), (.var "line")])) }

def c_Python_traceback_c__Py_DisplaySourceLine_L637_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_filename : CVal) (a_lineno : CVal) (a_indent : CVal) (a_truncation : CVal) (a_line : CVal),
    callCFuncRet c_Python_traceback_c__Py_DisplaySourceLine_L637_fn [a_f, a_filename, a_lineno, a_indent, a_truncation, a_line] h = (defaultCEnv "display_source_line" [a_f, a_filename, a_lineno, a_indent, a_truncation, a_line] h).1

theorem c_Python_traceback_c__Py_DisplaySourceLine_L637_thm : c_Python_traceback_c__Py_DisplaySourceLine_L637_spec := by unfold c_Python_traceback_c__Py_DisplaySourceLine_L637_spec c_Python_traceback_c__Py_DisplaySourceLine_L637_fn; c_wp

/-- Mirror of `Python/traceback.c:648-656` (`ignore_source_errors`). -/
def c_Python_traceback_c_ignore_source_errors_L648_fn : CFunc :=
  { name := "ignore_source_errors"
    pyFile := "Python/traceback.c"
    lineStart := 648
    lineEnd := 656
    params := []
    body := (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyboardInterrupt")]) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "PyErr_Clear" []))) .nop) (.ret (.int 0))) }

def c_Python_traceback_c_ignore_source_errors_L648_spec : Prop :=
  ∀ (h : CHeap),
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyErr_Occurred" [] h).2).1).truthy = true → (callCFuncRet c_Python_traceback_c_ignore_source_errors_L648_fn [] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyErr_Occurred" [] h).2).1).truthy = false → ((callCFuncHeap c_Python_traceback_c_ignore_source_errors_L648_fn [] h).exc = none ∧ callCFuncRet c_Python_traceback_c_ignore_source_errors_L648_fn [] h = (.int 0))) ∧
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = false → (callCFuncRet c_Python_traceback_c_ignore_source_errors_L648_fn [] h = (.int 0)))

theorem c_Python_traceback_c_ignore_source_errors_L648_thm : c_Python_traceback_c_ignore_source_errors_L648_spec := by unfold c_Python_traceback_c_ignore_source_errors_L648_spec c_Python_traceback_c_ignore_source_errors_L648_fn; c_wp

/-- Mirror of `Python/traceback.c:818-822` (`PyTraceBack_Print`). -/
def c_Python_traceback_c_PyTraceBack_Print_L818_fn : CFunc :=
  { name := "PyTraceBack_Print"
    pyFile := "Python/traceback.c"
    lineStart := 818
    lineEnd := 822
    params := ["v", "f"]
    body := (.seq (.assignLocal "header" (.str "Traceback (most recent call last):\\n")) (.ret (.call "_PyTraceBack_Print" [(.var "v"), (.var "header"), (.var "f")]))) }

def c_Python_traceback_c_PyTraceBack_Print_L818_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_f : CVal),
    callCFuncRet c_Python_traceback_c_PyTraceBack_Print_L818_fn [a_v, a_f] h = (defaultCEnv "_PyTraceBack_Print" [a_v, (.str "Traceback (most recent call last):\\n"), a_f] h).1

theorem c_Python_traceback_c_PyTraceBack_Print_L818_thm : c_Python_traceback_c_PyTraceBack_Print_L818_spec := by unfold c_Python_traceback_c_PyTraceBack_Print_L818_spec c_Python_traceback_c_PyTraceBack_Print_L818_fn; c_wp

/-- Mirror of `Python/traceback.c:1109-1112` (`interp_is_freed`). -/
def c_Python_traceback_c_interp_is_freed_L1109_fn : CFunc :=
  { name := "interp_is_freed"
    pyFile := "Python/traceback.c"
    lineStart := 1109
    lineEnd := 1112
    params := ["interp"]
    body := (.ret (.call "_PyMem_IsPtrFreed" [(.var "interp")])) }

def c_Python_traceback_c_interp_is_freed_L1109_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    callCFuncRet c_Python_traceback_c_interp_is_freed_L1109_fn [a_interp] h = (defaultCEnv "_PyMem_IsPtrFreed" [a_interp] h).1

theorem c_Python_traceback_c_interp_is_freed_L1109_thm : c_Python_traceback_c_interp_is_freed_L1109_spec := by unfold c_Python_traceback_c_interp_is_freed_L1109_spec c_Python_traceback_c_interp_is_freed_L1109_fn; c_wp

/-- Mirror of `Python/traceback.c:1172-1176` (`PyUnstable_DumpTraceback`). -/
def c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_fn : CFunc :=
  { name := "PyUnstable_DumpTraceback"
    pyFile := "Python/traceback.c"
    lineStart := 1172
    lineEnd := 1176
    params := ["fd", "tstate"]
    body := (.seq (.exprStmt (.call "dump_traceback" [(.var "fd"), (.var "tstate"), (.int 1)])) (.ret (.int 0))) }

def c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_tstate : CVal),
    callCFuncRet c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_fn [a_fd, a_tstate] h = (.int 0)

theorem c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_thm : c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_spec := by unfold c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_spec c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_fn; c_wp

/-- Mirror of `Python/traceback.c:1455-1462` (`_Py_InitDumpStack`). -/
def c_Python_traceback_c__Py_InitDumpStack_L1455_fn : CFunc :=
  { name := "_Py_InitDumpStack"
    pyFile := "Python/traceback.c"
    lineStart := 1455
    lineEnd := 1462
    params := []
    body := (.exprStmt (.call "backtrace" [(.var "callstack"), (.int 1)])) }

def c_Python_traceback_c__Py_InitDumpStack_L1455_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_traceback_c__Py_InitDumpStack_L1455_fn [] h).fields = ((defaultCEnv "backtrace" [.null, (.int 1)] h).2).fields ∧
    (callCFuncHeap c_Python_traceback_c__Py_InitDumpStack_L1455_fn [] h).exc = ((defaultCEnv "backtrace" [.null, (.int 1)] h).2).exc

theorem c_Python_traceback_c__Py_InitDumpStack_L1455_thm : c_Python_traceback_c__Py_InitDumpStack_L1455_spec := by unfold c_Python_traceback_c__Py_InitDumpStack_L1455_spec c_Python_traceback_c__Py_InitDumpStack_L1455_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:94-97` (`_PyFileIO_closed`). -/
def c_Modules__io_fileio_c__PyFileIO_closed_L94_fn : CFunc :=
  { name := "_PyFileIO_closed"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 94
    lineEnd := 97
    params := ["self"]
    body := (.ret (.binop .lt (.field (.var "self") "fd") (.int 0))) }

def c_Modules__io_fileio_c__PyFileIO_closed_L94_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__io_fileio_c__PyFileIO_closed_L94_fn [(.ptr o_self)] h = (evalBinOp .lt (h.fields o_self "fd") (.int 0))

theorem c_Modules__io_fileio_c__PyFileIO_closed_L94_thm : c_Modules__io_fileio_c__PyFileIO_closed_L94_spec := by unfold c_Modules__io_fileio_c__PyFileIO_closed_L94_spec c_Modules__io_fileio_c__PyFileIO_closed_L94_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:103-118` (`fileio_dealloc_warn`). -/
def c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn : CFunc :=
  { name := "fileio_dealloc_warn"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 103
    lineEnd := 118
    params := ["op", "source"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .and (.binop .ge (.field (.var "self") "fd") (.int 0)) (.field (.var "self") "closefd")) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.call "PyErr_ResourceWarning" [(.var "source"), (.int 1), (.str "unclosed file %R"), (.var "source")]) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_Warning")]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while finalizing file %R"), (.var "self")])) .nop) .nop) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__io_fileio_c_fileio_dealloc_warn_L103_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_source : CVal),
    (((evalBinOp .and (evalBinOp .ge (h.fields o_op "fd") (.int 0)) (h.fields o_op "closefd"))).truthy = true → ((defaultCEnv "PyErr_ResourceWarning" [a_source, (.int 1), (.str "unclosed file %R"), a_source] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyErr_ResourceWarning" [a_source, (.int 1), (.str "unclosed file %R"), a_source] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1).truthy = true → (callCFuncRet c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn [(.ptr o_op), a_source] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalBinOp .ge (h.fields o_op "fd") (.int 0)) (h.fields o_op "closefd"))).truthy = true → ((defaultCEnv "PyErr_ResourceWarning" [a_source, (.int 1), (.str "unclosed file %R"), a_source] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyErr_ResourceWarning" [a_source, (.int 1), (.str "unclosed file %R"), a_source] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1).truthy = false → (callCFuncRet c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn [(.ptr o_op), a_source] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalBinOp .ge (h.fields o_op "fd") (.int 0)) (h.fields o_op "closefd"))).truthy = true → ((defaultCEnv "PyErr_ResourceWarning" [a_source, (.int 1), (.str "unclosed file %R"), a_source] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1).truthy = false → (callCFuncRet c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn [(.ptr o_op), a_source] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .and (evalBinOp .ge (h.fields o_op "fd") (.int 0)) (h.fields o_op "closefd"))).truthy = false → (callCFuncRet c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn [(.ptr o_op), a_source] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__io_fileio_c_fileio_dealloc_warn_L103_thm : c_Modules__io_fileio_c_fileio_dealloc_warn_L103_spec := by unfold c_Modules__io_fileio_c_fileio_dealloc_warn_L103_spec c_Modules__io_fileio_c_fileio_dealloc_warn_L103_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:589-593` (`err_closed`). -/
def c_Modules__io_fileio_c_err_closed_L589_fn : CFunc :=
  { name := "err_closed"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 589
    lineEnd := 593
    params := []
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on closed file")])) (.ret (.int 0))) }

def c_Modules__io_fileio_c_err_closed_L589_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Modules__io_fileio_c_err_closed_L589_fn [] h).exc.isSome = true ∧
    callCFuncRet c_Modules__io_fileio_c_err_closed_L589_fn [] h = (.int 0)

theorem c_Modules__io_fileio_c_err_closed_L589_thm : c_Modules__io_fileio_c_err_closed_L589_spec := by unfold c_Modules__io_fileio_c_err_closed_L589_spec c_Modules__io_fileio_c_err_closed_L589_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:596-600` (`err_mode`). -/
def c_Modules__io_fileio_c_err_mode_L596_fn : CFunc :=
  { name := "err_mode"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 596
    lineEnd := 600
    params := ["state", "action"]
    body := (.ret (.call "PyErr_Format" [(.field (.var "state") "unsupported_operation"), (.str "File not open for %s"), (.var "action")])) }

def c_Modules__io_fileio_c_err_mode_L596_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_action : CVal),
    callCFuncRet c_Modules__io_fileio_c_err_mode_L596_fn [(.ptr o_state), a_action] h = (defaultCEnv "PyErr_Format" [(h.fields o_state "unsupported_operation"), (.str "File not open for %s"), a_action] h).1

theorem c_Modules__io_fileio_c_err_mode_L596_thm : c_Modules__io_fileio_c_err_mode_L596_spec := by unfold c_Modules__io_fileio_c_err_mode_L596_spec c_Modules__io_fileio_c_err_mode_L596_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:609-615` (`_io_FileIO_fileno_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_fn : CFunc :=
  { name := "_io_FileIO_fileno_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 609
    lineEnd := 615
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "fd")]))) }

def c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_fn [(.ptr o_self)] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_self "fd")] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_thm : c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_spec := by unfold c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_spec c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:624-630` (`_io_FileIO_readable_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_fn : CFunc :=
  { name := "_io_FileIO_readable_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 624
    lineEnd := 630
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "readable")]))) }

def c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_fn [(.ptr o_self)] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "readable")] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_thm : c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_spec := by unfold c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_spec c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:639-645` (`_io_FileIO_writable_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_fn : CFunc :=
  { name := "_io_FileIO_writable_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 639
    lineEnd := 645
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "writable")]))) }

def c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_fn [(.ptr o_self)] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "writable")] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_thm : c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_spec := by unfold c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_spec c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_fn; c_wp

/-- Mirror of `Modules/_io/fileio.c:654-671` (`_io_FileIO_seekable_impl`). -/
def c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn : CFunc :=
  { name := "_io_FileIO_seekable_impl"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 654
    lineEnd := 671
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.field (.var "self") "fd") (.int 0)) (.ret (.call "err_closed" [])) .nop) (.seq (.ifElse (.binop .lt (.field (.var "self") "seekable") (.int 0)) (.seq (.callAssign "pos" "portable_lseek" [(.var "self"), (.int 0), (.int 1), (.int 0)]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.var "pos") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "Py_DECREF" [(.var "pos")]))))) .nop) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "seekable")])))) }

def c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn [(.ptr o_self)] h = (defaultCEnv "err_closed" [] h).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_self "seekable") (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn [(.ptr o_self)] h).exc = none ∧ callCFuncRet c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(((defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).2.setExc none).fields o_self "seekable")] ((defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).2.setExc none)).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_self "seekable") (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [((defaultCEnv "Py_DECREF" [(defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).1] (defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).2).2.fields o_self "seekable")] (defaultCEnv "Py_DECREF" [(defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).1] (defaultCEnv "portable_lseek" [(.ptr o_self), (.int 0), (.int 1), (.int 0)] h).2).2).1)) ∧
    (((evalBinOp .lt (h.fields o_self "fd") (.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_self "seekable") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "seekable")] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_thm : c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_spec := by unfold c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_spec c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-writer-write-varint-u32-L139"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["writer_write_varint_u32"]
    statement := "writer_write_varint_u32 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:139-144"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_writer_write_varint_u32_L139_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-binary-io-zstd-available-L152"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["binary_io_zstd_available"]
    statement := "binary_io_zstd_available satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:152-159"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_binary_io_zstd_available_L152_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-binary-io-get-best-co-29df40-L162"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["binary_io_get_best_compression"]
    statement := "binary_io_get_best_compression satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:162-169"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_binary_io_get_best_compression_L162_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-writer-init-zstd-L176"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["writer_init_zstd"]
    statement := "writer_init_zstd satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:176-212"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_writer_init_zstd_L176_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-string-hash-func-L293"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["string_hash_func"]
    statement := "string_hash_func satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_writer.c:293-302"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_string_hash_func_L293_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-string-compare-func-L305"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["string_compare_func"]
    statement := "string_compare_func satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_writer.c:305-318"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_string_compare_func_L305_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-string-key-destroy-L321"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["string_key_destroy"]
    statement := "string_key_destroy satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:321-324"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_string_key_destroy_L321_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-frame-key-hash-func-L327"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["frame_key_hash_func"]
    statement := "frame_key_hash_func satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:327-347"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_frame_key_hash_func_L327_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-frame-key-destroy-L364"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["frame_key_destroy"]
    statement := "frame_key_destroy satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:364-367"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_frame_key_destroy_L364_thm },
  { id := "c-wp-Modules-sha2module-c-sha2-get-state-L71"
    pyFile := "Modules/sha2module.c"
    pyFns := ["sha2_get_state"]
    statement := "sha2_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:71-76"
    status := .proven
    prop := ``c_Modules_sha2module_c_sha2_get_state_L71_spec
    thm := some ``c_Modules_sha2module_c_sha2_get_state_L71_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256-get-block-size-L454"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256_get_block_size"]
    statement := "SHA256_get_block_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:454-457"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256_get_block_size_L454_spec
    thm := some ``c_Modules_sha2module_c_SHA256_get_block_size_L454_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512-get-block-size-L460"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512_get_block_size"]
    statement := "SHA512_get_block_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:460-463"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512_get_block_size_L460_spec
    thm := some ``c_Modules_sha2module_c_SHA512_get_block_size_L460_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256-get-digest-size-L466"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256_get_digest_size"]
    statement := "SHA256_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:466-470"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256_get_digest_size_L466_spec
    thm := some ``c_Modules_sha2module_c_SHA256_get_digest_size_L466_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512-get-digest-size-L473"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512_get_digest_size"]
    statement := "SHA512_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:473-477"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512_get_digest_size_L473_spec
    thm := some ``c_Modules_sha2module_c_SHA512_get_digest_size_L473_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256-get-name-L480"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256_get_name"]
    statement := "SHA256_get_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha2module.c:480-487"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256_get_name_L480_spec
    thm := some ``c_Modules_sha2module_c_SHA256_get_name_L480_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512-get-name-L490"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512_get_name"]
    statement := "SHA512_get_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha2module.c:490-497"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512_get_name_L490_spec
    thm := some ``c_Modules_sha2module_c_SHA512_get_name_L490_thm },
  { id := "c-wp-Modules-sha2module-c-sha2-free-L833"
    pyFile := "Modules/sha2module.c"
    pyFns := ["_sha2_free"]
    statement := "_sha2_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/sha2module.c:833-836"
    status := .proven
    prop := ``c_Modules_sha2module_c__sha2_free_L833_spec
    thm := some ``c_Modules_sha2module_c__sha2_free_L833_thm },
  { id := "c-wp-Python-traceback-c-tb-new-impl-L113"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_new_impl"]
    statement := "tb_new_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/traceback.c:113-127"
    status := .proven
    prop := ``c_Python_traceback_c_tb_new_impl_L113_spec
    thm := some ``c_Python_traceback_c_tb_new_impl_L113_thm },
  { id := "c-wp-Python-traceback-c-tb-dir-L130"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_dir"]
    statement := "tb_dir satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:130-134"
    status := .proven
    prop := ``c_Python_traceback_c_tb_dir_L130_spec
    thm := some ``c_Python_traceback_c_tb_dir_L130_thm },
  { id := "c-wp-Python-traceback-c-traceback-tb-next-get-impl-L143"
    pyFile := "Python/traceback.c"
    pyFns := ["traceback_tb_next_get_impl"]
    statement := "traceback_tb_next_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/traceback.c:143-151"
    status := .proven
    prop := ``c_Python_traceback_c_traceback_tb_next_get_impl_L143_spec
    thm := some ``c_Python_traceback_c_traceback_tb_next_get_impl_L143_thm },
  { id := "c-wp-Python-traceback-c-tb-lineno-get-L163"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_lineno_get"]
    statement := "tb_lineno_get satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/traceback.c:163-174"
    status := .proven
    prop := ``c_Python_traceback_c_tb_lineno_get_L163_spec
    thm := some ``c_Python_traceback_c_tb_lineno_get_L163_thm },
  { id := "c-wp-Python-traceback-c-Py-DisplaySourceLine-L637"
    pyFile := "Python/traceback.c"
    pyFns := ["_Py_DisplaySourceLine"]
    statement := "_Py_DisplaySourceLine satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:637-641"
    status := .proven
    prop := ``c_Python_traceback_c__Py_DisplaySourceLine_L637_spec
    thm := some ``c_Python_traceback_c__Py_DisplaySourceLine_L637_thm },
  { id := "c-wp-Python-traceback-c-ignore-source-errors-L648"
    pyFile := "Python/traceback.c"
    pyFns := ["ignore_source_errors"]
    statement := "ignore_source_errors satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/traceback.c:648-656"
    status := .proven
    prop := ``c_Python_traceback_c_ignore_source_errors_L648_spec
    thm := some ``c_Python_traceback_c_ignore_source_errors_L648_thm },
  { id := "c-wp-Python-traceback-c-PyTraceBack-Print-L818"
    pyFile := "Python/traceback.c"
    pyFns := ["PyTraceBack_Print"]
    statement := "PyTraceBack_Print satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:818-822"
    status := .proven
    prop := ``c_Python_traceback_c_PyTraceBack_Print_L818_spec
    thm := some ``c_Python_traceback_c_PyTraceBack_Print_L818_thm },
  { id := "c-wp-Python-traceback-c-interp-is-freed-L1109"
    pyFile := "Python/traceback.c"
    pyFns := ["interp_is_freed"]
    statement := "interp_is_freed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:1109-1112"
    status := .proven
    prop := ``c_Python_traceback_c_interp_is_freed_L1109_spec
    thm := some ``c_Python_traceback_c_interp_is_freed_L1109_thm },
  { id := "c-wp-Python-traceback-c-PyUnstable-DumpTraceback-L1172"
    pyFile := "Python/traceback.c"
    pyFns := ["PyUnstable_DumpTraceback"]
    statement := "PyUnstable_DumpTraceback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:1172-1176"
    status := .proven
    prop := ``c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_spec
    thm := some ``c_Python_traceback_c_PyUnstable_DumpTraceback_L1172_thm },
  { id := "c-wp-Python-traceback-c-Py-InitDumpStack-L1455"
    pyFile := "Python/traceback.c"
    pyFns := ["_Py_InitDumpStack"]
    statement := "_Py_InitDumpStack satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/traceback.c:1455-1462"
    status := .proven
    prop := ``c_Python_traceback_c__Py_InitDumpStack_L1455_spec
    thm := some ``c_Python_traceback_c__Py_InitDumpStack_L1455_thm },
  { id := "c-wp-Modules-io-fileio-c-PyFileIO-closed-L94"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_PyFileIO_closed"]
    statement := "_PyFileIO_closed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/fileio.c:94-97"
    status := .proven
    prop := ``c_Modules__io_fileio_c__PyFileIO_closed_L94_spec
    thm := some ``c_Modules__io_fileio_c__PyFileIO_closed_L94_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-dealloc-warn-L103"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_dealloc_warn"]
    statement := "fileio_dealloc_warn satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/fileio.c:103-118"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_dealloc_warn_L103_spec
    thm := some ``c_Modules__io_fileio_c_fileio_dealloc_warn_L103_thm },
  { id := "c-wp-Modules-io-fileio-c-err-closed-L589"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["err_closed"]
    statement := "err_closed satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/fileio.c:589-593"
    status := .proven
    prop := ``c_Modules__io_fileio_c_err_closed_L589_spec
    thm := some ``c_Modules__io_fileio_c_err_closed_L589_thm },
  { id := "c-wp-Modules-io-fileio-c-err-mode-L596"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["err_mode"]
    statement := "err_mode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/fileio.c:596-600"
    status := .proven
    prop := ``c_Modules__io_fileio_c_err_mode_L596_spec
    thm := some ``c_Modules__io_fileio_c_err_mode_L596_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-fileno-impl-L609"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_fileno_impl"]
    statement := "_io_FileIO_fileno_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:609-615"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_fileno_impl_L609_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-readable-impl-L624"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_readable_impl"]
    statement := "_io_FileIO_readable_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:624-630"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_readable_impl_L624_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-writable-impl-L639"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_writable_impl"]
    statement := "_io_FileIO_writable_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:639-645"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_writable_impl_L639_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-seekable-impl-L654"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_seekable_impl"]
    statement := "_io_FileIO_seekable_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/fileio.c:654-671"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_seekable_impl_L654_thm }
]

end PyLean.CWP.CWave6a
