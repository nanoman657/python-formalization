import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave16d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/unicodeobject.c:2565-2568` (`PyUnicode_AsUCS4Copy`). -/
def c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_fn : CFunc :=
  { name := "PyUnicode_AsUCS4Copy"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2565
    lineEnd := 2568
    params := ["string"]
    body := (.ret (.call "as_ucs4" [(.var "string"), (.int 0), (.int 0), (.int 1)])) }

def c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_spec : Prop :=
  ∀ (h : CHeap) (a_string : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_fn [a_string] h = (defaultCEnv "as_ucs4" [a_string, (CVal.int 0), (CVal.int 0), (CVal.int 1)] h).1

theorem c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_thm : c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_spec c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:3170-3180` (`PyUnicode_FromFormatV`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_fn : CFunc :=
  { name := "PyUnicode_FromFormatV"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3170
    lineEnd := 3180
    params := ["format", "vargs"]
    body := (.seq (.exprStmt (.call "_PyUnicodeWriter_Init" [(.unop .addr (.var "writer"))])) (.seq (.ifElse (.binop .lt (.call "unicode_from_format" [(.unop .addr (.var "writer")), (.var "format"), (.var "vargs")]) (.int 0)) (.seq (.exprStmt (.call "_PyUnicodeWriter_Dealloc" [(.unop .addr (.var "writer"))])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicodeWriter_Finish" [(.unop .addr (.var "writer"))])))) }

def c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal) (a_vargs : CVal),
    (((evalBinOp .lt (defaultCEnv "unicode_from_format" [(evalUnOp .addr CVal.null), a_format, a_vargs] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_fn [a_format, a_vargs] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "unicode_from_format" [(evalUnOp .addr CVal.null), a_format, a_vargs] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_fn [a_format, a_vargs] h = (defaultCEnv "_PyUnicodeWriter_Finish" [(evalUnOp .addr CVal.null)] (defaultCEnv "unicode_from_format" [(evalUnOp .addr CVal.null), a_format, a_vargs] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr CVal.null)] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_thm : c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_spec c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:3183-3192` (`PyUnicode_FromFormat`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_fn : CFunc :=
  { name := "PyUnicode_FromFormat"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3183
    lineEnd := 3192
    params := ["format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "ret" "PyUnicode_FromFormatV" [(.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "ret"))))) }

def c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_fn [a_format] h = (defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] (defaultCEnv "__builtin_va_start" [CVal.null, a_format] h).2).1

theorem c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_thm : c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_spec c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:3220-3240` (`unicode_get_widechar_size`). -/
def c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_fn : CFunc :=
  { name := "unicode_get_widechar_size"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3220
    lineEnd := 3240
    params := ["unicode"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "res" (.field (.var "unicode") "length")) (.ret (.var "res"))))) }

def c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_spec : Prop :=
  ∀ (h : CHeap) (o_unicode : Nat),
    callCFuncRet c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_fn [(CVal.ptr o_unicode)] h = (h.fields o_unicode "length")

theorem c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_thm : c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_spec := by unfold c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_spec c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:3436-3445` (`PyUnicode_FromOrdinal`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_fn : CFunc :=
  { name := "PyUnicode_FromOrdinal"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3436
    lineEnd := 3445
    params := ["ordinal"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "ordinal") (.int 0)) (.binop .gt (.var "ordinal") (.int 1114111))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "chr() arg not in range(0x110000)")])) (.ret (.int 0))) .nop) (.ret (.call "unicode_char" [(.var "ordinal")]))) }

def c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_spec : Prop :=
  ∀ (h : CHeap) (a_ordinal : CVal),
    (((evalBinOp .or (evalBinOp .lt a_ordinal (CVal.int 0)) (evalBinOp .gt a_ordinal (CVal.int 1114111)))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_fn [a_ordinal] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_fn [a_ordinal] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt a_ordinal (CVal.int 0)) (evalBinOp .gt a_ordinal (CVal.int 1114111)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_fn [a_ordinal] h = (defaultCEnv "unicode_char" [a_ordinal] h).1))

theorem c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_thm : c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_spec c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:3659-3674` (`PyUnicode_AsDecodedObject`). -/
def c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_fn : CFunc :=
  { name := "PyUnicode_AsDecodedObject"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3659
    lineEnd := 3674
    params := ["unicode", "encoding", "errors"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.callAssign "encoding" "PyUnicode_GetDefaultEncoding" []) .nop) (.ret (.call "PyCodec_Decode" [(.var "unicode"), (.var "encoding"), (.var "errors")])))) }

def c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal) (a_encoding : CVal) (a_errors : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_fn [a_unicode, a_encoding, a_errors] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).1)).truthy = false → ((evalBinOp .eq a_encoding (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_fn [a_unicode, a_encoding, a_errors] h = (defaultCEnv "PyCodec_Decode" [a_unicode, (defaultCEnv "PyUnicode_GetDefaultEncoding" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).2).1, a_errors] (defaultCEnv "PyUnicode_GetDefaultEncoding" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).1)).truthy = false → ((evalBinOp .eq a_encoding (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_fn [a_unicode, a_encoding, a_errors] h = (defaultCEnv "PyCodec_Decode" [a_unicode, a_encoding, a_errors] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_thm : c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_spec c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:3787-3791` (`PyUnicode_EncodeLocale`). -/
def c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_fn : CFunc :=
  { name := "PyUnicode_EncodeLocale"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3787
    lineEnd := 3791
    params := ["unicode", "errors"]
    body := (.seq (.callAssign "error_handler" "_Py_GetErrorHandler" [(.var "errors")]) (.ret (.call "unicode_encode_locale" [(.var "unicode"), (.var "error_handler"), (.int 1)]))) }

def c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal) (a_errors : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_fn [a_unicode, a_errors] h = (defaultCEnv "unicode_encode_locale" [a_unicode, (defaultCEnv "_Py_GetErrorHandler" [a_errors] h).1, (CVal.int 1)] (defaultCEnv "_Py_GetErrorHandler" [a_errors] h).2).1

theorem c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_thm : c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_spec c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4003-4008` (`PyUnicode_DecodeLocaleAndSize`). -/
def c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_fn : CFunc :=
  { name := "PyUnicode_DecodeLocaleAndSize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4003
    lineEnd := 4008
    params := ["str", "len", "errors"]
    body := (.seq (.callAssign "error_handler" "_Py_GetErrorHandler" [(.var "errors")]) (.ret (.call "unicode_decode_locale" [(.var "str"), (.var "len"), (.var "error_handler"), (.int 1)]))) }

def c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_len : CVal) (a_errors : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_fn [a_str, a_len, a_errors] h = (defaultCEnv "unicode_decode_locale" [a_str, a_len, (defaultCEnv "_Py_GetErrorHandler" [a_errors] h).1, (CVal.int 1)] (defaultCEnv "_Py_GetErrorHandler" [a_errors] h).2).1

theorem c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_thm : c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_spec c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4011-4016` (`PyUnicode_DecodeLocale`). -/
def c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_fn : CFunc :=
  { name := "PyUnicode_DecodeLocale"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4011
    lineEnd := 4016
    params := ["str", "errors"]
    body := (.seq (.callAssign "size" "strlen" [(.var "str")]) (.seq (.callAssign "error_handler" "_Py_GetErrorHandler" [(.var "errors")]) (.ret (.call "unicode_decode_locale" [(.var "str"), (.var "size"), (.var "error_handler"), (.int 1)])))) }

def c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_fn [a_str, a_errors] h = (defaultCEnv "unicode_decode_locale" [a_str, (defaultCEnv "strlen" [a_str] h).1, (defaultCEnv "_Py_GetErrorHandler" [a_errors] (defaultCEnv "strlen" [a_str] h).2).1, (CVal.int 1)] (defaultCEnv "_Py_GetErrorHandler" [a_errors] (defaultCEnv "strlen" [a_str] h).2).2).1

theorem c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_thm : c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_spec c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4020-4023` (`PyUnicode_DecodeFSDefault`). -/
def c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_fn : CFunc :=
  { name := "PyUnicode_DecodeFSDefault"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4020
    lineEnd := 4023
    params := ["s"]
    body := (.seq (.callAssign "size" "strlen" [(.var "s")]) (.ret (.call "PyUnicode_DecodeFSDefaultAndSize" [(.var "s"), (.var "size")]))) }

def c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_fn [a_s] h = (defaultCEnv "PyUnicode_DecodeFSDefaultAndSize" [a_s, (defaultCEnv "strlen" [a_s] h).1] (defaultCEnv "strlen" [a_s] h).2).1

theorem c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_thm : c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_spec c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4150-4161` (`unicode_ensure_utf8`). -/
def c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_fn : CFunc :=
  { name := "unicode_ensure_utf8"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4150
    lineEnd := 4161
    params := ["unicode"]
    body := (.seq (.assignLocal "err" (.int 0)) (.seq (.ifElse (.binop .eq (.call "PyUnicode_UTF8" [(.var "unicode")]) (.int 0)) (.ifElse (.binop .eq (.call "PyUnicode_UTF8" [(.var "unicode")]) (.int 0)) (.callAssign "err" "unicode_fill_utf8" [(.var "unicode")]) .nop) .nop) (.ret (.var "err")))) }

def c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_UTF8" [a_unicode] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_UTF8" [a_unicode] (defaultCEnv "PyUnicode_UTF8" [a_unicode] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_fn [a_unicode] h = (defaultCEnv "unicode_fill_utf8" [a_unicode] (defaultCEnv "PyUnicode_UTF8" [a_unicode] (defaultCEnv "PyUnicode_UTF8" [a_unicode] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_UTF8" [a_unicode] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_UTF8" [a_unicode] (defaultCEnv "PyUnicode_UTF8" [a_unicode] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_fn [a_unicode] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_UTF8" [a_unicode] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_fn [a_unicode] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_thm : c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_spec := by unfold c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_spec c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4188-4191` (`PyUnicode_AsUTF8`). -/
def c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_fn : CFunc :=
  { name := "PyUnicode_AsUTF8"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4188
    lineEnd := 4191
    params := ["unicode"]
    body := (.ret (.call "PyUnicode_AsUTF8AndSize" [(.var "unicode"), (.int 0)])) }

def c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_fn [a_unicode] h = (defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (CVal.int 0)] h).1

theorem c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_thm : c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_spec c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4194-4203` (`_PyUnicode_AsUTF8NoNUL`). -/
def c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_fn : CFunc :=
  { name := "_PyUnicode_AsUTF8NoNUL"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4194
    lineEnd := 4203
    params := ["unicode"]
    body := (.seq (.callAssign "s" "PyUnicode_AsUTF8AndSize" [(.var "unicode"), (.unop .addr (.var "size"))]) (.seq (.ifElse (.binop .and (.var "s") (.binop .ne (.call "strlen" [(.var "s")]) (.var "size"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "embedded null character")])) (.ret (.int 0))) .nop) (.ret (.var "s")))) }

def c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (((evalBinOp .and (defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .ne (defaultCEnv "strlen" [(defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).1] (defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1 CVal.null))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_fn [a_unicode] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_fn [a_unicode] h = (CVal.int 0))) ∧
    (((evalBinOp .and (defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).1 (evalBinOp .ne (defaultCEnv "strlen" [(defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).1] (defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1 CVal.null))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_fn [a_unicode] h = (defaultCEnv "PyUnicode_AsUTF8AndSize" [a_unicode, (evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_thm : c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_spec c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4213-4219` (`PyUnicode_GetSize`). -/
def c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_fn : CFunc :=
  { name := "PyUnicode_GetSize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4213
    lineEnd := 4219
    params := ["unicode"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "PyUnicode_GetSize has been removed.")])) (.ret (.unop .neg (.int 1)))) }

def c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_fn [a_unicode] h).exc.isSome = true ∧
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_fn [a_unicode] h = (evalUnOp .neg (CVal.int 1))

