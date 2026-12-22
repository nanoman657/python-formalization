import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/getargs.c:2836-2877` (`_PyArg_CheckPositional`). -/
def c_Python_getargs_c__PyArg_CheckPositional_L2836_fn : CFunc :=
  { name := "_PyArg_CheckPositional"
    pyFile := "Python/getargs.c"
    lineStart := 2836
    lineEnd := 2877
    params := ["name", "nargs", "min", "max"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "min") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "min") (.var "max"))])) (.seq (.ifElse (.binop .lt (.var "nargs") (.var "min")) (.seq (.ifElse (.binop .ne (.var "name") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s expected %s%zd argument%s, got %zd"), (.var "name"), (.ite (.binop .eq (.var "min") (.var "max")) (.str "") (.str "at least ")), (.var "min"), (.ite (.binop .eq (.var "min") (.int 1)) (.str "") (.str "s")), (.var "nargs")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unpacked tuple should have %s%zd element%s, but has %zd"), (.ite (.binop .eq (.var "min") (.var "max")) (.str "") (.str "at least ")), (.var "min"), (.ite (.binop .eq (.var "min") (.int 1)) (.str "") (.str "s")), (.var "nargs")]))) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "nargs") (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .gt (.var "nargs") (.var "max")) (.seq (.ifElse (.binop .ne (.var "name") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s expected %s%zd argument%s, got %zd"), (.var "name"), (.ite (.binop .eq (.var "min") (.var "max")) (.str "") (.str "at most ")), (.var "max"), (.ite (.binop .eq (.var "max") (.int 1)) (.str "") (.str "s")), (.var "nargs")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unpacked tuple should have %s%zd element%s, but has %zd"), (.ite (.binop .eq (.var "min") (.var "max")) (.str "") (.str "at most ")), (.var "max"), (.ite (.binop .eq (.var "max") (.int 1)) (.str "") (.str "s")), (.var "nargs")]))) (.ret (.int 0))) .nop) (.ret (.int 1))))))) }

def c_Python_getargs_c__PyArg_CheckPositional_L2836_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_nargs : CVal) (a_min : CVal) (a_max : CVal),
    (((evalBinOp .lt a_nargs a_min)).truthy = true → ((evalBinOp .ne a_name (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_nargs a_min)).truthy = true → ((evalBinOp .ne a_name (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_nargs a_min)).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 0))).truthy = true → (callCFuncRet c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h = (CVal.int 1))) ∧
    (((evalBinOp .lt a_nargs a_min)).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 0))).truthy = false → ((evalBinOp .gt a_nargs a_max)).truthy = true → ((evalBinOp .ne a_name (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_nargs a_min)).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 0))).truthy = false → ((evalBinOp .gt a_nargs a_max)).truthy = true → ((evalBinOp .ne a_name (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h).exc.isSome = true ∧ callCFuncRet c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_nargs a_min)).truthy = false → ((evalBinOp .eq a_nargs (CVal.int 0))).truthy = false → ((evalBinOp .gt a_nargs a_max)).truthy = false → (callCFuncRet c_Python_getargs_c__PyArg_CheckPositional_L2836_fn [a_name, a_nargs, a_min, a_max] h = (CVal.int 1)))

theorem c_Python_getargs_c__PyArg_CheckPositional_L2836_thm : c_Python_getargs_c__PyArg_CheckPositional_L2836_spec := by unfold c_Python_getargs_c__PyArg_CheckPositional_L2836_spec c_Python_getargs_c__PyArg_CheckPositional_L2836_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2880-2895` (`unpack_stack`). -/
def c_Python_getargs_c_unpack_stack_L2880_fn (fuel : Nat) : CFunc :=
  { name := "unpack_stack"
    pyFile := "Python/getargs.c"
    lineStart := 2880
    lineEnd := 2895
    params := ["args", "nargs", "name", "min", "max", "vargs"]
    body := (.seq (.ifElse (.unop .not (.call "_PyArg_CheckPositional" [(.var "name"), (.var "nargs"), (.var "min"), (.var "max")])) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.seq (.assignLocal "o" (.opaque "VAArgExpr" [])) (.exprStmt (.index (.var "args") (.var "i")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1)))) }

def c_Python_getargs_c_unpack_stack_L2880_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_args : Nat) (a_nargs : CVal) (a_name : CVal) (a_min : CVal) (a_max : CVal) (a_vargs : CVal),
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [a_name, a_nargs, a_min, a_max] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_getargs_c_unpack_stack_L2880_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, a_name, a_min, a_max, a_vargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [a_name, a_nargs, a_min, a_max] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = false → (callCFuncRet (c_Python_getargs_c_unpack_stack_L2880_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, a_name, a_min, a_max, a_vargs] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyArg_CheckPositional" [a_name, a_nargs, a_min, a_max] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_nargs)).truthy = false → (callCFuncRet (c_Python_getargs_c_unpack_stack_L2880_fn (fuel + 2)) [(CVal.ptr o_args), a_nargs, a_name, a_min, a_max, a_vargs] h = (CVal.int 1))))

theorem c_Python_getargs_c_unpack_stack_L2880_thm : c_Python_getargs_c_unpack_stack_L2880_spec := by unfold c_Python_getargs_c_unpack_stack_L2880_spec c_Python_getargs_c_unpack_stack_L2880_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1410-1431` (`set_inflate_zdict_ZlibDecompressor`). -/
def c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn : CFunc :=
  { name := "set_inflate_zdict_ZlibDecompressor"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1410
    lineEnd := 1431
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .eq (.call "PyObject_GetBuffer" [(.field (.var "self") "zdict"), (.unop .addr (.var "zdict_buf")), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "zdict_buf") "len") (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "zdict length does not fit in an unsigned int")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "zdict_buf"))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "err" "inflateSetDictionary" [(.unop .addr (.field (.var "self") "zst")), (.field (.var "zdict_buf") "buf"), (.field (.var "zdict_buf") "len")]) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "zdict_buf"))])) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while setting zdict")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))) }

def c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn [a_state, (CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "inflateSetDictionary" [(evalUnOp .addr (s_1.2.fields o_self "zst")), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "inflateSetDictionary" [(evalUnOp .addr (s_1.2.fields o_self "zst")), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn [a_state, (CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_thm : c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_spec := by unfold c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_spec c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1908-1931` (`zlib_adler32_impl`). -/
def c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_fn (fuel : Nat) : CFunc :=
  { name := "zlib_adler32_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1908
    lineEnd := 1931
    params := ["module", "data", "value"]
    body := (.seq (.ifElse (.binop .gt (.field (.var "data") "len") (.binop .mul (.int 1024) (.int 5))) (.seq (.assignLocal "buf" (.field (.var "data") "buf")) (.seq (.assignLocal "len" (.field (.var "data") "len")) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.whileLoop fuel (.binop .gt (.var "len") (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1))) (.seq (.callAssign "value" "adler32" [(.var "value"), (.var "buf"), (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1))]) (.seq (.assignLocal "buf" (.binop .add (.var "buf") (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1)))) (.assignLocal "len" (.binop .sub (.var "len") (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1))))))) (.seq (.callAssign "value" "adler32" [(.var "value"), (.var "buf"), (.var "len")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))))) (.callAssign "value" "adler32" [(.var "value"), (.field (.var "data") "buf"), (.field (.var "data") "len")])) (.ret (.call "PyLong_FromUnsignedLong" [(.binop .band (.var "value") (.int 4294967295))]))) }

def c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_data : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "adler32" [a_value, (h.fields o_data "buf"), (h.fields o_data "len")] s_1.2; let s_3 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromUnsignedLong" [(evalBinOp .band s_2.1 (CVal.int 4294967295))] s_3.2; (((evalBinOp .gt (h.fields o_data "len") (evalBinOp .mul (CVal.int 1024) (CVal.int 5)))).truthy = true → ((evalBinOp .gt (h.fields o_data "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_fn (fuel + 2)) [a_module, (CVal.ptr o_data), a_value] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "adler32" [a_value, (h.fields o_data "buf"), (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "adler32" [s_2.1, (evalBinOp .add (h.fields o_data "buf") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1))), (evalBinOp .sub (h.fields o_data "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))] s_2.2; let s_4 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyLong_FromUnsignedLong" [(evalBinOp .band s_3.1 (CVal.int 4294967295))] s_4.2; (((evalBinOp .gt (h.fields o_data "len") (evalBinOp .mul (CVal.int 1024) (CVal.int 5)))).truthy = true → ((evalBinOp .gt (h.fields o_data "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = true → ((evalBinOp .gt (evalBinOp .sub (h.fields o_data "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1))) (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_fn (fuel + 2)) [a_module, (CVal.ptr o_data), a_value] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "adler32" [a_value, (h.fields o_data "buf"), (h.fields o_data "len")] h; let s_2 := defaultCEnv "PyLong_FromUnsignedLong" [(evalBinOp .band s_1.1 (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt (h.fields o_data "len") (evalBinOp .mul (CVal.int 1024) (CVal.int 5)))).truthy = false → (callCFuncRet (c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_fn (fuel + 2)) [a_module, (CVal.ptr o_data), a_value] h = s_2.1)))

theorem c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_thm : c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_spec := by unfold c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_spec c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1988-2019` (`zlib_crc32_impl`). -/
def c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_fn (fuel : Nat) : CFunc :=
  { name := "zlib_crc32_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1988
    lineEnd := 2019
    params := ["module", "data", "value"]
    body := (.seq (.ifElse (.binop .gt (.field (.var "data") "len") (.binop .mul (.int 1024) (.int 5))) (.seq (.assignLocal "buf" (.field (.var "data") "buf")) (.seq (.assignLocal "len" (.field (.var "data") "len")) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 1073741824)) (.seq (.callAssign "value" "crc32" [(.var "value"), (.var "buf"), (.int 1073741824)]) (.seq (.assignLocal "buf" (.binop .add (.var "buf") (.int 1073741824))) (.assignLocal "len" (.binop .sub (.var "len") (.int 1073741824)))))) (.seq (.callAssign "value" "crc32" [(.var "value"), (.var "buf"), (.var "len")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))))) (.callAssign "value" "crc32" [(.var "value"), (.field (.var "data") "buf"), (.field (.var "data") "len")])) (.ret (.var "value"))) }

def c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_data : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "crc32" [a_value, (h.fields o_data "buf"), (h.fields o_data "len")] s_1.2; (((evalBinOp .gt (h.fields o_data "len") (evalBinOp .mul (CVal.int 1024) (CVal.int 5)))).truthy = true → ((evalBinOp .gt (h.fields o_data "len") (CVal.int 1073741824))).truthy = false → (callCFuncRet (c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_fn (fuel + 2)) [a_module, (CVal.ptr o_data), a_value] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "crc32" [a_value, (h.fields o_data "buf"), (CVal.int 1073741824)] s_1.2; let s_3 := defaultCEnv "crc32" [s_2.1, (evalBinOp .add (h.fields o_data "buf") (CVal.int 1073741824)), (evalBinOp .sub (h.fields o_data "len") (CVal.int 1073741824))] s_2.2; (((evalBinOp .gt (h.fields o_data "len") (evalBinOp .mul (CVal.int 1024) (CVal.int 5)))).truthy = true → ((evalBinOp .gt (h.fields o_data "len") (CVal.int 1073741824))).truthy = true → ((evalBinOp .gt (evalBinOp .sub (h.fields o_data "len") (CVal.int 1073741824)) (CVal.int 1073741824))).truthy = false → (callCFuncRet (c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_fn (fuel + 2)) [a_module, (CVal.ptr o_data), a_value] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "crc32" [a_value, (h.fields o_data "buf"), (h.fields o_data "len")] h; (((evalBinOp .gt (h.fields o_data "len") (evalBinOp .mul (CVal.int 1024) (CVal.int 5)))).truthy = false → (callCFuncRet (c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_fn (fuel + 2)) [a_module, (CVal.ptr o_data), a_value] h = s_1.1)))

theorem c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_thm : c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_spec := by unfold c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_spec c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:2061-2079` (`zlib_getattr`). -/
def c_Modules_zlibmodule_c_zlib_getattr_L2061_fn : CFunc :=
  { name := "zlib_getattr"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 2061
    lineEnd := 2079
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__getattr__"), (.int 1), (.int 1), (.unop .addr (.var "name"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "name")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyUnicode_EqualToUTF8" [(.var "name"), (.str "__version__")])) (.seq (.ifElse (.binop .lt (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "'__version__' is deprecated and slated for removal in Python 3.20"), (.int 1)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyUnicode_FromString" [(.str "1.0")]))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "module 'zlib' has no attribute %R"), (.var "name")])) (.ret (.int 0))))) }

def c_Modules_zlibmodule_c_zlib_getattr_L2061_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_zlib_getattr_L2061_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [CVal.null, (CVal.str "__version__")] s_3.2; let s_5 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "'__version__' is deprecated and slated for removal in Python 3.20"), (CVal.int 1)] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and s_3.1 s_4.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_zlib_getattr_L2061_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [CVal.null, (CVal.str "__version__")] s_3.2; let s_5 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "'__version__' is deprecated and slated for removal in Python 3.20"), (CVal.int 1)] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromString" [(CVal.str "1.0")] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and s_3.1 s_4.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_zlib_getattr_L2061_fn [a_self, a_args] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__getattr__"), (CVal.int 1), (CVal.int 1), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [CVal.null, (CVal.str "__version__")] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and s_3.1 s_4.1)).truthy = false → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_getattr_L2061_fn [a_self, a_args] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_zlib_getattr_L2061_fn [a_self, a_args] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_zlib_getattr_L2061_thm : c_Modules_zlibmodule_c_zlib_getattr_L2061_spec := by unfold c_Modules_zlibmodule_c_zlib_getattr_L2061_spec c_Modules_zlibmodule_c_zlib_getattr_L2061_fn; c_wp_loop

