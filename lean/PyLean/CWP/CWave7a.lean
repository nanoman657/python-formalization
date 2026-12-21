import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/longobject.c:61-65` (`get_small_int`). -/
def c_Objects_longobject_c_get_small_int_L61_fn : CFunc :=
  { name := "get_small_int"
    pyFile := "Objects/longobject.c"
    lineStart := 61
    lineEnd := 65
    params := ["ival"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .addr (.index (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "small_ints") (.binop .add (.int 5) (.var "ival")))))) }

def c_Objects_longobject_c_get_small_int_L61_spec : Prop :=
  ∀ (h : CHeap) (a_ival : CVal),
    callCFuncRet c_Objects_longobject_c_get_small_int_L61_fn [a_ival] h = (evalUnOp .addr (match (match (match (match .null with | CVal.ptr o => h.fields o "static_objects" | v => CVal.opaque "field:static_objects" [v]) with | CVal.ptr o => h.fields o "singletons" | v => CVal.opaque "field:singletons" [v]) with | CVal.ptr o => h.fields o "small_ints" | v => CVal.opaque "field:small_ints" [v]), (evalBinOp .add (.int 5) a_ival) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]))

theorem c_Objects_longobject_c_get_small_int_L61_thm : c_Objects_longobject_c_get_small_int_L61_spec := by unfold c_Objects_longobject_c_get_small_int_L61_spec c_Objects_longobject_c_get_small_int_L61_fn; c_wp

/-- Mirror of `Objects/longobject.c:68-78` (`maybe_small_long`). -/
def c_Objects_longobject_c_maybe_small_long_L68_fn : CFunc :=
  { name := "maybe_small_long"
    pyFile := "Objects/longobject.c"
    lineStart := 68
    lineEnd := 78
    params := ["v"]
    body := (.seq (.ifElse (.binop .and (.var "v") (.call "_PyLong_IsCompact" [(.var "v")])) (.seq (.callAssign "ival" "_PyLong_CompactValue" [(.var "v")]) (.ifElse (.binop .and (.binop .le (.unop .neg (.int 5)) (.var "ival")) (.binop .lt (.var "ival") (.int 1025))) (.seq (.exprStmt (.call "_Py_DECREF_INT" [(.var "v")])) (.ret (.call "get_small_int" [(.var "ival")]))) .nop)) .nop) (.ret (.var "v"))) }

def c_Objects_longobject_c_maybe_small_long_L68_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((evalBinOp .and a_v (defaultCEnv "_PyLong_IsCompact" [a_v] h).1)).truthy = true → ((evalBinOp .and (evalBinOp .le (evalUnOp .neg (.int 5)) (defaultCEnv "_PyLong_CompactValue" [a_v] (defaultCEnv "_PyLong_IsCompact" [a_v] h).2).1) (evalBinOp .lt (defaultCEnv "_PyLong_CompactValue" [a_v] (defaultCEnv "_PyLong_IsCompact" [a_v] h).2).1 (.int 1025)))).truthy = true → (callCFuncRet c_Objects_longobject_c_maybe_small_long_L68_fn [a_v] h = (defaultCEnv "get_small_int" [(defaultCEnv "_PyLong_CompactValue" [a_v] (defaultCEnv "_PyLong_IsCompact" [a_v] h).2).1] (defaultCEnv "_Py_DECREF_INT" [a_v] (defaultCEnv "_PyLong_CompactValue" [a_v] (defaultCEnv "_PyLong_IsCompact" [a_v] h).2).2).2).1)) ∧
    (((evalBinOp .and a_v (defaultCEnv "_PyLong_IsCompact" [a_v] h).1)).truthy = true → ((evalBinOp .and (evalBinOp .le (evalUnOp .neg (.int 5)) (defaultCEnv "_PyLong_CompactValue" [a_v] (defaultCEnv "_PyLong_IsCompact" [a_v] h).2).1) (evalBinOp .lt (defaultCEnv "_PyLong_CompactValue" [a_v] (defaultCEnv "_PyLong_IsCompact" [a_v] h).2).1 (.int 1025)))).truthy = false → (callCFuncRet c_Objects_longobject_c_maybe_small_long_L68_fn [a_v] h = a_v)) ∧
    (((evalBinOp .and a_v (defaultCEnv "_PyLong_IsCompact" [a_v] h).1)).truthy = false → (callCFuncRet c_Objects_longobject_c_maybe_small_long_L68_fn [a_v] h = a_v))

theorem c_Objects_longobject_c_maybe_small_long_L68_thm : c_Objects_longobject_c_maybe_small_long_L68_spec := by unfold c_Objects_longobject_c_maybe_small_long_L68_spec c_Objects_longobject_c_maybe_small_long_L68_fn; c_wp

/-- Mirror of `Objects/longobject.c:200-203` (`_PyLong_New`). -/
def c_Objects_longobject_c__PyLong_New_L200_fn : CFunc :=
  { name := "_PyLong_New"
    pyFile := "Objects/longobject.c"
    lineStart := 200
    lineEnd := 203
    params := ["size"]
    body := (.ret (.call "long_alloc" [(.var "size")])) }

def c_Objects_longobject_c__PyLong_New_L200_spec : Prop :=
  ∀ (h : CHeap) (a_size : CVal),
    callCFuncRet c_Objects_longobject_c__PyLong_New_L200_fn [a_size] h = (defaultCEnv "long_alloc" [a_size] h).1

theorem c_Objects_longobject_c__PyLong_New_L200_thm : c_Objects_longobject_c__PyLong_New_L200_spec := by unfold c_Objects_longobject_c__PyLong_New_L200_spec c_Objects_longobject_c__PyLong_New_L200_fn; c_wp

/-- Mirror of `Objects/longobject.c:966-973` (`bit_length_digit`). -/
def c_Objects_longobject_c_bit_length_digit_L966_fn : CFunc :=
  { name := "bit_length_digit"
    pyFile := "Objects/longobject.c"
    lineStart := 966
    lineEnd := 973
    params := ["x"]
    body := (.ret (.call "_Py_bit_length" [(.var "x")])) }

def c_Objects_longobject_c_bit_length_digit_L966_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Objects_longobject_c_bit_length_digit_L966_fn [a_x] h = (defaultCEnv "_Py_bit_length" [a_x] h).1

theorem c_Objects_longobject_c_bit_length_digit_L966_thm : c_Objects_longobject_c_bit_length_digit_L966_spec := by unfold c_Objects_longobject_c_bit_length_digit_L966_spec c_Objects_longobject_c_bit_length_digit_L966_fn; c_wp

/-- Mirror of `Objects/longobject.c:1270-1279` (`_resolve_endianness`). -/
def c_Objects_longobject_c__resolve_endianness_L1270_fn : CFunc :=
  { name := "_resolve_endianness"
    pyFile := "Objects/longobject.c"
    lineStart := 1270
    lineEnd := 1279
    params := ["endianness"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.unop .deref (.var "endianness")) (.unop .neg (.int 1))) (.binop .band (.unop .deref (.var "endianness")) (.int 2))) (.exprStmt (.int 1)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0)))) }

def c_Objects_longobject_c__resolve_endianness_L1270_spec : Prop :=
  ∀ (h : CHeap) (a_endianness : CVal),
    (((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_endianness) (evalUnOp .neg (.int 1))) (evalBinOp .band (evalUnOp .deref a_endianness) (.int 2)))).truthy = true → (callCFuncRet c_Objects_longobject_c__resolve_endianness_L1270_fn [a_endianness] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_endianness) (evalUnOp .neg (.int 1))) (evalBinOp .band (evalUnOp .deref a_endianness) (.int 2)))).truthy = false → (callCFuncRet c_Objects_longobject_c__resolve_endianness_L1270_fn [a_endianness] h = (.int 0)))

theorem c_Objects_longobject_c__resolve_endianness_L1270_thm : c_Objects_longobject_c__resolve_endianness_L1270_spec := by unfold c_Objects_longobject_c__resolve_endianness_L1270_spec c_Objects_longobject_c__resolve_endianness_L1270_fn; c_wp

/-- Mirror of `Objects/longobject.c:1489-1502` (`PyLong_FromUnsignedNativeBytes`). -/
def c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_fn : CFunc :=
  { name := "PyLong_FromUnsignedNativeBytes"
    pyFile := "Objects/longobject.c"
    lineStart := 1489
    lineEnd := 1502
    params := ["buffer", "n", "flags"]
    body := (.seq (.ifElse (.unop .not (.var "buffer")) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/longobject.c"), (.int 1492)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "little_endian" (.var "flags")) (.seq (.ifElse (.binop .lt (.call "_resolve_endianness" [(.unop .addr (.var "little_endian"))]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyLong_FromByteArray" [(.var "buffer"), (.var "n"), (.var "little_endian"), (.int 0)]))))) }

def c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_n : CVal) (a_flags : CVal),
    (((evalUnOp .not a_buffer)).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_fn [a_buffer, a_n, a_flags] h = (.int 0))) ∧
    (((evalUnOp .not a_buffer)).truthy = false → ((evalBinOp .lt (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_fn [a_buffer, a_n, a_flags] h = (.int 0))) ∧
    (((evalUnOp .not a_buffer)).truthy = false → ((evalBinOp .lt (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_fn [a_buffer, a_n, a_flags] h = (defaultCEnv "_PyLong_FromByteArray" [a_buffer, a_n, a_flags, (.int 0)] (defaultCEnv "_resolve_endianness" [(evalUnOp .addr a_flags)] h).2).1))

theorem c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_thm : c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_spec := by unfold c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_spec c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_fn; c_wp

/-- Mirror of `Objects/longobject.c:2503-2514` (`_PyLong_Format`). -/
def c_Objects_longobject_c__PyLong_Format_L2503_fn : CFunc :=
  { name := "_PyLong_Format"
    pyFile := "Objects/longobject.c"
    lineStart := 2503
    lineEnd := 2514
    params := ["obj", "base"]
    body := (.seq (.ifElse (.binop .eq (.var "base") (.int 10)) (.callAssign "err" "long_to_decimal_string_internal" [(.var "obj"), (.unop .addr (.var "str")), (.int 0), (.int 0), (.int 0)]) (.callAssign "err" "long_format_binary" [(.var "obj"), (.var "base"), (.int 1), (.unop .addr (.var "str")), (.int 0), (.int 0), (.int 0)])) (.seq (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.var "str")))) }

def c_Objects_longobject_c__PyLong_Format_L2503_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_base : CVal),
    (((evalBinOp .eq a_base (.int 10))).truthy = true → ((evalBinOp .eq (defaultCEnv "long_to_decimal_string_internal" [a_obj, (evalUnOp .addr .null), (.int 0), (.int 0), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_Format_L2503_fn [a_obj, a_base] h = (.int 0))) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = true → ((evalBinOp .eq (defaultCEnv "long_to_decimal_string_internal" [a_obj, (evalUnOp .addr .null), (.int 0), (.int 0), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_Format_L2503_fn [a_obj, a_base] h = .null)) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = false → ((evalBinOp .eq (defaultCEnv "long_format_binary" [a_obj, a_base, (.int 1), (evalUnOp .addr .null), (.int 0), (.int 0), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_Format_L2503_fn [a_obj, a_base] h = (.int 0))) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = false → ((evalBinOp .eq (defaultCEnv "long_format_binary" [a_obj, a_base, (.int 1), (evalUnOp .addr .null), (.int 0), (.int 0), (.int 0)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_Format_L2503_fn [a_obj, a_base] h = .null))

theorem c_Objects_longobject_c__PyLong_Format_L2503_thm : c_Objects_longobject_c__PyLong_Format_L2503_spec := by unfold c_Objects_longobject_c__PyLong_Format_L2503_spec c_Objects_longobject_c__PyLong_Format_L2503_fn; c_wp

/-- Mirror of `Objects/longobject.c:2517-2527` (`_PyLong_FormatWriter`). -/
def c_Objects_longobject_c__PyLong_FormatWriter_L2517_fn : CFunc :=
  { name := "_PyLong_FormatWriter"
    pyFile := "Objects/longobject.c"
    lineStart := 2517
    lineEnd := 2527
    params := ["writer", "obj", "base", "alternate"]
    body := (.ifElse (.binop .eq (.var "base") (.int 10)) (.ret (.call "long_to_decimal_string_internal" [(.var "obj"), (.int 0), (.var "writer"), (.int 0), (.int 0)])) (.ret (.call "long_format_binary" [(.var "obj"), (.var "base"), (.var "alternate"), (.int 0), (.var "writer"), (.int 0), (.int 0)]))) }

def c_Objects_longobject_c__PyLong_FormatWriter_L2517_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_obj : CVal) (a_base : CVal) (a_alternate : CVal),
    (((evalBinOp .eq a_base (.int 10))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_FormatWriter_L2517_fn [a_writer, a_obj, a_base, a_alternate] h = (defaultCEnv "long_to_decimal_string_internal" [a_obj, (.int 0), a_writer, (.int 0), (.int 0)] h).1)) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_FormatWriter_L2517_fn [a_writer, a_obj, a_base, a_alternate] h = (defaultCEnv "long_format_binary" [a_obj, a_base, a_alternate, (.int 0), a_writer, (.int 0), (.int 0)] h).1))

theorem c_Objects_longobject_c__PyLong_FormatWriter_L2517_thm : c_Objects_longobject_c__PyLong_FormatWriter_L2517_spec := by unfold c_Objects_longobject_c__PyLong_FormatWriter_L2517_spec c_Objects_longobject_c__PyLong_FormatWriter_L2517_fn; c_wp

/-- Mirror of `Objects/longobject.c:2530-2547` (`_PyLong_FormatBytesWriter`). -/
def c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_fn : CFunc :=
  { name := "_PyLong_FormatBytesWriter"
    pyFile := "Objects/longobject.c"
    lineStart := 2530
    lineEnd := 2547
    params := ["writer", "str", "obj", "base", "alternate"]
    body := (.seq (.assignLocal "str2" (.var "str")) (.seq (.ifElse (.binop .eq (.var "base") (.int 10)) (.callAssign "res" "long_to_decimal_string_internal" [(.var "obj"), (.int 0), (.int 0), (.var "writer"), (.unop .addr (.var "str2"))]) (.callAssign "res" "long_format_binary" [(.var "obj"), (.var "base"), (.var "alternate"), (.int 0), (.int 0), (.var "writer"), (.unop .addr (.var "str2"))])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "str2")))))) }

def c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_str : CVal) (a_obj : CVal) (a_base : CVal) (a_alternate : CVal),
    (((evalBinOp .eq a_base (.int 10))).truthy = true → ((evalBinOp .lt (defaultCEnv "long_to_decimal_string_internal" [a_obj, (.int 0), (.int 0), a_writer, (evalUnOp .addr a_str)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_fn [a_writer, a_str, a_obj, a_base, a_alternate] h = (.int 0))) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = true → ((evalBinOp .lt (defaultCEnv "long_to_decimal_string_internal" [a_obj, (.int 0), (.int 0), a_writer, (evalUnOp .addr a_str)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_fn [a_writer, a_str, a_obj, a_base, a_alternate] h = a_str)) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = false → ((evalBinOp .lt (defaultCEnv "long_format_binary" [a_obj, a_base, a_alternate, (.int 0), (.int 0), a_writer, (evalUnOp .addr a_str)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_fn [a_writer, a_str, a_obj, a_base, a_alternate] h = (.int 0))) ∧
    (((evalBinOp .eq a_base (.int 10))).truthy = false → ((evalBinOp .lt (defaultCEnv "long_format_binary" [a_obj, a_base, a_alternate, (.int 0), (.int 0), a_writer, (evalUnOp .addr a_str)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_fn [a_writer, a_str, a_obj, a_base, a_alternate] h = a_str))

theorem c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_thm : c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_spec := by unfold c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_spec c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_fn; c_wp

/-- Mirror of `Objects/longobject.c:5735-5743` (`long_long`). -/
def c_Objects_longobject_c_long_long_L5735_fn : CFunc :=
  { name := "long_long"
    pyFile := "Objects/longobject.c"
    lineStart := 5735
    lineEnd := 5743
    params := ["v"]
    body := (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.call "_Py_NewRef" [(.var "v")])) (.ret (.call "_PyLong_Copy" [(.var "v")]))) }

def c_Objects_longobject_c_long_long_L5735_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Objects_longobject_c_long_long_L5735_fn [a_v] h = (defaultCEnv "_Py_NewRef" [a_v] (defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr .null)] h).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Objects_longobject_c_long_long_L5735_fn [a_v] h = (defaultCEnv "_PyLong_Copy" [a_v] (defaultCEnv "_Py_IS_TYPE_impl" [a_v, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_longobject_c_long_long_L5735_thm : c_Objects_longobject_c_long_long_L5735_spec := by unfold c_Objects_longobject_c_long_long_L5735_spec c_Objects_longobject_c_long_long_L5735_fn; c_wp

/-- Mirror of `Objects/longobject.c:5954-5961` (`long_float`). -/
def c_Objects_longobject_c_long_float_L5954_fn : CFunc :=
  { name := "long_float"
    pyFile := "Objects/longobject.c"
    lineStart := 5954
    lineEnd := 5961
    params := ["v"]
    body := (.seq (.callAssign "result" "PyLong_AsDouble" [(.var "v")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "result") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyFloat_FromDouble" [(.var "result")])))) }

def c_Objects_longobject_c_long_float_L5954_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsDouble" [a_v] h).1 (evalUnOp .neg (.opaque "float_1" []))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsDouble" [a_v] h).2).1)).truthy = true → (callCFuncRet c_Objects_longobject_c_long_float_L5954_fn [a_v] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsDouble" [a_v] h).1 (evalUnOp .neg (.opaque "float_1" []))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsDouble" [a_v] h).2).1)).truthy = false → (callCFuncRet c_Objects_longobject_c_long_float_L5954_fn [a_v] h = (defaultCEnv "PyFloat_FromDouble" [(defaultCEnv "PyLong_AsDouble" [a_v] h).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsDouble" [a_v] h).2).2).1))

theorem c_Objects_longobject_c_long_float_L5954_thm : c_Objects_longobject_c_long_float_L5954_spec := by unfold c_Objects_longobject_c_long_float_L5954_spec c_Objects_longobject_c_long_float_L5954_fn; c_wp

/-- Mirror of `Objects/longobject.c:6066-6070` (`int___getnewargs___impl`). -/
def c_Objects_longobject_c_int___getnewargs___impl_L6066_fn : CFunc :=
  { name := "int___getnewargs___impl"
    pyFile := "Objects/longobject.c"
    lineStart := 6066
    lineEnd := 6070
    params := ["self"]
    body := (.ret (.call "Py_BuildValue" [(.str "(N)"), (.call "_PyLong_Copy" [(.var "self")])])) }

def c_Objects_longobject_c_int___getnewargs___impl_L6066_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_longobject_c_int___getnewargs___impl_L6066_fn [a_self] h = (defaultCEnv "Py_BuildValue" [(.str "(N)"), (defaultCEnv "_PyLong_Copy" [a_self] h).1] (defaultCEnv "_PyLong_Copy" [a_self] h).2).1

theorem c_Objects_longobject_c_int___getnewargs___impl_L6066_thm : c_Objects_longobject_c_int___getnewargs___impl_L6066_spec := by unfold c_Objects_longobject_c_int___getnewargs___impl_L6066_spec c_Objects_longobject_c_int___getnewargs___impl_L6066_fn; c_wp

/-- Mirror of `Objects/longobject.c:6073-6076` (`long_get0`). -/
def c_Objects_longobject_c_long_get0_L6073_fn : CFunc :=
  { name := "long_get0"
    pyFile := "Objects/longobject.c"
    lineStart := 6073
    lineEnd := 6076
    params := ["_unused_self", "_unused_context"]
    body := (.ret (.call "PyLong_FromLong" [(.int 0)])) }

def c_Objects_longobject_c_long_get0_L6073_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_context : CVal),
    callCFuncRet c_Objects_longobject_c_long_get0_L6073_fn [a__unused_self, a__unused_context] h = (defaultCEnv "PyLong_FromLong" [(.int 0)] h).1

theorem c_Objects_longobject_c_long_get0_L6073_thm : c_Objects_longobject_c_long_get0_L6073_spec := by unfold c_Objects_longobject_c_long_get0_L6073_spec c_Objects_longobject_c_long_get0_L6073_fn; c_wp

/-- Mirror of `Objects/longobject.c:6079-6082` (`long_get1`). -/
def c_Objects_longobject_c_long_get1_L6079_fn : CFunc :=
  { name := "long_get1"
    pyFile := "Objects/longobject.c"
    lineStart := 6079
    lineEnd := 6082
    params := ["_unused_self", "_unused_ignored"]
    body := (.ret (.call "PyLong_FromLong" [(.int 1)])) }

def c_Objects_longobject_c_long_get1_L6079_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_longobject_c_long_get1_L6079_fn [a__unused_self, a__unused_ignored] h = (defaultCEnv "PyLong_FromLong" [(.int 1)] h).1

theorem c_Objects_longobject_c_long_get1_L6079_thm : c_Objects_longobject_c_long_get1_L6079_spec := by unfold c_Objects_longobject_c_long_get1_L6079_spec c_Objects_longobject_c_long_get1_L6079_fn; c_wp

/-- Mirror of `Objects/longobject.c:6094-6110` (`int___format___impl`). -/
def c_Objects_longobject_c_int___format___impl_L6094_fn : CFunc :=
  { name := "int___format___impl"
    pyFile := "Objects/longobject.c"
    lineStart := 6094
    lineEnd := 6110
    params := ["self", "format_spec"]
    body := (.seq (.exprStmt (.call "_PyUnicodeWriter_Init" [(.unop .addr (.var "writer"))])) (.seq (.callAssign "ret" "_PyLong_FormatAdvancedWriter" [(.unop .addr (.var "writer")), (.var "self"), (.var "format_spec"), (.int 0), (.call "PyUnicode_GET_LENGTH" [(.var "format_spec")])]) (.seq (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "_PyUnicodeWriter_Dealloc" [(.unop .addr (.var "writer"))])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicodeWriter_Finish" [(.unop .addr (.var "writer"))]))))) }

def c_Objects_longobject_c_int___format___impl_L6094_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_format_spec : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyLong_FormatAdvancedWriter" [(evalUnOp .addr .null), a_self, a_format_spec, (.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_longobject_c_int___format___impl_L6094_fn [a_self, a_format_spec] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyLong_FormatAdvancedWriter" [(evalUnOp .addr .null), a_self, a_format_spec, (.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_longobject_c_int___format___impl_L6094_fn [a_self, a_format_spec] h = (defaultCEnv "_PyUnicodeWriter_Finish" [(evalUnOp .addr .null)] (defaultCEnv "_PyLong_FormatAdvancedWriter" [(evalUnOp .addr .null), a_self, a_format_spec, (.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Objects_longobject_c_int___format___impl_L6094_thm : c_Objects_longobject_c_int___format___impl_L6094_spec := by unfold c_Objects_longobject_c_int___format___impl_L6094_spec c_Objects_longobject_c_int___format___impl_L6094_fn; c_wp

/-- Mirror of `Objects/longobject.c:6361-6369` (`int_as_integer_ratio_impl`). -/
def c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_fn : CFunc :=
  { name := "int_as_integer_ratio_impl"
    pyFile := "Objects/longobject.c"
    lineStart := 6361
    lineEnd := 6369
    params := ["self"]
    body := (.seq (.callAssign "numerator" "long_long" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "numerator") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyTuple_FromPairSteal" [(.var "numerator"), (.call "_PyLong_GetOne" [])])))) }

def c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "long_long" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "long_long" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_fn [a_self] h = (defaultCEnv "_PyTuple_FromPairSteal" [(defaultCEnv "long_long" [a_self] h).1, (defaultCEnv "_PyLong_GetOne" [] (defaultCEnv "long_long" [a_self] h).2).1] (defaultCEnv "_PyLong_GetOne" [] (defaultCEnv "long_long" [a_self] h).2).2).1))

theorem c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_thm : c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_spec := by unfold c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_spec c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_fn; c_wp

/-- Mirror of `Objects/longobject.c:6507-6510` (`long_long_meth`). -/
def c_Objects_longobject_c_long_long_meth_L6507_fn : CFunc :=
  { name := "long_long_meth"
    pyFile := "Objects/longobject.c"
    lineStart := 6507
    lineEnd := 6510
    params := ["self", "_unused_ignored"]
    body := (.ret (.call "long_long" [(.var "self")])) }

def c_Objects_longobject_c_long_long_meth_L6507_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_longobject_c_long_long_meth_L6507_fn [a_self, a__unused_ignored] h = (defaultCEnv "long_long" [a_self] h).1

theorem c_Objects_longobject_c_long_long_meth_L6507_thm : c_Objects_longobject_c_long_long_meth_L6507_spec := by unfold c_Objects_longobject_c_long_long_meth_L6507_spec c_Objects_longobject_c_long_long_meth_L6507_fn; c_wp

/-- Mirror of `Objects/longobject.c:6513-6516` (`long_long_getter`). -/
def c_Objects_longobject_c_long_long_getter_L6513_fn : CFunc :=
  { name := "long_long_getter"
    pyFile := "Objects/longobject.c"
    lineStart := 6513
    lineEnd := 6516
    params := ["self", "_unused_ignored"]
    body := (.ret (.call "long_long" [(.var "self")])) }

def c_Objects_longobject_c_long_long_getter_L6513_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_longobject_c_long_long_getter_L6513_fn [a_self, a__unused_ignored] h = (defaultCEnv "long_long" [a_self] h).1

theorem c_Objects_longobject_c_long_long_getter_L6513_thm : c_Objects_longobject_c_long_long_getter_L6513_spec := by unfold c_Objects_longobject_c_long_long_getter_L6513_spec c_Objects_longobject_c_long_long_getter_L6513_fn; c_wp

/-- Mirror of `Objects/longobject.c:6526-6530` (`int_is_integer_impl`). -/
def c_Objects_longobject_c_int_is_integer_impl_L6526_fn : CFunc :=
  { name := "int_is_integer_impl"
    pyFile := "Objects/longobject.c"
    lineStart := 6526
    lineEnd := 6530
    params := ["self"]
    body := (.ret (.unop .addr (.bool true))) }

def c_Objects_longobject_c_int_is_integer_impl_L6526_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_longobject_c_int_is_integer_impl_L6526_fn [a_self] h = (evalUnOp .addr (.bool true))

theorem c_Objects_longobject_c_int_is_integer_impl_L6526_thm : c_Objects_longobject_c_int_is_integer_impl_L6526_spec := by unfold c_Objects_longobject_c_int_is_integer_impl_L6526_spec c_Objects_longobject_c_int_is_integer_impl_L6526_fn; c_wp

/-- Mirror of `Objects/longobject.c:6776-6778` (`PyUnstable_Long_IsCompact`). -/
def c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_fn : CFunc :=
  { name := "PyUnstable_Long_IsCompact"
    pyFile := "Objects/longobject.c"
    lineStart := 6776
    lineEnd := 6778
    params := ["op"]
    body := (.ret (.call "_PyLong_IsCompact" [(.var "op")])) }

def c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_fn [a_op] h = (defaultCEnv "_PyLong_IsCompact" [a_op] h).1

theorem c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_thm : c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_spec := by unfold c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_spec c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_fn; c_wp

/-- Mirror of `Objects/longobject.c:6783-6785` (`PyUnstable_Long_CompactValue`). -/
def c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_fn : CFunc :=
  { name := "PyUnstable_Long_CompactValue"
    pyFile := "Objects/longobject.c"
    lineStart := 6783
    lineEnd := 6785
    params := ["op"]
    body := (.ret (.call "_PyLong_CompactValue" [(.var "op")])) }

def c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_fn [a_op] h = (defaultCEnv "_PyLong_CompactValue" [a_op] h).1

theorem c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_thm : c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_spec := by unfold c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_spec c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_fn; c_wp

/-- Mirror of `Objects/longobject.c:6876-6879` (`PyLong_GetNativeLayout`). -/
def c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_fn : CFunc :=
  { name := "PyLong_GetNativeLayout"
    pyFile := "Objects/longobject.c"
    lineStart := 6876
    lineEnd := 6879
    params := []
    body := (.ret (.unop .addr (.var "PyLong_LAYOUT"))) }

def c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_fn [] h = (evalUnOp .addr .null)

theorem c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_thm : c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_spec := by unfold c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_spec c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:477-488` (`weakref___init__`). -/
def c_Objects_weakrefobject_c_weakref___init___L477_fn : CFunc :=
  { name := "weakref___init__"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 477
    lineEnd := 488
    params := ["self", "args", "kwargs"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "ref"), (.var "kwargs")]))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.call "parse_weakref_init_args" [(.str "__init__"), (.var "args"), (.var "kwargs"), (.unop .addr (.var "tmp")), (.unop .addr (.var "tmp"))]) (.ret (.int 0)) (.ret (.unop .neg (.int 1))))) }

