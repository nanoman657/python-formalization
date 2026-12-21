import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave9a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_sre/sre.c:488-499` (`state_reset`). -/
def c_Modules__sre_sre_c_state_reset_L488_fn : CFunc :=
  { name := "state_reset"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 488
    lineEnd := 499
    params := ["state"]
    body := (.seq (.assignField (.var "state") "lastmark" (.unop .neg (.int 1))) (.seq (.assignField (.var "state") "lastindex" (.unop .neg (.int 1))) (.seq (.assignField (.var "state") "repeat" (.int 0)) (.exprStmt (.call "data_stack_dealloc" [(.var "state")]))))) }

def c_Modules__sre_sre_c_state_reset_L488_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (callCFuncHeap c_Modules__sre_sre_c_state_reset_L488_fn [(.ptr o_state)] h).fields = ((defaultCEnv "data_stack_dealloc" [(.ptr o_state)] (((h.setField o_state "lastmark" (evalUnOp .neg (.int 1))).setField o_state "lastindex" (evalUnOp .neg (.int 1))).setField o_state "repeat" (.int 0))).2).fields ∧
    (callCFuncHeap c_Modules__sre_sre_c_state_reset_L488_fn [(.ptr o_state)] h).exc = ((defaultCEnv "data_stack_dealloc" [(.ptr o_state)] (((h.setField o_state "lastmark" (evalUnOp .neg (.int 1))).setField o_state "lastindex" (evalUnOp .neg (.int 1))).setField o_state "repeat" (.int 0))).2).exc

theorem c_Modules__sre_sre_c_state_reset_L488_thm : c_Modules__sre_sre_c_state_reset_L488_spec := by unfold c_Modules__sre_sre_c_state_reset_L488_spec c_Modules__sre_sre_c_state_reset_L488_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:637-651` (`getslice`). -/
def c_Modules__sre_sre_c_getslice_L637_fn : CFunc :=
  { name := "getslice"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 637
    lineEnd := 651
    params := ["isbytes", "ptr", "string", "start", "end"]
    body := (.ifElse (.var "isbytes") (.seq (.ifElse (.binop .and (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "string"), (.unop .addr (.var "PyBytes_Type"))]) (.binop .eq (.var "start") (.int 0))) (.binop .eq (.var "end") (.call "PyBytes_GET_SIZE" [(.var "string")]))) (.ret (.call "_Py_NewRef" [(.var "string")])) .nop) (.ret (.call "PyBytes_FromStringAndSize" [(.binop .add (.var "ptr") (.var "start")), (.binop .sub (.var "end") (.var "start"))]))) (.ret (.call "PyUnicode_Substring" [(.var "string"), (.var "start"), (.var "end")]))) }

def c_Modules__sre_sre_c_getslice_L637_spec : Prop :=
  ∀ (h : CHeap) (a_isbytes : CVal) (a_ptr : CVal) (a_string : CVal) (a_start : CVal) (a_end : CVal),
    ((a_isbytes).truthy = true → ((evalBinOp .and (evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [a_string, (evalUnOp .addr .null)] h).1 (evalBinOp .eq a_start (.int 0))) (evalBinOp .eq a_end (defaultCEnv "PyBytes_GET_SIZE" [a_string] (defaultCEnv "_Py_IS_TYPE_impl" [a_string, (evalUnOp .addr .null)] h).2).1))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_getslice_L637_fn [a_isbytes, a_ptr, a_string, a_start, a_end] h = (defaultCEnv "_Py_NewRef" [a_string] (defaultCEnv "PyBytes_GET_SIZE" [a_string] (defaultCEnv "_Py_IS_TYPE_impl" [a_string, (evalUnOp .addr .null)] h).2).2).1)) ∧
    ((a_isbytes).truthy = true → ((evalBinOp .and (evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [a_string, (evalUnOp .addr .null)] h).1 (evalBinOp .eq a_start (.int 0))) (evalBinOp .eq a_end (defaultCEnv "PyBytes_GET_SIZE" [a_string] (defaultCEnv "_Py_IS_TYPE_impl" [a_string, (evalUnOp .addr .null)] h).2).1))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_getslice_L637_fn [a_isbytes, a_ptr, a_string, a_start, a_end] h = (defaultCEnv "PyBytes_FromStringAndSize" [(evalBinOp .add a_ptr a_start), (evalBinOp .sub a_end a_start)] (defaultCEnv "PyBytes_GET_SIZE" [a_string] (defaultCEnv "_Py_IS_TYPE_impl" [a_string, (evalUnOp .addr .null)] h).2).2).1)) ∧
    ((a_isbytes).truthy = false → (callCFuncRet c_Modules__sre_sre_c_getslice_L637_fn [a_isbytes, a_ptr, a_string, a_start, a_end] h = (defaultCEnv "PyUnicode_Substring" [a_string, a_start, a_end] h).1))

theorem c_Modules__sre_sre_c_getslice_L637_thm : c_Modules__sre_sre_c_getslice_L637_spec := by unfold c_Modules__sre_sre_c_getslice_L637_spec c_Modules__sre_sre_c_getslice_L637_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:748-756` (`sre_match`). -/
def c_Modules__sre_sre_c_sre_match_L748_fn : CFunc :=
  { name := "sre_match"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 748
    lineEnd := 756
    params := ["state", "pattern"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "state") "charsize") (.int 1)) (.ret (.call "sre_ucs1_match" [(.var "state"), (.var "pattern"), (.int 1)])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "state") "charsize") (.int 2)) (.ret (.call "sre_ucs2_match" [(.var "state"), (.var "pattern"), (.int 1)])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "sre_ucs4_match" [(.var "state"), (.var "pattern"), (.int 1)]))))) }

def c_Modules__sre_sre_c_sre_match_L748_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_pattern : CVal),
    (((evalBinOp .eq (h.fields o_state "charsize") (.int 1))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_sre_match_L748_fn [(.ptr o_state), a_pattern] h = (defaultCEnv "sre_ucs1_match" [(.ptr o_state), a_pattern, (.int 1)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_state "charsize") (.int 1))).truthy = false → ((evalBinOp .eq (h.fields o_state "charsize") (.int 2))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_sre_match_L748_fn [(.ptr o_state), a_pattern] h = (defaultCEnv "sre_ucs2_match" [(.ptr o_state), a_pattern, (.int 1)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_state "charsize") (.int 1))).truthy = false → ((evalBinOp .eq (h.fields o_state "charsize") (.int 2))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_sre_match_L748_fn [(.ptr o_state), a_pattern] h = (defaultCEnv "sre_ucs4_match" [(.ptr o_state), a_pattern, (.int 1)] h).1))

theorem c_Modules__sre_sre_c_sre_match_L748_thm : c_Modules__sre_sre_c_sre_match_L748_spec := by unfold c_Modules__sre_sre_c_sre_match_L748_spec c_Modules__sre_sre_c_sre_match_L748_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:759-767` (`sre_search`). -/
def c_Modules__sre_sre_c_sre_search_L759_fn : CFunc :=
  { name := "sre_search"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 759
    lineEnd := 767
    params := ["state", "pattern"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "state") "charsize") (.int 1)) (.ret (.call "sre_ucs1_search" [(.var "state"), (.var "pattern")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "state") "charsize") (.int 2)) (.ret (.call "sre_ucs2_search" [(.var "state"), (.var "pattern")])) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "sre_ucs4_search" [(.var "state"), (.var "pattern")]))))) }

