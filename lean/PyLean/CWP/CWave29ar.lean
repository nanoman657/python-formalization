import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29ar

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/optimizer_analysis.c:407-431` (`lookup_attr`). -/
def c_Python_optimizer_analysis_c_lookup_attr_L407_fn : CFunc :=
  { name := "lookup_attr"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 407
    lineEnd := 431
    params := ["ctx", "dependencies", "this_instr", "type", "name", "prefix", "suffix"]
    body := (.seq (.ifElse (.binop .and (.var "type") (.call "PyType_Check" [(.var "type")])) (.seq (.callAssign "lookup" "_PyType_Lookup" [(.var "type"), (.var "name")]) (.ifElse (.var "lookup") (.seq (.assignLocal "immortal" (.binop .or (.call "_Py_IsImmortal" [(.var "lookup")]) (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 8))))) (.seq (.ifElse (.binop .ne (.var "prefix") (.int 25)) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "prefix"), (.int 0), (.int 0)])) .nop) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.ite (.var "immortal") (.int 541) (.int 540)), (.int 0), (.var "lookup")])) (.seq (.ifElse (.binop .ne (.var "suffix") (.int 25)) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "suffix"), (.int 2), (.int 0)])) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 8))) (.int 0)) (.exprStmt (.call "watch_type" [(.var "type"), (.var "dependencies")])) .nop) (.ret (.call "_Py_uop_sym_new_const" [(.var "ctx"), (.var "lookup")]))))))) .nop)) .nop) (.ret (.call "_Py_uop_sym_new_not_null" [(.var "ctx")]))) }

def c_Python_optimizer_analysis_c_lookup_attr_L407_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_dependencies : CVal) (a_this_instr : CVal) (o_type : Nat) (a_name : CVal) (a_prefix : CVal) (a_suffix : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "_Py_uop_sym_new_not_null" [a_ctx] s_1.2; (((evalBinOp .and (CVal.ptr o_type) s_1.1)).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_lookup_attr_L407_fn [a_ctx, a_dependencies, a_this_instr, (CVal.ptr o_type), a_name, a_prefix, a_suffix] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "_PyType_Lookup" [(CVal.ptr o_type), a_name] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_new_not_null" [a_ctx] s_2.2; (((evalBinOp .and (CVal.ptr o_type) s_1.1)).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_lookup_attr_L407_fn [a_ctx, a_dependencies, a_this_instr, (CVal.ptr o_type), a_name, a_prefix, a_suffix] h = s_3.1)))

theorem c_Python_optimizer_analysis_c_lookup_attr_L407_thm : c_Python_optimizer_analysis_c_lookup_attr_L407_spec := by unfold c_Python_optimizer_analysis_c_lookup_attr_L407_spec c_Python_optimizer_analysis_c_lookup_attr_L407_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:459-500` (`lookup_super_attr`). -/
def c_Python_optimizer_analysis_c_lookup_super_attr_L459_fn : CFunc :=
  { name := "lookup_super_attr"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 459
    lineEnd := 500
    params := ["ctx", "dependencies", "this_instr", "su_type", "obj_type", "name", "immortal", "mortal", "suffix"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "su_type") (.int 0)) (.binop .eq (.var "obj_type") (.int 0))) (.ret (.call "_Py_uop_sym_new_not_null" [(.var "ctx")])) .nop) (.seq (.ifElse (.unop .not (.call "PyType_IsSubtype" [(.var "obj_type"), (.var "su_type")])) (.ret (.call "_Py_uop_sym_new_not_null" [(.var "ctx")])) .nop) (.seq (.callAssign "lookup" "_PySuper_LookupDescr" [(.var "su_type"), (.var "obj_type"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "lookup") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ret (.call "_Py_uop_sym_new_not_null" [(.var "ctx")]))) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.field (.call "__cwp_Py_TYPE" [(.var "lookup")]) "tp_flags") (.binop .shl (.int 1) (.int 17))) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "lookup")])) (.ret (.call "_Py_uop_sym_new_not_null" [(.var "ctx")]))) .nop) (.seq (.assignLocal "opcode" (.var "mortal")) (.seq (.ifElse (.binop .or (.call "_Py_IsImmortal" [(.var "lookup")]) (.binop .band (.field (.var "obj_type") "tp_flags") (.binop .shl (.int 1) (.int 8)))) (.assignLocal "opcode" (.var "immortal")) .nop) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 628), (.int 3), (.int 0)])) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 29), (.int 0), (.int 0)])) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 29), (.int 0), (.int 0)])) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "opcode"), (.int 0), (.var "lookup")])) (.seq (.ifElse (.binop .ne (.var "suffix") (.int 25)) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "suffix"), (.int 2), (.int 0)])) .nop) (.seq (.ifElse (.binop .eq (.binop .band (.field (.var "obj_type") "tp_flags") (.binop .shl (.int 1) (.int 8))) (.int 0)) (.seq (.exprStmt (.call "watch_type" [(.var "su_type"), (.var "dependencies")])) (.exprStmt (.call "watch_type" [(.var "obj_type"), (.var "dependencies")]))) .nop) (.ret (.call "_Py_uop_sym_new_const_steal" [(.var "ctx"), (.var "lookup")]))))))))))))))) }

