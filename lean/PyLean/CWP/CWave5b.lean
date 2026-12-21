import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/classobject.c:504-514` (`instancemethod_new_impl`). -/
def c_Objects_classobject_c_instancemethod_new_impl_L504_fn : CFunc :=
  { name := "instancemethod_new_impl"
    pyFile := "Objects/classobject.c"
    lineStart := 504
    lineEnd := 514
    params := ["type", "function"]
    body := (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "function")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "first argument must be callable")])) (.ret (.int 0))) .nop) (.ret (.call "PyInstanceMethod_New" [(.var "function")]))) }

def c_Objects_classobject_c_instancemethod_new_impl_L504_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_function : CVal),
    (((evalUnOp .not (defaultCEnv "PyCallable_Check" [a_function] h).1)).truthy = true → ((callCFuncHeap c_Objects_classobject_c_instancemethod_new_impl_L504_fn [a_type, a_function] h).exc.isSome = true ∧ callCFuncRet c_Objects_classobject_c_instancemethod_new_impl_L504_fn [a_type, a_function] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyCallable_Check" [a_function] h).1)).truthy = false → (callCFuncRet c_Objects_classobject_c_instancemethod_new_impl_L504_fn [a_type, a_function] h = (defaultCEnv "PyInstanceMethod_New" [a_function] (defaultCEnv "PyCallable_Check" [a_function] h).2).1))

theorem c_Objects_classobject_c_instancemethod_new_impl_L504_thm : c_Objects_classobject_c_instancemethod_new_impl_L504_spec := by unfold c_Objects_classobject_c_instancemethod_new_impl_L504_spec c_Objects_classobject_c_instancemethod_new_impl_L504_fn; c_wp

/-- Mirror of `Objects/lazyimportobject.c:250-260` (`lazy_import_repr`). -/
def c_Objects_lazyimportobject_c_lazy_import_repr_L250_fn : CFunc :=
  { name := "lazy_import_repr"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 250
    lineEnd := 260
    params := ["op"]
    body := (.seq (.assignLocal "m" (.var "op")) (.seq (.callAssign "name" "lazy_import_name" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "<%T '%U'>"), (.var "op"), (.var "name")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.var "res"))))))) }

def c_Objects_lazyimportobject_c_lazy_import_repr_L250_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalBinOp .eq (defaultCEnv "lazy_import_name" [a_op] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_repr_L250_fn [a_op] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "lazy_import_name" [a_op] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_repr_L250_fn [a_op] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<%T '%U'>"), a_op, (defaultCEnv "lazy_import_name" [a_op] h).1] (defaultCEnv "lazy_import_name" [a_op] h).2).1))

theorem c_Objects_lazyimportobject_c_lazy_import_repr_L250_thm : c_Objects_lazyimportobject_c_lazy_import_repr_L250_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_repr_L250_spec c_Objects_lazyimportobject_c_lazy_import_repr_L250_fn; c_wp

/-- Mirror of `Objects/lazyimportobject.c:265-273` (`lazy_import_resolve_result`). -/
def c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_fn : CFunc :=
  { name := "lazy_import_resolve_result"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 265
    lineEnd := 273
    params := ["tstate", "obj"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyLazyImport_Type"))]))) (.ret (.var "obj")) .nop) (.seq (.callAssign "result" "_PyImport_LoadLazyImportTstate" [(.var "tstate"), (.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "result"))))) }

def c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr .null)] h).1))).truthy = true → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_fn [a_tstate, a_obj] h = a_obj)) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr .null)] h).1))).truthy = false → (callCFuncRet c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_fn [a_tstate, a_obj] h = (defaultCEnv "_PyImport_LoadLazyImportTstate" [a_tstate, a_obj] (defaultCEnv "_Py_IS_TYPE_impl" [a_obj, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_thm : c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_spec c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_fn; c_wp

/-- Mirror of `Objects/lazyimportobject.c:565-568` (`_PyImport_LoadLazyImportTstate`). -/
def c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_fn : CFunc :=
  { name := "_PyImport_LoadLazyImportTstate"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 565
    lineEnd := 568
    params := ["tstate", "lazy_import"]
    body := (.ret (.call "lazy_import_resolve_impl" [(.var "tstate"), (.var "lazy_import"), (.int 0)])) }

def c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_lazy_import : CVal),
    callCFuncRet c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_fn [a_tstate, a_lazy_import] h = (defaultCEnv "lazy_import_resolve_impl" [a_tstate, a_lazy_import, (.int 0)] h).1

theorem c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_thm : c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_spec := by unfold c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_spec c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_fn; c_wp

/-- Mirror of `Objects/lazyimportobject.c:615-620` (`_PyLazyImport_IsActive`). -/
def c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_fn : CFunc :=
  { name := "_PyLazyImport_IsActive"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 615
    lineEnd := 620
    params := ["declaration"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.field (.var "declaration") "lz_active"))) }

def c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_spec : Prop :=
  ∀ (h : CHeap) (o_declaration : Nat),
    callCFuncRet c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_fn [(.ptr o_declaration)] h = (h.fields o_declaration "lz_active")

theorem c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_thm : c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_spec := by unfold c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_spec c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_fn; c_wp

/-- Mirror of `Objects/lazyimportobject.c:714-717` (`lazy_import_resolve`). -/
def c_Objects_lazyimportobject_c_lazy_import_resolve_L714_fn : CFunc :=
  { name := "lazy_import_resolve"
    pyFile := "Objects/lazyimportobject.c"
    lineStart := 714
    lineEnd := 717
    params := ["self", "args"]
    body := (.ret (.call "_PyImport_LoadLazyImportTstate" [(.call "PyThreadState_Get" []), (.var "self")])) }

def c_Objects_lazyimportobject_c_lazy_import_resolve_L714_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    callCFuncRet c_Objects_lazyimportobject_c_lazy_import_resolve_L714_fn [a_self, a_args] h = (defaultCEnv "_PyImport_LoadLazyImportTstate" [(defaultCEnv "PyThreadState_Get" [] h).1, a_self] (defaultCEnv "PyThreadState_Get" [] h).2).1

theorem c_Objects_lazyimportobject_c_lazy_import_resolve_L714_thm : c_Objects_lazyimportobject_c_lazy_import_resolve_L714_spec := by unfold c_Objects_lazyimportobject_c_lazy_import_resolve_L714_spec c_Objects_lazyimportobject_c_lazy_import_resolve_L714_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:58-62` (`_PyInstructionSequence_NewLabel`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_fn : CFunc :=
  { name := "_PyInstructionSequence_NewLabel"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 58
    lineEnd := 62
    params := ["seq"]
    body := (.seq (.assignLocal "lbl" (.opaque "init_list" [(.binop .add (.field (.var "seq") "s_next_free_label") (.int 1))])) (.ret (.var "lbl"))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat),
    callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_fn [(.ptr o_seq)] h = (.opaque "init_list" [(evalBinOp .add (h.fields o_seq "s_next_free_label") (.int 1))])

theorem c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_thm : c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_spec c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:165-171` (`_PyInstructionSequence_SetAnnotationsCode`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_fn : CFunc :=
  { name := "_PyInstructionSequence_SetAnnotationsCode"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 165
    lineEnd := 171
    params := ["seq", "annotations"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "seq") "s_annotations_code") (.int 0))])) (.seq (.assignField (.var "seq") "s_annotations_code" (.var "annotations")) (.ret (.int 0)))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat) (a_annotations : CVal),
    (callCFuncHeap c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_fn [(.ptr o_seq), a_annotations] h).fields o_seq "s_annotations_code" = a_annotations ∧
    (∀ f' : String, f' ≠ "s_annotations_code" → (callCFuncHeap c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_fn [(.ptr o_seq), a_annotations] h).fields o_seq f' = h.fields o_seq f') ∧
    callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_fn [(.ptr o_seq), a_annotations] h = (.int 0)

theorem c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_thm : c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_spec c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:85-88` (`OutputBuffer_OnError`). -/
def c_Modules__bz2module_c_OutputBuffer_OnError_L85_fn : CFunc :=
  { name := "OutputBuffer_OnError"
    pyFile := "Modules/_bz2module.c"
    lineStart := 85
    lineEnd := 88
    params := ["buffer"]
    body := (.exprStmt (.call "_BlocksOutputBuffer_OnError" [(.var "buffer")])) }

def c_Modules__bz2module_c_OutputBuffer_OnError_L85_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal),
    (callCFuncHeap c_Modules__bz2module_c_OutputBuffer_OnError_L85_fn [a_buffer] h).fields = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).fields ∧
    (callCFuncHeap c_Modules__bz2module_c_OutputBuffer_OnError_L85_fn [a_buffer] h).exc = ((defaultCEnv "_BlocksOutputBuffer_OnError" [a_buffer] h).2).exc

