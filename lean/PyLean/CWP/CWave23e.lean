import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/unicodeobject.c:2195-2218` (`_PyUnicode_FromUCS2`). -/
def c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel : Nat) : CFunc :=
  { name := "_PyUnicode_FromUCS2"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2195
    lineEnd := 2218
    params := ["u", "size"]
    body := (.seq (.ifElse (.binop .eq (.var "size") (.int 0)) (.ret (.call "_PyUnicode_GetEmpty" [])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "size") (.int 1)) (.ret (.call "unicode_char" [(.index (.var "u") (.int 0))])) .nop) (.seq (.callAssign "max_char" "ucs2lib_find_max_char" [(.var "u"), (.binop .add (.var "u") (.var "size"))]) (.seq (.callAssign "res" "PyUnicode_New" [(.var "size"), (.var "max_char")]) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ge (.var "max_char") (.int 256)) (.exprStmt (.call "memcpy" [(.call "_PyUnicode_DATA" [(.var "res")]), (.var "u"), (.binop .mul (.opaque "sizeof_Py_UCS2" []) (.var "size"))])) (.seq (.callAssign "_to" "_PyUnicode_DATA" [(.var "res")]) (.seq (.assignLocal "_iter" (.var "u")) (.seq (.assignLocal "_end" (.binop .add (.var "u") (.var "size"))) (.seq (.assignLocal "n" (.binop .sub (.var "_end") (.var "_iter"))) (.seq (.assignLocal "_unrolled_end" (.binop .add (.var "_iter") (.binop .band (.var "n") (.unop .bnot (.binop .sub (.int 4) (.int 1)))))) (.seq (.whileLoop fuel (.binop .lt (.var "_iter") (.var "_unrolled_end")) (.seq (.assignIndex (.var "_to") (.int 0) (.index (.var "_iter") (.int 0))) (.seq (.assignIndex (.var "_to") (.int 1) (.index (.var "_iter") (.int 1))) (.seq (.assignIndex (.var "_to") (.int 2) (.index (.var "_iter") (.int 2))) (.seq (.assignIndex (.var "_to") (.int 3) (.index (.var "_iter") (.int 3))) (.seq (.assignLocal "_iter" (.binop .add (.var "_iter") (.int 4))) (.assignLocal "_to" (.binop .add (.var "_to") (.int 4))))))))) (.whileLoop fuel (.binop .lt (.var "_iter") (.var "_end")) (.exprStmt (.unop .deref (.binop .add (.var "_iter") (.int 1)))))))))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "res")))))))))) }

def c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_u : Nat) (a_size : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_GetEmpty" [] h; (((evalBinOp .eq a_size (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel + 2)) [(CVal.ptr o_u), a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "unicode_char" [(h.arr o_u 0)] h; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (CVal.int 1))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel + 2)) [(CVal.ptr o_u), a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "ucs2lib_find_max_char" [(CVal.ptr o_u), (evalBinOp .add (CVal.ptr o_u) a_size)] h; let s_2 := defaultCEnv "PyUnicode_New" [a_size, s_1.1] s_1.2; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel + 2)) [(CVal.ptr o_u), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ucs2lib_find_max_char" [(CVal.ptr o_u), (evalBinOp .add (CVal.ptr o_u) a_size)] h; let s_2 := defaultCEnv "PyUnicode_New" [a_size, s_1.1] s_1.2; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 256))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel + 2)) [(CVal.ptr o_u), a_size] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "ucs2lib_find_max_char" [(CVal.ptr o_u), (evalBinOp .add (CVal.ptr o_u) a_size)] h; let s_2 := defaultCEnv "PyUnicode_New" [a_size, s_1.1] s_1.2; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 256))).truthy = false → ((evalBinOp .lt (CVal.ptr o_u) (evalBinOp .add (CVal.ptr o_u) (evalBinOp .band (evalBinOp .sub (evalBinOp .add (CVal.ptr o_u) a_size) (CVal.ptr o_u)) (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = false → ((evalBinOp .lt (CVal.ptr o_u) (evalBinOp .add (CVal.ptr o_u) a_size))).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel + 2)) [(CVal.ptr o_u), a_size] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "ucs2lib_find_max_char" [(CVal.ptr o_u), (evalBinOp .add (CVal.ptr o_u) a_size)] h; let s_2 := defaultCEnv "PyUnicode_New" [a_size, s_1.1] s_1.2; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ge s_1.1 (CVal.int 256))).truthy = false → ((evalBinOp .lt (CVal.ptr o_u) (evalBinOp .add (CVal.ptr o_u) (evalBinOp .band (evalBinOp .sub (evalBinOp .add (CVal.ptr o_u) a_size) (CVal.ptr o_u)) (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.ptr o_u) (CVal.int 4)) (evalBinOp .add (CVal.ptr o_u) (evalBinOp .band (evalBinOp .sub (evalBinOp .add (CVal.ptr o_u) a_size) (CVal.ptr o_u)) (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.ptr o_u) (CVal.int 4)) (evalBinOp .add (CVal.ptr o_u) a_size))).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn (fuel + 2)) [(CVal.ptr o_u), a_size] h = s_2.1)))

theorem c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_thm : c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_spec c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:2435-2455` (`_PyUnicode_Copy`). -/
def c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_fn : CFunc :=
  { name := "_PyUnicode_Copy"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2435
    lineEnd := 2455
    params := ["unicode"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/unicodeobject.c"), (.int 2443)])) (.ret (.int 0))) .nop) (.seq (.callAssign "length" "PyUnicode_GET_LENGTH" [(.var "unicode")]) (.seq (.callAssign "copy" "PyUnicode_New" [(.var "length"), (.call "PyUnicode_MAX_CHAR_VALUE" [(.var "unicode")])]) (.seq (.ifElse (.unop .not (.var "copy")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "memcpy" [(.call "_PyUnicode_DATA" [(.var "copy")]), (.call "_PyUnicode_DATA" [(.var "unicode")]), (.binop .mul (.var "length") (.field (.field (.var "unicode") "state") "kind"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "copy"))))))))) }

def c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_spec : Prop :=
  ∀ (h : CHeap) (o_unicode : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_fn [(CVal.ptr o_unicode)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_unicode)] s_2.2; let s_4 := defaultCEnv "PyUnicode_MAX_CHAR_VALUE" [(CVal.ptr o_unicode)] s_3.2; let s_5 := defaultCEnv "PyUnicode_New" [s_3.1, s_4.1] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_fn [(CVal.ptr o_unicode)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_unicode)] s_2.2; let s_4 := defaultCEnv "PyUnicode_MAX_CHAR_VALUE" [(CVal.ptr o_unicode)] s_3.2; let s_5 := defaultCEnv "PyUnicode_New" [s_3.1, s_4.1] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_fn [(CVal.ptr o_unicode)] h = s_5.1)))

