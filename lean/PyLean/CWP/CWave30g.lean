import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop
import PyLean.CWP.WPLoopV3

namespace PyLean.CWP.CWave30g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/odictobject.c:1340-1373` (`OrderedDict_move_to_end_impl`). -/
def c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_fn : CFunc :=
  { name := "OrderedDict_move_to_end_impl"
    pyFile := "Objects/odictobject.c"
    lineStart := 1340
    lineEnd := 1373
    params := ["self", "key", "last"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "od_first") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_KeyError"), (.var "key")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "node" (.ite (.var "last") (.field (.var "self") "od_last") (.field (.var "self") "od_first"))) (.seq (.ifElse (.binop .ne (.var "key") (.field (.var "node") "key")) (.seq (.callAssign "node" "_odict_find_node" [(.var "self"), (.var "key")]) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_KeyError"), (.var "key")])) .nop) (.ret (.int 0))) .nop) (.ifElse (.var "last") (.ifElse (.binop .ne (.var "node") (.field (.var "self") "od_last")) (.seq (.exprStmt (.call "_odict_remove_node" [(.var "self"), (.var "node")])) (.exprStmt (.call "_odict_add_tail" [(.var "self"), (.var "node")]))) .nop) (.ifElse (.binop .ne (.var "node") (.field (.var "self") "od_first")) (.seq (.exprStmt (.call "_odict_remove_node" [(.var "self"), (.var "node")])) (.exprStmt (.call "_odict_add_head" [(.var "self"), (.var "node")]))) .nop)))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal) (a_last : CVal),
    (((evalBinOp .eq (h.fields o_self "od_first") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_fn [(CVal.ptr o_self), a_key, a_last] h).exc.isSome = true ∧ callCFuncRet c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_fn [(CVal.ptr o_self), a_key, a_last] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_odict_find_node" [(CVal.ptr o_self), a_key] h; (((evalBinOp .eq (h.fields o_self "od_first") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_key (fieldVal h (cond (a_last).truthy (h.fields o_self "od_last") (h.fields o_self "od_first")) "key"))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (a_last).truthy = true → ((evalBinOp .ne s_1.1 (s_1.2.fields o_self "od_last"))).truthy = true → (callCFuncRet c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_fn [(CVal.ptr o_self), a_key, a_last] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_thm : c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_spec := by unfold c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_spec c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_fn; c_wp_v3

/-- Mirror of `Objects/odictobject.c:2222-2281` (`mutablemapping_add_pairs`). -/
def c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_fn (fuel : Nat) : CFunc :=
  { name := "mutablemapping_add_pairs"
    pyFile := "Objects/odictobject.c"
    lineStart := 2222
    lineEnd := 2281
    params := ["self", "pairs"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "iterator" "PyObject_GetIter" [(.var "pairs")]) (.seq (.ifElse (.binop .eq (.var "iterator") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.whileLoop fuel (.binop .ne (.call "PyIter_Next" [(.var "iterator")]) (.int 0)) (.seq (.seq (.assignLocal "key" (.int 0)) (.assignLocal "value" (.int 0))) (.seq (.callAssign "pair_iterator" "PyObject_GetIter" [(.var "pair")]) (.seq (.ifElse (.binop .eq (.var "pair_iterator") (.int 0)) .nop .nop) (.seq (.callAssign "key" "PyIter_Next" [(.var "pair_iterator")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "need more than 0 values to unpack")])) .nop) .nop) (.seq (.callAssign "value" "PyIter_Next" [(.var "pair_iterator")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "need more than 1 value to unpack")])) .nop) .nop) (.seq (.callAssign "unexpected" "PyIter_Next" [(.var "pair_iterator")]) (.seq (.ifElse (.binop .ne (.var "unexpected") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unexpected")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "too many values to unpack (expected 2)")]))) (.ifElse (.call "PyErr_Occurred" []) .nop .nop)) (.seq (.callAssign "res" "PyObject_SetItem" [(.var "self"), (.var "key"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pair")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "pair_iterator")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.ifElse (.call "PyErr_Occurred" []) .nop .nop)))))))))))))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iterator")])) (.ifElse (.binop .or (.binop .lt (.var "res") (.int 0)) (.binop .ne (.call "PyErr_Occurred" []) (.int 0))) (.ret (.unop .neg (.int 1))) (.ret (.int 0))))))))) }

def c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_pairs : CVal),
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_pairs] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_fn (fuel + 2)) [a_self, a_pairs] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_pairs] h; let s_2 := defaultCEnv "PyIter_Next" [s_1.1] (s_1.2.setExc none); let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .lt (CVal.int 0) (CVal.int 0)) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = false → ((callCFuncHeap (c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_fn (fuel + 2)) [a_self, a_pairs] h).exc = none ∧ callCFuncRet (c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_fn (fuel + 2)) [a_self, a_pairs] h = (CVal.int 0))))

theorem c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_thm : c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_spec := by unfold c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_spec c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_fn; c_wp_v3

/-- Mirror of `Objects/sentinelobject.c:93-122` (`PySentinel_New`). -/
def c_Objects_sentinelobject_c_PySentinel_New_L93_fn : CFunc :=
  { name := "PySentinel_New"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 93
    lineEnd := 122
    params := ["name", "module_name", "repr"]
    body := (.seq (.callAssign "name_obj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "name_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "repr_obj" (.int 0)) (.seq (.ifElse (.binop .ne (.var "repr") (.int 0)) (.seq (.callAssign "repr_obj" "PyUnicode_FromString" [(.var "repr")]) (.ifElse (.binop .eq (.var "repr_obj") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name_obj")])) (.ret (.int 0))) .nop)) .nop) (.seq (.assignLocal "module_obj" (.ite (.binop .eq (.var "module_name") (.int 0)) (.unop .addr (.opaque "Py_None" [])) (.call "PyUnicode_FromString" [(.var "module_name")]))) (.seq (.ifElse (.binop .eq (.var "module_obj") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name_obj")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "repr_obj")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "sentinel" "sentinel_new_with_module" [(.unop .addr (.var "PySentinel_Type")), (.var "name_obj"), (.var "module_obj"), (.var "repr_obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module_obj")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name_obj")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "repr_obj")])) (.ret (.var "sentinel")))))))))))) }

def c_Objects_sentinelobject_c_PySentinel_New_L93_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_module_name : CVal) (a_repr : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_PySentinel_New_L93_fn [a_name, a_module_name, a_repr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name] h; let s_2 := defaultCEnv "PyUnicode_FromString" [a_repr] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_repr (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_PySentinel_New_L93_fn [a_name, a_module_name, a_repr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name] h; let s_2 := defaultCEnv "PyUnicode_FromString" [a_module_name] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_repr (CVal.int 0))).truthy = false → ((evalBinOp .eq (cond ((evalBinOp .eq a_module_name (CVal.int 0))).truthy (evalUnOp .addr (CVal.opaque "Py_None" [])) s_2.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_PySentinel_New_L93_fn [a_name, a_module_name, a_repr] h = (CVal.int 0))))

theorem c_Objects_sentinelobject_c_PySentinel_New_L93_thm : c_Objects_sentinelobject_c_PySentinel_New_L93_spec := by unfold c_Objects_sentinelobject_c_PySentinel_New_L93_spec c_Objects_sentinelobject_c_PySentinel_New_L93_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/codecs.h:632-752` (`stringlib_utf16_encode`). -/
def c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_utf16_encode"
    pyFile := "Objects/stringlib/codecs.h"
    lineStart := 632
    lineEnd := 752
    params := ["in", "len", "outptr", "native_ordering"]
    body := (.seq (.assignLocal "out" (.unop .deref (.var "outptr"))) (.seq (.assignLocal "end" (.binop .add (.var "in") (.var "len"))) (.seq (.ifElse (.var "native_ordering") (.seq (.assignLocal "unrolled_end" (.binop .add (.var "in") (.binop .band (.var "len") (.unop .bnot (.binop .sub (.int 4) (.int 1)))))) (.seq (.whileLoop fuel (.binop .lt (.var "in") (.var "unrolled_end")) (.seq (.ifElse (.binop .eq (.binop .band (.binop .band (.binop .band (.binop .band (.binop .bxor (.index (.var "in") (.int 0)) (.int 55296)) (.binop .bxor (.index (.var "in") (.int 1)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 2)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 3)) (.int 55296))) (.int 63488)) (.int 0)) .nop .nop) (.seq (.assignIndex (.var "out") (.int 0) (.index (.var "in") (.int 0))) (.seq (.assignIndex (.var "out") (.int 1) (.index (.var "in") (.int 1))) (.seq (.assignIndex (.var "out") (.int 2) (.index (.var "in") (.int 2))) (.seq (.assignIndex (.var "out") (.int 3) (.index (.var "in") (.int 3))) (.seq (.assignLocal "in" (.binop .add (.var "in") (.int 4))) (.assignLocal "out" (.binop .add (.var "out") (.int 4)))))))))) (.whileLoop fuel (.binop .lt (.var "in") (.var "end")) (.seq (.assignLocal "ch" (.unop .deref (.binop .add (.var "in") (.int 1)))) (.ifElse (.binop .lt (.var "ch") (.int 55296)) (.exprStmt (.var "ch")) (.ifElse (.binop .lt (.var "ch") (.int 57344)) .nop (.exprStmt (.var "ch")))))))) (.seq (.assignLocal "unrolled_end" (.binop .add (.var "in") (.binop .band (.var "len") (.unop .bnot (.binop .sub (.int 4) (.int 1)))))) (.seq (.whileLoop fuel (.binop .lt (.var "in") (.var "unrolled_end")) (.seq (.ifElse (.binop .eq (.binop .band (.binop .band (.binop .band (.binop .band (.binop .bxor (.index (.var "in") (.int 0)) (.int 55296)) (.binop .bxor (.index (.var "in") (.int 1)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 2)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 3)) (.int 55296))) (.int 63488)) (.int 0)) .nop .nop) (.seq (.assignIndex (.var "out") (.int 0) (.binop .bor (.binop .shl (.index (.var "in") (.int 0)) (.int 8)) (.binop .shr (.index (.var "in") (.int 0)) (.int 8)))) (.seq (.assignIndex (.var "out") (.int 1) (.binop .bor (.binop .shl (.index (.var "in") (.int 1)) (.int 8)) (.binop .shr (.index (.var "in") (.int 1)) (.int 8)))) (.seq (.assignIndex (.var "out") (.int 2) (.binop .bor (.binop .shl (.index (.var "in") (.int 2)) (.int 8)) (.binop .shr (.index (.var "in") (.int 2)) (.int 8)))) (.seq (.assignIndex (.var "out") (.int 3) (.binop .bor (.binop .shl (.index (.var "in") (.int 3)) (.int 8)) (.binop .shr (.index (.var "in") (.int 3)) (.int 8)))) (.seq (.assignLocal "in" (.binop .add (.var "in") (.int 4))) (.assignLocal "out" (.binop .add (.var "out") (.int 4)))))))))) (.whileLoop fuel (.binop .lt (.var "in") (.var "end")) (.seq (.assignLocal "ch" (.unop .deref (.binop .add (.var "in") (.int 1)))) (.ifElse (.binop .lt (.var "ch") (.int 55296)) (.exprStmt (.binop .bor (.binop .shl (.var "ch") (.int 8)) (.binop .shr (.var "ch") (.int 8)))) (.ifElse (.binop .lt (.var "ch") (.int 57344)) .nop (.exprStmt (.binop .bor (.binop .shl (.var "ch") (.int 8)) (.binop .shr (.var "ch") (.int 8))))))))))) (.seq (.exprStmt (.var "out")) (.seq (.ret (.var "len")) (.seq (.exprStmt (.var "out")) (.ret (.binop .sub (.var "len") (.binop .add (.binop .sub (.var "end") (.var "in")) (.int 1)))))))))) }

