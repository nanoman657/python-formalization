import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave6e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/genobject.c:1455-1459` (`coro_wrapper_iternext`). -/
def c_Objects_genobject_c_coro_wrapper_iternext_L1455_fn : CFunc :=
  { name := "coro_wrapper_iternext"
    pyFile := "Objects/genobject.c"
    lineStart := 1455
    lineEnd := 1459
    params := ["self"]
    body := (.seq (.assignLocal "cw" (.var "self")) (.ret (.call "gen_iternext" [(.field (.var "cw") "cw_coroutine")]))) }

def c_Objects_genobject_c_coro_wrapper_iternext_L1455_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_genobject_c_coro_wrapper_iternext_L1455_fn [(.ptr o_self)] h = (defaultCEnv "gen_iternext" [(h.fields o_self "cw_coroutine")] h).1

theorem c_Objects_genobject_c_coro_wrapper_iternext_L1455_thm : c_Objects_genobject_c_coro_wrapper_iternext_L1455_spec := by unfold c_Objects_genobject_c_coro_wrapper_iternext_L1455_spec c_Objects_genobject_c_coro_wrapper_iternext_L1455_fn; c_wp

/-- Mirror of `Objects/genobject.c:1462-1466` (`coro_wrapper_send`). -/
def c_Objects_genobject_c_coro_wrapper_send_L1462_fn : CFunc :=
  { name := "coro_wrapper_send"
    pyFile := "Objects/genobject.c"
    lineStart := 1462
    lineEnd := 1466
    params := ["self", "arg"]
    body := (.seq (.assignLocal "cw" (.var "self")) (.ret (.call "gen_send" [(.field (.var "cw") "cw_coroutine"), (.var "arg")]))) }

def c_Objects_genobject_c_coro_wrapper_send_L1462_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_arg : CVal),
    callCFuncRet c_Objects_genobject_c_coro_wrapper_send_L1462_fn [(.ptr o_self), a_arg] h = (defaultCEnv "gen_send" [(h.fields o_self "cw_coroutine"), a_arg] h).1

theorem c_Objects_genobject_c_coro_wrapper_send_L1462_thm : c_Objects_genobject_c_coro_wrapper_send_L1462_spec := by unfold c_Objects_genobject_c_coro_wrapper_send_L1462_spec c_Objects_genobject_c_coro_wrapper_send_L1462_fn; c_wp

/-- Mirror of `Objects/genobject.c:1469-1473` (`coro_wrapper_throw`). -/
def c_Objects_genobject_c_coro_wrapper_throw_L1469_fn : CFunc :=
  { name := "coro_wrapper_throw"
    pyFile := "Objects/genobject.c"
    lineStart := 1469
    lineEnd := 1473
    params := ["self", "args", "nargs"]
    body := (.seq (.assignLocal "cw" (.var "self")) (.ret (.call "gen_throw" [(.field (.var "cw") "cw_coroutine"), (.var "args"), (.var "nargs")]))) }

def c_Objects_genobject_c_coro_wrapper_throw_L1469_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_nargs : CVal),
    callCFuncRet c_Objects_genobject_c_coro_wrapper_throw_L1469_fn [(.ptr o_self), a_args, a_nargs] h = (defaultCEnv "gen_throw" [(h.fields o_self "cw_coroutine"), a_args, a_nargs] h).1

theorem c_Objects_genobject_c_coro_wrapper_throw_L1469_thm : c_Objects_genobject_c_coro_wrapper_throw_L1469_spec := by unfold c_Objects_genobject_c_coro_wrapper_throw_L1469_spec c_Objects_genobject_c_coro_wrapper_throw_L1469_fn; c_wp

/-- Mirror of `Objects/genobject.c:1476-1480` (`coro_wrapper_close`). -/
def c_Objects_genobject_c_coro_wrapper_close_L1476_fn : CFunc :=
  { name := "coro_wrapper_close"
    pyFile := "Objects/genobject.c"
    lineStart := 1476
    lineEnd := 1480
    params := ["self", "args"]
    body := (.seq (.assignLocal "cw" (.var "self")) (.ret (.call "gen_close" [(.field (.var "cw") "cw_coroutine"), (.var "args")]))) }

def c_Objects_genobject_c_coro_wrapper_close_L1476_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal),
    callCFuncRet c_Objects_genobject_c_coro_wrapper_close_L1476_fn [(.ptr o_self), a_args] h = (defaultCEnv "gen_close" [(h.fields o_self "cw_coroutine"), a_args] h).1

theorem c_Objects_genobject_c_coro_wrapper_close_L1476_thm : c_Objects_genobject_c_coro_wrapper_close_L1476_spec := by unfold c_Objects_genobject_c_coro_wrapper_close_L1476_spec c_Objects_genobject_c_coro_wrapper_close_L1476_fn; c_wp

/-- Mirror of `Objects/genobject.c:1660-1665` (`async_gen_repr`). -/
def c_Objects_genobject_c_async_gen_repr_L1660_fn : CFunc :=
  { name := "async_gen_repr"
    pyFile := "Objects/genobject.c"
    lineStart := 1660
    lineEnd := 1665
    params := ["self"]
    body := (.seq (.assignLocal "o" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<async_generator object %S at %p>"), (.field (.var "o") "ag_qualname"), (.var "o")]))) }

def c_Objects_genobject_c_async_gen_repr_L1660_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_genobject_c_async_gen_repr_L1660_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<async_generator object %S at %p>"), (h.fields o_self "ag_qualname"), (.ptr o_self)] h).1

theorem c_Objects_genobject_c_async_gen_repr_L1660_thm : c_Objects_genobject_c_async_gen_repr_L1660_spec := by unfold c_Objects_genobject_c_async_gen_repr_L1660_spec c_Objects_genobject_c_async_gen_repr_L1660_fn; c_wp

/-- Mirror of `Objects/genobject.c:1756-1759` (`ag_getframe`). -/
def c_Objects_genobject_c_ag_getframe_L1756_fn : CFunc :=
  { name := "ag_getframe"
    pyFile := "Objects/genobject.c"
    lineStart := 1756
    lineEnd := 1759
    params := ["ag", "_unused_ignored"]
    body := (.ret (.call "_gen_getframe" [(.var "ag"), (.str "ag_frame")])) }

def c_Objects_genobject_c_ag_getframe_L1756_spec : Prop :=
  ∀ (h : CHeap) (a_ag : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_ag_getframe_L1756_fn [a_ag, a__unused_ignored] h = (defaultCEnv "_gen_getframe" [a_ag, (.str "ag_frame")] h).1

theorem c_Objects_genobject_c_ag_getframe_L1756_thm : c_Objects_genobject_c_ag_getframe_L1756_spec := by unfold c_Objects_genobject_c_ag_getframe_L1756_spec c_Objects_genobject_c_ag_getframe_L1756_fn; c_wp

/-- Mirror of `Objects/genobject.c:1762-1765` (`ag_getcode`). -/
def c_Objects_genobject_c_ag_getcode_L1762_fn : CFunc :=
  { name := "ag_getcode"
    pyFile := "Objects/genobject.c"
    lineStart := 1762
    lineEnd := 1765
    params := ["gen", "_unused_ignored"]
    body := (.ret (.call "_gen_getcode" [(.var "gen"), (.str "ag_code")])) }

def c_Objects_genobject_c_ag_getcode_L1762_spec : Prop :=
  ∀ (h : CHeap) (a_gen : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_ag_getcode_L1762_fn [a_gen, a__unused_ignored] h = (defaultCEnv "_gen_getcode" [a_gen, (.str "ag_code")] h).1

theorem c_Objects_genobject_c_ag_getcode_L1762_thm : c_Objects_genobject_c_ag_getcode_L1762_spec := by unfold c_Objects_genobject_c_ag_getcode_L1762_spec c_Objects_genobject_c_ag_getcode_L1762_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:13-16` (`_PyPegen_dummy_name`). -/
def c_Parser_action_helpers_c__PyPegen_dummy_name_L13_fn : CFunc :=
  { name := "_PyPegen_dummy_name"
    pyFile := "Parser/action_helpers.c"
    lineStart := 13
    lineEnd := 16
    params := ["p"]
    body := (.ret (.unop .addr (.field (.field (.var "_PyRuntime") "parser") "dummy_name"))) }

