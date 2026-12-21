import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_abc.c:204-216` (`_destroy`). -/
def c_Modules__abc_c__destroy_L204_fn : CFunc :=
  { name := "_destroy"
    pyFile := "Modules/_abc.c"
    lineStart := 204
    lineEnd := 216
    params := ["setweakref", "objweakref"]
    body := (.seq (.callAssign "set" "_PyWeakref_GET_REF" [(.var "setweakref")]) (.seq (.ifElse (.binop .eq (.var "set") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Discard" [(.var "set"), (.var "objweakref")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "set")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "set")])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__abc_c__destroy_L204_spec : Prop :=
  ∀ (h : CHeap) (a_setweakref : CVal) (a_objweakref : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__destroy_L204_fn [a_setweakref, a_objweakref] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PySet_Discard" [(defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).1, a_objweakref] (defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__destroy_L204_fn [a_setweakref, a_objweakref] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PySet_Discard" [(defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).1, a_objweakref] (defaultCEnv "_PyWeakref_GET_REF" [a_setweakref] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__abc_c__destroy_L204_fn [a_setweakref, a_objweakref] h = (.opaque "Py_None" [])))

theorem c_Modules__abc_c__destroy_L204_thm : c_Modules__abc_c__destroy_L204_spec := by unfold c_Modules__abc_c__destroy_L204_spec c_Modules__abc_c__destroy_L204_fn; c_wp

/-- Mirror of `Modules/_abc.c:932-937` (`_abc_get_cache_token_impl`). -/
def c_Modules__abc_c__abc_get_cache_token_impl_L932_fn : CFunc :=
  { name := "_abc_get_cache_token_impl"
    pyFile := "Modules/_abc.c"
    lineStart := 932
    lineEnd := 937
    params := ["module"]
    body := (.seq (.callAssign "state" "get_abc_state" [(.var "module")]) (.ret (.call "PyLong_FromUnsignedLongLong" [(.call "get_invalidation_counter" [(.var "state")])]))) }

def c_Modules__abc_c__abc_get_cache_token_impl_L932_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__abc_c__abc_get_cache_token_impl_L932_fn [a_module] h = (defaultCEnv "PyLong_FromUnsignedLongLong" [(defaultCEnv "get_invalidation_counter" [(defaultCEnv "get_abc_state" [a_module] h).1] (defaultCEnv "get_abc_state" [a_module] h).2).1] (defaultCEnv "get_invalidation_counter" [(defaultCEnv "get_abc_state" [a_module] h).1] (defaultCEnv "get_abc_state" [a_module] h).2).2).1

theorem c_Modules__abc_c__abc_get_cache_token_impl_L932_thm : c_Modules__abc_c__abc_get_cache_token_impl_L932_spec := by unfold c_Modules__abc_c__abc_get_cache_token_impl_L932_spec c_Modules__abc_c__abc_get_cache_token_impl_L932_fn; c_wp

/-- Mirror of `Modules/_abc.c:981-984` (`_abcmodule_free`). -/
def c_Modules__abc_c__abcmodule_free_L981_fn : CFunc :=
  { name := "_abcmodule_free"
    pyFile := "Modules/_abc.c"
    lineStart := 981
    lineEnd := 984
    params := ["module"]
    body := (.exprStmt (.call "_abcmodule_clear" [(.var "module")])) }

def c_Modules__abc_c__abcmodule_free_L981_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__abc_c__abcmodule_free_L981_fn [a_module] h).fields = ((defaultCEnv "_abcmodule_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__abc_c__abcmodule_free_L981_fn [a_module] h).exc = ((defaultCEnv "_abcmodule_clear" [a_module] h).2).exc

theorem c_Modules__abc_c__abcmodule_free_L981_thm : c_Modules__abc_c__abcmodule_free_L981_spec := by unfold c_Modules__abc_c__abcmodule_free_L981_spec c_Modules__abc_c__abcmodule_free_L981_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:41-46` (`get_locale_state`). -/
def c_Modules__localemodule_c_get_locale_state_L41_fn : CFunc :=
  { name := "get_locale_state"
    pyFile := "Modules/_localemodule.c"
    lineStart := 41
    lineEnd := 46
    params := ["m"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "m")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules__localemodule_c_get_locale_state_L41_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    callCFuncRet c_Modules__localemodule_c_get_locale_state_L41_fn [a_m] h = (defaultCEnv "PyModule_GetState" [a_m] h).1

theorem c_Modules__localemodule_c_get_locale_state_L41_thm : c_Modules__localemodule_c_get_locale_state_L41_spec := by unfold c_Modules__localemodule_c_get_locale_state_L41_spec c_Modules__localemodule_c_get_locale_state_L41_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:189-192` (`locale_is_ascii`). -/
def c_Modules__localemodule_c_locale_is_ascii_L189_fn : CFunc :=
  { name := "locale_is_ascii"
    pyFile := "Modules/_localemodule.c"
    lineStart := 189
    lineEnd := 192
    params := ["str"]
    body := (.ret (.binop .and (.binop .eq (.call "strlen" [(.var "str")]) (.int 1)) (.binop .le (.index (.var "str") (.int 0)) (.int 127)))) }

def c_Modules__localemodule_c_locale_is_ascii_L189_spec : Prop :=
  ∀ (h : CHeap) (o_str : Nat),
    callCFuncRet c_Modules__localemodule_c_locale_is_ascii_L189_fn [(.ptr o_str)] h = (evalBinOp .and (evalBinOp .eq (defaultCEnv "strlen" [(.ptr o_str)] h).1 (.int 1)) (evalBinOp .le ((defaultCEnv "strlen" [(.ptr o_str)] h).2.arr o_str 0) (.int 127)))

theorem c_Modules__localemodule_c_locale_is_ascii_L189_thm : c_Modules__localemodule_c_locale_is_ascii_L189_spec := by unfold c_Modules__localemodule_c_locale_is_ascii_L189_spec c_Modules__localemodule_c_locale_is_ascii_L189_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:829-833` (`_locale_gettext_impl`). -/
def c_Modules__localemodule_c__locale_gettext_impl_L829_fn : CFunc :=
  { name := "_locale_gettext_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 829
    lineEnd := 833
    params := ["module", "in"]
    body := (.ret (.call "PyUnicode_DecodeLocale" [(.call "gettext" [(.var "in")]), (.int 0)])) }

def c_Modules__localemodule_c__locale_gettext_impl_L829_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_in : CVal),
    callCFuncRet c_Modules__localemodule_c__locale_gettext_impl_L829_fn [a_module, a_in] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "gettext" [a_in] h).1, (.int 0)] (defaultCEnv "gettext" [a_in] h).2).1