theorem c_Modules__bz2module_c_OutputBuffer_OnError_L85_thm : c_Modules__bz2module_c_OutputBuffer_OnError_L85_spec := by unfold c_Modules__bz2module_c_OutputBuffer_OnError_L85_spec c_Modules__bz2module_c_OutputBuffer_OnError_L85_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:304-313` (`BZ2_Malloc`). -/
def c_Modules__bz2module_c_BZ2_Malloc_L304_fn : CFunc :=
  { name := "BZ2_Malloc"
    pyFile := "Modules/_bz2module.c"
    lineStart := 304
    lineEnd := 313
    params := ["ctx", "items", "size"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "items") (.int 0)) (.binop .lt (.var "size") (.int 0))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "size") (.int 0)) (.binop .gt (.var "items") (.binop .div (.int 9223372036854775807) (.var "size")))) (.ret (.int 0)) .nop) (.ret (.call "PyMem_RawMalloc" [(.binop .mul (.var "items") (.var "size"))])))) }

def c_Modules__bz2module_c_BZ2_Malloc_L304_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_items : CVal) (a_size : CVal),
    (((evalBinOp .or (evalBinOp .lt a_items (.int 0)) (evalBinOp .lt a_size (.int 0)))).truthy = true → (callCFuncRet c_Modules__bz2module_c_BZ2_Malloc_L304_fn [a_ctx, a_items, a_size] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt a_items (.int 0)) (evalBinOp .lt a_size (.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_size (.int 0)) (evalBinOp .gt a_items (evalBinOp .div (.int 9223372036854775807) a_size)))).truthy = true → (callCFuncRet c_Modules__bz2module_c_BZ2_Malloc_L304_fn [a_ctx, a_items, a_size] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .lt a_items (.int 0)) (evalBinOp .lt a_size (.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_size (.int 0)) (evalBinOp .gt a_items (evalBinOp .div (.int 9223372036854775807) a_size)))).truthy = false → (callCFuncRet c_Modules__bz2module_c_BZ2_Malloc_L304_fn [a_ctx, a_items, a_size] h = (defaultCEnv "PyMem_RawMalloc" [(evalBinOp .mul a_items a_size)] h).1))

theorem c_Modules__bz2module_c_BZ2_Malloc_L304_thm : c_Modules__bz2module_c_BZ2_Malloc_L304_spec := by unfold c_Modules__bz2module_c_BZ2_Malloc_L304_spec c_Modules__bz2module_c_BZ2_Malloc_L304_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:316-319` (`BZ2_Free`). -/
def c_Modules__bz2module_c_BZ2_Free_L316_fn : CFunc :=
  { name := "BZ2_Free"
    pyFile := "Modules/_bz2module.c"
    lineStart := 316
    lineEnd := 319
    params := ["ctx", "ptr"]
    body := (.exprStmt (.call "PyMem_RawFree" [(.var "ptr")])) }

def c_Modules__bz2module_c_BZ2_Free_L316_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ptr : CVal),
    (callCFuncHeap c_Modules__bz2module_c_BZ2_Free_L316_fn [a_ctx, a_ptr] h).fields = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).fields ∧
    (callCFuncHeap c_Modules__bz2module_c_BZ2_Free_L316_fn [a_ctx, a_ptr] h).exc = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).exc

theorem c_Modules__bz2module_c_BZ2_Free_L316_thm : c_Modules__bz2module_c_BZ2_Free_L316_spec := by unfold c_Modules__bz2module_c_BZ2_Free_L316_spec c_Modules__bz2module_c_BZ2_Free_L316_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:702-713` (`BZ2Decompressor_unused_data_get`). -/
def c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_fn : CFunc :=
  { name := "BZ2Decompressor_unused_data_get"
    pyFile := "Modules/_bz2module.c"
    lineStart := 702
    lineEnd := 713
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "eof")) (.ret (.call "Py_GetConstant" [(.int 8)])) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "_Py_NewRef" [(.field (.var "self") "unused_data")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "result")))))))) }

def c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalUnOp .not (h.fields o_op "eof"))).truthy = true → (callCFuncRet c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "Py_GetConstant" [(.int 8)] h).1)) ∧
    (((evalUnOp .not (h.fields o_op "eof"))).truthy = false → (callCFuncRet c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2.fields o_op "unused_data")] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_op "mutex"))] h).2).1))

theorem c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_thm : c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_spec := by unfold c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_spec c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:796-799` (`_bz2_free`). -/
def c_Modules__bz2module_c__bz2_free_L796_fn : CFunc :=
  { name := "_bz2_free"
    pyFile := "Modules/_bz2module.c"
    lineStart := 796
    lineEnd := 799
    params := ["module"]
    body := (.exprStmt (.call "_bz2_clear" [(.var "module")])) }