def c_Parser_action_helpers_c__PyPegen_dummy_name_L13_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    callCFuncRet c_Parser_action_helpers_c__PyPegen_dummy_name_L13_fn [a_p] h = (evalUnOp .addr (match (match .null with | CVal.ptr o => h.fields o "parser" | v => CVal.opaque "field:parser" [v]) with | CVal.ptr o => h.fields o "dummy_name" | v => CVal.opaque "field:dummy_name" [v]))

theorem c_Parser_action_helpers_c__PyPegen_dummy_name_L13_thm : c_Parser_action_helpers_c__PyPegen_dummy_name_L13_spec := by unfold c_Parser_action_helpers_c__PyPegen_dummy_name_L13_spec c_Parser_action_helpers_c__PyPegen_dummy_name_L13_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:20-29` (`_PyPegen_singleton_seq`). -/
def c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_fn : CFunc :=
  { name := "_PyPegen_singleton_seq"
    pyFile := "Parser/action_helpers.c"
    lineStart := 20
    lineEnd := 29
    params := ["p", "a"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "a") (.int 0))])) (.seq (.callAssign "seq" "_Py_asdl_generic_seq_new" [(.int 1), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "seq")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.var "a")) (.ret (.var "seq")))))) }

def c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_a : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_asdl_generic_seq_new" [(.int 1), (h.fields o_p "arena")] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_fn [(.ptr o_p), a_a] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_asdl_generic_seq_new" [(.int 1), (h.fields o_p "arena")] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_fn [(.ptr o_p), a_a] h = (defaultCEnv "_Py_asdl_generic_seq_new" [(.int 1), (h.fields o_p "arena")] h).1))

theorem c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_thm : c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_spec := by unfold c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_spec c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:198-208` (`_PyPegen_cmpop_expr_pair`). -/
def c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_fn : CFunc :=
  { name := "_PyPegen_cmpop_expr_pair"
    pyFile := "Parser/action_helpers.c"
    lineStart := 198
    lineEnd := 208
    params := ["p", "cmpop", "expr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "expr") (.int 0))])) (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_CmpopExprPair" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "cmpop" (.var "cmpop")) (.seq (.assignField (.var "a") "expr" (.var "expr")) (.ret (.var "a"))))))) }

