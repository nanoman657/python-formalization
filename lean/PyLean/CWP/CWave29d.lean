import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_elementtree.c:924-973` (`deepcopy`). -/
def c_Modules__elementtree_c_deepcopy_L924_fn (fuel : Nat) : CFunc :=
  { name := "deepcopy"
    pyFile := "Modules/_elementtree.c"
    lineStart := 924
    lineEnd := 973
    params := ["st", "object", "memo"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "object") (.unop .addr (.opaque "Py_None" []))) (.call "__cwp_Py_IS_TYPE" [(.var "object"), (.unop .addr (.var "PyUnicode_Type"))])) (.ret (.call "__cwp_Py_NewRef" [(.var "object")])) .nop) (.seq (.ifElse (.call "_PyObject_IsUniquelyReferenced" [(.var "object")]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "object"), (.unop .addr (.var "PyDict_Type"))]) (.seq (.assignLocal "pos" (.int 0)) (.seq (.assignLocal "simple" (.int 1)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "object"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.ifElse (.binop .or (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "key"), (.unop .addr (.var "PyUnicode_Type"))])) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyUnicode_Type"))]))) (.assignLocal "simple" (.int 0)) .nop)) (.ifElse (.var "simple") (.ret (.call "PyDict_Copy" [(.var "object")])) .nop)))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "object"), (.field (.var "st") "Element_Type")]) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "object")])) (.seq (.callAssign "res" "_elementtree_Element___deepcopy___impl" [(.var "object"), (.var "memo")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "object")])) (.ret (.var "res"))))) .nop)) .nop) (.seq (.ifElse (.unop .not (.field (.var "st") "deepcopy_obj")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "deepcopy helper not found")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "object")])) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "object"), (.var "memo")])) (.seq (.callAssign "res" "PyObject_Vectorcall" [(.field (.var "st") "deepcopy_obj"), (.var "args"), (.int 2), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "object")])) (.ret (.var "res"))))))))) }

def c_Modules__elementtree_c_deepcopy_L924_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_st : Nat) (o_object : Nat) (a_memo : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_object) (evalUnOp .addr (CVal.opaque "Py_None" []))) s_1.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_deepcopy_L924_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_object), a_memo] h = (CVal.ptr o_object)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyObject_IsUniquelyReferenced" [(CVal.ptr o_object)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_Next" [(CVal.ptr o_object), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyDict_Copy" [(CVal.ptr o_object)] s_4.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_object) (evalUnOp .addr (CVal.opaque "Py_None" []))) s_1.1)).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → (s_4.1).truthy = false → ((CVal.int 1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_deepcopy_L924_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_object), a_memo] h = s_5.1)))

theorem c_Modules__elementtree_c_deepcopy_L924_thm : c_Modules__elementtree_c_deepcopy_L924_spec := by unfold c_Modules__elementtree_c_deepcopy_L924_spec c_Modules__elementtree_c_deepcopy_L924_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1014-1046` (`_elementtree_Element___getstate___impl`). -/
def c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_Element___getstate___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1014
    lineEnd := 1046
    params := ["self"]
    body := (.seq (.callAssign "children" "PyList_New" [(.ite (.field (.var "self") "extra") (.field (.field (.var "self") "extra") "length") (.int 0))]) (.seq (.ifElse (.unop .not (.var "children")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.var "children")])) (.seq (.seq (.callAssign "child" "__cwp_Py_NewRef" [(.index (.field (.field (.var "self") "extra") "children") (.var "i"))]) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "children"), (.var "i"), (.var "child")]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.field (.var "self") "extra") (.field (.field (.var "self") "extra") "attrib")) (.callAssign "attrib" "__cwp_Py_NewRef" [(.field (.field (.var "self") "extra") "attrib")]) (.seq (.callAssign "attrib" "PyDict_New" []) (.ifElse (.unop .not (.var "attrib")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "children")])) (.ret (.int 0))) .nop))) (.ret (.call "Py_BuildValue" [(.str "{sOsNsNsOsO}"), (.str "tag"), (.field (.var "self") "tag"), (.str "_children"), (.var "children"), (.str "attrib"), (.var "attrib")])))))) }

def c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyList_New" [(if ((h.fields o_self "extra")).truthy then ((fieldVal h (h.fields o_self "extra") "length"), h) else ((CVal.int 0), h)).1] (if ((h.fields o_self "extra")).truthy then ((fieldVal h (h.fields o_self "extra") "length"), h) else ((CVal.int 0), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(if ((h.fields o_self "extra")).truthy then ((fieldVal h (h.fields o_self "extra") "length"), h) else ((CVal.int 0), h)).1] (if ((h.fields o_self "extra")).truthy then ((fieldVal h (h.fields o_self "extra") "length"), h) else ((CVal.int 0), h)).2; let s_2 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → ((evalBinOp .and (s_2.2.fields o_self "extra") (fieldVal s_2.2 (s_2.2.fields o_self "extra") "attrib"))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_thm : c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_spec := by unfold c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_spec c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1049-1133` (`element_setstate_from_attributes`). -/
def c_Modules__elementtree_c_element_setstate_from_attributes_L1049_fn (fuel : Nat) : CFunc :=
  { name := "element_setstate_from_attributes"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1049
    lineEnd := 1133
    params := ["st", "self", "tag", "attrib", "text", "tail", "children"]
    body := (.seq (.assignLocal "oldextra" (.int 0)) (.seq (.ifElse (.unop .not (.var "tag")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "tag may not be NULL")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "tag")), (.call "__cwp_Py_NewRef" [(.var "tag")])])) (.seq (.assignLocal "text" (.ite (.var "text") (.binop .bor (.binop .band (.var "text") (.unop .bnot (.int 1))) (.call "__cwp_Py_IS_TYPE" [(.var "text"), (.unop .addr (.var "PyList_Type"))])) (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.binop .band (.var "text") (.unop .bnot (.int 1)))])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self") "text")), (.var "text")])) (.seq (.assignLocal "tail" (.ite (.var "tail") (.binop .bor (.binop .band (.var "tail") (.unop .bnot (.int 1))) (.call "__cwp_Py_IS_TYPE" [(.var "tail"), (.unop .addr (.var "PyList_Type"))])) (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.binop .band (.var "tail") (.unop .bnot (.int 1)))])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self") "tail")), (.var "tail")])) (.seq (.ifElse (.binop .and (.unop .not (.var "children")) (.unop .not (.var "attrib"))) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.ifElse (.var "children") (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "children")]), (.binop .shl (.int 1) (.int 25))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "'_children' is not a list")])) (.ret (.int 0))) .nop) (.seq (.callAssign "nchildren" "__cwp_PyList_GET_SIZE" [(.var "children")]) (.seq (.assignLocal "oldextra" (.field (.var "self") "extra")) (.seq (.assignField (.var "self") "extra" (.int 0)) (.seq (.ifElse (.call "element_resize" [(.var "self"), (.var "nchildren")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.unop .not (.field (.var "self") "extra")) (.unop .not (.field (.field (.var "self") "extra") "length")))])) (.seq (.exprStmt (.call "clear_extra" [(.var "self")])) (.seq (.assignField (.var "self") "extra" (.var "oldextra")) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "self") "extra")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.field (.var "self") "extra") "allocated") (.var "nchildren"))])) (.seq (.ifElse (.var "oldextra") (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "self") "extra") "attrib") (.int 0))])) (.seq (.assignField (.field (.var "self") "extra") "attrib" (.field (.var "oldextra") "attrib")) (.assignField (.var "oldextra") "attrib" (.int 0)))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nchildren")) (.seq (.seq (.callAssign "child" "__cwp_PyList_GET_ITEM" [(.var "children"), (.var "i")]) (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "child"), (.field (.var "st") "Element_Type")])) (.seq (.exprStmt (.call "raise_type_error" [(.var "child")])) (.seq (.assignField (.field (.var "self") "extra") "length" (.var "i")) (.seq (.exprStmt (.call "dealloc_extra" [(.var "oldextra")])) (.ret (.int 0))))) .nop) (.assignIndex (.field (.field (.var "self") "extra") "children") (.var "i") (.call "__cwp_Py_NewRef" [(.var "child")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.field (.var "self") "extra") "length"))])) (.assignField (.field (.var "self") "extra") "length" (.var "nchildren")))))))))))) (.ifElse (.call "element_resize" [(.var "self"), (.int 0)]) (.ret (.int 0)) .nop)) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.field (.var "self") "extra") "attrib")), (.call "__cwp_Py_XNewRef" [(.var "attrib")])])) (.seq (.exprStmt (.call "dealloc_extra" [(.var "oldextra")])) (.ret (.call "__cwp_Py_None" []))))))))))))))) }

def c_Modules__elementtree_c_element_setstate_from_attributes_L1049_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_st : Nat) (o_self : Nat) (o_tag : Nat) (a_attrib : CVal) (o_text : Nat) (o_tail : Nat) (o_children : Nat),
    (((evalUnOp .not (CVal.ptr o_tag))).truthy = false → ((evalBinOp .and (evalUnOp .not (CVal.ptr o_children)) (evalUnOp .not a_attrib))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_element_setstate_from_attributes_L1049_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_tag), a_attrib, (CVal.ptr o_text), (CVal.ptr o_tail), (CVal.ptr o_children)] h = (CVal.opaque "Py_None" []))) ∧
    (((evalUnOp .not (CVal.ptr o_tag))).truthy = true → ((callCFuncHeap (c_Modules__elementtree_c_element_setstate_from_attributes_L1049_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_tag), a_attrib, (CVal.ptr o_text), (CVal.ptr o_tail), (CVal.ptr o_children)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__elementtree_c_element_setstate_from_attributes_L1049_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_tag), a_attrib, (CVal.ptr o_text), (CVal.ptr o_tail), (CVal.ptr o_children)] h = (CVal.int 0)))

