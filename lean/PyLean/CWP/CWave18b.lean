import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave18b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/frameobject.c:515-540` (`framelocalsproxy_repr`). -/
def c_Objects_frameobject_c_framelocalsproxy_repr_L515_fn : CFunc :=
  { name := "framelocalsproxy_repr"
    pyFile := "Objects/frameobject.c"
    lineStart := 515
    lineEnd := 540
    params := ["self"]
    body := (.seq (.callAssign "i" "Py_ReprEnter" [(.var "self")]) (.seq (.ifElse (.binop .ne (.var "i") (.int 0)) (.ret (.ite (.binop .gt (.var "i") (.int 0)) (.call "PyUnicode_FromString" [(.str "{...}")]) (.int 0))) .nop) (.seq (.callAssign "dct" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "dct") (.int 0)) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "self")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "dct"), (.var "self")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dct")])) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "self")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "repr" "PyObject_Repr" [(.var "dct")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dct")])) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "self")])) (.ret (.var "repr")))))))))) }

def c_Objects_frameobject_c_framelocalsproxy_repr_L515_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .ne (defaultCEnv "Py_ReprEnter" [a_self] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_repr_L515_fn [a_self] h = (if ((evalBinOp .gt (defaultCEnv "Py_ReprEnter" [a_self] h).1 (CVal.int 0))).truthy then ((defaultCEnv "PyUnicode_FromString" [(CVal.str "{...}")] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1, (defaultCEnv "PyUnicode_FromString" [(CVal.str "{...}")] (defaultCEnv "Py_ReprEnter" [a_self] h).2).2) else ((CVal.int 0), (defaultCEnv "Py_ReprEnter" [a_self] h).2)).1)) ∧
    (((evalBinOp .ne (defaultCEnv "Py_ReprEnter" [a_self] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_repr_L515_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "Py_ReprEnter" [a_self] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_Update" [(defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1, a_self] (defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_repr_L515_fn [a_self] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "Py_ReprEnter" [a_self] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_Update" [(defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1, a_self] (defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_frameobject_c_framelocalsproxy_repr_L515_fn [a_self] h = (defaultCEnv "PyObject_Repr" [(defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1] (defaultCEnv "PyDict_Update" [(defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).1, a_self] (defaultCEnv "PyDict_New" [] (defaultCEnv "Py_ReprEnter" [a_self] h).2).2).2).1))

theorem c_Objects_frameobject_c_framelocalsproxy_repr_L515_thm : c_Objects_frameobject_c_framelocalsproxy_repr_L515_spec := by unfold c_Objects_frameobject_c_framelocalsproxy_repr_L515_spec c_Objects_frameobject_c_framelocalsproxy_repr_L515_fn; c_wp

/-- Mirror of `Objects/frameobject.c:1135-1139` (`frame_trace_opcodes_get_impl`). -/
def c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_fn : CFunc :=
  { name := "frame_trace_opcodes_get_impl"
    pyFile := "Objects/frameobject.c"
    lineStart := 1135
    lineEnd := 1139
    params := ["self"]
    body := (.ret (.ite (.field (.var "self") "f_trace_opcodes") (.unop .addr (.bool true)) (.unop .addr (.bool false)))) }

def c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_fn [(CVal.ptr o_self)] h = (if ((h.fields o_self "f_trace_opcodes")).truthy then ((evalUnOp .addr (CVal.bool true)), h) else ((evalUnOp .addr (CVal.bool false)), h)).1

theorem c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_thm : c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_spec := by unfold c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_spec c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_fn; c_wp

/-- Mirror of `Python/compile.c:1366-1369` (`_PyCompile_IsInInlinedComp`). -/
def c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_fn : CFunc :=
  { name := "_PyCompile_IsInInlinedComp"
    pyFile := "Python/compile.c"
    lineStart := 1366
    lineEnd := 1369
    params := ["c"]
    body := (.ret (.field (.field (.var "c") "u") "u_in_inlined_comp")) }

def c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_fn [(CVal.ptr o_c)] h = (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_in_inlined_comp", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_in_inlined_comp") [(h.fields o_c "u")], h)).1

theorem c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_thm : c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_spec := by unfold c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_spec c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_fn; c_wp

/-- Mirror of `Python/compile.c:1372-1376` (`_PyCompile_Qualname`). -/
def c_Python_compile_c__PyCompile_Qualname_L1372_fn : CFunc :=
  { name := "_PyCompile_Qualname"
    pyFile := "Python/compile.c"
    lineStart := 1372
    lineEnd := 1376
    params := ["c"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.field (.var "c") "u") "u_metadata") "u_qualname")])) (.ret (.field (.field (.field (.var "c") "u") "u_metadata") "u_qualname"))) }

def c_Python_compile_c__PyCompile_Qualname_L1372_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_Qualname_L1372_fn [(CVal.ptr o_c)] h = (match (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_metadata", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_metadata") [(h.fields o_c "u")], h)).1 with | CVal.ptr o => (h.fields o "u_qualname", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_qualname") [(match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_metadata", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_metadata") [(h.fields o_c "u")], h)).1], h)).1

theorem c_Python_compile_c__PyCompile_Qualname_L1372_thm : c_Python_compile_c__PyCompile_Qualname_L1372_spec := by unfold c_Python_compile_c__PyCompile_Qualname_L1372_spec c_Python_compile_c__PyCompile_Qualname_L1372_fn; c_wp

/-- Mirror of `Python/compile.c:1379-1382` (`_PyCompile_Metadata`). -/
def c_Python_compile_c__PyCompile_Metadata_L1379_fn : CFunc :=
  { name := "_PyCompile_Metadata"
    pyFile := "Python/compile.c"
    lineStart := 1379
    lineEnd := 1382
    params := ["c"]
    body := (.ret (.unop .addr (.field (.field (.var "c") "u") "u_metadata"))) }

def c_Python_compile_c__PyCompile_Metadata_L1379_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat),
    callCFuncRet c_Python_compile_c__PyCompile_Metadata_L1379_fn [(CVal.ptr o_c)] h = (evalUnOp .addr (match (h.fields o_c "u") with | CVal.ptr o => (h.fields o "u_metadata", h) | _ => (CVal.opaque (toString "field:" ++ toString "u_metadata") [(h.fields o_c "u")], h)).1)

theorem c_Python_compile_c__PyCompile_Metadata_L1379_thm : c_Python_compile_c__PyCompile_Metadata_L1379_spec := by unfold c_Python_compile_c__PyCompile_Metadata_L1379_spec c_Python_compile_c__PyCompile_Metadata_L1379_fn; c_wp

/-- Mirror of `Python/compile.c:1528-1541` (`_PyAST_Compile`). -/
def c_Python_compile_c__PyAST_Compile_L1528_fn : CFunc :=
  { name := "_PyAST_Compile"
    pyFile := "Python/compile.c"
    lineStart := 1528
    lineEnd := 1541
    params := ["mod", "filename", "pflags", "optimize", "arena", "module"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.callAssign "c" "new_compiler" [(.var "mod"), (.var "filename"), (.var "pflags"), (.var "optimize"), (.var "arena"), (.var "module")]) (.seq (.ifElse (.binop .eq (.var "c") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "co" "compiler_mod" [(.var "c"), (.var "mod")]) (.seq (.exprStmt (.call "compiler_free" [(.var "c")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.var "co") (.call "PyErr_Occurred" []))])) (.ret (.var "co")))))))) }

def c_Python_compile_c__PyAST_Compile_L1528_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_filename : CVal) (a_pflags : CVal) (a_optimize : CVal) (a_arena : CVal) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "new_compiler" [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyAST_Compile_L1528_fn [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "new_compiler" [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] (defaultCEnv "PyErr_Occurred" [] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyAST_Compile_L1528_fn [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] h = (defaultCEnv "compiler_mod" [(defaultCEnv "new_compiler" [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] (defaultCEnv "PyErr_Occurred" [] h).2).1, a_mod] (defaultCEnv "new_compiler" [a_mod, a_filename, a_pflags, a_optimize, a_arena, a_module] (defaultCEnv "PyErr_Occurred" [] h).2).2).1))

theorem c_Python_compile_c__PyAST_Compile_L1528_thm : c_Python_compile_c__PyAST_Compile_L1528_spec := by unfold c_Python_compile_c__PyAST_Compile_L1528_spec c_Python_compile_c__PyAST_Compile_L1528_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1371-1374` (`excinfo_is_set`). -/
def c_Python_crossinterp_c_excinfo_is_set_L1371_fn : CFunc :=
  { name := "excinfo_is_set"
    pyFile := "Python/crossinterp.c"
    lineStart := 1371
    lineEnd := 1374
    params := ["info"]
    body := (.ret (.binop .or (.binop .ne (.field (.field (.var "info") "type") "name") (.int 0)) (.binop .ne (.field (.var "info") "msg") (.int 0)))) }

