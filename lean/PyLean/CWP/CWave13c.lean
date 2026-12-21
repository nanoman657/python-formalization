import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave13c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/codeobject.c:1695-1698` (`PyCode_GetVarnames`). -/
def c_Objects_codeobject_c_PyCode_GetVarnames_L1695_fn : CFunc :=
  { name := "PyCode_GetVarnames"
    pyFile := "Objects/codeobject.c"
    lineStart := 1695
    lineEnd := 1698
    params := ["code"]
    body := (.ret (.call "_PyCode_GetVarnames" [(.var "code")])) }

def c_Objects_codeobject_c_PyCode_GetVarnames_L1695_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    callCFuncRet c_Objects_codeobject_c_PyCode_GetVarnames_L1695_fn [a_code] h = (defaultCEnv "_PyCode_GetVarnames" [a_code] h).1

theorem c_Objects_codeobject_c_PyCode_GetVarnames_L1695_thm : c_Objects_codeobject_c_PyCode_GetVarnames_L1695_spec := by unfold c_Objects_codeobject_c_PyCode_GetVarnames_L1695_spec c_Objects_codeobject_c_PyCode_GetVarnames_L1695_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1710-1713` (`PyCode_GetCellvars`). -/
def c_Objects_codeobject_c_PyCode_GetCellvars_L1710_fn : CFunc :=
  { name := "PyCode_GetCellvars"
    pyFile := "Objects/codeobject.c"
    lineStart := 1710
    lineEnd := 1713
    params := ["code"]
    body := (.ret (.call "_PyCode_GetCellvars" [(.var "code")])) }

def c_Objects_codeobject_c_PyCode_GetCellvars_L1710_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    callCFuncRet c_Objects_codeobject_c_PyCode_GetCellvars_L1710_fn [a_code] h = (defaultCEnv "_PyCode_GetCellvars" [a_code] h).1

theorem c_Objects_codeobject_c_PyCode_GetCellvars_L1710_thm : c_Objects_codeobject_c_PyCode_GetCellvars_L1710_spec := by unfold c_Objects_codeobject_c_PyCode_GetCellvars_L1710_spec c_Objects_codeobject_c_PyCode_GetCellvars_L1710_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1725-1728` (`PyCode_GetFreevars`). -/
def c_Objects_codeobject_c_PyCode_GetFreevars_L1725_fn : CFunc :=
  { name := "PyCode_GetFreevars"
    pyFile := "Objects/codeobject.c"
    lineStart := 1725
    lineEnd := 1728
    params := ["code"]
    body := (.ret (.call "_PyCode_GetFreevars" [(.var "code")])) }

def c_Objects_codeobject_c_PyCode_GetFreevars_L1725_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    callCFuncRet c_Objects_codeobject_c_PyCode_GetFreevars_L1725_fn [a_code] h = (defaultCEnv "_PyCode_GetFreevars" [a_code] h).1

theorem c_Objects_codeobject_c_PyCode_GetFreevars_L1725_thm : c_Objects_codeobject_c_PyCode_GetFreevars_L1725_spec := by unfold c_Objects_codeobject_c_PyCode_GetFreevars_L1725_spec c_Objects_codeobject_c_PyCode_GetFreevars_L1725_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2017-2033` (`_PyCode_CheckNoInternalState`). -/
def c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn : CFunc :=
  { name := "_PyCode_CheckNoInternalState"
    pyFile := "Objects/codeobject.c"
    lineStart := 2017
    lineEnd := 2033
    params := ["co", "p_errmsg"]
    body := (.seq (.assignLocal "errmsg" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "co") "co_extra") (.int 0)) (.assignLocal "errmsg" (.str "only basic code objects are supported")) .nop) (.seq (.ifElse (.binop .ne (.var "errmsg") (.int 0)) (.seq (.ifElse (.binop .ne (.var "p_errmsg") (.int 0)) (.exprStmt (.var "errmsg")) .nop) (.ret (.int 0))) .nop) (.ret (.int 1))))) }