def c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_cmpop : CVal) (a_expr : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_CmpopExprPair" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_fn [(.ptr o_p), a_cmpop, a_expr] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_CmpopExprPair" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_fn [(.ptr o_p), a_cmpop, a_expr] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_CmpopExprPair" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_thm : c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_spec := by unfold c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_spec c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:352-361` (`_PyPegen_key_value_pair`). -/
def c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_fn : CFunc :=
  { name := "_PyPegen_key_value_pair"
    pyFile := "Parser/action_helpers.c"
    lineStart := 352
    lineEnd := 361
    params := ["p", "key", "value"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_KeyValuePair" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "key" (.var "key")) (.seq (.assignField (.var "a") "value" (.var "value")) (.ret (.var "a")))))) }

def c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_key : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeyValuePair" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_fn [(.ptr o_p), a_key, a_value] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeyValuePair" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_fn [(.ptr o_p), a_key, a_value] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeyValuePair" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_thm : c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_spec := by unfold c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_spec c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:397-406` (`_PyPegen_key_pattern_pair`). -/
def c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_fn : CFunc :=
  { name := "_PyPegen_key_pattern_pair"
    pyFile := "Parser/action_helpers.c"
    lineStart := 397
    lineEnd := 406
    params := ["p", "key", "pattern"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_KeyPatternPair" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "key" (.var "key")) (.seq (.assignField (.var "a") "pattern" (.var "pattern")) (.ret (.var "a")))))) }

def c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_key : CVal) (a_pattern : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeyPatternPair" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_fn [(.ptr o_p), a_key, a_pattern] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeyPatternPair" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_fn [(.ptr o_p), a_key, a_pattern] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeyPatternPair" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_thm : c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_spec := by unfold c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_spec c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:458-467` (`_PyPegen_slash_with_default`). -/
def c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_fn : CFunc :=
  { name := "_PyPegen_slash_with_default"
    pyFile := "Parser/action_helpers.c"
    lineStart := 458
    lineEnd := 467
    params := ["p", "plain_names", "names_with_defaults"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_SlashWithDefault" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "plain_names" (.var "plain_names")) (.seq (.assignField (.var "a") "names_with_defaults" (.var "names_with_defaults")) (.ret (.var "a")))))) }

def c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_plain_names : CVal) (a_names_with_defaults : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_SlashWithDefault" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_fn [(.ptr o_p), a_plain_names, a_names_with_defaults] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_SlashWithDefault" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_fn [(.ptr o_p), a_plain_names, a_names_with_defaults] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_SlashWithDefault" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_thm : c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_spec := by unfold c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_spec c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:727-735` (`_PyPegen_augoperator`). -/
def c_Parser_action_helpers_c__PyPegen_augoperator_L727_fn : CFunc :=
  { name := "_PyPegen_augoperator"
    pyFile := "Parser/action_helpers.c"
    lineStart := 727
    lineEnd := 735
    params := ["p", "kind"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_AugOperator" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "kind" (.var "kind")) (.ret (.var "a"))))) }

def c_Parser_action_helpers_c__PyPegen_augoperator_L727_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_kind : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_AugOperator" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_augoperator_L727_fn [(.ptr o_p), a_kind] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_AugOperator" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_augoperator_L727_fn [(.ptr o_p), a_kind] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_AugOperator" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_augoperator_L727_thm : c_Parser_action_helpers_c__PyPegen_augoperator_L727_spec := by unfold c_Parser_action_helpers_c__PyPegen_augoperator_L727_spec c_Parser_action_helpers_c__PyPegen_augoperator_L727_fn; c_wp

/-- Mirror of `Parser/action_helpers.c:781-790` (`_PyPegen_keyword_or_starred`). -/
def c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_fn : CFunc :=
  { name := "_PyPegen_keyword_or_starred"
    pyFile := "Parser/action_helpers.c"
    lineStart := 781
    lineEnd := 790
    params := ["p", "element", "is_keyword"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_KeywordOrStarred" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "element" (.var "element")) (.seq (.assignField (.var "a") "is_keyword" (.var "is_keyword")) (.ret (.var "a")))))) }

def c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_element : CVal) (a_is_keyword : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeywordOrStarred" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_fn [(.ptr o_p), a_element, a_is_keyword] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeywordOrStarred" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_fn [(.ptr o_p), a_element, a_is_keyword] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (.opaque "sizeof_KeywordOrStarred" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_thm : c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_spec := by unfold c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_spec c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:32-41` (`OutputBuffer_InitAndGrow`). -/
def c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_fn : CFunc :=
  { name := "OutputBuffer_InitAndGrow"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 32
    lineEnd := 41
    params := ["buffer", "max_length", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_InitAndGrow" [(.var "buffer"), (.var "max_length"), (.var "next_out")]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated")))) }

def c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_max_length : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_fn [a_buffer, a_max_length, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_InitAndGrow" [a_buffer, a_max_length, a_next_out] h).1

theorem c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_thm : c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_spec := by unfold c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_spec c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:46-55` (`OutputBuffer_Grow`). -/
def c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_fn : CFunc :=
  { name := "OutputBuffer_Grow"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 46
    lineEnd := 55
    params := ["buffer", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_Grow" [(.var "buffer"), (.var "next_out"), (.unop .deref (.var "avail_out"))]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated")))) }

def c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_fn [a_buffer, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Grow" [a_buffer, a_next_out, (evalUnOp .deref a_avail_out)] h).1

theorem c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_thm : c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_spec := by unfold c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_spec c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:58-61` (`OutputBuffer_GetDataSize`). -/
def c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_fn : CFunc :=
  { name := "OutputBuffer_GetDataSize"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 58
    lineEnd := 61
    params := ["buffer", "avail_out"]
    body := (.ret (.call "_BlocksOutputBuffer_GetDataSize" [(.var "buffer"), (.var "avail_out")])) }

def c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_fn [a_buffer, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_GetDataSize" [a_buffer, a_avail_out] h).1

theorem c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_thm : c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_spec := by unfold c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_spec c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:1321-1332` (`Decompressor_unused_data_get`). -/
def c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_fn : CFunc :=
  { name := "Decompressor_unused_data_get"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1321
    lineEnd := 1332
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "eof")) (.ret (.call "Py_GetConstant" [(.int 8)])) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "_Py_NewRef" [(.field (.var "self") "unused_data")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))))) }

def c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((evalUnOp .not (h.fields o_op "eof"))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "Py_GetConstant" [(.int 8)] h).1)) ∧
    (((evalUnOp .not (h.fields o_op "eof"))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2.fields o_op "unused_data")] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2).1))