def c_Python_optimizer_analysis_c_lookup_super_attr_L459_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_dependencies : CVal) (a_this_instr : CVal) (a_su_type : CVal) (o_obj_type : Nat) (a_name : CVal) (a_immortal : CVal) (a_mortal : CVal) (a_suffix : CVal),
    (let s_1 := defaultCEnv "_Py_uop_sym_new_not_null" [a_ctx] h; (((evalBinOp .or (evalBinOp .eq a_su_type (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_obj_type) (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_lookup_super_attr_L459_fn [a_ctx, a_dependencies, a_this_instr, a_su_type, (CVal.ptr o_obj_type), a_name, a_immortal, a_mortal, a_suffix] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyType_IsSubtype" [(CVal.ptr o_obj_type), a_su_type] h; let s_2 := defaultCEnv "_Py_uop_sym_new_not_null" [a_ctx] s_1.2; (((evalBinOp .or (evalBinOp .eq a_su_type (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_obj_type) (CVal.int 0)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_lookup_super_attr_L459_fn [a_ctx, a_dependencies, a_this_instr, a_su_type, (CVal.ptr o_obj_type), a_name, a_immortal, a_mortal, a_suffix] h = s_2.1)))

theorem c_Python_optimizer_analysis_c_lookup_super_attr_L459_thm : c_Python_optimizer_analysis_c_lookup_super_attr_L459_spec := by unfold c_Python_optimizer_analysis_c_lookup_super_attr_L459_spec c_Python_optimizer_analysis_c_lookup_super_attr_L459_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:724-798` (`remove_unneeded_uops`). -/
def c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_fn (fuel : Nat) : CFunc :=
  { name := "remove_unneeded_uops"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 724
    lineEnd := 798
    params := ["buffer", "buffer_size"]
    body := (.seq (.assignLocal "last_set_ip" (.unop .neg (.int 1))) (.seq (.assignLocal "may_have_escaped" (.int 1)) (.seq (.seq (.assignLocal "pc" (.int 0)) (.whileLoop fuel (.binop .lt (.var "pc") (.var "buffer_size")) (.seq (.seq (.assignLocal "opcode" (.field (.index (.var "buffer") (.var "pc")) "opcode")) (.switch (.var "opcode") [(618, (.assignLocal "may_have_escaped" (.int 0))), (301, (.seq (.assignField (.index (.var "buffer") (.var "pc")) "opcode" (.int 25)) (.assignLocal "last_set_ip" (.var "pc")))), (384, (.ifElse (.var "may_have_escaped") (.assignLocal "may_have_escaped" (.int 0)) (.assignField (.index (.var "buffer") (.var "pc")) "opcode" (.int 25)))), (300, .nop), (524, .nop)] .nop)) (.assignLocal "pc" (.binop .add (.var "pc") (.int 1)))))) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_buffer : Nat) (a_buffer_size : CVal),
    (((evalBinOp .lt (CVal.int 0) a_buffer_size)).truthy = false → ((callCFuncHeap (c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_fn (fuel + 2)) [(CVal.ptr o_buffer), a_buffer_size] h) = h)) ∧
    (((evalBinOp .lt (CVal.int 0) a_buffer_size)).truthy = true → (fieldVal h (h.arr o_buffer 0) "opcode") = CVal.int 618 → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_buffer_size)).truthy = false → ((callCFuncHeap (c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_fn (fuel + 2)) [(CVal.ptr o_buffer), a_buffer_size] h) = h)) ∧
    (((evalBinOp .lt (CVal.int 0) a_buffer_size)).truthy = true → (fieldVal h (h.arr o_buffer 0) "opcode") = CVal.int 300 → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_buffer_size)).truthy = false → ((callCFuncHeap (c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_fn (fuel + 2)) [(CVal.ptr o_buffer), a_buffer_size] h) = h))

theorem c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_thm : c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_spec := by unfold c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_spec c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:302-379` (`_Py_uop_sym_set_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_fn : CFunc :=
  { name := "_Py_uop_sym_set_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 302
    lineEnd := 379
    params := ["ctx", "ref", "typ"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.switch (.var "tag") [(2, (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void))), (7, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "cls") "type") (.var "typ")) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void))), (5, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "version") "version") (.field (.var "typ") "tp_version_tag")) (.seq (.assignField (.var "sym") "tag" (.int 7)) (.seq (.assignField (.field (.var "sym") "cls") "type" (.var "typ")) (.assignField (.field (.var "sym") "cls") "version" (.field (.var "typ") "tp_version_tag")))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (8, (.seq (.ifElse (.binop .ne (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "value") "value")]) (.var "typ")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "sym") "value") "value"))])) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) .nop) (.ret .void))), (9, (.seq (.ifElse (.binop .ne (.var "typ") (.unop .addr (.var "PyTuple_Type"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void))), (15, (.seq (.ifElse (.binop .ne (.var "typ") (.unop .addr (.var "PyGen_Type"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void))), (4, (.ret .void)), (13, (.seq (.ifElse (.binop .eq (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "recorded_value") "value")]) (.var "typ")) (.assignField (.field (.var "sym") "recorded_value") "known_type" (.int 1)) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (14, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "recorded_type") "type") (.var "typ")) (.seq (.assignField (.var "sym") "tag" (.int 7)) (.seq (.assignField (.field (.var "sym") "cls") "version" (.int 0)) (.assignField (.field (.var "sym") "cls") "type" (.var "typ")))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (3, (.seq (.assignField (.field (.var "sym") "cls") "version" (.int 0)) (.seq (.assignField (.field (.var "sym") "cls") "type" (.var "typ")) (.ret .void)))), (12, (.ret .void)), (11, (.seq (.ifElse (.binop .ne (.var "typ") (.unop .addr (.var "PyLong_Type"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void)))] .nop))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (o_typ : Nat),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 2 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_fn [a_ctx, a_ref, (CVal.ptr o_typ)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → ((evalBinOp .ne (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cls") "type") (CVal.ptr o_typ))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_fn [a_ctx, a_ref, (CVal.ptr o_typ)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → ((evalBinOp .ne (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cls") "type") (CVal.ptr o_typ))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_fn [a_ctx, a_ref, (CVal.ptr o_typ)] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:382-473` (`_Py_uop_sym_set_type_version`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_fn : CFunc :=
  { name := "_Py_uop_sym_set_type_version"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 382
    lineEnd := 473
    params := ["ctx", "ref", "version"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.callAssign "type" "_PyType_LookupByVersion" [(.var "version")]) (.seq (.ifElse (.var "type") (.exprStmt (.call "_Py_uop_sym_set_type" [(.var "ctx"), (.var "ref"), (.var "type")])) .nop) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0)))), (7, (.ifElse (.binop .ne (.field (.field (.field (.var "sym") "cls") "type") "tp_version_tag") (.var "version")) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0))) (.seq (.assignField (.field (.var "sym") "cls") "version" (.var "version")) (.ret (.int 1))))), (8, (.seq (.ifElse (.binop .ne (.field (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "value") "value")]) "tp_version_tag") (.var "version")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "sym") "value") "value"))])) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0)))) .nop) (.ret (.int 1)))), (9, (.seq (.ifElse (.binop .ne (.field (.var "PyTuple_Type") "tp_version_tag") (.var "version")) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0))) .nop) (.ret (.int 1)))), (15, (.seq (.ifElse (.binop .ne (.field (.var "PyGen_Type") "tp_version_tag") (.var "version")) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0))) .nop) (.ret (.int 1)))), (5, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "version") "version") (.var "version")) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0))) .nop) (.ret (.int 1)))), (4, (.ret (.int 0))), (3, (.seq (.assignField (.field (.var "sym") "version") "version" (.var "version")) (.ret (.int 1)))), (12, (.ret (.int 1))), (11, (.seq (.ifElse (.binop .ne (.var "version") (.field (.var "PyLong_Type") "tp_version_tag")) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0))) .nop) (.ret (.int 1)))), (13, (.ifElse (.binop .eq (.field (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "recorded_value") "value")]) "tp_version_tag") (.var "version")) (.seq (.assignField (.field (.var "sym") "recorded_value") "known_type" (.int 1)) (.seq (.assignField (.var "sym") "tag" (.int 7)) (.seq (.assignField (.field (.var "sym") "cls") "type" (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "recorded_value") "value")])) (.seq (.assignField (.field (.var "sym") "cls") "version" (.var "version")) (.ret (.int 1)))))) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0))))), (14, (.ifElse (.binop .eq (.field (.field (.field (.var "sym") "recorded_type") "type") "tp_version_tag") (.var "version")) (.seq (.assignField (.var "sym") "tag" (.int 7)) (.seq (.assignField (.field (.var "sym") "cls") "type" (.field (.field (.var "sym") "recorded_type") "type")) (.seq (.assignField (.field (.var "sym") "cls") "version" (.var "version")) (.ret (.int 1))))) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret (.int 0)))))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (a_version : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "_PyType_LookupByVersion" [a_version] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_set_type" [a_ctx, a_ref, s_2.1] s_2.2; ((s_2.1).truthy = true → (fieldVal s_3.2 s_1.1 "tag") = CVal.int 2 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_fn [a_ctx, a_ref, a_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "_PyType_LookupByVersion" [a_version] s_1.2; let s_3 := defaultCEnv "_Py_uop_sym_set_type" [a_ctx, a_ref, s_2.1] s_2.2; ((s_2.1).truthy = true → (fieldVal s_3.2 s_1.1 "tag") = CVal.int 9 → ((evalBinOp .ne (fieldVal s_3.2 CVal.null "tp_version_tag") a_version)).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_fn [a_ctx, a_ref, a_version] h = (CVal.int 0))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:476-577` (`_Py_uop_sym_set_const`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_fn (fuel : Nat) : CFunc :=
  { name := "_Py_uop_sym_set_const"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 476
    lineEnd := 577
    params := ["ctx", "ref", "const_val"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.switch (.var "tag") [(2, (.ret .void)), (7, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "cls") "type") (.call "__cwp_Py_TYPE" [(.var "const_val")])) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.var "const_val")])) (.ret .void)))), (8, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "value") "value") (.var "const_val")) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "sym") "value") "value"))])) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) .nop) (.ret .void))), (9, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "const_val"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "len" "_Py_uop_sym_tuple_length" [(.var "ref")]) (.ifElse (.binop .eq (.var "len") (.call "__cwp_PyTuple_GET_SIZE" [(.var "const_val")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "sym_item" "_Py_uop_sym_tuple_getitem" [(.var "ctx"), (.var "ref"), (.var "i")]) (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "const_val"), (.var "i")]) (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "sym_item"), (.var "item")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.var "const_val")])) (.ret .void))) .nop)) .nop) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void)))), (5, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "version") "version") (.field (.call "__cwp_Py_TYPE" [(.var "const_val")]) "tp_version_tag")) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.var "const_val")])) (.ret .void)))), (4, (.ret .void)), (13, (.ret .void)), (12, (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "const_val"), (.unop .addr (.var "PyBool_Type"))])) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.var "const_val")])) (.ret .void)))), (10, (.seq (.ifElse (.binop .or (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "const_val"), (.unop .addr (.var "PyBool_Type"))])) (.binop .and (.call "_Py_uop_sym_is_const" [(.var "ctx"), (.var "ref")]) (.binop .ne (.call "_Py_uop_sym_get_const" [(.var "ctx"), (.var "ref")]) (.var "const_val")))) (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void)) .nop) (.seq (.callAssign "value" "PyJitRef_Wrap" [(.binop .add (.call "allocation_base" [(.var "ctx")]) (.field (.field (.var "sym") "truthiness") "value"))]) (.seq (.callAssign "type" "_Py_uop_sym_get_type" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "const_val") (.ite (.field (.field (.var "sym") "truthiness") "invert") (.unop .addr (.bool false)) (.unop .addr (.bool true)))) (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "PyBool_Type"))) (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "value"), (.unop .addr (.bool true))])) .nop) (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "PyBool_Type"))) (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "value"), (.unop .addr (.bool false))])) (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "PyLong_Type"))) (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "value"), (.call "Py_GetConstant" [(.int 5)])])) (.ifElse (.binop .eq (.var "type") (.unop .addr (.var "PyUnicode_Type"))) (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "value"), (.call "Py_GetConstant" [(.int 7)])])) .nop)))) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.var "const_val")])) (.ret .void))))))), (11, (.seq (.ifElse (.call "_PyLong_CheckExactAndCompact" [(.var "const_val")]) (.exprStmt (.call "make_const" [(.var "sym"), (.var "const_val")])) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void)))] .nop))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (o_const_val : Nat),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 2 → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_fn (fuel + 2)) [a_ctx, a_ref, (CVal.ptr o_const_val)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 8 → ((evalBinOp .ne (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value") (CVal.ptr o_const_val))).truthy = true → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_fn (fuel + 2)) [a_ctx, a_ref, (CVal.ptr o_const_val)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 8 → ((evalBinOp .ne (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value") (CVal.ptr o_const_val))).truthy = false → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_fn (fuel + 2)) [a_ctx, a_ref, (CVal.ptr o_const_val)] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:673-705` (`_Py_uop_sym_get_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_fn : CFunc :=
  { name := "_Py_uop_sym_get_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 673
    lineEnd := 705
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, .nop), (13, (.seq (.ifElse (.field (.field (.var "sym") "recorded_value") "known_type") (.ret (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "recorded_value") "value")])) .nop) (.ret (.int 0)))), (7, (.ret (.field (.field (.var "sym") "cls") "type"))), (8, (.ret (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "value") "value")]))), (5, (.ret (.call "_PyType_LookupByVersion" [(.field (.field (.var "sym") "version") "version")]))), (9, (.ret (.unop .addr (.var "PyTuple_Type")))), (12, .nop), (11, (.ret (.unop .addr (.var "PyLong_Type"))))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_fn [a_ref] h = (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cls") "type")))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 13 → ((fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "recorded_value") "known_type")).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_fn [a_ref] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 2 → ((callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_fn [a_ref] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_fn [a_ref] h).exc = (s_1.2).exc)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:736-765` (`_Py_uop_sym_get_type_version`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_fn : CFunc :=
  { name := "_Py_uop_sym_get_type_version"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 736
    lineEnd := 765
    params := ["ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, .nop), (5, (.ret (.field (.field (.var "sym") "version") "version"))), (7, (.ret (.field (.field (.var "sym") "cls") "version"))), (8, (.ret (.field (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "value") "value")]) "tp_version_tag"))), (9, (.ret (.field (.var "PyTuple_Type") "tp_version_tag"))), (12, .nop), (11, (.ret (.field (.var "PyLong_Type") "tp_version_tag"))), (15, (.ret (.field (.var "PyGen_Type") "tp_version_tag")))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_spec : Prop :=
  ∀ (h : CHeap) (a_ref : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 9 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_fn [a_ref] h = (fieldVal s_1.2 CVal.null "tp_version_tag")))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_fn [a_ref] h = (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cls") "version")))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 5 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_fn [a_ref] h = (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "version") "version"))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_thm : c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_spec c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:845-899` (`_Py_uop_sym_truthiness`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_fn : CFunc :=
  { name := "_Py_uop_sym_truthiness"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 845
    lineEnd := 899
    params := ["ctx", "ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, .nop), (7, (.ret (.unop .neg (.int 1)))), (8, .nop), (9, (.ret (.binop .ne (.field (.field (.var "sym") "tuple") "length") (.int 0)))), (10, (.seq (.assignLocal "value" (.binop .add (.call "allocation_base" [(.var "ctx")]) (.field (.field (.var "sym") "truthiness") "value"))) (.seq (.callAssign "truthiness" "_Py_uop_sym_truthiness" [(.var "ctx"), (.call "PyJitRef_Wrap" [(.var "value")])]) (.seq (.ifElse (.binop .lt (.var "truthiness") (.int 0)) (.ret (.var "truthiness")) .nop) (.seq (.assignLocal "truthiness" (.binop .bxor (.var "truthiness") (.field (.field (.var "sym") "truthiness") "invert"))) (.seq (.exprStmt (.call "make_const" [(.var "sym"), (.ite (.var "truthiness") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])) (.ret (.var "truthiness"))))))))] .nop) (.seq (.assignLocal "value" (.field (.field (.var "sym") "value") "value")) (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.ret (.int 0)) .nop) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyLong_Type"))) (.ret (.unop .not (.call "_PyLong_IsZero" [(.var "value")]))) .nop) (.seq (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyUnicode_Type"))) (.ret (.binop .ne (.var "value") (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])))) .nop) (.seq (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyBool_Type"))) (.ret (.binop .eq (.var "value") (.unop .addr (.bool true)))) .nop) (.ret (.unop .neg (.int 1)))))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_fn [a_ctx, a_ref] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 2 → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_fn [a_ctx, a_ref] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 8 → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "value") "value") (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_fn [a_ctx, a_ref] h = (CVal.int 0))))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_thm : c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_spec c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:986-1034` (`_Py_uop_sym_set_compact_int`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_fn : CFunc :=
  { name := "_Py_uop_sym_set_compact_int"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 986
    lineEnd := 1034
    params := ["ctx", "ref"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.switch (.var "tag") [(2, (.ret .void)), (7, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "cls") "type") (.unop .addr (.var "PyLong_Type"))) (.assignField (.var "sym") "tag" (.int 11)) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (5, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "version") "version") (.field (.var "PyLong_Type") "tp_version_tag")) (.assignField (.var "sym") "tag" (.int 11)) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (8, (.seq (.ifElse (.unop .not (.call "_PyLong_CheckExactAndCompact" [(.field (.field (.var "sym") "value") "value")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "sym") "value") "value"))])) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) .nop) (.ret .void))), (9, (.ret .void)), (4, .nop), (13, (.ret .void))] .nop))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 2 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_fn [a_ctx, a_ref] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cls") "type") (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_fn [a_ctx, a_ref] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; ((fieldVal s_1.2 s_1.1 "tag") = CVal.int 7 → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "cls") "type") (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_fn [a_ctx, a_ref] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1056-1100` (`_Py_uop_sym_apply_predicate_narrowing`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_fn : CFunc :=
  { name := "_Py_uop_sym_apply_predicate_narrowing"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1056
    lineEnd := 1100
    params := ["ctx", "ref", "branch_is_true"]
    body := (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.ifElse (.binop .ne (.field (.var "sym") "tag") (.int 12)) (.ret .void) .nop) (.seq (.assignLocal "pred" (.field (.var "sym") "predicate")) (.seq (.callAssign "lhs_ref" "PyJitRef_Wrap" [(.binop .add (.call "allocation_base" [(.var "ctx")]) (.field (.var "pred") "lhs"))]) (.seq (.callAssign "rhs_ref" "PyJitRef_Wrap" [(.binop .add (.call "allocation_base" [(.var "ctx")]) (.field (.var "pred") "rhs"))]) (.seq (.callAssign "lhs_is_const" "_Py_uop_sym_is_const" [(.var "ctx"), (.var "lhs_ref")]) (.seq (.callAssign "rhs_is_const" "_Py_uop_sym_is_const" [(.var "ctx"), (.var "rhs_ref")]) (.seq (.ifElse (.binop .and (.unop .not (.var "lhs_is_const")) (.unop .not (.var "rhs_is_const"))) (.ret .void) .nop) (.seq (.assignLocal "narrow" (.int 0)) (.seq (.switch (.field (.var "pred") "kind") [(2, .nop), (3, .nop)] (.ret .void)) (.seq (.ifElse (.unop .not (.var "narrow")) (.ret .void) .nop) (.seq (.assignLocal "subject_ref" (.ite (.var "lhs_is_const") (.var "rhs_ref") (.var "lhs_ref"))) (.seq (.assignLocal "const_ref" (.ite (.var "lhs_is_const") (.var "lhs_ref") (.var "rhs_ref"))) (.seq (.callAssign "const_val" "_Py_uop_sym_get_const" [(.var "ctx"), (.var "const_ref")]) (.seq (.ifElse (.binop .eq (.var "const_val") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "_Py_uop_sym_set_const" [(.var "ctx"), (.var "subject_ref"), (.var "const_val")])) (.exprStmt (.call "__cwp_assert" [(.call "_Py_uop_sym_is_const" [(.var "ctx"), (.var "subject_ref")])])))))))))))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (a_branch_is_true : CVal),
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tag") (CVal.int 12))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_fn [a_ctx, a_ref, a_branch_is_true] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; let s_2 := defaultCEnv "allocation_base" [a_ctx] s_1.2; let s_3 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_2.1 (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "predicate") "lhs"))] s_2.2; let s_4 := defaultCEnv "allocation_base" [a_ctx] s_3.2; let s_5 := defaultCEnv "PyJitRef_Wrap" [(evalBinOp .add s_4.1 (fieldVal s_4.2 (fieldVal s_1.2 s_1.1 "predicate") "rhs"))] s_4.2; let s_6 := defaultCEnv "_Py_uop_sym_is_const" [a_ctx, s_3.1] s_5.2; let s_7 := defaultCEnv "_Py_uop_sym_is_const" [a_ctx, s_5.1] s_6.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tag") (CVal.int 12))).truthy = false → ((evalBinOp .and (evalUnOp .not s_6.1) (evalUnOp .not s_7.1))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_fn [a_ctx, a_ref, a_branch_is_true] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_thm : c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_spec c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1139-1206` (`_Py_uop_sym_set_recorded_value`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_fn : CFunc :=
  { name := "_Py_uop_sym_set_recorded_value"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1139
    lineEnd := 1206
    params := ["ctx", "ref", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret .void) .nop) (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void))), (4, (.ret .void)), (3, (.seq (.assignField (.field (.var "sym") "recorded_value") "known_type" (.int 0)) (.seq (.assignField (.field (.var "sym") "recorded_value") "value" (.var "value")) (.ret .void)))), (13, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "recorded_value") "value") (.var "value")) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void))), (14, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "recorded_type") "type") (.call "__cwp_Py_TYPE" [(.var "value")])) (.seq (.assignField (.var "sym") "tag" (.int 13)) (.seq (.assignField (.field (.var "sym") "recorded_value") "known_type" (.int 0)) (.assignField (.field (.var "sym") "recorded_value") "value" (.var "value")))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (7, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "cls") "type") (.call "__cwp_Py_TYPE" [(.var "value")])) (.seq (.assignField (.var "sym") "tag" (.int 13)) (.seq (.assignField (.field (.var "sym") "recorded_value") "known_type" (.int 1)) (.assignField (.field (.var "sym") "recorded_value") "value" (.var "value")))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (8, (.ret .void)), (5, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "version") "version") (.field (.call "__cwp_Py_TYPE" [(.var "value")]) "tp_version_tag")) (.seq (.assignField (.var "sym") "tag" (.int 13)) (.seq (.assignField (.field (.var "sym") "recorded_value") "known_type" (.int 1)) (.assignField (.field (.var "sym") "recorded_value") "value" (.var "value")))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (15, .nop)] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (o_value : Nat),
    (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_fn [a_ctx, a_ref, (CVal.ptr o_value)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → (fieldVal s_1.2 s_1.1 "tag") = CVal.int 2 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_fn [a_ctx, a_ref, (CVal.ptr o_value)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_Unwrap" [a_ref] h; (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → (fieldVal s_1.2 s_1.1 "tag") = CVal.int 4 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_fn [a_ctx, a_ref, (CVal.ptr o_value)] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1208-1267` (`_Py_uop_sym_set_recorded_gen_func`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_fn : CFunc :=
  { name := "_Py_uop_sym_set_recorded_gen_func"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1208
    lineEnd := 1267
    params := ["ctx", "ref", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyJitRef_IsNull" [(.var "ref")]))])) (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, .nop), (3, (.seq (.assignField (.field (.var "sym") "recorded_gen_func") "func" (.var "value")) (.ret .void))), (14, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "recorded_type") "type") (.unop .addr (.var "PyGen_Type"))) (.seq (.assignField (.var "sym") "tag" (.int 15)) (.assignField (.field (.var "sym") "recorded_gen_func") "func" (.var "value"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (7, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "cls") "type") (.unop .addr (.var "PyGen_Type"))) (.seq (.assignField (.var "sym") "tag" (.int 15)) (.assignField (.field (.var "sym") "recorded_gen_func") "func" (.var "value"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (5, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "version") "version") (.field (.var "PyGen_Type") "tp_version_tag")) (.seq (.assignField (.var "sym") "tag" (.int 15)) (.assignField (.field (.var "sym") "recorded_gen_func") "func" (.var "value"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (15, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "recorded_gen_func") "func") (.var "value")) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void)))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_fn [a_ctx, a_ref, a_value] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "PyJitRef_IsNull" [a_ref] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [a_ref] s_1.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (fieldVal s_2.2 s_2.1 "tag") = CVal.int 3 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_fn [a_ctx, a_ref, a_value] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyJitRef_IsNull" [a_ref] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [a_ref] s_1.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (fieldVal s_2.2 s_2.1 "tag") = CVal.int 7 → ((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "cls") "type") (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_fn [a_ctx, a_ref, a_value] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1270-1323` (`_Py_uop_sym_set_recorded_type`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_fn : CFunc :=
  { name := "_Py_uop_sym_set_recorded_type"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1270
    lineEnd := 1323
    params := ["ctx", "ref", "type"]
    body := (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_Check" [(.var "type")])])) (.seq (.callAssign "sym" "PyJitRef_Unwrap" [(.var "ref")]) (.seq (.assignLocal "tag" (.field (.var "sym") "tag")) (.seq (.switch (.var "tag") [(2, (.seq (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) (.ret .void))), (4, (.ret .void)), (3, (.seq (.assignField (.field (.var "sym") "recorded_type") "type" (.var "type")) (.ret .void))), (13, (.seq (.ifElse (.binop .ne (.call "__cwp_Py_TYPE" [(.field (.field (.var "sym") "recorded_value") "value")]) (.var "type")) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void))), (14, (.seq (.ifElse (.binop .ne (.field (.field (.var "sym") "recorded_type") "type") (.var "type")) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")])) .nop) (.ret .void))), (7, (.ret .void)), (8, (.ret .void)), (5, (.seq (.ifElse (.binop .eq (.field (.field (.var "sym") "version") "version") (.field (.var "type") "tp_version_tag")) (.seq (.assignField (.var "sym") "tag" (.int 7)) (.assignField (.field (.var "sym") "cls") "type" (.var "type"))) (.exprStmt (.call "sym_set_bottom" [(.var "ctx"), (.var "sym")]))) (.ret .void))), (9, .nop)] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_ref : CVal) (o_type : Nat),
    (((evalBinOp .eq (CVal.ptr o_type) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_fn [a_ctx, a_ref, (CVal.ptr o_type)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [a_ref] s_1.2; (((evalBinOp .eq (CVal.ptr o_type) (CVal.int 0))).truthy = false → (fieldVal s_2.2 s_2.1 "tag") = CVal.int 2 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_fn [a_ctx, a_ref, (CVal.ptr o_type)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "PyJitRef_Unwrap" [a_ref] s_1.2; (((evalBinOp .eq (CVal.ptr o_type) (CVal.int 0))).truthy = false → (fieldVal s_2.2 s_2.1 "tag") = CVal.int 4 → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_fn [a_ctx, a_ref, (CVal.ptr o_type)] h = CVal.void)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_fn; c_wp_loop

/-- Mirror of `Python/optimizer_symbols.c:1426-1453` (`_Py_uop_sym_set_stack_depth`). -/
def c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_fn (fuel : Nat) : CFunc :=
  { name := "_Py_uop_sym_set_stack_depth"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1426
    lineEnd := 1453
    params := ["ctx", "stack_depth", "current_sp"]
    body := (.seq (.assignLocal "frame" (.field (.var "ctx") "frame")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "frame") "stack") (.int 0))])) (.seq (.assignLocal "new_stack_pointer" (.binop .add (.field (.var "frame") "stack") (.var "stack_depth"))) (.seq (.ifElse (.binop .gt (.var "current_sp") (.var "new_stack_pointer")) (.seq (.assignField (.var "ctx") "done" (.int 1)) (.seq (.assignField (.var "ctx") "contradiction" (.int 1)) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .gt (.var "new_stack_pointer") (.field (.field (.var "ctx") "stack") "end")) (.seq (.assignField (.var "ctx") "done" (.int 1)) (.seq (.assignField (.var "ctx") "out_of_space" (.int 1)) (.ret (.int 0)))) .nop) (.seq (.assignLocal "delta" (.binop .sub (.var "new_stack_pointer") (.var "current_sp"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "delta") (.int 0))])) (.seq (.ifElse (.var "delta") (.seq (.seq (.assignLocal "p" (.binop .sub (.var "current_sp") (.int 1))) (.whileLoop fuel (.binop .ge (.var "p") (.field (.var "frame") "stack")) (.seq (.assignIndex (.var "p") (.var "delta") (.unop .deref (.var "p"))) (.assignLocal "p" (.binop .sub (.var "p") (.int 1)))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "delta")) (.seq (.assignIndex (.field (.var "frame") "stack") (.var "i") (.call "_Py_uop_sym_new_unknown" [(.var "ctx")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) .nop) (.ret (.var "new_stack_pointer")))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ctx : Nat) (a_stack_depth : CVal) (a_current_sp : CVal),
    (((evalBinOp .gt a_current_sp (evalBinOp .add (fieldVal h (h.fields o_ctx "frame") "stack") a_stack_depth))).truthy = false → ((evalBinOp .gt (evalBinOp .add (fieldVal h (h.fields o_ctx "frame") "stack") a_stack_depth) (fieldVal h (h.fields o_ctx "stack") "end"))).truthy = false → ((evalBinOp .sub (evalBinOp .add (fieldVal h (h.fields o_ctx "frame") "stack") a_stack_depth) a_current_sp)).truthy = false → (callCFuncRet (c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_fn (fuel + 2)) [(CVal.ptr o_ctx), a_stack_depth, a_current_sp] h = (evalBinOp .add (fieldVal h (h.fields o_ctx "frame") "stack") a_stack_depth)))

theorem c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_thm : c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_spec c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_fn; c_wp_loop

/-- Mirror of `Python/pathconfig.c:203-236` (`Py_SetPath`). -/
def c_Python_pathconfig_c_Py_SetPath_L203_fn : CFunc :=
  { name := "Py_SetPath"
    pyFile := "Python/pathconfig.c"
    lineStart := 203
    lineEnd := 236
    params := ["path"]
    body := (.seq (.ifElse (.binop .eq (.var "path") (.int 0)) (.seq (.exprStmt (.call "_PyPathConfig_ClearGlobal" [])) (.ret .void)) .nop) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "prefix")])) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "exec_prefix")])) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "stdlib_dir")])) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "module_search_path")])) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "calculated_module_search_path")])) (.seq (.assignField (.var "_Py_path_config") "prefix" (.call "_PyMem_DefaultRawWcsdup" [(.str "L\"\"")])) (.seq (.assignField (.var "_Py_path_config") "exec_prefix" (.call "_PyMem_DefaultRawWcsdup" [(.str "L\"\"")])) (.seq (.ifElse (.binop .ne (.field (.var "_Py_path_config") "home") (.int 0)) (.assignField (.var "_Py_path_config") "stdlib_dir" (.call "_PyMem_DefaultRawWcsdup" [(.field (.var "_Py_path_config") "home")])) (.assignField (.var "_Py_path_config") "stdlib_dir" (.call "_PyMem_DefaultRawWcsdup" [(.str "L\"\"")]))) (.seq (.assignField (.var "_Py_path_config") "module_search_path" (.call "_PyMem_DefaultRawWcsdup" [(.var "path")])) (.seq (.assignField (.var "_Py_path_config") "calculated_module_search_path" (.int 0)) (.ifElse (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "_Py_path_config") "prefix") (.int 0)) (.binop .eq (.field (.var "_Py_path_config") "exec_prefix") (.int 0))) (.binop .eq (.field (.var "_Py_path_config") "stdlib_dir") (.int 0))) (.binop .eq (.field (.var "_Py_path_config") "module_search_path") (.int 0))) (.exprStmt (.call "path_out_of_memory" [(.str "__func__")])) .nop)))))))))))) }

def c_Python_pathconfig_c_Py_SetPath_L203_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal),
    (((evalBinOp .eq a_path (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pathconfig_c_Py_SetPath_L203_fn [a_path] h = CVal.void))

theorem c_Python_pathconfig_c_Py_SetPath_L203_thm : c_Python_pathconfig_c_Py_SetPath_L203_spec := by unfold c_Python_pathconfig_c_Py_SetPath_L203_spec c_Python_pathconfig_c_Py_SetPath_L203_fn; c_wp_loop

/-- Mirror of `Python/pathconfig.c:352-477` (`_PyPathConfig_ComputeSysPath0`). -/
def c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_fn : CFunc :=
  { name := "_PyPathConfig_ComputeSysPath0"
    pyFile := "Python/pathconfig.c"
    lineStart := 352
    lineEnd := 477
    params := ["argv", "path0_p"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "argv") "length") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "argv0" (.index (.field (.var "argv") "items") (.int 0))) (.seq (.assignLocal "have_module_arg" (.binop .eq (.call "wcscmp" [(.var "argv0"), (.str "L\"-m\"")]) (.int 0))) (.seq (.assignLocal "have_script_arg" (.binop .and (.unop .not (.var "have_module_arg")) (.binop .ne (.call "wcscmp" [(.var "argv0"), (.str "L\"-c\"")]) (.int 0)))) (.seq (.assignLocal "path0" (.var "argv0")) (.seq (.assignLocal "n" (.int 0)) (.seq (.ifElse (.var "have_module_arg") (.seq (.ifElse (.unop .not (.call "_Py_wgetcwd" [(.var "fullpath"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "path0" (.var "fullpath")) (.callAssign "n" "wcslen" [(.var "path0")]))) .nop) (.seq (.assignLocal "nr" (.int 0)) (.seq (.ifElse (.var "have_script_arg") (.callAssign "nr" "_Py_wreadlink" [(.var "path0"), (.var "link"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))]) .nop) (.seq (.ifElse (.binop .gt (.var "nr") (.int 0)) (.seq (.assignIndex (.var "link") (.var "nr") (.int 0)) (.ifElse (.binop .eq (.index (.var "link") (.int 0)) (.int 47)) (.assignLocal "path0" (.var "link")) (.ifElse (.binop .eq (.call "wcschr" [(.var "link"), (.int 47)]) (.int 0)) .nop (.seq (.callAssign "q" "wcsrchr" [(.var "path0"), (.int 47)]) (.ifElse (.binop .eq (.var "q") (.int 0)) (.assignLocal "path0" (.var "link")) (.seq (.exprStmt (.call "wcsncpy" [(.var "path0copy"), (.var "path0"), (.int 4096)])) (.seq (.callAssign "q" "wcsrchr" [(.var "path0copy"), (.int 47)]) (.seq (.exprStmt (.call "wcsncpy" [(.binop .add (.var "q") (.int 1)), (.var "link"), (.int 4096)])) (.seq (.assignIndex (.var "q") (.binop .add (.int 4096) (.int 1)) (.int 0)) (.assignLocal "path0" (.var "path0copy"))))))))))) .nop) (.seq (.assignLocal "p" (.int 0)) (.seq (.ifElse (.var "have_script_arg") (.seq (.ifElse (.call "_Py_wrealpath" [(.var "path0"), (.var "fullpath"), (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))]) (.assignLocal "path0" (.var "fullpath")) .nop) (.callAssign "p" "wcsrchr" [(.var "path0"), (.int 47)])) .nop) (.seq (.ifElse (.binop .ne (.var "p") (.int 0)) (.seq (.assignLocal "n" (.binop .sub (.binop .add (.var "p") (.int 1)) (.var "path0"))) (.ifElse (.binop .gt (.var "n") (.int 1)) (.assignLocal "n" (.binop .sub (.var "n") (.int 1))) .nop)) .nop) (.seq (.callAssign "path0_obj" "PyUnicode_FromWideChar" [(.var "path0"), (.var "n")]) (.seq (.ifElse (.binop .eq (.var "path0_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.var "path0_obj")) (.ret (.int 1))))))))))))))))))) }

def c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_spec : Prop :=
  ∀ (h : CHeap) (o_argv : Nat) (a_path0_p : CVal),
    (((evalBinOp .eq (h.fields o_argv "length") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_fn [(CVal.ptr o_argv), a_path0_p] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "wcscmp" [(indexVal h (h.fields o_argv "items") (CVal.int 0)), (CVal.str "L\"-m\"")] h; let s_2 := defaultCEnv "wcscmp" [(indexVal h (h.fields o_argv "items") (CVal.int 0)), (CVal.str "L\"-c\"")] s_1.2; let s_3 := defaultCEnv "_Py_wgetcwd" [CVal.null, (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] s_2.2; (((evalBinOp .eq (h.fields o_argv "length") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_fn [(CVal.ptr o_argv), a_path0_p] h = (CVal.int 0))))

theorem c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_thm : c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_spec := by unfold c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_spec c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_fn; c_wp_loop

/-- Mirror of `Python/perf_jit_trampoline.c:429-524` (`perf_map_jit_init`). -/
def c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_fn : CFunc :=
  { name := "perf_map_jit_init"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 429
    lineEnd := 524
    params := []
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.seq (.ifElse (.binop .ne (.field (.var "perf_jit_map_state") "perf_map") (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.ret (.unop .addr (.var "perf_jit_map_state")))) .nop) (.seq (.callAssign "pid" "getpid" []) (.seq (.exprStmt (.call "snprintf" [(.var "filename"), (.binop .sub (.opaque "sizeof_" []) (.int 1)), (.str "/tmp/jit-%d.dump"), (.var "pid")])) (.seq (.callAssign "fd" "open" [(.var "filename"), (.binop .bor (.binop .bor (.int 64) (.int 512)) (.int 2)), (.int 438)]) (.seq (.ifElse (.binop .eq (.var "fd") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.ret (.int 0))) .nop) (.seq (.callAssign "page_size" "sysconf" [(.int 30)]) (.seq (.ifElse (.binop .eq (.var "page_size") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "close" [(.var "fd")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "perf_jit_map_state") "mapped_buffer" (.call "mmap" [(.int 0), (.var "page_size"), (.binop .bor (.int 1) (.int 4)), (.int 2), (.var "fd"), (.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "perf_jit_map_state") "mapped_buffer") (.unop .neg (.int 1))) (.seq (.assignField (.var "perf_jit_map_state") "mapped_buffer" (.int 0)) (.seq (.exprStmt (.call "close" [(.var "fd")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.call "_PyAnnotateMemoryMap" [(.field (.var "perf_jit_map_state") "mapped_buffer"), (.var "page_size"), (.str "cpython:perf_jit_trampoline")])) (.seq (.assignField (.var "perf_jit_map_state") "mapped_size" (.var "page_size")) (.seq (.assignField (.var "perf_jit_map_state") "perf_map" (.call "fdopen" [(.var "fd"), (.str "w+")])) (.seq (.ifElse (.binop .eq (.field (.var "perf_jit_map_state") "perf_map") (.int 0)) (.seq (.exprStmt (.call "close" [(.var "fd")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "setvbuf" [(.field (.var "perf_jit_map_state") "perf_map"), (.int 0), (.int 0), (.binop .mul (.int 2) (.binop .mul (.int 1024) (.int 1024)))])) (.seq (.exprStmt (.call "perf_map_jit_write_header" [(.var "pid"), (.field (.var "perf_jit_map_state") "perf_map")])) (.seq (.assignField (.var "perf_jit_map_state") "code_id" (.int 0)) (.seq (.assignField (.var "perf_jit_map_state") "build_id_salt" (.binop .bxor (.binop .shl (.var "pid") (.int 32)) (.call "get_current_monotonic_ticks" []))) (.seq (.callAssign "eh_frame_size" "_PyJitUnwind_EhFrameSize" [(.int 0)]) (.seq (.assignLocal "unwind_data_size" (.binop .add (.opaque "sizeof_EhFrameHeader" []) (.var "eh_frame_size"))) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_padding" (.binop .band (.binop .add (.var "unwind_data_size") (.binop .sub (.int 16) (.int 1))) (.unop .bnot (.binop .sub (.int 16) (.int 1))))) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_alignment" (.int 32)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.ret (.unop .addr (.var "perf_jit_map_state")))))))))))))))))))))))))) }

def c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "map_lock"))] h; (((evalBinOp .ne (fieldVal s_1.2 CVal.null "perf_map") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_fn [] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h CVal.null "map_lock"))] h; let s_2 := defaultCEnv "getpid" [] s_1.2; let s_3 := defaultCEnv "snprintf" [CVal.null, (evalBinOp .sub (CVal.opaque "sizeof_" []) (CVal.int 1)), (CVal.str "/tmp/jit-%d.dump"), s_2.1] s_2.2; let s_4 := defaultCEnv "open" [CVal.null, (evalBinOp .bor (evalBinOp .bor (CVal.int 64) (CVal.int 512)) (CVal.int 2)), (CVal.int 438)] s_3.2; (((evalBinOp .ne (fieldVal s_1.2 CVal.null "perf_map") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_fn [] h = (CVal.int 0))))

theorem c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_thm : c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_spec := by unfold c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_spec c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_fn; c_wp_loop

/-- Mirror of `Python/perf_jit_trampoline.c:537-719` (`perf_map_jit_write_entry_with_name`). -/
def c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_fn (fuel : Nat) : CFunc :=
  { name := "perf_map_jit_write_entry_with_name"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 537
    lineEnd := 719
    params := ["state", "code_addr", "code_size", "entry", "filename"]
    body := (.seq (.callAssign "ret" "perf_map_jit_init" []) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.ret .void) .nop) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) (.assignLocal "entry" (.str "")) .nop) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.assignLocal "filename" (.str "")) .nop) (.seq (.assignLocal "perf_map_entry_size" (.binop .add (.call "snprintf" [(.int 0), (.int 0), (.str "py::%s:%s"), (.var "entry"), (.var "filename")]) (.int 1))) (.seq (.callAssign "perf_map_entry" "PyMem_RawMalloc" [(.var "perf_map_entry_size")]) (.seq (.ifElse (.binop .eq (.var "perf_map_entry") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "snprintf" [(.var "perf_map_entry"), (.var "perf_map_entry_size"), (.str "py::%s:%s"), (.var "entry"), (.var "filename")])) (.seq (.callAssign "name_length" "strlen" [(.var "perf_map_entry")]) (.seq (.assignLocal "base" (.var "code_addr")) (.seq (.assignLocal "size" (.var "code_size")) (.seq (.callAssign "eh_frame_size" "_PyJitUnwind_BuildEhFrame" [(.var "buffer"), (.opaque "sizeof_" []), (.var "code_addr"), (.var "code_size"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "eh_frame_size") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "perf_map_entry")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.seq (.assignField (.field (.var "ev2") "base") "event" (.int 4)) (.seq (.assignField (.field (.var "ev2") "base") "time_stamp" (.call "get_current_monotonic_ticks" [])) (.seq (.assignField (.var "ev2") "unwind_data_size" (.binop .add (.opaque "sizeof_EhFrameHeader" []) (.var "eh_frame_size"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "ev2") "eh_frame_hdr_size" (.opaque "sizeof_EhFrameHeader" [])) (.seq (.assignField (.var "ev2") "mapped_size" (.binop .band (.binop .add (.field (.var "ev2") "unwind_data_size") (.binop .sub (.int 16) (.int 1))) (.unop .bnot (.binop .sub (.int 16) (.int 1))))) (.seq (.assignLocal "content_size" (.binop .add (.binop .add (.opaque "sizeof_" []) (.opaque "sizeof_EhFrameHeader" [])) (.var "eh_frame_size"))) (.seq (.assignLocal "padding_size" (.binop .sub (.binop .band (.binop .add (.var "content_size") (.binop .sub (.int 8) (.int 1))) (.unop .bnot (.binop .sub (.int 8) (.int 1)))) (.var "content_size"))) (.seq (.assignField (.field (.var "ev2") "base") "size" (.binop .add (.var "content_size") (.var "padding_size"))) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.unop .addr (.var "ev2")), (.opaque "sizeof_" [])])) (.seq (.assignField (.var "f") "version" (.int 1)) (.seq (.assignField (.var "f") "eh_frame_ptr_enc" (.binop .bor (.int 11) (.int 16))) (.seq (.assignField (.var "f") "fde_count_enc" (.int 3)) (.seq (.assignField (.var "f") "table_enc" (.binop .bor (.int 11) (.int 48))) (.seq (.assignField (.var "f") "eh_frame_ptr" (.unop .neg (.binop .add (.var "eh_frame_size") (.binop .mul (.int 4) (.opaque "sizeof_unsigned_char" []))))) (.seq (.assignField (.var "f") "eh_fde_count" (.int 1)) (.seq (.assignField (.var "f") "from" (.unop .neg (.binop .add (.binop .band (.binop .add (.var "code_size") (.binop .sub (.int 8) (.int 1))) (.unop .bnot (.binop .sub (.int 8) (.int 1)))) (.var "eh_frame_size")))) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "cie_payload_size")), (.var "buffer"), (.opaque "sizeof_" [])])) (.seq (.assignLocal "cie_size" (.binop .add (.opaque "sizeof_" []) (.var "cie_payload_size"))) (.seq (.assignField (.var "f") "to" (.unop .neg (.binop .sub (.var "eh_frame_size") (.var "cie_size")))) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.var "buffer"), (.var "eh_frame_size")])) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.unop .addr (.var "f")), (.opaque "sizeof_" [])])) (.seq (.assignLocal "padding_bytes" (.str "\\000\\000\\000\\000\\000\\000\\000\\000")) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.unop .addr (.var "padding_bytes")), (.var "padding_size")])) (.seq (.assignField (.field (.var "ev") "base") "event" (.int 0)) (.seq (.assignField (.field (.var "ev") "base") "size" (.binop .add (.binop .add (.opaque "sizeof_" []) (.binop .add (.var "name_length") (.int 1))) (.var "size"))) (.seq (.assignField (.field (.var "ev") "base") "time_stamp" (.call "get_current_monotonic_ticks" [])) (.seq (.assignField (.var "ev") "process_id" (.call "getpid" [])) (.seq (.assignField (.var "ev") "thread_id" (.call "syscall" [(.int 186)])) (.seq (.assignField (.var "ev") "vma" (.var "base")) (.seq (.assignField (.var "ev") "code_address" (.var "base")) (.seq (.assignField (.var "ev") "code_size" (.var "size")) (.seq (.assignField (.var "perf_jit_map_state") "code_id" (.binop .add (.field (.var "perf_jit_map_state") "code_id") (.int 1))) (.seq (.assignField (.var "ev") "code_id" (.field (.var "perf_jit_map_state") "code_id")) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.unop .addr (.var "ev")), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.var "perf_map_entry"), (.binop .add (.var "name_length") (.int 1))])) (.seq (.assignLocal "marker" (.binop .bxor (.binop .bxor (.field (.var "perf_jit_map_state") "build_id_salt") (.binop .shl (.field (.var "perf_jit_map_state") "code_id") (.int 32))) (.var "code_size"))) (.seq (.ifElse (.binop .ge (.var "size") (.opaque "sizeof_" [])) (.seq (.assignLocal "prefix" (.binop .sub (.var "size") (.opaque "sizeof_" []))) (.seq (.exprStmt (.call "perf_map_jit_write_fully" [(.var "base"), (.var "prefix")])) (.exprStmt (.call "perf_map_jit_write_fully" [(.unop .addr (.var "marker")), (.opaque "sizeof_" [])])))) (.ifElse (.binop .gt (.var "size") (.int 0)) (.seq (.exprStmt (.call "memcpy" [(.var "tmp"), (.var "base"), (.var "size")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.assignIndex (.var "tmp") (.var "i") (.binop .bxor (.index (.var "tmp") (.var "i")) (.binop .shr (.var "marker") (.binop .mul (.var "i") (.int 8))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "perf_map_jit_write_fully" [(.var "tmp"), (.var "size")])))) .nop)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "perf_jit_map_state") "map_lock"))])) (.exprStmt (.call "PyMem_RawFree" [(.var "perf_map_entry")]))))))))))))))))))))))))))))))))))))))))))))))))))))))) }

def c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_code_addr : CVal) (a_code_size : CVal) (a_entry : CVal) (a_filename : CVal),
    (let s_1 := defaultCEnv "perf_map_jit_init" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_fn (fuel + 2)) [a_state, a_code_addr, a_code_size, a_entry, a_filename] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "perf_map_jit_init" [] h; let s_2 := defaultCEnv "snprintf" [(CVal.int 0), (CVal.int 0), (CVal.str "py::%s:%s"), (CVal.str ""), a_filename] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_entry (CVal.int 0))).truthy = true → ((evalBinOp .eq a_filename (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_fn (fuel + 2)) [a_state, a_code_addr, a_code_size, a_entry, a_filename] h = CVal.void)))

theorem c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_thm : c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_spec := by unfold c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_spec c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_fn; c_wp_loop

/-- Mirror of `Python/perf_jit_trampoline.c:744-765` (`perf_map_jit_write_entry`). -/
def c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_fn : CFunc :=
  { name := "perf_map_jit_write_entry"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 744
    lineEnd := 765
    params := ["state", "code_addr", "code_size", "co"]
    body := (.seq (.assignLocal "entry" (.str "")) (.seq (.assignLocal "filename" (.str "")) (.seq (.ifElse (.binop .ne (.var "co") (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "co") "co_qualname") (.int 0)) (.seq (.callAssign "entry" "PyUnicode_AsUTF8" [(.field (.var "co") "co_qualname")]) (.ifElse (.binop .eq (.var "entry") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop)) .nop) (.ifElse (.binop .ne (.field (.var "co") "co_filename") (.int 0)) (.seq (.callAssign "filename" "PyUnicode_AsUTF8" [(.field (.var "co") "co_filename")]) (.ifElse (.binop .eq (.var "filename") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop)) .nop)) .nop) (.exprStmt (.call "perf_map_jit_write_entry_with_name" [(.var "state"), (.var "code_addr"), (.var "code_size"), (.var "entry"), (.var "filename")]))))) }

def c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_code_addr : CVal) (a_code_size : CVal) (o_co : Nat),
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_co "co_filename")] h; (((evalBinOp .ne (CVal.ptr o_co) (CVal.int 0))).truthy = true → ((evalBinOp .ne (h.fields o_co "co_qualname") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_co "co_filename") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_fn [a_state, a_code_addr, a_code_size, (CVal.ptr o_co)] h).exc = none))) ∧
    (let s_1 := defaultCEnv "perf_map_jit_write_entry_with_name" [a_state, a_code_addr, a_code_size, (CVal.str ""), (CVal.str "")] h; (((evalBinOp .ne (CVal.ptr o_co) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_fn [a_state, a_code_addr, a_code_size, (CVal.ptr o_co)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_fn [a_state, a_code_addr, a_code_size, (CVal.ptr o_co)] h).exc = (s_1.2).exc)))

theorem c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_thm : c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_spec := by unfold c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_spec c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:230-248` (`perf_trampoline_code_watcher`). -/
def c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_fn : CFunc :=
  { name := "perf_trampoline_code_watcher"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 230
    lineEnd := 248
    params := ["event", "co"]
    body := (.seq (.ifElse (.binop .ne (.var "event") (.int 1)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "f" (.int 0)) (.seq (.callAssign "ret" "_PyCode_GetExtra" [(.var "co"), (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index"), (.unop .addr (.var "f"))]) (.seq (.ifElse (.binop .or (.binop .ne (.var "ret") (.int 0)) (.binop .eq (.var "f") (.int 0))) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount" (.binop .sub (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount") (.int 0)) (.exprStmt (.call "perf_trampoline_reset_state" [])) .nop) (.ret (.int 0))))))))) }

def c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_spec : Prop :=
  ∀ (h : CHeap) (a_event : CVal) (a_co : CVal),
    (((evalBinOp .ne a_event (CVal.int 1))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_fn [a_event, a_co] h = (CVal.int 0))) ∧
    (((evalBinOp .ne a_event (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index") (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_fn [a_event, a_co] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyCode_GetExtra" [a_co, (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index"), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .ne a_event (CVal.int 1))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_fn [a_event, a_co] h = (CVal.int 0))))

theorem c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_thm : c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_spec := by unfold c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_spec c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:251-278` (`perf_map_write_entry`). -/
def c_Python_perf_trampoline_c_perf_map_write_entry_L251_fn : CFunc :=
  { name := "perf_map_write_entry"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 251
    lineEnd := 278
    params := ["state", "code_addr", "code_size", "co"]
    body := (.seq (.assignLocal "entry" (.str "")) (.seq (.ifElse (.binop .ne (.field (.var "co") "co_qualname") (.int 0)) (.seq (.callAssign "entry" "PyUnicode_AsUTF8" [(.field (.var "co") "co_qualname")]) (.ifElse (.binop .eq (.var "entry") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "entry" (.str ""))) .nop)) .nop) (.seq (.assignLocal "filename" (.str "")) (.seq (.ifElse (.binop .ne (.field (.var "co") "co_filename") (.int 0)) (.seq (.callAssign "filename" "PyUnicode_AsUTF8" [(.field (.var "co") "co_filename")]) (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "filename" (.str ""))) .nop)) .nop) (.seq (.assignLocal "perf_map_entry_size" (.binop .add (.call "snprintf" [(.int 0), (.int 0), (.str "py::%s:%s"), (.var "entry"), (.var "filename")]) (.int 1))) (.seq (.callAssign "perf_map_entry" "PyMem_RawMalloc" [(.var "perf_map_entry_size")]) (.seq (.ifElse (.binop .eq (.var "perf_map_entry") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "snprintf" [(.var "perf_map_entry"), (.var "perf_map_entry_size"), (.str "py::%s:%s"), (.var "entry"), (.var "filename")])) (.seq (.exprStmt (.call "PyUnstable_WritePerfMapEntry" [(.var "code_addr"), (.var "code_size"), (.var "perf_map_entry")])) (.exprStmt (.call "PyMem_RawFree" [(.var "perf_map_entry")]))))))))))) }

def c_Python_perf_trampoline_c_perf_map_write_entry_L251_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_code_addr : CVal) (a_code_size : CVal) (o_co : Nat),
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_co "co_qualname")] h; let s_2 := defaultCEnv "snprintf" [(CVal.int 0), (CVal.int 0), (CVal.str "py::%s:%s"), (CVal.str ""), (CVal.str "")] (s_1.2.setExc none); let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; (((evalBinOp .ne (h.fields o_co "co_qualname") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne ((s_1.2.setExc none).fields o_co "co_filename") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_perf_trampoline_c_perf_map_write_entry_L251_fn [a_state, a_code_addr, a_code_size, (CVal.ptr o_co)] h).exc = none)))

theorem c_Python_perf_trampoline_c_perf_map_write_entry_L251_thm : c_Python_perf_trampoline_c_perf_map_write_entry_L251_spec := by unfold c_Python_perf_trampoline_c_perf_map_write_entry_L251_spec c_Python_perf_trampoline_c_perf_map_write_entry_L251_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:328-395` (`new_code_arena`). -/
def c_Python_perf_trampoline_c_new_code_arena_L328_fn (fuel : Nat) : CFunc :=
  { name := "new_code_arena"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 328
    lineEnd := 395
    params := []
    body := (.seq (.assignLocal "mem_size" (.binop .mul (.int 4096) (.int 16))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .mod (.var "mem_size") (.call "sysconf" [(.int 30)])) (.int 0))])) (.seq (.callAssign "memory" "mmap" [(.int 0), (.var "mem_size"), (.binop .bor (.int 1) (.int 2)), (.binop .bor (.int 2) (.int 32)), (.unop .neg (.int 1)), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "memory") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Failed to create new mmap for perf trampoline")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "status" (.int (-1))) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.exprStmt (.call "_PyAnnotateMemoryMap" [(.var "memory"), (.var "mem_size"), (.str "cpython:perf_trampoline")])) (.seq (.assignLocal "start" (.unop .addr (.var "_Py_trampoline_func_start"))) (.seq (.assignLocal "end" (.unop .addr (.var "_Py_trampoline_func_end"))) (.seq (.assignLocal "code_size" (.binop .sub (.var "end") (.var "start"))) (.seq (.assignLocal "unaligned_size" (.binop .add (.var "code_size") (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_padding"))) (.seq (.callAssign "chunk_size" "round_up" [(.var "unaligned_size"), (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_alignment")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .mod (.var "chunk_size") (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "code_alignment")) (.int 0))])) (.seq (.assignLocal "n_copies" (.binop .div (.var "mem_size") (.var "chunk_size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n_copies")) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.var "memory") (.binop .mul (.var "i") (.var "chunk_size"))), (.var "start"), (.binop .mul (.var "code_size") (.opaque "sizeof_char" []))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "res" "mprotect" [(.var "memory"), (.var "mem_size"), (.binop .bor (.int 1) (.int 4))]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.call "munmap" [(.var "memory"), (.var "mem_size")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Failed to set mmap for perf trampoline to PROT_READ | PROT_EXEC")])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.callAssign "new_arena" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof_code_arena_t" [])]) (.seq (.ifElse (.binop .eq (.var "new_arena") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.seq (.exprStmt (.call "munmap" [(.var "memory"), (.var "mem_size")])) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Failed to allocate new code arena struct for perf trampoline")])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.assignField (.var "new_arena") "start_addr" (.var "memory")) (.seq (.assignField (.var "new_arena") "current_addr" (.var "memory")) (.seq (.assignField (.var "new_arena") "size" (.var "mem_size")) (.seq (.assignField (.var "new_arena") "size_left" (.var "mem_size")) (.seq (.assignField (.var "new_arena") "code_size" (.var "code_size")) (.seq (.assignField (.var "new_arena") "prev" (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena")) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena" (.var "new_arena")) (.ret (.int 0)))))))))))))))))))))))))) }