def c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat) (a_p_errmsg : CVal),
    (((evalBinOp .ne (h.fields o_co "co_extra") (.int 0))).truthy = true → ((evalBinOp .ne (.str "only basic code objects are supported") (.int 0))).truthy = true → ((evalBinOp .ne a_p_errmsg (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn [(.ptr o_co), a_p_errmsg] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_co "co_extra") (.int 0))).truthy = true → ((evalBinOp .ne (.str "only basic code objects are supported") (.int 0))).truthy = true → ((evalBinOp .ne a_p_errmsg (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn [(.ptr o_co), a_p_errmsg] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_co "co_extra") (.int 0))).truthy = true → ((evalBinOp .ne (.str "only basic code objects are supported") (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn [(.ptr o_co), a_p_errmsg] h = (.int 1))) ∧
    (((evalBinOp .ne (h.fields o_co "co_extra") (.int 0))).truthy = false → ((evalBinOp .ne (.int 0) (.int 0))).truthy = true → ((evalBinOp .ne a_p_errmsg (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn [(.ptr o_co), a_p_errmsg] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_co "co_extra") (.int 0))).truthy = false → ((evalBinOp .ne (.int 0) (.int 0))).truthy = true → ((evalBinOp .ne a_p_errmsg (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn [(.ptr o_co), a_p_errmsg] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_co "co_extra") (.int 0))).truthy = false → ((evalBinOp .ne (.int 0) (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn [(.ptr o_co), a_p_errmsg] h = (.int 1)))

theorem c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_thm : c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_spec := by unfold c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_spec c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2167-2174` (`_PyCode_ReturnsOnlyNone`). -/
def c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_fn : CFunc :=
  { name := "_PyCode_ReturnsOnlyNone"
    pyFile := "Objects/codeobject.c"
    lineStart := 2167
    lineEnd := 2174
    params := ["co"]
    body := (.seq (.callAssign "res" "code_returns_only_none" [(.var "co")]) (.ret (.var "res"))) }

def c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_spec : Prop :=
  ∀ (h : CHeap) (a_co : CVal),
    callCFuncRet c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_fn [a_co] h = (defaultCEnv "code_returns_only_none" [a_co] h).1

theorem c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_thm : c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_spec := by unfold c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_spec c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2246-2249` (`PyCode_GetCode`). -/
def c_Objects_codeobject_c_PyCode_GetCode_L2246_fn : CFunc :=
  { name := "PyCode_GetCode"
    pyFile := "Objects/codeobject.c"
    lineStart := 2246
    lineEnd := 2249
    params := ["co"]
    body := (.ret (.call "_PyCode_GetCode" [(.var "co")])) }

def c_Objects_codeobject_c_PyCode_GetCode_L2246_spec : Prop :=
  ∀ (h : CHeap) (a_co : CVal),
    callCFuncRet c_Objects_codeobject_c_PyCode_GetCode_L2246_fn [a_co] h = (defaultCEnv "_PyCode_GetCode" [a_co] h).1

theorem c_Objects_codeobject_c_PyCode_GetCode_L2246_thm : c_Objects_codeobject_c_PyCode_GetCode_L2246_spec := by unfold c_Objects_codeobject_c_PyCode_GetCode_L2246_spec c_Objects_codeobject_c_PyCode_GetCode_L2246_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2654-2658` (`code_getvarnames`). -/
def c_Objects_codeobject_c_code_getvarnames_L2654_fn : CFunc :=
  { name := "code_getvarnames"
    pyFile := "Objects/codeobject.c"
    lineStart := 2654
    lineEnd := 2658
    params := ["self", "closure"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "_PyCode_GetVarnames" [(.var "code")]))) }

def c_Objects_codeobject_c_code_getvarnames_L2654_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_codeobject_c_code_getvarnames_L2654_fn [a_self, a_closure] h = (defaultCEnv "_PyCode_GetVarnames" [a_self] h).1

theorem c_Objects_codeobject_c_code_getvarnames_L2654_thm : c_Objects_codeobject_c_code_getvarnames_L2654_spec := by unfold c_Objects_codeobject_c_code_getvarnames_L2654_spec c_Objects_codeobject_c_code_getvarnames_L2654_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2661-2665` (`code_getcellvars`). -/
def c_Objects_codeobject_c_code_getcellvars_L2661_fn : CFunc :=
  { name := "code_getcellvars"
    pyFile := "Objects/codeobject.c"
    lineStart := 2661
    lineEnd := 2665
    params := ["self", "closure"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "_PyCode_GetCellvars" [(.var "code")]))) }

def c_Objects_codeobject_c_code_getcellvars_L2661_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_codeobject_c_code_getcellvars_L2661_fn [a_self, a_closure] h = (defaultCEnv "_PyCode_GetCellvars" [a_self] h).1

theorem c_Objects_codeobject_c_code_getcellvars_L2661_thm : c_Objects_codeobject_c_code_getcellvars_L2661_spec := by unfold c_Objects_codeobject_c_code_getcellvars_L2661_spec c_Objects_codeobject_c_code_getcellvars_L2661_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2668-2672` (`code_getfreevars`). -/
def c_Objects_codeobject_c_code_getfreevars_L2668_fn : CFunc :=
  { name := "code_getfreevars"
    pyFile := "Objects/codeobject.c"
    lineStart := 2668
    lineEnd := 2672
    params := ["self", "closure"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "_PyCode_GetFreevars" [(.var "code")]))) }

def c_Objects_codeobject_c_code_getfreevars_L2668_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_codeobject_c_code_getfreevars_L2668_fn [a_self, a_closure] h = (defaultCEnv "_PyCode_GetFreevars" [a_self] h).1

theorem c_Objects_codeobject_c_code_getfreevars_L2668_thm : c_Objects_codeobject_c_code_getfreevars_L2668_spec := by unfold c_Objects_codeobject_c_code_getfreevars_L2668_spec c_Objects_codeobject_c_code_getfreevars_L2668_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2675-2680` (`code_getcodeadaptive`). -/
def c_Objects_codeobject_c_code_getcodeadaptive_L2675_fn : CFunc :=
  { name := "code_getcodeadaptive"
    pyFile := "Objects/codeobject.c"
    lineStart := 2675
    lineEnd := 2680
    params := ["self", "closure"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "PyBytes_FromStringAndSize" [(.field (.var "code") "co_code_adaptive"), (.binop .mul (.call "_Py_SIZE_impl" [(.var "code")]) (.opaque "sizeof__Py_CODEUNIT" []))]))) }

def c_Objects_codeobject_c_code_getcodeadaptive_L2675_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_codeobject_c_code_getcodeadaptive_L2675_fn [(.ptr o_self), a_closure] h = (defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "co_code_adaptive"), (evalBinOp .mul (defaultCEnv "_Py_SIZE_impl" [(.ptr o_self)] h).1 (.opaque "sizeof__Py_CODEUNIT" []))] (defaultCEnv "_Py_SIZE_impl" [(.ptr o_self)] h).2).1

theorem c_Objects_codeobject_c_code_getcodeadaptive_L2675_thm : c_Objects_codeobject_c_code_getcodeadaptive_L2675_spec := by unfold c_Objects_codeobject_c_code_getcodeadaptive_L2675_spec c_Objects_codeobject_c_code_getcodeadaptive_L2675_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2683-2687` (`code_getcode`). -/
def c_Objects_codeobject_c_code_getcode_L2683_fn : CFunc :=
  { name := "code_getcode"
    pyFile := "Objects/codeobject.c"
    lineStart := 2683
    lineEnd := 2687
    params := ["self", "closure"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "_PyCode_GetCode" [(.var "code")]))) }

def c_Objects_codeobject_c_code_getcode_L2683_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_codeobject_c_code_getcode_L2683_fn [a_self, a_closure] h = (defaultCEnv "_PyCode_GetCode" [a_self] h).1

theorem c_Objects_codeobject_c_code_getcode_L2683_thm : c_Objects_codeobject_c_code_getcode_L2683_spec := by unfold c_Objects_codeobject_c_code_getcode_L2683_spec c_Objects_codeobject_c_code_getcode_L2683_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2714-2718` (`code_linesiterator`). -/
def c_Objects_codeobject_c_code_linesiterator_L2714_fn : CFunc :=
  { name := "code_linesiterator"
    pyFile := "Objects/codeobject.c"
    lineStart := 2714
    lineEnd := 2718
    params := ["self", "_unused_args"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "new_linesiterator" [(.var "code")]))) }

def c_Objects_codeobject_c_code_linesiterator_L2714_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_args : CVal),
    callCFuncRet c_Objects_codeobject_c_code_linesiterator_L2714_fn [a_self, a__unused_args] h = (defaultCEnv "new_linesiterator" [a_self] h).1

