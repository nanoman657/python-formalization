import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/optimizer_symbols.c:1037-1053` (`_Py_uop_sym_new_predicate`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_fn : CFunc :=
  { name := "_Py_uop_sym_new_predicate"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1037
    lineEnd := 1053
    params := ["ctx", "lhs_ref", "rhs_ref", "kind"]
    body := (.seq (.callAssign "lhs" "PyJitRef_Unwrap" [(.var "lhs_ref")]) (.seq (.callAssign "rhs" "PyJitRef_Unwrap" [(.var "rhs_ref")]) (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.assignField (.var "res") "tag" (.int 12)) (.seq (.assignField (.field (.var "res") "predicate") "kind" (.var "kind")) (.seq (.assignField (.field (.var "res") "predicate") "lhs" (.binop .sub (.var "lhs") (.call "allocation_base" [(.var "ctx")]))) (.seq (.assignField (.field (.var "res") "predicate") "rhs" (.binop .sub (.var "rhs") (.call "allocation_base" [(.var "ctx")]))) (.ret (.call "PyJitRef_Wrap" [(.var "res")])))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_lhs_ref : CVal) (a_rhs_ref : CVal) (a_kind : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_lhs_ref] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [a_rhs_ref] s_1.2; let s_3 := defaultCEnv "sym_new" [a_ctx] s_2.2; let s_4 := defaultCEnv "out_of_space_ref" [a_ctx] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_fn [a_ctx, a_lhs_ref, a_rhs_ref, a_kind] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_lhs_ref] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [a_rhs_ref] s_1.2; let s_3 := defaultCEnv "sym_new" [a_ctx] s_2.2; let s_4 := defaultCEnv "allocation_base" [a_ctx] (setFieldVal (setFieldVal s_3.2 s_3.1 "tag" (CVal.int 12)) (fieldVal (setFieldVal s_3.2 s_3.1 "tag" (CVal.int 12)) s_3.1 "predicate") "kind" a_kind); let s_5 := defaultCEnv "allocation_base" [a_ctx] (setFieldVal s_4.2 (fieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "tag" (CVal.int 12)) (fieldVal (setFieldVal s_3.2 s_3.1 "tag" (CVal.int 12)) s_3.1 "predicate") "kind" a_kind) s_3.1 "predicate") "lhs" (evalBinOp .sub s_1.1 s_4.1)); let s_6 := defaultCEnv "PyJitRef_Wrap" [s_3.1] (setFieldVal s_5.2 (fieldVal (setFieldVal s_4.2 (fieldVal (setFieldVal (setFieldVal s_3.2 s_3.1 "tag" (CVal.int 12)) (fieldVal (setFieldVal s_3.2 s_3.1 "tag" (CVal.int 12)) s_3.1 "predicate") "kind" a_kind) s_3.1 "predicate") "lhs" (evalBinOp .sub s_1.1 s_4.1)) s_3.1 "predicate") "rhs" (evalBinOp .sub s_2.1 s_5.1)); (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_fn [a_ctx, a_lhs_ref, a_rhs_ref, a_kind] h = s_6.1)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1103-1125` (`_Py_uop_sym_new_truthiness`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_fn : CFunc :=
  { name := "_Py_uop_sym_new_truthiness"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1103
    lineEnd := 1125
    params := ["ctx", "ref", "truthy"]
    body := (.seq (.callAssign "value" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "invert" (.unop .not (.var "truthy"))) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "value") "tag") (.int 10)) (.binop .eq (.field (.field (.var "value") "truthiness") "invert") (.var "invert"))) (.ret (.var "ref")) .nop) (.seq (.callAssign "res" "sym_new" [(.var "ctx")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.call "out_of_space_ref" [(.var "ctx")])) .nop) (.seq (.callAssign "truthiness" "_Py_uop_sym_truthiness" [(.var "ctx"), (.var "ref")]) (.seq (.ifElse (.binop .lt (.var "truthiness") (.int 0)) (.seq (.assignField (.var "res") "tag" (.int 10)) (.seq (.assignField (.field (.var "res") "truthiness") "invert" (.var "invert")) (.assignField (.field (.var "res") "truthiness") "value" (.binop .sub (.var "value") (.call "allocation_base" [(.var "ctx")]))))) (.exprStmt (.call "make_const" [(.var "res"), (.ite (.binop .bxor (.var "truthiness") (.var "invert")) (.unop .addr (.bool true)) (.unop .addr (.bool false)))]))) (.ret (.call "PyJitRef_Wrap" [(.var "res")]))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (a_truthy : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "truthiness") "invert") (evalUnOp .not a_truthy)))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_fn [a_ctx, a_ref, a_truthy] h = a_ref))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "sym_new" [a_ctx] s_1.2; let s_3 := defaultCEnv "out_of_space_ref" [a_ctx] s_2.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "truthiness") "invert") (evalUnOp .not a_truthy)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_fn [a_ctx, a_ref, a_truthy] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "sym_new" [a_ctx] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_ref] s_2.2; let s_4 := defaultCEnv "allocation_base" [a_ctx] (setFieldVal (setFieldVal s_3.2 s_2.1 "tag" (CVal.int 10)) (fieldVal (setFieldVal s_3.2 s_2.1 "tag" (CVal.int 10)) s_2.1 "truthiness") "invert" (evalUnOp .not a_truthy)); let s_5 := defaultCEnv "PyJitRef_Wrap" [s_2.1] (setFieldVal s_4.2 (fieldVal (setFieldVal (setFieldVal s_3.2 s_2.1 "tag" (CVal.int 10)) (fieldVal (setFieldVal s_3.2 s_2.1 "tag" (CVal.int 10)) s_2.1 "truthiness") "invert" (evalUnOp .not a_truthy)) s_2.1 "truthiness") "value" (evalBinOp .sub s_1.1 s_4.1)); (((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "truthiness") "invert") (evalUnOp .not a_truthy)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_fn [a_ctx, a_ref, a_truthy] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "sym_new" [a_ctx] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_ref] s_2.2; let s_4 := defaultCEnv "make_const" [s_2.1, (if ((evalBinOp .bxor s_3.1 (evalUnOp .not a_truthy))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).1] (if ((evalBinOp .bxor s_3.1 (evalUnOp .not a_truthy))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).2; let s_5 := defaultCEnv "PyJitRef_Wrap" [s_2.1] s_4.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 s_1.1 "tag") (CVal.int 10)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "truthiness") "invert") (evalUnOp .not a_truthy)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_fn [a_ctx, a_ref, a_truthy] h = s_5.1)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_thm : c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_spec c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1327-1350` (`_Py_uop_frame_new_from_symbol`). -/
def c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_fn : CFunc :=
  { name := "_Py_uop_frame_new_from_symbol"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1327
    lineEnd := 1350
    params := ["ctx", "callable", "args", "arg_len"]
    body := (.seq (.callAssign "co" "_Py_uop_sym_get_probable_func_code" [(.var "callable")]) (.seq (.ifElse (.binop .eq (.var "co") (.int 0)) (.seq (.assignField (.var "ctx") "done" (.int 1)) (.ret (.int 0))) .nop) (.seq (.callAssign "frame" "_Py_uop_frame_new" [(.var "ctx"), (.var "co"), (.var "args"), (.var "arg_len")]) (.seq (.ifElse (.binop .eq (.var "frame") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "func" "_Py_uop_sym_get_probable_function" [(.var "callable")]) (.seq (.ifElse (.binop .ne (.var "func") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyFunction_Type"))])])) (.assignField (.var "frame") "func" (.var "func"))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "frame") "stack_pointer") (.int 0))])) (.seq (.assignField (.var "frame") "callable" (.var "callable")) (.ret (.var "frame")))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_callable : CVal) (a_args : CVal) (a_arg_len : CVal),
    (let s_1 := defaultCEnv "_Py_uop_sym_get_probable_func_code" [a_callable] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_fn [(CVal.ptr o_ctx), a_callable, a_args, a_arg_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_probable_func_code" [a_callable] h; let s_2 := defaultCEnv "_Py_uop_frame_new" [(CVal.ptr o_ctx), s_1.1, a_args, a_arg_len] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_fn [(CVal.ptr o_ctx), a_callable, a_args, a_arg_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_probable_func_code" [a_callable] h; let s_2 := defaultCEnv "_Py_uop_frame_new" [(CVal.ptr o_ctx), s_1.1, a_args, a_arg_len] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_get_probable_function" [a_callable] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_fn [(CVal.ptr o_ctx), a_callable, a_args, a_arg_len] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_probable_func_code" [a_callable] h; let s_2 := defaultCEnv "_Py_uop_frame_new" [(CVal.ptr o_ctx), s_1.1, a_args, a_arg_len] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_get_probable_function" [a_callable] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_fn [(CVal.ptr o_ctx), a_callable, a_args, a_arg_len] h = s_2.1)))

theorem c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_thm : c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_spec c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1281-1285` (`_hmac_compute_sha3_384_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_fn : CFunc :=
  { name := "_hmac_compute_sha3_384_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1281
    lineEnd := 1285
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha3_384" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 48)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha3_384" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 48)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_thm : c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_spec c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1297-1301` (`_hmac_compute_sha3_512_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_fn : CFunc :=
  { name := "_hmac_compute_sha3_512_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1297
    lineEnd := 1301
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_sha3_512" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 64)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_sha3_512" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 64)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_thm : c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_spec c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1313-1317` (`_hmac_compute_blake2s_32_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_fn : CFunc :=
  { name := "_hmac_compute_blake2s_32_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1313
    lineEnd := 1317
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_blake2s_32" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 32)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_blake2s_32" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 32)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_thm : c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_spec c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1329-1333` (`_hmac_compute_blake2b_32_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_fn : CFunc :=
  { name := "_hmac_compute_blake2b_32_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1329
    lineEnd := 1333
    params := ["module", "key", "msg"]
    body := (.seq (.ifElse (.binop .lt (.call "hmac_get_buffer_views" [(.var "key"), (.unop .addr (.var "keyview")), (.var "msg"), (.unop .addr (.var "msgview"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_HMAC_compute_blake2b_32" [(.var "out"), (.field (.var "keyview") "buf"), (.field (.var "keyview") "len"), (.field (.var "msgview") "buf"), (.field (.var "msgview") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "msgview"))])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "keyview"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "out"), (.int 64)])))))) }

def c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal),
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_fn [a_module, a_key, a_msg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hmac_get_buffer_views" [a_key, (evalUnOp .addr CVal.null), a_msg, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_HMAC_compute_blake2b_32" [CVal.null, (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len"), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; let s_3 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyBuffer_Release" [(evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (CVal.int 64)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_fn [a_module, a_key, a_msg] h = s_5.1)))

theorem c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_thm : c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_spec c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1491-1496` (`hmacmodule_init_hash_info_table`). -/
def c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_fn : CFunc :=
  { name := "hmacmodule_init_hash_info_table"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1491
    lineEnd := 1496
    params := ["state"]
    body := (.seq (.assignField (.var "state") "hinfo_table" (.call "py_hmac_hinfo_ht_new" [])) (.ret (.ite (.binop .eq (.field (.var "state") "hinfo_table") (.int 0)) (.unop .neg (.int 1)) (.int 0)))) }

def c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "py_hmac_hinfo_ht_new" [] h; ((callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_fn [(CVal.ptr o_state)] h).fields o_state "hinfo_table" = s_1.1 ∧ (∀ f' : String, f' ≠ "hinfo_table" → (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_fn [(CVal.ptr o_state)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_fn [(CVal.ptr o_state)] h = (if ((evalBinOp .eq ((s_1.2.setField o_state "hinfo_table" s_1.1).fields o_state "hinfo_table") (CVal.int 0))).truthy then ((evalUnOp .neg (CVal.int 1)), (s_1.2.setField o_state "hinfo_table" s_1.1)) else ((CVal.int 0), (s_1.2.setField o_state "hinfo_table" s_1.1))).1))

theorem c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_thm : c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_spec := by unfold c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_spec c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_fn; c_wp_loop

/-- Mirror of `Modules/hmacmodule.c:1532-1544` (`hmacmodule_init_strings`). -/
def c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn : CFunc :=
  { name := "hmacmodule_init_strings"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1532
    lineEnd := 1544
    params := ["state"]
    body := (.seq (.seq (.assignField (.var "state") "str_lower" (.call "PyUnicode_FromString" [(.str "lower")])) (.ifElse (.binop .eq (.field (.var "state") "str_lower") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.int 0))) }

def c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "lower")] h; (((evalBinOp .eq ((s_1.2.setField o_state "str_lower" s_1.1).fields o_state "str_lower") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn [(CVal.ptr o_state)] h).fields o_state "str_lower" = s_1.1 ∧ (∀ f' : String, f' ≠ "str_lower" → (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn [(CVal.ptr o_state)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn [(CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "lower")] h; (((evalBinOp .eq ((s_1.2.setField o_state "str_lower" s_1.1).fields o_state "str_lower") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn [(CVal.ptr o_state)] h).fields o_state "str_lower" = s_1.1 ∧ (∀ f' : String, f' ≠ "str_lower" → (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn [(CVal.ptr o_state)] h).fields o_state f' = h.fields o_state f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn [(CVal.ptr o_state)] h = (CVal.int 0))))

theorem c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_thm : c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_spec := by unfold c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_spec c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:30-50` (`notify_func_watchers`). -/
def c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel : Nat) : CFunc :=
  { name := "notify_func_watchers"
    pyFile := "Objects/funcobject.c"
    lineStart := 30
    lineEnd := 50
    params := ["interp", "event", "func", "new_value"]
    body := (.seq (.assignLocal "bits" (.field (.var "interp") "active_func_watchers")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.var "bits") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .band (.var "bits") (.int 1)) (.seq (.assignLocal "cb" (.index (.field (.var "interp") "func_watchers") (.var "i"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .lt (.call "cb" [(.var "event"), (.var "func"), (.var "new_value")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in %s watcher callback for function %U at %p"), (.call "func_event_name" [(.var "event")]), (.field (.var "func") "func_qualname"), (.var "func")])) .nop))) .nop) (.seq (.assignLocal "i" (.binop .add (.var "i") (.int 1))) (.assignLocal "bits" (.binop .shr (.var "bits") (.int 1))))))))) }

def c_Objects_funcobject_c_notify_func_watchers_L30_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_event : CVal) (o_func : Nat) (a_new_value : CVal),
    (((h.fields o_interp "active_func_watchers")).truthy = false → ((callCFuncHeap (c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel + 2)) [(CVal.ptr o_interp), a_event, (CVal.ptr o_func), a_new_value] h) = h)) ∧
    (let s_1 := defaultCEnv "cb" [a_event, (CVal.ptr o_func), a_new_value] h; let s_2 := defaultCEnv "func_event_name" [a_event] s_1.2; let s_3 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored in %s watcher callback for function %U at %p"), s_2.1, (s_2.2.fields o_func "func_qualname"), (CVal.ptr o_func)] s_2.2; (((h.fields o_interp "active_func_watchers")).truthy = true → ((evalBinOp .band (h.fields o_interp "active_func_watchers") (CVal.int 1))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .shr (h.fields o_interp "active_func_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel + 2)) [(CVal.ptr o_interp), a_event, (CVal.ptr o_func), a_new_value] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel + 2)) [(CVal.ptr o_interp), a_event, (CVal.ptr o_func), a_new_value] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "cb" [a_event, (CVal.ptr o_func), a_new_value] h; (((h.fields o_interp "active_func_watchers")).truthy = true → ((evalBinOp .band (h.fields o_interp "active_func_watchers") (CVal.int 1))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .shr (h.fields o_interp "active_func_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel + 2)) [(CVal.ptr o_interp), a_event, (CVal.ptr o_func), a_new_value] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel + 2)) [(CVal.ptr o_interp), a_event, (CVal.ptr o_func), a_new_value] h).exc = (s_1.2).exc))) ∧
    (((h.fields o_interp "active_func_watchers")).truthy = true → ((evalBinOp .band (h.fields o_interp "active_func_watchers") (CVal.int 1))).truthy = false → ((evalBinOp .shr (h.fields o_interp "active_func_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_funcobject_c_notify_func_watchers_L30_fn (fuel + 2)) [(CVal.ptr o_interp), a_event, (CVal.ptr o_func), a_new_value] h) = h))

theorem c_Objects_funcobject_c_notify_func_watchers_L30_thm : c_Objects_funcobject_c_notify_func_watchers_L30_spec := by unfold c_Objects_funcobject_c_notify_func_watchers_L30_spec c_Objects_funcobject_c_notify_func_watchers_L30_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:82-95` (`PyFunction_AddWatcher`). -/
def c_Objects_funcobject_c_PyFunction_AddWatcher_L82_fn (fuel : Nat) : CFunc :=
  { name := "PyFunction_AddWatcher"
    pyFile := "Objects/funcobject.c"
    lineStart := 82
    lineEnd := 95
    params := ["callback"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 8)) (.seq (.ifElse (.binop .eq (.index (.field (.var "interp") "func_watchers") (.var "i")) (.int 0)) (.seq (.assignIndex (.field (.var "interp") "func_watchers") (.var "i") (.var "callback")) (.seq (.assignField (.var "interp") "active_func_watchers" (.binop .bor (.field (.var "interp") "active_func_watchers") (.binop .shl (.int 1) (.var "i")))) (.ret (.var "i")))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "no more func watcher IDs available")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_funcobject_c_PyFunction_AddWatcher_L82_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_callback : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((evalBinOp .lt (CVal.int 0) (CVal.int 8))).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "func_watchers") (CVal.int 0)) (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_funcobject_c_PyFunction_AddWatcher_L82_fn (fuel + 2)) [a_callback] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_PyFunction_AddWatcher_L82_thm : c_Objects_funcobject_c_PyFunction_AddWatcher_L82_spec := by unfold c_Objects_funcobject_c_PyFunction_AddWatcher_L82_spec c_Objects_funcobject_c_PyFunction_AddWatcher_L82_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:116-154` (`_PyFunction_FromConstructor`). -/
def c_Objects_funcobject_c__PyFunction_FromConstructor_L116_fn : CFunc :=
  { name := "_PyFunction_FromConstructor"
    pyFile := "Objects/funcobject.c"
    lineStart := 116
    lineEnd := 154
    params := ["constr"]
    body := (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "constr") "fc_globals"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "module"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "op" "_PyObject_GC_New" [(.unop .addr (.var "PyFunction_Type"))]) (.seq (.ifElse (.binop .eq (.var "op") (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "module")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.field (.var "constr") "fc_globals")])) (.seq (.assignField (.var "op") "func_globals" (.field (.var "constr") "fc_globals")) (.seq (.exprStmt (.call "Py_INCREF" [(.field (.var "constr") "fc_builtins")])) (.seq (.assignField (.var "op") "func_builtins" (.field (.var "constr") "fc_builtins")) (.seq (.assignField (.var "op") "func_name" (.call "_Py_NewRef" [(.field (.var "constr") "fc_name")])) (.seq (.assignField (.var "op") "func_qualname" (.call "_Py_NewRef" [(.field (.var "constr") "fc_qualname")])) (.seq (.exprStmt (.call "Py_INCREF" [(.field (.var "constr") "fc_code")])) (.seq (.assignField (.var "op") "func_code" (.field (.var "constr") "fc_code")) (.seq (.assignField (.var "op") "func_defaults" (.call "_Py_XNewRef" [(.field (.var "constr") "fc_defaults")])) (.seq (.assignField (.var "op") "func_kwdefaults" (.call "_Py_XNewRef" [(.field (.var "constr") "fc_kwdefaults")])) (.seq (.assignField (.var "op") "func_closure" (.call "_Py_XNewRef" [(.field (.var "constr") "fc_closure")])) (.seq (.assignField (.var "op") "func_doc" (.call "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignField (.var "op") "func_dict" (.int 0)) (.seq (.assignField (.var "op") "func_weakreflist" (.int 0)) (.seq (.assignField (.var "op") "func_module" (.var "module")) (.seq (.assignField (.var "op") "func_annotations" (.int 0)) (.seq (.assignField (.var "op") "func_annotate" (.int 0)) (.seq (.assignField (.var "op") "func_typeparams" (.int 0)) (.seq (.assignField (.var "op") "vectorcall" (.var "_PyFunction_Vectorcall")) (.seq (.assignField (.var "op") "func_version" (.int 0)) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 151), (.var "op")])) (.seq (.exprStmt (.call "handle_func_event" [(.int 0), (.var "op"), (.int 0)])) (.ret (.var "op"))))))))))))))))))))))))))) }

def c_Objects_funcobject_c__PyFunction_FromConstructor_L116_spec : Prop :=
  ∀ (h : CHeap) (o_constr : Nat),
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [(h.fields o_constr "fc_globals"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c__PyFunction_FromConstructor_L116_fn [(CVal.ptr o_constr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [(h.fields o_constr "fc_globals"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c__PyFunction_FromConstructor_L116_fn [(CVal.ptr o_constr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [(h.fields o_constr "fc_globals"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c__PyFunction_FromConstructor_L116_fn [(CVal.ptr o_constr)] h = s_2.1)))

theorem c_Objects_funcobject_c__PyFunction_FromConstructor_L116_thm : c_Objects_funcobject_c__PyFunction_FromConstructor_L116_spec := by unfold c_Objects_funcobject_c__PyFunction_FromConstructor_L116_spec c_Objects_funcobject_c__PyFunction_FromConstructor_L116_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:422-447` (`PyFunction_SetDefaults`). -/
def c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn : CFunc :=
  { name := "PyFunction_SetDefaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 422
    lineEnd := 447
    params := ["op", "defaults"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 425)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "defaults") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "defaults" (.int 0)) (.ifElse (.binop .and (.var "defaults") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "defaults")]), (.binop .shl (.int 1) (.int 26))])) (.exprStmt (.call "Py_INCREF" [(.var "defaults")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "non-tuple default args")])) (.ret (.unop .neg (.int 1)))))) (.seq (.assignLocal "func" (.var "op")) (.seq (.exprStmt (.call "handle_func_event" [(.int 3), (.var "func"), (.var "defaults")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "func")])) (.seq (.assignLocal "old_defaults" (.field (.var "func") "func_defaults")) (.seq (.assignField (.var "func") "func_defaults" (.var "defaults")) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_defaults")])) (.ret (.int 0))))))))))))) }

def c_Objects_funcobject_c_PyFunction_SetDefaults_L422_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_defaults : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn [(CVal.ptr o_op), a_defaults] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_defaults (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn [(CVal.ptr o_op), a_defaults] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_defaults] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_defaults (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and a_defaults s_3.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn [(CVal.ptr o_op), a_defaults] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_defaults] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_defaults (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and a_defaults s_3.1)).truthy = false → ((callCFuncHeap c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn [(CVal.ptr o_op), a_defaults] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn [(CVal.ptr o_op), a_defaults] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_PyFunction_SetDefaults_L422_thm : c_Objects_funcobject_c_PyFunction_SetDefaults_L422_spec := by unfold c_Objects_funcobject_c_PyFunction_SetDefaults_L422_spec c_Objects_funcobject_c_PyFunction_SetDefaults_L422_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:471-497` (`PyFunction_SetKwDefaults`). -/
def c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn : CFunc :=
  { name := "PyFunction_SetKwDefaults"
    pyFile := "Objects/funcobject.c"
    lineStart := 471
    lineEnd := 497
    params := ["op", "defaults"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 474)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "defaults") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "defaults" (.int 0)) (.ifElse (.binop .and (.var "defaults") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "defaults")]), (.binop .shl (.int 1) (.int 29))])) (.exprStmt (.call "Py_INCREF" [(.var "defaults")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "non-dict keyword only default args")])) (.ret (.unop .neg (.int 1)))))) (.seq (.assignLocal "func" (.var "op")) (.seq (.exprStmt (.call "handle_func_event" [(.int 4), (.var "func"), (.var "defaults")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "func")])) (.seq (.assignLocal "old_kwdefaults" (.field (.var "func") "func_kwdefaults")) (.seq (.assignField (.var "func") "func_kwdefaults" (.var "defaults")) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_kwdefaults")])) (.ret (.int 0))))))))))))) }

def c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_defaults : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn [(CVal.ptr o_op), a_defaults] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_defaults (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn [(CVal.ptr o_op), a_defaults] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_defaults] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_defaults (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and a_defaults s_3.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn [(CVal.ptr o_op), a_defaults] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_defaults] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_defaults (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and a_defaults s_3.1)).truthy = false → ((callCFuncHeap c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn [(CVal.ptr o_op), a_defaults] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn [(CVal.ptr o_op), a_defaults] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_thm : c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_spec := by unfold c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_spec c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:510-536` (`PyFunction_SetClosure`). -/
def c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn : CFunc :=
  { name := "PyFunction_SetClosure"
    pyFile := "Objects/funcobject.c"
    lineStart := 510
    lineEnd := 536
    params := ["op", "closure"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 513)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "closure") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "closure" (.int 0)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "closure")]), (.binop .shl (.int 1) (.int 26))]) (.exprStmt (.call "Py_INCREF" [(.var "closure")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "expected tuple for closure, got '%.100s'"), (.field (.call "_Py_TYPE_impl" [(.var "closure")]) "tp_name")])) (.ret (.unop .neg (.int 1)))))) (.seq (.assignLocal "func" (.var "op")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "func_clear_version" [(.var "interp"), (.var "func")])) (.seq (.assignLocal "old_closure" (.field (.var "func") "func_closure")) (.seq (.assignField (.var "func") "func_closure" (.var "closure")) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_closure")])) (.ret (.int 0)))))))))))) }

def c_Objects_funcobject_c_PyFunction_SetClosure_L510_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn [(CVal.ptr o_op), a_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_closure (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn [(CVal.ptr o_op), a_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_closure] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_closure (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn [(CVal.ptr o_op), a_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_closure] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_closure (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn [(CVal.ptr o_op), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn [(CVal.ptr o_op), a_closure] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_PyFunction_SetClosure_L510_thm : c_Objects_funcobject_c_PyFunction_SetClosure_L510_spec := by unfold c_Objects_funcobject_c_PyFunction_SetClosure_L510_spec c_Objects_funcobject_c_PyFunction_SetClosure_L510_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:596-623` (`PyFunction_SetAnnotations`). -/
def c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn : CFunc :=
  { name := "PyFunction_SetAnnotations"
    pyFile := "Objects/funcobject.c"
    lineStart := 596
    lineEnd := 623
    params := ["op", "annotations"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/funcobject.c"), (.int 599)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "annotations") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "annotations" (.int 0)) (.ifElse (.binop .and (.var "annotations") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "annotations")]), (.binop .shl (.int 1) (.int 29))])) (.exprStmt (.call "Py_INCREF" [(.var "annotations")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "non-dict annotations")])) (.ret (.unop .neg (.int 1)))))) (.seq (.assignLocal "func" (.var "op")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_annotations" (.field (.var "func") "func_annotations")) (.seq (.assignField (.var "func") "func_annotations" (.var "annotations")) (.seq (.assignLocal "old_annotate" (.field (.var "func") "func_annotate")) (.seq (.assignField (.var "func") "func_annotate" (.int 0)) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_annotations")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_annotate")])) (.ret (.int 0)))))))))))))) }

def c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_annotations : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn [(CVal.ptr o_op), a_annotations] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_annotations (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn [(CVal.ptr o_op), a_annotations] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_annotations] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_annotations (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and a_annotations s_3.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn [(CVal.ptr o_op), a_annotations] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_op), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_annotations] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_annotations (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and a_annotations s_3.1)).truthy = false → ((callCFuncHeap c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn [(CVal.ptr o_op), a_annotations] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn [(CVal.ptr o_op), a_annotations] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_thm : c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_spec := by unfold c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_spec c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:716-733` (`func_set_name`). -/
def c_Objects_funcobject_c_func_set_name_L716_fn : CFunc :=
  { name := "func_set_name"
    pyFile := "Objects/funcobject.c"
    lineStart := 716
    lineEnd := 733
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__name__ must be set to a string object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_name" (.field (.var "op") "func_name")) (.seq (.assignField (.var "op") "func_name" (.call "_Py_NewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_name")])) (.ret (.int 0)))))))))) }

def c_Objects_funcobject_c_func_set_name_L716_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_name_L716_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_name_L716_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_set_name_L716_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_func_set_name_L716_thm : c_Objects_funcobject_c_func_set_name_L716_spec := by unfold c_Objects_funcobject_c_func_set_name_L716_spec c_Objects_funcobject_c_func_set_name_L716_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:743-761` (`func_set_qualname`). -/
def c_Objects_funcobject_c_func_set_qualname_L743_fn : CFunc :=
  { name := "func_set_qualname"
    pyFile := "Objects/funcobject.c"
    lineStart := 743
    lineEnd := 761
    params := ["self", "value", "_unused_ignored"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__qualname__ must be set to a string object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "handle_func_event" [(.int 5), (.var "op"), (.var "value")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_qualname" (.field (.var "op") "func_qualname")) (.seq (.assignField (.var "op") "func_qualname" (.call "_Py_NewRef" [(.var "value")])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_qualname")])) (.ret (.int 0))))))))))) }

def c_Objects_funcobject_c_func_set_qualname_L743_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_func_set_qualname_L743_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_func_set_qualname_L743_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_funcobject_c_func_set_qualname_L743_fn [(CVal.ptr o_self), a_value, a__unused_ignored] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_func_set_qualname_L743_thm : c_Objects_funcobject_c_func_set_qualname_L743_spec := by unfold c_Objects_funcobject_c_func_set_qualname_L743_spec c_Objects_funcobject_c_func_set_qualname_L743_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:934-956` (`function___annotate___set_impl`). -/
def c_Objects_funcobject_c_function___annotate___set_impl_L934_fn : CFunc :=
  { name := "function___annotate___set_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 934
    lineEnd := 956
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__annotate__ cannot be deleted")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "func_annotate"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0))) (.ifElse (.call "PyCallable_Check" [(.var "value")]) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "func_annotate"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "func_annotations"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__annotate__ must be callable or None")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_funcobject_c_function___annotate___set_impl_L934_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_value] h; let s_2 := defaultCEnv "_Py_NewRef" [a_value] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_self "func_annotate")))] s_2.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_3.2.fields o_self "func_annotations"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_value] h; let s_2 := defaultCEnv "_Py_NewRef" [a_value] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_self "func_annotate")))] s_2.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_3.2.fields o_self "func_annotations"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_value] h; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((callCFuncHeap c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_function___annotate___set_impl_L934_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_funcobject_c_function___annotate___set_impl_L934_thm : c_Objects_funcobject_c_function___annotate___set_impl_L934_spec := by unfold c_Objects_funcobject_c_function___annotate___set_impl_L934_spec c_Objects_funcobject_c_function___annotate___set_impl_L934_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:989-1005` (`function___annotations___set_impl`). -/
def c_Objects_funcobject_c_function___annotations___set_impl_L989_fn : CFunc :=
  { name := "function___annotations___set_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 989
    lineEnd := 1005
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "value" (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__annotations__ must be set to a dict object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "func_annotations"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "func_annotate"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0)))))) }

def c_Objects_funcobject_c_function___annotations___set_impl_L989_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "func_annotations")))] s_3.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_4.2.fields o_self "func_annotate"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "func_annotations")))] s_3.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_4.2.fields o_self "func_annotate"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [a_value] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "func_annotations")))] s_3.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_4.2.fields o_self "func_annotate"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [a_value] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (s_2.2.fields o_self "func_annotations")))] s_3.2; (((evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_4.2.fields o_self "func_annotate"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___annotations___set_impl_L989_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_function___annotations___set_impl_L989_thm : c_Objects_funcobject_c_function___annotations___set_impl_L989_spec := by unfold c_Objects_funcobject_c_function___annotations___set_impl_L989_spec c_Objects_funcobject_c_function___annotations___set_impl_L989_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1035-1047` (`function___type_params___set_impl`). -/
def c_Objects_funcobject_c_function___type_params___set_impl_L1035_fn : CFunc :=
  { name := "function___type_params___set_impl"
    pyFile := "Objects/funcobject.c"
    lineStart := 1035
    lineEnd := 1047
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__type_params__ must be set to a tuple")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "func_typeparams"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0)))) }

def c_Objects_funcobject_c_function___type_params___set_impl_L1035_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_function___type_params___set_impl_L1035_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_function___type_params___set_impl_L1035_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Objects_funcobject_c_function___type_params___set_impl_L1035_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_function___type_params___set_impl_L1035_thm : c_Objects_funcobject_c_function___type_params___set_impl_L1035_spec := by unfold c_Objects_funcobject_c_function___type_params___set_impl_L1035_spec c_Objects_funcobject_c_function___type_params___set_impl_L1035_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1050-1058` (`_Py_set_function_type_params`). -/
def c_Objects_funcobject_c__Py_set_function_type_params_L1050_fn : CFunc :=
  { name := "_Py_set_function_type_params"
    pyFile := "Objects/funcobject.c"
    lineStart := 1050
    lineEnd := 1058
    params := ["_unused_ignored", "func", "type_params"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "f" (.var "func")) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "f") "func_typeparams"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "type_params")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.call "_Py_NewRef" [(.var "func")])))))) }

def c_Objects_funcobject_c__Py_set_function_type_params_L1050_spec : Prop :=
  ∀ (h : CHeap) (a__unused_ignored : CVal) (o_func : Nat) (a_type_params : CVal),
    (let s_1 := defaultCEnv "_Py_NewRef" [a_type_params] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_func "func_typeparams")))] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(CVal.ptr o_func)] s_2.2; (callCFuncRet c_Objects_funcobject_c__Py_set_function_type_params_L1050_fn [a__unused_ignored, (CVal.ptr o_func), a_type_params] h = s_3.1))

theorem c_Objects_funcobject_c__Py_set_function_type_params_L1050_thm : c_Objects_funcobject_c__Py_set_function_type_params_L1050_spec := by unfold c_Objects_funcobject_c__Py_set_function_type_params_L1050_spec c_Objects_funcobject_c__Py_set_function_type_params_L1050_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1391-1407` (`functools_wraps`). -/
def c_Objects_funcobject_c_functools_wraps_L1391_fn : CFunc :=
  { name := "functools_wraps"
    pyFile := "Objects/funcobject.c"
    lineStart := 1391
    lineEnd := 1407
    params := ["wrapper", "wrapped"]
    body := (.seq (.ifElse (.binop .lt (.call "functools_copy_attr" [(.var "wrapper"), (.var "wrapped"), (.unop .addr (.opaque "_Py_ID:__module__" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "functools_copy_attr" [(.var "wrapper"), (.var "wrapped"), (.unop .addr (.opaque "_Py_ID:__name__" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "functools_copy_attr" [(.var "wrapper"), (.var "wrapped"), (.unop .addr (.opaque "_Py_ID:__qualname__" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "functools_copy_attr" [(.var "wrapper"), (.var "wrapped"), (.unop .addr (.opaque "_Py_ID:__doc__" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Objects_funcobject_c_functools_wraps_L1391_spec : Prop :=
  ∀ (h : CHeap) (a_wrapper : CVal) (a_wrapped : CVal),
    (let s_1 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_functools_wraps_L1391_fn [a_wrapper, a_wrapped] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; let s_2 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_functools_wraps_L1391_fn [a_wrapper, a_wrapped] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; let s_2 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; let s_3 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" []))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_functools_wraps_L1391_fn [a_wrapper, a_wrapped] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; let s_2 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; let s_3 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" []))] s_2.2; let s_4 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_functools_wraps_L1391_fn [a_wrapper, a_wrapped] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__module__" []))] h; let s_2 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" []))] s_1.2; let s_3 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" []))] s_2.2; let s_4 := defaultCEnv "functools_copy_attr" [a_wrapper, a_wrapped, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" []))] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_functools_wraps_L1391_fn [a_wrapper, a_wrapped] h = (CVal.int 0))))

theorem c_Objects_funcobject_c_functools_wraps_L1391_thm : c_Objects_funcobject_c_functools_wraps_L1391_spec := by unfold c_Objects_funcobject_c_functools_wraps_L1391_spec c_Objects_funcobject_c_functools_wraps_L1391_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1412-1439` (`descriptor_get_wrapped_attribute`). -/
def c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_fn : CFunc :=
  { name := "descriptor_get_wrapped_attribute"
    pyFile := "Objects/funcobject.c"
    lineStart := 1412
    lineEnd := 1439
    params := ["wrapped", "obj", "name"]
    body := (.seq (.callAssign "dict" "PyObject_GenericGetDict" [(.var "obj"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "dict"), (.var "name"), (.unop .addr (.var "res"))]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "res"))) .nop) (.seq (.callAssign "res" "PyObject_GetAttr" [(.var "wrapped"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "dict"), (.var "name"), (.var "res")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "res")))))))))) }

def c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_spec : Prop :=
  ∀ (h : CHeap) (a_wrapped : CVal) (a_obj : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_obj, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_fn [a_wrapped, a_obj, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_obj, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, a_name, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_fn [a_wrapped, a_obj, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_obj, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, a_name, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_fn [a_wrapped, a_obj, a_name] h = CVal.null)))

theorem c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_thm : c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_spec := by unfold c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_spec c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1442-1472` (`descriptor_set_wrapped_attribute`). -/
def c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn : CFunc :=
  { name := "descriptor_set_wrapped_attribute"
    pyFile := "Objects/funcobject.c"
    lineStart := 1442
    lineEnd := 1472
    params := ["oobj", "name", "value", "type_name"]
    body := (.seq (.callAssign "dict" "PyObject_GenericGetDict" [(.var "oobj"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyDict_DelItem" [(.var "dict"), (.var "name")]) (.int 0)) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyError")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "'%.200s' object has no attribute '%U'"), (.var "type_name"), (.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1)))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))) (.seq (.callAssign "result" "PyDict_SetItem" [(.var "dict"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "result"))))))) }

def c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_spec : Prop :=
  ∀ (h : CHeap) (a_oobj : CVal) (a_name : CVal) (a_value : CVal) (a_type_name : CVal),
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_oobj, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn [a_oobj, a_name, a_value, a_type_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_oobj, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_DelItem" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = true → ((callCFuncHeap c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn [a_oobj, a_name, a_value, a_type_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn [a_oobj, a_name, a_value, a_type_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_oobj, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_DelItem" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = false → (callCFuncRet c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn [a_oobj, a_name, a_value, a_type_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_oobj, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_DelItem" [s_1.1, a_name] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn [a_oobj, a_name, a_value, a_type_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GenericGetDict" [a_oobj, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_SetItem" [s_1.1, a_name, a_value] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn [a_oobj, a_name, a_value, a_type_name] h = s_2.1)))

theorem c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_thm : c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_spec := by unfold c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_spec c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1544-1554` (`cm_set_callable`). -/
def c_Objects_funcobject_c_cm_set_callable_L1544_fn : CFunc :=
  { name := "cm_set_callable"
    pyFile := "Objects/funcobject.c"
    lineStart := 1544
    lineEnd := 1554
    params := ["cm", "callable"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "cm") "cm_callable") (.var "callable")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "cm") "cm_callable"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "callable")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.call "functools_wraps" [(.var "cm"), (.field (.var "cm") "cm_callable")]))))) }

def c_Objects_funcobject_c_cm_set_callable_L1544_spec : Prop :=
  ∀ (h : CHeap) (o_cm : Nat) (a_callable : CVal),
    (((evalBinOp .eq (h.fields o_cm "cm_callable") a_callable)).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_set_callable_L1544_fn [(CVal.ptr o_cm), a_callable] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_callable] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_cm "cm_callable")))] s_1.2; let s_3 := defaultCEnv "functools_wraps" [(CVal.ptr o_cm), (s_2.2.fields o_cm "cm_callable")] s_2.2; (((evalBinOp .eq (h.fields o_cm "cm_callable") a_callable)).truthy = false → (callCFuncRet c_Objects_funcobject_c_cm_set_callable_L1544_fn [(CVal.ptr o_cm), a_callable] h = s_3.1)))

theorem c_Objects_funcobject_c_cm_set_callable_L1544_thm : c_Objects_funcobject_c_cm_set_callable_L1544_spec := by unfold c_Objects_funcobject_c_cm_set_callable_L1544_spec c_Objects_funcobject_c_cm_set_callable_L1544_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1557-1577` (`cm_new`). -/
def c_Objects_funcobject_c_cm_new_L1557_fn : CFunc :=
  { name := "cm_new"
    pyFile := "Objects/funcobject.c"
    lineStart := 1557
    lineEnd := 1577
    params := ["type", "args", "kwds"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "classmethod"), (.var "kwds")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "classmethod"), (.int 1), (.int 1), (.unop .addr (.var "callable"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "cm" "PyType_GenericAlloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cm") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "cm")])) (.seq (.ifElse (.binop .lt (.call "cm_set_callable" [(.var "cm"), (.var "callable")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cm")])) (.ret (.int 0))) .nop) (.ret (.var "cm")))))))) }

def c_Objects_funcobject_c_cm_new_L1557_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "classmethod"), a_kwds] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_new_L1557_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "classmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "classmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_new_L1557_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "classmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "classmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyType_GenericAlloc" [a_type, (CVal.int 0)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_new_L1557_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "classmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "classmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyType_GenericAlloc" [a_type, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_3.1] s_3.2; let s_5 := defaultCEnv "cm_set_callable" [s_3.1, CVal.null] s_4.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_cm_new_L1557_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "classmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "classmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyType_GenericAlloc" [a_type, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_3.1] s_3.2; let s_5 := defaultCEnv "cm_set_callable" [s_3.1, CVal.null] s_4.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_cm_new_L1557_fn [a_type, a_args, a_kwds] h = s_3.1)))

theorem c_Objects_funcobject_c_cm_new_L1557_thm : c_Objects_funcobject_c_cm_new_L1557_spec := by unfold c_Objects_funcobject_c_cm_new_L1557_spec c_Objects_funcobject_c_cm_new_L1557_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1806-1816` (`sm_set_callable`). -/
def c_Objects_funcobject_c_sm_set_callable_L1806_fn : CFunc :=
  { name := "sm_set_callable"
    pyFile := "Objects/funcobject.c"
    lineStart := 1806
    lineEnd := 1816
    params := ["sm", "callable"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "sm") "sm_callable") (.var "callable")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "sm") "sm_callable"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "callable")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.call "functools_wraps" [(.var "sm"), (.field (.var "sm") "sm_callable")]))))) }

def c_Objects_funcobject_c_sm_set_callable_L1806_spec : Prop :=
  ∀ (h : CHeap) (o_sm : Nat) (a_callable : CVal),
    (((evalBinOp .eq (h.fields o_sm "sm_callable") a_callable)).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_set_callable_L1806_fn [(CVal.ptr o_sm), a_callable] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_NewRef" [a_callable] h; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (h.fields o_sm "sm_callable")))] s_1.2; let s_3 := defaultCEnv "functools_wraps" [(CVal.ptr o_sm), (s_2.2.fields o_sm "sm_callable")] s_2.2; (((evalBinOp .eq (h.fields o_sm "sm_callable") a_callable)).truthy = false → (callCFuncRet c_Objects_funcobject_c_sm_set_callable_L1806_fn [(CVal.ptr o_sm), a_callable] h = s_3.1)))

theorem c_Objects_funcobject_c_sm_set_callable_L1806_thm : c_Objects_funcobject_c_sm_set_callable_L1806_spec := by unfold c_Objects_funcobject_c_sm_set_callable_L1806_spec c_Objects_funcobject_c_sm_set_callable_L1806_fn; c_wp_loop

/-- Mirror of `Objects/funcobject.c:1819-1839` (`sm_new`). -/
def c_Objects_funcobject_c_sm_new_L1819_fn : CFunc :=
  { name := "sm_new"
    pyFile := "Objects/funcobject.c"
    lineStart := 1819
    lineEnd := 1839
    params := ["type", "args", "kwds"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "staticmethod"), (.var "kwds")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "staticmethod"), (.int 1), (.int 1), (.unop .addr (.var "callable"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "sm" "PyType_GenericAlloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "sm") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "sm")])) (.seq (.ifElse (.binop .lt (.call "sm_set_callable" [(.var "sm"), (.var "callable")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sm")])) (.ret (.int 0))) .nop) (.ret (.var "sm")))))))) }

def c_Objects_funcobject_c_sm_new_L1819_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "staticmethod"), a_kwds] h; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_new_L1819_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "staticmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "staticmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_new_L1819_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "staticmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "staticmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyType_GenericAlloc" [a_type, (CVal.int 0)] s_2.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_new_L1819_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "staticmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "staticmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyType_GenericAlloc" [a_type, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_3.1] s_3.2; let s_5 := defaultCEnv "sm_set_callable" [s_3.1, CVal.null] s_4.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_funcobject_c_sm_new_L1819_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "staticmethod"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "staticmethod"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyType_GenericAlloc" [a_type, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_3.1] s_3.2; let s_5 := defaultCEnv "sm_set_callable" [s_3.1, CVal.null] s_4.2; (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_funcobject_c_sm_new_L1819_fn [a_type, a_args, a_kwds] h = s_3.1)))

theorem c_Objects_funcobject_c_sm_new_L1819_thm : c_Objects_funcobject_c_sm_new_L1819_spec := by unfold c_Objects_funcobject_c_sm_new_L1819_spec c_Objects_funcobject_c_sm_new_L1819_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:55-68` (`copy_eval_breaker_bits`). -/
def c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn (fuel : Nat) : CFunc :=
  { name := "copy_eval_breaker_bits"
    pyFile := "Python/ceval_gil.c"
    lineStart := 55
    lineEnd := 68
    params := ["from", "to", "mask"]
    body := (.seq (.assignLocal "from_bits" (.binop .band (.call "_Py_atomic_load_uintptr_relaxed" [(.var "from")]) (.var "mask"))) (.seq (.callAssign "old_value" "_Py_atomic_load_uintptr_relaxed" [(.var "to")]) (.seq (.assignLocal "to_bits" (.binop .band (.var "old_value") (.var "mask"))) (.seq (.ifElse (.binop .eq (.var "from_bits") (.var "to_bits")) (.ret .void) .nop) (.seq (.assignLocal "new_value" (.binop .bor (.binop .band (.var "old_value") (.unop .bnot (.var "mask"))) (.var "from_bits"))) (.whileLoop fuel (.unop .not (.call "_Py_atomic_compare_exchange_uintptr" [(.var "to"), (.unop .addr (.var "old_value")), (.var "new_value")])) (.assignLocal "new_value" (.binop .bor (.binop .band (.var "old_value") (.unop .bnot (.var "mask"))) (.var "from_bits"))))))))) }

def c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_from : CVal) (a_to : CVal) (a_mask : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_from] h; let s_2 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_to] s_1.2; (((evalBinOp .eq (evalBinOp .band s_1.1 a_mask) (evalBinOp .band s_2.1 a_mask))).truthy = true → (callCFuncRet (c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn (fuel + 2)) [a_from, a_to, a_mask] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_from] h; let s_2 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_to] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [a_to, (evalUnOp .addr s_2.1), (evalBinOp .bor (evalBinOp .band s_2.1 (evalUnOp .bnot a_mask)) (evalBinOp .band s_1.1 a_mask))] s_2.2; (((evalBinOp .eq (evalBinOp .band s_1.1 a_mask) (evalBinOp .band s_2.1 a_mask))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((callCFuncHeap (c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn (fuel + 2)) [a_from, a_to, a_mask] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn (fuel + 2)) [a_from, a_to, a_mask] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_from] h; let s_2 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_to] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [a_to, (evalUnOp .addr s_2.1), (evalBinOp .bor (evalBinOp .band s_2.1 (evalUnOp .bnot a_mask)) (evalBinOp .band s_1.1 a_mask))] s_2.2; let s_4 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [a_to, (evalUnOp .addr s_2.1), (evalBinOp .bor (evalBinOp .band s_2.1 (evalUnOp .bnot a_mask)) (evalBinOp .band s_1.1 a_mask))] s_3.2; (((evalBinOp .eq (evalBinOp .band s_1.1 a_mask) (evalBinOp .band s_2.1 a_mask))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((callCFuncHeap (c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn (fuel + 2)) [a_from, a_to, a_mask] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn (fuel + 2)) [a_from, a_to, a_mask] h).exc = (s_4.2).exc)))

theorem c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_thm : c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_spec := by unfold c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_spec c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:73-99` (`update_eval_breaker_for_thread`). -/
def c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn : CFunc :=
  { name := "update_eval_breaker_for_thread"
    pyFile := "Python/ceval_gil.c"
    lineStart := 73
    lineEnd := 99
    params := ["interp", "tstate"]
    body := (.seq (.callAssign "npending" "_Py_atomic_load_int32_relaxed" [(.unop .addr (.field (.field (.field (.var "interp") "ceval") "pending") "npending"))]) (.seq (.ifElse (.var "npending") (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 2))])) (.ifElse (.call "_Py_IsMainThread" []) (.seq (.callAssign "npending" "_Py_atomic_load_int32_relaxed" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "ceval") "pending_mainthread") "npending"))]) (.ifElse (.var "npending") (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 2))])) .nop)) .nop)) (.exprStmt (.call "copy_eval_breaker_bits" [(.unop .addr (.field (.field (.var "interp") "ceval") "instrumentation_version")), (.unop .addr (.field (.var "tstate") "eval_breaker")), (.unop .bnot (.binop .sub (.binop .shl (.int 1) (.int 8)) (.int 1)))])))) }

def c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_Py_atomic_load_int32_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "ceval") "pending") "npending"))] h; let s_2 := defaultCEnv "_Py_set_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_1.2; let s_3 := defaultCEnv "copy_eval_breaker_bits" [(evalUnOp .addr (fieldVal s_2.2 (s_2.2.fields o_interp "ceval") "instrumentation_version")), (evalUnOp .addr (s_2.2.fields o_tstate "eval_breaker")), (evalUnOp .bnot (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1)))] s_2.2; ((s_1.1).truthy = true → ((callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int32_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "ceval") "pending") "npending"))] h; let s_2 := defaultCEnv "_Py_IsMainThread" [] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int32_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "pending_mainthread") "npending"))] s_2.2; let s_4 := defaultCEnv "_Py_set_eval_breaker_bit" [(CVal.ptr o_tstate), (evalBinOp .shl (CVal.int 1) (CVal.int 2))] s_3.2; let s_5 := defaultCEnv "copy_eval_breaker_bits" [(evalUnOp .addr (fieldVal s_4.2 (s_4.2.fields o_interp "ceval") "instrumentation_version")), (evalUnOp .addr (s_4.2.fields o_tstate "eval_breaker")), (evalUnOp .bnot (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1)))] s_4.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → ((callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int32_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "ceval") "pending") "npending"))] h; let s_2 := defaultCEnv "_Py_IsMainThread" [] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int32_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "pending_mainthread") "npending"))] s_2.2; let s_4 := defaultCEnv "copy_eval_breaker_bits" [(evalUnOp .addr (fieldVal s_3.2 (s_3.2.fields o_interp "ceval") "instrumentation_version")), (evalUnOp .addr (s_3.2.fields o_tstate "eval_breaker")), (evalUnOp .bnot (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1)))] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = false → ((callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int32_relaxed" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "ceval") "pending") "npending"))] h; let s_2 := defaultCEnv "_Py_IsMainThread" [] s_1.2; let s_3 := defaultCEnv "copy_eval_breaker_bits" [(evalUnOp .addr (fieldVal s_2.2 (s_2.2.fields o_interp "ceval") "instrumentation_version")), (evalUnOp .addr (s_2.2.fields o_tstate "eval_breaker")), (evalUnOp .bnot (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1)))] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate)] h).exc = (s_3.2).exc)))

theorem c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_thm : c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_spec := by unfold c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_spec c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:623-639` (`_PyEval_ReInitThreads`). -/
def c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_fn : CFunc :=
  { name := "_PyEval_ReInitThreads"
    pyFile := "Python/ceval_gil.c"
    lineStart := 623
    lineEnd := 639
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "interp") (.call "_PyInterpreterState_Main" []))])) (.seq (.assignLocal "gil" (.field (.field (.field (.var "tstate") "interp") "ceval") "gil")) (.seq (.ifElse (.unop .not (.call "gil_created" [(.var "gil")])) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.exprStmt (.call "recreate_gil" [(.var "gil")])) (.seq (.exprStmt (.call "take_gil" [(.var "tstate")])) (.seq (.assignLocal "pending" (.unop .addr (.field (.field (.field (.var "tstate") "interp") "ceval") "pending"))) (.seq (.exprStmt (.call "_PyMutex_at_fork_reinit" [(.unop .addr (.field (.var "pending") "mutex"))])) (.ret (.opaque "compound_lit" []))))))))) }