/-- Mirror of `Python/getargs.c:2996-3006` (`_PyArg_Fini`). -/
def c_Python_getargs_c__PyArg_Fini_L2996_fn (fuel : Nat) : CFunc :=
  { name := "_PyArg_Fini"
    pyFile := "Python/getargs.c"
    lineStart := 2996
    lineEnd := 3006
    params := []
    body := (.seq (.assignLocal "s" (.field (.field (.var "_PyRuntime") "getargs") "static_parsers")) (.seq (.whileLoop fuel (.var "s") (.seq (.assignLocal "tmp" (.field (.var "s") "next")) (.seq (.assignField (.var "s") "next" (.int 0)) (.seq (.exprStmt (.call "parser_clear" [(.var "s")])) (.assignLocal "s" (.var "tmp")))))) (.assignField (.field (.var "_PyRuntime") "getargs") "static_parsers" (.int 0)))) }

def c_Python_getargs_c__PyArg_Fini_L2996_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (((fieldVal h (fieldVal h CVal.null "getargs") "static_parsers")).truthy = false → ((callCFuncHeap (c_Python_getargs_c__PyArg_Fini_L2996_fn (fuel + 2)) [] h).fields = ((setFieldVal h (fieldVal h CVal.null "getargs") "static_parsers" (CVal.int 0))).fields ∧ (callCFuncHeap (c_Python_getargs_c__PyArg_Fini_L2996_fn (fuel + 2)) [] h).exc = ((setFieldVal h (fieldVal h CVal.null "getargs") "static_parsers" (CVal.int 0))).exc)) ∧
    (let s_1 := defaultCEnv "parser_clear" [(fieldVal h (fieldVal h CVal.null "getargs") "static_parsers")] (setFieldVal h (fieldVal h (fieldVal h CVal.null "getargs") "static_parsers") "next" (CVal.int 0)); (((fieldVal h (fieldVal h CVal.null "getargs") "static_parsers")).truthy = true → ((fieldVal h (fieldVal h (fieldVal h CVal.null "getargs") "static_parsers") "next")).truthy = false → ((callCFuncHeap (c_Python_getargs_c__PyArg_Fini_L2996_fn (fuel + 2)) [] h).fields = ((setFieldVal s_1.2 (fieldVal s_1.2 CVal.null "getargs") "static_parsers" (CVal.int 0))).fields ∧ (callCFuncHeap (c_Python_getargs_c__PyArg_Fini_L2996_fn (fuel + 2)) [] h).exc = ((setFieldVal s_1.2 (fieldVal s_1.2 CVal.null "getargs") "static_parsers" (CVal.int 0))).exc)))

theorem c_Python_getargs_c__PyArg_Fini_L2996_thm : c_Python_getargs_c__PyArg_Fini_L2996_spec := by unfold c_Python_getargs_c__PyArg_Fini_L2996_spec c_Python_getargs_c__PyArg_Fini_L2996_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:132-164` (`OutputBuffer_WindowGrow`). -/
def c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn : CFunc :=
  { name := "OutputBuffer_WindowGrow"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 132
    lineEnd := 164
    params := ["buffer", "window", "next_out", "avail_out"]
    body := (.seq (.ifElse (.binop .ne (.unop .deref (.var "avail_out")) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "*avail_out != 0 in OutputBuffer_WindowGrow().")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "window") "left_bytes") (.int 0)) (.seq (.assignLocal "window_size" (.ite (.binop .gt (.field (.var "window") "left_bytes") (.int 4294967295)) (.int 4294967295) (.field (.var "window") "left_bytes"))) (.seq (.exprStmt (.field (.var "window") "next_posi")) (.seq (.exprStmt (.var "window_size")) (.seq (.assignField (.var "window") "left_bytes" (.binop .sub (.field (.var "window") "left_bytes") (.var "window_size"))) (.seq (.assignField (.var "window") "next_posi" (.binop .add (.field (.var "window") "next_posi") (.var "window_size"))) (.ret (.var "window_size"))))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "allocated" "_BlocksOutputBuffer_Grow" [(.var "buffer"), (.var "next_out"), (.unop .deref (.var "avail_out"))]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated"))))))) }

def c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (o_window : Nat) (a_next_out : CVal) (a_avail_out : CVal),
    (((evalBinOp .ne (evalUnOp .deref a_avail_out) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn [a_buffer, (CVal.ptr o_window), a_next_out, a_avail_out] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn [a_buffer, (CVal.ptr o_window), a_next_out, a_avail_out] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (evalUnOp .deref a_avail_out) (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_window "left_bytes") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn [a_buffer, (CVal.ptr o_window), a_next_out, a_avail_out] h).fields o_window "left_bytes" = (evalBinOp .sub ((if ((evalBinOp .gt (h.fields o_window "left_bytes") (CVal.int 4294967295))).truthy then ((CVal.int 4294967295), h) else ((h.fields o_window "left_bytes"), h)).2.fields o_window "left_bytes") (if ((evalBinOp .gt (h.fields o_window "left_bytes") (CVal.int 4294967295))).truthy then ((CVal.int 4294967295), h) else ((h.fields o_window "left_bytes"), h)).1) ∧ (∀ f' : String, f' ≠ "left_bytes" → f' ≠ "next_posi" → (callCFuncHeap c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn [a_buffer, (CVal.ptr o_window), a_next_out, a_avail_out] h).fields o_window f' = h.fields o_window f') ∧ callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn [a_buffer, (CVal.ptr o_window), a_next_out, a_avail_out] h = (if ((evalBinOp .gt (h.fields o_window "left_bytes") (CVal.int 4294967295))).truthy then ((CVal.int 4294967295), h) else ((h.fields o_window "left_bytes"), h)).1)) ∧
    (let s_1 := defaultCEnv "_BlocksOutputBuffer_Grow" [a_buffer, a_next_out, (evalUnOp .deref a_avail_out)] h; (((evalBinOp .ne (evalUnOp .deref a_avail_out) (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_window "left_bytes") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn [a_buffer, (CVal.ptr o_window), a_next_out, a_avail_out] h = s_1.1)))

theorem c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_thm : c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_spec := by unfold c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_spec c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:265-288` (`newcompobject`). -/
def c_Modules_zlibmodule_c_newcompobject_L265_fn : CFunc :=
  { name := "newcompobject"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 265
    lineEnd := 288
    params := ["type"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "eof" (.int 0)) (.seq (.assignField (.var "self") "is_initialised" (.int 0)) (.seq (.assignField (.var "self") "zdict" (.int 0)) (.seq (.assignField (.var "self") "unused_data" (.call "Py_GetConstant" [(.int 8)])) (.seq (.ifElse (.binop .eq (.field (.var "self") "unused_data") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "unconsumed_tail" (.call "Py_GetConstant" [(.int 8)])) (.seq (.ifElse (.binop .eq (.field (.var "self") "unconsumed_tail") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "mutex" (.opaque "compound_lit" [])) (.ret (.var "self")))))))))))))) }

def c_Modules_zlibmodule_c_newcompobject_L265_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_newcompobject_L265_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "eof" (CVal.int 0)) s_1.1 "is_initialised" (CVal.int 0)) s_1.1 "zdict" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1) s_1.1 "unused_data") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_newcompobject_L265_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "eof" (CVal.int 0)) s_1.1 "is_initialised" (CVal.int 0)) s_1.1 "zdict" (CVal.int 0)); let s_3 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1) s_1.1 "unused_data") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "unconsumed_tail" s_3.1) s_1.1 "unconsumed_tail") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_newcompobject_L265_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "eof" (CVal.int 0)) s_1.1 "is_initialised" (CVal.int 0)) s_1.1 "zdict" (CVal.int 0)); let s_3 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "unused_data" s_2.1) s_1.1 "unused_data") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_3.2 s_1.1 "unconsumed_tail" s_3.1) s_1.1 "unconsumed_tail") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_newcompobject_L265_fn [a_type] h = s_1.1)))