theorem c_Objects_codeobject_c_code_linesiterator_L2714_thm : c_Objects_codeobject_c_code_linesiterator_L2714_spec := by unfold c_Objects_codeobject_c_code_linesiterator_L2714_spec c_Objects_codeobject_c_code_linesiterator_L2714_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2721-2725` (`code_branchesiterator`). -/
def c_Objects_codeobject_c_code_branchesiterator_L2721_fn : CFunc :=
  { name := "code_branchesiterator"
    pyFile := "Objects/codeobject.c"
    lineStart := 2721
    lineEnd := 2725
    params := ["self", "_unused_args"]
    body := (.seq (.assignLocal "code" (.var "self")) (.ret (.call "_PyInstrumentation_BranchesIterator" [(.var "code")]))) }

def c_Objects_codeobject_c_code_branchesiterator_L2721_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_args : CVal),
    callCFuncRet c_Objects_codeobject_c_code_branchesiterator_L2721_fn [a_self, a__unused_args] h = (defaultCEnv "_PyInstrumentation_BranchesIterator" [a_self] h).1

theorem c_Objects_codeobject_c_code_branchesiterator_L2721_thm : c_Objects_codeobject_c_code_branchesiterator_L2721_spec := by unfold c_Objects_codeobject_c_code_branchesiterator_L2721_spec c_Objects_codeobject_c_code_branchesiterator_L2721_fn; c_wp

/-- Mirror of `Objects/codeobject.c:2854-2862` (`code__varname_from_oparg_impl`). -/
def c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_fn : CFunc :=
  { name := "code__varname_from_oparg_impl"
    pyFile := "Objects/codeobject.c"
    lineStart := 2854
    lineEnd := 2862
    params := ["self", "oparg"]
    body := (.seq (.callAssign "name" "PyTuple_GetItem" [(.field (.var "self") "co_localsplusnames"), (.var "oparg")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "name")])))) }

def c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_oparg : CVal),
    (((evalBinOp .eq (defaultCEnv "PyTuple_GetItem" [(h.fields o_self "co_localsplusnames"), a_oparg] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_fn [(.ptr o_self), a_oparg] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyTuple_GetItem" [(h.fields o_self "co_localsplusnames"), a_oparg] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_fn [(.ptr o_self), a_oparg] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "PyTuple_GetItem" [(h.fields o_self "co_localsplusnames"), a_oparg] h).1] (defaultCEnv "PyTuple_GetItem" [(h.fields o_self "co_localsplusnames"), a_oparg] h).2).1))

theorem c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_thm : c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_spec := by unfold c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_spec c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_fn; c_wp

/-- Mirror of `Objects/codeobject.c:3255-3266` (`_PyCode_Init`). -/
def c_Objects_codeobject_c__PyCode_Init_L3255_fn : CFunc :=
  { name := "_PyCode_Init"
    pyFile := "Objects/codeobject.c"
    lineStart := 3255
    lineEnd := 3266
    params := ["interp"]
    body := (.ret (.opaque "compound_lit" [])) }

def c_Objects_codeobject_c__PyCode_Init_L3255_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    callCFuncRet c_Objects_codeobject_c__PyCode_Init_L3255_fn [a_interp] h = (.opaque "compound_lit" [])

theorem c_Objects_codeobject_c__PyCode_Init_L3255_thm : c_Objects_codeobject_c__PyCode_Init_L3255_spec := by unfold c_Objects_codeobject_c__PyCode_Init_L3255_spec c_Objects_codeobject_c__PyCode_Init_L3255_fn; c_wp

/-- Mirror of `Python/instrumentation.c:180-186` (`opcode_has_event`). -/
def c_Python_instrumentation_c_opcode_has_event_L180_fn : CFunc :=
  { name := "opcode_has_event"
    pyFile := "Python/instrumentation.c"
    lineStart := 180
    lineEnd := 186
    params := ["opcode"]
    body := (.ret (.binop .and (.binop .ne (.var "opcode") (.int 253)) (.binop .gt (.index (.var "INSTRUMENTED_OPCODES") (.var "opcode")) (.int 0)))) }

def c_Python_instrumentation_c_opcode_has_event_L180_spec : Prop :=
  ∀ (h : CHeap) (i_opcode : Int),
    callCFuncRet c_Python_instrumentation_c_opcode_has_event_L180_fn [(.int i_opcode)] h = (evalBinOp .and (evalBinOp .ne (.int i_opcode) (.int 253)) (evalBinOp .gt (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) (.int 0)))

theorem c_Python_instrumentation_c_opcode_has_event_L180_thm : c_Python_instrumentation_c_opcode_has_event_L180_spec := by unfold c_Python_instrumentation_c_opcode_has_event_L180_spec c_Python_instrumentation_c_opcode_has_event_L180_fn; c_wp

/-- Mirror of `Python/instrumentation.c:189-192` (`_PyCode_Deinstrument`). -/
def c_Python_instrumentation_c__PyCode_Deinstrument_L189_fn : CFunc :=
  { name := "_PyCode_Deinstrument"
    pyFile := "Python/instrumentation.c"
    lineStart := 189
    lineEnd := 192
    params := ["opcode"]
    body := (.ret (.index (.var "DE_INSTRUMENT") (.var "opcode"))) }

def c_Python_instrumentation_c__PyCode_Deinstrument_L189_spec : Prop :=
  ∀ (h : CHeap) (i_opcode : Int),
    callCFuncRet c_Python_instrumentation_c__PyCode_Deinstrument_L189_fn [(.int i_opcode)] h = (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv])

theorem c_Python_instrumentation_c__PyCode_Deinstrument_L189_thm : c_Python_instrumentation_c__PyCode_Deinstrument_L189_spec := by unfold c_Python_instrumentation_c__PyCode_Deinstrument_L189_spec c_Python_instrumentation_c__PyCode_Deinstrument_L189_fn; c_wp

/-- Mirror of `Objects/codeobject.c:381-386` (`_Py_set_localsplus_info`). -/
def c_Objects_codeobject_c__Py_set_localsplus_info_L381_fn : CFunc :=
  { name := "_Py_set_localsplus_info"
    pyFile := "Objects/codeobject.c"
    lineStart := 381
    lineEnd := 386
    params := ["offset", "name", "kind", "names", "kinds"]
    body := (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "names"), (.var "offset"), (.call "_Py_NewRef" [(.var "name")])])) (.exprStmt (.call "_PyLocals_SetKind" [(.var "kinds"), (.var "offset"), (.var "kind")]))) }

def c_Objects_codeobject_c__Py_set_localsplus_info_L381_spec : Prop :=
  ∀ (h : CHeap) (a_offset : CVal) (a_name : CVal) (a_kind : CVal) (a_names : CVal) (a_kinds : CVal),
    (callCFuncHeap c_Objects_codeobject_c__Py_set_localsplus_info_L381_fn [a_offset, a_name, a_kind, a_names, a_kinds] h).fields = ((defaultCEnv "_PyLocals_SetKind" [a_kinds, a_offset, a_kind] (defaultCEnv "PyTuple_SET_ITEM" [a_names, a_offset, (defaultCEnv "_Py_NewRef" [a_name] h).1] (defaultCEnv "_Py_NewRef" [a_name] h).2).2).2).fields ∧
    (callCFuncHeap c_Objects_codeobject_c__Py_set_localsplus_info_L381_fn [a_offset, a_name, a_kind, a_names, a_kinds] h).exc = ((defaultCEnv "_PyLocals_SetKind" [a_kinds, a_offset, a_kind] (defaultCEnv "PyTuple_SET_ITEM" [a_names, a_offset, (defaultCEnv "_Py_NewRef" [a_name] h).1] (defaultCEnv "_Py_NewRef" [a_name] h).2).2).2).exc

theorem c_Objects_codeobject_c__Py_set_localsplus_info_L381_thm : c_Objects_codeobject_c__Py_set_localsplus_info_L381_spec := by unfold c_Objects_codeobject_c__Py_set_localsplus_info_L381_spec c_Objects_codeobject_c__Py_set_localsplus_info_L381_fn; c_wp

/-- Mirror of `Objects/codeobject.c:612-621` (`scan_signed_varint`). -/
def c_Objects_codeobject_c_scan_signed_varint_L612_fn : CFunc :=
  { name := "scan_signed_varint"
    pyFile := "Objects/codeobject.c"
    lineStart := 612
    lineEnd := 621
    params := ["ptr"]
    body := (.seq (.callAssign "uval" "scan_varint" [(.var "ptr")]) (.ifElse (.binop .band (.var "uval") (.int 1)) (.ret (.unop .neg (.binop .shr (.var "uval") (.int 1)))) (.ret (.binop .shr (.var "uval") (.int 1))))) }

def c_Objects_codeobject_c_scan_signed_varint_L612_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal),
    (((evalBinOp .band (defaultCEnv "scan_varint" [a_ptr] h).1 (.int 1))).truthy = true → (callCFuncRet c_Objects_codeobject_c_scan_signed_varint_L612_fn [a_ptr] h = (evalUnOp .neg (evalBinOp .shr (defaultCEnv "scan_varint" [a_ptr] h).1 (.int 1))))) ∧
    (((evalBinOp .band (defaultCEnv "scan_varint" [a_ptr] h).1 (.int 1))).truthy = false → (callCFuncRet c_Objects_codeobject_c_scan_signed_varint_L612_fn [a_ptr] h = (evalBinOp .shr (defaultCEnv "scan_varint" [a_ptr] h).1 (.int 1))))

theorem c_Objects_codeobject_c_scan_signed_varint_L612_thm : c_Objects_codeobject_c_scan_signed_varint_L612_spec := by unfold c_Objects_codeobject_c_scan_signed_varint_L612_spec c_Objects_codeobject_c_scan_signed_varint_L612_fn; c_wp

/-- Mirror of `Objects/codeobject.c:923-938` (`PyUnstable_Code_New`). -/
def c_Objects_codeobject_c_PyUnstable_Code_New_L923_fn : CFunc :=
  { name := "PyUnstable_Code_New"
    pyFile := "Objects/codeobject.c"
    lineStart := 923
    lineEnd := 938
    params := ["argcount", "kwonlyargcount", "nlocals", "stacksize", "flags", "code", "consts", "names", "varnames", "freevars", "cellvars", "filename", "name", "qualname", "firstlineno", "linetable", "exceptiontable"]
    body := (.ret (.call "PyCode_NewWithPosOnlyArgs" [(.var "argcount"), (.int 0), (.var "kwonlyargcount"), (.var "nlocals"), (.var "stacksize"), (.var "flags"), (.var "code")])) }

def c_Objects_codeobject_c_PyUnstable_Code_New_L923_spec : Prop :=
  ∀ (h : CHeap) (a_argcount : CVal) (a_kwonlyargcount : CVal) (a_nlocals : CVal) (a_stacksize : CVal) (a_flags : CVal) (a_code : CVal) (a_consts : CVal) (a_names : CVal) (a_varnames : CVal) (a_freevars : CVal) (a_cellvars : CVal) (a_filename : CVal) (a_name : CVal) (a_qualname : CVal) (a_firstlineno : CVal) (a_linetable : CVal) (a_exceptiontable : CVal),
    callCFuncRet c_Objects_codeobject_c_PyUnstable_Code_New_L923_fn [a_argcount, a_kwonlyargcount, a_nlocals, a_stacksize, a_flags, a_code, a_consts, a_names, a_varnames, a_freevars, a_cellvars, a_filename, a_name, a_qualname, a_firstlineno, a_linetable, a_exceptiontable] h = (defaultCEnv "PyCode_NewWithPosOnlyArgs" [a_argcount, (.int 0), a_kwonlyargcount, a_nlocals, a_stacksize, a_flags, a_code] h).1

theorem c_Objects_codeobject_c_PyUnstable_Code_New_L923_thm : c_Objects_codeobject_c_PyUnstable_Code_New_L923_spec := by unfold c_Objects_codeobject_c_PyUnstable_Code_New_L923_spec c_Objects_codeobject_c_PyUnstable_Code_New_L923_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1095-1098` (`is_no_line_marker`). -/
def c_Objects_codeobject_c_is_no_line_marker_L1095_fn : CFunc :=
  { name := "is_no_line_marker"
    pyFile := "Objects/codeobject.c"
    lineStart := 1095
    lineEnd := 1098
    params := ["b"]
    body := (.ret (.binop .eq (.binop .shr (.var "b") (.int 3)) (.int 31))) }