def c_Modules__sre_sre_c_sre_search_L759_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_pattern : CVal),
    (((evalBinOp .eq (h.fields o_state "charsize") (.int 1))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_sre_search_L759_fn [(.ptr o_state), a_pattern] h = (defaultCEnv "sre_ucs1_search" [(.ptr o_state), a_pattern] h).1)) ∧
    (((evalBinOp .eq (h.fields o_state "charsize") (.int 1))).truthy = false → ((evalBinOp .eq (h.fields o_state "charsize") (.int 2))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_sre_search_L759_fn [(.ptr o_state), a_pattern] h = (defaultCEnv "sre_ucs2_search" [(.ptr o_state), a_pattern] h).1)) ∧
    (((evalBinOp .eq (h.fields o_state "charsize") (.int 1))).truthy = false → ((evalBinOp .eq (h.fields o_state "charsize") (.int 2))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_sre_search_L759_fn [(.ptr o_state), a_pattern] h = (defaultCEnv "sre_ucs4_search" [(.ptr o_state), a_pattern] h).1))

theorem c_Modules__sre_sre_c_sre_search_L759_thm : c_Modules__sre_sre_c_sre_search_L759_spec := by unfold c_Modules__sre_sre_c_sre_search_L759_spec c_Modules__sre_sre_c_sre_search_L759_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:1055-1063` (`_sre_SRE_Pattern_scanner_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_fn : CFunc :=
  { name := "_sre_SRE_Pattern_scanner_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1055
    lineEnd := 1063
    params := ["self", "cls", "string", "pos", "endpos"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.ret (.call "pattern_scanner" [(.var "module_state"), (.var "self"), (.var "string"), (.var "pos"), (.var "endpos")]))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_string : CVal) (a_pos : CVal) (a_endpos : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_fn [a_self, a_cls, a_string, a_pos, a_endpos] h = (defaultCEnv "pattern_scanner" [(defaultCEnv "get_sre_module_state" [(defaultCEnv "PyType_GetModule" [a_cls] h).1] (defaultCEnv "PyType_GetModule" [a_cls] h).2).1, a_self, a_string, a_pos, a_endpos] (defaultCEnv "get_sre_module_state" [(defaultCEnv "PyType_GetModule" [a_cls] h).1] (defaultCEnv "PyType_GetModule" [a_cls] h).2).2).1

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_spec c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:1436-1443` (`_sre_SRE_Pattern_sub_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_fn : CFunc :=
  { name := "_sre_SRE_Pattern_sub_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1436
    lineEnd := 1443
    params := ["self", "cls", "repl", "string", "count"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.ret (.call "pattern_subx" [(.var "module_state"), (.var "self"), (.var "repl"), (.var "string"), (.var "count"), (.int 0)]))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_repl : CVal) (a_string : CVal) (a_count : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_fn [a_self, a_cls, a_repl, a_string, a_count] h = (defaultCEnv "pattern_subx" [(defaultCEnv "get_sre_module_state" [(defaultCEnv "PyType_GetModule" [a_cls] h).1] (defaultCEnv "PyType_GetModule" [a_cls] h).2).1, a_self, a_repl, a_string, a_count, (.int 0)] (defaultCEnv "get_sre_module_state" [(defaultCEnv "PyType_GetModule" [a_cls] h).1] (defaultCEnv "PyType_GetModule" [a_cls] h).2).2).1

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_spec c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:1459-1467` (`_sre_SRE_Pattern_subn_impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_fn : CFunc :=
  { name := "_sre_SRE_Pattern_subn_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1459
    lineEnd := 1467
    params := ["self", "cls", "repl", "string", "count"]
    body := (.seq (.callAssign "module_state" "get_sre_module_state" [(.call "PyType_GetModule" [(.var "cls")])]) (.ret (.call "pattern_subx" [(.var "module_state"), (.var "self"), (.var "repl"), (.var "string"), (.var "count"), (.int 1)]))) }

def c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_repl : CVal) (a_string : CVal) (a_count : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_fn [a_self, a_cls, a_repl, a_string, a_count] h = (defaultCEnv "pattern_subx" [(defaultCEnv "get_sre_module_state" [(defaultCEnv "PyType_GetModule" [a_cls] h).1] (defaultCEnv "PyType_GetModule" [a_cls] h).2).1, a_self, a_repl, a_string, a_count, (.int 1)] (defaultCEnv "get_sre_module_state" [(defaultCEnv "PyType_GetModule" [a_cls] h).1] (defaultCEnv "PyType_GetModule" [a_cls] h).2).2).1

theorem c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_thm : c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_spec c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:1475-1479` (`_sre_SRE_Pattern___copy___impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_fn : CFunc :=
  { name := "_sre_SRE_Pattern___copy___impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1475
    lineEnd := 1479
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_thm : c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_spec c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:1490-1494` (`_sre_SRE_Pattern___deepcopy___impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_fn : CFunc :=
  { name := "_sre_SRE_Pattern___deepcopy___impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1490
    lineEnd := 1494
    params := ["self", "memo"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_memo : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_fn [a_self, a_memo] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_thm : c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_spec c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:1604-1610` (`pattern_groupindex`). -/
def c_Modules__sre_sre_c_pattern_groupindex_L1604_fn : CFunc :=
  { name := "pattern_groupindex"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 1604
    lineEnd := 1610
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "groupindex") (.int 0)) (.ret (.call "PyDict_New" [])) .nop) (.ret (.call "PyDictProxy_New" [(.field (.var "self") "groupindex")])))) }

def c_Modules__sre_sre_c_pattern_groupindex_L1604_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .eq (h.fields o_op "groupindex") (.int 0))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_pattern_groupindex_L1604_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "PyDict_New" [] h).1)) ∧
    (((evalBinOp .eq (h.fields o_op "groupindex") (.int 0))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_pattern_groupindex_L1604_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "PyDictProxy_New" [(h.fields o_op "groupindex")] h).1))

theorem c_Modules__sre_sre_c_pattern_groupindex_L1604_thm : c_Modules__sre_sre_c_pattern_groupindex_L1604_spec := by unfold c_Modules__sre_sre_c_pattern_groupindex_L1604_spec c_Modules__sre_sre_c_pattern_groupindex_L1604_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2440-2444` (`match_getitem`). -/
def c_Modules__sre_sre_c_match_getitem_L2440_fn : CFunc :=
  { name := "match_getitem"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2440
    lineEnd := 2444
    params := ["op", "name"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "match_getslice" [(.var "self"), (.var "name"), (.unop .addr (.opaque "Py_None" []))]))) }

def c_Modules__sre_sre_c_match_getitem_L2440_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_name : CVal),
    callCFuncRet c_Modules__sre_sre_c_match_getitem_L2440_fn [a_op, a_name] h = (defaultCEnv "match_getslice" [a_op, a_name, (evalUnOp .addr (.opaque "Py_None" []))] h).1

theorem c_Modules__sre_sre_c_match_getitem_L2440_thm : c_Modules__sre_sre_c_match_getitem_L2440_spec := by unfold c_Modules__sre_sre_c_match_getitem_L2440_spec c_Modules__sre_sre_c_match_getitem_L2440_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2574-2587` (`_pair`). -/
def c_Modules__sre_sre_c__pair_L2574_fn : CFunc :=
  { name := "_pair"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2574
    lineEnd := 2587
    params := ["i1", "i2"]
    body := (.seq (.callAssign "item1" "PyLong_FromSsize_t" [(.var "i1")]) (.seq (.ifElse (.unop .not (.var "item1")) (.ret (.int 0)) .nop) (.seq (.callAssign "item2" "PyLong_FromSsize_t" [(.var "i2")]) (.seq (.ifElse (.unop .not (.var "item2")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "item1")])) (.ret (.int 0))) .nop) (.ret (.call "_PyTuple_FromPairSteal" [(.var "item1"), (.var "item2")])))))) }

def c_Modules__sre_sre_c__pair_L2574_spec : Prop :=
  ∀ (h : CHeap) (a_i1 : CVal) (a_i2 : CVal),
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__pair_L2574_fn [a_i1, a_i2] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i2] (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).2).1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c__pair_L2574_fn [a_i1, a_i2] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyLong_FromSsize_t" [a_i2] (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).2).1)).truthy = false → (callCFuncRet c_Modules__sre_sre_c__pair_L2574_fn [a_i1, a_i2] h = (defaultCEnv "_PyTuple_FromPairSteal" [(defaultCEnv "PyLong_FromSsize_t" [a_i1] h).1, (defaultCEnv "PyLong_FromSsize_t" [a_i2] (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).2).1] (defaultCEnv "PyLong_FromSsize_t" [a_i2] (defaultCEnv "PyLong_FromSsize_t" [a_i1] h).2).2).1))

theorem c_Modules__sre_sre_c__pair_L2574_thm : c_Modules__sre_sre_c__pair_L2574_spec := by unfold c_Modules__sre_sre_c__pair_L2574_spec c_Modules__sre_sre_c__pair_L2574_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:61-67` (`sre_isalnum`). -/
def c_Modules__sre_sre_c_sre_isalnum_L61_fn : CFunc :=
  { name := "sre_isalnum"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 61
    lineEnd := 67
    params := ["ch"]
    body := (.ret (.binop .band (.index (.unop .deref (.call "__ctype_b_loc" [])) (.var "ch")) (.var "_ISalnum"))) }

def c_Modules__sre_sre_c_sre_isalnum_L61_spec : Prop :=
  ∀ (h : CHeap) (i_ch : Int),
    callCFuncRet c_Modules__sre_sre_c_sre_isalnum_L61_fn [(.int i_ch)] h = (evalBinOp .band (match (evalUnOp .deref (defaultCEnv "__ctype_b_loc" [] h).1), (.int i_ch) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) .null)

theorem c_Modules__sre_sre_c_sre_isalnum_L61_thm : c_Modules__sre_sre_c_sre_isalnum_L61_spec := by unfold c_Modules__sre_sre_c_sre_isalnum_L61_spec c_Modules__sre_sre_c_sre_isalnum_L61_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:69-75` (`sre_tolower`). -/
def c_Modules__sre_sre_c_sre_tolower_L69_fn : CFunc :=
  { name := "sre_tolower"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 69
    lineEnd := 75
    params := ["ch"]
    body := (.ret (.call "tolower" [(.var "ch")])) }

def c_Modules__sre_sre_c_sre_tolower_L69_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Modules__sre_sre_c_sre_tolower_L69_fn [a_ch] h = (defaultCEnv "tolower" [a_ch] h).1

theorem c_Modules__sre_sre_c_sre_tolower_L69_thm : c_Modules__sre_sre_c_sre_tolower_L69_spec := by unfold c_Modules__sre_sre_c_sre_tolower_L69_spec c_Modules__sre_sre_c_sre_tolower_L69_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:77-83` (`sre_toupper`). -/
def c_Modules__sre_sre_c_sre_toupper_L77_fn : CFunc :=
  { name := "sre_toupper"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 77
    lineEnd := 83
    params := ["ch"]
    body := (.ret (.call "toupper" [(.var "ch")])) }

def c_Modules__sre_sre_c_sre_toupper_L77_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Modules__sre_sre_c_sre_toupper_L77_fn [a_ch] h = (defaultCEnv "toupper" [a_ch] h).1

theorem c_Modules__sre_sre_c_sre_toupper_L77_thm : c_Modules__sre_sre_c_sre_toupper_L77_spec := by unfold c_Modules__sre_sre_c_sre_toupper_L77_spec c_Modules__sre_sre_c_sre_toupper_L77_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:173-176` (`sre_lower_unicode`). -/
def c_Modules__sre_sre_c_sre_lower_unicode_L173_fn : CFunc :=
  { name := "sre_lower_unicode"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 173
    lineEnd := 176
    params := ["ch"]
    body := (.ret (.call "_PyUnicode_ToLowercase" [(.var "ch")])) }

def c_Modules__sre_sre_c_sre_lower_unicode_L173_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Modules__sre_sre_c_sre_lower_unicode_L173_fn [a_ch] h = (defaultCEnv "_PyUnicode_ToLowercase" [a_ch] h).1

theorem c_Modules__sre_sre_c_sre_lower_unicode_L173_thm : c_Modules__sre_sre_c_sre_lower_unicode_L173_spec := by unfold c_Modules__sre_sre_c_sre_lower_unicode_L173_spec c_Modules__sre_sre_c_sre_lower_unicode_L173_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:178-181` (`sre_upper_unicode`). -/
def c_Modules__sre_sre_c_sre_upper_unicode_L178_fn : CFunc :=
  { name := "sre_upper_unicode"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 178
    lineEnd := 181
    params := ["ch"]
    body := (.ret (.call "_PyUnicode_ToUppercase" [(.var "ch")])) }

def c_Modules__sre_sre_c_sre_upper_unicode_L178_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    callCFuncRet c_Modules__sre_sre_c_sre_upper_unicode_L178_fn [a_ch] h = (defaultCEnv "_PyUnicode_ToUppercase" [a_ch] h).1

theorem c_Modules__sre_sre_c_sre_upper_unicode_L178_thm : c_Modules__sre_sre_c_sre_upper_unicode_L178_spec := by unfold c_Modules__sre_sre_c_sre_upper_unicode_L178_spec c_Modules__sre_sre_c_sre_upper_unicode_L178_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:252-271` (`data_stack_grow`). -/
def c_Modules__sre_sre_c_data_stack_grow_L252_fn : CFunc :=
  { name := "data_stack_grow"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 252
    lineEnd := 271
    params := ["state", "size"]
    body := (.seq (.assignLocal "minsize" (.binop .add (.field (.var "state") "data_stack_base") (.var "size"))) (.seq (.assignLocal "cursize" (.field (.var "state") "data_stack_size")) (.seq (.ifElse (.binop .lt (.var "cursize") (.var "minsize")) (.seq (.assignLocal "cursize" (.binop .add (.binop .add (.var "minsize") (.binop .div (.var "minsize") (.int 4))) (.int 1024))) (.seq (.callAssign "stack" "PyMem_Realloc" [(.field (.var "state") "data_stack"), (.var "cursize")]) (.seq (.ifElse (.unop .not (.var "stack")) (.seq (.exprStmt (.call "data_stack_dealloc" [(.var "state")])) (.ret (.unop .neg (.int 9)))) .nop) (.seq (.assignField (.var "state") "data_stack" (.var "stack")) (.assignField (.var "state") "data_stack_size" (.var "cursize")))))) .nop) (.ret (.int 0))))) }

def c_Modules__sre_sre_c_data_stack_grow_L252_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_size : CVal),
    (((evalBinOp .lt (h.fields o_state "data_stack_size") (evalBinOp .add (h.fields o_state "data_stack_base") a_size))).truthy = true → ((evalUnOp .not (defaultCEnv "PyMem_Realloc" [(h.fields o_state "data_stack"), (evalBinOp .add (evalBinOp .add (evalBinOp .add (h.fields o_state "data_stack_base") a_size) (evalBinOp .div (evalBinOp .add (h.fields o_state "data_stack_base") a_size) (.int 4))) (.int 1024))] h).1)).truthy = true → (callCFuncRet c_Modules__sre_sre_c_data_stack_grow_L252_fn [(.ptr o_state), a_size] h = (evalUnOp .neg (.int 9)))) ∧
    (((evalBinOp .lt (h.fields o_state "data_stack_size") (evalBinOp .add (h.fields o_state "data_stack_base") a_size))).truthy = true → ((evalUnOp .not (defaultCEnv "PyMem_Realloc" [(h.fields o_state "data_stack"), (evalBinOp .add (evalBinOp .add (evalBinOp .add (h.fields o_state "data_stack_base") a_size) (evalBinOp .div (evalBinOp .add (h.fields o_state "data_stack_base") a_size) (.int 4))) (.int 1024))] h).1)).truthy = false → (callCFuncRet c_Modules__sre_sre_c_data_stack_grow_L252_fn [(.ptr o_state), a_size] h = (.int 0))) ∧
    (((evalBinOp .lt (h.fields o_state "data_stack_size") (evalBinOp .add (h.fields o_state "data_stack_base") a_size))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_data_stack_grow_L252_fn [(.ptr o_state), a_size] h = (.int 0)))

theorem c_Modules__sre_sre_c_data_stack_grow_L252_thm : c_Modules__sre_sre_c_data_stack_grow_L252_spec := by unfold c_Modules__sre_sre_c_data_stack_grow_L252_spec c_Modules__sre_sre_c_data_stack_grow_L252_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:386-391` (`get_sre_module_state`). -/
def c_Modules__sre_sre_c_get_sre_module_state_L386_fn : CFunc :=
  { name := "get_sre_module_state"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 386
    lineEnd := 391
    params := ["m"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "m")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules__sre_sre_c_get_sre_module_state_L386_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    callCFuncRet c_Modules__sre_sre_c_get_sre_module_state_L386_fn [a_m] h = (defaultCEnv "_PyModule_GetState" [a_m] h).1

theorem c_Modules__sre_sre_c_get_sre_module_state_L386_thm : c_Modules__sre_sre_c_get_sre_module_state_L386_spec := by unfold c_Modules__sre_sre_c_get_sre_module_state_L386_spec c_Modules__sre_sre_c_get_sre_module_state_L386_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:419-423` (`_sre_getcodesize_impl`). -/
def c_Modules__sre_sre_c__sre_getcodesize_impl_L419_fn : CFunc :=
  { name := "_sre_getcodesize_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 419
    lineEnd := 423
    params := ["module"]
    body := (.ret (.opaque "sizeof_Py_UCS4" [])) }

def c_Modules__sre_sre_c__sre_getcodesize_impl_L419_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_getcodesize_impl_L419_fn [a_module] h = (.opaque "sizeof_Py_UCS4" [])

theorem c_Modules__sre_sre_c__sre_getcodesize_impl_L419_thm : c_Modules__sre_sre_c__sre_getcodesize_impl_L419_spec := by unfold c_Modules__sre_sre_c__sre_getcodesize_impl_L419_spec c_Modules__sre_sre_c__sre_getcodesize_impl_L419_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:450-455` (`_sre_unicode_iscased_impl`). -/
def c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_fn : CFunc :=
  { name := "_sre_unicode_iscased_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 450
    lineEnd := 455
    params := ["module", "character"]
    body := (.seq (.assignLocal "ch" (.var "character")) (.ret (.binop .or (.binop .ne (.var "ch") (.call "sre_lower_unicode" [(.var "ch")])) (.binop .ne (.var "ch") (.call "sre_upper_unicode" [(.var "ch")]))))) }

def c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_character : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_fn [a_module, a_character] h = (evalBinOp .or (evalBinOp .ne a_character (defaultCEnv "sre_lower_unicode" [a_character] h).1) (evalBinOp .ne a_character (defaultCEnv "sre_upper_unicode" [a_character] (defaultCEnv "sre_lower_unicode" [a_character] h).2).1))

theorem c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_thm : c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_spec := by unfold c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_spec c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:481-485` (`_sre_unicode_tolower_impl`). -/
def c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_fn : CFunc :=
  { name := "_sre_unicode_tolower_impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 481
    lineEnd := 485
    params := ["module", "character"]
    body := (.ret (.call "sre_lower_unicode" [(.var "character")])) }

def c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_character : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_fn [a_module, a_character] h = (defaultCEnv "sre_lower_unicode" [a_character] h).1

theorem c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_thm : c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_spec := by unfold c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_spec c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2644-2648` (`_sre_SRE_Match___copy___impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_fn : CFunc :=
  { name := "_sre_SRE_Match___copy___impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2644
    lineEnd := 2648
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_thm : c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_spec c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2659-2663` (`_sre_SRE_Match___deepcopy___impl`). -/
def c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_fn : CFunc :=
  { name := "_sre_SRE_Match___deepcopy___impl"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2659
    lineEnd := 2663
    params := ["self", "memo"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_memo : CVal),
    callCFuncRet c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_fn [a_self, a_memo] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_thm : c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_spec := by unfold c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_spec c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2675-2681` (`match_lastindex_get`). -/
def c_Modules__sre_sre_c_match_lastindex_get_L2675_fn : CFunc :=
  { name := "match_lastindex_get"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2675
    lineEnd := 2681
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ge (.field (.var "self") "lastindex") (.int 0)) (.ret (.call "PyLong_FromSsize_t" [(.field (.var "self") "lastindex")])) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__sre_sre_c_match_lastindex_get_L2675_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .ge (h.fields o_op "lastindex") (.int 0))).truthy = true → (callCFuncRet c_Modules__sre_sre_c_match_lastindex_get_L2675_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "PyLong_FromSsize_t" [(h.fields o_op "lastindex")] h).1)) ∧
    (((evalBinOp .ge (h.fields o_op "lastindex") (.int 0))).truthy = false → (callCFuncRet c_Modules__sre_sre_c_match_lastindex_get_L2675_fn [(.ptr o_op), a__unused_ignored] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__sre_sre_c_match_lastindex_get_L2675_thm : c_Modules__sre_sre_c_match_lastindex_get_L2675_spec := by unfold c_Modules__sre_sre_c_match_lastindex_get_L2675_spec c_Modules__sre_sre_c_match_lastindex_get_L2675_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2699-2706` (`match_regs_get`). -/
def c_Modules__sre_sre_c_match_regs_get_L2699_fn : CFunc :=
  { name := "match_regs_get"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2699
    lineEnd := 2706
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ifElse (.field (.var "self") "regs") (.ret (.call "_Py_NewRef" [(.field (.var "self") "regs")])) (.ret (.call "match_regs" [(.var "self")])))) }

def c_Modules__sre_sre_c_match_regs_get_L2699_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((h.fields o_op "regs")).truthy = true → (callCFuncRet c_Modules__sre_sre_c_match_regs_get_L2699_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "regs")] h).1)) ∧
    (((h.fields o_op "regs")).truthy = false → (callCFuncRet c_Modules__sre_sre_c_match_regs_get_L2699_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "match_regs" [(.ptr o_op)] h).1))

