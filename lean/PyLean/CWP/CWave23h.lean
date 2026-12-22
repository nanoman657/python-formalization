import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23h

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/flowgraph.c:3248-3292` (`fast_scan_many_locals`). -/
def c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn (fuel : Nat) : CFunc :=
  { name := "fast_scan_many_locals"
    pyFile := "Python/flowgraph.c"
    lineStart := 3248
    lineEnd := 3292
    params := ["entryblock", "nlocals"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "nlocals") (.int 64))])) (.seq (.callAssign "states" "PyMem_Calloc" [(.binop .sub (.var "nlocals") (.int 64)), (.opaque "sizeof_Py_ssize_t" [])]) (.seq (.ifElse (.binop .eq (.var "states") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "blocknum" (.int 0)) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "blocknum" (.binop .add (.var "blocknum") (.int 1))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "instr") "i_opcode") (.int 67))])) (.seq (.assignLocal "arg" (.field (.var "instr") "i_oparg")) (.seq (.ifElse (.binop .lt (.var "arg") (.int 64)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "arg") (.int 0))])) (.switch (.field (.var "instr") "i_opcode") [(61, .nop), (111, (.assignIndex (.var "states") (.binop .sub (.var "arg") (.int 64)) (.var "blocknum"))), (83, (.seq (.ifElse (.binop .ne (.index (.var "states") (.binop .sub (.var "arg") (.int 64))) (.var "blocknum")) (.assignField (.var "instr") "i_opcode" (.int 87)) .nop) (.seq (.assignIndex (.var "states") (.binop .sub (.var "arg") (.int 64)) (.var "blocknum")) (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))))] .nop)))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "states")])) (.ret (.int 0)))))))) }

def c_Python_flowgraph_c_fast_scan_many_locals_L3248_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat) (a_nlocals : CVal),
    (let s_1 := defaultCEnv "PyMem_Calloc" [(evalBinOp .sub a_nlocals (CVal.int 64)), (CVal.opaque "sizeof_Py_ssize_t" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn (fuel + 2)) [(CVal.ptr o_entryblock), a_nlocals] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn (fuel + 2)) [(CVal.ptr o_entryblock), a_nlocals] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Calloc" [(evalBinOp .sub a_nlocals (CVal.int 64)), (CVal.opaque "sizeof_Py_ssize_t" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn (fuel + 2)) [(CVal.ptr o_entryblock), a_nlocals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Calloc" [(evalBinOp .sub a_nlocals (CVal.int 64)), (CVal.opaque "sizeof_Py_ssize_t" [])] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_entryblock "b_iused"))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_entryblock "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn (fuel + 2)) [(CVal.ptr o_entryblock), a_nlocals] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_fast_scan_many_locals_L3248_thm : c_Python_flowgraph_c_fast_scan_many_locals_L3248_spec := by unfold c_Python_flowgraph_c_fast_scan_many_locals_L3248_spec c_Python_flowgraph_c_fast_scan_many_locals_L3248_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3446-3474` (`mark_warm`). -/
def c_Python_flowgraph_c_mark_warm_L3446_fn (fuel : Nat) : CFunc :=
  { name := "mark_warm"
    pyFile := "Python/flowgraph.c"
    lineStart := 3446
    lineEnd := 3474
    params := ["entryblock"]
    body := (.seq (.callAssign "stack" "make_cfg_traversal_stack" [(.var "entryblock")]) (.seq (.ifElse (.binop .eq (.var "stack") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "sp" (.var "stack")) (.seq (.exprStmt (.var "entryblock")) (.seq (.assignField (.var "entryblock") "b_visited" (.int 1)) (.seq (.whileLoop fuel (.binop .gt (.var "sp") (.var "stack")) (.seq (.assignLocal "b" (.unop .deref (.binop .sub (.var "sp") (.int 1)))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "b") "b_except_handler"))])) (.seq (.assignField (.var "b") "b_warm" (.int 1)) (.seq (.assignLocal "next" (.field (.var "b") "b_next")) (.seq (.ifElse (.binop .and (.binop .and (.var "next") (.unop .not (.call "basicblock_nofallthrough" [(.var "b")]))) (.unop .not (.field (.var "next") "b_visited"))) (.seq (.exprStmt (.var "next")) (.assignField (.var "next") "b_visited" (.int 1))) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.ifElse (.binop .and (.call "is_jump" [(.var "instr")]) (.unop .not (.field (.field (.var "instr") "i_target") "b_visited"))) (.seq (.exprStmt (.field (.var "instr") "i_target")) (.assignField (.field (.var "instr") "i_target") "b_visited" (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "stack")])) (.ret (.int 0))))))))) }

def c_Python_flowgraph_c_mark_warm_L3446_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (let s_1 := defaultCEnv "make_cfg_traversal_stack" [(CVal.ptr o_entryblock)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_mark_warm_L3446_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "make_cfg_traversal_stack" [(CVal.ptr o_entryblock)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 s_1.1)).truthy = false → (callCFuncRet (c_Python_flowgraph_c_mark_warm_L3446_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_mark_warm_L3446_thm : c_Python_flowgraph_c_mark_warm_L3446_spec := by unfold c_Python_flowgraph_c_mark_warm_L3446_spec c_Python_flowgraph_c_mark_warm_L3446_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3608-3640` (`convert_pseudo_conditional_jumps`). -/
def c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_fn (fuel : Nat) : CFunc :=
  { name := "convert_pseudo_conditional_jumps"
    pyFile := "Python/flowgraph.c"
    lineStart := 3608
    lineEnd := 3640
    params := ["g"]
    body := (.seq (.assignLocal "entryblock" (.field (.var "g") "g_entryblock")) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.ifElse (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 258)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 259))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "i") (.binop .sub (.field (.var "b") "b_iused") (.int 1)))])) (.seq (.assignField (.var "instr") "i_opcode" (.ite (.binop .eq (.field (.var "instr") "i_opcode") (.int 258)) (.int 99) (.int 102))) (.seq (.assignLocal "loc" (.field (.var "instr") "i_loc")) (.seq (.assignLocal "except" (.field (.var "instr") "i_except")) (.seq (.assignLocal "copy" (.opaque "init_list" [(.int 57), (.int 1), (.var "loc"), (.int 0)])) (.seq (.ifElse (.binop .eq (.call "basicblock_insert_instruction" [(.var "b"), (.binop .add (.var "i") (.int 1)), (.unop .addr (.var "copy"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "to_bool" (.opaque "init_list" [(.int 37), (.int 0), (.var "loc"), (.int 0)])) (.ifElse (.binop .eq (.call "basicblock_insert_instruction" [(.var "b"), (.binop .add (.var "i") (.int 1)), (.unop .addr (.var "to_bool"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.int 0)))) }

def c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_g "g_entryblock") "b_iused"))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_thm : c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_spec := by unfold c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_spec c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3643-3663` (`convert_pseudo_ops`). -/
def c_Python_flowgraph_c_convert_pseudo_ops_L3643_fn (fuel : Nat) : CFunc :=
  { name := "convert_pseudo_ops"
    pyFile := "Python/flowgraph.c"
    lineStart := 3643
    lineEnd := 3663
    params := ["g"]
    body := (.seq (.assignLocal "entryblock" (.field (.var "g") "g_entryblock")) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.ifElse (.call "is_block_push" [(.var "instr")]) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 261)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_pseudo_target" [(.int 261), (.int 83)])])) (.assignField (.var "instr") "i_opcode" (.int 83))) (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 266)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_pseudo_target" [(.int 266), (.int 111)])])) (.assignField (.var "instr") "i_opcode" (.int 111))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.call "remove_redundant_nops_and_jumps" [(.var "g")])))) }

