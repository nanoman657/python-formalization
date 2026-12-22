import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29aj

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/compile.c:112-156` (`compiler_setup`). -/
def c_Python_compile_c_compiler_setup_L112_fn : CFunc :=
  { name := "compiler_setup"
    pyFile := "Python/compile.c"
    lineStart := 112
    lineEnd := 156
    params := ["c", "mod", "filename", "flags", "optimize", "arena", "module"]
    body := (.seq (.assignLocal "local_flags" (.opaque "compound_lit" [])) (.seq (.assignField (.var "c") "c_const_cache" (.call "PyDict_New" [])) (.seq (.ifElse (.unop .not (.field (.var "c") "c_const_cache")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "c") "c_stack" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.unop .not (.field (.var "c") "c_stack")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "c") "c_filename" (.call "__cwp_Py_NewRef" [(.var "filename")])) (.seq (.ifElse (.unop .not (.call "_PyFuture_FromAST" [(.var "mod"), (.var "filename"), (.unop .addr (.field (.var "c") "c_future"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "c") "c_module" (.call "__cwp_Py_XNewRef" [(.var "module")])) (.seq (.ifElse (.unop .not (.var "flags")) (.assignLocal "flags" (.unop .addr (.var "local_flags"))) .nop) (.seq (.assignLocal "merged" (.binop .bor (.field (.field (.var "c") "c_future") "ff_features") (.field (.var "flags") "cf_flags"))) (.seq (.assignField (.field (.var "c") "c_future") "ff_features" (.var "merged")) (.seq (.assignField (.var "flags") "cf_flags" (.var "merged")) (.seq (.assignField (.var "c") "c_flags" (.unop .deref (.var "flags"))) (.seq (.assignField (.var "c") "c_optimize" (.ite (.binop .eq (.var "optimize") (.unop .neg (.int 1))) (.field (.call "_Py_GetConfig" []) "optimization_level") (.var "optimize"))) (.seq (.assignField (.var "c") "c_save_nested_seqs" (.int 0)) (.seq (.ifElse (.unop .not (.call "_PyAST_Preprocess" [(.var "mod"), (.var "arena"), (.var "filename"), (.field (.var "c") "c_optimize"), (.var "merged"), (.int 0), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "c") "c_st" (.call "_PySymtable_Build" [(.var "mod"), (.var "filename"), (.unop .addr (.field (.var "c") "c_future"))])) (.seq (.ifElse (.binop .eq (.field (.var "c") "c_st") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "no symtable")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))))))))))))))) }

def c_Python_compile_c_compiler_setup_L112_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_mod : CVal) (o_filename : Nat) (o_flags : Nat) (a_optimize : CVal) (a_arena : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalUnOp .not ((s_1.2.setField o_c "c_const_cache" s_1.1).fields o_c "c_const_cache"))).truthy = true → ((callCFuncHeap c_Python_compile_c_compiler_setup_L112_fn [(CVal.ptr o_c), a_mod, (CVal.ptr o_filename), (CVal.ptr o_flags), a_optimize, a_arena, a_module] h).fields o_c "c_const_cache" = s_1.1 ∧ (∀ f' : String, f' ≠ "c_const_cache" → (callCFuncHeap c_Python_compile_c_compiler_setup_L112_fn [(CVal.ptr o_c), a_mod, (CVal.ptr o_filename), (CVal.ptr o_flags), a_optimize, a_arena, a_module] h).fields o_c f' = h.fields o_c f') ∧ callCFuncRet c_Python_compile_c_compiler_setup_L112_fn [(CVal.ptr o_c), a_mod, (CVal.ptr o_filename), (CVal.ptr o_flags), a_optimize, a_arena, a_module] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_compile_c_compiler_setup_L112_thm : c_Python_compile_c_compiler_setup_L112_spec := by unfold c_Python_compile_c_compiler_setup_L112_spec c_Python_compile_c_compiler_setup_L112_fn; c_wp_loop

/-- Mirror of `Python/compile.c:211-234` (`_PyCompile_MaybeAddStaticAttributeToClass`). -/
def c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_fn (fuel : Nat) : CFunc :=
  { name := "_PyCompile_MaybeAddStaticAttributeToClass"
    pyFile := "Python/compile.c"
    lineStart := 211
    lineEnd := 234
    params := ["c", "e"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "e") "kind") (.int 23))])) (.seq (.assignLocal "attr_value" (.field (.field (.field (.var "e") "v") "Attribute") "value")) (.seq (.ifElse (.binop .or (.binop .or (.binop .ne (.field (.var "attr_value") "kind") (.int 26)) (.binop .ne (.field (.field (.field (.var "e") "v") "Attribute") "ctx") (.int 2))) (.unop .not (.call "_PyUnicode_EqualToASCIIString" [(.field (.field (.field (.var "attr_value") "v") "Name") "id"), (.str "self")]))) (.ret (.int 0)) .nop) (.seq (.callAssign "stack_size" "__cwp_PyList_GET_SIZE" [(.field (.var "c") "c_stack")]) (.seq (.seq (.assignLocal "i" (.binop .sub (.var "stack_size") (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.callAssign "capsule" "__cwp_PyList_GET_ITEM" [(.field (.var "c") "c_stack"), (.var "i")]) (.seq (.callAssign "u" "PyCapsule_GetPointer" [(.var "capsule"), (.str "compile.c compiler unit")]) (.seq (.exprStmt (.call "__cwp_assert" [(.var "u")])) (.ifElse (.binop .eq (.field (.var "u") "u_scope_type") (.int 1)) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "u") "u_static_attributes")])) (.ifElse (.binop .eq (.call "PySet_Add" [(.field (.var "u") "u_static_attributes"), (.field (.field (.field (.var "e") "v") "Attribute") "attr")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) .nop)))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.int 0))))))) }

def c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_c : Nat) (o_e : Nat),
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "v") "Name") "id"), (CVal.str "self")] h; (((evalBinOp .or (evalBinOp .or (evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "kind") (CVal.int 26)) (evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "ctx") (CVal.int 2))) (evalUnOp .not s_1.1))).truthy = true → (callCFuncRet (c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_fn (fuel + 2)) [(CVal.ptr o_c), (CVal.ptr o_e)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "v") "Name") "id"), (CVal.str "self")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_SIZE" [(s_1.2.fields o_c "c_stack")] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "value") "kind") (CVal.int 26)) (evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_e "v") "Attribute") "ctx") (CVal.int 2))) (evalUnOp .not s_1.1))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_2.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_fn (fuel + 2)) [(CVal.ptr o_c), (CVal.ptr o_e)] h = (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_thm : c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_spec := by unfold c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_spec c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_fn; c_wp_loop

/-- Mirror of `Python/compile.c:237-337` (`_PyCompile_SetQualname`). -/
def c_Python_compile_c__PyCompile_SetQualname_L237_fn : CFunc :=
  { name := "_PyCompile_SetQualname"
    pyFile := "Python/compile.c"
    lineStart := 237
    lineEnd := 337
    params := ["c"]
    body := (.seq (.assignLocal "u" (.field (.var "c") "u")) (.seq (.ifElse (.binop .eq (.field (.var "u") "u_scope_type") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "base" (.int 0)) (.seq (.callAssign "stack_size" "__cwp_PyList_GET_SIZE" [(.field (.var "c") "c_stack")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "stack_size") (.int 1))])) (.seq (.ifElse (.binop .gt (.var "stack_size") (.int 1)) (.seq (.assignLocal "force_global" (.int 0)) (.seq (.callAssign "capsule" "__cwp_PyList_GET_ITEM" [(.field (.var "c") "c_stack"), (.binop .sub (.var "stack_size") (.int 1))]) (.seq (.callAssign "parent" "PyCapsule_GetPointer" [(.var "capsule"), (.str "compile.c compiler unit")]) (.seq (.exprStmt (.call "__cwp_assert" [(.var "parent")])) (.seq (.ifElse (.binop .eq (.field (.var "parent") "u_scope_type") (.int 6)) (.seq (.ifElse (.binop .eq (.var "stack_size") (.int 2)) (.seq (.assignField (.field (.var "u") "u_metadata") "u_qualname" (.call "__cwp_Py_NewRef" [(.field (.field (.var "u") "u_metadata") "u_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "capsule" "__cwp_PyList_GET_ITEM" [(.field (.var "c") "c_stack"), (.binop .sub (.var "stack_size") (.int 2))]) (.seq (.callAssign "parent" "PyCapsule_GetPointer" [(.var "capsule"), (.str "compile.c compiler unit")]) (.exprStmt (.call "__cwp_assert" [(.var "parent")]))))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.field (.var "u") "u_scope_type") (.int 2)) (.binop .eq (.field (.var "u") "u_scope_type") (.int 3))) (.binop .eq (.field (.var "u") "u_scope_type") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.var "u") "u_metadata") "u_name")])) (.seq (.callAssign "mangled" "_Py_Mangle" [(.field (.var "parent") "u_private"), (.field (.field (.var "u") "u_metadata") "u_name")]) (.seq (.ifElse (.unop .not (.var "mangled")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "scope" "_PyST_GetScope" [(.field (.var "parent") "u_ste"), (.var "mangled")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mangled")])) (.seq (.ifElse (.binop .eq (.var "scope") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "scope") (.int 3))])) (.ifElse (.binop .eq (.var "scope") (.int 2)) (.assignLocal "force_global" (.int 1)) .nop)))))))) .nop) (.seq (.ifElse (.unop .not (.var "force_global")) (.ifElse (.binop .or (.binop .or (.binop .eq (.field (.var "parent") "u_scope_type") (.int 2)) (.binop .eq (.field (.var "parent") "u_scope_type") (.int 3))) (.binop .eq (.field (.var "parent") "u_scope_type") (.int 4))) (.seq (.callAssign "base" "PyUnicode_Concat" [(.field (.field (.var "parent") "u_metadata") "u_qualname"), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dot_locals" []))]) (.ifElse (.binop .eq (.var "base") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.callAssign "base" "__cwp_Py_NewRef" [(.field (.field (.var "parent") "u_metadata") "u_qualname")])) .nop) (.ifElse (.binop .ne (.field (.field (.var "u") "u_ste") "ste_function_name") (.int 0)) (.seq (.assignLocal "tmp" (.var "base")) (.seq (.callAssign "base" "PyUnicode_FromFormat" [(.str "%U.%U"), (.var "base"), (.field (.field (.var "u") "u_ste") "ste_function_name")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tmp")])) (.ifElse (.binop .eq (.var "base") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))) .nop)))))))) (.ifElse (.binop .ne (.field (.field (.var "u") "u_ste") "ste_function_name") (.int 0)) (.callAssign "base" "__cwp_Py_NewRef" [(.field (.field (.var "u") "u_ste") "ste_function_name")]) .nop)) (.seq (.ifElse (.binop .ne (.var "base") (.int 0)) (.seq (.callAssign "name" "PyUnicode_Concat" [(.var "base"), (.ite (.binop .lt (.int 46) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 46))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 46) (.int 128)))))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "base")])) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyUnicode_Append" [(.unop .addr (.var "name")), (.field (.field (.var "u") "u_metadata") "u_name")])) (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))))) (.callAssign "name" "__cwp_Py_NewRef" [(.field (.field (.var "u") "u_metadata") "u_name")])) (.seq (.assignField (.field (.var "u") "u_metadata") "u_qualname" (.var "name")) (.ret (.int 0)))))))))) }

def c_Python_compile_c__PyCompile_SetQualname_L237_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_scope_type") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_SetQualname_L237_fn [(CVal.ptr o_c)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_c "c_stack")] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(s_1.2.fields o_c "c_stack"), (evalBinOp .sub s_1.1 (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "PyCapsule_GetPointer" [s_2.1, (CVal.str "compile.c compiler unit")] s_2.2; (((evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_scope_type") (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 1))).truthy = true → ((evalBinOp .eq (fieldVal s_3.2 s_3.1 "u_scope_type") (CVal.int 6))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 2))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_SetQualname_L237_fn [(CVal.ptr o_c)] h = (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_SetQualname_L237_thm : c_Python_compile_c__PyCompile_SetQualname_L237_spec := by unfold c_Python_compile_c__PyCompile_SetQualname_L237_spec c_Python_compile_c__PyCompile_SetQualname_L237_fn; c_wp_loop

/-- Mirror of `Python/compile.c:343-452` (`const_cache_insert`). -/
def c_Python_compile_c_const_cache_insert_L343_fn (fuel : Nat) : CFunc :=
  { name := "const_cache_insert"
    pyFile := "Python/compile.c"
    lineStart := 343
    lineEnd := 452
    params := ["const_cache", "o", "recursive"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "const_cache"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.ifElse (.binop .or (.binop .eq (.var "o") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "o") (.unop .addr (.var "_Py_EllipsisObject")))) (.ret (.var "o")) .nop) (.seq (.callAssign "key" "_PyCode_ConstantKey" [(.var "o")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyDict_SetDefaultRef" [(.var "const_cache"), (.var "key"), (.var "key"), (.unop .addr (.var "t"))]) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.var "t"))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "t")])) (.seq (.ifElse (.unop .not (.var "recursive")) (.ret (.var "key")) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "o"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "len" "__cwp_PyTuple_GET_SIZE" [(.var "o")]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "o"), (.var "i")]) (.seq (.callAssign "u" "const_cache_insert" [(.var "const_cache"), (.var "item"), (.var "recursive")]) (.seq (.ifElse (.binop .eq (.var "u") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "u"), (.unop .addr (.var "PyTuple_Type"))]) (.callAssign "v" "__cwp_PyTuple_GET_ITEM" [(.var "u"), (.int 1)]) (.assignLocal "v" (.var "u"))) (.seq (.ifElse (.binop .ne (.var "v") (.var "item")) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "o"), (.var "i"), (.call "__cwp_Py_NewRef" [(.var "v")])])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")]))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "u")]))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "o"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "key"), (.unop .addr (.var "PyTuple_Type"))])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "__cwp_PyTuple_GET_SIZE" [(.var "key")]) (.int 2))])) (.seq (.callAssign "len" "__cwp_PySet_GET_SIZE" [(.var "o")]) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.ret (.var "key")) .nop) (.seq (.callAssign "tuple" "PyTuple_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "pos" (.int 0))) (.seq (.whileLoop fuel (.call "_PySet_NextEntry" [(.var "o"), (.unop .addr (.var "pos")), (.unop .addr (.var "item")), (.unop .addr (.var "hash"))]) (.seq (.callAssign "k" "const_cache_insert" [(.var "const_cache"), (.var "item"), (.var "recursive")]) (.seq (.ifElse (.binop .eq (.var "k") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "k"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "u" "__cwp_Py_NewRef" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "k"), (.int 1)])]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "k")]))) (.assignLocal "u" (.var "k"))) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "tuple"), (.var "i"), (.var "u")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) (.seq (.callAssign "new" "PyFrozenSet_New" [(.var "tuple")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.seq (.ifElse (.binop .eq (.var "new") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "__cwp_PyTuple_GET_ITEM" [(.var "key"), (.int 1)]) (.var "o"))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "o")])) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "key"), (.int 1), (.var "new")]))))))))))))))) .nop)) (.ret (.var "key"))))))))))) }

def c_Python_compile_c_const_cache_insert_L343_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_const_cache : Nat) (o_o : Nat) (a_recursive : CVal),
    (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_o) (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (CVal.ptr o_o) (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet (c_Python_compile_c_const_cache_insert_L343_fn (fuel + 2)) [(CVal.ptr o_const_cache), (CVal.ptr o_o), a_recursive] h = (CVal.ptr o_o))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_const_cache), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyCode_ConstantKey" [(CVal.ptr o_o)] s_1.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_o) (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (CVal.ptr o_o) (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_compile_c_const_cache_insert_L343_fn (fuel + 2)) [(CVal.ptr o_const_cache), (CVal.ptr o_o), a_recursive] h = (CVal.int 0))))

theorem c_Python_compile_c_const_cache_insert_L343_thm : c_Python_compile_c_const_cache_insert_L343_spec := by unfold c_Python_compile_c_const_cache_insert_L343_spec c_Python_compile_c_const_cache_insert_L343_fn; c_wp_loop

/-- Mirror of `Python/compile.c:735-770` (`_PyCompile_ExitScope`). -/
def c_Python_compile_c__PyCompile_ExitScope_L735_fn : CFunc :=
  { name := "_PyCompile_ExitScope"
    pyFile := "Python/compile.c"
    lineStart := 735
    lineEnd := 770
    params := ["c"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.assignLocal "nested_seq" (.int 0)) (.seq (.ifElse (.field (.var "c") "c_save_nested_seqs") (.seq (.assignLocal "nested_seq" (.field (.field (.var "c") "u") "u_instr_sequence")) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "nested_seq")]))) .nop) (.seq (.exprStmt (.call "compiler_unit_free" [(.field (.var "c") "u")])) (.seq (.assignLocal "n" (.binop .sub (.call "__cwp_PyList_GET_SIZE" [(.field (.var "c") "c_stack")]) (.int 1))) (.seq (.ifElse (.binop .ge (.var "n") (.int 0)) (.seq (.callAssign "capsule" "__cwp_PyList_GET_ITEM" [(.field (.var "c") "c_stack"), (.var "n")]) (.seq (.assignField (.var "c") "u" (.call "PyCapsule_GetPointer" [(.var "capsule"), (.str "compile.c compiler unit")])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "c") "u")])) (.seq (.ifElse (.binop .lt (.call "PySequence_DelItem" [(.field (.var "c") "c_stack"), (.var "n")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while removing the last compiler stack item")])) .nop) (.ifElse (.binop .ne (.var "nested_seq") (.int 0)) (.ifElse (.binop .lt (.call "_PyInstructionSequence_AddNested" [(.field (.field (.var "c") "u") "u_instr_sequence"), (.var "nested_seq")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while appending nested instruction sequence")])) .nop) .nop))))) (.assignField (.var "c") "u" (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "nested_seq")])) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")]))))))))) }

def c_Python_compile_c__PyCompile_ExitScope_L735_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "compiler_unit_free" [(s_1.2.fields o_c "u")] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_GET_SIZE" [(s_2.2.fields o_c "c_stack")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XDECREF" [(CVal.int 0)] (s_3.2.setField o_c "u" (CVal.int 0)); let s_5 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_4.2; (((s_1.2.fields o_c "c_save_nested_seqs")).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_3.1 (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_compile_c__PyCompile_ExitScope_L735_fn [(CVal.ptr o_c)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_compile_c__PyCompile_ExitScope_L735_fn [(CVal.ptr o_c)] h).exc = (s_5.2).exc)))

theorem c_Python_compile_c__PyCompile_ExitScope_L735_thm : c_Python_compile_c__PyCompile_ExitScope_L735_spec := by unfold c_Python_compile_c__PyCompile_ExitScope_L735_spec c_Python_compile_c__PyCompile_ExitScope_L735_fn; c_wp_loop

/-- Mirror of `Python/compile.c:777-795` (`_PyCompile_PushFBlock`). -/
def c_Python_compile_c__PyCompile_PushFBlock_L777_fn : CFunc :=
  { name := "_PyCompile_PushFBlock"
    pyFile := "Python/compile.c"
    lineStart := 777
    lineEnd := 795
    params := ["c", "loc", "t", "block_label", "exit", "datum"]
    body := (.seq (.ifElse (.binop .ge (.field (.field (.var "c") "u") "u_nfblocks") (.int 21)) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "too many statically nested blocks")])) .nop) (.seq (.assignLocal "f" (.unop .addr (.index (.field (.field (.var "c") "u") "u_fblock") (.binop .add (.field (.field (.var "c") "u") "u_nfblocks") (.int 1))))) (.seq (.assignField (.var "f") "fb_type" (.var "t")) (.seq (.assignField (.var "f") "fb_block" (.var "block_label")) (.seq (.assignField (.var "f") "fb_loc" (.var "loc")) (.seq (.assignField (.var "f") "fb_exit" (.var "exit")) (.seq (.assignField (.var "f") "fb_datum" (.var "datum")) (.seq (.ifElse (.binop .eq (.var "t") (.int 5)) (.assignField (.var "c") "c_disable_warning" (.binop .add (.field (.var "c") "c_disable_warning") (.int 1))) .nop) (.ret (.int 0)))))))))) }

def c_Python_compile_c__PyCompile_PushFBlock_L777_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_loc : CVal) (a_t : CVal) (a_block_label : CVal) (a_exit : CVal) (a_datum : CVal),
    (let s_1 := defaultCEnv "_PyCompile_Error" [(CVal.ptr o_c), a_loc, (CVal.str "too many statically nested blocks")] h; (((evalBinOp .ge (fieldVal h (h.fields o_c "u") "u_nfblocks") (CVal.int 21))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_PushFBlock_L777_fn [(CVal.ptr o_c), a_loc, a_t, a_block_label, a_exit, a_datum] h = s_1.1))) ∧
    (((evalBinOp .ge (fieldVal h (h.fields o_c "u") "u_nfblocks") (CVal.int 21))).truthy = false → ((evalBinOp .eq a_t (CVal.int 5))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_PushFBlock_L777_fn [(CVal.ptr o_c), a_loc, a_t, a_block_label, a_exit, a_datum] h = (CVal.int 0)))

theorem c_Python_compile_c__PyCompile_PushFBlock_L777_thm : c_Python_compile_c__PyCompile_PushFBlock_L777_spec := by unfold c_Python_compile_c__PyCompile_PushFBlock_L777_spec c_Python_compile_c__PyCompile_PushFBlock_L777_fn; c_wp_loop

/-- Mirror of `Python/compile.c:864-891` (`compiler_codegen`). -/
def c_Python_compile_c_compiler_codegen_L864_fn : CFunc :=
  { name := "compiler_codegen"
    pyFile := "Python/compile.c"
    lineStart := 864
    lineEnd := 891
    params := ["c", "mod"]
    body := (.seq (.ifElse (.binop .eq (.call "_PyCodegen_EnterAnonymousScope" [(.var "c"), (.var "mod")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "c") "u") "u_scope_type") (.int 0))])) (.seq (.switch (.field (.var "mod") "kind") [(1, (.seq (.assignLocal "stmts" (.field (.field (.field (.var "mod") "v") "Module") "body")) (.ifElse (.binop .eq (.call "_PyCodegen_Module" [(.var "c"), (.call "start_location" [(.var "stmts")]), (.var "stmts"), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))), (2, (.seq (.assignField (.var "c") "c_interactive" (.int 1)) (.seq (.assignLocal "stmts" (.field (.field (.field (.var "mod") "v") "Interactive") "body")) (.ifElse (.binop .eq (.call "_PyCodegen_Module" [(.var "c"), (.call "start_location" [(.var "stmts")]), (.var "stmts"), (.int 1)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))), (3, (.ifElse (.binop .eq (.call "_PyCodegen_Expression" [(.var "c"), (.field (.field (.field (.var "mod") "v") "Expression") "body")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))] (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "module kind %d should not be possible"), (.field (.var "mod") "kind")])) (.ret (.unop .neg (.int 1))))) (.ret (.int 0))))) }

def c_Python_compile_c_compiler_codegen_L864_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (o_mod : Nat),
    (let s_1 := defaultCEnv "_PyCodegen_EnterAnonymousScope" [(CVal.ptr o_c), (CVal.ptr o_mod)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_compile_c_compiler_codegen_L864_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCodegen_EnterAnonymousScope" [(CVal.ptr o_c), (CVal.ptr o_mod)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (∀ k ∈ [1, 2, 3], (s_1.2.fields o_mod "kind") ≠ CVal.int k) → ((callCFuncHeap c_Python_compile_c_compiler_codegen_L864_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h).exc.isSome = true ∧ callCFuncRet c_Python_compile_c_compiler_codegen_L864_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_compile_c_compiler_codegen_L864_thm : c_Python_compile_c_compiler_codegen_L864_spec := by unfold c_Python_compile_c_compiler_codegen_L864_spec c_Python_compile_c_compiler_codegen_L864_fn; c_wp_loop

/-- Mirror of `Python/compile.c:954-990` (`_PyCompile_LookupArg`). -/
def c_Python_compile_c__PyCompile_LookupArg_L954_fn : CFunc :=
  { name := "_PyCompile_LookupArg"
    pyFile := "Python/compile.c"
    lineStart := 954
    lineEnd := 990
    params := ["c", "co", "name"]
    body := (.seq (.callAssign "reftype" "_PyCompile_GetRefType" [(.var "c"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "reftype") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "reftype") (.int 5)) (.callAssign "arg" "dict_lookup_arg" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_cellvars"), (.var "name")]) (.callAssign "arg" "dict_lookup_arg" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_freevars"), (.var "name")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "arg") (.unop .neg (.int 1))) (.unop .not (.call "PyErr_Occurred" []))) (.seq (.callAssign "freevars" "_PyCode_GetFreevars" [(.var "co")]) (.seq (.ifElse (.binop .eq (.var "freevars") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "compiler_lookup_arg(name=%R) with reftype=%d failed in %S; freevars of code %S: "), (.var "name"), (.var "reftype"), (.field (.field (.field (.var "c") "u") "u_metadata") "u_name"), (.field (.var "co") "co_name"), (.var "freevars")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "freevars")])) (.ret (.unop .neg (.int 1))))))) .nop) (.ret (.var "arg")))))) }

def c_Python_compile_c__PyCompile_LookupArg_L954_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (o_co : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyCompile_GetRefType" [(CVal.ptr o_c), a_name] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_LookupArg_L954_fn [(CVal.ptr o_c), (CVal.ptr o_co), a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_GetRefType" [(CVal.ptr o_c), a_name] h; let s_2 := defaultCEnv "dict_lookup_arg" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_c "u") "u_metadata") "u_cellvars"), a_name] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 5))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_LookupArg_L954_fn [(CVal.ptr o_c), (CVal.ptr o_co), a_name] h = s_2.1)))

theorem c_Python_compile_c__PyCompile_LookupArg_L954_thm : c_Python_compile_c__PyCompile_LookupArg_L954_spec := by unfold c_Python_compile_c__PyCompile_LookupArg_L954_spec c_Python_compile_c__PyCompile_LookupArg_L954_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1010-1057` (`_PyCompile_ResolveNameop`). -/
def c_Python_compile_c__PyCompile_ResolveNameop_L1010_fn : CFunc :=
  { name := "_PyCompile_ResolveNameop"
    pyFile := "Python/compile.c"
    lineStart := 1010
    lineEnd := 1057
    params := ["c", "mangled", "scope", "optype", "arg"]
    body := (.seq (.assignLocal "dict" (.field (.field (.field (.var "c") "u") "u_metadata") "u_names")) (.seq (.exprStmt (.int 3)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "scope") (.int 0))])) (.seq (.switch (.var "scope") [(4, (.seq (.assignLocal "dict" (.field (.field (.field (.var "c") "u") "u_metadata") "u_freevars")) (.exprStmt (.int 2)))), (5, (.seq (.assignLocal "dict" (.field (.field (.field (.var "c") "u") "u_metadata") "u_cellvars")) (.exprStmt (.int 2)))), (1, (.ifElse (.call "_PyST_IsFunctionLike" [(.field (.field (.var "c") "u") "u_ste")]) (.exprStmt (.int 0)) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_fasthidden"), (.var "mangled"), (.unop .addr (.var "item"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "item") (.unop .addr (.bool true))) (.exprStmt (.int 0)) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "item")])))))), (3, (.ifElse (.call "_PyST_IsFunctionLike" [(.field (.field (.var "c") "u") "u_ste")]) (.exprStmt (.int 1)) .nop)), (2, (.exprStmt (.int 1)))] .nop) (.seq (.ifElse (.binop .ne (.unop .deref (.var "optype")) (.int 0)) (.seq (.exprStmt (.call "_PyCompile_DictAddObj" [(.var "dict"), (.var "mangled")])) (.ifElse (.binop .eq (.unop .deref (.var "arg")) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ret (.int 0))))))) }

def c_Python_compile_c__PyCompile_ResolveNameop_L1010_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_mangled : CVal) (i_scope : Int) (a_optype : CVal) (a_arg : CVal),
    (i_scope = 4 → ((evalBinOp .ne (evalUnOp .deref a_optype) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_ResolveNameop_L1010_fn [(CVal.ptr o_c), a_mangled, (CVal.int i_scope), a_optype, a_arg] h = (CVal.int 0))) ∧
    (i_scope = 5 → ((evalBinOp .ne (evalUnOp .deref a_optype) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_ResolveNameop_L1010_fn [(CVal.ptr o_c), a_mangled, (CVal.int i_scope), a_optype, a_arg] h = (CVal.int 0))) ∧
    (i_scope = 4 → ((evalBinOp .ne (evalUnOp .deref a_optype) (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_arg) (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_ResolveNameop_L1010_fn [(CVal.ptr o_c), a_mangled, (CVal.int i_scope), a_optype, a_arg] h = (CVal.int 0)))

theorem c_Python_compile_c__PyCompile_ResolveNameop_L1010_thm : c_Python_compile_c__PyCompile_ResolveNameop_L1010_spec := by unfold c_Python_compile_c__PyCompile_ResolveNameop_L1010_spec c_Python_compile_c__PyCompile_ResolveNameop_L1010_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1060-1141` (`_PyCompile_TweakInlinedComprehensionScopes`). -/
def c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_fn (fuel : Nat) : CFunc :=
  { name := "_PyCompile_TweakInlinedComprehensionScopes"
    pyFile := "Python/compile.c"
    lineStart := 1060
    lineEnd := 1141
    params := ["c", "loc", "entry", "state"]
    body := (.seq (.assignLocal "in_class_block" (.binop .and (.binop .eq (.field (.field (.field (.var "c") "u") "u_ste") "ste_type") (.int 1)) (.unop .not (.field (.field (.var "c") "u") "u_in_inlined_comp")))) (.seq (.assignField (.field (.var "c") "u") "u_in_inlined_comp" (.binop .add (.field (.field (.var "c") "u") "u_in_inlined_comp") (.int 1))) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.field (.var "entry") "ste_symbols"), (.unop .addr (.var "pos")), (.unop .addr (.var "k")), (.unop .addr (.var "v"))]) (.seq (.callAssign "symbol" "PyLong_AsLong" [(.var "v")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .ge (.var "symbol") (.int 0)) (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.binop .eq (.var "symbol") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "scope" (.binop .band (.binop .shr (.var "symbol") (.int 12)) (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 2)) (.binop .shl (.int 2) (.int 1))) (.binop .shl (.int 2) (.int 2))))) (.seq (.callAssign "outsymbol" "_PyST_GetSymbol" [(.field (.field (.var "c") "u") "u_ste"), (.var "k")]) (.seq (.ifElse (.binop .eq (.var "outsymbol") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "outsc" (.binop .band (.binop .shr (.var "outsymbol") (.int 12)) (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 2)) (.binop .shl (.int 2) (.int 1))) (.binop .shl (.int 2) (.int 2))))) (.seq (.ifElse (.binop .or (.binop .and (.binop .and (.binop .ne (.var "scope") (.var "outsc")) (.binop .ne (.var "scope") (.int 4))) (.unop .not (.binop .and (.binop .eq (.var "scope") (.int 5)) (.binop .eq (.var "outsc") (.int 4))))) (.var "in_class_block")) (.seq (.ifElse (.binop .eq (.field (.var "state") "temp_symbols") (.int 0)) (.seq (.assignField (.var "state") "temp_symbols" (.call "PyDict_New" [])) (.ifElse (.binop .eq (.field (.var "state") "temp_symbols") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.field (.field (.field (.var "c") "u") "u_ste") "ste_symbols"), (.var "k"), (.var "v")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "outv" "PyLong_FromLong" [(.var "outsymbol")]) (.seq (.ifElse (.binop .eq (.var "outv") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyDict_SetItem" [(.field (.var "state") "temp_symbols"), (.var "k"), (.var "outv")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "outv")])) (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))))))) .nop) (.ifElse (.binop .or (.binop .and (.binop .band (.var "symbol") (.int 2)) (.unop .not (.binop .band (.var "symbol") (.binop .shl (.int 2) (.int 2))))) (.var "in_class_block")) (.ifElse (.unop .not (.call "_PyST_IsFunctionLike" [(.field (.field (.var "c") "u") "u_ste")])) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_fasthidden"), (.var "k"), (.unop .addr (.var "orig"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "orig") (.int 0)) (.binop .eq (.var "orig") (.unop .addr (.bool true)))) (.binop .eq (.var "orig") (.unop .addr (.bool false))))])) (.seq (.ifElse (.binop .ne (.var "orig") (.unop .addr (.bool true))) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_fasthidden"), (.var "k"), (.unop .addr (.bool true))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "orig")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "state") "fast_hidden") (.int 0)) (.seq (.assignField (.var "state") "fast_hidden" (.call "PySet_New" [(.int 0)])) (.ifElse (.binop .eq (.field (.var "state") "fast_hidden") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "orig")])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.ifElse (.binop .lt (.call "PySet_Add" [(.field (.var "state") "fast_hidden"), (.var "k")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "orig")])) (.ret (.unop .neg (.int 1)))) .nop))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "orig")]))))) .nop) .nop)))))))))) (.ret (.int 0)))))) }

def c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_c : Nat) (a_loc : CVal) (o_entry : Nat) (o_state : Nat),
    (let s_1 := defaultCEnv "PyDict_Next" [((setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .add (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))).fields o_entry "ste_symbols"), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] (setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .add (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))); ((s_1.1).truthy = false → (callCFuncRet (c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_fn (fuel + 2)) [(CVal.ptr o_c), a_loc, (CVal.ptr o_entry), (CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyDict_Next" [((setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .add (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))).fields o_entry "ste_symbols"), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] (setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .add (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))); let s_2 := defaultCEnv "PyLong_AsLong" [CVal.null] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_fn (fuel + 2)) [(CVal.ptr o_c), a_loc, (CVal.ptr o_entry), (CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_thm : c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_spec := by unfold c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_spec c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1144-1175` (`_PyCompile_RevertInlinedComprehensionScopes`). -/
def c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_fn (fuel : Nat) : CFunc :=
  { name := "_PyCompile_RevertInlinedComprehensionScopes"
    pyFile := "Python/compile.c"
    lineStart := 1144
    lineEnd := 1175
    params := ["c", "loc", "state"]
    body := (.seq (.assignField (.field (.var "c") "u") "u_in_inlined_comp" (.binop .sub (.field (.field (.var "c") "u") "u_in_inlined_comp") (.int 1))) (.seq (.ifElse (.field (.var "state") "temp_symbols") (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.field (.var "state") "temp_symbols"), (.unop .addr (.var "pos")), (.unop .addr (.var "k")), (.unop .addr (.var "v"))]) (.ifElse (.call "PyDict_SetItem" [(.field (.field (.field (.var "c") "u") "u_ste") "ste_symbols"), (.var "k"), (.var "v")]) (.ret (.unop .neg (.int 1))) .nop)) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "temp_symbols"))])))) .nop) (.seq (.ifElse (.field (.var "state") "fast_hidden") (.seq (.whileLoop fuel (.binop .gt (.call "PySet_Size" [(.field (.var "state") "fast_hidden")]) (.int 0)) (.seq (.callAssign "k" "PySet_Pop" [(.field (.var "state") "fast_hidden")]) (.seq (.ifElse (.binop .eq (.var "k") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyDict_SetItem" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_fasthidden"), (.var "k"), (.unop .addr (.bool false))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "k")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "k")])))))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "fast_hidden"))]))) .nop) (.ret (.int 0))))) }

