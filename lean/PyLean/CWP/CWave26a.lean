import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/hmacmodule.c:1153-1157` (`_hmac_compute_md5_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_fn : CFunc :=
  { name := "_hmac_compute_md5_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1153
    lineEnd := 1157
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_md5" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 16)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_md5" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 16)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_thm : c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_spec c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1169-1173` (`_hmac_compute_sha1_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_fn : CFunc :=
  { name := "_hmac_compute_sha1_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1169
    lineEnd := 1173
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha1" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 20)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha1" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 20)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_thm : c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_spec c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1185-1189` (`_hmac_compute_sha2_224_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_fn : CFunc :=
  { name := "_hmac_compute_sha2_224_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1185
    lineEnd := 1189
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha2_224" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 28)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha2_224" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 28)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_thm : c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_spec c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1201-1205` (`_hmac_compute_sha2_256_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_fn : CFunc :=
  { name := "_hmac_compute_sha2_256_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1201
    lineEnd := 1205
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha2_256" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 32)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha2_256" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 32)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_thm : c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_spec c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1217-1221` (`_hmac_compute_sha2_384_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_fn : CFunc :=
  { name := "_hmac_compute_sha2_384_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1217
    lineEnd := 1221
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha2_384" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 48)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha2_384" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 48)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_thm : c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_spec c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1233-1237` (`_hmac_compute_sha2_512_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_fn : CFunc :=
  { name := "_hmac_compute_sha2_512_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1233
    lineEnd := 1237
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha2_512" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 64)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha2_512" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 64)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_thm : c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_spec c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1249-1253` (`_hmac_compute_sha3_224_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_fn : CFunc :=
  { name := "_hmac_compute_sha3_224_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1249
    lineEnd := 1253
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha3_224" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 28)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha3_224" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 28)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_thm : c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_spec c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1265-1269` (`_hmac_compute_sha3_256_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_fn : CFunc :=
  { name := "_hmac_compute_sha3_256_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1265
    lineEnd := 1269
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha3_256" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 32)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha3_256" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 32)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_thm : c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_spec c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:470-486` (`_hacl_hmac_state_update`). -/
def c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_fn (fuel : Nat) : CFunc :=
  { name := "_hacl_hmac_state_update"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 470
    lineEnd := 486
    params := ["state", "buf", "len"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 4294967295)) (.seq (.callAssign "code" "_hacl_hmac_state_update_once" [(.var "state"), (.var "buf"), (.int 4294967295)]) (.seq (.ifElse (.binop .ne (.var "code") (.int 0)) (.ret (.var "code")) .nop) (.seq (.assignLocal "buf" (.binop .add (.var "buf") (.int 4294967295))) (.assignLocal "len" (.binop .sub (.var "len") (.int 4294967295))))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_hacl_hmac_state_update_once" [(.var "state"), (.var "buf"), (.var "len")]))))) }

def c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "_hacl_hmac_state_update_once" [a_state, a_buf, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → (callCFuncRet (c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_fn (fuel + 2)) [a_state, a_buf, a_len] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_hacl_hmac_state_update_once" [a_state, a_buf, (CVal.int 4294967295)] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_fn (fuel + 2)) [a_state, a_buf, a_len] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_hacl_hmac_state_update_once" [a_state, a_buf, (CVal.int 4294967295)] h; let s_2 := defaultCEnv "_hacl_hmac_state_update_once" [a_state, (evalBinOp .add a_buf (CVal.int 4294967295)), (evalBinOp .sub a_len (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub a_len (CVal.int 4294967295)) (CVal.int 4294967295))).truthy = false → (callCFuncRet (c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_fn (fuel + 2)) [a_state, a_buf, a_len] h = s_2.1)))

theorem c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_thm : c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_spec := by unfold c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_spec c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:671-681` (`hmac_new_object`). -/
def c_Modules_hmacmodule_c_hmac_new_object_L671_fn : CFunc :=
  { name := "hmac_new_object"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 671
    lineEnd := 681
    params := ["tp"]
    body := (.seq (.callAssign "self" "tp_alloc" [(.var "tp"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "self") "kind" (.int (-1))) (.ret (.var "self")))))) }

def c_Modules_hmacmodule_c_hmac_new_object_L671_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_tp, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmac_new_object_L671_fn [a_tp] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_tp, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_hmac_new_object_L671_fn [a_tp] h = s_1.1)))