def c_Objects_codeobject_c_is_no_line_marker_L1095_spec : Prop :=
  ∀ (h : CHeap) (a_b : CVal),
    callCFuncRet c_Objects_codeobject_c_is_no_line_marker_L1095_fn [a_b] h = (evalBinOp .eq (evalBinOp .shr a_b (.int 3)) (.int 31))

theorem c_Objects_codeobject_c_is_no_line_marker_L1095_thm : c_Objects_codeobject_c_is_no_line_marker_L1095_spec := by unfold c_Objects_codeobject_c_is_no_line_marker_L1095_spec c_Objects_codeobject_c_is_no_line_marker_L1095_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1150-1159` (`read_signed_varint`). -/
def c_Objects_codeobject_c_read_signed_varint_L1150_fn : CFunc :=
  { name := "read_signed_varint"
    pyFile := "Objects/codeobject.c"
    lineStart := 1150
    lineEnd := 1159
    params := ["bounds"]
    body := (.seq (.callAssign "uval" "read_varint" [(.var "bounds")]) (.ifElse (.binop .band (.var "uval") (.int 1)) (.ret (.unop .neg (.binop .shr (.var "uval") (.int 1)))) (.ret (.binop .shr (.var "uval") (.int 1))))) }

def c_Objects_codeobject_c_read_signed_varint_L1150_spec : Prop :=
  ∀ (h : CHeap) (a_bounds : CVal),
    (((evalBinOp .band (defaultCEnv "read_varint" [a_bounds] h).1 (.int 1))).truthy = true → (callCFuncRet c_Objects_codeobject_c_read_signed_varint_L1150_fn [a_bounds] h = (evalUnOp .neg (evalBinOp .shr (defaultCEnv "read_varint" [a_bounds] h).1 (.int 1))))) ∧
    (((evalBinOp .band (defaultCEnv "read_varint" [a_bounds] h).1 (.int 1))).truthy = false → (callCFuncRet c_Objects_codeobject_c_read_signed_varint_L1150_fn [a_bounds] h = (evalBinOp .shr (defaultCEnv "read_varint" [a_bounds] h).1 (.int 1))))

theorem c_Objects_codeobject_c_read_signed_varint_L1150_thm : c_Objects_codeobject_c_read_signed_varint_L1150_spec := by unfold c_Objects_codeobject_c_read_signed_varint_L1150_spec c_Objects_codeobject_c_read_signed_varint_L1150_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1256-1273` (`PyCode_Addr2Location`). -/
def c_Objects_codeobject_c_PyCode_Addr2Location_L1256_fn : CFunc :=
  { name := "PyCode_Addr2Location"
    pyFile := "Objects/codeobject.c"
    lineStart := 1256
    lineEnd := 1273
    params := ["co", "addrq", "start_line", "start_column", "end_line", "end_column"]
    body := (.seq (.ifElse (.binop .lt (.var "addrq") (.int 0)) (.seq (.exprStmt (.field (.var "co") "co_firstlineno")) (.seq (.exprStmt (.int 0)) (.ret (.int 1)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "co"), (.unop .addr (.var "bounds"))])) (.seq (.exprStmt (.call "_PyCode_CheckLineNumber" [(.var "addrq"), (.unop .addr (.var "bounds"))])) (.seq (.exprStmt (.call "retreat" [(.unop .addr (.var "bounds"))])) (.seq (.exprStmt (.call "advance_with_locations" [(.unop .addr (.var "bounds")), (.var "end_line"), (.var "start_column"), (.var "end_column")])) (.seq (.exprStmt (.field (.var "bounds") "ar_line")) (.ret (.int 1))))))))) }

