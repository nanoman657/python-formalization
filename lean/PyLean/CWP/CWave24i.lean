import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24i

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/gc.c:1046-1076` (`finalize_garbage`). -/
def c_Python_gc_c_finalize_garbage_L1046_fn (fuel : Nat) : CFunc :=
  { name := "finalize_garbage"
    pyFile := "Python/gc.c"
    lineStart := 1046
    lineEnd := 1076
    params := ["tstate", "collectable"]
    body := (.seq (.exprStmt (.call "gc_list_init" [(.unop .addr (.var "seen"))])) (.seq (.whileLoop fuel (.unop .not (.call "gc_list_is_empty" [(.var "collectable")])) (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "collectable")]) (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.exprStmt (.call "gc_list_move" [(.var "gc"), (.unop .addr (.var "seen"))])) (.ifElse (.binop .and (.unop .not (.call "_PyGC_FINALIZED" [(.var "op")])) (.binop .ne (.field (.call "__cwp_Py_TYPE" [(.var "op")]) "tp_finalize") (.int 0))) (.seq (.exprStmt (.call "_PyGC_SET_FINALIZED" [(.var "op")])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "op")])) (.seq (.exprStmt (.call "finalize" [(.var "op")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "op")])))))) .nop))))) (.exprStmt (.call "gc_list_merge" [(.unop .addr (.var "seen")), (.var "collectable")])))) }

def c_Python_gc_c_finalize_garbage_L1046_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (a_collectable : CVal),
    (let s_1 := defaultCEnv "gc_list_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "gc_list_is_empty" [a_collectable] s_1.2; let s_3 := defaultCEnv "gc_list_merge" [(evalUnOp .addr CVal.null), a_collectable] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap (c_Python_gc_c_finalize_garbage_L1046_fn (fuel + 2)) [a_tstate, a_collectable] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_gc_c_finalize_garbage_L1046_fn (fuel + 2)) [a_tstate, a_collectable] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "gc_list_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "gc_list_is_empty" [a_collectable] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [a_collectable] s_2.2; let s_4 := defaultCEnv "_Py_FROM_GC" [s_3.1] s_3.2; let s_5 := defaultCEnv "gc_list_move" [s_3.1, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_PyGC_FINALIZED" [s_4.1] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [s_4.1] s_6.2; let s_8 := defaultCEnv "_PyGC_SET_FINALIZED" [s_4.1] s_7.2; let s_9 := defaultCEnv "__cwp_Py_INCREF" [s_4.1] s_8.2; let s_10 := defaultCEnv "finalize" [s_4.1] s_9.2; let s_11 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_10.2; let s_12 := defaultCEnv "__cwp_Py_DECREF" [s_4.1] s_11.2; let s_13 := defaultCEnv "gc_list_is_empty" [a_collectable] s_12.2; let s_14 := defaultCEnv "gc_list_merge" [(evalUnOp .addr CVal.null), a_collectable] s_13.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .and (evalUnOp .not s_6.1) (evalBinOp .ne (fieldVal s_7.2 s_7.1 "tp_finalize") (CVal.int 0)))).truthy = true → ((evalUnOp .not s_13.1)).truthy = false → ((callCFuncHeap (c_Python_gc_c_finalize_garbage_L1046_fn (fuel + 2)) [a_tstate, a_collectable] h).fields = (s_14.2).fields ∧ (callCFuncHeap (c_Python_gc_c_finalize_garbage_L1046_fn (fuel + 2)) [a_tstate, a_collectable] h).exc = (s_14.2).exc))) ∧
    (let s_1 := defaultCEnv "gc_list_init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "gc_list_is_empty" [a_collectable] s_1.2; let s_3 := defaultCEnv "_PyGCHead_NEXT" [a_collectable] s_2.2; let s_4 := defaultCEnv "_Py_FROM_GC" [s_3.1] s_3.2; let s_5 := defaultCEnv "gc_list_move" [s_3.1, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_PyGC_FINALIZED" [s_4.1] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [s_4.1] s_6.2; let s_8 := defaultCEnv "gc_list_is_empty" [a_collectable] s_7.2; let s_9 := defaultCEnv "gc_list_merge" [(evalUnOp .addr CVal.null), a_collectable] s_8.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .and (evalUnOp .not s_6.1) (evalBinOp .ne (fieldVal s_7.2 s_7.1 "tp_finalize") (CVal.int 0)))).truthy = false → ((evalUnOp .not s_8.1)).truthy = false → ((callCFuncHeap (c_Python_gc_c_finalize_garbage_L1046_fn (fuel + 2)) [a_tstate, a_collectable] h).fields = (s_9.2).fields ∧ (callCFuncHeap (c_Python_gc_c_finalize_garbage_L1046_fn (fuel + 2)) [a_tstate, a_collectable] h).exc = (s_9.2).exc)))

theorem c_Python_gc_c_finalize_garbage_L1046_thm : c_Python_gc_c_finalize_garbage_L1046_spec := by unfold c_Python_gc_c_finalize_garbage_L1046_spec c_Python_gc_c_finalize_garbage_L1046_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1083-1119` (`delete_garbage`). -/
def c_Python_gc_c_delete_garbage_L1083_fn (fuel : Nat) : CFunc :=
  { name := "delete_garbage"
    pyFile := "Python/gc.c"
    lineStart := 1083
    lineEnd := 1119
    params := ["tstate", "gcstate", "collectable", "old"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.whileLoop fuel (.unop .not (.call "gc_list_is_empty" [(.var "collectable")])) (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "collectable")]) (.seq (.callAssign "op" "_Py_FROM_GC" [(.var "gc")]) (.seq (.ifElse (.binop .band (.field (.var "gcstate") "debug") (.binop .shl (.int 1) (.int 5))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "gcstate") "garbage") (.int 0))])) (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "gcstate") "garbage"), (.var "op")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop)) (.ifElse (.binop .ne (.field (.call "__cwp_Py_TYPE" [(.var "op")]) "tp_clear") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "op")])) (.seq (.exprStmt (.call "clear" [(.var "op")])) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in tp_clear of %s"), (.field (.call "__cwp_Py_TYPE" [(.var "op")]) "tp_name")])) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "op")]))))) .nop)) (.ifElse (.binop .eq (.call "_PyGCHead_NEXT" [(.var "collectable")]) (.var "gc")) (.seq (.exprStmt (.call "gc_clear_collecting" [(.var "gc")])) (.exprStmt (.call "gc_list_move" [(.var "gc"), (.var "old")]))) .nop)))))) }

def c_Python_gc_c_delete_garbage_L1083_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_gcstate : Nat) (a_collectable : CVal) (a_old : CVal),
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "gc_list_is_empty" [a_collectable] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap (c_Python_gc_c_delete_garbage_L1083_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_collectable, a_old] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_gc_c_delete_garbage_L1083_fn (fuel + 2)) [a_tstate, (CVal.ptr o_gcstate), a_collectable, a_old] h).exc = (s_2.2).exc)))