theorem c_Modules__elementtree_c_element_setstate_from_attributes_L1049_thm : c_Modules__elementtree_c_element_setstate_from_attributes_L1049_spec := by unfold c_Modules__elementtree_c_element_setstate_from_attributes_L1049_spec c_Modules__elementtree_c_element_setstate_from_attributes_L1049_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1192-1244` (`checkpath`). -/
def c_Modules__elementtree_c_checkpath_L1192_fn (fuel : Nat) : CFunc :=
  { name := "checkpath"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1192
    lineEnd := 1244
    params := ["tag"]
    body := (.seq (.assignLocal "check" (.int 1)) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "tag")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "len" "__cwp_PyUnicode_GET_LENGTH" [(.var "tag")]) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "tag")]) (.seq (.assignLocal "kind" (.field (.field (.var "tag") "state") "kind")) (.seq (.ifElse (.binop .and (.binop .and (.binop .ge (.var "len") (.int 3)) (.binop .eq (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 0)]) (.int 123))) (.binop .or (.binop .eq (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 1)]) (.int 125)) (.binop .and (.binop .eq (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 1)]) (.int 42)) (.binop .eq (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 2)]) (.int 125))))) (.ret (.int 1)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.binop .eq (.var "ch") (.int 123)) (.assignLocal "check" (.int 0)) (.ifElse (.binop .eq (.var "ch") (.int 125)) (.assignLocal "check" (.int 1)) (.ifElse (.binop .and (.var "check") (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "ch") (.int 47)) (.binop .eq (.var "ch") (.int 42))) (.binop .eq (.var "ch") (.int 91))) (.binop .eq (.var "ch") (.int 64))) (.binop .eq (.var "ch") (.int 46)))) (.ret (.int 1)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "tag")]), (.binop .shl (.int 1) (.int 27))]) (.seq (.callAssign "p" "__cwp_PyBytes_AS_STRING" [(.var "tag")]) (.seq (.callAssign "len" "__cwp_PyBytes_GET_SIZE" [(.var "tag")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .ge (.var "len") (.int 3)) (.binop .eq (.index (.var "p") (.int 0)) (.int 123))) (.binop .or (.binop .eq (.index (.var "p") (.int 1)) (.int 125)) (.binop .and (.binop .eq (.index (.var "p") (.int 1)) (.int 42)) (.binop .eq (.index (.var "p") (.int 2)) (.int 125))))) (.ret (.int 1)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.ifElse (.binop .eq (.index (.var "p") (.var "i")) (.int 123)) (.assignLocal "check" (.int 0)) (.ifElse (.binop .eq (.index (.var "p") (.var "i")) (.int 125)) (.assignLocal "check" (.int 1)) (.ifElse (.binop .and (.var "check") (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.index (.var "p") (.var "i")) (.int 47)) (.binop .eq (.index (.var "p") (.var "i")) (.int 42))) (.binop .eq (.index (.var "p") (.var "i")) (.int 91))) (.binop .eq (.index (.var "p") (.var "i")) (.int 64))) (.binop .eq (.index (.var "p") (.var "i")) (.int 46)))) (.ret (.int 1)) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))))) .nop) (.ret (.int 1))))) }

def c_Modules__elementtree_c_checkpath_L1192_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tag : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_tag "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_tag)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_2.2 (s_2.2.fields o_tag "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyUnicode_READ" [(fieldVal s_2.2 (s_2.2.fields o_tag "state") "kind"), s_2.1, (CVal.int 1)] s_3.2; let s_5 := defaultCEnv "PyUnicode_READ" [(fieldVal s_2.2 (s_2.2.fields o_tag "state") "kind"), s_2.1, (CVal.int 1)] s_4.2; let s_6 := defaultCEnv "PyUnicode_READ" [(fieldVal s_2.2 (s_2.2.fields o_tag "state") "kind"), s_2.1, (CVal.int 2)] s_5.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .ge (s_1.2.fields o_tag "__size__") (CVal.int 3)) (evalBinOp .eq s_3.1 (CVal.int 123))) (evalBinOp .or (evalBinOp .eq s_4.1 (CVal.int 125)) (evalBinOp .and (evalBinOp .eq s_5.1 (CVal.int 42)) (evalBinOp .eq s_6.1 (CVal.int 125)))))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_checkpath_L1192_fn (fuel + 2)) [(CVal.ptr o_tag)] h = (CVal.int 1))))

theorem c_Modules__elementtree_c_checkpath_L1192_thm : c_Modules__elementtree_c_checkpath_L1192_spec := by unfold c_Modules__elementtree_c_checkpath_L1192_spec c_Modules__elementtree_c_checkpath_L1192_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1295-1324` (`_elementtree_Element_find_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_Element_find_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1295
    lineEnd := 1324
    params := ["self", "cls", "path", "namespaces"]
    body := (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.seq (.ifElse (.binop .or (.call "checkpath" [(.var "path")]) (.binop .ne (.var "namespaces") (.unop .addr (.opaque "Py_None" [])))) (.ret (.call "PyObject_CallMethodObjArgs" [(.field (.var "st") "elementpath_obj"), (.field (.var "st") "str_find"), (.var "self"), (.var "path"), (.var "namespaces"), (.int 0)])) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.field (.var "self") "extra") (.binop .lt (.var "i") (.field (.field (.var "self") "extra") "length"))) (.seq (.seq (.assignLocal "item" (.index (.field (.field (.var "self") "extra") "children") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_PyObject_TypeCheck" [(.var "item"), (.field (.var "st") "Element_Type")])])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "item")])) (.seq (.callAssign "tag" "__cwp_Py_NewRef" [(.field (.var "item") "tag")]) (.seq (.callAssign "rc" "PyObject_RichCompareBool" [(.var "tag"), (.var "path"), (.int 2)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.ret (.var "item")) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_path : CVal) (a_namespaces : CVal),
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "checkpath" [a_path] s_1.2; (((evalBinOp .or s_2.1 (evalBinOp .ne a_namespaces (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .and (s_2.2.fields o_self "extra") (evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 (s_2.2.fields o_self "extra") "length")))).truthy = false → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_path, a_namespaces] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "checkpath" [a_path] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethodObjArgs" [(fieldVal s_2.2 s_1.1 "elementpath_obj"), (fieldVal s_2.2 s_1.1 "str_find"), (CVal.ptr o_self), a_path, a_namespaces, (CVal.int 0)] s_2.2; (((evalBinOp .or s_2.1 (evalBinOp .ne a_namespaces (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_path, a_namespaces] h = s_3.1)))

theorem c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_thm : c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_spec := by unfold c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_spec c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1338-1374` (`_elementtree_Element_findtext_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_Element_findtext_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1338
    lineEnd := 1374
    params := ["self", "cls", "path", "default_value", "namespaces"]
    body := (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.seq (.ifElse (.binop .or (.call "checkpath" [(.var "path")]) (.binop .ne (.var "namespaces") (.unop .addr (.opaque "Py_None" [])))) (.ret (.call "PyObject_CallMethodObjArgs" [(.field (.var "st") "elementpath_obj"), (.field (.var "st") "str_findtext"), (.var "self"), (.var "path"), (.var "default_value"), (.var "namespaces"), (.int 0)])) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.field (.var "self") "extra") (.binop .lt (.var "i") (.field (.field (.var "self") "extra") "length"))) (.seq (.seq (.assignLocal "item" (.index (.field (.field (.var "self") "extra") "children") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_PyObject_TypeCheck" [(.var "item"), (.field (.var "st") "Element_Type")])])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "item")])) (.seq (.callAssign "tag" "__cwp_Py_NewRef" [(.field (.var "item") "tag")]) (.seq (.callAssign "rc" "PyObject_RichCompareBool" [(.var "tag"), (.var "path"), (.int 2)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.callAssign "text" "element_get_text" [(.var "item")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .eq (.var "text") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "text")])) (.ret (.call "Py_GetConstant" [(.int 7)]))) .nop) (.ret (.var "text"))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "__cwp_Py_NewRef" [(.var "default_value")]))))) }

def c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_path : CVal) (o_default_value : Nat) (a_namespaces : CVal),
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "checkpath" [a_path] s_1.2; (((evalBinOp .or s_2.1 (evalBinOp .ne a_namespaces (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .and (s_2.2.fields o_self "extra") (evalBinOp .lt (CVal.int 0) (fieldVal s_2.2 (s_2.2.fields o_self "extra") "length")))).truthy = false → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_path, (CVal.ptr o_default_value), a_namespaces] h = (CVal.ptr o_default_value)))) ∧
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "checkpath" [a_path] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethodObjArgs" [(fieldVal s_2.2 s_1.1 "elementpath_obj"), (fieldVal s_2.2 s_1.1 "str_findtext"), (CVal.ptr o_self), a_path, (CVal.ptr o_default_value), a_namespaces, (CVal.int 0)] s_2.2; (((evalBinOp .or s_2.1 (evalBinOp .ne a_namespaces (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_path, (CVal.ptr o_default_value), a_namespaces] h = s_3.1)))

theorem c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_thm : c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_spec := by unfold c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_spec c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1387-1420` (`_elementtree_Element_findall_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_fn (fuel : Nat) : CFunc :=
  { name := "_elementtree_Element_findall_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1387
    lineEnd := 1420
    params := ["self", "cls", "path", "namespaces"]
    body := (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.seq (.ifElse (.binop .or (.call "checkpath" [(.var "path")]) (.binop .ne (.var "namespaces") (.unop .addr (.opaque "Py_None" [])))) (.ret (.call "PyObject_CallMethodObjArgs" [(.field (.var "st") "elementpath_obj"), (.field (.var "st") "str_findall"), (.var "self"), (.var "path"), (.var "namespaces"), (.int 0)])) .nop) (.seq (.callAssign "out" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "out") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.field (.var "self") "extra") (.binop .lt (.var "i") (.field (.field (.var "self") "extra") "length"))) (.seq (.seq (.assignLocal "item" (.index (.field (.field (.var "self") "extra") "children") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_PyObject_TypeCheck" [(.var "item"), (.field (.var "st") "Element_Type")])])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "item")])) (.seq (.callAssign "tag" "__cwp_Py_NewRef" [(.field (.var "item") "tag")]) (.seq (.callAssign "rc" "PyObject_RichCompareBool" [(.var "tag"), (.var "path"), (.int 2)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.seq (.ifElse (.binop .and (.binop .ne (.var "rc") (.int 0)) (.binop .or (.binop .lt (.var "rc") (.int 0)) (.binop .lt (.call "PyList_Append" [(.var "out"), (.var "item")]) (.int 0)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "out")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")]))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "out"))))))) }

def c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_path : CVal) (a_namespaces : CVal),
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "checkpath" [a_path] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; (((evalBinOp .or s_2.1 (evalBinOp .ne a_namespaces (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_path, a_namespaces] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] h; let s_2 := defaultCEnv "checkpath" [a_path] s_1.2; let s_3 := defaultCEnv "PyObject_CallMethodObjArgs" [(fieldVal s_2.2 s_1.1 "elementpath_obj"), (fieldVal s_2.2 s_1.1 "str_findall"), (CVal.ptr o_self), a_path, a_namespaces, (CVal.int 0)] s_2.2; (((evalBinOp .or s_2.1 (evalBinOp .ne a_namespaces (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet (c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_path, a_namespaces] h = s_3.1)))

theorem c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_thm : c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_spec := by unfold c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_spec c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1484-1499` (`_elementtree_Element_iter_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_fn : CFunc :=
  { name := "_elementtree_Element_iter_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1484
    lineEnd := 1499
    params := ["self", "cls", "tag"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "tag")]), (.binop .shl (.int 1) (.int 28))]) (.ifElse (.binop .and (.binop .eq (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "tag")]) (.int 1)) (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "tag"), (.int 0)]) (.int 42))) (.assignLocal "tag" (.unop .addr (.opaque "Py_None" []))) .nop) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "tag")]), (.binop .shl (.int 1) (.int 27))]) (.ifElse (.binop .and (.binop .eq (.call "__cwp_PyBytes_GET_SIZE" [(.var "tag")]) (.int 1)) (.binop .eq (.unop .deref (.call "__cwp_PyBytes_AS_STRING" [(.var "tag")])) (.int 42))) (.assignLocal "tag" (.unop .addr (.opaque "Py_None" []))) .nop) .nop)) (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.ret (.call "create_elementiter" [(.var "st"), (.var "self"), (.var "tag"), (.int 0)])))) }

def c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (o_tag : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_tag "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_tag "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_1.2; let s_3 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] s_2.2; let s_4 := defaultCEnv "create_elementiter" [s_3.1, a_self, (CVal.ptr o_tag), (CVal.int 0)] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_fn [a_self, a_cls, (CVal.ptr o_tag)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_tag "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_tag), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "get_elementtree_state_by_cls" [a_cls] s_2.2; let s_4 := defaultCEnv "create_elementiter" [s_3.1, a_self, (CVal.ptr o_tag), (CVal.int 0)] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq (s_1.2.fields o_tag "__size__") (CVal.int 1)) (evalBinOp .eq s_2.1 (CVal.int 42)))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_fn [a_self, a_cls, (CVal.ptr o_tag)] h = s_4.1)))

theorem c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_thm : c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_spec := by unfold c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_spec c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1811-1864` (`element_subscr`). -/
def c_Modules__elementtree_c_element_subscr_L1811_fn (fuel : Nat) : CFunc :=
  { name := "element_subscr"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1811
    lineEnd := 1864
    params := ["op", "item"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ifElse (.call "PyIndex_Check" [(.var "item")]) (.seq (.callAssign "i" "PyNumber_AsSsize_t" [(.var "item"), (.var "PyExc_IndexError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .lt (.var "i") (.int 0)) (.field (.var "self") "extra")) (.assignLocal "i" (.binop .add (.var "i") (.field (.field (.var "self") "extra") "length"))) .nop) (.ret (.call "element_getitem" [(.var "op"), (.var "i")]))))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "item"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.ifElse (.binop .lt (.call "PySlice_Unpack" [(.var "item"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.unop .addr (.var "step"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "extra") (.int 0)) (.ret (.call "PyList_New" [(.int 0)])) .nop) (.seq (.callAssign "slicelen" "PySlice_AdjustIndices" [(.field (.field (.var "self") "extra") "length"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.var "step")]) (.ifElse (.binop .le (.var "slicelen") (.int 0)) (.ret (.call "PyList_New" [(.int 0)])) (.seq (.callAssign "list" "PyList_New" [(.var "slicelen")]) (.seq (.ifElse (.unop .not (.var "list")) (.ret (.int 0)) .nop) (.seq (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "slicelen")) (.seq (.seq (.callAssign "item" "__cwp_Py_NewRef" [(.index (.field (.field (.var "self") "extra") "children") (.var "cur"))]) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "list"), (.var "i"), (.var "item")]))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.ret (.var "list"))))))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "element indices must be integers")])) (.ret (.int 0)))))) }

def c_Modules__elementtree_c_element_subscr_L1811_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat) (o_item : Nat),
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_item)] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_item), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_element_subscr_L1811_fn (fuel + 2)) [(CVal.ptr o_op), (CVal.ptr o_item)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_item)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_item), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PySlice_Unpack" [(CVal.ptr o_item), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_element_subscr_L1811_fn (fuel + 2)) [(CVal.ptr o_op), (CVal.ptr o_item)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_element_subscr_L1811_thm : c_Modules__elementtree_c_element_subscr_L1811_spec := by unfold c_Modules__elementtree_c_element_subscr_L1811_spec c_Modules__elementtree_c_element_subscr_L1811_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1867-2053` (`element_ass_subscr`). -/
def c_Modules__elementtree_c_element_ass_subscr_L1867_fn (fuel : Nat) : CFunc :=
  { name := "element_ass_subscr"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1867
    lineEnd := 2053
    params := ["op", "item", "value"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ifElse (.call "PyIndex_Check" [(.var "item")]) (.seq (.callAssign "i" "PyNumber_AsSsize_t" [(.var "item"), (.var "PyExc_IndexError")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .lt (.var "i") (.int 0)) (.field (.var "self") "extra")) (.assignLocal "i" (.binop .add (.var "i") (.field (.field (.var "self") "extra") "length"))) .nop) (.ret (.call "element_setitem" [(.var "op"), (.var "i"), (.var "value")]))))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "item"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.assignLocal "recycle" (.int 0)) (.seq (.ifElse (.binop .lt (.call "PySlice_Unpack" [(.var "item"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.unop .addr (.var "step"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "self") "extra") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "slicelen" "PySlice_AdjustIndices" [(.field (.field (.var "self") "extra") "length"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.var "step")]) (.seq (.ifElse (.binop .le (.var "slicelen") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "step") (.int 0)) (.seq (.assignLocal "stop" (.binop .add (.var "start") (.int 1))) (.seq (.assignLocal "start" (.binop .sub (.binop .add (.var "stop") (.binop .mul (.var "step") (.binop .sub (.var "slicelen") (.int 1)))) (.int 1))) (.assignLocal "step" (.unop .neg (.var "step"))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "slicelen") (.binop .div (.int 18446744073709551615) (.opaque "sizeof_PyObject__" [])))])) (.seq (.ifElse (.unop .not (.call "PyList_New" [(.var "slicelen")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "cur") (.var "stop")) (.seq (.seq (.assignLocal "num_moved" (.binop .sub (.var "step") (.int 1))) (.seq (.ifElse (.binop .ge (.binop .add (.var "cur") (.var "step")) (.field (.field (.var "self") "extra") "length")) (.assignLocal "num_moved" (.binop .sub (.binop .sub (.field (.field (.var "self") "extra") "length") (.var "cur")) (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "recycle"), (.var "i"), (.index (.field (.field (.var "self") "extra") "children") (.var "cur"))])) (.exprStmt (.call "memmove" [(.binop .sub (.binop .add (.field (.field (.var "self") "extra") "children") (.var "cur")) (.var "i")), (.binop .add (.binop .add (.field (.field (.var "self") "extra") "children") (.var "cur")) (.int 1)), (.binop .mul (.var "num_moved") (.opaque "sizeof_PyObject__" []))]))))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "cur" (.binop .add (.var "start") (.binop .mul (.var "slicelen") (.var "step")))) (.seq (.ifElse (.binop .lt (.var "cur") (.field (.field (.var "self") "extra") "length")) (.exprStmt (.call "memmove" [(.binop .sub (.binop .add (.field (.field (.var "self") "extra") "children") (.var "cur")) (.var "slicelen")), (.binop .add (.field (.field (.var "self") "extra") "children") (.var "cur")), (.binop .mul (.binop .sub (.field (.field (.var "self") "extra") "length") (.var "cur")) (.opaque "sizeof_PyObject__" []))])) .nop) (.seq (.assignField (.field (.var "self") "extra") "length" (.binop .sub (.field (.field (.var "self") "extra") "length") (.var "slicelen"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "recycle")])) (.ret (.int 0))))))))))))) .nop) (.seq (.callAssign "seq" "PySequence_Fast" [(.var "value"), (.str "assignment expects an iterable")]) (.seq (.ifElse (.unop .not (.var "seq")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "newlen" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "seq")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_SIZE" [(.var "seq")]) (.call "__cwp_PyTuple_GET_SIZE" [(.var "seq")]))) (.seq (.ifElse (.binop .eq (.field (.var "self") "extra") (.int 0)) (.ifElse (.binop .lt (.call "create_extra" [(.var "self"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.callAssign "slicelen" "PySlice_AdjustIndices" [(.field (.field (.var "self") "extra") "length"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.var "step")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "step") (.int 1)) (.binop .ne (.var "newlen") (.var "slicelen"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "attempt to assign sequence of size %zd to extended slice of size %zd"), (.var "newlen"), (.var "slicelen")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .gt (.var "newlen") (.var "slicelen")) (.ifElse (.binop .lt (.call "element_resize" [(.var "self"), (.binop .sub (.var "newlen") (.var "slicelen"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "self")]) (.seq (.callAssign "st" "get_elementtree_state_by_type" [(.var "tp")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "newlen")) (.seq (.seq (.assignLocal "element" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "seq")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_ITEM" [(.var "seq"), (.var "i")]) (.call "__cwp_PyTuple_GET_ITEM" [(.var "seq"), (.var "i")]))) (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "element"), (.field (.var "st") "Element_Type")])) (.seq (.exprStmt (.call "raise_type_error" [(.var "element")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.ret (.unop .neg (.int 1))))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .gt (.var "slicelen") (.int 0)) (.seq (.callAssign "recycle" "PyList_New" [(.var "slicelen")]) (.seq (.ifElse (.unop .not (.var "recycle")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "slicelen")) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "recycle"), (.var "i"), (.index (.field (.field (.var "self") "extra") "children") (.var "cur"))])) (.exprStmt (.binop .add (.var "i") (.int 1)))))))) .nop) (.seq (.ifElse (.binop .lt (.var "newlen") (.var "slicelen")) (.seq (.assignLocal "i" (.var "stop")) (.whileLoop fuel (.binop .lt (.var "i") (.field (.field (.var "self") "extra") "length")) (.seq (.assignIndex (.field (.field (.var "self") "extra") "children") (.binop .sub (.binop .add (.var "i") (.var "newlen")) (.var "slicelen")) (.index (.field (.field (.var "self") "extra") "children") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.binop .gt (.var "newlen") (.var "slicelen")) (.seq (.assignLocal "i" (.binop .sub (.field (.field (.var "self") "extra") "length") (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.var "stop")) (.seq (.assignIndex (.field (.field (.var "self") "extra") "children") (.binop .sub (.binop .add (.var "i") (.var "newlen")) (.var "slicelen")) (.index (.field (.field (.var "self") "extra") "children") (.var "i"))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) .nop)) (.seq (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "newlen")) (.seq (.seq (.assignLocal "element" (.ite (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "seq")]), (.binop .shl (.int 1) (.int 25))]) (.call "__cwp_PyList_GET_ITEM" [(.var "seq"), (.var "i")]) (.call "__cwp_PyTuple_GET_ITEM" [(.var "seq"), (.var "i")]))) (.assignIndex (.field (.field (.var "self") "extra") "children") (.var "cur") (.call "__cwp_Py_NewRef" [(.var "element")]))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.field (.var "self") "extra") "length" (.binop .add (.field (.field (.var "self") "extra") "length") (.binop .sub (.var "newlen") (.var "slicelen")))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "seq")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "recycle")])) (.ret (.int 0))))))))))))))))))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "element indices must be integers")])) (.ret (.unop .neg (.int 1))))))) }