theorem c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_thm : c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_spec c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:3243-3285` (`unicode_copy_as_widechar`). -/
def c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn (fuel : Nat) : CFunc :=
  { name := "unicode_copy_as_widechar"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3243
    lineEnd := 3285
    params := ["unicode", "w", "size"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.field (.var "unicode") "state") "kind") (.opaque "sizeof_wchar_t" [])) (.seq (.exprStmt (.call "memcpy" [(.var "w"), (.call "_PyUnicode_DATA" [(.var "unicode")]), (.binop .mul (.var "size") (.opaque "sizeof_wchar_t" []))])) (.ret .void)) .nop) (.ifElse (.binop .eq (.field (.field (.var "unicode") "state") "kind") (.int 1)) (.seq (.callAssign "s" "_PyUnicode_DATA" [(.var "unicode")]) (.seq .nop (.whileLoop fuel (.binop .sub (.var "size") (.int 1)) (.seq (.exprStmt (.unop .deref (.var "s"))) (.exprStmt (.binop .add (.var "w") (.int 1))))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "s" "_PyUnicode_DATA" [(.var "unicode")]) (.seq .nop (.whileLoop fuel (.binop .sub (.var "size") (.int 1)) (.seq (.exprStmt (.unop .deref (.var "s"))) (.exprStmt (.binop .add (.var "w") (.int 1)))))))))))) }

def c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_unicode : Nat) (a_w : CVal) (a_size : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_unicode "state") "kind") (CVal.opaque "sizeof_wchar_t" []))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn (fuel + 2)) [(CVal.ptr o_unicode), a_w, a_size] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h; (((evalBinOp .eq (fieldVal h (h.fields o_unicode "state") "kind") (CVal.opaque "sizeof_wchar_t" []))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_unicode "state") "kind") (CVal.int 1))).truthy = true → ((evalBinOp .sub a_size (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn (fuel + 2)) [(CVal.ptr o_unicode), a_w, a_size] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn (fuel + 2)) [(CVal.ptr o_unicode), a_w, a_size] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h; (((evalBinOp .eq (fieldVal h (h.fields o_unicode "state") "kind") (CVal.opaque "sizeof_wchar_t" []))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_unicode "state") "kind") (CVal.int 1))).truthy = false → ((evalBinOp .sub a_size (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn (fuel + 2)) [(CVal.ptr o_unicode), a_w, a_size] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn (fuel + 2)) [(CVal.ptr o_unicode), a_w, a_size] h).exc = (s_1.2).exc)))

theorem c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_thm : c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_spec := by unfold c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_spec c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:3298-3337` (`PyUnicode_AsWideChar`). -/
def c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn : CFunc :=
  { name := "PyUnicode_AsWideChar"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3298
    lineEnd := 3337
    params := ["unicode", "w", "size"]
    body := (.seq (.ifElse (.binop .eq (.var "unicode") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/unicodeobject.c"), (.int 3307)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "unicode_get_widechar_size" [(.var "unicode")]) (.seq (.ifElse (.binop .eq (.var "w") (.int 0)) (.ret (.binop .add (.var "res") (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "size") (.var "res")) (.assignLocal "size" (.binop .add (.var "res") (.int 1))) (.assignLocal "res" (.var "size"))) (.seq (.exprStmt (.call "unicode_copy_as_widechar" [(.var "unicode"), (.var "w"), (.var "size")])) (.ret (.var "res")))))))) }

def c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal) (a_w : CVal) (a_size : CVal),
    (((evalBinOp .eq a_unicode (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn [a_unicode, a_w, a_size] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_unicode (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn [a_unicode, a_w, a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn [a_unicode, a_w, a_size] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_get_widechar_size" [a_unicode] s_2.2; (((evalBinOp .eq a_unicode (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_w (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn [a_unicode, a_w, a_size] h = (evalBinOp .add s_3.1 (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_get_widechar_size" [a_unicode] s_2.2; (((evalBinOp .eq a_unicode (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_w (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size s_3.1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn [a_unicode, a_w, a_size] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_get_widechar_size" [a_unicode] s_2.2; (((evalBinOp .eq a_unicode (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq a_w (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size s_3.1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn [a_unicode, a_w, a_size] h = a_size)))

theorem c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_thm : c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_spec c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:3410-3433` (`_PyUnicode_WideCharString_Opt_Converter`). -/
def c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn : CFunc :=
  { name := "_PyUnicode_WideCharString_Opt_Converter"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3410
    lineEnd := 3433
    params := ["obj", "ptr"]
    body := (.seq (.assignLocal "p" (.var "ptr")) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.unop .deref (.var "p"))])) (.seq (.exprStmt (.int 0)) (.ret (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.int 0)) (.ret (.int 1))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.exprStmt (.call "PyUnicode_AsWideCharString" [(.var "obj"), (.int 0)])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 131072)))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "argument must be str or None, not %.50s"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))))))) }

def c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_ptr : CVal),
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn [a_obj, a_ptr] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .eq a_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn [a_obj, a_ptr] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .eq a_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn [a_obj, a_ptr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .eq a_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn [a_obj, a_ptr] h = (CVal.int 131072)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .eq a_obj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn [a_obj, a_ptr] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn [a_obj, a_ptr] h = (CVal.int 0))))

theorem c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_thm : c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_spec c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:219-244` (`PyDict_SetItemProxy`). -/
def c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_fn : CFunc :=
  { name := "PyDict_SetItemProxy"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 219
    lineEnd := 244
    params := ["st", "dict", "key", "item"]
    body := (.seq (.callAssign "obj" "_PyObject_CallNoArgs" [(.field (.var "st") "DictRemover_Type")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "remover" (.var "obj")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "remover") "key" (.call "_Py_NewRef" [(.var "key")])) (.seq (.assignField (.var "remover") "dict" (.call "_Py_NewRef" [(.var "dict")])) (.seq (.callAssign "proxy" "PyWeakref_NewProxy" [(.var "item"), (.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.seq (.ifElse (.binop .eq (.var "proxy") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "result" "PyDict_SetItem" [(.var "dict"), (.var "key"), (.var "proxy")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "proxy")])) (.ret (.var "result")))))))))))))) }

def c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_dict : CVal) (a_key : CVal) (a_item : CVal),
    (let s_1 := defaultCEnv "_PyObject_CallNoArgs" [(h.fields o_st "DictRemover_Type")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_fn [(CVal.ptr o_st), a_dict, a_key, a_item] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallNoArgs" [(h.fields o_st "DictRemover_Type")] h; let s_2 := defaultCEnv "_Py_NewRef" [a_key] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_dict] (setFieldVal s_2.2 s_1.1 "key" s_2.1); let s_4 := defaultCEnv "PyWeakref_NewProxy" [a_item, s_1.1] (setFieldVal s_3.2 s_1.1 "dict" s_3.1); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_fn [(CVal.ptr o_st), a_dict, a_key, a_item] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallNoArgs" [(h.fields o_st "DictRemover_Type")] h; let s_2 := defaultCEnv "_Py_NewRef" [a_key] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [a_dict] (setFieldVal s_2.2 s_1.1 "key" s_2.1); let s_4 := defaultCEnv "PyWeakref_NewProxy" [a_item, s_1.1] (setFieldVal s_3.2 s_1.1 "dict" s_3.1); let s_5 := defaultCEnv "Py_DECREF" [s_1.1] s_4.2; let s_6 := defaultCEnv "PyDict_SetItem" [a_dict, a_key, s_4.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_fn [(CVal.ptr o_st), a_dict, a_key, a_item] h = s_6.1)))

theorem c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_thm : c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_spec := by unfold c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_spec c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:331-354` (`_ctypes_alloc_format_string`). -/
def c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn : CFunc :=
  { name := "_ctypes_alloc_format_string"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 331
    lineEnd := 354
    params := ["prefix", "suffix"]
    body := (.seq (.ifElse (.binop .eq (.var "suffix") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.callAssign "len" "strlen" [(.var "suffix")]) (.seq (.ifElse (.var "prefix") (.assignLocal "len" (.binop .add (.var "len") (.call "strlen" [(.var "prefix")]))) .nop) (.seq (.callAssign "result" "PyMem_Malloc" [(.binop .add (.var "len") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.ifElse (.var "prefix") (.exprStmt (.call "strcpy" [(.var "result"), (.var "prefix")])) (.assignIndex (.var "result") (.int 0) (.int 0))) (.seq (.exprStmt (.call "strcat" [(.var "result"), (.var "suffix")])) (.ret (.var "result"))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_spec : Prop :=
  ∀ (h : CHeap) (a_prefix : CVal) (a_suffix : CVal),
    (((evalBinOp .eq a_suffix (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "strlen" [a_suffix] h; let s_2 := defaultCEnv "strlen" [a_prefix] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add s_1.1 s_2.1) (CVal.int 1))] s_2.2; (((evalBinOp .eq a_suffix (CVal.int 0))).truthy = false → (a_prefix).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_suffix] h; let s_2 := defaultCEnv "strlen" [a_prefix] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add (evalBinOp .add s_1.1 s_2.1) (CVal.int 1))] s_2.2; (((evalBinOp .eq a_suffix (CVal.int 0))).truthy = false → (a_prefix).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (a_prefix).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "strlen" [a_suffix] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq a_suffix (CVal.int 0))).truthy = false → (a_prefix).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_suffix] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .eq a_suffix (CVal.int 0))).truthy = false → (a_prefix).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (a_prefix).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn [a_prefix, a_suffix] h = s_2.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_thm : c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_spec c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:542-564` (`_ctypes_CType_Type___sizeof___impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_fn : CFunc :=
  { name := "_ctypes_CType_Type___sizeof___impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 542
    lineEnd := 564
    params := ["self", "cls"]
    body := (.seq (.assignLocal "size" (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_basicsize")) (.seq (.assignLocal "size" (.binop .add (.var "size") (.binop .mul (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_itemsize") (.call "_Py_SIZE_impl" [(.var "self")])))) (.seq (.callAssign "st" "get_module_state_by_class" [(.var "cls")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "info") (.seq (.ifElse (.field (.var "info") "format") (.assignLocal "size" (.binop .add (.var "size") (.binop .add (.call "strlen" [(.field (.var "info") "format")]) (.int 1)))) .nop) (.seq (.ifElse (.field (.field (.var "info") "ffi_type_pointer") "elements") (.assignLocal "size" (.binop .add (.var "size") (.binop .mul (.binop .add (.field (.var "info") "length") (.int 1)) (.opaque "sizeof_ffi_type__" [])))) .nop) (.assignLocal "size" (.binop .add (.var "size") (.binop .mul (.field (.var "info") "ndim") (.opaque "sizeof_Py_ssize_t" [])))))) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "size")]))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "_Py_SIZE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "get_module_state_by_class" [a_cls] s_3.2; let s_5 := defaultCEnv "PyStgInfo_FromType" [s_4.1, a_self, (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_fn [a_self, a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "_Py_SIZE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "get_module_state_by_class" [a_cls] s_3.2; let s_5 := defaultCEnv "PyStgInfo_FromType" [s_4.1, a_self, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .add (fieldVal s_1.2 s_1.1 "tp_basicsize") (evalBinOp .mul (fieldVal s_2.2 s_2.1 "tp_itemsize") s_3.1))] s_5.2; (((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_fn [a_self, a_cls] h = s_6.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_thm : c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_spec c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:573-597` (`_ctypes_CType_Type___pointer_type___get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_fn : CFunc :=
  { name := "_ctypes_CType_Type___pointer_type___get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 573
    lineEnd := 597
    params := ["self"]
    body := (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%R must have storage info"), (.var "self")])) (.ret (.int 0))) .nop) (.seq (.callAssign "pointer_type" "_Py_XNewRef" [(.field (.var "info") "pointer_type")]) (.seq (.ifElse (.var "pointer_type") (.ret (.var "pointer_type")) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "%R has no attribute '__pointer_type__'"), (.var "self")])) (.ret (.int 0)))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [s_2.1, a_self, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [s_2.1, a_self, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_fn [a_self] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_fn [a_self] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_thm : c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_spec c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:607-623` (`_ctypes_CType_Type___pointer_type___set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_fn : CFunc :=
  { name := "_ctypes_CType_Type___pointer_type___set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 607
    lineEnd := 623
    params := ["self", "value"]
    body := (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%R must have storage info"), (.var "self")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "info") "pointer_type"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0)))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [s_2.1, a_self, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_fn [a_self, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "get_module_state_by_def" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [s_2.1, a_self, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_fn [a_self, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_fn [a_self, a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_thm : c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_spec c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:949-983` (`CDataType_from_buffer_copy_impl`). -/
def c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_fn : CFunc :=
  { name := "CDataType_from_buffer_copy_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 949
    lineEnd := 983
    params := ["type", "cls", "buffer", "offset"]
    body := (.seq (.callAssign "st" "get_module_state_by_class" [(.var "cls")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "abstract class")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "info") "size") (.binop .sub (.field (.var "buffer") "len") (.var "offset"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Buffer size too small (%zd instead of at least %zd bytes)"), (.field (.var "buffer") "len"), (.binop .add (.field (.var "info") "size") (.var "offset"))])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "ctypes.cdata/buffer"), (.str "nnn"), (.field (.var "buffer") "buf"), (.field (.var "buffer") "len"), (.var "offset")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "generic_pycdata_new" [(.var "st"), (.var "type"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "memcpy" [(.field (.var "result") "b_ptr"), (.binop .add (.field (.var "buffer") "buf") (.var "offset")), (.field (.var "info") "size")]))) .nop) (.ret (.var "result"))))))))) }

def c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (o_buffer : Nat) (a_offset : CVal),
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [s_1.1, a_type, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_fn [a_type, a_cls, (CVal.ptr o_buffer), a_offset] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [s_1.1, a_type, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_fn [a_type, a_cls, (CVal.ptr o_buffer), a_offset] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_fn [a_type, a_cls, (CVal.ptr o_buffer), a_offset] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_thm : c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_spec := by unfold c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_spec c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1234-1275` (`PyCPointerType_SetProto`). -/
def c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn : CFunc :=
  { name := "PyCPointerType_SetProto"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1234
    lineEnd := 1275
    params := ["st", "self", "stginfo", "proto"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.var "proto")) (.unop .not (.call "PyType_Check" [(.var "proto")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "_type_ must be a type")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "proto"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%R must have storage info"), (.var "proto")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "stginfo") "proto"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "proto")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.assignLocal "new_format" (.int 0)) (.seq (.seq (.ifElse (.binop .eq (.field (.var "info") "pointer_type") (.int 0)) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "info") "pointer_type"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "self")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) .nop) (.seq (.assignLocal "current_format" (.ite (.field (.var "info") "format") (.field (.var "info") "format") (.str "B"))) (.seq (.ifElse (.binop .ne (.field (.var "info") "shape") (.int 0)) (.callAssign "new_format" "_ctypes_alloc_format_string_with_shape" [(.field (.var "info") "ndim"), (.field (.var "info") "shape"), (.str "&"), (.var "current_format")]) (.callAssign "new_format" "_ctypes_alloc_format_string" [(.str "&"), (.var "current_format")])) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "stginfo") "format")])) (.assignField (.var "stginfo") "format" (.var "new_format")))))) (.seq (.ifElse (.binop .eq (.var "new_format") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_self : CVal) (o_stginfo : Nat) (a_proto : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [a_proto] h; (((evalBinOp .or (evalUnOp .not a_proto) (evalUnOp .not s_1.1))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn [a_st, a_self, (CVal.ptr o_stginfo), a_proto] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn [a_st, a_self, (CVal.ptr o_stginfo), a_proto] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_proto] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [a_st, a_proto, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalUnOp .not a_proto) (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn [a_st, a_self, (CVal.ptr o_stginfo), a_proto] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_proto] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [a_st, a_proto, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalUnOp .not a_proto) (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn [a_st, a_self, (CVal.ptr o_stginfo), a_proto] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn [a_st, a_self, (CVal.ptr o_stginfo), a_proto] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_thm : c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_spec := by unfold c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_spec c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1278-1292` (`PyCPointerType_paramfunc`). -/
def c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_fn : CFunc :=
  { name := "PyCPointerType_paramfunc"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1278
    lineEnd := 1292
    params := ["st", "self"]
    body := (.seq (.callAssign "parg" "PyCArgObject_new" [(.var "st")]) (.seq (.ifElse (.binop .eq (.var "parg") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "parg") "tag" (.str "P")) (.seq (.assignField (.var "parg") "pffi_type" (.unop .addr (.var "ffi_type_pointer"))) (.seq (.assignField (.var "parg") "obj" (.call "_Py_NewRef" [(.var "self")])) (.seq (.assignField (.field (.var "parg") "value") "p" (.unop .deref (.field (.var "self") "b_ptr"))) (.ret (.var "parg")))))))) }

def c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "PyCArgObject_new" [a_st] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_fn [a_st, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCArgObject_new" [a_st] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_fn [a_st, (CVal.ptr o_self)] h = s_1.1)))

theorem c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_thm : c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_spec := by unfold c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_spec c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1699-1710` (`PyCArrayType_paramfunc`). -/
def c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_fn : CFunc :=
  { name := "PyCArrayType_paramfunc"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1699
    lineEnd := 1710
    params := ["st", "self"]
    body := (.seq (.callAssign "p" "PyCArgObject_new" [(.var "st")]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "p") "tag" (.str "P")) (.seq (.assignField (.var "p") "pffi_type" (.unop .addr (.var "ffi_type_pointer"))) (.seq (.assignField (.field (.var "p") "value") "p" (.field (.var "self") "b_ptr")) (.seq (.assignField (.var "p") "obj" (.call "_Py_NewRef" [(.var "self")])) (.ret (.var "p")))))))) }

def c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "PyCArgObject_new" [a_st] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_fn [a_st, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCArgObject_new" [a_st] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_fn [a_st, (CVal.ptr o_self)] h = s_1.1)))

theorem c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_thm : c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_spec := by unfold c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_spec c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:2312-2340` (`PyCSimpleType_paramfunc`). -/
def c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_fn : CFunc :=
  { name := "PyCSimpleType_paramfunc"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2312
    lineEnd := 2340
    params := ["st", "self"]
    body := (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "fmt" "PyUnicode_AsUTF8" [(.field (.var "info") "proto")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "fd" "_ctypes_get_fielddesc" [(.var "fmt")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "parg" "PyCArgObject_new" [(.var "st")]) (.seq (.ifElse (.binop .eq (.var "parg") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "parg") "tag" (.field (.var "fd") "code")) (.seq (.assignField (.var "parg") "pffi_type" (.field (.var "fd") "pffi_type")) (.seq (.assignField (.var "parg") "obj" (.call "_Py_NewRef" [(.var "self")])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.field (.var "parg") "value")), (.field (.var "self") "b_ptr"), (.field (.var "self") "b_size")])) (.ret (.var "parg"))))))))))))))) }

def c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "PyStgInfo_FromObject" [a_st, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_fn [a_st, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromObject" [a_st, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8" [(fieldVal s_1.2 CVal.null "proto")] s_1.2; let s_3 := defaultCEnv "_ctypes_get_fielddesc" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyCArgObject_new" [a_st] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_fn [a_st, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromObject" [a_st, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsUTF8" [(fieldVal s_1.2 CVal.null "proto")] s_1.2; let s_3 := defaultCEnv "_ctypes_get_fielddesc" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyCArgObject_new" [a_st] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_fn [a_st, (CVal.ptr o_self)] h = s_4.1)))

theorem c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_thm : c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_spec := by unfold c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_spec c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:2827-2841` (`PyCFuncPtrType_paramfunc`). -/
def c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_fn : CFunc :=
  { name := "PyCFuncPtrType_paramfunc"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2827
    lineEnd := 2841
    params := ["st", "self"]
    body := (.seq (.callAssign "parg" "PyCArgObject_new" [(.var "st")]) (.seq (.ifElse (.binop .eq (.var "parg") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "parg") "tag" (.str "P")) (.seq (.assignField (.var "parg") "pffi_type" (.unop .addr (.var "ffi_type_pointer"))) (.seq (.assignField (.var "parg") "obj" (.call "_Py_NewRef" [(.var "self")])) (.seq (.assignField (.field (.var "parg") "value") "p" (.unop .deref (.field (.var "self") "b_ptr"))) (.ret (.var "parg")))))))) }

def c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "PyCArgObject_new" [a_st] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_fn [a_st, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCArgObject_new" [a_st] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_fn [a_st, (CVal.ptr o_self)] h = s_1.1)))

theorem c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_thm : c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_spec := by unfold c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_spec c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:2844-2880` (`PyCFuncPtrType_init`). -/
def c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn : CFunc :=
  { name := "PyCFuncPtrType_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2844
    lineEnd := 2880
    params := ["self", "args", "kwds"]
    body := (.seq (.callAssign "attrdict" "PyType_GetDict" [(.var "self")]) (.seq (.ifElse (.unop .not (.var "attrdict")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.callAssign "stginfo" "PyStgInfo_Init" [(.var "st"), (.var "self")]) (.seq (.ifElse (.unop .not (.var "stginfo")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attrdict")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "stginfo") "paramfunc" (.var "PyCFuncPtrType_paramfunc")) (.seq (.assignField (.var "stginfo") "format" (.call "_ctypes_alloc_format_string" [(.int 0), (.str "X{}")])) (.seq (.ifElse (.binop .eq (.field (.var "stginfo") "format") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attrdict")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "stginfo") "flags" (.binop .bor (.field (.var "stginfo") "flags") (.int 256))) (.seq (.ifElse (.binop .lt (.call "make_funcptrtype_dict" [(.var "st"), (.var "attrdict"), (.var "stginfo")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attrdict")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attrdict")])) (.ret (.int 0))))))))))))) }

