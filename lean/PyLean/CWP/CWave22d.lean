import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave22d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Parser/action_helpers.c:471-481` (`_PyPegen_star_etc`). -/
def c_Parser_action_helpers_c__PyPegen_star_etc_L471_fn : CFunc :=
  { name := "_PyPegen_star_etc"
    pyFile := "Parser/action_helpers.c"
    lineStart := 471
    lineEnd := 481
    params := ["p", "vararg", "kwonlyargs", "kwarg"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_StarEtc" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "vararg" (.var "vararg")) (.seq (.assignField (.var "a") "kwonlyargs" (.var "kwonlyargs")) (.seq (.assignField (.var "a") "kwarg" (.var "kwarg")) (.ret (.var "a"))))))) }

def c_Parser_action_helpers_c__PyPegen_star_etc_L471_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_vararg : CVal) (a_kwonlyargs : CVal) (a_kwarg : CVal),
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (CVal.opaque "sizeof_StarEtc" [])] h).1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_star_etc_L471_fn [(CVal.ptr o_p), a_vararg, a_kwonlyargs, a_kwarg] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (CVal.opaque "sizeof_StarEtc" [])] h).1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_star_etc_L471_fn [(CVal.ptr o_p), a_vararg, a_kwonlyargs, a_kwarg] h = (defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (CVal.opaque "sizeof_StarEtc" [])] h).1))

theorem c_Parser_action_helpers_c__PyPegen_star_etc_L471_thm : c_Parser_action_helpers_c__PyPegen_star_etc_L471_spec := by unfold c_Parser_action_helpers_c__PyPegen_star_etc_L471_spec c_Parser_action_helpers_c__PyPegen_star_etc_L471_fn; c_wp_ext

/-- Mirror of `Parser/action_helpers.c:739-763` (`_PyPegen_function_def_decorators`). -/
def c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_fn : CFunc :=
  { name := "_PyPegen_function_def_decorators"
    pyFile := "Parser/action_helpers.c"
    lineStart := 739
    lineEnd := 763
    params := ["p", "decorators", "function_def"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "function_def") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "function_def") "kind") (.int 2)) (.ret (.call "_PyAST_AsyncFunctionDef" [(.field (.field (.field (.var "function_def") "v") "AsyncFunctionDef") "name"), (.field (.field (.field (.var "function_def") "v") "AsyncFunctionDef") "args"), (.field (.field (.field (.var "function_def") "v") "AsyncFunctionDef") "body"), (.var "decorators"), (.field (.field (.field (.var "function_def") "v") "AsyncFunctionDef") "returns"), (.field (.field (.field (.var "function_def") "v") "AsyncFunctionDef") "type_comment"), (.field (.field (.field (.var "function_def") "v") "AsyncFunctionDef") "type_params")])) .nop) (.ret (.call "_PyAST_FunctionDef" [(.field (.field (.field (.var "function_def") "v") "FunctionDef") "name"), (.field (.field (.field (.var "function_def") "v") "FunctionDef") "args"), (.field (.field (.field (.var "function_def") "v") "FunctionDef") "body"), (.var "decorators"), (.field (.field (.field (.var "function_def") "v") "FunctionDef") "returns"), (.field (.field (.field (.var "function_def") "v") "FunctionDef") "type_comment"), (.field (.field (.field (.var "function_def") "v") "FunctionDef") "type_params")])))) }

def c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal) (a_decorators : CVal) (o_function_def : Nat),
    (((evalBinOp .eq (h.fields o_function_def "kind") (CVal.int 2))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_fn [a_p, a_decorators, (CVal.ptr o_function_def)] h = (defaultCEnv "_PyAST_AsyncFunctionDef" [(fieldVal h (fieldVal h (h.fields o_function_def "v") "AsyncFunctionDef") "name"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "AsyncFunctionDef") "args"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "AsyncFunctionDef") "body"), a_decorators, (fieldVal h (fieldVal h (h.fields o_function_def "v") "AsyncFunctionDef") "returns"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "AsyncFunctionDef") "type_comment"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "AsyncFunctionDef") "type_params")] h).1)) ∧
    (((evalBinOp .eq (h.fields o_function_def "kind") (CVal.int 2))).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_fn [a_p, a_decorators, (CVal.ptr o_function_def)] h = (defaultCEnv "_PyAST_FunctionDef" [(fieldVal h (fieldVal h (h.fields o_function_def "v") "FunctionDef") "name"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "FunctionDef") "args"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "FunctionDef") "body"), a_decorators, (fieldVal h (fieldVal h (h.fields o_function_def "v") "FunctionDef") "returns"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "FunctionDef") "type_comment"), (fieldVal h (fieldVal h (h.fields o_function_def "v") "FunctionDef") "type_params")] h).1))

theorem c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_thm : c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_spec := by unfold c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_spec c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_fn; c_wp_ext

/-- Mirror of `Parser/action_helpers.c:767-777` (`_PyPegen_class_def_decorators`). -/
def c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_fn : CFunc :=
  { name := "_PyPegen_class_def_decorators"
    pyFile := "Parser/action_helpers.c"
    lineStart := 767
    lineEnd := 777
    params := ["p", "decorators", "class_def"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "class_def") (.int 0))])) (.ret (.call "_PyAST_ClassDef" [(.field (.field (.field (.var "class_def") "v") "ClassDef") "name"), (.field (.field (.field (.var "class_def") "v") "ClassDef") "bases"), (.field (.field (.field (.var "class_def") "v") "ClassDef") "keywords"), (.field (.field (.field (.var "class_def") "v") "ClassDef") "body"), (.var "decorators"), (.field (.field (.field (.var "class_def") "v") "ClassDef") "type_params"), (.field (.var "class_def") "lineno")]))) }

def c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal) (a_decorators : CVal) (o_class_def : Nat),
    callCFuncRet c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_fn [a_p, a_decorators, (CVal.ptr o_class_def)] h = (defaultCEnv "_PyAST_ClassDef" [(fieldVal h (fieldVal h (h.fields o_class_def "v") "ClassDef") "name"), (fieldVal h (fieldVal h (h.fields o_class_def "v") "ClassDef") "bases"), (fieldVal h (fieldVal h (h.fields o_class_def "v") "ClassDef") "keywords"), (fieldVal h (fieldVal h (h.fields o_class_def "v") "ClassDef") "body"), a_decorators, (fieldVal h (fieldVal h (h.fields o_class_def "v") "ClassDef") "type_params"), (h.fields o_class_def "lineno")] h).1

theorem c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_thm : c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_spec := by unfold c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_spec c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_fn; c_wp_ext

/-- Mirror of `Objects/picklebufobject.c:123-132` (`picklebuf_getbuf`). -/
def c_Objects_picklebufobject_c_picklebuf_getbuf_L123_fn : CFunc :=
  { name := "picklebuf_getbuf"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 123
    lineEnd := 132
    params := ["op", "view", "flags"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "view") "obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "operation forbidden on released PickleBuffer object")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "PyObject_GetBuffer" [(.field (.field (.var "self") "view") "obj"), (.var "view"), (.var "flags")])))) }

def c_Objects_picklebufobject_c_picklebuf_getbuf_L123_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_view : CVal) (a_flags : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_op "view") "obj") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_picklebufobject_c_picklebuf_getbuf_L123_fn [(CVal.ptr o_op), a_view, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Objects_picklebufobject_c_picklebuf_getbuf_L123_fn [(CVal.ptr o_op), a_view, a_flags] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_op "view") "obj") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_picklebufobject_c_picklebuf_getbuf_L123_fn [(CVal.ptr o_op), a_view, a_flags] h = (defaultCEnv "PyObject_GetBuffer" [(fieldVal h (h.fields o_op "view") "obj"), a_view, a_flags] h).1))

theorem c_Objects_picklebufobject_c_picklebuf_getbuf_L123_thm : c_Objects_picklebufobject_c_picklebuf_getbuf_L123_spec := by unfold c_Objects_picklebufobject_c_picklebuf_getbuf_L123_spec c_Objects_picklebufobject_c_picklebuf_getbuf_L123_fn; c_wp_ext

/-- Mirror of `Objects/capsule.c:149-163` (`PyCapsule_SetPointer`). -/
def c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn : CFunc :=
  { name := "PyCapsule_SetPointer"
    pyFile := "Objects/capsule.c"
    lineStart := 149
    lineEnd := 163
    params := ["op", "pointer"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_SetPointer called with invalid PyCapsule object")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.ifElse (.unop .not (.var "pointer")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "PyCapsule_SetPointer called with null pointer")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "capsule") "pointer" (.var "pointer")) (.ret (.int 0)))))) }

def c_Objects_capsule_c_PyCapsule_SetPointer_L149_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_pointer : CVal),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetPointer called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn [(CVal.ptr o_op), a_pointer] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetPointer called with invalid PyCapsule object")] h).1)).truthy = false → ((evalUnOp .not a_pointer)).truthy = true → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn [(CVal.ptr o_op), a_pointer] h).exc.isSome = true ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn [(CVal.ptr o_op), a_pointer] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetPointer called with invalid PyCapsule object")] h).1)).truthy = false → ((evalUnOp .not a_pointer)).truthy = false → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn [(CVal.ptr o_op), a_pointer] h).fields o_op "pointer" = a_pointer ∧ (∀ f' : String, f' ≠ "pointer" → (callCFuncHeap c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn [(CVal.ptr o_op), a_pointer] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn [(CVal.ptr o_op), a_pointer] h = (CVal.int 0)))

theorem c_Objects_capsule_c_PyCapsule_SetPointer_L149_thm : c_Objects_capsule_c_PyCapsule_SetPointer_L149_spec := by unfold c_Objects_capsule_c_PyCapsule_SetPointer_L149_spec c_Objects_capsule_c_PyCapsule_SetPointer_L149_fn; c_wp_ext

/-- Mirror of `Objects/capsule.c:167-176` (`PyCapsule_SetName`). -/
def c_Objects_capsule_c_PyCapsule_SetName_L167_fn : CFunc :=
  { name := "PyCapsule_SetName"
    pyFile := "Objects/capsule.c"
    lineStart := 167
    lineEnd := 176
    params := ["op", "name"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_SetName called with invalid PyCapsule object")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.assignField (.var "capsule") "name" (.var "name")) (.ret (.int 0))))) }

def c_Objects_capsule_c_PyCapsule_SetName_L167_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_name : CVal),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetName called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_SetName_L167_fn [(CVal.ptr o_op), a_name] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetName called with invalid PyCapsule object")] h).1)).truthy = false → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_SetName_L167_fn [(CVal.ptr o_op), a_name] h).fields o_op "name" = a_name ∧ (∀ f' : String, f' ≠ "name" → (callCFuncHeap c_Objects_capsule_c_PyCapsule_SetName_L167_fn [(CVal.ptr o_op), a_name] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_SetName_L167_fn [(CVal.ptr o_op), a_name] h = (CVal.int 0)))

theorem c_Objects_capsule_c_PyCapsule_SetName_L167_thm : c_Objects_capsule_c_PyCapsule_SetName_L167_spec := by unfold c_Objects_capsule_c_PyCapsule_SetName_L167_spec c_Objects_capsule_c_PyCapsule_SetName_L167_fn; c_wp_ext

/-- Mirror of `Objects/capsule.c:180-189` (`PyCapsule_SetDestructor`). -/
def c_Objects_capsule_c_PyCapsule_SetDestructor_L180_fn : CFunc :=
  { name := "PyCapsule_SetDestructor"
    pyFile := "Objects/capsule.c"
    lineStart := 180
    lineEnd := 189
    params := ["op", "destructor"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_SetDestructor called with invalid PyCapsule object")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.assignField (.var "capsule") "destructor" (.var "destructor")) (.ret (.int 0))))) }

def c_Objects_capsule_c_PyCapsule_SetDestructor_L180_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_destructor : CVal),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetDestructor called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_SetDestructor_L180_fn [(CVal.ptr o_op), a_destructor] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetDestructor called with invalid PyCapsule object")] h).1)).truthy = false → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_SetDestructor_L180_fn [(CVal.ptr o_op), a_destructor] h).fields o_op "destructor" = a_destructor ∧ (∀ f' : String, f' ≠ "destructor" → (callCFuncHeap c_Objects_capsule_c_PyCapsule_SetDestructor_L180_fn [(CVal.ptr o_op), a_destructor] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_SetDestructor_L180_fn [(CVal.ptr o_op), a_destructor] h = (CVal.int 0)))

theorem c_Objects_capsule_c_PyCapsule_SetDestructor_L180_thm : c_Objects_capsule_c_PyCapsule_SetDestructor_L180_spec := by unfold c_Objects_capsule_c_PyCapsule_SetDestructor_L180_spec c_Objects_capsule_c_PyCapsule_SetDestructor_L180_fn; c_wp_ext

/-- Mirror of `Objects/capsule.c:193-202` (`PyCapsule_SetContext`). -/
def c_Objects_capsule_c_PyCapsule_SetContext_L193_fn : CFunc :=
  { name := "PyCapsule_SetContext"
    pyFile := "Objects/capsule.c"
    lineStart := 193
    lineEnd := 202
    params := ["op", "context"]
    body := (.seq (.ifElse (.unop .not (.call "_is_legal_capsule" [(.var "op"), (.str "PyCapsule_SetContext called with invalid PyCapsule object")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "capsule" (.var "op")) (.seq (.assignField (.var "capsule") "context" (.var "context")) (.ret (.int 0))))) }

def c_Objects_capsule_c_PyCapsule_SetContext_L193_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_context : CVal),
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetContext called with invalid PyCapsule object")] h).1)).truthy = true → (callCFuncRet c_Objects_capsule_c_PyCapsule_SetContext_L193_fn [(CVal.ptr o_op), a_context] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_is_legal_capsule" [(CVal.ptr o_op), (CVal.str "PyCapsule_SetContext called with invalid PyCapsule object")] h).1)).truthy = false → ((callCFuncHeap c_Objects_capsule_c_PyCapsule_SetContext_L193_fn [(CVal.ptr o_op), a_context] h).fields o_op "context" = a_context ∧ (∀ f' : String, f' ≠ "context" → (callCFuncHeap c_Objects_capsule_c_PyCapsule_SetContext_L193_fn [(CVal.ptr o_op), a_context] h).fields o_op f' = h.fields o_op f') ∧ callCFuncRet c_Objects_capsule_c_PyCapsule_SetContext_L193_fn [(CVal.ptr o_op), a_context] h = (CVal.int 0)))

theorem c_Objects_capsule_c_PyCapsule_SetContext_L193_thm : c_Objects_capsule_c_PyCapsule_SetContext_L193_spec := by unfold c_Objects_capsule_c_PyCapsule_SetContext_L193_spec c_Objects_capsule_c_PyCapsule_SetContext_L193_fn; c_wp_ext

/-- Mirror of `Objects/classobject.c:143-147` (`method_get_doc`). -/
def c_Objects_classobject_c_method_get_doc_L143_fn : CFunc :=
  { name := "method_get_doc"
    pyFile := "Objects/classobject.c"
    lineStart := 143
    lineEnd := 147
    params := ["self", "context"]
    body := (.seq (.assignLocal "im" (.var "self")) (.ret (.call "PyObject_GetAttr" [(.field (.var "im") "im_func"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___doc__") "_ascii") "ob_base"))]))) }

def c_Objects_classobject_c_method_get_doc_L143_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_context : CVal),
    callCFuncRet c_Objects_classobject_c_method_get_doc_L143_fn [(CVal.ptr o_self), a_context] h = (defaultCEnv "PyObject_GetAttr" [(h.fields o_self "im_func"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___doc__") "_ascii") "ob_base"))] h).1

theorem c_Objects_classobject_c_method_get_doc_L143_thm : c_Objects_classobject_c_method_get_doc_L143_spec := by unfold c_Objects_classobject_c_method_get_doc_L143_spec c_Objects_classobject_c_method_get_doc_L143_fn; c_wp_ext

/-- Mirror of `Objects/classobject.c:376-380` (`instancemethod_get_doc`). -/
def c_Objects_classobject_c_instancemethod_get_doc_L376_fn : CFunc :=
  { name := "instancemethod_get_doc"
    pyFile := "Objects/classobject.c"
    lineStart := 376
    lineEnd := 380
    params := ["self", "context"]
    body := (.ret (.call "PyObject_GetAttr" [(.call "PyInstanceMethod_GET_FUNCTION" [(.var "self")]), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___doc__") "_ascii") "ob_base"))])) }

def c_Objects_classobject_c_instancemethod_get_doc_L376_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_context : CVal),
    callCFuncRet c_Objects_classobject_c_instancemethod_get_doc_L376_fn [a_self, a_context] h = (defaultCEnv "PyObject_GetAttr" [(defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).1, (evalUnOp .addr (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 (fieldVal (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2 CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___doc__") "_ascii") "ob_base"))] (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2).1

theorem c_Objects_classobject_c_instancemethod_get_doc_L376_thm : c_Objects_classobject_c_instancemethod_get_doc_L376_spec := by unfold c_Objects_classobject_c_instancemethod_get_doc_L376_spec c_Objects_classobject_c_instancemethod_get_doc_L376_fn; c_wp_ext

/-- Mirror of `Objects/picklebufobject.c:36-52` (`PyPickleBuffer_GetBuffer`). -/
def c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn : CFunc :=
  { name := "PyPickleBuffer_GetBuffer"
    pyFile := "Objects/picklebufobject.c"
    lineStart := 36
    lineEnd := 52
    params := ["obj"]
    body := (.seq (.assignLocal "self" (.var "obj")) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "obj"), (.unop .addr (.var "PyPickleBuffer_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected PickleBuffer, %.200s found"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "view") "obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "operation forbidden on released PickleBuffer object")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.field (.var "self") "view")))))) }

def c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = true → ((callCFuncHeap c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn [(CVal.ptr o_obj)] h).exc.isSome = true ∧ callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn [(CVal.ptr o_obj)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "view") "obj") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn [(CVal.ptr o_obj)] h).exc.isSome = true ∧ callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn [(CVal.ptr o_obj)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "view") "obj") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn [(CVal.ptr o_obj)] h = (evalUnOp .addr ((defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "view"))))

theorem c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_thm : c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_spec := by unfold c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_spec c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_fn; c_wp_ext

/-- Mirror of `Modules/_io/iobase.c:508-511` (`iobase_exit`). -/
def c_Modules__io_iobase_c_iobase_exit_L508_fn : CFunc :=
  { name := "iobase_exit"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 508
    lineEnd := 511
    params := ["self", "args"]
    body := (.ret (.call "PyObject_CallMethodNoArgs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_close") "_ascii") "ob_base"))])) }

def c_Modules__io_iobase_c_iobase_exit_L508_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    callCFuncRet c_Modules__io_iobase_c_iobase_exit_L508_fn [a_self, a_args] h = (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_close") "_ascii") "ob_base"))] h).1

theorem c_Modules__io_iobase_c_iobase_exit_L508_thm : c_Modules__io_iobase_c_iobase_exit_L508_spec := by unfold c_Modules__io_iobase_c_iobase_exit_L508_spec c_Modules__io_iobase_c_iobase_exit_L508_fn; c_wp_ext

/-- Mirror of `Modules/_io/iobase.c:689-703` (`iobase_iternext`). -/
def c_Modules__io_iobase_c_iobase_iternext_L689_fn : CFunc :=
  { name := "iobase_iternext"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 689
    lineEnd := 703
    params := ["self"]
    body := (.seq (.callAssign "line" "PyObject_CallMethodNoArgs" [(.var "self"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))]) (.seq (.ifElse (.binop .eq (.var "line") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .le (.call "PyObject_Size" [(.var "line")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "line")])) (.ret (.int 0))) .nop) (.ret (.var "line"))))) }

def c_Modules__io_iobase_c_iobase_iternext_L689_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_iobase_c_iobase_iternext_L689_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .le (defaultCEnv "PyObject_Size" [(defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).1] (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_iobase_c_iobase_iternext_L689_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .le (defaultCEnv "PyObject_Size" [(defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).1] (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_iobase_c_iobase_iternext_L689_fn [a_self] h = (defaultCEnv "PyObject_CallMethodNoArgs" [a_self, (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_readline") "_ascii") "ob_base"))] h).1))

theorem c_Modules__io_iobase_c_iobase_iternext_L689_thm : c_Modules__io_iobase_c_iobase_iternext_L689_spec := by unfold c_Modules__io_iobase_c_iobase_iternext_L689_spec c_Modules__io_iobase_c_iobase_iternext_L689_fn; c_wp_ext

/-- Mirror of `Modules/_localemodule.c:136-186` (`_locale_setlocale_impl`). -/
def c_Modules__localemodule_c__locale_setlocale_impl_L136_fn : CFunc :=
  { name := "_locale_setlocale_impl"
    pyFile := "Modules/_localemodule.c"
    lineStart := 136
    lineEnd := 186
    params := ["module", "category", "locale"]
    body := (.seq (.ifElse (.var "locale") (.seq (.callAssign "result" "setlocale" [(.var "category"), (.var "locale")]) (.seq (.ifElse (.unop .not (.var "result")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.call "get_locale_state" [(.var "module")]) "Error"), (.str "unsupported locale setting")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result_object" "PyUnicode_DecodeLocale" [(.var "result"), (.int 0)]) (.ifElse (.unop .not (.var "result_object")) (.ret (.int 0)) .nop)))) (.seq (.callAssign "result" "setlocale" [(.var "category"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "result")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.call "get_locale_state" [(.var "module")]) "Error"), (.str "locale query failed")])) (.ret (.int 0))) .nop) (.callAssign "result_object" "PyUnicode_DecodeLocale" [(.var "result"), (.int 0)])))) (.ret (.var "result_object"))) }

def c_Modules__localemodule_c__locale_setlocale_impl_L136_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_category : CVal) (a_locale : CVal),
    ((a_locale).truthy = true → ((evalUnOp .not (defaultCEnv "setlocale" [a_category, a_locale] h).1)).truthy = true → ((callCFuncHeap c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h).exc.isSome = true ∧ callCFuncRet c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h = (CVal.int 0))) ∧
    ((a_locale).truthy = true → ((evalUnOp .not (defaultCEnv "setlocale" [a_category, a_locale] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "setlocale" [a_category, a_locale] h).1, (CVal.int 0)] (defaultCEnv "setlocale" [a_category, a_locale] h).2).1)).truthy = true → (callCFuncRet c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h = (CVal.int 0))) ∧
    ((a_locale).truthy = true → ((evalUnOp .not (defaultCEnv "setlocale" [a_category, a_locale] h).1)).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "setlocale" [a_category, a_locale] h).1, (CVal.int 0)] (defaultCEnv "setlocale" [a_category, a_locale] h).2).1)).truthy = false → (callCFuncRet c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "setlocale" [a_category, a_locale] h).1, (CVal.int 0)] (defaultCEnv "setlocale" [a_category, a_locale] h).2).1)) ∧
    ((a_locale).truthy = false → ((evalUnOp .not (defaultCEnv "setlocale" [a_category, (CVal.int 0)] h).1)).truthy = true → ((callCFuncHeap c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h).exc.isSome = true ∧ callCFuncRet c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h = (CVal.int 0))) ∧
    ((a_locale).truthy = false → ((evalUnOp .not (defaultCEnv "setlocale" [a_category, (CVal.int 0)] h).1)).truthy = false → (callCFuncRet c_Modules__localemodule_c__locale_setlocale_impl_L136_fn [a_module, a_category, a_locale] h = (defaultCEnv "PyUnicode_DecodeLocale" [(defaultCEnv "setlocale" [a_category, (CVal.int 0)] h).1, (CVal.int 0)] (defaultCEnv "setlocale" [a_category, (CVal.int 0)] h).2).1))

theorem c_Modules__localemodule_c__locale_setlocale_impl_L136_thm : c_Modules__localemodule_c__locale_setlocale_impl_L136_spec := by unfold c_Modules__localemodule_c__locale_setlocale_impl_L136_spec c_Modules__localemodule_c__locale_setlocale_impl_L136_fn; c_wp_ext

/-- Mirror of `Modules/_localemodule.c:706-712` (`restore_locale`). -/
def c_Modules__localemodule_c_restore_locale_L706_fn : CFunc :=
  { name := "restore_locale"
    pyFile := "Modules/_localemodule.c"
    lineStart := 706
    lineEnd := 712
    params := ["oldloc"]
    body := (.ifElse (.binop .ne (.var "oldloc") (.int 0)) (.seq (.exprStmt (.call "setlocale" [(.int 0), (.var "oldloc")])) (.exprStmt (.call "PyMem_Free" [(.var "oldloc")]))) .nop) }

def c_Modules__localemodule_c_restore_locale_L706_spec : Prop :=
  ∀ (h : CHeap) (a_oldloc : CVal),
    (((evalBinOp .ne a_oldloc (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__localemodule_c_restore_locale_L706_fn [a_oldloc] h).fields = ((defaultCEnv "setlocale" [(CVal.int 0), a_oldloc] h).2).fields ∧ (callCFuncHeap c_Modules__localemodule_c_restore_locale_L706_fn [a_oldloc] h).exc = ((defaultCEnv "setlocale" [(CVal.int 0), a_oldloc] h).2).exc)) ∧
    (((evalBinOp .ne a_oldloc (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__localemodule_c_restore_locale_L706_fn [a_oldloc] h) = h))

theorem c_Modules__localemodule_c_restore_locale_L706_thm : c_Modules__localemodule_c_restore_locale_L706_spec := by unfold c_Modules__localemodule_c_restore_locale_L706_spec c_Modules__localemodule_c_restore_locale_L706_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/module.c:211-220` (`converters_init`). -/
def c_Modules__sqlite_module_c_converters_init_L211_fn : CFunc :=
  { name := "converters_init"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 211
    lineEnd := 220
    params := ["module"]
    body := (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "converters" (.call "PyDict_New" [])) (.seq (.ifElse (.binop .eq (.field (.var "state") "converters") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "PyModule_AddObjectRef" [(.var "module"), (.str "converters"), (.field (.var "state") "converters")]))))) }