theorem c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_thm : c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_spec := by unfold c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_spec c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:1385-1389` (`_lzma_is_check_supported_impl`). -/
def c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_fn : CFunc :=
  { name := "_lzma_is_check_supported_impl"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1385
    lineEnd := 1389
    params := ["module", "check_id"]
    body := (.ret (.call "PyBool_FromLong" [(.call "lzma_check_is_supported" [(.var "check_id")])])) }

def c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_check_id : CVal),
    callCFuncRet c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_fn [a_module, a_check_id] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "lzma_check_is_supported" [a_check_id] h).1] (defaultCEnv "lzma_check_is_supported" [a_check_id] h).2).1

theorem c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_thm : c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_spec := by unfold c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_spec c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:1498-1501` (`module_add_int_constant`). -/
def c_Modules__lzmamodule_c_module_add_int_constant_L1498_fn : CFunc :=
  { name := "module_add_int_constant"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1498
    lineEnd := 1501
    params := ["m", "name", "value"]
    body := (.ret (.call "PyModule_Add" [(.var "m"), (.var "name"), (.call "PyLong_FromLongLong" [(.var "value")])])) }

def c_Modules__lzmamodule_c_module_add_int_constant_L1498_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_name : CVal) (a_value : CVal),
    callCFuncRet c_Modules__lzmamodule_c_module_add_int_constant_L1498_fn [a_m, a_name, a_value] h = (defaultCEnv "PyModule_Add" [a_m, a_name, (defaultCEnv "PyLong_FromLongLong" [a_value] h).1] (defaultCEnv "PyLong_FromLongLong" [a_value] h).2).1

theorem c_Modules__lzmamodule_c_module_add_int_constant_L1498_thm : c_Modules__lzmamodule_c_module_add_int_constant_L1498_spec := by unfold c_Modules__lzmamodule_c_module_add_int_constant_L1498_spec c_Modules__lzmamodule_c_module_add_int_constant_L1498_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:1628-1631` (`lzma_free`). -/
def c_Modules__lzmamodule_c_lzma_free_L1628_fn : CFunc :=
  { name := "lzma_free"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1628
    lineEnd := 1631
    params := ["module"]
    body := (.exprStmt (.call "lzma_clear" [(.var "module")])) }

def c_Modules__lzmamodule_c_lzma_free_L1628_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__lzmamodule_c_lzma_free_L1628_fn [a_module] h).fields = ((defaultCEnv "lzma_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__lzmamodule_c_lzma_free_L1628_fn [a_module] h).exc = ((defaultCEnv "lzma_clear" [a_module] h).2).exc

theorem c_Modules__lzmamodule_c_lzma_free_L1628_thm : c_Modules__lzmamodule_c_lzma_free_L1628_spec := by unfold c_Modules__lzmamodule_c_lzma_free_L1628_spec c_Modules__lzmamodule_c_lzma_free_L1628_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:174-184` (`get_thread_state`). -/
def c_Modules_faulthandler_c_get_thread_state_L174_fn : CFunc :=
  { name := "get_thread_state"
    pyFile := "Modules/faulthandler.c"
    lineStart := 174
    lineEnd := 184
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "unable to get the current thread state")])) (.ret (.int 0))) .nop) (.ret (.var "tstate")))) }

def c_Modules_faulthandler_c_get_thread_state_L174_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_get_thread_state_L174_fn [] h).exc.isSome = true ∧ callCFuncRet c_Modules_faulthandler_c_get_thread_state_L174_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_get_thread_state_L174_fn [] h = (defaultCEnv "_PyThreadState_GET" [] h).1))

theorem c_Modules_faulthandler_c_get_thread_state_L174_thm : c_Modules_faulthandler_c_get_thread_state_L174_spec := by unfold c_Modules_faulthandler_c_get_thread_state_L174_spec c_Modules_faulthandler_c_get_thread_state_L174_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:311-327` (`faulthandler_dump_c_stack_py_impl`). -/
def c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_fn : CFunc :=
  { name := "faulthandler_dump_c_stack_py_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 311
    lineEnd := 327
    params := ["module", "file"]
    body := (.seq (.callAssign "fd" "faulthandler_get_fileno" [(.unop .addr (.var "file"))]) (.seq (.ifElse (.binop .lt (.var "fd") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_DumpStack" [(.var "fd")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "file")])) (.seq (.ifElse (.call "PyErr_CheckSignals" []) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_file : CVal),
    (((evalBinOp .lt (defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_fn [a_module, a_file] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_CheckSignals" [] (defaultCEnv "Py_XDECREF" [a_file] (defaultCEnv "_Py_DumpStack" [(defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).1] (defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_fn [a_module, a_file] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_CheckSignals" [] (defaultCEnv "Py_XDECREF" [a_file] (defaultCEnv "_Py_DumpStack" [(defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).1] (defaultCEnv "faulthandler_get_fileno" [(evalUnOp .addr a_file)] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_fn [a_module, a_file] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_thm : c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_spec := by unfold c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_spec c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:343-362` (`deduce_all_threads`). -/
def c_Modules_faulthandler_c_deduce_all_threads_L343_fn : CFunc :=
  { name := "deduce_all_threads"
    pyFile := "Modules/faulthandler.c"
    lineStart := 343
    lineEnd := 362
    params := []
    body := (.ret (.field (.field (.field (.var "_PyRuntime") "faulthandler") "fatal_error") "all_threads")) }

def c_Modules_faulthandler_c_deduce_all_threads_L343_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_faulthandler_c_deduce_all_threads_L343_fn [] h = (match (match (match .null with | CVal.ptr o => h.fields o "faulthandler" | v => CVal.opaque "field:faulthandler" [v]) with | CVal.ptr o => h.fields o "fatal_error" | v => CVal.opaque "field:fatal_error" [v]) with | CVal.ptr o => h.fields o "all_threads" | v => CVal.opaque "field:all_threads" [v])