def c_Python_crossinterp_c_excinfo_is_set_L1371_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    callCFuncRet c_Python_crossinterp_c_excinfo_is_set_L1371_fn [(CVal.ptr o_info)] h = (evalBinOp .or (evalBinOp .ne (match (h.fields o_info "type") with | CVal.ptr o => (h.fields o "name", h) | _ => (CVal.opaque (toString "field:" ++ toString "name") [(h.fields o_info "type")], h)).1 (CVal.int 0)) (evalBinOp .ne (h.fields o_info "msg") (CVal.int 0)))

theorem c_Python_crossinterp_c_excinfo_is_set_L1371_thm : c_Python_crossinterp_c_excinfo_is_set_L1371_spec := by unfold c_Python_crossinterp_c_excinfo_is_set_L1371_spec c_Python_crossinterp_c_excinfo_is_set_L1371_fn; c_wp

/-- Mirror of `Python/crossinterp.c:1927-1934` (`xi_error_has_override`). -/
def c_Python_crossinterp_c_xi_error_has_override_L1927_fn : CFunc :=
  { name := "xi_error_has_override"
    pyFile := "Python/crossinterp.c"
    lineStart := 1927
    lineEnd := 1934
    params := ["err"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "err") "override") (.int 0)) (.ret (.int 0)) .nop) (.ret (.binop .and (.binop .ne (.field (.field (.var "err") "override") "code") (.var "_PyXI_ERR_NO_ERROR")) (.binop .ne (.field (.field (.var "err") "override") "code") (.var "_PyXI_ERR_UNCAUGHT_EXCEPTION"))))) }

def c_Python_crossinterp_c_xi_error_has_override_L1927_spec : Prop :=
  ∀ (h : CHeap) (o_err : Nat),
    (((evalBinOp .eq (h.fields o_err "override") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_xi_error_has_override_L1927_fn [(CVal.ptr o_err)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_err "override") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_xi_error_has_override_L1927_fn [(CVal.ptr o_err)] h = (evalBinOp .and (evalBinOp .ne (match (h.fields o_err "override") with | CVal.ptr o => (h.fields o "code", h) | _ => (CVal.opaque (toString "field:" ++ toString "code") [(h.fields o_err "override")], h)).1 CVal.null) (evalBinOp .ne (match (h.fields o_err "override") with | CVal.ptr o => (h.fields o "code", h) | _ => (CVal.opaque (toString "field:" ++ toString "code") [(h.fields o_err "override")], h)).1 CVal.null))))

theorem c_Python_crossinterp_c_xi_error_has_override_L1927_thm : c_Python_crossinterp_c_xi_error_has_override_L1927_spec := by unfold c_Python_crossinterp_c_xi_error_has_override_L1927_spec c_Python_crossinterp_c_xi_error_has_override_L1927_fn; c_wp

/-- Mirror of `Python/crossinterp.c:3243-3253` (`_PyXI_InitTypes`). -/
def c_Python_crossinterp_c__PyXI_InitTypes_L3243_fn : CFunc :=
  { name := "_PyXI_InitTypes"
    pyFile := "Python/crossinterp.c"
    lineStart := 3243
    lineEnd := 3253
    params := ["interp"]
    body := (.seq (.ifElse (.binop .lt (.call "init_static_exctypes" [(.unop .addr (.field (.unop .addr (.field (.var "interp") "xi")) "exceptions")), (.var "interp")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_PrintEx" [(.int 0)])) (.ret (.opaque "compound_lit" []))) .nop) (.ret (.opaque "compound_lit" []))) }

def c_Python_crossinterp_c__PyXI_InitTypes_L3243_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .lt (defaultCEnv "init_static_exctypes" [(evalUnOp .addr (match (evalUnOp .addr (h.fields o_interp "xi")) with | CVal.ptr o => (h.fields o "exceptions", h) | _ => (CVal.opaque (toString "field:" ++ toString "exceptions") [(evalUnOp .addr (h.fields o_interp "xi"))], h)).1), (CVal.ptr o_interp)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyXI_InitTypes_L3243_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" []))) ∧
    (((evalBinOp .lt (defaultCEnv "init_static_exctypes" [(evalUnOp .addr (match (evalUnOp .addr (h.fields o_interp "xi")) with | CVal.ptr o => (h.fields o "exceptions", h) | _ => (CVal.opaque (toString "field:" ++ toString "exceptions") [(evalUnOp .addr (h.fields o_interp "xi"))], h)).1), (CVal.ptr o_interp)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyXI_InitTypes_L3243_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" [])))

theorem c_Python_crossinterp_c__PyXI_InitTypes_L3243_thm : c_Python_crossinterp_c__PyXI_InitTypes_L3243_spec := by unfold c_Python_crossinterp_c__PyXI_InitTypes_L3243_spec c_Python_crossinterp_c__PyXI_InitTypes_L3243_fn; c_wp

/-- Mirror of `Python/flowgraph.c:161-168` (`basicblock_last_instr`). -/
def c_Python_flowgraph_c_basicblock_last_instr_L161_fn : CFunc :=
  { name := "basicblock_last_instr"
    pyFile := "Python/flowgraph.c"
    lineStart := 161
    lineEnd := 168
    params := ["b"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "b") "b_iused") (.int 0))])) (.seq (.ifElse (.binop .gt (.field (.var "b") "b_iused") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "b") "b_instr") (.int 0))])) (.ret (.unop .addr (.index (.field (.var "b") "b_instr") (.binop .sub (.field (.var "b") "b_iused") (.int 1)))))) .nop) (.ret (.int 0)))) }

def c_Python_flowgraph_c_basicblock_last_instr_L161_spec : Prop :=
  ∀ (h : CHeap) (o_b : Nat),
    (((evalBinOp .gt (h.fields o_b "b_iused") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_basicblock_last_instr_L161_fn [(CVal.ptr o_b)] h = (evalUnOp .addr (match (h.fields o_b "b_instr"), (evalBinOp .sub (h.fields o_b "b_iused") (CVal.int 1)) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_b "b_instr"), (evalBinOp .sub (h.fields o_b "b_iused") (CVal.int 1))], h)).1))) ∧
    (((evalBinOp .gt (h.fields o_b "b_iused") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_basicblock_last_instr_L161_fn [(CVal.ptr o_b)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_basicblock_last_instr_L161_thm : c_Python_flowgraph_c_basicblock_last_instr_L161_spec := by unfold c_Python_flowgraph_c_basicblock_last_instr_L161_spec c_Python_flowgraph_c_basicblock_last_instr_L161_fn; c_wp

/-- Mirror of `Python/flowgraph.c:255-269` (`copy_basicblock`). -/
def c_Python_flowgraph_c_copy_basicblock_L255_fn : CFunc :=
  { name := "copy_basicblock"
    pyFile := "Python/flowgraph.c"
    lineStart := 255
    lineEnd := 269
    params := ["g", "block"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "basicblock_nofallthrough" [(.var "block")])])) (.seq (.callAssign "result" "cfg_builder_new_block" [(.var "g")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "basicblock_append_instructions" [(.var "result"), (.var "block")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "result")))))) }

