import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave4c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pyhash.c:149-197` (`Py_HashBuffer`). -/
def c_Python_pyhash_c_Py_HashBuffer_L149_fn : CFunc :=
  { name := "Py_HashBuffer"
    pyFile := "Python/pyhash.c"
    lineStart := 149
    lineEnd := 197
    params := ["ptr", "len"]
    body := (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "x" "hash" [(.var "ptr"), (.var "len")]) (.seq (.ifElse (.binop .eq (.var "x") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 2))) .nop) (.ret (.var "x"))))) }

def c_Python_pyhash_c_Py_HashBuffer_L149_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_len : CVal),
    (((evalBinOp .eq a_len (.int 0))).truthy = true → (callCFuncRet c_Python_pyhash_c_Py_HashBuffer_L149_fn [a_ptr, a_len] h = (.int 0))) ∧
    (((evalBinOp .eq a_len (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "hash" [a_ptr, a_len] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_pyhash_c_Py_HashBuffer_L149_fn [a_ptr, a_len] h = (evalUnOp .neg (.int 2)))) ∧
    (((evalBinOp .eq a_len (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "hash" [a_ptr, a_len] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_pyhash_c_Py_HashBuffer_L149_fn [a_ptr, a_len] h = (defaultCEnv "hash" [a_ptr, a_len] h).1))

theorem c_Python_pyhash_c_Py_HashBuffer_L149_thm : c_Python_pyhash_c_Py_HashBuffer_L149_spec := by unfold c_Python_pyhash_c_Py_HashBuffer_L149_spec c_Python_pyhash_c_Py_HashBuffer_L149_fn; c_wp

/-- Mirror of `Python/pyhash.c:215-218` (`PyHash_GetFuncDef`). -/
def c_Python_pyhash_c_PyHash_GetFuncDef_L215_fn : CFunc :=
  { name := "PyHash_GetFuncDef"
    pyFile := "Python/pyhash.c"
    lineStart := 215
    lineEnd := 218
    params := []
    body := (.ret (.unop .addr (.var "PyHash_Func"))) }

def c_Python_pyhash_c_PyHash_GetFuncDef_L215_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pyhash_c_PyHash_GetFuncDef_L215_fn [] h = (evalUnOp .addr .null)

theorem c_Python_pyhash_c_PyHash_GetFuncDef_L215_thm : c_Python_pyhash_c_PyHash_GetFuncDef_L215_spec := by unfold c_Python_pyhash_c_PyHash_GetFuncDef_L215_spec c_Python_pyhash_c_PyHash_GetFuncDef_L215_fn; c_wp

/-- Mirror of `Python/pyhash.c:472-475` (`_Py_KeyedHash`). -/
def c_Python_pyhash_c__Py_KeyedHash_L472_fn : CFunc :=
  { name := "_Py_KeyedHash"
    pyFile := "Python/pyhash.c"
    lineStart := 472
    lineEnd := 475
    params := ["key", "src", "src_sz"]
    body := (.ret (.call "siphash13" [(.var "key"), (.int 0), (.var "src"), (.var "src_sz")])) }

def c_Python_pyhash_c__Py_KeyedHash_L472_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_src : CVal) (a_src_sz : CVal),
    callCFuncRet c_Python_pyhash_c__Py_KeyedHash_L472_fn [a_key, a_src, a_src_sz] h = (defaultCEnv "siphash13" [a_key, (.int 0), a_src, a_src_sz] h).1

theorem c_Python_pyhash_c__Py_KeyedHash_L472_thm : c_Python_pyhash_c__Py_KeyedHash_L472_spec := by unfold c_Python_pyhash_c__Py_KeyedHash_L472_spec c_Python_pyhash_c__Py_KeyedHash_L472_fn; c_wp

/-- Mirror of `Python/pyhash.c:480-484` (`pysiphash`). -/
def c_Python_pyhash_c_pysiphash_L480_fn : CFunc :=
  { name := "pysiphash"
    pyFile := "Python/pyhash.c"
    lineStart := 480
    lineEnd := 484
    params := ["src", "src_sz"]
    body := (.ret (.call "siphash13" [(.field (.field (.var "_Py_HashSecret") "siphash") "k0"), (.field (.field (.var "_Py_HashSecret") "siphash") "k1"), (.var "src"), (.var "src_sz")])) }

def c_Python_pyhash_c_pysiphash_L480_spec : Prop :=
  ∀ (h : CHeap) (a_src : CVal) (a_src_sz : CVal),
    callCFuncRet c_Python_pyhash_c_pysiphash_L480_fn [a_src, a_src_sz] h = (defaultCEnv "siphash13" [(match (match .null with | CVal.ptr o => h.fields o "siphash" | v => CVal.opaque "field:siphash" [v]) with | CVal.ptr o => h.fields o "k0" | v => CVal.opaque "field:k0" [v]), (match (match .null with | CVal.ptr o => h.fields o "siphash" | v => CVal.opaque "field:siphash" [v]) with | CVal.ptr o => h.fields o "k1" | v => CVal.opaque "field:k1" [v]), a_src, a_src_sz] h).1

theorem c_Python_pyhash_c_pysiphash_L480_thm : c_Python_pyhash_c_pysiphash_L480_spec := by unfold c_Python_pyhash_c_pysiphash_L480_spec c_Python_pyhash_c_pysiphash_L480_fn; c_wp

/-- Mirror of `Python/pyhash.c:491-495` (`pysiphash`). -/
def c_Python_pyhash_c_pysiphash_L491_fn : CFunc :=
  { name := "pysiphash"
    pyFile := "Python/pyhash.c"
    lineStart := 491
    lineEnd := 495
    params := ["src", "src_sz"]
    body := (.ret (.call "siphash13" [(.field (.field (.var "_Py_HashSecret") "siphash") "k0"), (.field (.field (.var "_Py_HashSecret") "siphash") "k1"), (.var "src"), (.var "src_sz")])) }

def c_Python_pyhash_c_pysiphash_L491_spec : Prop :=
  ∀ (h : CHeap) (a_src : CVal) (a_src_sz : CVal),
    callCFuncRet c_Python_pyhash_c_pysiphash_L491_fn [a_src, a_src_sz] h = (defaultCEnv "siphash13" [(match (match .null with | CVal.ptr o => h.fields o "siphash" | v => CVal.opaque "field:siphash" [v]) with | CVal.ptr o => h.fields o "k0" | v => CVal.opaque "field:k0" [v]), (match (match .null with | CVal.ptr o => h.fields o "siphash" | v => CVal.opaque "field:siphash" [v]) with | CVal.ptr o => h.fields o "k1" | v => CVal.opaque "field:k1" [v]), a_src, a_src_sz] h).1

theorem c_Python_pyhash_c_pysiphash_L491_thm : c_Python_pyhash_c_pysiphash_L491_spec := by unfold c_Python_pyhash_c_pysiphash_L491_spec c_Python_pyhash_c_pysiphash_L491_fn; c_wp

/-- Mirror of `Modules/_io/iobase.c:172-185` (`_io__IOBase_flush_impl`). -/
def c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn : CFunc :=
  { name := "_io__IOBase_flush_impl"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 172
    lineEnd := 185
    params := ["self"]
    body := (.seq (.callAssign "closed" "iobase_is_closed" [(.var "self")]) (.seq (.ifElse (.unop .not (.var "closed")) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.ifElse (.binop .gt (.var "closed") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on closed file.")])) .nop) (.ret (.int 0))))) }

def c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalUnOp .not (defaultCEnv "iobase_is_closed" [a_self] h).1)).truthy = true → (callCFuncRet c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn [a_self] h = (.opaque "Py_None" []))) ∧
    (((evalUnOp .not (defaultCEnv "iobase_is_closed" [a_self] h).1)).truthy = false → ((evalBinOp .gt (defaultCEnv "iobase_is_closed" [a_self] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn [a_self] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn [a_self] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "iobase_is_closed" [a_self] h).1)).truthy = false → ((evalBinOp .gt (defaultCEnv "iobase_is_closed" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn [a_self] h = (.int 0)))

theorem c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_thm : c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_spec := by unfold c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_spec c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_fn; c_wp

/-- Mirror of `Modules/_io/iobase.c:250-255` (`_PyIOBase_cannot_pickle`). -/
def c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_fn : CFunc :=
  { name := "_PyIOBase_cannot_pickle"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 250
    lineEnd := 255
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot pickle '%.100s' instances"), (.call "_PyType_Name" [(.call "__cwp_Py_TYPE" [(.var "self")])])])) (.ret (.int 0))) }

def c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal),
    (callCFuncHeap c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_fn [(.ptr o_self), a_args] h).exc.isSome = true ∧
    callCFuncRet c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_fn [(.ptr o_self), a_args] h = (.int 0)

theorem c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_thm : c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_spec := by unfold c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_spec c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:2590-2597` (`bytearray_decode_impl`). -/
def c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_fn : CFunc :=
  { name := "bytearray_decode_impl"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2590
    lineEnd := 2597
    params := ["self", "encoding", "errors"]
    body := (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.callAssign "encoding" "PyUnicode_GetDefaultEncoding" []) .nop) (.ret (.call "PyUnicode_FromEncodedObject" [(.var "self"), (.var "encoding"), (.var "errors")]))) }

