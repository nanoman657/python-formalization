import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave15d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/codegen.c:3494-3500` (`starunpack_helper`). -/
def c_Python_codegen_c_starunpack_helper_L3494_fn : CFunc :=
  { name := "starunpack_helper"
    pyFile := "Python/codegen.c"
    lineStart := 3494
    lineEnd := 3500
    params := ["c", "loc", "elts", "pushed", "build", "add", "extend", "tuple"]
    body := (.ret (.call "starunpack_helper_impl" [(.var "c"), (.var "loc"), (.var "elts"), (.int 0), (.var "pushed"), (.var "build"), (.var "add")])) }

def c_Python_codegen_c_starunpack_helper_L3494_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_elts : CVal) (a_pushed : CVal) (a_build : CVal) (a_add : CVal) (a_extend : CVal) (a_tuple : CVal),
    callCFuncRet c_Python_codegen_c_starunpack_helper_L3494_fn [a_c, a_loc, a_elts, a_pushed, a_build, a_add, a_extend, a_tuple] h = (defaultCEnv "starunpack_helper_impl" [a_c, a_loc, a_elts, (CVal.int 0), a_pushed, a_build, a_add] h).1

theorem c_Python_codegen_c_starunpack_helper_L3494_thm : c_Python_codegen_c_starunpack_helper_L3494_spec := by unfold c_Python_codegen_c_starunpack_helper_L3494_spec c_Python_codegen_c_starunpack_helper_L3494_fn; c_wp

/-- Mirror of `Python/codegen.c:3579-3584` (`codegen_set`). -/
def c_Python_codegen_c_codegen_set_L3579_fn : CFunc :=
  { name := "codegen_set"
    pyFile := "Python/codegen.c"
    lineStart := 3579
    lineEnd := 3584
    params := ["c", "e"]
    body := (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.ret (.call "starunpack_helper" [(.var "c"), (.var "loc"), (.field (.field (.field (.var "e") "v") "Set") "elts"), (.int 0), (.int 46), (.int 106), (.int 108)]))) }

def c_Python_codegen_c_codegen_set_L3579_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_e : Nat),
    callCFuncRet c_Python_codegen_c_codegen_set_L3579_fn [a_c, (CVal.ptr o_e)] h = (defaultCEnv "starunpack_helper" [a_c, (CVal.opaque "compound_lit" []), (match (match (h.fields o_e "v") with | CVal.ptr o => (h.fields o "Set", h) | _ => (CVal.opaque (toString "field:" ++ toString "Set") [(h.fields o_e "v")], h)).1 with | CVal.ptr o => (h.fields o "elts", h) | _ => (CVal.opaque (toString "field:" ++ toString "elts") [(match (h.fields o_e "v") with | CVal.ptr o => (h.fields o "Set", h) | _ => (CVal.opaque (toString "field:" ++ toString "Set") [(h.fields o_e "v")], h)).1], h)).1, (CVal.int 0), (CVal.int 46), (CVal.int 106), (CVal.int 108)] h).1

theorem c_Python_codegen_c_codegen_set_L3579_thm : c_Python_codegen_c_codegen_set_L3579_spec := by unfold c_Python_codegen_c_codegen_set_L3579_spec c_Python_codegen_c_codegen_set_L3579_fn; c_wp

/-- Mirror of `Python/codegen.c:4483-4489` (`codegen_call_helper`). -/
def c_Python_codegen_c_codegen_call_helper_L4483_fn : CFunc :=
  { name := "codegen_call_helper"
    pyFile := "Python/codegen.c"
    lineStart := 4483
    lineEnd := 4489
    params := ["c", "loc", "n", "args", "keywords"]
    body := (.ret (.call "codegen_call_helper_impl" [(.var "c"), (.var "loc"), (.var "n"), (.var "args"), (.int 0), (.var "keywords")])) }

def c_Python_codegen_c_codegen_call_helper_L4483_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_n : CVal) (a_args : CVal) (a_keywords : CVal),
    callCFuncRet c_Python_codegen_c_codegen_call_helper_L4483_fn [a_c, a_loc, a_n, a_args, a_keywords] h = (defaultCEnv "codegen_call_helper_impl" [a_c, a_loc, a_n, a_args, (CVal.int 0), a_keywords] h).1

theorem c_Python_codegen_c_codegen_call_helper_L4483_thm : c_Python_codegen_c_codegen_call_helper_L4483_spec := by unfold c_Python_codegen_c_codegen_call_helper_L4483_spec c_Python_codegen_c_codegen_call_helper_L4483_fn; c_wp

/-- Mirror of `Python/codegen.c:5305-5308` (`codegen_async_with`). -/
def c_Python_codegen_c_codegen_async_with_L5305_fn : CFunc :=
  { name := "codegen_async_with"
    pyFile := "Python/codegen.c"
    lineStart := 5305
    lineEnd := 5308
    params := ["c", "s"]
    body := (.ret (.call "codegen_async_with_inner" [(.var "c"), (.var "s"), (.int 0)])) }

def c_Python_codegen_c_codegen_async_with_L5305_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_s : CVal),
    callCFuncRet c_Python_codegen_c_codegen_async_with_L5305_fn [a_c, a_s] h = (defaultCEnv "codegen_async_with_inner" [a_c, a_s, (CVal.int 0)] h).1

theorem c_Python_codegen_c_codegen_async_with_L5305_thm : c_Python_codegen_c_codegen_async_with_L5305_spec := by unfold c_Python_codegen_c_codegen_async_with_L5305_spec c_Python_codegen_c_codegen_async_with_L5305_fn; c_wp

/-- Mirror of `Python/codegen.c:5402-5405` (`codegen_with`). -/
def c_Python_codegen_c_codegen_with_L5402_fn : CFunc :=
  { name := "codegen_with"
    pyFile := "Python/codegen.c"
    lineStart := 5402
    lineEnd := 5405
    params := ["c", "s"]
    body := (.ret (.call "codegen_with_inner" [(.var "c"), (.var "s"), (.int 0)])) }

def c_Python_codegen_c_codegen_with_L5402_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_s : CVal),
    callCFuncRet c_Python_codegen_c_codegen_with_L5402_fn [a_c, a_s] h = (defaultCEnv "codegen_with_inner" [a_c, a_s, (CVal.int 0)] h).1

theorem c_Python_codegen_c_codegen_with_L5402_thm : c_Python_codegen_c_codegen_with_L5402_spec := by unfold c_Python_codegen_c_codegen_with_L5402_spec c_Python_codegen_c_codegen_with_L5402_fn; c_wp

/-- Mirror of `Python/codegen.c:5944-5948` (`codegen_error_duplicate_store`). -/
def c_Python_codegen_c_codegen_error_duplicate_store_L5944_fn : CFunc :=
  { name := "codegen_error_duplicate_store"
    pyFile := "Python/codegen.c"
    lineStart := 5944
    lineEnd := 5948
    params := ["c", "loc", "n"]
    body := (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "multiple assignments to name %R in pattern"), (.var "n")])) }

def c_Python_codegen_c_codegen_error_duplicate_store_L5944_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_n : CVal),
    callCFuncRet c_Python_codegen_c_codegen_error_duplicate_store_L5944_fn [a_c, a_loc, a_n] h = (defaultCEnv "_PyCompile_Error" [a_c, a_loc, (CVal.str "multiple assignments to name %R in pattern"), a_n] h).1

theorem c_Python_codegen_c_codegen_error_duplicate_store_L5944_thm : c_Python_codegen_c_codegen_error_duplicate_store_L5944_spec := by unfold c_Python_codegen_c_codegen_error_duplicate_store_L5944_spec c_Python_codegen_c_codegen_error_duplicate_store_L5944_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-codegen-c-starunpack-helper-L3494"
    pyFile := "Python/codegen.c"
    pyFns := ["starunpack_helper"]
    statement := "starunpack_helper satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:3494-3500"
    status := .proven
    prop := ``c_Python_codegen_c_starunpack_helper_L3494_spec
    thm := some ``c_Python_codegen_c_starunpack_helper_L3494_thm },
  { id := "c-wp-Python-codegen-c-codegen-set-L3579"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_set"]
    statement := "codegen_set satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:3579-3584"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_set_L3579_spec
    thm := some ``c_Python_codegen_c_codegen_set_L3579_thm },
  { id := "c-wp-Python-codegen-c-codegen-call-helper-L4483"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_call_helper"]
    statement := "codegen_call_helper satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:4483-4489"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_call_helper_L4483_spec
    thm := some ``c_Python_codegen_c_codegen_call_helper_L4483_thm },
  { id := "c-wp-Python-codegen-c-codegen-async-with-L5305"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_async_with"]
    statement := "codegen_async_with satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5305-5308"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_async_with_L5305_spec
    thm := some ``c_Python_codegen_c_codegen_async_with_L5305_thm },
  { id := "c-wp-Python-codegen-c-codegen-with-L5402"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_with"]
    statement := "codegen_with satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5402-5405"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_with_L5402_spec
    thm := some ``c_Python_codegen_c_codegen_with_L5402_thm },
  { id := "c-wp-Python-codegen-c-codegen-error-duplicate-store-L5944"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_error_duplicate_store"]
    statement := "codegen_error_duplicate_store satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:5944-5948"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_error_duplicate_store_L5944_spec
    thm := some ``c_Python_codegen_c_codegen_error_duplicate_store_L5944_thm }
]

end PyLean.CWP.CWave15d