def c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat) (a_len : CVal) (a_outptr : CVal) (a_native_ordering : CVal),
    ((a_native_ordering).truthy = true → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) (evalBinOp .band a_len (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = false → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) a_len))).truthy = false → (callCFuncRet (c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_fn (fuel + 2)) [(CVal.ptr o_in), a_len, a_outptr, a_native_ordering] h = a_len)) ∧
    ((a_native_ordering).truthy = false → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) (evalBinOp .band a_len (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = false → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) a_len))).truthy = false → (callCFuncRet (c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_fn (fuel + 2)) [(CVal.ptr o_in), a_len, a_outptr, a_native_ordering] h = a_len))

theorem c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_thm : c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_spec := by unfold c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_spec c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/codecs.h:769-840` (`stringlib_utf32_encode`). -/
def c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_utf32_encode"
    pyFile := "Objects/stringlib/codecs.h"
    lineStart := 769
    lineEnd := 840
    params := ["in", "len", "outptr", "native_ordering"]
    body := (.seq (.assignLocal "out" (.unop .deref (.var "outptr"))) (.seq (.assignLocal "end" (.binop .add (.var "in") (.var "len"))) (.seq (.ifElse (.var "native_ordering") (.seq (.assignLocal "unrolled_end" (.binop .add (.var "in") (.binop .band (.var "len") (.unop .bnot (.binop .sub (.int 4) (.int 1)))))) (.seq (.whileLoop fuel (.binop .lt (.var "in") (.var "unrolled_end")) (.seq (.ifElse (.binop .eq (.binop .band (.binop .band (.binop .band (.binop .band (.binop .bxor (.index (.var "in") (.int 0)) (.int 55296)) (.binop .bxor (.index (.var "in") (.int 1)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 2)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 3)) (.int 55296))) (.int 63488)) (.int 0)) .nop .nop) (.seq (.assignIndex (.var "out") (.int 0) (.index (.var "in") (.int 0))) (.seq (.assignIndex (.var "out") (.int 1) (.index (.var "in") (.int 1))) (.seq (.assignIndex (.var "out") (.int 2) (.index (.var "in") (.int 2))) (.seq (.assignIndex (.var "out") (.int 3) (.index (.var "in") (.int 3))) (.seq (.assignLocal "in" (.binop .add (.var "in") (.int 4))) (.assignLocal "out" (.binop .add (.var "out") (.int 4)))))))))) (.whileLoop fuel (.binop .lt (.var "in") (.var "end")) (.seq (.assignLocal "ch" (.unop .deref (.binop .add (.var "in") (.int 1)))) (.seq (.ifElse (.call "Py_UNICODE_IS_SURROGATE" [(.var "ch")]) .nop .nop) (.exprStmt (.var "ch"))))))) (.seq (.assignLocal "unrolled_end" (.binop .add (.var "in") (.binop .band (.var "len") (.unop .bnot (.binop .sub (.int 4) (.int 1)))))) (.seq (.whileLoop fuel (.binop .lt (.var "in") (.var "unrolled_end")) (.seq (.ifElse (.binop .eq (.binop .band (.binop .band (.binop .band (.binop .band (.binop .bxor (.index (.var "in") (.int 0)) (.int 55296)) (.binop .bxor (.index (.var "in") (.int 1)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 2)) (.int 55296))) (.binop .bxor (.index (.var "in") (.int 3)) (.int 55296))) (.int 63488)) (.int 0)) .nop .nop) (.seq (.assignIndex (.var "out") (.int 0) (.call "ucs2lib_SWAB4" [(.index (.var "in") (.int 0))])) (.seq (.assignIndex (.var "out") (.int 1) (.call "ucs2lib_SWAB4" [(.index (.var "in") (.int 1))])) (.seq (.assignIndex (.var "out") (.int 2) (.call "ucs2lib_SWAB4" [(.index (.var "in") (.int 2))])) (.seq (.assignIndex (.var "out") (.int 3) (.call "ucs2lib_SWAB4" [(.index (.var "in") (.int 3))])) (.seq (.assignLocal "in" (.binop .add (.var "in") (.int 4))) (.assignLocal "out" (.binop .add (.var "out") (.int 4)))))))))) (.whileLoop fuel (.binop .lt (.var "in") (.var "end")) (.seq (.assignLocal "ch" (.unop .deref (.binop .add (.var "in") (.int 1)))) (.seq (.ifElse (.call "Py_UNICODE_IS_SURROGATE" [(.var "ch")]) .nop .nop) (.exprStmt (.call "ucs2lib_SWAB4" [(.var "ch")])))))))) (.seq (.exprStmt (.var "out")) (.seq (.ret (.var "len")) (.seq (.exprStmt (.var "out")) (.ret (.binop .sub (.var "len") (.binop .add (.binop .sub (.var "end") (.var "in")) (.int 1)))))))))) }

def c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_in : Nat) (a_len : CVal) (a_outptr : CVal) (a_native_ordering : CVal),
    ((a_native_ordering).truthy = true → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) (evalBinOp .band a_len (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = false → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) a_len))).truthy = false → (callCFuncRet (c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_fn (fuel + 2)) [(CVal.ptr o_in), a_len, a_outptr, a_native_ordering] h = a_len)) ∧
    ((a_native_ordering).truthy = false → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) (evalBinOp .band a_len (evalUnOp .bnot (evalBinOp .sub (CVal.int 4) (CVal.int 1))))))).truthy = false → ((evalBinOp .lt (CVal.ptr o_in) (evalBinOp .add (CVal.ptr o_in) a_len))).truthy = false → (callCFuncRet (c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_fn (fuel + 2)) [(CVal.ptr o_in), a_len, a_outptr, a_native_ordering] h = a_len))

theorem c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_thm : c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_spec := by unfold c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_spec c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/count.h:12-30` (`stringlib_count`). -/
def c_Objects_stringlib_count_h_stringlib_count_L12_fn : CFunc :=
  { name := "stringlib_count"
    pyFile := "Objects/stringlib/count.h"
    lineStart := 12
    lineEnd := 30
    params := ["str", "str_len", "sub", "sub_len", "maxcount"]
    body := (.seq (.ifElse (.binop .lt (.var "str_len") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "sub_len") (.int 0)) (.ret (.ite (.binop .lt (.var "str_len") (.var "maxcount")) (.binop .add (.var "str_len") (.int 1)) (.var "maxcount"))) .nop) (.seq (.callAssign "count" "fastsearch" [(.var "str"), (.var "str_len"), (.var "sub"), (.var "sub_len"), (.var "maxcount"), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "count") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "count")))))) }