theorem c_Modules_zlibmodule_c_newcompobject_L265_thm : c_Modules_zlibmodule_c_newcompobject_L265_spec := by unfold c_Modules_zlibmodule_c_newcompobject_L265_spec c_Modules_zlibmodule_c_newcompobject_L265_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:307-311` (`arrange_input_buffer`). -/
def c_Modules_zlibmodule_c_arrange_input_buffer_L307_fn : CFunc :=
  { name := "arrange_input_buffer"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 307
    lineEnd := 311
    params := ["zst", "remains"]
    body := (.assignField (.var "zst") "avail_in" (.ite (.binop .gt (.unop .deref (.var "remains")) (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1))) (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1)) (.unop .deref (.var "remains")))) }

def c_Modules_zlibmodule_c_arrange_input_buffer_L307_spec : Prop :=
  ∀ (h : CHeap) (o_zst : Nat) (a_remains : CVal),
    (callCFuncHeap c_Modules_zlibmodule_c_arrange_input_buffer_L307_fn [(CVal.ptr o_zst), a_remains] h).fields o_zst "avail_in" = (if ((evalBinOp .gt (evalUnOp .deref a_remains) (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy then ((evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)), h) else ((evalUnOp .deref a_remains), h)).1 ∧
    (∀ f' : String, f' ≠ "avail_in" → (callCFuncHeap c_Modules_zlibmodule_c_arrange_input_buffer_L307_fn [(CVal.ptr o_zst), a_remains] h).fields o_zst f' = h.fields o_zst f')

theorem c_Modules_zlibmodule_c_arrange_input_buffer_L307_thm : c_Modules_zlibmodule_c_arrange_input_buffer_L307_spec := by unfold c_Modules_zlibmodule_c_arrange_input_buffer_L307_spec c_Modules_zlibmodule_c_arrange_input_buffer_L307_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:619-640` (`set_inflate_zdict`). -/
def c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn : CFunc :=
  { name := "set_inflate_zdict"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 619
    lineEnd := 640
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .eq (.call "PyObject_GetBuffer" [(.field (.var "self") "zdict"), (.unop .addr (.var "zdict_buf")), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "zdict_buf") "len") (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "zdict length does not fit in an unsigned int")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "zdict_buf"))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "err" "inflateSetDictionary" [(.unop .addr (.field (.var "self") "zst")), (.field (.var "zdict_buf") "buf"), (.field (.var "zdict_buf") "len")]) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "zdict_buf"))])) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while setting zdict")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))) }