def c_Python_flowgraph_c_copy_basicblock_L255_spec : Prop :=
  ∀ (h : CHeap) (a_g : CVal) (a_block : CVal),
    (((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_copy_basicblock_L255_fn [a_g, a_block] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "basicblock_append_instructions" [(defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).1, a_block] (defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_copy_basicblock_L255_fn [a_g, a_block] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "basicblock_append_instructions" [(defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).1, a_block] (defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_copy_basicblock_L255_fn [a_g, a_block] h = (defaultCEnv "cfg_builder_new_block" [a_g] (defaultCEnv "basicblock_nofallthrough" [a_block] h).2).1))

theorem c_Python_flowgraph_c_copy_basicblock_L255_thm : c_Python_flowgraph_c_copy_basicblock_L255_spec := by unfold c_Python_flowgraph_c_copy_basicblock_L255_spec c_Python_flowgraph_c_copy_basicblock_L255_fn; c_wp

/-- Mirror of `Python/flowgraph.c:720-723` (`pop_except_block`). -/
def c_Python_flowgraph_c_pop_except_block_L720_fn : CFunc :=
  { name := "pop_except_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 720
    lineEnd := 723
    params := ["stack"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "stack") "depth") (.int 0))])) (.ret (.index (.field (.var "stack") "handlers") (.binop .sub (.field (.var "stack") "depth") (.int 1))))) }

def c_Python_flowgraph_c_pop_except_block_L720_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat),
    callCFuncRet c_Python_flowgraph_c_pop_except_block_L720_fn [(CVal.ptr o_stack)] h = (match (h.fields o_stack "handlers"), (evalBinOp .sub (h.fields o_stack "depth") (CVal.int 1)) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_stack "handlers"), (evalBinOp .sub (h.fields o_stack "depth") (CVal.int 1))], h)).1

theorem c_Python_flowgraph_c_pop_except_block_L720_thm : c_Python_flowgraph_c_pop_except_block_L720_spec := by unfold c_Python_flowgraph_c_pop_except_block_L720_spec c_Python_flowgraph_c_pop_except_block_L720_fn; c_wp

/-- Mirror of `Python/flowgraph.c:726-728` (`except_stack_top`). -/
def c_Python_flowgraph_c_except_stack_top_L726_fn : CFunc :=
  { name := "except_stack_top"
    pyFile := "Python/flowgraph.c"
    lineStart := 726
    lineEnd := 728
    params := ["stack"]
    body := (.ret (.index (.field (.var "stack") "handlers") (.field (.var "stack") "depth"))) }

def c_Python_flowgraph_c_except_stack_top_L726_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat),
    callCFuncRet c_Python_flowgraph_c_except_stack_top_L726_fn [(CVal.ptr o_stack)] h = (match (h.fields o_stack "handlers"), (h.fields o_stack "depth") with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_stack "handlers"), (h.fields o_stack "depth")], h)).1

theorem c_Python_flowgraph_c_except_stack_top_L726_thm : c_Python_flowgraph_c_except_stack_top_L726_spec := by unfold c_Python_flowgraph_c_except_stack_top_L726_spec c_Python_flowgraph_c_except_stack_top_L726_fn; c_wp

/-- Mirror of `Python/flowgraph.c:2789-2793` (`ref_stack_at`). -/
def c_Python_flowgraph_c_ref_stack_at_L2789_fn : CFunc :=
  { name := "ref_stack_at"
    pyFile := "Python/flowgraph.c"
    lineStart := 2789
    lineEnd := 2793
    params := ["stack", "idx"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "idx") (.int 0)) (.binop .lt (.var "idx") (.field (.var "stack") "size")))])) (.ret (.index (.field (.var "stack") "refs") (.var "idx")))) }

def c_Python_flowgraph_c_ref_stack_at_L2789_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat) (i_idx : Int),
    callCFuncRet c_Python_flowgraph_c_ref_stack_at_L2789_fn [(CVal.ptr o_stack), (CVal.int i_idx)] h = (match (h.fields o_stack "refs"), (CVal.int i_idx) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_stack "refs"), (CVal.int i_idx)], h)).1

theorem c_Python_flowgraph_c_ref_stack_at_L2789_thm : c_Python_flowgraph_c_ref_stack_at_L2789_spec := by unfold c_Python_flowgraph_c_ref_stack_at_L2789_spec c_Python_flowgraph_c_ref_stack_at_L2789_fn; c_wp

/-- Mirror of `Python/import.c:188-191` (`_PyImport_GetModules`). -/
def c_Python_import_c__PyImport_GetModules_L188_fn : CFunc :=
  { name := "_PyImport_GetModules"
    pyFile := "Python/import.c"
    lineStart := 188
    lineEnd := 191
    params := ["interp"]
    body := (.ret (.field (.field (.var "interp") "imports") "modules")) }

def c_Python_import_c__PyImport_GetModules_L188_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Python_import_c__PyImport_GetModules_L188_fn [(CVal.ptr o_interp)] h = (match (h.fields o_interp "imports") with | CVal.ptr o => (h.fields o "modules", h) | _ => (CVal.opaque (toString "field:" ++ toString "modules") [(h.fields o_interp "imports")], h)).1

theorem c_Python_import_c__PyImport_GetModules_L188_thm : c_Python_import_c__PyImport_GetModules_L188_spec := by unfold c_Python_import_c__PyImport_GetModules_L188_spec c_Python_import_c__PyImport_GetModules_L188_fn; c_wp

/-- Mirror of `Python/import.c:546-554` (`_get_module_index_from_def`). -/
def c_Python_import_c__get_module_index_from_def_L546_fn : CFunc :=
  { name := "_get_module_index_from_def"
    pyFile := "Python/import.c"
    lineStart := 546
    lineEnd := 554
    params := ["def"]
    body := (.seq (.assignLocal "index" (.field (.field (.var "def") "m_base") "m_index")) (.seq (.callAssign "cached" "_find_cached_def" [(.var "def")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "cached") (.int 0)) (.binop .eq (.var "index") (.call "_get_cached_module_index" [(.var "cached")])))])) (.ret (.var "index"))))) }

def c_Python_import_c__get_module_index_from_def_L546_spec : Prop :=
  ∀ (h : CHeap) (o_def : Nat),
    callCFuncRet c_Python_import_c__get_module_index_from_def_L546_fn [(CVal.ptr o_def)] h = (match (h.fields o_def "m_base") with | CVal.ptr o => (h.fields o "m_index", h) | _ => (CVal.opaque (toString "field:" ++ toString "m_index") [(h.fields o_def "m_base")], h)).1

theorem c_Python_import_c__get_module_index_from_def_L546_thm : c_Python_import_c__get_module_index_from_def_L546_spec := by unfold c_Python_import_c__get_module_index_from_def_L546_spec c_Python_import_c__get_module_index_from_def_L546_fn; c_wp

