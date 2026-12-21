import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/unicodedata.c:2010-2014` (`Segment_str`). -/
def c_Modules_unicodedata_c_Segment_str_L2010_fn : CFunc :=
  { name := "Segment_str"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2010
    lineEnd := 2014
    params := ["self"]
    body := (.seq (.assignLocal "s" (.var "self")) (.ret (.call "PyUnicode_Substring" [(.field (.var "s") "string"), (.field (.var "s") "start"), (.field (.var "s") "end")]))) }

def c_Modules_unicodedata_c_Segment_str_L2010_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_unicodedata_c_Segment_str_L2010_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_Substring" [(h.fields o_self "string"), (h.fields o_self "start"), (h.fields o_self "end")] h).1

theorem c_Modules_unicodedata_c_Segment_str_L2010_thm : c_Modules_unicodedata_c_Segment_str_L2010_spec := by unfold c_Modules_unicodedata_c_Segment_str_L2010_spec c_Modules_unicodedata_c_Segment_str_L2010_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:2017-2021` (`Segment_repr`). -/
def c_Modules_unicodedata_c_Segment_repr_L2017_fn : CFunc :=
  { name := "Segment_repr"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2017
    lineEnd := 2021
    params := ["self"]
    body := (.seq (.assignLocal "s" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<Segment %zd:%zd>"), (.field (.var "s") "start"), (.field (.var "s") "end")]))) }

def c_Modules_unicodedata_c_Segment_repr_L2017_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_unicodedata_c_Segment_repr_L2017_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<Segment %zd:%zd>"), (h.fields o_self "start"), (h.fields o_self "end")] h).1

theorem c_Modules_unicodedata_c_Segment_repr_L2017_thm : c_Modules_unicodedata_c_Segment_repr_L2017_spec := by unfold c_Modules_unicodedata_c_Segment_repr_L2017_spec c_Modules_unicodedata_c_Segment_repr_L2017_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:2200-2206` (`unicodedata_grapheme_cluster_break_impl`). -/
def c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_fn : CFunc :=
  { name := "unicodedata_grapheme_cluster_break_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2200
    lineEnd := 2206
    params := ["module", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "grapheme_cluster_break")) (.ret (.call "PyUnicode_FromString" [(.index (.var "_PyUnicode_GraphemeBreakNames") (.var "index"))])))) }

def c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_chr : CVal),
    callCFuncRet c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_fn [a_module, a_chr] h = (defaultCEnv "PyUnicode_FromString" [(match .null, (match (defaultCEnv "_getrecord_ex" [a_chr] h).1 with | CVal.ptr o => (defaultCEnv "_getrecord_ex" [a_chr] h).2.fields o "grapheme_cluster_break" | v => CVal.opaque "field:grapheme_cluster_break" [v]) with | CVal.ptr o, CVal.int i => (defaultCEnv "_getrecord_ex" [a_chr] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv])] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1

theorem c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_thm : c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_spec := by unfold c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_spec c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:2218-2224` (`unicodedata_indic_conjunct_break_impl`). -/
def c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_fn : CFunc :=
  { name := "unicodedata_indic_conjunct_break_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2218
    lineEnd := 2224
    params := ["module", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "incb")) (.ret (.call "PyUnicode_FromString" [(.index (.var "_PyUnicode_IndicConjunctBreakNames") (.var "index"))])))) }