def c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_c : Nat) (a_loc : CVal) (o_state : Nat),
    (let s_1 := defaultCEnv "PyDict_Next" [((setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .sub (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))).fields o_state "temp_symbols"), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] (setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .sub (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))); ((((setFieldVal h (h.fields o_c "u") "u_in_inlined_comp" (evalBinOp .sub (fieldVal h (h.fields o_c "u") "u_in_inlined_comp") (CVal.int 1))).fields o_state "temp_symbols")).truthy = true → (s_1.1).truthy = false → ((s_1.2.fields o_state "fast_hidden")).truthy = false → (callCFuncRet (c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_fn (fuel + 2)) [(CVal.ptr o_c), a_loc, (CVal.ptr o_state)] h = (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_thm : c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_spec := by unfold c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_spec c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1429-1459` (`compute_code_flags`). -/
def c_Python_compile_c_compute_code_flags_L1429_fn : CFunc :=
  { name := "compute_code_flags"
    pyFile := "Python/compile.c"
    lineStart := 1429
    lineEnd := 1459
    params := ["c"]
    body := (.seq (.assignLocal "ste" (.field (.field (.var "c") "u") "u_ste")) (.seq (.assignLocal "flags" (.int 0)) (.seq (.ifElse (.call "_PyST_IsFunctionLike" [(.var "ste")]) (.seq (.assignLocal "flags" (.binop .bor (.var "flags") (.binop .bor (.int 2) (.int 1)))) (.seq (.ifElse (.field (.var "ste") "ste_nested") (.assignLocal "flags" (.binop .bor (.var "flags") (.int 16))) .nop) (.seq (.ifElse (.binop .and (.field (.var "ste") "ste_generator") (.unop .not (.field (.var "ste") "ste_coroutine"))) (.assignLocal "flags" (.binop .bor (.var "flags") (.int 32))) .nop) (.seq (.ifElse (.binop .and (.field (.var "ste") "ste_generator") (.field (.var "ste") "ste_coroutine")) (.assignLocal "flags" (.binop .bor (.var "flags") (.int 512))) .nop) (.seq (.ifElse (.field (.var "ste") "ste_varargs") (.assignLocal "flags" (.binop .bor (.var "flags") (.int 4))) .nop) (.seq (.ifElse (.field (.var "ste") "ste_varkeywords") (.assignLocal "flags" (.binop .bor (.var "flags") (.int 8))) .nop) (.seq (.ifElse (.field (.var "ste") "ste_has_docstring") (.assignLocal "flags" (.binop .bor (.var "flags") (.int 67108864))) .nop) (.ifElse (.field (.var "ste") "ste_method") (.assignLocal "flags" (.binop .bor (.var "flags") (.int 134217728))) .nop)))))))) .nop) (.seq (.ifElse (.binop .and (.field (.var "ste") "ste_coroutine") (.unop .not (.field (.var "ste") "ste_generator"))) (.assignLocal "flags" (.binop .bor (.var "flags") (.int 128))) .nop) (.seq (.assignLocal "flags" (.binop .bor (.var "flags") (.binop .band (.field (.field (.var "c") "c_flags") "cf_flags") (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 131072) (.int 262144)) (.int 524288)) (.int 1048576)) (.int 2097152)) (.int 4194304)) (.int 8388608)) (.int 16777216))))) (.ret (.var "flags"))))))) }

def c_Python_compile_c_compute_code_flags_L1429_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (let s_1 := defaultCEnv "_PyST_IsFunctionLike" [(fieldVal h (h.fields o_c "u") "u_ste")] h; ((s_1.1).truthy = true → ((fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_nested")).truthy = true → ((evalBinOp .and (fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_generator") (evalUnOp .not (fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_coroutine")))).truthy = true → ((evalBinOp .and (fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_generator") (fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_coroutine"))).truthy = true → ((fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_varargs")).truthy = true → ((fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_varkeywords")).truthy = true → ((fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_has_docstring")).truthy = true → ((fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_method")).truthy = false → ((evalBinOp .and (fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_coroutine") (evalUnOp .not (fieldVal s_1.2 (fieldVal h (h.fields o_c "u") "u_ste") "ste_generator")))).truthy = false → (callCFuncRet c_Python_compile_c_compute_code_flags_L1429_fn [(CVal.ptr o_c)] h = (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 0) (evalBinOp .bor (CVal.int 2) (CVal.int 1))) (CVal.int 16)) (CVal.int 32)) (CVal.int 512)) (CVal.int 4)) (CVal.int 8)) (CVal.int 67108864)) (evalBinOp .band (fieldVal s_1.2 (s_1.2.fields o_c "c_flags") "cf_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 131072) (CVal.int 262144)) (CVal.int 524288)) (CVal.int 1048576)) (CVal.int 2097152)) (CVal.int 4194304)) (CVal.int 8388608)) (CVal.int 16777216)))))))

theorem c_Python_compile_c_compute_code_flags_L1429_thm : c_Python_compile_c_compute_code_flags_L1429_spec := by unfold c_Python_compile_c_compute_code_flags_L1429_spec c_Python_compile_c_compute_code_flags_L1429_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1462-1505` (`optimize_and_assemble_code_unit`). -/
def c_Python_compile_c_optimize_and_assemble_code_unit_L1462_fn : CFunc :=
  { name := "optimize_and_assemble_code_unit"
    pyFile := "Python/compile.c"
    lineStart := 1462
    lineEnd := 1505
    params := ["u", "const_cache", "code_flags", "filename"]
    body := (.seq (.assignLocal "g" (.int 0)) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "optimized_instrs")), (.int 0), (.opaque "sizeof_instr_sequence" [])])) (.seq (.assignLocal "co" (.int 0)) (.seq (.callAssign "consts" "consts_dict_keys_inorder" [(.field (.field (.var "u") "u_metadata") "u_consts")]) (.seq (.ifElse (.binop .eq (.var "consts") (.int 0)) .nop .nop) (.seq (.callAssign "g" "_PyCfg_FromInstructionSequence" [(.field (.var "u") "u_instr_sequence")]) (.seq (.ifElse (.binop .eq (.var "g") (.int 0)) .nop .nop) (.seq (.callAssign "nlocals" "__cwp_PyDict_GET_SIZE" [(.field (.field (.var "u") "u_metadata") "u_varnames")]) (.seq (.callAssign "nparams" "__cwp_PyList_GET_SIZE" [(.field (.field (.var "u") "u_ste") "ste_varnames")]) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.var "u") "u_metadata") "u_firstlineno")])) (.seq (.ifElse (.binop .lt (.call "_PyCfg_OptimizeCodeUnit" [(.var "g"), (.var "consts"), (.var "const_cache"), (.var "nlocals"), (.var "nparams"), (.field (.field (.var "u") "u_metadata") "u_firstlineno")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyCfg_OptimizedCfgToInstructionSequence" [(.var "g"), (.unop .addr (.field (.var "u") "u_metadata")), (.unop .addr (.var "stackdepth")), (.unop .addr (.var "nlocalsplus")), (.unop .addr (.var "optimized_instrs"))]) (.int 0)) .nop .nop) (.seq (.callAssign "co" "_PyAssemble_MakeCodeObject" [(.unop .addr (.field (.var "u") "u_metadata")), (.var "const_cache"), (.var "consts"), (.var "stackdepth"), (.unop .addr (.var "optimized_instrs")), (.var "nlocalsplus"), (.var "code_flags")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "consts")])) (.seq (.exprStmt (.call "PyInstructionSequence_Fini" [(.unop .addr (.var "optimized_instrs"))])) (.seq (.exprStmt (.call "_PyCfgBuilder_Free" [(.var "g")])) (.ret (.var "co")))))))))))))))))) }

def c_Python_compile_c_optimize_and_assemble_code_unit_L1462_spec : Prop :=
  ∀ (h : CHeap) (o_u : Nat) (a_const_cache : CVal) (a_code_flags : CVal) (a_filename : CVal),
    (let s_1 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_instr_sequence" [])] h; let s_2 := defaultCEnv "consts_dict_keys_inorder" [(fieldVal s_1.2 (s_1.2.fields o_u "u_metadata") "u_consts")] s_1.2; let s_3 := defaultCEnv "_PyCfg_FromInstructionSequence" [(s_2.2.fields o_u "u_instr_sequence")] s_2.2; let s_4 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(fieldVal s_3.2 (s_3.2.fields o_u "u_metadata") "u_varnames")] s_3.2; let s_5 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_4.2 (s_4.2.fields o_u "u_ste") "ste_varnames")] s_4.2; let s_6 := defaultCEnv "_PyCfg_OptimizeCodeUnit" [s_3.1, s_2.1, a_const_cache, s_4.1, s_5.1, (fieldVal s_5.2 (s_5.2.fields o_u "u_metadata") "u_firstlineno")] s_5.2; let s_7 := defaultCEnv "_PyCfg_OptimizedCfgToInstructionSequence" [s_3.1, (evalUnOp .addr (s_6.2.fields o_u "u_metadata")), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_PyAssemble_MakeCodeObject" [(evalUnOp .addr (s_7.2.fields o_u "u_metadata")), a_const_cache, s_2.1, CVal.null, (evalUnOp .addr CVal.null), CVal.null, a_code_flags] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c_optimize_and_assemble_code_unit_L1462_fn [(CVal.ptr o_u), a_const_cache, a_code_flags, a_filename] h = s_8.1)))

theorem c_Python_compile_c_optimize_and_assemble_code_unit_L1462_thm : c_Python_compile_c_optimize_and_assemble_code_unit_L1462_spec := by unfold c_Python_compile_c_optimize_and_assemble_code_unit_L1462_spec c_Python_compile_c_optimize_and_assemble_code_unit_L1462_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1661-1745` (`_PyCompile_CodeGen`). -/
def c_Python_compile_c__PyCompile_CodeGen_L1661_fn : CFunc :=
  { name := "_PyCompile_CodeGen"
    pyFile := "Python/compile.c"
    lineStart := 1661
    lineEnd := 1745
    params := ["ast", "filename", "pflags", "optimize", "compile_mode"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "metadata" (.int 0)) (.seq (.assignLocal "consts_list" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyAST_Check" [(.var "ast")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected an AST")])) (.ret (.int 0))) .nop) (.seq (.callAssign "arena" "_PyArena_New" []) (.seq (.ifElse (.binop .eq (.var "arena") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "PyAST_obj2mod" [(.var "ast"), (.var "arena"), (.var "compile_mode")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "mod") (.int 0)) (.unop .not (.call "_PyAST_Validate" [(.var "mod")]))) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.int 0))) .nop) (.seq (.callAssign "c" "new_compiler" [(.var "mod"), (.var "filename"), (.var "pflags"), (.var "optimize"), (.var "arena"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "c") (.int 0)) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "c") "c_save_nested_seqs" (.int 1)) (.seq (.callAssign "metadata" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "metadata") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "compiler_codegen" [(.var "c"), (.var "mod")]) (.int 0)) .nop .nop) (.seq (.assignLocal "umd" (.unop .addr (.field (.field (.var "c") "u") "u_metadata"))) (.seq (.seq (.callAssign "v" "PyLong_FromLong" [(.field (.var "umd") "u_argcount")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "metadata"), (.str "argcount"), (.var "v")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "v")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))))) (.seq (.seq (.callAssign "v" "PyLong_FromLong" [(.field (.var "umd") "u_posonlyargcount")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "metadata"), (.str "posonlyargcount"), (.var "v")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "v")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))))) (.seq (.seq (.callAssign "v" "PyLong_FromLong" [(.field (.var "umd") "u_kwonlyargcount")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "metadata"), (.str "kwonlyargcount"), (.var "v")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "v")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))))) (.seq (.assignLocal "addNone" (.binop .ne (.field (.var "mod") "kind") (.int 3))) (.seq (.ifElse (.binop .lt (.call "_PyCodegen_AddReturnAtEnd" [(.var "c"), (.var "addNone")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyInstructionSequence_ApplyLabelMap" [(.call "_PyCompile_InstrSequence" [(.var "c")])]) (.int 0)) .nop .nop) (.seq (.callAssign "consts_list" "consts_dict_keys_inorder" [(.field (.var "umd") "u_consts")]) (.seq (.ifElse (.binop .eq (.var "consts_list") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "metadata"), (.str "consts"), (.var "consts_list")]) (.int 0)) .nop .nop) (.seq (.callAssign "res" "_PyTuple_FromPair" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "metadata")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "consts_list")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "metadata")])) (.seq (.ifElse (.binop .ne (.field (.var "c") "u") (.int 0)) (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) .nop) (.seq (.exprStmt (.call "compiler_free" [(.var "c")])) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "res")))))))))))))))))))))))))))))))) }

def c_Python_compile_c__PyCompile_CodeGen_L1661_spec : Prop :=
  ∀ (h : CHeap) (a_ast : CVal) (a_filename : CVal) (a_pflags : CVal) (a_optimize : CVal) (a_compile_mode : CVal),
    (let s_1 := defaultCEnv "PyAST_Check" [a_ast] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_compile_c__PyCompile_CodeGen_L1661_fn [a_ast, a_filename, a_pflags, a_optimize, a_compile_mode] h).exc.isSome = true ∧ callCFuncRet c_Python_compile_c__PyCompile_CodeGen_L1661_fn [a_ast, a_filename, a_pflags, a_optimize, a_compile_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyAST_Check" [a_ast] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_CodeGen_L1661_fn [a_ast, a_filename, a_pflags, a_optimize, a_compile_mode] h = (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_CodeGen_L1661_thm : c_Python_compile_c__PyCompile_CodeGen_L1661_spec := by unfold c_Python_compile_c__PyCompile_CodeGen_L1661_spec c_Python_compile_c__PyCompile_CodeGen_L1661_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1750-1798` (`_PyCompile_Assemble`). -/
def c_Python_compile_c__PyCompile_Assemble_L1750_fn : CFunc :=
  { name := "_PyCompile_Assemble"
    pyFile := "Python/compile.c"
    lineStart := 1750
    lineEnd := 1798
    params := ["umd", "filename", "seq"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "seq"), (.unop .addr (.var "_PyInstructionSequence_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected an instruction sequence")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "g" (.int 0)) (.seq (.assignLocal "co" (.int 0)) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "optimized_instrs")), (.int 0), (.opaque "sizeof_instr_sequence" [])])) (.seq (.callAssign "const_cache" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "const_cache") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "g" "_PyCfg_FromInstructionSequence" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "g") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyCfg_JumpLabelsToTargets" [(.var "g")]) (.int 0)) .nop .nop) (.seq (.assignLocal "code_flags" (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyCfg_OptimizedCfgToInstructionSequence" [(.var "g"), (.var "umd"), (.unop .addr (.var "stackdepth")), (.unop .addr (.var "nlocalsplus")), (.unop .addr (.var "optimized_instrs"))]) (.int 0)) .nop .nop) (.seq (.callAssign "consts" "consts_dict_keys_inorder" [(.field (.var "umd") "u_consts")]) (.seq (.ifElse (.binop .eq (.var "consts") (.int 0)) .nop .nop) (.seq (.callAssign "co" "_PyAssemble_MakeCodeObject" [(.var "umd"), (.var "const_cache"), (.var "consts"), (.var "stackdepth"), (.unop .addr (.var "optimized_instrs")), (.var "nlocalsplus"), (.var "code_flags")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "consts")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "const_cache")])) (.seq (.exprStmt (.call "_PyCfgBuilder_Free" [(.var "g")])) (.seq (.exprStmt (.call "PyInstructionSequence_Fini" [(.unop .addr (.var "optimized_instrs"))])) (.ret (.var "co")))))))))))))))))))) }