def c_Objects_stringlib_count_h_stringlib_count_L12_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_str_len : CVal) (a_sub : CVal) (a_sub_len : CVal) (a_maxcount : CVal),
    (((evalBinOp .lt a_str_len (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_count_h_stringlib_count_L12_fn [a_str, a_str_len, a_sub, a_sub_len, a_maxcount] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_str_len (CVal.int 0))).truthy = false → ((evalBinOp .eq a_sub_len (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_count_h_stringlib_count_L12_fn [a_str, a_str_len, a_sub, a_sub_len, a_maxcount] h = (cond ((evalBinOp .lt a_str_len a_maxcount)).truthy (evalBinOp .add a_str_len (CVal.int 1)) a_maxcount))) ∧
    (let s_1 := defaultCEnv "fastsearch" [a_str, a_str_len, a_sub, a_sub_len, a_maxcount, (CVal.int 0)] h; (((evalBinOp .lt a_str_len (CVal.int 0))).truthy = false → ((evalBinOp .eq a_sub_len (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_stringlib_count_h_stringlib_count_L12_fn [a_str, a_str_len, a_sub, a_sub_len, a_maxcount] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "fastsearch" [a_str, a_str_len, a_sub, a_sub_len, a_maxcount, (CVal.int 0)] h; (((evalBinOp .lt a_str_len (CVal.int 0))).truthy = false → ((evalBinOp .eq a_sub_len (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_stringlib_count_h_stringlib_count_L12_fn [a_str, a_str_len, a_sub, a_sub_len, a_maxcount] h = s_1.1)))

theorem c_Objects_stringlib_count_h_stringlib_count_L12_thm : c_Objects_stringlib_count_h_stringlib_count_L12_spec := by unfold c_Objects_stringlib_count_h_stringlib_count_L12_spec c_Objects_stringlib_count_h_stringlib_count_L12_fn; c_wp_v3

/-- Mirror of `Objects/stringlib/replace.h:7-53` (`stringlib_replace_1char_inplace`). -/
def c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_replace_1char_inplace"
    pyFile := "Objects/stringlib/replace.h"
    lineStart := 7
    lineEnd := 53
    params := ["s", "end", "u1", "u2", "maxcount"]
    body := (.seq (.exprStmt (.var "u2")) (.whileLoop fuel (.binop .and (.binop .sub (.var "maxcount") (.int 1)) (.binop .ne (.binop .add (.var "s") (.int 1)) (.var "end"))) (.seq (.ifElse (.binop .ne (.unop .deref (.var "s")) (.var "u1")) (.seq (.assignLocal "attempts" (.int 10)) (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .eq (.binop .add (.var "s") (.int 1)) (.var "end")) (.ret .void) .nop) (.seq (.ifElse (.binop .eq (.unop .deref (.var "s")) (.var "u1")) .nop .nop) (.ifElse (.unop .not (.binop .sub (.var "attempts") (.int 1))) (.seq (.assignLocal "s" (.binop .add (.var "s") (.int 1))) (.seq (.callAssign "s" "memchr" [(.var "s"), (.var "u1"), (.binop .sub (.var "end") (.var "s"))]) (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret .void) .nop))) .nop))))) .nop) (.exprStmt (.var "u2"))))) }

def c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal) (a_end : CVal) (a_u1 : CVal) (a_u2 : CVal) (a_maxcount : CVal),
    (((evalBinOp .and (evalBinOp .sub a_maxcount (CVal.int 1)) (evalBinOp .ne (evalBinOp .add a_s (CVal.int 1)) a_end))).truthy = false → ((callCFuncHeap (c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_fn (fuel + 2)) [a_s, a_end, a_u1, a_u2, a_maxcount] h) = h))

theorem c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_thm : c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_spec := by unfold c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_spec c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:2169-2205` (`type_set_annotate`). -/
def c_Objects_typeobject_c_type_set_annotate_L2169_fn : CFunc :=
  { name := "type_set_annotate"
    pyFile := "Objects/typeobject.c"
    lineStart := 2169
    lineEnd := 2205
    params := ["tp", "value", "_unused_closure"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot delete __annotate__ attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "_PyType_HasFeature" [(.var "type"), (.binop .shl (.int 1) (.int 8))]) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot set '__annotate__' attribute of immutable type '%s'"), (.field (.var "type") "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.unop .not (.call "PyCallable_Check" [(.var "value")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__annotate__ must be callable or None")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "dict" "PyType_GetDict" [(.var "type")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "PyDict_SetItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotate_func__" [])), (.var "value")]) (.seq (.ifElse (.binop .lt (.var "result") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.ifElse (.binop .eq (.call "PyDict_Pop" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__annotations_cache__" [])), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.exprStmt (.call "PyType_Modified" [(.var "type")])) (.ret (.unop .neg (.int 1))))) .nop) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.exprStmt (.call "PyType_Modified" [(.var "type")])) (.ret (.int 0))))))))))))) }

def c_Objects_typeobject_c_type_set_annotate_L2169_spec : Prop :=
  ∀ (h : CHeap) (o_tp : Nat) (a_value : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_annotate_L2169_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_annotate_L2169_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_annotate_L2169_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_annotate_L2169_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyType_HasFeature" [(CVal.ptr o_tp), (evalBinOp .shl (CVal.int 1) (CVal.int 8))] h; let s_2 := defaultCEnv "PyCallable_Check" [a_value] s_1.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .and (evalUnOp .not (evalBinOp .eq a_value (evalUnOp .addr (CVal.opaque "Py_None" [])))) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_set_annotate_L2169_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_set_annotate_L2169_fn [(CVal.ptr o_tp), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_typeobject_c_type_set_annotate_L2169_thm : c_Objects_typeobject_c_type_set_annotate_L2169_spec := by unfold c_Objects_typeobject_c_type_set_annotate_L2169_spec c_Objects_typeobject_c_type_set_annotate_L2169_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:3631-3670` (`mro_invoke`). -/
def c_Objects_typeobject_c_mro_invoke_L3631_fn : CFunc :=
  { name := "mro_invoke"
    pyFile := "Objects/typeobject.c"
    lineStart := 3631
    lineEnd := 3670
    params := ["type"]
    body := (.seq (.assignLocal "custom" (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "type"), (.unop .addr (.var "PyType_Type"))]))) (.seq (.ifElse (.var "custom") (.callAssign "mro_result" "call_method_noarg" [(.var "type"), (.unop .addr (.opaque "_Py_ID:mro" []))]) (.callAssign "mro_result" "mro_implementation_unlocked" [(.var "type")])) (.seq (.ifElse (.binop .eq (.var "mro_result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "new_mro" "PySequence_Tuple" [(.var "mro_result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mro_result")])) (.seq (.ifElse (.binop .eq (.var "new_mro") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "PyTuple_GET_SIZE" [(.var "new_mro")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new_mro")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "type MRO must not be empty")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .and (.var "custom") (.binop .lt (.call "mro_check" [(.var "type"), (.var "new_mro")]) (.int 0))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new_mro")])) (.ret (.int 0))) .nop) (.ret (.var "new_mro")))))))))) }

def c_Objects_typeobject_c_mro_invoke_L3631_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_type, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "mro_implementation_unlocked" [a_type] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_mro_invoke_L3631_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_type, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "call_method_noarg" [a_type, (evalUnOp .addr (CVal.opaque "_Py_ID:mro" []))] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_mro_invoke_L3631_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_type, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "mro_implementation_unlocked" [a_type] s_1.2; let s_3 := defaultCEnv "PySequence_Tuple" [s_2.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_mro_invoke_L3631_fn [a_type] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_mro_invoke_L3631_thm : c_Objects_typeobject_c_mro_invoke_L3631_spec := by unfold c_Objects_typeobject_c_mro_invoke_L3631_spec c_Objects_typeobject_c_mro_invoke_L3631_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:4440-4463` (`type_new_slots`). -/
def c_Objects_typeobject_c_type_new_slots_L4440_fn : CFunc :=
  { name := "type_new_slots"
    pyFile := "Objects/typeobject.c"
    lineStart := 4440
    lineEnd := 4463
    params := ["ctx", "dict"]
    body := (.seq (.assignField (.var "ctx") "add_dict" (.int 0)) (.seq (.assignField (.var "ctx") "add_weak" (.int 0)) (.seq (.assignField (.var "ctx") "may_add_dict" (.binop .eq (.field (.field (.var "ctx") "base") "tp_dictoffset") (.int 0))) (.seq (.assignField (.var "ctx") "may_add_weak" (.binop .eq (.field (.field (.var "ctx") "base") "tp_weaklistoffset") (.int 0))) (.seq (.ifElse (.binop .eq (.field (.var "ctx") "slots") (.int 0)) (.seq (.ifElse (.field (.var "ctx") "may_add_dict") (.assignField (.var "ctx") "add_dict" (.binop .add (.field (.var "ctx") "add_dict") (.int 1))) .nop) (.ifElse (.binop .and (.field (.var "ctx") "may_add_weak") (.binop .eq (.field (.field (.var "ctx") "base") "tp_itemsize") (.int 0))) (.assignField (.var "ctx") "add_weak" (.binop .add (.field (.var "ctx") "add_weak") (.int 1))) .nop)) (.ifElse (.binop .lt (.call "type_new_slots_impl" [(.var "ctx"), (.var "dict")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.int 0))))))) }

def c_Objects_typeobject_c_type_new_slots_L4440_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_dict : CVal),
    (let s_1 := defaultCEnv "type_new_slots_impl" [(CVal.ptr o_ctx), a_dict] ((((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).setField o_ctx "may_add_dict" (evalBinOp .eq (fieldVal ((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)) (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).fields o_ctx "base") "tp_dictoffset") (CVal.int 0))).setField o_ctx "may_add_weak" (evalBinOp .eq (fieldVal (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).setField o_ctx "may_add_dict" (evalBinOp .eq (fieldVal ((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)) (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).fields o_ctx "base") "tp_dictoffset") (CVal.int 0))) ((((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).setField o_ctx "may_add_dict" (evalBinOp .eq (fieldVal ((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)) (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).fields o_ctx "base") "tp_dictoffset") (CVal.int 0))).fields o_ctx "base") "tp_weaklistoffset") (CVal.int 0))); (((evalBinOp .eq (((((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).setField o_ctx "may_add_dict" (evalBinOp .eq (fieldVal ((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)) (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).fields o_ctx "base") "tp_dictoffset") (CVal.int 0))).setField o_ctx "may_add_weak" (evalBinOp .eq (fieldVal (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).setField o_ctx "may_add_dict" (evalBinOp .eq (fieldVal ((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)) (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).fields o_ctx "base") "tp_dictoffset") (CVal.int 0))) ((((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).setField o_ctx "may_add_dict" (evalBinOp .eq (fieldVal ((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)) (((h.setField o_ctx "add_dict" (CVal.int 0)).setField o_ctx "add_weak" (CVal.int 0)).fields o_ctx "base") "tp_dictoffset") (CVal.int 0))).fields o_ctx "base") "tp_weaklistoffset") (CVal.int 0))).fields o_ctx "slots") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_slots_L4440_fn [(CVal.ptr o_ctx), a_dict] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_slots_L4440_thm : c_Objects_typeobject_c_type_new_slots_L4440_spec := by unfold c_Objects_typeobject_c_type_new_slots_L4440_spec c_Objects_typeobject_c_type_new_slots_L4440_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:4517-4530` (`type_new_set_name`). -/
def c_Objects_typeobject_c_type_new_set_name_L4517_fn : CFunc :=
  { name := "type_new_set_name"
    pyFile := "Objects/typeobject.c"
    lineStart := 4517
    lineEnd := 4530
    params := ["ctx", "type"]
    body := (.seq (.assignField (.var "type") "tp_name" (.call "PyUnicode_AsUTF8AndSize" [(.field (.var "ctx") "name"), (.unop .addr (.var "name_size"))])) (.seq (.ifElse (.unop .not (.field (.var "type") "tp_name")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "strlen" [(.field (.var "type") "tp_name")]) (.var "name_size")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "type name must not contain null characters")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_new_set_name_L4517_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (o_type : Nat),
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [(h.fields o_ctx "name"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not ((s_1.2.setField o_type "tp_name" s_1.1).fields o_type "tp_name"))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_name_L4517_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [(h.fields o_ctx "name"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "strlen" [((s_1.2.setField o_type "tp_name" s_1.1).fields o_type "tp_name")] (s_1.2.setField o_type "tp_name" s_1.1); (((evalUnOp .not ((s_1.2.setField o_type "tp_name" s_1.1).fields o_type "tp_name"))).truthy = false → ((evalBinOp .ne s_2.1 CVal.null)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_new_set_name_L4517_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_new_set_name_L4517_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [(h.fields o_ctx "name"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "strlen" [((s_1.2.setField o_type "tp_name" s_1.1).fields o_type "tp_name")] (s_1.2.setField o_type "tp_name" s_1.1); (((evalUnOp .not ((s_1.2.setField o_type "tp_name" s_1.1).fields o_type "tp_name"))).truthy = false → ((evalBinOp .ne s_2.1 CVal.null)).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_new_set_name_L4517_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_new_set_name_L4517_thm : c_Objects_typeobject_c_type_new_set_name_L4517_spec := by unfold c_Objects_typeobject_c_type_new_set_name_L4517_spec c_Objects_typeobject_c_type_new_set_name_L4517_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:4563-4587` (`type_new_set_ht_name`). -/
def c_Objects_typeobject_c_type_new_set_ht_name_L4563_fn : CFunc :=
  { name := "type_new_set_ht_name"
    pyFile := "Objects/typeobject.c"
    lineStart := 4563
    lineEnd := 4587
    params := ["type", "dict"]
    body := (.seq (.assignLocal "et" (.var "type")) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__qualname__" [])), (.unop .addr (.var "qualname"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "qualname") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "qualname")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "type __qualname__ must be a str, not %s"), (.field (.call "_Py_TYPE_impl" [(.var "qualname")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "qualname")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignField (.var "et") "ht_qualname" (.var "qualname")) (.ifElse (.binop .lt (.call "PyDict_DelItem" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:__qualname__" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.assignField (.var "et") "ht_qualname" (.call "_Py_NewRef" [(.field (.var "et") "ht_name")]))) (.ret (.int 0))))) }

def c_Objects_typeobject_c_type_new_set_ht_name_L4563_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_dict : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type_new_set_ht_name_L4563_fn [(CVal.ptr o_type), a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne CVal.null (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_type_new_set_ht_name_L4563_fn [(CVal.ptr o_type), a_dict] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_type_new_set_ht_name_L4563_fn [(CVal.ptr o_type), a_dict] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_typeobject_c_type_new_set_ht_name_L4563_thm : c_Objects_typeobject_c_type_new_set_ht_name_L4563_spec := by unfold c_Objects_typeobject_c_type_new_set_ht_name_L4563_spec c_Objects_typeobject_c_type_new_set_ht_name_L4563_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:4711-4787` (`type_new_descriptors`). -/
def c_Objects_typeobject_c_type_new_descriptors_L4711_fn (fuel : Nat) : CFunc :=
  { name := "type_new_descriptors"
    pyFile := "Objects/typeobject.c"
    lineStart := 4711
    lineEnd := 4787
    params := ["ctx", "type", "dict"]
    body := (.seq (.assignLocal "et" (.var "type")) (.seq (.assignLocal "slotoffset" (.field (.field (.var "ctx") "base") "tp_basicsize")) (.seq (.ifElse (.binop .ne (.field (.var "et") "ht_slots") (.int 0)) (.seq (.callAssign "mp" "_PyHeapType_GET_MEMBERS" [(.var "et")]) (.seq (.callAssign "nslot" "PyTuple_GET_SIZE" [(.field (.var "et") "ht_slots")]) (.seq (.assignLocal "after_items" (.binop .and (.binop .ne (.field (.field (.var "ctx") "base") "tp_itemsize") (.int 0)) (.unop .not (.binop .band (.field (.field (.var "ctx") "base") "tp_flags") (.binop .shl (.int 1) (.int 23)))))) (.seq (.ifElse (.binop .and (.binop .ne (.field (.field (.var "ctx") "base") "tp_itemsize") (.int 0)) (.unop .not (.binop .band (.field (.field (.var "ctx") "base") "tp_flags") (.binop .shl (.int 1) (.int 26))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "arbitrary __slots__ not supported for subtype of '%s'"), (.field (.field (.var "ctx") "base") "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nslot")) (.seq (.seq (.assignField (.var "mp") "name" (.call "PyUnicode_AsUTF8" [(.index (.field (.field (.var "et") "ht_slots") "ob_item") (.var "i"))])) (.seq (.ifElse (.binop .eq (.field (.var "mp") "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "mp") "type" (.int 16)) (.seq (.assignField (.var "mp") "offset" (.var "slotoffset")) (.seq (.ifElse (.var "after_items") (.assignField (.var "mp") "flags" (.binop .bor (.field (.var "mp") "flags") (.binop .shl (.int 1) (.int 4)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "slotoffset" (.binop .add (.var "slotoffset") (.opaque "sizeof_PyObject__" [])))))))))) (.exprStmt (.binop .add (.var "mp") (.int 1)))))))))) .nop) (.seq (.ifElse (.field (.var "ctx") "add_weak") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "type_add_flags" [(.var "type"), (.binop .shl (.int 1) (.int 3))])) (.assignField (.var "type") "tp_weaklistoffset" (.binop .mul (.opaque "sizeof_PyObject__" []) (.unop .neg (.int 4)))))) .nop) (.seq (.ifElse (.field (.var "ctx") "add_dict") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "type_add_flags" [(.var "type"), (.binop .shl (.int 1) (.int 4))])) (.assignField (.var "type") "tp_dictoffset" (.unop .neg (.int 1))))) .nop) (.seq (.assignField (.var "type") "tp_basicsize" (.var "slotoffset")) (.seq (.assignField (.var "type") "tp_itemsize" (.field (.field (.var "ctx") "base") "tp_itemsize")) (.seq (.assignField (.var "type") "tp_members" (.call "_PyHeapType_GET_MEMBERS" [(.var "et")])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.field (.var "type") "tp_dictoffset") (.ifElse (.binop .lt (.call "type_add_common_descriptor" [(.var "interp"), (.unop .addr (.field (.field (.var "interp") "cached_objects") "dict_descriptor")), (.unop .addr (.var "subtype_getset_dict")), (.var "dict")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.ifElse (.field (.var "type") "tp_weaklistoffset") (.ifElse (.binop .lt (.call "type_add_common_descriptor" [(.var "interp"), (.unop .addr (.field (.field (.var "interp") "cached_objects") "weakref_descriptor")), (.unop .addr (.var "subtype_getset_weakref")), (.var "dict")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0))))))))))))) }

def c_Objects_typeobject_c_type_new_descriptors_L4711_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat) (o_type : Nat) (a_dict : CVal),
    (let s_1 := defaultCEnv "_PyHeapType_GET_MEMBERS" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(s_1.2.fields o_type "ht_slots")] s_1.2; (((evalBinOp .ne (h.fields o_type "ht_slots") (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (fieldVal s_2.2 (s_2.2.fields o_ctx "base") "tp_itemsize") (CVal.int 0)) (evalUnOp .not (evalBinOp .band (fieldVal s_2.2 (s_2.2.fields o_ctx "base") "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 26)))))).truthy = true → ((callCFuncHeap (c_Objects_typeobject_c_type_new_descriptors_L4711_fn (fuel + 2)) [(CVal.ptr o_ctx), (CVal.ptr o_type), a_dict] h).exc.isSome = true ∧ callCFuncRet (c_Objects_typeobject_c_type_new_descriptors_L4711_fn (fuel + 2)) [(CVal.ptr o_ctx), (CVal.ptr o_type), a_dict] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_typeobject_c_type_new_descriptors_L4711_thm : c_Objects_typeobject_c_type_new_descriptors_L4711_spec := by unfold c_Objects_typeobject_c_type_new_descriptors_L4711_spec c_Objects_typeobject_c_type_new_descriptors_L4711_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:4791-4805` (`type_new_set_slots`). -/
def c_Objects_typeobject_c_type_new_set_slots_L4791_fn : CFunc :=
  { name := "type_new_set_slots"
    pyFile := "Objects/typeobject.c"
    lineStart := 4791
    lineEnd := 4805
    params := ["ctx", "type"]
    body := (.seq (.assignField (.var "type") "tp_getset" (.int 0)) (.ifElse (.binop .or (.binop .ne (.field (.var "type") "tp_dictoffset") (.int 0)) (.binop .gt (.field (.var "ctx") "nslot") (.int 0))) (.seq (.assignLocal "base" (.field (.var "ctx") "base")) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "base") "tp_getattr") (.int 0)) (.binop .eq (.field (.var "base") "tp_getattro") (.int 0))) (.assignField (.var "type") "tp_getattro" (.var "PyObject_GenericGetAttr")) .nop) (.ifElse (.binop .and (.binop .eq (.field (.var "base") "tp_setattr") (.int 0)) (.binop .eq (.field (.var "base") "tp_setattro") (.int 0))) (.assignField (.var "type") "tp_setattro" (.var "PyObject_GenericSetAttr")) .nop))) .nop)) }

def c_Objects_typeobject_c_type_new_set_slots_L4791_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (o_type : Nat),
    (((evalBinOp .or (evalBinOp .ne ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_type "tp_dictoffset") (CVal.int 0)) (evalBinOp .gt ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_ctx "nslot") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_type_new_set_slots_L4791_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h).fields o_type "tp_getset" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "tp_getset" → (callCFuncHeap c_Objects_typeobject_c_type_new_set_slots_L4791_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h).fields o_type f' = h.fields o_type f'))) ∧
    (((evalBinOp .or (evalBinOp .ne ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_type "tp_dictoffset") (CVal.int 0)) (evalBinOp .gt ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_ctx "nslot") (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .eq (fieldVal (h.setField o_type "tp_getset" (CVal.int 0)) ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_ctx "base") "tp_getattr") (CVal.int 0)) (evalBinOp .eq (fieldVal (h.setField o_type "tp_getset" (CVal.int 0)) ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_ctx "base") "tp_getattro") (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal (h.setField o_type "tp_getset" (CVal.int 0)) ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_ctx "base") "tp_setattr") (CVal.int 0)) (evalBinOp .eq (fieldVal (h.setField o_type "tp_getset" (CVal.int 0)) ((h.setField o_type "tp_getset" (CVal.int 0)).fields o_ctx "base") "tp_setattro") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_type_new_set_slots_L4791_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h).fields o_type "tp_getset" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "tp_getset" → (callCFuncHeap c_Objects_typeobject_c_type_new_set_slots_L4791_fn [(CVal.ptr o_ctx), (CVal.ptr o_type)] h).fields o_type f' = h.fields o_type f')))

theorem c_Objects_typeobject_c_type_new_set_slots_L4791_thm : c_Objects_typeobject_c_type_new_set_slots_L4791_spec := by unfold c_Objects_typeobject_c_type_new_set_slots_L4791_spec c_Objects_typeobject_c_type_new_set_slots_L4791_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:5047-5114` (`type_new_get_bases`). -/
def c_Objects_typeobject_c_type_new_get_bases_L5047_fn (fuel : Nat) : CFunc :=
  { name := "type_new_get_bases"
    pyFile := "Objects/typeobject.c"
    lineStart := 5047
    lineEnd := 5114
    params := ["ctx", "type"]
    body := (.seq (.callAssign "nbases" "PyTuple_GET_SIZE" [(.field (.var "ctx") "bases")]) (.seq (.ifElse (.binop .eq (.var "nbases") (.int 0)) (.seq (.assignField (.var "ctx") "base" (.unop .addr (.var "PyBaseObject_Type"))) (.seq (.callAssign "new_bases" "PyTuple_Pack" [(.int 1), (.field (.var "ctx") "base")]) (.seq (.ifElse (.binop .eq (.var "new_bases") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "ctx") "bases" (.var "new_bases")) (.ret (.int 0)))))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nbases")) (.seq (.seq (.assignLocal "base" (.index (.field (.field (.var "ctx") "bases") "ob_item") (.var "i"))) (.seq (.ifElse (.call "PyType_Check" [(.var "base")]) .nop .nop) (.seq (.callAssign "rc" "PyObject_HasAttrWithError" [(.var "base"), (.unop .addr (.opaque "_Py_ID:__mro_entries__" []))]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.var "rc") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "type() doesn't support MRO entry resolution; use types.new_class()")])) (.ret (.unop .neg (.int 1)))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "winner" "_PyType_CalculateMetaclass" [(.field (.var "ctx") "metatype"), (.field (.var "ctx") "bases")]) (.seq (.ifElse (.binop .eq (.var "winner") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "winner") (.field (.var "ctx") "metatype")) (.seq (.ifElse (.binop .ne (.field (.var "winner") "tp_new") (.var "type_new")) (.seq (.ifElse (.binop .eq (.field (.var "winner") "tp_new") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot create '%.400s' instances"), (.field (.var "winner") "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "tp_new" [(.var "winner"), (.field (.var "ctx") "args"), (.field (.var "ctx") "kwds")])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "type")) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 1))))) .nop) (.assignField (.var "ctx") "metatype" (.var "winner"))) .nop) (.seq (.callAssign "base" "find_best_base" [(.field (.var "ctx") "bases")]) (.seq (.ifElse (.binop .eq (.var "base") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "ctx") "base" (.var "base")) (.seq (.assignField (.var "ctx") "bases" (.call "_Py_NewRef" [(.field (.var "ctx") "bases")])) (.ret (.int 0)))))))))))) }

def c_Objects_typeobject_c_type_new_get_bases_L5047_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat) (a_type : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_ctx "bases")] h; let s_2 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), ((s_1.2.setField o_ctx "base" (evalUnOp .addr CVal.null)).fields o_ctx "base")] (s_1.2.setField o_ctx "base" (evalUnOp .addr CVal.null)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_typeobject_c_type_new_get_bases_L5047_fn (fuel + 2)) [(CVal.ptr o_ctx), a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_ctx "bases")] h; let s_2 := defaultCEnv "_PyType_CalculateMetaclass" [(s_1.2.fields o_ctx "metatype"), (s_1.2.fields o_ctx "bases")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_type_new_get_bases_L5047_fn (fuel + 2)) [(CVal.ptr o_ctx), a_type] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_typeobject_c_type_new_get_bases_L5047_thm : c_Objects_typeobject_c_type_new_get_bases_L5047_spec := by unfold c_Objects_typeobject_c_type_new_get_bases_L5047_spec c_Objects_typeobject_c_type_new_get_bases_L5047_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:6354-6434` (`_PyType_LookupStackRefAndVersion`). -/
def c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_fn : CFunc :=
  { name := "_PyType_LookupStackRefAndVersion"
    pyFile := "Objects/typeobject.c"
    lineStart := 6354
    lineEnd := 6434
    params := ["type", "name", "out"]
    body := (.seq (.assignLocal "h" (.binop .band (.binop .bxor (.field (.var "type") "tp_version_tag") (.binop .shr (.var "name") (.int 3))) (.binop .sub (.binop .shl (.int 1) (.int 12)) (.int 1)))) (.seq (.callAssign "cache" "get_type_cache" []) (.seq (.assignLocal "entry" (.unop .addr (.index (.field (.var "cache") "hashtable") (.var "h")))) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "entry") "version") (.field (.var "type") "tp_version_tag")) (.binop .eq (.field (.var "entry") "name") (.var "name"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.ite (.field (.var "entry") "value") (.call "_PyStackRef_FromPyObjectNew" [(.field (.var "entry") "value")]) (.var "PyStackRef_NULL"))) (.ret (.field (.var "entry") "version")))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "version_tag" (.field (.var "type") "tp_version_tag")) (.seq (.ifElse (.call "should_assign_version_tag" [(.var "type"), (.var "name"), (.var "version_tag")]) (.seq (.exprStmt (.call "assign_version_tag" [(.var "interp"), (.var "type")])) (.seq (.assignLocal "version_tag" (.field (.var "type") "tp_version_tag")) (.callAssign "res" "find_name_in_mro" [(.var "type"), (.var "name"), (.var "out")]))) (.callAssign "res" "find_name_in_mro" [(.var "type"), (.var "name"), (.var "out")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.var "PyStackRef_NULL")) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "version_tag") (.int 0)) (.unop .not (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "name"), (.unop .addr (.var "PyUnicode_Type"))]) (.binop .le (.call "PyUnicode_GET_LENGTH" [(.var "name")]) (.int 100))))) (.ret (.int 0)) .nop) (.seq (.callAssign "res_obj" "PyStackRef_AsPyObjectBorrow" [(.unop .deref (.var "out"))]) (.seq (.callAssign "old_value" "update_cache" [(.var "entry"), (.var "name"), (.var "version_tag"), (.var "res_obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "old_value")])) (.ret (.var "version_tag"))))))))))))))) }

def c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_name : CVal) (a_out : CVal),
    (let s_1 := defaultCEnv "get_type_cache" [] h; let s_2 := defaultCEnv "_PyStackRef_FromPyObjectNew" [(fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "hashtable") (evalBinOp .band (evalBinOp .bxor (h.fields o_type "tp_version_tag") (evalBinOp .shr a_name (CVal.int 3))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 12)) (CVal.int 1))))) "value")] s_1.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "hashtable") (evalBinOp .band (evalBinOp .bxor (h.fields o_type "tp_version_tag") (evalBinOp .shr a_name (CVal.int 3))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 12)) (CVal.int 1))))) "version") (s_1.2.fields o_type "tp_version_tag")) (evalBinOp .eq (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "hashtable") (evalBinOp .band (evalBinOp .bxor (h.fields o_type "tp_version_tag") (evalBinOp .shr a_name (CVal.int 3))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 12)) (CVal.int 1))))) "name") a_name))).truthy = true → (callCFuncRet c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_fn [(CVal.ptr o_type), a_name, a_out] h = (fieldVal (cond ((fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "hashtable") (evalBinOp .band (evalBinOp .bxor (h.fields o_type "tp_version_tag") (evalBinOp .shr a_name (CVal.int 3))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 12)) (CVal.int 1))))) "value")).truthy s_2.2 s_1.2) (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 s_1.1 "hashtable") (evalBinOp .band (evalBinOp .bxor (h.fields o_type "tp_version_tag") (evalBinOp .shr a_name (CVal.int 3))) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 12)) (CVal.int 1))))) "version"))))