theorem c_Modules_hmacmodule_c_hmac_new_object_L671_thm : c_Modules_hmacmodule_c_hmac_new_object_L671_spec := by unfold c_Modules_hmacmodule_c_hmac_new_object_L671_spec c_Modules_hmacmodule_c_hmac_new_object_L671_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:690-704` (`hmac_set_hinfo`). -/
def c_Modules_hmacmodule_c_hmac_set_hinfo_L690_fn : CFunc :=
  { name := "hmac_set_hinfo"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 690
    lineEnd := 704
    params := ["state", "self", "info"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.field (.var "info") "display_name")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.exprStmt (.call "assert_is_static_hmac_hash_kind" [(.field (.var "info") "kind")])) (.seq (.assignField (.var "self") "kind" (.call "narrow_hmac_hash_kind" [(.var "state"), (.field (.var "info") "kind")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "self") "block_size" (.field (.var "info") "block_size")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "self") "digest_size" (.field (.var "info") "digest_size")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "self") "api" (.field (.var "info") "api")))))))))))) }

def c_Modules_hmacmodule_c_hmac_set_hinfo_L690_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat) (o_info : Nat),
    (let s_1 := defaultCEnv "_Py_NewRef" [(h.fields o_info "display_name")] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_self "name")))] s_1.2; let s_3 := defaultCEnv "assert_is_static_hmac_hash_kind" [(s_2.2.fields o_info "kind")] s_2.2; let s_4 := defaultCEnv "narrow_hmac_hash_kind" [a_state, (s_3.2.fields o_info "kind")] s_3.2; ((callCFuncHeap c_Modules_hmacmodule_c_hmac_set_hinfo_L690_fn [a_state, (CVal.ptr o_self), (CVal.ptr o_info)] h).fields = (((((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).setField o_self "digest_size" (((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).fields o_info "digest_size")).setField o_self "api" ((((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).setField o_self "digest_size" (((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).fields o_info "digest_size")).fields o_info "api"))).fields ∧ (callCFuncHeap c_Modules_hmacmodule_c_hmac_set_hinfo_L690_fn [a_state, (CVal.ptr o_self), (CVal.ptr o_info)] h).exc = (((((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).setField o_self "digest_size" (((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).fields o_info "digest_size")).setField o_self "api" ((((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).setField o_self "digest_size" (((s_4.2.setField o_self "kind" s_4.1).setField o_self "block_size" ((s_4.2.setField o_self "kind" s_4.1).fields o_info "block_size")).fields o_info "digest_size")).fields o_info "api"))).exc))

theorem c_Modules_hmacmodule_c_hmac_set_hinfo_L690_thm : c_Modules_hmacmodule_c_hmac_set_hinfo_L690_spec := by unfold c_Modules_hmacmodule_c_hmac_set_hinfo_L690_spec c_Modules_hmacmodule_c_hmac_set_hinfo_L690_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:716-734` (`hmac_new_initial_state`). -/
def c_Modules_hmacmodule_c_hmac_new_initial_state_L716_fn : CFunc :=
  { name := "hmac_new_initial_state"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 716
    lineEnd := 734
    params := ["self", "key", "len"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .gt (.var "len") (.int 4294967295)) (.seq (.exprStmt (.call "set_invalid_key_length_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "self") "state" (.call "_hacl_hmac_state_new" [(.field (.var "self") "kind"), (.var "key"), (.var "len")])) (.ret (.ite (.binop .eq (.field (.var "self") "state") (.int 0)) (.unop .neg (.int 1)) (.int 0))))))) }

def c_Modules_hmacmodule_c_hmac_new_initial_state_L716_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal) (a_len : CVal),
    (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmac_new_initial_state_L716_fn [(CVal.ptr o_self), a_key, a_len] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_hacl_hmac_state_new" [(h.fields o_self "kind"), a_key, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → ((callCFuncHeap c_Modules_hmacmodule_c_hmac_new_initial_state_L716_fn [(CVal.ptr o_self), a_key, a_len] h).fields o_self "state" = s_1.1 ∧ (∀ f' : String, f' ≠ "state" → (callCFuncHeap c_Modules_hmacmodule_c_hmac_new_initial_state_L716_fn [(CVal.ptr o_self), a_key, a_len] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmac_new_initial_state_L716_fn [(CVal.ptr o_self), a_key, a_len] h = (if ((evalBinOp .eq ((s_1.2.setField o_self "state" s_1.1).fields o_self "state") (CVal.int 0))).truthy then ((evalUnOp .neg (CVal.int 1)), (s_1.2.setField o_self "state" s_1.1)) else ((CVal.int 0), (s_1.2.setField o_self "state" s_1.1))).1)))

theorem c_Modules_hmacmodule_c_hmac_new_initial_state_L716_thm : c_Modules_hmacmodule_c_hmac_new_initial_state_L716_spec := by unfold c_Modules_hmacmodule_c_hmac_new_initial_state_L716_spec c_Modules_hmacmodule_c_hmac_new_initial_state_L716_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:806-819` (`hmac_copy_hinfo`). -/
def c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_fn : CFunc :=
  { name := "hmac_copy_hinfo"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 806
    lineEnd := 819
    params := ["out", "src"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "out") "name"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.field (.var "src") "name")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "out") "kind" (.field (.var "src") "kind")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "out") "block_size" (.field (.var "src") "block_size")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "out") "digest_size" (.field (.var "src") "digest_size")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "out") "api" (.field (.var "src") "api")))))))))))) }

def c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_spec : Prop :=
  ∀ (h : CHeap) (o_out : Nat) (o_src : Nat),
    (let s_1 := defaultCEnv "_Py_NewRef" [(h.fields o_src "name")] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_out "name")))] s_1.2; ((callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).fields = (((((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).setField o_out "digest_size" (((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).fields o_src "digest_size")).setField o_out "api" ((((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).setField o_out "digest_size" (((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).fields o_src "digest_size")).fields o_src "api"))).fields ∧ (callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).exc = (((((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).setField o_out "digest_size" (((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).fields o_src "digest_size")).setField o_out "api" ((((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).setField o_out "digest_size" (((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).setField o_out "block_size" ((s_2.2.setField o_out "kind" (s_2.2.fields o_src "kind")).fields o_src "block_size")).fields o_src "digest_size")).fields o_src "api"))).exc))

theorem c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_thm : c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_spec := by unfold c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_spec c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:881-893` (`_hmac_HMAC_update_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_fn : CFunc :=
  { name := "_hmac_HMAC_update_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 881
    lineEnd := 893
    params := ["self", "msgobj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "msgobj"), (.unop .addr (.var "msg"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "msg") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "code" "_hacl_hmac_state_update" [(.field (.var "self") "state"), (.field (.var "msg") "buf"), (.field (.var "msg") "len")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "code" "_hacl_hmac_state_update" [(.field (.var "self") "state"), (.field (.var "msg") "buf"), (.field (.var "msg") "len")]) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msg"))])) (.ret (.ite (.binop .lt (.call "_hacl_convert_errno" [(.var "code")]) (.int 0)) (.int 0) (.unop .addr (.opaque "Py_None" []))))))) }

def c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_msgobj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_msgobj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_fn [(CVal.ptr o_self), a_msgobj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_msgobj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyEval_SaveThread" [] s_1.2; let s_3 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_hacl_hmac_state_update" [(s_3.2.fields o_self "state"), (fieldVal s_3.2 CVal.null "buf"), (fieldVal s_3.2 CVal.null "len")] s_3.2; let s_5 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_4.2.fields o_self "mutex"))] s_4.2; let s_6 := defaultCEnv "PyEval_RestoreThread" [s_2.1] s_5.2; let s_7 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_hacl_convert_errno" [s_4.1] s_7.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_fn [(CVal.ptr o_self), a_msgobj] h = (if ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy then ((CVal.int 0), s_8.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_8.2)).1))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_msgobj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_1.2.fields o_self "mutex"))] s_1.2; let s_3 := defaultCEnv "_hacl_hmac_state_update" [(s_2.2.fields o_self "state"), (fieldVal s_2.2 CVal.null "buf"), (fieldVal s_2.2 CVal.null "len")] s_2.2; let s_4 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_hacl_convert_errno" [s_3.1] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_fn [(CVal.ptr o_self), a_msgobj] h = (if ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy then ((CVal.int 0), s_6.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_6.2)).1)))

theorem c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_thm : c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_spec c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:906-918` (`hmac_digest_compute_locked`). -/
def c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_fn : CFunc :=
  { name := "hmac_digest_compute_locked"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 906
    lineEnd := 918
    params := ["self", "digest"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "rc" "_Py_LibHacl_Hacl_Streaming_HMAC_digest" [(.field (.var "self") "state"), (.var "digest"), (.field (.var "self") "digest_size")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_hacl_convert_errno" [(.var "rc")]))))))) }

def c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_digest : CVal),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_digest" [(s_1.2.fields o_self "state"), a_digest, (s_1.2.fields o_self "digest_size")] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_hacl_convert_errno" [s_2.1] s_3.2; (callCFuncRet c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_fn [(CVal.ptr o_self), a_digest] h = s_4.1))

theorem c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_thm : c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_spec := by unfold c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_spec c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1096-1118` (`hmac_get_buffer_views`). -/
def c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn : CFunc :=
  { name := "hmac_get_buffer_views"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1096
    lineEnd := 1118
    params := ["key", "keyview", "msg", "msgview"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "key"), (.var "keyview")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "has_uint32_t_buffer_length" [(.var "keyview")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.var "keyview")])) (.seq (.exprStmt (.call "set_invalid_key_length_error" [])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "msg"), (.var "msgview")]) (.int 0)) (.seq (.exprStmt (.call "PyBuffer_Release" [(.var "keyview")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "has_uint32_t_buffer_length" [(.var "msgview")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.var "msgview")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.var "keyview")])) (.seq (.exprStmt (.call "set_invalid_msg_length_error" [])) (.ret (.unop .neg (.int 1)))))) .nop) (.ret (.int 0)))))) }

def c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_keyview : CVal) (a_msg : CVal) (a_msgview : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_key, a_keyview] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn [a_key, a_keyview, a_msg, a_msgview] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_key, a_keyview] h; let s_2 := defaultCEnv "has_uint32_t_buffer_length" [a_keyview] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn [a_key, a_keyview, a_msg, a_msgview] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_key, a_keyview] h; let s_2 := defaultCEnv "has_uint32_t_buffer_length" [a_keyview] s_1.2; let s_3 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_msg, a_msgview] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn [a_key, a_keyview, a_msg, a_msgview] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_key, a_keyview] h; let s_2 := defaultCEnv "has_uint32_t_buffer_length" [a_keyview] s_1.2; let s_3 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_msg, a_msgview] s_2.2; let s_4 := defaultCEnv "has_uint32_t_buffer_length" [a_msgview] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn [a_key, a_keyview, a_msg, a_msgview] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_key, a_keyview] h; let s_2 := defaultCEnv "has_uint32_t_buffer_length" [a_keyview] s_1.2; let s_3 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_msg, a_msgview] s_2.2; let s_4 := defaultCEnv "has_uint32_t_buffer_length" [a_msgview] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn [a_key, a_keyview, a_msg, a_msgview] h = (CVal.int 0))))

theorem c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_thm : c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_spec := by unfold c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_spec c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1547-1558` (`hmacmodule_init_globals`). -/
def c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_fn : CFunc :=
  { name := "hmacmodule_init_globals"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1547
    lineEnd := 1558
    params := ["module", "state"]
    body := (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.str "_GIL_MINSIZE"), (.int 2048)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) }

def c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_state : CVal),
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_module, (CVal.str "_GIL_MINSIZE"), (CVal.int 2048)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_fn [a_module, a_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_module, (CVal.str "_GIL_MINSIZE"), (CVal.int 2048)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_fn [a_module, a_state] h = (CVal.int 0))))

theorem c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_thm : c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_spec := by unfold c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_spec c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:333-347` (`unicodedata_UCD_bidirectional_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_fn : CFunc :=
  { name := "unicodedata_UCD_bidirectional_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 333
    lineEnd := 347
    params := ["self", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "bidirectional")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.assignLocal "index" (.int 0)) (.ifElse (.binop .ne (.field (.var "old") "bidir_changed") (.int 255)) (.assignLocal "index" (.field (.var "old") "bidir_changed")) .nop))) .nop) (.ret (.call "PyUnicode_FromString" [(.index (.var "_PyUnicode_BidirectionalNames") (.var "index"))]))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_chr : CVal),
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "getrecord" [a_chr] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(indexVal s_3.2 CVal.null (CVal.int 0))] s_3.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "category_changed") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_fn [(CVal.ptr o_self), a_chr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "getrecord" [a_chr] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(indexVal s_3.2 CVal.null (fieldVal s_3.2 s_3.1 "bidir_changed"))] s_3.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "category_changed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "bidir_changed") (CVal.int 255))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_fn [(CVal.ptr o_self), a_chr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "getrecord" [a_chr] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(indexVal s_3.2 CVal.null (fieldVal s_1.2 s_1.1 "bidirectional"))] s_3.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "category_changed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "bidir_changed") (CVal.int 255))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_fn [(CVal.ptr o_self), a_chr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [(indexVal s_2.2 CVal.null (fieldVal s_1.2 s_1.1 "bidirectional"))] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_fn [(CVal.ptr o_self), a_chr] h = s_3.1)))