/-- Mirror of `Python/import.c:936-939` (`_PyImport_GetDLOpenFlags`). -/
def c_Python_import_c__PyImport_GetDLOpenFlags_L936_fn : CFunc :=
  { name := "_PyImport_GetDLOpenFlags"
    pyFile := "Python/import.c"
    lineStart := 936
    lineEnd := 939
    params := ["interp"]
    body := (.ret (.field (.field (.var "interp") "imports") "dlopenflags")) }

def c_Python_import_c__PyImport_GetDLOpenFlags_L936_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Python_import_c__PyImport_GetDLOpenFlags_L936_fn [(CVal.ptr o_interp)] h = (match (h.fields o_interp "imports") with | CVal.ptr o => (h.fields o "dlopenflags", h) | _ => (CVal.opaque (toString "field:" ++ toString "dlopenflags") [(h.fields o_interp "imports")], h)).1

theorem c_Python_import_c__PyImport_GetDLOpenFlags_L936_thm : c_Python_import_c__PyImport_GetDLOpenFlags_L936_spec := by unfold c_Python_import_c__PyImport_GetDLOpenFlags_L936_spec c_Python_import_c__PyImport_GetDLOpenFlags_L936_fn; c_wp

/-- Mirror of `Python/import.c:3489-3493` (`_PyImport_GetImportlibLoader`). -/
def c_Python_import_c__PyImport_GetImportlibLoader_L3489_fn : CFunc :=
  { name := "_PyImport_GetImportlibLoader"
    pyFile := "Python/import.c"
    lineStart := 3489
    lineEnd := 3493
    params := ["interp", "loader_name"]
    body := (.ret (.call "PyObject_GetAttrString" [(.field (.field (.var "interp") "imports") "importlib"), (.var "loader_name")])) }

def c_Python_import_c__PyImport_GetImportlibLoader_L3489_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_loader_name : CVal),
    callCFuncRet c_Python_import_c__PyImport_GetImportlibLoader_L3489_fn [(CVal.ptr o_interp), a_loader_name] h = (defaultCEnv "PyObject_GetAttrString" [(match (h.fields o_interp "imports") with | CVal.ptr o => (h.fields o "importlib", h) | _ => (CVal.opaque (toString "field:" ++ toString "importlib") [(h.fields o_interp "imports")], h)).1, a_loader_name] h).1

theorem c_Python_import_c__PyImport_GetImportlibLoader_L3489_thm : c_Python_import_c__PyImport_GetImportlibLoader_L3489_spec := by unfold c_Python_import_c__PyImport_GetImportlibLoader_L3489_spec c_Python_import_c__PyImport_GetImportlibLoader_L3489_fn; c_wp

/-- Mirror of `Python/import.c:3526-3529` (`_PyImport_ImportlibModuleRepr`). -/
def c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_fn : CFunc :=
  { name := "_PyImport_ImportlibModuleRepr"
    pyFile := "Python/import.c"
    lineStart := 3526
    lineEnd := 3529
    params := ["interp", "m"]
    body := (.ret (.call "PyObject_CallMethod" [(.field (.field (.var "interp") "imports") "importlib"), (.str "_module_repr"), (.str "O"), (.var "m")])) }

def c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_m : CVal),
    callCFuncRet c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_fn [(CVal.ptr o_interp), a_m] h = (defaultCEnv "PyObject_CallMethod" [(match (h.fields o_interp "imports") with | CVal.ptr o => (h.fields o "importlib", h) | _ => (CVal.opaque (toString "field:" ++ toString "importlib") [(h.fields o_interp "imports")], h)).1, (CVal.str "_module_repr"), (CVal.str "O"), a_m] h).1

theorem c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_thm : c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_spec := by unfold c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_spec c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_fn; c_wp

/-- Mirror of `Python/pystate.c:2723-2735` (`_PyThreadState_Bind`). -/
def c_Python_pystate_c__PyThreadState_Bind_L2723_fn : CFunc :=
  { name := "_PyThreadState_Bind"
    pyFile := "Python/pystate.c"
    lineStart := 2723
    lineEnd := 2735
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyThreadState_CheckConsistency" [(.var "tstate")])])) (.seq (.exprStmt (.call "bind_tstate" [(.var "tstate")])) (.ifElse (.binop .eq (.call "gilstate_get" []) (.int 0)) (.exprStmt (.call "bind_gilstate_tstate" [(.var "tstate")])) .nop))) }

def c_Python_pystate_c__PyThreadState_Bind_L2723_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalBinOp .eq (defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [a_tstate] (defaultCEnv "_PyThreadState_CheckConsistency" [a_tstate] h).2).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c__PyThreadState_Bind_L2723_fn [a_tstate] h).fields = ((defaultCEnv "bind_gilstate_tstate" [a_tstate] (defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [a_tstate] (defaultCEnv "_PyThreadState_CheckConsistency" [a_tstate] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_pystate_c__PyThreadState_Bind_L2723_fn [a_tstate] h).exc = ((defaultCEnv "bind_gilstate_tstate" [a_tstate] (defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [a_tstate] (defaultCEnv "_PyThreadState_CheckConsistency" [a_tstate] h).2).2).2).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [a_tstate] (defaultCEnv "_PyThreadState_CheckConsistency" [a_tstate] h).2).2).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystate_c__PyThreadState_Bind_L2723_fn [a_tstate] h).fields = ((defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [a_tstate] (defaultCEnv "_PyThreadState_CheckConsistency" [a_tstate] h).2).2).2).fields ∧ (callCFuncHeap c_Python_pystate_c__PyThreadState_Bind_L2723_fn [a_tstate] h).exc = ((defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [a_tstate] (defaultCEnv "_PyThreadState_CheckConsistency" [a_tstate] h).2).2).2).exc))

theorem c_Python_pystate_c__PyThreadState_Bind_L2723_thm : c_Python_pystate_c__PyThreadState_Bind_L2723_spec := by unfold c_Python_pystate_c__PyThreadState_Bind_L2723_spec c_Python_pystate_c__PyThreadState_Bind_L2723_fn; c_wp

/-- Mirror of `Python/specialize.c:363-374` (`specialize`). -/
def c_Python_specialize_c_specialize_L363_fn : CFunc :=
  { name := "specialize"
    pyFile := "Python/specialize.c"
    lineStart := 363
    lineEnd := 374
    params := ["instr", "specialized_opcode"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.unop .not (.call "set_opcode" [(.var "instr"), (.var "specialized_opcode")])) (.ret .void) .nop) (.exprStmt (.call "set_counter" [(.binop .add (.var "instr") (.int 1)), (.call "adaptive_counter_cooldown" [])])))) }