def c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_encoding : CVal) (a_errors : CVal),
    (((evalBinOp .eq a_encoding (.int 0))).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_fn [a_self, a_encoding, a_errors] h = (defaultCEnv "PyUnicode_FromEncodedObject" [a_self, (defaultCEnv "PyUnicode_GetDefaultEncoding" [] h).1, a_errors] (defaultCEnv "PyUnicode_GetDefaultEncoding" [] h).2).1)) ∧
    (((evalBinOp .eq a_encoding (.int 0))).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_fn [a_self, a_encoding, a_errors] h = (defaultCEnv "PyUnicode_FromEncodedObject" [a_self, a_encoding, a_errors] h).1))

theorem c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_thm : c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_spec := by unfold c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_spec c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:2631-2639` (`bytearray_join_impl`). -/
def c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_fn : CFunc :=
  { name := "bytearray_join_impl"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2631
    lineEnd := 2639
    params := ["self", "iterable_of_bytes"]
    body := (.seq (.assignField (.var "self") "ob_exports" (.binop .add (.field (.var "self") "ob_exports") (.int 1))) (.seq (.callAssign "ret" "stringlib_bytes_join" [(.var "self"), (.var "iterable_of_bytes")]) (.seq (.assignField (.var "self") "ob_exports" (.binop .sub (.field (.var "self") "ob_exports") (.int 1))) (.ret (.var "ret"))))) }

def c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_iterable_of_bytes : CVal),
    callCFuncRet c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_fn [(.ptr o_self), a_iterable_of_bytes] h = (defaultCEnv "stringlib_bytes_join" [(.ptr o_self), a_iterable_of_bytes] (h.setField o_self "ob_exports" (evalBinOp .add (h.fields o_self "ob_exports") (.int 1)))).1

theorem c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_thm : c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_spec := by unfold c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_spec c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:2699-2707` (`bytearray_fromhex_impl`). -/
def c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_fn : CFunc :=
  { name := "bytearray_fromhex_impl"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2699
    lineEnd := 2707
    params := ["type", "string"]
    body := (.seq (.callAssign "result" "_PyBytes_FromHex" [(.var "string"), (.binop .eq (.var "type") (.unop .addr (.var "PyByteArray_Type")))]) (.seq (.ifElse (.binop .and (.binop .ne (.var "type") (.unop .addr (.var "PyByteArray_Type"))) (.binop .ne (.var "result") (.int 0))) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "result")), (.call "PyObject_CallOneArg" [(.var "type"), (.var "result")])])) .nop) (.ret (.var "result")))) }

def c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_string : CVal),
    (((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr .null)) (evalBinOp .ne (defaultCEnv "_PyBytes_FromHex" [a_string, (evalBinOp .eq a_type (evalUnOp .addr .null))] h).1 (.int 0)))).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_fn [a_type, a_string] h = (defaultCEnv "_PyBytes_FromHex" [a_string, (evalBinOp .eq a_type (evalUnOp .addr .null))] h).1)) ∧
    (((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr .null)) (evalBinOp .ne (defaultCEnv "_PyBytes_FromHex" [a_string, (evalBinOp .eq a_type (evalUnOp .addr .null))] h).1 (.int 0)))).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_fn [a_type, a_string] h = (defaultCEnv "_PyBytes_FromHex" [a_string, (evalBinOp .eq a_type (evalUnOp .addr .null))] h).1))

theorem c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_thm : c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_spec := by unfold c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_spec c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:2783-2787` (`bytearray_reduce_impl`). -/
def c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_fn : CFunc :=
  { name := "bytearray_reduce_impl"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2783
    lineEnd := 2787
    params := ["self"]
    body := (.ret (.call "_common_reduce" [(.var "self"), (.int 2)])) }

def c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_fn [a_self] h = (defaultCEnv "_common_reduce" [a_self, (.int 2)] h).1

theorem c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_thm : c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_spec := by unfold c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_spec c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:2800-2804` (`bytearray_reduce_ex_impl`). -/
def c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_fn : CFunc :=
  { name := "bytearray_reduce_ex_impl"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2800
    lineEnd := 2804
    params := ["self", "proto"]
    body := (.ret (.call "_common_reduce" [(.var "self"), (.var "proto")])) }

def c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_proto : CVal),
    callCFuncRet c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_fn [a_self, a_proto] h = (defaultCEnv "_common_reduce" [a_self, a_proto] h).1

