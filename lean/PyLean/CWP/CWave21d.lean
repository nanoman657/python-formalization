import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave21d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/compile.c:894-908` (`compiler_mod`). -/
def c_Python_compile_c_compiler_mod_L894_fn : CFunc :=
  { name := "compiler_mod"
    pyFile := "Python/compile.c"
    lineStart := 894
    lineEnd := 908
    params := ["c", "mod"]
    body := (.seq (.assignLocal "co" (.int 0)) (.seq (.assignLocal "addNone" (.binop .ne (.field (.var "mod") "kind") (.int 3))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "c") "u") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "compiler_codegen" [(.var "c"), (.var "mod")]) (.int 0)) .nop .nop) (.seq (.callAssign "co" "_PyCompile_OptimizeAndAssemble" [(.var "c"), (.var "addNone")]) (.seq (.ifElse (.binop .ne (.field (.var "c") "u") (.int 0)) (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) .nop) (.ret (.var "co")))))))) }

def c_Python_compile_c_compiler_mod_L894_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (o_mod : Nat),
    (((evalBinOp .lt (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne ((defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).2.fields o_c "u") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c_compiler_mod_L894_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h = (defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .ne ((defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).2.fields o_c "u") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c_compiler_mod_L894_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h = (defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).2.fields o_c "u") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c_compiler_mod_L894_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h = (defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne ((defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).2.fields o_c "u") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c_compiler_mod_L894_fn [(CVal.ptr o_c), (CVal.ptr o_mod)] h = (defaultCEnv "_PyCompile_OptimizeAndAssemble" [(CVal.ptr o_c), (evalBinOp .ne (h.fields o_mod "kind") (CVal.int 3))] (defaultCEnv "compiler_codegen" [(CVal.ptr o_c), (CVal.ptr o_mod)] h).2).1))

theorem c_Python_compile_c_compiler_mod_L894_thm : c_Python_compile_c_compiler_mod_L894_spec := by unfold c_Python_compile_c_compiler_mod_L894_spec c_Python_compile_c_compiler_mod_L894_fn; c_wp_ext

/-- Mirror of `Python/compile.c:993-1007` (`_PyCompile_StaticAttributesAsTuple`). -/
def c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_fn : CFunc :=
  { name := "_PyCompile_StaticAttributesAsTuple"
    pyFile := "Python/compile.c"
    lineStart := 993
    lineEnd := 1007
    params := ["c"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.var "c") "u") "u_static_attributes")])) (.seq (.callAssign "static_attributes_unsorted" "PySequence_List" [(.field (.field (.var "c") "u") "u_static_attributes")]) (.seq (.ifElse (.binop .eq (.var "static_attributes_unsorted") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "PyList_Sort" [(.var "static_attributes_unsorted")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "static_attributes_unsorted")])) (.ret (.int 0))) .nop) (.seq (.callAssign "static_attributes" "PySequence_Tuple" [(.var "static_attributes_unsorted")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "static_attributes_unsorted")])) (.ret (.var "static_attributes")))))))) }

def c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (((evalBinOp .eq (defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_fn [(CVal.ptr o_c)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyList_Sort" [(defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1] (defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_fn [(CVal.ptr o_c)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyList_Sort" [(defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1] (defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_fn [(CVal.ptr o_c)] h = (defaultCEnv "PySequence_Tuple" [(defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1] (defaultCEnv "PyList_Sort" [(defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).1] (defaultCEnv "PySequence_List" [(fieldVal h (h.fields o_c "u") "u_static_attributes")] h).2).2).1))

theorem c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_thm : c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_spec := by unfold c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_spec c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_fn; c_wp_ext

/-- Mirror of `Python/compile.c:1178-1181` (`_PyCompile_EnterConditionalBlock`). -/
def c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_fn : CFunc :=
  { name := "_PyCompile_EnterConditionalBlock"
    pyFile := "Python/compile.c"
    lineStart := 1178
    lineEnd := 1181
    params := ["c"]
    body := (.assignField (.field (.var "c") "u") "u_in_conditional_block" (.binop .add (.field (.field (.var "c") "u") "u_in_conditional_block") (.int 1))) }

def c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (callCFuncHeap c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_fn [(CVal.ptr o_c)] h).fields = ((setFieldVal h (h.fields o_c "u") "u_in_conditional_block" (evalBinOp .add (fieldVal h (h.fields o_c "u") "u_in_conditional_block") (CVal.int 1)))).fields ∧
    (callCFuncHeap c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_fn [(CVal.ptr o_c)] h).exc = ((setFieldVal h (h.fields o_c "u") "u_in_conditional_block" (evalBinOp .add (fieldVal h (h.fields o_c "u") "u_in_conditional_block") (CVal.int 1)))).exc

theorem c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_thm : c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_spec := by unfold c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_spec c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_fn; c_wp_ext

/-- Mirror of `Python/compile.c:1184-1188` (`_PyCompile_LeaveConditionalBlock`). -/
def c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_fn : CFunc :=
  { name := "_PyCompile_LeaveConditionalBlock"
    pyFile := "Python/compile.c"
    lineStart := 1184
    lineEnd := 1188
    params := ["c"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.field (.var "c") "u") "u_in_conditional_block") (.int 0))])) (.assignField (.field (.var "c") "u") "u_in_conditional_block" (.binop .sub (.field (.field (.var "c") "u") "u_in_conditional_block") (.int 1)))) }

def c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (callCFuncHeap c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_fn [(CVal.ptr o_c)] h).fields = ((setFieldVal h (h.fields o_c "u") "u_in_conditional_block" (evalBinOp .sub (fieldVal h (h.fields o_c "u") "u_in_conditional_block") (CVal.int 1)))).fields ∧
    (callCFuncHeap c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_fn [(CVal.ptr o_c)] h).exc = ((setFieldVal h (h.fields o_c "u") "u_in_conditional_block" (evalBinOp .sub (fieldVal h (h.fields o_c "u") "u_in_conditional_block") (CVal.int 1)))).exc

theorem c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_thm : c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_spec := by unfold c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_spec c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:814-826` (`PyMarshal_WriteLongToFile`). -/
def c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_fn : CFunc :=
  { name := "PyMarshal_WriteLongToFile"
    pyFile := "Python/marshal.c"
    lineStart := 814
    lineEnd := 826
    params := ["x", "fp", "version"]
    body := (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "wf")), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.var "wf") "fp" (.var "fp")) (.seq (.assignField (.var "wf") "ptr" (.var "buf")) (.seq (.assignField (.var "wf") "end" (.binop .add (.field (.var "wf") "ptr") (.opaque "sizeof_" []))) (.seq (.assignField (.var "wf") "error" (.int 0)) (.seq (.assignField (.var "wf") "version" (.var "version")) (.seq (.exprStmt (.call "w_long" [(.var "x"), (.unop .addr (.var "wf"))])) (.exprStmt (.call "w_flush" [(.unop .addr (.var "wf"))]))))))))) }

def c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal) (a_fp : CVal) (a_version : CVal),
    (callCFuncHeap c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_fn [a_x, a_fp, a_version] h).fields = ((defaultCEnv "w_flush" [(evalUnOp .addr CVal.null)] (defaultCEnv "w_long" [a_x, (evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] h).2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "end" (evalBinOp .add (fieldVal (setFieldVal (setFieldVal (defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] h).2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "ptr") (CVal.opaque "sizeof_" []))) CVal.null "error" (CVal.int 0)) CVal.null "version" a_version)).2).2).fields ∧
    (callCFuncHeap c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_fn [a_x, a_fp, a_version] h).exc = ((defaultCEnv "w_flush" [(evalUnOp .addr CVal.null)] (defaultCEnv "w_long" [a_x, (evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] h).2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "end" (evalBinOp .add (fieldVal (setFieldVal (setFieldVal (defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] h).2 CVal.null "fp" a_fp) CVal.null "ptr" CVal.null) CVal.null "ptr") (CVal.opaque "sizeof_" []))) CVal.null "error" (CVal.int 0)) CVal.null "version" a_version)).2).2).exc