def c_Objects_weakrefobject_c_weakref___init___L477_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "ref"), a_kwargs] h).1))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref___init___L477_fn [a_self, a_args, a_kwargs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "ref"), a_kwargs] h).1))).truthy = false → ((defaultCEnv "parse_weakref_init_args" [(.str "__init__"), a_args, a_kwargs, (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "ref"), a_kwargs] h).2).1).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_weakref___init___L477_fn [a_self, a_args, a_kwargs] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwargs (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "ref"), a_kwargs] h).1))).truthy = false → ((defaultCEnv "parse_weakref_init_args" [(.str "__init__"), a_args, a_kwargs, (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "ref"), a_kwargs] h).2).1).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_weakref___init___L477_fn [a_self, a_args, a_kwargs] h = (evalUnOp .neg (.int 1))))

theorem c_Objects_weakrefobject_c_weakref___init___L477_thm : c_Objects_weakrefobject_c_weakref___init___L477_spec := by unfold c_Objects_weakrefobject_c_weakref___init___L477_spec c_Objects_weakrefobject_c_weakref___init___L477_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:528-536` (`proxy_check_ref`). -/
def c_Objects_weakrefobject_c_proxy_check_ref_L528_fn : CFunc :=
  { name := "proxy_check_ref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 528
    lineEnd := 536
    params := ["obj"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ReferenceError"), (.str "weakly-referenced object no longer exists")])) (.ret (.int 0))) .nop) (.ret (.int 1))) }

def c_Objects_weakrefobject_c_proxy_check_ref_L528_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (((evalBinOp .eq a_obj (.int 0))).truthy = true → ((callCFuncHeap c_Objects_weakrefobject_c_proxy_check_ref_L528_fn [a_obj] h).exc.isSome = true ∧ callCFuncRet c_Objects_weakrefobject_c_proxy_check_ref_L528_fn [a_obj] h = (.int 0))) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_check_ref_L528_fn [a_obj] h = (.int 1)))

theorem c_Objects_weakrefobject_c_proxy_check_ref_L528_thm : c_Objects_weakrefobject_c_proxy_check_ref_L528_spec := by unfold c_Objects_weakrefobject_c_proxy_check_ref_L528_spec c_Objects_weakrefobject_c_proxy_check_ref_L528_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:629-645` (`proxy_repr`). -/
def c_Objects_weakrefobject_c_proxy_repr_L629_fn : CFunc :=
  { name := "proxy_repr"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 629
    lineEnd := 645
    params := ["proxy"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.seq (.callAssign "repr" "PyUnicode_FromFormat" [(.str "<weakproxy at %p; to '%T' at %p>"), (.var "proxy"), (.var "obj"), (.var "obj")]) (.exprStmt (.call "Py_DECREF" [(.var "obj")]))) (.callAssign "repr" "PyUnicode_FromFormat" [(.str "<weakproxy at %p; dead>"), (.var "proxy")])) (.ret (.var "repr")))) }