theorem c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_thm : c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_spec := by unfold c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_spec c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:7979-8101` (`object_getstate_default`). -/
def c_Objects_typeobject_c_object_getstate_default_L7979_fn (fuel : Nat) : CFunc :=
  { name := "object_getstate_default"
    pyFile := "Objects/typeobject.c"
    lineStart := 7979
    lineEnd := 8101
    params := ["obj", "required"]
    body := (.seq (.ifElse (.binop .and (.var "required") (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_itemsize")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot pickle %.200s objects"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "_PyObject_IsInstanceDictEmpty" [(.var "obj")]) (.callAssign "state" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) (.seq (.callAssign "state" "PyObject_GenericGetDict" [(.var "obj"), (.int 0)]) (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop))) (.seq (.callAssign "slotnames" "_PyType_GetSlotNames" [(.call "_Py_TYPE_impl" [(.var "obj")])]) (.seq (.ifElse (.binop .eq (.var "slotnames") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "state")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.var "required") (.seq (.assignLocal "basicsize" (.field (.var "PyBaseObject_Type") "tp_basicsize")) (.seq (.ifElse (.binop .and (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_dictoffset") (.binop .eq (.binop .band (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_flags") (.binop .shl (.int 1) (.int 4))) (.int 0))) (.assignLocal "basicsize" (.binop .add (.var "basicsize") (.opaque "sizeof_PyObject__" []))) .nop) (.seq (.ifElse (.binop .gt (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_weaklistoffset") (.int 0)) (.assignLocal "basicsize" (.binop .add (.var "basicsize") (.opaque "sizeof_PyObject__" []))) .nop) (.seq (.ifElse (.binop .ne (.var "slotnames") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "basicsize" (.binop .add (.var "basicsize") (.binop .mul (.opaque "sizeof_PyObject__" []) (.call "PyList_GET_SIZE" [(.var "slotnames")])))) .nop) (.ifElse (.binop .gt (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_basicsize") (.var "basicsize")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slotnames")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "state")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "cannot pickle '%.200s' object"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))))) .nop))))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "slotnames") (.unop .addr (.opaque "Py_None" []))) (.binop .gt (.call "PyList_GET_SIZE" [(.var "slotnames")]) (.int 0))) (.seq (.callAssign "slots" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "slots") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slotnames")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "state")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "slotnames_size" "PyList_GET_SIZE" [(.var "slotnames")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "slotnames_size")) (.seq (.seq (.callAssign "name" "_Py_NewRef" [(.index (.field (.var "slotnames") "ob_item") (.var "i"))]) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "obj"), (.var "name"), (.unop .addr (.var "value"))]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "name")])) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.callAssign "err" "PyDict_SetItem" [(.var "slots"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.ifElse (.var "err") .nop .nop))))) (.seq (.ifElse (.binop .ne (.var "slotnames_size") (.call "PyList_GET_SIZE" [(.var "slotnames")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "__slotnames__ changed size during iteration")])) .nop) (.ifElse (.int 0) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slotnames")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slots")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "state")])) (.ret (.int 0))))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .gt (.call "PyDict_GET_SIZE" [(.var "slots")]) (.int 0)) (.seq (.callAssign "state2" "_PyTuple_FromPair" [(.var "state"), (.var "slots")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "state")])) (.seq (.ifElse (.binop .eq (.var "state2") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slotnames")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slots")])) (.ret (.int 0)))) .nop) (.assignLocal "state" (.var "state2"))))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "slots")]))))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "slotnames")])) (.ret (.var "state")))))))))) }

def c_Objects_typeobject_c_object_getstate_default_L7979_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal) (a_required : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .and a_required (fieldVal s_1.2 s_1.1 "tp_itemsize"))).truthy = true → ((callCFuncHeap (c_Objects_typeobject_c_object_getstate_default_L7979_fn (fuel + 2)) [a_obj, a_required] h).exc.isSome = true ∧ callCFuncRet (c_Objects_typeobject_c_object_getstate_default_L7979_fn (fuel + 2)) [a_obj, a_required] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_PyObject_IsInstanceDictEmpty" [a_obj] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_obj] s_3.2; let s_5 := defaultCEnv "_PyType_GetSlotNames" [s_4.1] s_4.2; (((evalBinOp .and a_required (fieldVal s_1.2 s_1.1 "tp_itemsize"))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_typeobject_c_object_getstate_default_L7979_fn (fuel + 2)) [a_obj, a_required] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_object_getstate_default_L7979_thm : c_Objects_typeobject_c_object_getstate_default_L7979_spec := by unfold c_Objects_typeobject_c_object_getstate_default_L7979_spec c_Objects_typeobject_c_object_getstate_default_L7979_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:9109-9135` (`type_ready_set_base`). -/
def c_Objects_typeobject_c_type_ready_set_base_L9109_fn : CFunc :=
  { name := "type_ready_set_base"
    pyFile := "Objects/typeobject.c"
    lineStart := 9109
    lineEnd := 9135
    params := ["type"]
    body := (.seq (.assignLocal "base" (.field (.var "type") "tp_base")) (.seq (.ifElse (.binop .and (.binop .eq (.var "base") (.int 0)) (.binop .ne (.var "type") (.unop .addr (.var "PyBaseObject_Type")))) (.seq (.assignLocal "base" (.unop .addr (.var "PyBaseObject_Type"))) (.ifElse (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 9))) (.assignField (.var "type") "tp_base" (.call "_Py_NewRef" [(.var "base")])) (.assignField (.var "type") "tp_base" (.var "base")))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .ne (.var "base") (.int 0)) (.unop .not (.call "_PyType_IsReady" [(.var "base")]))) (.ifElse (.binop .lt (.call "PyType_Ready" [(.var "base")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0)))))) }