theorem c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_thm : c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_spec c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:420-434` (`unicodedata_UCD_east_asian_width_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_fn : CFunc :=
  { name := "unicodedata_UCD_east_asian_width_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 420
    lineEnd := 434
    params := ["self", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "east_asian_width")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.assignLocal "index" (.int 0)) (.ifElse (.binop .ne (.field (.var "old") "east_asian_width_changed") (.int 255)) (.assignLocal "index" (.field (.var "old") "east_asian_width_changed")) .nop))) .nop) (.ret (.call "PyUnicode_FromString" [(.index (.var "_PyUnicode_EastAsianWidthNames") (.var "index"))]))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_chr : CVal),
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "getrecord" [a_chr] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(indexVal s_3.2 CVal.null (CVal.int 0))] s_3.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "category_changed") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_fn [(CVal.ptr o_self), a_chr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "getrecord" [a_chr] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(indexVal s_3.2 CVal.null (fieldVal s_3.2 s_3.1 "east_asian_width_changed"))] s_3.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "category_changed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "east_asian_width_changed") (CVal.int 255))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_fn [(CVal.ptr o_self), a_chr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "getrecord" [a_chr] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [(indexVal s_3.2 CVal.null (fieldVal s_1.2 s_1.1 "east_asian_width"))] s_3.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "category_changed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "east_asian_width_changed") (CVal.int 255))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_fn [(CVal.ptr o_self), a_chr] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_getrecord_ex" [a_chr] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [(indexVal s_2.2 CVal.null (fieldVal s_1.2 s_1.1 "east_asian_width"))] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_self) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_fn [(CVal.ptr o_self), a_chr] h = s_3.1)))

theorem c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_thm : c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_spec c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:563-583` (`canonical_ordering_sort_insertion`). -/
def c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn (fuel : Nat) : CFunc :=
  { name := "canonical_ordering_sort_insertion"
    pyFile := "Modules/unicodedata.c"
    lineStart := 563
    lineEnd := 583
    params := ["kind", "data", "start", "end"]
    body := (.seq (.assignLocal "i" (.binop .add (.var "start") (.int 1))) (.whileLoop fuel (.binop .lt (.var "i") (.var "end")) (.seq (.seq (.callAssign "code" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.seq (.assignLocal "combining" (.field (.call "_getrecord_ex" [(.var "code")]) "combining")) (.seq (.assignLocal "j" (.var "i")) (.seq (.whileLoop fuel (.binop .gt (.var "j") (.var "start")) (.seq (.callAssign "previous" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.binop .sub (.var "j") (.int 1))]) (.seq (.ifElse (.binop .le (.field (.call "_getrecord_ex" [(.var "previous")]) "combining") (.var "combining")) .nop .nop) (.seq (.exprStmt (.call "PyUnicode_WRITE" [(.var "kind"), (.var "data"), (.var "j"), (.var "previous")])) (.assignLocal "j" (.binop .sub (.var "j") (.int 1))))))) (.ifElse (.binop .ne (.var "j") (.var "i")) (.exprStmt (.call "PyUnicode_WRITE" [(.var "kind"), (.var "data"), (.var "j"), (.var "code")])) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) }

def c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_kind : CVal) (a_data : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .lt (evalBinOp .add a_start (CVal.int 1)) a_end)).truthy = false → ((callCFuncHeap (c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn (fuel + 2)) [a_kind, a_data, a_start, a_end] h) = h)) ∧
    (let s_1 := defaultCEnv "PyUnicode_READ" [a_kind, a_data, (evalBinOp .add a_start (CVal.int 1))] h; let s_2 := defaultCEnv "_getrecord_ex" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_WRITE" [a_kind, a_data, (evalBinOp .add a_start (CVal.int 1)), s_1.1] s_2.2; (((evalBinOp .lt (evalBinOp .add a_start (CVal.int 1)) a_end)).truthy = true → ((evalBinOp .gt (evalBinOp .add a_start (CVal.int 1)) a_start)).truthy = false → ((evalBinOp .ne (evalBinOp .add a_start (CVal.int 1)) (evalBinOp .add a_start (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add a_start (CVal.int 1)) (CVal.int 1)) a_end)).truthy = false → ((callCFuncHeap (c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn (fuel + 2)) [a_kind, a_data, a_start, a_end] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn (fuel + 2)) [a_kind, a_data, a_start, a_end] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyUnicode_READ" [a_kind, a_data, (evalBinOp .add a_start (CVal.int 1))] h; let s_2 := defaultCEnv "_getrecord_ex" [s_1.1] s_1.2; (((evalBinOp .lt (evalBinOp .add a_start (CVal.int 1)) a_end)).truthy = true → ((evalBinOp .gt (evalBinOp .add a_start (CVal.int 1)) a_start)).truthy = false → ((evalBinOp .ne (evalBinOp .add a_start (CVal.int 1)) (evalBinOp .add a_start (CVal.int 1)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add a_start (CVal.int 1)) (CVal.int 1)) a_end)).truthy = false → ((callCFuncHeap (c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn (fuel + 2)) [a_kind, a_data, a_start, a_end] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn (fuel + 2)) [a_kind, a_data, a_start, a_end] h).exc = (s_2.2).exc)))

theorem c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_thm : c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_spec := by unfold c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_spec c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:785-798` (`find_nfc_index`). -/
def c_Modules_unicodedata_c_find_nfc_index_L785_fn (fuel : Nat) : CFunc :=
  { name := "find_nfc_index"
    pyFile := "Modules/unicodedata.c"
    lineStart := 785
    lineEnd := 798
    params := ["nfc", "code"]
    body := (.seq (.seq (.assignLocal "index" (.int 0)) (.whileLoop fuel (.field (.index (.var "nfc") (.var "index")) "start") (.seq (.seq (.assignLocal "start" (.field (.index (.var "nfc") (.var "index")) "start")) (.seq (.ifElse (.binop .lt (.var "code") (.var "start")) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .le (.var "code") (.binop .add (.var "start") (.field (.index (.var "nfc") (.var "index")) "count"))) (.seq (.assignLocal "delta" (.binop .sub (.var "code") (.var "start"))) (.ret (.binop .add (.field (.index (.var "nfc") (.var "index")) "index") (.var "delta")))) .nop))) (.assignLocal "index" (.binop .add (.var "index") (.int 1)))))) (.ret (.unop .neg (.int 1)))) }