def c_Modules__elementtree_c_element_ass_subscr_L1867_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat) (o_item : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_item)] h; let s_2 := defaultCEnv "PyNumber_AsSsize_t" [(CVal.ptr o_item), CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_element_ass_subscr_L1867_fn (fuel + 2)) [(CVal.ptr o_op), (CVal.ptr o_item), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_item)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_item), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PySlice_Unpack" [(CVal.ptr o_item), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_element_ass_subscr_L1867_fn (fuel + 2)) [(CVal.ptr o_op), (CVal.ptr o_item), a_value] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__elementtree_c_element_ass_subscr_L1867_thm : c_Modules__elementtree_c_element_ass_subscr_L1867_spec := by unfold c_Modules__elementtree_c_element_ass_subscr_L1867_spec c_Modules__elementtree_c_element_ass_subscr_L1867_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2210-2227` (`parent_stack_push_new`). -/
def c_Modules__elementtree_c_parent_stack_push_new_L2210_fn : CFunc :=
  { name := "parent_stack_push_new"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2210
    lineEnd := 2227
    params := ["it", "parent"]
    body := (.seq (.ifElse (.binop .ge (.field (.var "it") "parent_stack_used") (.field (.var "it") "parent_stack_size")) (.seq (.assignLocal "new_size" (.binop .mul (.field (.var "it") "parent_stack_size") (.int 2))) (.seq (.assignLocal "parent_stack" (.field (.var "it") "parent_stack")) (.seq (.assignLocal "parent_stack" (.ite (.binop .gt (.var "new_size") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_ParentLocator" []))) (.int 0) (.call "PyMem_Realloc" [(.var "parent_stack"), (.binop .mul (.var "new_size") (.opaque "sizeof_ParentLocator" []))]))) (.seq (.ifElse (.binop .eq (.var "parent_stack") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "it") "parent_stack" (.var "parent_stack")) (.assignField (.var "it") "parent_stack_size" (.var "new_size"))))))) .nop) (.seq (.assignLocal "item" (.binop .add (.field (.var "it") "parent_stack") (.binop .add (.field (.var "it") "parent_stack_used") (.int 1)))) (.seq (.assignField (.var "item") "parent" (.call "__cwp_Py_NewRef" [(.var "parent")])) (.seq (.assignField (.var "item") "child_index" (.int 0)) (.ret (.int 0)))))) }

def c_Modules__elementtree_c_parent_stack_push_new_L2210_spec : Prop :=
  ∀ (h : CHeap) (o_it : Nat) (o_parent : Nat),
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_it "parent_stack"), (evalBinOp .mul (evalBinOp .mul (h.fields o_it "parent_stack_size") (CVal.int 2)) (CVal.opaque "sizeof_ParentLocator" []))] h; (((evalBinOp .ge (h.fields o_it "parent_stack_used") (h.fields o_it "parent_stack_size"))).truthy = true → ((evalBinOp .eq (if ((evalBinOp .gt (evalBinOp .mul (h.fields o_it "parent_stack_size") (CVal.int 2)) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_ParentLocator" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_parent_stack_push_new_L2210_fn [(CVal.ptr o_it), (CVal.ptr o_parent)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (((evalBinOp .ge (h.fields o_it "parent_stack_used") (h.fields o_it "parent_stack_size"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_parent_stack_push_new_L2210_fn [(CVal.ptr o_it), (CVal.ptr o_parent)] h = (CVal.int 0)))

theorem c_Modules__elementtree_c_parent_stack_push_new_L2210_thm : c_Modules__elementtree_c_parent_stack_push_new_L2210_spec := by unfold c_Modules__elementtree_c_parent_stack_push_new_L2210_spec c_Modules__elementtree_c_parent_stack_push_new_L2210_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2362-2387` (`create_elementiter`). -/
def c_Modules__elementtree_c_create_elementiter_L2362_fn : CFunc :=
  { name := "create_elementiter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2362
    lineEnd := 2387
    params := ["st", "self", "tag", "gettext"]
    body := (.seq (.callAssign "it" "_PyObject_GC_New" [(.field (.var "st") "ElementIter_Type")]) (.seq (.ifElse (.unop .not (.var "it")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "it") "sought_tag" (.call "__cwp_Py_NewRef" [(.var "tag")])) (.seq (.assignField (.var "it") "gettext" (.var "gettext")) (.seq (.assignField (.var "it") "root_element" (.call "__cwp_Py_NewRef" [(.var "self")])) (.seq (.assignField (.var "it") "parent_stack" (.ite (.binop .gt (.int 8) (.binop .div (.int 9223372036854775807) (.opaque "sizeof_ParentLocator" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.int 8) (.opaque "sizeof_ParentLocator" []))]))) (.seq (.ifElse (.binop .eq (.field (.var "it") "parent_stack") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "it") "parent_stack_used" (.int 0)) (.seq (.assignField (.var "it") "parent_stack_size" (.int 8)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "it")])) (.ret (.var "it")))))))))))) }

def c_Modules__elementtree_c_create_elementiter_L2362_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_self : Nat) (o_tag : Nat) (a_gettext : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_st "ElementIter_Type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_create_elementiter_L2362_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_tag), a_gettext] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_create_elementiter_L2362_thm : c_Modules__elementtree_c_create_elementiter_L2362_spec := by unfold c_Modules__elementtree_c_create_elementiter_L2362_spec c_Modules__elementtree_c_create_elementiter_L2362_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2476-2514` (`_elementtree_TreeBuilder___init___impl`). -/
def c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_fn : CFunc :=
  { name := "_elementtree_TreeBuilder___init___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2476
    lineEnd := 2514
    params := ["self", "element_factory", "comment_factory", "pi_factory", "insert_comments", "insert_pis"]
    body := (.seq (.ifElse (.binop .ne (.var "element_factory") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "element_factory")), (.call "__cwp_Py_NewRef" [(.var "element_factory")])])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "element_factory"))]))) (.seq (.ifElse (.binop .eq (.var "comment_factory") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.assignLocal "comment_factory" (.field (.var "st") "comment_factory"))) .nop) (.seq (.ifElse (.var "comment_factory") (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "comment_factory")), (.call "__cwp_Py_NewRef" [(.var "comment_factory")])])) (.assignField (.var "self") "insert_comments" (.var "insert_comments"))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "comment_factory"))])) (.assignField (.var "self") "insert_comments" (.int 0)))) (.seq (.ifElse (.binop .eq (.var "pi_factory") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.assignLocal "pi_factory" (.field (.var "st") "pi_factory"))) .nop) (.seq (.ifElse (.var "pi_factory") (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "pi_factory")), (.call "__cwp_Py_NewRef" [(.var "pi_factory")])])) (.assignField (.var "self") "insert_pis" (.var "insert_pis"))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "pi_factory"))])) (.assignField (.var "self") "insert_pis" (.int 0)))) (.ret (.int 0))))))) }

