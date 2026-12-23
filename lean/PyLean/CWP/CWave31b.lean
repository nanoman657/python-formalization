import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop
import PyLean.CWP.WPLoopV3

namespace PyLean.CWP.CWave31b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/odictobject.c:667-678` (`_odict_add_tail`). -/
def c_Objects_odictobject_c__odict_add_tail_L667_fn : CFunc :=
  { name := "_odict_add_tail"
    pyFile := "Objects/odictobject.c"
    lineStart := 667
    lineEnd := 678
    params := ["od", "node"]
    body := (.seq (.assignField (.var "node") "prev" (.field (.var "od") "od_last")) (.seq (.assignField (.var "node") "next" (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "od") "od_last") (.int 0)) (.assignField (.var "od") "od_first" (.var "node")) (.assignField (.field (.var "od") "od_last") "next" (.var "node"))) (.seq (.assignField (.var "od") "od_last" (.var "node")) (.assignField (.var "od") "od_state" (.binop .add (.field (.var "od") "od_state") (.int 1))))))) }

def c_Objects_odictobject_c__odict_add_tail_L667_spec : Prop :=
  ∀ (h : CHeap) (o_od : Nat) (o_node : Nat),
    (((evalBinOp .eq (((h.setField o_node "prev" (h.fields o_od "od_last")).setField o_node "next" (CVal.int 0)).fields o_od "od_last") (CVal.int 0))).truthy = true → ((o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_add_tail_L667_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_node "prev" = (h.fields o_od "od_last")) ∧ (o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_add_tail_L667_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_node "next" = (CVal.int 0)) ∧ (o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_add_tail_L667_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_od "od_first" = (CVal.ptr o_node)) ∧ (o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_add_tail_L667_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_od "od_last" = (CVal.ptr o_node)) ∧ (o_node ≠ o_od → ∀ f' : String, f' ≠ "next" → f' ≠ "prev" → (callCFuncHeap c_Objects_odictobject_c__odict_add_tail_L667_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_node f' = h.fields o_node f')))

theorem c_Objects_odictobject_c__odict_add_tail_L667_thm : c_Objects_odictobject_c__odict_add_tail_L667_spec := by unfold c_Objects_odictobject_c__odict_add_tail_L667_spec c_Objects_odictobject_c__odict_add_tail_L667_fn; c_wp_v3

/-- Mirror of `Objects/odictobject.c:727-743` (`_odict_remove_node`). -/
def c_Objects_odictobject_c__odict_remove_node_L727_fn : CFunc :=
  { name := "_odict_remove_node"
    pyFile := "Objects/odictobject.c"
    lineStart := 727
    lineEnd := 743
    params := ["od", "node"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "od") "od_first") (.var "node")) (.assignField (.var "od") "od_first" (.field (.var "node") "next")) (.ifElse (.binop .ne (.field (.var "node") "prev") (.int 0)) (.assignField (.field (.var "node") "prev") "next" (.field (.var "node") "next")) .nop)) (.seq (.ifElse (.binop .eq (.field (.var "od") "od_last") (.var "node")) (.assignField (.var "od") "od_last" (.field (.var "node") "prev")) (.ifElse (.binop .ne (.field (.var "node") "next") (.int 0)) (.assignField (.field (.var "node") "next") "prev" (.field (.var "node") "prev")) .nop)) (.seq (.assignField (.var "node") "prev" (.int 0)) (.seq (.assignField (.var "node") "next" (.int 0)) (.assignField (.var "od") "od_state" (.binop .add (.field (.var "od") "od_state") (.int 1))))))) }

def c_Objects_odictobject_c__odict_remove_node_L727_spec : Prop :=
  ∀ (h : CHeap) (o_od : Nat) (o_node : Nat),
    (((evalBinOp .eq (h.fields o_od "od_first") (CVal.ptr o_node))).truthy = false → ((evalBinOp .ne (h.fields o_node "prev") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_od "od_last") (CVal.ptr o_node))).truthy = false → ((evalBinOp .ne (h.fields o_node "next") (CVal.int 0))).truthy = false → ((o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_remove_node_L727_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_node "prev" = (CVal.int 0)) ∧ (o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_remove_node_L727_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_node "next" = (CVal.int 0)) ∧ (o_node ≠ o_od → (callCFuncHeap c_Objects_odictobject_c__odict_remove_node_L727_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_od "od_state" = (evalBinOp .add (((h.setField o_node "prev" (CVal.int 0)).setField o_node "next" (CVal.int 0)).fields o_od "od_state") (CVal.int 1))) ∧ (o_node ≠ o_od → ∀ f' : String, f' ≠ "next" → f' ≠ "prev" → (callCFuncHeap c_Objects_odictobject_c__odict_remove_node_L727_fn [(CVal.ptr o_od), (CVal.ptr o_node)] h).fields o_node f' = h.fields o_node f')))

theorem c_Objects_odictobject_c__odict_remove_node_L727_thm : c_Objects_odictobject_c__odict_remove_node_L727_spec := by unfold c_Objects_odictobject_c__odict_remove_node_L727_spec c_Objects_odictobject_c__odict_remove_node_L727_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/codecs.h:755-767` (`stringlib_SWAB4`). -/
def c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_fn : CFunc :=
  { name := "stringlib_SWAB4"
    pyFile := "Objects/stringlib/codecs.h"
    lineStart := 755
    lineEnd := 767
    params := ["ch"]
    body := (.seq (.assignLocal "word" (.var "ch")) (.ret (.call "_Py_bswap32" [(.var "word")]))) }

def c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_spec : Prop :=
  ∀ (h : CHeap) (a_ch : CVal),
    (let s_1 := defaultCEnv "_Py_bswap32" [a_ch] h; (callCFuncRet c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_fn [a_ch] h = s_1.1))

theorem c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_thm : c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_spec := by unfold c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_spec c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/ctype.h:59-68` (`stringlib_lower`). -/
def c_Objects_stringlib_ctype_h_stringlib_lower_L59_fn : CFunc :=
  { name := "stringlib_lower"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 59
    lineEnd := 68
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "newobj" "PyBytes_FromStringAndSize" [(.int 0), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.var "newobj")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_bytes_lower" [(.call "__cwp_PyBytes_AS_STRING" [(.var "newobj")]), (.call "__cwp_PyBytes_AS_STRING" [(.var "self")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])])) (.ret (.var "newobj"))))) }

def c_Objects_stringlib_ctype_h_stringlib_lower_L59_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_lower_L59_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_lower_L59_fn [(CVal.ptr o_self), a__unused_ignored] h = s_1.1)))

theorem c_Objects_stringlib_ctype_h_stringlib_lower_L59_thm : c_Objects_stringlib_ctype_h_stringlib_lower_L59_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_lower_L59_spec c_Objects_stringlib_ctype_h_stringlib_lower_L59_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/ctype.h:71-80` (`stringlib_upper`). -/
def c_Objects_stringlib_ctype_h_stringlib_upper_L71_fn : CFunc :=
  { name := "stringlib_upper"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 71
    lineEnd := 80
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "newobj" "PyBytes_FromStringAndSize" [(.int 0), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.var "newobj")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_bytes_upper" [(.call "__cwp_PyBytes_AS_STRING" [(.var "newobj")]), (.call "__cwp_PyBytes_AS_STRING" [(.var "self")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])])) (.ret (.var "newobj"))))) }

def c_Objects_stringlib_ctype_h_stringlib_upper_L71_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_upper_L71_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_upper_L71_fn [(CVal.ptr o_self), a__unused_ignored] h = s_1.1)))