theorem c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_thm : c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_spec := by unfold c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_spec c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:935-959` (`r_byte`). -/
def c_Python_marshal_c_r_byte_L935_fn : CFunc :=
  { name := "r_byte"
    pyFile := "Python/marshal.c"
    lineStart := 935
    lineEnd := 959
    params := ["p"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "p") "ptr") (.int 0)) (.ifElse (.binop .lt (.field (.var "p") "ptr") (.field (.var "p") "end")) (.ret (.unop .deref (.binop .add (.field (.var "p") "ptr") (.int 1)))) .nop) (.ifElse (.unop .not (.field (.var "p") "readable")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "c" "getc" [(.field (.var "p") "fp")]) (.ifElse (.binop .ne (.var "c") (.unop .neg (.int 1))) (.ret (.var "c")) .nop))) (.seq (.callAssign "ptr" "r_string" [(.int 1), (.var "p")]) (.seq (.ifElse (.binop .ne (.var "ptr") (.int 0)) (.ret (.unop .deref (.var "ptr"))) .nop) (.ret (.unop .neg (.int 1))))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_EOFError"), (.str "EOF read where not expected")])) (.ret (.unop .neg (.int 1))))) }

def c_Python_marshal_c_r_byte_L935_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (((evalBinOp .ne (h.fields o_p "ptr") (CVal.int 0))).truthy = true → ((evalBinOp .lt (h.fields o_p "ptr") (h.fields o_p "end"))).truthy = true → (callCFuncRet c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h = (evalUnOp .deref (evalBinOp .add (h.fields o_p "ptr") (CVal.int 1))))) ∧
    (((evalBinOp .ne (h.fields o_p "ptr") (CVal.int 0))).truthy = true → ((evalBinOp .lt (h.fields o_p "ptr") (h.fields o_p "end"))).truthy = false → ((callCFuncHeap c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h).exc.isSome = true ∧ callCFuncRet c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_p "ptr") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_p "readable"))).truthy = true → ((evalBinOp .ne (defaultCEnv "getc" [(h.fields o_p "fp")] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h = (defaultCEnv "getc" [(h.fields o_p "fp")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_p "ptr") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_p "readable"))).truthy = true → ((evalBinOp .ne (defaultCEnv "getc" [(h.fields o_p "fp")] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h).exc.isSome = true ∧ callCFuncRet c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ne (h.fields o_p "ptr") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_p "readable"))).truthy = false → ((evalBinOp .ne (defaultCEnv "r_string" [(CVal.int 1), (CVal.ptr o_p)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h = (evalUnOp .deref (defaultCEnv "r_string" [(CVal.int 1), (CVal.ptr o_p)] h).1))) ∧
    (((evalBinOp .ne (h.fields o_p "ptr") (CVal.int 0))).truthy = false → ((evalUnOp .not (h.fields o_p "readable"))).truthy = false → ((evalBinOp .ne (defaultCEnv "r_string" [(CVal.int 1), (CVal.ptr o_p)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_byte_L935_fn [(CVal.ptr o_p)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_marshal_c_r_byte_L935_thm : c_Python_marshal_c_r_byte_L935_spec := by unfold c_Python_marshal_c_r_byte_L935_spec c_Python_marshal_c_r_byte_L935_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:978-995` (`r_long`). -/
def c_Python_marshal_c_r_long_L978_fn : CFunc :=
  { name := "r_long"
    pyFile := "Python/marshal.c"
    lineStart := 978
    lineEnd := 995
    params := ["p"]
    body := (.seq (.assignLocal "x" (.unop .neg (.int 1))) (.seq (.callAssign "buffer" "r_string" [(.int 4), (.var "p")]) (.seq (.ifElse (.binop .ne (.var "buffer") (.int 0)) (.seq (.assignLocal "x" (.index (.var "buffer") (.int 0))) (.seq (.assignLocal "x" (.binop .bor (.var "x") (.binop .shl (.index (.var "buffer") (.int 1)) (.int 8)))) (.seq (.assignLocal "x" (.binop .bor (.var "x") (.binop .shl (.index (.var "buffer") (.int 2)) (.int 16)))) (.seq (.assignLocal "x" (.binop .bor (.var "x") (.binop .shl (.index (.var "buffer") (.int 3)) (.int 24)))) (.assignLocal "x" (.binop .bor (.var "x") (.unop .neg (.binop .band (.var "x") (.int 2147483648))))))))) .nop) (.ret (.var "x"))))) }

def c_Python_marshal_c_r_long_L978_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal),
    (((evalBinOp .ne (defaultCEnv "r_string" [(CVal.int 4), a_p] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_marshal_c_r_long_L978_fn [a_p] h).fields = ((defaultCEnv "r_string" [(CVal.int 4), a_p] h).2).fields ∧ (callCFuncHeap c_Python_marshal_c_r_long_L978_fn [a_p] h).exc = ((defaultCEnv "r_string" [(CVal.int 4), a_p] h).2).exc)) ∧
    (((evalBinOp .ne (defaultCEnv "r_string" [(CVal.int 4), a_p] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_r_long_L978_fn [a_p] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_marshal_c_r_long_L978_thm : c_Python_marshal_c_r_long_L978_spec := by unfold c_Python_marshal_c_r_long_L978_spec c_Python_marshal_c_r_long_L978_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:1809-1822` (`PyMarshal_ReadShortFromFile`). -/
def c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_fn : CFunc :=
  { name := "PyMarshal_ReadShortFromFile"
    pyFile := "Python/marshal.c"
    lineStart := 1809
    lineEnd := 1822
    params := ["fp"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "rf") "readable" (.int 0)) (.seq (.assignField (.var "rf") "fp" (.var "fp")) (.seq (.assignField (.var "rf") "end" (.int 0)) (.seq (.assignField (.var "rf") "buf" (.int 0)) (.seq (.callAssign "res" "r_short" [(.unop .addr (.var "rf"))]) (.seq (.ifElse (.binop .ne (.field (.var "rf") "buf") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.field (.var "rf") "buf")])) .nop) (.ret (.var "res"))))))))) }

def c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal),
    (((evalBinOp .ne (fieldVal (defaultCEnv "r_short" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "readable" (CVal.int 0)) CVal.null "fp" a_fp) CVal.null "end" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).2 CVal.null "buf") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_fn [a_fp] h = (defaultCEnv "r_short" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "readable" (CVal.int 0)) CVal.null "fp" a_fp) CVal.null "end" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).1)) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "r_short" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "readable" (CVal.int 0)) CVal.null "fp" a_fp) CVal.null "end" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).2 CVal.null "buf") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_fn [a_fp] h = (defaultCEnv "r_short" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "readable" (CVal.int 0)) CVal.null "fp" a_fp) CVal.null "end" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).1))

theorem c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_thm : c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_spec := by unfold c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_spec c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:1825-1837` (`PyMarshal_ReadLongFromFile`). -/
def c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_fn : CFunc :=
  { name := "PyMarshal_ReadLongFromFile"
    pyFile := "Python/marshal.c"
    lineStart := 1825
    lineEnd := 1837
    params := ["fp"]
    body := (.seq (.assignField (.var "rf") "fp" (.var "fp")) (.seq (.assignField (.var "rf") "readable" (.int 0)) (.seq (.assignField (.var "rf") "ptr" (.int 0)) (.seq (.assignField (.var "rf") "buf" (.int 0)) (.seq (.callAssign "res" "r_long" [(.unop .addr (.var "rf"))]) (.seq (.ifElse (.binop .ne (.field (.var "rf") "buf") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.field (.var "rf") "buf")])) .nop) (.ret (.var "res")))))))) }

def c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal),
    (((evalBinOp .ne (fieldVal (defaultCEnv "r_long" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "fp" a_fp) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).2 CVal.null "buf") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_fn [a_fp] h = (defaultCEnv "r_long" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "fp" a_fp) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).1)) ∧
    (((evalBinOp .ne (fieldVal (defaultCEnv "r_long" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "fp" a_fp) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).2 CVal.null "buf") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_fn [a_fp] h = (defaultCEnv "r_long" [(evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "fp" a_fp) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (CVal.int 0)) CVal.null "buf" (CVal.int 0))).1))