def c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_element_factory : Nat) (o_comment_factory : Nat) (o_pi_factory : Nat) (a_insert_comments : CVal) (a_insert_pis : CVal),
    (((evalBinOp .ne (CVal.ptr o_element_factory) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq (CVal.ptr o_comment_factory) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((fieldVal (h.incRef o_element_factory) ((h.incRef o_element_factory).fields o_self "state") "comment_factory")).truthy = true → ((evalBinOp .eq (CVal.ptr o_pi_factory) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((CVal.ptr o_pi_factory)).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_fn [(CVal.ptr o_self), (CVal.ptr o_element_factory), (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory), a_insert_comments, a_insert_pis] h).fields o_self "insert_comments" = a_insert_comments ∧ (callCFuncHeap c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_fn [(CVal.ptr o_self), (CVal.ptr o_element_factory), (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory), a_insert_comments, a_insert_pis] h).fields o_self "insert_pis" = a_insert_pis ∧ (∀ f' : String, f' ≠ "insert_comments" → f' ≠ "insert_pis" → (callCFuncHeap c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_fn [(CVal.ptr o_self), (CVal.ptr o_element_factory), (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory), a_insert_comments, a_insert_pis] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_fn [(CVal.ptr o_self), (CVal.ptr o_element_factory), (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory), a_insert_comments, a_insert_pis] h = (CVal.int 0)))

theorem c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_thm : c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_spec := by unfold c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_spec c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2590-2624` (`_elementtree__set_factories_impl`). -/
def c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_fn : CFunc :=
  { name := "_elementtree__set_factories_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2590
    lineEnd := 2624
    params := ["module", "comment_factory", "pi_factory"]
    body := (.seq (.callAssign "st" "get_elementtree_state" [(.var "module")]) (.seq (.ifElse (.binop .and (.unop .not (.call "PyCallable_Check" [(.var "comment_factory")])) (.binop .ne (.var "comment_factory") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Comment factory must be callable, not %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "comment_factory")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.call "PyCallable_Check" [(.var "pi_factory")])) (.binop .ne (.var "pi_factory") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "PI factory must be callable, not %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "pi_factory")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "old" "_PyTuple_FromPair" [(.ite (.field (.var "st") "comment_factory") (.field (.var "st") "comment_factory") (.unop .addr (.opaque "Py_None" []))), (.ite (.field (.var "st") "pi_factory") (.field (.var "st") "pi_factory") (.unop .addr (.opaque "Py_None" [])))]) (.seq (.ifElse (.binop .eq (.var "comment_factory") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "st") "comment_factory"))])) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "st") "comment_factory")), (.call "__cwp_Py_NewRef" [(.var "comment_factory")])]))) (.seq (.ifElse (.binop .eq (.var "pi_factory") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "st") "pi_factory"))])) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "st") "pi_factory")), (.call "__cwp_Py_NewRef" [(.var "pi_factory")])]))) (.ret (.var "old")))))))) }

def c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_comment_factory : Nat) (o_pi_factory : Nat),
    (let s_1 := defaultCEnv "get_elementtree_state" [a_module] h; let s_2 := defaultCEnv "PyCallable_Check" [(CVal.ptr o_comment_factory)] s_1.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .ne (CVal.ptr o_comment_factory) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_fn [a_module, (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory)] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_fn [a_module, (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_elementtree_state" [a_module] h; let s_2 := defaultCEnv "PyCallable_Check" [(CVal.ptr o_comment_factory)] s_1.2; let s_3 := defaultCEnv "PyCallable_Check" [(CVal.ptr o_pi_factory)] s_2.2; (((evalBinOp .and (evalUnOp .not s_2.1) (evalBinOp .ne (CVal.ptr o_comment_factory) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .and (evalUnOp .not s_3.1) (evalBinOp .ne (CVal.ptr o_pi_factory) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_fn [a_module, (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory)] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_fn [a_module, (CVal.ptr o_comment_factory), (CVal.ptr o_pi_factory)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_thm : c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_spec := by unfold c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_spec c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2627-2679` (`treebuilder_extend_element_text_or_tail`). -/
def c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_fn : CFunc :=
  { name := "treebuilder_extend_element_text_or_tail"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2627
    lineEnd := 2679
    params := ["st", "element", "data", "dest", "name"]
    body := (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "element"), (.field (.var "st") "Element_Type")]) (.seq (.assignLocal "dest_obj" (.binop .band (.unop .deref (.var "dest")) (.unop .bnot (.int 1)))) (.ifElse (.binop .eq (.var "dest_obj") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.binop .bor (.binop .band (.unop .deref (.var "data")) (.unop .bnot (.int 1))) (.call "__cwp_Py_IS_TYPE" [(.unop .deref (.var "data")), (.unop .addr (.var "PyList_Type"))]))) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dest_obj")])) (.ret (.int 0))))) (.ifElse (.binop .band (.unop .deref (.var "dest")) (.int 1)) (.seq (.ifElse (.binop .lt (.call "PyList_SetSlice" [(.var "dest_obj"), (.int 9223372036854775807), (.int 9223372036854775807), (.unop .deref (.var "data"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.unop .deref (.var "data")))])) (.ret (.int 0)))) .nop))) .nop) (.seq (.callAssign "previous" "PyObject_GetAttr" [(.var "element"), (.var "name")]) (.seq (.ifElse (.unop .not (.var "previous")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "joined" "list_join" [(.unop .deref (.var "data"))]) (.seq (.ifElse (.unop .not (.var "joined")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "previous")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.var "previous") (.unop .addr (.opaque "Py_None" []))) (.seq (.callAssign "tmp" "PyNumber_Add" [(.var "previous"), (.var "joined")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "joined")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "previous")])) (.seq (.ifElse (.unop .not (.var "tmp")) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "joined" (.var "tmp")))))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "previous")]))) (.seq (.callAssign "r" "PyObject_SetAttr" [(.var "element"), (.var "name"), (.var "joined")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "joined")])) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.unop .deref (.var "data")))])) (.ret (.int 0)))))))))))) }

def c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_element : Nat) (a_data : CVal) (a_dest : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_element), (h.fields o_st "Element_Type")] h; ((s_1.1).truthy = true → ((evalBinOp .eq (evalBinOp .band (evalUnOp .deref a_dest) (evalUnOp .bnot (CVal.int 1))) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_fn [(CVal.ptr o_st), (CVal.ptr o_element), a_data, a_dest, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_element), (h.fields o_st "Element_Type")] h; let s_2 := defaultCEnv "PyObject_GetAttr" [(CVal.ptr o_element), a_name] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq (evalBinOp .band (evalUnOp .deref a_dest) (evalUnOp .bnot (CVal.int 1))) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .band (evalUnOp .deref a_dest) (CVal.int 1))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_fn [(CVal.ptr o_st), (CVal.ptr o_element), a_data, a_dest, a_name] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_thm : c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_spec := by unfold c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_spec c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2742-2811` (`treebuilder_handle_start`). -/
def c_Modules__elementtree_c_treebuilder_handle_start_L2742_fn : CFunc :=
  { name := "treebuilder_handle_start"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2742
    lineEnd := 2811
    params := ["self", "tag", "attrib"]
    body := (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.binop .lt (.call "treebuilder_flush_data" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.field (.var "self") "element_factory")) (.callAssign "node" "create_new_element" [(.var "st"), (.var "tag"), (.var "attrib")]) (.ifElse (.binop .eq (.var "attrib") (.int 0)) (.seq (.callAssign "attrib" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "attrib")) (.ret (.int 0)) .nop) (.seq (.callAssign "node" "PyObject_CallFunctionObjArgs" [(.field (.var "self") "element_factory"), (.var "tag"), (.var "attrib"), (.int 0)]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")]))))) (.callAssign "node" "PyObject_CallFunctionObjArgs" [(.field (.var "self") "element_factory"), (.var "tag"), (.var "attrib"), (.int 0)]))) (.seq (.ifElse (.unop .not (.var "node")) (.ret (.int 0)) .nop) (.seq (.assignLocal "this" (.field (.var "self") "this")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "last_for_tail"))])) (.seq (.ifElse (.binop .ne (.var "this") (.unop .addr (.opaque "Py_None" []))) (.ifElse (.binop .lt (.call "treebuilder_add_subelement" [(.var "st"), (.var "this"), (.var "node")]) (.int 0)) .nop .nop) (.seq (.ifElse (.field (.var "self") "root") (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "parseerror_obj"), (.str "multiple elements on top level")])) .nop) (.assignField (.var "self") "root" (.call "__cwp_Py_NewRef" [(.var "node")])))) (.seq (.ifElse (.binop .lt (.field (.var "self") "index") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "self") "stack")])) (.seq (.ifElse (.binop .lt (.call "PyList_SetItem" [(.field (.var "self") "stack"), (.field (.var "self") "index"), (.var "this")]) (.int 0)) .nop .nop) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "this")]))) (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "self") "stack"), (.var "this")]) (.int 0)) .nop .nop)) (.seq (.assignField (.var "self") "index" (.binop .add (.field (.var "self") "index") (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "self") "this")), (.call "__cwp_Py_NewRef" [(.var "node")])])) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "self") "last")), (.call "__cwp_Py_NewRef" [(.var "node")])])) (.seq (.ifElse (.binop .lt (.call "treebuilder_append_event" [(.var "self"), (.field (.var "self") "start_event_obj"), (.var "node")]) (.int 0)) .nop .nop) (.seq (.ret (.var "node")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "node")])) (.ret (.int 0)))))))))))))))) }

def c_Modules__elementtree_c_treebuilder_handle_start_L2742_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_tag : CVal) (o_attrib : Nat),
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_start_L2742_fn [(CVal.ptr o_self), a_tag, (CVal.ptr o_attrib)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "create_new_element" [(h.fields o_self "state"), a_tag, (CVal.ptr o_attrib)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (s_1.2.fields o_self "element_factory"))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_start_L2742_fn [(CVal.ptr o_self), a_tag, (CVal.ptr o_attrib)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_treebuilder_handle_start_L2742_thm : c_Modules__elementtree_c_treebuilder_handle_start_L2742_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_start_L2742_spec c_Modules__elementtree_c_treebuilder_handle_start_L2742_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2814-2849` (`treebuilder_handle_data`). -/
def c_Modules__elementtree_c_treebuilder_handle_data_L2814_fn : CFunc :=
  { name := "treebuilder_handle_data"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2814
    lineEnd := 2849
    params := ["self", "data"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "data")) (.seq (.ifElse (.binop .eq (.field (.var "self") "last") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "__cwp_Py_None" [])) .nop) (.assignField (.var "self") "data" (.call "__cwp_Py_NewRef" [(.var "data")]))) (.ifElse (.binop .and (.binop .and (.binop .and (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "data"), (.unop .addr (.var "PyBytes_Type"))]) (.call "_PyObject_IsUniquelyReferenced" [(.field (.var "self") "data")])) (.call "__cwp_Py_IS_TYPE" [(.var "data"), (.unop .addr (.var "PyBytes_Type"))])) (.binop .eq (.call "__cwp_PyBytes_GET_SIZE" [(.var "data")]) (.int 1))) (.seq (.callAssign "size" "__cwp_PyBytes_GET_SIZE" [(.field (.var "self") "data")]) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "self") "data")), (.binop .add (.var "size") (.int 1))]) (.int 0)) (.ret (.int 0)) .nop) (.assignIndex (.call "__cwp_PyBytes_AS_STRING" [(.field (.var "self") "data")]) (.var "size") (.index (.call "__cwp_PyBytes_AS_STRING" [(.var "data")]) (.int 0))))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "data"), (.unop .addr (.var "PyList_Type"))]) (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "self") "data"), (.var "data")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "list" "PyList_New" [(.int 2)]) (.seq (.ifElse (.unop .not (.var "list")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "list"), (.int 0), (.call "__cwp_Py_NewRef" [(.field (.var "self") "data")])])) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "list"), (.int 1), (.call "__cwp_Py_NewRef" [(.var "data")])])) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "self") "data")), (.var "list")]))))))))) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__elementtree_c_treebuilder_handle_data_L2814_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat),
    (((evalUnOp .not (h.fields o_self "data"))).truthy = true → ((evalBinOp .eq (h.fields o_self "last") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_data_L2814_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.opaque "Py_None" []))) ∧
    (((evalUnOp .not (h.fields o_self "data"))).truthy = true → ((evalBinOp .eq (h.fields o_self "last") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_treebuilder_handle_data_L2814_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h).fields o_self "data" = (CVal.ptr o_data) ∧ (∀ f' : String, f' ≠ "data" → (callCFuncHeap c_Modules__elementtree_c_treebuilder_handle_data_L2814_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__elementtree_c_treebuilder_handle_data_L2814_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.opaque "Py_None" [])))

theorem c_Modules__elementtree_c_treebuilder_handle_data_L2814_thm : c_Modules__elementtree_c_treebuilder_handle_data_L2814_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_data_L2814_spec c_Modules__elementtree_c_treebuilder_handle_data_L2814_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2852-2882` (`treebuilder_handle_end`). -/
def c_Modules__elementtree_c_treebuilder_handle_end_L2852_fn : CFunc :=
  { name := "treebuilder_handle_end"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2852
    lineEnd := 2882
    params := ["self", "tag"]
    body := (.seq (.ifElse (.binop .lt (.call "treebuilder_flush_data" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "index") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_IndexError"), (.str "pop from empty stack")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "last" (.field (.var "self") "last")) (.seq (.assignLocal "last_for_tail" (.field (.var "self") "last_for_tail")) (.seq (.assignLocal "this" (.field (.var "self") "this")) (.seq (.assignField (.var "self") "last" (.call "__cwp_Py_NewRef" [(.var "this")])) (.seq (.assignField (.var "self") "last_for_tail" (.call "__cwp_Py_NewRef" [(.var "this")])) (.seq (.assignField (.var "self") "index" (.binop .sub (.field (.var "self") "index") (.int 1))) (.seq (.assignField (.var "self") "this" (.call "__cwp_Py_NewRef" [(.call "__cwp_PyList_GET_ITEM" [(.field (.var "self") "stack"), (.field (.var "self") "index")])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "last")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "last_for_tail")])) (.seq (.ifElse (.binop .lt (.call "treebuilder_append_event" [(.var "self"), (.field (.var "self") "end_event_obj"), (.field (.var "self") "last")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "this")])) (.ret (.int 0))) .nop) (.ret (.var "this")))))))))))))) }

def c_Modules__elementtree_c_treebuilder_handle_end_L2852_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_tag : CVal),
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_end_L2852_fn [(CVal.ptr o_self), a_tag] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_self "index") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_treebuilder_handle_end_L2852_fn [(CVal.ptr o_self), a_tag] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_treebuilder_handle_end_L2852_fn [(CVal.ptr o_self), a_tag] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_treebuilder_handle_end_L2852_thm : c_Modules__elementtree_c_treebuilder_handle_end_L2852_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_end_L2852_spec c_Modules__elementtree_c_treebuilder_handle_end_L2852_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2885-2920` (`treebuilder_handle_comment`). -/
def c_Modules__elementtree_c_treebuilder_handle_comment_L2885_fn : CFunc :=
  { name := "treebuilder_handle_comment"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2885
    lineEnd := 2920
    params := ["self", "text"]
    body := (.seq (.ifElse (.binop .lt (.call "treebuilder_flush_data" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "self") "comment_factory") (.seq (.callAssign "comment" "PyObject_CallOneArg" [(.field (.var "self") "comment_factory"), (.var "text")]) (.seq (.ifElse (.unop .not (.var "comment")) (.ret (.int 0)) .nop) (.seq (.assignLocal "this" (.field (.var "self") "this")) (.ifElse (.binop .and (.field (.var "self") "insert_comments") (.binop .ne (.var "this") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "treebuilder_add_subelement" [(.field (.var "self") "state"), (.var "this"), (.var "comment")]) (.int 0)) .nop .nop) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "last_for_tail")), (.call "__cwp_Py_NewRef" [(.var "comment")])]))) .nop)))) (.callAssign "comment" "__cwp_Py_NewRef" [(.var "text")])) (.seq (.ifElse (.binop .and (.field (.var "self") "events_append") (.field (.var "self") "comment_event_obj")) (.ifElse (.binop .lt (.call "treebuilder_append_event" [(.var "self"), (.field (.var "self") "comment_event_obj"), (.var "comment")]) (.int 0)) .nop .nop) .nop) (.seq (.ret (.var "comment")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "comment")])) (.ret (.int 0))))))) }