def c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyType_GetDict" [a_self] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_GetDict" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_GetDict" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_alloc_format_string" [(CVal.int 0), (CVal.str "X{}")] (setFieldVal s_4.2 s_4.1 "paramfunc" CVal.null); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "format") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_GetDict" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_alloc_format_string" [(CVal.int 0), (CVal.str "X{}")] (setFieldVal s_4.2 s_4.1 "paramfunc" CVal.null); let s_6 := defaultCEnv "make_funcptrtype_dict" [s_3.1, s_1.1, s_4.1] (setFieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "flags" (evalBinOp .bor (fieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "flags") (CVal.int 256))); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "format") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_GetDict" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_alloc_format_string" [(CVal.int 0), (CVal.str "X{}")] (setFieldVal s_4.2 s_4.1 "paramfunc" CVal.null); let s_6 := defaultCEnv "make_funcptrtype_dict" [s_3.1, s_1.1, s_4.1] (setFieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "flags" (evalBinOp .bor (fieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "flags") (CVal.int 256))); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_5.2 s_4.1 "format" s_5.1) s_4.1 "format") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_thm : c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_spec := by unfold c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_spec c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:2938-2958` (`unique_key`). -/
def c_Modules__ctypes__ctypes_c_unique_key_L2938_fn (fuel : Nat) : CFunc :=
  { name := "unique_key"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2938
    lineEnd := 2958
    params := ["target", "index"]
    body := (.seq (.assignLocal "cp" (.var "string")) (.seq (.assignLocal "cp" (.binop .add (.var "cp") (.call "sprintf" [(.var "cp"), (.str "%x"), (.var "index")]))) (.seq (.whileLoop fuel (.field (.var "target") "b_base") (.seq (.assignLocal "bytes_left" (.binop .sub (.binop .sub (.opaque "sizeof_" []) (.binop .sub (.var "cp") (.var "string"))) (.int 1))) (.seq (.ifElse (.binop .lt (.var "bytes_left") (.binop .mul (.opaque "sizeof_Py_ssize_t" []) (.int 2))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "ctypes object structure too deep")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "cp" (.binop .add (.var "cp") (.call "sprintf" [(.var "cp"), (.str ":%x"), (.field (.var "target") "b_index")]))) (.assignLocal "target" (.field (.var "target") "b_base")))))) (.ret (.call "PyUnicode_FromStringAndSize" [(.var "string"), (.binop .sub (.var "cp") (.var "string"))]))))) }

def c_Modules__ctypes__ctypes_c_unique_key_L2938_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_target : Nat) (a_index : CVal),
    (let s_1 := defaultCEnv "sprintf" [CVal.null, (CVal.str "%x"), a_index] h; let s_2 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, (evalBinOp .sub (evalBinOp .add CVal.null s_1.1) CVal.null)] s_1.2; (((s_1.2.fields o_target "b_base")).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_unique_key_L2938_fn (fuel + 2)) [(CVal.ptr o_target), a_index] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sprintf" [CVal.null, (CVal.str "%x"), a_index] h; (((s_1.2.fields o_target "b_base")).truthy = true → ((evalBinOp .lt (evalBinOp .sub (evalBinOp .sub (CVal.opaque "sizeof_" []) (evalBinOp .sub (evalBinOp .add CVal.null s_1.1) CVal.null)) (CVal.int 1)) (evalBinOp .mul (CVal.opaque "sizeof_Py_ssize_t" []) (CVal.int 2)))).truthy = true → ((callCFuncHeap (c_Modules__ctypes__ctypes_c_unique_key_L2938_fn (fuel + 2)) [(CVal.ptr o_target), a_index] h).exc.isSome = true ∧ callCFuncRet (c_Modules__ctypes__ctypes_c_unique_key_L2938_fn (fuel + 2)) [(CVal.ptr o_target), a_index] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "sprintf" [CVal.null, (CVal.str "%x"), a_index] h; let s_2 := defaultCEnv "sprintf" [(evalBinOp .add CVal.null s_1.1), (CVal.str ":%x"), (s_1.2.fields o_target "b_index")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, (evalBinOp .sub (evalBinOp .add (evalBinOp .add CVal.null s_1.1) s_2.1) CVal.null)] s_2.2; (((s_1.2.fields o_target "b_base")).truthy = true → ((evalBinOp .lt (evalBinOp .sub (evalBinOp .sub (CVal.opaque "sizeof_" []) (evalBinOp .sub (evalBinOp .add CVal.null s_1.1) CVal.null)) (CVal.int 1)) (evalBinOp .mul (CVal.opaque "sizeof_Py_ssize_t" []) (CVal.int 2)))).truthy = false → ((fieldVal s_2.2 (s_2.2.fields o_target "b_base") "b_base")).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_unique_key_L2938_fn (fuel + 2)) [(CVal.ptr o_target), a_index] h = s_3.1)))

theorem c_Modules__ctypes__ctypes_c_unique_key_L2938_thm : c_Modules__ctypes__ctypes_c_unique_key_L2938_spec := by unfold c_Modules__ctypes__ctypes_c_unique_key_L2938_spec c_Modules__ctypes__ctypes_c_unique_key_L2938_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:2961-2991` (`KeepRef_lock_held`). -/
def c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn : CFunc :=
  { name := "KeepRef_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2961
    lineEnd := 2991
    params := ["target", "index", "keep"]
    body := (.seq (.ifElse (.binop .eq (.var "keep") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.unop .addr (.opaque "Py_None" []))])) (.ret (.int 0))) .nop) (.seq (.callAssign "ob" "PyCData_GetContainer" [(.var "target")]) (.seq (.ifElse (.binop .eq (.var "ob") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keep")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "ob") "b_objects") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.field (.var "ob") "b_objects"), (.unop .addr (.var "PyDict_Type"))]))) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "ob") "b_objects"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "keep")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0))) .nop) (.seq (.callAssign "key" "unique_key" [(.var "target"), (.var "index")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keep")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "PyDict_SetItem" [(.field (.var "ob") "b_objects"), (.var "key"), (.var "keep")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keep")])) (.ret (.var "result"))))))))))) }

def c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_index : CVal) (a_keep : CVal),
    (((evalBinOp .eq a_keep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn [a_target, a_index, a_keep] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyCData_GetContainer" [a_target] h; (((evalBinOp .eq a_keep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn [a_target, a_index, a_keep] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCData_GetContainer" [a_target] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(fieldVal s_1.2 s_1.1 "b_objects"), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq a_keep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "b_objects") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn [a_target, a_index, a_keep] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCData_GetContainer" [a_target] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(fieldVal s_1.2 s_1.1 "b_objects"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "unique_key" [a_target, a_index] s_2.2; (((evalBinOp .eq a_keep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "b_objects") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn [a_target, a_index, a_keep] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCData_GetContainer" [a_target] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(fieldVal s_1.2 s_1.1 "b_objects"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "unique_key" [a_target, a_index] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [(fieldVal s_3.2 s_1.1 "b_objects"), s_3.1, a_keep] s_3.2; (((evalBinOp .eq a_keep (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 s_1.1 "b_objects") (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn [a_target, a_index, a_keep] h = s_4.1)))

theorem c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_thm : c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_spec := by unfold c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_spec c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3161-3186` (`_ctypes_PyCData___reduce___impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn : CFunc :=
  { name := "_ctypes_PyCData___reduce___impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3161
    lineEnd := 3186
    params := ["myself", "cls"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.seq (.callAssign "st" "get_module_state_by_class" [(.var "cls")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "myself"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .band (.field (.var "info") "flags") (.binop .bor (.int 256) (.int 512))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "ctypes objects containing pointers cannot be pickled")])) (.ret (.int 0))) .nop) (.seq (.callAssign "dict" "PyObject_GetAttrString" [(.var "myself"), (.str "__dict__")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "bytes" "PyBytes_FromStringAndSize" [(.field (.var "self") "b_ptr"), (.field (.var "self") "b_size")]) (.ret (.call "Py_BuildValue" [(.str "O(O(NN))"), (.field (.var "st") "_unpickle"), (.call "_Py_TYPE_impl" [(.var "myself")]), (.var "dict"), (.var "bytes")])))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromObject" [s_1.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn [(CVal.ptr o_myself), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromObject" [s_1.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_2.2 CVal.null "flags") (evalBinOp .bor (CVal.int 256) (CVal.int 512)))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn [(CVal.ptr o_myself), a_cls] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn [(CVal.ptr o_myself), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromObject" [s_1.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttrString" [(CVal.ptr o_myself), (CVal.str "__dict__")] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_2.2 CVal.null "flags") (evalBinOp .bor (CVal.int 256) (CVal.int 512)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn [(CVal.ptr o_myself), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromObject" [s_1.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttrString" [(CVal.ptr o_myself), (CVal.str "__dict__")] s_2.2; let s_4 := defaultCEnv "PyBytes_FromStringAndSize" [(s_3.2.fields o_myself "b_ptr"), (s_3.2.fields o_myself "b_size")] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] s_4.2; let s_6 := defaultCEnv "Py_BuildValue" [(CVal.str "O(O(NN))"), (fieldVal s_4.2 s_1.1 "_unpickle"), s_5.1, s_3.1, s_4.1] s_5.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_2.2 CVal.null "flags") (evalBinOp .bor (CVal.int 256) (CVal.int 512)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn [(CVal.ptr o_myself), a_cls] h = s_6.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_thm : c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_spec c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3304-3344` (`PyCData_FromBaseObj`). -/
def c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_fn : CFunc :=
  { name := "PyCData_FromBaseObj"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3304
    lineEnd := 3344
    params := ["st", "type", "base", "index", "adr"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "abstract class")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "stginfo_set_dict_final" [(.var "info")])) (.seq (.callAssign "cmem" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cmem") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "cmem") "b_length" (.field (.var "info") "length")) (.seq (.assignField (.var "cmem") "b_size" (.field (.var "info") "size")) (.seq (.ifElse (.var "base") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "cmem") "b_ptr" (.var "adr")) (.seq (.assignField (.var "cmem") "b_needsfree" (.int 0)) (.seq (.assignField (.var "cmem") "b_base" (.call "_Py_NewRef" [(.var "base")])) (.assignField (.var "cmem") "b_index" (.var "index")))))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "PyCData_MallocBuffer" [(.var "cmem"), (.var "info")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cmem")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memcpy" [(.field (.var "cmem") "b_ptr"), (.var "adr"), (.field (.var "info") "size")])) (.assignField (.var "cmem") "b_index" (.var "index"))))) (.ret (.var "cmem")))))))))))) }

def c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_type : CVal) (a_base : CVal) (a_index : CVal) (a_adr : CVal),
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_fn [a_st, a_type, a_base, a_index, a_adr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_fn [a_st, a_type, a_base, a_index, a_adr] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_fn [a_st, a_type, a_base, a_index, a_adr] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_thm : c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_spec c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3350-3381` (`PyCData_AtAddress`). -/
def c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn : CFunc :=
  { name := "PyCData_AtAddress"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3350
    lineEnd := 3381
    params := ["st", "type", "buf"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "ctypes.cdata"), (.str "n"), (.var "buf")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "abstract class")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "stginfo_set_dict_final" [(.var "info")])) (.seq (.callAssign "pd" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "pd")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "pd") "b_ptr" (.var "buf")) (.seq (.assignField (.var "pd") "b_length" (.field (.var "info") "length")) (.seq (.assignField (.var "pd") "b_size" (.field (.var "info") "size")) (.ret (.var "pd"))))))))))))) }