def c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_Main" [] h; let s_2 := defaultCEnv "gil_created" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_fn [(CVal.ptr o_tstate)] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_Main" [] h; let s_2 := defaultCEnv "gil_created" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil")] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_fn [(CVal.ptr o_tstate)] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_thm : c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_spec := by unfold c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_spec c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:762-772` (`_pop_pending_call`). -/
def c_Python_ceval_gil_c__pop_pending_call_L762_fn : CFunc :=
  { name := "_pop_pending_call"
    pyFile := "Python/ceval_gil.c"
    lineStart := 762
    lineEnd := 772
    params := ["pending", "func", "arg", "flags"]
    body := (.seq (.callAssign "i" "_next_pending_call" [(.var "pending"), (.var "func"), (.var "arg"), (.var "flags")]) (.ifElse (.binop .ge (.var "i") (.int 0)) (.seq (.assignIndex (.field (.var "pending") "calls") (.var "i") (.opaque "compound_lit" [])) (.seq (.assignField (.var "pending") "first" (.binop .mod (.binop .add (.var "i") (.int 1)) (.int 300))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "pending") "npending") (.int 0))])) (.exprStmt (.call "_Py_atomic_add_int32" [(.unop .addr (.field (.var "pending") "npending")), (.unop .neg (.int 1))]))))) .nop)) }