def c_Objects_typeobject_c_type_ready_set_base_L9109_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (let s_1 := defaultCEnv "_PyType_IsReady" [(h.fields o_type "tp_base")] h; (((evalBinOp .and (evalBinOp .eq (h.fields o_type "tp_base") (CVal.int 0)) (evalBinOp .ne (CVal.ptr o_type) (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (h.fields o_type "tp_base") (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_set_base_L9109_fn [(CVal.ptr o_type)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_IsReady" [(evalUnOp .addr CVal.null)] (h.setField o_type "tp_base" (evalUnOp .addr CVal.null)); (((evalBinOp .and (evalBinOp .eq (h.fields o_type "tp_base") (CVal.int 0)) (evalBinOp .ne (CVal.ptr o_type) (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (evalUnOp .addr CVal.null) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type_ready_set_base_L9109_fn [(CVal.ptr o_type)] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_type_ready_set_base_L9109_thm : c_Objects_typeobject_c_type_ready_set_base_L9109_spec := by unfold c_Objects_typeobject_c_type_ready_set_base_L9109_spec c_Objects_typeobject_c_type_ready_set_base_L9109_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:11419-11461` (`slot_bf_getbuffer`). -/
def c_Objects_typeobject_c_slot_bf_getbuffer_L11419_fn : CFunc :=
  { name := "slot_bf_getbuffer"
    pyFile := "Objects/typeobject.c"
    lineStart := 11419
    lineEnd := 11461
    params := ["self", "buffer", "flags"]
    body := (.seq (.callAssign "flags_obj" "PyLong_FromLong" [(.var "flags")]) (.seq (.ifElse (.binop .eq (.var "flags_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "wrapper" (.int 0)) (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self"), (.var "flags_obj")])) (.seq (.callAssign "ret" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__buffer__" [])), (.var "stack"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "ret"), (.unop .addr (.var "PyMemoryView_Type"))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__buffer__() must return a memoryview, not %T"), (.var "self"), (.var "ret")])) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "ret"), (.var "buffer"), (.var "flags")]) (.int 0)) .nop .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "wrapper" "_PyObject_GC_New" [(.unop .addr (.var "_PyBufferWrapper_Type"))]) (.seq (.ifElse (.binop .eq (.var "wrapper") (.int 0)) .nop .nop) (.seq (.assignField (.var "wrapper") "mv" (.var "ret")) (.seq (.assignField (.var "wrapper") "obj" (.call "_Py_NewRef" [(.var "self")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/typeobject.c"), (.int 11449), (.var "wrapper")])) (.seq (.assignField (.var "buffer") "obj" (.var "wrapper")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ret")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "flags_obj")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "wrapper")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "ret")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "flags_obj")])) (.ret (.unop .neg (.int 1)))))))))))))))))))))))) }