theorem c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_thm : c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_spec := by unfold c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_spec c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:1861-1883` (`PyMarshal_ReadLastObjectFromFile`). -/
def c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_fn : CFunc :=
  { name := "PyMarshal_ReadLastObjectFromFile"
    pyFile := "Python/marshal.c"
    lineStart := 1861
    lineEnd := 1883
    params := ["fp"]
    body := (.seq (.callAssign "filesize" "getfilesize" [(.var "fp")]) (.seq (.ifElse (.binop .and (.binop .gt (.var "filesize") (.int 0)) (.binop .le (.var "filesize") (.binop .shl (.int 1) (.int 18)))) (.seq (.callAssign "pBuf" "PyMem_Malloc" [(.var "filesize")]) (.ifElse (.binop .ne (.var "pBuf") (.int 0)) (.seq (.callAssign "n" "fread" [(.var "pBuf"), (.int 1), (.var "filesize"), (.var "fp")]) (.seq (.callAssign "v" "PyMarshal_ReadObjectFromString" [(.var "pBuf"), (.var "n")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "pBuf")])) (.ret (.var "v"))))) .nop)) .nop) (.ret (.call "PyMarshal_ReadObjectFromFile" [(.var "fp")])))) }

def c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal),
    (((evalBinOp .and (evalBinOp .gt (defaultCEnv "getfilesize" [a_fp] h).1 (CVal.int 0)) (evalBinOp .le (defaultCEnv "getfilesize" [a_fp] h).1 (evalBinOp .shl (CVal.int 1) (CVal.int 18))))).truthy = true → ((evalBinOp .ne (defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_fn [a_fp] h = (defaultCEnv "PyMarshal_ReadObjectFromString" [(defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).1, (defaultCEnv "fread" [(defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).1, (CVal.int 1), (defaultCEnv "getfilesize" [a_fp] h).1, a_fp] (defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).2).1] (defaultCEnv "fread" [(defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).1, (CVal.int 1), (defaultCEnv "getfilesize" [a_fp] h).1, a_fp] (defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .gt (defaultCEnv "getfilesize" [a_fp] h).1 (CVal.int 0)) (evalBinOp .le (defaultCEnv "getfilesize" [a_fp] h).1 (evalBinOp .shl (CVal.int 1) (CVal.int 18))))).truthy = true → ((evalBinOp .ne (defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_fn [a_fp] h = (defaultCEnv "PyMarshal_ReadObjectFromFile" [a_fp] (defaultCEnv "PyMem_Malloc" [(defaultCEnv "getfilesize" [a_fp] h).1] (defaultCEnv "getfilesize" [a_fp] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .gt (defaultCEnv "getfilesize" [a_fp] h).1 (CVal.int 0)) (evalBinOp .le (defaultCEnv "getfilesize" [a_fp] h).1 (evalBinOp .shl (CVal.int 1) (CVal.int 18))))).truthy = false → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_fn [a_fp] h = (defaultCEnv "PyMarshal_ReadObjectFromFile" [a_fp] (defaultCEnv "getfilesize" [a_fp] h).2).1))

theorem c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_thm : c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_spec := by unfold c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_spec c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:2135-2153` (`marshal_loads_impl`). -/
def c_Python_marshal_c_marshal_loads_impl_L2135_fn : CFunc :=
  { name := "marshal_loads_impl"
    pyFile := "Python/marshal.c"
    lineStart := 2135
    lineEnd := 2153
    params := ["module", "bytes", "allow_code"]
    body := (.seq (.assignLocal "s" (.field (.var "bytes") "buf")) (.seq (.assignLocal "n" (.field (.var "bytes") "len")) (.seq (.assignField (.var "rf") "allow_code" (.var "allow_code")) (.seq (.assignField (.var "rf") "fp" (.int 0)) (.seq (.assignField (.var "rf") "readable" (.int 0)) (.seq (.assignField (.var "rf") "ptr" (.var "s")) (.seq (.assignField (.var "rf") "end" (.binop .add (.var "s") (.var "n"))) (.seq (.assignField (.var "rf") "depth" (.int 0)) (.seq (.ifElse (.binop .eq (.call "PyList_New" [(.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "read_object" [(.unop .addr (.var "rf"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "rf") "refs")])) (.ret (.var "result"))))))))))))) }

def c_Python_marshal_c_marshal_loads_impl_L2135_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_bytes : Nat) (a_allow_code : CVal),
    (((evalBinOp .eq (defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" a_allow_code) CVal.null "fp" (CVal.int 0)) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (h.fields o_bytes "buf")) CVal.null "end" (evalBinOp .add (h.fields o_bytes "buf") (h.fields o_bytes "len"))) CVal.null "depth" (CVal.int 0))).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_marshal_loads_impl_L2135_fn [a_module, (CVal.ptr o_bytes), a_allow_code] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" a_allow_code) CVal.null "fp" (CVal.int 0)) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (h.fields o_bytes "buf")) CVal.null "end" (evalBinOp .add (h.fields o_bytes "buf") (h.fields o_bytes "len"))) CVal.null "depth" (CVal.int 0))).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_marshal_c_marshal_loads_impl_L2135_fn [a_module, (CVal.ptr o_bytes), a_allow_code] h = (defaultCEnv "read_object" [(evalUnOp .addr CVal.null)] (defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" a_allow_code) CVal.null "fp" (CVal.int 0)) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" (h.fields o_bytes "buf")) CVal.null "end" (evalBinOp .add (h.fields o_bytes "buf") (h.fields o_bytes "len"))) CVal.null "depth" (CVal.int 0))).2).1))

theorem c_Python_marshal_c_marshal_loads_impl_L2135_thm : c_Python_marshal_c_marshal_loads_impl_L2135_spec := by unfold c_Python_marshal_c_marshal_loads_impl_L2135_spec c_Python_marshal_c_marshal_loads_impl_L2135_fn; c_wp_ext

/-- Mirror of `Python/compile.c:1298-1308` (`_PyCompile_StartAnnotationSetup`). -/
def c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_fn : CFunc :=
  { name := "_PyCompile_StartAnnotationSetup"
    pyFile := "Python/compile.c"
    lineStart := 1298
    lineEnd := 1308
    params := ["c"]
    body := (.seq (.callAssign "new_seq" "_PyInstructionSequence_New" []) (.seq (.ifElse (.binop .eq (.var "new_seq") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "c") "u") "u_stashed_instr_sequence") (.int 0))])) (.seq (.assignField (.field (.var "c") "u") "u_stashed_instr_sequence" (.field (.field (.var "c") "u") "u_instr_sequence")) (.seq (.assignField (.field (.var "c") "u") "u_instr_sequence" (.var "new_seq")) (.ret (.int 0))))))) }

def c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_New" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_fn [(CVal.ptr o_c)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_New" [] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_fn [(CVal.ptr o_c)] h = (CVal.int 0)))

theorem c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_thm : c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_spec := by unfold c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_spec c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_fn; c_wp_ext

/-- Mirror of `Python/compile.c:1311-1323` (`_PyCompile_EndAnnotationSetup`). -/
def c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_fn : CFunc :=
  { name := "_PyCompile_EndAnnotationSetup"
    pyFile := "Python/compile.c"
    lineStart := 1311
    lineEnd := 1323
    params := ["c"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "c") "u") "u_stashed_instr_sequence") (.int 0))])) (.seq (.assignLocal "parent_seq" (.field (.field (.var "c") "u") "u_stashed_instr_sequence")) (.seq (.assignLocal "anno_seq" (.field (.field (.var "c") "u") "u_instr_sequence")) (.seq (.assignField (.field (.var "c") "u") "u_stashed_instr_sequence" (.int 0)) (.seq (.assignField (.field (.var "c") "u") "u_instr_sequence" (.var "parent_seq")) (.seq (.ifElse (.binop .eq (.call "_PyInstructionSequence_SetAnnotationsCode" [(.var "parent_seq"), (.var "anno_seq")]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "anno_seq")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))) }

def c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_SetAnnotationsCode" [(fieldVal h (h.fields o_c "u") "u_stashed_instr_sequence"), (fieldVal h (h.fields o_c "u") "u_instr_sequence")] (setFieldVal (setFieldVal h (h.fields o_c "u") "u_stashed_instr_sequence" (CVal.int 0)) ((setFieldVal h (h.fields o_c "u") "u_stashed_instr_sequence" (CVal.int 0)).fields o_c "u") "u_instr_sequence" (fieldVal h (h.fields o_c "u") "u_stashed_instr_sequence"))).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_fn [(CVal.ptr o_c)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_SetAnnotationsCode" [(fieldVal h (h.fields o_c "u") "u_stashed_instr_sequence"), (fieldVal h (h.fields o_c "u") "u_instr_sequence")] (setFieldVal (setFieldVal h (h.fields o_c "u") "u_stashed_instr_sequence" (CVal.int 0)) ((setFieldVal h (h.fields o_c "u") "u_stashed_instr_sequence" (CVal.int 0)).fields o_c "u") "u_instr_sequence" (fieldVal h (h.fields o_c "u") "u_stashed_instr_sequence"))).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_fn [(CVal.ptr o_c)] h = (CVal.int 0)))

theorem c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_thm : c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_spec := by unfold c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_spec c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_fn; c_wp_ext

/-- Mirror of `Python/compile.c:1386-1401` (`_PyCompile_ConstCacheMergeOne`). -/
def c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_fn : CFunc :=
  { name := "_PyCompile_ConstCacheMergeOne"
    pyFile := "Python/compile.c"
    lineStart := 1386
    lineEnd := 1401
    params := ["const_cache", "obj"]
    body := (.seq (.callAssign "key" "const_cache_insert" [(.var "const_cache"), (.unop .deref (.var "obj")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "key"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "key"), (.int 1)]) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.unop .deref (.var "obj"))), (.call "__cwp_Py_NewRef" [(.var "item")])])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])))) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.unop .deref (.var "obj"))), (.var "key")]))) (.ret (.int 0))))) }

def c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_spec : Prop :=
  ∀ (h : CHeap) (a_const_cache : CVal) (a_obj : CVal),
    (((evalBinOp .eq (defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_fn [a_const_cache, a_obj] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).1, (evalUnOp .addr CVal.null)] (defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).2).1).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_fn [a_const_cache, a_obj] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → ((defaultCEnv "__cwp_Py_IS_TYPE" [(defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).1, (evalUnOp .addr CVal.null)] (defaultCEnv "const_cache_insert" [a_const_cache, (evalUnOp .deref a_obj), (CVal.int 0)] h).2).1).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_fn [a_const_cache, a_obj] h = (CVal.int 0)))