def c_Python_compile_c__PyCompile_Assemble_L1750_spec : Prop :=
  ∀ (h : CHeap) (o_umd : Nat) (a_filename : CVal) (o_seq : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_seq), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_compile_c__PyCompile_Assemble_L1750_fn [(CVal.ptr o_umd), a_filename, (CVal.ptr o_seq)] h).exc.isSome = true ∧ callCFuncRet c_Python_compile_c__PyCompile_Assemble_L1750_fn [(CVal.ptr o_umd), a_filename, (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_seq), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_instr_sequence" [])] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_Assemble_L1750_fn [(CVal.ptr o_umd), a_filename, (CVal.ptr o_seq)] h = (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_Assemble_L1750_thm : c_Python_compile_c__PyCompile_Assemble_L1750_spec := by unfold c_Python_compile_c__PyCompile_Assemble_L1750_spec c_Python_compile_c__PyCompile_Assemble_L1750_fn; c_wp_loop

/-- Mirror of `Python/context.c:154-182` (`notify_context_watchers`). -/
def c_Python_context_c_notify_context_watchers_L154_fn (fuel : Nat) : CFunc :=
  { name := "notify_context_watchers"
    pyFile := "Python/context.c"
    lineStart := 154
    lineEnd := 182
    params := ["ts", "event", "ctx"]
    body := (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.assignLocal "ctx" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.call "__cwp_Py_REFCNT" [(.var "ctx")]) (.int 0))])) (.seq (.assignLocal "interp" (.field (.var "ts") "interp")) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "interp") "_initialized")])) (.seq (.assignLocal "bits" (.field (.var "interp") "active_context_watchers")) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.var "bits") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "i") (.int 8))])) (.seq (.ifElse (.binop .band (.var "bits") (.int 1)) (.seq (.assignLocal "cb" (.index (.field (.var "interp") "context_watchers") (.var "i"))) (.ifElse (.binop .and (.binop .ne (.var "cb") (.int 0)) (.binop .lt (.call "cb" [(.var "event"), (.var "ctx")]) (.int 0))) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in %s watcher callback for %R"), (.call "context_event_name" [(.var "event")]), (.var "ctx")])) .nop)) .nop) (.seq (.assignLocal "i" (.binop .add (.var "i") (.int 1))) (.assignLocal "bits" (.binop .shr (.var "bits") (.int 1))))))))))))) }

def c_Python_context_c_notify_context_watchers_L154_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ts : Nat) (a_event : CVal) (o_ctx : Nat),
    (((evalBinOp .eq (CVal.ptr o_ctx) (CVal.int 0))).truthy = false → ((fieldVal h (h.fields o_ts "interp") "active_context_watchers")).truthy = false → ((callCFuncHeap (c_Python_context_c_notify_context_watchers_L154_fn (fuel + 2)) [(CVal.ptr o_ts), a_event, (CVal.ptr o_ctx)] h) = h)) ∧
    (((evalBinOp .eq (CVal.ptr o_ctx) (CVal.int 0))).truthy = false → ((fieldVal h (h.fields o_ts "interp") "active_context_watchers")).truthy = true → ((evalBinOp .band (fieldVal h (h.fields o_ts "interp") "active_context_watchers") (CVal.int 1))).truthy = false → ((evalBinOp .shr (fieldVal h (h.fields o_ts "interp") "active_context_watchers") (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Python_context_c_notify_context_watchers_L154_fn (fuel + 2)) [(CVal.ptr o_ts), a_event, (CVal.ptr o_ctx)] h) = h))

theorem c_Python_context_c_notify_context_watchers_L154_thm : c_Python_context_c_notify_context_watchers_L154_spec := by unfold c_Python_context_c_notify_context_watchers_L154_spec c_Python_context_c_notify_context_watchers_L154_fn; c_wp_loop

/-- Mirror of `Python/context.c:319-382` (`PyContextVar_Get`). -/
def c_Python_context_c_PyContextVar_Get_L319_fn : CFunc :=
  { name := "PyContextVar_Get"
    pyFile := "Python/context.c"
    lineStart := 319
    lineEnd := 382
    params := ["ovar", "def", "val"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "ovar"), (.unop .addr (.var "PyContextVar_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of ContextVar was expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "var" (.var "ovar")) (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "ts") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "ts") "context") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.field (.var "var") "var_cached") (.int 0)) (.binop .eq (.field (.var "var") "var_cached_tsid") (.field (.var "ts") "id"))) (.binop .eq (.field (.var "var") "var_cached_tsver") (.field (.var "ts") "context_ver"))) (.exprStmt (.field (.var "var") "var_cached")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.field (.var "ts") "context"), (.unop .addr (.var "PyContext_Type"))])])) (.seq (.callAssign "vars" "context_get_current_vars" [(.field (.var "ts") "context")]) (.seq (.assignLocal "found" (.int 0)) (.seq (.callAssign "res" "_PyHamt_Find" [(.var "vars"), (.var "var"), (.unop .addr (.var "found"))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "res") (.int 1)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "found") (.int 0))])) (.seq (.assignField (.var "var") "var_cached" (.var "found")) (.seq (.assignField (.var "var") "var_cached_tsid" (.field (.var "ts") "id")) (.seq (.assignField (.var "var") "var_cached_tsver" (.field (.var "ts") "context_ver")) (.exprStmt (.var "found")))))) .nop) (.seq (.ifElse (.binop .eq (.var "def") (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "var") "var_default") (.int 0)) (.exprStmt (.field (.var "var") "var_default")) .nop) (.exprStmt (.int 0))) (.exprStmt (.var "def"))) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.unop .deref (.var "val"))])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1))))))))))))))))))) }

def c_Python_context_c_PyContextVar_Get_L319_spec : Prop :=
  ∀ (h : CHeap) (o_ovar : Nat) (a_def : CVal) (a_val : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_ovar), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_context_c_PyContextVar_Get_L319_fn [(CVal.ptr o_ovar), a_def, a_val] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContextVar_Get_L319_fn [(CVal.ptr o_ovar), a_def, a_val] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_context_c_PyContextVar_Get_L319_thm : c_Python_context_c_PyContextVar_Get_L319_spec := by unfold c_Python_context_c_PyContextVar_Get_L319_spec c_Python_context_c_PyContextVar_Get_L319_fn; c_wp_loop

/-- Mirror of `Python/context.c:386-416` (`PyContextVar_Set`). -/
def c_Python_context_c_PyContextVar_Set_L386_fn : CFunc :=
  { name := "PyContextVar_Set"
    pyFile := "Python/context.c"
    lineStart := 386
    lineEnd := 416
    params := ["ovar", "val"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "ovar"), (.unop .addr (.var "PyContextVar_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of ContextVar was expected")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "var" (.var "ovar")) (.seq (.callAssign "ctx" "context_get" []) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "old_val" (.int 0)) (.seq (.callAssign "found" "_PyHamt_Find" [(.call "context_get_current_vars" [(.var "ctx")]), (.var "var"), (.unop .addr (.var "old_val"))]) (.seq (.ifElse (.binop .lt (.var "found") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_XINCREF" [(.var "old_val")])) (.seq (.callAssign "tok" "token_new" [(.var "ctx"), (.var "var"), (.var "old_val")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_val")])) (.seq (.ifElse (.binop .eq (.var "tok") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "contextvar_set" [(.var "var"), (.var "val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tok")])) (.ret (.int 0))) .nop) (.ret (.var "tok")))))))))))))) }