def c_Modules_zlibmodule_c_set_inflate_zdict_L619_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn [a_state, (CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "inflateSetDictionary" [(evalUnOp .addr (s_1.2.fields o_self "zst")), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [(h.fields o_self "zdict"), (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "inflateSetDictionary" [(evalUnOp .addr (s_1.2.fields o_self "zst")), (fieldVal s_1.2 CVal.null "buf"), (fieldVal s_1.2 CVal.null "len")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn [a_state, (CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_set_inflate_zdict_L619_thm : c_Modules_zlibmodule_c_set_inflate_zdict_L619_spec := by unfold c_Modules_zlibmodule_c_set_inflate_zdict_L619_spec c_Modules_zlibmodule_c_set_inflate_zdict_L619_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:705-719` (`compobject_dealloc_impl`). -/
def c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn : CFunc :=
  { name := "compobject_dealloc_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 705
    lineEnd := 719
    params := ["op", "dealloc"]
    body := (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "op")]) (.seq (.exprStmt (.call "PyObject_GC_UnTrack" [(.var "op")])) (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.field (.var "self") "is_initialised") (.exprStmt (.call "dealloc" [(.unop .addr (.field (.var "self") "zst"))])) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "self") "unused_data")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "self") "unconsumed_tail")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "self") "zdict")])) (.seq (.exprStmt (.call "tp_free" [(.var "self")])) (.exprStmt (.call "Py_DECREF" [(.var "type")]))))))))))) }

def c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_dealloc : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyObject_GC_UnTrack" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "dealloc" [(evalUnOp .addr (s_2.2.fields o_op "zst"))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(s_3.2.fields o_op "unused_data")] s_3.2; let s_5 := defaultCEnv "Py_XDECREF" [(s_4.2.fields o_op "unconsumed_tail")] s_4.2; let s_6 := defaultCEnv "Py_XDECREF" [(s_5.2.fields o_op "zdict")] s_5.2; let s_7 := defaultCEnv "tp_free" [(CVal.ptr o_op)] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [s_1.1] s_7.2; (((s_2.2.fields o_op "is_initialised")).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn [(CVal.ptr o_op), a_dealloc] h).fields = (s_8.2).fields ∧ (callCFuncHeap c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn [(CVal.ptr o_op), a_dealloc] h).exc = (s_8.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h; let s_2 := defaultCEnv "PyObject_GC_UnTrack" [(CVal.ptr o_op)] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(s_2.2.fields o_op "unused_data")] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(s_3.2.fields o_op "unconsumed_tail")] s_3.2; let s_5 := defaultCEnv "Py_XDECREF" [(s_4.2.fields o_op "zdict")] s_4.2; let s_6 := defaultCEnv "tp_free" [(CVal.ptr o_op)] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_1.1] s_6.2; (((s_2.2.fields o_op "is_initialised")).truthy = false → ((callCFuncHeap c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn [(CVal.ptr o_op), a_dealloc] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn [(CVal.ptr o_op), a_dealloc] h).exc = (s_7.2).exc)))

theorem c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_thm : c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_spec := by unfold c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_spec c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1130-1159` (`_interpreters_exec_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_fn : CFunc :=
  { name := "_interpreters_exec_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1130
    lineEnd := 1159
    params := ["module", "id", "code", "shared", "restricted"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "exec code for")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "xidata" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "_PyCode_GetScriptXIData" [(.var "tstate"), (.var "code"), (.unop .addr (.var "xidata"))]) (.int 0)) (.seq (.exprStmt (.call "unwrap_not_shareable" [(.var "tstate"), (.int 0)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "runres" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "res" "_run_in_interpreter" [(.var "tstate"), (.var "interp"), (.unop .addr (.var "xidata")), (.int 0), (.var "shared"), (.unop .addr (.var "runres"))]) (.seq (.exprStmt (.call "_PyXIData_Release" [(.unop .addr (.var "xidata"))])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.call "_handle_script_error" [(.unop .addr (.var "runres"))])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "runres") "result") (.int 0))])) (.ret (.call "__cwp_Py_None" []))))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_code : CVal) (a_shared : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "exec code for")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_fn [a_module, a_id, a_code, a_shared, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "exec code for")] s_1.2; let s_3 := defaultCEnv "_PyCode_GetScriptXIData" [s_1.1, a_code, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_fn [a_module, a_id, a_code, a_shared, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "exec code for")] s_1.2; let s_3 := defaultCEnv "_PyCode_GetScriptXIData" [s_1.1, a_code, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_2.2; let s_4 := defaultCEnv "_run_in_interpreter" [s_1.1, s_2.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (CVal.int 0), a_shared, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_3.2; let s_5 := defaultCEnv "_PyXIData_Release" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_4.2; let s_6 := defaultCEnv "_handle_script_error" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_fn [a_module, a_id, a_code, a_shared, a_restricted] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "exec code for")] s_1.2; let s_3 := defaultCEnv "_PyCode_GetScriptXIData" [s_1.1, a_code, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_2.2; let s_4 := defaultCEnv "_run_in_interpreter" [s_1.1, s_2.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (CVal.int 0), a_shared, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_fn [a_module, a_id, a_code, a_shared, a_restricted] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_thm : c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_spec := by unfold c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_spec c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:172-197` (`new_module_notrack`). -/
def c_Objects_moduleobject_c_new_module_notrack_L172_fn : CFunc :=
  { name := "new_module_notrack"
    pyFile := "Objects/moduleobject.c"
    lineStart := 172
    lineEnd := 197
    params := ["mt"]
    body := (.seq (.callAssign "m" "_PyType_AllocNoTrack" [(.var "mt"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "m") "md_state" (.int 0)) (.seq (.assignField (.var "m") "md_weaklist" (.int 0)) (.seq (.assignField (.var "m") "md_name" (.int 0)) (.seq (.assignField (.var "m") "md_token_is_def" (.int 0)) (.seq (.assignField (.var "m") "md_state_size" (.int 0)) (.seq (.assignField (.var "m") "md_state_traverse" (.int 0)) (.seq (.assignField (.var "m") "md_state_clear" (.int 0)) (.seq (.assignField (.var "m") "md_state_free" (.int 0)) (.seq (.assignField (.var "m") "md_exec" (.int 0)) (.seq (.assignField (.var "m") "md_token" (.int 0)) (.seq (.assignField (.var "m") "md_dict" (.call "PyDict_New" [])) (.seq (.ifElse (.binop .eq (.field (.var "m") "md_dict") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.ret (.int 0))) .nop) (.ret (.var "m")))))))))))))))) }

def c_Objects_moduleobject_c_new_module_notrack_L172_spec : Prop :=
  ∀ (h : CHeap) (a_mt : CVal),
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_mt, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_new_module_notrack_L172_fn [a_mt] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_mt, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_New" [] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "md_state" (CVal.int 0)) s_1.1 "md_weaklist" (CVal.int 0)) s_1.1 "md_name" (CVal.int 0)) s_1.1 "md_token_is_def" (CVal.int 0)) s_1.1 "md_state_size" (CVal.int 0)) s_1.1 "md_state_traverse" (CVal.int 0)) s_1.1 "md_state_clear" (CVal.int 0)) s_1.1 "md_state_free" (CVal.int 0)) s_1.1 "md_exec" (CVal.int 0)) s_1.1 "md_token" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "md_dict" s_2.1) s_1.1 "md_dict") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_new_module_notrack_L172_fn [a_mt] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_AllocNoTrack" [a_mt, (CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_New" [] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 s_1.1 "md_state" (CVal.int 0)) s_1.1 "md_weaklist" (CVal.int 0)) s_1.1 "md_name" (CVal.int 0)) s_1.1 "md_token_is_def" (CVal.int 0)) s_1.1 "md_state_size" (CVal.int 0)) s_1.1 "md_state_traverse" (CVal.int 0)) s_1.1 "md_state_clear" (CVal.int 0)) s_1.1 "md_state_free" (CVal.int 0)) s_1.1 "md_exec" (CVal.int 0)) s_1.1 "md_token" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "md_dict" s_2.1) s_1.1 "md_dict") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_new_module_notrack_L172_fn [a_mt] h = s_1.1)))

theorem c_Objects_moduleobject_c_new_module_notrack_L172_thm : c_Objects_moduleobject_c_new_module_notrack_L172_spec := by unfold c_Objects_moduleobject_c_new_module_notrack_L172_spec c_Objects_moduleobject_c_new_module_notrack_L172_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:295-321` (`_add_methods_to_object`). -/
def c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel : Nat) : CFunc :=
  { name := "_add_methods_to_object"
    pyFile := "Objects/moduleobject.c"
    lineStart := 295
    lineEnd := 321
    params := ["module", "name", "functions"]
    body := (.seq (.seq (.assignLocal "fdef" (.var "functions")) (.whileLoop fuel (.binop .ne (.field (.var "fdef") "ml_name") (.int 0)) (.seq (.seq (.ifElse (.binop .or (.binop .band (.field (.var "fdef") "ml_flags") (.int 16)) (.binop .band (.field (.var "fdef") "ml_flags") (.int 32))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "module functions cannot set METH_CLASS or METH_STATIC")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "func" "PyCMethod_New" [(.var "fdef"), (.var "module"), (.var "name"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "func")])) (.seq (.ifElse (.binop .ne (.call "PyObject_SetAttrString" [(.var "module"), (.field (.var "fdef") "ml_name"), (.var "func")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "func")]))))))) (.assignLocal "fdef" (.binop .add (.var "fdef") (.int 1)))))) (.ret (.int 0))) }

def c_Objects_moduleobject_c__add_methods_to_object_L295_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_name : CVal) (o_functions : Nat),
    (((evalBinOp .ne (h.fields o_functions "ml_name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel + 2)) [a_module, a_name, (CVal.ptr o_functions)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_functions "ml_name") (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 16)) (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 32)))).truthy = true → ((callCFuncHeap (c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel + 2)) [a_module, a_name, (CVal.ptr o_functions)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel + 2)) [a_module, a_name, (CVal.ptr o_functions)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyCMethod_New" [(CVal.ptr o_functions), a_module, a_name, (CVal.int 0)] h; (((evalBinOp .ne (h.fields o_functions "ml_name") (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 16)) (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 32)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel + 2)) [a_module, a_name, (CVal.ptr o_functions)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCMethod_New" [(CVal.ptr o_functions), a_module, a_name, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_SetAttrString" [a_module, (s_2.2.fields o_functions "ml_name"), s_1.1] s_2.2; (((evalBinOp .ne (h.fields o_functions "ml_name") (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 16)) (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 32)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel + 2)) [a_module, a_name, (CVal.ptr o_functions)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCMethod_New" [(CVal.ptr o_functions), a_module, a_name, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyObject_SetDeferredRefcount" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_SetAttrString" [a_module, (s_2.2.fields o_functions "ml_name"), s_1.1] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_1.1] s_3.2; (((evalBinOp .ne (h.fields o_functions "ml_name") (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 16)) (evalBinOp .band (h.fields o_functions "ml_flags") (CVal.int 32)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_4.2 (evalBinOp .add (CVal.ptr o_functions) (CVal.int 1)) "ml_name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_moduleobject_c__add_methods_to_object_L295_fn (fuel + 2)) [a_module, a_name, (CVal.ptr o_functions)] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c__add_methods_to_object_L295_thm : c_Objects_moduleobject_c__add_methods_to_object_L295_spec := by unfold c_Objects_moduleobject_c__add_methods_to_object_L295_spec c_Objects_moduleobject_c__add_methods_to_object_L295_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:728-749` (`alloc_state`). -/
def c_Objects_moduleobject_c_alloc_state_L728_fn : CFunc :=
  { name := "alloc_state"
    pyFile := "Objects/moduleobject.c"
    lineStart := 728
    lineEnd := 749
    params := ["module"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "module"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected module, got %T"), (.var "module")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "md" (.var "module")) (.seq (.ifElse (.binop .ge (.field (.var "md") "md_state_size") (.int 0)) (.ifElse (.binop .eq (.field (.var "md") "md_state") (.int 0)) (.seq (.assignField (.var "md") "md_state" (.call "PyMem_Malloc" [(.field (.var "md") "md_state_size")])) (.seq (.ifElse (.unop .not (.field (.var "md") "md_state")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "memset" [(.field (.var "md") "md_state"), (.int 0), (.field (.var "md") "md_state_size")])))) .nop) .nop) (.ret (.int 0))))) }

def c_Objects_moduleobject_c_alloc_state_L728_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(s_1.2.fields o_module "md_state_size")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ge (s_1.2.fields o_module "md_state_size") (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_module "md_state") (CVal.int 0))).truthy = true → ((evalUnOp .not ((s_2.2.setField o_module "md_state" s_2.1).fields o_module "md_state"))).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h).fields o_module "md_state" = s_2.1 ∧ (∀ f' : String, f' ≠ "md_state" → (callCFuncHeap c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h).fields o_module f' = h.fields o_module f') ∧ (callCFuncHeap c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(s_1.2.fields o_module "md_state_size")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ge (s_1.2.fields o_module "md_state_size") (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_module "md_state") (CVal.int 0))).truthy = true → ((evalUnOp .not ((s_2.2.setField o_module "md_state" s_2.1).fields o_module "md_state"))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ge (s_1.2.fields o_module "md_state_size") (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_module "md_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .ge (s_1.2.fields o_module "md_state_size") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_alloc_state_L728_fn [(CVal.ptr o_module)] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c_alloc_state_L728_thm : c_Objects_moduleobject_c_alloc_state_L728_spec := by unfold c_Objects_moduleobject_c_alloc_state_L728_spec c_Objects_moduleobject_c_alloc_state_L728_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:771-799` (`PyModule_ExecDef`). -/
def c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel : Nat) : CFunc :=
  { name := "PyModule_ExecDef"
    pyFile := "Objects/moduleobject.c"
    lineStart := 771
    lineEnd := 799
    params := ["module", "def"]
    body := (.seq (.ifElse (.binop .lt (.call "alloc_state" [(.var "module")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "def") "m_slots") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PySlotIterator_InitLegacy" [(.unop .addr (.var "it")), (.field (.var "def") "m_slots"), (.int 1)])) (.seq (.whileLoop fuel (.call "_PySlotIterator_Next" [(.unop .addr (.var "it"))]) (.switch (.field (.field (.var "it") "current") "sl_id") [(65535, (.ret (.unop .neg (.int 1)))), (85, (.seq (.assignLocal "func" (.field (.field (.field (.var "it") "current") "") "sl_func")) (.ifElse (.binop .lt (.call "run_exec_func" [(.var "module"), (.var "func")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))] .nop)) (.ret (.int 0))))))) }

def c_Objects_moduleobject_c_PyModule_ExecDef_L771_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_def : Nat),
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_def "m_slots") (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; let s_2 := defaultCEnv "_PySlotIterator_InitLegacy" [(evalUnOp .addr CVal.null), (s_1.2.fields o_def "m_slots"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_def "m_slots") (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; let s_2 := defaultCEnv "_PySlotIterator_InitLegacy" [(evalUnOp .addr CVal.null), (s_1.2.fields o_def "m_slots"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_def "m_slots") (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "current") "sl_id") = CVal.int 65535 → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; let s_2 := defaultCEnv "_PySlotIterator_InitLegacy" [(evalUnOp .addr CVal.null), (s_1.2.fields o_def "m_slots"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "run_exec_func" [a_module, (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "current") "") "sl_func")] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_def "m_slots") (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "current") "sl_id") = CVal.int 85 → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; let s_2 := defaultCEnv "_PySlotIterator_InitLegacy" [(evalUnOp .addr CVal.null), (s_1.2.fields o_def "m_slots"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "run_exec_func" [a_module, (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "current") "") "sl_func")] s_3.2; let s_5 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_def "m_slots") (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "current") "sl_id") = CVal.int 85 → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "alloc_state" [a_module] h; let s_2 := defaultCEnv "_PySlotIterator_InitLegacy" [(evalUnOp .addr CVal.null), (s_1.2.fields o_def "m_slots"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PySlotIterator_Next" [(evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_def "m_slots") (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (∀ k ∈ [65535, 85], (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "current") "sl_id") ≠ CVal.int k) → (s_4.1).truthy = false → (callCFuncRet (c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn (fuel + 2)) [a_module, (CVal.ptr o_def)] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c_PyModule_ExecDef_L771_thm : c_Objects_moduleobject_c_PyModule_ExecDef_L771_spec := by unfold c_Objects_moduleobject_c_PyModule_ExecDef_L771_spec c_Objects_moduleobject_c_PyModule_ExecDef_L771_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:816-827` (`PyModule_SetDocString`). -/
def c_Objects_moduleobject_c_PyModule_SetDocString_L816_fn : CFunc :=
  { name := "PyModule_SetDocString"
    pyFile := "Objects/moduleobject.c"
    lineStart := 816
    lineEnd := 827
    params := ["m", "doc"]
    body := (.seq (.callAssign "v" "PyUnicode_FromString" [(.var "doc")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "v") (.int 0)) (.binop .ne (.call "PyObject_SetAttr" [(.var "m"), (.unop .addr (.opaque "_Py_ID:__doc__" [])), (.var "v")]) (.int 0))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "v")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "v")])) (.ret (.int 0))))) }

def c_Objects_moduleobject_c_PyModule_SetDocString_L816_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_doc : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_doc] h; let s_2 := defaultCEnv "PyObject_SetAttr" [a_m, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" [])), s_1.1] s_1.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_SetDocString_L816_fn [a_m, a_doc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_doc] h; let s_2 := defaultCEnv "PyObject_SetAttr" [a_m, (evalUnOp .addr (CVal.opaque "_Py_ID:__doc__" [])), s_1.1] s_1.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .ne s_2.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_SetDocString_L816_fn [a_m, a_doc] h = (CVal.int 0))))

theorem c_Objects_moduleobject_c_PyModule_SetDocString_L816_thm : c_Objects_moduleobject_c_PyModule_SetDocString_L816_spec := by unfold c_Objects_moduleobject_c_PyModule_SetDocString_L816_spec c_Objects_moduleobject_c_PyModule_SetDocString_L816_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:917-948` (`_PyModule_GetFilenameObject`). -/
def c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn : CFunc :=
  { name := "_PyModule_GetFilenameObject"
    pyFile := "Objects/moduleobject.c"
    lineStart := 917
    lineEnd := 948
    params := ["mod"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "dict" (.field (.var "mod") "md_dict")) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.callAssign "res" "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__file__" [])), (.unop .addr (.var "fileobj"))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "fileobj")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "fileobj")])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.var "fileobj"))))))))) }

def c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_spec : Prop :=
  ∀ (h : CHeap) (o_mod : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_mod "md_dict") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_mod "md_dict"), (evalUnOp .addr (CVal.opaque "_Py_ID:__file__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_mod "md_dict") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_mod "md_dict"), (evalUnOp .addr (CVal.opaque "_Py_ID:__file__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_mod "md_dict") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_mod "md_dict"), (evalUnOp .addr (CVal.opaque "_Py_ID:__file__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_mod "md_dict") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [(s_1.2.fields o_mod "md_dict"), (evalUnOp .addr (CVal.opaque "_Py_ID:__file__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (s_1.2.fields o_mod "md_dict") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn [(CVal.ptr o_mod)] h = CVal.null)))

theorem c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_thm : c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_spec := by unfold c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_spec c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:978-1010` (`_PyModule_GetFilenameUTF8`). -/
def c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn : CFunc :=
  { name := "_PyModule_GetFilenameUTF8"
    pyFile := "Objects/moduleobject.c"
    lineStart := 978
    lineEnd := 1010
    params := ["mod", "buffer", "maxlen"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "size" (.unop .neg (.int 1))) (.seq (.callAssign "filenameobj" "_PyModule_GetFilenameObject" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "filenameobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "filenameobj") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignIndex (.var "buffer") (.int 0) (.int 0)) (.assignLocal "size" (.int 0))) (.seq (.callAssign "filename" "PyUnicode_AsUTF8AndSize" [(.var "filenameobj"), (.unop .addr (.var "size"))]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filenameobj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .gt (.var "size") (.var "maxlen")) (.seq (.assignLocal "size" (.unop .neg (.int 1))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "__file__ too long")]))) (.exprStmt (.call "strcpy" [(.var "buffer"), (.var "filename")]))))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "filenameobj")])) (.ret (.var "size")))))))) }

def c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (o_buffer : Nat) (a_maxlen : CVal),
    (let s_1 := defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn [a_mod, (CVal.ptr o_buffer), a_maxlen] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn [a_mod, (CVal.ptr o_buffer), a_maxlen] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8AndSize" [s_1.1, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn [a_mod, (CVal.ptr o_buffer), a_maxlen] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8AndSize" [s_1.1, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalUnOp .neg (CVal.int 1)) a_maxlen)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn [a_mod, (CVal.ptr o_buffer), a_maxlen] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn [a_mod, (CVal.ptr o_buffer), a_maxlen] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8AndSize" [s_1.1, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalUnOp .neg (CVal.int 1)) a_maxlen)).truthy = false → (callCFuncRet c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn [a_mod, (CVal.ptr o_buffer), a_maxlen] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_thm : c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_spec := by unfold c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_spec c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1212-1240` (`_PyModuleSpec_GetFileOrigin`). -/
def c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn : CFunc :=
  { name := "_PyModuleSpec_GetFileOrigin"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1212
    lineEnd := 1240
    params := ["spec", "p_origin"]
    body := (.seq (.assignLocal "has_location" (.int 0)) (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "spec"), (.unop .addr (.opaque "_Py_ID:has_location" [])), (.unop .addr (.var "has_location"))]) (.seq (.ifElse (.binop .le (.var "rc") (.int 0)) (.ret (.var "rc")) .nop) (.seq (.callAssign "rc" "PyObject_IsTrue" [(.var "has_location")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "has_location")])) (.seq (.ifElse (.binop .le (.var "rc") (.int 0)) (.ret (.var "rc")) .nop) (.seq (.assignLocal "origin" (.int 0)) (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "spec"), (.unop .addr (.opaque "_Py_ID:origin" [])), (.unop .addr (.var "origin"))]) (.seq (.ifElse (.binop .le (.var "rc") (.int 0)) (.ret (.var "rc")) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "origin")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "origin")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.var "origin")) (.ret (.int 1)))))))))))))) }