def c_Objects_codeobject_c_PyCode_Addr2Location_L1256_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat) (a_addrq : CVal) (a_start_line : CVal) (a_start_column : CVal) (a_end_line : CVal) (a_end_column : CVal),
    (((evalBinOp .lt a_addrq (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_PyCode_Addr2Location_L1256_fn [(.ptr o_co), a_addrq, a_start_line, a_start_column, a_end_line, a_end_column] h = (.int 1))) ∧
    (((evalBinOp .lt a_addrq (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_PyCode_Addr2Location_L1256_fn [(.ptr o_co), a_addrq, a_start_line, a_start_column, a_end_line, a_end_column] h = (.int 1)))

theorem c_Objects_codeobject_c_PyCode_Addr2Location_L1256_thm : c_Objects_codeobject_c_PyCode_Addr2Location_L1256_spec := by unfold c_Objects_codeobject_c_PyCode_Addr2Location_L1256_spec c_Objects_codeobject_c_PyCode_Addr2Location_L1256_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1282-1290` (`_PyLineTable_PreviousAddressRange`). -/
def c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_fn : CFunc :=
  { name := "_PyLineTable_PreviousAddressRange"
    pyFile := "Objects/codeobject.c"
    lineStart := 1282
    lineEnd := 1290
    params := ["range"]
    body := (.seq (.ifElse (.binop .le (.field (.var "range") "ar_start") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "retreat" [(.var "range")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 1))))) }

def c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_spec : Prop :=
  ∀ (h : CHeap) (o_range : Nat),
    (((evalBinOp .le (h.fields o_range "ar_start") (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_fn [(.ptr o_range)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_range "ar_start") (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_fn [(.ptr o_range)] h = (.int 1)))

theorem c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_thm : c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_spec := by unfold c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_spec c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_fn; c_wp

/-- Mirror of `Python/instrumentation.c:195-200` (`is_instrumented`). -/
def c_Python_instrumentation_c_is_instrumented_L195_fn : CFunc :=
  { name := "is_instrumented"
    pyFile := "Python/instrumentation.c"
    lineStart := 195
    lineEnd := 200
    params := ["opcode"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 17))])) (.ret (.binop .and (.binop .lt (.var "opcode") (.int 254)) (.binop .ge (.var "opcode") (.int 233)))))) }

def c_Python_instrumentation_c_is_instrumented_L195_spec : Prop :=
  ∀ (h : CHeap) (a_opcode : CVal),
    callCFuncRet c_Python_instrumentation_c_is_instrumented_L195_fn [a_opcode] h = (evalBinOp .and (evalBinOp .lt a_opcode (.int 254)) (evalBinOp .ge a_opcode (.int 233)))

theorem c_Python_instrumentation_c_is_instrumented_L195_thm : c_Python_instrumentation_c_is_instrumented_L195_spec := by unfold c_Python_instrumentation_c_is_instrumented_L195_spec c_Python_instrumentation_c_is_instrumented_L195_fn; c_wp

/-- Mirror of `Python/instrumentation.c:309-318` (`compute_line_delta`). -/
def c_Python_instrumentation_c_compute_line_delta_L309_fn : CFunc :=
  { name := "compute_line_delta"
    pyFile := "Python/instrumentation.c"
    lineStart := 309
    lineEnd := 318
    params := ["code", "line"]
    body := (.seq (.ifElse (.binop .lt (.var "line") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "line") (.unop .neg (.int 1)))])) (.ret (.unop .neg (.int 2)))) .nop) (.seq (.assignLocal "delta" (.binop .sub (.var "line") (.field (.var "code") "co_firstlineno"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "delta") (.unop .neg (.int 2)))])) (.ret (.var "delta"))))) }

def c_Python_instrumentation_c_compute_line_delta_L309_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_line : CVal),
    (((evalBinOp .lt a_line (.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_compute_line_delta_L309_fn [(.ptr o_code), a_line] h = (evalUnOp .neg (.int 2)))) ∧
    (((evalBinOp .lt a_line (.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_compute_line_delta_L309_fn [(.ptr o_code), a_line] h = (evalBinOp .sub a_line (h.fields o_code "co_firstlineno"))))

theorem c_Python_instrumentation_c_compute_line_delta_L309_thm : c_Python_instrumentation_c_compute_line_delta_L309_spec := by unfold c_Python_instrumentation_c_compute_line_delta_L309_spec c_Python_instrumentation_c_compute_line_delta_L309_fn; c_wp

/-- Mirror of `Python/instrumentation.c:321-328` (`compute_line`). -/
def c_Python_instrumentation_c_compute_line_L321_fn : CFunc :=
  { name := "compute_line"
    pyFile := "Python/instrumentation.c"
    lineStart := 321
    lineEnd := 328
    params := ["code", "line_delta"]
    body := (.seq (.ifElse (.binop .eq (.var "line_delta") (.unop .neg (.int 2))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "line_delta") (.unop .neg (.int 2)))])) (.ret (.binop .add (.field (.var "code") "co_firstlineno") (.var "line_delta"))))) }

def c_Python_instrumentation_c_compute_line_L321_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_line_delta : CVal),
    (((evalBinOp .eq a_line_delta (evalUnOp .neg (.int 2)))).truthy = true → (callCFuncRet c_Python_instrumentation_c_compute_line_L321_fn [(.ptr o_code), a_line_delta] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_line_delta (evalUnOp .neg (.int 2)))).truthy = false → (callCFuncRet c_Python_instrumentation_c_compute_line_L321_fn [(.ptr o_code), a_line_delta] h = (evalBinOp .add (h.fields o_code "co_firstlineno") a_line_delta)))

theorem c_Python_instrumentation_c_compute_line_L321_thm : c_Python_instrumentation_c_compute_line_L321_spec := by unfold c_Python_instrumentation_c_compute_line_L321_spec c_Python_instrumentation_c_compute_line_L321_fn; c_wp

/-- Mirror of `Python/instrumentation.c:331-337` (`_PyInstruction_GetLength`). -/
def c_Python_instrumentation_c__PyInstruction_GetLength_L331_fn : CFunc :=
  { name := "_PyInstruction_GetLength"
    pyFile := "Python/instrumentation.c"
    lineStart := 331
    lineEnd := 337
    params := ["code", "offset"]
    body := (.seq (.callAssign "inst" "_Py_GetBaseCodeUnit" [(.var "code"), (.var "offset")]) (.ret (.binop .add (.int 1) (.index (.var "_PyOpcode_Caches") (.field (.field (.var "inst") "op") "code"))))) }

def c_Python_instrumentation_c__PyInstruction_GetLength_L331_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (a_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyInstruction_GetLength_L331_fn [a_code, a_offset] h = (evalBinOp .add (.int 1) (match .null, (match (match (defaultCEnv "_Py_GetBaseCodeUnit" [a_code, a_offset] h).1 with | CVal.ptr o => (defaultCEnv "_Py_GetBaseCodeUnit" [a_code, a_offset] h).2.fields o "op" | v => CVal.opaque "field:op" [v]) with | CVal.ptr o => (defaultCEnv "_Py_GetBaseCodeUnit" [a_code, a_offset] h).2.fields o "code" | v => CVal.opaque "field:code" [v]) with | CVal.ptr o, CVal.int i => (defaultCEnv "_Py_GetBaseCodeUnit" [a_code, a_offset] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv]))

theorem c_Python_instrumentation_c__PyInstruction_GetLength_L331_thm : c_Python_instrumentation_c__PyInstruction_GetLength_L331_spec := by unfold c_Python_instrumentation_c__PyInstruction_GetLength_L331_spec c_Python_instrumentation_c__PyInstruction_GetLength_L331_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1015-1021` (`most_significant_bit`). -/
def c_Python_instrumentation_c_most_significant_bit_L1015_fn : CFunc :=
  { name := "most_significant_bit"
    pyFile := "Python/instrumentation.c"
    lineStart := 1015
    lineEnd := 1021
    params := ["bits"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "bits") (.int 0))])) (.seq (.ifElse (.binop .gt (.var "bits") (.int 15)) (.ret (.binop .add (.index (.var "MOST_SIGNIFICANT_BITS") (.binop .shr (.var "bits") (.int 4))) (.int 4))) .nop) (.ret (.index (.var "MOST_SIGNIFICANT_BITS") (.var "bits"))))) }