theorem c_Modules__localemodule_c__locale_gettext_impl_L829_thm : c_Modules__localemodule_c__locale_gettext_impl_L829_spec := by unfold c_Modules__localemodule_c__locale_gettext_impl_L829_spec c_Modules__localemodule_c__locale_gettext_impl_L829_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:848-852` (`_locale_dgettext_impl`). -/
def c_Modules__localemodule_c__locale_dgettext_impl_L848_fn : CFunc :=
  { name := "_locale_dgettext_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 848
    lineEnd := 852
    params := ["module", "domain", "in"]
    body := (.ret (.call "PyUnicode_DecodeLocale" [(.call "dgettext" [(.var "domain"), (.var "in")]), (.int 0)])) }

def c_Modules__localemodule_c__locale_dgettext_impl_L848_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_domain : CVal) (a_in : CVal),
    callCFuncRet c_Modules__localemodule_c__locale_dgettext_impl_L848_fn [a_module, a_domain, a_in] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "dgettext" [a_domain, a_in] h).1, (.int 0)] (defaultCEnv "dgettext" [a_domain, a_in] h).2).1

theorem c_Modules__localemodule_c__locale_dgettext_impl_L848_thm : c_Modules__localemodule_c__locale_dgettext_impl_L848_spec := by unfold c_Modules__localemodule_c__locale_dgettext_impl_L848_spec c_Modules__localemodule_c__locale_dgettext_impl_L848_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:866-871` (`_locale_dcgettext_impl`). -/
def c_Modules__localemodule_c__locale_dcgettext_impl_L866_fn : CFunc :=
  { name := "_locale_dcgettext_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 866
    lineEnd := 871
    params := ["module", "domain", "msgid", "category"]
    body := (.ret (.call "PyUnicode_DecodeLocale" [(.call "dcgettext" [(.var "domain"), (.var "msgid"), (.var "category")]), (.int 0)])) }

def c_Modules__localemodule_c__locale_dcgettext_impl_L866_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_domain : CVal) (a_msgid : CVal) (a_category : CVal),
    callCFuncRet c_Modules__localemodule_c__locale_dcgettext_impl_L866_fn [a_module, a_domain, a_msgid, a_category] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "dcgettext" [a_domain, a_msgid, a_category] h).1, (.int 0)] (defaultCEnv "dcgettext" [a_domain, a_msgid, a_category] h).2).1

theorem c_Modules__localemodule_c__locale_dcgettext_impl_L866_thm : c_Modules__localemodule_c__locale_dcgettext_impl_L866_spec := by unfold c_Modules__localemodule_c__locale_dcgettext_impl_L866_spec c_Modules__localemodule_c__locale_dcgettext_impl_L866_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:883-892` (`_locale_textdomain_impl`). -/
def c_Modules__localemodule_c__locale_textdomain_impl_L883_fn : CFunc :=
  { name := "_locale_textdomain_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 883
    lineEnd := 892
    params := ["module", "domain"]
    body := (.seq (.callAssign "domain" "textdomain" [(.var "domain")]) (.seq (.ifElse (.unop .not (.var "domain")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0))) .nop) (.ret (.call "PyUnicode_DecodeLocale" [(.var "domain"), (.int 0)])))) }

def c_Modules__localemodule_c__locale_textdomain_impl_L883_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_domain : CVal),
    (((evalUnOp .not (defaultCEnv "textdomain" [a_domain] h).1)).truthy = true → (callCFuncRet c_Modules__localemodule_c__locale_textdomain_impl_L883_fn [a_module, a_domain] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "textdomain" [a_domain] h).1)).truthy = false → (callCFuncRet c_Modules__localemodule_c__locale_textdomain_impl_L883_fn [a_module, a_domain] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "textdomain" [a_domain] h).1, (.int 0)] (defaultCEnv "textdomain" [a_domain] h).2).1))

theorem c_Modules__localemodule_c__locale_textdomain_impl_L883_thm : c_Modules__localemodule_c__locale_textdomain_impl_L883_spec := by unfold c_Modules__localemodule_c__locale_textdomain_impl_L883_spec c_Modules__localemodule_c__locale_textdomain_impl_L883_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:949-958` (`_locale_bind_textdomain_codeset_impl`). -/
def c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_fn : CFunc :=
  { name := "_locale_bind_textdomain_codeset_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 949
    lineEnd := 958
    params := ["module", "domain", "codeset"]
    body := (.seq (.callAssign "codeset" "bind_textdomain_codeset" [(.var "domain"), (.var "codeset")]) (.seq (.ifElse (.var "codeset") (.ret (.call "PyUnicode_DecodeLocale" [(.var "codeset"), (.int 0)])) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_domain : CVal) (a_codeset : CVal),
    (((defaultCEnv "bind_textdomain_codeset" [a_domain, a_codeset] h).1).truthy = true → (callCFuncRet c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_fn [a_module, a_domain, a_codeset] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "bind_textdomain_codeset" [a_domain, a_codeset] h).1, (.int 0)] (defaultCEnv "bind_textdomain_codeset" [a_domain, a_codeset] h).2).1)) ∧
    (((defaultCEnv "bind_textdomain_codeset" [a_domain, a_codeset] h).1).truthy = false → (callCFuncRet c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_fn [a_module, a_domain, a_codeset] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_thm : c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_spec := by unfold c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_spec c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:971-975` (`_locale_getencoding_impl`). -/
def c_Modules__localemodule_c__locale_getencoding_impl_L971_fn : CFunc :=
  { name := "_locale_getencoding_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 971
    lineEnd := 975
    params := ["module"]
    body := (.ret (.call "_Py_GetLocaleEncodingObject" [])) }

def c_Modules__localemodule_c__locale_getencoding_impl_L971_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__localemodule_c__locale_getencoding_impl_L971_fn [a_module] h = (defaultCEnv "_Py_GetLocaleEncodingObject" [] h).1

theorem c_Modules__localemodule_c__locale_getencoding_impl_L971_thm : c_Modules__localemodule_c__locale_getencoding_impl_L971_spec := by unfold c_Modules__localemodule_c__locale_getencoding_impl_L971_spec c_Modules__localemodule_c__locale_getencoding_impl_L971_fn; c_wp

/-- Mirror of `Modules/_localemodule.c:1082-1085` (`locale_free`). -/
def c_Modules__localemodule_c_locale_free_L1082_fn : CFunc :=
  { name := "locale_free"
    pyFile := "Modules/_localemodule.c"
    lineStart := 1082
    lineEnd := 1085
    params := ["module"]
    body := (.exprStmt (.call "locale_clear" [(.var "module")])) }

def c_Modules__localemodule_c_locale_free_L1082_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__localemodule_c_locale_free_L1082_fn [a_module] h).fields = ((defaultCEnv "locale_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__localemodule_c_locale_free_L1082_fn [a_module] h).exc = ((defaultCEnv "locale_clear" [a_module] h).2).exc

theorem c_Modules__localemodule_c_locale_free_L1082_thm : c_Modules__localemodule_c_locale_free_L1082_spec := by unfold c_Modules__localemodule_c_locale_free_L1082_spec c_Modules__localemodule_c_locale_free_L1082_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:15-19` (`get_gc_state`). -/
def c_Modules_gcmodule_c_get_gc_state_L15_fn : CFunc :=
  { name := "get_gc_state"
    pyFile := "Modules/gcmodule.c"
    lineStart := 15
    lineEnd := 19
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.unop .addr (.field (.var "interp") "gc")))) }