theorem c_Objects_stringlib_ctype_h_stringlib_upper_L71_thm : c_Objects_stringlib_ctype_h_stringlib_upper_L71_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_upper_L71_spec c_Objects_stringlib_ctype_h_stringlib_upper_L71_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/ctype.h:83-92` (`stringlib_title`). -/
def c_Objects_stringlib_ctype_h_stringlib_title_L83_fn : CFunc :=
  { name := "stringlib_title"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 83
    lineEnd := 92
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "newobj" "PyBytes_FromStringAndSize" [(.int 0), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.var "newobj")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_bytes_title" [(.call "__cwp_PyBytes_AS_STRING" [(.var "newobj")]), (.call "__cwp_PyBytes_AS_STRING" [(.var "self")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])])) (.ret (.var "newobj"))))) }

def c_Objects_stringlib_ctype_h_stringlib_title_L83_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_title_L83_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_title_L83_fn [(CVal.ptr o_self), a__unused_ignored] h = s_1.1)))

theorem c_Objects_stringlib_ctype_h_stringlib_title_L83_thm : c_Objects_stringlib_ctype_h_stringlib_title_L83_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_title_L83_spec c_Objects_stringlib_ctype_h_stringlib_title_L83_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/ctype.h:95-104` (`stringlib_capitalize`). -/
def c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_fn : CFunc :=
  { name := "stringlib_capitalize"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 95
    lineEnd := 104
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "newobj" "PyBytes_FromStringAndSize" [(.int 0), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.var "newobj")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_bytes_capitalize" [(.call "__cwp_PyBytes_AS_STRING" [(.var "newobj")]), (.call "__cwp_PyBytes_AS_STRING" [(.var "self")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])])) (.ret (.var "newobj"))))) }

def c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_fn [(CVal.ptr o_self), a__unused_ignored] h = s_1.1)))

theorem c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_thm : c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_spec c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/ctype.h:107-116` (`stringlib_swapcase`). -/
def c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_fn : CFunc :=
  { name := "stringlib_swapcase"
    pyFile := "Objects/stringlib/ctype.h"
    lineStart := 107
    lineEnd := 116
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "newobj" "PyBytes_FromStringAndSize" [(.int 0), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])]) (.seq (.ifElse (.unop .not (.var "newobj")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_bytes_swapcase" [(.call "__cwp_PyBytes_AS_STRING" [(.var "newobj")]), (.call "__cwp_PyBytes_AS_STRING" [(.var "self")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "self")])])) (.ret (.var "newobj"))))) }

def c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (h.fields o_self "__size__")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_fn [(CVal.ptr o_self), a__unused_ignored] h = s_1.1)))

theorem c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_thm : c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_spec := by unfold c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_spec c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:327-367` (`stringlib__preprocess`). -/
def c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_fn (fuel : Nat) : CFunc :=
  { name := "stringlib__preprocess"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 327
    lineEnd := 367
    params := ["needle", "len_needle", "p"]
    body := (.seq (.assignField (.var "p") "needle" (.var "needle")) (.seq (.assignField (.var "p") "len_needle" (.var "len_needle")) (.seq (.assignField (.var "p") "cut" (.call "stringlib__factorize" [(.var "needle"), (.var "len_needle"), (.unop .addr (.field (.var "p") "period"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.binop .add (.field (.var "p") "period") (.field (.var "p") "cut")) (.var "len_needle"))])) (.seq (.assignField (.var "p") "is_periodic" (.binop .eq (.int 0) (.call "memcmp" [(.var "needle"), (.binop .add (.var "needle") (.field (.var "p") "period")), (.binop .mul (.field (.var "p") "cut") (.int 1))]))) (.seq (.ifElse (.field (.var "p") "is_periodic") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.var "p") "cut") (.binop .div (.var "len_needle") (.int 2)))])) (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "p") "cut") (.field (.var "p") "period"))]))) (.assignField (.var "p") "period" (.binop .add (.call "__cwp_Py_MAX" [(.field (.var "p") "cut"), (.binop .sub (.var "len_needle") (.field (.var "p") "cut"))]) (.int 1)))) (.seq (.assignField (.var "p") "gap" (.var "len_needle")) (.seq (.assignLocal "last" (.binop .band (.index (.var "needle") (.binop .sub (.var "len_needle") (.int 1))) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1)))) (.seq (.seq (.assignLocal "i" (.binop .sub (.var "len_needle") (.int 2))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.assignLocal "x" (.binop .band (.index (.var "needle") (.var "i")) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1)))) (.ifElse (.binop .eq (.var "x") (.var "last")) (.assignField (.var "p") "gap" (.binop .sub (.binop .sub (.var "len_needle") (.int 1)) (.var "i"))) .nop)) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.seq (.callAssign "not_found_shift" "__cwp_Py_MIN" [(.var "len_needle"), (.int 255)]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .shl (.int 1) (.int 6))) (.seq (.assignIndex (.field (.var "p") "table") (.var "i") (.var "not_found_shift")) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "i" (.binop .sub (.var "len_needle") (.var "not_found_shift"))) (.whileLoop fuel (.binop .lt (.var "i") (.var "len_needle")) (.seq (.seq (.assignLocal "shift" (.binop .sub (.binop .sub (.var "len_needle") (.int 1)) (.var "i"))) (.assignIndex (.field (.var "p") "table") (.binop .band (.index (.var "needle") (.var "i")) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))) (.var "shift"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))))))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_spec : Prop :=
  ∀ (h : CHeap) (o_needle : Nat) (a_len_needle : CVal) (o_p : Nat),
    (let s_1 := defaultCEnv "stringlib__factorize" [(CVal.ptr o_needle), a_len_needle, (evalUnOp .addr (((h.setField o_p "needle" (CVal.ptr o_needle)).setField o_p "len_needle" a_len_needle).fields o_p "period"))] ((h.setField o_p "needle" (CVal.ptr o_needle)).setField o_p "len_needle" a_len_needle); let s_2 := defaultCEnv "memcmp" [(CVal.ptr o_needle), (evalBinOp .add (CVal.ptr o_needle) ((s_1.2.setField o_p "cut" s_1.1).fields o_p "period")), (evalBinOp .mul ((s_1.2.setField o_p "cut" s_1.1).fields o_p "cut") (CVal.int 1))] (s_1.2.setField o_p "cut" s_1.1); let s_3 := defaultCEnv "__cwp_Py_MIN" [a_len_needle, (CVal.int 255)] ((s_2.2.setField o_p "is_periodic" (evalBinOp .eq (CVal.int 0) s_2.1)).setField o_p "gap" a_len_needle); ((((s_2.2.setField o_p "is_periodic" (evalBinOp .eq (CVal.int 0) s_2.1)).fields o_p "is_periodic")).truthy = true → ((callCFuncHeap (c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_fn 0) [(CVal.ptr o_needle), a_len_needle, (CVal.ptr o_p)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_fn 0) [(CVal.ptr o_needle), a_len_needle, (CVal.ptr o_p)] h).exc = (s_3.2).exc)))