theorem c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_thm : c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_spec := by unfold c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_spec c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:360-368` (`w_float_bin`). -/
def c_Python_marshal_c_w_float_bin_L360_fn : CFunc :=
  { name := "w_float_bin"
    pyFile := "Python/marshal.c"
    lineStart := 360
    lineEnd := 368
    params := ["v", "p"]
    body := (.seq (.ifElse (.binop .lt (.call "PyFloat_Pack8" [(.var "v"), (.var "buf"), (.int 1)]) (.int 0)) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void)) .nop) (.exprStmt (.call "w_string" [(.var "buf"), (.int 8), (.var "p")]))) }

def c_Python_marshal_c_w_float_bin_L360_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (o_p : Nat),
    (((evalBinOp .lt (defaultCEnv "PyFloat_Pack8" [a_v, CVal.null, (CVal.int 1)] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_float_bin_L360_fn [a_v, (CVal.ptr o_p)] h).fields o_p "error" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "error" → (callCFuncHeap c_Python_marshal_c_w_float_bin_L360_fn [a_v, (CVal.ptr o_p)] h).fields o_p f' = h.fields o_p f') ∧ callCFuncRet c_Python_marshal_c_w_float_bin_L360_fn [a_v, (CVal.ptr o_p)] h = CVal.void)) ∧
    (((evalBinOp .lt (defaultCEnv "PyFloat_Pack8" [a_v, CVal.null, (CVal.int 1)] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_float_bin_L360_fn [a_v, (CVal.ptr o_p)] h).fields = ((defaultCEnv "w_string" [CVal.null, (CVal.int 8), (CVal.ptr o_p)] (defaultCEnv "PyFloat_Pack8" [a_v, CVal.null, (CVal.int 1)] h).2).2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_float_bin_L360_fn [a_v, (CVal.ptr o_p)] h).exc = ((defaultCEnv "w_string" [CVal.null, (CVal.int 8), (CVal.ptr o_p)] (defaultCEnv "PyFloat_Pack8" [a_v, CVal.null, (CVal.int 1)] h).2).2).exc))

theorem c_Python_marshal_c_w_float_bin_L360_thm : c_Python_marshal_c_w_float_bin_L360_spec := by unfold c_Python_marshal_c_w_float_bin_L360_spec c_Python_marshal_c_w_float_bin_L360_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:371-380` (`w_float_str`). -/
def c_Python_marshal_c_w_float_str_L371_fn : CFunc :=
  { name := "w_float_str"
    pyFile := "Python/marshal.c"
    lineStart := 371
    lineEnd := 380
    params := ["v", "p"]
    body := (.seq (.callAssign "buf" "PyOS_double_to_string" [(.var "v"), (.int 103), (.int 17), (.int 0), (.int 0)]) (.seq (.ifElse (.unop .not (.var "buf")) (.seq (.assignField (.var "p") "error" (.int 3)) (.ret .void)) .nop) (.seq (.exprStmt (.call "w_short_pstring" [(.var "buf"), (.call "strlen" [(.var "buf")]), (.var "p")])) (.exprStmt (.call "PyMem_Free" [(.var "buf")]))))) }