def c_Python_flowgraph_c_convert_pseudo_ops_L3643_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (let s_1 := defaultCEnv "remove_redundant_nops_and_jumps" [(CVal.ptr o_g)] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_convert_pseudo_ops_L3643_fn (fuel + 2)) [(CVal.ptr o_g)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "remove_redundant_nops_and_jumps" [(CVal.ptr o_g)] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_g "g_entryblock") "b_iused"))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_convert_pseudo_ops_L3643_fn (fuel + 2)) [(CVal.ptr o_g)] h = s_1.1)))

theorem c_Python_flowgraph_c_convert_pseudo_ops_L3643_thm : c_Python_flowgraph_c_convert_pseudo_ops_L3643_spec := by unfold c_Python_flowgraph_c_convert_pseudo_ops_L3643_spec c_Python_flowgraph_c_convert_pseudo_ops_L3643_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3686-3728` (`duplicate_exits_without_lineno`). -/
def c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_fn (fuel : Nat) : CFunc :=
  { name := "duplicate_exits_without_lineno"
    pyFile := "Python/flowgraph.c"
    lineStart := 3686
    lineEnd := 3728
    params := ["g"]
    body := (.seq (.assignLocal "next_lbl" (.binop .add (.call "get_max_label" [(.field (.var "g") "g_entryblock")]) (.int 1))) (.seq (.assignLocal "entryblock" (.field (.var "g") "g_entryblock")) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "last") (.int 0)) .nop .nop) (.ifElse (.call "is_jump" [(.var "last")]) (.seq (.callAssign "target" "next_nonempty_block" [(.field (.var "last") "i_target")]) (.ifElse (.binop .and (.call "is_exit_or_eval_check_without_lineno" [(.var "target")]) (.binop .gt (.field (.var "target") "b_predecessors") (.int 1))) (.seq (.callAssign "new_target" "copy_basicblock" [(.var "g"), (.var "target")]) (.seq (.ifElse (.binop .eq (.var "new_target") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.index (.field (.var "new_target") "b_instr") (.int 0)) "i_loc" (.field (.var "last") "i_loc")) (.seq (.assignField (.var "last") "i_target" (.var "new_target")) (.seq (.assignField (.var "target") "b_predecessors" (.binop .sub (.field (.var "target") "b_predecessors") (.int 1))) (.seq (.assignField (.var "new_target") "b_predecessors" (.int 1)) (.seq (.assignField (.var "new_target") "b_next" (.field (.var "target") "b_next")) (.seq (.assignField (.field (.var "new_target") "b_label") "id" (.binop .add (.var "next_lbl") (.int 1))) (.assignField (.var "target") "b_next" (.var "new_target")))))))))) .nop)) .nop))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.ifElse (.binop .and (.binop .and (.unop .not (.call "basicblock_nofallthrough" [(.var "b")])) (.field (.var "b") "b_next")) (.binop .gt (.field (.var "b") "b_iused") (.int 0))) (.ifElse (.call "is_exit_or_eval_check_without_lineno" [(.field (.var "b") "b_next")]) (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "last") (.int 0))])) (.assignField (.index (.field (.field (.var "b") "b_next") "b_instr") (.int 0)) "i_loc" (.field (.var "last") "i_loc")))) .nop) .nop) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.int 0)))))) }

def c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat),
    (let s_1 := defaultCEnv "get_max_label" [(h.fields o_g "g_entryblock")] h; (((evalBinOp .ne (s_1.2.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_fn (fuel + 2)) [(CVal.ptr o_g)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_thm : c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_spec := by unfold c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_spec c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3841-3885` (`build_cellfixedoffsets`). -/
def c_Python_flowgraph_c_build_cellfixedoffsets_L3841_fn (fuel : Nat) : CFunc :=
  { name := "build_cellfixedoffsets"
    pyFile := "Python/flowgraph.c"
    lineStart := 3841
    lineEnd := 3885
    params := ["umd"]
    body := (.seq (.callAssign "nlocals" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_varnames")]) (.seq (.callAssign "ncellvars" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_cellvars")]) (.seq (.callAssign "nfreevars" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_freevars")]) (.seq (.assignLocal "noffsets" (.binop .add (.var "ncellvars") (.var "nfreevars"))) (.seq (.assignLocal "fixed" (.ite (.binop .gt (.var "noffsets") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_int" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "noffsets") (.opaque "sizeof_int" []))]))) (.seq (.ifElse (.binop .eq (.var "fixed") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "noffsets")) (.seq (.assignIndex (.var "fixed") (.var "i") (.binop .add (.var "nlocals") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.field (.var "umd") "u_cellvars"), (.unop .addr (.var "pos")), (.unop .addr (.var "varname")), (.unop .addr (.var "cellindex"))]) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.field (.var "umd") "u_varnames"), (.var "varname"), (.unop .addr (.var "varindex"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "varindex") (.int 0)) .nop .nop) (.seq (.callAssign "argoffset" "PyLong_AsInt" [(.var "varindex")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "varindex")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "argoffset") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) .nop .nop) (.seq (.callAssign "oldindex" "PyLong_AsInt" [(.var "cellindex")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "oldindex") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) .nop .nop) (.assignIndex (.var "fixed") (.var "oldindex") (.var "argoffset")))))))))) (.seq (.ret (.var "fixed")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "fixed")])) (.ret (.int 0))))))))))))) }