def c_Modules_gcmodule_c_get_gc_state_L15_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules_gcmodule_c_get_gc_state_L15_fn [] h = (evalUnOp .addr (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "gc" | v => CVal.opaque "field:gc" [v]))

theorem c_Modules_gcmodule_c_get_gc_state_L15_thm : c_Modules_gcmodule_c_get_gc_state_L15_spec := by unfold c_Modules_gcmodule_c_get_gc_state_L15_spec c_Modules_gcmodule_c_get_gc_state_L15_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:34-39` (`gc_enable_impl`). -/
def c_Modules_gcmodule_c_gc_enable_impl_L34_fn : CFunc :=
  { name := "gc_enable_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 34
    lineEnd := 39
    params := ["module"]
    body := (.seq (.exprStmt (.call "PyGC_Enable" [])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules_gcmodule_c_gc_enable_impl_L34_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_enable_impl_L34_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules_gcmodule_c_gc_enable_impl_L34_thm : c_Modules_gcmodule_c_gc_enable_impl_L34_spec := by unfold c_Modules_gcmodule_c_gc_enable_impl_L34_spec c_Modules_gcmodule_c_gc_enable_impl_L34_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:48-53` (`gc_disable_impl`). -/
def c_Modules_gcmodule_c_gc_disable_impl_L48_fn : CFunc :=
  { name := "gc_disable_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 48
    lineEnd := 53
    params := ["module"]
    body := (.seq (.exprStmt (.call "PyGC_Disable" [])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules_gcmodule_c_gc_disable_impl_L48_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_disable_impl_L48_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules_gcmodule_c_gc_disable_impl_L48_thm : c_Modules_gcmodule_c_gc_disable_impl_L48_spec := by unfold c_Modules_gcmodule_c_gc_disable_impl_L48_spec c_Modules_gcmodule_c_gc_disable_impl_L48_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:62-66` (`gc_isenabled_impl`). -/
def c_Modules_gcmodule_c_gc_isenabled_impl_L62_fn : CFunc :=
  { name := "gc_isenabled_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 62
    lineEnd := 66
    params := ["module"]
    body := (.ret (.call "PyGC_IsEnabled" [])) }

def c_Modules_gcmodule_c_gc_isenabled_impl_L62_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_isenabled_impl_L62_fn [a_module] h = (defaultCEnv "PyGC_IsEnabled" [] h).1

theorem c_Modules_gcmodule_c_gc_isenabled_impl_L62_thm : c_Modules_gcmodule_c_gc_isenabled_impl_L62_spec := by unfold c_Modules_gcmodule_c_gc_isenabled_impl_L62_spec c_Modules_gcmodule_c_gc_isenabled_impl_L62_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:83-94` (`gc_collect_impl`). -/
def c_Modules_gcmodule_c_gc_collect_impl_L83_fn : CFunc :=
  { name := "gc_collect_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 83
    lineEnd := 94
    params := ["module", "generation"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .lt (.var "generation") (.int 0)) (.binop .ge (.var "generation") (.int 3))) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "invalid generation")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_PyGC_Collect" [(.var "tstate"), (.var "generation"), (.var "_Py_GC_REASON_MANUAL")])))) }

def c_Modules_gcmodule_c_gc_collect_impl_L83_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_generation : CVal),
    (((evalBinOp .or (evalBinOp .lt a_generation (.int 0)) (evalBinOp .ge a_generation (.int 3)))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_collect_impl_L83_fn [a_module, a_generation] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .lt a_generation (.int 0)) (evalBinOp .ge a_generation (.int 3)))).truthy = false → (callCFuncRet c_Modules_gcmodule_c_gc_collect_impl_L83_fn [a_module, a_generation] h = (defaultCEnv "_PyGC_Collect" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_generation, .null] (defaultCEnv "_PyThreadState_GET" [] h).2).1))