def c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_type : CVal) (a_buf : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "ctypes.cdata"), (CVal.str "n"), a_buf] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn [a_st, a_type, a_buf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "ctypes.cdata"), (CVal.str "n"), a_buf] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn [a_st, a_type, a_buf] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "ctypes.cdata"), (CVal.str "n"), a_buf] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn [a_st, a_type, a_buf] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn [a_st, a_type, a_buf] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_thm : c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_spec c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3399-3422` (`PyCData_get`). -/
def c_Modules__ctypes__ctypes_c_PyCData_get_L3399_fn : CFunc :=
  { name := "PyCData_get"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3399
    lineEnd := 3422
    params := ["st", "type", "getfunc", "src", "index", "size", "adr"]
    body := (.seq (.ifElse (.var "getfunc") (.seq (.callAssign "res" "getfunc" [(.var "adr"), (.var "size")]) (.ret (.var "res"))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .and (.var "info") (.field (.var "info") "getfunc")) (.unop .not (.call "_ctypes_simple_instance" [(.var "st"), (.var "type")]))) (.seq (.callAssign "res" "getfunc" [(.var "adr"), (.var "size")]) (.ret (.var "res"))) .nop) (.ret (.call "PyCData_FromBaseObj" [(.var "st"), (.var "type"), (.var "src"), (.var "index"), (.var "adr")])))))) }

def c_Modules__ctypes__ctypes_c_PyCData_get_L3399_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_type : CVal) (a_getfunc : CVal) (a_src : CVal) (a_index : CVal) (a_size : CVal) (a_adr : CVal),
    (let s_1 := defaultCEnv "getfunc" [a_adr, a_size] h; ((a_getfunc).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_get_L3399_fn [a_st, a_type, a_getfunc, a_src, a_index, a_size, a_adr] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; ((a_getfunc).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_get_L3399_fn [a_st, a_type, a_getfunc, a_src, a_index, a_size, a_adr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_ctypes_simple_instance" [a_st, a_type] s_1.2; let s_3 := defaultCEnv "getfunc" [a_adr, a_size] s_2.2; ((a_getfunc).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and CVal.null (fieldVal s_1.2 CVal.null "getfunc")) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_get_L3399_fn [a_st, a_type, a_getfunc, a_src, a_index, a_size, a_adr] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_ctypes_simple_instance" [a_st, a_type] s_1.2; let s_3 := defaultCEnv "PyCData_FromBaseObj" [a_st, a_type, a_src, a_index, a_adr] s_2.2; ((a_getfunc).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and CVal.null (fieldVal s_1.2 CVal.null "getfunc")) (evalUnOp .not s_2.1))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_get_L3399_fn [a_st, a_type, a_getfunc, a_src, a_index, a_size, a_adr] h = s_3.1)))

theorem c_Modules__ctypes__ctypes_c_PyCData_get_L3399_thm : c_Modules__ctypes__ctypes_c_PyCData_get_L3399_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_get_L3399_spec c_Modules__ctypes__ctypes_c_PyCData_get_L3399_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3583-3614` (`generic_pycdata_new`). -/
def c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_fn : CFunc :=
  { name := "generic_pycdata_new"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3583
    lineEnd := 3614
    params := ["st", "type", "args", "kwds"]
    body := (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "abstract class")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "stginfo_set_dict_final" [(.var "info")])) (.seq (.callAssign "obj" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "obj")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "obj") "b_base" (.int 0)) (.seq (.assignField (.var "obj") "b_index" (.int 0)) (.seq (.assignField (.var "obj") "b_objects" (.int 0)) (.seq (.assignField (.var "obj") "b_length" (.field (.var "info") "length")) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "PyCData_MallocBuffer" [(.var "obj"), (.var "info")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.int 0))) .nop) (.ret (.var "obj")))))))))))) }