def c_Python_flowgraph_c_build_cellfixedoffsets_L3841_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_umd : Nat),
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; let s_4 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_2.1 s_3.1) (CVal.opaque "sizeof_int" []))] s_3.2; (((evalBinOp .eq (if ((evalBinOp .gt (evalBinOp .add s_2.1 s_3.1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_int" [])))).truthy then ((CVal.int 0), s_3.2) else (s_4.1, s_4.2)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_flowgraph_c_build_cellfixedoffsets_L3841_fn (fuel + 2)) [(CVal.ptr o_umd)] h).exc.isSome = true ∧ callCFuncRet (c_Python_flowgraph_c_build_cellfixedoffsets_L3841_fn (fuel + 2)) [(CVal.ptr o_umd)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; let s_4 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_2.1 s_3.1) (CVal.opaque "sizeof_int" []))] s_3.2; let s_5 := defaultCEnv "PyDict_Next" [((if ((evalBinOp .gt (evalBinOp .add s_2.1 s_3.1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_int" [])))).truthy then ((CVal.int 0), s_3.2) else (s_4.1, s_4.2)).2.fields o_umd "u_cellvars"), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] (if ((evalBinOp .gt (evalBinOp .add s_2.1 s_3.1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_int" [])))).truthy then ((CVal.int 0), s_3.2) else (s_4.1, s_4.2)).2; (((evalBinOp .eq (if ((evalBinOp .gt (evalBinOp .add s_2.1 s_3.1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_int" [])))).truthy then ((CVal.int 0), s_3.2) else (s_4.1, s_4.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add s_2.1 s_3.1))).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Python_flowgraph_c_build_cellfixedoffsets_L3841_fn (fuel + 2)) [(CVal.ptr o_umd)] h = (if ((evalBinOp .gt (evalBinOp .add s_2.1 s_3.1) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_int" [])))).truthy then ((CVal.int 0), s_3.2) else (s_4.1, s_4.2)).1)))

theorem c_Python_flowgraph_c_build_cellfixedoffsets_L3841_thm : c_Python_flowgraph_c_build_cellfixedoffsets_L3841_spec := by unfold c_Python_flowgraph_c_build_cellfixedoffsets_L3841_spec c_Python_flowgraph_c_build_cellfixedoffsets_L3841_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3948-3990` (`fix_cell_offsets`). -/
def c_Python_flowgraph_c_fix_cell_offsets_L3948_fn (fuel : Nat) : CFunc :=
  { name := "fix_cell_offsets"
    pyFile := "Python/flowgraph.c"
    lineStart := 3948
    lineEnd := 3990
    params := ["umd", "entryblock", "fixedmap"]
    body := (.seq (.callAssign "nlocals" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_varnames")]) (.seq (.callAssign "ncellvars" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_cellvars")]) (.seq (.callAssign "nfreevars" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_freevars")]) (.seq (.assignLocal "noffsets" (.binop .add (.var "ncellvars") (.var "nfreevars"))) (.seq (.assignLocal "numdropped" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "noffsets")) (.seq (.ifElse (.binop .eq (.index (.var "fixedmap") (.var "i")) (.binop .add (.var "i") (.var "nlocals"))) (.assignIndex (.var "fixedmap") (.var "i") (.binop .sub (.index (.var "fixedmap") (.var "i")) (.var "numdropped"))) (.assignLocal "numdropped" (.binop .add (.var "numdropped") (.int 1)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "inst" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "inst") "i_opcode") (.int 67))])) (.seq (.assignLocal "oldoffset" (.field (.var "inst") "i_oparg")) (.switch (.field (.var "inst") "i_opcode") [(96, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "oldoffset") (.var "noffsets"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.index (.var "fixedmap") (.var "oldoffset")) (.int 0))])) (.assignField (.var "inst") "i_oparg" (.index (.var "fixedmap") (.var "oldoffset"))))))] .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.ret (.var "numdropped"))))))))) }

def c_Python_flowgraph_c_fix_cell_offsets_L3948_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_umd : Nat) (o_entryblock : Nat) (o_fixedmap : Nat),
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; (((evalBinOp .lt (CVal.int 0) (evalBinOp .add s_2.1 s_3.1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fix_cell_offsets_L3948_fn (fuel + 2)) [(CVal.ptr o_umd), (CVal.ptr o_entryblock), (CVal.ptr o_fixedmap)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; (((evalBinOp .lt (CVal.int 0) (evalBinOp .add s_2.1 s_3.1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_entryblock "b_iused"))).truthy = false → ((evalBinOp .ne (s_3.2.fields o_entryblock "b_next") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fix_cell_offsets_L3948_fn (fuel + 2)) [(CVal.ptr o_umd), (CVal.ptr o_entryblock), (CVal.ptr o_fixedmap)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; (((evalBinOp .lt (CVal.int 0) (evalBinOp .add s_2.1 s_3.1))).truthy = true → ((evalBinOp .eq (s_3.2.arr o_fixedmap 0) (evalBinOp .add (CVal.int 0) s_1.1))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .add s_2.1 s_3.1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fix_cell_offsets_L3948_fn (fuel + 2)) [(CVal.ptr o_umd), (CVal.ptr o_entryblock), (CVal.ptr o_fixedmap)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; (((evalBinOp .lt (CVal.int 0) (evalBinOp .add s_2.1 s_3.1))).truthy = true → ((evalBinOp .eq (s_3.2.arr o_fixedmap 0) (evalBinOp .add (CVal.int 0) s_1.1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .add s_2.1 s_3.1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_fix_cell_offsets_L3948_fn (fuel + 2)) [(CVal.ptr o_umd), (CVal.ptr o_entryblock), (CVal.ptr o_fixedmap)] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))))

theorem c_Python_flowgraph_c_fix_cell_offsets_L3948_thm : c_Python_flowgraph_c_fix_cell_offsets_L3948_spec := by unfold c_Python_flowgraph_c_fix_cell_offsets_L3948_spec c_Python_flowgraph_c_fix_cell_offsets_L3948_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:3993-4024` (`prepare_localsplus`). -/
def c_Python_flowgraph_c_prepare_localsplus_L3993_fn : CFunc :=
  { name := "prepare_localsplus"
    pyFile := "Python/flowgraph.c"
    lineStart := 3993
    lineEnd := 4024
    params := ["umd", "g"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_varnames")]) (.int 2147483647))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_cellvars")]) (.int 2147483647))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_freevars")]) (.int 2147483647))])) (.seq (.callAssign "nlocals" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_varnames")]) (.seq (.callAssign "ncellvars" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_cellvars")]) (.seq (.callAssign "nfreevars" "__cwp_PyDict_GET_SIZE" [(.field (.var "umd") "u_freevars")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.binop .sub (.binop .sub (.int 2147483647) (.var "nlocals")) (.var "ncellvars")) (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.binop .sub (.binop .sub (.binop .sub (.int 2147483647) (.var "nlocals")) (.var "ncellvars")) (.var "nfreevars")) (.int 0))])) (.seq (.assignLocal "nlocalsplus" (.binop .add (.binop .add (.var "nlocals") (.var "ncellvars")) (.var "nfreevars"))) (.seq (.callAssign "cellfixedoffsets" "build_cellfixedoffsets" [(.var "umd")]) (.seq (.ifElse (.binop .eq (.var "cellfixedoffsets") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "insert_prefix_instructions" [(.var "umd"), (.field (.var "g") "g_entryblock"), (.var "cellfixedoffsets"), (.var "nfreevars")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "cellfixedoffsets")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "numdropped" "fix_cell_offsets" [(.var "umd"), (.field (.var "g") "g_entryblock"), (.var "cellfixedoffsets")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "cellfixedoffsets")])) (.seq (.assignLocal "cellfixedoffsets" (.int 0)) (.seq (.ifElse (.binop .lt (.var "numdropped") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "nlocalsplus" (.binop .sub (.var "nlocalsplus") (.var "numdropped"))) (.ret (.var "nlocalsplus"))))))))))))))))))) }

def c_Python_flowgraph_c_prepare_localsplus_L3993_spec : Prop :=
  ∀ (h : CHeap) (o_umd : Nat) (o_g : Nat),
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; let s_4 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_3.2.fields o_umd "u_varnames")] s_3.2; let s_5 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_4.2.fields o_umd "u_cellvars")] s_4.2; let s_6 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_5.2.fields o_umd "u_freevars")] s_5.2; let s_7 := defaultCEnv "build_cellfixedoffsets" [(CVal.ptr o_umd)] s_6.2; (((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_prepare_localsplus_L3993_fn [(CVal.ptr o_umd), (CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; let s_4 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_3.2.fields o_umd "u_varnames")] s_3.2; let s_5 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_4.2.fields o_umd "u_cellvars")] s_4.2; let s_6 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_5.2.fields o_umd "u_freevars")] s_5.2; let s_7 := defaultCEnv "build_cellfixedoffsets" [(CVal.ptr o_umd)] s_6.2; let s_8 := defaultCEnv "insert_prefix_instructions" [(CVal.ptr o_umd), (s_7.2.fields o_g "g_entryblock"), s_7.1, s_6.1] s_7.2; (((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (s_8.1).truthy = true → (callCFuncRet c_Python_flowgraph_c_prepare_localsplus_L3993_fn [(CVal.ptr o_umd), (CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; let s_4 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_3.2.fields o_umd "u_varnames")] s_3.2; let s_5 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_4.2.fields o_umd "u_cellvars")] s_4.2; let s_6 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_5.2.fields o_umd "u_freevars")] s_5.2; let s_7 := defaultCEnv "build_cellfixedoffsets" [(CVal.ptr o_umd)] s_6.2; let s_8 := defaultCEnv "insert_prefix_instructions" [(CVal.ptr o_umd), (s_7.2.fields o_g "g_entryblock"), s_7.1, s_6.1] s_7.2; let s_9 := defaultCEnv "fix_cell_offsets" [(CVal.ptr o_umd), (s_8.2.fields o_g "g_entryblock"), s_7.1] s_8.2; (((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (s_8.1).truthy = false → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_prepare_localsplus_L3993_fn [(CVal.ptr o_umd), (CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(h.fields o_umd "u_varnames")] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_1.2.fields o_umd "u_cellvars")] s_1.2; let s_3 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_2.2.fields o_umd "u_freevars")] s_2.2; let s_4 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_3.2.fields o_umd "u_varnames")] s_3.2; let s_5 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_4.2.fields o_umd "u_cellvars")] s_4.2; let s_6 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(s_5.2.fields o_umd "u_freevars")] s_5.2; let s_7 := defaultCEnv "build_cellfixedoffsets" [(CVal.ptr o_umd)] s_6.2; let s_8 := defaultCEnv "insert_prefix_instructions" [(CVal.ptr o_umd), (s_7.2.fields o_g "g_entryblock"), s_7.1, s_6.1] s_7.2; let s_9 := defaultCEnv "fix_cell_offsets" [(CVal.ptr o_umd), (s_8.2.fields o_g "g_entryblock"), s_7.1] s_8.2; (((evalBinOp .eq s_7.1 (CVal.int 0))).truthy = false → (s_8.1).truthy = false → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_prepare_localsplus_L3993_fn [(CVal.ptr o_umd), (CVal.ptr o_g)] h = (evalBinOp .sub (evalBinOp .add (evalBinOp .add s_4.1 s_5.1) s_6.1) s_9.1))))