def c_Modules_unicodedata_c_find_nfc_index_L785_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_nfc : Nat) (a_code : CVal),
    (((fieldVal h (h.arr o_nfc 0) "start")).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_find_nfc_index_L785_fn (fuel + 2)) [(CVal.ptr o_nfc), a_code] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((fieldVal h (h.arr o_nfc 0) "start")).truthy = true → ((evalBinOp .lt a_code (fieldVal h (h.arr o_nfc 0) "start"))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_find_nfc_index_L785_fn (fuel + 2)) [(CVal.ptr o_nfc), a_code] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((fieldVal h (h.arr o_nfc 0) "start")).truthy = true → ((evalBinOp .lt a_code (fieldVal h (h.arr o_nfc 0) "start"))).truthy = false → ((evalBinOp .le a_code (evalBinOp .add (fieldVal h (h.arr o_nfc 0) "start") (fieldVal h (h.arr o_nfc 0) "count")))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_find_nfc_index_L785_fn (fuel + 2)) [(CVal.ptr o_nfc), a_code] h = (evalBinOp .add (fieldVal h (h.arr o_nfc 0) "index") (evalBinOp .sub a_code (fieldVal h (h.arr o_nfc 0) "start"))))) ∧
    (((fieldVal h (h.arr o_nfc 0) "start")).truthy = true → ((evalBinOp .lt a_code (fieldVal h (h.arr o_nfc 0) "start"))).truthy = false → ((evalBinOp .le a_code (evalBinOp .add (fieldVal h (h.arr o_nfc 0) "start") (fieldVal h (h.arr o_nfc 0) "count")))).truthy = false → ((fieldVal h (indexVal h (CVal.ptr o_nfc) (evalBinOp .add (CVal.int 0) (CVal.int 1))) "start")).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_find_nfc_index_L785_fn (fuel + 2)) [(CVal.ptr o_nfc), a_code] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules_unicodedata_c_find_nfc_index_L785_thm : c_Modules_unicodedata_c_find_nfc_index_L785_spec := by unfold c_Modules_unicodedata_c_find_nfc_index_L785_spec c_Modules_unicodedata_c_find_nfc_index_L785_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1173-1184` (`find_prefix_id`). -/
def c_Modules_unicodedata_c_find_prefix_id_L1173_fn (fuel : Nat) : CFunc :=
  { name := "find_prefix_id"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1173
    lineEnd := 1184
    params := ["code"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.seq (.ifElse (.binop .lt (.var "code") (.field (.index (.var "derived_name_ranges") (.var "i")) "first")) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .le (.var "code") (.field (.index (.var "derived_name_ranges") (.var "i")) "last")) (.ret (.field (.index (.var "derived_name_ranges") (.var "i")) "prefixid")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1)))) }

def c_Modules_unicodedata_c_find_prefix_id_L1173_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_code : CVal),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_find_prefix_id_L1173_fn (fuel + 2)) [a_code] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → ((evalBinOp .lt a_code (fieldVal h (indexVal h CVal.null (CVal.int 0)) "first"))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_find_prefix_id_L1173_fn (fuel + 2)) [a_code] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → ((evalBinOp .lt a_code (fieldVal h (indexVal h CVal.null (CVal.int 0)) "first"))).truthy = false → ((evalBinOp .le a_code (fieldVal h (indexVal h CVal.null (CVal.int 0)) "last"))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_find_prefix_id_L1173_fn (fuel + 2)) [a_code] h = (fieldVal h (indexVal h CVal.null (CVal.int 0)) "prefixid"))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → ((evalBinOp .lt a_code (fieldVal h (indexVal h CVal.null (CVal.int 0)) "first"))).truthy = false → ((evalBinOp .le a_code (fieldVal h (indexVal h CVal.null (CVal.int 0)) "last"))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_find_prefix_id_L1173_fn (fuel + 2)) [a_code] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules_unicodedata_c_find_prefix_id_L1173_thm : c_Modules_unicodedata_c_find_prefix_id_L1173_spec := by unfold c_Modules_unicodedata_c_find_prefix_id_L1173_spec c_Modules_unicodedata_c_find_prefix_id_L1173_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1196-1210` (`_dawg_decode_varint_unsigned`). -/
def c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_fn (fuel : Nat) : CFunc :=
  { name := "_dawg_decode_varint_unsigned"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1196
    lineEnd := 1210
    params := ["index", "result"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "shift" (.int 0)) (.seq .nop (.whileLoop fuel (.bool true) (.seq (.assignLocal "byte" (.index (.var "packed_name_dawg") (.var "index"))) (.seq (.assignLocal "res" (.binop .bor (.var "res") (.binop .shl (.binop .band (.var "byte") (.int 127)) (.var "shift")))) (.seq (.assignLocal "index" (.binop .add (.var "index") (.int 1))) (.seq (.assignLocal "shift" (.binop .add (.var "shift") (.int 7))) (.ifElse (.unop .not (.binop .band (.var "byte") (.int 128))) (.seq (.exprStmt (.var "res")) (.ret (.var "index"))) .nop))))))))) }

def c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (i_index : Int) (a_result : CVal),
    (((CVal.bool true)).truthy = true → ((evalUnOp .not (evalBinOp .band (indexVal h CVal.null (CVal.int i_index)) (CVal.int 128)))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_fn (fuel + 2)) [(CVal.int i_index), a_result] h = (evalBinOp .add (CVal.int i_index) (CVal.int 1))))

theorem c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_thm : c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_spec := by unfold c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_spec c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1213-1230` (`_dawg_match_edge`). -/
def c_Modules_unicodedata_c__dawg_match_edge_L1213_fn (fuel : Nat) : CFunc :=
  { name := "_dawg_match_edge"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1213
    lineEnd := 1230
    params := ["name", "namelen", "size", "label_offset", "namepos"]
    body := (.seq (.ifElse (.binop .and (.binop .gt (.var "size") (.int 1)) (.binop .gt (.binop .add (.var "namepos") (.var "size")) (.var "namelen"))) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.ifElse (.binop .ne (.index (.var "packed_name_dawg") (.binop .add (.var "label_offset") (.var "i"))) (.index (.var "_Py_ctype_toupper") (.binop .band (.index (.var "name") (.binop .add (.var "namepos") (.var "i"))) (.int 255)))) (.seq (.ifElse (.binop .gt (.var "i") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1)))) }

def c_Modules_unicodedata_c__dawg_match_edge_L1213_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_name : Nat) (a_namelen : CVal) (a_size : CVal) (a_label_offset : CVal) (a_namepos : CVal),
    (((evalBinOp .and (evalBinOp .gt a_size (CVal.int 1)) (evalBinOp .gt (evalBinOp .add a_namepos a_size) a_namelen))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c__dawg_match_edge_L1213_fn (fuel + 2)) [(CVal.ptr o_name), a_namelen, a_size, a_label_offset, a_namepos] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .gt a_size (CVal.int 1)) (evalBinOp .gt (evalBinOp .add a_namepos a_size) a_namelen))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Modules_unicodedata_c__dawg_match_edge_L1213_fn (fuel + 2)) [(CVal.ptr o_name), a_namelen, a_size, a_label_offset, a_namepos] h = (CVal.int 1))) ∧
    (((evalBinOp .and (evalBinOp .gt a_size (CVal.int 1)) (evalBinOp .gt (evalBinOp .add a_namepos a_size) a_namelen))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .ne (indexVal h CVal.null (evalBinOp .add a_label_offset (CVal.int 0))) (indexVal h CVal.null (evalBinOp .band (indexVal h (CVal.ptr o_name) (evalBinOp .add a_namepos (CVal.int 0))) (CVal.int 255))))).truthy = true → ((evalBinOp .gt (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c__dawg_match_edge_L1213_fn (fuel + 2)) [(CVal.ptr o_name), a_namelen, a_size, a_label_offset, a_namepos] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .gt a_size (CVal.int 1)) (evalBinOp .gt (evalBinOp .add a_namepos a_size) a_namelen))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .ne (indexVal h CVal.null (evalBinOp .add a_label_offset (CVal.int 0))) (indexVal h CVal.null (evalBinOp .band (indexVal h (CVal.ptr o_name) (evalBinOp .add a_namepos (CVal.int 0))) (CVal.int 255))))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Modules_unicodedata_c__dawg_match_edge_L1213_fn (fuel + 2)) [(CVal.ptr o_name), a_namelen, a_size, a_label_offset, a_namepos] h = (CVal.int 1)))

theorem c_Modules_unicodedata_c__dawg_match_edge_L1213_thm : c_Modules_unicodedata_c__dawg_match_edge_L1213_spec := by unfold c_Modules_unicodedata_c__dawg_match_edge_L1213_spec c_Modules_unicodedata_c__dawg_match_edge_L1213_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1334-1377` (`_lookup_dawg_packed`). -/
def c_Modules_unicodedata_c__lookup_dawg_packed_L1334_fn (fuel : Nat) : CFunc :=
  { name := "_lookup_dawg_packed"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1334
    lineEnd := 1377
    params := ["name", "namelen"]
    body := (.seq (.assignLocal "stringpos" (.int 0)) (.seq (.assignLocal "node_offset" (.int 0)) (.seq (.assignLocal "result" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "stringpos") (.var "namelen")) (.seq (.callAssign "edge_offset" "_dawg_decode_node" [(.var "node_offset"), (.unop .addr (.var "final"))]) (.seq (.assignLocal "prev_target_node_offset" (.var "edge_offset")) (.seq (.assignLocal "is_first_edge" (.int 1)) (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "last_edge" "_dawg_decode_edge" [(.var "is_first_edge"), (.var "prev_target_node_offset"), (.var "edge_offset"), (.unop .addr (.var "size")), (.unop .addr (.var "label_offset")), (.unop .addr (.var "target_node_offset"))]) (.seq (.ifElse (.binop .eq (.var "last_edge") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "is_first_edge" (.int 0)) (.seq (.assignLocal "prev_target_node_offset" (.var "target_node_offset")) (.seq (.callAssign "matched" "_dawg_match_edge" [(.var "name"), (.var "namelen"), (.var "size"), (.var "label_offset"), (.var "stringpos")]) (.seq (.ifElse (.binop .eq (.var "matched") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "matched") (.seq (.ifElse (.var "final") (.assignLocal "result" (.binop .add (.var "result") (.int 1))) .nop) (.seq (.assignLocal "stringpos" (.binop .add (.var "stringpos") (.var "size"))) (.assignLocal "node_offset" (.var "target_node_offset")))) .nop) (.seq (.ifElse (.var "last_edge") (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "result" (.binop .add (.var "result") (.call "_dawg_node_descendant_count" [(.var "target_node_offset")]))) (.assignLocal "edge_offset" (.binop .add (.var "label_offset") (.var "size")))))))))))))))))) (.seq (.ifElse (.call "_dawg_node_is_final" [(.var "node_offset")]) (.ret (.var "result")) .nop) (.ret (.unop .neg (.int 1)))))))) }

