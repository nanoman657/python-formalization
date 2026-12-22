import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave22b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_codecsmodule.c:516-525` (`_codecs_raw_unicode_escape_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_fn : CFunc :=
  { name := "_codecs_raw_unicode_escape_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 516
    lineEnd := 525
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "_PyUnicode_DecodeRawUnicodeEscapeStateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")])))) }

def c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_DecodeRawUnicodeEscapeStateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "_PyUnicode_DecodeRawUnicodeEscapeStateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_thm : c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_spec := by unfold c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_spec c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_fn; c_wp_ext

/-- Mirror of `Modules/hmacmodule.c:324-339` (`assert_is_static_hmac_hash_kind`). -/
def c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_fn : CFunc :=
  { name := "assert_is_static_hmac_hash_kind"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 324
    lineEnd := 339
    params := ["kind"]
    body := (.switch (.var "kind") [(-1, (.seq (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "HMAC hash kind must be a known kind")])) (.ret .void))), (11, .nop)] (.ret .void)) }

def c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_spec : Prop :=
  ∀ (h : CHeap) (i_kind : Int),
    (i_kind = (-1) → (callCFuncRet c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_fn [(CVal.int i_kind)] h = CVal.void)) ∧
    (i_kind = 11 → ((callCFuncHeap c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_fn [(CVal.int i_kind)] h) = h)) ∧
    ((i_kind == (-1)) = false → (i_kind == 11) = false → (callCFuncRet c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_fn [(CVal.int i_kind)] h = CVal.void))

theorem c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_thm : c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_spec := by unfold c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_spec c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_fn; c_wp_ext

/-- Mirror of `Modules/hmacmodule.c:353-375` (`narrow_hmac_hash_kind`). -/
def c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn : CFunc :=
  { name := "narrow_hmac_hash_kind"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 353
    lineEnd := 375
    params := ["state", "kind"]
    body := (.switch (.var "kind") [(10, (.seq (.ifElse (.field (.var "state") "can_run_simd128") (.ret (.int 11)) .nop) (.ret (.var "kind")))), (12, (.seq (.ifElse (.field (.var "state") "can_run_simd256") (.ret (.int 13)) .nop) (.ret (.var "kind"))))] (.ret (.var "kind"))) }

def c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (i_kind : Int),
    (i_kind = 10 → ((h.fields o_state "can_run_simd128")).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn [(CVal.ptr o_state), (CVal.int i_kind)] h = (CVal.int 11))) ∧
    (i_kind = 10 → ((h.fields o_state "can_run_simd128")).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn [(CVal.ptr o_state), (CVal.int i_kind)] h = (CVal.int i_kind))) ∧
    (i_kind = 12 → ((h.fields o_state "can_run_simd256")).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn [(CVal.ptr o_state), (CVal.int i_kind)] h = (CVal.int 13))) ∧
    (i_kind = 12 → ((h.fields o_state "can_run_simd256")).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn [(CVal.ptr o_state), (CVal.int i_kind)] h = (CVal.int i_kind))) ∧
    ((i_kind == 10) = false → (i_kind == 12) = false → (callCFuncRet c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn [(CVal.ptr o_state), (CVal.int i_kind)] h = (CVal.int i_kind)))

theorem c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_thm : c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_spec := by unfold c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_spec c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_fn; c_wp_ext

/-- Mirror of `Modules/faulthandler.c:1115-1130` (`faulthandler_unregister_py_impl`). -/
def c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_fn : CFunc :=
  { name := "faulthandler_unregister_py_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1115
    lineEnd := 1130
    params := ["module", "signum"]
    body := (.seq (.ifElse (.unop .not (.call "check_signum" [(.var "signum")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "faulthandler") "user_signals") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.seq (.assignLocal "user" (.unop .addr (.index (.field (.field (.var "_PyRuntime") "faulthandler") "user_signals") (.var "signum")))) (.seq (.callAssign "change" "faulthandler_unregister" [(.var "user"), (.var "signum")]) (.ret (.call "PyBool_FromLong" [(.var "change")])))))) }

def c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_signum : Int),
    (((evalUnOp .not (defaultCEnv "check_signum" [(CVal.int i_signum)] h).1)).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_fn [a_module, (CVal.int i_signum)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_signum" [(CVal.int i_signum)] h).1)).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 CVal.null "faulthandler") "user_signals") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_fn [a_module, (CVal.int i_signum)] h = (evalUnOp .addr (CVal.bool false)))) ∧
    (((evalUnOp .not (defaultCEnv "check_signum" [(CVal.int i_signum)] h).1)).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 CVal.null "faulthandler") "user_signals") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_fn [a_module, (CVal.int i_signum)] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "faulthandler_unregister" [(evalUnOp .addr (indexVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))), (CVal.int i_signum)] (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2).1] (defaultCEnv "faulthandler_unregister" [(evalUnOp .addr (indexVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 (fieldVal (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))), (CVal.int i_signum)] (defaultCEnv "check_signum" [(CVal.int i_signum)] h).2).2).1))