theorem c_Python_flowgraph_c_prepare_localsplus_L3993_thm : c_Python_flowgraph_c_prepare_localsplus_L3993_spec := by unfold c_Python_flowgraph_c_prepare_localsplus_L3993_spec c_Python_flowgraph_c_prepare_localsplus_L3993_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:4092-4126` (`_PyCfg_ToInstructionSequence`). -/
def c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn (fuel : Nat) : CFunc :=
  { name := "_PyCfg_ToInstructionSequence"
    pyFile := "Python/flowgraph.c"
    lineStart := 4092
    lineEnd := 4126
    params := ["g", "seq"]
    body := (.seq (.assignLocal "lbl" (.int 0)) (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.assignField (.var "b") "b_label" (.opaque "compound_lit" [])) (.assignLocal "lbl" (.binop .add (.var "lbl") (.int 1)))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.seq (.assignLocal "b" (.field (.var "g") "g_entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.ifElse (.binop .eq (.call "_PyInstructionSequence_UseLabel" [(.var "seq"), (.field (.field (.var "b") "b_label") "id")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "b") "b_iused")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "b") "b_instr") (.var "i")))) (.seq (.ifElse (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 264)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 265))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 263)))) (.assignField (.var "instr") "i_oparg" (.field (.field (.field (.var "instr") "i_target") "b_label") "id")) .nop) (.seq (.ifElse (.binop .eq (.call "_PyInstructionSequence_Addop" [(.var "seq"), (.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg"), (.field (.var "instr") "i_loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "hi" (.unop .addr (.field (.index (.field (.var "seq") "s_instrs") (.binop .sub (.field (.var "seq") "s_used") (.int 1))) "i_except_handler_info"))) (.ifElse (.binop .ne (.field (.var "instr") "i_except") (.int 0)) (.seq (.assignField (.var "hi") "h_label" (.field (.field (.field (.var "instr") "i_except") "b_label") "id")) (.seq (.assignField (.var "hi") "h_startdepth" (.field (.field (.var "instr") "i_except") "b_startdepth")) (.assignField (.var "hi") "h_preserve_lasti" (.field (.field (.var "instr") "i_except") "b_preserve_lasti")))) (.assignField (.var "hi") "h_label" (.unop .neg (.int 1)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) (.assignLocal "b" (.field (.var "b") "b_next"))))) (.seq (.ifElse (.binop .lt (.call "_PyInstructionSequence_ApplyLabelMap" [(.var "seq")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_g : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_seq)] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn (fuel + 2)) [(CVal.ptr o_g), (CVal.ptr o_seq)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_seq)] h; (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn (fuel + 2)) [(CVal.ptr o_g), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_seq)] (setFieldVal h (h.fields o_g "g_entryblock") "b_label" (CVal.opaque "compound_lit" [])); (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal (setFieldVal h (h.fields o_g "g_entryblock") "b_label" (CVal.opaque "compound_lit" [])) (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → ((evalBinOp .ne ((setFieldVal h (h.fields o_g "g_entryblock") "b_label" (CVal.opaque "compound_lit" [])).fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn (fuel + 2)) [(CVal.ptr o_g), (CVal.ptr o_seq)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_seq)] (setFieldVal h (h.fields o_g "g_entryblock") "b_label" (CVal.opaque "compound_lit" [])); (((evalBinOp .ne (h.fields o_g "g_entryblock") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal (setFieldVal h (h.fields o_g "g_entryblock") "b_label" (CVal.opaque "compound_lit" [])) (h.fields o_g "g_entryblock") "b_next") (CVal.int 0))).truthy = false → ((evalBinOp .ne ((setFieldVal h (h.fields o_g "g_entryblock") "b_label" (CVal.opaque "compound_lit" [])).fields o_g "g_entryblock") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn (fuel + 2)) [(CVal.ptr o_g), (CVal.ptr o_seq)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_thm : c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_spec := by unfold c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_spec c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1265-1278` (`inline_small_or_no_lineno_blocks`). -/