def c_Python_specialize_c_specialize_L363_spec : Prop :=
  ∀ (h : CHeap) (a_instr : CVal) (a_specialized_opcode : CVal),
    (((evalUnOp .not (defaultCEnv "set_opcode" [a_instr, a_specialized_opcode] (defaultCEnv "PyErr_Occurred" [] h).2).1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_L363_fn [a_instr, a_specialized_opcode] h = CVal.void)) ∧
    (((evalUnOp .not (defaultCEnv "set_opcode" [a_instr, a_specialized_opcode] (defaultCEnv "PyErr_Occurred" [] h).2).1)).truthy = false → ((callCFuncHeap c_Python_specialize_c_specialize_L363_fn [a_instr, a_specialized_opcode] h).fields = ((defaultCEnv "set_counter" [(evalBinOp .add a_instr (CVal.int 1)), (defaultCEnv "adaptive_counter_cooldown" [] (defaultCEnv "set_opcode" [a_instr, a_specialized_opcode] (defaultCEnv "PyErr_Occurred" [] h).2).2).1] (defaultCEnv "adaptive_counter_cooldown" [] (defaultCEnv "set_opcode" [a_instr, a_specialized_opcode] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_specialize_c_specialize_L363_fn [a_instr, a_specialized_opcode] h).exc = ((defaultCEnv "set_counter" [(evalBinOp .add a_instr (CVal.int 1)), (defaultCEnv "adaptive_counter_cooldown" [] (defaultCEnv "set_opcode" [a_instr, a_specialized_opcode] (defaultCEnv "PyErr_Occurred" [] h).2).2).1] (defaultCEnv "adaptive_counter_cooldown" [] (defaultCEnv "set_opcode" [a_instr, a_specialized_opcode] (defaultCEnv "PyErr_Occurred" [] h).2).2).2).2).exc))

theorem c_Python_specialize_c_specialize_L363_thm : c_Python_specialize_c_specialize_L363_spec := by unfold c_Python_specialize_c_specialize_L363_spec c_Python_specialize_c_specialize_L363_fn; c_wp

/-- Mirror of `Python/import.c:3638-3641` (`_PyImport_IsDefaultImportFunc`). -/
def c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_fn : CFunc :=
  { name := "_PyImport_IsDefaultImportFunc"
    pyFile := "Python/import.c"
    lineStart := 3638
    lineEnd := 3641
    params := ["interp", "func"]
    body := (.ret (.binop .eq (.var "func") (.field (.field (.var "interp") "imports") "import_func"))) }

def c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_func : CVal),
    callCFuncRet c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_fn [(CVal.ptr o_interp), a_func] h = (evalBinOp .eq a_func (match (h.fields o_interp "imports") with | CVal.ptr o => (h.fields o "import_func", h) | _ => (CVal.opaque (toString "field:" ++ toString "import_func") [(h.fields o_interp "imports")], h)).1)

theorem c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_thm : c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_spec := by unfold c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_spec c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_fn; c_wp

/-- Mirror of `Python/import.c:3644-3647` (`_PyImport_IsDefaultLazyImportFunc`). -/
def c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_fn : CFunc :=
  { name := "_PyImport_IsDefaultLazyImportFunc"
    pyFile := "Python/import.c"
    lineStart := 3644
    lineEnd := 3647
    params := ["interp", "func"]
    body := (.ret (.binop .eq (.var "func") (.field (.field (.var "interp") "imports") "lazy_import_func"))) }

def c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_func : CVal),
    callCFuncRet c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_fn [(CVal.ptr o_interp), a_func] h = (evalBinOp .eq a_func (match (h.fields o_interp "imports") with | CVal.ptr o => (h.fields o "lazy_import_func", h) | _ => (CVal.opaque (toString "field:" ++ toString "lazy_import_func") [(h.fields o_interp "imports")], h)).1)

theorem c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_thm : c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_spec := by unfold c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_spec c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_fn; c_wp

/-- Mirror of `Python/instrumentation.c:340-343` (`get_original_opcode_ptr`). -/
def c_Python_instrumentation_c_get_original_opcode_ptr_L340_fn : CFunc :=
  { name := "get_original_opcode_ptr"
    pyFile := "Python/instrumentation.c"
    lineStart := 340
    lineEnd := 343
    params := ["line_data", "index"]
    body := (.ret (.unop .addr (.index (.field (.var "line_data") "data") (.binop .mul (.var "index") (.field (.var "line_data") "bytes_per_entry"))))) }

def c_Python_instrumentation_c_get_original_opcode_ptr_L340_spec : Prop :=
  ∀ (h : CHeap) (o_line_data : Nat) (a_index : CVal),
    callCFuncRet c_Python_instrumentation_c_get_original_opcode_ptr_L340_fn [(CVal.ptr o_line_data), a_index] h = (evalUnOp .addr (match (h.fields o_line_data "data"), (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry")) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [(h.fields o_line_data "data"), (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry"))], h)).1)

theorem c_Python_instrumentation_c_get_original_opcode_ptr_L340_thm : c_Python_instrumentation_c_get_original_opcode_ptr_L340_spec := by unfold c_Python_instrumentation_c_get_original_opcode_ptr_L340_spec c_Python_instrumentation_c_get_original_opcode_ptr_L340_fn; c_wp

/-- Mirror of `Python/instrumentation.c:1024-1036` (`global_version`). -/
def c_Python_instrumentation_c_global_version_L1024_fn : CFunc :=
  { name := "global_version"
    pyFile := "Python/instrumentation.c"
    lineStart := 1024
    lineEnd := 1036
    params := ["interp"]
    body := (.seq (.callAssign "version" "_Py_atomic_load_uintptr_relaxed" [(.unop .addr (.field (.field (.var "interp") "ceval") "instrumentation_version"))]) (.ret (.var "version"))) }

def c_Python_instrumentation_c_global_version_L1024_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Python_instrumentation_c_global_version_L1024_fn [(CVal.ptr o_interp)] h = (defaultCEnv "_Py_atomic_load_uintptr_relaxed" [(evalUnOp .addr (match (h.fields o_interp "ceval") with | CVal.ptr o => (h.fields o "instrumentation_version", h) | _ => (CVal.opaque (toString "field:" ++ toString "instrumentation_version") [(h.fields o_interp "ceval")], h)).1)] h).1

theorem c_Python_instrumentation_c_global_version_L1024_thm : c_Python_instrumentation_c_global_version_L1024_spec := by unfold c_Python_instrumentation_c_global_version_L1024_spec c_Python_instrumentation_c_global_version_L1024_fn; c_wp

/-- Mirror of `Python/pystate.c:1107-1110` (`get_main_thread`). -/
def c_Python_pystate_c_get_main_thread_L1107_fn : CFunc :=
  { name := "get_main_thread"
    pyFile := "Python/pystate.c"
    lineStart := 1107
    lineEnd := 1110
    params := ["interp"]
    body := (.ret (.call "_Py_atomic_load_ptr_relaxed" [(.unop .addr (.field (.field (.var "interp") "threads") "main"))])) }

def c_Python_pystate_c_get_main_thread_L1107_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Python_pystate_c_get_main_thread_L1107_fn [(CVal.ptr o_interp)] h = (defaultCEnv "_Py_atomic_load_ptr_relaxed" [(evalUnOp .addr (match (h.fields o_interp "threads") with | CVal.ptr o => (h.fields o "main", h) | _ => (CVal.opaque (toString "field:" ++ toString "main") [(h.fields o_interp "threads")], h)).1)] h).1

theorem c_Python_pystate_c_get_main_thread_L1107_thm : c_Python_pystate_c_get_main_thread_L1107_spec := by unfold c_Python_pystate_c_get_main_thread_L1107_spec c_Python_pystate_c_get_main_thread_L1107_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:272-280` (`_testfunc_union_by_value1`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_fn : CFunc :=
  { name := "_testfunc_union_by_value1"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 272
    lineEnd := 280
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.binop .add (.field (.var "in") "a_long") (.field (.field (.var "in") "a_struct") "an_int")) (.field (.field (.var "in") "a_struct") "another_int"))) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "in")), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_fn [(CVal.ptr o_in)] h = (evalBinOp .add (evalBinOp .add (h.fields o_in "a_long") (match (h.fields o_in "a_struct") with | CVal.ptr o => (h.fields o "an_int", h) | _ => (CVal.opaque (toString "field:" ++ toString "an_int") [(h.fields o_in "a_struct")], h)).1) (match (h.fields o_in "a_struct") with | CVal.ptr o => (h.fields o "another_int", h) | _ => (CVal.opaque (toString "field:" ++ toString "another_int") [(h.fields o_in "a_struct")], h)).1)

theorem c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_thm : c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_spec c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:283-291` (`_testfunc_union_by_value2`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_fn : CFunc :=
  { name := "_testfunc_union_by_value2"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 283
    lineEnd := 291
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.field (.var "in") "an_int") (.field (.field (.var "in") "nested") "an_int"))) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "in")), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_fn [(CVal.ptr o_in)] h = (evalBinOp .add (h.fields o_in "an_int") (match (h.fields o_in "nested") with | CVal.ptr o => (h.fields o "an_int", h) | _ => (CVal.opaque (toString "field:" ++ toString "an_int") [(h.fields o_in "nested")], h)).1)