def c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_fn [a_st, a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStgInfo_FromType" [a_st, a_type, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_fn [a_st, a_type, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_fn [a_st, a_type, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_thm : c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_spec := by unfold c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_spec c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3621-3630` (`atomic_xsetref`). -/
def c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_fn : CFunc :=
  { name := "atomic_xsetref"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3621
    lineEnd := 3630
    params := ["field", "value"]
    body := (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.unop .deref (.var "field")))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "value")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) }

def c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_spec : Prop :=
  ∀ (h : CHeap) (a_field : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (evalUnOp .deref a_field)))] h; ((callCFuncHeap c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_fn [a_field, a_value] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_fn [a_field, a_value] h).exc = (s_1.2).exc))

theorem c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_thm : c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_spec := by unfold c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_spec c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3709-3735` (`_ctypes_CFuncPtr_restype_set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn : CFunc :=
  { name := "_ctypes_CFuncPtr_restype_set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3709
    lineEnd := 3735
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "restype")), (.int 0)])) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "checker")), (.int 0)])) (.ret (.int 0)))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "value"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "value") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.var "info"))) (.unop .not (.call "PyCallable_Check" [(.var "value")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "restype must be a type, a callable, or None")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "value"), (.unop .addr (.opaque "_Py_ID:_check_retval_" [])), (.unop .addr (.var "checker"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "value")])) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "checker")), (.var "checker")])) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "restype")), (.var "value")])) (.ret (.int 0)))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromType" [s_3.1, a_value, (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromType" [s_3.1, a_value, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyCallable_Check" [a_value] s_4.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne a_value (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalUnOp .not CVal.null)) (evalUnOp .not s_5.1))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromType" [s_3.1, a_value, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyCallable_Check" [a_value] s_4.2; let s_6 := defaultCEnv "PyObject_GetOptionalAttr" [a_value, (evalUnOp .addr (CVal.opaque "_Py_ID:_check_retval_" [])), (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne a_value (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalUnOp .not CVal.null)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromType" [s_3.1, a_value, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyCallable_Check" [a_value] s_4.2; let s_6 := defaultCEnv "PyObject_GetOptionalAttr" [a_value, (evalUnOp .addr (CVal.opaque "_Py_ID:_check_retval_" [])), (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne a_value (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalUnOp .not CVal.null)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_thm : c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_spec c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3746-3763` (`_ctypes_CFuncPtr_restype_get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_fn : CFunc :=
  { name := "_ctypes_CFuncPtr_restype_get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3746
    lineEnd := 3763
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "restype") (.ret (.call "_Py_NewRef" [(.field (.var "self") "restype")])) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.field (.var "info") "restype") (.ret (.call "_Py_NewRef" [(.field (.var "info") "restype")])) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Py_NewRef" [(h.fields o_self "restype")] h; (((h.fields o_self "restype")).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_fn [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((h.fields o_self "restype")).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(fieldVal s_4.2 CVal.null "restype")] s_4.2; (((h.fields o_self "restype")).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((fieldVal s_4.2 CVal.null "restype")).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_fn [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((h.fields o_self "restype")).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((fieldVal s_4.2 CVal.null "restype")).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_thm : c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_spec c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3773-3797` (`_ctypes_CFuncPtr_argtypes_set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_fn : CFunc :=
  { name := "_ctypes_CFuncPtr_argtypes_set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3773
    lineEnd := 3797
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.int 0)) (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "argtypes")), (.int 0)])) (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "converters")), (.int 0)]))) (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "self")]) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "type")])]) (.seq (.callAssign "converters" "converters_from_argtypes" [(.var "st"), (.var "value")]) (.seq (.ifElse (.unop .not (.var "converters")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "_validate_paramflags" [(.var "st"), (.var "type"), (.field (.var "self") "paramflags"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "converters")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "converters")), (.var "converters")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "value")])) (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "argtypes")), (.var "value")])))))))))) (.ret (.int 0))) }