theorem c_Modules__sre_sre_c_match_regs_get_L2699_thm : c_Modules__sre_sre_c_match_regs_get_L2699_spec := by unfold c_Modules__sre_sre_c_match_regs_get_L2699_spec c_Modules__sre_sre_c_match_regs_get_L2699_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:2851-2855` (`scanner_end`). -/
def c_Modules__sre_sre_c_scanner_end_L2851_fn : CFunc :=
  { name := "scanner_end"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 2851
    lineEnd := 2855
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignField (.var "self") "executing" (.int 0))) }

def c_Modules__sre_sre_c_scanner_end_L2851_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncHeap c_Modules__sre_sre_c_scanner_end_L2851_fn [(.ptr o_self)] h).fields o_self "executing" = (.int 0) ∧
    (∀ f' : String, f' ≠ "executing" → (callCFuncHeap c_Modules__sre_sre_c_scanner_end_L2851_fn [(.ptr o_self)] h).fields o_self f' = h.fields o_self f')

theorem c_Modules__sre_sre_c_scanner_end_L2851_thm : c_Modules__sre_sre_c_scanner_end_L2851_spec := by unfold c_Modules__sre_sre_c_scanner_end_L2851_spec c_Modules__sre_sre_c_scanner_end_L2851_fn; c_wp

/-- Mirror of `Modules/_sre/sre.c:3386-3389` (`sre_free`). -/
def c_Modules__sre_sre_c_sre_free_L3386_fn : CFunc :=
  { name := "sre_free"
    pyFile := "Modules/_sre/sre.c"
    lineStart := 3386
    lineEnd := 3389
    params := ["module"]
    body := (.exprStmt (.call "sre_clear" [(.var "module")])) }

def c_Modules__sre_sre_c_sre_free_L3386_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__sre_sre_c_sre_free_L3386_fn [a_module] h).fields = ((defaultCEnv "sre_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__sre_sre_c_sre_free_L3386_fn [a_module] h).exc = ((defaultCEnv "sre_clear" [a_module] h).2).exc

theorem c_Modules__sre_sre_c_sre_free_L3386_thm : c_Modules__sre_sre_c_sre_free_L3386_spec := by unfold c_Modules__sre_sre_c_sre_free_L3386_spec c_Modules__sre_sre_c_sre_free_L3386_fn; c_wp

/-- Mirror of `Objects/frameobject.c:85-93` (`framelocalsproxy_hasval`). -/
def c_Objects_frameobject_c_framelocalsproxy_hasval_L85_fn : CFunc :=
  { name := "framelocalsproxy_hasval"
    pyFile := "Objects/frameobject.c"
    lineStart := 85
    lineEnd := 93
    params := ["frame", "co", "i"]
    body := (.seq (.callAssign "value" "framelocalsproxy_getval" [(.var "frame"), (.var "co"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.ret (.int 1))))) }

def c_Objects_frameobject_c_framelocalsproxy_hasval_L85_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal) (a_co : CVal) (a_i : CVal),
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_getval" [a_frame, a_co, a_i] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_hasval_L85_fn [a_frame, a_co, a_i] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_getval" [a_frame, a_co, a_i] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_hasval_L85_fn [a_frame, a_co, a_i] h = (.int 1)))

theorem c_Objects_frameobject_c_framelocalsproxy_hasval_L85_thm : c_Objects_frameobject_c_framelocalsproxy_hasval_L85_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_hasval_L85_spec c_Objects_frameobject_c_framelocalsproxy_hasval_L85_fn; c_wp

/-- Mirror of `Objects/frameobject.c:470-481` (`framelocalsproxy_iter`). -/
def c_Objects_frameobject_c_framelocalsproxy_iter_L470_fn : CFunc :=
  { name := "framelocalsproxy_iter"
    pyFile := "Objects/frameobject.c"
    lineStart := 470
    lineEnd := 481
    params := ["self"]
    body := (.seq (.callAssign "keys" "framelocalsproxy_keys" [(.var "self"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "keys") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "iter" "PyObject_GetIter" [(.var "keys")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "keys")])) (.ret (.var "iter")))))) }

def c_Objects_frameobject_c_framelocalsproxy_iter_L470_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_iter_L470_fn [a_self] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_iter_L470_fn [a_self] h = (defaultCEnv "PyObject_GetIter" [(defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1] (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).2).1))

theorem c_Objects_frameobject_c_framelocalsproxy_iter_L470_thm : c_Objects_frameobject_c_framelocalsproxy_iter_L470_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_iter_L470_spec c_Objects_frameobject_c_framelocalsproxy_iter_L470_fn; c_wp

/-- Mirror of `Objects/frameobject.c:714-721` (`framelocalsproxy___contains__`). -/
def c_Objects_frameobject_c_framelocalsproxy___contains___L714_fn : CFunc :=
  { name := "framelocalsproxy___contains__"
    pyFile := "Objects/frameobject.c"
    lineStart := 714
    lineEnd := 721
    params := ["self", "key"]
    body := (.seq (.callAssign "result" "framelocalsproxy_contains" [(.var "self"), (.var "key")]) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyBool_FromLong" [(.var "result")])))) }

def c_Objects_frameobject_c_framelocalsproxy___contains___L714_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal),
    (((evalBinOp .lt (defaultCEnv "framelocalsproxy_contains" [a_self, a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy___contains___L714_fn [a_self, a_key] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "framelocalsproxy_contains" [a_self, a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy___contains___L714_fn [a_self, a_key] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "framelocalsproxy_contains" [a_self, a_key] h).1] (defaultCEnv "framelocalsproxy_contains" [a_self, a_key] h).2).1))

theorem c_Objects_frameobject_c_framelocalsproxy___contains___L714_thm : c_Objects_frameobject_c_framelocalsproxy___contains___L714_spec := by unfold c_Objects_frameobject_c_framelocalsproxy___contains___L714_spec c_Objects_frameobject_c_framelocalsproxy___contains___L714_fn; c_wp

/-- Mirror of `Objects/frameobject.c:724-732` (`framelocalsproxy_update`). -/
def c_Objects_frameobject_c_framelocalsproxy_update_L724_fn : CFunc :=
  { name := "framelocalsproxy_update"
    pyFile := "Objects/frameobject.c"
    lineStart := 724
    lineEnd := 732
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .lt (.call "framelocalsproxy_merge" [(.var "self"), (.var "other")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "update() argument must be dict or another FrameLocalsProxy")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_frameobject_c_framelocalsproxy_update_L724_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (((evalBinOp .lt (defaultCEnv "framelocalsproxy_merge" [a_self, a_other] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Objects_frameobject_c_framelocalsproxy_update_L724_fn [a_self, a_other] h).exc.isSome = true ∧ callCFuncRet c_Objects_frameobject_c_framelocalsproxy_update_L724_fn [a_self, a_other] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "framelocalsproxy_merge" [a_self, a_other] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_update_L724_fn [a_self, a_other] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_frameobject_c_framelocalsproxy_update_L724_thm : c_Objects_frameobject_c_framelocalsproxy_update_L724_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_update_L724_spec c_Objects_frameobject_c_framelocalsproxy_update_L724_fn; c_wp

/-- Mirror of `Objects/frameobject.c:847-861` (`framelocalsproxy_copy`). -/
def c_Objects_frameobject_c_framelocalsproxy_copy_L847_fn : CFunc :=
  { name := "framelocalsproxy_copy"
    pyFile := "Objects/frameobject.c"
    lineStart := 847
    lineEnd := 861
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "result" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "result"), (.var "self")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))) }

def c_Objects_frameobject_c_framelocalsproxy_copy_L847_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (((evalBinOp .eq (defaultCEnv "PyDict_New" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_copy_L847_fn [a_self, a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDict_New" [] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_Update" [(defaultCEnv "PyDict_New" [] h).1, a_self] (defaultCEnv "PyDict_New" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_copy_L847_fn [a_self, a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyDict_New" [] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_Update" [(defaultCEnv "PyDict_New" [] h).1, a_self] (defaultCEnv "PyDict_New" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_copy_L847_fn [a_self, a__unused_ignored] h = (defaultCEnv "PyDict_New" [] h).1))

theorem c_Objects_frameobject_c_framelocalsproxy_copy_L847_thm : c_Objects_frameobject_c_framelocalsproxy_copy_L847_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_copy_L847_spec c_Objects_frameobject_c_framelocalsproxy_copy_L847_fn; c_wp

/-- Mirror of `Objects/frameobject.c:864-877` (`framelocalsproxy_reversed`). -/
def c_Objects_frameobject_c_framelocalsproxy_reversed_L864_fn : CFunc :=
  { name := "framelocalsproxy_reversed"
    pyFile := "Objects/frameobject.c"
    lineStart := 864
    lineEnd := 877
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "result" "framelocalsproxy_keys" [(.var "self"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Reverse" [(.var "result")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))))) }

def c_Objects_frameobject_c_framelocalsproxy_reversed_L864_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_reversed_L864_fn [a_self, a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Reverse" [(defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1] (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_reversed_L864_fn [a_self, a__unused_ignored] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyList_Reverse" [(defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1] (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_reversed_L864_fn [a_self, a__unused_ignored] h = (defaultCEnv "framelocalsproxy_keys" [a_self, (.int 0)] h).1))

theorem c_Objects_frameobject_c_framelocalsproxy_reversed_L864_thm : c_Objects_frameobject_c_framelocalsproxy_reversed_L864_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_reversed_L864_spec c_Objects_frameobject_c_framelocalsproxy_reversed_L864_fn; c_wp

/-- Mirror of `Objects/frameobject.c:947-957` (`_PyFrameLocalsProxy_New`). -/
def c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_fn : CFunc :=
  { name := "_PyFrameLocalsProxy_New"
    pyFile := "Objects/frameobject.c"
    lineStart := 947
    lineEnd := 957
    params := ["frame"]
    body := (.seq (.callAssign "args" "PyTuple_Pack" [(.int 1), (.var "frame")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "proxy" "framelocalsproxy_new" [(.unop .addr (.var "PyFrameLocalsProxy_Type")), (.var "args"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "proxy")))))) }

def c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_spec : Prop :=
  ∀ (h : CHeap) (a_frame : CVal),
    (((evalBinOp .eq (defaultCEnv "PyTuple_Pack" [(.int 1), a_frame] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_fn [a_frame] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyTuple_Pack" [(.int 1), a_frame] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_fn [a_frame] h = (defaultCEnv "framelocalsproxy_new" [(evalUnOp .addr .null), (defaultCEnv "PyTuple_Pack" [(.int 1), a_frame] h).1, (.int 0)] (defaultCEnv "PyTuple_Pack" [(.int 1), a_frame] h).2).1))

theorem c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_thm : c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_spec := by unfold c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_spec c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-sre-sre-c-state-reset-L488"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["state_reset"]
    statement := "state_reset satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sre/sre.c:488-499"
    status := .proven
    prop := ``c_Modules__sre_sre_c_state_reset_L488_spec
    thm := some ``c_Modules__sre_sre_c_state_reset_L488_thm },
  { id := "c-wp-Modules-sre-sre-c-getslice-L637"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["getslice"]
    statement := "getslice satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:637-651"
    status := .proven
    prop := ``c_Modules__sre_sre_c_getslice_L637_spec
    thm := some ``c_Modules__sre_sre_c_getslice_L637_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-match-L748"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_match"]
    statement := "sre_match satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:748-756"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_match_L748_spec
    thm := some ``c_Modules__sre_sre_c_sre_match_L748_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-search-L759"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_search"]
    statement := "sre_search satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:759-767"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_search_L759_spec
    thm := some ``c_Modules__sre_sre_c_sre_search_L759_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-scanner-impl-L1055"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_scanner_impl"]
    statement := "_sre_SRE_Pattern_scanner_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:1055-1063"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_scanner_impl_L1055_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-sub-impl-L1436"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_sub_impl"]
    statement := "_sre_SRE_Pattern_sub_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:1436-1443"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_sub_impl_L1436_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-subn-impl-L1459"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern_subn_impl"]
    statement := "_sre_SRE_Pattern_subn_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:1459-1467"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern_subn_impl_L1459_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-copy-impl-L1475"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern___copy___impl"]
    statement := "_sre_SRE_Pattern___copy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:1475-1479"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern___copy___impl_L1475_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Pattern-deepcopy-impl-L1490"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Pattern___deepcopy___impl"]
    statement := "_sre_SRE_Pattern___deepcopy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:1490-1494"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Pattern___deepcopy___impl_L1490_thm },
  { id := "c-wp-Modules-sre-sre-c-pattern-groupindex-L1604"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["pattern_groupindex"]
    statement := "pattern_groupindex satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:1604-1610"
    status := .proven
    prop := ``c_Modules__sre_sre_c_pattern_groupindex_L1604_spec
    thm := some ``c_Modules__sre_sre_c_pattern_groupindex_L1604_thm },
  { id := "c-wp-Modules-sre-sre-c-match-getitem-L2440"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["match_getitem"]
    statement := "match_getitem satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:2440-2444"
    status := .proven
    prop := ``c_Modules__sre_sre_c_match_getitem_L2440_spec
    thm := some ``c_Modules__sre_sre_c_match_getitem_L2440_thm },
  { id := "c-wp-Modules-sre-sre-c-pair-L2574"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_pair"]
    statement := "_pair satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:2574-2587"
    status := .proven
    prop := ``c_Modules__sre_sre_c__pair_L2574_spec
    thm := some ``c_Modules__sre_sre_c__pair_L2574_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-isalnum-L61"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_isalnum"]
    statement := "sre_isalnum satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:61-67"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_isalnum_L61_spec
    thm := some ``c_Modules__sre_sre_c_sre_isalnum_L61_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-tolower-L69"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_tolower"]
    statement := "sre_tolower satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:69-75"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_tolower_L69_spec
    thm := some ``c_Modules__sre_sre_c_sre_tolower_L69_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-toupper-L77"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_toupper"]
    statement := "sre_toupper satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:77-83"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_toupper_L77_spec
    thm := some ``c_Modules__sre_sre_c_sre_toupper_L77_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-lower-unicode-L173"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_lower_unicode"]
    statement := "sre_lower_unicode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:173-176"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_lower_unicode_L173_spec
    thm := some ``c_Modules__sre_sre_c_sre_lower_unicode_L173_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-upper-unicode-L178"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_upper_unicode"]
    statement := "sre_upper_unicode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:178-181"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_upper_unicode_L178_spec
    thm := some ``c_Modules__sre_sre_c_sre_upper_unicode_L178_thm },
  { id := "c-wp-Modules-sre-sre-c-data-stack-grow-L252"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["data_stack_grow"]
    statement := "data_stack_grow satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sre/sre.c:252-271"
    status := .proven
    prop := ``c_Modules__sre_sre_c_data_stack_grow_L252_spec
    thm := some ``c_Modules__sre_sre_c_data_stack_grow_L252_thm },
  { id := "c-wp-Modules-sre-sre-c-get-sre-module-state-L386"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["get_sre_module_state"]
    statement := "get_sre_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:386-391"
    status := .proven
    prop := ``c_Modules__sre_sre_c_get_sre_module_state_L386_spec
    thm := some ``c_Modules__sre_sre_c_get_sre_module_state_L386_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-getcodesize-impl-L419"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_getcodesize_impl"]
    statement := "_sre_getcodesize_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:419-423"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_getcodesize_impl_L419_spec
    thm := some ``c_Modules__sre_sre_c__sre_getcodesize_impl_L419_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-unicode-iscased-impl-L450"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_unicode_iscased_impl"]
    statement := "_sre_unicode_iscased_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:450-455"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_spec
    thm := some ``c_Modules__sre_sre_c__sre_unicode_iscased_impl_L450_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-unicode-tolower-impl-L481"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_unicode_tolower_impl"]
    statement := "_sre_unicode_tolower_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:481-485"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_spec
    thm := some ``c_Modules__sre_sre_c__sre_unicode_tolower_impl_L481_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Match-copy-impl-L2644"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Match___copy___impl"]
    statement := "_sre_SRE_Match___copy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:2644-2648"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Match___copy___impl_L2644_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-SRE-Match-deepcopy-impl-L2659"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["_sre_SRE_Match___deepcopy___impl"]
    statement := "_sre_SRE_Match___deepcopy___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sre/sre.c:2659-2663"
    status := .proven
    prop := ``c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_spec
    thm := some ``c_Modules__sre_sre_c__sre_SRE_Match___deepcopy___impl_L2659_thm },
  { id := "c-wp-Modules-sre-sre-c-match-lastindex-get-L2675"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["match_lastindex_get"]
    statement := "match_lastindex_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2675-2681"
    status := .proven
    prop := ``c_Modules__sre_sre_c_match_lastindex_get_L2675_spec
    thm := some ``c_Modules__sre_sre_c_match_lastindex_get_L2675_thm },
  { id := "c-wp-Modules-sre-sre-c-match-regs-get-L2699"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["match_regs_get"]
    statement := "match_regs_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sre/sre.c:2699-2706"
    status := .proven
    prop := ``c_Modules__sre_sre_c_match_regs_get_L2699_spec
    thm := some ``c_Modules__sre_sre_c_match_regs_get_L2699_thm },
  { id := "c-wp-Modules-sre-sre-c-scanner-end-L2851"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["scanner_end"]
    statement := "scanner_end satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sre/sre.c:2851-2855"
    status := .proven
    prop := ``c_Modules__sre_sre_c_scanner_end_L2851_spec
    thm := some ``c_Modules__sre_sre_c_scanner_end_L2851_thm },
  { id := "c-wp-Modules-sre-sre-c-sre-free-L3386"
    pyFile := "Modules/_sre/sre.c"
    pyFns := ["sre_free"]
    statement := "sre_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_sre/sre.c:3386-3389"
    status := .proven
    prop := ``c_Modules__sre_sre_c_sre_free_L3386_spec
    thm := some ``c_Modules__sre_sre_c_sre_free_L3386_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-hasval-L85"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_hasval"]
    statement := "framelocalsproxy_hasval satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:85-93"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_hasval_L85_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_hasval_L85_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-iter-L470"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_iter"]
    statement := "framelocalsproxy_iter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:470-481"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_iter_L470_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_iter_L470_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-contains-L714"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy___contains__"]
    statement := "framelocalsproxy___contains__ satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:714-721"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy___contains___L714_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy___contains___L714_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-update-L724"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_update"]
    statement := "framelocalsproxy_update satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:724-732"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_update_L724_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_update_L724_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-copy-L847"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_copy"]
    statement := "framelocalsproxy_copy satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/frameobject.c:847-861"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_copy_L847_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_copy_L847_thm },
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-reversed-L864"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_reversed"]
    statement := "framelocalsproxy_reversed satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/frameobject.c:864-877"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_reversed_L864_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_reversed_L864_thm },
  { id := "c-wp-Objects-frameobject-c-PyFrameLocalsProxy-New-L947"
    pyFile := "Objects/frameobject.c"
    pyFns := ["_PyFrameLocalsProxy_New"]
    statement := "_PyFrameLocalsProxy_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/frameobject.c:947-957"
    status := .proven
    prop := ``c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_spec
    thm := some ``c_Objects_frameobject_c__PyFrameLocalsProxy_New_L947_thm }
]

end PyLean.CWP.CWave9a