def c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_fn (fuel : Nat) : CFunc :=
  { name := "inline_small_or_no_lineno_blocks"
    pyFile := "Python/flowgraph.c"
    lineStart := 1265
    lineEnd := 1278
    params := ["entryblock"]
    body := (.seq (.seq (.seq (.assignLocal "changes" (.int 0)) (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.callAssign "res" "basicblock_inline_small_or_no_lineno_blocks" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.var "res") (.assignLocal "changes" (.int 1)) .nop))) (.assignLocal "b" (.field (.var "b") "b_next")))))) (.whileLoop fuel (.var "changes") (.seq (.assignLocal "changes" (.int 0)) (.seq (.assignLocal "b" (.var "entryblock")) (.whileLoop fuel (.binop .ne (.var "b") (.int 0)) (.seq (.seq (.callAssign "res" "basicblock_inline_small_or_no_lineno_blocks" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.var "res") (.assignLocal "changes" (.int 1)) .nop))) (.assignLocal "b" (.field (.var "b") "b_next")))))))) (.ret (.var "changes"))) }

def c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_entryblock : Nat),
    (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "basicblock_inline_small_or_no_lineno_blocks" [(CVal.ptr o_entryblock)] h; (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "basicblock_inline_small_or_no_lineno_blocks" [(CVal.ptr o_entryblock)] h; (((evalBinOp .ne (CVal.ptr o_entryblock) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .ne (s_1.2.fields o_entryblock "b_next") (CVal.int 0))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_fn (fuel + 2)) [(CVal.ptr o_entryblock)] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_thm : c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_spec := by unfold c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_spec c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1394-1412` (`get_const_loading_instrs`). -/
def c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn (fuel : Nat) : CFunc :=
  { name := "get_const_loading_instrs"
    pyFile := "Python/flowgraph.c"
    lineStart := 1394
    lineEnd := 1412
    params := ["bb", "start", "instrs", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "start") (.field (.var "bb") "b_iused"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "size") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "size") (.int 30))])) (.seq (.seq .nop (.whileLoop fuel (.binop .and (.binop .ge (.var "start") (.int 0)) (.binop .gt (.var "size") (.int 0))) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "bb") "b_instr") (.var "start")))) (.seq (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 25)) .nop .nop) (.seq (.ifElse (.unop .not (.call "loads_const" [(.field (.var "instr") "i_opcode")])) (.ret (.int 0)) .nop) (.assignIndex (.var "instrs") (.binop .sub (.var "size") (.int 1)) (.var "instr"))))) (.assignLocal "start" (.binop .sub (.var "start") (.int 1)))))) (.ret (.binop .eq (.var "size") (.int 0))))))) }

def c_Python_flowgraph_c_get_const_loading_instrs_L1394_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bb : Nat) (i_start : Int) (o_instrs : Nat) (a_size : CVal),
    (((evalBinOp .and (evalBinOp .ge (CVal.int i_start) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_start), (CVal.ptr o_instrs), a_size] h = (evalBinOp .eq a_size (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "loads_const" [(fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode")] h; (((evalBinOp .and (evalBinOp .ge (CVal.int i_start) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = true → ((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode") (CVal.int 25))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_start), (CVal.ptr o_instrs), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "loads_const" [(fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode")] h; (((evalBinOp .and (evalBinOp .ge (CVal.int i_start) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = true → ((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode") (CVal.int 25))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .ge (evalBinOp .sub (CVal.int i_start) (CVal.int 1)) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_start), (CVal.ptr o_instrs), a_size] h = (evalBinOp .eq a_size (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "loads_const" [(fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode")] h; (((evalBinOp .and (evalBinOp .ge (CVal.int i_start) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = true → ((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode") (CVal.int 25))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_start), (CVal.ptr o_instrs), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "loads_const" [(fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode")] h; (((evalBinOp .and (evalBinOp .ge (CVal.int i_start) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = true → ((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_bb "b_instr") (CVal.int i_start))) "i_opcode") (CVal.int 25))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .and (evalBinOp .ge (evalBinOp .sub (CVal.int i_start) (CVal.int 1)) (CVal.int 0)) (evalBinOp .gt a_size (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn (fuel + 2)) [(CVal.ptr o_bb), (CVal.int i_start), (CVal.ptr o_instrs), a_size] h = (evalBinOp .eq a_size (CVal.int 0)))))

theorem c_Python_flowgraph_c_get_const_loading_instrs_L1394_thm : c_Python_flowgraph_c_get_const_loading_instrs_L1394_spec := by unfold c_Python_flowgraph_c_get_const_loading_instrs_L1394_spec c_Python_flowgraph_c_get_const_loading_instrs_L1394_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1419-1427` (`nop_out`). -/
def c_Python_flowgraph_c_nop_out_L1419_fn (fuel : Nat) : CFunc :=
  { name := "nop_out"
    pyFile := "Python/flowgraph.c"
    lineStart := 1419
    lineEnd := 1427
    params := ["instrs", "size"]
    body := (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.assignLocal "instr" (.index (.var "instrs") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "instr") "i_opcode") (.int 25))])) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 25)) "flags") (.int 1)))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 25)) (.assignField (.var "_instr__ptr_") "i_oparg" (.int 0))))) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.assignField (.var "_instr__ptr_") "i_loc" (.var "NO_LOCATION")))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) }