def c_Python_context_c_PyContextVar_Set_L386_spec : Prop :=
  ∀ (h : CHeap) (o_ovar : Nat) (a_val : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_ovar), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_context_c_PyContextVar_Set_L386_fn [(CVal.ptr o_ovar), a_val] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContextVar_Set_L386_fn [(CVal.ptr o_ovar), a_val] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_ovar), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "context_get" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_PyContextVar_Set_L386_fn [(CVal.ptr o_ovar), a_val] h = (CVal.int 0))))

theorem c_Python_context_c_PyContextVar_Set_L386_thm : c_Python_context_c_PyContextVar_Set_L386_spec := by unfold c_Python_context_c_PyContextVar_Set_L386_spec c_Python_context_c_PyContextVar_Set_L386_fn; c_wp_loop

/-- Mirror of `Python/context.c:420-454` (`PyContextVar_Reset`). -/
def c_Python_context_c_PyContextVar_Reset_L420_fn : CFunc :=
  { name := "PyContextVar_Reset"
    pyFile := "Python/context.c"
    lineStart := 420
    lineEnd := 454
    params := ["ovar", "otok"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "ovar"), (.unop .addr (.var "PyContextVar_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of ContextVar was expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "otok"), (.unop .addr (.var "PyContextToken_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of Token was expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "var" (.var "ovar")) (.seq (.assignLocal "tok" (.var "otok")) (.seq (.ifElse (.field (.var "tok") "tok_used") (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "%R has already been used once"), (.var "tok")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.var "var") (.field (.var "tok") "tok_var")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "%R was created by a different ContextVar"), (.var "tok")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "ctx" "context_get" []) (.seq (.ifElse (.binop .ne (.var "ctx") (.field (.var "tok") "tok_ctx")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "%R was created in a different Context"), (.var "tok")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "tok") "tok_used" (.int 1)) (.ifElse (.binop .eq (.field (.var "tok") "tok_oldval") (.int 0)) (.ret (.call "contextvar_del" [(.var "var")])) (.ret (.call "contextvar_set" [(.var "var"), (.field (.var "tok") "tok_oldval")])))))))))))) }