def c_Python_perf_trampoline_c_new_code_arena_L328_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "sysconf" [(CVal.int 30)] h; let s_2 := defaultCEnv "mmap" [(CVal.int 0), (evalBinOp .mul (CVal.int 4096) (CVal.int 16)), (evalBinOp .bor (CVal.int 1) (CVal.int 2)), (evalBinOp .bor (CVal.int 2) (CVal.int 32)), (evalUnOp .neg (CVal.int 1)), (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_perf_trampoline_c_new_code_arena_L328_fn (fuel + 2)) [] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_perf_trampoline_c_new_code_arena_L328_thm : c_Python_perf_trampoline_c_new_code_arena_L328_spec := by unfold c_Python_perf_trampoline_c_new_code_arena_L328_spec c_Python_perf_trampoline_c_new_code_arena_L328_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:438-471` (`py_trampoline_evaluator`). -/
def c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_fn : CFunc :=
  { name := "py_trampoline_evaluator"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 438
    lineEnd := 471
    params := ["ts", "frame", "throw"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "status") (.int (-1))) (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "status") (.int 0))) .nop .nop) (.seq (.callAssign "co" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.assignLocal "f" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index") (.unop .neg (.int 1)))])) (.seq (.callAssign "ret" "_PyCode_GetExtra" [(.var "co"), (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index"), (.unop .addr (.var "f"))]) (.seq (.ifElse (.binop .or (.binop .ne (.var "ret") (.int 0)) (.binop .eq (.var "f") (.int 0))) (.seq (.callAssign "new_trampoline" "compile_trampoline" []) (.seq (.ifElse (.binop .eq (.var "new_trampoline") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "write_state" [(.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state"), (.var "new_trampoline"), (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") "code_size"), (.var "co")])) (.seq (.exprStmt (.call "_PyCode_SetExtra" [(.var "co"), (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index"), (.var "new_trampoline")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount" (.binop .add (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount") (.int 1))) (.assignLocal "f" (.var "new_trampoline"))))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "f") (.int 0))])) (.seq (.ret (.call "f" [(.var "ts"), (.var "frame"), (.var "throw"), (.ite (.binop .ne (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "prev_eval_frame") (.int 0)) (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "prev_eval_frame") (.var "_PyEval_EvalFrameDefault"))])) (.seq (.ifElse (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "prev_eval_frame") (.ret (.call "prev_eval_frame" [(.var "ts"), (.var "frame"), (.var "throw")])) .nop) (.ret (.call "_PyEval_EvalFrameDefault" [(.var "ts"), (.var "frame"), (.var "throw")]))))))))))) }

def c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_spec : Prop :=
  ∀ (h : CHeap) (a_ts : CVal) (a_frame : CVal) (a_throw : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [a_frame] h; let s_2 := defaultCEnv "_PyCode_GetExtra" [s_1.1, (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "extra_code_index"), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "f" [a_ts, a_frame, a_throw, (if ((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "perf") "prev_eval_frame") (CVal.int 0))).truthy then ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "perf") "prev_eval_frame"), s_2.2) else (CVal.null, s_2.2)).1] (if ((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "perf") "prev_eval_frame") (CVal.int 0))).truthy then ((fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ceval") "perf") "prev_eval_frame"), s_2.2) else (CVal.null, s_2.2)).2; (((evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "status") (CVal.int (-1))) (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "status") (CVal.int 0)))).truthy = true → ((evalBinOp .or (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_fn [a_ts, a_frame, a_throw] h = s_3.1)))

theorem c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_thm : c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_spec := by unfold c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_spec c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:474-493` (`PyUnstable_PerfTrampoline_CompileCode`). -/
def c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_fn : CFunc :=
  { name := "PyUnstable_PerfTrampoline_CompileCode"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 474
    lineEnd := 493
    params := ["co"]
    body := (.seq (.assignLocal "f" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index") (.unop .neg (.int 1)))])) (.seq (.callAssign "ret" "_PyCode_GetExtra" [(.var "co"), (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index"), (.unop .addr (.var "f"))]) (.seq (.ifElse (.binop .or (.binop .ne (.var "ret") (.int 0)) (.binop .eq (.var "f") (.int 0))) (.seq (.callAssign "new_trampoline" "compile_trampoline" []) (.seq (.ifElse (.binop .eq (.var "new_trampoline") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "write_state" [(.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state"), (.var "new_trampoline"), (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_arena") "code_size"), (.var "co")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount" (.binop .add (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount") (.int 1))) (.ret (.call "_PyCode_SetExtra" [(.var "co"), (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index"), (.var "new_trampoline")])))))) .nop) (.ret (.int 0)))))) }

def c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_spec : Prop :=
  ∀ (h : CHeap) (a_co : CVal),
    (let s_1 := defaultCEnv "_PyCode_GetExtra" [a_co, (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index"), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "compile_trampoline" [] s_1.2; (((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_fn [a_co] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyCode_GetExtra" [a_co, (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "extra_code_index"), (evalUnOp .addr (CVal.int 0))] h; (((evalBinOp .or (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .eq (CVal.int 0) (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_fn [a_co] h = (CVal.int 0))))

theorem c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_thm : c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_spec := by unfold c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_spec c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:506-517` (`_PyPerfTrampoline_GetCallbacks`). -/
def c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_fn : CFunc :=
  { name := "_PyPerfTrampoline_GetCallbacks"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 506
    lineEnd := 517
    params := ["callbacks"]
    body := (.seq (.ifElse (.binop .eq (.var "callbacks") (.int 0)) (.ret .void) .nop) (.seq (.assignField (.var "callbacks") "init_state" (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "init_state")) (.seq (.assignField (.var "callbacks") "write_state" (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "write_state")) (.seq (.assignField (.var "callbacks") "free_state" (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "free_state")) (.ret .void))))) }

def c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_spec : Prop :=
  ∀ (h : CHeap) (o_callbacks : Nat),
    (((evalBinOp .eq (CVal.ptr o_callbacks) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_fn [(CVal.ptr o_callbacks)] h = CVal.void))

theorem c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_thm : c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_spec := by unfold c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_spec c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:520-535` (`_PyPerfTrampoline_SetCallbacks`). -/
def c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_fn : CFunc :=
  { name := "_PyPerfTrampoline_SetCallbacks"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 520
    lineEnd := 535
    params := ["callbacks"]
    body := (.seq (.ifElse (.binop .eq (.var "callbacks") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state") (.exprStmt (.call "_PyPerfTrampoline_Fini" [])) .nop) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "init_state" (.field (.var "callbacks") "init_state")) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "write_state" (.field (.var "callbacks") "write_state")) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "free_state" (.field (.var "callbacks") "free_state")) (.seq (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state" (.int 0)) (.ret (.int 0)))))))) }

def c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_spec : Prop :=
  ∀ (h : CHeap) (o_callbacks : Nat),
    (((evalBinOp .eq (CVal.ptr o_callbacks) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_fn [(CVal.ptr o_callbacks)] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_thm : c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_spec := by unfold c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_spec c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:538-574` (`_PyPerfTrampoline_Init`). -/
def c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_fn : CFunc :=
  { name := "_PyPerfTrampoline_Init"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 538
    lineEnd := 574
    params := ["activate"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id") (.int 0)) (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id" (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "activate")) (.seq (.exprStmt (.call "_PyInterpreterState_SetEvalFrameFunc" [(.field (.var "tstate") "interp"), (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "prev_eval_frame")])) (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "status" (.int 0))) (.ifElse (.binop .ne (.field (.field (.var "tstate") "interp") "eval_frame") (.var "py_trampoline_evaluator")) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "prev_eval_frame" (.call "_PyInterpreterState_GetEvalFrameFunc" [(.field (.var "tstate") "interp")])) (.seq (.exprStmt (.call "_PyInterpreterState_SetEvalFrameFunc" [(.field (.var "tstate") "interp"), (.var "py_trampoline_evaluator")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index" (.call "_PyEval_RequestCodeExtraIndex" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "extra_code_index") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state") (.int 0)) (.binop .ne (.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "init_state") (.int 0))) (.assignField (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state" (.call "init_state" [])) .nop) (.seq (.ifElse (.binop .lt (.call "new_code_arena" []) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id" (.call "PyCode_AddWatcher" [(.var "perf_trampoline_code_watcher")])) (.seq (.ifElse (.binop .lt (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "code_watcher_id") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Failed to register code watcher for perf trampoline")])) (.seq (.exprStmt (.call "free_code_arenas" [])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount" (.int 1)) (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "status" (.int 1))))))))))) .nop)) (.ret (.int 0))))) }

def c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_spec : Prop :=
  ∀ (h : CHeap) (a_activate : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id") (CVal.int 0))).truthy = true → ((evalUnOp .not a_activate)).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_fn [a_activate] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id") (CVal.int 0))).truthy = false → ((evalUnOp .not a_activate)).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_fn [a_activate] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "ceval") "perf") "code_watcher_id") (CVal.int 0))).truthy = false → ((evalUnOp .not a_activate)).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "eval_frame") CVal.null)).truthy = false → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_fn [a_activate] h = (CVal.int 0))))

theorem c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_thm : c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_spec := by unfold c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_spec c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_fn; c_wp_loop

/-- Mirror of `Python/perf_trampoline.c:577-604` (`_PyPerfTrampoline_Fini`). -/
def c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_fn : CFunc :=
  { name := "_PyPerfTrampoline_Fini"
    pyFile := "Python/perf_trampoline.c"
    lineStart := 577
    lineEnd := 604
    params := []
    body := (.seq (.ifElse (.binop .ne (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "status") (.int 1)) (.ret (.int 0)) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.field (.field (.var "tstate") "interp") "eval_frame") (.var "py_trampoline_evaluator")) (.exprStmt (.call "_PyInterpreterState_SetEvalFrameFunc" [(.field (.var "tstate") "interp"), (.int 0)])) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "status") (.int 1)) (.seq (.exprStmt (.call "free_state" [(.field (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_api") "state")])) (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "perf_trampoline_type" (.int 0))) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "status" (.int 0)) (.seq (.assignField (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount" (.binop .sub (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "ceval") "perf") "trampoline_refcount") (.int 0)) (.exprStmt (.call "perf_trampoline_reset_state" [])) .nop) (.ret (.int 0))))))))) }

def c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "ceval") "perf") "status") (CVal.int 1))).truthy = true → (callCFuncRet c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_fn [] h = (CVal.int 0)))

theorem c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_thm : c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_spec := by unfold c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_spec c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_fn; c_wp_loop

/-- Mirror of `Python/pyarena.c:99-122` (`block_alloc`). -/
def c_Python_pyarena_c_block_alloc_L99_fn : CFunc :=
  { name := "block_alloc"
    pyFile := "Python/pyarena.c"
    lineStart := 99
    lineEnd := 122
    params := ["b", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.var "b")])) (.seq (.assignLocal "size" (.binop .band (.binop .add (.var "size") (.binop .sub (.int 8) (.int 1))) (.unop .bnot (.binop .sub (.int 8) (.int 1))))) (.seq (.ifElse (.binop .gt (.binop .add (.field (.var "b") "ab_offset") (.var "size")) (.field (.var "b") "ab_size")) (.seq (.callAssign "newbl" "block_new" [(.ite (.binop .lt (.var "size") (.int 8192)) (.int 8192) (.var "size"))]) (.seq (.ifElse (.unop .not (.var "newbl")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "b") "ab_next"))])) (.seq (.assignField (.var "b") "ab_next" (.var "newbl")) (.assignLocal "b" (.var "newbl")))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.binop .add (.field (.var "b") "ab_offset") (.var "size")) (.field (.var "b") "ab_size"))])) (.seq (.assignLocal "p" (.binop .add (.field (.var "b") "ab_mem") (.field (.var "b") "ab_offset"))) (.seq (.assignField (.var "b") "ab_offset" (.binop .add (.field (.var "b") "ab_offset") (.var "size"))) (.ret (.var "p")))))))) }

def c_Python_pyarena_c_block_alloc_L99_spec : Prop :=
  ∀ (h : CHeap) (o_b : Nat) (a_size : CVal),
    (((evalBinOp .gt (evalBinOp .add (h.fields o_b "ab_offset") (evalBinOp .band (evalBinOp .add a_size (evalBinOp .sub (CVal.int 8) (CVal.int 1))) (evalUnOp .bnot (evalBinOp .sub (CVal.int 8) (CVal.int 1))))) (h.fields o_b "ab_size"))).truthy = false → ((callCFuncHeap c_Python_pyarena_c_block_alloc_L99_fn [(CVal.ptr o_b), a_size] h).fields o_b "ab_offset" = (evalBinOp .add (h.fields o_b "ab_offset") (evalBinOp .band (evalBinOp .add a_size (evalBinOp .sub (CVal.int 8) (CVal.int 1))) (evalUnOp .bnot (evalBinOp .sub (CVal.int 8) (CVal.int 1))))) ∧ (∀ f' : String, f' ≠ "ab_offset" → (callCFuncHeap c_Python_pyarena_c_block_alloc_L99_fn [(CVal.ptr o_b), a_size] h).fields o_b f' = h.fields o_b f') ∧ callCFuncRet c_Python_pyarena_c_block_alloc_L99_fn [(CVal.ptr o_b), a_size] h = (evalBinOp .add (h.fields o_b "ab_mem") (h.fields o_b "ab_offset"))))

theorem c_Python_pyarena_c_block_alloc_L99_thm : c_Python_pyarena_c_block_alloc_L99_spec := by unfold c_Python_pyarena_c_block_alloc_L99_spec c_Python_pyarena_c_block_alloc_L99_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-optimizer-analysis-c-lookup-attr-L407"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["lookup_attr"]
    statement := "lookup_attr satisfies exact postconditions on 2 branch path(s)"
    source := "Python/optimizer_analysis.c:407-431"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_lookup_attr_L407_spec
    thm := some ``c_Python_optimizer_analysis_c_lookup_attr_L407_thm },
  { id := "c-wp-Python-optimizer-analysis-c-lookup-super-attr-L459"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["lookup_super_attr"]
    statement := "lookup_super_attr satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/optimizer_analysis.c:459-500"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_lookup_super_attr_L459_spec
    thm := some ``c_Python_optimizer_analysis_c_lookup_super_attr_L459_thm },
  { id := "c-wp-Python-optimizer-analysis-c-remove-unneeded-uops-L724"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["remove_unneeded_uops"]
    statement := "remove_unneeded_uops satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/optimizer_analysis.c:724-798"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_spec
    thm := some ``c_Python_optimizer_analysis_c_remove_unneeded_uops_L724_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-type-L302"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_type"]
    statement := "_Py_uop_sym_set_type satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:302-379"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_type_L302_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-type-version-L382"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_type_version"]
    statement := "_Py_uop_sym_set_type_version satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:382-473"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_type_version_L382_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-const-L476"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_const"]
    statement := "_Py_uop_sym_set_const satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Python/optimizer_symbols.c:476-577"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_const_L476_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-type-L673"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_type"]
    statement := "_Py_uop_sym_get_type satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:673-705"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_type_L673_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-get-type-version-L736"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_get_type_version"]
    statement := "_Py_uop_sym_get_type_version satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:736-765"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_get_type_version_L736_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-truthiness-L845"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_truthiness"]
    statement := "_Py_uop_sym_truthiness satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:845-899"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_truthiness_L845_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-compact-int-L986"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_compact_int"]
    statement := "_Py_uop_sym_set_compact_int satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:986-1034"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_compact_int_L986_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-apply-predicate-narrowing-L1056"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_apply_predicate_narrowing"]
    statement := "_Py_uop_sym_apply_predicate_narrowing satisfies exact postconditions on 2 branch path(s)"
    source := "Python/optimizer_symbols.c:1056-1100"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_apply_predicate_narrowing_L1056_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-recorded-value-L1139"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_recorded_value"]
    statement := "_Py_uop_sym_set_recorded_value satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:1139-1206"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_value_L1139_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-recorded-gen-func-L1208"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_recorded_gen_func"]
    statement := "_Py_uop_sym_set_recorded_gen_func satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:1208-1267"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_gen_func_L1208_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-recorded-type-L1270"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_recorded_type"]
    statement := "_Py_uop_sym_set_recorded_type satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:1270-1323"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_recorded_type_L1270_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-sym-set-stack-depth-L1426"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_sym_set_stack_depth"]
    statement := "_Py_uop_sym_set_stack_depth satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/optimizer_symbols.c:1426-1453"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_sym_set_stack_depth_L1426_thm },
  { id := "c-wp-Python-pathconfig-c-Py-SetPath-L203"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_SetPath"]
    statement := "Py_SetPath satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pathconfig.c:203-236"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_SetPath_L203_spec
    thm := some ``c_Python_pathconfig_c_Py_SetPath_L203_thm },
  { id := "c-wp-Python-pathconfig-c-PyPathConfig-ComputeSysPath0-L352"
    pyFile := "Python/pathconfig.c"
    pyFns := ["_PyPathConfig_ComputeSysPath0"]
    statement := "_PyPathConfig_ComputeSysPath0 satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pathconfig.c:352-477"
    status := .proven
    prop := ``c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_spec
    thm := some ``c_Python_pathconfig_c__PyPathConfig_ComputeSysPath0_L352_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-perf-map-jit-init-L429"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["perf_map_jit_init"]
    statement := "perf_map_jit_init satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/perf_jit_trampoline.c:429-524"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_spec
    thm := some ``c_Python_perf_jit_trampoline_c_perf_map_jit_init_L429_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-perf-map-jit-write-entry-with-name-L537"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["perf_map_jit_write_entry_with_name"]
    statement := "perf_map_jit_write_entry_with_name satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/perf_jit_trampoline.c:537-719"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_spec
    thm := some ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_with_name_L537_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-perf-map-jit-write-entry-L744"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["perf_map_jit_write_entry"]
    statement := "perf_map_jit_write_entry satisfies exact postconditions on 2 branch path(s)"
    source := "Python/perf_jit_trampoline.c:744-765"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_spec
    thm := some ``c_Python_perf_jit_trampoline_c_perf_map_jit_write_entry_L744_thm },
  { id := "c-wp-Python-perf-trampoline-c-perf-trampoline-code-watcher-L230"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["perf_trampoline_code_watcher"]
    statement := "perf_trampoline_code_watcher satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/perf_trampoline.c:230-248"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_spec
    thm := some ``c_Python_perf_trampoline_c_perf_trampoline_code_watcher_L230_thm },
  { id := "c-wp-Python-perf-trampoline-c-perf-map-write-entry-L251"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["perf_map_write_entry"]
    statement := "perf_map_write_entry satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/perf_trampoline.c:251-278"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_perf_map_write_entry_L251_spec
    thm := some ``c_Python_perf_trampoline_c_perf_map_write_entry_L251_thm },
  { id := "c-wp-Python-perf-trampoline-c-new-code-arena-L328"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["new_code_arena"]
    statement := "new_code_arena satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/perf_trampoline.c:328-395"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_new_code_arena_L328_spec
    thm := some ``c_Python_perf_trampoline_c_new_code_arena_L328_thm },
  { id := "c-wp-Python-perf-trampoline-c-py-trampoline-evaluator-L438"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["py_trampoline_evaluator"]
    statement := "py_trampoline_evaluator satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/perf_trampoline.c:438-471"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_spec
    thm := some ``c_Python_perf_trampoline_c_py_trampoline_evaluator_L438_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyUnstable-PerfTrampoline-CompileCode-L474"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["PyUnstable_PerfTrampoline_CompileCode"]
    statement := "PyUnstable_PerfTrampoline_CompileCode satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/perf_trampoline.c:474-493"
    status := .proven
    prop := ``c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_spec
    thm := some ``c_Python_perf_trampoline_c_PyUnstable_PerfTrampoline_CompileCode_L474_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyPerfTrampoline-GetCallbacks-L506"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["_PyPerfTrampoline_GetCallbacks"]
    statement := "_PyPerfTrampoline_GetCallbacks satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/perf_trampoline.c:506-517"
    status := .proven
    prop := ``c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_spec
    thm := some ``c_Python_perf_trampoline_c__PyPerfTrampoline_GetCallbacks_L506_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyPerfTrampoline-SetCallbacks-L520"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["_PyPerfTrampoline_SetCallbacks"]
    statement := "_PyPerfTrampoline_SetCallbacks satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/perf_trampoline.c:520-535"
    status := .proven
    prop := ``c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_spec
    thm := some ``c_Python_perf_trampoline_c__PyPerfTrampoline_SetCallbacks_L520_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyPerfTrampoline-Init-L538"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["_PyPerfTrampoline_Init"]
    statement := "_PyPerfTrampoline_Init satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/perf_trampoline.c:538-574"
    status := .proven
    prop := ``c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_spec
    thm := some ``c_Python_perf_trampoline_c__PyPerfTrampoline_Init_L538_thm },
  { id := "c-wp-Python-perf-trampoline-c-PyPerfTrampoline-Fini-L577"
    pyFile := "Python/perf_trampoline.c"
    pyFns := ["_PyPerfTrampoline_Fini"]
    statement := "_PyPerfTrampoline_Fini satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/perf_trampoline.c:577-604"
    status := .proven
    prop := ``c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_spec
    thm := some ``c_Python_perf_trampoline_c__PyPerfTrampoline_Fini_L577_thm },
  { id := "c-wp-Python-pyarena-c-block-alloc-L99"
    pyFile := "Python/pyarena.c"
    pyFns := ["block_alloc"]
    statement := "block_alloc satisfies exact postconditions on 1 branch path(s)"
    source := "Python/pyarena.c:99-122"
    status := .proven
    prop := ``c_Python_pyarena_c_block_alloc_L99_spec
    thm := some ``c_Python_pyarena_c_block_alloc_L99_thm }
]

end PyLean.CWP.CWave29ar