theorem c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_thm : c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_spec c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4222-4229` (`PyUnicode_GetLength`). -/
def c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_fn : CFunc :=
  { name := "PyUnicode_GetLength"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4222
    lineEnd := 4229
    params := ["unicode"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "PyUnicode_GET_LENGTH" [(.var "unicode")]))) }

def c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_fn [a_unicode] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_fn [a_unicode] h = (defaultCEnv "PyUnicode_GET_LENGTH" [a_unicode] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_unicode] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_unicode] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_thm : c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_spec c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4273-4276` (`PyUnicode_GetDefaultEncoding`). -/
def c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_fn : CFunc :=
  { name := "PyUnicode_GetDefaultEncoding"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4273
    lineEnd := 4276
    params := []
    body := (.ret (.str "utf-8")) }

def c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_fn [] h = (CVal.str "utf-8")

theorem c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_thm : c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_spec c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4962-4965` (`ctz`). -/
def c_Objects_unicodeobject_c_ctz_L4962_fn : CFunc :=
  { name := "ctz"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4962
    lineEnd := 4965
    params := ["v"]
    body := (.ret (.call "__builtin_ctzll" [(.var "v")])) }

def c_Objects_unicodeobject_c_ctz_L4962_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    callCFuncRet c_Objects_unicodeobject_c_ctz_L4962_fn [a_v] h = (defaultCEnv "__builtin_ctzll" [a_v] h).1

theorem c_Objects_unicodeobject_c_ctz_L4962_thm : c_Objects_unicodeobject_c_ctz_L4962_spec := by unfold c_Objects_unicodeobject_c_ctz_L4962_spec c_Objects_unicodeobject_c_ctz_L4962_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:4969-4978` (`ctz`). -/
def c_Objects_unicodeobject_c_ctz_L4969_fn : CFunc :=
  { name := "ctz"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4969
    lineEnd := 4978
    params := ["v"]
    body := (.ret (.call "__builtin_ctzll" [(.var "v")])) }