def c_Python_ceval_gil_c__pop_pending_call_L762_spec : Prop :=
  ∀ (h : CHeap) (o_pending : Nat) (a_func : CVal) (a_arg : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "_next_pending_call" [(CVal.ptr o_pending), a_func, a_arg, a_flags] h; let s_2 := defaultCEnv "_Py_atomic_add_int32" [(evalUnOp .addr (((setIndexVal s_1.2 (s_1.2.fields o_pending "calls") s_1.1 (CVal.opaque "compound_lit" [])).setField o_pending "first" (evalBinOp .mod (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.int 300))).fields o_pending "npending")), (evalUnOp .neg (CVal.int 1))] ((setIndexVal s_1.2 (s_1.2.fields o_pending "calls") s_1.1 (CVal.opaque "compound_lit" [])).setField o_pending "first" (evalBinOp .mod (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.int 300))); (((evalBinOp .ge s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_ceval_gil_c__pop_pending_call_L762_fn [(CVal.ptr o_pending), a_func, a_arg, a_flags] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c__pop_pending_call_L762_fn [(CVal.ptr o_pending), a_func, a_arg, a_flags] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_next_pending_call" [(CVal.ptr o_pending), a_func, a_arg, a_flags] h; (((evalBinOp .ge s_1.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_ceval_gil_c__pop_pending_call_L762_fn [(CVal.ptr o_pending), a_func, a_arg, a_flags] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_ceval_gil_c__pop_pending_call_L762_fn [(CVal.ptr o_pending), a_func, a_arg, a_flags] h).exc = (s_1.2).exc)))

theorem c_Python_ceval_gil_c__pop_pending_call_L762_thm : c_Python_ceval_gil_c__pop_pending_call_L762_spec := by unfold c_Python_ceval_gil_c__pop_pending_call_L762_spec c_Python_ceval_gil_c__pop_pending_call_L762_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:780-808` (`_PyEval_AddPendingCall`). -/
def c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_fn : CFunc :=
  { name := "_PyEval_AddPendingCall"
    pyFile := "Python/ceval_gil.c"
    lineStart := 780
    lineEnd := 808
    params := ["interp", "func", "arg", "flags"]
    body := (.seq (.assignLocal "pending" (.unop .addr (.field (.field (.var "interp") "ceval") "pending"))) (.seq (.assignLocal "main_only" (.binop .ne (.binop .band (.var "flags") (.int 1)) (.int 0))) (.seq (.ifElse (.var "main_only") (.seq (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsMainInterpreter" [(.var "interp")])])) (.assignLocal "pending" (.unop .addr (.field (.field (.var "_PyRuntime") "ceval") "pending_mainthread")))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.seq (.callAssign "result" "_push_pending_call" [(.var "pending"), (.var "func"), (.var "arg"), (.var "flags")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.seq (.ifElse (.var "main_only") (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.field (.var "_PyRuntime") "main_tstate"), (.binop .shl (.int 1) (.int 2))])) (.exprStmt (.call "signal_active_thread" [(.var "interp"), (.binop .shl (.int 1) (.int 2))]))) (.ret (.var "result"))))))))) }

def c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_func : CVal) (a_arg : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [(CVal.ptr o_interp)] h; let s_2 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "pending_mainthread")) "mutex"))] s_1.2; let s_3 := defaultCEnv "_push_pending_call" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "pending_mainthread")), a_func, a_arg, a_flags] s_2.2; (((evalBinOp .ne (evalBinOp .band a_flags (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalBinOp .band a_flags (CVal.int 1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_fn [(CVal.ptr o_interp), a_func, a_arg, a_flags] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (fieldVal h (h.fields o_interp "ceval") "pending")) "mutex"))] h; let s_2 := defaultCEnv "_push_pending_call" [(evalUnOp .addr (fieldVal h (h.fields o_interp "ceval") "pending")), a_func, a_arg, a_flags] s_1.2; (((evalBinOp .ne (evalBinOp .band a_flags (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalBinOp .band a_flags (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_fn [(CVal.ptr o_interp), a_func, a_arg, a_flags] h = s_2.1)))

theorem c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_thm : c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_spec := by unfold c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_spec c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:844-889` (`_make_pending_calls`). -/
def c_Python_ceval_gil_c__make_pending_calls_L844_fn (fuel : Nat) : CFunc :=
  { name := "_make_pending_calls"
    pyFile := "Python/ceval_gil.c"
    lineStart := 844
    lineEnd := 889
    params := ["pending", "p_npending"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "npending" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.opaque "sizeof_" []) (.opaque "sizeof_size_t" [])) (.binop .le (.field (.var "pending") "max") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))))])) (.seq (.assignLocal "maxloop" (.field (.var "pending") "maxloop")) (.seq (.ifElse (.binop .eq (.var "maxloop") (.int 0)) (.assignLocal "maxloop" (.field (.var "pending") "max")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "maxloop") (.int 0)) (.binop .le (.var "maxloop") (.field (.var "pending") "max")))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "maxloop")) (.seq (.seq (.assignLocal "func" (.int 0)) (.seq (.assignLocal "arg" (.int 0)) (.seq (.assignLocal "flags" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.seq (.exprStmt (.call "_pop_pending_call" [(.var "pending"), (.unop .addr (.var "func")), (.unop .addr (.var "arg")), (.unop .addr (.var "flags"))])) (.seq (.assignLocal "npending" (.field (.var "pending") "npending")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "npending") (.int 0))])) .nop) (.seq (.callAssign "res" "func" [(.var "arg")]) (.seq (.ifElse (.binop .and (.binop .band (.var "flags") (.int 2)) (.binop .ne (.var "arg") (.int 0))) (.exprStmt (.call "PyMem_RawFree" [(.var "arg")])) .nop) (.ifElse (.binop .ne (.var "res") (.int 0)) (.assignLocal "res" (.unop .neg (.int 1))) .nop))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.var "npending")) (.ret (.var "res")))))))))) }

