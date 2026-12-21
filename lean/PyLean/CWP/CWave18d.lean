import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave18d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/symtable.c:176-181` (`ste_repr`). -/
def c_Python_symtable_c_ste_repr_L176_fn : CFunc :=
  { name := "ste_repr"
    pyFile := "Python/symtable.c"
    lineStart := 176
    lineEnd := 181
    params := ["op"]
    body := (.seq (.assignLocal "ste" (.var "op")) (.ret (.call "PyUnicode_FromFormat" [(.str "<symtable entry %U(%R), line %d>"), (.field (.var "ste") "ste_name"), (.field (.var "ste") "ste_id"), (.field (.field (.var "ste") "ste_loc") "lineno")]))) }

def c_Python_symtable_c_ste_repr_L176_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Python_symtable_c_ste_repr_L176_fn [(CVal.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<symtable entry %U(%R), line %d>"), (h.fields o_op "ste_name"), (h.fields o_op "ste_id"), (match (h.fields o_op "ste_loc") with | CVal.ptr o => (h.fields o "lineno", h) | _ => (CVal.opaque (toString "field:" ++ toString "lineno") [(h.fields o_op "ste_loc")], h)).1] h).1

theorem c_Python_symtable_c_ste_repr_L176_thm : c_Python_symtable_c_ste_repr_L176_spec := by unfold c_Python_symtable_c_ste_repr_L176_spec c_Python_symtable_c_ste_repr_L176_fn; c_wp

/-- Mirror of `Python/symtable.c:1681-1686` (`symtable_add_def`). -/
def c_Python_symtable_c_symtable_add_def_L1681_fn : CFunc :=
  { name := "symtable_add_def"
    pyFile := "Python/symtable.c"
    lineStart := 1681
    lineEnd := 1686
    params := ["st", "name", "flag", "loc"]
    body := (.ret (.call "symtable_add_def_ctx" [(.var "st"), (.var "name"), (.var "flag"), (.var "loc"), (.ite (.binop .eq (.var "flag") (.binop .shl (.int 2) (.int 3))) (.var "Load") (.var "Store"))])) }

def c_Python_symtable_c_symtable_add_def_L1681_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (a_name : CVal) (a_flag : CVal) (a_loc : CVal),
    callCFuncRet c_Python_symtable_c_symtable_add_def_L1681_fn [a_st, a_name, a_flag, a_loc] h = (defaultCEnv "symtable_add_def_ctx" [a_st, a_name, a_flag, a_loc, (if ((evalBinOp .eq a_flag (evalBinOp .shl (CVal.int 2) (CVal.int 3)))).truthy then (CVal.null, h) else (CVal.null, h)).1] (if ((evalBinOp .eq a_flag (evalBinOp .shl (CVal.int 2) (CVal.int 3)))).truthy then (CVal.null, h) else (CVal.null, h)).2).1

theorem c_Python_symtable_c_symtable_add_def_L1681_thm : c_Python_symtable_c_symtable_add_def_L1681_spec := by unfold c_Python_symtable_c_symtable_add_def_L1681_spec c_Python_symtable_c_symtable_add_def_L1681_fn; c_wp

/-- Mirror of `Python/symtable.c:1903-1907` (`allows_top_level_await`). -/
def c_Python_symtable_c_allows_top_level_await_L1903_fn : CFunc :=
  { name := "allows_top_level_await"
    pyFile := "Python/symtable.c"
    lineStart := 1903
    lineEnd := 1907
    params := ["st"]
    body := (.ret (.binop .and (.binop .band (.field (.field (.var "st") "st_future") "ff_features") (.int 8192)) (.binop .eq (.field (.field (.var "st") "st_cur") "ste_type") (.var "ModuleBlock")))) }

def c_Python_symtable_c_allows_top_level_await_L1903_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    callCFuncRet c_Python_symtable_c_allows_top_level_await_L1903_fn [(CVal.ptr o_st)] h = (evalBinOp .and (evalBinOp .band (match (h.fields o_st "st_future") with | CVal.ptr o => (h.fields o "ff_features", h) | _ => (CVal.opaque (toString "field:" ++ toString "ff_features") [(h.fields o_st "st_future")], h)).1 (CVal.int 8192)) (evalBinOp .eq (match (h.fields o_st "st_cur") with | CVal.ptr o => (h.fields o "ste_type", h) | _ => (CVal.opaque (toString "field:" ++ toString "ste_type") [(h.fields o_st "st_cur")], h)).1 CVal.null))

theorem c_Python_symtable_c_allows_top_level_await_L1903_thm : c_Python_symtable_c_allows_top_level_await_L1903_spec := by unfold c_Python_symtable_c_allows_top_level_await_L1903_spec c_Python_symtable_c_allows_top_level_await_L1903_fn; c_wp

/-- Mirror of `Python/sysmodule.c:199-206` (`sys_set_object_str`). -/
def c_Python_sysmodule_c_sys_set_object_str_L199_fn : CFunc :=
  { name := "sys_set_object_str"
    pyFile := "Python/sysmodule.c"
    lineStart := 199
    lineEnd := 206
    params := ["interp", "name", "v"]
    body := (.seq (.assignLocal "key" (.ite (.var "v") (.call "PyUnicode_InternFromString" [(.var "name")]) (.call "PyUnicode_FromString" [(.var "name")]))) (.seq (.callAssign "r" "sys_set_object" [(.var "interp"), (.var "key"), (.var "v")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "key")])) (.ret (.var "r"))))) }

def c_Python_sysmodule_c_sys_set_object_str_L199_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_name : CVal) (a_v : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_set_object_str_L199_fn [a_interp, a_name, a_v] h = (defaultCEnv "sys_set_object" [a_interp, (if (a_v).truthy then ((defaultCEnv "PyUnicode_InternFromString" [a_name] h).1, (defaultCEnv "PyUnicode_InternFromString" [a_name] h).2) else ((defaultCEnv "PyUnicode_FromString" [a_name] h).1, (defaultCEnv "PyUnicode_FromString" [a_name] h).2)).1, a_v] (if (a_v).truthy then ((defaultCEnv "PyUnicode_InternFromString" [a_name] h).1, (defaultCEnv "PyUnicode_InternFromString" [a_name] h).2) else ((defaultCEnv "PyUnicode_FromString" [a_name] h).1, (defaultCEnv "PyUnicode_FromString" [a_name] h).2)).2).1

theorem c_Python_sysmodule_c_sys_set_object_str_L199_thm : c_Python_sysmodule_c_sys_set_object_str_L199_spec := by unfold c_Python_sysmodule_c_sys_set_object_str_L199_spec c_Python_sysmodule_c_sys_set_object_str_L199_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-symtable-c-ste-repr-L176"
    pyFile := "Python/symtable.c"
    pyFns := ["ste_repr"]
    statement := "ste_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:176-181"
    status := .proven
    prop := ``c_Python_symtable_c_ste_repr_L176_spec
    thm := some ``c_Python_symtable_c_ste_repr_L176_thm },
  { id := "c-wp-Python-symtable-c-symtable-add-def-L1681"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_add_def"]
    statement := "symtable_add_def satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:1681-1686"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_add_def_L1681_spec
    thm := some ``c_Python_symtable_c_symtable_add_def_L1681_thm },
  { id := "c-wp-Python-symtable-c-allows-top-level-await-L1903"
    pyFile := "Python/symtable.c"
    pyFns := ["allows_top_level_await"]
    statement := "allows_top_level_await satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:1903-1907"
    status := .proven
    prop := ``c_Python_symtable_c_allows_top_level_await_L1903_spec
    thm := some ``c_Python_symtable_c_allows_top_level_await_L1903_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-object-str-L199"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_object_str"]
    statement := "sys_set_object_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:199-206"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_object_str_L199_spec
    thm := some ``c_Python_sysmodule_c_sys_set_object_str_L199_thm }
]

end PyLean.CWP.CWave18d