def c_Objects_unicodeobject_c_ctz_L4969_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    callCFuncRet c_Objects_unicodeobject_c_ctz_L4969_fn [a_v] h = (defaultCEnv "__builtin_ctzll" [a_v] h).1

theorem c_Objects_unicodeobject_c_ctz_L4969_thm : c_Objects_unicodeobject_c_ctz_L4969_spec := by unfold c_Objects_unicodeobject_c_ctz_L4969_spec c_Objects_unicodeobject_c_ctz_L4969_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:5103-5107` (`scalar_utf8_start_char`). -/
def c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_fn : CFunc :=
  { name := "scalar_utf8_start_char"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 5103
    lineEnd := 5107
    params := ["ch"]
    body := (.ret (.binop .band (.binop .bor (.binop .shr (.unop .bnot (.var "ch")) (.int 7)) (.binop .shr (.var "ch") (.int 6))) (.int 1))) }

def c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_fn [a_ch] h = (evalBinOp .band (evalBinOp .bor (evalBinOp .shr (evalUnOp .bnot a_ch) (CVal.int 7)) (evalBinOp .shr a_ch (CVal.int 6))) (CVal.int 1))

theorem c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_thm : c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_spec := by unfold c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_spec c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:5110-5113` (`vector_utf8_start_chars`). -/
def c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_fn : CFunc :=
  { name := "vector_utf8_start_chars"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 5110
    lineEnd := 5113
    params := ["v"]
    body := (.ret (.binop .band (.binop .bor (.binop .shr (.unop .bnot (.var "v")) (.int 7)) (.binop .shr (.var "v") (.int 6))) (.int 72340172838076673))) }