theorem c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_thm : c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_spec := by unfold c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_spec c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:2931-2945` (`bytearray_mod`). -/
def c_Objects_bytearrayobject_c_bytearray_mod_L2931_fn : CFunc :=
  { name := "bytearray_mod"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 2931
    lineEnd := 2945
    params := ["v", "w"]
    body := (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "w"), (.unop .addr (.var "PyByteArray_Type"))]) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION2" [(.var "v"), (.var "w")])) (.seq (.callAssign "ret" "bytearray_mod_lock_held" [(.var "v"), (.var "w")]) (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION2" [])))) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "v")])) (.seq (.callAssign "ret" "bytearray_mod_lock_held" [(.var "v"), (.var "w")]) (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" []))))) (.ret (.var "ret"))) }

def c_Objects_bytearrayobject_c_bytearray_mod_L2931_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (o_w : Nat),
    (((defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_w), (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_mod_L2931_fn [a_v, (.ptr o_w)] h = (defaultCEnv "bytearray_mod_lock_held" [a_v, (.ptr o_w)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_w), (evalUnOp .addr .null)] h).2).1)) ∧
    (((defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_w), (evalUnOp .addr .null)] h).1).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_mod_L2931_fn [a_v, (.ptr o_w)] h = (defaultCEnv "bytearray_mod_lock_held" [a_v, (.ptr o_w)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_w), (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_bytearrayobject_c_bytearray_mod_L2931_thm : c_Objects_bytearrayobject_c_bytearray_mod_L2931_spec := by unfold c_Objects_bytearrayobject_c_bytearray_mod_L2931_spec c_Objects_bytearrayobject_c_bytearray_mod_L2931_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:29-36` (`ellipsis_new`). -/
def c_Objects_sliceobject_c_ellipsis_new_L29_fn : CFunc :=
  { name := "ellipsis_new"
    pyFile := "Objects/sliceobject.c"
    lineStart := 29
    lineEnd := 36
    params := ["type", "args", "kwargs"]
    body := (.seq (.ifElse (.binop .or (.call "PyTuple_GET_SIZE" [(.var "args")]) (.binop .and (.var "kwargs") (.call "PyDict_GET_SIZE" [(.var "kwargs")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "EllipsisType takes no arguments")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.var "_Py_EllipsisObject")))) }

def c_Objects_sliceobject_c_ellipsis_new_L29_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwargs : CVal),
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = true → ((callCFuncHeap c_Objects_sliceobject_c_ellipsis_new_L29_fn [a_type, a_args, a_kwargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_sliceobject_c_ellipsis_new_L29_fn [a_type, a_args, a_kwargs] h = (.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).1 (evalBinOp .and a_kwargs (defaultCEnv "PyDict_GET_SIZE" [a_kwargs] (defaultCEnv "PyTuple_GET_SIZE" [a_args] h).2).1))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_ellipsis_new_L29_fn [a_type, a_args, a_kwargs] h = (evalUnOp .addr .null)))

theorem c_Objects_sliceobject_c_ellipsis_new_L29_thm : c_Objects_sliceobject_c_ellipsis_new_L29_spec := by unfold c_Objects_sliceobject_c_ellipsis_new_L29_spec c_Objects_sliceobject_c_ellipsis_new_L29_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:39-46` (`ellipsis_dealloc`). -/
def c_Objects_sliceobject_c_ellipsis_dealloc_L39_fn : CFunc :=
  { name := "ellipsis_dealloc"
    pyFile := "Objects/sliceobject.c"
    lineStart := 39
    lineEnd := 46
    params := ["ellipsis"]
    body := (.exprStmt (.call "_Py_SetImmortal" [(.var "ellipsis")])) }

def c_Objects_sliceobject_c_ellipsis_dealloc_L39_spec : Prop :=
  ∀ (h : CHeap) (a_ellipsis : CVal),
    (callCFuncHeap c_Objects_sliceobject_c_ellipsis_dealloc_L39_fn [a_ellipsis] h).fields = ((defaultCEnv "_Py_SetImmortal" [a_ellipsis] h).2).fields ∧
    (callCFuncHeap c_Objects_sliceobject_c_ellipsis_dealloc_L39_fn [a_ellipsis] h).exc = ((defaultCEnv "_Py_SetImmortal" [a_ellipsis] h).2).exc

theorem c_Objects_sliceobject_c_ellipsis_dealloc_L39_thm : c_Objects_sliceobject_c_ellipsis_dealloc_L39_spec := by unfold c_Objects_sliceobject_c_ellipsis_dealloc_L39_spec c_Objects_sliceobject_c_ellipsis_dealloc_L39_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:49-52` (`ellipsis_repr`). -/
def c_Objects_sliceobject_c_ellipsis_repr_L49_fn : CFunc :=
  { name := "ellipsis_repr"
    pyFile := "Objects/sliceobject.c"
    lineStart := 49
    lineEnd := 52
    params := ["op"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "Ellipsis")])) }

def c_Objects_sliceobject_c_ellipsis_repr_L49_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Objects_sliceobject_c_ellipsis_repr_L49_fn [a_op] h = (defaultCEnv "PyUnicode_FromString" [(.str "Ellipsis")] h).1

theorem c_Objects_sliceobject_c_ellipsis_repr_L49_thm : c_Objects_sliceobject_c_ellipsis_repr_L49_spec := by unfold c_Objects_sliceobject_c_ellipsis_repr_L49_spec c_Objects_sliceobject_c_ellipsis_repr_L49_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:55-58` (`ellipsis_reduce`). -/
def c_Objects_sliceobject_c_ellipsis_reduce_L55_fn : CFunc :=
  { name := "ellipsis_reduce"
    pyFile := "Objects/sliceobject.c"
    lineStart := 55
    lineEnd := 58
    params := ["op", "_unused_ignored"]
    body := (.ret (.call "PyUnicode_FromString" [(.str "Ellipsis")])) }

def c_Objects_sliceobject_c_ellipsis_reduce_L55_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_sliceobject_c_ellipsis_reduce_L55_fn [a_op, a__unused_ignored] h = (defaultCEnv "PyUnicode_FromString" [(.str "Ellipsis")] h).1

theorem c_Objects_sliceobject_c_ellipsis_reduce_L55_thm : c_Objects_sliceobject_c_ellipsis_reduce_L55_spec := by unfold c_Objects_sliceobject_c_ellipsis_reduce_L55_spec c_Objects_sliceobject_c_ellipsis_reduce_L55_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:161-165` (`_PyBuildSlice_ConsumeRefs`). -/
def c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_fn : CFunc :=
  { name := "_PyBuildSlice_ConsumeRefs"
    pyFile := "Objects/sliceobject.c"
    lineStart := 161
    lineEnd := 165
    params := ["start", "stop"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_PyBuildSlice_Consume2" [(.var "start"), (.var "stop"), (.unop .addr (.opaque "Py_None" []))]))) }

def c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_spec : Prop :=
  ∀ (h : CHeap) (a_start : CVal) (a_stop : CVal),
    callCFuncRet c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_fn [a_start, a_stop] h = (defaultCEnv "_PyBuildSlice_Consume2" [a_start, a_stop, (evalUnOp .addr (.opaque "Py_None" []))] h).1

theorem c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_thm : c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_spec := by unfold c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_spec c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_fn; c_wp

/-- Mirror of `Modules/_io/iobase.c:336-349` (`_PyIOBase_finalize`). -/
def c_Modules__io_iobase_c__PyIOBase_finalize_L336_fn : CFunc :=
  { name := "_PyIOBase_finalize"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 336
    lineEnd := 349
    params := ["self"]
    body := (.seq (.assignLocal "is_zombie" (.binop .eq (.call "__cwp_Py_REFCNT" [(.var "self")]) (.int 0))) (.ifElse (.var "is_zombie") (.ret (.call "PyObject_CallFinalizerFromDealloc" [(.var "self")])) (.seq (.exprStmt (.call "PyObject_CallFinalizer" [(.var "self")])) (.ret (.int 0))))) }

def c_Modules__io_iobase_c__PyIOBase_finalize_L336_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (.int (h.refcnt o_self)) (.int 0))).truthy = true → (callCFuncRet c_Modules__io_iobase_c__PyIOBase_finalize_L336_fn [(.ptr o_self)] h = (defaultCEnv "PyObject_CallFinalizerFromDealloc" [(.ptr o_self)] h).1)) ∧
    (((evalBinOp .eq (.int (h.refcnt o_self)) (.int 0))).truthy = false → (callCFuncRet c_Modules__io_iobase_c__PyIOBase_finalize_L336_fn [(.ptr o_self)] h = (.int 0)))