theorem c_Modules_gcmodule_c_gc_collect_impl_L83_thm : c_Modules_gcmodule_c_gc_collect_impl_L83_spec := by unfold c_Modules_gcmodule_c_gc_collect_impl_L83_spec c_Modules_gcmodule_c_gc_collect_impl_L83_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:115-121` (`gc_set_debug_impl`). -/
def c_Modules_gcmodule_c_gc_set_debug_impl_L115_fn : CFunc :=
  { name := "gc_set_debug_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 115
    lineEnd := 121
    params := ["module", "flags"]
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.seq (.assignField (.var "gcstate") "debug" (.var "flags")) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules_gcmodule_c_gc_set_debug_impl_L115_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_flags : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_set_debug_impl_L115_fn [a_module, a_flags] h = (.opaque "Py_None" [])

theorem c_Modules_gcmodule_c_gc_set_debug_impl_L115_thm : c_Modules_gcmodule_c_gc_set_debug_impl_L115_spec := by unfold c_Modules_gcmodule_c_gc_set_debug_impl_L115_spec c_Modules_gcmodule_c_gc_set_debug_impl_L115_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:130-135` (`gc_get_debug_impl`). -/
def c_Modules_gcmodule_c_gc_get_debug_impl_L130_fn : CFunc :=
  { name := "gc_get_debug_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 130
    lineEnd := 135
    params := ["module"]
    body := (.seq (.callAssign "gcstate" "get_gc_state" []) (.ret (.field (.var "gcstate") "debug"))) }

def c_Modules_gcmodule_c_gc_get_debug_impl_L130_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_get_debug_impl_L130_fn [a_module] h = (match (defaultCEnv "get_gc_state" [] h).1 with | CVal.ptr o => (defaultCEnv "get_gc_state" [] h).2.fields o "debug" | v => CVal.opaque "field:debug" [v])

theorem c_Modules_gcmodule_c_gc_get_debug_impl_L130_thm : c_Modules_gcmodule_c_gc_get_debug_impl_L130_spec := by unfold c_Modules_gcmodule_c_gc_get_debug_impl_L130_spec c_Modules_gcmodule_c_gc_get_debug_impl_L130_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:254-263` (`gc_get_referrers_impl`). -/
def c_Modules_gcmodule_c_gc_get_referrers_impl_L254_fn : CFunc :=
  { name := "gc_get_referrers_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 254
    lineEnd := 263
    params := ["module", "objs"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "gc.get_referrers"), (.str "(O)"), (.var "objs")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "_PyGC_GetReferrers" [(.var "interp"), (.var "objs")])))) }

def c_Modules_gcmodule_c_gc_get_referrers_impl_L254_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_objs : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "gc.get_referrers"), (.str "(O)"), a_objs] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_get_referrers_impl_L254_fn [a_module, a_objs] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "gc.get_referrers"), (.str "(O)"), a_objs] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_gcmodule_c_gc_get_referrers_impl_L254_fn [a_module, a_objs] h = (defaultCEnv "_PyGC_GetReferrers" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PySys_Audit" [(.str "gc.get_referrers"), (.str "(O)"), a_objs] h).2).1, a_objs] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PySys_Audit" [(.str "gc.get_referrers"), (.str "(O)"), a_objs] h).2).2).1))

theorem c_Modules_gcmodule_c_gc_get_referrers_impl_L254_thm : c_Modules_gcmodule_c_gc_get_referrers_impl_L254_spec := by unfold c_Modules_gcmodule_c_gc_get_referrers_impl_L254_spec c_Modules_gcmodule_c_gc_get_referrers_impl_L254_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:267-271` (`referentsvisit`). -/
def c_Modules_gcmodule_c_referentsvisit_L267_fn : CFunc :=
  { name := "referentsvisit"
    pyFile := "Modules/gcmodule.c"
    lineStart := 267
    lineEnd := 271
    params := ["obj", "arg"]
    body := (.seq (.assignLocal "list" (.var "arg")) (.ret (.binop .lt (.call "PyList_Append" [(.var "list"), (.var "obj")]) (.int 0)))) }

def c_Modules_gcmodule_c_referentsvisit_L267_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_arg : CVal),
    callCFuncRet c_Modules_gcmodule_c_referentsvisit_L267_fn [a_obj, a_arg] h = (evalBinOp .lt (defaultCEnv "PyList_Append" [a_arg, a_obj] h).1 (.int 0))

theorem c_Modules_gcmodule_c_referentsvisit_L267_thm : c_Modules_gcmodule_c_referentsvisit_L267_spec := by unfold c_Modules_gcmodule_c_referentsvisit_L267_spec c_Modules_gcmodule_c_referentsvisit_L267_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:340-362` (`gc_get_objects_impl`). -/
def c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn : CFunc :=
  { name := "gc_get_objects_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 340
    lineEnd := 362
    params := ["module", "generation"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), (.var "generation")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ge (.var "generation") (.int 3)) (.ret (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "generation parameter must be less than the number of available generations (%i)"), (.int 3)])) .nop) (.seq (.ifElse (.binop .lt (.var "generation") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "generation parameter cannot be negative")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "_PyGC_GetObjects" [(.var "interp"), (.var "generation")])))))) }

def c_Modules_gcmodule_c_gc_get_objects_impl_L340_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_generation : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn [a_module, a_generation] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).1 (.int 0))).truthy = false → ((evalBinOp .ge a_generation (.int 3))).truthy = true → (callCFuncRet c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn [a_module, a_generation] h = (defaultCEnv "PyErr_Format" [.null, (.str "generation parameter must be less than the number of available generations (%i)"), (.int 3)] (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).1 (.int 0))).truthy = false → ((evalBinOp .ge a_generation (.int 3))).truthy = false → ((evalBinOp .lt a_generation (evalUnOp .neg (.int 1)))).truthy = true → ((callCFuncHeap c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn [a_module, a_generation] h).exc.isSome = true ∧ callCFuncRet c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn [a_module, a_generation] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).1 (.int 0))).truthy = false → ((evalBinOp .ge a_generation (.int 3))).truthy = false → ((evalBinOp .lt a_generation (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn [a_module, a_generation] h = (defaultCEnv "_PyGC_GetObjects" [(defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).2).1, a_generation] (defaultCEnv "_PyInterpreterState_GET" [] (defaultCEnv "PySys_Audit" [(.str "gc.get_objects"), (.str "n"), a_generation] h).2).2).1))

theorem c_Modules_gcmodule_c_gc_get_objects_impl_L340_thm : c_Modules_gcmodule_c_gc_get_objects_impl_L340_spec := by unfold c_Modules_gcmodule_c_gc_get_objects_impl_L340_spec c_Modules_gcmodule_c_gc_get_objects_impl_L340_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:426-430` (`gc_is_tracked_impl`). -/
def c_Modules_gcmodule_c_gc_is_tracked_impl_L426_fn : CFunc :=
  { name := "gc_is_tracked_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 426
    lineEnd := 430
    params := ["module", "obj"]
    body := (.ret (.call "PyObject_GC_IsTracked" [(.var "obj")])) }