theorem c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_thm : c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_spec c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:370-502` (`stringlib__two_way`). -/
def c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_fn (fuel : Nat) : CFunc :=
  { name := "stringlib__two_way"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 370
    lineEnd := 502
    params := ["haystack", "len_haystack", "p"]
    body := (.seq (.assignLocal "len_needle" (.field (.var "p") "len_needle")) (.seq (.assignLocal "cut" (.field (.var "p") "cut")) (.seq (.assignLocal "period" (.field (.var "p") "period")) (.seq (.assignLocal "needle" (.field (.var "p") "needle")) (.seq (.assignLocal "window_last" (.binop .sub (.binop .add (.var "haystack") (.var "len_needle")) (.int 1))) (.seq (.assignLocal "haystack_end" (.binop .add (.var "haystack") (.var "len_haystack"))) (.seq (.assignLocal "table" (.field (.var "p") "table")) (.seq (.assignLocal "gap" (.field (.var "p") "gap")) (.seq (.callAssign "gap_jump_end" "__cwp_Py_MIN" [(.var "len_needle"), (.binop .add (.var "cut") (.var "gap"))]) (.seq (.ifElse (.field (.var "p") "is_periodic") (.seq (.assignLocal "memory" (.int 0)) (.whileLoop fuel (.binop .lt (.var "window_last") (.var "haystack_end")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "memory") (.int 0))])) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.assignLocal "shift" (.index (.var "table") (.binop .band (.unop .deref (.var "window_last")) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))))) (.seq (.assignLocal "window_last" (.binop .add (.var "window_last") (.var "shift"))) (.seq (.ifElse (.binop .eq (.var "shift") (.int 0)) .nop .nop) (.ifElse (.binop .ge (.var "window_last") (.var "haystack_end")) (.ret (.unop .neg (.int 1))) .nop)))))) (.seq (.assignLocal "window" (.binop .add (.binop .sub (.var "window_last") (.var "len_needle")) (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .band (.index (.var "window") (.binop .sub (.var "len_needle") (.int 1))) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))) (.binop .band (.index (.var "needle") (.binop .sub (.var "len_needle") (.int 1))) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))))])) (.seq (.callAssign "i" "__cwp_Py_MAX" [(.var "cut"), (.var "memory")]) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.var "len_needle")) (.seq (.ifElse (.binop .ne (.index (.var "needle") (.var "i")) (.index (.var "window") (.var "i"))) (.seq (.ifElse (.binop .lt (.var "i") (.var "gap_jump_end")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "gap") (.binop .add (.binop .sub (.var "i") (.var "cut")) (.int 1)))])) (.assignLocal "window_last" (.binop .add (.var "window_last") (.var "gap")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.binop .add (.binop .sub (.var "i") (.var "cut")) (.int 1)) (.var "gap"))])) (.assignLocal "window_last" (.binop .add (.var "window_last") (.binop .add (.binop .sub (.var "i") (.var "cut")) (.int 1)))))) (.assignLocal "memory" (.int 0))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.var "memory")) (.whileLoop fuel (.binop .lt (.var "i") (.var "cut")) (.seq (.ifElse (.binop .ne (.index (.var "needle") (.var "i")) (.index (.var "window") (.var "i"))) (.seq (.assignLocal "window_last" (.binop .add (.var "window_last") (.var "period"))) (.seq (.assignLocal "memory" (.binop .sub (.var "len_needle") (.var "period"))) (.seq (.ifElse (.binop .ge (.var "window_last") (.var "haystack_end")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "shift" (.index (.var "table") (.binop .band (.unop .deref (.var "window_last")) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))))) (.ifElse (.var "shift") (.seq (.assignLocal "mem_jump" (.binop .add (.binop .sub (.call "__cwp_Py_MAX" [(.var "cut"), (.var "memory")]) (.var "cut")) (.int 1))) (.seq (.assignLocal "memory" (.int 0)) (.assignLocal "window_last" (.binop .add (.var "window_last") (.call "__cwp_Py_MAX" [(.var "shift"), (.var "mem_jump")]))))) .nop))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.binop .sub (.var "window") (.var "haystack")))))))))))) (.seq (.callAssign "period" "__cwp_Py_MAX" [(.var "gap"), (.var "period")]) (.whileLoop fuel (.binop .lt (.var "window_last") (.var "haystack_end")) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.assignLocal "shift" (.index (.var "table") (.binop .band (.unop .deref (.var "window_last")) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))))) (.seq (.assignLocal "window_last" (.binop .add (.var "window_last") (.var "shift"))) (.seq (.ifElse (.binop .eq (.var "shift") (.int 0)) .nop .nop) (.ifElse (.binop .ge (.var "window_last") (.var "haystack_end")) (.ret (.unop .neg (.int 1))) .nop)))))) (.seq (.assignLocal "window" (.binop .add (.binop .sub (.var "window_last") (.var "len_needle")) (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .band (.index (.var "window") (.binop .sub (.var "len_needle") (.int 1))) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))) (.binop .band (.index (.var "needle") (.binop .sub (.var "len_needle") (.int 1))) (.binop .sub (.binop .shl (.int 1) (.int 6)) (.int 1))))])) (.seq (.assignLocal "i" (.var "cut")) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.var "len_needle")) (.seq (.ifElse (.binop .ne (.index (.var "needle") (.var "i")) (.index (.var "window") (.var "i"))) (.ifElse (.binop .lt (.var "i") (.var "gap_jump_end")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "gap") (.binop .add (.binop .sub (.var "i") (.var "cut")) (.int 1)))])) (.assignLocal "window_last" (.binop .add (.var "window_last") (.var "gap")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.binop .add (.binop .sub (.var "i") (.var "cut")) (.int 1)) (.var "gap"))])) (.assignLocal "window_last" (.binop .add (.var "window_last") (.binop .add (.binop .sub (.var "i") (.var "cut")) (.int 1)))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "cut")) (.seq (.ifElse (.binop .ne (.index (.var "needle") (.var "i")) (.index (.var "window") (.var "i"))) (.assignLocal "window_last" (.binop .add (.var "window_last") (.var "period"))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.binop .sub (.var "window") (.var "haystack")))))))))))) (.ret (.unop .neg (.int 1))))))))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_haystack : CVal) (a_len_haystack : CVal) (o_p : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_MIN" [(h.fields o_p "len_needle"), (evalBinOp .add (h.fields o_p "cut") (h.fields o_p "gap"))] h; (((s_1.2.fields o_p "is_periodic")).truthy = true → ((evalBinOp .lt (evalBinOp .sub (evalBinOp .add a_haystack (h.fields o_p "len_needle")) (CVal.int 1)) (evalBinOp .add a_haystack a_len_haystack))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_fn (fuel + 2)) [a_haystack, a_len_haystack, (CVal.ptr o_p)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_MIN" [(h.fields o_p "len_needle"), (evalBinOp .add (h.fields o_p "cut") (h.fields o_p "gap"))] h; (((s_1.2.fields o_p "is_periodic")).truthy = false → ((evalBinOp .lt (evalBinOp .sub (evalBinOp .add a_haystack (h.fields o_p "len_needle")) (CVal.int 1)) (evalBinOp .add a_haystack a_len_haystack))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_fn (fuel + 2)) [a_haystack, a_len_haystack, (CVal.ptr o_p)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_thm : c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_spec c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:506-515` (`stringlib__two_way_find`). -/