theorem c_Modules__io_iobase_c__PyIOBase_finalize_L336_thm : c_Modules__io_iobase_c__PyIOBase_finalize_L336_spec := by unfold c_Modules__io_iobase_c__PyIOBase_finalize_L336_spec c_Modules__io_iobase_c__PyIOBase_finalize_L336_fn; c_wp

/-- Mirror of `Modules/_io/iobase.c:1023-1027` (`rawiobase_readinto`). -/
def c_Modules__io_iobase_c_rawiobase_readinto_L1023_fn : CFunc :=
  { name := "rawiobase_readinto"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 1023
    lineEnd := 1027
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_NotImplementedError")])) (.ret (.int 0))) }

def c_Modules__io_iobase_c_rawiobase_readinto_L1023_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Modules__io_iobase_c_rawiobase_readinto_L1023_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Modules__io_iobase_c_rawiobase_readinto_L1023_fn [a_self, a_args] h = (.int 0)

theorem c_Modules__io_iobase_c_rawiobase_readinto_L1023_thm : c_Modules__io_iobase_c_rawiobase_readinto_L1023_spec := by unfold c_Modules__io_iobase_c_rawiobase_readinto_L1023_spec c_Modules__io_iobase_c_rawiobase_readinto_L1023_fn; c_wp

/-- Mirror of `Modules/_io/iobase.c:1030-1034` (`rawiobase_write`). -/
def c_Modules__io_iobase_c_rawiobase_write_L1030_fn : CFunc :=
  { name := "rawiobase_write"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 1030
    lineEnd := 1034
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_NotImplementedError")])) (.ret (.int 0))) }

def c_Modules__io_iobase_c_rawiobase_write_L1030_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (callCFuncHeap c_Modules__io_iobase_c_rawiobase_write_L1030_fn [a_self, a_args] h).exc.isSome = true ∧
    callCFuncRet c_Modules__io_iobase_c_rawiobase_write_L1030_fn [a_self, a_args] h = (.int 0)

theorem c_Modules__io_iobase_c_rawiobase_write_L1030_thm : c_Modules__io_iobase_c_rawiobase_write_L1030_spec := by unfold c_Modules__io_iobase_c_rawiobase_write_L1030_spec c_Modules__io_iobase_c_rawiobase_write_L1030_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:19-23` (`get_atexit_state`). -/
def c_Modules_atexitmodule_c_get_atexit_state_L19_fn : CFunc :=
  { name := "get_atexit_state"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 19
    lineEnd := 23
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.unop .addr (.field (.var "interp") "atexit")))) }

def c_Modules_atexitmodule_c_get_atexit_state_L19_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_atexitmodule_c_get_atexit_state_L19_fn [] h = (evalUnOp .addr (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "atexit" | v => CVal.opaque "field:atexit" [v]))

theorem c_Modules_atexitmodule_c_get_atexit_state_L19_thm : c_Modules_atexitmodule_c_get_atexit_state_L19_spec := by unfold c_Modules_atexitmodule_c_get_atexit_state_L19_spec c_Modules_atexitmodule_c_get_atexit_state_L19_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:60-63` (`atexit_cleanup`). -/
def c_Modules_atexitmodule_c_atexit_cleanup_L60_fn : CFunc :=
  { name := "atexit_cleanup"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 60
    lineEnd := 63
    params := ["state"]
    body := (.exprStmt (.call "PyList_Clear" [(.field (.var "state") "callbacks")])) }

def c_Modules_atexitmodule_c_atexit_cleanup_L60_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (callCFuncHeap c_Modules_atexitmodule_c_atexit_cleanup_L60_fn [(.ptr o_state)] h).fields = ((defaultCEnv "PyList_Clear" [(h.fields o_state "callbacks")] h).2).fields ∧
    (callCFuncHeap c_Modules_atexitmodule_c_atexit_cleanup_L60_fn [(.ptr o_state)] h).exc = ((defaultCEnv "PyList_Clear" [(h.fields o_state "callbacks")] h).2).exc

theorem c_Modules_atexitmodule_c_atexit_cleanup_L60_thm : c_Modules_atexitmodule_c_atexit_cleanup_L60_spec := by unfold c_Modules_atexitmodule_c_atexit_cleanup_L60_spec c_Modules_atexitmodule_c_atexit_cleanup_L60_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:67-78` (`_PyAtExit_Init`). -/
def c_Modules_atexitmodule_c__PyAtExit_Init_L67_fn : CFunc :=
  { name := "_PyAtExit_Init"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 67
    lineEnd := 78
    params := ["interp"]
    body := (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "atexit"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "state") "callbacks") (.int 0))])) (.seq (.assignField (.var "state") "callbacks" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "state") "callbacks") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.ret (.opaque "compound_lit" [])))))) }

def c_Modules_atexitmodule_c__PyAtExit_Init_L67_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (match (evalUnOp .addr (h.fields o_interp "atexit")) with | CVal.ptr o => (match (evalUnOp .addr (h.fields o_interp "atexit")) with | CVal.ptr o => (defaultCEnv "PyList_New" [(.int 0)] h).2.setField o "callbacks" (defaultCEnv "PyList_New" [(.int 0)] h).1 | _ => (defaultCEnv "PyList_New" [(.int 0)] h).2).fields o "callbacks" | v => CVal.opaque "field:callbacks" [v]) (.int 0))).truthy = true → (callCFuncRet c_Modules_atexitmodule_c__PyAtExit_Init_L67_fn [(.ptr o_interp)] h = (.opaque "compound_lit" []))) ∧
    (((evalBinOp .eq (match (evalUnOp .addr (h.fields o_interp "atexit")) with | CVal.ptr o => (match (evalUnOp .addr (h.fields o_interp "atexit")) with | CVal.ptr o => (defaultCEnv "PyList_New" [(.int 0)] h).2.setField o "callbacks" (defaultCEnv "PyList_New" [(.int 0)] h).1 | _ => (defaultCEnv "PyList_New" [(.int 0)] h).2).fields o "callbacks" | v => CVal.opaque "field:callbacks" [v]) (.int 0))).truthy = false → (callCFuncRet c_Modules_atexitmodule_c__PyAtExit_Init_L67_fn [(.ptr o_interp)] h = (.opaque "compound_lit" [])))

theorem c_Modules_atexitmodule_c__PyAtExit_Init_L67_thm : c_Modules_atexitmodule_c__PyAtExit_Init_L67_spec := by unfold c_Modules_atexitmodule_c__PyAtExit_Init_L67_spec c_Modules_atexitmodule_c__PyAtExit_Init_L67_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:149-153` (`_PyAtExit_Call`). -/
def c_Modules_atexitmodule_c__PyAtExit_Call_L149_fn : CFunc :=
  { name := "_PyAtExit_Call"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 149
    lineEnd := 153
    params := ["interp"]
    body := (.seq (.assignLocal "state" (.unop .addr (.field (.var "interp") "atexit"))) (.exprStmt (.call "atexit_callfuncs" [(.var "state")]))) }

def c_Modules_atexitmodule_c__PyAtExit_Call_L149_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Modules_atexitmodule_c__PyAtExit_Call_L149_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "atexit_callfuncs" [(evalUnOp .addr (h.fields o_interp "atexit"))] h).2).fields ∧
    (callCFuncHeap c_Modules_atexitmodule_c__PyAtExit_Call_L149_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "atexit_callfuncs" [(evalUnOp .addr (h.fields o_interp "atexit"))] h).2).exc