def c_Modules__sqlite_module_c_converters_init_L211_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_converters_init_L211_fn [a_module] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_converters_init_L211_fn [a_module] h = (defaultCEnv "PyModule_AddObjectRef" [a_module, (CVal.str "converters"), (fieldVal (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters")] (setFieldVal (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "converters" (defaultCEnv "PyDict_New" [] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1)).1))

theorem c_Modules__sqlite_module_c_converters_init_L211_thm : c_Modules__sqlite_module_c_converters_init_L211_spec := by unfold c_Modules__sqlite_module_c_converters_init_L211_spec c_Modules__sqlite_module_c_converters_init_L211_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/module.c:223-231` (`load_functools_lru_cache`). -/
def c_Modules__sqlite_module_c_load_functools_lru_cache_L223_fn : CFunc :=
  { name := "load_functools_lru_cache"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 223
    lineEnd := 231
    params := ["module"]
    body := (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "lru_cache" (.call "PyImport_ImportModuleAttrString" [(.str "functools"), (.str "lru_cache")])) (.seq (.ifElse (.binop .eq (.field (.var "state") "lru_cache") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Modules__sqlite_module_c_load_functools_lru_cache_L223_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "functools"), (CVal.str "lru_cache")] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "lru_cache" (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "functools"), (CVal.str "lru_cache")] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "lru_cache") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_load_functools_lru_cache_L223_fn [a_module] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (fieldVal (setFieldVal (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "functools"), (CVal.str "lru_cache")] (defaultCEnv "pysqlite_get_state" [a_module] h).2).2 (defaultCEnv "pysqlite_get_state" [a_module] h).1 "lru_cache" (defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "functools"), (CVal.str "lru_cache")] (defaultCEnv "pysqlite_get_state" [a_module] h).2).1) (defaultCEnv "pysqlite_get_state" [a_module] h).1 "lru_cache") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_load_functools_lru_cache_L223_fn [a_module] h = (CVal.int 0)))

theorem c_Modules__sqlite_module_c_load_functools_lru_cache_L223_thm : c_Modules__sqlite_module_c_load_functools_lru_cache_L223_spec := by unfold c_Modules__sqlite_module_c_load_functools_lru_cache_L223_spec c_Modules__sqlite_module_c_load_functools_lru_cache_L223_fn; c_wp_ext

/-- Mirror of `Modules/_sqlite/module.c:548-564` (`get_threadsafety`). -/
def c_Modules__sqlite_module_c_get_threadsafety_L548_fn : CFunc :=
  { name := "get_threadsafety"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 548
    lineEnd := 564
    params := ["state"]
    body := (.seq (.callAssign "mode" "sqlite3_threadsafe" []) (.switch (.var "mode") [(0, (.ret (.int 0))), (1, (.ret (.int 3))), (2, (.ret (.int 1)))] (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "InterfaceError"), (.str "Unable to interpret SQLite threadsafety mode. Got %d, expected 0, 1, or 2"), (.var "mode")])) (.ret (.unop .neg (.int 1)))))) }

def c_Modules__sqlite_module_c_get_threadsafety_L548_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    ((defaultCEnv "sqlite3_threadsafe" [] h).1 = CVal.int 0 → (callCFuncRet c_Modules__sqlite_module_c_get_threadsafety_L548_fn [(CVal.ptr o_state)] h = (CVal.int 0))) ∧
    ((defaultCEnv "sqlite3_threadsafe" [] h).1 = CVal.int 1 → (callCFuncRet c_Modules__sqlite_module_c_get_threadsafety_L548_fn [(CVal.ptr o_state)] h = (CVal.int 3))) ∧
    ((defaultCEnv "sqlite3_threadsafe" [] h).1 = CVal.int 2 → (callCFuncRet c_Modules__sqlite_module_c_get_threadsafety_L548_fn [(CVal.ptr o_state)] h = (CVal.int 1))) ∧
    ((∀ k ∈ [0, 1, 2], (defaultCEnv "sqlite3_threadsafe" [] h).1 ≠ CVal.int k) → ((callCFuncHeap c_Modules__sqlite_module_c_get_threadsafety_L548_fn [(CVal.ptr o_state)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_module_c_get_threadsafety_L548_fn [(CVal.ptr o_state)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Modules__sqlite_module_c_get_threadsafety_L548_thm : c_Modules__sqlite_module_c_get_threadsafety_L548_spec := by unfold c_Modules__sqlite_module_c_get_threadsafety_L548_spec c_Modules__sqlite_module_c_get_threadsafety_L548_fn; c_wp_ext

/-- Mirror of `Modules/_zstd/_zstdmodule.c:438-460` (`_zstd_get_param_bounds_impl`). -/
def c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_fn : CFunc :=
  { name := "_zstd_get_param_bounds_impl"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 438
    lineEnd := 460
    params := ["module", "parameter", "is_compress"]
    body := (.ifElse (.var "is_compress") (.ifElse (.opaque "RecoveryExpr" []) (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.ret (.int 0))) .nop) (.ifElse (.opaque "RecoveryExpr" []) (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.ret (.int 0))) .nop)) }

def c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_parameter : CVal) (a_is_compress : CVal),
    ((a_is_compress).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_fn [a_module, a_parameter, a_is_compress] h = (CVal.int 0))) ∧
    ((a_is_compress).truthy = true → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_fn [a_module, a_parameter, a_is_compress] h) = h)) ∧
    ((a_is_compress).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = true → (callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_fn [a_module, a_parameter, a_is_compress] h = (CVal.int 0))) ∧
    ((a_is_compress).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → ((callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_fn [a_module, a_parameter, a_is_compress] h) = h))

theorem c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_thm : c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_spec c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_fn; c_wp_ext

/-- Mirror of `Objects/bytearrayobject.c:1211-1220` (`bytearray_str`). -/
def c_Objects_bytearrayobject_c_bytearray_str_L1211_fn : CFunc :=
  { name := "bytearray_str"
    pyFile := "Objects/bytearrayobject.c"
    lineStart := 1211
    lineEnd := 1220
    params := ["op"]
    body := (.seq (.ifElse (.field (.call "_Py_GetConfig" []) "bytes_warning") (.ifElse (.call "PyErr_WarnEx" [(.var "PyExc_BytesWarning"), (.str "str() on a bytearray instance"), (.int 1)]) (.ret (.int 0)) .nop) .nop) (.ret (.call "bytearray_repr" [(.var "op")]))) }

def c_Objects_bytearrayobject_c_bytearray_str_L1211_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((fieldVal (defaultCEnv "_Py_GetConfig" [] h).2 (defaultCEnv "_Py_GetConfig" [] h).1 "bytes_warning")).truthy = true → ((defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "str() on a bytearray instance"), (CVal.int 1)] (defaultCEnv "_Py_GetConfig" [] h).2).1).truthy = true → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_str_L1211_fn [a_op] h = (CVal.int 0))) ∧
    (((fieldVal (defaultCEnv "_Py_GetConfig" [] h).2 (defaultCEnv "_Py_GetConfig" [] h).1 "bytes_warning")).truthy = true → ((defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "str() on a bytearray instance"), (CVal.int 1)] (defaultCEnv "_Py_GetConfig" [] h).2).1).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_str_L1211_fn [a_op] h = (defaultCEnv "bytearray_repr" [a_op] (defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "str() on a bytearray instance"), (CVal.int 1)] (defaultCEnv "_Py_GetConfig" [] h).2).2).1)) ∧
    (((fieldVal (defaultCEnv "_Py_GetConfig" [] h).2 (defaultCEnv "_Py_GetConfig" [] h).1 "bytes_warning")).truthy = false → (callCFuncRet c_Objects_bytearrayobject_c_bytearray_str_L1211_fn [a_op] h = (defaultCEnv "bytearray_repr" [a_op] (defaultCEnv "_Py_GetConfig" [] h).2).1))

theorem c_Objects_bytearrayobject_c_bytearray_str_L1211_thm : c_Objects_bytearrayobject_c_bytearray_str_L1211_spec := by unfold c_Objects_bytearrayobject_c_bytearray_str_L1211_spec c_Objects_bytearrayobject_c_bytearray_str_L1211_fn; c_wp_ext

/-- Mirror of `Objects/enumobject.c:90-100` (`check_keyword`). -/
def c_Objects_enumobject_c_check_keyword_L90_fn : CFunc :=
  { name := "check_keyword"
    pyFile := "Objects/enumobject.c"
    lineStart := 90
    lineEnd := 100
    params := ["kwnames", "index", "name"]
    body := (.seq (.assignLocal "kw" (.index (.field (.var "kwnames") "ob_item") (.var "index"))) (.seq (.ifElse (.unop .not (.call "_PyUnicode_EqualToASCIIString" [(.var "kw"), (.var "name")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'%S' is an invalid keyword argument for enumerate()"), (.var "kw")])) (.ret (.int 0))) .nop) (.ret (.int 1)))) }

def c_Objects_enumobject_c_check_keyword_L90_spec : Prop :=
  ∀ (h : CHeap) (o_kwnames : Nat) (i_index : Int) (a_name : CVal),
    (((evalUnOp .not (defaultCEnv "_PyUnicode_EqualToASCIIString" [(indexVal h (h.fields o_kwnames "ob_item") (CVal.int i_index)), a_name] h).1)).truthy = true → ((callCFuncHeap c_Objects_enumobject_c_check_keyword_L90_fn [(CVal.ptr o_kwnames), (CVal.int i_index), a_name] h).exc.isSome = true ∧ callCFuncRet c_Objects_enumobject_c_check_keyword_L90_fn [(CVal.ptr o_kwnames), (CVal.int i_index), a_name] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyUnicode_EqualToASCIIString" [(indexVal h (h.fields o_kwnames "ob_item") (CVal.int i_index)), a_name] h).1)).truthy = false → (callCFuncRet c_Objects_enumobject_c_check_keyword_L90_fn [(CVal.ptr o_kwnames), (CVal.int i_index), a_name] h = (CVal.int 1)))

theorem c_Objects_enumobject_c_check_keyword_L90_thm : c_Objects_enumobject_c_check_keyword_L90_spec := by unfold c_Objects_enumobject_c_check_keyword_L90_spec c_Objects_enumobject_c_check_keyword_L90_fn; c_wp_ext

/-- Mirror of `Parser/tokenizer/helpers.c:119-130` (`_PyTokenizer_error_ret`). -/
def c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn : CFunc :=
  { name := "_PyTokenizer_error_ret"
    pyFile := "Parser/tokenizer/helpers.c"
    lineStart := 119
    lineEnd := 130
    params := ["tok"]
    body := (.seq (.assignField (.var "tok") "decoding_erred" (.int 1)) (.seq (.ifElse (.binop .and (.binop .or (.binop .ne (.field (.var "tok") "fp") (.int 0)) (.binop .ne (.field (.var "tok") "readline") (.int 0))) (.binop .ne (.field (.var "tok") "buf") (.int 0))) (.exprStmt (.call "PyMem_Free" [(.field (.var "tok") "buf")])) .nop) (.seq (.assignField (.var "tok") "buf" (.int 0)) (.seq (.assignField (.var "tok") "start" (.int 0)) (.seq (.assignField (.var "tok") "end" (.int 0)) (.seq (.assignField (.var "tok") "done" (.int 22)) (.ret (.int 0)))))))) }

def c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    (((evalBinOp .and (evalBinOp .or (evalBinOp .ne ((h.setField o_tok "decoding_erred" (CVal.int 1)).fields o_tok "fp") (CVal.int 0)) (evalBinOp .ne ((h.setField o_tok "decoding_erred" (CVal.int 1)).fields o_tok "readline") (CVal.int 0))) (evalBinOp .ne ((h.setField o_tok "decoding_erred" (CVal.int 1)).fields o_tok "buf") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "decoding_erred" = (CVal.int 1) ∧ (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "buf" = (CVal.int 0) ∧ (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "start" = (CVal.int 0) ∧ (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "end" = (CVal.int 0) ∧ callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .or (evalBinOp .ne ((h.setField o_tok "decoding_erred" (CVal.int 1)).fields o_tok "fp") (CVal.int 0)) (evalBinOp .ne ((h.setField o_tok "decoding_erred" (CVal.int 1)).fields o_tok "readline") (CVal.int 0))) (evalBinOp .ne ((h.setField o_tok "decoding_erred" (CVal.int 1)).fields o_tok "buf") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "decoding_erred" = (CVal.int 1) ∧ (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "buf" = (CVal.int 0) ∧ (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "start" = (CVal.int 0) ∧ (callCFuncHeap c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h).fields o_tok "end" = (CVal.int 0) ∧ callCFuncRet c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn [(CVal.ptr o_tok)] h = (CVal.int 0)))

theorem c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_thm : c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_spec := by unfold c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_spec c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_fn; c_wp_ext

/-- Mirror of `Python/_warnings.c:1580-1591` (`_PyErr_WarnUnawaitedAgenMethod`). -/
def c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn : CFunc :=
  { name := "_PyErr_WarnUnawaitedAgenMethod"
    pyFile := "Python/_warnings.c"
    lineStart := 1580
    lineEnd := 1591
    params := ["agen", "method"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .lt (.call "_PyErr_WarnFormat" [(.var "agen"), (.var "PyExc_RuntimeWarning"), (.int 1), (.str "coroutine method %R of %R was never awaited"), (.var "method"), (.field (.var "agen") "ag_qualname")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while finalizing async generator %R"), (.var "agen")])) .nop) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])))) }

def c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_spec : Prop :=
  ∀ (h : CHeap) (o_agen : Nat) (a_method : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyErr_WarnFormat" [(CVal.ptr o_agen), CVal.null, (CVal.int 1), (CVal.str "coroutine method %R of %R was never awaited"), a_method, ((defaultCEnv "PyErr_GetRaisedException" [] h).2.fields o_agen "ag_qualname")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn [(CVal.ptr o_agen), a_method] h).fields = ((defaultCEnv "PyErr_SetRaisedException" [(defaultCEnv "PyErr_GetRaisedException" [] h).1] (defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while finalizing async generator %R"), (CVal.ptr o_agen)] (defaultCEnv "_PyErr_WarnFormat" [(CVal.ptr o_agen), CVal.null, (CVal.int 1), (CVal.str "coroutine method %R of %R was never awaited"), a_method, ((defaultCEnv "PyErr_GetRaisedException" [] h).2.fields o_agen "ag_qualname")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn [(CVal.ptr o_agen), a_method] h).exc = ((defaultCEnv "PyErr_SetRaisedException" [(defaultCEnv "PyErr_GetRaisedException" [] h).1] (defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while finalizing async generator %R"), (CVal.ptr o_agen)] (defaultCEnv "_PyErr_WarnFormat" [(CVal.ptr o_agen), CVal.null, (CVal.int 1), (CVal.str "coroutine method %R of %R was never awaited"), a_method, ((defaultCEnv "PyErr_GetRaisedException" [] h).2.fields o_agen "ag_qualname")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyErr_WarnFormat" [(CVal.ptr o_agen), CVal.null, (CVal.int 1), (CVal.str "coroutine method %R of %R was never awaited"), a_method, ((defaultCEnv "PyErr_GetRaisedException" [] h).2.fields o_agen "ag_qualname")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn [(CVal.ptr o_agen), a_method] h).fields = ((defaultCEnv "PyErr_SetRaisedException" [(defaultCEnv "PyErr_GetRaisedException" [] h).1] (defaultCEnv "_PyErr_WarnFormat" [(CVal.ptr o_agen), CVal.null, (CVal.int 1), (CVal.str "coroutine method %R of %R was never awaited"), a_method, ((defaultCEnv "PyErr_GetRaisedException" [] h).2.fields o_agen "ag_qualname")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn [(CVal.ptr o_agen), a_method] h).exc = ((defaultCEnv "PyErr_SetRaisedException" [(defaultCEnv "PyErr_GetRaisedException" [] h).1] (defaultCEnv "_PyErr_WarnFormat" [(CVal.ptr o_agen), CVal.null, (CVal.int 1), (CVal.str "coroutine method %R of %R was never awaited"), a_method, ((defaultCEnv "PyErr_GetRaisedException" [] h).2.fields o_agen "ag_qualname")] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).2).exc))

theorem c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_thm : c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_spec := by unfold c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_spec c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_fn; c_wp_ext

/-- Mirror of `Python/ast_preprocess.c:82-93` (`before_return`). -/
def c_Python_ast_preprocess_c_before_return_L82_fn : CFunc :=
  { name := "before_return"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 82
    lineEnd := 93
    params := ["state", "node_"]
    body := (.seq (.ifElse (.binop .and (.field (.var "state") "enable_warnings") (.binop .gt (.field (.var "state") "cf_finally_used") (.int 0))) (.seq (.callAssign "ctx" "get_cf_finally_top" [(.var "state")]) (.ifElse (.binop .and (.field (.var "ctx") "in_finally") (.unop .not (.field (.var "ctx") "in_funcdef"))) (.ifElse (.unop .not (.call "control_flow_in_finally_warning" [(.str "return"), (.var "node_"), (.var "state")])) (.ret (.int 0)) .nop) .nop)) .nop) (.ret (.int 1))) }

def c_Python_ast_preprocess_c_before_return_L82_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_node_ : CVal),
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_finally") (evalUnOp .not (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_funcdef")))).truthy = true → ((evalUnOp .not (defaultCEnv "control_flow_in_finally_warning" [(CVal.str "return"), a_node_, (CVal.ptr o_state)] (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2).1)).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_before_return_L82_fn [(CVal.ptr o_state), a_node_] h = (CVal.int 0))) ∧
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_finally") (evalUnOp .not (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_funcdef")))).truthy = true → ((evalUnOp .not (defaultCEnv "control_flow_in_finally_warning" [(CVal.str "return"), a_node_, (CVal.ptr o_state)] (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2).1)).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_before_return_L82_fn [(CVal.ptr o_state), a_node_] h = (CVal.int 1))) ∧
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_finally") (evalUnOp .not (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_funcdef")))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_before_return_L82_fn [(CVal.ptr o_state), a_node_] h = (CVal.int 1))) ∧
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_before_return_L82_fn [(CVal.ptr o_state), a_node_] h = (CVal.int 1)))

theorem c_Python_ast_preprocess_c_before_return_L82_thm : c_Python_ast_preprocess_c_before_return_L82_spec := by unfold c_Python_ast_preprocess_c_before_return_L82_spec c_Python_ast_preprocess_c_before_return_L82_fn; c_wp_ext

/-- Mirror of `Python/ast_preprocess.c:96-107` (`before_loop_exit`). -/
def c_Python_ast_preprocess_c_before_loop_exit_L96_fn : CFunc :=
  { name := "before_loop_exit"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 96
    lineEnd := 107
    params := ["state", "node_", "kw"]
    body := (.seq (.ifElse (.binop .and (.field (.var "state") "enable_warnings") (.binop .gt (.field (.var "state") "cf_finally_used") (.int 0))) (.seq (.callAssign "ctx" "get_cf_finally_top" [(.var "state")]) (.ifElse (.binop .and (.field (.var "ctx") "in_finally") (.unop .not (.field (.var "ctx") "in_loop"))) (.ifElse (.unop .not (.call "control_flow_in_finally_warning" [(.var "kw"), (.var "node_"), (.var "state")])) (.ret (.int 0)) .nop) .nop)) .nop) (.ret (.int 1))) }

def c_Python_ast_preprocess_c_before_loop_exit_L96_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_node_ : CVal) (a_kw : CVal),
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_finally") (evalUnOp .not (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_loop")))).truthy = true → ((evalUnOp .not (defaultCEnv "control_flow_in_finally_warning" [a_kw, a_node_, (CVal.ptr o_state)] (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2).1)).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_before_loop_exit_L96_fn [(CVal.ptr o_state), a_node_, a_kw] h = (CVal.int 0))) ∧
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_finally") (evalUnOp .not (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_loop")))).truthy = true → ((evalUnOp .not (defaultCEnv "control_flow_in_finally_warning" [a_kw, a_node_, (CVal.ptr o_state)] (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2).1)).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_before_loop_exit_L96_fn [(CVal.ptr o_state), a_node_, a_kw] h = (CVal.int 1))) ∧
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_finally") (evalUnOp .not (fieldVal (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).2 (defaultCEnv "get_cf_finally_top" [(CVal.ptr o_state)] h).1 "in_loop")))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_before_loop_exit_L96_fn [(CVal.ptr o_state), a_node_, a_kw] h = (CVal.int 1))) ∧
    (((evalBinOp .and (h.fields o_state "enable_warnings") (evalBinOp .gt (h.fields o_state "cf_finally_used") (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_before_loop_exit_L96_fn [(CVal.ptr o_state), a_node_, a_kw] h = (CVal.int 1)))

theorem c_Python_ast_preprocess_c_before_loop_exit_L96_thm : c_Python_ast_preprocess_c_before_loop_exit_L96_spec := by unfold c_Python_ast_preprocess_c_before_loop_exit_L96_spec c_Python_ast_preprocess_c_before_loop_exit_L96_fn; c_wp_ext

/-- Mirror of `Python/ast_unparse.c:627-645` (`append_fstring_element`). -/
def c_Python_ast_unparse_c_append_fstring_element_L627_fn : CFunc :=
  { name := "append_fstring_element"
    pyFile := "Python/ast_unparse.c"
    lineStart := 627
    lineEnd := 645
    params := ["writer", "e", "is_format_spec"]
    body := (.switch (.field (.var "e") "kind") [(22, (.ret (.call "append_fstring_unicode" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Constant") "value")]))), (20, (.ret (.call "append_joinedstr" [(.var "writer"), (.var "e"), (.var "is_format_spec")]))), (21, (.ret (.call "append_templatestr" [(.var "writer"), (.var "e")]))), (18, (.ret (.call "append_formattedvalue" [(.var "writer"), (.var "e")]))), (19, (.ret (.call "append_interpolation" [(.var "writer"), (.var "e")])))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unknown expression kind inside f-string or t-string")])) (.ret (.unop .neg (.int 1))))) }

def c_Python_ast_unparse_c_append_fstring_element_L627_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_is_format_spec : CVal),
    ((h.fields o_e "kind") = CVal.int 22 → (callCFuncRet c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h = (defaultCEnv "append_fstring_unicode" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Constant") "value")] h).1)) ∧
    ((h.fields o_e "kind") = CVal.int 20 → (callCFuncRet c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h = (defaultCEnv "append_joinedstr" [a_writer, (CVal.ptr o_e), a_is_format_spec] h).1)) ∧
    ((h.fields o_e "kind") = CVal.int 21 → (callCFuncRet c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h = (defaultCEnv "append_templatestr" [a_writer, (CVal.ptr o_e)] h).1)) ∧
    ((h.fields o_e "kind") = CVal.int 18 → (callCFuncRet c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h = (defaultCEnv "append_formattedvalue" [a_writer, (CVal.ptr o_e)] h).1)) ∧
    ((h.fields o_e "kind") = CVal.int 19 → (callCFuncRet c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h = (defaultCEnv "append_interpolation" [a_writer, (CVal.ptr o_e)] h).1)) ∧
    ((∀ k ∈ [22, 20, 21, 18, 19], (h.fields o_e "kind") ≠ CVal.int k) → ((callCFuncHeap c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h).exc.isSome = true ∧ callCFuncRet c_Python_ast_unparse_c_append_fstring_element_L627_fn [a_writer, (CVal.ptr o_e), a_is_format_spec] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_ast_unparse_c_append_fstring_element_L627_thm : c_Python_ast_unparse_c_append_fstring_element_L627_spec := by unfold c_Python_ast_unparse_c_append_fstring_element_L627_spec c_Python_ast_unparse_c_append_fstring_element_L627_fn; c_wp_ext

/-- Mirror of `Objects/templateobject.c:212-219` (`template_repr`). -/
def c_Objects_templateobject_c_template_repr_L212_fn : CFunc :=
  { name := "template_repr"
    pyFile := "Objects/templateobject.c"
    lineStart := 212
    lineEnd := 219
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyUnicode_FromFormat" [(.str "%s(strings=%R, interpolations=%R)"), (.call "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "self")])]), (.field (.var "self") "strings"), (.field (.var "self") "interpolations")]))) }

def c_Objects_templateobject_c_template_repr_L212_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Objects_templateobject_c_template_repr_L212_fn [(CVal.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(strings=%R, interpolations=%R)"), (defaultCEnv "_PyType_Name" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).1, ((defaultCEnv "_PyType_Name" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2.fields o_op "strings"), ((defaultCEnv "_PyType_Name" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2.fields o_op "interpolations")] (defaultCEnv "_PyType_Name" [(defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_op)] h).2).2).1

theorem c_Objects_templateobject_c_template_repr_L212_thm : c_Objects_templateobject_c_template_repr_L212_spec := by unfold c_Objects_templateobject_c_template_repr_L212_spec c_Objects_templateobject_c_template_repr_L212_fn; c_wp_ext

/-- Mirror of `Objects/templateobject.c:407-418` (`_PyTemplate_Build`). -/
def c_Objects_templateobject_c__PyTemplate_Build_L407_fn : CFunc :=
  { name := "_PyTemplate_Build"
    pyFile := "Objects/templateobject.c"
    lineStart := 407
    lineEnd := 418
    params := ["strings", "interpolations"]
    body := (.seq (.callAssign "template" "_PyObject_GC_New" [(.unop .addr (.var "_PyTemplate_Type"))]) (.seq (.ifElse (.binop .eq (.var "template") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "template") "strings" (.call "_Py_NewRef" [(.var "strings")])) (.seq (.assignField (.var "template") "interpolations" (.call "_Py_NewRef" [(.var "interpolations")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "template")])) (.ret (.var "template"))))))) }

def c_Objects_templateobject_c__PyTemplate_Build_L407_spec : Prop :=
  ∀ (h : CHeap) (a_strings : CVal) (a_interpolations : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c__PyTemplate_Build_L407_fn [a_strings, a_interpolations] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_templateobject_c__PyTemplate_Build_L407_fn [a_strings, a_interpolations] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_templateobject_c__PyTemplate_Build_L407_thm : c_Objects_templateobject_c__PyTemplate_Build_L407_spec := by unfold c_Objects_templateobject_c__PyTemplate_Build_L407_spec c_Objects_templateobject_c__PyTemplate_Build_L407_fn; c_wp_ext

/-- Mirror of `Parser/lexer/lexer.c:1580-1588` (`tok_get`). -/
def c_Parser_lexer_lexer_c_tok_get_L1580_fn : CFunc :=
  { name := "tok_get"
    pyFile := "Parser/lexer/lexer.c"
    lineStart := 1580
    lineEnd := 1588
    params := ["tok", "token"]
    body := (.seq (.assignLocal "current_tok" (.unop .addr (.index (.field (.var "tok") "tok_mode_stack") (.field (.var "tok") "tok_mode_stack_index")))) (.ifElse (.binop .eq (.field (.var "current_tok") "kind") (.int 0)) (.ret (.call "tok_get_normal_mode" [(.var "tok"), (.var "current_tok"), (.var "token")])) (.ret (.call "tok_get_fstring_mode" [(.var "tok"), (.var "current_tok"), (.var "token")])))) }

def c_Parser_lexer_lexer_c_tok_get_L1580_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (a_token : CVal),
    (((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_tok "tok_mode_stack") (h.fields o_tok "tok_mode_stack_index"))) "kind") (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_lexer_lexer_c_tok_get_L1580_fn [(CVal.ptr o_tok), a_token] h = (defaultCEnv "tok_get_normal_mode" [(CVal.ptr o_tok), (evalUnOp .addr (indexVal h (h.fields o_tok "tok_mode_stack") (h.fields o_tok "tok_mode_stack_index"))), a_token] h).1)) ∧
    (((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_tok "tok_mode_stack") (h.fields o_tok "tok_mode_stack_index"))) "kind") (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_lexer_lexer_c_tok_get_L1580_fn [(CVal.ptr o_tok), a_token] h = (defaultCEnv "tok_get_fstring_mode" [(CVal.ptr o_tok), (evalUnOp .addr (indexVal h (h.fields o_tok "tok_mode_stack") (h.fields o_tok "tok_mode_stack_index"))), a_token] h).1))

theorem c_Parser_lexer_lexer_c_tok_get_L1580_thm : c_Parser_lexer_lexer_c_tok_get_L1580_spec := by unfold c_Parser_lexer_lexer_c_tok_get_L1580_spec c_Parser_lexer_lexer_c_tok_get_L1580_fn; c_wp_ext

/-- Mirror of `Python/Python-tokenize.c:185-203` (`_get_current_line`). -/
def c_Python_Python_tokenize_c__get_current_line_L185_fn : CFunc :=
  { name := "_get_current_line"
    pyFile := "Python/Python-tokenize.c"
    lineStart := 185
    lineEnd := 203
    params := ["it", "line_start", "size", "line_changed"]
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "it") "tok") "lineno") (.field (.var "it") "last_lineno")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "it") "last_line")])) (.seq (.callAssign "line" "PyUnicode_DecodeUTF8" [(.var "line_start"), (.var "size"), (.str "replace")]) (.seq (.assignField (.var "it") "last_line" (.var "line")) (.assignField (.var "it") "byte_col_offset_diff" (.int 0))))) (.seq (.assignLocal "line" (.field (.var "it") "last_line")) (.exprStmt (.int 0)))) (.ret (.var "line"))) }

def c_Python_Python_tokenize_c__get_current_line_L185_spec : Prop :=
  ∀ (h : CHeap) (o_it : Nat) (a_line_start : CVal) (a_size : CVal) (a_line_changed : CVal),
    (((evalBinOp .ne (fieldVal h (h.fields o_it "tok") "lineno") (h.fields o_it "last_lineno"))).truthy = true → (callCFuncRet c_Python_Python_tokenize_c__get_current_line_L185_fn [(CVal.ptr o_it), a_line_start, a_size, a_line_changed] h = (defaultCEnv "PyUnicode_DecodeUTF8" [a_line_start, a_size, (CVal.str "replace")] (defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_it "last_line")] h).2).1)) ∧
    (((evalBinOp .ne (fieldVal h (h.fields o_it "tok") "lineno") (h.fields o_it "last_lineno"))).truthy = false → (callCFuncRet c_Python_Python_tokenize_c__get_current_line_L185_fn [(CVal.ptr o_it), a_line_start, a_size, a_line_changed] h = (h.fields o_it "last_line")))

theorem c_Python_Python_tokenize_c__get_current_line_L185_thm : c_Python_Python_tokenize_c__get_current_line_L185_spec := by unfold c_Python_Python_tokenize_c__get_current_line_L185_spec c_Python_Python_tokenize_c__get_current_line_L185_fn; c_wp_ext

/-- Mirror of `Python/hashtable.c:82-89` (`_Py_slist_remove`). -/
def c_Python_hashtable_c__Py_slist_remove_L82_fn : CFunc :=
  { name := "_Py_slist_remove"
    pyFile := "Python/hashtable.c"
    lineStart := 82
    lineEnd := 89
    params := ["list", "previous", "item"]
    body := (.ifElse (.binop .ne (.var "previous") (.int 0)) (.assignField (.var "previous") "next" (.field (.var "item") "next")) (.assignField (.var "list") "head" (.field (.var "item") "next"))) }

def c_Python_hashtable_c__Py_slist_remove_L82_spec : Prop :=
  ∀ (h : CHeap) (o_list : Nat) (o_previous : Nat) (o_item : Nat),
    (((evalBinOp .ne (CVal.ptr o_previous) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_hashtable_c__Py_slist_remove_L82_fn [(CVal.ptr o_list), (CVal.ptr o_previous), (CVal.ptr o_item)] h).fields o_previous "next" = (h.fields o_item "next") ∧ (∀ f' : String, f' ≠ "next" → (callCFuncHeap c_Python_hashtable_c__Py_slist_remove_L82_fn [(CVal.ptr o_list), (CVal.ptr o_previous), (CVal.ptr o_item)] h).fields o_previous f' = h.fields o_previous f'))) ∧
    (((evalBinOp .ne (CVal.ptr o_previous) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_hashtable_c__Py_slist_remove_L82_fn [(CVal.ptr o_list), (CVal.ptr o_previous), (CVal.ptr o_item)] h).fields o_list "head" = (h.fields o_item "next") ∧ (∀ f' : String, f' ≠ "head" → (callCFuncHeap c_Python_hashtable_c__Py_slist_remove_L82_fn [(CVal.ptr o_list), (CVal.ptr o_previous), (CVal.ptr o_item)] h).fields o_list f' = h.fields o_list f')))

theorem c_Python_hashtable_c__Py_slist_remove_L82_thm : c_Python_hashtable_c__Py_slist_remove_L82_spec := by unfold c_Python_hashtable_c__Py_slist_remove_L82_spec c_Python_hashtable_c__Py_slist_remove_L82_fn; c_wp_ext

/-- Mirror of `Python/hashtable.c:379-388` (`_Py_hashtable_destroy_entry`). -/
def c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn : CFunc :=
  { name := "_Py_hashtable_destroy_entry"
    pyFile := "Python/hashtable.c"
    lineStart := 379
    lineEnd := 388
    params := ["ht", "entry"]
    body := (.seq (.ifElse (.field (.var "ht") "key_destroy_func") (.exprStmt (.call "key_destroy_func" [(.field (.var "entry") "key")])) .nop) (.seq (.ifElse (.field (.var "ht") "value_destroy_func") (.exprStmt (.call "value_destroy_func" [(.field (.var "entry") "value")])) .nop) (.exprStmt (.call "free" [(.var "entry")])))) }

def c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_spec : Prop :=
  ∀ (h : CHeap) (o_ht : Nat) (o_entry : Nat),
    (((h.fields o_ht "key_destroy_func")).truthy = true → (((defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2.fields o_ht "value_destroy_func")).truthy = true → ((callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h).fields = ((defaultCEnv "value_destroy_func" [((defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2.fields o_entry "value")] (defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2).2).fields ∧ (callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h).exc = ((defaultCEnv "value_destroy_func" [((defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2.fields o_entry "value")] (defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2).2).exc)) ∧
    (((h.fields o_ht "key_destroy_func")).truthy = true → (((defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2.fields o_ht "value_destroy_func")).truthy = false → ((callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h).fields = ((defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2).fields ∧ (callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h).exc = ((defaultCEnv "key_destroy_func" [(h.fields o_entry "key")] h).2).exc)) ∧
    (((h.fields o_ht "key_destroy_func")).truthy = false → ((h.fields o_ht "value_destroy_func")).truthy = true → ((callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h).fields = ((defaultCEnv "value_destroy_func" [(h.fields o_entry "value")] h).2).fields ∧ (callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h).exc = ((defaultCEnv "value_destroy_func" [(h.fields o_entry "value")] h).2).exc)) ∧
    (((h.fields o_ht "key_destroy_func")).truthy = false → ((h.fields o_ht "value_destroy_func")).truthy = false → ((callCFuncHeap c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn [(CVal.ptr o_ht), (CVal.ptr o_entry)] h) = h))

theorem c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_thm : c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_spec := by unfold c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_spec c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_fn; c_wp_ext

/-- Mirror of `Python/instruction_sequence.c:116-131` (`_PyInstructionSequence_Addop`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_fn : CFunc :=
  { name := "_PyInstructionSequence_Addop"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 116
    lineEnd := 131
    params := ["seq", "opcode", "oparg", "loc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "opcode")) (.binop .le (.var "opcode") (.int 511)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .and (.binop .ge (.var "opcode") (.int 0)) (.binop .le (.var "opcode") (.int 254))) (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 261)) (.binop .eq (.var "opcode") (.int 266))) (.binop .eq (.var "opcode") (.int 256))) (.binop .eq (.var "opcode") (.int 257))) (.binop .eq (.var "opcode") (.int 260))) (.binop .eq (.var "opcode") (.int 258))) (.binop .eq (.var "opcode") (.int 259))) (.binop .eq (.var "opcode") (.int 264))) (.binop .eq (.var "opcode") (.int 263))) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 262))) (.int 0)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 1)) (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 264)) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 263))))) (.binop .eq (.var "oparg") (.int 0)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "oparg")) (.binop .lt (.var "oparg") (.binop .shl (.int 1) (.int 30))))])) (.seq (.callAssign "idx" "instr_sequence_next_inst" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "idx") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "ci" (.unop .addr (.index (.field (.var "seq") "s_instrs") (.var "idx")))) (.seq (.assignField (.var "ci") "i_opcode" (.var "opcode")) (.seq (.assignField (.var "ci") "i_oparg" (.var "oparg")) (.seq (.assignField (.var "ci") "i_loc" (.var "loc")) (.ret (.int 0)))))))))))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat) (i_opcode : Int) (a_oparg : CVal) (a_loc : CVal),
    (((evalBinOp .eq (defaultCEnv "instr_sequence_next_inst" [(CVal.ptr o_seq)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_fn [(CVal.ptr o_seq), (CVal.int i_opcode), a_oparg, a_loc] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "instr_sequence_next_inst" [(CVal.ptr o_seq)] h).1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_fn [(CVal.ptr o_seq), (CVal.int i_opcode), a_oparg, a_loc] h = (CVal.int 0)))

theorem c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_thm : c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_spec c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_fn; c_wp_ext

/-- Mirror of `Python/pathconfig.c:288-296` (`_Py_GetStdlibDir`). -/
def c_Python_pathconfig_c__Py_GetStdlibDir_L288_fn : CFunc :=
  { name := "_Py_GetStdlibDir"
    pyFile := "Python/pathconfig.c"
    lineStart := 288
    lineEnd := 296
    params := []
    body := (.seq (.assignLocal "stdlib_dir" (.field (.var "_Py_path_config") "stdlib_dir")) (.seq (.ifElse (.binop .and (.binop .ne (.var "stdlib_dir") (.int 0)) (.binop .ne (.index (.var "stdlib_dir") (.int 0)) (.int 0))) (.ret (.var "stdlib_dir")) .nop) (.ret (.int 0)))) }

def c_Python_pathconfig_c__Py_GetStdlibDir_L288_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .and (evalBinOp .ne (fieldVal h CVal.null "stdlib_dir") (CVal.int 0)) (evalBinOp .ne (indexVal h (fieldVal h CVal.null "stdlib_dir") (CVal.int 0)) (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_pathconfig_c__Py_GetStdlibDir_L288_fn [] h = (fieldVal h CVal.null "stdlib_dir"))) ∧
    (((evalBinOp .and (evalBinOp .ne (fieldVal h CVal.null "stdlib_dir") (CVal.int 0)) (evalBinOp .ne (indexVal h (fieldVal h CVal.null "stdlib_dir") (CVal.int 0)) (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_pathconfig_c__Py_GetStdlibDir_L288_fn [] h = (CVal.int 0)))

theorem c_Python_pathconfig_c__Py_GetStdlibDir_L288_thm : c_Python_pathconfig_c__Py_GetStdlibDir_L288_spec := by unfold c_Python_pathconfig_c__Py_GetStdlibDir_L288_spec c_Python_pathconfig_c__Py_GetStdlibDir_L288_fn; c_wp_ext

/-- Mirror of `Python/slots.c:21-30` (`kind_name`). -/
def c_Python_slots_c_kind_name_L21_fn : CFunc :=
  { name := "kind_name"
    pyFile := "Python/slots.c"
    lineStart := 21
    lineEnd := 30
    params := ["kind"]
    body := (.seq (.switch (.var "kind") [(0, (.ret (.str "type"))), (1, (.ret (.str "module"))), (2, (.ret (.str "compat"))), (3, (.ret (.str "generic slot")))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_slots_c_kind_name_L21_spec : Prop :=
  ∀ (h : CHeap) (i_kind : Int),
    (i_kind = 0 → (callCFuncRet c_Python_slots_c_kind_name_L21_fn [(CVal.int i_kind)] h = (CVal.str "type"))) ∧
    (i_kind = 1 → (callCFuncRet c_Python_slots_c_kind_name_L21_fn [(CVal.int i_kind)] h = (CVal.str "module"))) ∧
    (i_kind = 2 → (callCFuncRet c_Python_slots_c_kind_name_L21_fn [(CVal.int i_kind)] h = (CVal.str "compat"))) ∧
    (i_kind = 3 → (callCFuncRet c_Python_slots_c_kind_name_L21_fn [(CVal.int i_kind)] h = (CVal.str "generic slot"))) ∧
    ((i_kind == 0) = false → (i_kind == 1) = false → (i_kind == 2) = false → (i_kind == 3) = false → ((callCFuncHeap c_Python_slots_c_kind_name_L21_fn [(CVal.int i_kind)] h) = h))

theorem c_Python_slots_c_kind_name_L21_thm : c_Python_slots_c_kind_name_L21_spec := by unfold c_Python_slots_c_kind_name_L21_spec c_Python_slots_c_kind_name_L21_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Parser-action-helpers-c-PyPegen-star-etc-L471"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_star_etc"]
    statement := "_PyPegen_star_etc satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:471-481"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_star_etc_L471_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_star_etc_L471_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-function-def-decorators-L739"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_function_def_decorators"]
    statement := "_PyPegen_function_def_decorators satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/action_helpers.c:739-763"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_function_def_decorators_L739_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-class-def-decorators-L767"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_class_def_decorators"]
    statement := "_PyPegen_class_def_decorators satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/action_helpers.c:767-777"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_class_def_decorators_L767_thm },
  { id := "c-wp-Objects-picklebufobject-c-picklebuf-getbuf-L123"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["picklebuf_getbuf"]
    statement := "picklebuf_getbuf satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/picklebufobject.c:123-132"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_picklebuf_getbuf_L123_spec
    thm := some ``c_Objects_picklebufobject_c_picklebuf_getbuf_L123_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-SetPointer-L149"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_SetPointer"]
    statement := "PyCapsule_SetPointer satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/capsule.c:149-163"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_SetPointer_L149_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_SetPointer_L149_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-SetName-L167"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_SetName"]
    statement := "PyCapsule_SetName satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:167-176"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_SetName_L167_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_SetName_L167_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-SetDestructor-L180"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_SetDestructor"]
    statement := "PyCapsule_SetDestructor satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:180-189"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_SetDestructor_L180_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_SetDestructor_L180_thm },
  { id := "c-wp-Objects-capsule-c-PyCapsule-SetContext-L193"
    pyFile := "Objects/capsule.c"
    pyFns := ["PyCapsule_SetContext"]
    statement := "PyCapsule_SetContext satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/capsule.c:193-202"
    status := .proven
    prop := ``c_Objects_capsule_c_PyCapsule_SetContext_L193_spec
    thm := some ``c_Objects_capsule_c_PyCapsule_SetContext_L193_thm },
  { id := "c-wp-Objects-classobject-c-method-get-doc-L143"
    pyFile := "Objects/classobject.c"
    pyFns := ["method_get_doc"]
    statement := "method_get_doc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/classobject.c:143-147"
    status := .proven
    prop := ``c_Objects_classobject_c_method_get_doc_L143_spec
    thm := some ``c_Objects_classobject_c_method_get_doc_L143_thm },
  { id := "c-wp-Objects-classobject-c-instancemethod-get-doc-L376"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_get_doc"]
    statement := "instancemethod_get_doc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/classobject.c:376-380"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_get_doc_L376_spec
    thm := some ``c_Objects_classobject_c_instancemethod_get_doc_L376_thm },
  { id := "c-wp-Objects-picklebufobject-c-PyPickleBuffer-GetBuffer-L36"
    pyFile := "Objects/picklebufobject.c"
    pyFns := ["PyPickleBuffer_GetBuffer"]
    statement := "PyPickleBuffer_GetBuffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/picklebufobject.c:36-52"
    status := .proven
    prop := ``c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_spec
    thm := some ``c_Objects_picklebufobject_c_PyPickleBuffer_GetBuffer_L36_thm },
  { id := "c-wp-Modules-io-iobase-c-iobase-exit-L508"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["iobase_exit"]
    statement := "iobase_exit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/iobase.c:508-511"
    status := .proven
    prop := ``c_Modules__io_iobase_c_iobase_exit_L508_spec
    thm := some ``c_Modules__io_iobase_c_iobase_exit_L508_thm },
  { id := "c-wp-Modules-io-iobase-c-iobase-iternext-L689"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["iobase_iternext"]
    statement := "iobase_iternext satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/iobase.c:689-703"
    status := .proven
    prop := ``c_Modules__io_iobase_c_iobase_iternext_L689_spec
    thm := some ``c_Modules__io_iobase_c_iobase_iternext_L689_thm },
  { id := "c-wp-Modules-localemodule-c-locale-setlocale-impl-L136"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["_locale_setlocale_impl"]
    statement := "_locale_setlocale_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_localemodule.c:136-186"
    status := .proven
    prop := ``c_Modules__localemodule_c__locale_setlocale_impl_L136_spec
    thm := some ``c_Modules__localemodule_c__locale_setlocale_impl_L136_thm },
  { id := "c-wp-Modules-localemodule-c-restore-locale-L706"
    pyFile := "Modules/_localemodule.c"
    pyFns := ["restore_locale"]
    statement := "restore_locale satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_localemodule.c:706-712"
    status := .proven
    prop := ``c_Modules__localemodule_c_restore_locale_L706_spec
    thm := some ``c_Modules__localemodule_c_restore_locale_L706_thm },
  { id := "c-wp-Modules-sqlite-module-c-converters-init-L211"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["converters_init"]
    statement := "converters_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/module.c:211-220"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_converters_init_L211_spec
    thm := some ``c_Modules__sqlite_module_c_converters_init_L211_thm },
  { id := "c-wp-Modules-sqlite-module-c-load-functools-lru-cache-L223"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["load_functools_lru_cache"]
    statement := "load_functools_lru_cache satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/module.c:223-231"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_load_functools_lru_cache_L223_spec
    thm := some ``c_Modules__sqlite_module_c_load_functools_lru_cache_L223_thm },
  { id := "c-wp-Modules-sqlite-module-c-get-threadsafety-L548"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["get_threadsafety"]
    statement := "get_threadsafety satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/module.c:548-564"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_get_threadsafety_L548_spec
    thm := some ``c_Modules__sqlite_module_c_get_threadsafety_L548_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-get-param-bounds-impl-L438"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_get_param_bounds_impl"]
    statement := "_zstd_get_param_bounds_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:438-460"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_get_param_bounds_impl_L438_thm },
  { id := "c-wp-Objects-bytearrayobject-c-bytearray-str-L1211"
    pyFile := "Objects/bytearrayobject.c"
    pyFns := ["bytearray_str"]
    statement := "bytearray_str satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/bytearrayobject.c:1211-1220"
    status := .proven
    prop := ``c_Objects_bytearrayobject_c_bytearray_str_L1211_spec
    thm := some ``c_Objects_bytearrayobject_c_bytearray_str_L1211_thm },
  { id := "c-wp-Objects-enumobject-c-check-keyword-L90"
    pyFile := "Objects/enumobject.c"
    pyFns := ["check_keyword"]
    statement := "check_keyword satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/enumobject.c:90-100"
    status := .proven
    prop := ``c_Objects_enumobject_c_check_keyword_L90_spec
    thm := some ``c_Objects_enumobject_c_check_keyword_L90_thm },
  { id := "c-wp-Parser-tokenizer-helpers-c-PyTokenizer-error-ret-L119"
    pyFile := "Parser/tokenizer/helpers.c"
    pyFns := ["_PyTokenizer_error_ret"]
    statement := "_PyTokenizer_error_ret satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/tokenizer/helpers.c:119-130"
    status := .proven
    prop := ``c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_spec
    thm := some ``c_Parser_tokenizer_helpers_c__PyTokenizer_error_ret_L119_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnUnawaitedAgenMethod-L1580"
    pyFile := "Python/_warnings.c"
    pyFns := ["_PyErr_WarnUnawaitedAgenMethod"]
    statement := "_PyErr_WarnUnawaitedAgenMethod satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/_warnings.c:1580-1591"
    status := .proven
    prop := ``c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_spec
    thm := some ``c_Python__warnings_c__PyErr_WarnUnawaitedAgenMethod_L1580_thm },
  { id := "c-wp-Python-ast-preprocess-c-before-return-L82"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["before_return"]
    statement := "before_return satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_preprocess.c:82-93"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_before_return_L82_spec
    thm := some ``c_Python_ast_preprocess_c_before_return_L82_thm },
  { id := "c-wp-Python-ast-preprocess-c-before-loop-exit-L96"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["before_loop_exit"]
    statement := "before_loop_exit satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_preprocess.c:96-107"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_before_loop_exit_L96_spec
    thm := some ``c_Python_ast_preprocess_c_before_loop_exit_L96_thm },
  { id := "c-wp-Python-ast-unparse-c-append-fstring-element-L627"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_fstring_element"]
    statement := "append_fstring_element satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/ast_unparse.c:627-645"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_fstring_element_L627_spec
    thm := some ``c_Python_ast_unparse_c_append_fstring_element_L627_thm },
  { id := "c-wp-Objects-templateobject-c-template-repr-L212"
    pyFile := "Objects/templateobject.c"
    pyFns := ["template_repr"]
    statement := "template_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/templateobject.c:212-219"
    status := .proven
    prop := ``c_Objects_templateobject_c_template_repr_L212_spec
    thm := some ``c_Objects_templateobject_c_template_repr_L212_thm },
  { id := "c-wp-Objects-templateobject-c-PyTemplate-Build-L407"
    pyFile := "Objects/templateobject.c"
    pyFns := ["_PyTemplate_Build"]
    statement := "_PyTemplate_Build satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/templateobject.c:407-418"
    status := .proven
    prop := ``c_Objects_templateobject_c__PyTemplate_Build_L407_spec
    thm := some ``c_Objects_templateobject_c__PyTemplate_Build_L407_thm },
  { id := "c-wp-Parser-lexer-lexer-c-tok-get-L1580"
    pyFile := "Parser/lexer/lexer.c"
    pyFns := ["tok_get"]
    statement := "tok_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/lexer/lexer.c:1580-1588"
    status := .proven
    prop := ``c_Parser_lexer_lexer_c_tok_get_L1580_spec
    thm := some ``c_Parser_lexer_lexer_c_tok_get_L1580_thm },
  { id := "c-wp-Python-Python-tokenize-c-get-current-line-L185"
    pyFile := "Python/Python-tokenize.c"
    pyFns := ["_get_current_line"]
    statement := "_get_current_line satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/Python-tokenize.c:185-203"
    status := .proven
    prop := ``c_Python_Python_tokenize_c__get_current_line_L185_spec
    thm := some ``c_Python_Python_tokenize_c__get_current_line_L185_thm },
  { id := "c-wp-Python-hashtable-c-Py-slist-remove-L82"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_slist_remove"]
    statement := "_Py_slist_remove satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/hashtable.c:82-89"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_slist_remove_L82_spec
    thm := some ``c_Python_hashtable_c__Py_slist_remove_L82_thm },
  { id := "c-wp-Python-hashtable-c-Py-hashtable-destroy-entry-L379"
    pyFile := "Python/hashtable.c"
    pyFns := ["_Py_hashtable_destroy_entry"]
    statement := "_Py_hashtable_destroy_entry satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/hashtable.c:379-388"
    status := .proven
    prop := ``c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_spec
    thm := some ``c_Python_hashtable_c__Py_hashtable_destroy_entry_L379_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-Addop-L116"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_Addop"]
    statement := "_PyInstructionSequence_Addop satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instruction_sequence.c:116-131"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_Addop_L116_thm },
  { id := "c-wp-Python-pathconfig-c-Py-GetStdlibDir-L288"
    pyFile := "Python/pathconfig.c"
    pyFns := ["_Py_GetStdlibDir"]
    statement := "_Py_GetStdlibDir satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pathconfig.c:288-296"
    status := .proven
    prop := ``c_Python_pathconfig_c__Py_GetStdlibDir_L288_spec
    thm := some ``c_Python_pathconfig_c__Py_GetStdlibDir_L288_thm },
  { id := "c-wp-Python-slots-c-kind-name-L21"
    pyFile := "Python/slots.c"
    pyFns := ["kind_name"]
    statement := "kind_name satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/slots.c:21-30"
    status := .proven
    prop := ``c_Python_slots_c_kind_name_L21_spec
    thm := some ``c_Python_slots_c_kind_name_L21_thm }
]

end PyLean.CWP.CWave22d