theorem c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_thm : c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_spec := by unfold c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_spec c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:262-271` (`_codecs_utf_7_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_fn : CFunc :=
  { name := "_codecs_utf_7_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 262
    lineEnd := 271
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF7Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")])))) }

def c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF7Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF7Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_thm : c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_spec c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:282-291` (`_codecs_utf_8_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_fn : CFunc :=
  { name := "_codecs_utf_8_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 282
    lineEnd := 291
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF8Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")])))) }

def c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF8Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF8Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_thm : c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_spec c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:302-313` (`_codecs_utf_16_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_fn : CFunc :=
  { name := "_codecs_utf_16_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 302
    lineEnd := 313
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "byteorder" (.int 0)) (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF16Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 0)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 0)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_thm : c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_spec c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:324-335` (`_codecs_utf_16_le_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_fn : CFunc :=
  { name := "_codecs_utf_16_le_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 324
    lineEnd := 335
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "byteorder" (.unop .neg (.int 1))) (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF16Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (evalUnOp .neg (CVal.int 1))), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (evalUnOp .neg (CVal.int 1))), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_thm : c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_spec c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:346-357` (`_codecs_utf_16_be_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_fn : CFunc :=
  { name := "_codecs_utf_16_be_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 346
    lineEnd := 357
    params := ["module", "data", "errors", "final"]
    body := (.seq (.assignLocal "byteorder" (.int 1)) (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF16Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.ret (.call "codec_tuple" [(.var "decoded"), (.var "consumed")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_final : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_fn [a_module, (CVal.ptr o_data), a_errors, a_final] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 1)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len")] (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr (CVal.int 1)), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_thm : c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_spec c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_fn; c_wp_ext

/-- Mirror of `Modules/_codecsmodule.c:376-389` (`_codecs_utf_16_ex_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_fn : CFunc :=
  { name := "_codecs_utf_16_ex_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 376
    lineEnd := 389
    params := ["module", "data", "errors", "byteorder", "final"]
    body := (.seq (.assignLocal "consumed" (.field (.var "data") "len")) (.seq (.callAssign "decoded" "PyUnicode_DecodeUTF16Stateful" [(.field (.var "data") "buf"), (.field (.var "data") "len"), (.var "errors"), (.unop .addr (.var "byteorder")), (.ite (.var "final") (.int 0) (.unop .addr (.var "consumed")))]) (.seq (.ifElse (.binop .eq (.var "decoded") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "Nni"), (.var "decoded"), (.var "consumed"), (.var "byteorder")]))))) }

def c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_data : Nat) (a_errors : CVal) (a_byteorder : CVal) (a_final : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_fn [a_module, (CVal.ptr o_data), a_errors, a_byteorder, a_final] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_fn [a_module, (CVal.ptr o_data), a_errors, a_byteorder, a_final] h = (defaultCEnv "Py_BuildValue" [(CVal.str "Nni"), (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).1, (h.fields o_data "len"), a_byteorder] (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [(h.fields o_data "buf"), (h.fields o_data "len"), a_errors, (evalUnOp .addr a_byteorder), (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).1] (if (a_final).truthy then ((CVal.int 0), h) else ((evalUnOp .addr (h.fields o_data "len")), h)).2).2).1))

theorem c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_thm : c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_spec c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_fn; c_wp_ext

/-- Mirror of `Modules/_io/fileio.c:1247-1254` (`_io_FileIO_isatty_open_only`). -/
def c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_fn : CFunc :=
  { name := "_io_FileIO_isatty_open_only"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1247
    lineEnd := 1254
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "self") "stat_atopen") (.int 0)) (.unop .not (.binop .eq (.binop .band (.field (.field (.var "self") "stat_atopen") "st_mode") (.int 61440)) (.int 8192)))) (.ret (.unop .addr (.bool false))) .nop) (.ret (.call "_io_FileIO_isatty_impl" [(.var "self")])))) }

def c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (((evalBinOp .and (evalBinOp .ne (h.fields o_op "stat_atopen") (CVal.int 0)) (evalUnOp .not (evalBinOp .eq (evalBinOp .band (fieldVal h (h.fields o_op "stat_atopen") "st_mode") (CVal.int 61440)) (CVal.int 8192))))).truthy = true → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_fn [(CVal.ptr o_op), a__unused_dummy] h = (evalUnOp .addr (CVal.bool false)))) ∧
    (((evalBinOp .and (evalBinOp .ne (h.fields o_op "stat_atopen") (CVal.int 0)) (evalUnOp .not (evalBinOp .eq (evalBinOp .band (fieldVal h (h.fields o_op "stat_atopen") "st_mode") (CVal.int 61440)) (CVal.int 8192))))).truthy = false → (callCFuncRet c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_fn [(CVal.ptr o_op), a__unused_dummy] h = (defaultCEnv "_io_FileIO_isatty_impl" [(CVal.ptr o_op)] h).1))

theorem c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_thm : c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_spec := by unfold c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_spec c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_fn; c_wp_ext

/-- Mirror of `Modules/_io/fileio.c:1302-1311` (`fileio_get_blksize`). -/
def c_Modules__io_fileio_c_fileio_get_blksize_L1302_fn : CFunc :=
  { name := "fileio_get_blksize"
    pyFile := "Modules/_io/fileio.c"
    lineStart := 1302
    lineEnd := 1311
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "self") "stat_atopen") (.int 0)) (.binop .gt (.field (.field (.var "self") "stat_atopen") "st_blksize") (.int 1))) (.ret (.call "PyLong_FromLong" [(.field (.field (.var "self") "stat_atopen") "st_blksize")])) .nop) (.ret (.call "PyLong_FromLong" [(.binop .mul (.int 128) (.int 1024))])))) }

def c_Modules__io_fileio_c_fileio_get_blksize_L1302_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    (((evalBinOp .and (evalBinOp .ne (h.fields o_op "stat_atopen") (CVal.int 0)) (evalBinOp .gt (fieldVal h (h.fields o_op "stat_atopen") "st_blksize") (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__io_fileio_c_fileio_get_blksize_L1302_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "PyLong_FromLong" [(fieldVal h (h.fields o_op "stat_atopen") "st_blksize")] h).1)) ∧
    (((evalBinOp .and (evalBinOp .ne (h.fields o_op "stat_atopen") (CVal.int 0)) (evalBinOp .gt (fieldVal h (h.fields o_op "stat_atopen") "st_blksize") (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__io_fileio_c_fileio_get_blksize_L1302_fn [(CVal.ptr o_op), a_closure] h = (defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (CVal.int 128) (CVal.int 1024))] h).1))

theorem c_Modules__io_fileio_c_fileio_get_blksize_L1302_thm : c_Modules__io_fileio_c_fileio_get_blksize_L1302_spec := by unfold c_Modules__io_fileio_c_fileio_get_blksize_L1302_spec c_Modules__io_fileio_c_fileio_get_blksize_L1302_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:113-132` (`fwrite_checked_allow_threads`). -/
def c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_fn : CFunc :=
  { name := "fwrite_checked_allow_threads"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 113
    lineEnd := 132
    params := ["data", "size", "fp"]
    body := (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "written" "fwrite" [(.var "data"), (.int 1), (.var "size"), (.var "fp")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.seq (.ifElse (.binop .ne (.var "written") (.var "size")) (.seq (.assignLocal "err" (.unop .deref (.call "__errno_location" []))) (.seq (.ifElse (.binop .and (.call "ferror" [(.var "fp")]) (.binop .ne (.var "err") (.int 0))) (.seq (.exprStmt (.var "err")) (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_IOError")]))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_IOError"), (.str "short write: wrote %zu of %zu bytes"), (.var "written"), (.var "size")]))) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0)))) }

def c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal) (a_size : CVal) (a_fp : CVal),
    (((evalBinOp .ne (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).1 a_size)).truthy = true → ((evalBinOp .and (defaultCEnv "ferror" [a_fp] (defaultCEnv "__errno_location" [] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).2).1 (evalBinOp .ne (evalUnOp .deref (defaultCEnv "__errno_location" [] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).1) (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_fn [a_data, a_size, a_fp] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).1 a_size)).truthy = true → ((evalBinOp .and (defaultCEnv "ferror" [a_fp] (defaultCEnv "__errno_location" [] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).2).1 (evalBinOp .ne (evalUnOp .deref (defaultCEnv "__errno_location" [] (defaultCEnv "PyEval_RestoreThread" [(defaultCEnv "PyEval_SaveThread" [] h).1] (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).2).2).1) (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_fn [a_data, a_size, a_fp] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_fn [a_data, a_size, a_fp] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "fwrite" [a_data, (CVal.int 1), a_size, a_fp] (defaultCEnv "PyEval_SaveThread" [] h).2).1 a_size)).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_fn [a_data, a_size, a_fp] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_thm : c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_spec c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:215-259` (`writer_flush_buffer`). -/
def c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn : CFunc :=
  { name := "writer_flush_buffer"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 215
    lineEnd := 259
    params := ["writer"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "writer") "buffer_pos") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "fwrite_checked_allow_threads" [(.field (.var "writer") "write_buffer"), (.field (.var "writer") "buffer_pos"), (.field (.var "writer") "fp")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "writer") "buffer_pos" (.int 0)) (.ret (.int 0))))) }

def c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_spec : Prop :=
  ∀ (h : CHeap) (o_writer : Nat),
    (((evalBinOp .eq (h.fields o_writer "buffer_pos") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn [(CVal.ptr o_writer)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_writer "buffer_pos") (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "fwrite_checked_allow_threads" [(h.fields o_writer "write_buffer"), (h.fields o_writer "buffer_pos"), (h.fields o_writer "fp")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn [(CVal.ptr o_writer)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (h.fields o_writer "buffer_pos") (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "fwrite_checked_allow_threads" [(h.fields o_writer "write_buffer"), (h.fields o_writer "buffer_pos"), (h.fields o_writer "fp")] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn [(CVal.ptr o_writer)] h).fields o_writer "buffer_pos" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "buffer_pos" → (callCFuncHeap c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn [(CVal.ptr o_writer)] h).fields o_writer f' = h.fields o_writer f') ∧ callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn [(CVal.ptr o_writer)] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_thm : c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_spec c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:350-361` (`frame_key_compare_func`). -/
def c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_fn : CFunc :=
  { name := "frame_key_compare_func"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 350
    lineEnd := 361
    params := ["key1", "key2"]
    body := (.seq (.assignLocal "fk1" (.var "key1")) (.seq (.assignLocal "fk2" (.var "key2")) (.ret (.binop .and (.binop .and (.binop .and (.binop .and (.binop .and (.binop .and (.binop .eq (.field (.var "fk1") "filename_idx") (.field (.var "fk2") "filename_idx")) (.binop .eq (.field (.var "fk1") "funcname_idx") (.field (.var "fk2") "funcname_idx"))) (.binop .eq (.field (.var "fk1") "lineno") (.field (.var "fk2") "lineno"))) (.binop .eq (.field (.var "fk1") "end_lineno") (.field (.var "fk2") "end_lineno"))) (.binop .eq (.field (.var "fk1") "column") (.field (.var "fk2") "column"))) (.binop .eq (.field (.var "fk1") "end_column") (.field (.var "fk2") "end_column"))) (.binop .eq (.field (.var "fk1") "opcode") (.field (.var "fk2") "opcode")))))) }

def c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_spec : Prop :=
  ∀ (h : CHeap) (o_key1 : Nat) (o_key2 : Nat),
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_fn [(CVal.ptr o_key1), (CVal.ptr o_key2)] h = (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .eq (h.fields o_key1 "filename_idx") (h.fields o_key2 "filename_idx")) (evalBinOp .eq (h.fields o_key1 "funcname_idx") (h.fields o_key2 "funcname_idx"))) (evalBinOp .eq (h.fields o_key1 "lineno") (h.fields o_key2 "lineno"))) (evalBinOp .eq (h.fields o_key1 "end_lineno") (h.fields o_key2 "end_lineno"))) (evalBinOp .eq (h.fields o_key1 "column") (h.fields o_key2 "column"))) (evalBinOp .eq (h.fields o_key1 "end_column") (h.fields o_key2 "end_column"))) (evalBinOp .eq (h.fields o_key1 "opcode") (h.fields o_key2 "opcode")))

theorem c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_thm : c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_spec c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_fn; c_wp_ext

/-- Mirror of `Modules/hmacmodule.c:386-418` (`_hacl_convert_errno`). -/
def c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn : CFunc :=
  { name := "_hacl_convert_errno"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 386
    lineEnd := 418
    params := ["code"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "code") (.int 0)) (.ret (.int 0)) .nop) (.seq (.switch (.var "code") [(1, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid HACL* algorithm")]))), (2, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid length")]))), (3, (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "maximum length exceeded")]))), (4, (.exprStmt (.call "PyErr_NoMemory" [])))] (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "HACL* internal routine failed with error code: %u"), (.var "code")]))) (.ret (.unop .neg (.int 1)))))) }