theorem c_Modules_faulthandler_c_deduce_all_threads_L343_thm : c_Modules_faulthandler_c_deduce_all_threads_L343_spec := by unfold c_Modules_faulthandler_c_deduce_all_threads_L343_spec c_Modules_faulthandler_c_deduce_all_threads_L343_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:686-690` (`faulthandler_is_enabled_impl`). -/
def c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_fn : CFunc :=
  { name := "faulthandler_is_enabled_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 686
    lineEnd := 690
    params := ["module"]
    body := (.ret (.field (.field (.field (.var "_PyRuntime") "faulthandler") "fatal_error") "enabled")) }

def c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_fn [a_module] h = (match (match (match .null with | CVal.ptr o => h.fields o "faulthandler" | v => CVal.opaque "field:faulthandler" [v]) with | CVal.ptr o => h.fields o "fatal_error" | v => CVal.opaque "field:fatal_error" [v]) with | CVal.ptr o => h.fields o "enabled" | v => CVal.opaque "field:enabled" [v])

theorem c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_thm : c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_spec := by unfold c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_spec c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:758-783` (`format_timeout`). -/
def c_Modules_faulthandler_c_format_timeout_L758_fn : CFunc :=
  { name := "format_timeout"
    pyFile := "Modules/faulthandler.c"
    lineStart := 758
    lineEnd := 783
    params := ["us"]
    body := (.seq (.assignLocal "sec" (.binop .div (.var "us") (.binop .mul (.int 1000) (.int 1000)))) (.seq (.assignLocal "us" (.binop .mod (.var "us") (.binop .mul (.int 1000) (.int 1000)))) (.seq (.assignLocal "min" (.binop .div (.var "sec") (.int 60))) (.seq (.assignLocal "sec" (.binop .mod (.var "sec") (.int 60))) (.seq (.assignLocal "hour" (.binop .div (.var "min") (.int 60))) (.seq (.assignLocal "min" (.binop .mod (.var "min") (.int 60))) (.seq (.ifElse (.binop .ne (.var "us") (.int 0)) (.exprStmt (.call "PyOS_snprintf" [(.var "buffer"), (.opaque "sizeof_" []), (.str "Timeout (%lu:%02lu:%02lu.%06u)!\\n"), (.var "hour"), (.var "min"), (.var "sec"), (.var "us")])) (.exprStmt (.call "PyOS_snprintf" [(.var "buffer"), (.opaque "sizeof_" []), (.str "Timeout (%lu:%02lu:%02lu)!\\n"), (.var "hour"), (.var "min"), (.var "sec")]))) (.ret (.call "_PyMem_Strdup" [(.var "buffer")]))))))))) }