def c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal) (a_p_origin : CVal),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:has_location" [])), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn [a_spec, a_p_origin] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:has_location" [])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyObject_IsTrue" [(CVal.int 0)] s_1.2; (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn [a_spec, a_p_origin] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:has_location" [])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyObject_IsTrue" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:origin" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn [a_spec, a_p_origin] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:has_location" [])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyObject_IsTrue" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:origin" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] s_4.2; let s_6 := defaultCEnv "PyType_HasFeature" [s_5.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_5.2; (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_4.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_6.1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn [a_spec, a_p_origin] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:has_location" [])), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "PyObject_IsTrue" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:origin" [])), (evalUnOp .addr (CVal.int 0))] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [(CVal.int 0)] s_4.2; let s_6 := defaultCEnv "PyType_HasFeature" [s_5.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_5.2; (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_4.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_6.1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn [a_spec, a_p_origin] h = (CVal.int 1))))

theorem c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_thm : c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_spec := by unfold c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_spec c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1317-1331` (`module_get_resolved_dict_item`). -/
def c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn : CFunc :=
  { name := "module_get_resolved_dict_item"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1317
    lineEnd := 1331
    params := ["dict", "name", "result"]
    body := (.seq (.callAssign "rc" "PyDict_GetItemRef" [(.var "dict"), (.var "name"), (.var "result")]) (.seq (.ifElse (.binop .or (.binop .le (.var "rc") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.unop .deref (.var "result")), (.unop .addr (.var "PyLazyImport_Type"))]))) (.ret (.var "rc")) .nop) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.ifElse (.call "_PyLazyImport_IsResolving" [(.var "tstate"), (.unop .deref (.var "result"))]) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.unop .deref (.var "result")))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0))) .nop) (.seq (.callAssign "value" "_PyLazyImport_Reify" [(.var "tstate"), (.unop .deref (.var "result")), (.var "name"), (.var "dict")]) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.unop .deref (.var "result")))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "value")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.ret (.ite (.binop .eq (.var "value") (.int 0)) (.unop .neg (.int 1)) (.int 1))))))))) }

def c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_name : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_name, a_result] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_result), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .le s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn [a_dict, a_name, a_result] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_name, a_result] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_result), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyThreadState_Get" [] s_2.2; let s_4 := defaultCEnv "_PyLazyImport_IsResolving" [s_3.1, (evalUnOp .deref a_result)] s_3.2; (((evalBinOp .or (evalBinOp .le s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (s_4.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (evalUnOp .deref a_result))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn [a_dict, a_name, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_name, a_result] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_result), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyThreadState_Get" [] s_2.2; let s_4 := defaultCEnv "_PyLazyImport_IsResolving" [s_3.1, (evalUnOp .deref a_result)] s_3.2; (((evalBinOp .or (evalBinOp .le s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (s_4.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (evalUnOp .deref a_result))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn [a_dict, a_name, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_name, a_result] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_result), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyThreadState_Get" [] s_2.2; let s_4 := defaultCEnv "_PyLazyImport_IsResolving" [s_3.1, (evalUnOp .deref a_result)] s_3.2; let s_5 := defaultCEnv "_PyLazyImport_Reify" [s_3.1, (evalUnOp .deref a_result), a_name, a_dict] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (evalUnOp .deref a_result)))] s_5.2; (((evalBinOp .or (evalBinOp .le s_1.1 (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn [a_dict, a_name, a_result] h = (if ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy then ((evalUnOp .neg (CVal.int 1)), s_6.2) else ((CVal.int 1), s_6.2)).1)))

theorem c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_thm : c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_spec := by unfold c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_spec c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1611-1623` (`module_load_dict`). -/
def c_Objects_moduleobject_c_module_load_dict_L1611_fn : CFunc :=
  { name := "module_load_dict"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1611
    lineEnd := 1623
    params := ["m"]
    body := (.seq (.callAssign "dict" "PyObject_GetAttr" [(.var "m"), (.unop .addr (.opaque "_Py_ID:__dict__" []))]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "<module>.__dict__ is not a dictionary")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.int 0)))) .nop) (.ret (.var "dict"))))) }

def c_Objects_moduleobject_c_module_load_dict_L1611_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_m, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_load_dict_L1611_fn [a_m] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_m, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_module_load_dict_L1611_fn [a_m] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_module_load_dict_L1611_fn [a_m] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_m, (evalUnOp .addr (CVal.opaque "_Py_ID:__dict__" []))] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_load_dict_L1611_fn [a_m] h = s_1.1)))

theorem c_Objects_moduleobject_c_module_load_dict_L1611_thm : c_Objects_moduleobject_c_module_load_dict_L1611_spec := by unfold c_Objects_moduleobject_c_module_load_dict_L1611_spec c_Objects_moduleobject_c_module_load_dict_L1611_fn; c_wp_loop

/-- Mirror of `Objects/moduleobject.c:1626-1644` (`module_get_annotate`). -/
def c_Objects_moduleobject_c_module_get_annotate_L1626_fn : CFunc :=
  { name := "module_get_annotate"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1626
    lineEnd := 1644
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "m" (.var "self")) (.seq (.callAssign "dict" "module_load_dict" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotate__" [])), (.unop .addr (.var "annotate"))]) (.int 0)) (.seq (.assignLocal "annotate" (.unop .addr (.opaque "Py_None" []))) (.ifElse (.binop .eq (.call "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotate__" [])), (.var "annotate")]) (.unop .neg (.int 1))) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "annotate"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) .nop)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.var "annotate"))))))) }

def c_Objects_moduleobject_c_module_get_annotate_L1626_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_get_annotate_L1626_fn [a_self, a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (evalUnOp .addr (CVal.opaque "Py_None" [])))) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_get_annotate_L1626_fn [a_self, a__unused_ignored] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (evalUnOp .addr (CVal.opaque "Py_None" [])))) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_get_annotate_L1626_fn [a_self, a__unused_ignored] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_get_annotate_L1626_fn [a_self, a__unused_ignored] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "module_load_dict" [a_self] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__annotate__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_get_annotate_L1626_fn [a_self, a__unused_ignored] h = CVal.null)))

theorem c_Objects_moduleobject_c_module_get_annotate_L1626_thm : c_Objects_moduleobject_c_module_get_annotate_L1626_spec := by unfold c_Objects_moduleobject_c_module_get_annotate_L1626_spec c_Objects_moduleobject_c_module_get_annotate_L1626_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:173-195` (`w_string`). -/
def c_Python_marshal_c_w_string_L173_fn : CFunc :=
  { name := "w_string"
    pyFile := "Python/marshal.c"
    lineStart := 173
    lineEnd := 195
    params := ["s", "n", "p"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.var "n")) (.binop .eq (.field (.var "p") "ptr") (.int 0))) (.ret .void) .nop) (.seq (.assignLocal "m" (.binop .sub (.field (.var "p") "end") (.field (.var "p") "ptr"))) (.ifElse (.binop .ne (.field (.var "p") "fp") (.int 0)) (.ifElse (.binop .le (.var "n") (.var "m")) (.seq (.exprStmt (.call "memcpy" [(.field (.var "p") "ptr"), (.var "s"), (.var "n")])) (.assignField (.var "p") "ptr" (.binop .add (.field (.var "p") "ptr") (.var "n")))) (.seq (.exprStmt (.call "w_flush" [(.var "p")])) (.exprStmt (.call "fwrite" [(.var "s"), (.int 1), (.var "n"), (.field (.var "p") "fp")])))) (.ifElse (.binop .or (.binop .le (.var "n") (.var "m")) (.call "w_reserve" [(.var "p"), (.binop .sub (.var "n") (.var "m"))])) (.seq (.exprStmt (.call "memcpy" [(.field (.var "p") "ptr"), (.var "s"), (.var "n")])) (.assignField (.var "p") "ptr" (.binop .add (.field (.var "p") "ptr") (.var "n")))) .nop)))) }

def c_Python_marshal_c_w_string_L173_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_n : CVal) (o_p : Nat),
    (((evalBinOp .or (evalUnOp .not a_n) (evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "memcpy" [(h.fields o_p "ptr"), a_s, a_n] h; (((evalBinOp .or (evalUnOp .not a_n) (evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0)))).truthy = false → ((evalBinOp .ne (h.fields o_p "fp") (CVal.int 0))).truthy = true → ((evalBinOp .le a_n (evalBinOp .sub (h.fields o_p "end") (h.fields o_p "ptr")))).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = ((s_1.2.setField o_p "ptr" (evalBinOp .add (s_1.2.fields o_p "ptr") a_n))).fields ∧ (callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = ((s_1.2.setField o_p "ptr" (evalBinOp .add (s_1.2.fields o_p "ptr") a_n))).exc))) ∧
    (let s_1 := defaultCEnv "w_flush" [(CVal.ptr o_p)] h; let s_2 := defaultCEnv "fwrite" [a_s, (CVal.int 1), a_n, (s_1.2.fields o_p "fp")] s_1.2; (((evalBinOp .or (evalUnOp .not a_n) (evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0)))).truthy = false → ((evalBinOp .ne (h.fields o_p "fp") (CVal.int 0))).truthy = true → ((evalBinOp .le a_n (evalBinOp .sub (h.fields o_p "end") (h.fields o_p "ptr")))).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (evalBinOp .sub a_n (evalBinOp .sub (h.fields o_p "end") (h.fields o_p "ptr")))] h; let s_2 := defaultCEnv "memcpy" [(s_1.2.fields o_p "ptr"), a_s, a_n] s_1.2; (((evalBinOp .or (evalUnOp .not a_n) (evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0)))).truthy = false → ((evalBinOp .ne (h.fields o_p "fp") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .le a_n (evalBinOp .sub (h.fields o_p "end") (h.fields o_p "ptr"))) s_1.1)).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = ((s_2.2.setField o_p "ptr" (evalBinOp .add (s_2.2.fields o_p "ptr") a_n))).fields ∧ (callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = ((s_2.2.setField o_p "ptr" (evalBinOp .add (s_2.2.fields o_p "ptr") a_n))).exc))) ∧
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (evalBinOp .sub a_n (evalBinOp .sub (h.fields o_p "end") (h.fields o_p "ptr")))] h; (((evalBinOp .or (evalUnOp .not a_n) (evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0)))).truthy = false → ((evalBinOp .ne (h.fields o_p "fp") (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .le a_n (evalBinOp .sub (h.fields o_p "end") (h.fields o_p "ptr"))) s_1.1)).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_string_L173_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = (s_1.2).exc)))

theorem c_Python_marshal_c_w_string_L173_thm : c_Python_marshal_c_w_string_L173_spec := by unfold c_Python_marshal_c_w_string_L173_spec c_Python_marshal_c_w_string_L173_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:198-202` (`w_short`). -/
def c_Python_marshal_c_w_short_L198_fn : CFunc :=
  { name := "w_short"
    pyFile := "Python/marshal.c"
    lineStart := 198
    lineEnd := 202
    params := ["x", "p"]
    body := (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .band (.var "x") (.int 255))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .band (.binop .shr (.var "x") (.int 8)) (.int 255))) .nop)) }