def c_Python_instrumentation_c_most_significant_bit_L1015_spec : Prop :=
  ∀ (h : CHeap) (i_bits : Int),
    (((evalBinOp .gt (.int i_bits) (.int 15))).truthy = true → (callCFuncRet c_Python_instrumentation_c_most_significant_bit_L1015_fn [(.int i_bits)] h = (evalBinOp .add (match .null, (evalBinOp .shr (.int i_bits) (.int 4)) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) (.int 4)))) ∧
    (((evalBinOp .gt (.int i_bits) (.int 15))).truthy = false → (callCFuncRet c_Python_instrumentation_c_most_significant_bit_L1015_fn [(.int i_bits)] h = (match .null, (.int i_bits) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv])))

theorem c_Python_instrumentation_c_most_significant_bit_L1015_thm : c_Python_instrumentation_c_most_significant_bit_L1015_spec := by unfold c_Python_instrumentation_c_most_significant_bit_L1015_spec c_Python_instrumentation_c_most_significant_bit_L1015_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1073-1077` (`is_version_up_to_date`). -/
def c_Python_instrumentation_c_is_version_up_to_date_L1073_fn : CFunc :=
  { name := "is_version_up_to_date"
    pyFile := "Python/instrumentation.c"
    lineStart := 1073
    lineEnd := 1077
    params := ["code", "interp"]
    body := (.ret (.binop .eq (.call "global_version" [(.var "interp")]) (.field (.var "code") "_co_instrumentation_version"))) }

def c_Python_instrumentation_c_is_version_up_to_date_L1073_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_interp : CVal),
    callCFuncRet c_Python_instrumentation_c_is_version_up_to_date_L1073_fn [(.ptr o_code), a_interp] h = (evalBinOp .eq (defaultCEnv "global_version" [a_interp] h).1 ((defaultCEnv "global_version" [a_interp] h).2.fields o_code "_co_instrumentation_version"))

theorem c_Python_instrumentation_c_is_version_up_to_date_L1073_thm : c_Python_instrumentation_c_is_version_up_to_date_L1073_spec := by unfold c_Python_instrumentation_c_is_version_up_to_date_L1073_spec c_Python_instrumentation_c_is_version_up_to_date_L1073_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1091-1099` (`debug_check_sanity`). -/
def c_Python_instrumentation_c_debug_check_sanity_L1091_fn : CFunc :=
  { name := "debug_check_sanity"
    pyFile := "Python/instrumentation.c"
    lineStart := 1091
    lineEnd := 1099
    params := ["interp", "code"]
    body := (.seq (.assignLocal "res" (.binop .and (.call "is_version_up_to_date" [(.var "code"), (.var "interp")]) (.call "instrumentation_cross_checks" [(.var "interp"), (.var "code")]))) (.ret (.var "res"))) }

def c_Python_instrumentation_c_debug_check_sanity_L1091_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_code : CVal),
    callCFuncRet c_Python_instrumentation_c_debug_check_sanity_L1091_fn [a_interp, a_code] h = (evalBinOp .and (defaultCEnv "is_version_up_to_date" [a_code, a_interp] h).1 (defaultCEnv "instrumentation_cross_checks" [a_interp, a_code] (defaultCEnv "is_version_up_to_date" [a_code, a_interp] h).2).1)

theorem c_Python_instrumentation_c_debug_check_sanity_L1091_thm : c_Python_instrumentation_c_debug_check_sanity_L1091_spec := by unfold c_Python_instrumentation_c_debug_check_sanity_L1091_spec c_Python_instrumentation_c_debug_check_sanity_L1091_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1245-1251` (`_Py_call_instrumentation`). -/
def c_Python_instrumentation_c__Py_call_instrumentation_L1245_fn : CFunc :=
  { name := "_Py_call_instrumentation"
    pyFile := "Python/instrumentation.c"
    lineStart := 1245
    lineEnd := 1251
    params := ["tstate", "event", "frame", "instr"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0)])) (.ret (.call "call_instrumentation_vector" [(.var "instr"), (.var "tstate"), (.var "event"), (.var "frame"), (.var "instr"), (.int 2), (.var "args")]))) }

def c_Python_instrumentation_c__Py_call_instrumentation_L1245_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_event : CVal) (a_frame : CVal) (a_instr : CVal),
    callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_L1245_fn [a_tstate, a_event, a_frame, a_instr] h = (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, (.int 2), (.opaque "init_list" [(.int 0), (.int 0), (.int 0)])] h).1

theorem c_Python_instrumentation_c__Py_call_instrumentation_L1245_thm : c_Python_instrumentation_c__Py_call_instrumentation_L1245_spec := by unfold c_Python_instrumentation_c__Py_call_instrumentation_L1245_spec c_Python_instrumentation_c__Py_call_instrumentation_L1245_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1254-1260` (`_Py_call_instrumentation_arg`). -/
def c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_fn : CFunc :=
  { name := "_Py_call_instrumentation_arg"
    pyFile := "Python/instrumentation.c"
    lineStart := 1254
    lineEnd := 1260
    params := ["tstate", "event", "frame", "instr", "arg"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "arg")])) (.ret (.call "call_instrumentation_vector" [(.var "instr"), (.var "tstate"), (.var "event"), (.var "frame"), (.var "instr"), (.int 3), (.var "args")]))) }