def c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_fn : CFunc :=
  { name := "stringlib__two_way_find"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 506
    lineEnd := 515
    params := ["haystack", "len_haystack", "needle", "len_needle"]
    body := (.seq (.exprStmt (.call "stringlib__preprocess" [(.var "needle"), (.var "len_needle"), (.unop .addr (.var "p"))])) (.ret (.call "stringlib__two_way" [(.var "haystack"), (.var "len_haystack"), (.unop .addr (.var "p"))]))) }

def c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_spec : Prop :=
  ∀ (h : CHeap) (a_haystack : CVal) (a_len_haystack : CVal) (a_needle : CVal) (a_len_needle : CVal),
    (let s_1 := defaultCEnv "stringlib__preprocess" [a_needle, a_len_needle, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "stringlib__two_way" [a_haystack, a_len_haystack, (evalUnOp .addr CVal.null)] s_1.2; (callCFuncRet c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_fn [a_haystack, a_len_haystack, a_needle, a_len_needle] h = s_2.1))

theorem c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_thm : c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_spec c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:519-543` (`stringlib__two_way_count`). -/
def c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_fn (fuel : Nat) : CFunc :=
  { name := "stringlib__two_way_count"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 519
    lineEnd := 543
    params := ["haystack", "len_haystack", "needle", "len_needle", "maxcount"]
    body := (.seq (.exprStmt (.call "stringlib__preprocess" [(.var "needle"), (.var "len_needle"), (.unop .addr (.var "p"))])) (.seq (.seq (.assignLocal "index" (.int 0)) (.assignLocal "count" (.int 0))) (.seq (.whileLoop fuel (.int 1) (.seq (.callAssign "result" "stringlib__two_way" [(.binop .add (.var "haystack") (.var "index")), (.binop .sub (.var "len_haystack") (.var "index")), (.unop .addr (.var "p"))]) (.seq (.ifElse (.binop .eq (.var "result") (.unop .neg (.int 1))) (.ret (.var "count")) .nop) (.seq (.assignLocal "count" (.binop .add (.var "count") (.int 1))) (.seq (.ifElse (.binop .eq (.var "count") (.var "maxcount")) (.ret (.var "maxcount")) .nop) (.assignLocal "index" (.binop .add (.var "index") (.binop .add (.var "result") (.var "len_needle"))))))))) (.ret (.var "count"))))) }

def c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_haystack : CVal) (a_len_haystack : CVal) (a_needle : CVal) (a_len_needle : CVal) (a_maxcount : CVal),
    (let s_1 := defaultCEnv "stringlib__preprocess" [a_needle, a_len_needle, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "stringlib__two_way" [(evalBinOp .add a_haystack (CVal.int 0)), (evalBinOp .sub a_len_haystack (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; (((CVal.int 1)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_fn (fuel + 2)) [a_haystack, a_len_haystack, a_needle, a_len_needle, a_maxcount] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "stringlib__preprocess" [a_needle, a_len_needle, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "stringlib__two_way" [(evalBinOp .add a_haystack (CVal.int 0)), (evalBinOp .sub a_len_haystack (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; (((CVal.int 1)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_maxcount)).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_fn (fuel + 2)) [a_haystack, a_len_haystack, a_needle, a_len_needle, a_maxcount] h = a_maxcount)))

theorem c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_thm : c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_spec c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:557-613` (`stringlib_default_find`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_default_find"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 557
    lineEnd := 613
    params := ["s", "n", "p", "m", "maxcount", "mode"]
    body := (.seq (.assignLocal "w" (.binop .sub (.var "n") (.var "m"))) (.seq (.seq (.assignLocal "mlast" (.binop .sub (.var "m") (.int 1))) (.assignLocal "count" (.int 0))) (.seq (.assignLocal "gap" (.var "mlast")) (.seq (.assignLocal "last" (.index (.var "p") (.var "mlast"))) (.seq (.assignLocal "ss" (.unop .addr (.index (.var "s") (.var "mlast")))) (.seq (.assignLocal "mask" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "mlast")) (.seq (.seq (.assignLocal "mask" (.binop .bor (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "p") (.var "i")) (.binop .sub (.int 64) (.int 1)))))) (.ifElse (.binop .eq (.index (.var "p") (.var "i")) (.var "last")) (.assignLocal "gap" (.binop .sub (.binop .sub (.var "mlast") (.var "i")) (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "mask" (.binop .bor (.var "mask") (.binop .shl (.int 1) (.binop .band (.var "last") (.binop .sub (.int 64) (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .le (.var "i") (.var "w")) (.seq (.ifElse (.binop .eq (.index (.var "ss") (.var "i")) (.var "last")) (.seq (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "mlast")) (.seq (.ifElse (.binop .ne (.index (.var "s") (.binop .add (.var "i") (.var "j"))) (.index (.var "p") (.var "j"))) .nop .nop) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "j") (.var "mlast")) (.seq (.ifElse (.binop .ne (.var "mode") (.int 0)) (.ret (.var "i")) .nop) (.seq (.assignLocal "count" (.binop .add (.var "count") (.int 1))) (.seq (.ifElse (.binop .eq (.var "count") (.var "maxcount")) (.ret (.var "maxcount")) .nop) (.assignLocal "i" (.binop .add (.var "i") (.var "mlast")))))) .nop) (.ifElse (.binop .and (.binop .le (.binop .add (.var "i") (.int 1)) (.var "w")) (.unop .not (.binop .band (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "ss") (.binop .add (.var "i") (.int 1))) (.binop .sub (.int 64) (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.var "m"))) (.assignLocal "i" (.binop .add (.var "i") (.var "gap")))))) (.ifElse (.binop .and (.binop .le (.binop .add (.var "i") (.int 1)) (.var "w")) (.unop .not (.binop .band (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "ss") (.binop .add (.var "i") (.int 1))) (.binop .sub (.int 64) (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.var "m"))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.ite (.binop .eq (.var "mode") (.int 0)) (.var "count") (.unop .neg (.int 1))))))))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_s : Nat) (a_n : CVal) (o_p : Nat) (a_m : CVal) (a_maxcount : CVal) (a_mode : CVal),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = false → ((evalBinOp .le (CVal.int 0) (evalBinOp .sub a_n a_m))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (cond ((evalBinOp .eq a_mode (CVal.int 0))).truthy (CVal.int 0) (evalUnOp .neg (CVal.int 1))))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = false → ((evalBinOp .le (CVal.int 0) (evalBinOp .sub a_n a_m))).truthy = true → ((evalBinOp .eq (indexVal h (evalUnOp .addr (indexVal h (CVal.ptr o_s) (evalBinOp .sub a_m (CVal.int 1)))) (CVal.int 0)) (indexVal h (CVal.ptr o_p) (evalBinOp .sub a_m (CVal.int 1))))).truthy = true → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = true → ((evalBinOp .ne a_mode (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (CVal.int 0)))

theorem c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_thm : c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_spec c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:617-686` (`stringlib_adaptive_find`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_adaptive_find"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 617
    lineEnd := 686
    params := ["s", "n", "p", "m", "maxcount", "mode"]
    body := (.seq (.assignLocal "w" (.binop .sub (.var "n") (.var "m"))) (.seq (.seq (.assignLocal "mlast" (.binop .sub (.var "m") (.int 1))) (.assignLocal "count" (.int 0))) (.seq (.assignLocal "gap" (.var "mlast")) (.seq (.assignLocal "hits" (.int 0)) (.seq (.assignLocal "last" (.index (.var "p") (.var "mlast"))) (.seq (.assignLocal "ss" (.unop .addr (.index (.var "s") (.var "mlast")))) (.seq (.assignLocal "mask" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "mlast")) (.seq (.seq (.assignLocal "mask" (.binop .bor (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "p") (.var "i")) (.binop .sub (.int 64) (.int 1)))))) (.ifElse (.binop .eq (.index (.var "p") (.var "i")) (.var "last")) (.assignLocal "gap" (.binop .sub (.binop .sub (.var "mlast") (.var "i")) (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "mask" (.binop .bor (.var "mask") (.binop .shl (.int 1) (.binop .band (.var "last") (.binop .sub (.int 64) (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .le (.var "i") (.var "w")) (.seq (.ifElse (.binop .eq (.index (.var "ss") (.var "i")) (.var "last")) (.seq (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "mlast")) (.seq (.ifElse (.binop .ne (.index (.var "s") (.binop .add (.var "i") (.var "j"))) (.index (.var "p") (.var "j"))) .nop .nop) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "j") (.var "mlast")) (.seq (.ifElse (.binop .ne (.var "mode") (.int 0)) (.ret (.var "i")) .nop) (.seq (.assignLocal "count" (.binop .add (.var "count") (.int 1))) (.seq (.ifElse (.binop .eq (.var "count") (.var "maxcount")) (.ret (.var "maxcount")) .nop) (.assignLocal "i" (.binop .add (.var "i") (.var "mlast")))))) .nop) (.seq (.assignLocal "hits" (.binop .add (.var "hits") (.binop .add (.var "j") (.int 1)))) (.seq (.ifElse (.binop .and (.binop .gt (.var "hits") (.binop .div (.var "m") (.int 4))) (.binop .gt (.binop .sub (.var "w") (.var "i")) (.int 2000))) (.ifElse (.binop .eq (.var "mode") (.int 1)) (.seq (.callAssign "res" "stringlib__two_way_find" [(.binop .add (.var "s") (.var "i")), (.binop .sub (.var "n") (.var "i")), (.var "p"), (.var "m")]) (.ret (.ite (.binop .eq (.var "res") (.unop .neg (.int 1))) (.unop .neg (.int 1)) (.binop .add (.var "res") (.var "i"))))) (.seq (.callAssign "res" "stringlib__two_way_count" [(.binop .add (.var "s") (.var "i")), (.binop .sub (.var "n") (.var "i")), (.var "p"), (.var "m"), (.binop .sub (.var "maxcount") (.var "count"))]) (.ret (.binop .add (.var "res") (.var "count"))))) .nop) (.ifElse (.binop .and (.binop .le (.binop .add (.var "i") (.int 1)) (.var "w")) (.unop .not (.binop .band (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "ss") (.binop .add (.var "i") (.int 1))) (.binop .sub (.int 64) (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.var "m"))) (.assignLocal "i" (.binop .add (.var "i") (.var "gap")))))))) (.ifElse (.binop .and (.binop .le (.binop .add (.var "i") (.int 1)) (.var "w")) (.unop .not (.binop .band (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "ss") (.binop .add (.var "i") (.int 1))) (.binop .sub (.int 64) (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.var "m"))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.ite (.binop .eq (.var "mode") (.int 0)) (.var "count") (.unop .neg (.int 1)))))))))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_s : Nat) (a_n : CVal) (o_p : Nat) (a_m : CVal) (a_maxcount : CVal) (a_mode : CVal),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = false → ((evalBinOp .le (CVal.int 0) (evalBinOp .sub a_n a_m))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (cond ((evalBinOp .eq a_mode (CVal.int 0))).truthy (CVal.int 0) (evalUnOp .neg (CVal.int 1))))) ∧
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = false → ((evalBinOp .le (CVal.int 0) (evalBinOp .sub a_n a_m))).truthy = true → ((evalBinOp .eq (indexVal h (evalUnOp .addr (indexVal h (CVal.ptr o_s) (evalBinOp .sub a_m (CVal.int 1)))) (CVal.int 0)) (indexVal h (CVal.ptr o_p) (evalBinOp .sub a_m (CVal.int 1))))).truthy = true → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (evalBinOp .sub a_m (CVal.int 1)))).truthy = true → ((evalBinOp .ne a_mode (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (CVal.int 0)))

theorem c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_thm : c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_spec c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:690-736` (`stringlib_default_rfind`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_default_rfind"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 690
    lineEnd := 736
    params := ["s", "n", "p", "m", "maxcount", "mode"]
    body := (.seq (.assignLocal "mask" (.int 0)) (.seq (.seq (.assignLocal "mlast" (.binop .sub (.var "m") (.int 1))) (.seq (.assignLocal "skip" (.binop .sub (.var "m") (.int 1))) (.assignLocal "w" (.binop .sub (.var "n") (.var "m"))))) (.seq (.assignLocal "mask" (.binop .bor (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "p") (.int 0)) (.binop .sub (.int 64) (.int 1)))))) (.seq (.seq (.assignLocal "i" (.var "mlast")) (.whileLoop fuel (.binop .gt (.var "i") (.int 0)) (.seq (.seq (.assignLocal "mask" (.binop .bor (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "p") (.var "i")) (.binop .sub (.int 64) (.int 1)))))) (.ifElse (.binop .eq (.index (.var "p") (.var "i")) (.index (.var "p") (.int 0))) (.assignLocal "skip" (.binop .sub (.var "i") (.int 1))) .nop)) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.var "w")) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.ifElse (.binop .eq (.index (.var "s") (.var "i")) (.index (.var "p") (.int 0))) (.seq (.seq (.assignLocal "j" (.var "mlast")) (.whileLoop fuel (.binop .gt (.var "j") (.int 0)) (.seq (.ifElse (.binop .ne (.index (.var "s") (.binop .add (.var "i") (.var "j"))) (.index (.var "p") (.var "j"))) .nop .nop) (.assignLocal "j" (.binop .sub (.var "j") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "j") (.int 0)) (.ret (.var "i")) .nop) (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.unop .not (.binop .band (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "s") (.binop .sub (.var "i") (.int 1))) (.binop .sub (.int 64) (.int 1))))))) (.assignLocal "i" (.binop .sub (.var "i") (.var "m"))) (.assignLocal "i" (.binop .sub (.var "i") (.var "skip")))))) (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.unop .not (.binop .band (.var "mask") (.binop .shl (.int 1) (.binop .band (.index (.var "s") (.binop .sub (.var "i") (.int 1))) (.binop .sub (.int 64) (.int 1))))))) (.assignLocal "i" (.binop .sub (.var "i") (.var "m"))) .nop)) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1)))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_s : Nat) (a_n : CVal) (o_p : Nat) (a_m : CVal) (a_maxcount : CVal) (a_mode : CVal),
    (((evalBinOp .gt (evalBinOp .sub a_m (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub a_n a_m) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .gt (evalBinOp .sub a_m (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq (indexVal h (CVal.ptr o_p) (evalBinOp .sub a_m (CVal.int 1))) (h.arr o_p 0))).truthy = true → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub a_m (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub a_n a_m) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .gt (evalBinOp .sub a_m (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq (indexVal h (CVal.ptr o_p) (evalBinOp .sub a_m (CVal.int 1))) (h.arr o_p 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub a_m (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub a_n a_m) (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_fn (fuel + 2)) [(CVal.ptr o_s), a_n, (CVal.ptr o_p), a_m, a_maxcount, a_mode] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_thm : c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_spec c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:740-753` (`stringlib_count_char`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_count_char"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 740
    lineEnd := 753
    params := ["s", "n", "p0", "maxcount"]
    body := (.seq (.assignLocal "count" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.ifElse (.binop .eq (.index (.var "s") (.var "i")) (.var "p0")) (.seq (.assignLocal "count" (.binop .add (.var "count") (.int 1))) (.ifElse (.binop .eq (.var "count") (.var "maxcount")) (.ret (.var "maxcount")) .nop)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "count")))) }

def c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_s : Nat) (a_n : CVal) (a_p0 : CVal) (a_maxcount : CVal),
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0, a_maxcount] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq (h.arr o_s 0) a_p0)).truthy = true → ((evalBinOp .eq (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_maxcount)).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0, a_maxcount] h = a_maxcount)) ∧
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq (h.arr o_s 0) a_p0)).truthy = true → ((evalBinOp .eq (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_maxcount)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0, a_maxcount] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq (h.arr o_s 0) a_p0)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0, a_maxcount] h = (CVal.int 0)))

theorem c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_thm : c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_spec c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/fastsearch.h:757-769` (`stringlib_count_char_no_maxcount`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_count_char_no_maxcount"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 757
    lineEnd := 769
    params := ["s", "n", "p0"]
    body := (.seq (.assignLocal "count" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.ifElse (.binop .eq (.index (.var "s") (.var "i")) (.var "p0")) (.assignLocal "count" (.binop .add (.var "count") (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "count")))) }

def c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_s : Nat) (a_n : CVal) (a_p0 : CVal),
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq (h.arr o_s 0) a_p0)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) a_n)).truthy = true → ((evalBinOp .eq (h.arr o_s 0) a_p0)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_n)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_fn (fuel + 2)) [(CVal.ptr o_s), a_n, a_p0] h = (CVal.int 0)))