theorem c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_thm : c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_spec c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:302-307` (`_testfunc_union_by_reference2`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_fn : CFunc :=
  { name := "_testfunc_union_by_reference2"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 302
    lineEnd := 307
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.field (.field (.var "in") "a_struct") "an_int") (.field (.field (.var "in") "a_struct") "another_int"))) (.seq (.exprStmt (.call "memset" [(.var "in"), (.int 0), (.opaque "sizeof_Test4" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_fn [(CVal.ptr o_in)] h = (evalBinOp .add (match (h.fields o_in "a_struct") with | CVal.ptr o => (h.fields o "an_int", h) | _ => (CVal.opaque (toString "field:" ++ toString "an_int") [(h.fields o_in "a_struct")], h)).1 (match (h.fields o_in "a_struct") with | CVal.ptr o => (h.fields o "another_int", h) | _ => (CVal.opaque (toString "field:" ++ toString "another_int") [(h.fields o_in "a_struct")], h)).1)

theorem c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_thm : c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_spec c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:310-315` (`_testfunc_union_by_reference3`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_fn : CFunc :=
  { name := "_testfunc_union_by_reference3"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 310
    lineEnd := 315
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.binop .add (.field (.var "in") "an_int") (.field (.field (.var "in") "nested") "an_int")) (.field (.var "in") "another_int"))) (.seq (.exprStmt (.call "memset" [(.var "in"), (.int 0), (.opaque "sizeof_Test5" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_fn [(CVal.ptr o_in)] h = (evalBinOp .add (evalBinOp .add (h.fields o_in "an_int") (match (h.fields o_in "nested") with | CVal.ptr o => (h.fields o "an_int", h) | _ => (CVal.opaque (toString "field:" ++ toString "an_int") [(h.fields o_in "nested")], h)).1) (h.fields o_in "another_int"))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_thm : c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_spec c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:4649-4654` (`time_tzinfo`). -/
def c_Modules__datetimemodule_c_time_tzinfo_L4649_fn : CFunc :=
  { name := "time_tzinfo"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 4649
    lineEnd := 4654
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "result" (.ite (.field (.var "self") "hastzinfo") (.field (.var "self") "tzinfo") (.unop .addr (.opaque "Py_None" [])))) (.ret (.call "_Py_NewRef" [(.var "result")])))) }

def c_Modules__datetimemodule_c_time_tzinfo_L4649_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__datetimemodule_c_time_tzinfo_L4649_fn [(CVal.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(if ((h.fields o_op "hastzinfo")).truthy then ((h.fields o_op "tzinfo"), h) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), h)).1] (if ((h.fields o_op "hastzinfo")).truthy then ((h.fields o_op "tzinfo"), h) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), h)).2).1

theorem c_Modules__datetimemodule_c_time_tzinfo_L4649_thm : c_Modules__datetimemodule_c_time_tzinfo_L4649_spec := by unfold c_Modules__datetimemodule_c_time_tzinfo_L4649_spec c_Modules__datetimemodule_c_time_tzinfo_L4649_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:5426-5431` (`datetime_tzinfo`). -/
def c_Modules__datetimemodule_c_datetime_tzinfo_L5426_fn : CFunc :=
  { name := "datetime_tzinfo"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 5426
    lineEnd := 5431
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "result" (.ite (.field (.var "self") "hastzinfo") (.field (.var "self") "tzinfo") (.unop .addr (.opaque "Py_None" [])))) (.ret (.call "_Py_NewRef" [(.var "result")])))) }

def c_Modules__datetimemodule_c_datetime_tzinfo_L5426_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__datetimemodule_c_datetime_tzinfo_L5426_fn [(CVal.ptr o_op), a__unused_closure] h = (defaultCEnv "_Py_NewRef" [(if ((h.fields o_op "hastzinfo")).truthy then ((h.fields o_op "tzinfo"), h) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), h)).1] (if ((h.fields o_op "hastzinfo")).truthy then ((h.fields o_op "tzinfo"), h) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), h)).2).1

theorem c_Modules__datetimemodule_c_datetime_tzinfo_L5426_thm : c_Modules__datetimemodule_c_datetime_tzinfo_L5426_spec := by unfold c_Modules__datetimemodule_c_datetime_tzinfo_L5426_spec c_Modules__datetimemodule_c_datetime_tzinfo_L5426_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:1625-1632` (`element_length`). -/
def c_Modules__elementtree_c_element_length_L1625_fn : CFunc :=
  { name := "element_length"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1625
    lineEnd := 1632
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.ret (.int 0)) .nop) (.ret (.field (.field (.var "self") "extra") "length")))) }

def c_Modules__elementtree_c_element_length_L1625_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalUnOp .not (h.fields o_op "extra"))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_length_L1625_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (h.fields o_op "extra"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_length_L1625_fn [(CVal.ptr o_op)] h = (match (h.fields o_op "extra") with | CVal.ptr o => (h.fields o "length", h) | _ => (CVal.opaque (toString "field:" ++ toString "length") [(h.fields o_op "extra")], h)).1))

theorem c_Modules__elementtree_c_element_length_L1625_thm : c_Modules__elementtree_c_element_length_L1625_spec := by unfold c_Modules__elementtree_c_element_length_L1625_spec c_Modules__elementtree_c_element_length_L1625_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2682-2700` (`treebuilder_flush_data`). -/
def c_Modules__elementtree_c_treebuilder_flush_data_L2682_fn : CFunc :=
  { name := "treebuilder_flush_data"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2682
    lineEnd := 2700
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "data")) (.ret (.int 0)) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.ifElse (.unop .not (.field (.var "self") "last_for_tail")) (.seq (.assignLocal "element" (.field (.var "self") "last")) (.ret (.call "treebuilder_extend_element_text_or_tail" [(.var "st"), (.var "element"), (.unop .addr (.field (.var "self") "data")), (.unop .addr (.field (.var "element") "text")), (.field (.var "st") "str_text")]))) (.seq (.assignLocal "element" (.field (.var "self") "last_for_tail")) (.ret (.call "treebuilder_extend_element_text_or_tail" [(.var "st"), (.var "element"), (.unop .addr (.field (.var "self") "data")), (.unop .addr (.field (.var "element") "tail")), (.field (.var "st") "str_tail")])))))) }