def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "converters_from_argtypes" [s_3.1, a_value] s_3.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "converters_from_argtypes" [s_3.1, a_value] s_3.2; let s_5 := defaultCEnv "_validate_paramflags" [s_3.1, s_1.1, (s_4.2.fields o_self "paramflags"), a_value] s_4.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "converters_from_argtypes" [s_3.1, a_value] s_3.2; let s_5 := defaultCEnv "_validate_paramflags" [s_3.1, s_1.1, (s_4.2.fields o_self "paramflags"), a_value] s_4.2; (((evalBinOp .or (evalBinOp .eq a_value (CVal.int 0)) (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_thm : c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_spec c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3808-3825` (`_ctypes_CFuncPtr_argtypes_get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_fn : CFunc :=
  { name := "_ctypes_CFuncPtr_argtypes_get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3808
    lineEnd := 3825
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "argtypes") (.ret (.call "_Py_NewRef" [(.field (.var "self") "argtypes")])) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.field (.var "info") "argtypes") (.ret (.call "_Py_NewRef" [(.field (.var "info") "argtypes")])) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Py_NewRef" [(h.fields o_self "argtypes")] h; (((h.fields o_self "argtypes")).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_fn [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((h.fields o_self "argtypes")).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(fieldVal s_4.2 CVal.null "argtypes")] s_4.2; (((h.fields o_self "argtypes")).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((fieldVal s_4.2 CVal.null "argtypes")).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_fn [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((h.fields o_self "argtypes")).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((fieldVal s_4.2 CVal.null "argtypes")).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_thm : c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_spec c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3890-3917` (`_check_outarg_type`). -/
def c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn : CFunc :=
  { name := "_check_outarg_type"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3890
    lineEnd := 3917
    params := ["st", "arg", "index"]
    body := (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "arg"), (.field (.var "st") "PyCPointerType_Type")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "arg"), (.field (.var "st") "PyCArrayType_Type")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "arg"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .and (.var "info") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "info") "proto")]), (.binop .shl (.int 1) (.int 28))])) (.call "strchr" [(.str "PzZ"), (.index (.call "PyUnicode_AsUTF8" [(.field (.var "info") "proto")]) (.int 0))])) (.ret (.int 1)) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'out' parameter %d must be a pointer type, not %s"), (.var "index"), (.ite (.call "PyType_Check" [(.var "arg")]) (.field (.var "arg") "tp_name") (.field (.call "_Py_TYPE_impl" [(.var "arg")]) "tp_name"))])) (.ret (.int 0))))))) }

def c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_arg : Nat) (a_index : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn [(CVal.ptr o_st), (CVal.ptr o_arg), a_index] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (s_1.2.fields o_st "PyCArrayType_Type")] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn [(CVal.ptr o_st), (CVal.ptr o_arg), a_index] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (s_1.2.fields o_st "PyCArrayType_Type")] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), (CVal.ptr o_arg), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn [(CVal.ptr o_st), (CVal.ptr o_arg), a_index] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (s_1.2.fields o_st "PyCArrayType_Type")] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), (CVal.ptr o_arg), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [(fieldVal s_3.2 CVal.null "proto")] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "PyUnicode_AsUTF8" [(fieldVal s_5.2 CVal.null "proto")] s_5.2; let s_7 := defaultCEnv "strchr" [(CVal.str "PzZ"), (indexVal s_5.2 s_6.1 (CVal.int 0))] s_5.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and CVal.null s_5.1) s_7.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn [(CVal.ptr o_st), (CVal.ptr o_arg), a_index] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (h.fields o_st "PyCPointerType_Type")] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (s_1.2.fields o_st "PyCArrayType_Type")] s_1.2; let s_3 := defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), (CVal.ptr o_arg), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [(fieldVal s_3.2 CVal.null "proto")] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_4.2; let s_6 := defaultCEnv "PyUnicode_AsUTF8" [(fieldVal s_5.2 CVal.null "proto")] s_5.2; let s_7 := defaultCEnv "strchr" [(CVal.str "PzZ"), (indexVal s_5.2 s_6.1 (CVal.int 0))] s_5.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and CVal.null s_5.1) s_7.1)).truthy = false → ((callCFuncHeap c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn [(CVal.ptr o_st), (CVal.ptr o_arg), a_index] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn [(CVal.ptr o_st), (CVal.ptr o_arg), a_index] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_thm : c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_spec := by unfold c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_spec c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:3990-4013` (`_get_name`). -/
def c_Modules__ctypes__ctypes_c__get_name_L3990_fn : CFunc :=
  { name := "_get_name"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3990
    lineEnd := 4013
    params := ["obj", "arg"]
    body := (.seq (.assignLocal "pname" (.var "arg")) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 27))]) (.seq (.exprStmt (.call "PyBytes_AS_STRING" [(.var "obj")])) (.ret (.ite (.unop .deref (.var "pname")) (.int 1) (.int 0)))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.exprStmt (.call "PyUnicode_AsUTF8" [(.var "obj")])) (.ret (.ite (.unop .deref (.var "pname")) (.int 1) (.int 0)))) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "function name must be string, bytes object or integer")])) (.ret (.int 0)))))) }

def c_Modules__ctypes__ctypes_c__get_name_L3990_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; let s_3 := defaultCEnv "PyBytes_AS_STRING" [a_obj] s_2.2; ((s_2.1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__get_name_L3990_fn [a_obj, a_arg] h = (if ((evalUnOp .deref a_arg)).truthy then ((CVal.int 1), s_3.2) else ((CVal.int 0), s_3.2)).1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_AsUTF8" [a_obj] s_4.2; ((s_2.1).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__get_name_L3990_fn [a_obj, a_arg] h = (if ((evalUnOp .deref a_arg)).truthy then ((CVal.int 1), s_5.2) else ((CVal.int 0), s_5.2)).1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → ((callCFuncHeap c_Modules__ctypes__ctypes_c__get_name_L3990_fn [a_obj, a_arg] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__get_name_L3990_fn [a_obj, a_arg] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c__get_name_L3990_thm : c_Modules__ctypes__ctypes_c__get_name_L3990_spec := by unfold c_Modules__ctypes__ctypes_c__get_name_L3990_spec c_Modules__ctypes__ctypes_c__get_name_L3990_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:4294-4315` (`_byref`). -/
def c_Modules__ctypes__ctypes_c__byref_L4294_fn : CFunc :=
  { name := "_byref"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 4294
    lineEnd := 4315
    params := ["st", "obj"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "obj"), (.field (.var "st") "PyCData_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected CData instance")])) (.ret (.int 0))) .nop) (.seq (.callAssign "parg" "PyCArgObject_new" [(.var "st")]) (.seq (.ifElse (.binop .eq (.var "parg") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "parg") "tag" (.str "P")) (.seq (.assignField (.var "parg") "pffi_type" (.unop .addr (.var "ffi_type_pointer"))) (.seq (.assignField (.var "parg") "obj" (.var "obj")) (.seq (.assignField (.field (.var "parg") "value") "p" (.field (.var "obj") "b_ptr")) (.ret (.var "parg"))))))))) }