def c_Python_ceval_gil_c__make_pending_calls_L844_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_pending : Nat) (a_p_npending : CVal),
    (((evalBinOp .eq (h.fields o_pending "maxloop") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (h.fields o_pending "max"))).truthy = false → (callCFuncRet (c_Python_ceval_gil_c__make_pending_calls_L844_fn (fuel + 2)) [(CVal.ptr o_pending), a_p_npending] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_pending "maxloop") (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_pending "maxloop"))).truthy = false → (callCFuncRet (c_Python_ceval_gil_c__make_pending_calls_L844_fn (fuel + 2)) [(CVal.ptr o_pending), a_p_npending] h = (CVal.int 0)))

theorem c_Python_ceval_gil_c__make_pending_calls_L844_thm : c_Python_ceval_gil_c__make_pending_calls_L844_spec := by unfold c_Python_ceval_gil_c__make_pending_calls_L844_spec c_Python_ceval_gil_c__make_pending_calls_L844_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-predicate-L1037"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_predicate"]
    statement := "_Py_uop_sym_new_predicate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_symbols.c:1037-1053"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_predicate_L1037_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-new-truthiness-L1103"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_new_truthiness"]
    statement := "_Py_uop_sym_new_truthiness satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:1103-1125"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_new_truthiness_L1103_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-frame-new-from-symbol-L1327"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_frame_new_from_symbol"]
    statement := "_Py_uop_frame_new_from_symbol satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/optimizer_symbols.c:1327-1350"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_frame_new_from_symbol_L1327_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha3-384-impl-L1281"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha3_384_impl"]
    statement := "_hmac_compute_sha3_384_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1281-1285"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha3_384_impl_L1281_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-sha3-512-impl-L1297"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_sha3_512_impl"]
    statement := "_hmac_compute_sha3_512_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1297-1301"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_sha3_512_impl_L1297_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-blake2s-32-impl-L1313"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_blake2s_32_impl"]
    statement := "_hmac_compute_blake2s_32_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1313-1317"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_blake2s_32_impl_L1313_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-blake2b-32-impl-L1329"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_blake2b_32_impl"]
    statement := "_hmac_compute_blake2b_32_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1329-1333"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_blake2b_32_impl_L1329_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmacmodule-init-hash-info-table-L1491"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmacmodule_init_hash_info_table"]
    statement := "hmacmodule_init_hash_info_table satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/hmacmodule.c:1491-1496"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_spec
    thm := some ``c_Modules_hmacmodule_c_hmacmodule_init_hash_info_table_L1491_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmacmodule-init-strings-L1532"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmacmodule_init_strings"]
    statement := "hmacmodule_init_strings satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1532-1544"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_spec
    thm := some ``c_Modules_hmacmodule_c_hmacmodule_init_strings_L1532_thm },
  { id := "c-wp-Objects-funcobject-c-notify-func-watchers-L30"
    pyFile := "Objects/funcobject.c"
    pyFns := ["notify_func_watchers"]
    statement := "notify_func_watchers satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/funcobject.c:30-50"
    status := .proven
    prop := ``c_Objects_funcobject_c_notify_func_watchers_L30_spec
    thm := some ``c_Objects_funcobject_c_notify_func_watchers_L30_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-AddWatcher-L82"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_AddWatcher"]
    statement := "PyFunction_AddWatcher satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/funcobject.c:82-95"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_AddWatcher_L82_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_AddWatcher_L82_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-FromConstructor-L116"
    pyFile := "Objects/funcobject.c"
    pyFns := ["_PyFunction_FromConstructor"]
    statement := "_PyFunction_FromConstructor satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:116-154"
    status := .proven
    prop := ``c_Objects_funcobject_c__PyFunction_FromConstructor_L116_spec
    thm := some ``c_Objects_funcobject_c__PyFunction_FromConstructor_L116_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-SetDefaults-L422"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_SetDefaults"]
    statement := "PyFunction_SetDefaults satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/funcobject.c:422-447"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_SetDefaults_L422_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_SetDefaults_L422_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-SetKwDefaults-L471"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_SetKwDefaults"]
    statement := "PyFunction_SetKwDefaults satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/funcobject.c:471-497"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_SetKwDefaults_L471_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-SetClosure-L510"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_SetClosure"]
    statement := "PyFunction_SetClosure satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/funcobject.c:510-536"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_SetClosure_L510_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_SetClosure_L510_thm },
  { id := "c-wp-Objects-funcobject-c-PyFunction-SetAnnotations-L596"
    pyFile := "Objects/funcobject.c"
    pyFns := ["PyFunction_SetAnnotations"]
    statement := "PyFunction_SetAnnotations satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/funcobject.c:596-623"
    status := .proven
    prop := ``c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_spec
    thm := some ``c_Objects_funcobject_c_PyFunction_SetAnnotations_L596_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-name-L716"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_name"]
    statement := "func_set_name satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:716-733"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_name_L716_spec
    thm := some ``c_Objects_funcobject_c_func_set_name_L716_thm },
  { id := "c-wp-Objects-funcobject-c-func-set-qualname-L743"
    pyFile := "Objects/funcobject.c"
    pyFns := ["func_set_qualname"]
    statement := "func_set_qualname satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:743-761"
    status := .proven
    prop := ``c_Objects_funcobject_c_func_set_qualname_L743_spec
    thm := some ``c_Objects_funcobject_c_func_set_qualname_L743_thm },
  { id := "c-wp-Objects-funcobject-c-function-annotate-set-impl-L934"
    pyFile := "Objects/funcobject.c"
    pyFns := ["function___annotate___set_impl"]
    statement := "function___annotate___set_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/funcobject.c:934-956"
    status := .proven
    prop := ``c_Objects_funcobject_c_function___annotate___set_impl_L934_spec
    thm := some ``c_Objects_funcobject_c_function___annotate___set_impl_L934_thm },
  { id := "c-wp-Objects-funcobject-c-function-annotations-set-impl-L989"
    pyFile := "Objects/funcobject.c"
    pyFns := ["function___annotations___set_impl"]
    statement := "function___annotations___set_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/funcobject.c:989-1005"
    status := .proven
    prop := ``c_Objects_funcobject_c_function___annotations___set_impl_L989_spec
    thm := some ``c_Objects_funcobject_c_function___annotations___set_impl_L989_thm },
  { id := "c-wp-Objects-funcobject-c-function-type-params-set-impl-L1035"
    pyFile := "Objects/funcobject.c"
    pyFns := ["function___type_params___set_impl"]
    statement := "function___type_params___set_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:1035-1047"
    status := .proven
    prop := ``c_Objects_funcobject_c_function___type_params___set_impl_L1035_spec
    thm := some ``c_Objects_funcobject_c_function___type_params___set_impl_L1035_thm },
  { id := "c-wp-Objects-funcobject-c-Py-set-function-type-params-L1050"
    pyFile := "Objects/funcobject.c"
    pyFns := ["_Py_set_function_type_params"]
    statement := "_Py_set_function_type_params satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/funcobject.c:1050-1058"
    status := .proven
    prop := ``c_Objects_funcobject_c__Py_set_function_type_params_L1050_spec
    thm := some ``c_Objects_funcobject_c__Py_set_function_type_params_L1050_thm },
  { id := "c-wp-Objects-funcobject-c-functools-wraps-L1391"
    pyFile := "Objects/funcobject.c"
    pyFns := ["functools_wraps"]
    statement := "functools_wraps satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/funcobject.c:1391-1407"
    status := .proven
    prop := ``c_Objects_funcobject_c_functools_wraps_L1391_spec
    thm := some ``c_Objects_funcobject_c_functools_wraps_L1391_thm },
  { id := "c-wp-Objects-funcobject-c-descriptor-get-wrapped-attribute-L1412"
    pyFile := "Objects/funcobject.c"
    pyFns := ["descriptor_get_wrapped_attribute"]
    statement := "descriptor_get_wrapped_attribute satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/funcobject.c:1412-1439"
    status := .proven
    prop := ``c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_spec
    thm := some ``c_Objects_funcobject_c_descriptor_get_wrapped_attribute_L1412_thm },
  { id := "c-wp-Objects-funcobject-c-descriptor-set-wrapped-attribute-L1442"
    pyFile := "Objects/funcobject.c"
    pyFns := ["descriptor_set_wrapped_attribute"]
    statement := "descriptor_set_wrapped_attribute satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/funcobject.c:1442-1472"
    status := .proven
    prop := ``c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_spec
    thm := some ``c_Objects_funcobject_c_descriptor_set_wrapped_attribute_L1442_thm },
  { id := "c-wp-Objects-funcobject-c-cm-set-callable-L1544"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_set_callable"]
    statement := "cm_set_callable satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:1544-1554"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_set_callable_L1544_spec
    thm := some ``c_Objects_funcobject_c_cm_set_callable_L1544_thm },
  { id := "c-wp-Objects-funcobject-c-cm-new-L1557"
    pyFile := "Objects/funcobject.c"
    pyFns := ["cm_new"]
    statement := "cm_new satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/funcobject.c:1557-1577"
    status := .proven
    prop := ``c_Objects_funcobject_c_cm_new_L1557_spec
    thm := some ``c_Objects_funcobject_c_cm_new_L1557_thm },
  { id := "c-wp-Objects-funcobject-c-sm-set-callable-L1806"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_set_callable"]
    statement := "sm_set_callable satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/funcobject.c:1806-1816"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_set_callable_L1806_spec
    thm := some ``c_Objects_funcobject_c_sm_set_callable_L1806_thm },
  { id := "c-wp-Objects-funcobject-c-sm-new-L1819"
    pyFile := "Objects/funcobject.c"
    pyFns := ["sm_new"]
    statement := "sm_new satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/funcobject.c:1819-1839"
    status := .proven
    prop := ``c_Objects_funcobject_c_sm_new_L1819_spec
    thm := some ``c_Objects_funcobject_c_sm_new_L1819_thm },
  { id := "c-wp-Python-ceval-gil-c-copy-eval-breaker-bits-L55"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["copy_eval_breaker_bits"]
    statement := "copy_eval_breaker_bits satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/ceval_gil.c:55-68"
    status := .proven
    prop := ``c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_spec
    thm := some ``c_Python_ceval_gil_c_copy_eval_breaker_bits_L55_thm },
  { id := "c-wp-Python-ceval-gil-c-update-eval-breaker-for-thread-L73"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["update_eval_breaker_for_thread"]
    statement := "update_eval_breaker_for_thread satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval_gil.c:73-99"
    status := .proven
    prop := ``c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_spec
    thm := some ``c_Python_ceval_gil_c_update_eval_breaker_for_thread_L73_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-ReInitThreads-L623"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_ReInitThreads"]
    statement := "_PyEval_ReInitThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:623-639"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_ReInitThreads_L623_thm },
  { id := "c-wp-Python-ceval-gil-c-pop-pending-call-L762"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_pop_pending_call"]
    statement := "_pop_pending_call satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:762-772"
    status := .proven
    prop := ``c_Python_ceval_gil_c__pop_pending_call_L762_spec
    thm := some ``c_Python_ceval_gil_c__pop_pending_call_L762_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-AddPendingCall-L780"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_AddPendingCall"]
    statement := "_PyEval_AddPendingCall satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:780-808"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_AddPendingCall_L780_thm },
  { id := "c-wp-Python-ceval-gil-c-make-pending-calls-L844"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_make_pending_calls"]
    statement := "_make_pending_calls satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ceval_gil.c:844-889"
    status := .proven
    prop := ``c_Python_ceval_gil_c__make_pending_calls_L844_spec
    thm := some ``c_Python_ceval_gil_c__make_pending_calls_L844_thm }
]

end PyLean.CWP.CWave26b