def c_Objects_typeobject_c_slot_bf_getbuffer_L11419_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_buffer : Nat) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_flags] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_bf_getbuffer_L11419_fn [a_self, (CVal.ptr o_buffer), a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_flags] h; let s_2 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__buffer__" [])), (CVal.opaque "init_list" [a_self, s_1.1]), (CVal.int 2)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "%T.__buffer__() must return a memoryview, not %T"), a_self, s_2.1] s_3.2; let s_5 := defaultCEnv "PyObject_GetBuffer" [s_2.1, (CVal.ptr o_buffer), a_flags] s_4.2; let s_6 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_slot_bf_getbuffer_L11419_fn [a_self, (CVal.ptr o_buffer), a_flags] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_slot_bf_getbuffer_L11419_fn [a_self, (CVal.ptr o_buffer), a_flags] h = (CVal.int 0))))

theorem c_Objects_typeobject_c_slot_bf_getbuffer_L11419_thm : c_Objects_typeobject_c_slot_bf_getbuffer_L11419_spec := by unfold c_Objects_typeobject_c_slot_bf_getbuffer_L11419_spec c_Objects_typeobject_c_slot_bf_getbuffer_L11419_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:11516-11572` (`releasebuffer_call_python`). -/
def c_Objects_typeobject_c_releasebuffer_call_python_L11516_fn : CFunc :=
  { name := "releasebuffer_call_python"
    pyFile := "Objects/typeobject.c"
    lineStart := 11516
    lineEnd := 11572
    params := ["self", "buffer"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.assignLocal "is_buffer_wrapper" (.binop .eq (.call "_Py_TYPE_impl" [(.field (.var "buffer") "obj")]) (.unop .addr (.var "_PyBufferWrapper_Type")))) (.seq (.ifElse (.var "is_buffer_wrapper") (.seq (.assignLocal "bw" (.field (.var "buffer") "obj")) (.seq (.ifElse (.binop .eq (.field (.var "bw") "mv") (.int 0)) .nop .nop) (.callAssign "mv" "_Py_NewRef" [(.field (.var "bw") "mv")]))) (.seq (.callAssign "mv" "PyMemoryView_FromBuffer" [(.var "buffer")]) (.seq (.ifElse (.binop .eq (.var "mv") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in bf_releasebuffer of %s"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")])) .nop) (.assignField (.var "mv") "flags" (.binop .bor (.field (.var "mv") "flags") (.int 32)))))) (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self"), (.var "mv")])) (.seq (.callAssign "ret" "vectorcall_method" [(.unop .addr (.opaque "_Py_ID:__release_buffer__" [])), (.var "stack"), (.int 2)]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in __release_buffer__ of %s"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")])) (.exprStmt (.call "Py_DECREF" [(.var "ret")]))) (.seq (.ifElse (.unop .not (.var "is_buffer_wrapper")) (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.var "mv"), (.unop .addr (.opaque "_Py_ID:release" []))]) (.ifElse (.binop .eq (.var "res") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in bf_releasebuffer of %s"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")])) (.exprStmt (.call "Py_DECREF" [(.var "res")])))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mv")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")]))))))))))) }

def c_Objects_typeobject_c_releasebuffer_call_python_L11516_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_buffer : Nat),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(s_1.2.fields o_buffer "obj")] s_1.2; let s_3 := defaultCEnv "_Py_NewRef" [(fieldVal s_2.2 (s_2.2.fields o_buffer "obj") "mv")] s_2.2; let s_4 := defaultCEnv "vectorcall_method" [(evalUnOp .addr (CVal.opaque "_Py_ID:__release_buffer__" [])), (CVal.opaque "init_list" [a_self, s_3.1]), (CVal.int 2)] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored in __release_buffer__ of %s"), (fieldVal s_5.2 s_5.1 "tp_name")] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_3.1] s_6.2; let s_8 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_7.2; (((evalBinOp .eq s_2.1 (evalUnOp .addr CVal.null))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 (s_2.2.fields o_buffer "obj") "mv") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalUnOp .not (evalBinOp .eq s_2.1 (evalUnOp .addr CVal.null)))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_releasebuffer_call_python_L11516_fn [a_self, (CVal.ptr o_buffer)] h).fields = (s_8.2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_releasebuffer_call_python_L11516_fn [a_self, (CVal.ptr o_buffer)] h).exc = (s_8.2).exc)))

theorem c_Objects_typeobject_c_releasebuffer_call_python_L11516_thm : c_Objects_typeobject_c_releasebuffer_call_python_L11516_spec := by unfold c_Objects_typeobject_c_releasebuffer_call_python_L11516_spec c_Objects_typeobject_c_releasebuffer_call_python_L11516_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:12290-12357` (`_PyType_InitSlotDefs`). -/
def c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_fn (fuel : Nat) : CFunc :=
  { name := "_PyType_InitSlotDefs"
    pyFile := "Objects/typeobject.c"
    lineStart := 12290
    lineEnd := 12357
    params := ["interp"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IsMainInterpreter" [(.var "interp")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "bytearray" (.int 0)) (.seq (.callAssign "cache" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "cache")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "idx" (.int 0)) (.seq (.seq (.assignLocal "p" (.var "slotdefs")) (.whileLoop fuel (.field (.var "p") "name_strobj") (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "cache"), (.field (.var "p") "name_strobj"), (.unop .addr (.var "bytearray"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.var "bytearray")) (.seq (.assignLocal "size" (.binop .mul (.opaque "sizeof_uint8_t" []) (.binop .add (.int 1) (.int 10)))) (.seq (.callAssign "bytearray" "PyByteArray_FromStringAndSize" [(.int 0), (.var "size")]) (.seq (.ifElse (.unop .not (.var "bytearray")) .nop .nop) (.seq (.callAssign "data" "PyByteArray_AS_STRING" [(.var "bytearray")]) (.seq (.assignIndex (.var "data") (.int 0) (.int 0)) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "cache"), (.field (.var "p") "name_strobj"), (.var "bytearray")]) (.int 0)) .nop .nop)))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "data" "PyByteArray_AS_STRING" [(.var "bytearray")]) (.seq (.assignIndex (.var "data") (.int 0) (.binop .add (.index (.var "data") (.int 0)) (.int 1))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignIndex (.var "data") (.index (.var "data") (.int 0)) (.var "idx")) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "bytearray"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))))))))))) (.exprStmt (.binop .add (.var "idx") (.int 1)))))) (.seq (.exprStmt (.call "memset" [(.var "slotdefs_dups"), (.unop .neg (.int 1)), (.opaque "sizeof_" [])])) (.seq (.assignLocal "pos" (.int 0)) (.seq (.assignLocal "key" (.int 0)) (.seq (.assignLocal "value" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "cache"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.callAssign "data" "PyByteArray_AS_STRING" [(.var "value")]) (.seq (.assignLocal "n" (.index (.var "data") (.int 0))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "idx" (.index (.var "data") (.binop .add (.var "i") (.int 1)))) (.exprStmt (.call "memcpy" [(.unop .addr (.index (.var "slotdefs_dups") (.var "idx"))), (.var "data"), (.binop .mul (.opaque "sizeof_uint8_t" []) (.binop .add (.var "n") (.int 1)))]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cache")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "bytearray")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cache")])) (.ret (.unop .neg (.int 1)))))))))))))))))) }

def c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_interp : CVal),
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [a_interp] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_fn (fuel + 2)) [a_interp] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [a_interp] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_fn (fuel + 2)) [a_interp] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_IsMainInterpreter" [a_interp] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; let s_3 := defaultCEnv "memset" [CVal.null, (evalUnOp .neg (CVal.int 1)), (CVal.opaque "sizeof_" [])] s_2.2; let s_4 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((fieldVal s_2.2 CVal.null "name_strobj")).truthy = false → (s_4.1).truthy = false → (callCFuncRet (c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_fn (fuel + 2)) [a_interp] h = (CVal.int 0))))

theorem c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_thm : c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_spec := by unfold c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_spec c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_fn; c_wp_v3