def c_Modules__bz2module_c__bz2_free_L796_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__bz2module_c__bz2_free_L796_fn [a_module] h).fields = ((defaultCEnv "_bz2_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__bz2module_c__bz2_free_L796_fn [a_module] h).exc = ((defaultCEnv "_bz2_clear" [a_module] h).2).exc

theorem c_Modules__bz2module_c__bz2_free_L796_thm : c_Modules__bz2module_c__bz2_free_L796_spec := by unfold c_Modules__bz2module_c__bz2_free_L796_spec c_Modules__bz2module_c__bz2_free_L796_fn; c_wp

/-- Mirror of `Objects/methodobject.c:35-38` (`PyCFunction_New`). -/
def c_Objects_methodobject_c_PyCFunction_New_L35_fn : CFunc :=
  { name := "PyCFunction_New"
    pyFile := "Objects/methodobject.c"
    lineStart := 35
    lineEnd := 38
    params := ["ml", "self"]
    body := (.ret (.call "PyCFunction_NewEx" [(.var "ml"), (.var "self"), (.int 0)])) }

def c_Objects_methodobject_c_PyCFunction_New_L35_spec : Prop :=
  ∀ (h : CHeap) (a_ml : CVal) (a_self : CVal),
    callCFuncRet c_Objects_methodobject_c_PyCFunction_New_L35_fn [a_ml, a_self] h = (defaultCEnv "PyCFunction_NewEx" [a_ml, a_self, (.int 0)] h).1

theorem c_Objects_methodobject_c_PyCFunction_New_L35_thm : c_Objects_methodobject_c_PyCFunction_New_L35_spec := by unfold c_Objects_methodobject_c_PyCFunction_New_L35_spec c_Objects_methodobject_c_PyCFunction_New_L35_fn; c_wp

/-- Mirror of `Objects/methodobject.c:41-44` (`PyCFunction_NewEx`). -/
def c_Objects_methodobject_c_PyCFunction_NewEx_L41_fn : CFunc :=
  { name := "PyCFunction_NewEx"
    pyFile := "Objects/methodobject.c"
    lineStart := 41
    lineEnd := 44
    params := ["ml", "self", "module"]
    body := (.ret (.call "PyCMethod_New" [(.var "ml"), (.var "self"), (.var "module"), (.int 0)])) }

def c_Objects_methodobject_c_PyCFunction_NewEx_L41_spec : Prop :=
  ∀ (h : CHeap) (a_ml : CVal) (a_self : CVal) (a_module : CVal),
    callCFuncRet c_Objects_methodobject_c_PyCFunction_NewEx_L41_fn [a_ml, a_self, a_module] h = (defaultCEnv "PyCMethod_New" [a_ml, a_self, a_module, (.int 0)] h).1

theorem c_Objects_methodobject_c_PyCFunction_NewEx_L41_thm : c_Objects_methodobject_c_PyCFunction_NewEx_L41_spec := by unfold c_Objects_methodobject_c_PyCFunction_NewEx_L41_spec c_Objects_methodobject_c_PyCFunction_NewEx_L41_fn; c_wp

/-- Mirror of `Objects/methodobject.c:125-132` (`PyCFunction_GetFunction`). -/
def c_Objects_methodobject_c_PyCFunction_GetFunction_L125_fn : CFunc :=
  { name := "PyCFunction_GetFunction"
    pyFile := "Objects/methodobject.c"
    lineStart := 125
    lineEnd := 132
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyCFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/methodobject.c"), (.int 128)])) (.ret (.int 0))) .nop) (.ret (.call "PyCFunction_GET_FUNCTION" [(.var "op")]))) }

def c_Objects_methodobject_c_PyCFunction_GetFunction_L125_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_methodobject_c_PyCFunction_GetFunction_L125_fn [a_op] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_methodobject_c_PyCFunction_GetFunction_L125_fn [a_op] h = (defaultCEnv "PyCFunction_GET_FUNCTION" [a_op] (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_methodobject_c_PyCFunction_GetFunction_L125_thm : c_Objects_methodobject_c_PyCFunction_GetFunction_L125_spec := by unfold c_Objects_methodobject_c_PyCFunction_GetFunction_L125_spec c_Objects_methodobject_c_PyCFunction_GetFunction_L125_fn; c_wp

/-- Mirror of `Objects/methodobject.c:135-142` (`PyCFunction_GetSelf`). -/
def c_Objects_methodobject_c_PyCFunction_GetSelf_L135_fn : CFunc :=
  { name := "PyCFunction_GetSelf"
    pyFile := "Objects/methodobject.c"
    lineStart := 135
    lineEnd := 142
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyCFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/methodobject.c"), (.int 138)])) (.ret (.int 0))) .nop) (.ret (.call "PyCFunction_GET_SELF" [(.var "op")]))) }

def c_Objects_methodobject_c_PyCFunction_GetSelf_L135_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_methodobject_c_PyCFunction_GetSelf_L135_fn [a_op] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_methodobject_c_PyCFunction_GetSelf_L135_fn [a_op] h = (defaultCEnv "PyCFunction_GET_SELF" [a_op] (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_methodobject_c_PyCFunction_GetSelf_L135_thm : c_Objects_methodobject_c_PyCFunction_GetSelf_L135_spec := by unfold c_Objects_methodobject_c_PyCFunction_GetSelf_L135_spec c_Objects_methodobject_c_PyCFunction_GetSelf_L135_fn; c_wp

/-- Mirror of `Objects/methodobject.c:145-152` (`PyCFunction_GetFlags`). -/
def c_Objects_methodobject_c_PyCFunction_GetFlags_L145_fn : CFunc :=
  { name := "PyCFunction_GetFlags"
    pyFile := "Objects/methodobject.c"
    lineStart := 145
    lineEnd := 152
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyCFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/methodobject.c"), (.int 148)])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "PyCFunction_GET_FLAGS" [(.var "op")]))) }

def c_Objects_methodobject_c_PyCFunction_GetFlags_L145_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_methodobject_c_PyCFunction_GetFlags_L145_fn [a_op] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_methodobject_c_PyCFunction_GetFlags_L145_fn [a_op] h = (defaultCEnv "PyCFunction_GET_FLAGS" [a_op] (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_methodobject_c_PyCFunction_GetFlags_L145_thm : c_Objects_methodobject_c_PyCFunction_GetFlags_L145_spec := by unfold c_Objects_methodobject_c_PyCFunction_GetFlags_L145_spec c_Objects_methodobject_c_PyCFunction_GetFlags_L145_fn; c_wp

/-- Mirror of `Objects/methodobject.c:155-162` (`PyCMethod_GetClass`). -/
def c_Objects_methodobject_c_PyCMethod_GetClass_L155_fn : CFunc :=
  { name := "PyCMethod_GetClass"
    pyFile := "Objects/methodobject.c"
    lineStart := 155
    lineEnd := 162
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "op"), (.unop .addr (.var "PyCFunction_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/methodobject.c"), (.int 158)])) (.ret (.int 0))) .nop) (.ret (.call "PyCFunction_GET_CLASS" [(.var "op")]))) }

def c_Objects_methodobject_c_PyCMethod_GetClass_L155_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_methodobject_c_PyCMethod_GetClass_L155_fn [a_op] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_methodobject_c_PyCMethod_GetClass_L155_fn [a_op] h = (defaultCEnv "PyCFunction_GET_CLASS" [a_op] (defaultCEnv "PyObject_TypeCheck" [a_op, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_methodobject_c_PyCMethod_GetClass_L155_thm : c_Objects_methodobject_c_PyCMethod_GetClass_L155_spec := by unfold c_Objects_methodobject_c_PyCMethod_GetClass_L155_spec c_Objects_methodobject_c_PyCMethod_GetClass_L155_fn; c_wp

/-- Mirror of `Objects/methodobject.c:276-284` (`meth_get__self__`). -/
def c_Objects_methodobject_c_meth_get__self___L276_fn : CFunc :=
  { name := "meth_get__self__"
    pyFile := "Objects/methodobject.c"
    lineStart := 276
    lineEnd := 284
    params := ["meth", "closure"]
    body := (.seq (.assignLocal "m" (.var "meth")) (.seq (.callAssign "self" "PyCFunction_GET_SELF" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.assignLocal "self" (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "_Py_NewRef" [(.var "self")]))))) }

def c_Objects_methodobject_c_meth_get__self___L276_spec : Prop :=
  ∀ (h : CHeap) (a_meth : CVal) (a_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "PyCFunction_GET_SELF" [a_meth] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_meth_get__self___L276_fn [a_meth, a_closure] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "PyCFunction_GET_SELF" [a_meth] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyCFunction_GET_SELF" [a_meth] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_meth_get__self___L276_fn [a_meth, a_closure] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "PyCFunction_GET_SELF" [a_meth] h).1] (defaultCEnv "PyCFunction_GET_SELF" [a_meth] h).2).1))

theorem c_Objects_methodobject_c_meth_get__self___L276_thm : c_Objects_methodobject_c_meth_get__self___L276_spec := by unfold c_Objects_methodobject_c_meth_get__self___L276_spec c_Objects_methodobject_c_meth_get__self___L276_fn; c_wp

/-- Mirror of `Objects/methodobject.c:407-421` (`cfunction_check_kwargs`). -/
def c_Objects_methodobject_c_cfunction_check_kwargs_L407_fn : CFunc :=
  { name := "cfunction_check_kwargs"
    pyFile := "Objects/methodobject.c"
    lineStart := 407
    lineEnd := 421
    params := ["tstate", "func", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.var "kwnames") (.call "PyTuple_GET_SIZE" [(.var "kwnames")])) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "%U takes no keyword arguments"), (.var "funcstr")])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))))) }