def c_Modules__elementtree_c_treebuilder_handle_comment_L2885_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_text : CVal),
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_comment_L2885_fn [(CVal.ptr o_self), a_text] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyObject_CallOneArg" [(s_1.2.fields o_self "comment_factory"), a_text] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_self "comment_factory")).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_comment_L2885_fn [(CVal.ptr o_self), a_text] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_treebuilder_handle_comment_L2885_thm : c_Modules__elementtree_c_treebuilder_handle_comment_L2885_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_comment_L2885_spec c_Modules__elementtree_c_treebuilder_handle_comment_L2885_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2923-2963` (`treebuilder_handle_pi`). -/
def c_Modules__elementtree_c_treebuilder_handle_pi_L2923_fn : CFunc :=
  { name := "treebuilder_handle_pi"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2923
    lineEnd := 2963
    params := ["self", "target", "text"]
    body := (.seq (.ifElse (.binop .lt (.call "treebuilder_flush_data" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "self") "pi_factory") (.seq (.assignLocal "args" (.opaque "init_list" [(.var "target"), (.var "text")])) (.seq (.callAssign "pi" "PyObject_Vectorcall" [(.field (.var "self") "pi_factory"), (.var "args"), (.int 2), (.int 0)]) (.seq (.ifElse (.unop .not (.var "pi")) (.ret (.int 0)) .nop) (.seq (.assignLocal "this" (.field (.var "self") "this")) (.ifElse (.binop .and (.field (.var "self") "insert_pis") (.binop .ne (.var "this") (.unop .addr (.opaque "Py_None" [])))) (.seq (.ifElse (.binop .lt (.call "treebuilder_add_subelement" [(.field (.var "self") "state"), (.var "this"), (.var "pi")]) (.int 0)) .nop .nop) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "last_for_tail")), (.call "__cwp_Py_NewRef" [(.var "pi")])]))) .nop))))) (.seq (.callAssign "pi" "_PyTuple_FromPair" [(.var "target"), (.var "text")]) (.ifElse (.unop .not (.var "pi")) (.ret (.int 0)) .nop))) (.seq (.ifElse (.binop .and (.field (.var "self") "events_append") (.field (.var "self") "pi_event_obj")) (.ifElse (.binop .lt (.call "treebuilder_append_event" [(.var "self"), (.field (.var "self") "pi_event_obj"), (.var "pi")]) (.int 0)) .nop .nop) .nop) (.seq (.ret (.var "pi")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pi")])) (.ret (.int 0))))))) }

def c_Modules__elementtree_c_treebuilder_handle_pi_L2923_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_target : CVal) (a_text : CVal),
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_pi_L2923_fn [(CVal.ptr o_self), a_target, a_text] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "treebuilder_flush_data" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyObject_Vectorcall" [(s_1.2.fields o_self "pi_factory"), (CVal.opaque "init_list" [a_target, a_text]), (CVal.int 2), (CVal.int 0)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((s_1.2.fields o_self "pi_factory")).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_handle_pi_L2923_fn [(CVal.ptr o_self), a_target, a_text] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_treebuilder_handle_pi_L2923_thm : c_Modules__elementtree_c_treebuilder_handle_pi_L2923_spec := by unfold c_Modules__elementtree_c_treebuilder_handle_pi_L2923_spec c_Modules__elementtree_c_treebuilder_handle_pi_L2923_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3147-3210` (`makeuniversal`). -/
def c_Modules__elementtree_c_makeuniversal_L3147_fn (fuel : Nat) : CFunc :=
  { name := "makeuniversal"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3147
    lineEnd := 3210
    params := ["self", "string"]
    body := (.seq (.callAssign "size" "strlen" [(.var "string")]) (.seq (.callAssign "key" "PyBytes_FromStringAndSize" [(.var "string"), (.var "size")]) (.seq (.ifElse (.unop .not (.var "key")) (.ret (.int 0)) .nop) (.seq (.callAssign "value" "__cwp_Py_XNewRef" [(.call "PyDict_GetItemWithError" [(.field (.var "self") "names"), (.var "key")])]) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.ifElse (.binop .eq (.index (.var "string") (.var "i")) (.int 125)) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "i") (.var "size")) (.seq (.callAssign "tag" "PyBytes_FromStringAndSize" [(.int 0), (.binop .add (.var "size") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "tag") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.seq (.callAssign "p" "__cwp_PyBytes_AS_STRING" [(.var "tag")]) (.seq (.assignIndex (.var "p") (.int 0) (.int 123)) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "p") (.int 1)), (.var "string"), (.var "size")])) (.assignLocal "size" (.binop .add (.var "size") (.int 1)))))))) (.callAssign "tag" "__cwp_Py_NewRef" [(.var "key")])) (.seq (.callAssign "p" "__cwp_PyBytes_AS_STRING" [(.var "tag")]) (.seq (.callAssign "value" "PyUnicode_DecodeUTF8" [(.var "p"), (.var "size"), (.str "strict")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.seq (.ifElse (.unop .not (.var "value")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.int 0))) .nop) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.field (.var "self") "names"), (.var "key"), (.var "value")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.int 0)))) .nop))))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.var "value")))))))) }