def c_Objects_weakrefobject_c_proxy_repr_L629_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal),
    (((evalBinOp .ne (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_repr_L629_fn [a_proxy] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<weakproxy at %p; to '%T' at %p>"), a_proxy, (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1, (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_repr_L629_fn [a_proxy] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<weakproxy at %p; dead>"), a_proxy] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1))

theorem c_Objects_weakrefobject_c_proxy_repr_L629_thm : c_Objects_weakrefobject_c_proxy_repr_L629_spec := by unfold c_Objects_weakrefobject_c_proxy_repr_L629_spec c_Objects_weakrefobject_c_proxy_repr_L629_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:649-658` (`proxy_setattr`). -/
def c_Objects_weakrefobject_c_proxy_setattr_L649_fn : CFunc :=
  { name := "proxy_setattr"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 649
    lineEnd := 658
    params := ["proxy", "name", "value"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "obj")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyObject_SetAttr" [(.var "obj"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res")))))) }

def c_Objects_weakrefobject_c_proxy_setattr_L649_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal) (a_name : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_setattr_L649_fn [a_proxy, a_name, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_setattr_L649_fn [a_proxy, a_name, a_value] h = (defaultCEnv "PyObject_SetAttr" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1, a_name, a_value] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_setattr_L649_thm : c_Objects_weakrefobject_c_proxy_setattr_L649_spec := by unfold c_Objects_weakrefobject_c_proxy_setattr_L649_spec c_Objects_weakrefobject_c_proxy_setattr_L649_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:661-673` (`proxy_richcompare`). -/
def c_Objects_weakrefobject_c_proxy_richcompare_L661_fn : CFunc :=
  { name := "proxy_richcompare"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 661
    lineEnd := 673
    params := ["proxy", "v", "op"]
    body := (.seq (.callAssign "proxy" "proxy_unwrap" [(.var "proxy")]) (.seq (.ifElse (.binop .eq (.var "proxy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "v" "proxy_unwrap" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "proxy")])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "PyObject_RichCompare" [(.var "proxy"), (.var "v"), (.var "op")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "proxy")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.ret (.var "res"))))))))) }

def c_Objects_weakrefobject_c_proxy_richcompare_L661_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal) (a_v : CVal) (a_op : CVal),
    (((evalBinOp .eq (defaultCEnv "proxy_unwrap" [a_proxy] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_richcompare_L661_fn [a_proxy, a_v, a_op] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "proxy_unwrap" [a_proxy] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "proxy_unwrap" [a_v] (defaultCEnv "proxy_unwrap" [a_proxy] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_richcompare_L661_fn [a_proxy, a_v, a_op] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "proxy_unwrap" [a_proxy] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "proxy_unwrap" [a_v] (defaultCEnv "proxy_unwrap" [a_proxy] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_richcompare_L661_fn [a_proxy, a_v, a_op] h = (defaultCEnv "PyObject_RichCompare" [(defaultCEnv "proxy_unwrap" [a_proxy] h).1, (defaultCEnv "proxy_unwrap" [a_v] (defaultCEnv "proxy_unwrap" [a_proxy] h).2).1, a_op] (defaultCEnv "proxy_unwrap" [a_v] (defaultCEnv "proxy_unwrap" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_richcompare_L661_thm : c_Objects_weakrefobject_c_proxy_richcompare_L661_spec := by unfold c_Objects_weakrefobject_c_proxy_richcompare_L661_spec c_Objects_weakrefobject_c_proxy_richcompare_L661_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:712-721` (`proxy_bool`). -/
def c_Objects_weakrefobject_c_proxy_bool_L712_fn : CFunc :=
  { name := "proxy_bool"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 712
    lineEnd := 721
    params := ["proxy"]
    body := (.seq (.callAssign "o" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "o")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyObject_IsTrue" [(.var "o")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "o")])) (.ret (.var "res")))))) }

def c_Objects_weakrefobject_c_proxy_bool_L712_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal),
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_bool_L712_fn [a_proxy] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_bool_L712_fn [a_proxy] h = (defaultCEnv "PyObject_IsTrue" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_bool_L712_thm : c_Objects_weakrefobject_c_proxy_bool_L712_spec := by unfold c_Objects_weakrefobject_c_proxy_bool_L712_spec c_Objects_weakrefobject_c_proxy_bool_L712_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:734-743` (`proxy_contains`). -/
def c_Objects_weakrefobject_c_proxy_contains_L734_fn : CFunc :=
  { name := "proxy_contains"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 734
    lineEnd := 743
    params := ["proxy", "value"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "obj")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PySequence_Contains" [(.var "obj"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res")))))) }

def c_Objects_weakrefobject_c_proxy_contains_L734_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_contains_L734_fn [a_proxy, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_contains_L734_fn [a_proxy, a_value] h = (defaultCEnv "PySequence_Contains" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1, a_value] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_contains_L734_thm : c_Objects_weakrefobject_c_proxy_contains_L734_spec := by unfold c_Objects_weakrefobject_c_proxy_contains_L734_spec c_Objects_weakrefobject_c_proxy_contains_L734_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:748-757` (`proxy_length`). -/
def c_Objects_weakrefobject_c_proxy_length_L748_fn : CFunc :=
  { name := "proxy_length"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 748
    lineEnd := 757
    params := ["proxy"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "obj")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyObject_Size" [(.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res")))))) }

def c_Objects_weakrefobject_c_proxy_length_L748_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal),
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_length_L748_fn [a_proxy] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_length_L748_fn [a_proxy] h = (defaultCEnv "PyObject_Size" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_length_L748_thm : c_Objects_weakrefobject_c_proxy_length_L748_spec := by unfold c_Objects_weakrefobject_c_proxy_length_L748_spec c_Objects_weakrefobject_c_proxy_length_L748_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:762-776` (`proxy_setitem`). -/
def c_Objects_weakrefobject_c_proxy_setitem_L762_fn : CFunc :=
  { name := "proxy_setitem"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 762
    lineEnd := 776
    params := ["proxy", "key", "value"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "obj")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.callAssign "res" "PyObject_DelItem" [(.var "obj"), (.var "key")]) (.callAssign "res" "PyObject_SetItem" [(.var "obj"), (.var "key"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res")))))) }

def c_Objects_weakrefobject_c_proxy_setitem_L762_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal) (a_key : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_setitem_L762_fn [a_proxy, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → ((evalBinOp .eq a_value (.int 0))).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_setitem_L762_fn [a_proxy, a_key, a_value] h = (defaultCEnv "PyObject_DelItem" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1, a_key] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → ((evalBinOp .eq a_value (.int 0))).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_setitem_L762_fn [a_proxy, a_key, a_value] h = (defaultCEnv "PyObject_SetItem" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1, a_key, a_value] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_setitem_L762_thm : c_Objects_weakrefobject_c_proxy_setitem_L762_spec := by unfold c_Objects_weakrefobject_c_proxy_setitem_L762_spec c_Objects_weakrefobject_c_proxy_setitem_L762_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:781-790` (`proxy_iter`). -/
def c_Objects_weakrefobject_c_proxy_iter_L781_fn : CFunc :=
  { name := "proxy_iter"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 781
    lineEnd := 790
    params := ["proxy"]
    body := (.seq (.callAssign "obj" "_PyWeakref_GET_REF" [(.var "proxy")]) (.seq (.ifElse (.unop .not (.call "proxy_check_ref" [(.var "obj")])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_GetIter" [(.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res")))))) }

def c_Objects_weakrefobject_c_proxy_iter_L781_spec : Prop :=
  ∀ (h : CHeap) (a_proxy : CVal),
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_proxy_iter_L781_fn [a_proxy] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).1)).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_proxy_iter_L781_fn [a_proxy] h = (defaultCEnv "PyObject_GetIter" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "proxy_check_ref" [(defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).1] (defaultCEnv "_PyWeakref_GET_REF" [a_proxy] h).2).2).1))

theorem c_Objects_weakrefobject_c_proxy_iter_L781_thm : c_Objects_weakrefobject_c_proxy_iter_L781_spec := by unfold c_Objects_weakrefobject_c_proxy_iter_L781_spec c_Objects_weakrefobject_c_proxy_iter_L781_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:948-952` (`PyWeakref_NewRef`). -/
def c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_fn : CFunc :=
  { name := "PyWeakref_NewRef"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 948
    lineEnd := 952
    params := ["ob", "callback"]
    body := (.ret (.call "get_or_create_weakref" [(.unop .addr (.var "_PyWeakref_RefType")), (.var "ob"), (.var "callback")])) }

def c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_spec : Prop :=
  ∀ (h : CHeap) (a_ob : CVal) (a_callback : CVal),
    callCFuncRet c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_fn [a_ob, a_callback] h = (defaultCEnv "get_or_create_weakref" [(evalUnOp .addr .null), a_ob, a_callback] h).1

theorem c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_thm : c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_spec := by unfold c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_spec c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:955-962` (`PyWeakref_NewProxy`). -/
def c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_fn : CFunc :=
  { name := "PyWeakref_NewProxy"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 955
    lineEnd := 962
    params := ["ob", "callback"]
    body := (.seq (.assignLocal "type" (.unop .addr (.var "_PyWeakref_ProxyType"))) (.seq (.ifElse (.call "PyCallable_Check" [(.var "ob")]) (.assignLocal "type" (.unop .addr (.var "_PyWeakref_CallableProxyType"))) .nop) (.ret (.call "get_or_create_weakref" [(.var "type"), (.var "ob"), (.var "callback")])))) }

def c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_spec : Prop :=
  ∀ (h : CHeap) (a_ob : CVal) (a_callback : CVal),
    (((defaultCEnv "PyCallable_Check" [a_ob] h).1).truthy = true → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_fn [a_ob, a_callback] h = (defaultCEnv "get_or_create_weakref" [(evalUnOp .addr .null), a_ob, a_callback] (defaultCEnv "PyCallable_Check" [a_ob] h).2).1)) ∧
    (((defaultCEnv "PyCallable_Check" [a_ob] h).1).truthy = false → (callCFuncRet c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_fn [a_ob, a_callback] h = (defaultCEnv "get_or_create_weakref" [(evalUnOp .addr .null), a_ob, a_callback] (defaultCEnv "PyCallable_Check" [a_ob] h).2).1))

theorem c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_thm : c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_spec := by unfold c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_spec c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_fn; c_wp

/-- Mirror of `Objects/weakrefobject.c:107-118` (`clear_weakref`). -/
def c_Objects_weakrefobject_c_clear_weakref_L107_fn : CFunc :=
  { name := "clear_weakref"
    pyFile := "Objects/weakrefobject.c"
    lineStart := 107
    lineEnd := 118
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "callback" (.int 0)) (.seq (.exprStmt (.call "clear_weakref_lock_held" [(.var "self"), (.unop .addr (.var "callback"))])) (.exprStmt (.call "Py_XDECREF" [(.var "callback")]))))) }

def c_Objects_weakrefobject_c_clear_weakref_L107_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (callCFuncHeap c_Objects_weakrefobject_c_clear_weakref_L107_fn [a_op] h).fields = ((defaultCEnv "Py_XDECREF" [(.int 0)] (defaultCEnv "clear_weakref_lock_held" [a_op, (evalUnOp .addr (.int 0))] h).2).2).fields ∧
    (callCFuncHeap c_Objects_weakrefobject_c_clear_weakref_L107_fn [a_op] h).exc = ((defaultCEnv "Py_XDECREF" [(.int 0)] (defaultCEnv "clear_weakref_lock_held" [a_op, (evalUnOp .addr (.int 0))] h).2).2).exc

theorem c_Objects_weakrefobject_c_clear_weakref_L107_thm : c_Objects_weakrefobject_c_clear_weakref_L107_spec := by unfold c_Objects_weakrefobject_c_clear_weakref_L107_spec c_Objects_weakrefobject_c_clear_weakref_L107_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-longobject-c-get-small-int-L61"
    pyFile := "Objects/longobject.c"
    pyFns := ["get_small_int"]
    statement := "get_small_int satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:61-65"
    status := .proven
    prop := ``c_Objects_longobject_c_get_small_int_L61_spec
    thm := some ``c_Objects_longobject_c_get_small_int_L61_thm },
  { id := "c-wp-Objects-longobject-c-maybe-small-long-L68"
    pyFile := "Objects/longobject.c"
    pyFns := ["maybe_small_long"]
    statement := "maybe_small_long satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:68-78"
    status := .proven
    prop := ``c_Objects_longobject_c_maybe_small_long_L68_spec
    thm := some ``c_Objects_longobject_c_maybe_small_long_L68_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-New-L200"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_New"]
    statement := "_PyLong_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:200-203"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_New_L200_spec
    thm := some ``c_Objects_longobject_c__PyLong_New_L200_thm },
  { id := "c-wp-Objects-longobject-c-bit-length-digit-L966"
    pyFile := "Objects/longobject.c"
    pyFns := ["bit_length_digit"]
    statement := "bit_length_digit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:966-973"
    status := .proven
    prop := ``c_Objects_longobject_c_bit_length_digit_L966_spec
    thm := some ``c_Objects_longobject_c_bit_length_digit_L966_thm },
  { id := "c-wp-Objects-longobject-c-resolve-endianness-L1270"
    pyFile := "Objects/longobject.c"
    pyFns := ["_resolve_endianness"]
    statement := "_resolve_endianness satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:1270-1279"
    status := .proven
    prop := ``c_Objects_longobject_c__resolve_endianness_L1270_spec
    thm := some ``c_Objects_longobject_c__resolve_endianness_L1270_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-FromUnsignedNativeBytes-L1489"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_FromUnsignedNativeBytes"]
    statement := "PyLong_FromUnsignedNativeBytes satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:1489-1502"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_spec
    thm := some ``c_Objects_longobject_c_PyLong_FromUnsignedNativeBytes_L1489_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-Format-L2503"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_Format"]
    statement := "_PyLong_Format satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/longobject.c:2503-2514"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_Format_L2503_spec
    thm := some ``c_Objects_longobject_c__PyLong_Format_L2503_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-FormatWriter-L2517"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_FormatWriter"]
    statement := "_PyLong_FormatWriter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:2517-2527"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_FormatWriter_L2517_spec
    thm := some ``c_Objects_longobject_c__PyLong_FormatWriter_L2517_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-FormatBytesWriter-L2530"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_FormatBytesWriter"]
    statement := "_PyLong_FormatBytesWriter satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/longobject.c:2530-2547"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_spec
    thm := some ``c_Objects_longobject_c__PyLong_FormatBytesWriter_L2530_thm },
  { id := "c-wp-Objects-longobject-c-long-long-L5735"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_long"]
    statement := "long_long satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:5735-5743"
    status := .proven
    prop := ``c_Objects_longobject_c_long_long_L5735_spec
    thm := some ``c_Objects_longobject_c_long_long_L5735_thm },
  { id := "c-wp-Objects-longobject-c-long-float-L5954"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_float"]
    statement := "long_float satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:5954-5961"
    status := .proven
    prop := ``c_Objects_longobject_c_long_float_L5954_spec
    thm := some ``c_Objects_longobject_c_long_float_L5954_thm },
  { id := "c-wp-Objects-longobject-c-int-getnewargs-impl-L6066"
    pyFile := "Objects/longobject.c"
    pyFns := ["int___getnewargs___impl"]
    statement := "int___getnewargs___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6066-6070"
    status := .proven
    prop := ``c_Objects_longobject_c_int___getnewargs___impl_L6066_spec
    thm := some ``c_Objects_longobject_c_int___getnewargs___impl_L6066_thm },
  { id := "c-wp-Objects-longobject-c-long-get0-L6073"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_get0"]
    statement := "long_get0 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6073-6076"
    status := .proven
    prop := ``c_Objects_longobject_c_long_get0_L6073_spec
    thm := some ``c_Objects_longobject_c_long_get0_L6073_thm },
  { id := "c-wp-Objects-longobject-c-long-get1-L6079"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_get1"]
    statement := "long_get1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6079-6082"
    status := .proven
    prop := ``c_Objects_longobject_c_long_get1_L6079_spec
    thm := some ``c_Objects_longobject_c_long_get1_L6079_thm },
  { id := "c-wp-Objects-longobject-c-int-format-impl-L6094"
    pyFile := "Objects/longobject.c"
    pyFns := ["int___format___impl"]
    statement := "int___format___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:6094-6110"
    status := .proven
    prop := ``c_Objects_longobject_c_int___format___impl_L6094_spec
    thm := some ``c_Objects_longobject_c_int___format___impl_L6094_thm },
  { id := "c-wp-Objects-longobject-c-int-as-integer-ratio-impl-L6361"
    pyFile := "Objects/longobject.c"
    pyFns := ["int_as_integer_ratio_impl"]
    statement := "int_as_integer_ratio_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:6361-6369"
    status := .proven
    prop := ``c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_spec
    thm := some ``c_Objects_longobject_c_int_as_integer_ratio_impl_L6361_thm },
  { id := "c-wp-Objects-longobject-c-long-long-meth-L6507"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_long_meth"]
    statement := "long_long_meth satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6507-6510"
    status := .proven
    prop := ``c_Objects_longobject_c_long_long_meth_L6507_spec
    thm := some ``c_Objects_longobject_c_long_long_meth_L6507_thm },
  { id := "c-wp-Objects-longobject-c-long-long-getter-L6513"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_long_getter"]
    statement := "long_long_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6513-6516"
    status := .proven
    prop := ``c_Objects_longobject_c_long_long_getter_L6513_spec
    thm := some ``c_Objects_longobject_c_long_long_getter_L6513_thm },
  { id := "c-wp-Objects-longobject-c-int-is-integer-impl-L6526"
    pyFile := "Objects/longobject.c"
    pyFns := ["int_is_integer_impl"]
    statement := "int_is_integer_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6526-6530"
    status := .proven
    prop := ``c_Objects_longobject_c_int_is_integer_impl_L6526_spec
    thm := some ``c_Objects_longobject_c_int_is_integer_impl_L6526_thm },
  { id := "c-wp-Objects-longobject-c-PyUnstable-Long-IsCompact-L6776"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyUnstable_Long_IsCompact"]
    statement := "PyUnstable_Long_IsCompact satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6776-6778"
    status := .proven
    prop := ``c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_spec
    thm := some ``c_Objects_longobject_c_PyUnstable_Long_IsCompact_L6776_thm },
  { id := "c-wp-Objects-longobject-c-PyUnstable-Long-CompactValue-L6783"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyUnstable_Long_CompactValue"]
    statement := "PyUnstable_Long_CompactValue satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6783-6785"
    status := .proven
    prop := ``c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_spec
    thm := some ``c_Objects_longobject_c_PyUnstable_Long_CompactValue_L6783_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-GetNativeLayout-L6876"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_GetNativeLayout"]
    statement := "PyLong_GetNativeLayout satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6876-6879"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_spec
    thm := some ``c_Objects_longobject_c_PyLong_GetNativeLayout_L6876_thm },
  { id := "c-wp-Objects-weakrefobject-c-weakref-init-L477"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["weakref___init__"]
    statement := "weakref___init__ satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:477-488"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_weakref___init___L477_spec
    thm := some ``c_Objects_weakrefobject_c_weakref___init___L477_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-check-ref-L528"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_check_ref"]
    statement := "proxy_check_ref satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:528-536"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_check_ref_L528_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_check_ref_L528_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-repr-L629"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_repr"]
    statement := "proxy_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:629-645"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_repr_L629_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_repr_L629_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-setattr-L649"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_setattr"]
    statement := "proxy_setattr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:649-658"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_setattr_L649_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_setattr_L649_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-richcompare-L661"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_richcompare"]
    statement := "proxy_richcompare satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:661-673"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_richcompare_L661_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_richcompare_L661_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-bool-L712"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_bool"]
    statement := "proxy_bool satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:712-721"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_bool_L712_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_bool_L712_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-contains-L734"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_contains"]
    statement := "proxy_contains satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:734-743"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_contains_L734_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_contains_L734_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-length-L748"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_length"]
    statement := "proxy_length satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:748-757"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_length_L748_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_length_L748_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-setitem-L762"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_setitem"]
    statement := "proxy_setitem satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/weakrefobject.c:762-776"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_setitem_L762_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_setitem_L762_thm },
  { id := "c-wp-Objects-weakrefobject-c-proxy-iter-L781"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["proxy_iter"]
    statement := "proxy_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:781-790"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_proxy_iter_L781_spec
    thm := some ``c_Objects_weakrefobject_c_proxy_iter_L781_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-NewRef-L948"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyWeakref_NewRef"]
    statement := "PyWeakref_NewRef satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/weakrefobject.c:948-952"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_spec
    thm := some ``c_Objects_weakrefobject_c_PyWeakref_NewRef_L948_thm },
  { id := "c-wp-Objects-weakrefobject-c-PyWeakref-NewProxy-L955"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["PyWeakref_NewProxy"]
    statement := "PyWeakref_NewProxy satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/weakrefobject.c:955-962"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_spec
    thm := some ``c_Objects_weakrefobject_c_PyWeakref_NewProxy_L955_thm },
  { id := "c-wp-Objects-weakrefobject-c-clear-weakref-L107"
    pyFile := "Objects/weakrefobject.c"
    pyFns := ["clear_weakref"]
    statement := "clear_weakref satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/weakrefobject.c:107-118"
    status := .proven
    prop := ``c_Objects_weakrefobject_c_clear_weakref_L107_spec
    thm := some ``c_Objects_weakrefobject_c_clear_weakref_L107_thm }
]

end PyLean.CWP.CWave7a