def c_Python_marshal_c_w_float_str_L371_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (o_p : Nat),
    (((evalUnOp .not (defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Python_marshal_c_w_float_str_L371_fn [a_v, (CVal.ptr o_p)] h = CVal.void)) ∧
    (((evalUnOp .not (defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1)).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_float_str_L371_fn [a_v, (CVal.ptr o_p)] h).fields = ((defaultCEnv "w_short_pstring" [(defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1, (defaultCEnv "strlen" [(defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1] (defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).2).1, (CVal.ptr o_p)] (defaultCEnv "strlen" [(defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1] (defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).2).2).2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_float_str_L371_fn [a_v, (CVal.ptr o_p)] h).exc = ((defaultCEnv "w_short_pstring" [(defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1, (defaultCEnv "strlen" [(defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1] (defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).2).1, (CVal.ptr o_p)] (defaultCEnv "strlen" [(defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).1] (defaultCEnv "PyOS_double_to_string" [a_v, (CVal.int 103), (CVal.int 17), (CVal.int 0), (CVal.int 0)] h).2).2).2).exc))

theorem c_Python_marshal_c_w_float_str_L371_thm : c_Python_marshal_c_w_float_str_L371_spec := by unfold c_Python_marshal_c_w_float_str_L371_spec c_Python_marshal_c_w_float_str_L371_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:786-798` (`w_init_refs`). -/
def c_Python_marshal_c_w_init_refs_L786_fn : CFunc :=
  { name := "w_init_refs"
    pyFile := "Python/marshal.c"
    lineStart := 786
    lineEnd := 798
    params := ["wf", "version"]
    body := (.seq (.ifElse (.binop .ge (.var "version") (.int 3)) (.seq (.assignField (.var "wf") "hashtable" (.call "_Py_hashtable_new_full" [(.var "_Py_hashtable_hash_ptr"), (.var "_Py_hashtable_compare_direct"), (.var "w_decref_entry"), (.int 0), (.int 0)])) (.ifElse (.binop .eq (.field (.var "wf") "hashtable") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.ret (.int 0))) }

def c_Python_marshal_c_w_init_refs_L786_spec : Prop :=
  ∀ (h : CHeap) (o_wf : Nat) (a_version : CVal),
    (((evalBinOp .ge a_version (CVal.int 3))).truthy = true → ((evalBinOp .eq (((defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, (CVal.int 0), (CVal.int 0)] h).2.setField o_wf "hashtable" (defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, (CVal.int 0), (CVal.int 0)] h).1).fields o_wf "hashtable") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h).fields o_wf "hashtable" = (defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, (CVal.int 0), (CVal.int 0)] h).1 ∧ (∀ f' : String, f' ≠ "hashtable" → (callCFuncHeap c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h).fields o_wf f' = h.fields o_wf f') ∧ (callCFuncHeap c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h).exc.isSome = true ∧ callCFuncRet c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .ge a_version (CVal.int 3))).truthy = true → ((evalBinOp .eq (((defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, (CVal.int 0), (CVal.int 0)] h).2.setField o_wf "hashtable" (defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, (CVal.int 0), (CVal.int 0)] h).1).fields o_wf "hashtable") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h).fields o_wf "hashtable" = (defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, (CVal.int 0), (CVal.int 0)] h).1 ∧ (∀ f' : String, f' ≠ "hashtable" → (callCFuncHeap c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h).fields o_wf f' = h.fields o_wf f') ∧ callCFuncRet c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h = (CVal.int 0))) ∧
    (((evalBinOp .ge a_version (CVal.int 3))).truthy = false → (callCFuncRet c_Python_marshal_c_w_init_refs_L786_fn [(CVal.ptr o_wf), a_version] h = (CVal.int 0)))

theorem c_Python_marshal_c_w_init_refs_L786_thm : c_Python_marshal_c_w_init_refs_L786_spec := by unfold c_Python_marshal_c_w_init_refs_L786_spec c_Python_marshal_c_w_init_refs_L786_fn; c_wp_ext

/-- Mirror of `Python/marshal.c:801-806` (`w_clear_refs`). -/
def c_Python_marshal_c_w_clear_refs_L801_fn : CFunc :=
  { name := "w_clear_refs"
    pyFile := "Python/marshal.c"
    lineStart := 801
    lineEnd := 806
    params := ["wf"]
    body := (.ifElse (.binop .ne (.field (.var "wf") "hashtable") (.int 0)) (.exprStmt (.call "_Py_hashtable_destroy" [(.field (.var "wf") "hashtable")])) .nop) }

def c_Python_marshal_c_w_clear_refs_L801_spec : Prop :=
  ∀ (h : CHeap) (o_wf : Nat),
    (((evalBinOp .ne (h.fields o_wf "hashtable") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_marshal_c_w_clear_refs_L801_fn [(CVal.ptr o_wf)] h).fields = ((defaultCEnv "_Py_hashtable_destroy" [(h.fields o_wf "hashtable")] h).2).fields ∧ (callCFuncHeap c_Python_marshal_c_w_clear_refs_L801_fn [(CVal.ptr o_wf)] h).exc = ((defaultCEnv "_Py_hashtable_destroy" [(h.fields o_wf "hashtable")] h).2).exc)) ∧
    (((evalBinOp .ne (h.fields o_wf "hashtable") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_marshal_c_w_clear_refs_L801_fn [(CVal.ptr o_wf)] h) = h))

theorem c_Python_marshal_c_w_clear_refs_L801_thm : c_Python_marshal_c_w_clear_refs_L801_spec := by unfold c_Python_marshal_c_w_clear_refs_L801_spec c_Python_marshal_c_w_clear_refs_L801_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:63-78` (`_PyModule_IsExtension`). -/
def c_Objects_moduleobject_c__PyModule_IsExtension_L63_fn : CFunc :=
  { name := "_PyModule_IsExtension"
    pyFile := "Objects/moduleobject.c"
    lineStart := 63
    lineEnd := 78
    params := ["obj"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "obj"), (.unop .addr (.var "PyModule_Type"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "module" (.var "obj")) (.seq (.ifElse (.field (.var "module") "md_exec") (.ret (.int 1)) .nop) (.seq (.ifElse (.field (.var "module") "md_token_is_def") (.seq (.assignLocal "def" (.field (.var "module") "md_token")) (.ret (.binop .and (.field (.var "module") "md_token_is_def") (.binop .ne (.field (.var "def") "m_methods") (.int 0))))) .nop) (.ret (.int 0)))))) }

def c_Objects_moduleobject_c__PyModule_IsExtension_L63_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsExtension_L63_fn [(CVal.ptr o_obj)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = false → (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_exec")).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsExtension_L63_fn [(CVal.ptr o_obj)] h = (CVal.int 1))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = false → (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_exec")).truthy = false → (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_token_is_def")).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsExtension_L63_fn [(CVal.ptr o_obj)] h = (evalBinOp .and ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_token_is_def") (evalBinOp .ne (fieldVal (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_token") "m_methods") (CVal.int 0))))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = false → (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_exec")).truthy = false → (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "md_token_is_def")).truthy = false → (callCFuncRet c_Objects_moduleobject_c__PyModule_IsExtension_L63_fn [(CVal.ptr o_obj)] h = (CVal.int 0)))

theorem c_Objects_moduleobject_c__PyModule_IsExtension_L63_thm : c_Objects_moduleobject_c__PyModule_IsExtension_L63_spec := by unfold c_Objects_moduleobject_c__PyModule_IsExtension_L63_spec c_Objects_moduleobject_c__PyModule_IsExtension_L63_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:82-144` (`PyModuleDef_Init`). -/
def c_Objects_moduleobject_c_PyModuleDef_Init_L82_fn : CFunc :=
  { name := "PyModuleDef_Init"
    pyFile := "Objects/moduleobject.c"
    lineStart := 82
    lineEnd := 144
    params := ["def"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.field (.var "def") "m_base") "m_index") (.int 0)) (.seq (.exprStmt (.call "Py_SET_REFCNT" [(.var "def"), (.int 1)])) (.seq (.exprStmt (.call "Py_SET_TYPE" [(.var "def"), (.unop .addr (.var "PyModuleDef_Type"))])) (.assignField (.field (.var "def") "m_base") "m_index" (.call "_PyImport_GetNextModuleIndex" [])))) .nop) (.ret (.var "def")))) }

def c_Objects_moduleobject_c_PyModuleDef_Init_L82_spec : Prop :=
  ∀ (h : CHeap) (o_def : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_def "m_base") "m_index") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModuleDef_Init_L82_fn [(CVal.ptr o_def)] h = (CVal.ptr o_def))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_def "m_base") "m_index") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModuleDef_Init_L82_fn [(CVal.ptr o_def)] h = (CVal.ptr o_def)))

theorem c_Objects_moduleobject_c_PyModuleDef_Init_L82_thm : c_Objects_moduleobject_c_PyModuleDef_Init_L82_spec := by unfold c_Objects_moduleobject_c_PyModuleDef_Init_L82_spec c_Objects_moduleobject_c_PyModuleDef_Init_L82_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:219-225` (`_PyModule_InitModuleDictWatcher`). -/
def c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_fn : CFunc :=
  { name := "_PyModule_InitModuleDictWatcher"
    pyFile := "Objects/moduleobject.c"
    lineStart := 219
    lineEnd := 225
    params := ["interp"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignIndex (.field (.field (.var "interp") "dict_state") "watchers") (.int 2) (.unop .addr (.var "module_dict_watcher"))) (.ret (.int 0)))) }

def c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_fn [(CVal.ptr o_interp)] h = (CVal.int 0)

theorem c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_thm : c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_spec := by unfold c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_spec c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:247-260` (`PyModule_NewObject`). -/
def c_Objects_moduleobject_c_PyModule_NewObject_L247_fn : CFunc :=
  { name := "PyModule_NewObject"
    pyFile := "Objects/moduleobject.c"
    lineStart := 247
    lineEnd := 260
    params := ["name"]
    body := (.seq (.callAssign "m" "new_module_notrack" [(.unop .addr (.var "PyModule_Type"))]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "module_init_dict" [(.var "m"), (.field (.var "m") "md_dict"), (.var "name"), (.int 0)]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "track_module" [(.var "m")])) (.seq (.ret (.var "m")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "m")])) (.ret (.int 0)))))))) }

def c_Objects_moduleobject_c_PyModule_NewObject_L247_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_NewObject_L247_fn [a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "module_init_dict" [(defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1, (fieldVal (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).2 (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1 "md_dict"), a_name, (CVal.int 0)] (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_NewObject_L247_fn [a_name] h = (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "module_init_dict" [(defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1, (fieldVal (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).2 (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1 "md_dict"), a_name, (CVal.int 0)] (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_NewObject_L247_fn [a_name] h = (defaultCEnv "new_module_notrack" [(evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_moduleobject_c_PyModule_NewObject_L247_thm : c_Objects_moduleobject_c_PyModule_NewObject_L247_spec := by unfold c_Objects_moduleobject_c_PyModule_NewObject_L247_spec c_Objects_moduleobject_c_PyModule_NewObject_L247_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:692-701` (`PyUnstable_Module_SetGIL`). -/
def c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_fn : CFunc :=
  { name := "PyUnstable_Module_SetGIL"
    pyFile := "Objects/moduleobject.c"
    lineStart := 692
    lineEnd := 701
    params := ["module", "gil"]
    body := (.seq (.assignLocal "requires_gil" (.binop .ne (.var "gil") (.int 1))) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "module"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/moduleobject.c"), (.int 696)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "module") "md_requires_gil" (.var "requires_gil")) (.ret (.int 0))))) }

def c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat) (a_gil : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_fn [(CVal.ptr o_module), a_gil] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_module), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((callCFuncHeap c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_fn [(CVal.ptr o_module), a_gil] h).fields o_module "md_requires_gil" = (evalBinOp .ne a_gil (CVal.int 1)) ∧ (∀ f' : String, f' ≠ "md_requires_gil" → (callCFuncHeap c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_fn [(CVal.ptr o_module), a_gil] h).fields o_module f' = h.fields o_module f') ∧ callCFuncRet c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_fn [(CVal.ptr o_module), a_gil] h = (CVal.int 0)))

theorem c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_thm : c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_spec := by unfold c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_spec c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:1042-1047` (`_PyModule_Clear`). -/
def c_Objects_moduleobject_c__PyModule_Clear_L1042_fn : CFunc :=
  { name := "_PyModule_Clear"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1042
    lineEnd := 1047
    params := ["m"]
    body := (.seq (.assignLocal "d" (.field (.var "m") "md_dict")) (.ifElse (.binop .ne (.var "d") (.int 0)) (.exprStmt (.call "_PyModule_ClearDict" [(.var "d")])) .nop)) }

def c_Objects_moduleobject_c__PyModule_Clear_L1042_spec : Prop :=
  ∀ (h : CHeap) (o_m : Nat),
    (((evalBinOp .ne (h.fields o_m "md_dict") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c__PyModule_Clear_L1042_fn [(CVal.ptr o_m)] h).fields = ((defaultCEnv "_PyModule_ClearDict" [(h.fields o_m "md_dict")] h).2).fields ∧ (callCFuncHeap c_Objects_moduleobject_c__PyModule_Clear_L1042_fn [(CVal.ptr o_m)] h).exc = ((defaultCEnv "_PyModule_ClearDict" [(h.fields o_m "md_dict")] h).2).exc)) ∧
    (((evalBinOp .ne (h.fields o_m "md_dict") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_moduleobject_c__PyModule_Clear_L1042_fn [(CVal.ptr o_m)] h) = h))

theorem c_Objects_moduleobject_c__PyModule_Clear_L1042_thm : c_Objects_moduleobject_c__PyModule_Clear_L1042_spec := by unfold c_Objects_moduleobject_c__PyModule_Clear_L1042_spec c_Objects_moduleobject_c__PyModule_Clear_L1042_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:1178-1190` (`_PyModuleSpec_IsInitializing`). -/
def c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_fn : CFunc :=
  { name := "_PyModuleSpec_IsInitializing"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1178
    lineEnd := 1190
    params := ["spec"]
    body := (.seq (.ifElse (.binop .eq (.var "spec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "spec"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py__initializing") "_ascii") "ob_base")), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.callAssign "rc" "PyObject_IsTrue" [(.var "value")]) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop) (.ret (.var "rc"))))) }