def c_Modules_gcmodule_c_gc_is_tracked_impl_L426_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_is_tracked_impl_L426_fn [a_module, a_obj] h = (defaultCEnv "PyObject_GC_IsTracked" [a_obj] h).1

theorem c_Modules_gcmodule_c_gc_is_tracked_impl_L426_thm : c_Modules_gcmodule_c_gc_is_tracked_impl_L426_spec := by unfold c_Modules_gcmodule_c_gc_is_tracked_impl_L426_spec c_Modules_gcmodule_c_gc_is_tracked_impl_L426_fn; c_wp

/-- Mirror of `Modules/gcmodule.c:442-446` (`gc_is_finalized_impl`). -/
def c_Modules_gcmodule_c_gc_is_finalized_impl_L442_fn : CFunc :=
  { name := "gc_is_finalized_impl"
    pyFile := "Modules/gcmodule.c"
    lineStart := 442
    lineEnd := 446
    params := ["module", "obj"]
    body := (.ret (.call "PyObject_GC_IsFinalized" [(.var "obj")])) }

def c_Modules_gcmodule_c_gc_is_finalized_impl_L442_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    callCFuncRet c_Modules_gcmodule_c_gc_is_finalized_impl_L442_fn [a_module, a_obj] h = (defaultCEnv "PyObject_GC_IsFinalized" [a_obj] h).1

theorem c_Modules_gcmodule_c_gc_is_finalized_impl_L442_thm : c_Modules_gcmodule_c_gc_is_finalized_impl_L442_spec := by unfold c_Modules_gcmodule_c_gc_is_finalized_impl_L442_spec c_Modules_gcmodule_c_gc_is_finalized_impl_L442_fn; c_wp

/-- Mirror of `Modules/sha3module.c:56-61` (`sha3_get_state`). -/
def c_Modules_sha3module_c_sha3_get_state_L56_fn : CFunc :=
  { name := "sha3_get_state"
    pyFile := "Modules/sha3module.c"
    lineStart := 56
    lineEnd := 61
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_sha3module_c_sha3_get_state_L56_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_sha3module_c_sha3_get_state_L56_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules_sha3module_c_sha3_get_state_L56_thm : c_Modules_sha3module_c_sha3_get_state_L56_spec := by unfold c_Modules_sha3module_c_sha3_get_state_L56_spec c_Modules_sha3module_c_sha3_get_state_L56_fn; c_wp

/-- Mirror of `Modules/sha3module.c:222-230` (`SHA3_clear`). -/
def c_Modules_sha3module_c_SHA3_clear_L222_fn : CFunc :=
  { name := "SHA3_clear"
    pyFile := "Modules/sha3module.c"
    lineStart := 222
    lineEnd := 230
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "hash_state") (.int 0)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA3_free" [(.field (.var "self") "hash_state")])) (.assignField (.var "self") "hash_state" (.int 0))) .nop) (.ret (.int 0)))) }

def c_Modules_sha3module_c_SHA3_clear_L222_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .ne (h.fields o_op "hash_state") (.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c_SHA3_clear_L222_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_op "hash_state") (.int 0))).truthy = false → (callCFuncRet c_Modules_sha3module_c_SHA3_clear_L222_fn [(.ptr o_op)] h = (.int 0)))

theorem c_Modules_sha3module_c_SHA3_clear_L222_thm : c_Modules_sha3module_c_SHA3_clear_L222_spec := by unfold c_Modules_sha3module_c_SHA3_clear_L222_spec c_Modules_sha3module_c_SHA3_clear_L222_fn; c_wp

/-- Mirror of `Modules/sha3module.c:346-350` (`SHA3_get_block_size`). -/
def c_Modules_sha3module_c_SHA3_get_block_size_L346_fn : CFunc :=
  { name := "SHA3_get_block_size"
    pyFile := "Modules/sha3module.c"
    lineStart := 346
    lineEnd := 350
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "block_size")]))) }

def c_Modules_sha3module_c_SHA3_get_block_size_L346_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHA3_get_block_size_L346_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "block_size")] h).1

theorem c_Modules_sha3module_c_SHA3_get_block_size_L346_thm : c_Modules_sha3module_c_SHA3_get_block_size_L346_spec := by unfold c_Modules_sha3module_c_SHA3_get_block_size_L346_spec c_Modules_sha3module_c_SHA3_get_block_size_L346_fn; c_wp

/-- Mirror of `Modules/sha3module.c:381-386` (`SHA3_get_digest_size`). -/
def c_Modules_sha3module_c_SHA3_get_digest_size_L381_fn : CFunc :=
  { name := "SHA3_get_digest_size"
    pyFile := "Modules/sha3module.c"
    lineStart := 381
    lineEnd := 386
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "digest_size")]))) }

