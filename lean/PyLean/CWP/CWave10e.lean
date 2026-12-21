import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave10e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/specialize.c:2226-2231` (`nonzero_float_compactlong_guard`). -/
def c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_fn : CFunc :=
  { name := "nonzero_float_compactlong_guard"
    pyFile := "Python/specialize.c"
    lineStart := 2226
    lineEnd := 2231
    params := ["lhs", "rhs"]
    body := (.ret (.binop .and (.call "float_compactlong_guard" [(.var "lhs"), (.var "rhs")]) (.unop .not (.call "_PyLong_IsZero" [(.var "rhs")])))) }

def c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_fn [a_lhs, a_rhs] h = (evalBinOp .and (defaultCEnv "float_compactlong_guard" [a_lhs, a_rhs] h).1 (evalUnOp .not (defaultCEnv "_PyLong_IsZero" [a_rhs] (defaultCEnv "float_compactlong_guard" [a_lhs, a_rhs] h).2).1))

theorem c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_thm : c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_spec := by unfold c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_spec c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_fn; c_wp

/-- Mirror of `Python/symtable.c:1522-1525` (`symtable_lookup`). -/
def c_Python_symtable_c_symtable_lookup_L1522_fn : CFunc :=
  { name := "symtable_lookup"
    pyFile := "Python/symtable.c"
    lineStart := 1522
    lineEnd := 1525
    params := ["st", "name"]
    body := (.ret (.call "symtable_lookup_entry" [(.var "st"), (.field (.var "st") "st_cur"), (.var "name")])) }

def c_Python_symtable_c_symtable_lookup_L1522_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_name : CVal),
    callCFuncRet c_Python_symtable_c_symtable_lookup_L1522_fn [(.ptr o_st), a_name] h = (defaultCEnv "symtable_lookup_entry" [(.ptr o_st), (h.fields o_st "st_cur"), a_name] h).1

theorem c_Python_symtable_c_symtable_lookup_L1522_thm : c_Python_symtable_c_symtable_lookup_L1522_spec := by unfold c_Python_symtable_c_symtable_lookup_L1522_spec c_Python_symtable_c_symtable_lookup_L1522_fn; c_wp

/-- Mirror of `Python/symtable.c:3291-3308` (`_Py_MaybeMangle`). -/
def c_Python_symtable_c__Py_MaybeMangle_L3291_fn : CFunc :=
  { name := "_Py_MaybeMangle"
    pyFile := "Python/symtable.c"
    lineStart := 3291
    lineEnd := 3308
    params := ["privateobj", "ste", "name"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "ste") "ste_mangled_names") (.int 0)) (.seq (.callAssign "result" "PySet_Contains" [(.field (.var "ste") "ste_mangled_names"), (.var "name")]) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "name")])) .nop))) .nop) (.ret (.call "_Py_Mangle" [(.var "privateobj"), (.var "name")]))) }

def c_Python_symtable_c__Py_MaybeMangle_L3291_spec : Prop :=
  ∀ (h : CHeap) (a_privateobj : CVal) (o_ste : Nat) (o_name : Nat),
    (((evalBinOp .ne (h.fields o_ste "ste_mangled_names") (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PySet_Contains" [(h.fields o_ste "ste_mangled_names"), (.ptr o_name)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__Py_MaybeMangle_L3291_fn [a_privateobj, (.ptr o_ste), (.ptr o_name)] h = (.int 0))) ∧
    (((evalBinOp .ne (h.fields o_ste "ste_mangled_names") (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PySet_Contains" [(h.fields o_ste "ste_mangled_names"), (.ptr o_name)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(h.fields o_ste "ste_mangled_names"), (.ptr o_name)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__Py_MaybeMangle_L3291_fn [a_privateobj, (.ptr o_ste), (.ptr o_name)] h = (.ptr o_name))) ∧
    (((evalBinOp .ne (h.fields o_ste "ste_mangled_names") (.int 0))).truthy = true → ((evalBinOp .lt (defaultCEnv "PySet_Contains" [(h.fields o_ste "ste_mangled_names"), (.ptr o_name)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [(h.fields o_ste "ste_mangled_names"), (.ptr o_name)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c__Py_MaybeMangle_L3291_fn [a_privateobj, (.ptr o_ste), (.ptr o_name)] h = (defaultCEnv "_Py_Mangle" [a_privateobj, (.ptr o_name)] (defaultCEnv "PySet_Contains" [(h.fields o_ste "ste_mangled_names"), (.ptr o_name)] h).2).1)) ∧
    (((evalBinOp .ne (h.fields o_ste "ste_mangled_names") (.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c__Py_MaybeMangle_L3291_fn [a_privateobj, (.ptr o_ste), (.ptr o_name)] h = (defaultCEnv "_Py_Mangle" [a_privateobj, (.ptr o_name)] h).1))

theorem c_Python_symtable_c__Py_MaybeMangle_L3291_thm : c_Python_symtable_c__Py_MaybeMangle_L3291_spec := by unfold c_Python_symtable_c__Py_MaybeMangle_L3291_spec c_Python_symtable_c__Py_MaybeMangle_L3291_fn; c_wp

/-- Mirror of `Python/specialize.c:2250-2258` (`compactlong_float_guard`). -/
def c_Python_specialize_c_compactlong_float_guard_L2250_fn : CFunc :=
  { name := "compactlong_float_guard"
    pyFile := "Python/specialize.c"
    lineStart := 2250
    lineEnd := 2258
    params := ["lhs", "rhs"]
    body := (.ret (.binop .and (.binop .and (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyLong_Type"))]) (.call "_PyLong_IsCompact" [(.var "lhs")])) (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyFloat_Type"))])) (.unop .not (.call "__builtin_isnan" [(.call "PyFloat_AS_DOUBLE" [(.var "rhs")])])))) }

def c_Python_specialize_c_compactlong_float_guard_L2250_spec : Prop :=
  ∀ (h : CHeap) (o_lhs : Nat) (o_rhs : Nat),
    (callCFuncHeap c_Python_specialize_c_compactlong_float_guard_L2250_fn [(.ptr o_lhs), (.ptr o_rhs)] h).fields = ((defaultCEnv "__builtin_isnan" [(defaultCEnv "PyFloat_AS_DOUBLE" [(.ptr o_rhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_rhs), (evalUnOp .addr .null)] (defaultCEnv "_PyLong_IsCompact" [(.ptr o_lhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_lhs), (evalUnOp .addr .null)] h).2).2).2).1] (defaultCEnv "PyFloat_AS_DOUBLE" [(.ptr o_rhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_rhs), (evalUnOp .addr .null)] (defaultCEnv "_PyLong_IsCompact" [(.ptr o_lhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_lhs), (evalUnOp .addr .null)] h).2).2).2).2).2).fields ∧
    (callCFuncHeap c_Python_specialize_c_compactlong_float_guard_L2250_fn [(.ptr o_lhs), (.ptr o_rhs)] h).exc = ((defaultCEnv "__builtin_isnan" [(defaultCEnv "PyFloat_AS_DOUBLE" [(.ptr o_rhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_rhs), (evalUnOp .addr .null)] (defaultCEnv "_PyLong_IsCompact" [(.ptr o_lhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_lhs), (evalUnOp .addr .null)] h).2).2).2).1] (defaultCEnv "PyFloat_AS_DOUBLE" [(.ptr o_rhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_rhs), (evalUnOp .addr .null)] (defaultCEnv "_PyLong_IsCompact" [(.ptr o_lhs)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_lhs), (evalUnOp .addr .null)] h).2).2).2).2).2).exc

theorem c_Python_specialize_c_compactlong_float_guard_L2250_thm : c_Python_specialize_c_compactlong_float_guard_L2250_spec := by unfold c_Python_specialize_c_compactlong_float_guard_L2250_spec c_Python_specialize_c_compactlong_float_guard_L2250_fn; c_wp

/-- Mirror of `Python/specialize.c:2261-2266` (`nonzero_compactlong_float_guard`). -/
def c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_fn : CFunc :=
  { name := "nonzero_compactlong_float_guard"
    pyFile := "Python/specialize.c"
    lineStart := 2261
    lineEnd := 2266
    params := ["lhs", "rhs"]
    body := (.ret (.binop .and (.call "compactlong_float_guard" [(.var "lhs"), (.var "rhs")]) (.binop .ne (.call "PyFloat_AS_DOUBLE" [(.var "rhs")]) (.opaque "float_0" [])))) }

def c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_fn [a_lhs, a_rhs] h = (evalBinOp .and (defaultCEnv "compactlong_float_guard" [a_lhs, a_rhs] h).1 (evalBinOp .ne (defaultCEnv "PyFloat_AS_DOUBLE" [a_rhs] (defaultCEnv "compactlong_float_guard" [a_lhs, a_rhs] h).2).1 (.opaque "float_0" [])))

theorem c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_thm : c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_spec := by unfold c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_spec c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_fn; c_wp

/-- Mirror of `Python/symtable.c:496-502` (`_PySymtable_Free`). -/
def c_Python_symtable_c__PySymtable_Free_L496_fn : CFunc :=
  { name := "_PySymtable_Free"
    pyFile := "Python/symtable.c"
    lineStart := 496
    lineEnd := 502
    params := ["st"]
    body := (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "st") "st_filename")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "st") "st_blocks")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "st") "st_stack")])) (.exprStmt (.call "PyMem_Free" [(.var "st")]))))) }

def c_Python_symtable_c__PySymtable_Free_L496_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    (callCFuncHeap c_Python_symtable_c__PySymtable_Free_L496_fn [(.ptr o_st)] h).fields = ((defaultCEnv "PyMem_Free" [(.ptr o_st)] (defaultCEnv "__cwp_Py_XDECREF" [((defaultCEnv "__cwp_Py_XDECREF" [((defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2.fields o_st "st_blocks")] (defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2).2.fields o_st "st_stack")] (defaultCEnv "__cwp_Py_XDECREF" [((defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2.fields o_st "st_blocks")] (defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Python_symtable_c__PySymtable_Free_L496_fn [(.ptr o_st)] h).exc = ((defaultCEnv "PyMem_Free" [(.ptr o_st)] (defaultCEnv "__cwp_Py_XDECREF" [((defaultCEnv "__cwp_Py_XDECREF" [((defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2.fields o_st "st_blocks")] (defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2).2.fields o_st "st_stack")] (defaultCEnv "__cwp_Py_XDECREF" [((defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2.fields o_st "st_blocks")] (defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_st "st_filename")] h).2).2).2).2).exc

theorem c_Python_symtable_c__PySymtable_Free_L496_thm : c_Python_symtable_c__PySymtable_Free_L496_spec := by unfold c_Python_symtable_c__PySymtable_Free_L496_spec c_Python_symtable_c__PySymtable_Free_L496_fn; c_wp

/-- Mirror of `Python/symtable.c:523-535` (`_PySymtable_LookupOptional`). -/
def c_Python_symtable_c__PySymtable_LookupOptional_L523_fn : CFunc :=
  { name := "_PySymtable_LookupOptional"
    pyFile := "Python/symtable.c"
    lineStart := 523
    lineEnd := 535
    params := ["st", "key", "out"]
    body := (.seq (.callAssign "k" "PyLong_FromVoidPtr" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "k") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "PyDict_GetItemRef" [(.field (.var "st") "st_blocks"), (.var "k"), (.var "out")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "k")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.unop .deref (.var "out")) (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.unop .deref (.var "out")), (.unop .addr (.var "PySTEntry_Type"))]))])) (.ret (.var "result"))))))) }

def c_Python_symtable_c__PySymtable_LookupOptional_L523_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_key : CVal) (a_out : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__PySymtable_LookupOptional_L523_fn [(.ptr o_st), a_key, a_out] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c__PySymtable_LookupOptional_L523_fn [(.ptr o_st), a_key, a_out] h = (defaultCEnv "PyDict_GetItemRef" [((defaultCEnv "PyLong_FromVoidPtr" [a_key] h).2.fields o_st "st_blocks"), (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1, a_out] (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).2).1))

theorem c_Python_symtable_c__PySymtable_LookupOptional_L523_thm : c_Python_symtable_c__PySymtable_LookupOptional_L523_spec := by unfold c_Python_symtable_c__PySymtable_LookupOptional_L523_spec c_Python_symtable_c__PySymtable_LookupOptional_L523_fn; c_wp

/-- Mirror of `Python/symtable.c:559-566` (`_PyST_GetScope`). -/
def c_Python_symtable_c__PyST_GetScope_L559_fn : CFunc :=
  { name := "_PyST_GetScope"
    pyFile := "Python/symtable.c"
    lineStart := 559
    lineEnd := 566
    params := ["ste", "name"]
    body := (.seq (.callAssign "symbol" "_PyST_GetSymbol" [(.var "ste"), (.var "name")]) (.seq (.ifElse (.binop .lt (.var "symbol") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.binop .band (.binop .shr (.var "symbol") (.int 12)) (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 2)) (.binop .shl (.int 2) (.int 1))) (.binop .shl (.int 2) (.int 2))))))) }

def c_Python_symtable_c__PyST_GetScope_L559_spec : Prop :=
  ∀ (h : CHeap) (a_ste : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyST_GetSymbol" [a_ste, a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__PyST_GetScope_L559_fn [a_ste, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyST_GetSymbol" [a_ste, a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c__PyST_GetScope_L559_fn [a_ste, a_name] h = (evalBinOp .band (evalBinOp .shr (defaultCEnv "_PyST_GetSymbol" [a_ste, a_name] h).1 (.int 12)) (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (.int 1) (.int 2)) (evalBinOp .shl (.int 2) (.int 1))) (evalBinOp .shl (.int 2) (.int 2))))))

theorem c_Python_symtable_c__PyST_GetScope_L559_thm : c_Python_symtable_c__PyST_GetScope_L559_spec := by unfold c_Python_symtable_c__PyST_GetScope_L559_spec c_Python_symtable_c__PyST_GetScope_L559_fn; c_wp

/-- Mirror of `Python/symtable.c:569-576` (`_PyST_IsFunctionLike`). -/
def c_Python_symtable_c__PyST_IsFunctionLike_L569_fn : CFunc :=
  { name := "_PyST_IsFunctionLike"
    pyFile := "Python/symtable.c"
    lineStart := 569
    lineEnd := 576
    params := ["ste"]
    body := (.ret (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "ste") "ste_type") (.var "FunctionBlock")) (.binop .eq (.field (.var "ste") "ste_type") (.var "AnnotationBlock"))) (.binop .eq (.field (.var "ste") "ste_type") (.var "TypeVariableBlock"))) (.binop .eq (.field (.var "ste") "ste_type") (.var "TypeAliasBlock"))) (.binop .eq (.field (.var "ste") "ste_type") (.var "TypeParametersBlock")))) }

def c_Python_symtable_c__PyST_IsFunctionLike_L569_spec : Prop :=
  ∀ (h : CHeap) (o_ste : Nat),
    callCFuncRet c_Python_symtable_c__PyST_IsFunctionLike_L569_fn [(.ptr o_ste)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (h.fields o_ste "ste_type") .null) (evalBinOp .eq (h.fields o_ste "ste_type") .null)) (evalBinOp .eq (h.fields o_ste "ste_type") .null)) (evalBinOp .eq (h.fields o_ste "ste_type") .null)) (evalBinOp .eq (h.fields o_ste "ste_type") .null))

theorem c_Python_symtable_c__PyST_IsFunctionLike_L569_thm : c_Python_symtable_c__PyST_IsFunctionLike_L569_spec := by unfold c_Python_symtable_c__PyST_IsFunctionLike_L569_spec c_Python_symtable_c__PyST_IsFunctionLike_L569_fn; c_wp

/-- Mirror of `Python/symtable.c:1391-1415` (`symtable_analyze`). -/
def c_Python_symtable_c_symtable_analyze_L1391_fn : CFunc :=
  { name := "symtable_analyze"
    pyFile := "Python/symtable.c"
    lineStart := 1391
    lineEnd := 1415
    params := ["st"]
    body := (.seq (.callAssign "free" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "free")) (.ret (.int 0)) .nop) (.seq (.callAssign "global" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "global")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "free")])) (.ret (.int 0))) .nop) (.seq (.callAssign "type_params" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "type_params")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "free")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "global")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "r" "analyze_block" [(.field (.var "st") "st_top"), (.int 0), (.var "free"), (.var "global"), (.var "type_params"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "free")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "global")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "type_params")])) (.ret (.var "r")))))))))))) }

def c_Python_symtable_c_symtable_analyze_L1391_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    (((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] h).1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_analyze_L1391_fn [(.ptr o_st)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_analyze_L1391_fn [(.ptr o_st)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).2).1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_analyze_L1391_fn [(.ptr o_st)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).2).1)).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_analyze_L1391_fn [(.ptr o_st)] h = (defaultCEnv "analyze_block" [((defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).2).2.fields o_st "st_top"), (.int 0), (defaultCEnv "PySet_New" [(.int 0)] h).1, (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).1, (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).2).1, (.int 0)] (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] (defaultCEnv "PySet_New" [(.int 0)] h).2).2).2).1))

theorem c_Python_symtable_c_symtable_analyze_L1391_thm : c_Python_symtable_c_symtable_analyze_L1391_spec := by unfold c_Python_symtable_c_symtable_analyze_L1391_spec c_Python_symtable_c_symtable_analyze_L1391_fn; c_wp

/-- Mirror of `Python/symtable.c:1508-1519` (`symtable_lookup_entry`). -/
def c_Python_symtable_c_symtable_lookup_entry_L1508_fn : CFunc :=
  { name := "symtable_lookup_entry"
    pyFile := "Python/symtable.c"
    lineStart := 1508
    lineEnd := 1519
    params := ["st", "ste", "name"]
    body := (.seq (.callAssign "mangled" "_Py_MaybeMangle" [(.field (.var "st") "st_private"), (.var "ste"), (.var "name")]) (.seq (.ifElse (.unop .not (.var "mangled")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "_PyST_GetSymbol" [(.var "ste"), (.var "mangled")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mangled")])) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "ret"))))))) }

def c_Python_symtable_c_symtable_lookup_entry_L1508_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_ste : CVal) (a_name : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_lookup_entry_L1508_fn [(.ptr o_st), a_ste, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyST_GetSymbol" [a_ste, (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).1] (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_lookup_entry_L1508_fn [(.ptr o_st), a_ste, a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyST_GetSymbol" [a_ste, (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).1] (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_lookup_entry_L1508_fn [(.ptr o_st), a_ste, a_name] h = (defaultCEnv "_PyST_GetSymbol" [a_ste, (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).1] (defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), a_ste, a_name] h).2).1))

theorem c_Python_symtable_c_symtable_lookup_entry_L1508_thm : c_Python_symtable_c_symtable_lookup_entry_L1508_spec := by unfold c_Python_symtable_c_symtable_lookup_entry_L1508_spec c_Python_symtable_c_symtable_lookup_entry_L1508_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-specialize-c-nonzero-float-compactlong-guard-L2226"
    pyFile := "Python/specialize.c"
    pyFns := ["nonzero_float_compactlong_guard"]
    statement := "nonzero_float_compactlong_guard satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2226-2231"
    status := .proven
    prop := ``c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_spec
    thm := some ``c_Python_specialize_c_nonzero_float_compactlong_guard_L2226_thm },
  { id := "c-wp-Python-symtable-c-symtable-lookup-L1522"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_lookup"]
    statement := "symtable_lookup satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:1522-1525"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_lookup_L1522_spec
    thm := some ``c_Python_symtable_c_symtable_lookup_L1522_thm },
  { id := "c-wp-Python-symtable-c-Py-MaybeMangle-L3291"
    pyFile := "Python/symtable.c"
    pyFns := ["_Py_MaybeMangle"]
    statement := "_Py_MaybeMangle satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:3291-3308"
    status := .proven
    prop := ``c_Python_symtable_c__Py_MaybeMangle_L3291_spec
    thm := some ``c_Python_symtable_c__Py_MaybeMangle_L3291_thm },
  { id := "c-wp-Python-specialize-c-compactlong-float-guard-L2250"
    pyFile := "Python/specialize.c"
    pyFns := ["compactlong_float_guard"]
    statement := "compactlong_float_guard satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/specialize.c:2250-2258"
    status := .proven
    prop := ``c_Python_specialize_c_compactlong_float_guard_L2250_spec
    thm := some ``c_Python_specialize_c_compactlong_float_guard_L2250_thm },
  { id := "c-wp-Python-specialize-c-nonzero-compactlong-float-guard-L2261"
    pyFile := "Python/specialize.c"
    pyFns := ["nonzero_compactlong_float_guard"]
    statement := "nonzero_compactlong_float_guard satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/specialize.c:2261-2266"
    status := .proven
    prop := ``c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_spec
    thm := some ``c_Python_specialize_c_nonzero_compactlong_float_guard_L2261_thm },
  { id := "c-wp-Python-symtable-c-PySymtable-Free-L496"
    pyFile := "Python/symtable.c"
    pyFns := ["_PySymtable_Free"]
    statement := "_PySymtable_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/symtable.c:496-502"
    status := .proven
    prop := ``c_Python_symtable_c__PySymtable_Free_L496_spec
    thm := some ``c_Python_symtable_c__PySymtable_Free_L496_thm },
  { id := "c-wp-Python-symtable-c-PySymtable-LookupOptional-L523"
    pyFile := "Python/symtable.c"
    pyFns := ["_PySymtable_LookupOptional"]
    statement := "_PySymtable_LookupOptional satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/symtable.c:523-535"
    status := .proven
    prop := ``c_Python_symtable_c__PySymtable_LookupOptional_L523_spec
    thm := some ``c_Python_symtable_c__PySymtable_LookupOptional_L523_thm },
  { id := "c-wp-Python-symtable-c-PyST-GetScope-L559"
    pyFile := "Python/symtable.c"
    pyFns := ["_PyST_GetScope"]
    statement := "_PyST_GetScope satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/symtable.c:559-566"
    status := .proven
    prop := ``c_Python_symtable_c__PyST_GetScope_L559_spec
    thm := some ``c_Python_symtable_c__PyST_GetScope_L559_thm },
  { id := "c-wp-Python-symtable-c-PyST-IsFunctionLike-L569"
    pyFile := "Python/symtable.c"
    pyFns := ["_PyST_IsFunctionLike"]
    statement := "_PyST_IsFunctionLike satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:569-576"
    status := .proven
    prop := ``c_Python_symtable_c__PyST_IsFunctionLike_L569_spec
    thm := some ``c_Python_symtable_c__PyST_IsFunctionLike_L569_thm },
  { id := "c-wp-Python-symtable-c-symtable-analyze-L1391"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_analyze"]
    statement := "symtable_analyze satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:1391-1415"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_analyze_L1391_spec
    thm := some ``c_Python_symtable_c_symtable_analyze_L1391_thm },
  { id := "c-wp-Python-symtable-c-symtable-lookup-entry-L1508"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_lookup_entry"]
    statement := "symtable_lookup_entry satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/symtable.c:1508-1519"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_lookup_entry_L1508_spec
    thm := some ``c_Python_symtable_c_symtable_lookup_entry_L1508_thm }
]

end PyLean.CWP.CWave10e