def c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    callCFuncRet c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_fn [a_v] h = (evalBinOp .band (evalBinOp .bor (evalBinOp .shr (evalUnOp .bnot a_v) (CVal.int 7)) (evalBinOp .shr a_v (CVal.int 6))) (CVal.int 72340172838076673))

theorem c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_thm : c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_spec := by unfold c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_spec c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:5578-5594` (`_Py_DecodeUTF8_surrogateescape`). -/
def c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_fn : CFunc :=
  { name := "_Py_DecodeUTF8_surrogateescape"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 5578
    lineEnd := 5594
    params := ["arg", "arglen", "wlen"]
    body := (.seq (.callAssign "res" "_Py_DecodeUTF8Ex" [(.var "arg"), (.var "arglen"), (.unop .addr (.var "wstr")), (.var "wlen"), (.int 0), (.var "_Py_ERROR_SURROGATEESCAPE")]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.var "wlen") (.exprStmt (.var "res")) .nop) (.ret (.int 0)))) .nop) (.ret (.var "wstr")))) }

def c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal) (a_arglen : CVal) (a_wlen : CVal),
    (((evalBinOp .ne (defaultCEnv "_Py_DecodeUTF8Ex" [a_arg, a_arglen, (evalUnOp .addr CVal.null), a_wlen, (CVal.int 0), CVal.null] h).1 (CVal.int 0))).truthy = true → (a_wlen).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_fn [a_arg, a_arglen, a_wlen] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_DecodeUTF8Ex" [a_arg, a_arglen, (evalUnOp .addr CVal.null), a_wlen, (CVal.int 0), CVal.null] h).1 (CVal.int 0))).truthy = true → (a_wlen).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_fn [a_arg, a_arglen, a_wlen] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "_Py_DecodeUTF8Ex" [a_arg, a_arglen, (evalUnOp .addr CVal.null), a_wlen, (CVal.int 0), CVal.null] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_fn [a_arg, a_arglen, a_wlen] h = CVal.null))

theorem c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_thm : c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_spec := by unfold c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_spec c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:5851-5857` (`PyUnicode_DecodeUTF32`). -/
def c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_fn : CFunc :=
  { name := "PyUnicode_DecodeUTF32"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 5851
    lineEnd := 5857
    params := ["s", "size", "errors", "byteorder"]
    body := (.ret (.call "PyUnicode_DecodeUTF32Stateful" [(.var "s"), (.var "size"), (.var "errors"), (.var "byteorder"), (.int 0)])) }