theorem c_Modules_atexitmodule_c__PyAtExit_Call_L149_thm : c_Modules_atexitmodule_c__PyAtExit_Call_L149_spec := by unfold c_Modules_atexitmodule_c__PyAtExit_Call_L149_spec c_Modules_atexitmodule_c__PyAtExit_Call_L149_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:225-230` (`atexit_run_exitfuncs`). -/
def c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_fn : CFunc :=
  { name := "atexit_run_exitfuncs"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 225
    lineEnd := 230
    params := ["module", "_unused_dummy"]
    body := (.seq (.callAssign "state" "get_atexit_state" []) (.seq (.exprStmt (.call "atexit_callfuncs" [(.var "state")])) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a__unused_dummy : CVal),
    callCFuncRet c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_fn [a_module, a__unused_dummy] h = (.opaque "Py_None" [])

theorem c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_thm : c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_spec := by unfold c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_spec c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:239-243` (`atexit_clear`). -/
def c_Modules_atexitmodule_c_atexit_clear_L239_fn : CFunc :=
  { name := "atexit_clear"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 239
    lineEnd := 243
    params := ["module", "_unused_dummy"]
    body := (.seq (.exprStmt (.call "atexit_cleanup" [(.call "get_atexit_state" [])])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules_atexitmodule_c_atexit_clear_L239_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a__unused_dummy : CVal),
    callCFuncRet c_Modules_atexitmodule_c_atexit_clear_L239_fn [a_module, a__unused_dummy] h = (.opaque "Py_None" [])

theorem c_Modules_atexitmodule_c_atexit_clear_L239_thm : c_Modules_atexitmodule_c_atexit_clear_L239_spec := by unfold c_Modules_atexitmodule_c_atexit_clear_L239_spec c_Modules_atexitmodule_c_atexit_clear_L239_fn; c_wp

/-- Mirror of `Modules/atexitmodule.c:252-258` (`atexit_ncallbacks`). -/
def c_Modules_atexitmodule_c_atexit_ncallbacks_L252_fn : CFunc :=
  { name := "atexit_ncallbacks"
    pyFile := "Modules/atexitmodule.c"
    lineStart := 252
    lineEnd := 258
    params := ["module", "_unused_dummy"]
    body := (.seq (.callAssign "state" "get_atexit_state" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "state") "callbacks") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "state") "callbacks"), (.unop .addr (.var "PyList_Type"))])])) (.ret (.call "PyLong_FromSsize_t" [(.call "__cwp_PyList_GET_SIZE" [(.field (.var "state") "callbacks")])]))))) }

def c_Modules_atexitmodule_c_atexit_ncallbacks_L252_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a__unused_dummy : CVal),
    callCFuncRet c_Modules_atexitmodule_c_atexit_ncallbacks_L252_fn [a_module, a__unused_dummy] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "__cwp_PyList_GET_SIZE" [(match (defaultCEnv "get_atexit_state" [] h).1 with | CVal.ptr o => (defaultCEnv "get_atexit_state" [] h).2.fields o "callbacks" | v => CVal.opaque "field:callbacks" [v])] (defaultCEnv "get_atexit_state" [] h).2).1] (defaultCEnv "__cwp_PyList_GET_SIZE" [(match (defaultCEnv "get_atexit_state" [] h).1 with | CVal.ptr o => (defaultCEnv "get_atexit_state" [] h).2.fields o "callbacks" | v => CVal.opaque "field:callbacks" [v])] (defaultCEnv "get_atexit_state" [] h).2).2).1

theorem c_Modules_atexitmodule_c_atexit_ncallbacks_L252_thm : c_Modules_atexitmodule_c_atexit_ncallbacks_L252_spec := by unfold c_Modules_atexitmodule_c_atexit_ncallbacks_L252_spec c_Modules_atexitmodule_c_atexit_ncallbacks_L252_fn; c_wp

/-- Mirror of `Objects/bytearrayobject.c:47-52` (`bytearray_write_trailing_null_byte`). -/
def c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_fn : CFunc :=
  { name := "bytearray_write_trailing_null_byte"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 47
    lineEnd := 52
    params := ["self"]
    body := (.seq (.callAssign "data" "__cwp_PyByteArray_AS_STRING" [(.var "self")]) (.seq (.callAssign "size" "__cwp_PyByteArray_GET_SIZE" [(.var "self")]) (.assignIndex (.var "data") (.var "size") (.int 0)))) }

def c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (callCFuncHeap c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_fn [a_self] h).fields = ((match (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).1, (defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_self] (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).2).1 with | CVal.ptr o, CVal.int i => (defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_self] (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).2).2.setArr o i (.int 0) | _, _ => (defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_self] (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).2).2)).fields ∧
    (callCFuncHeap c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_fn [a_self] h).exc = ((match (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).1, (defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_self] (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).2).1 with | CVal.ptr o, CVal.int i => (defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_self] (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).2).2.setArr o i (.int 0) | _, _ => (defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_self] (defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_self] h).2).2)).exc