/-- Mirror of `Objects/typeobject.c:12919-12998` (`super_init_without_args`). -/
def c_Objects_typeobject_c_super_init_without_args_L12919_fn (fuel : Nat) : CFunc :=
  { name := "super_init_without_args"
    pyFile := "Objects/typeobject.c"
    lineStart := 12919
    lineEnd := 12998
    params := ["cframe", "type_p", "obj_p"]
    body := (.seq (.callAssign "co" "_PyFrame_GetCode" [(.var "cframe")]) (.seq (.ifElse (.binop .eq (.field (.var "co") "co_argcount") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "super(): no arguments")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "firstarg" "PyStackRef_AsPyObjectBorrow" [(.index (.call "_PyFrame_GetLocalsArray" [(.var "cframe")]) (.int 0))]) (.seq (.ifElse (.binop .eq (.var "firstarg") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "super(): arg[0] deleted")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.binop .band (.call "_PyLocals_GetKind" [(.field (.var "co") "co_localspluskinds"), (.int 0)]) (.int 64)) (.binop .ge (.binop .sub (.field (.var "cframe") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.var "cframe")])) (.int 0))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "firstarg" "PyCell_GetRef" [(.var "firstarg")]) (.ifElse (.binop .eq (.var "firstarg") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "super(): arg[0] deleted")])) (.ret (.unop .neg (.int 1)))) .nop)))) (.exprStmt (.call "Py_INCREF" [(.var "firstarg")]))) (.seq (.assignLocal "type" (.int 0)) (.seq (.callAssign "i" "PyUnstable_Code_GetFirstFree" [(.var "co")]) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "co") "co_nlocalsplus")) (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "name" (.index (.field (.field (.var "co") "co_localsplusnames") "ob_item") (.var "i"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.call "_PyUnicode_Equal" [(.var "name"), (.unop .addr (.opaque "_Py_ID:__class__" []))]) (.seq (.callAssign "cell" "PyStackRef_AsPyObjectBorrow" [(.index (.call "_PyFrame_GetLocalsArray" [(.var "cframe")]) (.var "i"))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "cell") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "cell"), (.unop .addr (.var "PyCell_Type"))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "super(): bad __class__ cell")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "firstarg")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "type" "PyCell_GetRef" [(.var "cell")]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "super(): empty __class__ cell")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "firstarg")])) (.ret (.unop .neg (.int 1))))) .nop) (.ifElse (.unop .not (.call "PyType_Check" [(.var "type")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "super(): __class__ is not a type (%s)"), (.field (.call "_Py_TYPE_impl" [(.var "type")]) "tp_name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "type")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "firstarg")])) (.ret (.unop .neg (.int 1)))))) .nop))))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "super(): __class__ cell not found")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "firstarg")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.var "type")) (.seq (.exprStmt (.var "firstarg")) (.ret (.int 0)))))))))))))) }

def c_Objects_typeobject_c_super_init_without_args_L12919_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_cframe : Nat) (a_type_p : CVal) (a_obj_p : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_cframe)] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "co_argcount") (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Objects_typeobject_c_super_init_without_args_L12919_fn (fuel + 2)) [(CVal.ptr o_cframe), a_type_p, a_obj_p] h).exc.isSome = true ∧ callCFuncRet (c_Objects_typeobject_c_super_init_without_args_L12919_fn (fuel + 2)) [(CVal.ptr o_cframe), a_type_p, a_obj_p] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(CVal.ptr o_cframe)] h; let s_2 := defaultCEnv "_PyFrame_GetLocalsArray" [(CVal.ptr o_cframe)] s_1.2; let s_3 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(indexVal s_1.2 s_2.1 (CVal.int 0))] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "co_argcount") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Objects_typeobject_c_super_init_without_args_L12919_fn (fuel + 2)) [(CVal.ptr o_cframe), a_type_p, a_obj_p] h).exc.isSome = true ∧ callCFuncRet (c_Objects_typeobject_c_super_init_without_args_L12919_fn (fuel + 2)) [(CVal.ptr o_cframe), a_type_p, a_obj_p] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_typeobject_c_super_init_without_args_L12919_thm : c_Objects_typeobject_c_super_init_without_args_L12919_spec := by unfold c_Objects_typeobject_c_super_init_without_args_L12919_spec c_Objects_typeobject_c_super_init_without_args_L12919_fn; c_wp_v3

/-- Mirror of `Objects/unicode_format.c:97-114` (`unicode_format_getnextarg`). -/
def c_Objects_unicode_format_c_unicode_format_getnextarg_L97_fn : CFunc :=
  { name := "unicode_format_getnextarg"
    pyFile := "Objects/unicode_format.c"
    lineStart := 97
    lineEnd := 114
    params := ["ctx", "allowone"]
    body := (.seq (.assignLocal "argidx" (.field (.var "ctx") "argidx")) (.seq (.ifElse (.binop .and (.binop .lt (.var "argidx") (.field (.var "ctx") "arglen")) (.binop .or (.var "allowone") (.binop .ge (.field (.var "ctx") "arglen") (.int 0)))) (.seq (.assignField (.var "ctx") "argidx" (.binop .add (.field (.var "ctx") "argidx") (.int 1))) (.ifElse (.binop .ge (.field (.var "ctx") "arglen") (.int 0)) (.ret (.call "PyTuple_GetItem" [(.field (.var "ctx") "args"), (.var "argidx")])) (.ifElse (.var "allowone") (.ret (.field (.var "ctx") "args")) .nop))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "not enough arguments for format string (got %zd)"), (.ite (.binop .lt (.field (.var "ctx") "arglen") (.int 0)) (.int 1) (.field (.var "ctx") "arglen"))])) (.ret (.int 0))))) }

def c_Objects_unicode_format_c_unicode_format_getnextarg_L97_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_allowone : CVal),
    (((evalBinOp .and (evalBinOp .lt (h.fields o_ctx "argidx") (h.fields o_ctx "arglen")) (evalBinOp .or a_allowone (evalBinOp .ge (h.fields o_ctx "arglen") (CVal.int 0))))).truthy = false → ((callCFuncHeap c_Objects_unicode_format_c_unicode_format_getnextarg_L97_fn [(CVal.ptr o_ctx), a_allowone] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicode_format_c_unicode_format_getnextarg_L97_fn [(CVal.ptr o_ctx), a_allowone] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .lt (h.fields o_ctx "argidx") (h.fields o_ctx "arglen")) (evalBinOp .or a_allowone (evalBinOp .ge (h.fields o_ctx "arglen") (CVal.int 0))))).truthy = true → ((evalBinOp .ge ((h.setField o_ctx "argidx" (evalBinOp .add (h.fields o_ctx "argidx") (CVal.int 1))).fields o_ctx "arglen") (CVal.int 0))).truthy = false → (a_allowone).truthy = false → ((callCFuncHeap c_Objects_unicode_format_c_unicode_format_getnextarg_L97_fn [(CVal.ptr o_ctx), a_allowone] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicode_format_c_unicode_format_getnextarg_L97_fn [(CVal.ptr o_ctx), a_allowone] h = (CVal.int 0)))

theorem c_Objects_unicode_format_c_unicode_format_getnextarg_L97_thm : c_Objects_unicode_format_c_unicode_format_getnextarg_L97_spec := by unfold c_Objects_unicode_format_c_unicode_format_getnextarg_L97_spec c_Objects_unicode_format_c_unicode_format_getnextarg_L97_fn; c_wp_v3

/-- Mirror of `Objects/unicode_formatter.c:1021-1081` (`get_locale_info`). -/
def c_Objects_unicode_formatter_c_get_locale_info_L1021_fn : CFunc :=
  { name := "get_locale_info"
    pyFile := "Objects/unicode_formatter.c"
    lineStart := 1021
    lineEnd := 1081
    params := ["type", "frac_type", "locale_info"]
    body := (.seq (.switch (.var "type") [(97, (.seq (.callAssign "lc" "localeconv" []) (.seq (.ifElse (.binop .lt (.call "_Py_GetLocaleconvNumeric" [(.var "lc"), (.unop .addr (.field (.var "locale_info") "decimal_point")), (.unop .addr (.field (.var "locale_info") "thousands_sep"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "locale_info") "grouping_buffer" (.call "_PyMem_Strdup" [(.field (.var "lc") "grouping")])) (.seq (.ifElse (.binop .eq (.field (.var "locale_info") "grouping_buffer") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "locale_info") "grouping" (.field (.var "locale_info") "grouping_buffer"))))))), (44, (.seq (.assignField (.var "locale_info") "thousands_sep" (.call "PyUnicode_FromOrdinal" [(.ite (.binop .eq (.var "type") (.int 44)) (.int 44) (.int 95))])) (.seq (.ifElse (.binop .or (.unop .not (.field (.var "locale_info") "decimal_point")) (.unop .not (.field (.var "locale_info") "thousands_sep"))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .ne (.var "type") (.int 96)) (.assignField (.var "locale_info") "grouping" (.str "\\003")) (.assignField (.var "locale_info") "grouping" (.str "\\004")))))), (0, (.seq (.assignField (.var "locale_info") "decimal_point" (.call "PyUnicode_FromOrdinal" [(.int 46)])) (.seq (.assignField (.var "locale_info") "thousands_sep" (.call "Py_GetConstant" [(.int 7)])) (.seq (.ifElse (.binop .or (.unop .not (.field (.var "locale_info") "decimal_point")) (.unop .not (.field (.var "locale_info") "thousands_sep"))) (.ret (.unop .neg (.int 1))) .nop) (.assignField (.var "locale_info") "grouping" (.var "no_grouping"))))))] .nop) (.seq (.ifElse (.binop .ne (.var "frac_type") (.int 0)) (.seq (.assignField (.var "locale_info") "frac_thousands_sep" (.call "PyUnicode_FromOrdinal" [(.ite (.binop .eq (.var "frac_type") (.int 44)) (.int 44) (.int 95))])) (.seq (.ifElse (.unop .not (.field (.var "locale_info") "frac_thousands_sep")) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.field (.var "locale_info") "grouping") (.var "no_grouping")) (.assignField (.var "locale_info") "grouping" (.str "\\003")) .nop))) (.assignField (.var "locale_info") "frac_thousands_sep" (.call "Py_GetConstant" [(.int 7)]))) (.ret (.int 0)))) }

def c_Objects_unicode_formatter_c_get_locale_info_L1021_spec : Prop :=
  ∀ (h : CHeap) (i_type : Int) (a_frac_type : CVal) (o_locale_info : Nat),
    (let s_1 := defaultCEnv "localeconv" [] h; let s_2 := defaultCEnv "_Py_GetLocaleconvNumeric" [s_1.1, (evalUnOp .addr (s_1.2.fields o_locale_info "decimal_point")), (evalUnOp .addr (s_1.2.fields o_locale_info "thousands_sep"))] s_1.2; (i_type = 97 → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicode_formatter_c_get_locale_info_L1021_fn [(CVal.int i_type), a_frac_type, (CVal.ptr o_locale_info)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "localeconv" [] h; let s_2 := defaultCEnv "_Py_GetLocaleconvNumeric" [s_1.1, (evalUnOp .addr (s_1.2.fields o_locale_info "decimal_point")), (evalUnOp .addr (s_1.2.fields o_locale_info "thousands_sep"))] s_1.2; let s_3 := defaultCEnv "_PyMem_Strdup" [(fieldVal s_2.2 s_1.1 "grouping")] s_2.2; (i_type = 97 → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq ((s_3.2.setField o_locale_info "grouping_buffer" s_3.1).fields o_locale_info "grouping_buffer") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unicode_formatter_c_get_locale_info_L1021_fn [(CVal.int i_type), a_frac_type, (CVal.ptr o_locale_info)] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicode_formatter_c_get_locale_info_L1021_fn [(CVal.int i_type), a_frac_type, (CVal.ptr o_locale_info)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_unicode_formatter_c_get_locale_info_L1021_thm : c_Objects_unicode_formatter_c_get_locale_info_L1021_spec := by unfold c_Objects_unicode_formatter_c_get_locale_info_L1021_spec c_Objects_unicode_formatter_c_get_locale_info_L1021_fn; c_wp_v3

/-- Mirror of `Objects/unicode_writer.c:66-86` (`_PyUnicodeWriter_Update`). -/
def c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_fn : CFunc :=
  { name := "_PyUnicodeWriter_Update"
    pyFile := "Objects/unicode_writer.c"
    lineStart := 66
    lineEnd := 86
    params := ["writer"]
    body := (.seq (.assignField (.var "writer") "maxchar" (.call "PyUnicode_MAX_CHAR_VALUE" [(.field (.var "writer") "buffer")])) (.seq (.assignField (.var "writer") "data" (.call "_PyUnicode_DATA" [(.field (.var "writer") "buffer")])) (.ifElse (.unop .not (.field (.var "writer") "readonly")) (.seq (.assignField (.var "writer") "kind" (.field (.field (.field (.var "writer") "buffer") "state") "kind")) (.assignField (.var "writer") "size" (.call "__cwp_PyUnicode_GET_LENGTH" [(.field (.var "writer") "buffer")]))) (.seq (.assignField (.var "writer") "kind" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.var "writer") "kind") (.int 1))])) (.assignField (.var "writer") "size" (.int 0))))))) }