def c_Modules__elementtree_c_treebuilder_flush_data_L2682_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "data"))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_flush_data_L2682_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalUnOp .not (h.fields o_self "data"))).truthy = false → ((evalUnOp .not (h.fields o_self "last_for_tail"))).truthy = true → (callCFuncRet c_Modules__elementtree_c_treebuilder_flush_data_L2682_fn [(CVal.ptr o_self)] h = (defaultCEnv "treebuilder_extend_element_text_or_tail" [(h.fields o_self "state"), (h.fields o_self "last"), (evalUnOp .addr (h.fields o_self "data")), (evalUnOp .addr (match (h.fields o_self "last") with | CVal.ptr o => (h.fields o "text", h) | _ => (CVal.opaque (toString "field:" ++ toString "text") [(h.fields o_self "last")], h)).1), (match (h.fields o_self "state") with | CVal.ptr o => (h.fields o "str_text", h) | _ => (CVal.opaque (toString "field:" ++ toString "str_text") [(h.fields o_self "state")], h)).1] h).1)) ∧
    (((evalUnOp .not (h.fields o_self "data"))).truthy = false → ((evalUnOp .not (h.fields o_self "last_for_tail"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_treebuilder_flush_data_L2682_fn [(CVal.ptr o_self)] h = (defaultCEnv "treebuilder_extend_element_text_or_tail" [(h.fields o_self "state"), (h.fields o_self "last_for_tail"), (evalUnOp .addr (h.fields o_self "data")), (evalUnOp .addr (match (h.fields o_self "last_for_tail") with | CVal.ptr o => (h.fields o "tail", h) | _ => (CVal.opaque (toString "field:" ++ toString "tail") [(h.fields o_self "last_for_tail")], h)).1), (match (h.fields o_self "state") with | CVal.ptr o => (h.fields o "str_tail", h) | _ => (CVal.opaque (toString "field:" ++ toString "str_tail") [(h.fields o_self "state")], h)).1] h).1))

theorem c_Modules__elementtree_c_treebuilder_flush_data_L2682_thm : c_Modules__elementtree_c_treebuilder_flush_data_L2682_spec := by unfold c_Modules__elementtree_c_treebuilder_flush_data_L2682_spec c_Modules__elementtree_c_treebuilder_flush_data_L2682_fn; c_wp

/-- Mirror of `Modules/_functoolsmodule.c:1695-1704` (`lru_cache_unlink_list`). -/
def c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_fn : CFunc :=
  { name := "lru_cache_unlink_list"
    pyFile := "Modules/_functoolsmodule.c"
    lineStart := 1695
    lineEnd := 1704
    params := ["self"]
    body := (.seq (.assignLocal "root" (.unop .addr (.field (.var "self") "root"))) (.seq (.assignLocal "link" (.field (.var "root") "next")) (.seq (.ifElse (.binop .eq (.var "link") (.var "root")) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "root") "prev") "next" (.int 0)) (.seq (.assignField (.var "root") "next" (.var "root")) (.ret (.var "link"))))))) }

def c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (match (evalUnOp .addr (h.fields o_self "root")) with | CVal.ptr o => (h.fields o "next", h) | _ => (CVal.opaque (toString "field:" ++ toString "next") [(evalUnOp .addr (h.fields o_self "root"))], h)).1 (evalUnOp .addr (h.fields o_self "root")))).truthy = true → (callCFuncRet c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (match (evalUnOp .addr (h.fields o_self "root")) with | CVal.ptr o => (h.fields o "next", h) | _ => (CVal.opaque (toString "field:" ++ toString "next") [(evalUnOp .addr (h.fields o_self "root"))], h)).1 (evalUnOp .addr (h.fields o_self "root")))).truthy = false → (callCFuncRet c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_fn [(CVal.ptr o_self)] h = (match (evalUnOp .addr (h.fields o_self "root")) with | CVal.ptr o => (h.fields o "next", h) | _ => (CVal.opaque (toString "field:" ++ toString "next") [(evalUnOp .addr (h.fields o_self "root"))], h)).1))