theorem c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_thm : c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_spec := by unfold c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_spec c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:168-184` (`_PySlice_FromIndices`). -/
def c_Objects_sliceobject_c__PySlice_FromIndices_L168_fn : CFunc :=
  { name := "_PySlice_FromIndices"
    pyFile := "Objects/sliceobject.c"
    lineStart := 168
    lineEnd := 184
    params := ["istart", "istop"]
    body := (.seq (.callAssign "start" "PyLong_FromSsize_t" [(.var "istart")]) (.seq (.ifElse (.unop .not (.var "start")) (.ret (.int 0)) .nop) (.seq (.callAssign "end" "PyLong_FromSsize_t" [(.var "istop")]) (.seq (.ifElse (.unop .not (.var "end")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "start")])) (.ret (.int 0))) .nop) (.seq (.callAssign "slice" "PySlice_New" [(.var "start"), (.var "end"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "start")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "end")])) (.ret (.var "slice"))))))))) }

def c_Objects_sliceobject_c__PySlice_FromIndices_L168_spec : Prop :=
  ∀ (h : CHeap) (a_istart : CVal) (a_istop : CVal),
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).1)).truthy = true → (callCFuncRet c_Objects_sliceobject_c__PySlice_FromIndices_L168_fn [a_istart, a_istop] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_istop] (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).2).1)).truthy = true → (callCFuncRet c_Objects_sliceobject_c__PySlice_FromIndices_L168_fn [a_istart, a_istop] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_istop] (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).2).1)).truthy = false → (callCFuncRet c_Objects_sliceobject_c__PySlice_FromIndices_L168_fn [a_istart, a_istop] h = (defaultCEnv "PySlice_New" [(defaultCEnv "PyLong_FromSsize_t" [a_istart] h).1, (defaultCEnv "PyLong_FromSsize_t" [a_istop] (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).2).1, (.int 0)] (defaultCEnv "PyLong_FromSsize_t" [a_istop] (defaultCEnv "PyLong_FromSsize_t" [a_istart] h).2).2).1))

theorem c_Objects_sliceobject_c__PySlice_FromIndices_L168_thm : c_Objects_sliceobject_c__PySlice_FromIndices_L168_spec := by unfold c_Objects_sliceobject_c__PySlice_FromIndices_L168_spec c_Objects_sliceobject_c__PySlice_FromIndices_L168_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:309-317` (`PySlice_GetIndicesEx`). -/
def c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_fn : CFunc :=
  { name := "PySlice_GetIndicesEx"
    pyFile := "Objects/sliceobject.c"
    lineStart := 309
    lineEnd := 317
    params := ["_r", "length", "start", "stop", "step", "slicelength"]
    body := (.seq (.ifElse (.binop .lt (.call "PySlice_Unpack" [(.var "_r"), (.var "start"), (.var "stop"), (.var "step")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PySlice_AdjustIndices" [(.var "length"), (.var "start"), (.var "stop"), (.unop .deref (.var "step"))])) (.ret (.int 0)))) }

def c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_spec : Prop :=
  ∀ (h : CHeap) (a__r : CVal) (a_length : CVal) (a_start : CVal) (a_stop : CVal) (a_step : CVal) (a_slicelength : CVal),
    (((evalBinOp .lt (defaultCEnv "PySlice_Unpack" [a__r, a_start, a_stop, a_step] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_fn [a__r, a_length, a_start, a_stop, a_step, a_slicelength] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PySlice_Unpack" [a__r, a_start, a_stop, a_step] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_fn [a__r, a_length, a_start, a_stop, a_step, a_slicelength] h = (.int 0)))

theorem c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_thm : c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_spec := by unfold c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_spec c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:320-339` (`slice_new`). -/
def c_Objects_sliceobject_c_slice_new_L320_fn : CFunc :=
  { name := "slice_new"
    pyFile := "Objects/sliceobject.c"
    lineStart := 320
    lineEnd := 339
    params := ["type", "args", "kw"]
    body := (.seq (.assignLocal "start" (.int 0)) (.seq (.ifElse (.unop .not (.binop .or (.binop .eq (.var "kw") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "slice"), (.var "kw")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "slice"), (.int 1), (.int 3), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.unop .addr (.var "step"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "stop") (.int 0)) (.seq (.assignLocal "stop" (.var "start")) (.assignLocal "start" (.int 0))) .nop) (.ret (.call "PySlice_New" [(.var "start"), (.var "stop"), (.var "step")])))))) }

def c_Objects_sliceobject_c_slice_new_L320_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kw : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kw (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).1))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_slice_new_L320_fn [a_type, a_args, a_kw] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kw (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "slice"), (.int 1), (.int 3), (evalUnOp .addr (.int 0)), (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).2).1)).truthy = true → (callCFuncRet c_Objects_sliceobject_c_slice_new_L320_fn [a_type, a_args, a_kw] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kw (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "slice"), (.int 1), (.int 3), (evalUnOp .addr (.int 0)), (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).2).1)).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = true → (callCFuncRet c_Objects_sliceobject_c_slice_new_L320_fn [a_type, a_args, a_kw] h = (defaultCEnv "PySlice_New" [(.int 0), (.int 0), .null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "slice"), (.int 1), (.int 3), (evalUnOp .addr (.int 0)), (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).2).2).1)) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kw (.int 0)) (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "slice"), (.int 1), (.int 3), (evalUnOp .addr (.int 0)), (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).2).1)).truthy = false → ((evalBinOp .eq .null (.int 0))).truthy = false → (callCFuncRet c_Objects_sliceobject_c_slice_new_L320_fn [a_type, a_args, a_kw] h = (defaultCEnv "PySlice_New" [(.int 0), .null, .null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (.str "slice"), (.int 1), (.int 3), (evalUnOp .addr (.int 0)), (evalUnOp .addr .null), (evalUnOp .addr .null)] (defaultCEnv "_PyArg_NoKeywords" [(.str "slice"), a_kw] h).2).2).1))

theorem c_Objects_sliceobject_c_slice_new_L320_thm : c_Objects_sliceobject_c_slice_new_L320_spec := by unfold c_Objects_sliceobject_c_slice_new_L320_spec c_Objects_sliceobject_c_slice_new_L320_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:361-366` (`slice_repr`). -/
def c_Objects_sliceobject_c_slice_repr_L361_fn : CFunc :=
  { name := "slice_repr"
    pyFile := "Objects/sliceobject.c"
    lineStart := 361
    lineEnd := 366
    params := ["op"]
    body := (.seq (.assignLocal "r" (.var "op")) (.ret (.call "PyUnicode_FromFormat" [(.str "slice(%R, %R, %R)"), (.field (.var "r") "start"), (.field (.var "r") "stop"), (.field (.var "r") "step")]))) }

def c_Objects_sliceobject_c_slice_repr_L361_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Objects_sliceobject_c_slice_repr_L361_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "slice(%R, %R, %R)"), (h.fields o_op "start"), (h.fields o_op "stop"), (h.fields o_op "step")] h).1

theorem c_Objects_sliceobject_c_slice_repr_L361_thm : c_Objects_sliceobject_c_slice_repr_L361_spec := by unfold c_Objects_sliceobject_c_slice_repr_L361_spec c_Objects_sliceobject_c_slice_repr_L361_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:379-390` (`evaluate_slice_index`). -/
def c_Objects_sliceobject_c_evaluate_slice_index_L379_fn : CFunc :=
  { name := "evaluate_slice_index"
    pyFile := "Objects/sliceobject.c"
    lineStart := 379
    lineEnd := 390
    params := ["v"]
    body := (.ifElse (.call "_PyIndex_Check" [(.var "v")]) (.ret (.call "PyNumber_Index" [(.var "v")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "slice indices must be integers or None or have an __index__ method")])) (.ret (.int 0)))) }

def c_Objects_sliceobject_c_evaluate_slice_index_L379_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((defaultCEnv "_PyIndex_Check" [a_v] h).1).truthy = true → (callCFuncRet c_Objects_sliceobject_c_evaluate_slice_index_L379_fn [a_v] h = (defaultCEnv "PyNumber_Index" [a_v] (defaultCEnv "_PyIndex_Check" [a_v] h).2).1)) ∧
    (((defaultCEnv "_PyIndex_Check" [a_v] h).1).truthy = false → ((callCFuncHeap c_Objects_sliceobject_c_evaluate_slice_index_L379_fn [a_v] h).exc.isSome = true ∧ callCFuncRet c_Objects_sliceobject_c_evaluate_slice_index_L379_fn [a_v] h = (.int 0)))

theorem c_Objects_sliceobject_c_evaluate_slice_index_L379_thm : c_Objects_sliceobject_c_evaluate_slice_index_L379_spec := by unfold c_Objects_sliceobject_c_evaluate_slice_index_L379_spec c_Objects_sliceobject_c_evaluate_slice_index_L379_fn; c_wp

/-- Mirror of `Objects/sliceobject.c:564-568` (`slice_reduce`). -/
def c_Objects_sliceobject_c_slice_reduce_L564_fn : CFunc :=
  { name := "slice_reduce"
    pyFile := "Objects/sliceobject.c"
    lineStart := 564
    lineEnd := 568
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "Py_BuildValue" [(.str "O(OOO)"), (.call "_Py_TYPE_impl" [(.var "self")]), (.field (.var "self") "start"), (.field (.var "self") "stop"), (.field (.var "self") "step")]))) }

def c_Objects_sliceobject_c_slice_reduce_L564_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_sliceobject_c_slice_reduce_L564_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "O(OOO)"), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1, ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "start"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "stop"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "step")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1

theorem c_Objects_sliceobject_c_slice_reduce_L564_thm : c_Objects_sliceobject_c_slice_reduce_L564_spec := by unfold c_Objects_sliceobject_c_slice_reduce_L564_spec c_Objects_sliceobject_c_slice_reduce_L564_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-pyhash-c-Py-HashBuffer-L149"
    pyFile := "Python/pyhash.c"
    pyFns := ["Py_HashBuffer"]
    statement := "Py_HashBuffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pyhash.c:149-197"
    status := .proven
    prop := ``c_Python_pyhash_c_Py_HashBuffer_L149_spec
    thm := some ``c_Python_pyhash_c_Py_HashBuffer_L149_thm },
  { id := "c-wp-Python-pyhash-c-PyHash-GetFuncDef-L215"
    pyFile := "Python/pyhash.c"
    pyFns := ["PyHash_GetFuncDef"]
    statement := "PyHash_GetFuncDef satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pyhash.c:215-218"
    status := .proven
    prop := ``c_Python_pyhash_c_PyHash_GetFuncDef_L215_spec
    thm := some ``c_Python_pyhash_c_PyHash_GetFuncDef_L215_thm },
  { id := "c-wp-Python-pyhash-c-Py-KeyedHash-L472"
    pyFile := "Python/pyhash.c"
    pyFns := ["_Py_KeyedHash"]
    statement := "_Py_KeyedHash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pyhash.c:472-475"
    status := .proven
    prop := ``c_Python_pyhash_c__Py_KeyedHash_L472_spec
    thm := some ``c_Python_pyhash_c__Py_KeyedHash_L472_thm },
  { id := "c-wp-Python-pyhash-c-pysiphash-L480"
    pyFile := "Python/pyhash.c"
    pyFns := ["pysiphash"]
    statement := "pysiphash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pyhash.c:480-484"
    status := .proven
    prop := ``c_Python_pyhash_c_pysiphash_L480_spec
    thm := some ``c_Python_pyhash_c_pysiphash_L480_thm },
  { id := "c-wp-Python-pyhash-c-pysiphash-L491"
    pyFile := "Python/pyhash.c"
    pyFns := ["pysiphash"]
    statement := "pysiphash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pyhash.c:491-495"
    status := .proven
    prop := ``c_Python_pyhash_c_pysiphash_L491_spec
    thm := some ``c_Python_pyhash_c_pysiphash_L491_thm },
  { id := "c-wp-Modules-io-iobase-c-io-IOBase-flush-impl-L172"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["_io__IOBase_flush_impl"]
    statement := "_io__IOBase_flush_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/iobase.c:172-185"
    status := .proven
    prop := ``c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_spec
    thm := some ``c_Modules__io_iobase_c__io__IOBase_flush_impl_L172_thm },
  { id := "c-wp-Modules-io-iobase-c-PyIOBase-cannot-pickle-L250"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["_PyIOBase_cannot_pickle"]
    statement := "_PyIOBase_cannot_pickle satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/iobase.c:250-255"
    status := .proven
    prop := ``c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_spec
    thm := some ``c_Modules__io_iobase_c__PyIOBase_cannot_pickle_L250_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-decode-impl-L2590"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_decode_impl"]
    statement := "bytearray_decode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/bytearrayobject.c:2590-2597"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_decode_impl_L2590_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-join-impl-L2631"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_join_impl"]
    statement := "bytearray_join_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/bytearrayobject.c:2631-2639"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_join_impl_L2631_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-fromhex-impl-L2699"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_fromhex_impl"]
    statement := "bytearray_fromhex_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/bytearrayobject.c:2699-2707"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_fromhex_impl_L2699_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-reduce-impl-L2783"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_reduce_impl"]
    statement := "bytearray_reduce_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/bytearrayobject.c:2783-2787"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_reduce_impl_L2783_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-reduce-ex-impl-L2800"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_reduce_ex_impl"]
    statement := "bytearray_reduce_ex_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/bytearrayobject.c:2800-2804"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_reduce_ex_impl_L2800_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-mod-L2931"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_mod"]
    statement := "bytearray_mod satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/bytearrayobject.c:2931-2945"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_mod_L2931_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_mod_L2931_thm },
  { id := "c-wp-Objects-sliceobject-c-ellipsis-new-L29"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["ellipsis_new"]
    statement := "ellipsis_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/sliceobject.c:29-36"
    status := .proven
    prop := ``c_Objects_sliceobject_c_ellipsis_new_L29_spec
    thm := some ``c_Objects_sliceobject_c_ellipsis_new_L29_thm },
  { id := "c-wp-Objects-sliceobject-c-ellipsis-dealloc-L39"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["ellipsis_dealloc"]
    statement := "ellipsis_dealloc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/sliceobject.c:39-46"
    status := .proven
    prop := ``c_Objects_sliceobject_c_ellipsis_dealloc_L39_spec
    thm := some ``c_Objects_sliceobject_c_ellipsis_dealloc_L39_thm },
  { id := "c-wp-Objects-sliceobject-c-ellipsis-repr-L49"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["ellipsis_repr"]
    statement := "ellipsis_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sliceobject.c:49-52"
    status := .proven
    prop := ``c_Objects_sliceobject_c_ellipsis_repr_L49_spec
    thm := some ``c_Objects_sliceobject_c_ellipsis_repr_L49_thm },
  { id := "c-wp-Objects-sliceobject-c-ellipsis-reduce-L55"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["ellipsis_reduce"]
    statement := "ellipsis_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sliceobject.c:55-58"
    status := .proven
    prop := ``c_Objects_sliceobject_c_ellipsis_reduce_L55_spec
    thm := some ``c_Objects_sliceobject_c_ellipsis_reduce_L55_thm },
  { id := "c-wp-Objects-sliceobject-c-PyBuildSlice-ConsumeRefs-L161"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["_PyBuildSlice_ConsumeRefs"]
    statement := "_PyBuildSlice_ConsumeRefs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sliceobject.c:161-165"
    status := .proven
    prop := ``c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_spec
    thm := some ``c_Objects_sliceobject_c__PyBuildSlice_ConsumeRefs_L161_thm },
  { id := "c-wp-Modules-io-iobase-c-PyIOBase-finalize-L336"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["_PyIOBase_finalize"]
    statement := "_PyIOBase_finalize satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/iobase.c:336-349"
    status := .proven
    prop := ``c_Modules__io_iobase_c__PyIOBase_finalize_L336_spec
    thm := some ``c_Modules__io_iobase_c__PyIOBase_finalize_L336_thm },
  { id := "c-wp-Modules-io-iobase-c-rawiobase-readinto-L1023"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["rawiobase_readinto"]
    statement := "rawiobase_readinto satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/iobase.c:1023-1027"
    status := .proven
    prop := ``c_Modules__io_iobase_c_rawiobase_readinto_L1023_spec
    thm := some ``c_Modules__io_iobase_c_rawiobase_readinto_L1023_thm },
  { id := "c-wp-Modules-io-iobase-c-rawiobase-write-L1030"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["rawiobase_write"]
    statement := "rawiobase_write satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/iobase.c:1030-1034"
    status := .proven
    prop := ``c_Modules__io_iobase_c_rawiobase_write_L1030_spec
    thm := some ``c_Modules__io_iobase_c_rawiobase_write_L1030_thm },
  { id := "c-wp-Modules-atexitmodule-c-get-atexit-state-L19"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["get_atexit_state"]
    statement := "get_atexit_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/atexitmodule.c:19-23"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_get_atexit_state_L19_spec
    thm := some ``c_Modules_atexitmodule_c_get_atexit_state_L19_thm },
  { id := "c-wp-Modules-atexitmodule-c-atexit-cleanup-L60"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["atexit_cleanup"]
    statement := "atexit_cleanup satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/atexitmodule.c:60-63"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_atexit_cleanup_L60_spec
    thm := some ``c_Modules_atexitmodule_c_atexit_cleanup_L60_thm },
  { id := "c-wp-Modules-atexitmodule-c-PyAtExit-Init-L67"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["_PyAtExit_Init"]
    statement := "_PyAtExit_Init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/atexitmodule.c:67-78"
    status := .proven
    prop := ``c_Modules_atexitmodule_c__PyAtExit_Init_L67_spec
    thm := some ``c_Modules_atexitmodule_c__PyAtExit_Init_L67_thm },
  { id := "c-wp-Modules-atexitmodule-c-PyAtExit-Call-L149"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["_PyAtExit_Call"]
    statement := "_PyAtExit_Call satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/atexitmodule.c:149-153"
    status := .proven
    prop := ``c_Modules_atexitmodule_c__PyAtExit_Call_L149_spec
    thm := some ``c_Modules_atexitmodule_c__PyAtExit_Call_L149_thm },
  { id := "c-wp-Modules-atexitmodule-c-atexit-run-exitfuncs-L225"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["atexit_run_exitfuncs"]
    statement := "atexit_run_exitfuncs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/atexitmodule.c:225-230"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_spec
    thm := some ``c_Modules_atexitmodule_c_atexit_run_exitfuncs_L225_thm },
  { id := "c-wp-Modules-atexitmodule-c-atexit-clear-L239"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["atexit_clear"]
    statement := "atexit_clear satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/atexitmodule.c:239-243"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_atexit_clear_L239_spec
    thm := some ``c_Modules_atexitmodule_c_atexit_clear_L239_thm },
  { id := "c-wp-Modules-atexitmodule-c-atexit-ncallbacks-L252"
    pyFile := "Modules/atexitmodule.c"
    pyFns := ["atexit_ncallbacks"]
    statement := "atexit_ncallbacks satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/atexitmodule.c:252-258"
    status := .proven
    prop := ``c_Modules_atexitmodule_c_atexit_ncallbacks_L252_spec
    thm := some ``c_Modules_atexitmodule_c_atexit_ncallbacks_L252_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-write-trailing-null-byte-L47"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_write_trailing_null_byte"]
    statement := "bytearray_write_trailing_null_byte satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/bytearrayobject.c:47-52"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_write_trailing_null_byte_L47_thm },
  { id := "c-wp-Objects-sliceobject-c-PySlice-FromIndices-L168"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["_PySlice_FromIndices"]
    statement := "_PySlice_FromIndices satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/sliceobject.c:168-184"
    status := .proven
    prop := ``c_Objects_sliceobject_c__PySlice_FromIndices_L168_spec
    thm := some ``c_Objects_sliceobject_c__PySlice_FromIndices_L168_thm },
  { id := "c-wp-Objects-sliceobject-c-PySlice-GetIndicesEx-L309"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["PySlice_GetIndicesEx"]
    statement := "PySlice_GetIndicesEx satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/sliceobject.c:309-317"
    status := .proven
    prop := ``c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_spec
    thm := some ``c_Objects_sliceobject_c_PySlice_GetIndicesEx_L309_thm },
  { id := "c-wp-Objects-sliceobject-c-slice-new-L320"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["slice_new"]
    statement := "slice_new satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/sliceobject.c:320-339"
    status := .proven
    prop := ``c_Objects_sliceobject_c_slice_new_L320_spec
    thm := some ``c_Objects_sliceobject_c_slice_new_L320_thm },
  { id := "c-wp-Objects-sliceobject-c-slice-repr-L361"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["slice_repr"]
    statement := "slice_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sliceobject.c:361-366"
    status := .proven
    prop := ``c_Objects_sliceobject_c_slice_repr_L361_spec
    thm := some ``c_Objects_sliceobject_c_slice_repr_L361_thm },
  { id := "c-wp-Objects-sliceobject-c-evaluate-slice-index-L379"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["evaluate_slice_index"]
    statement := "evaluate_slice_index satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/sliceobject.c:379-390"
    status := .proven
    prop := ``c_Objects_sliceobject_c_evaluate_slice_index_L379_spec
    thm := some ``c_Objects_sliceobject_c_evaluate_slice_index_L379_thm },
  { id := "c-wp-Objects-sliceobject-c-slice-reduce-L564"
    pyFile := "Objects/sliceobject.c"
    pyFns := ["slice_reduce"]
    statement := "slice_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sliceobject.c:564-568"
    status := .proven
    prop := ``c_Objects_sliceobject_c_slice_reduce_L564_spec
    thm := some ``c_Objects_sliceobject_c_slice_reduce_L564_thm }
]

end PyLean.CWP.CWave4c