def c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_size : CVal) (a_errors : CVal) (a_byteorder : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_fn [a_s, a_size, a_errors, a_byteorder] h = (defaultCEnv "PyUnicode_DecodeUTF32Stateful" [a_s, a_size, a_errors, a_byteorder, (CVal.int 0)] h).1

theorem c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_thm : c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_spec c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:6167-6173` (`PyUnicode_DecodeUTF16`). -/
def c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_fn : CFunc :=
  { name := "PyUnicode_DecodeUTF16"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 6167
    lineEnd := 6173
    params := ["s", "size", "errors", "byteorder"]
    body := (.ret (.call "PyUnicode_DecodeUTF16Stateful" [(.var "s"), (.var "size"), (.var "errors"), (.var "byteorder"), (.int 0)])) }

def c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_size : CVal) (a_errors : CVal) (a_byteorder : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_fn [a_s, a_size, a_errors, a_byteorder] h = (defaultCEnv "PyUnicode_DecodeUTF16Stateful" [a_s, a_size, a_errors, a_byteorder, (CVal.int 0)] h).1

theorem c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_thm : c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_spec c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:8533-8538` (`EncodingMap_size_impl`). -/
def c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_fn : CFunc :=
  { name := "EncodingMap_size_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 8533
    lineEnd := 8538
    params := ["self"]
    body := (.ret (.call "PyLong_FromLong" [(.binop .add (.binop .add (.binop .sub (.opaque "sizeof_" []) (.int 1)) (.binop .mul (.int 16) (.field (.var "self") "count2"))) (.binop .mul (.int 128) (.field (.var "self") "count3")))])) }

def c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyLong_FromLong" [(evalBinOp .add (evalBinOp .add (evalBinOp .sub (CVal.opaque "sizeof_" []) (CVal.int 1)) (evalBinOp .mul (CVal.int 16) (h.fields o_self "count2"))) (evalBinOp .mul (CVal.int 128) (h.fields o_self "count3")))] h).1

theorem c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_thm : c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_spec := by unfold c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_spec c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:9505-9512` (`PyUnicode_Translate`). -/
def c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_fn : CFunc :=
  { name := "PyUnicode_Translate"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 9505
    lineEnd := 9512
    params := ["str", "mapping", "errors"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "str")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyUnicode_TranslateCharmap" [(.var "str"), (.var "mapping"), (.var "errors")]))) }

def c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_mapping : CVal) (a_errors : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_fn [a_str, a_mapping, a_errors] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_fn [a_str, a_mapping, a_errors] h = (defaultCEnv "_PyUnicode_TranslateCharmap" [a_str, a_mapping, a_errors] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_thm : c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_spec c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:9667-9676` (`PyUnicode_Count`). -/
def c_Objects_unicodeobject_c_PyUnicode_Count_L9667_fn : CFunc :=
  { name := "PyUnicode_Count"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 9667
    lineEnd := 9676
    params := ["str", "substr", "start", "end"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "str")]) (.int 0)) (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "substr")]) (.int 0))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "unicode_count_impl" [(.var "str"), (.var "substr"), (.var "start"), (.var "end")]))) }

def c_Objects_unicodeobject_c_PyUnicode_Count_L9667_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Count_L9667_fn [a_str, a_substr, a_start, a_end] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Count_L9667_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "unicode_count_impl" [a_str, a_substr, a_start, a_end] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Count_L9667_thm : c_Objects_unicodeobject_c_PyUnicode_Count_L9667_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Count_L9667_spec c_Objects_unicodeobject_c_PyUnicode_Count_L9667_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:9679-9689` (`PyUnicode_Find`). -/
def c_Objects_unicodeobject_c_PyUnicode_Find_L9679_fn : CFunc :=
  { name := "PyUnicode_Find"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 9679
    lineEnd := 9689
    params := ["str", "substr", "start", "end", "direction"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "str")]) (.int 0)) (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "substr")]) (.int 0))) (.ret (.unop .neg (.int 2))) .nop) (.ret (.call "any_find_slice" [(.var "str"), (.var "substr"), (.var "start"), (.var "end"), (.var "direction")]))) }

def c_Objects_unicodeobject_c_PyUnicode_Find_L9679_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_start : CVal) (a_end : CVal) (a_direction : CVal),
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Find_L9679_fn [a_str, a_substr, a_start, a_end, a_direction] h = (evalUnOp .neg (CVal.int 2)))) ∧
    (((evalBinOp .or (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Find_L9679_fn [a_str, a_substr, a_start, a_end, a_direction] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, a_direction] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_substr] (defaultCEnv "_PyUnicode_EnsureUnicode" [a_str] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Find_L9679_thm : c_Objects_unicodeobject_c_PyUnicode_Find_L9679_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Find_L9679_spec c_Objects_unicodeobject_c_PyUnicode_Find_L9679_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:10212-10222` (`_PyUnicode_FastFill`). -/
def c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_fn : CFunc :=
  { name := "_PyUnicode_FastFill"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 10212
    lineEnd := 10222
    params := ["unicode", "start", "length", "fill_char"]
    body := (.seq (.assignLocal "kind" (.field (.field (.var "unicode") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "unicode")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "_PyUnicode_Fill" [(.var "kind"), (.var "data"), (.var "fill_char"), (.var "start"), (.var "length")])))))))) }