def c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_chr : CVal),
    callCFuncRet c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_fn [a_module, a_chr] h = (defaultCEnv "PyUnicode_FromString" [(match .null, (match (defaultCEnv "_getrecord_ex" [a_chr] h).1 with | CVal.ptr o => (defaultCEnv "_getrecord_ex" [a_chr] h).2.fields o "incb" | v => CVal.opaque "field:incb" [v]) with | CVal.ptr o, CVal.int i => (defaultCEnv "_getrecord_ex" [a_chr] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv])] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1

theorem c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_thm : c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_spec := by unfold c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_spec c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:2237-2243` (`unicodedata_extended_pictographic_impl`). -/
def c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_fn : CFunc :=
  { name := "unicodedata_extended_pictographic_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2237
    lineEnd := 2243
    params := ["module", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "index" (.field (.call "_getrecord_ex" [(.var "c")]) "ext_pict")) (.ret (.call "PyBool_FromLong" [(.var "index")])))) }

def c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_chr : CVal),
    callCFuncRet c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_fn [a_module, a_chr] h = (defaultCEnv "PyBool_FromLong" [(match (defaultCEnv "_getrecord_ex" [a_chr] h).1 with | CVal.ptr o => (defaultCEnv "_getrecord_ex" [a_chr] h).2.fields o "ext_pict" | v => CVal.opaque "field:ext_pict" [v])] (defaultCEnv "_getrecord_ex" [a_chr] h).2).1

theorem c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_thm : c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_spec := by unfold c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_spec c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:2335-2338` (`unicodedata_free`). -/
def c_Modules_unicodedata_c_unicodedata_free_L2335_fn : CFunc :=
  { name := "unicodedata_free"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2335
    lineEnd := 2338
    params := ["module"]
    body := (.exprStmt (.call "unicodedata_clear" [(.var "module")])) }

def c_Modules_unicodedata_c_unicodedata_free_L2335_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_unicodedata_c_unicodedata_free_L2335_fn [a_module] h).fields = ((defaultCEnv "unicodedata_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_unicodedata_c_unicodedata_free_L2335_fn [a_module] h).exc = ((defaultCEnv "unicodedata_clear" [a_module] h).2).exc

theorem c_Modules_unicodedata_c_unicodedata_free_L2335_thm : c_Modules_unicodedata_c_unicodedata_free_L2335_spec := by unfold c_Modules_unicodedata_c_unicodedata_free_L2335_spec c_Modules_unicodedata_c_unicodedata_free_L2335_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:149-153` (`_gil_initialize`). -/
def c_Python_ceval_gil_c__gil_initialize_L149_fn : CFunc :=
  { name := "_gil_initialize"
    pyFile := "Python/ceval_gil.c"
    lineStart := 149
    lineEnd := 153
    params := ["gil"]
    body := (.seq (.assignField (.var "gil") "locked" (.unop .neg (.int 1))) (.assignField (.var "gil") "interval" (.int 5000))) }

def c_Python_ceval_gil_c__gil_initialize_L149_spec : Prop :=
  ∀ (h : CHeap) (o_gil : Nat),
    (callCFuncHeap c_Python_ceval_gil_c__gil_initialize_L149_fn [(.ptr o_gil)] h).fields o_gil "locked" = (evalUnOp .neg (.int 1)) ∧
    (callCFuncHeap c_Python_ceval_gil_c__gil_initialize_L149_fn [(.ptr o_gil)] h).fields o_gil "interval" = (.int 5000) ∧
    (∀ f' : String, f' ≠ "interval" → f' ≠ "locked" → (callCFuncHeap c_Python_ceval_gil_c__gil_initialize_L149_fn [(.ptr o_gil)] h).fields o_gil f' = h.fields o_gil f')

theorem c_Python_ceval_gil_c__gil_initialize_L149_thm : c_Python_ceval_gil_c__gil_initialize_L149_spec := by unfold c_Python_ceval_gil_c__gil_initialize_L149_spec c_Python_ceval_gil_c__gil_initialize_L149_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:155-161` (`gil_created`). -/
def c_Python_ceval_gil_c_gil_created_L155_fn : CFunc :=
  { name := "gil_created"
    pyFile := "Python/ceval_gil.c"
    lineStart := 155
    lineEnd := 161
    params := ["gil"]
    body := (.seq (.ifElse (.binop .eq (.var "gil") (.int 0)) (.ret (.int 0)) .nop) (.ret (.binop .ge (.call "_Py_atomic_load_int_acquire" [(.unop .addr (.field (.var "gil") "locked"))]) (.int 0)))) }

def c_Python_ceval_gil_c_gil_created_L155_spec : Prop :=
  ∀ (h : CHeap) (o_gil : Nat),
    (((evalBinOp .eq (.ptr o_gil) (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c_gil_created_L155_fn [(.ptr o_gil)] h = (.int 0))) ∧
    (((evalBinOp .eq (.ptr o_gil) (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c_gil_created_L155_fn [(.ptr o_gil)] h = (evalBinOp .ge (defaultCEnv "_Py_atomic_load_int_acquire" [(evalUnOp .addr (h.fields o_gil "locked"))] h).1 (.int 0))))

theorem c_Python_ceval_gil_c_gil_created_L155_thm : c_Python_ceval_gil_c_gil_created_L155_spec := by unfold c_Python_ceval_gil_c_gil_created_L155_spec c_Python_ceval_gil_c_gil_created_L155_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:86-97` (`_getrecord_ex`). -/
def c_Modules_unicodedata_c__getrecord_ex_L86_fn : CFunc :=
  { name := "_getrecord_ex"
    pyFile := "Modules/unicodedata.c"
    lineStart := 86
    lineEnd := 97
    params := ["code"]
    body := (.seq (.ifElse (.binop .ge (.var "code") (.int 1114112)) (.assignLocal "index" (.int 0)) (.seq (.assignLocal "index" (.index (.var "index1") (.binop .shr (.var "code") (.int 7)))) (.assignLocal "index" (.index (.var "index2") (.binop .add (.binop .shl (.var "index") (.int 7)) (.binop .band (.var "code") (.binop .sub (.binop .shl (.int 1) (.int 7)) (.int 1)))))))) (.ret (.unop .addr (.index (.var "_PyUnicode_Database_Records") (.var "index"))))) }

def c_Modules_unicodedata_c__getrecord_ex_L86_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    (((evalBinOp .ge a_code (.int 1114112))).truthy = true → (callCFuncRet c_Modules_unicodedata_c__getrecord_ex_L86_fn [a_code] h = (evalUnOp .addr (match .null, (.int 0) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv])))) ∧
    (((evalBinOp .ge a_code (.int 1114112))).truthy = false → (callCFuncRet c_Modules_unicodedata_c__getrecord_ex_L86_fn [a_code] h = (evalUnOp .addr (match .null, (match .null, (evalBinOp .add (evalBinOp .shl (match .null, (evalBinOp .shr a_code (.int 7)) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) (.int 7)) (evalBinOp .band a_code (evalBinOp .sub (evalBinOp .shl (.int 1) (.int 7)) (.int 1)))) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]))))

theorem c_Modules_unicodedata_c__getrecord_ex_L86_thm : c_Modules_unicodedata_c__getrecord_ex_L86_spec := by unfold c_Modules_unicodedata_c__getrecord_ex_L86_spec c_Modules_unicodedata_c__getrecord_ex_L86_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:105-110` (`get_unicodedata_state`). -/
def c_Modules_unicodedata_c_get_unicodedata_state_L105_fn : CFunc :=
  { name := "get_unicodedata_state"
    pyFile := "Modules/unicodedata.c"
    lineStart := 105
    lineEnd := 110
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state")))) }

def c_Modules_unicodedata_c_get_unicodedata_state_L105_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_unicodedata_c_get_unicodedata_state_L105_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules_unicodedata_c_get_unicodedata_state_L105_thm : c_Modules_unicodedata_c_get_unicodedata_state_L105_spec := by unfold c_Modules_unicodedata_c_get_unicodedata_state_L105_spec c_Modules_unicodedata_c_get_unicodedata_state_L105_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:224-240` (`unicodedata_UCD_digit_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_fn : CFunc :=
  { name := "unicodedata_UCD_digit_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 224
    lineEnd := 240
    params := ["self", "chr", "default_value"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.callAssign "rc" "_PyUnicode_ToDigit" [(.var "c")]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ifElse (.binop .eq (.var "default_value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "not a digit")])) (.ret (.int 0))) (.ret (.call "__cwp_Py_NewRef" [(.var "default_value")]))) .nop) (.ret (.call "PyLong_FromLong" [(.var "rc")]))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_chr : CVal) (o_default_value : Nat),
    (((evalBinOp .lt (defaultCEnv "_PyUnicode_ToDigit" [a_chr] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (.ptr o_default_value) (.int 0))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_fn [a_self, a_chr, (.ptr o_default_value)] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_fn [a_self, a_chr, (.ptr o_default_value)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyUnicode_ToDigit" [a_chr] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (.ptr o_default_value) (.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_fn [a_self, a_chr, (.ptr o_default_value)] h = (.ptr o_default_value))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyUnicode_ToDigit" [a_chr] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_fn [a_self, a_chr, (.ptr o_default_value)] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "_PyUnicode_ToDigit" [a_chr] h).1] (defaultCEnv "_PyUnicode_ToDigit" [a_chr] h).2).1))

theorem c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_thm : c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_spec c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1245-1251` (`_dawg_decode_node`). -/
def c_Modules_unicodedata_c__dawg_decode_node_L1245_fn : CFunc :=
  { name := "_dawg_decode_node"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1245
    lineEnd := 1251
    params := ["node_offset", "final"]
    body := (.seq (.callAssign "node_offset" "_dawg_decode_varint_unsigned" [(.var "node_offset"), (.unop .addr (.var "num"))]) (.seq (.exprStmt (.binop .band (.var "num") (.int 1))) (.ret (.var "node_offset")))) }

def c_Modules_unicodedata_c__dawg_decode_node_L1245_spec : Prop :=
  ∀ (h : CHeap) (a_node_offset : CVal) (a_final : CVal),
    callCFuncRet c_Modules_unicodedata_c__dawg_decode_node_L1245_fn [a_node_offset, a_final] h = (defaultCEnv "_dawg_decode_varint_unsigned" [a_node_offset, (evalUnOp .addr .null)] h).1

theorem c_Modules_unicodedata_c__dawg_decode_node_L1245_thm : c_Modules_unicodedata_c__dawg_decode_node_L1245_spec := by unfold c_Modules_unicodedata_c__dawg_decode_node_L1245_spec c_Modules_unicodedata_c__dawg_decode_node_L1245_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1254-1259` (`_dawg_node_is_final`). -/
def c_Modules_unicodedata_c__dawg_node_is_final_L1254_fn : CFunc :=
  { name := "_dawg_node_is_final"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1254
    lineEnd := 1259
    params := ["node_offset"]
    body := (.seq (.exprStmt (.call "_dawg_decode_varint_unsigned" [(.var "node_offset"), (.unop .addr (.var "num"))])) (.ret (.binop .band (.var "num") (.int 1)))) }

def c_Modules_unicodedata_c__dawg_node_is_final_L1254_spec : Prop :=
  ∀ (h : CHeap) (a_node_offset : CVal),
    callCFuncRet c_Modules_unicodedata_c__dawg_node_is_final_L1254_fn [a_node_offset] h = (evalBinOp .band .null (.int 1))

theorem c_Modules_unicodedata_c__dawg_node_is_final_L1254_thm : c_Modules_unicodedata_c__dawg_node_is_final_L1254_spec := by unfold c_Modules_unicodedata_c__dawg_node_is_final_L1254_spec c_Modules_unicodedata_c__dawg_node_is_final_L1254_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1262-1267` (`_dawg_node_descendant_count`). -/
def c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_fn : CFunc :=
  { name := "_dawg_node_descendant_count"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1262
    lineEnd := 1267
    params := ["node_offset"]
    body := (.seq (.exprStmt (.call "_dawg_decode_varint_unsigned" [(.var "node_offset"), (.unop .addr (.var "num"))])) (.ret (.binop .shr (.var "num") (.int 1)))) }

def c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_spec : Prop :=
  ∀ (h : CHeap) (a_node_offset : CVal),
    callCFuncRet c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_fn [a_node_offset] h = (evalBinOp .shr .null (.int 1))

theorem c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_thm : c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_spec := by unfold c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_spec c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1310-1331` (`_dawg_decode_edge`). -/
def c_Modules_unicodedata_c__dawg_decode_edge_L1310_fn : CFunc :=
  { name := "_dawg_decode_edge"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1310
    lineEnd := 1331
    params := ["is_first_edge", "prev_target_node_offset", "edge_offset", "size", "label_offset", "target_node_offset"]
    body := (.seq (.callAssign "edge_offset" "_dawg_decode_varint_unsigned" [(.var "edge_offset"), (.unop .addr (.var "num"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "num") (.int 0)) (.var "is_first_edge")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "last_edge" (.binop .band (.var "num") (.int 1))) (.seq (.assignLocal "num" (.binop .shr (.var "num") (.int 1))) (.seq (.assignLocal "len_is_one" (.binop .band (.var "num") (.int 1))) (.seq (.assignLocal "num" (.binop .shr (.var "num") (.int 1))) (.seq (.exprStmt (.binop .add (.var "prev_target_node_offset") (.var "num"))) (.seq (.ifElse (.var "len_is_one") (.exprStmt (.int 1)) (.exprStmt (.index (.var "packed_name_dawg") (.binop .add (.var "edge_offset") (.int 1))))) (.seq (.exprStmt (.var "edge_offset")) (.ret (.var "last_edge"))))))))))) }

def c_Modules_unicodedata_c__dawg_decode_edge_L1310_spec : Prop :=
  ∀ (h : CHeap) (a_is_first_edge : CVal) (a_prev_target_node_offset : CVal) (a_edge_offset : CVal) (a_size : CVal) (a_label_offset : CVal) (a_target_node_offset : CVal),
    (((evalBinOp .and (evalBinOp .eq .null (.int 0)) a_is_first_edge)).truthy = true → (callCFuncRet c_Modules_unicodedata_c__dawg_decode_edge_L1310_fn [a_is_first_edge, a_prev_target_node_offset, a_edge_offset, a_size, a_label_offset, a_target_node_offset] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq .null (.int 0)) a_is_first_edge)).truthy = false → ((evalBinOp .band (evalBinOp .shr .null (.int 1)) (.int 1))).truthy = true → (callCFuncRet c_Modules_unicodedata_c__dawg_decode_edge_L1310_fn [a_is_first_edge, a_prev_target_node_offset, a_edge_offset, a_size, a_label_offset, a_target_node_offset] h = (evalBinOp .band .null (.int 1)))) ∧
    (((evalBinOp .and (evalBinOp .eq .null (.int 0)) a_is_first_edge)).truthy = false → ((evalBinOp .band (evalBinOp .shr .null (.int 1)) (.int 1))).truthy = false → (callCFuncRet c_Modules_unicodedata_c__dawg_decode_edge_L1310_fn [a_is_first_edge, a_prev_target_node_offset, a_edge_offset, a_size, a_label_offset, a_target_node_offset] h = (evalBinOp .band .null (.int 1))))

theorem c_Modules_unicodedata_c__dawg_decode_edge_L1310_thm : c_Modules_unicodedata_c__dawg_decode_edge_L1310_spec := by unfold c_Modules_unicodedata_c__dawg_decode_edge_L1310_spec c_Modules_unicodedata_c__dawg_decode_edge_L1310_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1505-1511` (`capi_getucname`). -/
def c_Modules_unicodedata_c_capi_getucname_L1505_fn : CFunc :=
  { name := "capi_getucname"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1505
    lineEnd := 1511
    params := ["code", "buffer", "buflen", "with_alias_and_seq"]
    body := (.ret (.call "_getucname" [(.int 0), (.var "code"), (.var "buffer"), (.var "buflen"), (.var "with_alias_and_seq")])) }

def c_Modules_unicodedata_c_capi_getucname_L1505_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_buffer : CVal) (a_buflen : CVal) (a_with_alias_and_seq : CVal),
    callCFuncRet c_Modules_unicodedata_c_capi_getucname_L1505_fn [a_code, a_buffer, a_buflen, a_with_alias_and_seq] h = (defaultCEnv "_getucname" [(.int 0), a_code, a_buffer, a_buflen, a_with_alias_and_seq] h).1

theorem c_Modules_unicodedata_c_capi_getucname_L1505_thm : c_Modules_unicodedata_c_capi_getucname_L1505_spec := by unfold c_Modules_unicodedata_c_capi_getucname_L1505_spec c_Modules_unicodedata_c_capi_getucname_L1505_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1632-1639` (`capi_getcode`). -/
def c_Modules_unicodedata_c_capi_getcode_L1632_fn : CFunc :=
  { name := "capi_getcode"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1632
    lineEnd := 1639
    params := ["name", "namelen", "code", "with_named_seq"]
    body := (.seq (.ifElse (.unop .not (.call "_getcode" [(.var "name"), (.var "namelen"), (.var "code")])) (.ret (.int 0)) .nop) (.ret (.call "_check_alias_and_seq" [(.var "code"), (.var "with_named_seq")]))) }

def c_Modules_unicodedata_c_capi_getcode_L1632_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_namelen : CVal) (a_code : CVal) (a_with_named_seq : CVal),
    (((evalUnOp .not (defaultCEnv "_getcode" [a_name, a_namelen, a_code] h).1)).truthy = true → (callCFuncRet c_Modules_unicodedata_c_capi_getcode_L1632_fn [a_name, a_namelen, a_code, a_with_named_seq] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_getcode" [a_name, a_namelen, a_code] h).1)).truthy = false → (callCFuncRet c_Modules_unicodedata_c_capi_getcode_L1632_fn [a_name, a_namelen, a_code, a_with_named_seq] h = (defaultCEnv "_check_alias_and_seq" [a_code, a_with_named_seq] (defaultCEnv "_getcode" [a_name, a_namelen, a_code] h).2).1))

theorem c_Modules_unicodedata_c_capi_getcode_L1632_thm : c_Modules_unicodedata_c_capi_getcode_L1632_spec := by unfold c_Modules_unicodedata_c_capi_getcode_L1632_spec c_Modules_unicodedata_c_capi_getcode_L1632_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1642-1651` (`unicodedata_create_capi`). -/
def c_Modules_unicodedata_c_unicodedata_create_capi_L1642_fn : CFunc :=
  { name := "unicodedata_create_capi"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1642
    lineEnd := 1651
    params := []
    body := (.seq (.assignLocal "capi" (.opaque "init_list" [(.var "capi_getucname"), (.var "capi_getcode")])) (.ret (.call "PyCapsule_New" [(.unop .addr (.var "capi")), (.str "unicodedata._ucnhash_CAPI"), (.int 0)]))) }

def c_Modules_unicodedata_c_unicodedata_create_capi_L1642_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_unicodedata_c_unicodedata_create_capi_L1642_fn [] h = (defaultCEnv "PyCapsule_New" [(evalUnOp .addr (.opaque "init_list" [.null, .null])), (.str "unicodedata._ucnhash_CAPI"), (.int 0)] h).1

theorem c_Modules_unicodedata_c_unicodedata_create_capi_L1642_thm : c_Modules_unicodedata_c_unicodedata_create_capi_L1642_spec := by unfold c_Modules_unicodedata_c_unicodedata_create_capi_L1642_spec c_Modules_unicodedata_c_unicodedata_create_capi_L1642_fn; c_wp

/-- Mirror of `Modules/unicodedata.c:1672-1689` (`unicodedata_UCD_name_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_fn : CFunc :=
  { name := "unicodedata_UCD_name_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1672
    lineEnd := 1689
    params := ["self", "chr", "default_value"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.ifElse (.unop .not (.call "_getucname" [(.var "self"), (.var "c"), (.var "name"), (.int 256), (.int 0)])) (.ifElse (.binop .eq (.var "default_value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "no such name")])) (.ret (.int 0))) (.ret (.call "__cwp_Py_NewRef" [(.var "default_value")]))) .nop) (.ret (.call "PyUnicode_FromString" [(.var "name")])))) }

def c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_chr : CVal) (o_default_value : Nat),
    (((evalUnOp .not (defaultCEnv "_getucname" [a_self, a_chr, .null, (.int 256), (.int 0)] h).1)).truthy = true → ((evalBinOp .eq (.ptr o_default_value) (.int 0))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_fn [a_self, a_chr, (.ptr o_default_value)] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_fn [a_self, a_chr, (.ptr o_default_value)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_getucname" [a_self, a_chr, .null, (.int 256), (.int 0)] h).1)).truthy = true → ((evalBinOp .eq (.ptr o_default_value) (.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_fn [a_self, a_chr, (.ptr o_default_value)] h = (.ptr o_default_value))) ∧
    (((evalUnOp .not (defaultCEnv "_getucname" [a_self, a_chr, .null, (.int 256), (.int 0)] h).1)).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_fn [a_self, a_chr, (.ptr o_default_value)] h = (defaultCEnv "PyUnicode_FromString" [.null] (defaultCEnv "_getucname" [a_self, a_chr, .null, (.int 256), (.int 0)] h).2).1))

theorem c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_thm : c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_spec c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:194-199` (`recreate_gil`). -/
def c_Python_ceval_gil_c_recreate_gil_L194_fn : CFunc :=
  { name := "recreate_gil"
    pyFile := "Python/ceval_gil.c"
    lineStart := 194
    lineEnd := 199
    params := ["gil"]
    body := (.exprStmt (.call "create_gil" [(.var "gil")])) }

def c_Python_ceval_gil_c_recreate_gil_L194_spec : Prop :=
  ∀ (h : CHeap) (a_gil : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_recreate_gil_L194_fn [a_gil] h).fields = ((defaultCEnv "create_gil" [a_gil] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_recreate_gil_L194_fn [a_gil] h).exc = ((defaultCEnv "create_gil" [a_gil] h).2).exc

theorem c_Python_ceval_gil_c_recreate_gil_L194_thm : c_Python_ceval_gil_c_recreate_gil_L194_spec := by unfold c_Python_ceval_gil_c_recreate_gil_L194_spec c_Python_ceval_gil_c_recreate_gil_L194_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:424-430` (`_PyEval_SetSwitchInterval`). -/
def c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_fn : CFunc :=
  { name := "_PyEval_SetSwitchInterval"
    pyFile := "Python/ceval_gil.c"
    lineStart := 424
    lineEnd := 430
    params := ["microseconds"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "gil" (.field (.field (.var "interp") "ceval") "gil")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "gil") (.int 0))])) (.exprStmt (.call "_Py_atomic_store_uint64_relaxed" [(.unop .addr (.field (.var "gil") "interval")), (.var "microseconds")]))))) }

def c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_spec : Prop :=
  ∀ (h : CHeap) (a_microseconds : CVal),
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_fn [a_microseconds] h).fields = ((defaultCEnv "_Py_atomic_store_uint64_relaxed" [(evalUnOp .addr (match (match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "ceval" | v => CVal.opaque "field:ceval" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "gil" | v => CVal.opaque "field:gil" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "interval" | v => CVal.opaque "field:interval" [v])), a_microseconds] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_fn [a_microseconds] h).exc = ((defaultCEnv "_Py_atomic_store_uint64_relaxed" [(evalUnOp .addr (match (match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "ceval" | v => CVal.opaque "field:ceval" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "gil" | v => CVal.opaque "field:gil" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "interval" | v => CVal.opaque "field:interval" [v])), a_microseconds] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).exc

theorem c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_thm : c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_spec := by unfold c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_spec c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:432-438` (`_PyEval_GetSwitchInterval`). -/
def c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_fn : CFunc :=
  { name := "_PyEval_GetSwitchInterval"
    pyFile := "Python/ceval_gil.c"
    lineStart := 432
    lineEnd := 438
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "gil" (.field (.field (.var "interp") "ceval") "gil")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "gil") (.int 0))])) (.ret (.call "_Py_atomic_load_uint64_relaxed" [(.unop .addr (.field (.var "gil") "interval"))]))))) }

def c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_fn [] h = (defaultCEnv "_Py_atomic_load_uint64_relaxed" [(evalUnOp .addr (match (match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "ceval" | v => CVal.opaque "field:ceval" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "gil" | v => CVal.opaque "field:gil" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "interval" | v => CVal.opaque "field:interval" [v]))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_thm : c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_spec := by unfold c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_spec c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:442-453` (`_PyEval_ThreadsInitialized`). -/
def c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_fn : CFunc :=
  { name := "_PyEval_ThreadsInitialized"
    pyFile := "Python/ceval_gil.c"
    lineStart := 442
    lineEnd := 453
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_Main" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "gil" (.field (.field (.var "interp") "ceval") "gil")) (.ret (.call "gil_created" [(.var "gil")]))))) }

def c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_Main" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_Main" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_fn [] h = (defaultCEnv "gil_created" [(match (match (defaultCEnv "_PyInterpreterState_Main" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_Main" [] h).2.fields o "ceval" | v => CVal.opaque "field:ceval" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_Main" [] h).2.fields o "gil" | v => CVal.opaque "field:gil" [v])] (defaultCEnv "_PyInterpreterState_Main" [] h).2).1))

theorem c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_thm : c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_spec := by unfold c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_spec c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:456-460` (`PyEval_ThreadsInitialized`). -/
def c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_fn : CFunc :=
  { name := "PyEval_ThreadsInitialized"
    pyFile := "Python/ceval_gil.c"
    lineStart := 456
    lineEnd := 460
    params := []
    body := (.ret (.call "_PyEval_ThreadsInitialized" [])) }

def c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_fn [] h = (defaultCEnv "_PyEval_ThreadsInitialized" [] h).1

theorem c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_thm : c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_spec := by unfold c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_spec c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:464-477` (`current_thread_holds_gil`). -/
def c_Python_ceval_gil_c_current_thread_holds_gil_L464_fn : CFunc :=
  { name := "current_thread_holds_gil"
    pyFile := "Python/ceval_gil.c"
    lineStart := 464
    lineEnd := 477
    params := ["gil", "tstate"]
    body := (.seq (.assignLocal "holds_gil" (.field (.var "tstate") "holds_gil")) (.seq (.callAssign "locked" "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "gil") "locked"))]) (.seq (.assignLocal "is_last_holder" (.binop .eq (.call "_Py_atomic_load_ptr_relaxed" [(.unop .addr (.field (.var "gil") "last_holder"))]) (.var "tstate"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.unop .not (.var "holds_gil")) (.var "locked"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.unop .not (.var "holds_gil")) (.var "is_last_holder"))])) (.ret (.var "holds_gil"))))))) }

def c_Python_ceval_gil_c_current_thread_holds_gil_L464_spec : Prop :=
  ∀ (h : CHeap) (o_gil : Nat) (o_tstate : Nat),
    callCFuncRet c_Python_ceval_gil_c_current_thread_holds_gil_L464_fn [(.ptr o_gil), (.ptr o_tstate)] h = (h.fields o_tstate "holds_gil")

theorem c_Python_ceval_gil_c_current_thread_holds_gil_L464_thm : c_Python_ceval_gil_c_current_thread_holds_gil_L464_spec := by unfold c_Python_ceval_gil_c_current_thread_holds_gil_L464_spec c_Python_ceval_gil_c_current_thread_holds_gil_L464_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:568-575` (`PyEval_AcquireLock`). -/
def c_Python_ceval_gil_c_PyEval_AcquireLock_L568_fn : CFunc :=
  { name := "PyEval_AcquireLock"
    pyFile := "Python/ceval_gil.c"
    lineStart := 568
    lineEnd := 575
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.exprStmt (.call "take_gil" [(.var "tstate")])))) }

def c_Python_ceval_gil_c_PyEval_AcquireLock_L568_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_AcquireLock_L568_fn [] h).fields = ((defaultCEnv "take_gil" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_AcquireLock_L568_fn [] h).exc = ((defaultCEnv "take_gil" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc

theorem c_Python_ceval_gil_c_PyEval_AcquireLock_L568_thm : c_Python_ceval_gil_c_PyEval_AcquireLock_L568_spec := by unfold c_Python_ceval_gil_c_PyEval_AcquireLock_L568_spec c_Python_ceval_gil_c_PyEval_AcquireLock_L568_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:578-586` (`PyEval_ReleaseLock`). -/
def c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_fn : CFunc :=
  { name := "PyEval_ReleaseLock"
    pyFile := "Python/ceval_gil.c"
    lineStart := 578
    lineEnd := 586
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "drop_gil" [(.field (.var "tstate") "interp"), (.var "tstate"), (.int 0)]))) }

def c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_fn [] h).fields = ((defaultCEnv "drop_gil" [(match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "interp" | v => CVal.opaque "field:interp" [v]), (defaultCEnv "_PyThreadState_GET" [] h).1, (.int 0)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_fn [] h).exc = ((defaultCEnv "drop_gil" [(match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "interp" | v => CVal.opaque "field:interp" [v]), (defaultCEnv "_PyThreadState_GET" [] h).1, (.int 0)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_thm : c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_spec := by unfold c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_spec c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:589-593` (`_PyEval_AcquireLock`). -/
def c_Python_ceval_gil_c__PyEval_AcquireLock_L589_fn : CFunc :=
  { name := "_PyEval_AcquireLock"
    pyFile := "Python/ceval_gil.c"
    lineStart := 589
    lineEnd := 593
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.exprStmt (.call "take_gil" [(.var "tstate")]))) }

def c_Python_ceval_gil_c__PyEval_AcquireLock_L589_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_AcquireLock_L589_fn [a_tstate] h).fields = ((defaultCEnv "take_gil" [a_tstate] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), a_tstate] h).2).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_AcquireLock_L589_fn [a_tstate] h).exc = ((defaultCEnv "take_gil" [a_tstate] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), a_tstate] h).2).2).exc

theorem c_Python_ceval_gil_c__PyEval_AcquireLock_L589_thm : c_Python_ceval_gil_c__PyEval_AcquireLock_L589_spec := by unfold c_Python_ceval_gil_c__PyEval_AcquireLock_L589_spec c_Python_ceval_gil_c__PyEval_AcquireLock_L589_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:596-603` (`_PyEval_ReleaseLock`). -/
def c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_fn : CFunc :=
  { name := "_PyEval_ReleaseLock"
    pyFile := "Python/ceval_gil.c"
    lineStart := 596
    lineEnd := 603
    params := ["interp", "tstate", "final_release"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "interp") (.var "interp"))])) (.exprStmt (.call "drop_gil" [(.var "interp"), (.var "tstate"), (.var "final_release")])))) }

def c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (o_tstate : Nat) (a_final_release : CVal),
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_fn [a_interp, (.ptr o_tstate), a_final_release] h).fields = ((defaultCEnv "drop_gil" [a_interp, (.ptr o_tstate), a_final_release] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_fn [a_interp, (.ptr o_tstate), a_final_release] h).exc = ((defaultCEnv "drop_gil" [a_interp, (.ptr o_tstate), a_final_release] h).2).exc

theorem c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_thm : c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_spec := by unfold c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_spec c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:606-610` (`PyEval_AcquireThread`). -/
def c_Python_ceval_gil_c_PyEval_AcquireThread_L606_fn : CFunc :=
  { name := "PyEval_AcquireThread"
    pyFile := "Python/ceval_gil.c"
    lineStart := 606
    lineEnd := 610
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.exprStmt (.call "_PyThreadState_Attach" [(.var "tstate")]))) }

def c_Python_ceval_gil_c_PyEval_AcquireThread_L606_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_AcquireThread_L606_fn [a_tstate] h).fields = ((defaultCEnv "_PyThreadState_Attach" [a_tstate] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), a_tstate] h).2).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_AcquireThread_L606_fn [a_tstate] h).exc = ((defaultCEnv "_PyThreadState_Attach" [a_tstate] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), a_tstate] h).2).2).exc

theorem c_Python_ceval_gil_c_PyEval_AcquireThread_L606_thm : c_Python_ceval_gil_c_PyEval_AcquireThread_L606_spec := by unfold c_Python_ceval_gil_c_PyEval_AcquireThread_L606_spec c_Python_ceval_gil_c_PyEval_AcquireThread_L606_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:613-617` (`PyEval_ReleaseThread`). -/
def c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_fn : CFunc :=
  { name := "PyEval_ReleaseThread"
    pyFile := "Python/ceval_gil.c"
    lineStart := 613
    lineEnd := 617
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyThreadState_CheckConsistency" [(.var "tstate")])])) (.exprStmt (.call "_PyThreadState_Detach" [(.var "tstate")]))) }

def c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_fn [a_tstate] h).fields = ((defaultCEnv "_PyThreadState_Detach" [a_tstate] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_fn [a_tstate] h).exc = ((defaultCEnv "_PyThreadState_Detach" [a_tstate] h).2).exc

theorem c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_thm : c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_spec := by unfold c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_spec c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:643-648` (`PyEval_SaveThread`). -/
def c_Python_ceval_gil_c_PyEval_SaveThread_L643_fn : CFunc :=
  { name := "PyEval_SaveThread"
    pyFile := "Python/ceval_gil.c"
    lineStart := 643
    lineEnd := 648
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyThreadState_Detach" [(.var "tstate")])) (.ret (.var "tstate")))) }

def c_Python_ceval_gil_c_PyEval_SaveThread_L643_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_ceval_gil_c_PyEval_SaveThread_L643_fn [] h = (defaultCEnv "_PyThreadState_GET" [] h).1

theorem c_Python_ceval_gil_c_PyEval_SaveThread_L643_thm : c_Python_ceval_gil_c_PyEval_SaveThread_L643_spec := by unfold c_Python_ceval_gil_c_PyEval_SaveThread_L643_spec c_Python_ceval_gil_c_PyEval_SaveThread_L643_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:651-663` (`PyEval_RestoreThread`). -/
def c_Python_ceval_gil_c_PyEval_RestoreThread_L651_fn : CFunc :=
  { name := "PyEval_RestoreThread"
    pyFile := "Python/ceval_gil.c"
    lineStart := 651
    lineEnd := 663
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.exprStmt (.call "_PyThreadState_Attach" [(.var "tstate")]))) }

def c_Python_ceval_gil_c_PyEval_RestoreThread_L651_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_RestoreThread_L651_fn [a_tstate] h).fields = ((defaultCEnv "_PyThreadState_Attach" [a_tstate] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), a_tstate] h).2).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c_PyEval_RestoreThread_L651_fn [a_tstate] h).exc = ((defaultCEnv "_PyThreadState_Attach" [a_tstate] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), a_tstate] h).2).2).exc

theorem c_Python_ceval_gil_c_PyEval_RestoreThread_L651_thm : c_Python_ceval_gil_c_PyEval_RestoreThread_L651_spec := by unfold c_Python_ceval_gil_c_PyEval_RestoreThread_L651_spec c_Python_ceval_gil_c_PyEval_RestoreThread_L651_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:667-670` (`_PyEval_SignalReceived`). -/
def c_Python_ceval_gil_c__PyEval_SignalReceived_L667_fn : CFunc :=
  { name := "_PyEval_SignalReceived"
    pyFile := "Python/ceval_gil.c"
    lineStart := 667
    lineEnd := 670
    params := []
    body := (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.field (.var "_PyRuntime") "main_tstate"), (.binop .shl (.int 1) (.int 1))])) }

def c_Python_ceval_gil_c__PyEval_SignalReceived_L667_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_SignalReceived_L667_fn [] h).fields = ((defaultCEnv "_Py_set_eval_breaker_bit" [(match .null with | CVal.ptr o => h.fields o "main_tstate" | v => CVal.opaque "field:main_tstate" [v]), (evalBinOp .shl (.int 1) (.int 1))] h).2).fields ∧
    (callCFuncHeap c_Python_ceval_gil_c__PyEval_SignalReceived_L667_fn [] h).exc = ((defaultCEnv "_Py_set_eval_breaker_bit" [(match .null with | CVal.ptr o => h.fields o "main_tstate" | v => CVal.opaque "field:main_tstate" [v]), (evalBinOp .shl (.int 1) (.int 1))] h).2).exc

theorem c_Python_ceval_gil_c__PyEval_SignalReceived_L667_thm : c_Python_ceval_gil_c__PyEval_SignalReceived_L667_spec := by unfold c_Python_ceval_gil_c__PyEval_SignalReceived_L667_spec c_Python_ceval_gil_c__PyEval_SignalReceived_L667_fn; c_wp

/-- Mirror of `Python/ceval_gil.c:744-758` (`_next_pending_call`). -/
def c_Python_ceval_gil_c__next_pending_call_L744_fn : CFunc :=
  { name := "_next_pending_call"
    pyFile := "Python/ceval_gil.c"
    lineStart := 744
    lineEnd := 758
    params := ["pending", "func", "arg", "flags"]
    body := (.seq (.assignLocal "i" (.field (.var "pending") "first")) (.seq (.ifElse (.binop .eq (.field (.var "pending") "npending") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "i") (.field (.var "pending") "next"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.index (.field (.var "pending") "calls") (.var "i")) "func") (.int 0))])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.field (.index (.field (.var "pending") "calls") (.var "i")) "func")) (.seq (.exprStmt (.field (.index (.field (.var "pending") "calls") (.var "i")) "arg")) (.seq (.exprStmt (.field (.index (.field (.var "pending") "calls") (.var "i")) "flags")) (.ret (.var "i"))))))) }

def c_Python_ceval_gil_c__next_pending_call_L744_spec : Prop :=
  ∀ (h : CHeap) (o_pending : Nat) (a_func : CVal) (a_arg : CVal) (a_flags : CVal),
    (((evalBinOp .eq (h.fields o_pending "npending") (.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__next_pending_call_L744_fn [(.ptr o_pending), a_func, a_arg, a_flags] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (h.fields o_pending "npending") (.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__next_pending_call_L744_fn [(.ptr o_pending), a_func, a_arg, a_flags] h = (h.fields o_pending "first")))

theorem c_Python_ceval_gil_c__next_pending_call_L744_thm : c_Python_ceval_gil_c__next_pending_call_L744_spec := by unfold c_Python_ceval_gil_c__next_pending_call_L744_spec c_Python_ceval_gil_c__next_pending_call_L744_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-unicodedata-c-Segment-str-L2010"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["Segment_str"]
    statement := "Segment_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:2010-2014"
    status := .proven
    prop := ``c_Modules_unicodedata_c_Segment_str_L2010_spec
    thm := some ``c_Modules_unicodedata_c_Segment_str_L2010_thm },
  { id := "c-wp-Modules-unicodedata-c-Segment-repr-L2017"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["Segment_repr"]
    statement := "Segment_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:2017-2021"
    status := .proven
    prop := ``c_Modules_unicodedata_c_Segment_repr_L2017_spec
    thm := some ``c_Modules_unicodedata_c_Segment_repr_L2017_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-grapheme-cluster-break-impl-L2200"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_grapheme_cluster_break_impl"]
    statement := "unicodedata_grapheme_cluster_break_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:2200-2206"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_grapheme_cluster_break_impl_L2200_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-indic-conjunct-break-impl-L2218"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_indic_conjunct_break_impl"]
    statement := "unicodedata_indic_conjunct_break_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:2218-2224"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_indic_conjunct_break_impl_L2218_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-extended-pictographic-impl-L2237"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_extended_pictographic_impl"]
    statement := "unicodedata_extended_pictographic_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:2237-2243"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_extended_pictographic_impl_L2237_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-free-L2335"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_free"]
    statement := "unicodedata_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/unicodedata.c:2335-2338"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_free_L2335_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_free_L2335_thm },
  { id := "c-wp-Python-ceval-gil-c-gil-initialize-L149"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_gil_initialize"]
    statement := "_gil_initialize satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Python/ceval_gil.c:149-153"
    status := .proven
    prop := ``c_Python_ceval_gil_c__gil_initialize_L149_spec
    thm := some ``c_Python_ceval_gil_c__gil_initialize_L149_thm },
  { id := "c-wp-Python-ceval-gil-c-gil-created-L155"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["gil_created"]
    statement := "gil_created satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:155-161"
    status := .proven
    prop := ``c_Python_ceval_gil_c_gil_created_L155_spec
    thm := some ``c_Python_ceval_gil_c_gil_created_L155_thm },
  { id := "c-wp-Modules-unicodedata-c-getrecord-ex-L86"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_getrecord_ex"]
    statement := "_getrecord_ex satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/unicodedata.c:86-97"
    status := .proven
    prop := ``c_Modules_unicodedata_c__getrecord_ex_L86_spec
    thm := some ``c_Modules_unicodedata_c__getrecord_ex_L86_thm },
  { id := "c-wp-Modules-unicodedata-c-get-unicodedata-state-L105"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["get_unicodedata_state"]
    statement := "get_unicodedata_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:105-110"
    status := .proven
    prop := ``c_Modules_unicodedata_c_get_unicodedata_state_L105_spec
    thm := some ``c_Modules_unicodedata_c_get_unicodedata_state_L105_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-digit-impl-L224"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_digit_impl"]
    statement := "unicodedata_UCD_digit_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:224-240"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_digit_impl_L224_thm },
  { id := "c-wp-Modules-unicodedata-c-dawg-decode-node-L1245"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_dawg_decode_node"]
    statement := "_dawg_decode_node satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1245-1251"
    status := .proven
    prop := ``c_Modules_unicodedata_c__dawg_decode_node_L1245_spec
    thm := some ``c_Modules_unicodedata_c__dawg_decode_node_L1245_thm },
  { id := "c-wp-Modules-unicodedata-c-dawg-node-is-final-L1254"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_dawg_node_is_final"]
    statement := "_dawg_node_is_final satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1254-1259"
    status := .proven
    prop := ``c_Modules_unicodedata_c__dawg_node_is_final_L1254_spec
    thm := some ``c_Modules_unicodedata_c__dawg_node_is_final_L1254_thm },
  { id := "c-wp-Modules-unicodedata-c-dawg-node-descendant-count-L1262"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_dawg_node_descendant_count"]
    statement := "_dawg_node_descendant_count satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1262-1267"
    status := .proven
    prop := ``c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_spec
    thm := some ``c_Modules_unicodedata_c__dawg_node_descendant_count_L1262_thm },
  { id := "c-wp-Modules-unicodedata-c-dawg-decode-edge-L1310"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_dawg_decode_edge"]
    statement := "_dawg_decode_edge satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:1310-1331"
    status := .proven
    prop := ``c_Modules_unicodedata_c__dawg_decode_edge_L1310_spec
    thm := some ``c_Modules_unicodedata_c__dawg_decode_edge_L1310_thm },
  { id := "c-wp-Modules-unicodedata-c-capi-getucname-L1505"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["capi_getucname"]
    statement := "capi_getucname satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1505-1511"
    status := .proven
    prop := ``c_Modules_unicodedata_c_capi_getucname_L1505_spec
    thm := some ``c_Modules_unicodedata_c_capi_getucname_L1505_thm },
  { id := "c-wp-Modules-unicodedata-c-capi-getcode-L1632"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["capi_getcode"]
    statement := "capi_getcode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/unicodedata.c:1632-1639"
    status := .proven
    prop := ``c_Modules_unicodedata_c_capi_getcode_L1632_spec
    thm := some ``c_Modules_unicodedata_c_capi_getcode_L1632_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-create-capi-L1642"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_create_capi"]
    statement := "unicodedata_create_capi satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/unicodedata.c:1642-1651"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_create_capi_L1642_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_create_capi_L1642_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-name-impl-L1672"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_name_impl"]
    statement := "unicodedata_UCD_name_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/unicodedata.c:1672-1689"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_name_impl_L1672_thm },
  { id := "c-wp-Python-ceval-gil-c-recreate-gil-L194"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["recreate_gil"]
    statement := "recreate_gil satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:194-199"
    status := .proven
    prop := ``c_Python_ceval_gil_c_recreate_gil_L194_spec
    thm := some ``c_Python_ceval_gil_c_recreate_gil_L194_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-SetSwitchInterval-L424"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_SetSwitchInterval"]
    statement := "_PyEval_SetSwitchInterval satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:424-430"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_SetSwitchInterval_L424_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-GetSwitchInterval-L432"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_GetSwitchInterval"]
    statement := "_PyEval_GetSwitchInterval satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval_gil.c:432-438"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_GetSwitchInterval_L432_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-ThreadsInitialized-L442"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_ThreadsInitialized"]
    statement := "_PyEval_ThreadsInitialized satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:442-453"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_ThreadsInitialized_L442_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-ThreadsInitialized-L456"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_ThreadsInitialized"]
    statement := "PyEval_ThreadsInitialized satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval_gil.c:456-460"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_ThreadsInitialized_L456_thm },
  { id := "c-wp-Python-ceval-gil-c-current-thread-holds-gil-L464"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["current_thread_holds_gil"]
    statement := "current_thread_holds_gil satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval_gil.c:464-477"
    status := .proven
    prop := ``c_Python_ceval_gil_c_current_thread_holds_gil_L464_spec
    thm := some ``c_Python_ceval_gil_c_current_thread_holds_gil_L464_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-AcquireLock-L568"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_AcquireLock"]
    statement := "PyEval_AcquireLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:568-575"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_AcquireLock_L568_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_AcquireLock_L568_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-ReleaseLock-L578"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_ReleaseLock"]
    statement := "PyEval_ReleaseLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:578-586"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_ReleaseLock_L578_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-AcquireLock-L589"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_AcquireLock"]
    statement := "_PyEval_AcquireLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:589-593"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_AcquireLock_L589_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_AcquireLock_L589_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-ReleaseLock-L596"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_ReleaseLock"]
    statement := "_PyEval_ReleaseLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:596-603"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_ReleaseLock_L596_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-AcquireThread-L606"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_AcquireThread"]
    statement := "PyEval_AcquireThread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:606-610"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_AcquireThread_L606_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_AcquireThread_L606_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-ReleaseThread-L613"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_ReleaseThread"]
    statement := "PyEval_ReleaseThread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:613-617"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_ReleaseThread_L613_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-SaveThread-L643"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_SaveThread"]
    statement := "PyEval_SaveThread satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/ceval_gil.c:643-648"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_SaveThread_L643_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_SaveThread_L643_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-RestoreThread-L651"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["PyEval_RestoreThread"]
    statement := "PyEval_RestoreThread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:651-663"
    status := .proven
    prop := ``c_Python_ceval_gil_c_PyEval_RestoreThread_L651_spec
    thm := some ``c_Python_ceval_gil_c_PyEval_RestoreThread_L651_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-SignalReceived-L667"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_SignalReceived"]
    statement := "_PyEval_SignalReceived satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:667-670"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_SignalReceived_L667_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_SignalReceived_L667_thm },
  { id := "c-wp-Python-ceval-gil-c-next-pending-call-L744"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_next_pending_call"]
    statement := "_next_pending_call satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:744-758"
    status := .proven
    prop := ``c_Python_ceval_gil_c__next_pending_call_L744_spec
    thm := some ``c_Python_ceval_gil_c__next_pending_call_L744_thm }
]

end PyLean.CWP.CWave8d