theorem c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_thm : c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_spec c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/find.h:63-70` (`stringlib_contains_obj`). -/
def c_Objects_stringlib_find_h_stringlib_contains_obj_L63_fn : CFunc :=
  { name := "stringlib_contains_obj"
    pyFile := "Objects/stringlib/find.h"
    lineStart := 63
    lineEnd := 70
    params := ["str", "sub"]
    body := (.ret (.binop .ne (.call "stringlib_find" [(.call "__cwp_PyBytes_AS_STRING" [(.var "str")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "str")]), (.call "__cwp_PyBytes_AS_STRING" [(.var "sub")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "sub")]), (.int 0)]) (.unop .neg (.int 1)))) }

def c_Objects_stringlib_find_h_stringlib_contains_obj_L63_spec : Prop :=
  ∀ (h : CHeap) (o_str : Nat) (o_sub : Nat),
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_str)] h; let s_2 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_sub)] s_1.2; let s_3 := defaultCEnv "stringlib_find" [s_1.1, (s_1.2.fields o_str "__size__"), s_2.1, (s_2.2.fields o_sub "__size__"), (CVal.int 0)] s_2.2; (callCFuncRet c_Objects_stringlib_find_h_stringlib_contains_obj_L63_fn [(CVal.ptr o_str), (CVal.ptr o_sub)] h = (evalBinOp .ne s_3.1 (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_stringlib_find_h_stringlib_contains_obj_L63_thm : c_Objects_stringlib_find_h_stringlib_contains_obj_L63_spec := by unfold c_Objects_stringlib_find_h_stringlib_contains_obj_L63_spec c_Objects_stringlib_find_h_stringlib_contains_obj_L63_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/repr.h:9-95` (`stringlib_repr`). -/
def c_Objects_stringlib_repr_h_stringlib_repr_L9_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_repr"
    pyFile := "Objects/stringlib/repr.h"
    lineStart := 9
    lineEnd := 95
    params := ["unicode", "quote", "odata"]
    body := (.seq (.callAssign "isize" "__cwp_PyUnicode_GET_LENGTH" [(.var "unicode")]) (.seq (.callAssign "idata" "_PyUnicode_DATA" [(.var "unicode")]) (.seq (.assignLocal "ikind" (.field (.field (.var "unicode") "state") "kind")) (.seq (.exprStmt (.var "quote")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "isize")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "ikind"), (.var "idata"), (.var "i")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "ch") (.var "quote")) (.binop .eq (.var "ch") (.int 92))) (.seq (.exprStmt (.int 92)) (.exprStmt (.var "ch"))) .nop) (.ifElse (.binop .eq (.var "ch") (.int 9)) (.seq (.exprStmt (.int 92)) (.exprStmt (.int 116))) (.ifElse (.binop .eq (.var "ch") (.int 10)) (.seq (.exprStmt (.int 92)) (.exprStmt (.int 110))) (.ifElse (.binop .eq (.var "ch") (.int 13)) (.seq (.exprStmt (.int 92)) (.exprStmt (.int 114))) (.ifElse (.binop .or (.binop .lt (.var "ch") (.int 32)) (.binop .eq (.var "ch") (.int 127))) (.seq (.exprStmt (.int 92)) (.seq (.exprStmt (.int 120)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15))))))) (.ifElse (.binop .lt (.var "ch") (.int 127)) (.exprStmt (.var "ch")) (.ifElse (.unop .not (.call "_PyUnicode_IsPrintable" [(.var "ch")])) (.seq (.exprStmt (.int 92)) (.ifElse (.binop .le (.var "ch") (.int 255)) (.seq (.exprStmt (.int 120)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15)))))) (.ifElse (.binop .le (.var "ch") (.int 65535)) (.seq (.exprStmt (.int 117)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 8)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15)))))))) (.seq (.exprStmt (.int 85)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 28)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 24)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 20)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 16)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 8)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15))))))))))))))) (.exprStmt (.var "ch")))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.var "quote"))))))) }