def c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_spec : Prop :=
  ∀ (h : CHeap) (o_writer : Nat),
    (let s_1 := defaultCEnv "PyUnicode_MAX_CHAR_VALUE" [(h.fields o_writer "buffer")] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [((s_1.2.setField o_writer "maxchar" s_1.1).fields o_writer "buffer")] (s_1.2.setField o_writer "maxchar" s_1.1); (((evalUnOp .not ((s_2.2.setField o_writer "data" s_2.1).fields o_writer "readonly"))).truthy = false → ((callCFuncHeap c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_fn [(CVal.ptr o_writer)] h).fields = ((((s_2.2.setField o_writer "data" s_2.1).setField o_writer "kind" (CVal.int 0)).setField o_writer "size" (CVal.int 0))).fields ∧ (callCFuncHeap c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_fn [(CVal.ptr o_writer)] h).exc = ((((s_2.2.setField o_writer "data" s_2.1).setField o_writer "kind" (CVal.int 0)).setField o_writer "size" (CVal.int 0))).exc)))

theorem c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_thm : c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_spec := by unfold c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_spec c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_fn; c_wp_v3

def entries : List Entry := [
  { id := "c-wp-Objects-odictobject-c-OrderedDict-move-to-end-impl-L1340"
    pyFile := "Objects/odictobject.c"
    pyFns := ["OrderedDict_move_to_end_impl"]
    statement := "OrderedDict_move_to_end_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/odictobject.c:1340-1373"
    status := .proven
    prop := ``c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_spec
    thm := some ``c_Objects_odictobject_c_OrderedDict_move_to_end_impl_L1340_thm },
  { id := "c-wp-Objects-odictobject-c-mutablemapping-add-pairs-L2222"
    pyFile := "Objects/odictobject.c"
    pyFns := ["mutablemapping_add_pairs"]
    statement := "mutablemapping_add_pairs satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/odictobject.c:2222-2281"
    status := .proven
    prop := ``c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_spec
    thm := some ``c_Objects_odictobject_c_mutablemapping_add_pairs_L2222_thm },
  { id := "c-wp-Objects-sentinelobject-c-PySentinel-New-L93"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["PySentinel_New"]
    statement := "PySentinel_New satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/sentinelobject.c:93-122"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_PySentinel_New_L93_spec
    thm := some ``c_Objects_sentinelobject_c_PySentinel_New_L93_thm },
  { id := "c-wp-Objects-stringlib-codecs-h-stringlib-utf16-encode-L632"
    pyFile := "Objects/stringlib/codecs.h"
    pyFns := ["stringlib_utf16_encode"]
    statement := "stringlib_utf16_encode satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/stringlib/codecs.h:632-752"
    status := .proven
    prop := ``c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_spec
    thm := some ``c_Objects_stringlib_codecs_h_stringlib_utf16_encode_L632_thm },
  { id := "c-wp-Objects-stringlib-codecs-h-stringlib-utf32-encode-L769"
    pyFile := "Objects/stringlib/codecs.h"
    pyFns := ["stringlib_utf32_encode"]
    statement := "stringlib_utf32_encode satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/stringlib/codecs.h:769-840"
    status := .proven
    prop := ``c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_spec
    thm := some ``c_Objects_stringlib_codecs_h_stringlib_utf32_encode_L769_thm },
  { id := "c-wp-Objects-stringlib-count-h-stringlib-count-L12"
    pyFile := "Objects/stringlib/count.h"
    pyFns := ["stringlib_count"]
    statement := "stringlib_count satisfies exact postconditions on 4 branch path(s)"
    source := "Objects/stringlib/count.h:12-30"
    status := .proven
    prop := ``c_Objects_stringlib_count_h_stringlib_count_L12_spec
    thm := some ``c_Objects_stringlib_count_h_stringlib_count_L12_thm },
  { id := "c-wp-Objects-stringlib-replace-h-stringlib-replace-1char-inplace-L7"
    pyFile := "Objects/stringlib/replace.h"
    pyFns := ["stringlib_replace_1char_inplace"]
    statement := "stringlib_replace_1char_inplace satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/stringlib/replace.h:7-53"
    status := .proven
    prop := ``c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_spec
    thm := some ``c_Objects_stringlib_replace_h_stringlib_replace_1char_inplace_L7_thm },
  { id := "c-wp-Objects-typeobject-c-type-set-annotate-L2169"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_set_annotate"]
    statement := "type_set_annotate satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/typeobject.c:2169-2205"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_set_annotate_L2169_spec
    thm := some ``c_Objects_typeobject_c_type_set_annotate_L2169_thm },
  { id := "c-wp-Objects-typeobject-c-mro-invoke-L3631"
    pyFile := "Objects/typeobject.c"
    pyFns := ["mro_invoke"]
    statement := "mro_invoke satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/typeobject.c:3631-3670"
    status := .proven
    prop := ``c_Objects_typeobject_c_mro_invoke_L3631_spec
    thm := some ``c_Objects_typeobject_c_mro_invoke_L3631_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-slots-L4440"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_slots"]
    statement := "type_new_slots satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/typeobject.c:4440-4463"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_slots_L4440_spec
    thm := some ``c_Objects_typeobject_c_type_new_slots_L4440_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-set-name-L4517"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_set_name"]
    statement := "type_new_set_name satisfies exact postconditions on 3 branch path(s)"
    source := "Objects/typeobject.c:4517-4530"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_set_name_L4517_spec
    thm := some ``c_Objects_typeobject_c_type_new_set_name_L4517_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-set-ht-name-L4563"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_set_ht_name"]
    statement := "type_new_set_ht_name satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/typeobject.c:4563-4587"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_set_ht_name_L4563_spec
    thm := some ``c_Objects_typeobject_c_type_new_set_ht_name_L4563_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-descriptors-L4711"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_descriptors"]
    statement := "type_new_descriptors satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Objects/typeobject.c:4711-4787"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_descriptors_L4711_spec
    thm := some ``c_Objects_typeobject_c_type_new_descriptors_L4711_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-set-slots-L4791"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_set_slots"]
    statement := "type_new_set_slots satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/typeobject.c:4791-4805"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_set_slots_L4791_spec
    thm := some ``c_Objects_typeobject_c_type_new_set_slots_L4791_thm },
  { id := "c-wp-Objects-typeobject-c-type-new-get-bases-L5047"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_new_get_bases"]
    statement := "type_new_get_bases satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/typeobject.c:5047-5114"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_new_get_bases_L5047_spec
    thm := some ``c_Objects_typeobject_c_type_new_get_bases_L5047_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-LookupStackRefAndVersion-L6354"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_LookupStackRefAndVersion"]
    statement := "_PyType_LookupStackRefAndVersion satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/typeobject.c:6354-6434"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_spec
    thm := some ``c_Objects_typeobject_c__PyType_LookupStackRefAndVersion_L6354_thm },
  { id := "c-wp-Objects-typeobject-c-object-getstate-default-L7979"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object_getstate_default"]
    statement := "object_getstate_default satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/typeobject.c:7979-8101"
    status := .proven
    prop := ``c_Objects_typeobject_c_object_getstate_default_L7979_spec
    thm := some ``c_Objects_typeobject_c_object_getstate_default_L7979_thm },
  { id := "c-wp-Objects-typeobject-c-type-ready-set-base-L9109"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_ready_set_base"]
    statement := "type_ready_set_base satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/typeobject.c:9109-9135"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_ready_set_base_L9109_spec
    thm := some ``c_Objects_typeobject_c_type_ready_set_base_L9109_thm },
  { id := "c-wp-Objects-typeobject-c-slot-bf-getbuffer-L11419"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_bf_getbuffer"]
    statement := "slot_bf_getbuffer satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/typeobject.c:11419-11461"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_bf_getbuffer_L11419_spec
    thm := some ``c_Objects_typeobject_c_slot_bf_getbuffer_L11419_thm },
  { id := "c-wp-Objects-typeobject-c-releasebuffer-call-python-L11516"
    pyFile := "Objects/typeobject.c"
    pyFns := ["releasebuffer_call_python"]
    statement := "releasebuffer_call_python satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Objects/typeobject.c:11516-11572"
    status := .proven
    prop := ``c_Objects_typeobject_c_releasebuffer_call_python_L11516_spec
    thm := some ``c_Objects_typeobject_c_releasebuffer_call_python_L11516_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-InitSlotDefs-L12290"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_InitSlotDefs"]
    statement := "_PyType_InitSlotDefs satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Objects/typeobject.c:12290-12357"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_spec
    thm := some ``c_Objects_typeobject_c__PyType_InitSlotDefs_L12290_thm },
  { id := "c-wp-Objects-typeobject-c-super-init-without-args-L12919"
    pyFile := "Objects/typeobject.c"
    pyFns := ["super_init_without_args"]
    statement := "super_init_without_args satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Objects/typeobject.c:12919-12998"
    status := .proven
    prop := ``c_Objects_typeobject_c_super_init_without_args_L12919_spec
    thm := some ``c_Objects_typeobject_c_super_init_without_args_L12919_thm },
  { id := "c-wp-Objects-unicode-format-c-unicode-format-getnextarg-L97"
    pyFile := "Objects/unicode_format.c"
    pyFns := ["unicode_format_getnextarg"]
    statement := "unicode_format_getnextarg satisfies exact postconditions on 2 branch path(s)"
    source := "Objects/unicode_format.c:97-114"
    status := .proven
    prop := ``c_Objects_unicode_format_c_unicode_format_getnextarg_L97_spec
    thm := some ``c_Objects_unicode_format_c_unicode_format_getnextarg_L97_thm },
  { id := "c-wp-Objects-unicode-formatter-c-get-locale-info-L1021"
    pyFile := "Objects/unicode_formatter.c"
    pyFns := ["get_locale_info"]
    statement := "get_locale_info satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/unicode_formatter.c:1021-1081"
    status := .proven
    prop := ``c_Objects_unicode_formatter_c_get_locale_info_L1021_spec
    thm := some ``c_Objects_unicode_formatter_c_get_locale_info_L1021_thm },
  { id := "c-wp-Objects-unicode-writer-c-PyUnicodeWriter-Update-L66"
    pyFile := "Objects/unicode_writer.c"
    pyFns := ["_PyUnicodeWriter_Update"]
    statement := "_PyUnicodeWriter_Update satisfies exact postconditions on 1 branch path(s)"
    source := "Objects/unicode_writer.c:66-86"
    status := .proven
    prop := ``c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_spec
    thm := some ``c_Objects_unicode_writer_c__PyUnicodeWriter_Update_L66_thm }
]

end PyLean.CWP.CWave30g