def c_Python_context_c_PyContextVar_Reset_L420_spec : Prop :=
  ∀ (h : CHeap) (o_ovar : Nat) (o_otok : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_ovar), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_context_c_PyContextVar_Reset_L420_fn [(CVal.ptr o_ovar), (CVal.ptr o_otok)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContextVar_Reset_L420_fn [(CVal.ptr o_ovar), (CVal.ptr o_otok)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_ovar), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_otok), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_context_c_PyContextVar_Reset_L420_fn [(CVal.ptr o_ovar), (CVal.ptr o_otok)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContextVar_Reset_L420_fn [(CVal.ptr o_ovar), (CVal.ptr o_otok)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_context_c_PyContextVar_Reset_L420_thm : c_Python_context_c_PyContextVar_Reset_L420_spec := by unfold c_Python_context_c_PyContextVar_Reset_L420_spec c_Python_context_c_PyContextVar_Reset_L420_fn; c_wp_loop

/-- Mirror of `Python/context.c:603-630` (`context_tp_richcompare`). -/
def c_Python_context_c_context_tp_richcompare_L603_fn : CFunc :=
  { name := "context_tp_richcompare"
    pyFile := "Python/context.c"
    lineStart := 603
    lineEnd := 630
    params := ["v", "w", "op"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PyContext_Type"))])) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "w"), (.unop .addr (.var "PyContext_Type"))]))) (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3)))) (.ret (.call "__cwp_Py_NotImplemented" [])) .nop) (.seq (.callAssign "v_vars" "context_get_vars" [(.var "v")]) (.seq (.callAssign "w_vars" "context_get_vars" [(.var "w")]) (.seq (.callAssign "res" "_PyHamt_Eq" [(.var "v_vars"), (.var "w_vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v_vars")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "w_vars")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "op") (.int 3)) (.assignLocal "res" (.unop .not (.var "res"))) .nop) (.ifElse (.var "res") (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))))))))))) }

def c_Python_context_c_context_tp_richcompare_L603_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (o_w : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_w), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1)) (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))))).truthy = true → (callCFuncRet c_Python_context_c_context_tp_richcompare_L603_fn [(CVal.ptr o_v), (CVal.ptr o_w), a_op] h = (CVal.opaque "Py_NotImplemented" [])))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_w), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "context_get_vars" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "context_get_vars" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyHamt_Eq" [s_3.1, s_4.1] s_4.2; (((evalBinOp .or (evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1)) (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_context_tp_richcompare_L603_fn [(CVal.ptr o_v), (CVal.ptr o_w), a_op] h = (CVal.int 0))))