def c_Objects_stringlib_repr_h_stringlib_repr_L9_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_unicode : Nat) (a_quote : CVal) (a_odata : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_unicode "__size__"))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_repr_h_stringlib_repr_L9_fn (fuel + 2)) [(CVal.ptr o_unicode), a_quote, a_odata] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_repr_h_stringlib_repr_L9_fn (fuel + 2)) [(CVal.ptr o_unicode), a_quote, a_odata] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_unicode "state") "kind"), s_1.1, (CVal.int 0)] s_1.2; (((evalBinOp .lt (CVal.int 0) (h.fields o_unicode "__size__"))).truthy = true → ((evalBinOp .or (evalBinOp .eq s_2.1 a_quote) (evalBinOp .eq s_2.1 (CVal.int 92)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 9))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_unicode "__size__"))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_repr_h_stringlib_repr_L9_fn (fuel + 2)) [(CVal.ptr o_unicode), a_quote, a_odata] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_stringlib_repr_h_stringlib_repr_L9_fn (fuel + 2)) [(CVal.ptr o_unicode), a_quote, a_odata] h).exc = (s_2.2).exc)))

theorem c_Objects_stringlib_repr_h_stringlib_repr_L9_thm : c_Objects_stringlib_repr_h_stringlib_repr_L9_spec := by unfold c_Objects_stringlib_repr_h_stringlib_repr_L9_spec c_Objects_stringlib_repr_h_stringlib_repr_L9_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/unicode_format.h:86-105` (`autonumber_state_error`). -/
def c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_fn : CFunc :=
  { name := "autonumber_state_error"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 86
    lineEnd := 105
    params := ["state", "field_name_is_empty"]
    body := (.seq (.ifElse (.binop .eq (.var "state") (.int 2)) (.ifElse (.var "field_name_is_empty") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "cannot switch from manual field specification to automatic field numbering")])) (.ret (.int 1))) .nop) (.ifElse (.unop .not (.var "field_name_is_empty")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "cannot switch from automatic field numbering to manual field specification")])) (.ret (.int 1))) .nop)) (.ret (.int 0))) }

def c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_field_name_is_empty : CVal),
    (((evalBinOp .eq a_state (CVal.int 2))).truthy = true → (a_field_name_is_empty).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_fn [a_state, a_field_name_is_empty] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_state (CVal.int 2))).truthy = true → (a_field_name_is_empty).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_fn [a_state, a_field_name_is_empty] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_state (CVal.int 2))).truthy = false → ((evalUnOp .not a_field_name_is_empty)).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_fn [a_state, a_field_name_is_empty] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_state (CVal.int 2))).truthy = false → ((evalUnOp .not a_field_name_is_empty)).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_fn [a_state, a_field_name_is_empty] h = (CVal.int 0)))

theorem c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_thm : c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_spec := by unfold c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_spec c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/unicode_format.h:149-158` (`getattr`). -/
def c_Objects_stringlib_unicode_format_h_getattr_L149_fn : CFunc :=
  { name := "getattr"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 149
    lineEnd := 158
    params := ["obj", "name"]
    body := (.seq (.callAssign "str" "SubString_new_object" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newobj" "PyObject_GetAttr" [(.var "obj"), (.var "str")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "str")])) (.ret (.var "newobj")))))) }

def c_Objects_stringlib_unicode_format_h_getattr_L149_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "SubString_new_object" [a_name] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_getattr_L149_fn [a_obj, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "SubString_new_object" [a_name] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_obj, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_getattr_L149_fn [a_obj, a_name] h = s_2.1)))

theorem c_Objects_stringlib_unicode_format_h_getattr_L149_thm : c_Objects_stringlib_unicode_format_h_getattr_L149_spec := by unfold c_Objects_stringlib_unicode_format_h_getattr_L149_spec c_Objects_stringlib_unicode_format_h_getattr_L149_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/unicode_format.h:162-165` (`getitem_sequence`). -/
def c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_fn : CFunc :=
  { name := "getitem_sequence"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 162
    lineEnd := 165
    params := ["obj", "idx"]
    body := (.ret (.call "PySequence_GetItem" [(.var "obj"), (.var "idx")])) }

def c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_idx : CVal),
    (let s_1 := defaultCEnv "PySequence_GetItem" [a_obj, a_idx] h; (callCFuncRet c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_fn [a_obj, a_idx] h = s_1.1))

theorem c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_thm : c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_spec := by unfold c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_spec c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/unicode_format.h:169-178` (`getitem_idx`). -/
def c_Objects_stringlib_unicode_format_h_getitem_idx_L169_fn : CFunc :=
  { name := "getitem_idx"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 169
    lineEnd := 178
    params := ["obj", "idx"]
    body := (.seq (.callAssign "idx_obj" "PyLong_FromSsize_t" [(.var "idx")]) (.seq (.ifElse (.binop .eq (.var "idx_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newobj" "PyObject_GetItem" [(.var "obj"), (.var "idx_obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "idx_obj")])) (.ret (.var "newobj")))))) }

def c_Objects_stringlib_unicode_format_h_getitem_idx_L169_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_idx : CVal),
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_idx] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_getitem_idx_L169_fn [a_obj, a_idx] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_idx] h; let s_2 := defaultCEnv "PyObject_GetItem" [a_obj, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_getitem_idx_L169_fn [a_obj, a_idx] h = s_2.1)))

theorem c_Objects_stringlib_unicode_format_h_getitem_idx_L169_thm : c_Objects_stringlib_unicode_format_h_getitem_idx_L169_spec := by unfold c_Objects_stringlib_unicode_format_h_getitem_idx_L169_spec c_Objects_stringlib_unicode_format_h_getitem_idx_L169_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/unicode_format.h:182-191` (`getitem_str`). -/
def c_Objects_stringlib_unicode_format_h_getitem_str_L182_fn : CFunc :=
  { name := "getitem_str"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 182
    lineEnd := 191
    params := ["obj", "name"]
    body := (.seq (.callAssign "str" "SubString_new_object" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newobj" "PyObject_GetItem" [(.var "obj"), (.var "str")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "str")])) (.ret (.var "newobj")))))) }

def c_Objects_stringlib_unicode_format_h_getitem_str_L182_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "SubString_new_object" [a_name] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_getitem_str_L182_fn [a_obj, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "SubString_new_object" [a_name] h; let s_2 := defaultCEnv "PyObject_GetItem" [a_obj, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_getitem_str_L182_fn [a_obj, a_name] h = s_2.1)))

theorem c_Objects_stringlib_unicode_format_h_getitem_str_L182_thm : c_Objects_stringlib_unicode_format_h_getitem_str_L182_spec := by unfold c_Objects_stringlib_unicode_format_h_getitem_str_L182_spec c_Objects_stringlib_unicode_format_h_getitem_str_L182_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/unicode_format.h:766-791` (`do_conversion`). -/
def c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn : CFunc :=
  { name := "do_conversion"
    pyFile := "Objects/stringlib/unicode_format.h"
    lineStart := 766
    lineEnd := 791
    params := ["obj", "conversion"]
    body := (.switch (.var "conversion") [(114, (.ret (.call "PyObject_Repr" [(.var "obj")]))), (115, (.ret (.call "PyObject_Str" [(.var "obj")]))), (97, (.ret (.call "PyObject_ASCII" [(.var "obj")])))] (.seq (.ifElse (.binop .and (.binop .gt (.var "conversion") (.int 32)) (.binop .lt (.var "conversion") (.int 127))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Unknown conversion specifier %c"), (.var "conversion")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Unknown conversion specifier \\\\x%x"), (.var "conversion")]))) (.ret (.int 0)))) }

def c_Objects_stringlib_unicode_format_h_do_conversion_L766_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (i_conversion : Int),
    (let s_1 := defaultCEnv "PyObject_Repr" [a_obj] h; (i_conversion = 114 → (callCFuncRet c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn [a_obj, (CVal.int i_conversion)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_Str" [a_obj] h; (i_conversion = 115 → (callCFuncRet c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn [a_obj, (CVal.int i_conversion)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_ASCII" [a_obj] h; (i_conversion = 97 → (callCFuncRet c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn [a_obj, (CVal.int i_conversion)] h = s_1.1))) ∧
    ((i_conversion == 114) = false → (i_conversion == 115) = false → (i_conversion == 97) = false → ((evalBinOp .and (evalBinOp .gt (CVal.int i_conversion) (CVal.int 32)) (evalBinOp .lt (CVal.int i_conversion) (CVal.int 127)))).truthy = true → (callCFuncRet c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn [a_obj, (CVal.int i_conversion)] h = (CVal.int 0))) ∧
    ((i_conversion == 114) = false → (i_conversion == 115) = false → (i_conversion == 97) = false → ((evalBinOp .and (evalBinOp .gt (CVal.int i_conversion) (CVal.int 32)) (evalBinOp .lt (CVal.int i_conversion) (CVal.int 127)))).truthy = false → (callCFuncRet c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn [a_obj, (CVal.int i_conversion)] h = (CVal.int 0)))

theorem c_Objects_stringlib_unicode_format_h_do_conversion_L766_thm : c_Objects_stringlib_unicode_format_h_do_conversion_L766_spec := by unfold c_Objects_stringlib_unicode_format_h_do_conversion_L766_spec c_Objects_stringlib_unicode_format_h_do_conversion_L766_fn; c_wp_v3

def entries : List Entry := [
  { id := "c-wp-Objects-odictobject-c-odict-add-tail-L667"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_add_tail"]
    statement := "_odict_add_tail satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/odictobject.c:667-678"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_add_tail_L667_spec
    thm := some ``c_Objects_odictobject_c__odict_add_tail_L667_thm },
  { id := "c-wp-Objects-odictobject-c-odict-remove-node-L727"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_remove_node"]
    statement := "_odict_remove_node satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/odictobject.c:727-743"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_remove_node_L727_spec
    thm := some ``c_Objects_odictobject_c__odict_remove_node_L727_thm },
  { id := "c-wp-Objects-stringlib-codecs-h-stringlib-SWAB4-L755"
    pyFile := "Objects/stringlib/codecs.h"
    pyFns := ["stringlib_SWAB4"]
    statement := "stringlib_SWAB4 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/codecs.h:755-767"
    status := .proven
    prop := ``c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_spec
    thm := some ``c_Objects_stringlib_codecs_h_stringlib_SWAB4_L755_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-lower-L59"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_lower"]
    statement := "stringlib_lower satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/ctype.h:59-68"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_lower_L59_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_lower_L59_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-upper-L71"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_upper"]
    statement := "stringlib_upper satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/ctype.h:71-80"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_upper_L71_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_upper_L71_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-title-L83"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_title"]
    statement := "stringlib_title satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/ctype.h:83-92"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_title_L83_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_title_L83_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-capitalize-L95"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_capitalize"]
    statement := "stringlib_capitalize satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/ctype.h:95-104"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_capitalize_L95_thm },
  { id := "c-wp-Objects-stringlib-ctype-h-stringlib-swapcase-L107"
    pyFile := "Objects/stringlib/ctype.h"
    pyFns := ["stringlib_swapcase"]
    statement := "stringlib_swapcase satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/ctype.h:107-116"
    status := .proven
    prop := ``c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_spec
    thm := some ``c_Objects_stringlib_ctype_h_stringlib_swapcase_L107_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-preprocess-L327"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib__preprocess"]
    statement := "stringlib__preprocess satisfies exact fuel=0 loop-exit/prefix postconditions on 1 path(s)"
    source := "Objects/stringlib/fastsearch.h:327-367"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib__preprocess_L327_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-two-way-L370"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib__two_way"]
    statement := "stringlib__two_way satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/stringlib/fastsearch.h:370-502"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib__two_way_L370_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-two-way-find-L506"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib__two_way_find"]
    statement := "stringlib__two_way_find satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/fastsearch.h:506-515"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib__two_way_find_L506_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-two-way-count-L519"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib__two_way_count"]
    statement := "stringlib__two_way_count satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:519-543"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib__two_way_count_L519_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-default-find-L557"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_default_find"]
    statement := "stringlib_default_find satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/stringlib/fastsearch.h:557-613"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_default_find_L557_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-adaptive-find-L617"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_adaptive_find"]
    statement := "stringlib_adaptive_find satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/stringlib/fastsearch.h:617-686"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_adaptive_find_L617_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-default-rfind-L690"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_default_rfind"]
    statement := "stringlib_default_rfind satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:690-736"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_default_rfind_L690_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-count-char-L740"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_count_char"]
    statement := "stringlib_count_char satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:740-753"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_count_char_L740_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-count-char-no-maxcount-L757"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_count_char_no_maxcount"]
    statement := "stringlib_count_char_no_maxcount satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:757-769"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_count_char_no_maxcount_L757_thm },
  { id := "c-wp-Objects-stringlib-find-h-stringlib-contains-obj-L63"
    pyFile := "Objects/stringlib/find.h"
    pyFns := ["stringlib_contains_obj"]
    statement := "stringlib_contains_obj satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/find.h:63-70"
    status := .proven
    prop := ``c_Objects_stringlib_find_h_stringlib_contains_obj_L63_spec
    thm := some ``c_Objects_stringlib_find_h_stringlib_contains_obj_L63_thm },
  { id := "c-wp-Objects-stringlib-repr-h-stringlib-repr-L9"
    pyFile := "Objects/stringlib/repr.h"
    pyFns := ["stringlib_repr"]
    statement := "stringlib_repr satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/stringlib/repr.h:9-95"
    status := .proven
    prop := ``c_Objects_stringlib_repr_h_stringlib_repr_L9_spec
    thm := some ``c_Objects_stringlib_repr_h_stringlib_repr_L9_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-autonumber-state-error-L86"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["autonumber_state_error"]
    statement := "autonumber_state_error satisfies exact postconditions on 4 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:86-105"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_autonumber_state_error_L86_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-getattr-L149"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["getattr"]
    statement := "getattr satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:149-158"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_getattr_L149_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_getattr_L149_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-getitem-sequence-L162"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["getitem_sequence"]
    statement := "getitem_sequence satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/stringlib/unicode_format.h:162-165"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_getitem_sequence_L162_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-getitem-idx-L169"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["getitem_idx"]
    statement := "getitem_idx satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:169-178"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_getitem_idx_L169_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_getitem_idx_L169_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-getitem-str-L182"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["getitem_str"]
    statement := "getitem_str satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:182-191"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_getitem_str_L182_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_getitem_str_L182_thm },
  { id := "c-wp-Objects-stringlib-unicode-format-h-do-conversion-L766"
    pyFile := "Objects/stringlib/unicode_format.h"
    pyFns := ["do_conversion"]
    statement := "do_conversion satisfies exact postconditions on 5 branch path(s)"
    source := "Objects/stringlib/unicode_format.h:766-791"
    status := .proven
    prop := ``c_Objects_stringlib_unicode_format_h_do_conversion_L766_spec
    thm := some ``c_Objects_stringlib_unicode_format_h_do_conversion_L766_thm }
]

end PyLean.CWP.CWave31b