def c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_spec : Prop :=
  ∀ (h : CHeap) (o_unicode : Nat) (a_start : CVal) (a_length : CVal) (a_fill_char : CVal),
    (callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_fn [(CVal.ptr o_unicode), a_start, a_length, a_fill_char] h).fields = ((defaultCEnv "_PyUnicode_Fill" [(match (h.fields o_unicode "state") with | CVal.ptr o => (h.fields o "kind", h) | _ => (CVal.opaque (toString "field:" ++ toString "kind") [(h.fields o_unicode "state")], h)).1, (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h).1, a_fill_char, a_start, a_length] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h).2).2).fields ∧
    (callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_fn [(CVal.ptr o_unicode), a_start, a_length, a_fill_char] h).exc = ((defaultCEnv "_PyUnicode_Fill" [(match (h.fields o_unicode "state") with | CVal.ptr o => (h.fields o "kind", h) | _ => (CVal.opaque (toString "field:" ++ toString "kind") [(h.fields o_unicode "state")], h)).1, (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h).1, a_fill_char, a_start, a_length] (defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h).2).2).exc

theorem c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_thm : c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_spec c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11077-11085` (`_PyUnicode_Equal`). -/
def c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_fn : CFunc :=
  { name := "_PyUnicode_Equal"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11077
    lineEnd := 11085
    params := ["str1", "str2"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "str1") (.var "str2")) (.ret (.int 1)) .nop) (.ret (.call "unicode_eq" [(.var "str1"), (.var "str2")]))))) }

def c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_spec : Prop :=
  ∀ (h : CHeap) (a_str1 : CVal) (a_str2 : CVal),
    (((evalBinOp .eq a_str1 a_str2)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_fn [a_str1, a_str2] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_str1 a_str2)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_fn [a_str1, a_str2] h = (defaultCEnv "unicode_eq" [a_str1, a_str2] h).1))

theorem c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_thm : c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_spec c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11169-11172` (`PyUnicode_EqualToUTF8`). -/
def c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_fn : CFunc :=
  { name := "PyUnicode_EqualToUTF8"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11169
    lineEnd := 11172
    params := ["unicode", "str"]
    body := (.ret (.call "PyUnicode_EqualToUTF8AndSize" [(.var "unicode"), (.var "str"), (.call "strlen" [(.var "str")])])) }

def c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal) (a_str : CVal),
    callCFuncRet c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_fn [a_unicode, a_str] h = (defaultCEnv "PyUnicode_EqualToUTF8AndSize" [a_unicode, a_str, (defaultCEnv "strlen" [a_str] h).1] (defaultCEnv "strlen" [a_str] h).2).1

theorem c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_thm : c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_spec c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11485-11489` (`PyUnicode_AppendAndDel`). -/
def c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_fn : CFunc :=
  { name := "PyUnicode_AppendAndDel"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11485
    lineEnd := 11489
    params := ["pleft", "right"]
    body := (.seq (.exprStmt (.call "PyUnicode_Append" [(.var "pleft"), (.var "right")])) (.exprStmt (.call "Py_XDECREF" [(.var "right")]))) }

def c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_spec : Prop :=
  ∀ (h : CHeap) (a_pleft : CVal) (a_right : CVal),
    (callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_fn [a_pleft, a_right] h).fields = ((defaultCEnv "Py_XDECREF" [a_right] (defaultCEnv "PyUnicode_Append" [a_pleft, a_right] h).2).2).fields ∧
    (callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_fn [a_pleft, a_right] h).exc = ((defaultCEnv "Py_XDECREF" [a_right] (defaultCEnv "PyUnicode_Append" [a_pleft, a_right] h).2).2).exc

theorem c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_thm : c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_spec c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11592-11596` (`unicode_encode_impl`). -/
def c_Objects_unicodeobject_c_unicode_encode_impl_L11592_fn : CFunc :=
  { name := "unicode_encode_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11592
    lineEnd := 11596
    params := ["self", "encoding", "errors"]
    body := (.ret (.call "PyUnicode_AsEncodedString" [(.var "self"), (.var "encoding"), (.var "errors")])) }