theorem c_Python_gc_c_delete_garbage_L1083_thm : c_Python_gc_c_delete_garbage_L1083_spec := by unfold c_Python_gc_c_delete_garbage_L1083_spec c_Python_gc_c_delete_garbage_L1083_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1124-1139` (`show_stats_each_generations`). -/
def c_Python_gc_c_show_stats_each_generations_L1124_fn (fuel : Nat) : CFunc :=
  { name := "show_stats_each_generations"
    pyFile := "Python/gc.c"
    lineStart := 1124
    lineEnd := 1139
    params := ["gcstate"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.binop .lt (.var "i") (.int 3)) (.binop .lt (.var "pos") (.opaque "sizeof_" []))) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.call "PyOS_snprintf" [(.binop .add (.var "buf") (.var "pos")), (.binop .sub (.opaque "sizeof_" []) (.var "pos")), (.str " %zd"), (.call "gc_list_size" [(.unop .addr (.field (.index (.field (.var "gcstate") "generations") (.var "i")) "head"))])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "PySys_FormatStderr" [(.str "gc: objects in each generation:%s\\ngc: objects in permanent generation: %zd\\n"), (.var "buf"), (.call "gc_list_size" [(.unop .addr (.field (.field (.var "gcstate") "permanent_generation") "head"))])])))) }

def c_Python_gc_c_show_stats_each_generations_L1124_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_gcstate : Nat),
    (let s_1 := defaultCEnv "gc_list_size" [(evalUnOp .addr (fieldVal h (h.fields o_gcstate "permanent_generation") "head"))] h; let s_2 := defaultCEnv "PySys_FormatStderr" [(CVal.str "gc: objects in each generation:%s\\ngc: objects in permanent generation: %zd\\n"), CVal.null, s_1.1] s_1.2; (((evalBinOp .and (evalBinOp .lt (CVal.int 0) (CVal.int 3)) (evalBinOp .lt (CVal.int 0) (CVal.opaque "sizeof_" [])))).truthy = false → ((callCFuncHeap (c_Python_gc_c_show_stats_each_generations_L1124_fn (fuel + 2)) [(CVal.ptr o_gcstate)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_gc_c_show_stats_each_generations_L1124_fn (fuel + 2)) [(CVal.ptr o_gcstate)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "gc_list_size" [(evalUnOp .addr (fieldVal h (indexVal h (h.fields o_gcstate "generations") (CVal.int 0)) "head"))] h; let s_2 := defaultCEnv "PyOS_snprintf" [(evalBinOp .add CVal.null (CVal.int 0)), (evalBinOp .sub (CVal.opaque "sizeof_" []) (CVal.int 0)), (CVal.str " %zd"), s_1.1] s_1.2; let s_3 := defaultCEnv "gc_list_size" [(evalUnOp .addr (fieldVal s_2.2 (s_2.2.fields o_gcstate "permanent_generation") "head"))] s_2.2; let s_4 := defaultCEnv "PySys_FormatStderr" [(CVal.str "gc: objects in each generation:%s\\ngc: objects in permanent generation: %zd\\n"), CVal.null, s_3.1] s_3.2; (((evalBinOp .and (evalBinOp .lt (CVal.int 0) (CVal.int 3)) (evalBinOp .lt (CVal.int 0) (CVal.opaque "sizeof_" [])))).truthy = true → ((evalBinOp .and (evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 3)) (evalBinOp .lt (evalBinOp .add (CVal.int 0) s_2.1) (CVal.opaque "sizeof_" [])))).truthy = false → ((callCFuncHeap (c_Python_gc_c_show_stats_each_generations_L1124_fn (fuel + 2)) [(CVal.ptr o_gcstate)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_gc_c_show_stats_each_generations_L1124_fn (fuel + 2)) [(CVal.ptr o_gcstate)] h).exc = (s_4.2).exc)))

theorem c_Python_gc_c_show_stats_each_generations_L1124_thm : c_Python_gc_c_show_stats_each_generations_L1124_spec := by unfold c_Python_gc_c_show_stats_each_generations_L1124_spec c_Python_gc_c_show_stats_each_generations_L1124_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1169-1219` (`deduce_unreachable`). -/
def c_Python_gc_c_deduce_unreachable_L1169_fn : CFunc :=
  { name := "deduce_unreachable"
    pyFile := "Python/gc.c"
    lineStart := 1169
    lineEnd := 1219
    params := ["base", "unreachable"]
    body := (.seq (.callAssign "candidates" "update_refs" [(.var "base")]) (.seq (.exprStmt (.call "subtract_refs" [(.var "base")])) (.seq (.exprStmt (.call "gc_list_init" [(.var "unreachable")])) (.seq (.exprStmt (.call "move_unreachable" [(.var "base"), (.var "unreachable")])) (.ret (.var "candidates")))))) }