def c_Modules__elementtree_c_makeuniversal_L3147_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (o_string : Nat),
    (let s_1 := defaultCEnv "strlen" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.ptr o_string), s_1.1] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_makeuniversal_L3147_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_string)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.ptr o_string), s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemWithError" [(s_2.2.fields o_self "names"), s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XNewRef" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; let s_6 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), (evalBinOp .add s_1.1 (CVal.int 1))] s_5.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((evalBinOp .ne (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_makeuniversal_L3147_fn (fuel + 2)) [(CVal.ptr o_self), (CVal.ptr o_string)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_makeuniversal_L3147_thm : c_Modules__elementtree_c_makeuniversal_L3147_spec := by unfold c_Modules__elementtree_c_makeuniversal_L3147_spec c_Modules__elementtree_c_makeuniversal_L3147_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3217-3260` (`expat_set_error`). -/
def c_Modules__elementtree_c_expat_set_error_L3217_fn : CFunc :=
  { name := "expat_set_error"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3217
    lineEnd := 3260
    params := ["st", "error_code", "line", "column", "message"]
    body := (.seq (.callAssign "errmsg" "PyUnicode_FromFormat" [(.str "%s: line %zd, column %zd"), (.ite (.var "message") (.var "message") (.call "ErrorString" [(.var "error_code")])), (.var "line"), (.var "column")]) (.seq (.ifElse (.binop .eq (.var "errmsg") (.int 0)) (.ret .void) .nop) (.seq (.callAssign "error" "PyObject_CallOneArg" [(.field (.var "st") "parseerror_obj"), (.var "errmsg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "errmsg")])) (.seq (.ifElse (.unop .not (.var "error")) (.ret .void) .nop) (.seq (.callAssign "code" "PyLong_FromLong" [(.var "error_code")]) (.seq (.ifElse (.unop .not (.var "code")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "error")])) (.ret .void)) .nop) (.seq (.ifElse (.binop .eq (.call "PyObject_SetAttrString" [(.var "error"), (.str "code"), (.var "code")]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "error")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "code")])) (.ret .void))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "code")])) (.seq (.callAssign "position" "Py_BuildValue" [(.str "(nn)"), (.var "line"), (.var "column")]) (.seq (.ifElse (.unop .not (.var "position")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "error")])) (.ret .void)) .nop) (.seq (.ifElse (.binop .eq (.call "PyObject_SetAttrString" [(.var "error"), (.str "position"), (.var "position")]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "error")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "position")])) (.ret .void))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "position")])) (.seq (.exprStmt (.call "PyErr_SetObject" [(.field (.var "st") "parseerror_obj"), (.var "error")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "error")])))))))))))))))) }

def c_Modules__elementtree_c_expat_set_error_L3217_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_error_code : CVal) (a_line : CVal) (a_column : CVal) (a_message : CVal),
    (let s_1 := defaultCEnv "ErrorString" [a_error_code] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s: line %zd, column %zd"), (if (a_message).truthy then (a_message, h) else (s_1.1, s_1.2)).1, a_line, a_column] (if (a_message).truthy then (a_message, h) else (s_1.1, s_1.2)).2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_set_error_L3217_fn [(CVal.ptr o_st), a_error_code, a_line, a_column, a_message] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "ErrorString" [a_error_code] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s: line %zd, column %zd"), (if (a_message).truthy then (a_message, h) else (s_1.1, s_1.2)).1, a_line, a_column] (if (a_message).truthy then (a_message, h) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "PyObject_CallOneArg" [(s_2.2.fields o_st "parseerror_obj"), s_2.1] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_set_error_L3217_fn [(CVal.ptr o_st), a_error_code, a_line, a_column, a_message] h = CVal.void)))

theorem c_Modules__elementtree_c_expat_set_error_L3217_thm : c_Modules__elementtree_c_expat_set_error_L3217_spec := by unfold c_Modules__elementtree_c_expat_set_error_L3217_spec c_Modules__elementtree_c_expat_set_error_L3217_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3266-3310` (`expat_default_handler`). -/
def c_Modules__elementtree_c_expat_default_handler_L3266_fn : CFunc :=
  { name := "expat_default_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3266
    lineEnd := 3310
    params := ["op", "data_in", "data_len"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .or (.binop .lt (.var "data_len") (.int 2)) (.binop .ne (.index (.var "data_in") (.int 0)) (.int 38))) (.ret .void) .nop) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.callAssign "key" "PyUnicode_DecodeUTF8" [(.binop .add (.var "data_in") (.int 1)), (.binop .sub (.var "data_len") (.int 2)), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "key")) (.ret .void) .nop) (.seq (.callAssign "value" "PyDict_GetItemWithError" [(.field (.var "self") "entity"), (.var "key")]) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.var "value") (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.callAssign "res" "treebuilder_handle_data" [(.field (.var "self") "target"), (.var "value")]) (.ifElse (.field (.var "self") "handle_data") (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "self") "handle_data"), (.var "value")]) (.assignLocal "res" (.int 0)))) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")]))) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.seq (.assignLocal "message" (.str "undefined entity ")) (.seq (.exprStmt (.call "strncat" [(.var "message"), (.var "data_in"), (.ite (.binop .lt (.var "data_len") (.int 100)) (.var "data_len") (.int 100))])) (.exprStmt (.call "expat_set_error" [(.var "st"), (.int 11), (.call "GetErrorLineNumber" [(.field (.var "self") "parser")]), (.call "GetErrorColumnNumber" [(.field (.var "self") "parser")]), (.var "message")])))) .nop)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])))))))))) }

def c_Modules__elementtree_c_expat_default_handler_L3266_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_data_in : Nat) (a_data_len : CVal),
    (((evalBinOp .or (evalBinOp .lt a_data_len (CVal.int 2)) (evalBinOp .ne (h.arr o_data_in 0) (CVal.int 38)))).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_default_handler_L3266_fn [(CVal.ptr o_op), (CVal.ptr o_data_in), a_data_len] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((evalBinOp .or (evalBinOp .lt a_data_len (CVal.int 2)) (evalBinOp .ne (h.arr o_data_in 0) (CVal.int 38)))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_default_handler_L3266_fn [(CVal.ptr o_op), (CVal.ptr o_data_in), a_data_len] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_DecodeUTF8" [(evalBinOp .add (CVal.ptr o_data_in) (CVal.int 1)), (evalBinOp .sub a_data_len (CVal.int 2)), (CVal.str "strict")] s_1.2; (((evalBinOp .or (evalBinOp .lt a_data_len (CVal.int 2)) (evalBinOp .ne (h.arr o_data_in 0) (CVal.int 38)))).truthy = false → (s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_default_handler_L3266_fn [(CVal.ptr o_op), (CVal.ptr o_data_in), a_data_len] h = CVal.void)))

theorem c_Modules__elementtree_c_expat_default_handler_L3266_thm : c_Modules__elementtree_c_expat_default_handler_L3266_spec := by unfold c_Modules__elementtree_c_expat_default_handler_L3266_spec c_Modules__elementtree_c_expat_default_handler_L3266_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3313-3388` (`expat_start_handler`). -/
def c_Modules__elementtree_c_expat_start_handler_L3313_fn (fuel : Nat) : CFunc :=
  { name := "expat_start_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3313
    lineEnd := 3388
    params := ["op", "tag_in", "attrib_in"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.callAssign "tag" "makeuniversal" [(.var "self"), (.var "tag_in")]) (.seq (.ifElse (.unop .not (.var "tag")) (.ret .void) .nop) (.seq (.ifElse (.index (.var "attrib_in") (.int 0)) (.seq (.callAssign "attrib" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "attrib")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.ret .void)) .nop) (.whileLoop fuel (.binop .and (.index (.var "attrib_in") (.int 0)) (.index (.var "attrib_in") (.int 1))) (.seq (.callAssign "key" "makeuniversal" [(.var "self"), (.index (.var "attrib_in") (.int 0))]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.ret .void))) .nop) (.seq (.callAssign "value" "PyUnicode_DecodeUTF8" [(.index (.var "attrib_in") (.int 1)), (.call "strlen" [(.index (.var "attrib_in") (.int 1))]), (.str "strict")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.ret .void)))) .nop) (.seq (.callAssign "ok" "PyDict_SetItem" [(.var "attrib"), (.var "key"), (.var "value")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .lt (.var "ok") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.ret .void))) .nop) (.assignLocal "attrib_in" (.binop .add (.var "attrib_in") (.int 2)))))))))))))) (.assignLocal "attrib" (.int 0))) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.callAssign "res" "treebuilder_handle_start" [(.field (.var "self") "target"), (.var "tag"), (.var "attrib")]) (.ifElse (.field (.var "self") "handle_start") (.seq (.ifElse (.binop .eq (.var "attrib") (.int 0)) (.seq (.callAssign "attrib" "PyDict_New" []) (.ifElse (.unop .not (.var "attrib")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.ret .void)) .nop)) .nop) (.callAssign "res" "PyObject_CallFunctionObjArgs" [(.field (.var "self") "handle_start"), (.var "tag"), (.var "attrib"), (.int 0)])) (.assignLocal "res" (.int 0)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "attrib")])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")]))))))))))) }

def c_Modules__elementtree_c_expat_start_handler_L3313_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat) (a_tag_in : CVal) (o_attrib_in : Nat),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet (c_Modules__elementtree_c_expat_start_handler_L3313_fn (fuel + 2)) [(CVal.ptr o_op), a_tag_in, (CVal.ptr o_attrib_in)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_tag_in] s_1.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_expat_start_handler_L3313_fn (fuel + 2)) [(CVal.ptr o_op), a_tag_in, (CVal.ptr o_attrib_in)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_tag_in] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((s_2.2.arr o_attrib_in 0)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Modules__elementtree_c_expat_start_handler_L3313_fn (fuel + 2)) [(CVal.ptr o_op), a_tag_in, (CVal.ptr o_attrib_in)] h = CVal.void)))

theorem c_Modules__elementtree_c_expat_start_handler_L3313_thm : c_Modules__elementtree_c_expat_start_handler_L3313_spec := by unfold c_Modules__elementtree_c_expat_start_handler_L3313_spec c_Modules__elementtree_c_expat_start_handler_L3313_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3448-3500` (`expat_start_ns_handler`). -/
def c_Modules__elementtree_c_expat_start_ns_handler_L3448_fn : CFunc :=
  { name := "expat_start_ns_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3448
    lineEnd := 3500
    params := ["op", "prefix_in", "uri_in"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.ifElse (.unop .not (.var "uri_in")) (.assignLocal "uri_in" (.str "")) .nop) (.seq (.ifElse (.unop .not (.var "prefix_in")) (.assignLocal "prefix_in" (.str "")) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.seq (.assignLocal "target" (.field (.var "self") "target")) (.ifElse (.binop .and (.field (.var "target") "events_append") (.field (.var "target") "start_ns_event_obj")) (.seq (.callAssign "prefix" "PyUnicode_DecodeUTF8" [(.var "prefix_in"), (.call "strlen" [(.var "prefix_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "prefix")) (.ret .void) .nop) (.seq (.callAssign "uri" "PyUnicode_DecodeUTF8" [(.var "uri_in"), (.call "strlen" [(.var "uri_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "uri")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prefix")])) (.ret .void)) .nop) (.seq (.callAssign "res" "treebuilder_handle_start_ns" [(.var "target"), (.var "prefix"), (.var "uri")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "uri")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prefix")])))))))) .nop)) (.ifElse (.field (.var "self") "handle_start_ns") (.seq (.callAssign "prefix" "PyUnicode_DecodeUTF8" [(.var "prefix_in"), (.call "strlen" [(.var "prefix_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "prefix")) (.ret .void) .nop) (.seq (.callAssign "uri" "PyUnicode_DecodeUTF8" [(.var "uri_in"), (.call "strlen" [(.var "uri_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "uri")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prefix")])) (.ret .void)) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "prefix"), (.var "uri")])) (.seq (.callAssign "res" "PyObject_Vectorcall" [(.field (.var "self") "handle_start_ns"), (.var "args"), (.int 2), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "uri")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prefix")]))))))))) .nop)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")]))))))))) }