def c_Python_marshal_c_w_short_L198_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (o_p : Nat),
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] h; let s_2 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_p "ptr") (h.fields o_p "end")) s_1.1)).truthy = true → ((evalBinOp .or (evalBinOp .ne (s_1.2.fields o_p "ptr") (s_1.2.fields o_p "end")) s_2.1)).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] h; let s_2 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_p "ptr") (h.fields o_p "end")) s_1.1)).truthy = true → ((evalBinOp .or (evalBinOp .ne (s_1.2.fields o_p "ptr") (s_1.2.fields o_p "end")) s_2.1)).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] h; let s_2 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_p "ptr") (h.fields o_p "end")) s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .ne (s_1.2.fields o_p "ptr") (s_1.2.fields o_p "end")) s_2.1)).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] h; let s_2 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] s_1.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_p "ptr") (h.fields o_p "end")) s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .ne (s_1.2.fields o_p "ptr") (s_1.2.fields o_p "end")) s_2.1)).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_short_L198_fn [a_x, (CVal.ptr o_p)] h).exc = (s_2.2).exc)))

theorem c_Python_marshal_c_w_short_L198_thm : c_Python_marshal_c_w_short_L198_spec := by unfold c_Python_marshal_c_w_short_L198_spec c_Python_marshal_c_w_short_L198_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:229-233` (`w_pstring`). -/
def c_Python_marshal_c_w_pstring_L229_fn : CFunc :=
  { name := "w_pstring"
    pyFile := "Python/marshal.c"
    lineStart := 229
    lineEnd := 233
    params := ["s", "n", "p"]
    body := (.seq (.seq (.ifElse (.binop .gt (.var "n") (.int 2147483647)) (.seq (.assignField (.var "p") "depth" (.binop .sub (.field (.var "p") "depth") (.int 1))) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.exprStmt (.call "w_long" [(.var "n"), (.var "p")]))) (.exprStmt (.call "w_string" [(.var "s"), (.var "n"), (.var "p")]))) }

def c_Python_marshal_c_w_pstring_L229_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_n : CVal) (o_p : Nat),
    (((evalBinOp .gt a_n (CVal.int 2147483647))).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_pstring_L229_fn [a_s, a_n, (CVal.ptr o_p)] h).fields o_p "depth" = (evalBinOp .sub (h.fields o_p "depth") (CVal.int 1)) ∧ (callCFuncHeap c_Python_marshal_c_w_pstring_L229_fn [a_s, a_n, (CVal.ptr o_p)] h).fields o_p "error" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "depth" → f' ≠ "error" → (callCFuncHeap c_Python_marshal_c_w_pstring_L229_fn [a_s, a_n, (CVal.ptr o_p)] h).fields o_p f' = h.fields o_p f') ∧ callCFuncRet c_Python_marshal_c_w_pstring_L229_fn [a_s, a_n, (CVal.ptr o_p)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "w_long" [a_n, (CVal.ptr o_p)] h; let s_2 := defaultCEnv "w_string" [a_s, a_n, (CVal.ptr o_p)] s_1.2; (((evalBinOp .gt a_n (CVal.int 2147483647))).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_pstring_L229_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_pstring_L229_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = (s_2.2).exc)))

theorem c_Python_marshal_c_w_pstring_L229_thm : c_Python_marshal_c_w_pstring_L229_spec := by unfold c_Python_marshal_c_w_pstring_L229_spec c_Python_marshal_c_w_pstring_L229_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:236-240` (`w_short_pstring`). -/
def c_Python_marshal_c_w_short_pstring_L236_fn : CFunc :=
  { name := "w_short_pstring"
    pyFile := "Python/marshal.c"
    lineStart := 236
    lineEnd := 240
    params := ["s", "n", "p"]
    body := (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.var "n")) .nop) (.exprStmt (.call "w_string" [(.var "s"), (.var "n"), (.var "p")]))) }

def c_Python_marshal_c_w_short_pstring_L236_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_n : CVal) (o_p : Nat),
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] h; let s_2 := defaultCEnv "w_string" [a_s, a_n, (CVal.ptr o_p)] s_1.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_p "ptr") (h.fields o_p "end")) s_1.1)).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_short_pstring_L236_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_short_pstring_L236_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] h; let s_2 := defaultCEnv "w_string" [a_s, a_n, (CVal.ptr o_p)] s_1.2; (((evalBinOp .or (evalBinOp .ne (h.fields o_p "ptr") (h.fields o_p "end")) s_1.1)).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_short_pstring_L236_fn [a_s, a_n, (CVal.ptr o_p)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_short_pstring_L236_fn [a_s, a_n, (CVal.ptr o_p)] h).exc = (s_2.2).exc)))

theorem c_Python_marshal_c_w_short_pstring_L236_thm : c_Python_marshal_c_w_short_pstring_L236_spec := by unfold c_Python_marshal_c_w_short_pstring_L236_spec c_Python_marshal_c_w_short_pstring_L236_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:438-456` (`w_complete`). -/
def c_Python_marshal_c_w_complete_L438_fn : CFunc :=
  { name := "w_complete"
    pyFile := "Python/marshal.c"
    lineStart := 438
    lineEnd := 456
    params := ["v", "p"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.field (.var "p") "version") (.int 3)) (.binop .eq (.field (.var "p") "hashtable") (.int 0))) (.ret .void) .nop) (.seq (.ifElse (.call "_PyObject_IsUniquelyReferenced" [(.var "v")]) (.ret .void) .nop) (.seq (.callAssign "entry" "_Py_hashtable_get_entry" [(.field (.var "p") "hashtable"), (.var "v")]) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "w" (.field (.var "entry") "value")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "w" (.binop .band (.var "w") (.unop .bnot (.int 2147483648)))) (.assignField (.var "entry") "value" (.var "w")))))))))) }

def c_Python_marshal_c_w_complete_L438_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (o_p : Nat),
    (((evalBinOp .or (evalBinOp .lt (h.fields o_p "version") (CVal.int 3)) (evalBinOp .eq (h.fields o_p "hashtable") (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_marshal_c_w_complete_L438_fn [a_v, (CVal.ptr o_p)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_PyObject_IsUniquelyReferenced" [a_v] h; (((evalBinOp .or (evalBinOp .lt (h.fields o_p "version") (CVal.int 3)) (evalBinOp .eq (h.fields o_p "hashtable") (CVal.int 0)))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Python_marshal_c_w_complete_L438_fn [a_v, (CVal.ptr o_p)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyObject_IsUniquelyReferenced" [a_v] h; let s_2 := defaultCEnv "_Py_hashtable_get_entry" [(s_1.2.fields o_p "hashtable"), a_v] s_1.2; (((evalBinOp .or (evalBinOp .lt (h.fields o_p "version") (CVal.int 3)) (evalBinOp .eq (h.fields o_p "hashtable") (CVal.int 0)))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_w_complete_L438_fn [a_v, (CVal.ptr o_p)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyObject_IsUniquelyReferenced" [a_v] h; let s_2 := defaultCEnv "_Py_hashtable_get_entry" [(s_1.2.fields o_p "hashtable"), a_v] s_1.2; (((evalBinOp .or (evalBinOp .lt (h.fields o_p "version") (CVal.int 3)) (evalBinOp .eq (h.fields o_p "hashtable") (CVal.int 0)))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_complete_L438_fn [a_v, (CVal.ptr o_p)] h).fields = ((setFieldVal s_2.2 s_2.1 "value" (evalBinOp .band (fieldVal s_2.2 s_2.1 "value") (evalUnOp .bnot (CVal.int 2147483648))))).fields ∧ (callCFuncHeap c_Python_marshal_c_w_complete_L438_fn [a_v, (CVal.ptr o_p)] h).exc = ((setFieldVal s_2.2 s_2.1 "value" (evalBinOp .band (fieldVal s_2.2 s_2.1 "value") (evalUnOp .bnot (CVal.int 2147483648))))).exc)))

theorem c_Python_marshal_c_w_complete_L438_thm : c_Python_marshal_c_w_complete_L438_spec := by unfold c_Python_marshal_c_w_complete_L438_spec c_Python_marshal_c_w_complete_L438_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:829-849` (`PyMarshal_WriteObjectToFile`). -/
def c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_fn : CFunc :=
  { name := "PyMarshal_WriteObjectToFile"
    pyFile := "Python/marshal.c"
    lineStart := 829
    lineEnd := 849
    params := ["x", "fp", "version"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "marshal.dumps"), (.str "Oi"), (.var "x"), (.var "version")]) (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "wf")), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.var "wf") "fp" (.var "fp")) (.seq (.assignField (.var "wf") "ptr" (.var "buf")) (.seq (.assignField (.var "wf") "end" (.binop .add (.field (.var "wf") "ptr") (.opaque "sizeof_" []))) (.seq (.assignField (.var "wf") "error" (.int 0)) (.seq (.assignField (.var "wf") "version" (.var "version")) (.seq (.assignField (.var "wf") "allow_code" (.int 1)) (.seq (.ifElse (.call "w_init_refs" [(.unop .addr (.var "wf")), (.var "version")]) (.ret .void) .nop) (.seq (.exprStmt (.call "w_object" [(.var "x"), (.unop .addr (.var "wf"))])) (.seq (.exprStmt (.call "w_clear_refs" [(.unop .addr (.var "wf"))])) (.exprStmt (.call "w_flush" [(.unop .addr (.var "wf"))]))))))))))))) }

