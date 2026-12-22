import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave22f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/mysnprintf.c:53-80` (`PyOS_vsnprintf`). -/
def c_Python_mysnprintf_c_PyOS_vsnprintf_L53_fn : CFunc :=
  { name := "PyOS_vsnprintf"
    pyFile := "Python/mysnprintf.c"
    lineStart := 53
    lineEnd := 80
    params := ["str", "size", "format", "va"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "str") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "size") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "size") (.binop .sub (.int 2147483647) (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "format") (.int 0))])) (.seq (.ifElse (.binop .gt (.var "size") (.binop .sub (.int 2147483647) (.int 1))) (.assignLocal "len" (.unop .neg (.int 666))) .nop) (.seq (.callAssign "len" "vsnprintf" [(.var "str"), (.var "size"), (.var "format"), (.var "va")]) (.seq (.ifElse (.binop .gt (.var "size") (.int 0)) (.assignIndex (.var "str") (.binop .sub (.var "size") (.int 1)) (.int 0)) .nop) (.ret (.var "len"))))))))) }

def c_Python_mysnprintf_c_PyOS_vsnprintf_L53_spec : Prop :=
  ∀ (h : CHeap) (o_str : Nat) (a_size : CVal) (a_format : CVal) (a_va : CVal),
    (((evalBinOp .gt a_size (evalBinOp .sub (CVal.int 2147483647) (CVal.int 1)))).truthy = true → ((evalBinOp .gt a_size (CVal.int 0))).truthy = true → (callCFuncRet c_Python_mysnprintf_c_PyOS_vsnprintf_L53_fn [(CVal.ptr o_str), a_size, a_format, a_va] h = (defaultCEnv "vsnprintf" [(CVal.ptr o_str), a_size, a_format, a_va] h).1)) ∧
    (((evalBinOp .gt a_size (evalBinOp .sub (CVal.int 2147483647) (CVal.int 1)))).truthy = true → ((evalBinOp .gt a_size (CVal.int 0))).truthy = false → (callCFuncRet c_Python_mysnprintf_c_PyOS_vsnprintf_L53_fn [(CVal.ptr o_str), a_size, a_format, a_va] h = (defaultCEnv "vsnprintf" [(CVal.ptr o_str), a_size, a_format, a_va] h).1)) ∧
    (((evalBinOp .gt a_size (evalBinOp .sub (CVal.int 2147483647) (CVal.int 1)))).truthy = false → ((evalBinOp .gt a_size (CVal.int 0))).truthy = true → (callCFuncRet c_Python_mysnprintf_c_PyOS_vsnprintf_L53_fn [(CVal.ptr o_str), a_size, a_format, a_va] h = (defaultCEnv "vsnprintf" [(CVal.ptr o_str), a_size, a_format, a_va] h).1)) ∧
    (((evalBinOp .gt a_size (evalBinOp .sub (CVal.int 2147483647) (CVal.int 1)))).truthy = false → ((evalBinOp .gt a_size (CVal.int 0))).truthy = false → (callCFuncRet c_Python_mysnprintf_c_PyOS_vsnprintf_L53_fn [(CVal.ptr o_str), a_size, a_format, a_va] h = (defaultCEnv "vsnprintf" [(CVal.ptr o_str), a_size, a_format, a_va] h).1))

theorem c_Python_mysnprintf_c_PyOS_vsnprintf_L53_thm : c_Python_mysnprintf_c_PyOS_vsnprintf_L53_spec := by unfold c_Python_mysnprintf_c_PyOS_vsnprintf_L53_spec c_Python_mysnprintf_c_PyOS_vsnprintf_L53_fn; c_wp_ext

/-- Mirror of `Python/object_stack.c:12-27` (`_PyObjectStackChunk_New`). -/
def c_Python_object_stack_c__PyObjectStackChunk_New_L12_fn : CFunc :=
  { name := "_PyObjectStackChunk_New"
    pyFile := "Python/object_stack.c"
    lineStart := 12
    lineEnd := 27
    params := []
    body := (.seq (.callAssign "buf" "_PyFreeList_PopMem" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "object_stack_chunks"))]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.seq (.callAssign "buf" "PyMem_RawMalloc" [(.opaque "sizeof__PyObjectStackChunk" [])]) (.ifElse (.binop .eq (.var "buf") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.assignField (.var "buf") "prev" (.int 0)) (.seq (.assignField (.var "buf") "n" (.int 0)) (.ret (.var "buf")))))) }

def c_Python_object_stack_c__PyObjectStackChunk_New_L12_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__PyObjectStackChunk" [])] (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_object_stack_c__PyObjectStackChunk_New_L12_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__PyObjectStackChunk" [])] (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_object_stack_c__PyObjectStackChunk_New_L12_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(CVal.opaque "sizeof__PyObjectStackChunk" [])] (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_object_stack_c__PyObjectStackChunk_New_L12_fn [] h = (defaultCEnv "_PyFreeList_PopMem" [(evalUnOp .addr (fieldVal (defaultCEnv "_Py_freelists_GET" [] h).2 (defaultCEnv "_Py_freelists_GET" [] h).1 "object_stack_chunks"))] (defaultCEnv "_Py_freelists_GET" [] h).2).1))

theorem c_Python_object_stack_c__PyObjectStackChunk_New_L12_thm : c_Python_object_stack_c__PyObjectStackChunk_New_L12_spec := by unfold c_Python_object_stack_c__PyObjectStackChunk_New_L12_spec c_Python_object_stack_c__PyObjectStackChunk_New_L12_fn; c_wp_ext

/-- Mirror of `Python/parking_lot.c:296-305` (`atomic_memcmp`). -/
def c_Python_parking_lot_c_atomic_memcmp_L296_fn : CFunc :=
  { name := "atomic_memcmp"
    pyFile := "Python/parking_lot.c"
    lineStart := 296
    lineEnd := 305
    params := ["addr", "expected", "addr_size"]
    body := (.switch (.var "addr_size") [(1, (.ret (.binop .eq (.call "_Py_atomic_load_uint8" [(.var "addr")]) (.unop .deref (.var "expected"))))), (2, (.ret (.binop .eq (.call "_Py_atomic_load_uint16" [(.var "addr")]) (.unop .deref (.var "expected"))))), (4, (.ret (.binop .eq (.call "_Py_atomic_load_uint32" [(.var "addr")]) (.unop .deref (.var "expected"))))), (8, (.ret (.binop .eq (.call "_Py_atomic_load_uint64" [(.var "addr")]) (.unop .deref (.var "expected")))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_parking_lot_c_atomic_memcmp_L296_spec : Prop :=
  ∀ (h : CHeap) (a_addr : CVal) (a_expected : CVal) (i_addr_size : Int),
    (i_addr_size = 1 → (callCFuncRet c_Python_parking_lot_c_atomic_memcmp_L296_fn [a_addr, a_expected, (CVal.int i_addr_size)] h = (evalBinOp .eq (defaultCEnv "_Py_atomic_load_uint8" [a_addr] h).1 (evalUnOp .deref a_expected)))) ∧
    (i_addr_size = 2 → (callCFuncRet c_Python_parking_lot_c_atomic_memcmp_L296_fn [a_addr, a_expected, (CVal.int i_addr_size)] h = (evalBinOp .eq (defaultCEnv "_Py_atomic_load_uint16" [a_addr] h).1 (evalUnOp .deref a_expected)))) ∧
    (i_addr_size = 4 → (callCFuncRet c_Python_parking_lot_c_atomic_memcmp_L296_fn [a_addr, a_expected, (CVal.int i_addr_size)] h = (evalBinOp .eq (defaultCEnv "_Py_atomic_load_uint32" [a_addr] h).1 (evalUnOp .deref a_expected)))) ∧
    (i_addr_size = 8 → (callCFuncRet c_Python_parking_lot_c_atomic_memcmp_L296_fn [a_addr, a_expected, (CVal.int i_addr_size)] h = (evalBinOp .eq (defaultCEnv "_Py_atomic_load_uint64" [a_addr] h).1 (evalUnOp .deref a_expected)))) ∧
    ((i_addr_size == 1) = false → (i_addr_size == 2) = false → (i_addr_size == 4) = false → (i_addr_size == 8) = false → ((callCFuncHeap c_Python_parking_lot_c_atomic_memcmp_L296_fn [a_addr, a_expected, (CVal.int i_addr_size)] h) = h))

theorem c_Python_parking_lot_c_atomic_memcmp_L296_thm : c_Python_parking_lot_c_atomic_memcmp_L296_spec := by unfold c_Python_parking_lot_c_atomic_memcmp_L296_spec c_Python_parking_lot_c_atomic_memcmp_L296_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-mysnprintf-c-PyOS-vsnprintf-L53"
    pyFile := "Python/mysnprintf.c"
    pyFns := ["PyOS_vsnprintf"]
    statement := "PyOS_vsnprintf satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/mysnprintf.c:53-80"
    status := .proven
    prop := ``c_Python_mysnprintf_c_PyOS_vsnprintf_L53_spec
    thm := some ``c_Python_mysnprintf_c_PyOS_vsnprintf_L53_thm },
  { id := "c-wp-Python-object-stack-c-PyObjectStackChunk-New-L12"
    pyFile := "Python/object_stack.c"
    pyFns := ["_PyObjectStackChunk_New"]
    statement := "_PyObjectStackChunk_New satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/object_stack.c:12-27"
    status := .proven
    prop := ``c_Python_object_stack_c__PyObjectStackChunk_New_L12_spec
    thm := some ``c_Python_object_stack_c__PyObjectStackChunk_New_L12_thm },
  { id := "c-wp-Python-parking-lot-c-atomic-memcmp-L296"
    pyFile := "Python/parking_lot.c"
    pyFns := ["atomic_memcmp"]
    statement := "atomic_memcmp satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/parking_lot.c:296-305"
    status := .proven
    prop := ``c_Python_parking_lot_c_atomic_memcmp_L296_spec
    thm := some ``c_Python_parking_lot_c_atomic_memcmp_L296_thm }
]

end PyLean.CWP.CWave22f