def c_Modules_sha3module_c_SHA3_get_digest_size_L381_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHA3_get_digest_size_L381_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "digest_size")] h).1

theorem c_Modules_sha3module_c_SHA3_get_digest_size_L381_thm : c_Modules_sha3module_c_SHA3_get_digest_size_L381_spec := by unfold c_Modules_sha3module_c_SHA3_get_digest_size_L381_spec c_Modules_sha3module_c_SHA3_get_digest_size_L381_fn; c_wp

/-- Mirror of `Modules/sha3module.c:390-397` (`SHA3_get_capacity_bits`). -/
def c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_fn : CFunc :=
  { name := "SHA3_get_capacity_bits"
    pyFile := "Modules/sha3module.c"
    lineStart := 390
    lineEnd := 397
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "rate" (.binop .mul (.field (.var "self") "block_size") (.int 8))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "capacity" (.binop .sub (.int 1600) (.var "rate"))) (.ret (.call "PyLong_FromLong" [(.var "capacity")])))))) }

def c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(evalBinOp .sub (.int 1600) (evalBinOp .mul (h.fields o_op "block_size") (.int 8)))] h).1

theorem c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_thm : c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_spec := by unfold c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_spec c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_fn; c_wp

/-- Mirror of `Modules/sha3module.c:401-405` (`SHA3_get_rate_bits`). -/
def c_Modules_sha3module_c_SHA3_get_rate_bits_L401_fn : CFunc :=
  { name := "SHA3_get_rate_bits"
    pyFile := "Modules/sha3module.c"
    lineStart := 401
    lineEnd := 405
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.binop .mul (.field (.var "self") "block_size") (.int 8))]))) }

def c_Modules_sha3module_c_SHA3_get_rate_bits_L401_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHA3_get_rate_bits_L401_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (h.fields o_op "block_size") (.int 8))] h).1

theorem c_Modules_sha3module_c_SHA3_get_rate_bits_L401_thm : c_Modules_sha3module_c_SHA3_get_rate_bits_L401_spec := by unfold c_Modules_sha3module_c_SHA3_get_rate_bits_L401_spec c_Modules_sha3module_c_SHA3_get_rate_bits_L401_fn; c_wp

/-- Mirror of `Modules/sha3module.c:408-412` (`SHA3_get_suffix`). -/
def c_Modules_sha3module_c_SHA3_get_suffix_L408_fn : CFunc :=
  { name := "SHA3_get_suffix"
    pyFile := "Modules/sha3module.c"
    lineStart := 408
    lineEnd := 412
    params := ["_unused_self", "_unused_closure"]
    body := (.seq (.assignLocal "suffix" (.opaque "init_list" [(.int 6), (.int 0)])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "suffix"), (.int 1)]))) }

def c_Modules_sha3module_c_SHA3_get_suffix_L408_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHA3_get_suffix_L408_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyBytes_FromStringAndSize" [(.opaque "init_list" [(.int 6), (.int 0)]), (.int 1)] h).1

theorem c_Modules_sha3module_c_SHA3_get_suffix_L408_thm : c_Modules_sha3module_c_SHA3_get_suffix_L408_spec := by unfold c_Modules_sha3module_c_SHA3_get_suffix_L408_spec c_Modules_sha3module_c_SHA3_get_suffix_L408_fn; c_wp

/-- Mirror of `Modules/sha3module.c:480-493` (`sha3_shake_check_digest_length`). -/
def c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_fn : CFunc :=
  { name := "sha3_shake_check_digest_length"
    pyFile := "Modules/sha3module.c"
    lineStart := 480
    lineEnd := 493
    params := ["length"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ge (.var "length") (.binop .shl (.int 1) (.int 29))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "digest length is too large")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_spec : Prop :=
  ∀ (h : CHeap) (a_length : CVal),
    (((evalBinOp .ge a_length (evalBinOp .shl (.int 1) (.int 29)))).truthy = true → ((callCFuncHeap c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_fn [a_length] h).exc.isSome = true ∧ callCFuncRet c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_fn [a_length] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ge a_length (evalBinOp .shl (.int 1) (.int 29)))).truthy = false → (callCFuncRet c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_fn [a_length] h = (.int 0)))

theorem c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_thm : c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_spec := by unfold c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_spec c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_fn; c_wp

/-- Mirror of `Modules/sha3module.c:573-576` (`SHAKE_get_digest_size`). -/
def c_Modules_sha3module_c_SHAKE_get_digest_size_L573_fn : CFunc :=
  { name := "SHAKE_get_digest_size"
    pyFile := "Modules/sha3module.c"
    lineStart := 573
    lineEnd := 576
    params := ["_unused_self", "_unused_closure"]
    body := (.ret (.call "PyLong_FromLong" [(.int 0)])) }

def c_Modules_sha3module_c_SHAKE_get_digest_size_L573_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHAKE_get_digest_size_L573_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(.int 0)] h).1

theorem c_Modules_sha3module_c_SHAKE_get_digest_size_L573_thm : c_Modules_sha3module_c_SHAKE_get_digest_size_L573_spec := by unfold c_Modules_sha3module_c_SHAKE_get_digest_size_L573_spec c_Modules_sha3module_c_SHAKE_get_digest_size_L573_fn; c_wp

/-- Mirror of `Modules/sha3module.c:579-583` (`SHAKE_get_suffix`). -/
def c_Modules_sha3module_c_SHAKE_get_suffix_L579_fn : CFunc :=
  { name := "SHAKE_get_suffix"
    pyFile := "Modules/sha3module.c"
    lineStart := 579
    lineEnd := 583
    params := ["_unused_self", "_unused_closure"]
    body := (.seq (.assignLocal "suffix" (.opaque "init_list" [(.int 31), (.int 0)])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "suffix"), (.int 1)]))) }

def c_Modules_sha3module_c_SHAKE_get_suffix_L579_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules_sha3module_c_SHAKE_get_suffix_L579_fn [a__unused_self, a__unused_closure] h = (defaultCEnv "PyBytes_FromStringAndSize" [(.opaque "init_list" [(.int 31), (.int 0)]), (.int 1)] h).1