theorem c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_thm : c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_spec := by unfold c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_spec c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-frameobject-c-framelocalsproxy-repr-L515"
    pyFile := "Objects/frameobject.c"
    pyFns := ["framelocalsproxy_repr"]
    statement := "framelocalsproxy_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/frameobject.c:515-540"
    status := .proven
    prop := ``c_Objects_frameobject_c_framelocalsproxy_repr_L515_spec
    thm := some ``c_Objects_frameobject_c_framelocalsproxy_repr_L515_thm },
  { id := "c-wp-Objects-frameobject-c-frame-trace-opcodes-get-impl-L1135"
    pyFile := "Objects/frameobject.c"
    pyFns := ["frame_trace_opcodes_get_impl"]
    statement := "frame_trace_opcodes_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/frameobject.c:1135-1139"
    status := .proven
    prop := ``c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_spec
    thm := some ``c_Objects_frameobject_c_frame_trace_opcodes_get_impl_L1135_thm },
  { id := "c-wp-Python-compile-c-PyCompile-IsInInlinedComp-L1366"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_IsInInlinedComp"]
    statement := "_PyCompile_IsInInlinedComp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1366-1369"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_spec
    thm := some ``c_Python_compile_c__PyCompile_IsInInlinedComp_L1366_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Qualname-L1372"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Qualname"]
    statement := "_PyCompile_Qualname satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1372-1376"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Qualname_L1372_spec
    thm := some ``c_Python_compile_c__PyCompile_Qualname_L1372_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Metadata-L1379"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Metadata"]
    statement := "_PyCompile_Metadata satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/compile.c:1379-1382"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Metadata_L1379_spec
    thm := some ``c_Python_compile_c__PyCompile_Metadata_L1379_thm },
  { id := "c-wp-Python-compile-c-PyAST-Compile-L1528"
    pyFile := "Python/compile.c"
    pyFns := ["_PyAST_Compile"]
    statement := "_PyAST_Compile satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:1528-1541"
    status := .proven
    prop := ``c_Python_compile_c__PyAST_Compile_L1528_spec
    thm := some ``c_Python_compile_c__PyAST_Compile_L1528_thm },
  { id := "c-wp-Python-crossinterp-c-excinfo-is-set-L1371"
    pyFile := "Python/crossinterp.c"
    pyFns := ["excinfo_is_set"]
    statement := "excinfo_is_set satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/crossinterp.c:1371-1374"
    status := .proven
    prop := ``c_Python_crossinterp_c_excinfo_is_set_L1371_spec
    thm := some ``c_Python_crossinterp_c_excinfo_is_set_L1371_thm },
  { id := "c-wp-Python-crossinterp-c-xi-error-has-override-L1927"
    pyFile := "Python/crossinterp.c"
    pyFns := ["xi_error_has_override"]
    statement := "xi_error_has_override satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:1927-1934"
    status := .proven
    prop := ``c_Python_crossinterp_c_xi_error_has_override_L1927_spec
    thm := some ``c_Python_crossinterp_c_xi_error_has_override_L1927_thm },
  { id := "c-wp-Python-crossinterp-c-PyXI-InitTypes-L3243"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXI_InitTypes"]
    statement := "_PyXI_InitTypes satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:3243-3253"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXI_InitTypes_L3243_spec
    thm := some ``c_Python_crossinterp_c__PyXI_InitTypes_L3243_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-last-instr-L161"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_last_instr"]
    statement := "basicblock_last_instr satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:161-168"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_last_instr_L161_spec
    thm := some ``c_Python_flowgraph_c_basicblock_last_instr_L161_thm },
  { id := "c-wp-Python-flowgraph-c-copy-basicblock-L255"
    pyFile := "Python/flowgraph.c"
    pyFns := ["copy_basicblock"]
    statement := "copy_basicblock satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:255-269"
    status := .proven
    prop := ``c_Python_flowgraph_c_copy_basicblock_L255_spec
    thm := some ``c_Python_flowgraph_c_copy_basicblock_L255_thm },
  { id := "c-wp-Python-flowgraph-c-pop-except-block-L720"
    pyFile := "Python/flowgraph.c"
    pyFns := ["pop_except_block"]
    statement := "pop_except_block satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:720-723"
    status := .proven
    prop := ``c_Python_flowgraph_c_pop_except_block_L720_spec
    thm := some ``c_Python_flowgraph_c_pop_except_block_L720_thm },
  { id := "c-wp-Python-flowgraph-c-except-stack-top-L726"
    pyFile := "Python/flowgraph.c"
    pyFns := ["except_stack_top"]
    statement := "except_stack_top satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:726-728"
    status := .proven
    prop := ``c_Python_flowgraph_c_except_stack_top_L726_spec
    thm := some ``c_Python_flowgraph_c_except_stack_top_L726_thm },
  { id := "c-wp-Python-flowgraph-c-ref-stack-at-L2789"
    pyFile := "Python/flowgraph.c"
    pyFns := ["ref_stack_at"]
    statement := "ref_stack_at satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:2789-2793"
    status := .proven
    prop := ``c_Python_flowgraph_c_ref_stack_at_L2789_spec
    thm := some ``c_Python_flowgraph_c_ref_stack_at_L2789_thm },
  { id := "c-wp-Python-import-c-PyImport-GetModules-L188"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_GetModules"]
    statement := "_PyImport_GetModules satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:188-191"
    status := .proven
    prop := ``c_Python_import_c__PyImport_GetModules_L188_spec
    thm := some ``c_Python_import_c__PyImport_GetModules_L188_thm },
  { id := "c-wp-Python-import-c-get-module-index-from-def-L546"
    pyFile := "Python/import.c"
    pyFns := ["_get_module_index_from_def"]
    statement := "_get_module_index_from_def satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:546-554"
    status := .proven
    prop := ``c_Python_import_c__get_module_index_from_def_L546_spec
    thm := some ``c_Python_import_c__get_module_index_from_def_L546_thm },
  { id := "c-wp-Python-import-c-PyImport-GetDLOpenFlags-L936"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_GetDLOpenFlags"]
    statement := "_PyImport_GetDLOpenFlags satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:936-939"
    status := .proven
    prop := ``c_Python_import_c__PyImport_GetDLOpenFlags_L936_spec
    thm := some ``c_Python_import_c__PyImport_GetDLOpenFlags_L936_thm },
  { id := "c-wp-Python-import-c-PyImport-GetImportlibLoader-L3489"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_GetImportlibLoader"]
    statement := "_PyImport_GetImportlibLoader satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:3489-3493"
    status := .proven
    prop := ``c_Python_import_c__PyImport_GetImportlibLoader_L3489_spec
    thm := some ``c_Python_import_c__PyImport_GetImportlibLoader_L3489_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportlibModuleRepr-L3526"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ImportlibModuleRepr"]
    statement := "_PyImport_ImportlibModuleRepr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:3526-3529"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_spec
    thm := some ``c_Python_import_c__PyImport_ImportlibModuleRepr_L3526_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Bind-L2723"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_Bind"]
    statement := "_PyThreadState_Bind satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:2723-2735"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_Bind_L2723_spec
    thm := some ``c_Python_pystate_c__PyThreadState_Bind_L2723_thm },
  { id := "c-wp-Python-specialize-c-specialize-L363"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize"]
    statement := "specialize satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/specialize.c:363-374"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_L363_spec
    thm := some ``c_Python_specialize_c_specialize_L363_thm },
  { id := "c-wp-Python-import-c-PyImport-IsDefaultImportFunc-L3638"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_IsDefaultImportFunc"]
    statement := "_PyImport_IsDefaultImportFunc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:3638-3641"
    status := .proven
    prop := ``c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_spec
    thm := some ``c_Python_import_c__PyImport_IsDefaultImportFunc_L3638_thm },
  { id := "c-wp-Python-import-c-PyImport-IsDefaultLazyImportFunc-L3644"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_IsDefaultLazyImportFunc"]
    statement := "_PyImport_IsDefaultLazyImportFunc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:3644-3647"
    status := .proven
    prop := ``c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_spec
    thm := some ``c_Python_import_c__PyImport_IsDefaultLazyImportFunc_L3644_thm },
  { id := "c-wp-Python-instrumentation-c-get-original-opcode-ptr-L340"
    pyFile := "Python/instrumentation.c"
    pyFns := ["get_original_opcode_ptr"]
    statement := "get_original_opcode_ptr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:340-343"
    status := .proven
    prop := ``c_Python_instrumentation_c_get_original_opcode_ptr_L340_spec
    thm := some ``c_Python_instrumentation_c_get_original_opcode_ptr_L340_thm },
  { id := "c-wp-Python-instrumentation-c-global-version-L1024"
    pyFile := "Python/instrumentation.c"
    pyFns := ["global_version"]
    statement := "global_version satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instrumentation.c:1024-1036"
    status := .proven
    prop := ``c_Python_instrumentation_c_global_version_L1024_spec
    thm := some ``c_Python_instrumentation_c_global_version_L1024_thm },
  { id := "c-wp-Python-pystate-c-get-main-thread-L1107"
    pyFile := "Python/pystate.c"
    pyFns := ["get_main_thread"]
    statement := "get_main_thread satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:1107-1110"
    status := .proven
    prop := ``c_Python_pystate_c_get_main_thread_L1107_spec
    thm := some ``c_Python_pystate_c_get_main_thread_L1107_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-union-by-value1-L272"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_union_by_value1"]
    statement := "_testfunc_union_by_value1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:272-280"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value1_L272_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-union-by-value2-L283"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_union_by_value2"]
    statement := "_testfunc_union_by_value2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:283-291"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_value2_L283_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-union-by-reference2-L302"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_union_by_reference2"]
    statement := "_testfunc_union_by_reference2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:302-307"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference2_L302_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-union-by-reference3-L310"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_union_by_reference3"]
    statement := "_testfunc_union_by_reference3 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:310-315"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference3_L310_thm },
  { id := "c-wp-Modules-datetimemodule-c-time-tzinfo-L4649"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["time_tzinfo"]
    statement := "time_tzinfo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_datetimemodule.c:4649-4654"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_time_tzinfo_L4649_spec
    thm := some ``c_Modules__datetimemodule_c_time_tzinfo_L4649_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-tzinfo-L5426"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_tzinfo"]
    statement := "datetime_tzinfo satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_datetimemodule.c:5426-5431"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_tzinfo_L5426_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_tzinfo_L5426_thm },
  { id := "c-wp-Modules-elementtree-c-element-length-L1625"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_length"]
    statement := "element_length satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:1625-1632"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_length_L1625_spec
    thm := some ``c_Modules__elementtree_c_element_length_L1625_thm },
  { id := "c-wp-Modules-elementtree-c-treebuilder-flush-data-L2682"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["treebuilder_flush_data"]
    statement := "treebuilder_flush_data satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:2682-2700"
    status := .proven
    prop := ``c_Modules__elementtree_c_treebuilder_flush_data_L2682_spec
    thm := some ``c_Modules__elementtree_c_treebuilder_flush_data_L2682_thm },
  { id := "c-wp-Modules-functoolsmodule-c-lru-cache-unlink-list-L1695"
    pyFile := "Modules/_functoolsmodule.c"
    pyFns := ["lru_cache_unlink_list"]
    statement := "lru_cache_unlink_list satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_functoolsmodule.c:1695-1704"
    status := .proven
    prop := ``c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_spec
    thm := some ``c_Modules__functoolsmodule_c_lru_cache_unlink_list_L1695_thm }
]

end PyLean.CWP.CWave18b