def c_Objects_methodobject_c_cfunction_check_kwargs_L407_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_func : CVal) (a_kwnames : CVal),
    (((evalBinOp .and a_kwnames (defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h).1)).truthy = true → ((evalBinOp .ne (defaultCEnv "_PyObject_FunctionStr" [a_func] (defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_check_kwargs_L407_fn [a_tstate, a_func, a_kwnames] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and a_kwnames (defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h).1)).truthy = true → ((evalBinOp .ne (defaultCEnv "_PyObject_FunctionStr" [a_func] (defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_check_kwargs_L407_fn [a_tstate, a_func, a_kwnames] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .and a_kwnames (defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h).1)).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_check_kwargs_L407_fn [a_tstate, a_func, a_kwnames] h = (.int 0)))

theorem c_Objects_methodobject_c_cfunction_check_kwargs_L407_thm : c_Objects_methodobject_c_cfunction_check_kwargs_L407_spec := by unfold c_Objects_methodobject_c_cfunction_check_kwargs_L407_spec c_Objects_methodobject_c_cfunction_check_kwargs_L407_fn; c_wp

/-- Mirror of `Objects/methodobject.c:455-468` (`cfunction_vectorcall_FASTCALL_KEYWORDS`). -/
def c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_fn : CFunc :=
  { name := "cfunction_vectorcall_FASTCALL_KEYWORDS"
    pyFile := "Objects/methodobject.c"
    lineStart := 455
    lineEnd := 468
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.callAssign "meth" "cfunction_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.call "PyCFunction_GET_SELF" [(.var "func")]), (.var "args"), (.var "nargs"), (.var "kwnames")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result")))))))) }