def c_Modules_hmacmodule_c__hacl_convert_errno_L386_spec : Prop :=
  ∀ (h : CHeap) (i_code : Int),
    (((evalBinOp .eq (CVal.int i_code) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (CVal.int i_code) (CVal.int 0))).truthy = false → i_code = 1 → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.int i_code) (CVal.int 0))).truthy = false → i_code = 2 → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.int i_code) (CVal.int 0))).truthy = false → i_code = 3 → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.int i_code) (CVal.int 0))).truthy = false → i_code = 4 → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.int i_code) (CVal.int 0))).truthy = false → (i_code == 1) = false → (i_code == 2) = false → (i_code == 3) = false → (i_code == 4) = false → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn [(CVal.int i_code)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules_hmacmodule_c__hacl_convert_errno_L386_thm : c_Modules_hmacmodule_c__hacl_convert_errno_L386_spec := by unfold c_Modules_hmacmodule_c__hacl_convert_errno_L386_spec c_Modules_hmacmodule_c__hacl_convert_errno_L386_fn; c_wp_ext

/-- Mirror of `Modules/hmacmodule.c:442-447` (`_hacl_hmac_state_free`). -/
def c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_fn : CFunc :=
  { name := "_hacl_hmac_state_free"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 442
    lineEnd := 447
    params := ["state"]
    body := (.ifElse (.binop .ne (.var "state") (.int 0)) (.exprStmt (.call "_Py_LibHacl_Hacl_Streaming_HMAC_free" [(.var "state")])) .nop) }

def c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal),
    (((evalBinOp .ne a_state (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_fn [a_state] h).fields = ((defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_free" [a_state] h).2).fields ∧ (callCFuncHeap c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_fn [a_state] h).exc = ((defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_free" [a_state] h).2).exc)) ∧
    (((evalBinOp .ne a_state (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_fn [a_state] h) = h))

theorem c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_thm : c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_spec := by unfold c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_spec c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_fn; c_wp_ext

/-- Mirror of `Modules/hmacmodule.c:829-838` (`hmac_copy_state`). -/
def c_Modules_hmacmodule_c_hmac_copy_state_L829_fn : CFunc :=
  { name := "hmac_copy_state"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 829
    lineEnd := 838
    params := ["out", "src"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "out") "state" (.call "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(.field (.var "src") "state")])) (.seq (.ifElse (.binop .eq (.field (.var "out") "state") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Modules_hmacmodule_c_hmac_copy_state_L829_spec : Prop :=
  ∀ (h : CHeap) (o_out : Nat) (o_src : Nat),
    (((evalBinOp .eq (((defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(h.fields o_src "state")] h).2.setField o_out "state" (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(h.fields o_src "state")] h).1).fields o_out "state") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).fields o_out "state" = (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(h.fields o_src "state")] h).1 ∧ (∀ f' : String, f' ≠ "state" → (callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).fields o_out f' = h.fields o_out f') ∧ (callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (((defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(h.fields o_src "state")] h).2.setField o_out "state" (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(h.fields o_src "state")] h).1).fields o_out "state") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).fields o_out "state" = (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_copy" [(h.fields o_src "state")] h).1 ∧ (∀ f' : String, f' ≠ "state" → (callCFuncHeap c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h).fields o_out f' = h.fields o_out f') ∧ callCFuncRet c_Modules_hmacmodule_c_hmac_copy_state_L829_fn [(CVal.ptr o_out), (CVal.ptr o_src)] h = (CVal.int 0)))

theorem c_Modules_hmacmodule_c_hmac_copy_state_L829_thm : c_Modules_hmacmodule_c_hmac_copy_state_L829_spec := by unfold c_Modules_hmacmodule_c_hmac_copy_state_L829_spec c_Modules_hmacmodule_c_hmac_copy_state_L829_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/binary_io_writer.c:620-627` (`write_sample_header`). -/
def c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_fn : CFunc :=
  { name := "write_sample_header"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    lineStart := 620
    lineEnd := 627
    params := ["writer", "entry", "encoding"]
    body := (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "header") (.int 0)), (.unop .addr (.field (.var "entry") "thread_id")), (.opaque "sizeof_uint64_t" [])])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "header") (.binop .add (.int 0) (.opaque "sizeof_uint64_t" []))), (.unop .addr (.field (.var "entry") "interpreter_id")), (.opaque "sizeof_uint32_t" [])])) (.seq (.assignIndex (.var "header") (.binop .add (.binop .add (.int 0) (.opaque "sizeof_uint64_t" [])) (.opaque "sizeof_uint32_t" [])) (.var "encoding")) (.ret (.call "writer_write_bytes" [(.var "writer"), (.var "header"), (.binop .add (.binop .add (.binop .add (.int 0) (.opaque "sizeof_uint64_t" [])) (.opaque "sizeof_uint32_t" [])) (.opaque "sizeof_uint8_t" []))]))))) }

def c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_entry : Nat) (a_encoding : CVal),
    callCFuncRet c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_fn [a_writer, (CVal.ptr o_entry), a_encoding] h = (defaultCEnv "writer_write_bytes" [a_writer, CVal.null, (evalBinOp .add (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.opaque "sizeof_uint64_t" [])) (CVal.opaque "sizeof_uint32_t" [])) (CVal.opaque "sizeof_uint8_t" []))] (setIndexVal (defaultCEnv "memcpy" [(evalBinOp .add CVal.null (evalBinOp .add (CVal.int 0) (CVal.opaque "sizeof_uint64_t" []))), (evalUnOp .addr ((defaultCEnv "memcpy" [(evalBinOp .add CVal.null (CVal.int 0)), (evalUnOp .addr (h.fields o_entry "thread_id")), (CVal.opaque "sizeof_uint64_t" [])] h).2.fields o_entry "interpreter_id")), (CVal.opaque "sizeof_uint32_t" [])] (defaultCEnv "memcpy" [(evalBinOp .add CVal.null (CVal.int 0)), (evalUnOp .addr (h.fields o_entry "thread_id")), (CVal.opaque "sizeof_uint64_t" [])] h).2).2 CVal.null (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.opaque "sizeof_uint64_t" [])) (CVal.opaque "sizeof_uint32_t" [])) a_encoding)).1

theorem c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_thm : c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_spec := by unfold c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_spec c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_fn; c_wp_ext

/-- Mirror of `Modules/getpath.c:105-117` (`getpath_dirname`). -/
def c_Modules_getpath_c_getpath_dirname_L105_fn : CFunc :=
  { name := "getpath_dirname"
    pyFile := "Modules/getpath.c"
    lineStart := 105
    lineEnd := 117
    params := ["_unused_self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "path"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "end" "PyUnicode_GET_LENGTH" [(.var "path")]) (.seq (.callAssign "pos" "PyUnicode_FindChar" [(.var "path"), (.int 47), (.int 0), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "pos") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 7)])) .nop) (.ret (.call "PyUnicode_Substring" [(.var "path"), (.int 0), (.var "pos")])))))) }

def c_Modules_getpath_c_getpath_dirname_L105_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_dirname_L105_fn [a__unused_self, a_args] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).1, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_dirname_L105_fn [a__unused_self, a_args] h = (defaultCEnv "Py_GetConstant" [(CVal.int 7)] (defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).1, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).1, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_dirname_L105_fn [a__unused_self, a_args] h = (defaultCEnv "PyUnicode_Substring" [CVal.null, (CVal.int 0), (defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).1, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).2).1] (defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).1, (evalUnOp .neg (CVal.int 1))] (defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] (defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h).2).2).2).1))

theorem c_Modules_getpath_c_getpath_dirname_L105_thm : c_Modules_getpath_c_getpath_dirname_L105_spec := by unfold c_Modules_getpath_c_getpath_dirname_L105_spec c_Modules_getpath_c_getpath_dirname_L105_fn; c_wp_ext

/-- Mirror of `Modules/getpath.c:664-684` (`decode_to_dict`). -/
def c_Modules_getpath_c_decode_to_dict_L664_fn : CFunc :=
  { name := "decode_to_dict"
    pyFile := "Modules/getpath.c"
    lineStart := 664
    lineEnd := 684
    params := ["dict", "key", "s"]
    body := (.seq (.assignLocal "u" (.int 0)) (.seq (.ifElse (.binop .and (.var "s") (.index (.var "s") (.int 0))) (.seq (.callAssign "w" "Py_DecodeLocale" [(.var "s"), (.unop .addr (.var "len"))]) (.seq (.ifElse (.var "w") (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.var "w"), (.var "len")]) (.exprStmt (.call "PyMem_RawFree" [(.var "w")]))) .nop) (.ifElse (.unop .not (.var "u")) (.ret (.int 0)) .nop))) (.callAssign "u" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignLocal "r" (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.var "key"), (.var "u")]) (.int 0))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "u")])) (.ret (.var "r")))))) }

def c_Modules_getpath_c_decode_to_dict_L664_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal) (o_s : Nat),
    (((evalBinOp .and (CVal.ptr o_s) (h.arr o_s 0))).truthy = true → ((defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (defaultCEnv "PyUnicode_FromWideChar" [(defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1, CVal.null] (defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).2).1)).truthy = true → (callCFuncRet c_Modules_getpath_c_decode_to_dict_L664_fn [a_dict, a_key, (CVal.ptr o_s)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (CVal.ptr o_s) (h.arr o_s 0))).truthy = true → ((defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((evalUnOp .not (defaultCEnv "PyUnicode_FromWideChar" [(defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1, CVal.null] (defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).2).1)).truthy = false → (callCFuncRet c_Modules_getpath_c_decode_to_dict_L664_fn [a_dict, a_key, (CVal.ptr o_s)] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (defaultCEnv "PyUnicode_FromWideChar" [(defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1, CVal.null] (defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyUnicode_FromWideChar" [(defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1, CVal.null] (defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0)))) ∧
    (((evalBinOp .and (CVal.ptr o_s) (h.arr o_s 0))).truthy = true → ((defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_getpath_c_decode_to_dict_L664_fn [a_dict, a_key, (CVal.ptr o_s)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (CVal.ptr o_s) (h.arr o_s 0))).truthy = true → ((defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_getpath_c_decode_to_dict_L664_fn [a_dict, a_key, (CVal.ptr o_s)] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (CVal.int 0)] (defaultCEnv "Py_DecodeLocale" [(CVal.ptr o_s), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0)))) ∧
    (((evalBinOp .and (CVal.ptr o_s) (h.arr o_s 0))).truthy = false → (callCFuncRet c_Modules_getpath_c_decode_to_dict_L664_fn [a_dict, a_key, (CVal.ptr o_s)] h = (evalBinOp .eq (defaultCEnv "PyDict_SetItemString" [a_dict, a_key, (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h).1] (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] h).2).1 (CVal.int 0))))

theorem c_Modules_getpath_c_decode_to_dict_L664_thm : c_Modules_getpath_c_decode_to_dict_L664_spec := by unfold c_Modules_getpath_c_decode_to_dict_L664_spec c_Modules_getpath_c_decode_to_dict_L664_fn; c_wp_ext

/-- Mirror of `Modules/zlibmodule.c:229-255` (`zlib_error`). -/
def c_Modules_zlibmodule_c_zlib_error_L229_fn : CFunc :=
  { name := "zlib_error"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 229
    lineEnd := 255
    params := ["state", "zst", "err", "msg"]
    body := (.seq (.assignLocal "zmsg" (.int 0)) (.seq (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 6))) (.assignLocal "zmsg" (.str "library version mismatch")) .nop) (.seq (.ifElse (.binop .eq (.var "zmsg") (.int 0)) (.assignLocal "zmsg" (.field (.var "zst") "msg")) .nop) (.seq (.ifElse (.binop .eq (.var "zmsg") (.int 0)) (.switch (.var "err") [] .nop) .nop) (.ifElse (.binop .eq (.var "zmsg") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ZlibError"), (.str "Error %d %s"), (.var "err"), (.var "msg")])) (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "ZlibError"), (.str "Error %d %s: %.200s"), (.var "err"), (.var "msg"), (.var "zmsg")]))))))) }

def c_Modules_zlibmodule_c_zlib_error_L229_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_zst : Nat) (i_err : Int) (a_msg : CVal),
    (((evalBinOp .eq (CVal.int i_err) (evalUnOp .neg (CVal.int 6)))).truthy = true → ((evalBinOp .eq (CVal.str "library version mismatch") (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_error_L229_fn [(CVal.ptr o_state), (CVal.ptr o_zst), (CVal.int i_err), a_msg] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.int i_err) (evalUnOp .neg (CVal.int 6)))).truthy = true → ((evalBinOp .eq (CVal.str "library version mismatch") (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_error_L229_fn [(CVal.ptr o_state), (CVal.ptr o_zst), (CVal.int i_err), a_msg] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.int i_err) (evalUnOp .neg (CVal.int 6)))).truthy = true → ((evalBinOp .eq (CVal.str "library version mismatch") (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.str "library version mismatch") (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.str "library version mismatch") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_error_L229_fn [(CVal.ptr o_state), (CVal.ptr o_zst), (CVal.int i_err), a_msg] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.int i_err) (evalUnOp .neg (CVal.int 6)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_error_L229_fn [(CVal.ptr o_state), (CVal.ptr o_zst), (CVal.int i_err), a_msg] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.int i_err) (evalUnOp .neg (CVal.int 6)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_zst "msg") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_error_L229_fn [(CVal.ptr o_state), (CVal.ptr o_zst), (CVal.int i_err), a_msg] h).exc.isSome = true)) ∧
    (((evalBinOp .eq (CVal.int i_err) (evalUnOp .neg (CVal.int 6)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_error_L229_fn [(CVal.ptr o_state), (CVal.ptr o_zst), (CVal.int i_err), a_msg] h).exc.isSome = true))

theorem c_Modules_zlibmodule_c_zlib_error_L229_thm : c_Modules_zlibmodule_c_zlib_error_L229_spec := by unfold c_Modules_zlibmodule_c_zlib_error_L229_spec c_Modules_zlibmodule_c_zlib_error_L229_fn; c_wp_ext

/-- Mirror of `Parser/pegen.c:113-124` (`init_normalization`). -/
def c_Parser_pegen_c_init_normalization_L113_fn : CFunc :=
  { name := "init_normalization"
    pyFile := "Parser/pegen.c"
    lineStart := 113
    lineEnd := 124
    params := ["p"]
    body := (.seq (.ifElse (.field (.var "p") "normalize") (.ret (.int 1)) .nop) (.seq (.assignField (.var "p") "normalize" (.call "PyImport_ImportModuleAttrString" [(.str "unicodedata"), (.str "normalize")])) (.seq (.ifElse (.unop .not (.field (.var "p") "normalize")) (.ret (.int 0)) .nop) (.ret (.int 1))))) }

def c_Parser_pegen_c_init_normalization_L113_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (((h.fields o_p "normalize")).truthy = true → (callCFuncRet c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h = (CVal.int 1))) ∧
    (((h.fields o_p "normalize")).truthy = false → ((evalUnOp .not (((defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "unicodedata"), (CVal.str "normalize")] h).2.setField o_p "normalize" (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "unicodedata"), (CVal.str "normalize")] h).1).fields o_p "normalize"))).truthy = true → ((callCFuncHeap c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h).fields o_p "normalize" = (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "unicodedata"), (CVal.str "normalize")] h).1 ∧ (∀ f' : String, f' ≠ "normalize" → (callCFuncHeap c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h).fields o_p f' = h.fields o_p f') ∧ callCFuncRet c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h = (CVal.int 0))) ∧
    (((h.fields o_p "normalize")).truthy = false → ((evalUnOp .not (((defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "unicodedata"), (CVal.str "normalize")] h).2.setField o_p "normalize" (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "unicodedata"), (CVal.str "normalize")] h).1).fields o_p "normalize"))).truthy = false → ((callCFuncHeap c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h).fields o_p "normalize" = (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "unicodedata"), (CVal.str "normalize")] h).1 ∧ (∀ f' : String, f' ≠ "normalize" → (callCFuncHeap c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h).fields o_p f' = h.fields o_p f') ∧ callCFuncRet c_Parser_pegen_c_init_normalization_L113_fn [(CVal.ptr o_p)] h = (CVal.int 1)))

theorem c_Parser_pegen_c_init_normalization_L113_thm : c_Parser_pegen_c_init_normalization_L113_spec := by unfold c_Parser_pegen_c_init_normalization_L113_spec c_Parser_pegen_c_init_normalization_L113_fn; c_wp_ext

/-- Mirror of `Parser/pegen.c:889-892` (`_is_end_of_source`). -/
def c_Parser_pegen_c__is_end_of_source_L889_fn : CFunc :=
  { name := "_is_end_of_source"
    pyFile := "Parser/pegen.c"
    lineStart := 889
    lineEnd := 892
    params := ["p"]
    body := (.seq (.assignLocal "err" (.field (.field (.var "p") "tok") "done")) (.ret (.binop .or (.binop .or (.binop .eq (.var "err") (.int 11)) (.binop .eq (.var "err") (.int 23))) (.binop .eq (.var "err") (.int 24))))) }

def c_Parser_pegen_c__is_end_of_source_L889_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    callCFuncRet c_Parser_pegen_c__is_end_of_source_L889_fn [(CVal.ptr o_p)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal h (h.fields o_p "tok") "done") (CVal.int 11)) (evalBinOp .eq (fieldVal h (h.fields o_p "tok") "done") (CVal.int 23))) (evalBinOp .eq (fieldVal h (h.fields o_p "tok") "done") (CVal.int 24)))

theorem c_Parser_pegen_c__is_end_of_source_L889_thm : c_Parser_pegen_c__is_end_of_source_L889_spec := by unfold c_Parser_pegen_c__is_end_of_source_L889_spec c_Parser_pegen_c__is_end_of_source_L889_fn; c_wp_ext

/-- Mirror of `Python/legacy_tracing.c:130-149` (`set_opcode_trace_world_stopped`). -/
def c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn : CFunc :=
  { name := "set_opcode_trace_world_stopped"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 130
    lineEnd := 149
    params := ["code", "enable"]
    body := (.seq (.assignLocal "events" (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyMonitoring_GetLocalEvents" [(.var "code"), (.int 7), (.unop .addr (.var "events"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "enable") (.seq (.ifElse (.binop .band (.var "events") (.binop .shl (.int 1) (.int 6))) (.ret (.int 0)) .nop) (.assignLocal "events" (.binop .bor (.var "events") (.binop .shl (.int 1) (.int 6))))) (.seq (.ifElse (.unop .not (.binop .band (.var "events") (.binop .shl (.int 1) (.int 6)))) (.ret (.int 0)) .nop) (.assignLocal "events" (.binop .band (.var "events") (.unop .bnot (.binop .shl (.int 1) (.int 6))))))) (.ret (.call "_PyMonitoring_SetLocalEvents" [(.var "code"), (.int 7), (.var "events")]))))) }

def c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_enable : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn [a_code, a_enable] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).1 (CVal.int 0))).truthy = false → (a_enable).truthy = true → ((evalBinOp .band (CVal.int 0) (evalBinOp .shl (CVal.int 1) (CVal.int 6)))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn [a_code, a_enable] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).1 (CVal.int 0))).truthy = false → (a_enable).truthy = true → ((evalBinOp .band (CVal.int 0) (evalBinOp .shl (CVal.int 1) (CVal.int 6)))).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn [a_code, a_enable] h = (defaultCEnv "_PyMonitoring_SetLocalEvents" [a_code, (CVal.int 7), (evalBinOp .bor (CVal.int 0) (evalBinOp .shl (CVal.int 1) (CVal.int 6)))] (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).1 (CVal.int 0))).truthy = false → (a_enable).truthy = false → ((evalUnOp .not (evalBinOp .band (CVal.int 0) (evalBinOp .shl (CVal.int 1) (CVal.int 6))))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn [a_code, a_enable] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).1 (CVal.int 0))).truthy = false → (a_enable).truthy = false → ((evalUnOp .not (evalBinOp .band (CVal.int 0) (evalBinOp .shl (CVal.int 1) (CVal.int 6))))).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn [a_code, a_enable] h = (defaultCEnv "_PyMonitoring_SetLocalEvents" [a_code, (CVal.int 7), (evalBinOp .band (CVal.int 0) (evalUnOp .bnot (evalBinOp .shl (CVal.int 1) (CVal.int 6))))] (defaultCEnv "_PyMonitoring_GetLocalEvents" [a_code, (CVal.int 7), (evalUnOp .addr (CVal.int 0))] h).2).1))

theorem c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_thm : c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_spec := by unfold c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_spec c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_fn; c_wp_ext

/-- Mirror of `Python/legacy_tracing.c:676-687` (`maybe_set_opcode_trace`). -/
def c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_fn : CFunc :=
  { name := "maybe_set_opcode_trace"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 676
    lineEnd := 687
    params := ["tstate"]
    body := (.seq (.assignLocal "iframe" (.field (.var "tstate") "current_frame")) (.seq (.ifElse (.binop .eq (.var "iframe") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "frame" (.field (.var "iframe") "frame_obj")) (.seq (.ifElse (.binop .or (.binop .eq (.var "frame") (.int 0)) (.unop .not (.field (.var "frame") "f_trace_opcodes"))) (.ret (.int 0)) .nop) (.ret (.call "set_opcode_trace_world_stopped" [(.call "_PyFrame_GetCode" [(.var "iframe")]), (.int 1)])))))) }

def c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .eq (h.fields o_tstate "current_frame") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_tstate "current_frame") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal h (h.fields o_tstate "current_frame") "frame_obj") (CVal.int 0)) (evalUnOp .not (fieldVal h (fieldVal h (h.fields o_tstate "current_frame") "frame_obj") "f_trace_opcodes")))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_tstate "current_frame") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal h (h.fields o_tstate "current_frame") "frame_obj") (CVal.int 0)) (evalUnOp .not (fieldVal h (fieldVal h (h.fields o_tstate "current_frame") "frame_obj") "f_trace_opcodes")))).truthy = false → (callCFuncRet c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "set_opcode_trace_world_stopped" [(defaultCEnv "_PyFrame_GetCode" [(h.fields o_tstate "current_frame")] h).1, (CVal.int 1)] (defaultCEnv "_PyFrame_GetCode" [(h.fields o_tstate "current_frame")] h).2).1))

theorem c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_thm : c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_spec := by unfold c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_spec c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_fn; c_wp_ext

/-- Mirror of `Python/traceback.c:154-160` (`tb_get_lineno`). -/
def c_Python_traceback_c_tb_get_lineno_L154_fn : CFunc :=
  { name := "tb_get_lineno"
    pyFile := "Python/traceback.c"
    lineStart := 154
    lineEnd := 160
    params := ["op"]
    body := (.seq (.assignLocal "tb" (.var "op")) (.seq (.assignLocal "frame" (.field (.field (.var "tb") "tb_frame") "f_frame")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "frame") (.int 0))])) (.ret (.call "PyCode_Addr2Line" [(.call "_PyFrame_GetCode" [(.var "frame")]), (.field (.var "tb") "tb_lasti")]))))) }

def c_Python_traceback_c_tb_get_lineno_L154_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Python_traceback_c_tb_get_lineno_L154_fn [(CVal.ptr o_op)] h = (defaultCEnv "PyCode_Addr2Line" [(defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_op "tb_frame") "f_frame")] h).1, ((defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_op "tb_frame") "f_frame")] h).2.fields o_op "tb_lasti")] (defaultCEnv "_PyFrame_GetCode" [(fieldVal h (h.fields o_op "tb_frame") "f_frame")] h).2).1

theorem c_Python_traceback_c_tb_get_lineno_L154_thm : c_Python_traceback_c_tb_get_lineno_L154_spec := by unfold c_Python_traceback_c_tb_get_lineno_L154_spec c_Python_traceback_c_tb_get_lineno_L154_fn; c_wp_ext

/-- Mirror of `Python/traceback.c:312-318` (`_PyTraceBack_FromFrame`). -/
def c_Python_traceback_c__PyTraceBack_FromFrame_L312_fn : CFunc :=
  { name := "_PyTraceBack_FromFrame"
    pyFile := "Python/traceback.c"
    lineStart := 312
    lineEnd := 318
    params := ["tb_next", "frame"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "tb_next") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "tb_next"), (.unop .addr (.var "PyTraceBack_Type"))]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "frame") (.int 0))])) (.seq (.assignLocal "addr" (.binop .mul (.binop .sub (.field (.field (.var "frame") "f_frame") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.field (.var "frame") "f_frame")])) (.opaque "sizeof__Py_CODEUNIT" []))) (.ret (.call "tb_create_raw" [(.var "tb_next"), (.var "frame"), (.var "addr"), (.unop .neg (.int 1))]))))) }

def c_Python_traceback_c__PyTraceBack_FromFrame_L312_spec : Prop :=
  ∀ (h : CHeap) (o_tb_next : Nat) (o_frame : Nat),
    callCFuncRet c_Python_traceback_c__PyTraceBack_FromFrame_L312_fn [(CVal.ptr o_tb_next), (CVal.ptr o_frame)] h = (defaultCEnv "tb_create_raw" [(CVal.ptr o_tb_next), (CVal.ptr o_frame), (evalBinOp .mul (evalBinOp .sub (fieldVal (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tb_next), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tb_next), (evalUnOp .addr CVal.null)] h).2.fields o_frame "f_frame") "instr_ptr") (defaultCEnv "_PyFrame_GetBytecode" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tb_next), (evalUnOp .addr CVal.null)] h).2.fields o_frame "f_frame")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tb_next), (evalUnOp .addr CVal.null)] h).2).1) (CVal.opaque "sizeof__Py_CODEUNIT" [])), (evalUnOp .neg (CVal.int 1))] (defaultCEnv "_PyFrame_GetBytecode" [((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tb_next), (evalUnOp .addr CVal.null)] h).2.fields o_frame "f_frame")] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_tb_next), (evalUnOp .addr CVal.null)] h).2).2).1

theorem c_Python_traceback_c__PyTraceBack_FromFrame_L312_thm : c_Python_traceback_c__PyTraceBack_FromFrame_L312_spec := by unfold c_Python_traceback_c__PyTraceBack_FromFrame_L312_spec c_Python_traceback_c__PyTraceBack_FromFrame_L312_fn; c_wp_ext

/-- Mirror of `Python/traceback.c:1093-1105` (`tstate_is_freed`). -/
def c_Python_traceback_c_tstate_is_freed_L1093_fn : CFunc :=
  { name := "tstate_is_freed"
    pyFile := "Python/traceback.c"
    lineStart := 1093
    lineEnd := 1105
    params := ["tstate"]
    body := (.seq (.ifElse (.call "_PyMem_IsPtrFreed" [(.var "tstate")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "_PyMem_IsPtrFreed" [(.field (.var "tstate") "interp")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "_PyMem_IsULongFreed" [(.field (.var "tstate") "thread_id")]) (.ret (.int 1)) .nop) (.ret (.int 0))))) }

def c_Python_traceback_c_tstate_is_freed_L1093_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).1).truthy = true → (callCFuncRet c_Python_traceback_c_tstate_is_freed_L1093_fn [(CVal.ptr o_tstate)] h = (CVal.int 1))) ∧
    (((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).1).truthy = false → ((defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).1).truthy = true → (callCFuncRet c_Python_traceback_c_tstate_is_freed_L1093_fn [(CVal.ptr o_tstate)] h = (CVal.int 1))) ∧
    (((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).1).truthy = false → ((defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).1).truthy = false → ((defaultCEnv "_PyMem_IsULongFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "thread_id")] (defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).2).1).truthy = true → (callCFuncRet c_Python_traceback_c_tstate_is_freed_L1093_fn [(CVal.ptr o_tstate)] h = (CVal.int 1))) ∧
    (((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).1).truthy = false → ((defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).1).truthy = false → ((defaultCEnv "_PyMem_IsULongFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).2.fields o_tstate "thread_id")] (defaultCEnv "_PyMem_IsPtrFreed" [((defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2.fields o_tstate "interp")] (defaultCEnv "_PyMem_IsPtrFreed" [(CVal.ptr o_tstate)] h).2).2).1).truthy = false → (callCFuncRet c_Python_traceback_c_tstate_is_freed_L1093_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))

theorem c_Python_traceback_c_tstate_is_freed_L1093_thm : c_Python_traceback_c_tstate_is_freed_L1093_spec := by unfold c_Python_traceback_c_tstate_is_freed_L1093_spec c_Python_traceback_c_tstate_is_freed_L1093_fn; c_wp_ext

/-- Mirror of `Objects/exceptions.c:1768-1783` (`create_exception_group_class`). -/
def c_Objects_exceptions_c_create_exception_group_class_L1768_fn : CFunc :=
  { name := "create_exception_group_class"
    pyFile := "Objects/exceptions.c"
    lineStart := 1768
    lineEnd := 1783
    params := []
    body := (.seq (.callAssign "state" "get_exc_state" []) (.seq (.callAssign "bases" "_PyTuple_FromPair" [(.var "PyExc_BaseExceptionGroup"), (.var "PyExc_Exception")]) (.seq (.ifElse (.binop .eq (.var "bases") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "state") "PyExc_ExceptionGroup" (.call "PyErr_NewException" [(.str "builtins.ExceptionGroup"), (.var "bases"), (.int 0)])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "bases")])) (.ret (.field (.var "state") "PyExc_ExceptionGroup")))))))) }

def c_Objects_exceptions_c_create_exception_group_class_L1768_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_exceptions_c_create_exception_group_class_L1768_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_exceptions_c_create_exception_group_class_L1768_fn [] h = (fieldVal (defaultCEnv "Py_DECREF" [(defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).1] (setFieldVal (defaultCEnv "PyErr_NewException" [(CVal.str "builtins.ExceptionGroup"), (defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).1, (CVal.int 0)] (defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).2).2 (defaultCEnv "get_exc_state" [] h).1 "PyExc_ExceptionGroup" (defaultCEnv "PyErr_NewException" [(CVal.str "builtins.ExceptionGroup"), (defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).1, (CVal.int 0)] (defaultCEnv "_PyTuple_FromPair" [CVal.null, CVal.null] (defaultCEnv "get_exc_state" [] h).2).2).1)).2 (defaultCEnv "get_exc_state" [] h).1 "PyExc_ExceptionGroup")))

theorem c_Objects_exceptions_c_create_exception_group_class_L1768_thm : c_Objects_exceptions_c_create_exception_group_class_L1768_spec := by unfold c_Objects_exceptions_c_create_exception_group_class_L1768_spec c_Objects_exceptions_c_create_exception_group_class_L1768_fn; c_wp_ext

/-- Mirror of `Objects/unionobject.c:327-339` (`union_init_parameters`). -/
def c_Objects_unionobject_c_union_init_parameters_L327_fn : CFunc :=
  { name := "union_init_parameters"
    pyFile := "Objects/unionobject.c"
    lineStart := 327
    lineEnd := 339
    params := ["alias"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "alias") "parameters") (.int 0)) (.seq (.assignField (.var "alias") "parameters" (.call "_Py_make_parameters" [(.field (.var "alias") "args")])) (.ifElse (.binop .eq (.field (.var "alias") "parameters") (.int 0)) (.assignLocal "result" (.unop .neg (.int 1))) .nop)) .nop) (.ret (.var "result")))) }

def c_Objects_unionobject_c_union_init_parameters_L327_spec : Prop :=
  ∀ (h : CHeap) (o_alias : Nat),
    (((evalBinOp .eq (h.fields o_alias "parameters") (CVal.int 0))).truthy = true → ((evalBinOp .eq (((defaultCEnv "_Py_make_parameters" [(h.fields o_alias "args")] h).2.setField o_alias "parameters" (defaultCEnv "_Py_make_parameters" [(h.fields o_alias "args")] h).1).fields o_alias "parameters") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h).fields o_alias "parameters" = (defaultCEnv "_Py_make_parameters" [(h.fields o_alias "args")] h).1 ∧ (∀ f' : String, f' ≠ "parameters" → (callCFuncHeap c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h).fields o_alias f' = h.fields o_alias f') ∧ callCFuncRet c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (h.fields o_alias "parameters") (CVal.int 0))).truthy = true → ((evalBinOp .eq (((defaultCEnv "_Py_make_parameters" [(h.fields o_alias "args")] h).2.setField o_alias "parameters" (defaultCEnv "_Py_make_parameters" [(h.fields o_alias "args")] h).1).fields o_alias "parameters") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h).fields o_alias "parameters" = (defaultCEnv "_Py_make_parameters" [(h.fields o_alias "args")] h).1 ∧ (∀ f' : String, f' ≠ "parameters" → (callCFuncHeap c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h).fields o_alias f' = h.fields o_alias f') ∧ callCFuncRet c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_alias "parameters") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unionobject_c_union_init_parameters_L327_fn [(CVal.ptr o_alias)] h = (CVal.int 0)))

theorem c_Objects_unionobject_c_union_init_parameters_L327_thm : c_Objects_unionobject_c_union_init_parameters_L327_spec := by unfold c_Objects_unionobject_c_union_init_parameters_L327_spec c_Objects_unionobject_c_union_init_parameters_L327_fn; c_wp_ext

/-- Mirror of `Objects/unionobject.c:398-410` (`union_nb_or`). -/
def c_Objects_unionobject_c_union_nb_or_L398_fn : CFunc :=
  { name := "union_nb_or"
    pyFile := "Objects/unionobject.c"
    lineStart := 398
    lineEnd := 410
    params := ["a", "b"]
    body := (.seq (.ifElse (.unop .not (.call "unionbuilder_init" [(.unop .addr (.var "ub")), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "unionbuilder_add_single" [(.unop .addr (.var "ub")), (.var "a")])) (.unop .not (.call "unionbuilder_add_single" [(.unop .addr (.var "ub")), (.var "b")]))) (.seq (.exprStmt (.call "unionbuilder_finalize" [(.unop .addr (.var "ub"))])) (.ret (.int 0))) .nop) (.ret (.call "make_union" [(.unop .addr (.var "ub"))])))) }

def c_Objects_unionobject_c_union_nb_or_L398_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal),
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_nb_or_L398_fn [a_a, a_b] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = false → ((evalBinOp .or (evalUnOp .not (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_a] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).1) (evalUnOp .not (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_b] (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_a] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).1))).truthy = true → (callCFuncRet c_Objects_unionobject_c_union_nb_or_L398_fn [a_a, a_b] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = false → ((evalBinOp .or (evalUnOp .not (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_a] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).1) (evalUnOp .not (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_b] (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_a] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_unionobject_c_union_nb_or_L398_fn [a_a, a_b] h = (defaultCEnv "make_union" [(evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_b] (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_a] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).2).1))

theorem c_Objects_unionobject_c_union_nb_or_L398_thm : c_Objects_unionobject_c_union_nb_or_L398_spec := by unfold c_Objects_unionobject_c_union_nb_or_L398_spec c_Objects_unionobject_c_union_nb_or_L398_fn; c_wp_ext

/-- Mirror of `Objects/unionobject.c:485-504` (`_Py_union_from_tuple`). -/
def c_Objects_unionobject_c__Py_union_from_tuple_L485_fn : CFunc :=
  { name := "_Py_union_from_tuple"
    pyFile := "Objects/unionobject.c"
    lineStart := 485
    lineEnd := 504
    params := ["args"]
    body := (.seq (.ifElse (.unop .not (.call "unionbuilder_init" [(.unop .addr (.var "ub")), (.int 1)])) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "args"), (.unop .addr (.var "PyTuple_Type"))]) (.ifElse (.unop .not (.call "unionbuilder_add_tuple" [(.unop .addr (.var "ub")), (.var "args")])) (.seq (.exprStmt (.call "unionbuilder_finalize" [(.unop .addr (.var "ub"))])) (.ret (.int 0))) .nop) (.ifElse (.unop .not (.call "unionbuilder_add_single" [(.unop .addr (.var "ub")), (.var "args")])) (.seq (.exprStmt (.call "unionbuilder_finalize" [(.unop .addr (.var "ub"))])) (.ret (.int 0))) .nop)) (.ret (.call "make_union" [(.unop .addr (.var "ub"))])))) }

def c_Objects_unionobject_c__Py_union_from_tuple_L485_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = true → (callCFuncRet c_Objects_unionobject_c__Py_union_from_tuple_L485_fn [a_args] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).1).truthy = true → ((evalUnOp .not (defaultCEnv "unionbuilder_add_tuple" [(evalUnOp .addr CVal.null), a_args] (defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_unionobject_c__Py_union_from_tuple_L485_fn [a_args] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).1).truthy = true → ((evalUnOp .not (defaultCEnv "unionbuilder_add_tuple" [(evalUnOp .addr CVal.null), a_args] (defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_unionobject_c__Py_union_from_tuple_L485_fn [a_args] h = (defaultCEnv "make_union" [(evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_add_tuple" [(evalUnOp .addr CVal.null), a_args] (defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).1).truthy = false → ((evalUnOp .not (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_args] (defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_unionobject_c__Py_union_from_tuple_L485_fn [a_args] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).1)).truthy = false → ((defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).1).truthy = false → ((evalUnOp .not (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_args] (defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_unionobject_c__Py_union_from_tuple_L485_fn [a_args] h = (defaultCEnv "make_union" [(evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_add_single" [(evalUnOp .addr CVal.null), a_args] (defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] (defaultCEnv "unionbuilder_init" [(evalUnOp .addr CVal.null), (CVal.int 1)] h).2).2).2).1))

theorem c_Objects_unionobject_c__Py_union_from_tuple_L485_thm : c_Objects_unionobject_c__Py_union_from_tuple_L485_spec := by unfold c_Objects_unionobject_c__Py_union_from_tuple_L485_spec c_Objects_unionobject_c__Py_union_from_tuple_L485_fn; c_wp_ext

/-- Mirror of `Python/getargs.c:1384-1403` (`convertbuffer`). -/
def c_Python_getargs_c_convertbuffer_L1384_fn : CFunc :=
  { name := "convertbuffer"
    pyFile := "Python/getargs.c"
    lineStart := 1384
    lineEnd := 1403
    params := ["arg", "p", "errmsg"]
    body := (.seq (.assignLocal "pb" (.field (.call "__cwp_Py_TYPE" [(.var "arg")]) "tp_as_buffer")) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "pb") (.int 0)) (.binop .ne (.field (.var "pb") "bf_releasebuffer") (.int 0))) (.seq (.exprStmt (.str "read-only bytes-like object")) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "getbuffer" [(.var "arg"), (.unop .addr (.var "view")), (.var "errmsg")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "count" (.field (.var "view") "len")) (.seq (.exprStmt (.field (.var "view") "buf")) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.var "count")))))))))) }

def c_Python_getargs_c_convertbuffer_L1384_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat) (a_p : CVal) (a_errmsg : CVal),
    (((evalBinOp .and (evalBinOp .ne (fieldVal h (h.fields o_arg "__type__") "tp_as_buffer") (CVal.int 0)) (evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_arg "__type__") "tp_as_buffer") "bf_releasebuffer") (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_getargs_c_convertbuffer_L1384_fn [(CVal.ptr o_arg), a_p, a_errmsg] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .ne (fieldVal h (h.fields o_arg "__type__") "tp_as_buffer") (CVal.int 0)) (evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_arg "__type__") "tp_as_buffer") "bf_releasebuffer") (CVal.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "getbuffer" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null), a_errmsg] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c_convertbuffer_L1384_fn [(CVal.ptr o_arg), a_p, a_errmsg] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .ne (fieldVal h (h.fields o_arg "__type__") "tp_as_buffer") (CVal.int 0)) (evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_arg "__type__") "tp_as_buffer") "bf_releasebuffer") (CVal.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "getbuffer" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null), a_errmsg] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_getargs_c_convertbuffer_L1384_fn [(CVal.ptr o_arg), a_p, a_errmsg] h = (fieldVal (defaultCEnv "getbuffer" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null), a_errmsg] h).2 CVal.null "len")))

theorem c_Python_getargs_c_convertbuffer_L1384_thm : c_Python_getargs_c_convertbuffer_L1384_spec := by unfold c_Python_getargs_c_convertbuffer_L1384_spec c_Python_getargs_c_convertbuffer_L1384_fn; c_wp_ext

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:1479-1497` (`binary_reader_get_stats`). -/
def c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_fn : CFunc :=
  { name := "binary_reader_get_stats"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 1479
    lineEnd := 1497
    params := ["reader"]
    body := (.seq (.assignLocal "s" (.unop .addr (.field (.var "reader") "stats"))) (.seq (.assignLocal "total_records" (.binop .add (.binop .add (.binop .add (.field (.var "s") "repeat_records") (.field (.var "s") "full_records")) (.field (.var "s") "suffix_records")) (.field (.var "s") "pop_push_records"))) (.ret (.call "Py_BuildValue" [(.str "{s:K, s:K, s:K, s:K, s:K, s:K, s:K, s:K}"), (.str "repeat_records"), (.field (.var "s") "repeat_records"), (.str "repeat_samples"), (.field (.var "s") "repeat_samples"), (.str "full_records"), (.field (.var "s") "full_records")])))) }

def c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_spec : Prop :=
  ∀ (h : CHeap) (o_reader : Nat),
    callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_fn [(CVal.ptr o_reader)] h = (defaultCEnv "Py_BuildValue" [(CVal.str "{s:K, s:K, s:K, s:K, s:K, s:K, s:K, s:K}"), (CVal.str "repeat_records"), (fieldVal h (evalUnOp .addr (h.fields o_reader "stats")) "repeat_records"), (CVal.str "repeat_samples"), (fieldVal h (evalUnOp .addr (h.fields o_reader "stats")) "repeat_samples"), (CVal.str "full_records"), (fieldVal h (evalUnOp .addr (h.fields o_reader "stats")) "full_records")] h).1

theorem c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_thm : c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_spec c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Modules-codecsmodule-c-codecs-raw-unicode-escape-decode-impl-L516"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_raw_unicode_escape_decode_impl"]
    statement := "_codecs_raw_unicode_escape_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:516-525"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_raw_unicode_escape_decode_impl_L516_thm },
  { id := "c-wp-Modules-hmacmodule-c-assert-is-static-hmac-hash-kind-L324"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["assert_is_static_hmac_hash_kind"]
    statement := "assert_is_static_hmac_hash_kind satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/hmacmodule.c:324-339"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_spec
    thm := some ``c_Modules_hmacmodule_c_assert_is_static_hmac_hash_kind_L324_thm },
  { id := "c-wp-Modules-hmacmodule-c-narrow-hmac-hash-kind-L353"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["narrow_hmac_hash_kind"]
    statement := "narrow_hmac_hash_kind satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/hmacmodule.c:353-375"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_spec
    thm := some ``c_Modules_hmacmodule_c_narrow_hmac_hash_kind_L353_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-unregister-py-impl-L1115"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_unregister_py_impl"]
    statement := "faulthandler_unregister_py_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:1115-1130"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_unregister_py_impl_L1115_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-7-decode-impl-L262"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_7_decode_impl"]
    statement := "_codecs_utf_7_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:262-271"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_7_decode_impl_L262_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-8-decode-impl-L282"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_8_decode_impl"]
    statement := "_codecs_utf_8_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:282-291"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_8_decode_impl_L282_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-decode-impl-L302"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_decode_impl"]
    statement := "_codecs_utf_16_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:302-313"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_decode_impl_L302_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-le-decode-impl-L324"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_le_decode_impl"]
    statement := "_codecs_utf_16_le_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:324-335"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_le_decode_impl_L324_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-be-decode-impl-L346"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_be_decode_impl"]
    statement := "_codecs_utf_16_be_decode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:346-357"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_be_decode_impl_L346_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-ex-decode-impl-L376"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_ex_decode_impl"]
    statement := "_codecs_utf_16_ex_decode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_codecsmodule.c:376-389"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_ex_decode_impl_L376_thm },
  { id := "c-wp-Modules-io-fileio-c-io-FileIO-isatty-open-only-L1247"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["_io_FileIO_isatty_open_only"]
    statement := "_io_FileIO_isatty_open_only satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:1247-1254"
    status := .proven
    prop := ``c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_spec
    thm := some ``c_Modules__io_fileio_c__io_FileIO_isatty_open_only_L1247_thm },
  { id := "c-wp-Modules-io-fileio-c-fileio-get-blksize-L1302"
    pyFile := "Modules/_io/fileio.c"
    pyFns := ["fileio_get_blksize"]
    statement := "fileio_get_blksize satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/fileio.c:1302-1311"
    status := .proven
    prop := ``c_Modules__io_fileio_c_fileio_get_blksize_L1302_spec
    thm := some ``c_Modules__io_fileio_c_fileio_get_blksize_L1302_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-fwrite-checked-allow-threads-L113"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["fwrite_checked_allow_threads"]
    statement := "fwrite_checked_allow_threads satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_writer.c:113-132"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_fwrite_checked_allow_threads_L113_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-writer-flush-buffer-L215"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["writer_flush_buffer"]
    statement := "writer_flush_buffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_writer.c:215-259"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_writer_flush_buffer_L215_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-frame-key-compare-func-L350"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["frame_key_compare_func"]
    statement := "frame_key_compare_func satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:350-361"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_frame_key_compare_func_L350_thm },
  { id := "c-wp-Modules-hmacmodule-c-hacl-convert-errno-L386"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hacl_convert_errno"]
    statement := "_hacl_convert_errno satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/hmacmodule.c:386-418"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hacl_convert_errno_L386_spec
    thm := some ``c_Modules_hmacmodule_c__hacl_convert_errno_L386_thm },
  { id := "c-wp-Modules-hmacmodule-c-hacl-hmac-state-free-L442"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hacl_hmac_state_free"]
    statement := "_hacl_hmac_state_free satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:442-447"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_spec
    thm := some ``c_Modules_hmacmodule_c__hacl_hmac_state_free_L442_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-copy-state-L829"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmac_copy_state"]
    statement := "hmac_copy_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:829-838"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmac_copy_state_L829_spec
    thm := some ``c_Modules_hmacmodule_c_hmac_copy_state_L829_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-writer-c-write-sample-header-L620"
    pyFile := "Modules/_remote_debugging/binary_io_writer.c"
    pyFns := ["write_sample_header"]
    statement := "write_sample_header satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_writer.c:620-627"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_spec
    thm := some ``c_Modules__remote_debugging_binary_io_writer_c_write_sample_header_L620_thm },
  { id := "c-wp-Modules-getpath-c-getpath-dirname-L105"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_dirname"]
    statement := "getpath_dirname satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:105-117"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_dirname_L105_spec
    thm := some ``c_Modules_getpath_c_getpath_dirname_L105_thm },
  { id := "c-wp-Modules-getpath-c-decode-to-dict-L664"
    pyFile := "Modules/getpath.c"
    pyFns := ["decode_to_dict"]
    statement := "decode_to_dict satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/getpath.c:664-684"
    status := .proven
    prop := ``c_Modules_getpath_c_decode_to_dict_L664_spec
    thm := some ``c_Modules_getpath_c_decode_to_dict_L664_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-error-L229"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_error"]
    statement := "zlib_error satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/zlibmodule.c:229-255"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_error_L229_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_error_L229_thm },
  { id := "c-wp-Parser-pegen-c-init-normalization-L113"
    pyFile := "Parser/pegen.c"
    pyFns := ["init_normalization"]
    statement := "init_normalization satisfies exact postconditions on all 3 branch path(s)"
    source := "Parser/pegen.c:113-124"
    status := .proven
    prop := ``c_Parser_pegen_c_init_normalization_L113_spec
    thm := some ``c_Parser_pegen_c_init_normalization_L113_thm },
  { id := "c-wp-Parser-pegen-c-is-end-of-source-L889"
    pyFile := "Parser/pegen.c"
    pyFns := ["_is_end_of_source"]
    statement := "_is_end_of_source satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/pegen.c:889-892"
    status := .proven
    prop := ``c_Parser_pegen_c__is_end_of_source_L889_spec
    thm := some ``c_Parser_pegen_c__is_end_of_source_L889_thm },
  { id := "c-wp-Python-legacy-tracing-c-set-opcode-trace-world-stopped-L130"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["set_opcode_trace_world_stopped"]
    statement := "set_opcode_trace_world_stopped satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/legacy_tracing.c:130-149"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_spec
    thm := some ``c_Python_legacy_tracing_c_set_opcode_trace_world_stopped_L130_thm },
  { id := "c-wp-Python-legacy-tracing-c-maybe-set-opcode-trace-L676"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["maybe_set_opcode_trace"]
    statement := "maybe_set_opcode_trace satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/legacy_tracing.c:676-687"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_spec
    thm := some ``c_Python_legacy_tracing_c_maybe_set_opcode_trace_L676_thm },
  { id := "c-wp-Python-traceback-c-tb-get-lineno-L154"
    pyFile := "Python/traceback.c"
    pyFns := ["tb_get_lineno"]
    statement := "tb_get_lineno satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:154-160"
    status := .proven
    prop := ``c_Python_traceback_c_tb_get_lineno_L154_spec
    thm := some ``c_Python_traceback_c_tb_get_lineno_L154_thm },
  { id := "c-wp-Python-traceback-c-PyTraceBack-FromFrame-L312"
    pyFile := "Python/traceback.c"
    pyFns := ["_PyTraceBack_FromFrame"]
    statement := "_PyTraceBack_FromFrame satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/traceback.c:312-318"
    status := .proven
    prop := ``c_Python_traceback_c__PyTraceBack_FromFrame_L312_spec
    thm := some ``c_Python_traceback_c__PyTraceBack_FromFrame_L312_thm },
  { id := "c-wp-Python-traceback-c-tstate-is-freed-L1093"
    pyFile := "Python/traceback.c"
    pyFns := ["tstate_is_freed"]
    statement := "tstate_is_freed satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/traceback.c:1093-1105"
    status := .proven
    prop := ``c_Python_traceback_c_tstate_is_freed_L1093_spec
    thm := some ``c_Python_traceback_c_tstate_is_freed_L1093_thm },
  { id := "c-wp-Objects-exceptions-c-create-exception-group-class-L1768"
    pyFile := "Objects/exceptions.c"
    pyFns := ["create_exception_group_class"]
    statement := "create_exception_group_class satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:1768-1783"
    status := .proven
    prop := ``c_Objects_exceptions_c_create_exception_group_class_L1768_spec
    thm := some ``c_Objects_exceptions_c_create_exception_group_class_L1768_thm },
  { id := "c-wp-Objects-unionobject-c-union-init-parameters-L327"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_init_parameters"]
    statement := "union_init_parameters satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unionobject.c:327-339"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_init_parameters_L327_spec
    thm := some ``c_Objects_unionobject_c_union_init_parameters_L327_thm },
  { id := "c-wp-Objects-unionobject-c-union-nb-or-L398"
    pyFile := "Objects/unionobject.c"
    pyFns := ["union_nb_or"]
    statement := "union_nb_or satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unionobject.c:398-410"
    status := .proven
    prop := ``c_Objects_unionobject_c_union_nb_or_L398_spec
    thm := some ``c_Objects_unionobject_c_union_nb_or_L398_thm },
  { id := "c-wp-Objects-unionobject-c-Py-union-from-tuple-L485"
    pyFile := "Objects/unionobject.c"
    pyFns := ["_Py_union_from_tuple"]
    statement := "_Py_union_from_tuple satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/unionobject.c:485-504"
    status := .proven
    prop := ``c_Objects_unionobject_c__Py_union_from_tuple_L485_spec
    thm := some ``c_Objects_unionobject_c__Py_union_from_tuple_L485_thm },
  { id := "c-wp-Python-getargs-c-convertbuffer-L1384"
    pyFile := "Python/getargs.c"
    pyFns := ["convertbuffer"]
    statement := "convertbuffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/getargs.c:1384-1403"
    status := .proven
    prop := ``c_Python_getargs_c_convertbuffer_L1384_spec
    thm := some ``c_Python_getargs_c_convertbuffer_L1384_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-binary-reader-get-stats-L1479"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["binary_reader_get_stats"]
    statement := "binary_reader_get_stats satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_remote_debugging/binary_io_reader.c:1479-1497"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_binary_reader_get_stats_L1479_thm }
]

end PyLean.CWP.CWave22b