def c_Python_flowgraph_c_nop_out_L1419_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_instrs : Nat) (a_size : CVal),
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c_nop_out_L1419_fn (fuel + 2)) [(CVal.ptr o_instrs), a_size] h) = h)) ∧
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → ((callCFuncHeap (c_Python_flowgraph_c_nop_out_L1419_fn (fuel + 2)) [(CVal.ptr o_instrs), a_size] h).fields = ((setFieldVal (setFieldVal (setFieldVal h (h.arr o_instrs 0) "i_opcode" (CVal.int 25)) (h.arr o_instrs 0) "i_oparg" (CVal.int 0)) (h.arr o_instrs 0) "i_loc" CVal.null)).fields ∧ (callCFuncHeap (c_Python_flowgraph_c_nop_out_L1419_fn (fuel + 2)) [(CVal.ptr o_instrs), a_size] h).exc = ((setFieldVal (setFieldVal (setFieldVal h (h.arr o_instrs 0) "i_opcode" (CVal.int 25)) (h.arr o_instrs 0) "i_oparg" (CVal.int 0)) (h.arr o_instrs 0) "i_loc" CVal.null)).exc))

theorem c_Python_flowgraph_c_nop_out_L1419_thm : c_Python_flowgraph_c_nop_out_L1419_spec := by unfold c_Python_flowgraph_c_nop_out_L1419_spec c_Python_flowgraph_c_nop_out_L1419_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1435-1451` (`maybe_instr_make_load_smallint`). -/
def c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn : CFunc :=
  { name := "maybe_instr_make_load_smallint"
    pyFile := "Python/flowgraph.c"
    lineStart := 1435
    lineEnd := 1451
    params := ["instr", "newconst", "consts", "const_cache"]
    body := (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "newconst"), (.unop .addr (.var "PyLong_Type"))]) (.seq (.callAssign "val" "PyLong_AsLongAndOverflow" [(.var "newconst"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "val") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .and (.binop .and (.binop .and (.unop .not (.var "overflow")) (.binop .and (.binop .le (.unop .neg (.int 5)) (.var "val")) (.binop .lt (.var "val") (.int 1025)))) (.binop .le (.int 0) (.var "val"))) (.binop .le (.var "val") (.int 255))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsImmortal" [(.var "newconst")])])) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 93)) "flags") (.int 1))])) (.seq (.assignLocal "_instr__ptr_" (.var "instr")) (.seq (.assignField (.var "_instr__ptr_") "i_opcode" (.int 93)) (.assignField (.var "_instr__ptr_") "i_oparg" (.var "val"))))) (.ret (.int 1)))) .nop))) .nop) (.ret (.int 0))) }

def c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_spec : Prop :=
  ∀ (h : CHeap) (o_instr : Nat) (o_newconst : Nat) (a_consts : CVal) (a_const_cache : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsLongAndOverflow" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsLongAndOverflow" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalUnOp .not CVal.null) (evalBinOp .and (evalBinOp .le (evalUnOp .neg (CVal.int 5)) s_2.1) (evalBinOp .lt s_2.1 (CVal.int 1025)))) (evalBinOp .le (CVal.int 0) s_2.1)) (evalBinOp .le s_2.1 (CVal.int 255)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsLongAndOverflow" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalUnOp .not CVal.null) (evalBinOp .and (evalBinOp .le (evalUnOp .neg (CVal.int 5)) s_2.1) (evalBinOp .lt s_2.1 (CVal.int 1025)))) (evalBinOp .le (CVal.int 0) s_2.1)) (evalBinOp .le s_2.1 (CVal.int 255)))).truthy = false → (callCFuncRet c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_newconst), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = false → (callCFuncRet c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn [(CVal.ptr o_instr), (CVal.ptr o_newconst), a_consts, a_const_cache] h = (CVal.int 0))))

theorem c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_thm : c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_spec := by unfold c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_spec c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1774-1787` (`const_folding_check_complexity`). -/
def c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn (fuel : Nat) : CFunc :=
  { name := "const_folding_check_complexity"
    pyFile := "Python/flowgraph.c"
    lineStart := 1774
    lineEnd := 1787
    params := ["obj", "limit"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "obj")]), (.binop .shl (.int 1) (.int 26))]) (.seq (.assignLocal "limit" (.binop .sub (.var "limit") (.call "__cwp_PyTuple_GET_SIZE" [(.var "obj")]))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .and (.binop .ge (.var "limit") (.int 0)) (.binop .lt (.var "i") (.call "__cwp_PyTuple_GET_SIZE" [(.var "obj")]))) (.seq (.seq (.callAssign "limit" "const_folding_check_complexity" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "obj"), (.var "i")]), (.var "limit")]) (.ifElse (.binop .lt (.var "limit") (.int 0)) (.ret (.var "limit")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))) .nop) (.ret (.var "limit"))) }

def c_Python_flowgraph_c_const_folding_check_complexity_L1774_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_obj : Nat) (a_limit : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .ge (evalBinOp .sub a_limit (s_1.2.fields o_obj "__size__")) (CVal.int 0)) (evalBinOp .lt (CVal.int 0) (s_1.2.fields o_obj "__size__")))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn (fuel + 2)) [(CVal.ptr o_obj), a_limit] h = (evalBinOp .sub a_limit (s_1.2.fields o_obj "__size__"))))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_obj), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "const_folding_check_complexity" [s_2.1, (evalBinOp .sub a_limit (s_1.2.fields o_obj "__size__"))] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .ge (evalBinOp .sub a_limit (s_1.2.fields o_obj "__size__")) (CVal.int 0)) (evalBinOp .lt (CVal.int 0) (s_1.2.fields o_obj "__size__")))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn (fuel + 2)) [(CVal.ptr o_obj), a_limit] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [(CVal.ptr o_obj), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "const_folding_check_complexity" [s_2.1, (evalBinOp .sub a_limit (s_1.2.fields o_obj "__size__"))] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .ge (evalBinOp .sub a_limit (s_1.2.fields o_obj "__size__")) (CVal.int 0)) (evalBinOp .lt (CVal.int 0) (s_1.2.fields o_obj "__size__")))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ge s_3.1 (CVal.int 0)) (evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_3.2.fields o_obj "__size__")))).truthy = false → (callCFuncRet (c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn (fuel + 2)) [(CVal.ptr o_obj), a_limit] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; ((s_1.1).truthy = false → (callCFuncRet (c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn (fuel + 2)) [(CVal.ptr o_obj), a_limit] h = a_limit)))

