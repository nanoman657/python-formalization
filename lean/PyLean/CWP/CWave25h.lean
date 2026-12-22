import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25h

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_io/textio.c:2530-2542` (`textiowrapper_build_cookie`). -/
def c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_fn : CFunc :=
  { name := "textiowrapper_build_cookie"
    pyFile := "Modules/_io/textio.c"
    lineStart := 2530
    lineEnd := 2542
    params := ["cookie"]
    body := (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "buffer") (.int 0)), (.unop .addr (.field (.var "cookie") "start_pos")), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "buffer") (.opaque "sizeof_Py_off_t" [])), (.unop .addr (.field (.var "cookie") "dec_flags")), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "buffer") (.binop .add (.opaque "sizeof_Py_off_t" []) (.opaque "sizeof_int" []))), (.unop .addr (.field (.var "cookie") "bytes_to_feed")), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "buffer") (.binop .add (.opaque "sizeof_Py_off_t" []) (.binop .mul (.int 2) (.opaque "sizeof_int" [])))), (.unop .addr (.field (.var "cookie") "chars_to_skip")), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "buffer") (.binop .add (.opaque "sizeof_Py_off_t" []) (.binop .mul (.int 3) (.opaque "sizeof_int" [])))), (.unop .addr (.field (.var "cookie") "need_eof")), (.opaque "sizeof_" [])])) (.ret (.call "_PyLong_FromByteArray" [(.var "buffer"), (.opaque "sizeof_" []), (.int 1), (.int 0)]))))))) }

def c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_spec : Prop :=
  ∀ (h : CHeap) (o_cookie : Nat),
    (let s_1 := defaultCEnv "memcpy" [(evalBinOp .add CVal.null (CVal.int 0)), (evalUnOp .addr (h.fields o_cookie "start_pos")), (CVal.opaque "sizeof_" [])] h; let s_2 := defaultCEnv "memcpy" [(evalBinOp .add CVal.null (CVal.opaque "sizeof_Py_off_t" [])), (evalUnOp .addr (s_1.2.fields o_cookie "dec_flags")), (CVal.opaque "sizeof_" [])] s_1.2; let s_3 := defaultCEnv "memcpy" [(evalBinOp .add CVal.null (evalBinOp .add (CVal.opaque "sizeof_Py_off_t" []) (CVal.opaque "sizeof_int" []))), (evalUnOp .addr (s_2.2.fields o_cookie "bytes_to_feed")), (CVal.opaque "sizeof_" [])] s_2.2; let s_4 := defaultCEnv "memcpy" [(evalBinOp .add CVal.null (evalBinOp .add (CVal.opaque "sizeof_Py_off_t" []) (evalBinOp .mul (CVal.int 2) (CVal.opaque "sizeof_int" [])))), (evalUnOp .addr (s_3.2.fields o_cookie "chars_to_skip")), (CVal.opaque "sizeof_" [])] s_3.2; let s_5 := defaultCEnv "memcpy" [(evalBinOp .add CVal.null (evalBinOp .add (CVal.opaque "sizeof_Py_off_t" []) (evalBinOp .mul (CVal.int 3) (CVal.opaque "sizeof_int" [])))), (evalUnOp .addr (s_4.2.fields o_cookie "need_eof")), (CVal.opaque "sizeof_" [])] s_4.2; let s_6 := defaultCEnv "_PyLong_FromByteArray" [CVal.null, (CVal.opaque "sizeof_" []), (CVal.int 1), (CVal.int 0)] s_5.2; (callCFuncRet c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_fn [(CVal.ptr o_cookie)] h = s_6.1))

theorem c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_thm : c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_spec := by unfold c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_spec c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_fn; c_wp_loop

/-- Mirror of `Modules/_io/textio.c:3422-3437` (`_io_TextIOWrapper__CHUNK_SIZE_set_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn : CFunc :=
  { name := "_io_TextIOWrapper__CHUNK_SIZE_set_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3422
    lineEnd := 3437
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.unop .neg (.int 1)))) (.ifElse (.field (.var "self") "detached") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "underlying buffer has been detached")])) (.ret (.unop .neg (.int 1)))) .nop)) (.seq (.callAssign "n" "PyNumber_AsSsize_t" [(.var "value"), (.var "PyExc_ValueError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "n") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .le (.var "n") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "a strictly positive integer is required")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "chunk_size" (.var "n")) (.ret (.int 0))))))) }

def c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_value, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_value, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .le s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyNumber_AsSsize_t" [a_value, CVal.null] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → ((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → ((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_thm : c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_spec c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-io-textio-c-textiowrapper-build-cookie-L2530"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["textiowrapper_build_cookie"]
    statement := "textiowrapper_build_cookie satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:2530-2542"
    status := .proven
    prop := ``c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_spec
    thm := some ``c_Modules__io_textio_c_textiowrapper_build_cookie_L2530_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-CHUNK-SIZE-set-impl-L3422"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper__CHUNK_SIZE_set_impl"]
    statement := "_io_TextIOWrapper__CHUNK_SIZE_set_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_io/textio.c:3422-3437"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_set_impl_L3422_thm }
]

end PyLean.CWP.CWave25h