theorem c_Modules_sha3module_c_SHAKE_get_suffix_L579_thm : c_Modules_sha3module_c_SHAKE_get_suffix_L579_spec := by unfold c_Modules_sha3module_c_SHAKE_get_suffix_L579_spec c_Modules_sha3module_c_SHAKE_get_suffix_L579_fn; c_wp

/-- Mirror of `Modules/sha3module.c:649-652` (`_sha3_free`). -/
def c_Modules_sha3module_c__sha3_free_L649_fn : CFunc :=
  { name := "_sha3_free"
    pyFile := "Modules/sha3module.c"
    lineStart := 649
    lineEnd := 652
    params := ["module"]
    body := (.exprStmt (.call "_sha3_clear" [(.var "module")])) }

def c_Modules_sha3module_c__sha3_free_L649_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_sha3module_c__sha3_free_L649_fn [a_module] h).fields = ((defaultCEnv "_sha3_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_sha3module_c__sha3_free_L649_fn [a_module] h).exc = ((defaultCEnv "_sha3_clear" [a_module] h).2).exc

theorem c_Modules_sha3module_c__sha3_free_L649_thm : c_Modules_sha3module_c__sha3_free_L649_spec := by unfold c_Modules_sha3module_c__sha3_free_L649_spec c_Modules_sha3module_c__sha3_free_L649_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-abc-c-destroy-L204"
    pyFile := "Modules/_abc.c"
    pyFns := ["_destroy"]
    statement := "_destroy satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_abc.c:204-216"
    status := .proven
    prop := ``c_Modules__abc_c__destroy_L204_spec
    thm := some ``c_Modules__abc_c__destroy_L204_thm },
  { id := "c-wp-Modules-abc-c-abc-get-cache-token-impl-L932"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abc_get_cache_token_impl"]
    statement := "_abc_get_cache_token_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_abc.c:932-937"
    status := .proven
    prop := ``c_Modules__abc_c__abc_get_cache_token_impl_L932_spec
    thm := some ``c_Modules__abc_c__abc_get_cache_token_impl_L932_thm },
  { id := "c-wp-Modules-abc-c-abcmodule-free-L981"
    pyFile := "Modules/_abc.c"
    pyFns := ["_abcmodule_free"]
    statement := "_abcmodule_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_abc.c:981-984"
    status := .proven
    prop := ``c_Modules__abc_c__abcmodule_free_L981_spec
    thm := some ``c_Modules__abc_c__abcmodule_free_L981_thm },
  { id := "c-wp-Modules-localemodule-c-get-locale-state-L41"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["get_locale_state"]
    statement := "get_locale_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_localemodule.c:41-46"
    status := .proven
    prop := ``c_Modules__localemodule_c_get_locale_state_L41_spec
    thm := some ``c_Modules__localemodule_c_get_locale_state_L41_thm },
  { id := "c-wp-Modules-localemodule-c-locale-is-ascii-L189"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["locale_is_ascii"]
    statement := "locale_is_ascii satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_localemodule.c:189-192"
    status := .proven
    prop := ``c_Modules__localemodule_c_locale_is_ascii_L189_spec
    thm := some ``c_Modules__localemodule_c_locale_is_ascii_L189_thm },
  { id := "c-wp-Modules-localemodule-c-locale-gettext-impl-L829"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_gettext_impl"]
    statement := "_locale_gettext_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_localemodule.c:829-833"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_gettext_impl_L829_spec
    thm := some ``c_Modules__localemodule_c__locale_gettext_impl_L829_thm },
  { id := "c-wp-Modules-localemodule-c-locale-dgettext-impl-L848"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_dgettext_impl"]
    statement := "_locale_dgettext_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_localemodule.c:848-852"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_dgettext_impl_L848_spec
    thm := some ``c_Modules__localemodule_c__locale_dgettext_impl_L848_thm },
  { id := "c-wp-Modules-localemodule-c-locale-dcgettext-impl-L866"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_dcgettext_impl"]
    statement := "_locale_dcgettext_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_localemodule.c:866-871"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_dcgettext_impl_L866_spec
    thm := some ``c_Modules__localemodule_c__locale_dcgettext_impl_L866_thm },
  { id := "c-wp-Modules-localemodule-c-locale-textdomain-impl-L883"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_textdomain_impl"]
    statement := "_locale_textdomain_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_localemodule.c:883-892"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_textdomain_impl_L883_spec
    thm := some ``c_Modules__localemodule_c__locale_textdomain_impl_L883_thm },
  { id := "c-wp-Modules-localemodule-c-locale-bind-textdomain-codeset-impl-L949"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_bind_textdomain_codeset_impl"]
    statement := "_locale_bind_textdomain_codeset_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_localemodule.c:949-958"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_spec
    thm := some ``c_Modules__localemodule_c__locale_bind_textdomain_codeset_impl_L949_thm },
  { id := "c-wp-Modules-localemodule-c-locale-getencoding-impl-L971"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_getencoding_impl"]
    statement := "_locale_getencoding_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_localemodule.c:971-975"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_getencoding_impl_L971_spec
    thm := some ``c_Modules__localemodule_c__locale_getencoding_impl_L971_thm },
  { id := "c-wp-Modules-localemodule-c-locale-free-L1082"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["locale_free"]
    statement := "locale_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_localemodule.c:1082-1085"
    status := .proven
    prop := ``c_Modules__localemodule_c_locale_free_L1082_spec
    thm := some ``c_Modules__localemodule_c_locale_free_L1082_thm },
  { id := "c-wp-Modules-gcmodule-c-get-gc-state-L15"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["get_gc_state"]
    statement := "get_gc_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:15-19"
    status := .proven
    prop := ``c_Modules_gcmodule_c_get_gc_state_L15_spec
    thm := some ``c_Modules_gcmodule_c_get_gc_state_L15_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-enable-impl-L34"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_enable_impl"]
    statement := "gc_enable_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:34-39"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_enable_impl_L34_spec
    thm := some ``c_Modules_gcmodule_c_gc_enable_impl_L34_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-disable-impl-L48"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_disable_impl"]
    statement := "gc_disable_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:48-53"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_disable_impl_L48_spec
    thm := some ``c_Modules_gcmodule_c_gc_disable_impl_L48_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-isenabled-impl-L62"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_isenabled_impl"]
    statement := "gc_isenabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:62-66"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_isenabled_impl_L62_spec
    thm := some ``c_Modules_gcmodule_c_gc_isenabled_impl_L62_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-collect-impl-L83"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_collect_impl"]
    statement := "gc_collect_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/gcmodule.c:83-94"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_collect_impl_L83_spec
    thm := some ``c_Modules_gcmodule_c_gc_collect_impl_L83_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-set-debug-impl-L115"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_set_debug_impl"]
    statement := "gc_set_debug_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:115-121"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_set_debug_impl_L115_spec
    thm := some ``c_Modules_gcmodule_c_gc_set_debug_impl_L115_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-debug-impl-L130"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_debug_impl"]
    statement := "gc_get_debug_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:130-135"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_debug_impl_L130_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_debug_impl_L130_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-referrers-impl-L254"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_referrers_impl"]
    statement := "gc_get_referrers_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/gcmodule.c:254-263"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_referrers_impl_L254_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_referrers_impl_L254_thm },
  { id := "c-wp-Modules-gcmodule-c-referentsvisit-L267"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["referentsvisit"]
    statement := "referentsvisit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:267-271"
    status := .proven
    prop := ``c_Modules_gcmodule_c_referentsvisit_L267_spec
    thm := some ``c_Modules_gcmodule_c_referentsvisit_L267_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-get-objects-impl-L340"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_get_objects_impl"]
    statement := "gc_get_objects_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/gcmodule.c:340-362"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_get_objects_impl_L340_spec
    thm := some ``c_Modules_gcmodule_c_gc_get_objects_impl_L340_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-is-tracked-impl-L426"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_is_tracked_impl"]
    statement := "gc_is_tracked_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:426-430"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_is_tracked_impl_L426_spec
    thm := some ``c_Modules_gcmodule_c_gc_is_tracked_impl_L426_thm },
  { id := "c-wp-Modules-gcmodule-c-gc-is-finalized-impl-L442"
    pyFile := "Modules/gcmodule.c"
    pyFns := ["gc_is_finalized_impl"]
    statement := "gc_is_finalized_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/gcmodule.c:442-446"
    status := .proven
    prop := ``c_Modules_gcmodule_c_gc_is_finalized_impl_L442_spec
    thm := some ``c_Modules_gcmodule_c_gc_is_finalized_impl_L442_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-get-state-L56"
    pyFile := "Modules/sha3module.c"
    pyFns := ["sha3_get_state"]
    statement := "sha3_get_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:56-61"
    status := .proven
    prop := ``c_Modules_sha3module_c_sha3_get_state_L56_spec
    thm := some ``c_Modules_sha3module_c_sha3_get_state_L56_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-clear-L222"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_clear"]
    statement := "SHA3_clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha3module.c:222-230"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_clear_L222_spec
    thm := some ``c_Modules_sha3module_c_SHA3_clear_L222_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-get-block-size-L346"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_get_block_size"]
    statement := "SHA3_get_block_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:346-350"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_get_block_size_L346_spec
    thm := some ``c_Modules_sha3module_c_SHA3_get_block_size_L346_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-get-digest-size-L381"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_get_digest_size"]
    statement := "SHA3_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:381-386"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_get_digest_size_L381_spec
    thm := some ``c_Modules_sha3module_c_SHA3_get_digest_size_L381_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-get-capacity-bits-L390"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_get_capacity_bits"]
    statement := "SHA3_get_capacity_bits satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:390-397"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_spec
    thm := some ``c_Modules_sha3module_c_SHA3_get_capacity_bits_L390_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-get-rate-bits-L401"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_get_rate_bits"]
    statement := "SHA3_get_rate_bits satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:401-405"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_get_rate_bits_L401_spec
    thm := some ``c_Modules_sha3module_c_SHA3_get_rate_bits_L401_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-get-suffix-L408"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_get_suffix"]
    statement := "SHA3_get_suffix satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:408-412"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_get_suffix_L408_spec
    thm := some ``c_Modules_sha3module_c_SHA3_get_suffix_L408_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-shake-check-digest-length-L480"
    pyFile := "Modules/sha3module.c"
    pyFns := ["sha3_shake_check_digest_length"]
    statement := "sha3_shake_check_digest_length satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha3module.c:480-493"
    status := .proven
    prop := ``c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_spec
    thm := some ``c_Modules_sha3module_c_sha3_shake_check_digest_length_L480_thm },
  { id := "c-wp-Modules-sha3module-c-SHAKE-get-digest-size-L573"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHAKE_get_digest_size"]
    statement := "SHAKE_get_digest_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:573-576"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHAKE_get_digest_size_L573_spec
    thm := some ``c_Modules_sha3module_c_SHAKE_get_digest_size_L573_thm },
  { id := "c-wp-Modules-sha3module-c-SHAKE-get-suffix-L579"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHAKE_get_suffix"]
    statement := "SHAKE_get_suffix satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha3module.c:579-583"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHAKE_get_suffix_L579_spec
    thm := some ``c_Modules_sha3module_c_SHAKE_get_suffix_L579_thm },
  { id := "c-wp-Modules-sha3module-c-sha3-free-L649"
    pyFile := "Modules/sha3module.c"
    pyFns := ["_sha3_free"]
    statement := "_sha3_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/sha3module.c:649-652"
    status := .proven
    prop := ``c_Modules_sha3module_c__sha3_free_L649_spec
    thm := some ``c_Modules_sha3module_c__sha3_free_L649_thm }
]

end PyLean.CWP.CWave5c