def c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_event : CVal) (a_frame : CVal) (a_instr : CVal) (a_arg : CVal),
    callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_fn [a_tstate, a_event, a_frame, a_instr, a_arg] h = (defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, a_frame, a_instr, (.int 3), (.opaque "init_list" [(.int 0), (.int 0), (.int 0), a_arg])] h).1

theorem c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_thm : c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_spec := by unfold c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_spec c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2718-2724` (`_PyMonitoring_FirePyStartEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_fn : CFunc :=
  { name := "_PyMonitoring_FirePyStartEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2718
    lineEnd := 2724
    params := ["state", "codelike", "offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0)])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 2), (.int 0)])))) }

def c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0)]), (.int 2), (.int 0)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_thm : c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_spec c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_fn; c_wp

/-- Mirror of `Python/instrumentation.c:2727-2733` (`_PyMonitoring_FirePyResumeEvent`). -/
def c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_fn : CFunc :=
  { name := "_PyMonitoring_FirePyResumeEvent"
    pyFile := "Python/instrumentation.c"
    lineStart := 2727
    lineEnd := 2733
    params := ["state", "codelike", "offset"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "state") "active")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0)])) (.ret (.call "capi_call_instrumentation" [(.var "state"), (.var "codelike"), (.var "offset"), (.var "args"), (.int 2), (.int 1)])))) }

def c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal),
    callCFuncRet c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_fn [(.ptr o_state), a_codelike, a_offset] h = (defaultCEnv "capi_call_instrumentation" [(.ptr o_state), a_codelike, a_offset, (.opaque "init_list" [(.int 0), (.int 0), (.int 0)]), (.int 2), (.int 1)] h).1