def c_Modules_faulthandler_c_format_timeout_L758_spec : Prop :=
  ∀ (h : CHeap) (a_us : CVal),
    (((evalBinOp .ne (evalBinOp .mod a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_format_timeout_L758_fn [a_us] h = (defaultCEnv "_PyMem_Strdup" [.null] (defaultCEnv "PyOS_snprintf" [.null, (.opaque "sizeof_" []), (.str "Timeout (%lu:%02lu:%02lu.%06u)!\\n"), (evalBinOp .div (evalBinOp .div (evalBinOp .div a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 60)) (.int 60)), (evalBinOp .mod (evalBinOp .div (evalBinOp .div a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 60)) (.int 60)), (evalBinOp .mod (evalBinOp .div a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 60)), (evalBinOp .mod a_us (evalBinOp .mul (.int 1000) (.int 1000)))] h).2).1)) ∧
    (((evalBinOp .ne (evalBinOp .mod a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 0))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_format_timeout_L758_fn [a_us] h = (defaultCEnv "_PyMem_Strdup" [.null] (defaultCEnv "PyOS_snprintf" [.null, (.opaque "sizeof_" []), (.str "Timeout (%lu:%02lu:%02lu)!\\n"), (evalBinOp .div (evalBinOp .div (evalBinOp .div a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 60)) (.int 60)), (evalBinOp .mod (evalBinOp .div (evalBinOp .div a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 60)) (.int 60)), (evalBinOp .mod (evalBinOp .div a_us (evalBinOp .mul (.int 1000) (.int 1000))) (.int 60))] h).2).1))

theorem c_Modules_faulthandler_c_format_timeout_L758_thm : c_Modules_faulthandler_c_format_timeout_L758_spec := by unfold c_Modules_faulthandler_c_format_timeout_L758_spec c_Modules_faulthandler_c_format_timeout_L758_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:907-912` (`faulthandler_cancel_dump_traceback_later_py_impl`). -/
def c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_fn : CFunc :=
  { name := "faulthandler_cancel_dump_traceback_later_py_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 907
    lineEnd := 912
    params := ["module"]
    body := (.seq (.exprStmt (.call "cancel_dump_traceback_later" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_thm : c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_spec := by unfold c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_spec c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:64-67` (`OutputBuffer_Finish`). -/
def c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_fn : CFunc :=
  { name := "OutputBuffer_Finish"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 64
    lineEnd := 67
    params := ["buffer", "avail_out"]
    body := (.ret (.call "_BlocksOutputBuffer_Finish" [(.var "buffer"), (.var "avail_out")])) }

def c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_fn [a_buffer, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Finish" [a_buffer, a_avail_out] h).1

theorem c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_thm : c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_spec := by unfold c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_spec c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:70-73` (`OutputBuffer_OnError`). -/
def c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_fn : CFunc :=
  { name := "OutputBuffer_OnError"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 70
    lineEnd := 73
    params := ["buffer"]
    body := (.exprStmt (.call "_BlocksOutputBuffer_OnError" [(.var "buffer")])) }

def c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal),
    (callCFuncHeap c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_fn [a_buffer] h).fields = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).fields ∧
    (callCFuncHeap c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_fn [a_buffer] h).exc = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).exc

theorem c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_thm : c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_spec := by unfold c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_spec c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:85-90` (`get_lzma_state`). -/
def c_Modules__lzmamodule_c_get_lzma_state_L85_fn : CFunc :=
  { name := "get_lzma_state"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 85
    lineEnd := 90
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules__lzmamodule_c_get_lzma_state_L85_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__lzmamodule_c_get_lzma_state_L85_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules__lzmamodule_c_get_lzma_state_L85_thm : c_Modules__lzmamodule_c_get_lzma_state_L85_spec := by unfold c_Modules__lzmamodule_c_get_lzma_state_L85_spec c_Modules__lzmamodule_c_get_lzma_state_L85_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:169-177` (`PyLzma_Malloc`). -/
def c_Modules__lzmamodule_c_PyLzma_Malloc_L169_fn : CFunc :=
  { name := "PyLzma_Malloc"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 169
    lineEnd := 177
    params := ["opaque", "items", "size"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "size") (.int 0)) (.binop .gt (.var "items") (.binop .div (.int 9223372036854775807) (.var "size")))) (.ret (.int 0)) .nop) (.ret (.call "PyMem_RawMalloc" [(.binop .mul (.var "items") (.var "size"))]))) }

def c_Modules__lzmamodule_c_PyLzma_Malloc_L169_spec : Prop :=
  ∀ (h : CHeap) (a_opaque : CVal) (a_items : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .ne a_size (.int 0)) (evalBinOp .gt a_items (evalBinOp .div (.int 9223372036854775807) a_size)))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_PyLzma_Malloc_L169_fn [a_opaque, a_items, a_size] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne a_size (.int 0)) (evalBinOp .gt a_items (evalBinOp .div (.int 9223372036854775807) a_size)))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_PyLzma_Malloc_L169_fn [a_opaque, a_items, a_size] h = (defaultCEnv "PyMem_RawMalloc" [(evalBinOp .mul a_items a_size)] h).1))

theorem c_Modules__lzmamodule_c_PyLzma_Malloc_L169_thm : c_Modules__lzmamodule_c_PyLzma_Malloc_L169_spec := by unfold c_Modules__lzmamodule_c_PyLzma_Malloc_L169_spec c_Modules__lzmamodule_c_PyLzma_Malloc_L169_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:180-183` (`PyLzma_Free`). -/
def c_Modules__lzmamodule_c_PyLzma_Free_L180_fn : CFunc :=
  { name := "PyLzma_Free"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 180
    lineEnd := 183
    params := ["opaque", "ptr"]
    body := (.exprStmt (.call "PyMem_RawFree" [(.var "ptr")])) }

def c_Modules__lzmamodule_c_PyLzma_Free_L180_spec : Prop :=
  ∀ (h : CHeap) (a_opaque : CVal) (a_ptr : CVal),
    (callCFuncHeap c_Modules__lzmamodule_c_PyLzma_Free_L180_fn [a_opaque, a_ptr] h).fields = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).fields ∧
    (callCFuncHeap c_Modules__lzmamodule_c_PyLzma_Free_L180_fn [a_opaque, a_ptr] h).exc = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).exc

theorem c_Modules__lzmamodule_c_PyLzma_Free_L180_thm : c_Modules__lzmamodule_c_PyLzma_Free_L180_spec := by unfold c_Modules__lzmamodule_c_PyLzma_Free_L180_spec c_Modules__lzmamodule_c_PyLzma_Free_L180_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:313-333` (`parse_filter_spec_bcj`). -/
def c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn : CFunc :=
  { name := "parse_filter_spec_bcj"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 313
    lineEnd := 333
    params := ["state", "spec"]
    body := (.seq (.assignLocal "optnames" (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)])) (.seq (.assignLocal "start_offset" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.field (.var "state") "empty_tuple"), (.var "spec"), (.str "|OO&"), (.var "optnames"), (.unop .addr (.var "id")), (.var "_PyLong_UInt32_Converter"), (.unop .addr (.var "start_offset"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Invalid filter specifier for BCJ filter")])) (.ret (.int 0))) .nop) (.seq (.callAssign "options" "PyMem_Calloc" [(.int 1), (.opaque "sizeof_" [])]) (.seq (.ifElse (.binop .eq (.var "options") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignField (.var "options") "start_offset" (.var "start_offset")) (.ret (.var "options")))))))) }

def c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_spec : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (.str "|OO&"), (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)]), (evalUnOp .addr .null), .null, (evalUnOp .addr (.int 0))] h).1)).truthy = true → ((callCFuncHeap c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn [(.ptr o_state), a_spec] h).exc.isSome = true ∧ callCFuncRet c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn [(.ptr o_state), a_spec] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (.str "|OO&"), (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)]), (evalUnOp .addr .null), .null, (evalUnOp .addr (.int 0))] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_" [])] (defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (.str "|OO&"), (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)]), (evalUnOp .addr .null), .null, (evalUnOp .addr (.int 0))] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn [(.ptr o_state), a_spec] h = .null)) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (.str "|OO&"), (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)]), (evalUnOp .addr .null), .null, (evalUnOp .addr (.int 0))] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_" [])] (defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (.str "|OO&"), (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)]), (evalUnOp .addr .null), .null, (evalUnOp .addr (.int 0))] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn [(.ptr o_state), a_spec] h = (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_" [])] (defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (.str "|OO&"), (.opaque "init_list" [(.str "id"), (.str "start_offset"), (.int 0)]), (evalUnOp .addr .null), .null, (evalUnOp .addr (.int 0))] h).2).1))

theorem c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_thm : c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_spec := by unfold c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_spec c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:432-447` (`spec_add_field`). -/
def c_Modules__lzmamodule_c_spec_add_field_L432_fn : CFunc :=
  { name := "spec_add_field"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 432
    lineEnd := 447
    params := ["spec", "key", "value"]
    body := (.seq (.callAssign "value_object" "PyLong_FromUnsignedLongLong" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "value_object") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "key_object" "PyUnicode_InternFromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_object") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value_object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "status" "PyDict_SetItem" [(.var "spec"), (.var "key_object"), (.var "value_object")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key_object")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value_object")])) (.ret (.var "status"))))))))) }