theorem c_Python_context_c_context_tp_richcompare_L603_thm : c_Python_context_c_context_tp_richcompare_L603_spec := by unfold c_Python_context_c_context_tp_richcompare_L603_spec c_Python_context_c_context_tp_richcompare_L603_fn; c_wp_loop

/-- Mirror of `Python/context.c:942-976` (`contextvar_new`). -/
def c_Python_context_c_contextvar_new_L942_fn : CFunc :=
  { name := "contextvar_new"
    pyFile := "Python/context.c"
    lineStart := 942
    lineEnd := 976
    params := ["name", "def"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "context variable name must be a str")])) (.ret (.int 0))) .nop) (.seq (.callAssign "var" "_PyObject_GC_New" [(.unop .addr (.var "PyContextVar_Type"))]) (.seq (.ifElse (.binop .eq (.var "var") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "var") "var_name" (.call "__cwp_Py_NewRef" [(.var "name")])) (.seq (.assignField (.var "var") "var_default" (.call "__cwp_Py_XNewRef" [(.var "def")])) (.seq (.assignField (.var "var") "var_cached" (.int 0)) (.seq (.assignField (.var "var") "var_cached_tsid" (.int 0)) (.seq (.assignField (.var "var") "var_cached_tsver" (.int 0)) (.seq (.assignField (.var "var") "var_hash" (.call "contextvar_generate_hash" [(.var "var"), (.var "name")])) (.seq (.ifElse (.binop .eq (.field (.var "var") "var_hash") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "var")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.call "_PyObject_GC_MAY_BE_TRACKED" [(.var "name")]) (.binop .and (.binop .ne (.var "def") (.int 0)) (.call "_PyObject_GC_MAY_BE_TRACKED" [(.var "def")]))) (.exprStmt (.call "PyObject_GC_Track" [(.var "var")])) .nop) (.ret (.var "var"))))))))))))) }

def c_Python_context_c_contextvar_new_L942_spec : Prop :=
  ∀ (h : CHeap) (o_name : Nat) (a_def : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_context_c_contextvar_new_L942_fn [(CVal.ptr o_name), a_def] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_contextvar_new_L942_fn [(CVal.ptr o_name), a_def] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_contextvar_new_L942_fn [(CVal.ptr o_name), a_def] h = (CVal.int 0))))

theorem c_Python_context_c_contextvar_new_L942_thm : c_Python_context_c_contextvar_new_L942_spec := by unfold c_Python_context_c_contextvar_new_L942_spec c_Python_context_c_contextvar_new_L942_fn; c_wp_loop

/-- Mirror of `Python/context.c:1043-1080` (`contextvar_tp_repr`). -/
def c_Python_context_c_contextvar_tp_repr_L1043_fn : CFunc :=
  { name := "contextvar_tp_repr"
    pyFile := "Python/context.c"
    lineStart := 1043
    lineEnd := 1080
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "estimate" (.ite (.field (.var "self") "var_default") (.int 53) (.int 43))) (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.var "estimate")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str "<ContextVar name="), (.int 17)]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteRepr" [(.var "writer"), (.field (.var "self") "var_name")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "var_default") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str " default="), (.int 9)]) (.int 0)) .nop .nop) (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteRepr" [(.var "writer"), (.field (.var "self") "var_default")]) (.int 0)) .nop .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_Format" [(.var "writer"), (.str " at %p>"), (.var "self")]) (.int 0)) .nop .nop) (.seq (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))))) }

def c_Python_context_c_contextvar_tp_repr_L1043_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(if ((h.fields o_op "var_default")).truthy then ((CVal.int 53), h) else ((CVal.int 43), h)).1] (if ((h.fields o_op "var_default")).truthy then ((CVal.int 53), h) else ((CVal.int 43), h)).2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_contextvar_tp_repr_L1043_fn [(CVal.ptr o_op)] h = (CVal.int 0))))

theorem c_Python_context_c_contextvar_tp_repr_L1043_thm : c_Python_context_c_contextvar_tp_repr_L1043_spec := by unfold c_Python_context_c_contextvar_tp_repr_L1043_spec c_Python_context_c_contextvar_tp_repr_L1043_fn; c_wp_loop

/-- Mirror of `Python/context.c:1251-1280` (`token_tp_repr`). -/
def c_Python_context_c_token_tp_repr_L1251_fn : CFunc :=
  { name := "token_tp_repr"
    pyFile := "Python/context.c"
    lineStart := 1251
    lineEnd := 1280
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str "<Token"), (.int 6)]) (.int 0)) .nop .nop) (.seq (.ifElse (.field (.var "self") "tok_used") (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str " used"), (.int 5)]) (.int 0)) .nop .nop) .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteASCII" [(.var "writer"), (.str " var="), (.int 5)]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteRepr" [(.var "writer"), (.field (.var "self") "tok_var")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_Format" [(.var "writer"), (.str " at %p>"), (.var "self")]) (.int 0)) .nop .nop) (.seq (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))))) }

def c_Python_context_c_token_tp_repr_L1251_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_token_tp_repr_L1251_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicodeWriter_Create" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicodeWriter_WriteASCII" [s_1.1, (CVal.str "<Token"), (CVal.int 6)] s_1.2; let s_3 := defaultCEnv "PyUnicodeWriter_WriteASCII" [s_1.1, (CVal.str " used"), (CVal.int 5)] s_2.2; let s_4 := defaultCEnv "PyUnicodeWriter_WriteASCII" [s_1.1, (CVal.str " var="), (CVal.int 5)] s_3.2; let s_5 := defaultCEnv "PyUnicodeWriter_WriteRepr" [s_1.1, (s_4.2.fields o_op "tok_var")] s_4.2; let s_6 := defaultCEnv "PyUnicodeWriter_Format" [s_1.1, (CVal.str " at %p>"), (CVal.ptr o_op)] s_5.2; let s_7 := defaultCEnv "PyUnicodeWriter_Finish" [s_1.1] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((s_2.2.fields o_op "tok_used")).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_context_c_token_tp_repr_L1251_fn [(CVal.ptr o_op)] h = s_7.1)))

theorem c_Python_context_c_token_tp_repr_L1251_thm : c_Python_context_c_token_tp_repr_L1251_spec := by unfold c_Python_context_c_token_tp_repr_L1251_spec c_Python_context_c_token_tp_repr_L1251_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:107-195` (`ensure_isolated_main`). -/
def c_Python_crossinterp_c_ensure_isolated_main_L107_fn : CFunc :=
  { name := "ensure_isolated_main"
    pyFile := "Python/crossinterp.c"
    lineStart := 107
    lineEnd := 195
    params := ["tstate", "main"]
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "main") "cached") "failed") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "main") "cached") "module") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "main") "cached") "loaded") (.int 0))])) (.ret (.int 0)))) (.ifElse (.binop .ne (.field (.field (.var "main") "cached") "loaded") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "main") "cached") "module") (.int 0))])) (.ret (.int 0))) .nop)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "main") "cached") "module") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "main") "filename") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_NotImplementedError"), (.str "")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "mod" "_Py_GetMainModule" [(.var "tstate")]) (.seq (.ifElse (.binop .lt (.call "_Py_CheckMainModule" [(.var "mod")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignLocal "loaded" (.int 0)) (.seq (.callAssign "interpns" "PyInterpreterState_GetDict" [(.field (.var "tstate") "interp")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interpns") (.int 0))])) (.seq (.callAssign "key" "PyUnicode_FromString" [(.str "CACHED_MODULE_NS___main__")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.unop .neg (.int 1)))) (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "interpns"), (.var "key"), (.unop .addr (.var "loaded"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1))))) (.ifElse (.binop .eq (.var "loaded") (.int 0)) (.seq (.callAssign "loaded" "PyModule_NewObject" [(.unop .addr (.opaque "_Py_ID:__main__" []))]) (.seq (.ifElse (.binop .eq (.var "loaded") (.int 0)) .nop .nop) (.seq (.callAssign "ns" "_PyModule_GetDict" [(.var "loaded")]) (.seq (.callAssign "loaded_ns" "runpy_run_path" [(.field (.var "main") "filename"), (.str "<fake __main__>")]) (.seq (.ifElse (.binop .eq (.var "loaded_ns") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_Update" [(.var "ns"), (.var "loaded_ns")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "loaded_ns")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "interpns"), (.var "key"), (.var "loaded")]) (.int 0)) .nop .nop))))))))) .nop))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.assignField (.var "main") "cached" (.opaque "compound_lit" [])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "sync_module_capture_exc" [(.var "tstate"), (.var "main")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "loaded")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "key")])) (.ret (.unop .neg (.int 1)))))))))))))))))))) }

def c_Python_crossinterp_c_ensure_isolated_main_L107_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_main : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "failed") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_ensure_isolated_main_L107_fn [(CVal.ptr o_tstate), (CVal.ptr o_main)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "failed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "loaded") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_ensure_isolated_main_L107_fn [(CVal.ptr o_tstate), (CVal.ptr o_main)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "failed") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "loaded") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_main "filename") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_ensure_isolated_main_L107_fn [(CVal.ptr o_tstate), (CVal.ptr o_main)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_crossinterp_c_ensure_isolated_main_L107_thm : c_Python_crossinterp_c_ensure_isolated_main_L107_spec := by unfold c_Python_crossinterp_c_ensure_isolated_main_L107_spec c_Python_crossinterp_c_ensure_isolated_main_L107_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:470-521` (`_get_xidata`). -/
def c_Python_crossinterp_c__get_xidata_L470_fn : CFunc :=
  { name := "_get_xidata"
    pyFile := "Python/crossinterp.c"
    lineStart := 470
    lineEnd := 521
    params := ["tstate", "obj", "fallback", "xidata"]
    body := (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "xidata") "data") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "xidata") "obj") (.int 0))])) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "xidata") "data") (.int 0)) (.binop .ne (.field (.var "xidata") "obj") (.int 0))) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "xidata not cleared")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "get_lookup_context" [(.var "tstate"), (.unop .addr (.var "ctx"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "obj")])) (.seq (.callAssign "getdata" "lookup_getdata" [(.unop .addr (.var "ctx")), (.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "getdata") "basic") (.int 0)) (.binop .eq (.field (.var "getdata") "fallback") (.int 0))) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.seq (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.var "obj"), (.int 0), (.int 0)])) .nop) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.assignLocal "res" (.ite (.binop .ne (.field (.var "getdata") "basic") (.int 0)) (.call "basic" [(.var "tstate"), (.var "obj"), (.var "xidata")]) (.call "fallback" [(.var "tstate"), (.var "obj"), (.var "fallback"), (.var "xidata")]))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cause") (.int 0))])) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.var "obj"), (.int 0), (.var "cause")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "cause")])) (.ret (.unop .neg (.int 1))))))) .nop) (.seq (.assignField (.var "xidata") "interpid" (.call "PyInterpreterState_GetID" [(.var "interp")])) (.seq (.ifElse (.binop .ne (.call "_check_xidata" [(.var "tstate"), (.var "xidata")]) (.int 0)) (.seq (.exprStmt (.call "_PyXIData_Release" [(.var "xidata")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))))))))))) }