def c_Modules__elementtree_c_expat_start_ns_handler_L3448_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_prefix_in : CVal) (a_uri_in : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_start_ns_handler_L3448_fn [(CVal.ptr o_op), a_prefix_in, a_uri_in] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XDECREF" [(CVal.int 0)] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not a_uri_in)).truthy = true → ((evalUnOp .not a_prefix_in)).truthy = true → (s_2.1).truthy = true → ((evalBinOp .and (fieldVal s_2.2 (s_2.2.fields o_op "target") "events_append") (fieldVal s_2.2 (s_2.2.fields o_op "target") "start_ns_event_obj"))).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_expat_start_ns_handler_L3448_fn [(CVal.ptr o_op), a_prefix_in, a_uri_in] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_start_ns_handler_L3448_fn [(CVal.ptr o_op), a_prefix_in, a_uri_in] h).exc = (s_3.2).exc)))

theorem c_Modules__elementtree_c_expat_start_ns_handler_L3448_thm : c_Modules__elementtree_c_expat_start_ns_handler_L3448_spec := by unfold c_Modules__elementtree_c_expat_start_ns_handler_L3448_spec c_Modules__elementtree_c_expat_start_ns_handler_L3448_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3503-3533` (`expat_end_ns_handler`). -/
def c_Modules__elementtree_c_expat_end_ns_handler_L3503_fn : CFunc :=
  { name := "expat_end_ns_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3503
    lineEnd := 3533
    params := ["op", "prefix_in"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.ifElse (.unop .not (.var "prefix_in")) (.assignLocal "prefix_in" (.str "")) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.seq (.assignLocal "target" (.field (.var "self") "target")) (.ifElse (.binop .and (.field (.var "target") "events_append") (.field (.var "target") "end_ns_event_obj")) (.callAssign "res" "treebuilder_handle_end_ns" [(.var "target"), (.unop .addr (.opaque "Py_None" []))]) .nop)) (.ifElse (.field (.var "self") "handle_end_ns") (.seq (.callAssign "prefix" "PyUnicode_DecodeUTF8" [(.var "prefix_in"), (.call "strlen" [(.var "prefix_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "prefix")) (.ret .void) .nop) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "self") "handle_end_ns"), (.var "prefix")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prefix")]))))) .nop)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")])))))))) }

def c_Modules__elementtree_c_expat_end_ns_handler_L3503_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_prefix_in : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_end_ns_handler_L3503_fn [(CVal.ptr o_op), a_prefix_in] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XDECREF" [(CVal.int 0)] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not a_prefix_in)).truthy = true → (s_2.1).truthy = false → ((s_2.2.fields o_op "handle_end_ns")).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_expat_end_ns_handler_L3503_fn [(CVal.ptr o_op), a_prefix_in] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_end_ns_handler_L3503_fn [(CVal.ptr o_op), a_prefix_in] h).exc = (s_3.2).exc)))

theorem c_Modules__elementtree_c_expat_end_ns_handler_L3503_thm : c_Modules__elementtree_c_expat_end_ns_handler_L3503_spec := by unfold c_Modules__elementtree_c_expat_end_ns_handler_L3503_spec c_Modules__elementtree_c_expat_end_ns_handler_L3503_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3536-3566` (`expat_comment_handler`). -/
def c_Modules__elementtree_c_expat_comment_handler_L3536_fn : CFunc :=
  { name := "expat_comment_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3536
    lineEnd := 3566
    params := ["op", "comment_in"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.seq (.assignLocal "target" (.field (.var "self") "target")) (.seq (.callAssign "comment" "PyUnicode_DecodeUTF8" [(.var "comment_in"), (.call "strlen" [(.var "comment_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "comment")) (.ret .void) .nop) (.seq (.callAssign "res" "treebuilder_handle_comment" [(.var "target"), (.var "comment")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "comment")]))))))) (.ifElse (.field (.var "self") "handle_comment") (.seq (.callAssign "comment" "PyUnicode_DecodeUTF8" [(.var "comment_in"), (.call "strlen" [(.var "comment_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "comment")) (.ret .void) .nop) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "self") "handle_comment"), (.var "comment")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "comment")])))))) .nop))))) }

def c_Modules__elementtree_c_expat_comment_handler_L3536_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_comment_in : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_comment_handler_L3536_fn [(CVal.ptr o_op), a_comment_in] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((s_2.2.fields o_op "handle_comment")).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_expat_comment_handler_L3536_fn [(CVal.ptr o_op), a_comment_in] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_comment_handler_L3536_fn [(CVal.ptr o_op), a_comment_in] h).exc = (s_2.2).exc)))