def c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    (((evalBinOp .eq (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_fn [a_func, a_args, a_nargsf, a_kwnames] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_fn [a_func, a_args, a_nargsf, a_kwnames] h = (defaultCEnv "meth" [(defaultCEnv "PyCFunction_GET_SELF" [a_func] (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1, a_args, (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_kwnames] (defaultCEnv "PyCFunction_GET_SELF" [a_func] (defaultCEnv "cfunction_enter_call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func] (defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).1))

theorem c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_thm : c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_spec := by unfold c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_spec c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_fn; c_wp

/-- Mirror of `Python/hashtable.c:67-70` (`_Py_slist_init`). -/
def c_Python_hashtable_c__Py_slist_init_L67_fn : CFunc :=
  { name := "_Py_slist_init"
    pyFile := "Python/hashtable.c"
    lineStart := 67
    lineEnd := 70
    params := ["list"]
    body := (.assignField (.var "list") "head" (.int 0)) }

def c_Python_hashtable_c__Py_slist_init_L67_spec : Prop :=
  ∀ (h : CHeap) (o_list : Nat),
    (callCFuncHeap c_Python_hashtable_c__Py_slist_init_L67_fn [(.ptr o_list)] h).fields o_list "head" = (.int 0) ∧
    (∀ f' : String, f' ≠ "head" → (callCFuncHeap c_Python_hashtable_c__Py_slist_init_L67_fn [(.ptr o_list)] h).fields o_list f' = h.fields o_list f')

theorem c_Python_hashtable_c__Py_slist_init_L67_thm : c_Python_hashtable_c__Py_slist_init_L67_spec := by unfold c_Python_hashtable_c__Py_slist_init_L67_spec c_Python_hashtable_c__Py_slist_init_L67_fn; c_wp

/-- Mirror of `Python/hashtable.c:93-96` (`_Py_hashtable_hash_ptr`). -/
def c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_fn : CFunc :=
  { name := "_Py_hashtable_hash_ptr"
    pyFile := "Python/hashtable.c"
    lineStart := 93
    lineEnd := 96
    params := ["key"]
    body := (.ret (.call "_Py_HashPointerRaw" [(.var "key")])) }

def c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    callCFuncRet c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_fn [a_key] h = (defaultCEnv "_Py_HashPointerRaw" [a_key] h).1

theorem c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_thm : c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_spec := by unfold c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_spec c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_fn; c_wp

/-- Mirror of `Python/hashtable.c:100-103` (`_Py_hashtable_compare_direct`). -/
def c_Python_hashtable_c__Py_hashtable_compare_direct_L100_fn : CFunc :=
  { name := "_Py_hashtable_compare_direct"
    pyFile := "Python/hashtable.c"
    lineStart := 100
    lineEnd := 103
    params := ["key1", "key2"]
    body := (.ret (.binop .eq (.var "key1") (.var "key2"))) }

def c_Python_hashtable_c__Py_hashtable_compare_direct_L100_spec : Prop :=
  ∀ (h : CHeap) (a_key1 : CVal) (a_key2 : CVal),
    callCFuncRet c_Python_hashtable_c__Py_hashtable_compare_direct_L100_fn [a_key1, a_key2] h = (evalBinOp .eq a_key1 a_key2)

theorem c_Python_hashtable_c__Py_hashtable_compare_direct_L100_thm : c_Python_hashtable_c__Py_hashtable_compare_direct_L100_spec := by unfold c_Python_hashtable_c__Py_hashtable_compare_direct_L100_spec c_Python_hashtable_c__Py_hashtable_compare_direct_L100_fn; c_wp

/-- Mirror of `Python/hashtable.c:121-129` (`_Py_hashtable_size`). -/
def c_Python_hashtable_c__Py_hashtable_size_L121_fn : CFunc :=
  { name := "_Py_hashtable_size"
    pyFile := "Python/hashtable.c"
    lineStart := 121
    lineEnd := 129
    params := ["ht"]
    body := (.seq (.assignLocal "size" (.opaque "sizeof__Py_hashtable_t" [])) (.seq (.assignLocal "size" (.binop .add (.var "size") (.binop .mul (.field (.var "ht") "nbuckets") (.opaque "sizeof__Py_hashtable_entry_t__" [])))) (.seq (.assignLocal "size" (.binop .add (.var "size") (.binop .mul (.field (.var "ht") "nentries") (.opaque "sizeof__Py_hashtable_entry_t" [])))) (.ret (.var "size"))))) }

def c_Python_hashtable_c__Py_hashtable_size_L121_spec : Prop :=
  ∀ (h : CHeap) (o_ht : Nat),
    callCFuncRet c_Python_hashtable_c__Py_hashtable_size_L121_fn [(.ptr o_ht)] h = (evalBinOp .add (evalBinOp .add (.opaque "sizeof__Py_hashtable_t" []) (evalBinOp .mul (h.fields o_ht "nbuckets") (.opaque "sizeof__Py_hashtable_entry_t__" []))) (evalBinOp .mul (h.fields o_ht "nentries") (.opaque "sizeof__Py_hashtable_entry_t" [])))

theorem c_Python_hashtable_c__Py_hashtable_size_L121_thm : c_Python_hashtable_c__Py_hashtable_size_L121_spec := by unfold c_Python_hashtable_c__Py_hashtable_size_L121_spec c_Python_hashtable_c__Py_hashtable_size_L121_fn; c_wp

/-- Mirror of `Python/hashtable.c:133-136` (`_Py_hashtable_len`). -/
def c_Python_hashtable_c__Py_hashtable_len_L133_fn : CFunc :=
  { name := "_Py_hashtable_len"
    pyFile := "Python/hashtable.c"
    lineStart := 133
    lineEnd := 136
    params := ["ht"]
    body := (.ret (.field (.var "ht") "nentries")) }

def c_Python_hashtable_c__Py_hashtable_len_L133_spec : Prop :=
  ∀ (h : CHeap) (o_ht : Nat),
    callCFuncRet c_Python_hashtable_c__Py_hashtable_len_L133_fn [(.ptr o_ht)] h = (h.fields o_ht "nentries")

theorem c_Python_hashtable_c__Py_hashtable_len_L133_thm : c_Python_hashtable_c__Py_hashtable_len_L133_spec := by unfold c_Python_hashtable_c__Py_hashtable_len_L133_spec c_Python_hashtable_c__Py_hashtable_len_L133_fn; c_wp

/-- Mirror of `Python/hashtable.c:255-264` (`_Py_hashtable_get`). -/
def c_Python_hashtable_c__Py_hashtable_get_L255_fn : CFunc :=
  { name := "_Py_hashtable_get"
    pyFile := "Python/hashtable.c"
    lineStart := 255
    lineEnd := 264
    params := ["ht", "key"]
    body := (.seq (.callAssign "entry" "get_entry_func" [(.var "ht"), (.var "key")]) (.ifElse (.binop .ne (.var "entry") (.int 0)) (.ret (.field (.var "entry") "value")) (.ret (.int 0)))) }

def c_Python_hashtable_c__Py_hashtable_get_L255_spec : Prop :=
  ∀ (h : CHeap) (a_ht : CVal) (a_key : CVal),
    (((evalBinOp .ne (defaultCEnv "get_entry_func" [a_ht, a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_hashtable_c__Py_hashtable_get_L255_fn [a_ht, a_key] h = (match (defaultCEnv "get_entry_func" [a_ht, a_key] h).1 with | CVal.ptr o => (defaultCEnv "get_entry_func" [a_ht, a_key] h).2.fields o "value" | v => CVal.opaque "field:value" [v]))) ∧
    (((evalBinOp .ne (defaultCEnv "get_entry_func" [a_ht, a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_hashtable_c__Py_hashtable_get_L255_fn [a_ht, a_key] h = (.int 0)))

theorem c_Python_hashtable_c__Py_hashtable_get_L255_thm : c_Python_hashtable_c__Py_hashtable_get_L255_spec := by unfold c_Python_hashtable_c__Py_hashtable_get_L255_spec c_Python_hashtable_c__Py_hashtable_get_L255_fn; c_wp

/-- Mirror of `Python/hashtable.c:370-375` (`_Py_hashtable_new`). -/
def c_Python_hashtable_c__Py_hashtable_new_L370_fn : CFunc :=
  { name := "_Py_hashtable_new"
    pyFile := "Python/hashtable.c"
    lineStart := 370
    lineEnd := 375
    params := ["hash_func", "compare_func"]
    body := (.ret (.call "_Py_hashtable_new_full" [(.var "hash_func"), (.var "compare_func"), (.int 0), (.int 0), (.int 0)])) }

def c_Python_hashtable_c__Py_hashtable_new_L370_spec : Prop :=
  ∀ (h : CHeap) (a_hash_func : CVal) (a_compare_func : CVal),
    callCFuncRet c_Python_hashtable_c__Py_hashtable_new_L370_fn [a_hash_func, a_compare_func] h = (defaultCEnv "_Py_hashtable_new_full" [a_hash_func, a_compare_func, (.int 0), (.int 0), (.int 0)] h).1

theorem c_Python_hashtable_c__Py_hashtable_new_L370_thm : c_Python_hashtable_c__Py_hashtable_new_L370_spec := by unfold c_Python_hashtable_c__Py_hashtable_new_L370_spec c_Python_hashtable_c__Py_hashtable_new_L370_fn; c_wp

/-- Mirror of `Modules/_abc.c:28-33` (`get_abc_state`). -/
def c_Modules__abc_c_get_abc_state_L28_fn : CFunc :=
  { name := "get_abc_state"
    pyFile := "Modules/_abc.c"
    lineStart := 28
    lineEnd := 33
    params := ["module"]
    body := (.seq (.callAssign "state" "_PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state")))) }

def c_Modules__abc_c_get_abc_state_L28_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__abc_c_get_abc_state_L28_fn [a_module] h = (defaultCEnv "_PyModule_GetState" [a_module] h).1

theorem c_Modules__abc_c_get_abc_state_L28_thm : c_Modules__abc_c_get_abc_state_L28_spec := by unfold c_Modules__abc_c_get_abc_state_L28_spec c_Modules__abc_c_get_abc_state_L28_fn; c_wp

/-- Mirror of `Modules/_abc.c:36-43` (`get_invalidation_counter`). -/
def c_Modules__abc_c_get_invalidation_counter_L36_fn : CFunc :=
  { name := "get_invalidation_counter"
    pyFile := "Modules/_abc.c"
    lineStart := 36
    lineEnd := 43
    params := ["state"]
    body := (.ret (.field (.var "state") "abc_invalidation_counter")) }

def c_Modules__abc_c_get_invalidation_counter_L36_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    callCFuncRet c_Modules__abc_c_get_invalidation_counter_L36_fn [(.ptr o_state)] h = (h.fields o_state "abc_invalidation_counter")

theorem c_Modules__abc_c_get_invalidation_counter_L36_thm : c_Modules__abc_c_get_invalidation_counter_L36_spec := by unfold c_Modules__abc_c_get_invalidation_counter_L36_spec c_Modules__abc_c_get_invalidation_counter_L36_fn; c_wp

/-- Mirror of `Modules/_abc.c:46-53` (`increment_invalidation_counter`). -/
def c_Modules__abc_c_increment_invalidation_counter_L46_fn : CFunc :=
  { name := "increment_invalidation_counter"
    pyFile := "Modules/_abc.c"
    lineStart := 46
    lineEnd := 53
    params := ["state"]
    body := (.assignField (.var "state") "abc_invalidation_counter" (.binop .add (.field (.var "state") "abc_invalidation_counter") (.int 1))) }

def c_Modules__abc_c_increment_invalidation_counter_L46_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (callCFuncHeap c_Modules__abc_c_increment_invalidation_counter_L46_fn [(.ptr o_state)] h).fields o_state "abc_invalidation_counter" = (evalBinOp .add (h.fields o_state "abc_invalidation_counter") (.int 1)) ∧
    (∀ f' : String, f' ≠ "abc_invalidation_counter" → (callCFuncHeap c_Modules__abc_c_increment_invalidation_counter_L46_fn [(.ptr o_state)] h).fields o_state f' = h.fields o_state f')

theorem c_Modules__abc_c_increment_invalidation_counter_L46_thm : c_Modules__abc_c_increment_invalidation_counter_L46_spec := by unfold c_Modules__abc_c_increment_invalidation_counter_L46_spec c_Modules__abc_c_increment_invalidation_counter_L46_fn; c_wp

/-- Mirror of `Modules/_abc.c:73-80` (`get_cache_version`). -/
def c_Modules__abc_c_get_cache_version_L73_fn : CFunc :=
  { name := "get_cache_version"
    pyFile := "Modules/_abc.c"
    lineStart := 73
    lineEnd := 80
    params := ["impl"]
    body := (.ret (.field (.var "impl") "_abc_negative_cache_version")) }

def c_Modules__abc_c_get_cache_version_L73_spec : Prop :=
  ∀ (h : CHeap) (o_impl : Nat),
    callCFuncRet c_Modules__abc_c_get_cache_version_L73_fn [(.ptr o_impl)] h = (h.fields o_impl "_abc_negative_cache_version")

theorem c_Modules__abc_c_get_cache_version_L73_thm : c_Modules__abc_c_get_cache_version_L73_spec := by unfold c_Modules__abc_c_get_cache_version_L73_spec c_Modules__abc_c_get_cache_version_L73_fn; c_wp

/-- Mirror of `Modules/_abc.c:83-90` (`set_cache_version`). -/
def c_Modules__abc_c_set_cache_version_L83_fn : CFunc :=
  { name := "set_cache_version"
    pyFile := "Modules/_abc.c"
    lineStart := 83
    lineEnd := 90
    params := ["impl", "version"]
    body := (.assignField (.var "impl") "_abc_negative_cache_version" (.var "version")) }

def c_Modules__abc_c_set_cache_version_L83_spec : Prop :=
  ∀ (h : CHeap) (o_impl : Nat) (a_version : CVal),
    (callCFuncHeap c_Modules__abc_c_set_cache_version_L83_fn [(.ptr o_impl), a_version] h).fields o_impl "_abc_negative_cache_version" = a_version ∧
    (∀ f' : String, f' ≠ "_abc_negative_cache_version" → (callCFuncHeap c_Modules__abc_c_set_cache_version_L83_fn [(.ptr o_impl), a_version] h).fields o_impl f' = h.fields o_impl f')

theorem c_Modules__abc_c_set_cache_version_L83_thm : c_Modules__abc_c_set_cache_version_L83_spec := by unfold c_Modules__abc_c_set_cache_version_L83_spec c_Modules__abc_c_set_cache_version_L83_fn; c_wp

/-- Mirror of `Modules/_abc.c:181-201` (`_in_weak_set`). -/
def c_Modules__abc_c__in_weak_set_L181_fn : CFunc :=
  { name := "_in_weak_set"
    pyFile := "Modules/_abc.c"
    lineStart := 181
    lineEnd := 201
    params := ["impl", "pset", "obj"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "impl")])) (.seq (.assignLocal "set" (.unop .deref (.var "pset"))) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.seq (.ifElse (.binop .or (.binop .eq (.var "set") (.int 0)) (.binop .eq (.call "__cwp_PySet_GET_SIZE" [(.var "set")]) (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "ref" "PyWeakref_NewRef" [(.var "obj"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "PySet_Contains" [(.var "set"), (.var "ref")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ref")])) (.ret (.var "res")))))))))) }

def c_Modules__abc_c__in_weak_set_L181_spec : Prop :=
  ∀ (h : CHeap) (a_impl : CVal) (a_pset : CVal) (a_obj : CVal),
    (((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_pset) (.int 0)) (evalBinOp .eq (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).1 (.int 0)))).truthy = true → (callCFuncRet c_Modules__abc_c__in_weak_set_L181_fn [a_impl, a_pset, a_obj] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_pset) (.int 0)) (evalBinOp .eq (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).1 (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).1 (.int 0))).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).2).1).truthy = true → ((callCFuncHeap c_Modules__abc_c__in_weak_set_L181_fn [a_impl, a_pset, a_obj] h).exc = none ∧ callCFuncRet c_Modules__abc_c__in_weak_set_L181_fn [a_impl, a_pset, a_obj] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_pset) (.int 0)) (evalBinOp .eq (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).1 (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).1 (.int 0))).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [.null] (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).2).1).truthy = false → (callCFuncRet c_Modules__abc_c__in_weak_set_L181_fn [a_impl, a_pset, a_obj] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_pset) (.int 0)) (evalBinOp .eq (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).1 (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__abc_c__in_weak_set_L181_fn [a_impl, a_pset, a_obj] h = (defaultCEnv "PySet_Contains" [(evalUnOp .deref a_pset), (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).1] (defaultCEnv "PyWeakref_NewRef" [a_obj, (.int 0)] (defaultCEnv "__cwp_PySet_GET_SIZE" [(evalUnOp .deref a_pset)] h).2).2).1))

theorem c_Modules__abc_c__in_weak_set_L181_thm : c_Modules__abc_c__in_weak_set_L181_spec := by unfold c_Modules__abc_c__in_weak_set_L181_spec c_Modules__abc_c__in_weak_set_L181_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-classobject-c-instancemethod-new-impl-L504"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_new_impl"]
    statement := "instancemethod_new_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/classobject.c:504-514"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_new_impl_L504_spec
    thm := some ``c_Objects_classobject_c_instancemethod_new_impl_L504_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-repr-L250"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_repr"]
    statement := "lazy_import_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/lazyimportobject.c:250-260"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_repr_L250_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_repr_L250_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-resolve-result-L265"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_resolve_result"]
    statement := "lazy_import_resolve_result satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/lazyimportobject.c:265-273"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_resolve_result_L265_thm },
  { id := "c-wp-Objects-lazyimportobject-c-PyImport-LoadLazyImportTstate-L565"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyImport_LoadLazyImportTstate"]
    statement := "_PyImport_LoadLazyImportTstate satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/lazyimportobject.c:565-568"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_spec
    thm := some ``c_Objects_lazyimportobject_c__PyImport_LoadLazyImportTstate_L565_thm },
  { id := "c-wp-Objects-lazyimportobject-c-PyLazyImport-IsActive-L615"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["_PyLazyImport_IsActive"]
    statement := "_PyLazyImport_IsActive satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/lazyimportobject.c:615-620"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_spec
    thm := some ``c_Objects_lazyimportobject_c__PyLazyImport_IsActive_L615_thm },
  { id := "c-wp-Objects-lazyimportobject-c-lazy-import-resolve-L714"
    pyFile := "Objects/lazyimportobject.c"
    pyFns := ["lazy_import_resolve"]
    statement := "lazy_import_resolve satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/lazyimportobject.c:714-717"
    status := .proven
    prop := ``c_Objects_lazyimportobject_c_lazy_import_resolve_L714_spec
    thm := some ``c_Objects_lazyimportobject_c_lazy_import_resolve_L714_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-NewLabel-L58"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_NewLabel"]
    statement := "_PyInstructionSequence_NewLabel satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instruction_sequence.c:58-62"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_NewLabel_L58_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-SetAnnotationsCode-L165"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_SetAnnotationsCode"]
    statement := "_PyInstructionSequence_SetAnnotationsCode satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Python/instruction_sequence.c:165-171"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_SetAnnotationsCode_L165_thm },
  { id := "c-wp-Modules-bz2module-c-OutputBuffer-OnError-L85"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["OutputBuffer_OnError"]
    statement := "OutputBuffer_OnError satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_bz2module.c:85-88"
    status := .proven
    prop := ``c_Modules__bz2module_c_OutputBuffer_OnError_L85_spec
    thm := some ``c_Modules__bz2module_c_OutputBuffer_OnError_L85_thm },
  { id := "c-wp-Modules-bz2module-c-BZ2-Malloc-L304"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["BZ2_Malloc"]
    statement := "BZ2_Malloc satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_bz2module.c:304-313"
    status := .proven
    prop := ``c_Modules__bz2module_c_BZ2_Malloc_L304_spec
    thm := some ``c_Modules__bz2module_c_BZ2_Malloc_L304_thm },
  { id := "c-wp-Modules-bz2module-c-BZ2-Free-L316"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["BZ2_Free"]
    statement := "BZ2_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_bz2module.c:316-319"
    status := .proven
    prop := ``c_Modules__bz2module_c_BZ2_Free_L316_spec
    thm := some ``c_Modules__bz2module_c_BZ2_Free_L316_thm },
  { id := "c-wp-Modules-bz2module-c-BZ2Decompressor-unused-data-get-L702"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["BZ2Decompressor_unused_data_get"]
    statement := "BZ2Decompressor_unused_data_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_bz2module.c:702-713"
    status := .proven
    prop := ``c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_spec
    thm := some ``c_Modules__bz2module_c_BZ2Decompressor_unused_data_get_L702_thm },
  { id := "c-wp-Modules-bz2module-c-bz2-free-L796"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["_bz2_free"]
    statement := "_bz2_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_bz2module.c:796-799"
    status := .proven
    prop := ``c_Modules__bz2module_c__bz2_free_L796_spec
    thm := some ``c_Modules__bz2module_c__bz2_free_L796_thm },
  { id := "c-wp-Objects-methodobject-c-PyCFunction-New-L35"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCFunction_New"]
    statement := "PyCFunction_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/methodobject.c:35-38"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCFunction_New_L35_spec
    thm := some ``c_Objects_methodobject_c_PyCFunction_New_L35_thm },
  { id := "c-wp-Objects-methodobject-c-PyCFunction-NewEx-L41"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCFunction_NewEx"]
    statement := "PyCFunction_NewEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/methodobject.c:41-44"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCFunction_NewEx_L41_spec
    thm := some ``c_Objects_methodobject_c_PyCFunction_NewEx_L41_thm },
  { id := "c-wp-Objects-methodobject-c-PyCFunction-GetFunction-L125"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCFunction_GetFunction"]
    statement := "PyCFunction_GetFunction satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:125-132"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCFunction_GetFunction_L125_spec
    thm := some ``c_Objects_methodobject_c_PyCFunction_GetFunction_L125_thm },
  { id := "c-wp-Objects-methodobject-c-PyCFunction-GetSelf-L135"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCFunction_GetSelf"]
    statement := "PyCFunction_GetSelf satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:135-142"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCFunction_GetSelf_L135_spec
    thm := some ``c_Objects_methodobject_c_PyCFunction_GetSelf_L135_thm },
  { id := "c-wp-Objects-methodobject-c-PyCFunction-GetFlags-L145"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCFunction_GetFlags"]
    statement := "PyCFunction_GetFlags satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:145-152"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCFunction_GetFlags_L145_spec
    thm := some ``c_Objects_methodobject_c_PyCFunction_GetFlags_L145_thm },
  { id := "c-wp-Objects-methodobject-c-PyCMethod-GetClass-L155"
    pyFile := "Objects/methodobject.c"
    pyFns := ["PyCMethod_GetClass"]
    statement := "PyCMethod_GetClass satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:155-162"
    status := .proven
    prop := ``c_Objects_methodobject_c_PyCMethod_GetClass_L155_spec
    thm := some ``c_Objects_methodobject_c_PyCMethod_GetClass_L155_thm },
  { id := "c-wp-Objects-methodobject-c-meth-get-self-L276"
    pyFile := "Objects/methodobject.c"
    pyFns := ["meth_get__self__"]
    statement := "meth_get__self__ satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:276-284"
    status := .proven
    prop := ``c_Objects_methodobject_c_meth_get__self___L276_spec
    thm := some ``c_Objects_methodobject_c_meth_get__self___L276_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-check-kwargs-L407"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_check_kwargs"]
    statement := "cfunction_check_kwargs satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/methodobject.c:407-421"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_check_kwargs_L407_spec
    thm := some ``c_Objects_methodobject_c_cfunction_check_kwargs_L407_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-vectorcall-FASTCALL-KEYWORDS-L455"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_vectorcall_FASTCALL_KEYWORDS"]
    statement := "cfunction_vectorcall_FASTCALL_KEYWORDS satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:455-468"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_spec
    thm := some ``c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_KEYWORDS_L455_thm },
  { id := "c-wp-Python-hashtable-c-Py-slist-init-L67"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_slist_init"]
    statement := "_Py_slist_init satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/hashtable.c:67-70"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_slist_init_L67_spec
    thm := some ``c_Python_hashtable_c__Py_slist_init_L67_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-hash-ptr-L93"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_hash_ptr"]
    statement := "_Py_hashtable_hash_ptr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hashtable.c:93-96"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_hash_ptr_L93_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-compare-direct-L100"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_compare_direct"]
    statement := "_Py_hashtable_compare_direct satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hashtable.c:100-103"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_compare_direct_L100_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_compare_direct_L100_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-size-L121"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_size"]
    statement := "_Py_hashtable_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hashtable.c:121-129"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_size_L121_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_size_L121_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-len-L133"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_len"]
    statement := "_Py_hashtable_len satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hashtable.c:133-136"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_len_L133_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_len_L133_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-get-L255"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_get"]
    statement := "_Py_hashtable_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hashtable.c:255-264"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_get_L255_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_get_L255_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-new-L370"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_new"]
    statement := "_Py_hashtable_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/hashtable.c:370-375"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_new_L370_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_new_L370_thm },
  { id := "c-wp-Modules-abc-c-get-abc-state-L28"
    pyFile := "Modules/_abc.c"
    pyFns := ["get_abc_state"]
    statement := "get_abc_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_abc.c:28-33"
    status := .proven
    prop := ``c_Modules__abc_c_get_abc_state_L28_spec
    thm := some ``c_Modules__abc_c_get_abc_state_L28_thm },
  { id := "c-wp-Modules-abc-c-get-invalidation-counter-L36"
    pyFile := "Modules/_abc.c"
    pyFns := ["get_invalidation_counter"]
    statement := "get_invalidation_counter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_abc.c:36-43"
    status := .proven
    prop := ``c_Modules__abc_c_get_invalidation_counter_L36_spec
    thm := some ``c_Modules__abc_c_get_invalidation_counter_L36_thm },
  { id := "c-wp-Modules-abc-c-increment-invalidation-counter-L46"
    pyFile := "Modules/_abc.c"
    pyFns := ["increment_invalidation_counter"]
    statement := "increment_invalidation_counter satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_abc.c:46-53"
    status := .proven
    prop := ``c_Modules__abc_c_increment_invalidation_counter_L46_spec
    thm := some ``c_Modules__abc_c_increment_invalidation_counter_L46_thm },
  { id := "c-wp-Modules-abc-c-get-cache-version-L73"
    pyFile := "Modules/_abc.c"
    pyFns := ["get_cache_version"]
    statement := "get_cache_version satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_abc.c:73-80"
    status := .proven
    prop := ``c_Modules__abc_c_get_cache_version_L73_spec
    thm := some ``c_Modules__abc_c_get_cache_version_L73_thm },
  { id := "c-wp-Modules-abc-c-set-cache-version-L83"
    pyFile := "Modules/_abc.c"
    pyFns := ["set_cache_version"]
    statement := "set_cache_version satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_abc.c:83-90"
    status := .proven
    prop := ``c_Modules__abc_c_set_cache_version_L83_spec
    thm := some ``c_Modules__abc_c_set_cache_version_L83_thm },
  { id := "c-wp-Modules-abc-c-in-weak-set-L181"
    pyFile := "Modules/_abc.c"
    pyFns := ["_in_weak_set"]
    statement := "_in_weak_set satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_abc.c:181-201"
    status := .proven
    prop := ``c_Modules__abc_c__in_weak_set_L181_spec
    thm := some ``c_Modules__abc_c__in_weak_set_L181_thm }
]

end PyLean.CWP.CWave5b