def c_Objects_unicodeobject_c_unicode_encode_impl_L11592_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_encoding : CVal) (a_errors : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_encode_impl_L11592_fn [a_self, a_encoding, a_errors] h = (defaultCEnv "PyUnicode_AsEncodedString" [a_self, a_encoding, a_errors] h).1

theorem c_Objects_unicodeobject_c_unicode_encode_impl_L11592_thm : c_Objects_unicodeobject_c_unicode_encode_impl_L11592_spec := by unfold c_Objects_unicodeobject_c_unicode_encode_impl_L11592_spec c_Objects_unicodeobject_c_unicode_encode_impl_L11592_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11695-11704` (`unicode_find_impl`). -/
def c_Objects_unicodeobject_c_unicode_find_impl_L11695_fn : CFunc :=
  { name := "unicode_find_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11695
    lineEnd := 11704
    params := ["str", "substr", "start", "end"]
    body := (.seq (.callAssign "result" "any_find_slice" [(.var "str"), (.var "substr"), (.var "start"), (.var "end"), (.int 1)]) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "result")))) }

def c_Objects_unicodeobject_c_unicode_find_impl_L11695_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_find_impl_L11695_fn [a_str, a_substr, a_start, a_end] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_find_impl_L11695_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1))

theorem c_Objects_unicodeobject_c_unicode_find_impl_L11695_thm : c_Objects_unicodeobject_c_unicode_find_impl_L11695_spec := by unfold c_Objects_unicodeobject_c_unicode_find_impl_L11695_spec c_Objects_unicodeobject_c_unicode_find_impl_L11695_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11759-11771` (`unicode_index_impl`). -/
def c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn : CFunc :=
  { name := "unicode_index_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11759
    lineEnd := 11771
    params := ["str", "substr", "start", "end"]
    body := (.seq (.callAssign "result" "any_find_slice" [(.var "str"), (.var "substr"), (.var "start"), (.var "end"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "substring not found")])) (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.var "result")))) }