theorem c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_thm : c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_spec := by unfold c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_spec c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-codeobject-c-PyCode-GetVarnames-L1695"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_GetVarnames"]
    statement := "PyCode_GetVarnames satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1695-1698"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_GetVarnames_L1695_spec
    thm := some ``c_Objects_codeobject_c_PyCode_GetVarnames_L1695_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetCellvars-L1710"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_GetCellvars"]
    statement := "PyCode_GetCellvars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1710-1713"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_GetCellvars_L1710_spec
    thm := some ``c_Objects_codeobject_c_PyCode_GetCellvars_L1710_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetFreevars-L1725"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_GetFreevars"]
    statement := "PyCode_GetFreevars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1725-1728"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_GetFreevars_L1725_spec
    thm := some ``c_Objects_codeobject_c_PyCode_GetFreevars_L1725_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-CheckNoInternalState-L2017"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_CheckNoInternalState"]
    statement := "_PyCode_CheckNoInternalState satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/codeobject.c:2017-2033"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_spec
    thm := some ``c_Objects_codeobject_c__PyCode_CheckNoInternalState_L2017_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-ReturnsOnlyNone-L2167"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_ReturnsOnlyNone"]
    statement := "_PyCode_ReturnsOnlyNone satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2167-2174"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_spec
    thm := some ``c_Objects_codeobject_c__PyCode_ReturnsOnlyNone_L2167_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetCode-L2246"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_GetCode"]
    statement := "PyCode_GetCode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2246-2249"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_GetCode_L2246_spec
    thm := some ``c_Objects_codeobject_c_PyCode_GetCode_L2246_thm },
  { id := "c-wp-Objects-codeobject-c-code-getvarnames-L2654"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_getvarnames"]
    statement := "code_getvarnames satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2654-2658"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_getvarnames_L2654_spec
    thm := some ``c_Objects_codeobject_c_code_getvarnames_L2654_thm },
  { id := "c-wp-Objects-codeobject-c-code-getcellvars-L2661"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_getcellvars"]
    statement := "code_getcellvars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2661-2665"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_getcellvars_L2661_spec
    thm := some ``c_Objects_codeobject_c_code_getcellvars_L2661_thm },
  { id := "c-wp-Objects-codeobject-c-code-getfreevars-L2668"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_getfreevars"]
    statement := "code_getfreevars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2668-2672"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_getfreevars_L2668_spec
    thm := some ``c_Objects_codeobject_c_code_getfreevars_L2668_thm },
  { id := "c-wp-Objects-codeobject-c-code-getcodeadaptive-L2675"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_getcodeadaptive"]
    statement := "code_getcodeadaptive satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2675-2680"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_getcodeadaptive_L2675_spec
    thm := some ``c_Objects_codeobject_c_code_getcodeadaptive_L2675_thm },
  { id := "c-wp-Objects-codeobject-c-code-getcode-L2683"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_getcode"]
    statement := "code_getcode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2683-2687"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_getcode_L2683_spec
    thm := some ``c_Objects_codeobject_c_code_getcode_L2683_thm },
  { id := "c-wp-Objects-codeobject-c-code-linesiterator-L2714"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_linesiterator"]
    statement := "code_linesiterator satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2714-2718"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_linesiterator_L2714_spec
    thm := some ``c_Objects_codeobject_c_code_linesiterator_L2714_thm },
  { id := "c-wp-Objects-codeobject-c-code-branchesiterator-L2721"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_branchesiterator"]
    statement := "code_branchesiterator satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:2721-2725"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_branchesiterator_L2721_spec
    thm := some ``c_Objects_codeobject_c_code_branchesiterator_L2721_thm },
  { id := "c-wp-Objects-codeobject-c-code-varname-from-oparg-impl-L2854"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code__varname_from_oparg_impl"]
    statement := "code__varname_from_oparg_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:2854-2862"
    status := .proven
    prop := ``c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_spec
    thm := some ``c_Objects_codeobject_c_code__varname_from_oparg_impl_L2854_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-Init-L3255"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_Init"]
    statement := "_PyCode_Init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:3255-3266"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_Init_L3255_spec
    thm := some ``c_Objects_codeobject_c__PyCode_Init_L3255_thm },
  { id := "c-wp-Python-instrumentation-c-opcode-has-event-L180"
    pyFile := "Python/instrumentation.c"
    pyFns := ["opcode_has_event"]
    statement := "opcode_has_event satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:180-186"
    status := .proven
    prop := ``c_Python_instrumentation_c_opcode_has_event_L180_spec
    thm := some ``c_Python_instrumentation_c_opcode_has_event_L180_thm },
  { id := "c-wp-Python-instrumentation-c-PyCode-Deinstrument-L189"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyCode_Deinstrument"]
    statement := "_PyCode_Deinstrument satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:189-192"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyCode_Deinstrument_L189_spec
    thm := some ``c_Python_instrumentation_c__PyCode_Deinstrument_L189_thm },
  { id := "c-wp-Objects-codeobject-c-Py-set-localsplus-info-L381"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_Py_set_localsplus_info"]
    statement := "_Py_set_localsplus_info satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/codeobject.c:381-386"
    status := .proven
    prop := ``c_Objects_codeobject_c__Py_set_localsplus_info_L381_spec
    thm := some ``c_Objects_codeobject_c__Py_set_localsplus_info_L381_thm },
  { id := "c-wp-Objects-codeobject-c-scan-signed-varint-L612"
    pyFile := "Objects/codeobject.c"
    pyFns := ["scan_signed_varint"]
    statement := "scan_signed_varint satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:612-621"
    status := .proven
    prop := ``c_Objects_codeobject_c_scan_signed_varint_L612_spec
    thm := some ``c_Objects_codeobject_c_scan_signed_varint_L612_thm },
  { id := "c-wp-Objects-codeobject-c-PyUnstable-Code-New-L923"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyUnstable_Code_New"]
    statement := "PyUnstable_Code_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:923-938"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyUnstable_Code_New_L923_spec
    thm := some ``c_Objects_codeobject_c_PyUnstable_Code_New_L923_thm },
  { id := "c-wp-Objects-codeobject-c-is-no-line-marker-L1095"
    pyFile := "Objects/codeobject.c"
    pyFns := ["is_no_line_marker"]
    statement := "is_no_line_marker satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1095-1098"
    status := .proven
    prop := ``c_Objects_codeobject_c_is_no_line_marker_L1095_spec
    thm := some ``c_Objects_codeobject_c_is_no_line_marker_L1095_thm },
  { id := "c-wp-Objects-codeobject-c-read-signed-varint-L1150"
    pyFile := "Objects/codeobject.c"
    pyFns := ["read_signed_varint"]
    statement := "read_signed_varint satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1150-1159"
    status := .proven
    prop := ``c_Objects_codeobject_c_read_signed_varint_L1150_spec
    thm := some ``c_Objects_codeobject_c_read_signed_varint_L1150_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-Addr2Location-L1256"
    pyFile := "Objects/codeobject.c"
    pyFns := ["PyCode_Addr2Location"]
    statement := "PyCode_Addr2Location satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1256-1273"
    status := .proven
    prop := ``c_Objects_codeobject_c_PyCode_Addr2Location_L1256_spec
    thm := some ``c_Objects_codeobject_c_PyCode_Addr2Location_L1256_thm },
  { id := "c-wp-Objects-codeobject-c-PyLineTable-PreviousAddressRange-L1282"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyLineTable_PreviousAddressRange"]
    statement := "_PyLineTable_PreviousAddressRange satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1282-1290"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_spec
    thm := some ``c_Objects_codeobject_c__PyLineTable_PreviousAddressRange_L1282_thm },
  { id := "c-wp-Python-instrumentation-c-is-instrumented-L195"
    pyFile := "Python/instrumentation.c"
    pyFns := ["is_instrumented"]
    statement := "is_instrumented satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:195-200"
    status := .proven
    prop := ``c_Python_instrumentation_c_is_instrumented_L195_spec
    thm := some ``c_Python_instrumentation_c_is_instrumented_L195_thm },
  { id := "c-wp-Python-instrumentation-c-compute-line-delta-L309"
    pyFile := "Python/instrumentation.c"
    pyFns := ["compute_line_delta"]
    statement := "compute_line_delta satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:309-318"
    status := .proven
    prop := ``c_Python_instrumentation_c_compute_line_delta_L309_spec
    thm := some ``c_Python_instrumentation_c_compute_line_delta_L309_thm },
  { id := "c-wp-Python-instrumentation-c-compute-line-L321"
    pyFile := "Python/instrumentation.c"
    pyFns := ["compute_line"]
    statement := "compute_line satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:321-328"
    status := .proven
    prop := ``c_Python_instrumentation_c_compute_line_L321_spec
    thm := some ``c_Python_instrumentation_c_compute_line_L321_thm },
  { id := "c-wp-Python-instrumentation-c-PyInstruction-GetLength-L331"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyInstruction_GetLength"]
    statement := "_PyInstruction_GetLength satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:331-337"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyInstruction_GetLength_L331_spec
    thm := some ``c_Python_instrumentation_c__PyInstruction_GetLength_L331_thm },
  { id := "c-wp-Python-instrumentation-c-most-significant-bit-L1015"
    pyFile := "Python/instrumentation.c"
    pyFns := ["most_significant_bit"]
    statement := "most_significant_bit satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:1015-1021"
    status := .proven
    prop := ``c_Python_instrumentation_c_most_significant_bit_L1015_spec
    thm := some ``c_Python_instrumentation_c_most_significant_bit_L1015_thm },
  { id := "c-wp-Python-instrumentation-c-is-version-up-to-date-L1073"
    pyFile := "Python/instrumentation.c"
    pyFns := ["is_version_up_to_date"]
    statement := "is_version_up_to_date satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1073-1077"
    status := .proven
    prop := ``c_Python_instrumentation_c_is_version_up_to_date_L1073_spec
    thm := some ``c_Python_instrumentation_c_is_version_up_to_date_L1073_thm },
  { id := "c-wp-Python-instrumentation-c-debug-check-sanity-L1091"
    pyFile := "Python/instrumentation.c"
    pyFns := ["debug_check_sanity"]
    statement := "debug_check_sanity satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1091-1099"
    status := .proven
    prop := ``c_Python_instrumentation_c_debug_check_sanity_L1091_spec
    thm := some ``c_Python_instrumentation_c_debug_check_sanity_L1091_thm },
  { id := "c-wp-Python-instrumentation-c-Py-call-instrumentation-L1245"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_call_instrumentation"]
    statement := "_Py_call_instrumentation satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1245-1251"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_call_instrumentation_L1245_spec
    thm := some ``c_Python_instrumentation_c__Py_call_instrumentation_L1245_thm },
  { id := "c-wp-Python-instrumentation-c-Py-call-instrumentation-arg-L1254"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_call_instrumentation_arg"]
    statement := "_Py_call_instrumentation_arg satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1254-1260"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_spec
    thm := some ``c_Python_instrumentation_c__Py_call_instrumentation_arg_L1254_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FirePyStartEvent-L2718"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FirePyStartEvent"]
    statement := "_PyMonitoring_FirePyStartEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2718-2724"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FirePyStartEvent_L2718_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-FirePyResumeEvent-L2727"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_FirePyResumeEvent"]
    statement := "_PyMonitoring_FirePyResumeEvent satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:2727-2733"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_FirePyResumeEvent_L2727_thm }
]

end PyLean.CWP.CWave13c