def c_Modules_unicodedata_c__lookup_dawg_packed_L1334_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal) (a_namelen : CVal),
    (let s_1 := defaultCEnv "_dawg_node_is_final" [(CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) a_namelen)).truthy = false → (s_1.1).truthy = true → (callCFuncRet (c_Modules_unicodedata_c__lookup_dawg_packed_L1334_fn (fuel + 2)) [a_name, a_namelen] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_dawg_node_is_final" [(CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) a_namelen)).truthy = false → (s_1.1).truthy = false → (callCFuncRet (c_Modules_unicodedata_c__lookup_dawg_packed_L1334_fn (fuel + 2)) [a_name, a_namelen] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_unicodedata_c__lookup_dawg_packed_L1334_thm : c_Modules_unicodedata_c__lookup_dawg_packed_L1334_spec := by unfold c_Modules_unicodedata_c__lookup_dawg_packed_L1334_spec c_Modules_unicodedata_c__lookup_dawg_packed_L1334_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1547-1574` (`parse_hex_code`). -/
def c_Modules_unicodedata_c_parse_hex_code_L1547_fn (fuel : Nat) : CFunc :=
  { name := "parse_hex_code"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1547
    lineEnd := 1574
    params := ["name", "namelen"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "namelen") (.int 4)) (.binop .gt (.var "namelen") (.int 6))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "name")) (.int 48)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "v" (.int 0)) (.seq (.whileLoop fuel (.binop .sub (.var "namelen") (.int 1)) (.seq (.assignLocal "v" (.binop .mul (.var "v") (.int 16))) (.seq (.assignLocal "c" (.index (.var "_Py_ctype_toupper") (.binop .band (.unop .deref (.var "name")) (.int 255)))) (.seq (.ifElse (.binop .and (.binop .ge (.var "c") (.int 48)) (.binop .le (.var "c") (.int 57))) (.assignLocal "v" (.binop .add (.var "v") (.binop .sub (.var "c") (.int 48)))) (.ifElse (.binop .and (.binop .ge (.var "c") (.int 65)) (.binop .le (.var "c") (.int 70))) (.assignLocal "v" (.binop .add (.var "v") (.binop .add (.binop .sub (.var "c") (.int 65)) (.int 10)))) (.ret (.unop .neg (.int 1))))) (.assignLocal "name" (.binop .add (.var "name") (.int 1))))))) (.seq (.ifElse (.binop .gt (.var "v") (.int 1114111)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "v"))))))) }