def c_Python_crossinterp_c__get_xidata_L470_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_obj : Nat) (a_fallback : CVal) (o_xidata : Nat),
    (((evalBinOp .or (evalBinOp .ne (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .ne (h.fields o_xidata "obj") (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_crossinterp_c__get_xidata_L470_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), a_fallback, (CVal.ptr o_xidata)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "get_lookup_context" [(CVal.ptr o_tstate), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .ne (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .ne (h.fields o_xidata "obj") (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__get_xidata_L470_fn [(CVal.ptr o_tstate), (CVal.ptr o_obj), a_fallback, (CVal.ptr o_xidata)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_crossinterp_c__get_xidata_L470_thm : c_Python_crossinterp_c__get_xidata_L470_spec := by unfold c_Python_crossinterp_c__get_xidata_L470_spec c_Python_crossinterp_c__get_xidata_L470_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:643-677` (`check_missing___main___attr`). -/
def c_Python_crossinterp_c_check_missing___main___attr_L643_fn : CFunc :=
  { name := "check_missing___main___attr"
    pyFile := "Python/crossinterp.c"
    lineStart := 643
    lineEnd := 677
    params := ["exc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.unop .not (.call "PyErr_GivenExceptionMatches" [(.var "exc"), (.var "PyExc_AttributeError")])) (.ret (.int 0)) .nop) (.seq (.callAssign "args" "PyException_GetArgs" [(.var "exc")]) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "args") (.int 0)) (.binop .eq (.var "args") (.unop .addr (.opaque "Py_None" [])))) (.binop .lt (.call "PyObject_Size" [(.var "args")]) (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "args")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "msgobj" (.var "args")) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "msgobj")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.callAssign "msgobj" "PySequence_GetItem" [(.var "args"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.ifElse (.binop .eq (.var "msgobj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop))) .nop) (.seq (.callAssign "err" "PyUnicode_AsUTF8" [(.var "msgobj")]) (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msgobj")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "cmp" "strncmp" [(.var "err"), (.str "module '__main__' has no attribute '"), (.int 36)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msgobj")])) (.ret (.binop .eq (.var "cmp") (.int 0))))))))))))) }

def c_Python_crossinterp_c_check_missing___main___attr_L643_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyErr_GivenExceptionMatches" [a_exc, CVal.null] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_crossinterp_c_check_missing___main___attr_L643_fn [a_exc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyErr_GivenExceptionMatches" [a_exc, CVal.null] s_1.2; let s_3 := defaultCEnv "PyException_GetArgs" [a_exc] s_2.2; let s_4 := defaultCEnv "PyObject_Size" [s_3.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq s_3.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalBinOp .lt s_4.1 (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_crossinterp_c_check_missing___main___attr_L643_fn [a_exc] h = (CVal.int 0))))

theorem c_Python_crossinterp_c_check_missing___main___attr_L643_thm : c_Python_crossinterp_c_check_missing___main___attr_L643_spec := by unfold c_Python_crossinterp_c_check_missing___main___attr_L643_spec c_Python_crossinterp_c_check_missing___main___attr_L643_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:680-733` (`_PyPickle_Loads`). -/
def c_Python_crossinterp_c__PyPickle_Loads_L680_fn : CFunc :=
  { name := "_PyPickle_Loads"
    pyFile := "Python/crossinterp.c"
    lineStart := 680
    lineEnd := 733
    params := ["ctx", "pickled"]
    body := (.seq (.assignLocal "tstate" (.field (.var "ctx") "tstate")) (.seq (.assignLocal "exc" (.int 0)) (.seq (.callAssign "loads" "_get_pickle_loads" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "loads") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "obj" "PyObject_CallOneArg" [(.var "loads"), (.var "pickled")]) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) .nop .nop) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.ifElse (.unop .not (.call "check_missing___main___attr" [(.var "exc")])) .nop .nop) (.seq (.ifElse (.binop .lt (.call "ensure_isolated_main" [(.var "tstate"), (.unop .addr (.field (.var "ctx") "main"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "apply_isolated_main" [(.var "tstate"), (.unop .addr (.field (.var "ctx") "main"))]) (.int 0)) .nop .nop) (.seq (.callAssign "obj" "PyObject_CallOneArg" [(.var "loads"), (.var "pickled")]) (.seq (.exprStmt (.call "restore_main" [(.var "tstate"), (.unop .addr (.field (.var "ctx") "main"))])) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "exc"))])) (.seq (.ifElse (.binop .ne (.var "exc") (.int 0)) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.exprStmt (.call "sync_module_capture_exc" [(.var "tstate"), (.unop .addr (.field (.var "ctx") "main"))])) .nop) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")]))) .nop) (.ret (.var "obj"))))))))))))))))))) }

def c_Python_crossinterp_c__PyPickle_Loads_L680_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_pickled : CVal),
    (let s_1 := defaultCEnv "_get_pickle_loads" [(h.fields o_ctx "tstate")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_Loads_L680_fn [(CVal.ptr o_ctx), a_pickled] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_pickle_loads" [(h.fields o_ctx "tstate")] h; let s_2 := defaultCEnv "PyObject_CallOneArg" [s_1.1, a_pickled] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [(h.fields o_ctx "tstate")] s_2.2; let s_4 := defaultCEnv "_PyErr_GetRaisedException" [(h.fields o_ctx "tstate")] s_3.2; let s_5 := defaultCEnv "check_missing___main___attr" [s_4.1] s_4.2; let s_6 := defaultCEnv "ensure_isolated_main" [(h.fields o_ctx "tstate"), (evalUnOp .addr (s_5.2.fields o_ctx "main"))] s_5.2; let s_7 := defaultCEnv "apply_isolated_main" [(h.fields o_ctx "tstate"), (evalUnOp .addr (s_6.2.fields o_ctx "main"))] s_6.2; let s_8 := defaultCEnv "PyObject_CallOneArg" [s_1.1, a_pickled] s_7.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.ptr o_ctx) (CVal.int 0))).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_8.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyPickle_Loads_L680_fn [(CVal.ptr o_ctx), a_pickled] h = s_8.1)))

theorem c_Python_crossinterp_c__PyPickle_Loads_L680_thm : c_Python_crossinterp_c__PyPickle_Loads_L680_spec := by unfold c_Python_crossinterp_c__PyPickle_Loads_L680_spec c_Python_crossinterp_c__PyPickle_Loads_L680_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:890-921` (`verify_script`). -/
def c_Python_crossinterp_c_verify_script_L890_fn : CFunc :=
  { name := "verify_script"
    pyFile := "Python/crossinterp.c"
    lineStart := 890
    lineEnd := 921
    params := ["tstate", "co", "checked", "pure"]
    body := (.seq (.assignLocal "builtins" (.int 0)) (.seq (.ifElse (.var "pure") (.seq (.callAssign "builtins" "_PyEval_GetBuiltins" [(.var "tstate")]) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "builtins") (.int 0))]))) .nop) (.seq (.ifElse (.var "checked") (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_PyCode_VerifyStateless" [(.var "tstate"), (.var "co"), (.int 0), (.int 0), (.var "builtins")]) (.int 0))])) (.ifElse (.binop .lt (.call "_PyCode_VerifyStateless" [(.var "tstate"), (.var "co"), (.int 0), (.int 0), (.var "builtins")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .gt (.field (.var "co") "co_argcount") (.int 0)) (.binop .gt (.field (.var "co") "co_posonlyargcount") (.int 0))) (.binop .gt (.field (.var "co") "co_kwonlyargcount") (.int 0))) (.binop .band (.field (.var "co") "co_flags") (.binop .bor (.int 4) (.int 8)))) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "code with args not supported")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "_PyCode_ReturnsOnlyNone" [(.var "co")])) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "code that returns a value is not a script")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))) }

def c_Python_crossinterp_c_verify_script_L890_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_co : Nat) (a_checked : CVal) (a_pure : CVal),
    (let s_1 := defaultCEnv "_PyEval_GetBuiltins" [a_tstate] h; let s_2 := defaultCEnv "_PyCode_VerifyStateless" [a_tstate, (CVal.ptr o_co), (CVal.int 0), (CVal.int 0), s_1.1] s_1.2; ((a_pure).truthy = true → (a_checked).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_verify_script_L890_fn [a_tstate, (CVal.ptr o_co), a_checked, a_pure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetBuiltins" [a_tstate] h; let s_2 := defaultCEnv "_PyCode_VerifyStateless" [a_tstate, (CVal.ptr o_co), (CVal.int 0), (CVal.int 0), s_1.1] s_1.2; ((a_pure).truthy = true → (a_checked).truthy = true → ((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .gt (s_2.2.fields o_co "co_argcount") (CVal.int 0)) (evalBinOp .gt (s_2.2.fields o_co "co_posonlyargcount") (CVal.int 0))) (evalBinOp .gt (s_2.2.fields o_co "co_kwonlyargcount") (CVal.int 0))) (evalBinOp .band (s_2.2.fields o_co "co_flags") (evalBinOp .bor (CVal.int 4) (CVal.int 8))))).truthy = true → (callCFuncRet c_Python_crossinterp_c_verify_script_L890_fn [a_tstate, (CVal.ptr o_co), a_checked, a_pure] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_crossinterp_c_verify_script_L890_thm : c_Python_crossinterp_c_verify_script_L890_spec := by unfold c_Python_crossinterp_c_verify_script_L890_spec c_Python_crossinterp_c_verify_script_L890_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:924-1002` (`get_script_xidata`). -/
def c_Python_crossinterp_c_get_script_xidata_L924_fn : CFunc :=
  { name := "get_script_xidata"
    pyFile := "Python/crossinterp.c"
    lineStart := 924
    lineEnd := 1002
    params := ["tstate", "obj", "pure", "xidata"]
    body := (.seq (.assignLocal "code" (.int 0)) (.seq (.assignLocal "checked" (.int 0)) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyCode_Type"))]) (.seq (.assignLocal "code" (.var "obj")) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "code")]))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyFunction_Type"))]) (.seq (.callAssign "code" "PyFunction_GET_CODE" [(.var "obj")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "code") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "code")])) (.ifElse (.var "pure") (.seq (.ifElse (.binop .lt (.call "_PyFunction_VerifyStateless" [(.var "tstate"), (.var "obj")]) (.int 0)) .nop .nop) (.assignLocal "checked" (.int 1))) .nop)))) (.seq (.assignLocal "filename" (.str "<script>")) (.seq (.assignLocal "optimize" (.int 0)) (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.assignField (.var "cf") "cf_flags" (.int 256)) (.seq (.assignLocal "ref" (.int 0)) (.seq (.callAssign "script" "_Py_SourceAsString" [(.var "obj"), (.str "???"), (.str "???"), (.unop .addr (.var "cf")), (.unop .addr (.var "ref"))]) (.seq (.ifElse (.binop .eq (.var "script") (.int 0)) (.ifElse (.unop .not (.call "_PyObject_SupportedAsScript" [(.var "obj")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "unsupported script %R"), (.var "obj")])) .nop) .nop) (.seq (.callAssign "code" "Py_CompileStringExFlags" [(.var "script"), (.var "filename"), (.int 257), (.unop .addr (.var "cf")), (.var "optimize")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "ref")])) (.seq (.ifElse (.binop .eq (.var "code") (.int 0)) .nop .nop) (.ifElse (.unop .not (.var "pure")) (.assignLocal "checked" (.int 1)) .nop))))))))))))) (.seq (.ifElse (.binop .lt (.call "verify_script" [(.var "tstate"), (.var "code"), (.var "checked"), (.var "pure")]) (.int 0)) .nop .nop) (.seq (.callAssign "res" "_PyCode_GetXIData" [(.var "tstate"), (.var "code"), (.var "xidata")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "code")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "code")])) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cause") (.int 0))])) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.str "object not a valid script"), (.var "cause")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cause")])) (.ret (.unop .neg (.int 1)))))))))))))))) }

def c_Python_crossinterp_c_get_script_xidata_L924_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_obj : Nat) (a_pure : CVal) (a_xidata : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "verify_script" [a_tstate, (CVal.ptr o_obj), (CVal.int 0), a_pure] (s_1.2.incRef o_obj); let s_3 := defaultCEnv "_PyCode_GetXIData" [a_tstate, (CVal.ptr o_obj), a_xidata] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_get_script_xidata_L924_fn [a_tstate, (CVal.ptr o_obj), a_pure, a_xidata] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "verify_script" [a_tstate, (CVal.ptr o_obj), (CVal.int 0), a_pure] (s_1.2.incRef o_obj); let s_3 := defaultCEnv "_PyCode_GetXIData" [a_tstate, (CVal.ptr o_obj), a_xidata] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_get_script_xidata_L924_fn [a_tstate, (CVal.ptr o_obj), a_pure, a_xidata] h = (CVal.int 0))))