def c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal),
    (((evalBinOp .eq a_spec (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_fn [a_spec] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_spec (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__initializing") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_fn [a_spec] h = (defaultCEnv "PyObject_IsTrue" [CVal.null] (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__initializing") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq a_spec (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__initializing") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_fn [a_spec] h = (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__initializing") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_thm : c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_spec := by unfold c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_spec c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_fn; c_wp_ext

/-- Mirror of `Objects/moduleobject.c:1196-1209` (`_PyModuleSpec_IsUninitializedSubmodule`). -/
def c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_fn : CFunc :=
  { name := "_PyModuleSpec_IsUninitializedSubmodule"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1196
    lineEnd := 1209
    params := ["spec", "name"]
    body := (.seq (.ifElse (.binop .eq (.var "spec") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "spec"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py__uninitialized_submodules") "_ascii") "ob_base")), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.callAssign "rc" "PySequence_Contains" [(.var "value"), (.var "name")]) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop) (.ret (.var "rc"))))) }

def c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal) (a_name : CVal),
    (((evalBinOp .eq a_spec (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_fn [a_spec, a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_spec (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__uninitialized_submodules") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_fn [a_spec, a_name] h = (defaultCEnv "PySequence_Contains" [CVal.null, a_name] (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__uninitialized_submodules") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq a_spec (CVal.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__uninitialized_submodules") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_fn [a_spec, a_name] h = (defaultCEnv "PyObject_GetOptionalAttr" [a_spec, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py__uninitialized_submodules") "_ascii") "ob_base")), (evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_thm : c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_spec := by unfold c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_spec c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_fn; c_wp_ext

/-- Mirror of `Python/fileutils.c:62-75` (`get_surrogateescape`). -/
def c_Python_fileutils_c_get_surrogateescape_L62_fn : CFunc :=
  { name := "get_surrogateescape"
    pyFile := "Python/fileutils.c"
    lineStart := 62
    lineEnd := 75
    params := ["errors", "surrogateescape"]
    body := (.switch (.var "errors") [(1, (.seq (.exprStmt (.int 0)) (.ret (.int 0)))), (2, (.seq (.exprStmt (.int 1)) (.ret (.int 0))))] (.ret (.unop .neg (.int 1)))) }

def c_Python_fileutils_c_get_surrogateescape_L62_spec : Prop :=
  ∀ (h : CHeap) (i_errors : Int) (a_surrogateescape : CVal),
    (i_errors = 1 → (callCFuncRet c_Python_fileutils_c_get_surrogateescape_L62_fn [(CVal.int i_errors), a_surrogateescape] h = (CVal.int 0))) ∧
    (i_errors = 2 → (callCFuncRet c_Python_fileutils_c_get_surrogateescape_L62_fn [(CVal.int i_errors), a_surrogateescape] h = (CVal.int 0))) ∧
    ((i_errors == 1) = false → (i_errors == 2) = false → (callCFuncRet c_Python_fileutils_c_get_surrogateescape_L62_fn [(CVal.int i_errors), a_surrogateescape] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_fileutils_c_get_surrogateescape_L62_thm : c_Python_fileutils_c_get_surrogateescape_L62_spec := by unfold c_Python_fileutils_c_get_surrogateescape_L62_spec c_Python_fileutils_c_get_surrogateescape_L62_fn; c_wp_ext

/-- Mirror of `Python/fileutils.c:340-346` (`_Py_GetForceASCII`). -/
def c_Python_fileutils_c__Py_GetForceASCII_L340_fn : CFunc :=
  { name := "_Py_GetForceASCII"
    pyFile := "Python/fileutils.c"
    lineStart := 340
    lineEnd := 346
    params := []
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii") (.unop .neg (.int 1))) (.assignField (.field (.var "_PyRuntime") "fileutils") "force_ascii" (.call "check_force_ascii" [])) .nop) (.ret (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii"))) }

def c_Python_fileutils_c__Py_GetForceASCII_L340_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_GetForceASCII_L340_fn [] h = (fieldVal (setFieldVal (defaultCEnv "check_force_ascii" [] h).2 (fieldVal h CVal.null "fileutils") "force_ascii" (defaultCEnv "check_force_ascii" [] h).1) (fieldVal (setFieldVal (defaultCEnv "check_force_ascii" [] h).2 (fieldVal h CVal.null "fileutils") "force_ascii" (defaultCEnv "check_force_ascii" [] h).1) CVal.null "fileutils") "force_ascii"))) ∧
    (((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_GetForceASCII_L340_fn [] h = (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii")))

theorem c_Python_fileutils_c__Py_GetForceASCII_L340_thm : c_Python_fileutils_c__Py_GetForceASCII_L340_spec := by unfold c_Python_fileutils_c__Py_GetForceASCII_L340_spec c_Python_fileutils_c__Py_GetForceASCII_L340_fn; c_wp_ext

/-- Mirror of `Python/fileutils.c:417-420` (`_Py_GetForceASCII`). -/
def c_Python_fileutils_c__Py_GetForceASCII_L417_fn : CFunc :=
  { name := "_Py_GetForceASCII"
    pyFile := "Python/fileutils.c"
    lineStart := 417
    lineEnd := 420
    params := []
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii") (.unop .neg (.int 1))) (.assignField (.field (.var "_PyRuntime") "fileutils") "force_ascii" (.call "check_force_ascii" [])) .nop) (.ret (.field (.field (.var "_PyRuntime") "fileutils") "force_ascii"))) }

def c_Python_fileutils_c__Py_GetForceASCII_L417_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_GetForceASCII_L417_fn [] h = (fieldVal (setFieldVal (defaultCEnv "check_force_ascii" [] h).2 (fieldVal h CVal.null "fileutils") "force_ascii" (defaultCEnv "check_force_ascii" [] h).1) (fieldVal (setFieldVal (defaultCEnv "check_force_ascii" [] h).2 (fieldVal h CVal.null "fileutils") "force_ascii" (defaultCEnv "check_force_ascii" [] h).1) CVal.null "fileutils") "force_ascii"))) ∧
    (((evalBinOp .eq (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii") (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_GetForceASCII_L417_fn [] h = (fieldVal h (fieldVal h CVal.null "fileutils") "force_ascii")))

theorem c_Python_fileutils_c__Py_GetForceASCII_L417_thm : c_Python_fileutils_c__Py_GetForceASCII_L417_spec := by unfold c_Python_fileutils_c__Py_GetForceASCII_L417_spec c_Python_fileutils_c__Py_GetForceASCII_L417_fn; c_wp_ext

/-- Mirror of `Python/fileutils.c:924-956` (`_Py_GetLocaleEncoding`). -/
def c_Python_fileutils_c__Py_GetLocaleEncoding_L924_fn : CFunc :=
  { name := "_Py_GetLocaleEncoding"
    pyFile := "Python/fileutils.c"
    lineStart := 924
    lineEnd := 956
    params := []
    body := (.seq (.callAssign "encoding" "nl_langinfo" [(.int 14)]) (.seq (.ifElse (.binop .or (.unop .not (.var "encoding")) (.binop .eq (.index (.var "encoding") (.int 0)) (.int 0))) (.ret (.call "_PyMem_RawWcsdup" [(.str "L\"utf-8\"")])) .nop) (.seq (.callAssign "res" "decode_current_locale" [(.var "encoding"), (.unop .addr (.var "wstr")), (.int 0), (.int 0), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "wstr")))))) }

def c_Python_fileutils_c__Py_GetLocaleEncoding_L924_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1) (evalBinOp .eq (indexVal (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).2 (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1 (CVal.int 0)) (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_GetLocaleEncoding_L924_fn [] h = (defaultCEnv "_PyMem_RawWcsdup" [(CVal.str "L\"utf-8\"")] (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).2).1)) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1) (evalBinOp .eq (indexVal (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).2 (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1 (CVal.int 0)) (CVal.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "decode_current_locale" [(defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1, (evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0), (CVal.int 2)] (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_fileutils_c__Py_GetLocaleEncoding_L924_fn [] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1) (evalBinOp .eq (indexVal (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).2 (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1 (CVal.int 0)) (CVal.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "decode_current_locale" [(defaultCEnv "nl_langinfo" [(CVal.int 14)] h).1, (evalUnOp .addr CVal.null), (CVal.int 0), (CVal.int 0), (CVal.int 2)] (defaultCEnv "nl_langinfo" [(CVal.int 14)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_fileutils_c__Py_GetLocaleEncoding_L924_fn [] h = CVal.null))

theorem c_Python_fileutils_c__Py_GetLocaleEncoding_L924_thm : c_Python_fileutils_c__Py_GetLocaleEncoding_L924_spec := by unfold c_Python_fileutils_c__Py_GetLocaleEncoding_L924_spec c_Python_fileutils_c__Py_GetLocaleEncoding_L924_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/cfield.c:772-783` (`Zd_set`). -/
def c_Modules__ctypes_cfield_c_Zd_set_L772_fn : CFunc :=
  { name := "Zd_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 772
    lineEnd := 783
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_double" []))))])) (.seq (.callAssign "c" "PyComplex_AsCComplex" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "c") "real") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.assignLocal "x" (.opaque "init_list" [(.field (.var "c") "real"), (.field (.var "c") "imag")])) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.unop .addr (.var "x")), (.opaque "sizeof_" [])])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__ctypes_cfield_c_Zd_set_L772_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (fieldVal (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2 (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 "real") (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zd_set_L772_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (fieldVal (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2 (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 "real") (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Zd_set_L772_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_Zd_set_L772_thm : c_Modules__ctypes_cfield_c_Zd_set_L772_spec := by unfold c_Modules__ctypes_cfield_c_Zd_set_L772_spec c_Modules__ctypes_cfield_c_Zd_set_L772_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/cfield.c:835-846` (`Zf_set`). -/
def c_Modules__ctypes_cfield_c_Zf_set_L835_fn : CFunc :=
  { name := "Zf_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 835
    lineEnd := 846
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_float" []))))])) (.seq (.callAssign "c" "PyComplex_AsCComplex" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "c") "real") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.assignLocal "x" (.opaque "init_list" [(.field (.var "c") "real"), (.field (.var "c") "imag")])) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.unop .addr (.var "x")), (.opaque "sizeof_" [])])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__ctypes_cfield_c_Zf_set_L835_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (fieldVal (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2 (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 "real") (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zf_set_L835_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (fieldVal (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2 (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 "real") (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Zf_set_L835_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_Zf_set_L835_thm : c_Modules__ctypes_cfield_c_Zf_set_L835_spec := by unfold c_Modules__ctypes_cfield_c_Zf_set_L835_spec c_Modules__ctypes_cfield_c_Zf_set_L835_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/cfield.c:898-909` (`Zg_set`). -/
def c_Modules__ctypes_cfield_c_Zg_set_L898_fn : CFunc :=
  { name := "Zg_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 898
    lineEnd := 909
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_long_double" []))))])) (.seq (.callAssign "c" "PyComplex_AsCComplex" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "c") "real") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.assignLocal "x" (.opaque "init_list" [(.field (.var "c") "real"), (.field (.var "c") "imag")])) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.unop .addr (.var "x")), (.opaque "sizeof_" [])])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__ctypes_cfield_c_Zg_set_L898_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .eq (fieldVal (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2 (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 "real") (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zg_set_L898_fn [a_ptr, a_value, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq (fieldVal (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2 (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).1 "real") (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyComplex_AsCComplex" [a_value] (defaultCEnv "NUM_BITS" [a_size] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Zg_set_L898_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_Zg_set_L898_thm : c_Modules__ctypes_cfield_c_Zg_set_L898_spec := by unfold c_Modules__ctypes_cfield_c_Zg_set_L898_spec c_Modules__ctypes_cfield_c_Zg_set_L898_fn; c_wp_ext

/-- Mirror of `Python/errors.c:130-149` (`get_normalization_failure_note`). -/
def c_Python_errors_c_get_normalization_failure_note_L130_fn : CFunc :=
  { name := "get_normalization_failure_note"
    pyFile := "Python/errors.c"
    lineStart := 130
    lineEnd := 149
    params := ["tstate", "exception", "value"]
    body := (.seq (.callAssign "args" "PyObject_Repr" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.callAssign "args" "PyUnicode_FromFormat" [(.str "<unknown>")])) .nop) (.seq (.assignLocal "tpname" (.field (.var "exception") "tp_name")) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.callAssign "note" "PyUnicode_FromFormat" [(.str "Normalization failed: type=%s"), (.var "tpname")])) (.seq (.callAssign "note" "PyUnicode_FromFormat" [(.str "Normalization failed: type=%s args=%S"), (.var "tpname"), (.var "args")]) (.exprStmt (.call "Py_DECREF" [(.var "args")])))) (.ret (.var "note")))))) }

def c_Python_errors_c_get_normalization_failure_note_L130_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_exception : Nat) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_Repr" [a_value] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_get_normalization_failure_note_L130_fn [a_tstate, (CVal.ptr o_exception), a_value] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Normalization failed: type=%s"), ((defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).2.fields o_exception "tp_name")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Repr" [a_value] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c_get_normalization_failure_note_L130_fn [a_tstate, (CVal.ptr o_exception), a_value] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Normalization failed: type=%s args=%S"), ((defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).2.fields o_exception "tp_name"), (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).1] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<unknown>")] (defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "PyObject_Repr" [a_value] h).2).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Repr" [a_value] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Repr" [a_value] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c_get_normalization_failure_note_L130_fn [a_tstate, (CVal.ptr o_exception), a_value] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Normalization failed: type=%s args=%S"), ((defaultCEnv "PyObject_Repr" [a_value] h).2.fields o_exception "tp_name"), (defaultCEnv "PyObject_Repr" [a_value] h).1] (defaultCEnv "PyObject_Repr" [a_value] h).2).1))

theorem c_Python_errors_c_get_normalization_failure_note_L130_thm : c_Python_errors_c_get_normalization_failure_note_L130_spec := by unfold c_Python_errors_c_get_normalization_failure_note_L130_spec c_Python_errors_c_get_normalization_failure_note_L130_fn; c_wp_ext

/-- Mirror of `Python/errors.c:601-609` (`_PyErr_GetHandledException`). -/
def c_Python_errors_c__PyErr_GetHandledException_L601_fn : CFunc :=
  { name := "_PyErr_GetHandledException"
    pyFile := "Python/errors.c"
    lineStart := 601
    lineEnd := 609
    params := ["tstate"]
    body := (.seq (.callAssign "exc_info" "_PyErr_GetTopmostException" [(.var "tstate")]) (.seq (.assignLocal "exc" (.field (.var "exc_info") "exc_value")) (.seq (.ifElse (.binop .or (.binop .eq (.var "exc") (.int 0)) (.binop .eq (.var "exc") (.unop .addr (.opaque "Py_None" [])))) (.ret (.int 0)) .nop) (.ret (.call "_Py_NewRef" [(.var "exc")]))))) }

def c_Python_errors_c__PyErr_GetHandledException_L601_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).2 (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).1 "exc_value") (CVal.int 0)) (evalBinOp .eq (fieldVal (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).2 (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).1 "exc_value") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_GetHandledException_L601_fn [a_tstate] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).2 (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).1 "exc_value") (CVal.int 0)) (evalBinOp .eq (fieldVal (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).2 (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).1 "exc_value") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_GetHandledException_L601_fn [a_tstate] h = (defaultCEnv "_Py_NewRef" [(fieldVal (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).2 (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).1 "exc_value")] (defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h).2).1))