def c_Modules__ctypes__ctypes_c__byref_L4294_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_obj : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCData_Type")] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__byref_L4294_fn [(CVal.ptr o_st), (CVal.ptr o_obj)] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__byref_L4294_fn [(CVal.ptr o_st), (CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCData_Type")] h; let s_2 := defaultCEnv "PyCArgObject_new" [(CVal.ptr o_st)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__byref_L4294_fn [(CVal.ptr o_st), (CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCData_Type")] h; let s_2 := defaultCEnv "PyCArgObject_new" [(CVal.ptr o_st)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__byref_L4294_fn [(CVal.ptr o_st), (CVal.ptr o_obj)] h = s_2.1)))

theorem c_Modules__ctypes__ctypes_c__byref_L4294_thm : c_Modules__ctypes__ctypes_c__byref_L4294_spec := by unfold c_Modules__ctypes__ctypes_c__byref_L4294_spec c_Modules__ctypes__ctypes_c__byref_L4294_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:4368-4530` (`_build_callargs`). -/
def c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn (fuel : Nat) : CFunc :=
  { name := "_build_callargs"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 4368
    lineEnd := 4530
    params := ["st", "self", "argtypes", "inargs", "kwds", "poutmask", "pinoutmask", "pnumretvals"]
    body := (.seq (.assignLocal "paramflags" (.field (.var "self") "paramflags")) (.seq (.assignLocal "inargs_index" (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "argtypes") (.int 0)) (.binop .eq (.var "paramflags") (.int 0))) (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "argtypes")]) (.int 0))) (.ret (.call "_Py_NewRef" [(.var "inargs")])) .nop) (.seq (.callAssign "len" "PyTuple_GET_SIZE" [(.var "argtypes")]) (.seq (.callAssign "callargs" "PyTuple_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "callargs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "item" (.index (.field (.var "paramflags") "ob_item") (.var "i"))) (.seq (.assignLocal "name" (.int 0)) (.seq (.assignLocal "defval" (.int 0)) (.seq (.callAssign "tsize" "PyTuple_GET_SIZE" [(.var "item")]) (.seq (.callAssign "flag" "PyLong_AsUnsignedLongMask" [(.index (.field (.var "item") "ob_item") (.int 0))]) (.seq (.assignLocal "name" (.ite (.binop .gt (.var "tsize") (.int 1)) (.index (.field (.var "item") "ob_item") (.int 1)) (.int 0))) (.seq (.assignLocal "defval" (.ite (.binop .gt (.var "tsize") (.int 2)) (.index (.field (.var "item") "ob_item") (.int 2)) (.int 0))) (.switch (.binop .band (.var "flag") (.binop .bor (.binop .bor (.int 1) (.int 2)) (.int 4))) [(0, (.seq (.ifElse (.binop .eq (.var "ob") (.int 0)) .nop .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "callargs"), (.var "i"), (.var "ob")])))), (2, (.seq (.ifElse (.var "defval") (.seq (.exprStmt (.call "Py_INCREF" [(.var "defval")])) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "callargs"), (.var "i"), (.var "defval")]))) .nop) (.seq (.assignLocal "ob" (.index (.field (.var "argtypes") "ob_item") (.var "i"))) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "ob"), (.unop .addr (.var "info"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "NULL stginfo unexpected")])) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "info") "proto")]), (.binop .shl (.int 1) (.int 28))]) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%s 'out' parameter must be passed as default value"), (.field (.var "ob") "tp_name")])) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "ob"), (.field (.var "st") "PyCArrayType_Type")]) (.callAssign "ob" "_PyObject_CallNoArgs" [(.var "ob")]) (.callAssign "ob" "_PyObject_CallNoArgs" [(.field (.var "info") "proto")])) (.seq (.ifElse (.binop .eq (.var "ob") (.int 0)) .nop .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "callargs"), (.var "i"), (.var "ob")]))))))))))] (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "paramflag %u not yet implemented"), (.var "flag")])))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "actual_args" (.binop .add (.call "PyTuple_GET_SIZE" [(.var "inargs")]) (.ite (.var "kwds") (.call "PyDict_GET_SIZE" [(.var "kwds")]) (.int 0)))) (.seq (.ifElse (.binop .ne (.var "actual_args") (.var "inargs_index")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "call takes exactly %d arguments (%zd given)"), (.var "inargs_index"), (.var "actual_args")])) .nop) (.seq (.ret (.var "callargs")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callargs")])) (.ret (.int 0)))))))))))))))) }

def c_Modules__ctypes__ctypes_c__build_callargs_L4368_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_st : Nat) (o_self : Nat) (o_argtypes : Nat) (a_inargs : CVal) (a_kwds : CVal) (a_poutmask : CVal) (a_pinoutmask : CVal) (a_pnumretvals : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] h; let s_2 := defaultCEnv "_Py_NewRef" [a_inargs] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_argtypes) (CVal.int 0)) (evalBinOp .eq (h.fields o_self "paramflags") (CVal.int 0))) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_argtypes), a_inargs, a_kwds, a_poutmask, a_pinoutmask, a_pnumretvals] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_argtypes) (CVal.int 0)) (evalBinOp .eq (h.fields o_self "paramflags") (CVal.int 0))) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_argtypes), a_inargs, a_kwds, a_poutmask, a_pinoutmask, a_pnumretvals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [a_inargs] s_3.2; let s_5 := defaultCEnv "PyDict_GET_SIZE" [a_kwds] s_4.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_argtypes) (CVal.int 0)) (evalBinOp .eq (h.fields o_self "paramflags") (CVal.int 0))) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → ((evalBinOp .ne (evalBinOp .add s_4.1 (if (a_kwds).truthy then (s_5.1, s_5.2) else ((CVal.int 0), s_4.2)).1) (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_argtypes), a_inargs, a_kwds, a_poutmask, a_pinoutmask, a_pnumretvals] h).exc.isSome = true ∧ callCFuncRet (c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_argtypes), a_inargs, a_kwds, a_poutmask, a_pinoutmask, a_pnumretvals] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_argtypes)] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [a_inargs] s_3.2; let s_5 := defaultCEnv "PyDict_GET_SIZE" [a_kwds] s_4.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq (CVal.ptr o_argtypes) (CVal.int 0)) (evalBinOp .eq (h.fields o_self "paramflags") (CVal.int 0))) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → ((evalBinOp .ne (evalBinOp .add s_4.1 (if (a_kwds).truthy then (s_5.1, s_5.2) else ((CVal.int 0), s_4.2)).1) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_argtypes), a_inargs, a_kwds, a_poutmask, a_pinoutmask, a_pnumretvals] h = s_3.1)))

theorem c_Modules__ctypes__ctypes_c__build_callargs_L4368_thm : c_Modules__ctypes__ctypes_c__build_callargs_L4368_spec := by unfold c_Modules__ctypes__ctypes_c__build_callargs_L4368_spec c_Modules__ctypes__ctypes_c__build_callargs_L4368_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:4998-5016` (`Array_init`). -/
def c_Modules__ctypes__ctypes_c_Array_init_L4998_fn (fuel : Nat) : CFunc :=
  { name := "Array_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 4998
    lineEnd := 5016
    params := ["self", "args", "kw"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "args not a tuple?")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "v" (.index (.field (.var "args") "ob_item") (.var "i"))) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "PySequence_SetItem" [(.var "self"), (.var "i"), (.var "v")])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Modules__ctypes__ctypes_c_Array_init_L4998_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (o_args : Nat) (a_kw : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap (c_Modules__ctypes__ctypes_c_Array_init_L4998_fn (fuel + 2)) [a_self, (CVal.ptr o_args), a_kw] h).exc.isSome = true ∧ callCFuncRet (c_Modules__ctypes__ctypes_c_Array_init_L4998_fn (fuel + 2)) [a_self, (CVal.ptr o_args), a_kw] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_Array_init_L4998_fn (fuel + 2)) [a_self, (CVal.ptr o_args), a_kw] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_2.2; let s_4 := defaultCEnv "PySequence_SetItem" [a_self, (CVal.int 0), (indexVal s_3.2 (s_3.2.fields o_args "ob_item") (CVal.int 0))] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_4.1)).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c_Array_init_L4998_fn (fuel + 2)) [a_self, (CVal.ptr o_args), a_kw] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] s_2.2; let s_4 := defaultCEnv "PySequence_SetItem" [a_self, (CVal.int 0), (indexVal s_3.2 (s_3.2.fields o_args "ob_item") (CVal.int 0))] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_4.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_3.1)).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_Array_init_L4998_fn (fuel + 2)) [a_self, (CVal.ptr o_args), a_kw] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_Array_init_L4998_thm : c_Modules__ctypes__ctypes_c_Array_init_L4998_spec := by unfold c_Modules__ctypes__ctypes_c_Array_init_L4998_spec c_Modules__ctypes__ctypes_c_Array_init_L4998_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5019-5046` (`Array_item_lock_held`). -/
def c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn : CFunc :=
  { name := "Array_item_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5019
    lineEnd := 5046
    params := ["myself", "index"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.seq (.ifElse (.binop .or (.binop .lt (.var "index") (.int 0)) (.binop .ge (.var "index") (.field (.var "self") "b_length"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_IndexError"), (.str "invalid index")])) (.ret (.int 0))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "myself"), (.unop .addr (.var "stginfo"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "size" (.binop .div (.field (.var "stginfo") "size") (.field (.var "stginfo") "length"))) (.seq (.assignLocal "offset" (.binop .mul (.var "index") (.var "size"))) (.ret (.call "PyCData_get" [(.var "st"), (.field (.var "stginfo") "proto"), (.field (.var "stginfo") "getfunc"), (.var "myself"), (.var "index"), (.var "size"), (.binop .add (.field (.var "self") "b_ptr") (.var "offset"))])))))))) }

def c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat) (a_index : CVal),
    (((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index (h.fields o_myself "b_length")))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn [(CVal.ptr o_myself), a_index] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn [(CVal.ptr o_myself), a_index] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index (h.fields o_myself "b_length")))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn [(CVal.ptr o_myself), a_index] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyCData_get" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (fieldVal s_4.2 CVal.null "getfunc"), (CVal.ptr o_myself), a_index, (evalBinOp .div (fieldVal s_4.2 CVal.null "size") (fieldVal s_4.2 CVal.null "length")), (evalBinOp .add (s_4.2.fields o_myself "b_ptr") (evalBinOp .mul a_index (evalBinOp .div (fieldVal s_4.2 CVal.null "size") (fieldVal s_4.2 CVal.null "length"))))] s_4.2; (((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index (h.fields o_myself "b_length")))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn [(CVal.ptr o_myself), a_index] h = s_5.1)))

theorem c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_thm : c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_spec := by unfold c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_spec c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromUCS2-L2195"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_FromUCS2"]
    statement := "_PyUnicode_FromUCS2 satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/unicodeobject.c:2195-2218"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_FromUCS2_L2195_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Copy-L2435"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_Copy"]
    statement := "_PyUnicode_Copy satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:2435-2455"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_Copy_L2435_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-copy-as-widechar-L3243"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_copy_as_widechar"]
    statement := "unicode_copy_as_widechar satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/unicodeobject.c:3243-3285"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_copy_as_widechar_L3243_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsWideChar-L3298"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AsWideChar"]
    statement := "PyUnicode_AsWideChar satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/unicodeobject.c:3298-3337"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AsWideChar_L3298_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-WideCharString-Opt-Converter-L3410"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_WideCharString_Opt_Converter"]
    statement := "_PyUnicode_WideCharString_Opt_Converter satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/unicodeobject.c:3410-3433"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_WideCharString_Opt_Converter_L3410_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyDict-SetItemProxy-L219"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyDict_SetItemProxy"]
    statement := "PyDict_SetItemProxy satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:219-244"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyDict_SetItemProxy_L219_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-alloc-format-string-L331"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_alloc_format_string"]
    statement := "_ctypes_alloc_format_string satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:331-354"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_alloc_format_string_L331_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CType-Type-sizeof-impl-L542"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CType_Type___sizeof___impl"]
    statement := "_ctypes_CType_Type___sizeof___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:542-564"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CType_Type___sizeof___impl_L542_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CType-Type-pointer-type-get-impl-L573"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CType_Type___pointer_type___get_impl"]
    statement := "_ctypes_CType_Type___pointer_type___get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:573-597"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___get_impl_L573_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CType-Type-pointer-type-set-impl-L607"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CType_Type___pointer_type___set_impl"]
    statement := "_ctypes_CType_Type___pointer_type___set_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:607-623"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CType_Type___pointer_type___set_impl_L607_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-CDataType-from-buffer-copy-impl-L949"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["CDataType_from_buffer_copy_impl"]
    statement := "CDataType_from_buffer_copy_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:949-983"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_spec
    thm := some ``c_Modules__ctypes__ctypes_c_CDataType_from_buffer_copy_impl_L949_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCPointerType-SetProto-L1234"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCPointerType_SetProto"]
    statement := "PyCPointerType_SetProto satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1234-1275"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCPointerType_SetProto_L1234_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCPointerType-paramfunc-L1278"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCPointerType_paramfunc"]
    statement := "PyCPointerType_paramfunc satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1278-1292"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCPointerType_paramfunc_L1278_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCArrayType-paramfunc-L1699"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCArrayType_paramfunc"]
    statement := "PyCArrayType_paramfunc satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1699-1710"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCArrayType_paramfunc_L1699_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCSimpleType-paramfunc-L2312"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCSimpleType_paramfunc"]
    statement := "PyCSimpleType_paramfunc satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:2312-2340"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCSimpleType_paramfunc_L2312_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCFuncPtrType-paramfunc-L2827"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCFuncPtrType_paramfunc"]
    statement := "PyCFuncPtrType_paramfunc satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:2827-2841"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCFuncPtrType_paramfunc_L2827_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCFuncPtrType-init-L2844"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCFuncPtrType_init"]
    statement := "PyCFuncPtrType_init satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:2844-2880"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCFuncPtrType_init_L2844_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-unique-key-L2938"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["unique_key"]
    statement := "unique_key satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:2938-2958"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_unique_key_L2938_spec
    thm := some ``c_Modules__ctypes__ctypes_c_unique_key_L2938_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-KeepRef-lock-held-L2961"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["KeepRef_lock_held"]
    statement := "KeepRef_lock_held satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:2961-2991"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_spec
    thm := some ``c_Modules__ctypes__ctypes_c_KeepRef_lock_held_L2961_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-PyCData-reduce-impl-L3161"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_PyCData___reduce___impl"]
    statement := "_ctypes_PyCData___reduce___impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3161-3186"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_PyCData___reduce___impl_L3161_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-FromBaseObj-L3304"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_FromBaseObj"]
    statement := "PyCData_FromBaseObj satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3304-3344"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_FromBaseObj_L3304_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-AtAddress-L3350"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_AtAddress"]
    statement := "PyCData_AtAddress satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3350-3381"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_AtAddress_L3350_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-get-L3399"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_get"]
    statement := "PyCData_get satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3399-3422"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_get_L3399_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_get_L3399_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-generic-pycdata-new-L3583"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["generic_pycdata_new"]
    statement := "generic_pycdata_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3583-3614"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_spec
    thm := some ``c_Modules__ctypes__ctypes_c_generic_pycdata_new_L3583_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-atomic-xsetref-L3621"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["atomic_xsetref"]
    statement := "atomic_xsetref satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:3621-3630"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_spec
    thm := some ``c_Modules__ctypes__ctypes_c_atomic_xsetref_L3621_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CFuncPtr-restype-set-impl-L3709"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CFuncPtr_restype_set_impl"]
    statement := "_ctypes_CFuncPtr_restype_set_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3709-3735"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_set_impl_L3709_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CFuncPtr-restype-get-impl-L3746"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CFuncPtr_restype_get_impl"]
    statement := "_ctypes_CFuncPtr_restype_get_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3746-3763"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_restype_get_impl_L3746_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CFuncPtr-argtypes-set-impl-L3773"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CFuncPtr_argtypes_set_impl"]
    statement := "_ctypes_CFuncPtr_argtypes_set_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3773-3797"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_set_impl_L3773_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CFuncPtr-argtypes-get-impl-L3808"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CFuncPtr_argtypes_get_impl"]
    statement := "_ctypes_CFuncPtr_argtypes_get_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3808-3825"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_argtypes_get_impl_L3808_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-check-outarg-type-L3890"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_check_outarg_type"]
    statement := "_check_outarg_type satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3890-3917"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_spec
    thm := some ``c_Modules__ctypes__ctypes_c__check_outarg_type_L3890_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-get-name-L3990"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_get_name"]
    statement := "_get_name satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3990-4013"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__get_name_L3990_spec
    thm := some ``c_Modules__ctypes__ctypes_c__get_name_L3990_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-byref-L4294"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_byref"]
    statement := "_byref satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:4294-4315"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__byref_L4294_spec
    thm := some ``c_Modules__ctypes__ctypes_c__byref_L4294_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-build-callargs-L4368"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_build_callargs"]
    statement := "_build_callargs satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:4368-4530"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__build_callargs_L4368_spec
    thm := some ``c_Modules__ctypes__ctypes_c__build_callargs_L4368_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-init-L4998"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_init"]
    statement := "Array_init satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:4998-5016"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_init_L4998_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_init_L4998_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-item-lock-held-L5019"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_item_lock_held"]
    statement := "Array_item_lock_held satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5019-5046"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_item_lock_held_L5019_thm }
]

end PyLean.CWP.CWave23e