theorem c_Modules__elementtree_c_expat_comment_handler_L3536_thm : c_Modules__elementtree_c_expat_comment_handler_L3536_spec := by unfold c_Modules__elementtree_c_expat_comment_handler_L3536_spec c_Modules__elementtree_c_expat_comment_handler_L3536_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3569-3625` (`expat_start_doctype_handler`). -/
def c_Modules__elementtree_c_expat_start_doctype_handler_L3569_fn : CFunc :=
  { name := "expat_start_doctype_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3569
    lineEnd := 3625
    params := ["op", "doctype_name", "sysid", "pubid", "has_internal_subset"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.callAssign "doctype_name_obj" "makeuniversal" [(.var "self"), (.var "doctype_name")]) (.seq (.ifElse (.unop .not (.var "doctype_name_obj")) (.ret .void) .nop) (.seq (.ifElse (.var "sysid") (.seq (.callAssign "sysid_obj" "makeuniversal" [(.var "self"), (.var "sysid")]) (.ifElse (.unop .not (.var "sysid_obj")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "doctype_name_obj")])) (.ret .void)) .nop)) (.callAssign "sysid_obj" "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.ifElse (.var "pubid") (.seq (.callAssign "pubid_obj" "makeuniversal" [(.var "self"), (.var "pubid")]) (.ifElse (.unop .not (.var "pubid_obj")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "doctype_name_obj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "sysid_obj")])) (.ret .void))) .nop)) (.callAssign "pubid_obj" "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.field (.var "self") "handle_doctype") (.seq (.callAssign "res" "PyObject_CallFunctionObjArgs" [(.field (.var "self") "handle_doctype"), (.var "doctype_name_obj"), (.var "pubid_obj"), (.var "sysid_obj"), (.int 0)]) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")]))) (.ifElse (.binop .gt (.call "PyObject_HasAttrWithError" [(.var "self"), (.field (.var "st") "str_doctype")]) (.int 0)) (.exprStmt (.call "PyErr_WarnEx" [(.var "PyExc_RuntimeWarning"), (.str "The doctype() method of XMLParser is ignored.  Define doctype() method on the Tr"), (.int 1)])) .nop)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "doctype_name_obj")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pubid_obj")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "sysid_obj")])))))))))))) }

def c_Modules__elementtree_c_expat_start_doctype_handler_L3569_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_doctype_name : CVal) (a_sysid : CVal) (a_pubid : CVal) (a_has_internal_subset : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_start_doctype_handler_L3569_fn [(CVal.ptr o_op), a_doctype_name, a_sysid, a_pubid, a_has_internal_subset] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_doctype_name] s_1.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_start_doctype_handler_L3569_fn [(CVal.ptr o_op), a_doctype_name, a_sysid, a_pubid, a_has_internal_subset] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_doctype_name] s_1.2; let s_3 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_sysid] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (a_sysid).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_start_doctype_handler_L3569_fn [(CVal.ptr o_op), a_doctype_name, a_sysid, a_pubid, a_has_internal_subset] h = CVal.void)))

theorem c_Modules__elementtree_c_expat_start_doctype_handler_L3569_thm : c_Modules__elementtree_c_expat_start_doctype_handler_L3569_spec := by unfold c_Modules__elementtree_c_expat_start_doctype_handler_L3569_spec c_Modules__elementtree_c_expat_start_doctype_handler_L3569_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3628-3676` (`expat_pi_handler`). -/
def c_Modules__elementtree_c_expat_pi_handler_L3628_fn : CFunc :=
  { name := "expat_pi_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3628
    lineEnd := 3676
    params := ["op", "target_in", "data_in"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.seq (.assignLocal "target" (.field (.var "self") "target")) (.ifElse (.binop .or (.binop .and (.field (.var "target") "events_append") (.field (.var "target") "pi_event_obj")) (.field (.var "target") "insert_pis")) (.seq (.callAssign "pi_target" "PyUnicode_DecodeUTF8" [(.var "target_in"), (.call "strlen" [(.var "target_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "pi_target")) .nop .nop) (.seq (.callAssign "data" "PyUnicode_DecodeUTF8" [(.var "data_in"), (.call "strlen" [(.var "data_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "data")) .nop .nop) (.seq (.callAssign "res" "treebuilder_handle_pi" [(.var "target"), (.var "pi_target"), (.var "data")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "data")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pi_target")]))))))))) .nop)) (.ifElse (.field (.var "self") "handle_pi") (.seq (.callAssign "pi_target" "PyUnicode_DecodeUTF8" [(.var "target_in"), (.call "strlen" [(.var "target_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "pi_target")) .nop .nop) (.seq (.callAssign "data" "PyUnicode_DecodeUTF8" [(.var "data_in"), (.call "strlen" [(.var "data_in")]), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "data")) .nop .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "pi_target"), (.var "data")])) (.seq (.callAssign "res" "PyObject_Vectorcall" [(.field (.var "self") "handle_pi"), (.var "args"), (.int 2), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "data")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pi_target")])))))))))) .nop)) (.seq (.ret .void) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "pi_target")])) (.ret .void))))))) }

def c_Modules__elementtree_c_expat_pi_handler_L3628_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_target_in : CVal) (a_data_in : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_pi_handler_L3628_fn [(CVal.ptr o_op), a_target_in, a_data_in] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → ((evalBinOp .or (evalBinOp .and (fieldVal s_2.2 (s_2.2.fields o_op "target") "events_append") (fieldVal s_2.2 (s_2.2.fields o_op "target") "pi_event_obj")) (fieldVal s_2.2 (s_2.2.fields o_op "target") "insert_pis"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_expat_pi_handler_L3628_fn [(CVal.ptr o_op), a_target_in, a_data_in] h = CVal.void)))

theorem c_Modules__elementtree_c_expat_pi_handler_L3628_thm : c_Modules__elementtree_c_expat_pi_handler_L3628_spec := by unfold c_Modules__elementtree_c_expat_pi_handler_L3628_spec c_Modules__elementtree_c_expat_pi_handler_L3628_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3722-3843` (`_elementtree_XMLParser___init___impl`). -/
def c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_fn : CFunc :=
  { name := "_elementtree_XMLParser___init___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3722
    lineEnd := 3843
    params := ["self", "target", "encoding"]
    body := (.seq (.assignField (.var "self") "entity" (.call "PyDict_New" [])) (.seq (.ifElse (.unop .not (.field (.var "self") "entity")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "names" (.call "PyDict_New" [])) (.seq (.ifElse (.unop .not (.field (.var "self") "names")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "entity"))])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.assignField (.var "self") "parser" (.call "ParserCreate_MM" [(.var "encoding"), (.unop .addr (.var "ExpatMemoryHandler")), (.str "}")])) (.seq (.ifElse (.unop .not (.field (.var "self") "parser")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "entity"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "names"))])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "st") "expat_capi") "SetHashSalt16Bytes") (.int 0)) (.exprStmt (.call "SetHashSalt16Bytes" [(.field (.var "self") "parser"), (.field (.field (.var "_Py_HashSecret") "expat") "hashsalt16")])) (.ifElse (.binop .ne (.field (.field (.var "st") "expat_capi") "SetHashSalt") (.int 0)) (.exprStmt (.call "SetHashSalt" [(.field (.var "self") "parser"), (.field (.field (.var "_Py_HashSecret") "expat") "hashsalt")])) .nop)) (.seq (.ifElse (.binop .ne (.var "target") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "target")])) (.seq (.callAssign "target" "treebuilder_new" [(.field (.var "st") "TreeBuilder_Type"), (.int 0), (.int 0)]) (.ifElse (.unop .not (.var "target")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "entity"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "names"))])) (.ret (.unop .neg (.int 1))))) .nop))) (.seq (.assignField (.var "self") "target" (.var "target")) (.seq (.assignField (.var "self") "handle_start_ns" (.call "PyObject_GetAttrString" [(.var "target"), (.str "start_ns")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_start_ns")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_end_ns" (.call "PyObject_GetAttrString" [(.var "target"), (.str "end_ns")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_end_ns")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_start" (.call "PyObject_GetAttrString" [(.var "target"), (.str "start")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_start")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_data" (.call "PyObject_GetAttrString" [(.var "target"), (.str "data")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_data")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_end" (.call "PyObject_GetAttrString" [(.var "target"), (.str "end")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_end")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_comment" (.call "PyObject_GetAttrString" [(.var "target"), (.str "comment")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_comment")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_pi" (.call "PyObject_GetAttrString" [(.var "target"), (.str "pi")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_pi")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_close" (.call "PyObject_GetAttrString" [(.var "target"), (.str "close")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_close")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "handle_doctype" (.call "PyObject_GetAttrString" [(.var "target"), (.str "doctype")])) (.seq (.ifElse (.call "ignore_attribute_error" [(.field (.var "self") "handle_doctype")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "SetUserData" [(.field (.var "self") "parser"), (.var "self")])) (.seq (.ifElse (.binop .or (.field (.var "self") "handle_start_ns") (.field (.var "self") "handle_end_ns")) (.exprStmt (.call "SetNamespaceDeclHandler" [(.field (.var "self") "parser"), (.var "expat_start_ns_handler"), (.var "expat_end_ns_handler")])) .nop) (.seq (.exprStmt (.call "SetElementHandler" [(.field (.var "self") "parser"), (.var "expat_start_handler"), (.var "expat_end_handler")])) (.seq (.exprStmt (.call "SetDefaultHandlerExpand" [(.field (.var "self") "parser"), (.var "expat_default_handler")])) (.seq (.exprStmt (.call "SetCharacterDataHandler" [(.field (.var "self") "parser"), (.var "expat_data_handler")])) (.seq (.ifElse (.field (.var "self") "handle_comment") (.exprStmt (.call "SetCommentHandler" [(.field (.var "self") "parser"), (.var "expat_comment_handler")])) .nop) (.seq (.ifElse (.field (.var "self") "handle_pi") (.exprStmt (.call "SetProcessingInstructionHandler" [(.field (.var "self") "parser"), (.var "expat_pi_handler")])) .nop) (.seq (.exprStmt (.call "SetStartDoctypeDeclHandler" [(.field (.var "self") "parser"), (.var "expat_start_doctype_handler")])) (.seq (.exprStmt (.call "SetUnknownEncodingHandler" [(.field (.var "self") "parser"), (.field (.field (.var "st") "expat_capi") "DefaultUnknownEncodingHandler"), (.int 0)])) (.ret (.int 0))))))))))))))))))))))))))))))))))))))) }

def c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_target : Nat) (a_encoding : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalUnOp .not ((s_1.2.setField o_self "entity" s_1.1).fields o_self "entity"))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_fn [(CVal.ptr o_self), (CVal.ptr o_target), a_encoding] h).fields o_self "entity" = s_1.1 ∧ (∀ f' : String, f' ≠ "entity" → (callCFuncHeap c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_fn [(CVal.ptr o_self), (CVal.ptr o_target), a_encoding] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_fn [(CVal.ptr o_self), (CVal.ptr o_target), a_encoding] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_thm : c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_spec := by unfold c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_spec c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-elementtree-c-deepcopy-L924"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["deepcopy"]
    statement := "deepcopy satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:924-973"
    status := .proven
    prop := ``c_Modules__elementtree_c_deepcopy_L924_spec
    thm := some ``c_Modules__elementtree_c_deepcopy_L924_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-getstate-impl-L1014"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element___getstate___impl"]
    statement := "_elementtree_Element___getstate___impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_elementtree.c:1014-1046"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element___getstate___impl_L1014_thm },
  { id := "c-wp-Modules-elementtree-c-element-setstate-from-attributes-L1049"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_setstate_from_attributes"]
    statement := "element_setstate_from_attributes satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:1049-1133"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_setstate_from_attributes_L1049_spec
    thm := some ``c_Modules__elementtree_c_element_setstate_from_attributes_L1049_thm },
  { id := "c-wp-Modules-elementtree-c-checkpath-L1192"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["checkpath"]
    statement := "checkpath satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/_elementtree.c:1192-1244"
    status := .proven
    prop := ``c_Modules__elementtree_c_checkpath_L1192_spec
    thm := some ``c_Modules__elementtree_c_checkpath_L1192_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-find-impl-L1295"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_find_impl"]
    statement := "_elementtree_Element_find_impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_elementtree.c:1295-1324"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_find_impl_L1295_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-findtext-impl-L1338"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_findtext_impl"]
    statement := "_elementtree_Element_findtext_impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_elementtree.c:1338-1374"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_findtext_impl_L1338_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-findall-impl-L1387"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_findall_impl"]
    statement := "_elementtree_Element_findall_impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_elementtree.c:1387-1420"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_findall_impl_L1387_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-iter-impl-L1484"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_iter_impl"]
    statement := "_elementtree_Element_iter_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_elementtree.c:1484-1499"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_iter_impl_L1484_thm },
  { id := "c-wp-Modules-elementtree-c-element-subscr-L1811"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_subscr"]
    statement := "element_subscr satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:1811-1864"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_subscr_L1811_spec
    thm := some ``c_Modules__elementtree_c_element_subscr_L1811_thm },
  { id := "c-wp-Modules-elementtree-c-element-ass-subscr-L1867"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_ass_subscr"]
    statement := "element_ass_subscr satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:1867-2053"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_ass_subscr_L1867_spec
    thm := some ``c_Modules__elementtree_c_element_ass_subscr_L1867_thm },
  { id := "c-wp-Modules-elementtree-c-parent-stack-push-new-L2210"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["parent_stack_push_new"]
    statement := "parent_stack_push_new satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2210-2227"
    status := .proven
    prop := ``c_Modules__elementtree_c_parent_stack_push_new_L2210_spec
    thm := some ``c_Modules__elementtree_c_parent_stack_push_new_L2210_thm },
  { id := "c-wp-Modules-elementtree-c-create-elementiter-L2362"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["create_elementiter"]
    statement := "create_elementiter satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_elementtree.c:2362-2387"
    status := .proven
    prop := ``c_Modules__elementtree_c_create_elementiter_L2362_spec
    thm := some ``c_Modules__elementtree_c_create_elementiter_L2362_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-TreeBuilder-init-impl-L2476"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_TreeBuilder___init___impl"]
    statement := "_elementtree_TreeBuilder___init___impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_elementtree.c:2476-2514"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_spec
    thm := some ``c_Modules__elementtree_c__elementtree_TreeBuilder___init___impl_L2476_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-set-factories-impl-L2590"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree__set_factories_impl"]
    statement := "_elementtree__set_factories_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2590-2624"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_spec
    thm := some ``c_Modules__elementtree_c__elementtree__set_factories_impl_L2590_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-extend-element-text-or-tail-L2627"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_extend_element_text_or_tail"]
    statement := "treebuilder_extend_element_text_or_tail satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2627-2679"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_extend_element_text_or_tail_L2627_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-start-L2742"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_start"]
    statement := "treebuilder_handle_start satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2742-2811"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_start_L2742_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_start_L2742_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-data-L2814"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_data"]
    statement := "treebuilder_handle_data satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2814-2849"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_data_L2814_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_data_L2814_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-end-L2852"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_end"]
    statement := "treebuilder_handle_end satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_elementtree.c:2852-2882"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_end_L2852_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_end_L2852_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-comment-L2885"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_comment"]
    statement := "treebuilder_handle_comment satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2885-2920"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_comment_L2885_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_comment_L2885_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-handle-pi-L2923"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_handle_pi"]
    statement := "treebuilder_handle_pi satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:2923-2963"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_handle_pi_L2923_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_handle_pi_L2923_thm },
  { id := "c-wp-Modules-elementtree-c-makeuniversal-L3147"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["makeuniversal"]
    statement := "makeuniversal satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/_elementtree.c:3147-3210"
    status := .proven
    prop := ``c_Modules__elementtree_c_makeuniversal_L3147_spec
    thm := some ``c_Modules__elementtree_c_makeuniversal_L3147_thm },
  { id := "c-wp-Modules-elementtree-c-expat-set-error-L3217"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_set_error"]
    statement := "expat_set_error satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_elementtree.c:3217-3260"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_set_error_L3217_spec
    thm := some ``c_Modules__elementtree_c_expat_set_error_L3217_thm },
  { id := "c-wp-Modules-elementtree-c-expat-default-handler-L3266"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_default_handler"]
    statement := "expat_default_handler satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_elementtree.c:3266-3310"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_default_handler_L3266_spec
    thm := some ``c_Modules__elementtree_c_expat_default_handler_L3266_thm },
  { id := "c-wp-Modules-elementtree-c-expat-start-handler-L3313"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_start_handler"]
    statement := "expat_start_handler satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/_elementtree.c:3313-3388"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_start_handler_L3313_spec
    thm := some ``c_Modules__elementtree_c_expat_start_handler_L3313_thm },
  { id := "c-wp-Modules-elementtree-c-expat-start-ns-handler-L3448"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_start_ns_handler"]
    statement := "expat_start_ns_handler satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:3448-3500"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_start_ns_handler_L3448_spec
    thm := some ``c_Modules__elementtree_c_expat_start_ns_handler_L3448_thm },
  { id := "c-wp-Modules-elementtree-c-expat-end-ns-handler-L3503"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_end_ns_handler"]
    statement := "expat_end_ns_handler satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_elementtree.c:3503-3533"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_end_ns_handler_L3503_spec
    thm := some ``c_Modules__elementtree_c_expat_end_ns_handler_L3503_thm },
  { id := "c-wp-Modules-elementtree-c-expat-comment-handler-L3536"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_comment_handler"]
    statement := "expat_comment_handler satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_elementtree.c:3536-3566"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_comment_handler_L3536_spec
    thm := some ``c_Modules__elementtree_c_expat_comment_handler_L3536_thm },
  { id := "c-wp-Modules-elementtree-c-expat-start-doctype-handler-L3569"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_start_doctype_handler"]
    statement := "expat_start_doctype_handler satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_elementtree.c:3569-3625"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_start_doctype_handler_L3569_spec
    thm := some ``c_Modules__elementtree_c_expat_start_doctype_handler_L3569_thm },
  { id := "c-wp-Modules-elementtree-c-expat-pi-handler-L3628"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_pi_handler"]
    statement := "expat_pi_handler satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_elementtree.c:3628-3676"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_pi_handler_L3628_spec
    thm := some ``c_Modules__elementtree_c_expat_pi_handler_L3628_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-XMLParser-init-impl-L3722"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_XMLParser___init___impl"]
    statement := "_elementtree_XMLParser___init___impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/_elementtree.c:3722-3843"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_spec
    thm := some ``c_Modules__elementtree_c__elementtree_XMLParser___init___impl_L3722_thm }
]

end PyLean.CWP.CWave29d