def c_Modules__lzmamodule_c_spec_add_field_L432_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal) (a_key : CVal) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_spec_add_field_L432_fn [a_spec, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_InternFromString" [a_key] (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_spec_add_field_L432_fn [a_spec, a_key, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_InternFromString" [a_key] (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_spec_add_field_L432_fn [a_spec, a_key, a_value] h = (defaultCEnv "PyDict_SetItem" [a_spec, (defaultCEnv "PyUnicode_InternFromString" [a_key] (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).2).1, (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).1] (defaultCEnv "PyUnicode_InternFromString" [a_key] (defaultCEnv "PyLong_FromUnsignedLongLong" [a_value] h).2).2).1))

theorem c_Modules__lzmamodule_c_spec_add_field_L432_thm : c_Modules__lzmamodule_c_spec_add_field_L432_spec := by unfold c_Modules__lzmamodule_c_spec_add_field_L432_spec c_Modules__lzmamodule_c_spec_add_field_L432_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-genobject-c-coro-wrapper-iternext-L1455"
    pyFile := "Objects/genobject.c"
    pyFns := ["coro_wrapper_iternext"]
    statement := "coro_wrapper_iternext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1455-1459"
    status := .proven
    prop := ``c_Objects_genobject_c_coro_wrapper_iternext_L1455_spec
    thm := some ``c_Objects_genobject_c_coro_wrapper_iternext_L1455_thm },
  { id := "c-wp-Objects-genobject-c-coro-wrapper-send-L1462"
    pyFile := "Objects/genobject.c"
    pyFns := ["coro_wrapper_send"]
    statement := "coro_wrapper_send satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1462-1466"
    status := .proven
    prop := ``c_Objects_genobject_c_coro_wrapper_send_L1462_spec
    thm := some ``c_Objects_genobject_c_coro_wrapper_send_L1462_thm },
  { id := "c-wp-Objects-genobject-c-coro-wrapper-throw-L1469"
    pyFile := "Objects/genobject.c"
    pyFns := ["coro_wrapper_throw"]
    statement := "coro_wrapper_throw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1469-1473"
    status := .proven
    prop := ``c_Objects_genobject_c_coro_wrapper_throw_L1469_spec
    thm := some ``c_Objects_genobject_c_coro_wrapper_throw_L1469_thm },
  { id := "c-wp-Objects-genobject-c-coro-wrapper-close-L1476"
    pyFile := "Objects/genobject.c"
    pyFns := ["coro_wrapper_close"]
    statement := "coro_wrapper_close satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1476-1480"
    status := .proven
    prop := ``c_Objects_genobject_c_coro_wrapper_close_L1476_spec
    thm := some ``c_Objects_genobject_c_coro_wrapper_close_L1476_thm },
  { id := "c-wp-Objects-genobject-c-async-gen-repr-L1660"
    pyFile := "Objects/genobject.c"
    pyFns := ["async_gen_repr"]
    statement := "async_gen_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1660-1665"
    status := .proven
    prop := ``c_Objects_genobject_c_async_gen_repr_L1660_spec
    thm := some ``c_Objects_genobject_c_async_gen_repr_L1660_thm },
  { id := "c-wp-Objects-genobject-c-ag-getframe-L1756"
    pyFile := "Objects/genobject.c"
    pyFns := ["ag_getframe"]
    statement := "ag_getframe satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1756-1759"
    status := .proven
    prop := ``c_Objects_genobject_c_ag_getframe_L1756_spec
    thm := some ``c_Objects_genobject_c_ag_getframe_L1756_thm },
  { id := "c-wp-Objects-genobject-c-ag-getcode-L1762"
    pyFile := "Objects/genobject.c"
    pyFns := ["ag_getcode"]
    statement := "ag_getcode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1762-1765"
    status := .proven
    prop := ``c_Objects_genobject_c_ag_getcode_L1762_spec
    thm := some ``c_Objects_genobject_c_ag_getcode_L1762_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-dummy-name-L13"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_dummy_name"]
    statement := "_PyPegen_dummy_name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/action_helpers.c:13-16"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_dummy_name_L13_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_dummy_name_L13_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-singleton-seq-L20"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_singleton_seq"]
    statement := "_PyPegen_singleton_seq satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:20-29"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_singleton_seq_L20_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-cmpop-expr-pair-L198"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_cmpop_expr_pair"]
    statement := "_PyPegen_cmpop_expr_pair satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:198-208"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_cmpop_expr_pair_L198_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-key-value-pair-L352"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_key_value_pair"]
    statement := "_PyPegen_key_value_pair satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:352-361"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_key_value_pair_L352_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-key-pattern-pair-L397"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_key_pattern_pair"]
    statement := "_PyPegen_key_pattern_pair satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:397-406"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_key_pattern_pair_L397_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-slash-with-default-L458"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_slash_with_default"]
    statement := "_PyPegen_slash_with_default satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:458-467"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_slash_with_default_L458_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-augoperator-L727"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_augoperator"]
    statement := "_PyPegen_augoperator satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:727-735"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_augoperator_L727_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_augoperator_L727_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-keyword-or-starred-L781"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_keyword_or_starred"]
    statement := "_PyPegen_keyword_or_starred satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:781-790"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_keyword_or_starred_L781_thm },
  { id := "c-wp-Modules-lzmamodule-c-OutputBuffer-InitAndGrow-L32"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["OutputBuffer_InitAndGrow"]
    statement := "OutputBuffer_InitAndGrow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:32-41"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_spec
    thm := some ``c_Modules__lzmamodule_c_OutputBuffer_InitAndGrow_L32_thm },
  { id := "c-wp-Modules-lzmamodule-c-OutputBuffer-Grow-L46"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["OutputBuffer_Grow"]
    statement := "OutputBuffer_Grow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:46-55"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_spec
    thm := some ``c_Modules__lzmamodule_c_OutputBuffer_Grow_L46_thm },
  { id := "c-wp-Modules-lzmamodule-c-OutputBuffer-GetDataSize-L58"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["OutputBuffer_GetDataSize"]
    statement := "OutputBuffer_GetDataSize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:58-61"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_spec
    thm := some ``c_Modules__lzmamodule_c_OutputBuffer_GetDataSize_L58_thm },
  { id := "c-wp-Modules-lzmamodule-c-Decompressor-unused-data-get-L1321"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["Decompressor_unused_data_get"]
    statement := "Decompressor_unused_data_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_lzmamodule.c:1321-1332"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_spec
    thm := some ``c_Modules__lzmamodule_c_Decompressor_unused_data_get_L1321_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-is-check-supported-impl-L1385"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["_lzma_is_check_supported_impl"]
    statement := "_lzma_is_check_supported_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:1385-1389"
    status := .proven
    prop := ``c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_spec
    thm := some ``c_Modules__lzmamodule_c__lzma_is_check_supported_impl_L1385_thm },
  { id := "c-wp-Modules-lzmamodule-c-module-add-int-constant-L1498"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["module_add_int_constant"]
    statement := "module_add_int_constant satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:1498-1501"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_module_add_int_constant_L1498_spec
    thm := some ``c_Modules__lzmamodule_c_module_add_int_constant_L1498_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-free-L1628"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["lzma_free"]
    statement := "lzma_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_lzmamodule.c:1628-1631"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_lzma_free_L1628_spec
    thm := some ``c_Modules__lzmamodule_c_lzma_free_L1628_thm },
  { id := "c-wp-Modules-faulthandler-c-get-thread-state-L174"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["get_thread_state"]
    statement := "get_thread_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:174-184"
    status := .proven
    prop := ``c_Modules_faulthandler_c_get_thread_state_L174_spec
    thm := some ``c_Modules_faulthandler_c_get_thread_state_L174_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-dump-c-stack-py-impl-L311"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_dump_c_stack_py_impl"]
    statement := "faulthandler_dump_c_stack_py_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:311-327"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_dump_c_stack_py_impl_L311_thm },
  { id := "c-wp-Modules-faulthandler-c-deduce-all-threads-L343"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["deduce_all_threads"]
    statement := "deduce_all_threads satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/faulthandler.c:343-362"
    status := .proven
    prop := ``c_Modules_faulthandler_c_deduce_all_threads_L343_spec
    thm := some ``c_Modules_faulthandler_c_deduce_all_threads_L343_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-is-enabled-impl-L686"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_is_enabled_impl"]
    statement := "faulthandler_is_enabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/faulthandler.c:686-690"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_is_enabled_impl_L686_thm },
  { id := "c-wp-Modules-faulthandler-c-format-timeout-L758"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["format_timeout"]
    statement := "format_timeout satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:758-783"
    status := .proven
    prop := ``c_Modules_faulthandler_c_format_timeout_L758_spec
    thm := some ``c_Modules_faulthandler_c_format_timeout_L758_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-cancel-dump-traceback-later-py-impl-L907"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_cancel_dump_traceback_later_py_impl"]
    statement := "faulthandler_cancel_dump_traceback_later_py_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/faulthandler.c:907-912"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_cancel_dump_traceback_later_py_impl_L907_thm },
  { id := "c-wp-Modules-lzmamodule-c-OutputBuffer-Finish-L64"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["OutputBuffer_Finish"]
    statement := "OutputBuffer_Finish satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:64-67"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_spec
    thm := some ``c_Modules__lzmamodule_c_OutputBuffer_Finish_L64_thm },
  { id := "c-wp-Modules-lzmamodule-c-OutputBuffer-OnError-L70"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["OutputBuffer_OnError"]
    statement := "OutputBuffer_OnError satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_lzmamodule.c:70-73"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_spec
    thm := some ``c_Modules__lzmamodule_c_OutputBuffer_OnError_L70_thm },
  { id := "c-wp-Modules-lzmamodule-c-get-lzma-state-L85"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["get_lzma_state"]
    statement := "get_lzma_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_lzmamodule.c:85-90"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_get_lzma_state_L85_spec
    thm := some ``c_Modules__lzmamodule_c_get_lzma_state_L85_thm },
  { id := "c-wp-Modules-lzmamodule-c-PyLzma-Malloc-L169"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["PyLzma_Malloc"]
    statement := "PyLzma_Malloc satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_lzmamodule.c:169-177"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_PyLzma_Malloc_L169_spec
    thm := some ``c_Modules__lzmamodule_c_PyLzma_Malloc_L169_thm },
  { id := "c-wp-Modules-lzmamodule-c-PyLzma-Free-L180"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["PyLzma_Free"]
    statement := "PyLzma_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_lzmamodule.c:180-183"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_PyLzma_Free_L180_spec
    thm := some ``c_Modules__lzmamodule_c_PyLzma_Free_L180_thm },
  { id := "c-wp-Modules-lzmamodule-c-parse-filter-spec-bcj-L313"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["parse_filter_spec_bcj"]
    statement := "parse_filter_spec_bcj satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_lzmamodule.c:313-333"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_spec
    thm := some ``c_Modules__lzmamodule_c_parse_filter_spec_bcj_L313_thm },
  { id := "c-wp-Modules-lzmamodule-c-spec-add-field-L432"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["spec_add_field"]
    statement := "spec_add_field satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_lzmamodule.c:432-447"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_spec_add_field_L432_spec
    thm := some ``c_Modules__lzmamodule_c_spec_add_field_L432_thm }
]

end PyLean.CWP.CWave6e