theorem c_Python_flowgraph_c_const_folding_check_complexity_L1774_thm : c_Python_flowgraph_c_const_folding_check_complexity_L1774_spec := by unfold c_Python_flowgraph_c_const_folding_check_complexity_L1774_spec c_Python_flowgraph_c_const_folding_check_complexity_L1774_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1840-1857` (`const_folding_safe_power`). -/
def c_Python_flowgraph_c_const_folding_safe_power_L1840_fn : CFunc :=
  { name := "const_folding_safe_power"
    pyFile := "Python/flowgraph.c"
    lineStart := 1840
    lineEnd := 1857
    params := ["v", "w"]
    body := (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "w")]), (.binop .shl (.int 1) (.int 24))])) (.unop .not (.call "_PyLong_IsZero" [(.var "v")]))) (.call "_PyLong_IsPositive" [(.var "w")])) (.seq (.callAssign "vbits" "_PyLong_NumBits" [(.var "v")]) (.seq (.callAssign "wbits" "PyLong_AsSize_t" [(.var "w")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "vbits") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "wbits") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ifElse (.binop .gt (.var "vbits") (.binop .div (.int 128) (.var "wbits"))) (.ret (.int 0)) .nop))))) .nop) (.ret (.call "PyNumber_Power" [(.var "v"), (.var "w"), (.unop .addr (.opaque "Py_None" []))]))) }

def c_Python_flowgraph_c_const_folding_safe_power_L1840_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (o_w : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsPositive" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyLong_NumBits" [(CVal.ptr o_v)] s_4.2; let s_6 := defaultCEnv "PyLong_AsSize_t" [(CVal.ptr o_w)] s_5.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) s_4.1)).truthy = true → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_power_L1840_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsPositive" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyLong_NumBits" [(CVal.ptr o_v)] s_4.2; let s_6 := defaultCEnv "PyLong_AsSize_t" [(CVal.ptr o_w)] s_5.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) s_4.1)).truthy = true → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_5.1 (evalBinOp .div (CVal.int 128) s_6.1))).truthy = true → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_power_L1840_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsPositive" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyLong_NumBits" [(CVal.ptr o_v)] s_4.2; let s_6 := defaultCEnv "PyLong_AsSize_t" [(CVal.ptr o_w)] s_5.2; let s_7 := defaultCEnv "PyNumber_Power" [(CVal.ptr o_v), (CVal.ptr o_w), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_6.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) s_4.1)).truthy = true → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_5.1 (evalBinOp .div (CVal.int 128) s_6.1))).truthy = false → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_power_L1840_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsPositive" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "PyNumber_Power" [(CVal.ptr o_v), (CVal.ptr o_w), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_4.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) s_4.1)).truthy = false → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_power_L1840_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = s_5.1)))

theorem c_Python_flowgraph_c_const_folding_safe_power_L1840_thm : c_Python_flowgraph_c_const_folding_safe_power_L1840_spec := by unfold c_Python_flowgraph_c_const_folding_safe_power_L1840_spec c_Python_flowgraph_c_const_folding_safe_power_L1840_fn; c_wp_loop

/-- Mirror of `Python/flowgraph.c:1860-1877` (`const_folding_safe_lshift`). -/
def c_Python_flowgraph_c_const_folding_safe_lshift_L1860_fn : CFunc :=
  { name := "const_folding_safe_lshift"
    pyFile := "Python/flowgraph.c"
    lineStart := 1860
    lineEnd := 1877
    params := ["v", "w"]
    body := (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 24))]) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "w")]), (.binop .shl (.int 1) (.int 24))])) (.unop .not (.call "_PyLong_IsZero" [(.var "v")]))) (.unop .not (.call "_PyLong_IsZero" [(.var "w")]))) (.seq (.callAssign "vbits" "_PyLong_NumBits" [(.var "v")]) (.seq (.callAssign "wbits" "PyLong_AsSize_t" [(.var "w")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "vbits") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "wbits") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ifElse (.binop .or (.binop .gt (.var "wbits") (.int 128)) (.binop .gt (.var "vbits") (.binop .sub (.int 128) (.var "wbits")))) (.ret (.int 0)) .nop))))) .nop) (.ret (.call "PyNumber_Lshift" [(.var "v"), (.var "w")]))) }

def c_Python_flowgraph_c_const_folding_safe_lshift_L1860_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (o_w : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyLong_NumBits" [(CVal.ptr o_v)] s_4.2; let s_6 := defaultCEnv "PyLong_AsSize_t" [(CVal.ptr o_w)] s_5.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) (evalUnOp .not s_4.1))).truthy = true → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_lshift_L1860_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyLong_NumBits" [(CVal.ptr o_v)] s_4.2; let s_6 := defaultCEnv "PyLong_AsSize_t" [(CVal.ptr o_w)] s_5.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) (evalUnOp .not s_4.1))).truthy = true → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_6.1 (CVal.int 128)) (evalBinOp .gt s_5.1 (evalBinOp .sub (CVal.int 128) s_6.1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_lshift_L1860_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "_PyLong_NumBits" [(CVal.ptr o_v)] s_4.2; let s_6 := defaultCEnv "PyLong_AsSize_t" [(CVal.ptr o_w)] s_5.2; let s_7 := defaultCEnv "PyNumber_Lshift" [(CVal.ptr o_v), (CVal.ptr o_w)] s_6.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) (evalUnOp .not s_4.1))).truthy = true → ((evalBinOp .eq s_6.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_6.1 (CVal.int 128)) (evalBinOp .gt s_5.1 (evalBinOp .sub (CVal.int 128) s_6.1)))).truthy = false → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_lshift_L1860_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_w "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_v)] s_2.2; let s_4 := defaultCEnv "_PyLong_IsZero" [(CVal.ptr o_w)] s_3.2; let s_5 := defaultCEnv "PyNumber_Lshift" [(CVal.ptr o_v), (CVal.ptr o_w)] s_4.2; (((evalBinOp .and (evalBinOp .and (evalBinOp .and s_1.1 s_2.1) (evalUnOp .not s_3.1)) (evalUnOp .not s_4.1))).truthy = false → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_lshift_L1860_fn [(CVal.ptr o_v), (CVal.ptr o_w)] h = s_5.1)))

theorem c_Python_flowgraph_c_const_folding_safe_lshift_L1860_thm : c_Python_flowgraph_c_const_folding_safe_lshift_L1860_spec := by unfold c_Python_flowgraph_c_const_folding_safe_lshift_L1860_spec c_Python_flowgraph_c_const_folding_safe_lshift_L1860_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-flowgraph-c-fast-scan-many-locals-L3248"
    pyFile := "Python/flowgraph.c"
    pyFns := ["fast_scan_many_locals"]
    statement := "fast_scan_many_locals satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:3248-3292"
    status := .proven
    prop := ``c_Python_flowgraph_c_fast_scan_many_locals_L3248_spec
    thm := some ``c_Python_flowgraph_c_fast_scan_many_locals_L3248_thm },
  { id := "c-wp-Python-flowgraph-c-mark-warm-L3446"
    pyFile := "Python/flowgraph.c"
    pyFns := ["mark_warm"]
    statement := "mark_warm satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:3446-3474"
    status := .proven
    prop := ``c_Python_flowgraph_c_mark_warm_L3446_spec
    thm := some ``c_Python_flowgraph_c_mark_warm_L3446_thm },
  { id := "c-wp-Python-flowgraph-c-convert-pseudo-conditional-jumps-L3608"
    pyFile := "Python/flowgraph.c"
    pyFns := ["convert_pseudo_conditional_jumps"]
    statement := "convert_pseudo_conditional_jumps satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:3608-3640"
    status := .proven
    prop := ``c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_spec
    thm := some ``c_Python_flowgraph_c_convert_pseudo_conditional_jumps_L3608_thm },
  { id := "c-wp-Python-flowgraph-c-convert-pseudo-ops-L3643"
    pyFile := "Python/flowgraph.c"
    pyFns := ["convert_pseudo_ops"]
    statement := "convert_pseudo_ops satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:3643-3663"
    status := .proven
    prop := ``c_Python_flowgraph_c_convert_pseudo_ops_L3643_spec
    thm := some ``c_Python_flowgraph_c_convert_pseudo_ops_L3643_thm },
  { id := "c-wp-Python-flowgraph-c-duplicate-exits-without-lineno-L3686"
    pyFile := "Python/flowgraph.c"
    pyFns := ["duplicate_exits_without_lineno"]
    statement := "duplicate_exits_without_lineno satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/flowgraph.c:3686-3728"
    status := .proven
    prop := ``c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_spec
    thm := some ``c_Python_flowgraph_c_duplicate_exits_without_lineno_L3686_thm },
  { id := "c-wp-Python-flowgraph-c-build-cellfixedoffsets-L3841"
    pyFile := "Python/flowgraph.c"
    pyFns := ["build_cellfixedoffsets"]
    statement := "build_cellfixedoffsets satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:3841-3885"
    status := .proven
    prop := ``c_Python_flowgraph_c_build_cellfixedoffsets_L3841_spec
    thm := some ``c_Python_flowgraph_c_build_cellfixedoffsets_L3841_thm },
  { id := "c-wp-Python-flowgraph-c-fix-cell-offsets-L3948"
    pyFile := "Python/flowgraph.c"
    pyFns := ["fix_cell_offsets"]
    statement := "fix_cell_offsets satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/flowgraph.c:3948-3990"
    status := .proven
    prop := ``c_Python_flowgraph_c_fix_cell_offsets_L3948_spec
    thm := some ``c_Python_flowgraph_c_fix_cell_offsets_L3948_thm },
  { id := "c-wp-Python-flowgraph-c-prepare-localsplus-L3993"
    pyFile := "Python/flowgraph.c"
    pyFns := ["prepare_localsplus"]
    statement := "prepare_localsplus satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/flowgraph.c:3993-4024"
    status := .proven
    prop := ``c_Python_flowgraph_c_prepare_localsplus_L3993_spec
    thm := some ``c_Python_flowgraph_c_prepare_localsplus_L3993_thm },
  { id := "c-wp-Python-flowgraph-c-PyCfg-ToInstructionSequence-L4092"
    pyFile := "Python/flowgraph.c"
    pyFns := ["_PyCfg_ToInstructionSequence"]
    statement := "_PyCfg_ToInstructionSequence satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/flowgraph.c:4092-4126"
    status := .proven
    prop := ``c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_spec
    thm := some ``c_Python_flowgraph_c__PyCfg_ToInstructionSequence_L4092_thm },
  { id := "c-wp-Python-flowgraph-c-inline-small-or-no-lineno-blocks-L1265"
    pyFile := "Python/flowgraph.c"
    pyFns := ["inline_small_or_no_lineno_blocks"]
    statement := "inline_small_or_no_lineno_blocks satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/flowgraph.c:1265-1278"
    status := .proven
    prop := ``c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_spec
    thm := some ``c_Python_flowgraph_c_inline_small_or_no_lineno_blocks_L1265_thm },
  { id := "c-wp-Python-flowgraph-c-get-const-loading-instrs-L1394"
    pyFile := "Python/flowgraph.c"
    pyFns := ["get_const_loading_instrs"]
    statement := "get_const_loading_instrs satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/flowgraph.c:1394-1412"
    status := .proven
    prop := ``c_Python_flowgraph_c_get_const_loading_instrs_L1394_spec
    thm := some ``c_Python_flowgraph_c_get_const_loading_instrs_L1394_thm },
  { id := "c-wp-Python-flowgraph-c-nop-out-L1419"
    pyFile := "Python/flowgraph.c"
    pyFns := ["nop_out"]
    statement := "nop_out satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/flowgraph.c:1419-1427"
    status := .proven
    prop := ``c_Python_flowgraph_c_nop_out_L1419_spec
    thm := some ``c_Python_flowgraph_c_nop_out_L1419_thm },
  { id := "c-wp-Python-flowgraph-c-maybe-instr-make-load-smallint-L1435"
    pyFile := "Python/flowgraph.c"
    pyFns := ["maybe_instr_make_load_smallint"]
    statement := "maybe_instr_make_load_smallint satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/flowgraph.c:1435-1451"
    status := .proven
    prop := ``c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_spec
    thm := some ``c_Python_flowgraph_c_maybe_instr_make_load_smallint_L1435_thm },
  { id := "c-wp-Python-flowgraph-c-const-folding-check-complexity-L1774"
    pyFile := "Python/flowgraph.c"
    pyFns := ["const_folding_check_complexity"]
    statement := "const_folding_check_complexity satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/flowgraph.c:1774-1787"
    status := .proven
    prop := ``c_Python_flowgraph_c_const_folding_check_complexity_L1774_spec
    thm := some ``c_Python_flowgraph_c_const_folding_check_complexity_L1774_thm },
  { id := "c-wp-Python-flowgraph-c-const-folding-safe-power-L1840"
    pyFile := "Python/flowgraph.c"
    pyFns := ["const_folding_safe_power"]
    statement := "const_folding_safe_power satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/flowgraph.c:1840-1857"
    status := .proven
    prop := ``c_Python_flowgraph_c_const_folding_safe_power_L1840_spec
    thm := some ``c_Python_flowgraph_c_const_folding_safe_power_L1840_thm },
  { id := "c-wp-Python-flowgraph-c-const-folding-safe-lshift-L1860"
    pyFile := "Python/flowgraph.c"
    pyFns := ["const_folding_safe_lshift"]
    statement := "const_folding_safe_lshift satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/flowgraph.c:1860-1877"
    status := .proven
    prop := ``c_Python_flowgraph_c_const_folding_safe_lshift_L1860_spec
    thm := some ``c_Python_flowgraph_c_const_folding_safe_lshift_L1860_thm }
]

end PyLean.CWP.CWave23h