def c_Modules_unicodedata_c_parse_hex_code_L1547_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal) (a_namelen : CVal),
    (((evalBinOp .or (evalBinOp .lt a_namelen (CVal.int 4)) (evalBinOp .gt a_namelen (CVal.int 6)))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_parse_hex_code_L1547_fn (fuel + 2)) [a_name, a_namelen] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_namelen (CVal.int 4)) (evalBinOp .gt a_namelen (CVal.int 6)))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_name) (CVal.int 48))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_parse_hex_code_L1547_fn (fuel + 2)) [a_name, a_namelen] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_namelen (CVal.int 4)) (evalBinOp .gt a_namelen (CVal.int 6)))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_name) (CVal.int 48))).truthy = false → ((evalBinOp .sub a_namelen (CVal.int 1))).truthy = false → ((evalBinOp .gt (CVal.int 0) (CVal.int 1114111))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_parse_hex_code_L1547_fn (fuel + 2)) [a_name, a_namelen] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt a_namelen (CVal.int 4)) (evalBinOp .gt a_namelen (CVal.int 6)))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_name) (CVal.int 48))).truthy = false → ((evalBinOp .sub a_namelen (CVal.int 1))).truthy = true → ((evalBinOp .and (evalBinOp .ge (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_name) (CVal.int 255))) (CVal.int 48)) (evalBinOp .le (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_name) (CVal.int 255))) (CVal.int 57)))).truthy = false → ((evalBinOp .and (evalBinOp .ge (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_name) (CVal.int 255))) (CVal.int 65)) (evalBinOp .le (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_name) (CVal.int 255))) (CVal.int 70)))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_parse_hex_code_L1547_fn (fuel + 2)) [a_name, a_namelen] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules_unicodedata_c_parse_hex_code_L1547_thm : c_Modules_unicodedata_c_parse_hex_code_L1547_spec := by unfold c_Modules_unicodedata_c_parse_hex_code_L1547_spec c_Modules_unicodedata_c_parse_hex_code_L1547_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1739-1773` (`unicodedata_UCD_lookup_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn : CFunc :=
  { name := "unicodedata_UCD_lookup_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1739
    lineEnd := 1773
    params := ["self", "name", "name_length"]
    body := (.seq (.ifElse (.binop .gt (.var "name_length") (.int 256)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_KeyError"), (.str "name too long")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "_getcode" [(.var "name"), (.var "name_length"), (.unop .addr (.var "code"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_KeyError"), (.str "undefined character name '%s'"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.ifElse (.binop .or (.binop .and (.binop .ge (.var "code") (.var "aliases_start")) (.binop .lt (.var "code") (.var "aliases_end"))) (.binop .and (.binop .ge (.var "code") (.var "named_sequences_start")) (.binop .lt (.var "code") (.var "named_sequences_end")))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_KeyError"), (.str "undefined character name '%s'"), (.var "name")])) (.ret (.int 0))) .nop) .nop) (.seq (.ifElse (.binop .and (.binop .ge (.var "code") (.var "named_sequences_start")) (.binop .lt (.var "code") (.var "named_sequences_end"))) (.seq (.assignLocal "index" (.binop .sub (.var "code") (.var "named_sequences_start"))) (.ret (.call "PyUnicode_FromKindAndData" [(.int 2), (.field (.index (.var "named_sequences") (.var "index")) "seq"), (.field (.index (.var "named_sequences") (.var "index")) "seqlen")]))) .nop) (.seq (.ifElse (.binop .and (.binop .ge (.var "code") (.var "aliases_start")) (.binop .lt (.var "code") (.var "aliases_end"))) (.assignLocal "code" (.index (.var "name_aliases") (.binop .sub (.var "code") (.var "aliases_start")))) .nop) (.ret (.call "PyUnicode_FromOrdinal" [(.var "code")]))))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_name : CVal) (a_name_length : CVal),
    (((evalBinOp .gt a_name_length (CVal.int 256))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn [(CVal.ptr o_self), a_name, a_name_length] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn [(CVal.ptr o_self), a_name, a_name_length] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_getcode" [a_name, a_name_length, (evalUnOp .addr CVal.null)] h; (((evalBinOp .gt a_name_length (CVal.int 256))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn [(CVal.ptr o_self), a_name, a_name_length] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn [(CVal.ptr o_self), a_name, a_name_length] h = (CVal.int 0))))

theorem c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_thm : c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_spec c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:2079-2100` (`GBI_iternext`). -/
def c_Modules_unicodedata_c_GBI_iternext_L2079_fn : CFunc :=
  { name := "GBI_iternext"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2079
    lineEnd := 2100
    params := ["self"]
    body := (.seq (.assignLocal "it" (.var "self")) (.seq (.assignLocal "start" (.field (.field (.var "it") "iter") "start")) (.seq (.callAssign "pos" "_Py_NextGraphemeBreak" [(.unop .addr (.field (.var "it") "iter"))]) (.seq (.ifElse (.binop .lt (.var "pos") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "module" "PyType_GetModule" [(.call "__cwp_Py_TYPE" [(.var "it")])]) (.seq (.assignLocal "SegmentType" (.field (.call "get_unicodedata_state" [(.var "module")]) "SegmentType")) (.seq (.callAssign "s" "_PyObject_GC_New" [(.var "SegmentType")]) (.seq (.ifElse (.unop .not (.var "s")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "s") "string" (.call "__cwp_Py_NewRef" [(.field (.field (.var "it") "iter") "str")])) (.seq (.assignField (.var "s") "start" (.var "start")) (.seq (.assignField (.var "s") "end" (.var "pos")) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "s")])) (.ret (.var "s")))))))))))))) }

def c_Modules_unicodedata_c_GBI_iternext_L2079_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Py_NextGraphemeBreak" [(evalUnOp .addr (h.fields o_self "iter"))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_GBI_iternext_L2079_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_NextGraphemeBreak" [(evalUnOp .addr (h.fields o_self "iter"))] h; let s_2 := defaultCEnv "PyType_GetModule" [(s_1.2.fields o_self "__type__")] s_1.2; let s_3 := defaultCEnv "get_unicodedata_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_3.2 s_3.1 "SegmentType")] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules_unicodedata_c_GBI_iternext_L2079_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_NextGraphemeBreak" [(evalUnOp .addr (h.fields o_self "iter"))] h; let s_2 := defaultCEnv "PyType_GetModule" [(s_1.2.fields o_self "__type__")] s_1.2; let s_3 := defaultCEnv "get_unicodedata_state" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_3.2 s_3.1 "SegmentType")] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules_unicodedata_c_GBI_iternext_L2079_fn [(CVal.ptr o_self)] h = s_4.1)))

theorem c_Modules_unicodedata_c_GBI_iternext_L2079_thm : c_Modules_unicodedata_c_GBI_iternext_L2079_spec := by unfold c_Modules_unicodedata_c_GBI_iternext_L2079_spec c_Modules_unicodedata_c_GBI_iternext_L2079_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:2167-2188` (`unicodedata_block_impl`). -/
def c_Modules_unicodedata_c_unicodedata_block_impl_L2167_fn (fuel : Nat) : CFunc :=
  { name := "unicodedata_block_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2167
    lineEnd := 2188
    params := ["module", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.seq (.assignLocal "lo" (.int 0)) (.assignLocal "hi" (.binop .sub (.int 346) (.int 1)))) (.seq (.whileLoop fuel (.binop .le (.var "lo") (.var "hi")) (.seq (.assignLocal "mid" (.binop .div (.binop .add (.var "lo") (.var "hi")) (.int 2))) (.ifElse (.binop .lt (.var "c") (.field (.index (.var "_PyUnicode_Blocks") (.var "mid")) "start")) (.assignLocal "hi" (.binop .sub (.var "mid") (.int 1))) (.ifElse (.binop .gt (.var "c") (.field (.index (.var "_PyUnicode_Blocks") (.var "mid")) "end")) (.assignLocal "lo" (.binop .add (.var "mid") (.int 1))) (.seq (.assignLocal "name" (.field (.index (.var "_PyUnicode_Blocks") (.var "mid")) "name")) (.ret (.call "PyUnicode_FromString" [(.index (.var "_PyUnicode_BlockNames") (.var "name"))]))))))) (.ret (.call "PyUnicode_FromString" [(.str "No_Block")]))))) }

def c_Modules_unicodedata_c_unicodedata_block_impl_L2167_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_chr : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(indexVal h CVal.null (fieldVal h (indexVal h CVal.null (evalBinOp .div (evalBinOp .add (CVal.int 0) (evalBinOp .sub (CVal.int 346) (CVal.int 1))) (CVal.int 2))) "name"))] h; (((evalBinOp .le (CVal.int 0) (evalBinOp .sub (CVal.int 346) (CVal.int 1)))).truthy = true → ((evalBinOp .lt a_chr (fieldVal h (indexVal h CVal.null (evalBinOp .div (evalBinOp .add (CVal.int 0) (evalBinOp .sub (CVal.int 346) (CVal.int 1))) (CVal.int 2))) "start"))).truthy = false → ((evalBinOp .gt a_chr (fieldVal h (indexVal h CVal.null (evalBinOp .div (evalBinOp .add (CVal.int 0) (evalBinOp .sub (CVal.int 346) (CVal.int 1))) (CVal.int 2))) "end"))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c_unicodedata_block_impl_L2167_fn (fuel + 2)) [a_module, a_chr] h = s_1.1)))

theorem c_Modules_unicodedata_c_unicodedata_block_impl_L2167_thm : c_Modules_unicodedata_c_unicodedata_block_impl_L2167_spec := by unfold c_Modules_unicodedata_c_unicodedata_block_impl_L2167_spec c_Modules_unicodedata_c_unicodedata_block_impl_L2167_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:168-179` (`sym_new`). -/
def c_Python_optimizer_symbols_c_sym_new_L168_fn : CFunc :=
  { name := "sym_new"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 168
    lineEnd := 179
    params := ["ctx"]
    body := (.seq (.assignLocal "self" (.unop .addr (.index (.field (.field (.var "ctx") "t_arena") "arena") (.field (.field (.var "ctx") "t_arena") "ty_curr_number")))) (.seq (.ifElse (.binop .ge (.field (.field (.var "ctx") "t_arena") "ty_curr_number") (.field (.field (.var "ctx") "t_arena") "ty_max_number")) (.seq (.seq (.callAssign "s" "_PyThreadState_GetStatsFast" []) (.ifElse (.binop .ne (.var "s") (.int 0)) (.assignField (.field (.var "s") "optimization_stats") "optimizer_failure_reason_no_memory" (.binop .add (.field (.field (.var "s") "optimization_stats") "optimizer_failure_reason_no_memory") (.int 1))) .nop)) (.ret (.int 0))) .nop) (.seq (.assignField (.field (.var "ctx") "t_arena") "ty_curr_number" (.binop .add (.field (.field (.var "ctx") "t_arena") "ty_curr_number") (.int 1))) (.seq (.assignField (.var "self") "tag" (.int 1)) (.ret (.var "self")))))) }

def c_Python_optimizer_symbols_c_sym_new_L168_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; (((evalBinOp .ge (fieldVal h (h.fields o_ctx "t_arena") "ty_curr_number") (fieldVal h (h.fields o_ctx "t_arena") "ty_max_number"))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c_sym_new_L168_fn [(CVal.ptr o_ctx)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; (((evalBinOp .ge (fieldVal h (h.fields o_ctx "t_arena") "ty_curr_number") (fieldVal h (h.fields o_ctx "t_arena") "ty_max_number"))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c_sym_new_L168_fn [(CVal.ptr o_ctx)] h = (CVal.int 0)))) ∧
    (((evalBinOp .ge (fieldVal h (h.fields o_ctx "t_arena") "ty_curr_number") (fieldVal h (h.fields o_ctx "t_arena") "ty_max_number"))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c_sym_new_L168_fn [(CVal.ptr o_ctx)] h = (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_ctx "t_arena") "arena") (fieldVal h (h.fields o_ctx "t_arena") "ty_curr_number")))))

theorem c_Python_optimizer_symbols_c_sym_new_L168_thm : c_Python_optimizer_symbols_c_sym_new_L168_spec := by unfold c_Python_optimizer_symbols_c_sym_new_L168_spec c_Python_optimizer_symbols_c_sym_new_L168_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:209-225` (`_Py_uop_sym_is_const`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_fn : CFunc :=
  { name := "_Py_uop_sym_is_const"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 209
    lineEnd := 225
    params := ["ctx", "ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 8)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 10)) (.seq (.assignLocal "value" (.binop .add (.call "allocation_base" [(.var "ctx")]) (.field (.field (.var "sym") "truthiness") "value"))) (.seq (.callAssign "truthiness" "_Py_uop_sym_truthiness" [(.var "ctx"), (.call "PyJitRef_Wrap" [(.var "value")])]) (.seq (.ifElse (.binop .lt (.var "truthiness") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.ite (.binop .bxor (.var "truthiness") (.field (.field (.var "sym") "truthiness") "invert")) (.unop .addr (.bool true)) (.unop .addr (.bool false)))])) (.ret (.int 1)))))) .nop) (.ret (.int 0))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_fn [a_ctx, a_ref] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "allocation_base" [a_ctx] s_1.2; let s_3 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_2.1 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "truthiness") "value"))] s_2.2; let s_4 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, s_3.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_fn [a_ctx, a_ref] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "allocation_base" [a_ctx] s_1.2; let s_3 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_2.1 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "truthiness") "value"))] s_2.2; let s_4 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, s_3.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_fn [a_ctx, a_ref] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_fn [a_ctx, a_ref] h = (CVal.int 0))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:235-252` (`_Py_uop_sym_get_const`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_fn : CFunc :=
  { name := "_Py_uop_sym_get_const"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 235
    lineEnd := 252
    params := ["ctx", "ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 8)) (.ret (.field (.field (.var "sym") "value") "value")) .nop) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 10)) (.seq (.assignLocal "value" (.binop .add (.call "allocation_base" [(.var "ctx")]) (.field (.field (.var "sym") "truthiness") "value"))) (.seq (.callAssign "truthiness" "_Py_uop_sym_truthiness" [(.var "ctx"), (.call "PyJitRef_Wrap" [(.var "value")])]) (.seq (.ifElse (.binop .lt (.var "truthiness") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "res" (.ite (.binop .bxor (.var "truthiness") (.field (.field (.var "sym") "truthiness") "invert")) (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.var "res")])) (.ret (.var "res"))))))) .nop) (.ret (.int 0))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_fn [a_ctx, a_ref] h = (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value")))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "allocation_base" [a_ctx] s_1.2; let s_3 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_2.1 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "truthiness") "value"))] s_2.2; let s_4 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, s_3.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_fn [a_ctx, a_ref] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "allocation_base" [a_ctx] s_1.2; let s_3 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_2.1 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "truthiness") "value"))] s_2.2; let s_4 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, s_3.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_fn [a_ctx, a_ref] h = (if ((evalBinOp .bxor s_4.1 (fieldVal s_4.2 (fieldVal s_4.2 s_1.1 "truthiness") "invert"))).truthy then ((evalUnOp .addr (CVal.bool true)), s_4.2) else ((evalUnOp .addr (CVal.bool false)), s_4.2)).1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_fn [a_ctx, a_ref] h = (CVal.int 0))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:269-285` (`_Py_uop_sym_is_safe_const`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_fn : CFunc :=
  { name := "_Py_uop_sym_is_safe_const"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 269
    lineEnd := 285
    params := ["ctx", "sym"]
    body := (.seq (.callAssign "const_val" "_Py_uop_sym_get_const" [(.var "ctx"), (.var "sym")]) (.seq (.ifElse (.binop .eq (.var "const_val") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "_PyLong_CheckExactAndCompact" [(.var "const_val")]) (.ret (.int 1)) .nop) (.seq (.callAssign "typ" "__cwp_Py_TYPE" [(.var "const_val")]) (.ret (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "typ") (.unop .addr (.var "PyUnicode_Type"))) (.binop .eq (.var "typ") (.unop .addr (.var "PyFloat_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "_PyNone_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "PyBool_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "PyFrozenDict_Type")))) (.binop .eq (.var "typ") (.unop .addr (.var "PyFrozenSet_Type"))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_sym : CVal),
    (let s_1 := defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_fn [a_ctx, a_sym] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h; let s_2 := defaultCEnv "_PyLong_CheckExactAndCompact" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_fn [a_ctx, a_sym] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_const" [a_ctx, a_sym] h; let s_2 := defaultCEnv "_PyLong_CheckExactAndCompact" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_fn [a_ctx, a_sym] h = (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null)) (evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))) (evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))) (evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))) (evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))) (evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_thm : c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_spec c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:902-920` (`_Py_uop_sym_new_tuple`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn (fuel : Nat) : CFunc :=
  { name := "_Py_uop_sym_new_tuple"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 902
    lineEnd := 920
    params := ["ctx", "size", "args"]
    body := (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.ifElse (.binop .gt (.var "size") (.int 7)) (.seq (.assignField (.var "res") "tag" (.int 7)) (.assignField (.field (.var "res") "cls") "type" (.unop .addr (.var "PyTuple_Type")))) (.seq (.assignField (.var "res") "tag" (.int 9)) (.seq (.assignField (.field (.var "res") "tuple") "length" (.var "size")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.assignIndex (.field (.field (.var "res") "tuple") "items") (.var "i") (.binop .sub (.call "PyJitRef_Unwrap" [(.index (.var "args") (.var "i"))]) (.call "allocation_base" [(.var "ctx")]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) (.ret (.call "PyJitRef_Wrap" [(.var "res")]))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ctx : CVal) (a_size : CVal) (o_args : Nat),
    (let s_1 := defaultCEnv "sym_new" [a_ctx] h; let s_2 := defaultCEnv "out_of_space_ref" [a_ctx] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn (fuel + 2)) [a_ctx, a_size, (CVal.ptr o_args)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sym_new" [a_ctx] h; let s_2 := defaultCEnv "PyJitRef_Wrap" [s_1.1] (setFieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 7)) (fieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 7)) s_1.1 "cls") "type" (evalUnOp .addr CVal.null)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size (CVal.int 7))).truthy = true → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn (fuel + 2)) [a_ctx, a_size, (CVal.ptr o_args)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sym_new" [a_ctx] h; let s_2 := defaultCEnv "PyJitRef_Wrap" [s_1.1] (setFieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) (fieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) s_1.1 "tuple") "length" a_size); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size (CVal.int 7))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn (fuel + 2)) [a_ctx, a_size, (CVal.ptr o_args)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sym_new" [a_ctx] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [((setFieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) (fieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) s_1.1 "tuple") "length" a_size).arr o_args 0)] (setFieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) (fieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) s_1.1 "tuple") "length" a_size); let s_3 := defaultCEnv "allocation_base" [a_ctx] s_2.2; let s_4 := defaultCEnv "PyJitRef_Wrap" [s_1.1] (setIndexVal s_3.2 (fieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) (fieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) s_1.1 "tuple") "length" a_size) (fieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) (fieldVal (setFieldVal s_1.2 s_1.1 "tag" (CVal.int 9)) s_1.1 "tuple") "length" a_size) s_1.1 "tuple") "items") (CVal.int 0) (evalBinOp .sub s_2.1 s_3.1)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size (CVal.int 7))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn (fuel + 2)) [a_ctx, a_size, (CVal.ptr o_args)] h = s_4.1)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:923-937` (`_Py_uop_sym_tuple_getitem`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_fn : CFunc :=
  { name := "_Py_uop_sym_tuple_getitem"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 923
    lineEnd := 937
    params := ["ctx", "ref", "item"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "item") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "sym") "tag") (.int 8)) (.seq (.assignLocal "tuple" (.field (.field (.var "sym") "value") "value")) (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "tuple"), (.unop .addr (.var "PyTuple_Type"))]) (.binop .lt (.var "item") (.call "__cwp_PyTuple_GET_SIZE" [(.var "tuple")]))) (.ret (.call "_Py_uop_sym_new_const" [(.var "ctx"), (.call "__cwp_PyTuple_GET_ITEM" [(.var "tuple"), (.var "item")])])) .nop)) (.ifElse (.binop .and (.binop .eq (.field (.var "sym") "tag") (.int 9)) (.binop .lt (.var "item") (.field (.field (.var "sym") "tuple") "length"))) (.ret (.call "PyJitRef_Wrap" [(.binop .add (.call "allocation_base" [(.var "ctx")]) (.index (.field (.field (.var "sym") "tuple") "items") (.var "item")))])) .nop)) (.ret (.call "_Py_uop_sym_new_not_null" [(.var "ctx")]))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (i_item : Int),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value")] s_2.2; let s_4 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value"), (CVal.int i_item)] s_3.2; let s_5 := defaultCEnv "_Py_uop_sym_new_const" [a_ctx, s_4.1] s_4.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = true → ((evalBinOp .and s_2.1 (evalBinOp .lt (CVal.int i_item) s_3.1))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_fn [a_ctx, a_ref, (CVal.int i_item)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value")] s_2.2; let s_4 := defaultCEnv "_Py_uop_sym_new_not_null" [a_ctx] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = true → ((evalBinOp .and s_2.1 (evalBinOp .lt (CVal.int i_item) s_3.1))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_fn [a_ctx, a_ref, (CVal.int i_item)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "allocation_base" [a_ctx] s_1.2; let s_3 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_2.1 (indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "tuple") "items") (CVal.int i_item)))] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 9)) (evalBinOp .lt (CVal.int i_item) (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tuple") "length")))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_fn [a_ctx, a_ref, (CVal.int i_item)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "_Py_uop_sym_new_not_null" [a_ctx] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 8))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 9)) (evalBinOp .lt (CVal.int i_item) (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "tuple") "length")))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_fn [a_ctx, a_ref, (CVal.int i_item)] h = s_2.1)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_thm : c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_spec c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-md5-impl-L1153"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_md5_impl"]
    statement := "_hmac_compute_md5_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1153-1157"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_md5_impl_L1153_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha1-impl-L1169"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha1_impl"]
    statement := "_hmac_compute_sha1_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1169-1173"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha1_impl_L1169_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha2-224-impl-L1185"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha2_224_impl"]
    statement := "_hmac_compute_sha2_224_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1185-1189"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha2_224_impl_L1185_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha2-256-impl-L1201"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha2_256_impl"]
    statement := "_hmac_compute_sha2_256_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1201-1205"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha2_256_impl_L1201_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha2-384-impl-L1217"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha2_384_impl"]
    statement := "_hmac_compute_sha2_384_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1217-1221"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha2_384_impl_L1217_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha2-512-impl-L1233"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha2_512_impl"]
    statement := "_hmac_compute_sha2_512_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1233-1237"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha2_512_impl_L1233_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha3-224-impl-L1249"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha3_224_impl"]
    statement := "_hmac_compute_sha3_224_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1249-1253"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha3_224_impl_L1249_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha3-256-impl-L1265"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha3_256_impl"]
    statement := "_hmac_compute_sha3_256_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1265-1269"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha3_256_impl_L1265_thm },
  { id := "c-wp-Modules-hmacmodule-c-hacl-hmac-state-update-L470"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hacl_hmac_state_update"]
    statement := "_hacl_hmac_state_update satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/hmacmodule.c:470-486"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_spec
    thm := some ``c_Modules_hmacmodule_c__hacl_hmac_state_update_L470_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-new-object-L671"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_new_object"]
    statement := "hmac_new_object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:671-681"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_new_object_L671_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_new_object_L671_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-set-hinfo-L690"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_set_hinfo"]
    statement := "hmac_set_hinfo satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/hmacmodule.c:690-704"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_set_hinfo_L690_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_set_hinfo_L690_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-new-initial-state-L716"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_new_initial_state"]
    statement := "hmac_new_initial_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:716-734"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_new_initial_state_L716_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_new_initial_state_L716_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-copy-hinfo-L806"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_copy_hinfo"]
    statement := "hmac_copy_hinfo satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/hmacmodule.c:806-819"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_copy_hinfo_L806_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-update-impl-L881"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_update_impl"]
    statement := "_hmac_HMAC_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/hmacmodule.c:881-893"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_update_impl_L881_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-digest-compute-locked-L906"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_digest_compute_locked"]
    statement := "hmac_digest_compute_locked satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:906-918"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_digest_compute_locked_L906_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-get-buffer-views-L1096"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_get_buffer_views"]
    statement := "hmac_get_buffer_views satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/hmacmodule.c:1096-1118"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_get_buffer_views_L1096_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmacmodule-init-globals-L1547"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmacmodule_init_globals"]
    statement := "hmacmodule_init_globals satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1547-1558"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_spec
    thm := some ``c_Modules_hmacmodule_c_hmacmodule_init_globals_L1547_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-bidirectional-impl-L333"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_bidirectional_impl"]
    statement := "unicodedata_UCD_bidirectional_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/unicodedata.c:333-347"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_bidirectional_impl_L333_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-east-asian-width-impl-L420"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_east_asian_width_impl"]
    statement := "unicodedata_UCD_east_asian_width_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/unicodedata.c:420-434"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_east_asian_width_impl_L420_thm },
  { id := "c-wp-Modules-unicodedata-c-canonical-ordering-sort-insertion-L563"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["canonical_ordering_sort_insertion"]
    statement := "canonical_ordering_sort_insertion satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/unicodedata.c:563-583"
    status := .proven
    prop := ``c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_spec
    thm := some ``c_Modules_unicodedata_c_canonical_ordering_sort_insertion_L563_thm },
  { id := "c-wp-Modules-unicodedata-c-find-nfc-index-L785"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["find_nfc_index"]
    statement := "find_nfc_index satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/unicodedata.c:785-798"
    status := .proven
    prop := ``c_Modules_unicodedata_c_find_nfc_index_L785_spec
    thm := some ``c_Modules_unicodedata_c_find_nfc_index_L785_thm },
  { id := "c-wp-Modules-unicodedata-c-find-prefix-id-L1173"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["find_prefix_id"]
    statement := "find_prefix_id satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/unicodedata.c:1173-1184"
    status := .proven
    prop := ``c_Modules_unicodedata_c_find_prefix_id_L1173_spec
    thm := some ``c_Modules_unicodedata_c_find_prefix_id_L1173_thm },
  { id := "c-wp-Modules-unicodedata-c-dawg-decode-varint-unsigned-L1196"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_dawg_decode_varint_unsigned"]
    statement := "_dawg_decode_varint_unsigned satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/unicodedata.c:1196-1210"
    status := .proven
    prop := ``c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_spec
    thm := some ``c_Modules_unicodedata_c__dawg_decode_varint_unsigned_L1196_thm },
  { id := "c-wp-Modules-unicodedata-c-dawg-match-edge-L1213"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_dawg_match_edge"]
    statement := "_dawg_match_edge satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/unicodedata.c:1213-1230"
    status := .proven
    prop := ``c_Modules_unicodedata_c__dawg_match_edge_L1213_spec
    thm := some ``c_Modules_unicodedata_c__dawg_match_edge_L1213_thm },
  { id := "c-wp-Modules-unicodedata-c-lookup-dawg-packed-L1334"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_lookup_dawg_packed"]
    statement := "_lookup_dawg_packed satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/unicodedata.c:1334-1377"
    status := .proven
    prop := ``c_Modules_unicodedata_c__lookup_dawg_packed_L1334_spec
    thm := some ``c_Modules_unicodedata_c__lookup_dawg_packed_L1334_thm },
  { id := "c-wp-Modules-unicodedata-c-parse-hex-code-L1547"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["parse_hex_code"]
    statement := "parse_hex_code satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/unicodedata.c:1547-1574"
    status := .proven
    prop := ``c_Modules_unicodedata_c_parse_hex_code_L1547_spec
    thm := some ``c_Modules_unicodedata_c_parse_hex_code_L1547_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-lookup-impl-L1739"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_lookup_impl"]
    statement := "unicodedata_UCD_lookup_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/unicodedata.c:1739-1773"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_lookup_impl_L1739_thm },
  { id := "c-wp-Modules-unicodedata-c-GBI-iternext-L2079"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["GBI_iternext"]
    statement := "GBI_iternext satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:2079-2100"
    status := .proven
    prop := ``c_Modules_unicodedata_c_GBI_iternext_L2079_spec
    thm := some ``c_Modules_unicodedata_c_GBI_iternext_L2079_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-block-impl-L2167"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_block_impl"]
    statement := "unicodedata_block_impl satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/unicodedata.c:2167-2188"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_block_impl_L2167_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_block_impl_L2167_thm },
  { id := "c-wp-Python-optimizer-symbols-c-sym-new-L168"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["sym_new"]
    statement := "sym_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_symbols.c:168-179"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c_sym_new_L168_spec
    thm := some ``c_Python_optimizer_symbols_c_sym_new_L168_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-const-L209"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_const"]
    statement := "_Py_uop_sym_is_const satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:209-225"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_const_L209_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-const-L235"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_const"]
    statement := "_Py_uop_sym_get_const satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:235-252"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_const_L235_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-is-safe-const-L269"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_is_safe_const"]
    statement := "_Py_uop_sym_is_safe_const satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_symbols.c:269-285"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_is_safe_const_L269_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-tuple-L902"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_tuple"]
    statement := "_Py_uop_sym_new_tuple satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/optimizer_symbols.c:902-920"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_tuple_L902_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-tuple-getitem-L923"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_tuple_getitem"]
    statement := "_Py_uop_sym_tuple_getitem satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:923-937"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_tuple_getitem_L923_thm }
]

end PyLean.CWP.CWave26a