theorem c_Python_crossinterp_c_get_script_xidata_L924_thm : c_Python_crossinterp_c_get_script_xidata_L924_spec := by unfold c_Python_crossinterp_c_get_script_xidata_L924_spec c_Python_crossinterp_c_get_script_xidata_L924_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1116-1167` (`_convert_exc_to_TracebackException`). -/
def c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_fn : CFunc :=
  { name := "_convert_exc_to_TracebackException"
    pyFile := "Python/crossinterp.c"
    lineStart := 1116
    lineEnd := 1167
    params := ["exc", "p_tbexc"]
    body := (.seq (.assignLocal "args" (.int 0)) (.seq (.assignLocal "kwargs" (.int 0)) (.seq (.assignLocal "create" (.int 0)) (.seq (.callAssign "tbexc_type" "PyImport_ImportModuleAttrString" [(.str "traceback"), (.str "TracebackException")]) (.seq (.ifElse (.binop .eq (.var "tbexc_type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "create" "PyObject_GetAttrString" [(.var "tbexc_type"), (.str "from_exception")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tbexc_type")])) (.seq (.ifElse (.binop .eq (.var "create") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "args" "PyTuple_Pack" [(.int 1), (.var "exc")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) .nop .nop) (.seq (.callAssign "kwargs" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "kwargs") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "save_exc_type"), (.unop .addr (.bool false))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "kwargs"), (.str "lookup_lines"), (.unop .addr (.bool false))]) (.int 0)) .nop .nop) (.seq (.callAssign "tbexc" "PyObject_Call" [(.var "create"), (.var "args"), (.var "kwargs")]) (.seq (.ifElse (.binop .eq (.var "tbexc") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "kwargs")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "create")])) (.seq (.exprStmt (.var "tbexc")) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "args")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "kwargs")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "create")])) (.ret (.unop .neg (.int 1))))))))))))))))))))))))))) }

def c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_p_tbexc : CVal),
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "traceback"), (CVal.str "TracebackException")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_fn [a_exc, a_p_tbexc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "traceback"), (CVal.str "TracebackException")] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [s_1.1, (CVal.str "from_exception")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_fn [a_exc, a_p_tbexc] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_thm : c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_spec := by unfold c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_spec c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-compile-c-compiler-setup-L112"
    pyFile := "Python/compile.c"
    pyFns := ["compiler_setup"]
    statement := "compiler_setup satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/compile.c:112-156"
    status := .proven
    prop := ``c_Python_compile_c_compiler_setup_L112_spec
    thm := some ``c_Python_compile_c_compiler_setup_L112_thm },
  { id := "c-wp-Python-compile-c-PyCompile-MaybeAddStaticAttributeToClass-L211"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_MaybeAddStaticAttributeToClass"]
    statement := "_PyCompile_MaybeAddStaticAttributeToClass satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/compile.c:211-234"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_spec
    thm := some ``c_Python_compile_c__PyCompile_MaybeAddStaticAttributeToClass_L211_thm },
  { id := "c-wp-Python-compile-c-PyCompile-SetQualname-L237"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_SetQualname"]
    statement := "_PyCompile_SetQualname satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/compile.c:237-337"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_SetQualname_L237_spec
    thm := some ``c_Python_compile_c__PyCompile_SetQualname_L237_thm },
  { id := "c-wp-Python-compile-c-const-cache-insert-L343"
    pyFile := "Python/compile.c"
    pyFns := ["const_cache_insert"]
    statement := "const_cache_insert satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/compile.c:343-452"
    status := .proven
    prop := ``c_Python_compile_c_const_cache_insert_L343_spec
    thm := some ``c_Python_compile_c_const_cache_insert_L343_thm },
  { id := "c-wp-Python-compile-c-PyCompile-ExitScope-L735"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_ExitScope"]
    statement := "_PyCompile_ExitScope satisfies exact postconditions on 1 branch path(s)"
    source := "Python/compile.c:735-770"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_ExitScope_L735_spec
    thm := some ``c_Python_compile_c__PyCompile_ExitScope_L735_thm },
  { id := "c-wp-Python-compile-c-PyCompile-PushFBlock-L777"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_PushFBlock"]
    statement := "_PyCompile_PushFBlock satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/compile.c:777-795"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_PushFBlock_L777_spec
    thm := some ``c_Python_compile_c__PyCompile_PushFBlock_L777_thm },
  { id := "c-wp-Python-compile-c-compiler-codegen-L864"
    pyFile := "Python/compile.c"
    pyFns := ["compiler_codegen"]
    statement := "compiler_codegen satisfies exact postconditions on 2 branch path(s)"
    source := "Python/compile.c:864-891"
    status := .proven
    prop := ``c_Python_compile_c_compiler_codegen_L864_spec
    thm := some ``c_Python_compile_c_compiler_codegen_L864_thm },
  { id := "c-wp-Python-compile-c-PyCompile-LookupArg-L954"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_LookupArg"]
    statement := "_PyCompile_LookupArg satisfies exact postconditions on 2 branch path(s)"
    source := "Python/compile.c:954-990"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_LookupArg_L954_spec
    thm := some ``c_Python_compile_c__PyCompile_LookupArg_L954_thm },
  { id := "c-wp-Python-compile-c-PyCompile-ResolveNameop-L1010"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_ResolveNameop"]
    statement := "_PyCompile_ResolveNameop satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/compile.c:1010-1057"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_ResolveNameop_L1010_spec
    thm := some ``c_Python_compile_c__PyCompile_ResolveNameop_L1010_thm },
  { id := "c-wp-Python-compile-c-PyCompile-TweakInlinedComprehensionScopes-L1060"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_TweakInlinedComprehensionScopes"]
    statement := "_PyCompile_TweakInlinedComprehensionScopes satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/compile.c:1060-1141"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_spec
    thm := some ``c_Python_compile_c__PyCompile_TweakInlinedComprehensionScopes_L1060_thm },
  { id := "c-wp-Python-compile-c-PyCompile-RevertInlinedComprehensionScopes-L1144"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_RevertInlinedComprehensionScopes"]
    statement := "_PyCompile_RevertInlinedComprehensionScopes satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/compile.c:1144-1175"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_spec
    thm := some ``c_Python_compile_c__PyCompile_RevertInlinedComprehensionScopes_L1144_thm },
  { id := "c-wp-Python-compile-c-compute-code-flags-L1429"
    pyFile := "Python/compile.c"
    pyFns := ["compute_code_flags"]
    statement := "compute_code_flags satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/compile.c:1429-1459"
    status := .proven
    prop := ``c_Python_compile_c_compute_code_flags_L1429_spec
    thm := some ``c_Python_compile_c_compute_code_flags_L1429_thm },
  { id := "c-wp-Python-compile-c-optimize-and-assemble-code-unit-L1462"
    pyFile := "Python/compile.c"
    pyFns := ["optimize_and_assemble_code_unit"]
    statement := "optimize_and_assemble_code_unit satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/compile.c:1462-1505"
    status := .proven
    prop := ``c_Python_compile_c_optimize_and_assemble_code_unit_L1462_spec
    thm := some ``c_Python_compile_c_optimize_and_assemble_code_unit_L1462_thm },
  { id := "c-wp-Python-compile-c-PyCompile-CodeGen-L1661"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_CodeGen"]
    statement := "_PyCompile_CodeGen satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/compile.c:1661-1745"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_CodeGen_L1661_spec
    thm := some ``c_Python_compile_c__PyCompile_CodeGen_L1661_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Assemble-L1750"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Assemble"]
    statement := "_PyCompile_Assemble satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/compile.c:1750-1798"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Assemble_L1750_spec
    thm := some ``c_Python_compile_c__PyCompile_Assemble_L1750_thm },
  { id := "c-wp-Python-context-c-notify-context-watchers-L154"
    pyFile := "Python/context.c"
    pyFns := ["notify_context_watchers"]
    statement := "notify_context_watchers satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/context.c:154-182"
    status := .proven
    prop := ``c_Python_context_c_notify_context_watchers_L154_spec
    thm := some ``c_Python_context_c_notify_context_watchers_L154_thm },
  { id := "c-wp-Python-context-c-PyContextVar-Get-L319"
    pyFile := "Python/context.c"
    pyFns := ["PyContextVar_Get"]
    statement := "PyContextVar_Get satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/context.c:319-382"
    status := .proven
    prop := ``c_Python_context_c_PyContextVar_Get_L319_spec
    thm := some ``c_Python_context_c_PyContextVar_Get_L319_thm },
  { id := "c-wp-Python-context-c-PyContextVar-Set-L386"
    pyFile := "Python/context.c"
    pyFns := ["PyContextVar_Set"]
    statement := "PyContextVar_Set satisfies exact postconditions on 2 branch path(s)"
    source := "Python/context.c:386-416"
    status := .proven
    prop := ``c_Python_context_c_PyContextVar_Set_L386_spec
    thm := some ``c_Python_context_c_PyContextVar_Set_L386_thm },
  { id := "c-wp-Python-context-c-PyContextVar-Reset-L420"
    pyFile := "Python/context.c"
    pyFns := ["PyContextVar_Reset"]
    statement := "PyContextVar_Reset satisfies exact postconditions on 2 branch path(s)"
    source := "Python/context.c:420-454"
    status := .proven
    prop := ``c_Python_context_c_PyContextVar_Reset_L420_spec
    thm := some ``c_Python_context_c_PyContextVar_Reset_L420_thm },
  { id := "c-wp-Python-context-c-context-tp-richcompare-L603"
    pyFile := "Python/context.c"
    pyFns := ["context_tp_richcompare"]
    statement := "context_tp_richcompare satisfies exact postconditions on 2 branch path(s)"
    source := "Python/context.c:603-630"
    status := .proven
    prop := ``c_Python_context_c_context_tp_richcompare_L603_spec
    thm := some ``c_Python_context_c_context_tp_richcompare_L603_thm },
  { id := "c-wp-Python-context-c-contextvar-new-L942"
    pyFile := "Python/context.c"
    pyFns := ["contextvar_new"]
    statement := "contextvar_new satisfies exact postconditions on 2 branch path(s)"
    source := "Python/context.c:942-976"
    status := .proven
    prop := ``c_Python_context_c_contextvar_new_L942_spec
    thm := some ``c_Python_context_c_contextvar_new_L942_thm },
  { id := "c-wp-Python-context-c-contextvar-tp-repr-L1043"
    pyFile := "Python/context.c"
    pyFns := ["contextvar_tp_repr"]
    statement := "contextvar_tp_repr satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/context.c:1043-1080"
    status := .proven
    prop := ``c_Python_context_c_contextvar_tp_repr_L1043_spec
    thm := some ``c_Python_context_c_contextvar_tp_repr_L1043_thm },
  { id := "c-wp-Python-context-c-token-tp-repr-L1251"
    pyFile := "Python/context.c"
    pyFns := ["token_tp_repr"]
    statement := "token_tp_repr satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/context.c:1251-1280"
    status := .proven
    prop := ``c_Python_context_c_token_tp_repr_L1251_spec
    thm := some ``c_Python_context_c_token_tp_repr_L1251_thm },
  { id := "c-wp-Python-crossinterp-c-ensure-isolated-main-L107"
    pyFile := "Python/crossinterp.c"
    pyFns := ["ensure_isolated_main"]
    statement := "ensure_isolated_main satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/crossinterp.c:107-195"
    status := .proven
    prop := ``c_Python_crossinterp_c_ensure_isolated_main_L107_spec
    thm := some ``c_Python_crossinterp_c_ensure_isolated_main_L107_thm },
  { id := "c-wp-Python-crossinterp-c-get-xidata-L470"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_get_xidata"]
    statement := "_get_xidata satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:470-521"
    status := .proven
    prop := ``c_Python_crossinterp_c__get_xidata_L470_spec
    thm := some ``c_Python_crossinterp_c__get_xidata_L470_thm },
  { id := "c-wp-Python-crossinterp-c-check-missing-main-attr-L643"
    pyFile := "Python/crossinterp.c"
    pyFns := ["check_missing___main___attr"]
    statement := "check_missing___main___attr satisfies exact postconditions on 2 branch path(s)"
    source := "Python/crossinterp.c:643-677"
    status := .proven
    prop := ``c_Python_crossinterp_c_check_missing___main___attr_L643_spec
    thm := some ``c_Python_crossinterp_c_check_missing___main___attr_L643_thm },
  { id := "c-wp-Python-crossinterp-c-PyPickle-Loads-L680"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyPickle_Loads"]
    statement := "_PyPickle_Loads satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:680-733"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyPickle_Loads_L680_spec
    thm := some ``c_Python_crossinterp_c__PyPickle_Loads_L680_thm },
  { id := "c-wp-Python-crossinterp-c-verify-script-L890"
    pyFile := "Python/crossinterp.c"
    pyFns := ["verify_script"]
    statement := "verify_script satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:890-921"
    status := .proven
    prop := ``c_Python_crossinterp_c_verify_script_L890_spec
    thm := some ``c_Python_crossinterp_c_verify_script_L890_thm },
  { id := "c-wp-Python-crossinterp-c-get-script-xidata-L924"
    pyFile := "Python/crossinterp.c"
    pyFns := ["get_script_xidata"]
    statement := "get_script_xidata satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:924-1002"
    status := .proven
    prop := ``c_Python_crossinterp_c_get_script_xidata_L924_spec
    thm := some ``c_Python_crossinterp_c_get_script_xidata_L924_thm },
  { id := "c-wp-Python-crossinterp-c-convert-exc-to-TracebackException-L1116"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_convert_exc_to_TracebackException"]
    statement := "_convert_exc_to_TracebackException satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/crossinterp.c:1116-1167"
    status := .proven
    prop := ``c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_spec
    thm := some ``c_Python_crossinterp_c__convert_exc_to_TracebackException_L1116_thm }
]

end PyLean.CWP.CWave29aj