def c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_fp : CVal) (a_version : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "marshal.dumps"), (CVal.str "Oi"), a_x, a_version] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_fn [a_x, a_fp, a_version] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "marshal.dumps"), (CVal.str "Oi"), a_x, a_version] h; let s_2 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] s_1.2; let s_3 := defaultCEnv "w_init_refs" [(evalUnOp .addr CVal.null), a_version] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_2.2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "end" (evalBinOp .add (fieldVal (setFieldVal (setFieldVal s_2.2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "ptr") (CVal.opaque "sizeof_" []))) CVal.null "error" (CVal.int 0)) CVal.null "version" a_version) CVal.null "allow_code" (CVal.int 1)); (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_fn [a_x, a_fp, a_version] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "marshal.dumps"), (CVal.str "Oi"), a_x, a_version] h; let s_2 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] s_1.2; let s_3 := defaultCEnv "w_init_refs" [(evalUnOp .addr CVal.null), a_version] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_2.2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "end" (evalBinOp .add (fieldVal (setFieldVal (setFieldVal s_2.2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "ptr") (CVal.opaque "sizeof_" []))) CVal.null "error" (CVal.int 0)) CVal.null "version" a_version) CVal.null "allow_code" (CVal.int 1)); let s_4 := defaultCEnv "w_object" [a_x, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "w_clear_refs" [(evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "w_flush" [(evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → ((callCFuncHeap c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_fn [a_x, a_fp, a_version] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_fn [a_x, a_fp, a_version] h).exc = (s_6.2).exc)))

theorem c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_thm : c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_spec := by unfold c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_spec c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:1127-1143` (`r_float_str`). -/
def c_Python_marshal_c_r_float_str_L1127_fn : CFunc :=
  { name := "r_float_str"
    pyFile := "Python/marshal.c"
    lineStart := 1127
    lineEnd := 1143
    params := ["p"]
    body := (.seq (.callAssign "n" "r_byte" [(.var "p")]) (.seq (.ifElse (.binop .eq (.var "n") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ptr" "r_string" [(.var "n"), (.var "p")]) (.seq (.ifElse (.binop .eq (.var "ptr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "buf"), (.var "ptr"), (.var "n")])) (.seq (.assignIndex (.var "buf") (.var "n") (.int 0)) (.ret (.call "PyOS_string_to_double" [(.var "buf"), (.int 0), (.int 0)])))))))) }

def c_Python_marshal_c_r_float_str_L1127_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    (let s_1 := defaultCEnv "r_byte" [a_p] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_marshal_c_r_float_str_L1127_fn [a_p] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "r_byte" [a_p] h; let s_2 := defaultCEnv "r_string" [s_1.1, a_p] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_float_str_L1127_fn [a_p] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "r_byte" [a_p] h; let s_2 := defaultCEnv "r_string" [s_1.1, a_p] s_1.2; let s_3 := defaultCEnv "memcpy" [CVal.null, s_2.1, s_1.1] s_2.2; let s_4 := defaultCEnv "PyOS_string_to_double" [CVal.null, (CVal.int 0), (CVal.int 0)] (setIndexVal s_3.2 CVal.null s_1.1 (CVal.int 0)); (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_float_str_L1127_fn [a_p] h = s_4.1)))

theorem c_Python_marshal_c_r_float_str_L1127_thm : c_Python_marshal_c_r_float_str_L1127_spec := by unfold c_Python_marshal_c_r_float_str_L1127_spec c_Python_marshal_c_r_float_str_L1127_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:2014-2028` (`marshal_dump_impl`). -/
def c_Python_marshal_c_marshal_dump_impl_L2014_fn : CFunc :=
  { name := "marshal_dump_impl"
    pyFile := "Python/marshal.c"
    lineStart := 2014
    lineEnd := 2028
    params := ["module", "value", "file", "version", "allow_code"]
    body := (.seq (.callAssign "s" "_PyMarshal_WriteObjectToString" [(.var "value"), (.var "version"), (.var "allow_code")]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_CallMethodOneArg" [(.var "file"), (.unop .addr (.opaque "_Py_ID:write" [])), (.var "s")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "s")])) (.ret (.var "res")))))) }

def c_Python_marshal_c_marshal_dump_impl_L2014_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_value : CVal) (a_file : CVal) (a_version : CVal) (a_allow_code : CVal),
    (let s_1 := defaultCEnv "_PyMarshal_WriteObjectToString" [a_value, a_version, a_allow_code] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_marshal_dump_impl_L2014_fn [a_module, a_value, a_file, a_version, a_allow_code] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMarshal_WriteObjectToString" [a_value, a_version, a_allow_code] h; let s_2 := defaultCEnv "PyObject_CallMethodOneArg" [a_file, (evalUnOp .addr (CVal.opaque "_Py_ID:write" [])), s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_marshal_dump_impl_L2014_fn [a_module, a_value, a_file, a_version, a_allow_code] h = s_2.1)))

theorem c_Python_marshal_c_marshal_dump_impl_L2014_thm : c_Python_marshal_c_marshal_dump_impl_L2014_spec := by unfold c_Python_marshal_c_marshal_dump_impl_L2014_spec c_Python_marshal_c_marshal_dump_impl_L2014_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:247-267` (`PyCField_set_lock_held`). -/
def c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn : CFunc :=
  { name := "PyCField_set_lock_held"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 247
    lineEnd := 267
    params := ["op", "inst", "value"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "st" "get_module_state_by_class" [(.call "__cwp_Py_TYPE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "inst"), (.field (.var "st") "PyCData_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "not a ctype instance")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "dst" (.var "inst")) (.seq (.assignLocal "ptr" (.binop .add (.field (.var "dst") "b_ptr") (.field (.var "self") "byte_offset"))) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "can't delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "PyCData_set" [(.var "st"), (.var "inst"), (.field (.var "self") "proto"), (.field (.var "self") "setfunc"), (.var "value"), (.field (.var "self") "index"), (.call "_pack_legacy_size" [(.var "self")])])))))))) }

def c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_inst : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "get_module_state_by_class" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_inst), (fieldVal s_1.2 s_1.1 "PyCData_Type")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_inst), (fieldVal s_1.2 s_1.1 "PyCData_Type")] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_inst), (fieldVal s_1.2 s_1.1 "PyCData_Type")] s_1.2; let s_3 := defaultCEnv "_pack_legacy_size" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "PyCData_set" [s_1.1, (CVal.ptr o_inst), (s_2.2.fields o_op "proto"), (s_2.2.fields o_op "setfunc"), a_value, (s_2.2.fields o_op "index"), s_3.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_value] h = s_4.1)))

theorem c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_thm : c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_spec c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:280-301` (`PyCField_get`). -/
def c_Modules__ctypes_cfield_c_PyCField_get_L280_fn : CFunc :=
  { name := "PyCField_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 280
    lineEnd := 301
    params := ["op", "inst", "type"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "inst") (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "self")])) .nop) (.seq (.callAssign "st" "get_module_state_by_class" [(.call "__cwp_Py_TYPE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "inst"), (.field (.var "st") "PyCData_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "not a ctype instance")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "src" (.var "inst")) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "inst")])) (.seq (.callAssign "res" "PyCData_get" [(.var "st"), (.field (.var "self") "proto"), (.field (.var "self") "getfunc"), (.var "inst"), (.field (.var "self") "index"), (.call "_pack_legacy_size" [(.var "self")]), (.binop .add (.field (.var "src") "b_ptr") (.field (.var "self") "byte_offset"))]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "res")))))))))) }