theorem c_Python_errors_c__PyErr_GetHandledException_L601_thm : c_Python_errors_c__PyErr_GetHandledException_L601_spec := by unfold c_Python_errors_c__PyErr_GetHandledException_L601_spec c_Python_errors_c__PyErr_GetHandledException_L601_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-compile-c-compiler-mod-L894"
    pyFile := "Python/compile.c"
    pyFns := ["compiler_mod"]
    statement := "compiler_mod satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/compile.c:894-908"
    status := .proven
    prop := ``c_Python_compile_c_compiler_mod_L894_spec
    thm := some ``c_Python_compile_c_compiler_mod_L894_thm },
  { id := "c-wp-Python-compile-c-PyCompile-StaticAttributesAsTuple-L993"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_StaticAttributesAsTuple"]
    statement := "_PyCompile_StaticAttributesAsTuple satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/compile.c:993-1007"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_spec
    thm := some ``c_Python_compile_c__PyCompile_StaticAttributesAsTuple_L993_thm },
  { id := "c-wp-Python-compile-c-PyCompile-EnterConditionalBlock-L1178"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_EnterConditionalBlock"]
    statement := "_PyCompile_EnterConditionalBlock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/compile.c:1178-1181"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_spec
    thm := some ``c_Python_compile_c__PyCompile_EnterConditionalBlock_L1178_thm },
  { id := "c-wp-Python-compile-c-PyCompile-LeaveConditionalBlock-L1184"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_LeaveConditionalBlock"]
    statement := "_PyCompile_LeaveConditionalBlock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/compile.c:1184-1188"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_spec
    thm := some ``c_Python_compile_c__PyCompile_LeaveConditionalBlock_L1184_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-WriteLongToFile-L814"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_WriteLongToFile"]
    statement := "PyMarshal_WriteLongToFile satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/marshal.c:814-826"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_spec
    thm := some ``c_Python_marshal_c_PyMarshal_WriteLongToFile_L814_thm },
  { id := "c-wp-Python-marshal-c-r-byte-L935"
    pyFile := "Python/marshal.c"
    pyFns := ["r_byte"]
    statement := "r_byte satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/marshal.c:935-959"
    status := .proven
    prop := ``c_Python_marshal_c_r_byte_L935_spec
    thm := some ``c_Python_marshal_c_r_byte_L935_thm },
  { id := "c-wp-Python-marshal-c-r-long-L978"
    pyFile := "Python/marshal.c"
    pyFns := ["r_long"]
    statement := "r_long satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:978-995"
    status := .proven
    prop := ``c_Python_marshal_c_r_long_L978_spec
    thm := some ``c_Python_marshal_c_r_long_L978_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-ReadShortFromFile-L1809"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadShortFromFile"]
    statement := "PyMarshal_ReadShortFromFile satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:1809-1822"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_spec
    thm := some ``c_Python_marshal_c_PyMarshal_ReadShortFromFile_L1809_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-ReadLongFromFile-L1825"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadLongFromFile"]
    statement := "PyMarshal_ReadLongFromFile satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:1825-1837"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_spec
    thm := some ``c_Python_marshal_c_PyMarshal_ReadLongFromFile_L1825_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-ReadLastObjectFromFile-L1861"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadLastObjectFromFile"]
    statement := "PyMarshal_ReadLastObjectFromFile satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/marshal.c:1861-1883"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_spec
    thm := some ``c_Python_marshal_c_PyMarshal_ReadLastObjectFromFile_L1861_thm },
  { id := "c-wp-Python-marshal-c-marshal-loads-impl-L2135"
    pyFile := "Python/marshal.c"
    pyFns := ["marshal_loads_impl"]
    statement := "marshal_loads_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:2135-2153"
    status := .proven
    prop := ``c_Python_marshal_c_marshal_loads_impl_L2135_spec
    thm := some ``c_Python_marshal_c_marshal_loads_impl_L2135_thm },
  { id := "c-wp-Python-compile-c-PyCompile-StartAnnotationSetup-L1298"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_StartAnnotationSetup"]
    statement := "_PyCompile_StartAnnotationSetup satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:1298-1308"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_spec
    thm := some ``c_Python_compile_c__PyCompile_StartAnnotationSetup_L1298_thm },
  { id := "c-wp-Python-compile-c-PyCompile-EndAnnotationSetup-L1311"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_EndAnnotationSetup"]
    statement := "_PyCompile_EndAnnotationSetup satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:1311-1323"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_spec
    thm := some ``c_Python_compile_c__PyCompile_EndAnnotationSetup_L1311_thm },
  { id := "c-wp-Python-compile-c-PyCompile-ConstCacheMergeOne-L1386"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_ConstCacheMergeOne"]
    statement := "_PyCompile_ConstCacheMergeOne satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/compile.c:1386-1401"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_spec
    thm := some ``c_Python_compile_c__PyCompile_ConstCacheMergeOne_L1386_thm },
  { id := "c-wp-Python-marshal-c-w-float-bin-L360"
    pyFile := "Python/marshal.c"
    pyFns := ["w_float_bin"]
    statement := "w_float_bin satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:360-368"
    status := .proven
    prop := ``c_Python_marshal_c_w_float_bin_L360_spec
    thm := some ``c_Python_marshal_c_w_float_bin_L360_thm },
  { id := "c-wp-Python-marshal-c-w-float-str-L371"
    pyFile := "Python/marshal.c"
    pyFns := ["w_float_str"]
    statement := "w_float_str satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:371-380"
    status := .proven
    prop := ``c_Python_marshal_c_w_float_str_L371_spec
    thm := some ``c_Python_marshal_c_w_float_str_L371_thm },
  { id := "c-wp-Python-marshal-c-w-init-refs-L786"
    pyFile := "Python/marshal.c"
    pyFns := ["w_init_refs"]
    statement := "w_init_refs satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/marshal.c:786-798"
    status := .proven
    prop := ``c_Python_marshal_c_w_init_refs_L786_spec
    thm := some ``c_Python_marshal_c_w_init_refs_L786_thm },
  { id := "c-wp-Python-marshal-c-w-clear-refs-L801"
    pyFile := "Python/marshal.c"
    pyFns := ["w_clear_refs"]
    statement := "w_clear_refs satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/marshal.c:801-806"
    status := .proven
    prop := ``c_Python_marshal_c_w_clear_refs_L801_spec
    thm := some ``c_Python_marshal_c_w_clear_refs_L801_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-IsExtension-L63"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_IsExtension"]
    statement := "_PyModule_IsExtension satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/moduleobject.c:63-78"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_IsExtension_L63_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_IsExtension_L63_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModuleDef-Init-L82"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModuleDef_Init"]
    statement := "PyModuleDef_Init satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:82-144"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModuleDef_Init_L82_spec
    thm := some ``c_Objects_moduleobject_c_PyModuleDef_Init_L82_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-InitModuleDictWatcher-L219"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_InitModuleDictWatcher"]
    statement := "_PyModule_InitModuleDictWatcher satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/moduleobject.c:219-225"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_InitModuleDictWatcher_L219_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-NewObject-L247"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_NewObject"]
    statement := "PyModule_NewObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:247-260"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_NewObject_L247_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_NewObject_L247_thm },
  { id := "c-wp-Objects-moduleobject-c-PyUnstable-Module-SetGIL-L692"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyUnstable_Module_SetGIL"]
    statement := "PyUnstable_Module_SetGIL satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:692-701"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_spec
    thm := some ``c_Objects_moduleobject_c_PyUnstable_Module_SetGIL_L692_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-Clear-L1042"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModule_Clear"]
    statement := "_PyModule_Clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:1042-1047"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModule_Clear_L1042_spec
    thm := some ``c_Objects_moduleobject_c__PyModule_Clear_L1042_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModuleSpec-IsInitializing-L1178"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModuleSpec_IsInitializing"]
    statement := "_PyModuleSpec_IsInitializing satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:1178-1190"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_spec
    thm := some ``c_Objects_moduleobject_c__PyModuleSpec_IsInitializing_L1178_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModuleSpec-IsUninitializedSubmodule-L1196"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_PyModuleSpec_IsUninitializedSubmodule"]
    statement := "_PyModuleSpec_IsUninitializedSubmodule satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:1196-1209"
    status := .proven
    prop := ``c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_spec
    thm := some ``c_Objects_moduleobject_c__PyModuleSpec_IsUninitializedSubmodule_L1196_thm },
  { id := "c-wp-Python-fileutils-c-get-surrogateescape-L62"
    pyFile := "Python/fileutils.c"
    pyFns := ["get_surrogateescape"]
    statement := "get_surrogateescape satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:62-75"
    status := .proven
    prop := ``c_Python_fileutils_c_get_surrogateescape_L62_spec
    thm := some ``c_Python_fileutils_c_get_surrogateescape_L62_thm },
  { id := "c-wp-Python-fileutils-c-Py-GetForceASCII-L340"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_GetForceASCII"]
    statement := "_Py_GetForceASCII satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:340-346"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_GetForceASCII_L340_spec
    thm := some ``c_Python_fileutils_c__Py_GetForceASCII_L340_thm },
  { id := "c-wp-Python-fileutils-c-Py-GetForceASCII-L417"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_GetForceASCII"]
    statement := "_Py_GetForceASCII satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/fileutils.c:417-420"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_GetForceASCII_L417_spec
    thm := some ``c_Python_fileutils_c__Py_GetForceASCII_L417_thm },
  { id := "c-wp-Python-fileutils-c-Py-GetLocaleEncoding-L924"
    pyFile := "Python/fileutils.c"
    pyFns := ["_Py_GetLocaleEncoding"]
    statement := "_Py_GetLocaleEncoding satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/fileutils.c:924-956"
    status := .proven
    prop := ``c_Python_fileutils_c__Py_GetLocaleEncoding_L924_spec
    thm := some ``c_Python_fileutils_c__Py_GetLocaleEncoding_L924_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zd-set-L772"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zd_set"]
    statement := "Zd_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:772-783"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zd_set_L772_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zd_set_L772_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zf-set-L835"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zf_set"]
    statement := "Zf_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:835-846"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zf_set_L835_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zf_set_L835_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zg-set-L898"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zg_set"]
    statement := "Zg_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:898-909"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zg_set_L898_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zg_set_L898_thm },
  { id := "c-wp-Python-errors-c-get-normalization-failure-note-L130"
    pyFile := "Python/errors.c"
    pyFns := ["get_normalization_failure_note"]
    statement := "get_normalization_failure_note satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:130-149"
    status := .proven
    prop := ``c_Python_errors_c_get_normalization_failure_note_L130_spec
    thm := some ``c_Python_errors_c_get_normalization_failure_note_L130_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetHandledException-L601"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_GetHandledException"]
    statement := "_PyErr_GetHandledException satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:601-609"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_GetHandledException_L601_spec
    thm := some ``c_Python_errors_c__PyErr_GetHandledException_L601_thm }
]

end PyLean.CWP.CWave21d