def c_Objects_unicodeobject_c_unicode_index_impl_L11759_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_substr : CVal) (a_start : CVal) (a_end : CVal),
    (((evalBinOp .eq (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn [a_str, a_substr, a_start, a_end] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn [a_str, a_substr, a_start, a_end] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn [a_str, a_substr, a_start, a_end] h = (defaultCEnv "any_find_slice" [a_str, a_substr, a_start, a_end, (CVal.int 1)] h).1))

theorem c_Objects_unicodeobject_c_unicode_index_impl_L11759_thm : c_Objects_unicodeobject_c_unicode_index_impl_L11759_spec := by unfold c_Objects_unicodeobject_c_unicode_index_impl_L11759_spec c_Objects_unicodeobject_c_unicode_index_impl_L11759_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:11784-11788` (`unicode_isascii_impl`). -/
def c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_fn : CFunc :=
  { name := "unicode_isascii_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11784
    lineEnd := 11788
    params := ["self"]
    body := (.ret (.call "PyBool_FromLong" [(.call "PyUnicode_IS_ASCII" [(.var "self")])])) }

def c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_fn [a_self] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "PyUnicode_IS_ASCII" [a_self] h).1] (defaultCEnv "PyUnicode_IS_ASCII" [a_self] h).2).1

theorem c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_thm : c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_spec := by unfold c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_spec c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsUCS4Copy-L2565"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AsUCS4Copy"]
    statement := "PyUnicode_AsUCS4Copy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:2565-2568"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AsUCS4Copy_L2565_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromFormatV-L3170"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromFormatV"]
    statement := "PyUnicode_FromFormatV satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:3170-3180"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromFormatV_L3170_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromFormat-L3183"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromFormat"]
    statement := "PyUnicode_FromFormat satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:3183-3192"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromFormat_L3183_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-get-widechar-size-L3220"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_get_widechar_size"]
    statement := "unicode_get_widechar_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:3220-3240"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_get_widechar_size_L3220_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromOrdinal-L3436"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromOrdinal"]
    statement := "PyUnicode_FromOrdinal satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:3436-3445"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromOrdinal_L3436_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsDecodedObject-L3659"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AsDecodedObject"]
    statement := "PyUnicode_AsDecodedObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:3659-3674"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AsDecodedObject_L3659_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-EncodeLocale-L3787"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_EncodeLocale"]
    statement := "PyUnicode_EncodeLocale satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:3787-3791"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_EncodeLocale_L3787_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeLocaleAndSize-L4003"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DecodeLocaleAndSize"]
    statement := "PyUnicode_DecodeLocaleAndSize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4003-4008"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DecodeLocaleAndSize_L4003_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeLocale-L4011"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DecodeLocale"]
    statement := "PyUnicode_DecodeLocale satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4011-4016"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DecodeLocale_L4011_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeFSDefault-L4020"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DecodeFSDefault"]
    statement := "PyUnicode_DecodeFSDefault satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4020-4023"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefault_L4020_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-ensure-utf8-L4150"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_ensure_utf8"]
    statement := "unicode_ensure_utf8 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:4150-4161"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_ensure_utf8_L4150_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsUTF8-L4188"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AsUTF8"]
    statement := "PyUnicode_AsUTF8 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4188-4191"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AsUTF8_L4188_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsUTF8NoNUL-L4194"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_AsUTF8NoNUL"]
    statement := "_PyUnicode_AsUTF8NoNUL satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:4194-4203"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_AsUTF8NoNUL_L4194_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-GetSize-L4213"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_GetSize"]
    statement := "PyUnicode_GetSize satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicodeobject.c:4213-4219"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_GetSize_L4213_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-GetLength-L4222"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_GetLength"]
    statement := "PyUnicode_GetLength satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:4222-4229"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_GetLength_L4222_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-GetDefaultEncoding-L4273"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_GetDefaultEncoding"]
    statement := "PyUnicode_GetDefaultEncoding satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4273-4276"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_GetDefaultEncoding_L4273_thm },
  { id := "c-wp-Objects-unicodeobject-c-ctz-L4962"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["ctz"]
    statement := "ctz satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4962-4965"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_ctz_L4962_spec
    thm := some ``c_Objects_unicodeobject_c_ctz_L4962_thm },
  { id := "c-wp-Objects-unicodeobject-c-ctz-L4969"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["ctz"]
    statement := "ctz satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:4969-4978"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_ctz_L4969_spec
    thm := some ``c_Objects_unicodeobject_c_ctz_L4969_thm },
  { id := "c-wp-Objects-unicodeobject-c-scalar-utf8-start-char-L5103"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["scalar_utf8_start_char"]
    statement := "scalar_utf8_start_char satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:5103-5107"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_spec
    thm := some ``c_Objects_unicodeobject_c_scalar_utf8_start_char_L5103_thm },
  { id := "c-wp-Objects-unicodeobject-c-vector-utf8-start-chars-L5110"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["vector_utf8_start_chars"]
    statement := "vector_utf8_start_chars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:5110-5113"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_spec
    thm := some ``c_Objects_unicodeobject_c_vector_utf8_start_chars_L5110_thm },
  { id := "c-wp-Objects-unicodeobject-c-Py-DecodeUTF8-surrogateescape-L5578"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_Py_DecodeUTF8_surrogateescape"]
    statement := "_Py_DecodeUTF8_surrogateescape satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:5578-5594"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_spec
    thm := some ``c_Objects_unicodeobject_c__Py_DecodeUTF8_surrogateescape_L5578_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeUTF32-L5851"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DecodeUTF32"]
    statement := "PyUnicode_DecodeUTF32 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:5851-5857"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DecodeUTF32_L5851_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeUTF16-L6167"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DecodeUTF16"]
    statement := "PyUnicode_DecodeUTF16 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:6167-6173"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DecodeUTF16_L6167_thm },
  { id := "c-wp-Objects-unicodeobject-c-EncodingMap-size-impl-L8533"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["EncodingMap_size_impl"]
    statement := "EncodingMap_size_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:8533-8538"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_spec
    thm := some ``c_Objects_unicodeobject_c_EncodingMap_size_impl_L8533_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Translate-L9505"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Translate"]
    statement := "PyUnicode_Translate satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:9505-9512"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Translate_L9505_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Count-L9667"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Count"]
    statement := "PyUnicode_Count satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:9667-9676"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Count_L9667_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Count_L9667_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Find-L9679"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Find"]
    statement := "PyUnicode_Find satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:9679-9689"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Find_L9679_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Find_L9679_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FastFill-L10212"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_FastFill"]
    statement := "_PyUnicode_FastFill satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicodeobject.c:10212-10222"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_FastFill_L10212_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Equal-L11077"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_Equal"]
    statement := "_PyUnicode_Equal satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:11077-11085"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_Equal_L11077_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-EqualToUTF8-L11169"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_EqualToUTF8"]
    statement := "PyUnicode_EqualToUTF8 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:11169-11172"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_EqualToUTF8_L11169_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AppendAndDel-L11485"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AppendAndDel"]
    statement := "PyUnicode_AppendAndDel satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicodeobject.c:11485-11489"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AppendAndDel_L11485_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-encode-impl-L11592"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_encode_impl"]
    statement := "unicode_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:11592-11596"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_encode_impl_L11592_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_encode_impl_L11592_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-find-impl-L11695"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_find_impl"]
    statement := "unicode_find_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:11695-11704"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_find_impl_L11695_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_find_impl_L11695_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-index-impl-L11759"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_index_impl"]
    statement := "unicode_index_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:11759-11771"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_index_impl_L11759_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_index_impl_L11759_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-isascii-impl-L11784"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_isascii_impl"]
    statement := "unicode_isascii_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:11784-11788"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_isascii_impl_L11784_thm }
]

end PyLean.CWP.CWave16d