def c_Modules__ctypes_cfield_c_PyCField_get_L280_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_inst : Nat) (a_type : CVal),
    (((evalBinOp .eq (CVal.ptr o_inst) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_L280_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_type] h = (CVal.ptr o_op))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_inst), (fieldVal s_1.2 s_1.1 "PyCData_Type")] s_1.2; (((evalBinOp .eq (CVal.ptr o_inst) (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_PyCField_get_L280_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_type] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_L280_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [(h.fields o_op "__type__")] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_inst), (fieldVal s_1.2 s_1.1 "PyCData_Type")] s_1.2; let s_3 := defaultCEnv "_pack_legacy_size" [(CVal.ptr o_op)] s_2.2; let s_4 := defaultCEnv "PyCData_get" [s_1.1, (s_2.2.fields o_op "proto"), (s_2.2.fields o_op "getfunc"), (CVal.ptr o_inst), (s_2.2.fields o_op "index"), s_3.1, (evalBinOp .add (s_3.2.fields o_inst "b_ptr") (s_3.2.fields o_op "byte_offset"))] s_3.2; (((evalBinOp .eq (CVal.ptr o_inst) (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_L280_fn [(CVal.ptr o_op), (CVal.ptr o_inst), a_type] h = s_4.1)))

theorem c_Modules__ctypes_cfield_c_PyCField_get_L280_thm : c_Modules__ctypes_cfield_c_PyCField_get_L280_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_get_L280_spec c_Modules__ctypes_cfield_c_PyCField_get_L280_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:238-263` (`_memoryview_from_xid`). -/
def c_Modules__interpretersmodule_c__memoryview_from_xid_L238_fn : CFunc :=
  { name := "_memoryview_from_xid"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 238
    lineEnd := 263
    params := ["data"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "data") "data") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "data") "obj") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "data") "interpid") (.int 0))])) (.seq (.assignLocal "view" (.field (.var "data") "data")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "view") "used"))])) (.seq (.callAssign "cls" "_get_current_xibufferview_type" []) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "obj" "xibufferview_from_buffer" [(.var "cls"), (.unop .addr (.field (.var "view") "view")), (.field (.var "data") "interpid")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyMemoryView_FromObject" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "view") "used" (.int 1)) (.ret (.var "res")))))))))))))) }

def c_Modules__interpretersmodule_c__memoryview_from_xid_L238_spec : Prop :=
  ∀ (h : CHeap) (o_data : Nat),
    (let s_1 := defaultCEnv "_get_current_xibufferview_type" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__memoryview_from_xid_L238_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_xibufferview_type" [] h; let s_2 := defaultCEnv "xibufferview_from_buffer" [s_1.1, (evalUnOp .addr (fieldVal s_1.2 (h.fields o_data "data") "view")), (s_1.2.fields o_data "interpid")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__memoryview_from_xid_L238_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_xibufferview_type" [] h; let s_2 := defaultCEnv "xibufferview_from_buffer" [s_1.1, (evalUnOp .addr (fieldVal s_1.2 (h.fields o_data "data") "view")), (s_1.2.fields o_data "interpid")] s_1.2; let s_3 := defaultCEnv "PyMemoryView_FromObject" [s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__memoryview_from_xid_L238_fn [(CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_current_xibufferview_type" [] h; let s_2 := defaultCEnv "xibufferview_from_buffer" [s_1.1, (evalUnOp .addr (fieldVal s_1.2 (h.fields o_data "data") "view")), (s_1.2.fields o_data "interpid")] s_1.2; let s_3 := defaultCEnv "PyMemoryView_FromObject" [s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__memoryview_from_xid_L238_fn [(CVal.ptr o_data)] h = s_3.1)))

theorem c_Modules__interpretersmodule_c__memoryview_from_xid_L238_thm : c_Modules__interpretersmodule_c__memoryview_from_xid_L238_spec := by unfold c_Modules__interpretersmodule_c__memoryview_from_xid_L238_spec c_Modules__interpretersmodule_c__memoryview_from_xid_L238_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-getargs-c-PyArg-CheckPositional-L2836"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_CheckPositional"]
    statement := "_PyArg_CheckPositional satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/getargs.c:2836-2877"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_CheckPositional_L2836_spec
    thm := some ``c_Python_getargs_c__PyArg_CheckPositional_L2836_thm },
  { id := "c-wp-Python-getargs-c-unpack-stack-L2880"
    pyFile := "Python/getargs.c"
    pyFns := ["unpack_stack"]
    statement := "unpack_stack satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/getargs.c:2880-2895"
    status := .proven
    prop := ``c_Python_getargs_c_unpack_stack_L2880_spec
    thm := some ``c_Python_getargs_c_unpack_stack_L2880_thm },
  { id := "c-wp-Modules-zlibmodule-c-set-inflate-zdict-ZlibDecompressor-L1410"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["set_inflate_zdict_ZlibDecompressor"]
    statement := "set_inflate_zdict_ZlibDecompressor satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/zlibmodule.c:1410-1431"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_spec
    thm := some ``c_Modules_zlibmodule_c_set_inflate_zdict_ZlibDecompressor_L1410_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-adler32-impl-L1908"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_adler32_impl"]
    statement := "zlib_adler32_impl satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/zlibmodule.c:1908-1931"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_adler32_impl_L1908_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-crc32-impl-L1988"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_crc32_impl"]
    statement := "zlib_crc32_impl satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/zlibmodule.c:1988-2019"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_crc32_impl_L1988_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-getattr-L2061"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_getattr"]
    statement := "zlib_getattr satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/zlibmodule.c:2061-2079"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_getattr_L2061_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_getattr_L2061_thm },
  { id := "c-wp-Python-getargs-c-PyArg-Fini-L2996"
    pyFile := "Python/getargs.c"
    pyFns := ["_PyArg_Fini"]
    statement := "_PyArg_Fini satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/getargs.c:2996-3006"
    status := .proven
    prop := ``c_Python_getargs_c__PyArg_Fini_L2996_spec
    thm := some ``c_Python_getargs_c__PyArg_Fini_L2996_thm },
  { id := "c-wp-Modules-zlibmodule-c-OutputBuffer-WindowGrow-L132"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["OutputBuffer_WindowGrow"]
    statement := "OutputBuffer_WindowGrow satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/zlibmodule.c:132-164"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_spec
    thm := some ``c_Modules_zlibmodule_c_OutputBuffer_WindowGrow_L132_thm },
  { id := "c-wp-Modules-zlibmodule-c-newcompobject-L265"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["newcompobject"]
    statement := "newcompobject satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/zlibmodule.c:265-288"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_newcompobject_L265_spec
    thm := some ``c_Modules_zlibmodule_c_newcompobject_L265_thm },
  { id := "c-wp-Modules-zlibmodule-c-arrange-input-buffer-L307"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["arrange_input_buffer"]
    statement := "arrange_input_buffer satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/zlibmodule.c:307-311"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_arrange_input_buffer_L307_spec
    thm := some ``c_Modules_zlibmodule_c_arrange_input_buffer_L307_thm },
  { id := "c-wp-Modules-zlibmodule-c-set-inflate-zdict-L619"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["set_inflate_zdict"]
    statement := "set_inflate_zdict satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/zlibmodule.c:619-640"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_set_inflate_zdict_L619_spec
    thm := some ``c_Modules_zlibmodule_c_set_inflate_zdict_L619_thm },
  { id := "c-wp-Modules-zlibmodule-c-compobject-dealloc-impl-L705"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["compobject_dealloc_impl"]
    statement := "compobject_dealloc_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/zlibmodule.c:705-719"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_spec
    thm := some ``c_Modules_zlibmodule_c_compobject_dealloc_impl_L705_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-exec-impl-L1130"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_exec_impl"]
    statement := "_interpreters_exec_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpretersmodule.c:1130-1159"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_exec_impl_L1130_thm },
  { id := "c-wp-Objects-moduleobject-c-new-module-notrack-L172"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["new_module_notrack"]
    statement := "new_module_notrack satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:172-197"
    status := .proven
    prop := ``c_Objects_moduleobject_c_new_module_notrack_L172_spec
    thm := some ``c_Objects_moduleobject_c_new_module_notrack_L172_thm },
  { id := "c-wp-Objects-moduleobject-c-add-methods-to-object-L295"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_add_methods_to_object"]
    statement := "_add_methods_to_object satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/moduleobject.c:295-321"
    status := .proven
    prop := ``c_Objects_moduleobject_c__add_methods_to_object_L295_spec
    thm := some ``c_Objects_moduleobject_c__add_methods_to_object_L295_thm },
  { id := "c-wp-Objects-moduleobject-c-alloc-state-L728"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["alloc_state"]
    statement := "alloc_state satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/moduleobject.c:728-749"
    status := .proven
    prop := ``c_Objects_moduleobject_c_alloc_state_L728_spec
    thm := some ``c_Objects_moduleobject_c_alloc_state_L728_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-ExecDef-L771"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_ExecDef"]
    statement := "PyModule_ExecDef satisfies universal fuel bounded-unroll postconditions on 7 loop path(s)"
    source := "Objects/moduleobject.c:771-799"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_ExecDef_L771_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_ExecDef_L771_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-SetDocString-L816"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_SetDocString"]
    statement := "PyModule_SetDocString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:816-827"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_SetDocString_L816_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_SetDocString_L816_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetFilenameObject-L917"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_GetFilenameObject"]
    statement := "_PyModule_GetFilenameObject satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/moduleobject.c:917-948"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_GetFilenameObject_L917_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetFilenameUTF8-L978"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_GetFilenameUTF8"]
    statement := "_PyModule_GetFilenameUTF8 satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/moduleobject.c:978-1010"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_GetFilenameUTF8_L978_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModuleSpec-GetFileOrigin-L1212"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModuleSpec_GetFileOrigin"]
    statement := "_PyModuleSpec_GetFileOrigin satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/moduleobject.c:1212-1240"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_spec
    thm := some ``c_Objects_moduleobject_c__PyModuleSpec_GetFileOrigin_L1212_thm },
  { id := "c-wp-Objects-moduleobject-c-module-get-resolved-dict-item-L1317"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_get_resolved_dict_item"]
    statement := "module_get_resolved_dict_item satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/moduleobject.c:1317-1331"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_spec
    thm := some ``c_Objects_moduleobject_c_module_get_resolved_dict_item_L1317_thm },
  { id := "c-wp-Objects-moduleobject-c-module-load-dict-L1611"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_load_dict"]
    statement := "module_load_dict satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:1611-1623"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_load_dict_L1611_spec
    thm := some ``c_Objects_moduleobject_c_module_load_dict_L1611_thm },
  { id := "c-wp-Objects-moduleobject-c-module-get-annotate-L1626"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_get_annotate"]
    statement := "module_get_annotate satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/moduleobject.c:1626-1644"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_get_annotate_L1626_spec
    thm := some ``c_Objects_moduleobject_c_module_get_annotate_L1626_thm },
  { id := "c-wp-Python-marshal-c-w-string-L173"
    pyFile := "Python/marshal.c"
    pyFns := ["w_string"]
    statement := "w_string satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/marshal.c:173-195"
    status := .proven
    prop := ``c_Python_marshal_c_w_string_L173_spec
    thm := some ``c_Python_marshal_c_w_string_L173_thm },
  { id := "c-wp-Python-marshal-c-w-short-L198"
    pyFile := "Python/marshal.c"
    pyFns := ["w_short"]
    statement := "w_short satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/marshal.c:198-202"
    status := .proven
    prop := ``c_Python_marshal_c_w_short_L198_spec
    thm := some ``c_Python_marshal_c_w_short_L198_thm },
  { id := "c-wp-Python-marshal-c-w-pstring-L229"
    pyFile := "Python/marshal.c"
    pyFns := ["w_pstring"]
    statement := "w_pstring satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:229-233"
    status := .proven
    prop := ``c_Python_marshal_c_w_pstring_L229_spec
    thm := some ``c_Python_marshal_c_w_pstring_L229_thm },
  { id := "c-wp-Python-marshal-c-w-short-pstring-L236"
    pyFile := "Python/marshal.c"
    pyFns := ["w_short_pstring"]
    statement := "w_short_pstring satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:236-240"
    status := .proven
    prop := ``c_Python_marshal_c_w_short_pstring_L236_spec
    thm := some ``c_Python_marshal_c_w_short_pstring_L236_thm },
  { id := "c-wp-Python-marshal-c-w-complete-L438"
    pyFile := "Python/marshal.c"
    pyFns := ["w_complete"]
    statement := "w_complete satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/marshal.c:438-456"
    status := .proven
    prop := ``c_Python_marshal_c_w_complete_L438_spec
    thm := some ``c_Python_marshal_c_w_complete_L438_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-WriteObjectToFile-L829"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_WriteObjectToFile"]
    statement := "PyMarshal_WriteObjectToFile satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/marshal.c:829-849"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_spec
    thm := some ``c_Python_marshal_c_PyMarshal_WriteObjectToFile_L829_thm },
  { id := "c-wp-Python-marshal-c-r-float-str-L1127"
    pyFile := "Python/marshal.c"
    pyFns := ["r_float_str"]
    statement := "r_float_str satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/marshal.c:1127-1143"
    status := .proven
    prop := ``c_Python_marshal_c_r_float_str_L1127_spec
    thm := some ``c_Python_marshal_c_r_float_str_L1127_thm },
  { id := "c-wp-Python-marshal-c-marshal-dump-impl-L2014"
    pyFile := "Python/marshal.c"
    pyFns := ["marshal_dump_impl"]
    statement := "marshal_dump_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:2014-2028"
    status := .proven
    prop := ``c_Python_marshal_c_marshal_dump_impl_L2014_spec
    thm := some ``c_Python_marshal_c_marshal_dump_impl_L2014_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-set-lock-held-L247"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_set_lock_held"]
    statement := "PyCField_set_lock_held satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:247-267"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_set_lock_held_L247_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-get-L280"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_get"]
    statement := "PyCField_get satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:280-301"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_get_L280_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_get_L280_thm },
  { id := "c-wp-Modules-interpretersmodule-c-memoryview-from-xid-L238"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_memoryview_from_xid"]
    statement := "_memoryview_from_xid satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpretersmodule.c:238-263"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__memoryview_from_xid_L238_spec
    thm := some ``c_Modules__interpretersmodule_c__memoryview_from_xid_L238_thm }
]

end PyLean.CWP.CWave26e