def c_Python_gc_c_deduce_unreachable_L1169_spec : Prop :=
  ∀ (h : CHeap) (a_base : CVal) (a_unreachable : CVal),
    (let s_1 := defaultCEnv "update_refs" [a_base] h; (callCFuncRet c_Python_gc_c_deduce_unreachable_L1169_fn [a_base, a_unreachable] h = s_1.1))

theorem c_Python_gc_c_deduce_unreachable_L1169_thm : c_Python_gc_c_deduce_unreachable_L1169_spec := by unfold c_Python_gc_c_deduce_unreachable_L1169_spec c_Python_gc_c_deduce_unreachable_L1169_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1316-1365` (`gc_select_generation`). -/
def c_Python_gc_c_gc_select_generation_L1316_fn (fuel : Nat) : CFunc :=
  { name := "gc_select_generation"
    pyFile := "Python/gc.c"
    lineStart := 1316
    lineEnd := 1365
    params := ["gcstate"]
    body := (.seq (.seq (.assignLocal "i" (.binop .sub (.int 3) (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.ifElse (.binop .gt (.field (.index (.field (.var "gcstate") "generations") (.var "i")) "count") (.field (.index (.field (.var "gcstate") "generations") (.var "i")) "threshold")) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.binop .sub (.int 3) (.int 1))) (.binop .lt (.field (.var "gcstate") "long_lived_pending") (.binop .div (.field (.var "gcstate") "long_lived_total") (.int 4)))) .nop .nop) (.ret (.var "i"))) .nop) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1)))) }

def c_Python_gc_c_gc_select_generation_L1316_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_gcstate : Nat),
    (((evalBinOp .ge (evalBinOp .sub (CVal.int 3) (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .gt (fieldVal h (indexVal h (h.fields o_gcstate "generations") (evalBinOp .sub (CVal.int 3) (CVal.int 1))) "count") (fieldVal h (indexVal h (h.fields o_gcstate "generations") (evalBinOp .sub (CVal.int 3) (CVal.int 1))) "threshold"))).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalBinOp .sub (CVal.int 3) (CVal.int 1)) (evalBinOp .sub (CVal.int 3) (CVal.int 1))) (evalBinOp .lt (h.fields o_gcstate "long_lived_pending") (evalBinOp .div (h.fields o_gcstate "long_lived_total") (CVal.int 4))))).truthy = true → (callCFuncRet (c_Python_gc_c_gc_select_generation_L1316_fn (fuel + 2)) [(CVal.ptr o_gcstate)] h = (evalBinOp .sub (CVal.int 3) (CVal.int 1)))) ∧
    (((evalBinOp .ge (evalBinOp .sub (CVal.int 3) (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .gt (fieldVal h (indexVal h (h.fields o_gcstate "generations") (evalBinOp .sub (CVal.int 3) (CVal.int 1))) "count") (fieldVal h (indexVal h (h.fields o_gcstate "generations") (evalBinOp .sub (CVal.int 3) (CVal.int 1))) "threshold"))).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalBinOp .sub (CVal.int 3) (CVal.int 1)) (evalBinOp .sub (CVal.int 3) (CVal.int 1))) (evalBinOp .lt (h.fields o_gcstate "long_lived_pending") (evalBinOp .div (h.fields o_gcstate "long_lived_total") (CVal.int 4))))).truthy = false → (callCFuncRet (c_Python_gc_c_gc_select_generation_L1316_fn (fuel + 2)) [(CVal.ptr o_gcstate)] h = (evalBinOp .sub (CVal.int 3) (CVal.int 1))))

theorem c_Python_gc_c_gc_select_generation_L1316_thm : c_Python_gc_c_gc_select_generation_L1316_spec := by unfold c_Python_gc_c_gc_select_generation_L1316_spec c_Python_gc_c_gc_select_generation_L1316_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1659-1669` (`referrersvisit`). -/
def c_Python_gc_c_referrersvisit_L1659_fn (fuel : Nat) : CFunc :=
  { name := "referrersvisit"
    pyFile := "Python/gc.c"
    lineStart := 1659
    lineEnd := 1669
    params := ["obj", "arg"]
    body := (.seq (.assignLocal "objs" (.var "arg")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyTuple_GET_SIZE" [(.var "objs")])) (.seq (.ifElse (.binop .eq (.call "__cwp_PyTuple_GET_ITEM" [(.var "objs"), (.var "i")]) (.var "obj")) (.ret (.int 1)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_gc_c_referrersvisit_L1659_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal) (o_arg : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_arg "__size__"))).truthy = false → (callCFuncRet (c_Python_gc_c_referrersvisit_L1659_fn (fuel + 2)) [a_obj, (CVal.ptr o_arg)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_arg), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_arg "__size__"))).truthy = true → ((evalBinOp .eq s_1.1 a_obj)).truthy = true → (callCFuncRet (c_Python_gc_c_referrersvisit_L1659_fn (fuel + 2)) [a_obj, (CVal.ptr o_arg)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_arg), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_arg "__size__"))).truthy = true → ((evalBinOp .eq s_1.1 a_obj)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_1.2.fields o_arg "__size__"))).truthy = false → (callCFuncRet (c_Python_gc_c_referrersvisit_L1659_fn (fuel + 2)) [a_obj, (CVal.ptr o_arg)] h = (CVal.int 0))))

theorem c_Python_gc_c_referrersvisit_L1659_thm : c_Python_gc_c_referrersvisit_L1659_spec := by unfold c_Python_gc_c_referrersvisit_L1659_spec c_Python_gc_c_referrersvisit_L1659_fn; c_wp_loop

/-- Mirror of `Python/gc.c:1672-1690` (`gc_referrers_for`). -/
def c_Python_gc_c_gc_referrers_for_L1672_fn (fuel : Nat) : CFunc :=
  { name := "gc_referrers_for"
    pyFile := "Python/gc.c"
    lineStart := 1672
    lineEnd := 1690
    params := ["objs", "list", "resultlist"]
    body := (.seq (.seq (.callAssign "gc" "_PyGCHead_NEXT" [(.var "list")]) (.whileLoop fuel (.binop .ne (.var "gc") (.var "list")) (.seq (.seq (.callAssign "obj" "_Py_FROM_GC" [(.var "gc")]) (.seq (.assignLocal "traverse" (.field (.call "__cwp_Py_TYPE" [(.var "obj")]) "tp_traverse")) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.var "objs")) (.binop .eq (.var "obj") (.var "resultlist"))) .nop .nop) (.ifElse (.call "traverse" [(.var "obj"), (.var "referrersvisit"), (.var "objs")]) (.ifElse (.binop .lt (.call "PyList_Append" [(.var "resultlist"), (.var "obj")]) (.int 0)) (.ret (.int 0)) .nop) .nop)))) (.callAssign "gc" "_PyGCHead_NEXT" [(.var "gc")])))) (.ret (.int 1))) }

def c_Python_gc_c_gc_referrers_for_L1672_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_objs : CVal) (a_list : CVal) (a_resultlist : CVal),
    (let s_1 := defaultCEnv "_PyGCHead_NEXT" [a_list] h; (((evalBinOp .ne s_1.1 a_list)).truthy = false → (callCFuncRet (c_Python_gc_c_gc_referrers_for_L1672_fn (fuel + 2)) [a_objs, a_list, a_resultlist] h = (CVal.int 1))))

theorem c_Python_gc_c_gc_referrers_for_L1672_thm : c_Python_gc_c_gc_referrers_for_L1672_spec := by unfold c_Python_gc_c_gc_referrers_for_L1672_spec c_Python_gc_c_gc_referrers_for_L1672_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-gc-c-finalize-garbage-L1046"
    pyFile := "Python/gc.c"
    pyFns := ["finalize_garbage"]
    statement := "finalize_garbage satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/gc.c:1046-1076"
    status := .proven
    prop := ``c_Python_gc_c_finalize_garbage_L1046_spec
    thm := some ``c_Python_gc_c_finalize_garbage_L1046_thm },
  { id := "c-wp-Python-gc-c-delete-garbage-L1083"
    pyFile := "Python/gc.c"
    pyFns := ["delete_garbage"]
    statement := "delete_garbage satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/gc.c:1083-1119"
    status := .proven
    prop := ``c_Python_gc_c_delete_garbage_L1083_spec
    thm := some ``c_Python_gc_c_delete_garbage_L1083_thm },
  { id := "c-wp-Python-gc-c-show-stats-each-generations-L1124"
    pyFile := "Python/gc.c"
    pyFns := ["show_stats_each_generations"]
    statement := "show_stats_each_generations satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:1124-1139"
    status := .proven
    prop := ``c_Python_gc_c_show_stats_each_generations_L1124_spec
    thm := some ``c_Python_gc_c_show_stats_each_generations_L1124_thm },
  { id := "c-wp-Python-gc-c-deduce-unreachable-L1169"
    pyFile := "Python/gc.c"
    pyFns := ["deduce_unreachable"]
    statement := "deduce_unreachable satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/gc.c:1169-1219"
    status := .proven
    prop := ``c_Python_gc_c_deduce_unreachable_L1169_spec
    thm := some ``c_Python_gc_c_deduce_unreachable_L1169_thm },
  { id := "c-wp-Python-gc-c-gc-select-generation-L1316"
    pyFile := "Python/gc.c"
    pyFns := ["gc_select_generation"]
    statement := "gc_select_generation satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/gc.c:1316-1365"
    status := .proven
    prop := ``c_Python_gc_c_gc_select_generation_L1316_spec
    thm := some ``c_Python_gc_c_gc_select_generation_L1316_thm },
  { id := "c-wp-Python-gc-c-referrersvisit-L1659"
    pyFile := "Python/gc.c"
    pyFns := ["referrersvisit"]
    statement := "referrersvisit satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/gc.c:1659-1669"
    status := .proven
    prop := ``c_Python_gc_c_referrersvisit_L1659_spec
    thm := some ``c_Python_gc_c_referrersvisit_L1659_thm },
  { id := "c-wp-Python-gc-c-gc-referrers-for-L1672"
    pyFile := "Python/gc.c"
    pyFns := ["gc_referrers_for"]
    statement := "gc_referrers_for satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/gc.c:1672-1690"
    status := .proven
    prop := ``c_Python_gc_c_gc_referrers_for_L1672_spec
    thm := some ``c_Python_gc_c_gc_referrers_for_L1672_thm }
]

end PyLean.CWP.CWave24i
