import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave13a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/flowgraph.c:743-751` (`copy_except_stack`). -/
def c_Python_flowgraph_c_copy_except_stack_L743_fn : CFunc :=
  { name := "copy_except_stack"
    pyFile := "Python/flowgraph.c"
    lineStart := 743
    lineEnd := 751
    params := ["stack"]
    body := (.seq (.callAssign "copy" "PyMem_Malloc" [(.opaque "sizeof_struct__PyCfgExceptStack" [])]) (.seq (.ifElse (.binop .eq (.var "copy") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "copy"), (.var "stack"), (.opaque "sizeof_struct__PyCfgExceptStack" [])])) (.ret (.var "copy"))))) }

def c_Python_flowgraph_c_copy_except_stack_L743_spec : Prop :=
  ∀ (h : CHeap) (a_stack : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_struct__PyCfgExceptStack" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_copy_except_stack_L743_fn [a_stack] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c_copy_except_stack_L743_fn [a_stack] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_struct__PyCfgExceptStack" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_copy_except_stack_L743_fn [a_stack] h = (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_struct__PyCfgExceptStack" [])] h).1))

theorem c_Python_flowgraph_c_copy_except_stack_L743_thm : c_Python_flowgraph_c_copy_except_stack_L743_spec := by unfold c_Python_flowgraph_c_copy_except_stack_L743_spec c_Python_flowgraph_c_copy_except_stack_L743_fn; c_wp

/-- Mirror of `Python/flowgraph.c:1308-1313` (`loads_const`). -/
def c_Python_flowgraph_c_loads_const_L1308_fn : CFunc :=
  { name := "loads_const"
    pyFile := "Python/flowgraph.c"
    lineStart := 1308
    lineEnd := 1313
    params := ["opcode"]
    body := (.ret (.binop .or (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 2)) (.binop .eq (.var "opcode") (.int 93))) (.binop .eq (.var "opcode") (.int 80)))) }

def c_Python_flowgraph_c_loads_const_L1308_spec : Prop :=
  ∀ (h : CHeap) (i_opcode : Int),
    callCFuncRet c_Python_flowgraph_c_loads_const_L1308_fn [(.int i_opcode)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .band (match (match .null, (.int i_opcode) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 2)) (evalBinOp .eq (.int i_opcode) (.int 93))) (evalBinOp .eq (.int i_opcode) (.int 80)))

theorem c_Python_flowgraph_c_loads_const_L1308_thm : c_Python_flowgraph_c_loads_const_L1308_spec := by unfold c_Python_flowgraph_c_loads_const_L1308_spec c_Python_flowgraph_c_loads_const_L1308_fn; c_wp

/-- Mirror of `Python/flowgraph.c:2796-2799` (`ref_stack_clear`). -/
def c_Python_flowgraph_c_ref_stack_clear_L2796_fn : CFunc :=
  { name := "ref_stack_clear"
    pyFile := "Python/flowgraph.c"
    lineStart := 2796
    lineEnd := 2799
    params := ["stack"]
    body := (.assignField (.var "stack") "size" (.int 0)) }

def c_Python_flowgraph_c_ref_stack_clear_L2796_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat),
    (callCFuncHeap c_Python_flowgraph_c_ref_stack_clear_L2796_fn [(.ptr o_stack)] h).fields o_stack "size" = (.int 0) ∧
    (∀ f' : String, f' ≠ "size" → (callCFuncHeap c_Python_flowgraph_c_ref_stack_clear_L2796_fn [(.ptr o_stack)] h).fields o_stack f' = h.fields o_stack f')

theorem c_Python_flowgraph_c_ref_stack_clear_L2796_thm : c_Python_flowgraph_c_ref_stack_clear_L2796_spec := by unfold c_Python_flowgraph_c_ref_stack_clear_L2796_spec c_Python_flowgraph_c_ref_stack_clear_L2796_fn; c_wp

/-- Mirror of `Python/flowgraph.c:3666-3673` (`is_exit_or_eval_check_without_lineno`). -/
def c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_fn : CFunc :=
  { name := "is_exit_or_eval_check_without_lineno"
    pyFile := "Python/flowgraph.c"
    lineStart := 3666
    lineEnd := 3673
    params := ["b"]
    body := (.ifElse (.binop .or (.call "basicblock_exits_scope" [(.var "b")]) (.call "basicblock_has_eval_break" [(.var "b")])) (.ret (.call "basicblock_has_no_lineno" [(.var "b")])) (.ret (.int 0))) }

def c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_spec : Prop :=
  ∀ (h : CHeap) (a_b : CVal),
    (((evalBinOp .or (defaultCEnv "basicblock_exits_scope" [a_b] h).1 (defaultCEnv "basicblock_has_eval_break" [a_b] (defaultCEnv "basicblock_exits_scope" [a_b] h).2).1)).truthy = true → (callCFuncRet c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_fn [a_b] h = (defaultCEnv "basicblock_has_no_lineno" [a_b] (defaultCEnv "basicblock_has_eval_break" [a_b] (defaultCEnv "basicblock_exits_scope" [a_b] h).2).2).1)) ∧
    (((evalBinOp .or (defaultCEnv "basicblock_exits_scope" [a_b] h).1 (defaultCEnv "basicblock_has_eval_break" [a_b] (defaultCEnv "basicblock_exits_scope" [a_b] h).2).1)).truthy = false → (callCFuncRet c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_fn [a_b] h = (.int 0)))

theorem c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_thm : c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_spec := by unfold c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_spec c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_fn; c_wp

/-- Mirror of `Python/flowgraph.c:3780-3785` (`resolve_line_numbers`). -/
def c_Python_flowgraph_c_resolve_line_numbers_L3780_fn : CFunc :=
  { name := "resolve_line_numbers"
    pyFile := "Python/flowgraph.c"
    lineStart := 3780
    lineEnd := 3785
    params := ["g", "firstlineno"]
    body := (.seq (.ifElse (.binop .eq (.call "duplicate_exits_without_lineno" [(.var "g")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "propagate_line_numbers" [(.field (.var "g") "g_entryblock")])) (.ret (.int 0)))) }

def c_Python_flowgraph_c_resolve_line_numbers_L3780_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat) (a_firstlineno : CVal),
    (((evalBinOp .eq (defaultCEnv "duplicate_exits_without_lineno" [(.ptr o_g)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_resolve_line_numbers_L3780_fn [(.ptr o_g), a_firstlineno] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "duplicate_exits_without_lineno" [(.ptr o_g)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_flowgraph_c_resolve_line_numbers_L3780_fn [(.ptr o_g), a_firstlineno] h = (.int 0)))

theorem c_Python_flowgraph_c_resolve_line_numbers_L3780_thm : c_Python_flowgraph_c_resolve_line_numbers_L3780_spec := by unfold c_Python_flowgraph_c_resolve_line_numbers_L3780_spec c_Python_flowgraph_c_resolve_line_numbers_L3780_fn; c_wp

/-- Mirror of `Python/flowgraph.c:101-105` (`is_block_push`). -/
def c_Python_flowgraph_c_is_block_push_L101_fn : CFunc :=
  { name := "is_block_push"
    pyFile := "Python/flowgraph.c"
    lineStart := 101
    lineEnd := 105
    params := ["i"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "i") "i_opcode")) "flags") (.int 1)) (.unop .not (.binop .or (.binop .or (.binop .eq (.field (.var "i") "i_opcode") (.int 264)) (.binop .eq (.field (.var "i") "i_opcode") (.int 265))) (.binop .eq (.field (.var "i") "i_opcode") (.int 263)))))])) (.ret (.binop .or (.binop .or (.binop .eq (.field (.var "i") "i_opcode") (.int 264)) (.binop .eq (.field (.var "i") "i_opcode") (.int 265))) (.binop .eq (.field (.var "i") "i_opcode") (.int 263))))) }

def c_Python_flowgraph_c_is_block_push_L101_spec : Prop :=
  ∀ (h : CHeap) (o_i : Nat),
    callCFuncRet c_Python_flowgraph_c_is_block_push_L101_fn [(.ptr o_i)] h = (evalBinOp .or (evalBinOp .or (evalBinOp .eq (h.fields o_i "i_opcode") (.int 264)) (evalBinOp .eq (h.fields o_i "i_opcode") (.int 265))) (evalBinOp .eq (h.fields o_i "i_opcode") (.int 263)))

theorem c_Python_flowgraph_c_is_block_push_L101_thm : c_Python_flowgraph_c_is_block_push_L101_spec := by unfold c_Python_flowgraph_c_is_block_push_L101_spec c_Python_flowgraph_c_is_block_push_L101_fn; c_wp

/-- Mirror of `Python/flowgraph.c:108-111` (`is_jump`). -/
def c_Python_flowgraph_c_is_jump_L108_fn : CFunc :=
  { name := "is_jump"
    pyFile := "Python/flowgraph.c"
    lineStart := 108
    lineEnd := 111
    params := ["i"]
    body := (.ret (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "i") "i_opcode")) "flags") (.int 8))) }

def c_Python_flowgraph_c_is_jump_L108_spec : Prop :=
  ∀ (h : CHeap) (o_i : Nat),
    callCFuncRet c_Python_flowgraph_c_is_jump_L108_fn [(.ptr o_i)] h = (evalBinOp .band (match (match .null, (h.fields o_i "i_opcode") with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]) with | CVal.ptr o => h.fields o "flags" | v => CVal.opaque "field:flags" [v]) (.int 8))

theorem c_Python_flowgraph_c_is_jump_L108_thm : c_Python_flowgraph_c_is_jump_L108_spec := by unfold c_Python_flowgraph_c_is_jump_L108_spec c_Python_flowgraph_c_is_jump_L108_fn; c_wp

/-- Mirror of `Python/flowgraph.c:175-187` (`cfg_builder_new_block`). -/
def c_Python_flowgraph_c_cfg_builder_new_block_L175_fn : CFunc :=
  { name := "cfg_builder_new_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 175
    lineEnd := 187
    params := ["g"]
    body := (.seq (.callAssign "b" "PyMem_Calloc" [(.int 1), (.opaque "sizeof_basicblock" [])]) (.seq (.ifElse (.binop .eq (.var "b") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "b") "b_list" (.field (.var "g") "g_block_list")) (.seq (.assignField (.var "g") "g_block_list" (.var "b")) (.seq (.assignField (.var "b") "b_label" (.opaque "compound_lit" [])) (.ret (.var "b"))))))) }

def c_Python_flowgraph_c_cfg_builder_new_block_L175_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_basicblock" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_cfg_builder_new_block_L175_fn [(.ptr o_g)] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c_cfg_builder_new_block_L175_fn [(.ptr o_g)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_basicblock" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_cfg_builder_new_block_L175_fn [(.ptr o_g)] h = (defaultCEnv "PyMem_Calloc" [(.int 1), (.opaque "sizeof_basicblock" [])] h).1))

theorem c_Python_flowgraph_c_cfg_builder_new_block_L175_thm : c_Python_flowgraph_c_cfg_builder_new_block_L175_spec := by unfold c_Python_flowgraph_c_cfg_builder_new_block_L175_spec c_Python_flowgraph_c_cfg_builder_new_block_L175_fn; c_wp

/-- Mirror of `Python/flowgraph.c:390-402` (`cfg_builder_maybe_start_new_block`). -/
def c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_fn : CFunc :=
  { name := "cfg_builder_maybe_start_new_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 390
    lineEnd := 402
    params := ["g"]
    body := (.seq (.ifElse (.call "cfg_builder_current_block_is_terminated" [(.var "g")]) (.seq (.callAssign "b" "cfg_builder_new_block" [(.var "g")]) (.seq (.ifElse (.binop .eq (.var "b") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "b") "b_label" (.field (.var "g") "g_current_label")) (.seq (.assignField (.var "g") "g_current_label" (.opaque "compound_lit" [])) (.exprStmt (.call "cfg_builder_use_next_block" [(.var "g"), (.var "b")])))))) .nop) (.ret (.int 0))) }

def c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (((defaultCEnv "cfg_builder_current_block_is_terminated" [(.ptr o_g)] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [(.ptr o_g)] (defaultCEnv "cfg_builder_current_block_is_terminated" [(.ptr o_g)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_fn [(.ptr o_g)] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "cfg_builder_current_block_is_terminated" [(.ptr o_g)] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [(.ptr o_g)] (defaultCEnv "cfg_builder_current_block_is_terminated" [(.ptr o_g)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_fn [(.ptr o_g)] h = (.int 0))) ∧
    (((defaultCEnv "cfg_builder_current_block_is_terminated" [(.ptr o_g)] h).1).truthy = false → (callCFuncRet c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_fn [(.ptr o_g)] h = (.int 0)))

theorem c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_thm : c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_spec := by unfold c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_spec c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_fn; c_wp

/-- Mirror of `Python/flowgraph.c:438-451` (`_PyCfgBuilder_New`). -/
def c_Python_flowgraph_c__PyCfgBuilder_New_L438_fn : CFunc :=
  { name := "_PyCfgBuilder_New"
    pyFile := "Python/flowgraph.c"
    lineStart := 438
    lineEnd := 451
    params := []
    body := (.seq (.callAssign "g" "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])]) (.seq (.ifElse (.binop .eq (.var "g") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memset" [(.var "g"), (.int 0), (.opaque "sizeof_cfg_builder" [])])) (.seq (.ifElse (.binop .lt (.call "init_cfg_builder" [(.var "g")]) (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.var "g")])) (.ret (.int 0))) .nop) (.ret (.var "g")))))) }

def c_Python_flowgraph_c__PyCfgBuilder_New_L438_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c__PyCfgBuilder_New_L438_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_flowgraph_c__PyCfgBuilder_New_L438_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_cfg_builder" [(defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1] (defaultCEnv "memset" [(defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1, (.int 0), (.opaque "sizeof_cfg_builder" [])] (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c__PyCfgBuilder_New_L438_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "init_cfg_builder" [(defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1] (defaultCEnv "memset" [(defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1, (.int 0), (.opaque "sizeof_cfg_builder" [])] (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c__PyCfgBuilder_New_L438_fn [] h = (defaultCEnv "PyMem_Malloc" [(.opaque "sizeof_cfg_builder" [])] h).1))

theorem c_Python_flowgraph_c__PyCfgBuilder_New_L438_thm : c_Python_flowgraph_c__PyCfgBuilder_New_L438_spec := by unfold c_Python_flowgraph_c__PyCfgBuilder_New_L438_spec c_Python_flowgraph_c__PyCfgBuilder_New_L438_fn; c_wp

/-- Mirror of `Python/flowgraph.c:494-498` (`_PyCfgBuilder_Addop`). -/
def c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_fn : CFunc :=
  { name := "_PyCfgBuilder_Addop"
    pyFile := "Python/flowgraph.c"
    lineStart := 494
    lineEnd := 498
    params := ["g", "opcode", "oparg", "loc"]
    body := (.seq (.ifElse (.binop .eq (.call "cfg_builder_maybe_start_new_block" [(.var "g")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "basicblock_addop" [(.field (.var "g") "g_curblock"), (.var "opcode"), (.var "oparg"), (.var "loc"), (.int 0)]))) }

def c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat) (a_opcode : CVal) (a_oparg : CVal) (a_loc : CVal),
    (((evalBinOp .eq (defaultCEnv "cfg_builder_maybe_start_new_block" [(.ptr o_g)] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_fn [(.ptr o_g), a_opcode, a_oparg, a_loc] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "cfg_builder_maybe_start_new_block" [(.ptr o_g)] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_fn [(.ptr o_g), a_opcode, a_oparg, a_loc] h = (defaultCEnv "basicblock_addop" [((defaultCEnv "cfg_builder_maybe_start_new_block" [(.ptr o_g)] h).2.fields o_g "g_curblock"), a_opcode, a_oparg, a_loc, (.int 0)] (defaultCEnv "cfg_builder_maybe_start_new_block" [(.ptr o_g)] h).2).1))

theorem c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_thm : c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_spec := by unfold c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_spec c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_fn; c_wp

/-- Mirror of `Python/flowgraph.c:516-521` (`no_redundant_nops`). -/
def c_Python_flowgraph_c_no_redundant_nops_L516_fn : CFunc :=
  { name := "no_redundant_nops"
    pyFile := "Python/flowgraph.c"
    lineStart := 516
    lineEnd := 521
    params := ["g"]
    body := (.seq (.ifElse (.binop .ne (.call "remove_redundant_nops" [(.var "g")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 1))) }

def c_Python_flowgraph_c_no_redundant_nops_L516_spec : Prop :=
  ∀ (h : CHeap) (a_g : CVal),
    (((evalBinOp .ne (defaultCEnv "remove_redundant_nops" [a_g] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_no_redundant_nops_L516_fn [a_g] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "remove_redundant_nops" [a_g] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_no_redundant_nops_L516_fn [a_g] h = (.int 1)))

theorem c_Python_flowgraph_c_no_redundant_nops_L516_thm : c_Python_flowgraph_c_no_redundant_nops_L516_spec := by unfold c_Python_flowgraph_c_no_redundant_nops_L516_spec c_Python_flowgraph_c_no_redundant_nops_L516_fn; c_wp

/-- Mirror of `Python/sysmodule.c:940-944` (`sys_getdefaultencoding_impl`). -/
def c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_fn : CFunc :=
  { name := "sys_getdefaultencoding_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 940
    lineEnd := 944
    params := ["module"]
    body := (.ret (.call "get_utf8_unicode" [])) }

def c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_fn [a_module] h = (defaultCEnv "get_utf8_unicode" [] h).1

theorem c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_thm : c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_spec := by unfold c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_spec c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1005-1019` (`sys_intern_impl`). -/
def c_Python_sysmodule_c_sys_intern_impl_L1005_fn : CFunc :=
  { name := "sys_intern_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1005
    lineEnd := 1019
    params := ["module", "s"]
    body := (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "s"), (.unop .addr (.var "PyUnicode_Type"))]) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "Py_INCREF" [(.var "s")])) (.seq (.exprStmt (.call "_PyUnicode_InternMortal" [(.var "interp"), (.unop .addr (.var "s"))])) (.ret (.var "s"))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can't intern %.400s"), (.field (.call "_Py_TYPE_impl" [(.var "s")]) "tp_name")])) (.ret (.int 0)))) }

def c_Python_sysmodule_c_sys_intern_impl_L1005_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_s : CVal),
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_s, (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_intern_impl_L1005_fn [a_module, a_s] h = a_s)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_s, (evalUnOp .addr .null)] h).1).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_sys_intern_impl_L1005_fn [a_module, a_s] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_sys_intern_impl_L1005_fn [a_module, a_s] h = (.int 0)))

theorem c_Python_sysmodule_c_sys_intern_impl_L1005_thm : c_Python_sysmodule_c_sys_intern_impl_L1005_spec := by unfold c_Python_sysmodule_c_sys_intern_impl_L1005_spec c_Python_sysmodule_c_sys_intern_impl_L1005_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1032-1036` (`sys__is_interned_impl`). -/
def c_Python_sysmodule_c_sys__is_interned_impl_L1032_fn : CFunc :=
  { name := "sys__is_interned_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1032
    lineEnd := 1036
    params := ["module", "string"]
    body := (.ret (.call "PyUnicode_CHECK_INTERNED" [(.var "string")])) }

def c_Python_sysmodule_c_sys__is_interned_impl_L1032_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_string : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__is_interned_impl_L1032_fn [a_module, a_string] h = (defaultCEnv "PyUnicode_CHECK_INTERNED" [a_string] h).1

theorem c_Python_sysmodule_c_sys__is_interned_impl_L1032_thm : c_Python_sysmodule_c_sys__is_interned_impl_L1032_spec := by unfold c_Python_sysmodule_c_sys__is_interned_impl_L1032_spec c_Python_sysmodule_c_sys__is_interned_impl_L1032_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1050-1054` (`sys__is_immortal_impl`). -/
def c_Python_sysmodule_c_sys__is_immortal_impl_L1050_fn : CFunc :=
  { name := "sys__is_immortal_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1050
    lineEnd := 1054
    params := ["module", "op"]
    body := (.ret (.call "PyUnstable_IsImmortal" [(.var "op")])) }

def c_Python_sysmodule_c_sys__is_immortal_impl_L1050_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_op : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__is_immortal_impl_L1050_fn [a_module, a_op] h = (defaultCEnv "PyUnstable_IsImmortal" [a_op] h).1

theorem c_Python_sysmodule_c_sys__is_immortal_impl_L1050_thm : c_Python_sysmodule_c_sys__is_immortal_impl_L1050_spec := by unfold c_Python_sysmodule_c_sys__is_immortal_impl_L1050_spec c_Python_sysmodule_c_sys__is_immortal_impl_L1050_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1073-1084` (`call_trampoline`). -/
def c_Python_sysmodule_c_call_trampoline_L1073_fn : CFunc :=
  { name := "call_trampoline"
    pyFile := "Python/sysmodule.c"
    lineStart := 1073
    lineEnd := 1084
    params := ["tstate", "callback", "frame", "what", "arg"]
    body := (.seq (.ifElse (.binop .eq (.var "arg") (.int 0)) (.assignLocal "arg" (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "frame"), (.index (.var "whatstrings") (.var "what")), (.var "arg")])) (.seq (.callAssign "result" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callback"), (.var "args"), (.int 3), (.int 0)]) (.ret (.var "result"))))) }

def c_Python_sysmodule_c_call_trampoline_L1073_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callback : CVal) (a_frame : CVal) (i_what : Int) (a_arg : CVal),
    (((evalBinOp .eq a_arg (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_call_trampoline_L1073_fn [a_tstate, a_callback, a_frame, (.int i_what), a_arg] h = (defaultCEnv "_PyObject_VectorcallTstate" [a_tstate, a_callback, (.opaque "init_list" [a_frame, (match .null, (.int i_what) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]), (evalUnOp .addr (.opaque "Py_None" []))]), (.int 3), (.int 0)] h).1)) ∧
    (((evalBinOp .eq a_arg (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_call_trampoline_L1073_fn [a_tstate, a_callback, a_frame, (.int i_what), a_arg] h = (defaultCEnv "_PyObject_VectorcallTstate" [a_tstate, a_callback, (.opaque "init_list" [a_frame, (match .null, (.int i_what) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv]), a_arg]), (.int 3), (.int 0)] h).1))

theorem c_Python_sysmodule_c_call_trampoline_L1073_thm : c_Python_sysmodule_c_call_trampoline_L1073_spec := by unfold c_Python_sysmodule_c_call_trampoline_L1073_spec c_Python_sysmodule_c_call_trampoline_L1073_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1315-1325` (`sys_setswitchinterval_impl`). -/
def c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_fn : CFunc :=
  { name := "sys_setswitchinterval_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1315
    lineEnd := 1325
    params := ["module", "interval"]
    body := (.seq (.ifElse (.binop .le (.var "interval") (.opaque "float_0" [])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "switch interval must be strictly positive")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyEval_SetSwitchInterval" [(.binop .mul (.opaque "float_1.0E+6" []) (.var "interval"))])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_interval : CVal),
    (((evalBinOp .le a_interval (.opaque "float_0" []))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_fn [a_module, a_interval] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_fn [a_module, a_interval] h = (.int 0))) ∧
    (((evalBinOp .le a_interval (.opaque "float_0" []))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_fn [a_module, a_interval] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_thm : c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_spec := by unfold c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_spec c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1335-1339` (`sys_getswitchinterval_impl`). -/
def c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_fn : CFunc :=
  { name := "sys_getswitchinterval_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1335
    lineEnd := 1339
    params := ["module"]
    body := (.ret (.binop .mul (.opaque "float_9.9999999999999995E-7" []) (.call "_PyEval_GetSwitchInterval" []))) }

def c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_fn [a_module] h = (evalBinOp .mul (.opaque "float_9.9999999999999995E-7" []) (defaultCEnv "_PyEval_GetSwitchInterval" [] h).1)

theorem c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_thm : c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_spec := by unfold c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_spec c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1395-1402` (`sys_set_coroutine_origin_tracking_depth_impl`). -/
def c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_fn : CFunc :=
  { name := "sys_set_coroutine_origin_tracking_depth_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1395
    lineEnd := 1402
    params := ["module", "depth"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyEval_SetCoroutineOriginTrackingDepth" [(.var "depth")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_depth : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetCoroutineOriginTrackingDepth" [a_depth] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_fn [a_module, a_depth] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyEval_SetCoroutineOriginTrackingDepth" [a_depth] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_fn [a_module, a_depth] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_thm : c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_spec := by unfold c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_spec c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1411-1415` (`sys_get_coroutine_origin_tracking_depth_impl`). -/
def c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_fn : CFunc :=
  { name := "sys_get_coroutine_origin_tracking_depth_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1411
    lineEnd := 1415
    params := ["module"]
    body := (.ret (.call "_PyEval_GetCoroutineOriginTrackingDepth" [])) }

def c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_fn [a_module] h = (defaultCEnv "_PyEval_GetCoroutineOriginTrackingDepth" [] h).1

theorem c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_thm : c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_spec := by unfold c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_spec c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1615-1619` (`sys_getrecursionlimit_impl`). -/
def c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_fn : CFunc :=
  { name := "sys_getrecursionlimit_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1615
    lineEnd := 1619
    params := ["module"]
    body := (.ret (.call "PyLong_FromLong" [(.call "Py_GetRecursionLimit" [])])) }

def c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_fn [a_module] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "Py_GetRecursionLimit" [] h).1] (defaultCEnv "Py_GetRecursionLimit" [] h).2).1

theorem c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_thm : c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_spec := by unfold c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_spec c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1845-1851` (`sys_setdlopenflags_impl`). -/
def c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_fn : CFunc :=
  { name := "sys_setdlopenflags_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1845
    lineEnd := 1851
    params := ["module", "new_val"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyImport_SetDLOpenFlags" [(.var "interp"), (.var "new_val")])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_new_val : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_fn [a_module, a_new_val] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_thm : c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_spec := by unfold c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_spec c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1863-1869` (`sys_getdlopenflags_impl`). -/
def c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_fn : CFunc :=
  { name := "sys_getdlopenflags_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1863
    lineEnd := 1869
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "PyLong_FromLong" [(.call "_PyImport_GetDLOpenFlags" [(.var "interp")])]))) }

def c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_fn [a_module] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "_PyImport_GetDLOpenFlags" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "_PyImport_GetDLOpenFlags" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1

theorem c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_thm : c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_spec := by unfold c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_spec c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_fn; c_wp

/-- Mirror of `Python/sysmodule.c:1922-1929` (`sys_set_int_max_str_digits_impl`). -/
def c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_fn : CFunc :=
  { name := "sys_set_int_max_str_digits_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 1922
    lineEnd := 1929
    params := ["module", "maxdigits"]
    body := (.seq (.ifElse (.binop .lt (.call "_PySys_SetIntMaxStrDigits" [(.var "maxdigits")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_maxdigits : CVal),
    (((evalBinOp .lt (defaultCEnv "_PySys_SetIntMaxStrDigits" [a_maxdigits] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_fn [a_module, a_maxdigits] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PySys_SetIntMaxStrDigits" [a_maxdigits] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_fn [a_module, a_maxdigits] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_thm : c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_spec := by unfold c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_spec c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2029-2033` (`sys_getrefcount_impl`). -/
def c_Python_sysmodule_c_sys_getrefcount_impl_L2029_fn : CFunc :=
  { name := "sys_getrefcount_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2029
    lineEnd := 2033
    params := ["module", "object"]
    body := (.ret (.call "_Py_REFCNT" [(.var "object")])) }

def c_Python_sysmodule_c_sys_getrefcount_impl_L2029_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_object : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_getrefcount_impl_L2029_fn [a_module, a_object] h = (defaultCEnv "_Py_REFCNT" [a_object] h).1

theorem c_Python_sysmodule_c_sys_getrefcount_impl_L2029_thm : c_Python_sysmodule_c_sys_getrefcount_impl_L2029_spec := by unfold c_Python_sysmodule_c_sys_getrefcount_impl_L2029_spec c_Python_sysmodule_c_sys_getrefcount_impl_L2029_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2058-2064` (`sys_getallocatedblocks_impl`). -/
def c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_fn : CFunc :=
  { name := "sys_getallocatedblocks_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2058
    lineEnd := 2064
    params := ["module"]
    body := (.ret (.call "_Py_GetGlobalAllocatedBlocks" [])) }

def c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_fn [a_module] h = (defaultCEnv "_Py_GetGlobalAllocatedBlocks" [] h).1

theorem c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_thm : c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_spec := by unfold c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_spec c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2076-2085` (`sys_getunicodeinternedsize_impl`). -/
def c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_fn : CFunc :=
  { name := "sys_getunicodeinternedsize_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2076
    lineEnd := 2085
    params := ["module", "_only_immortal"]
    body := (.ifElse (.var "_only_immortal") (.ret (.call "_PyUnicode_InternedSize_Immortal" [])) (.ret (.call "_PyUnicode_InternedSize" []))) }

def c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a__only_immortal : CVal),
    ((a__only_immortal).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_fn [a_module, a__only_immortal] h = (defaultCEnv "_PyUnicode_InternedSize_Immortal" [] h).1)) ∧
    ((a__only_immortal).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_fn [a_module, a__only_immortal] h = (defaultCEnv "_PyUnicode_InternedSize" [] h).1))

theorem c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_thm : c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_spec := by unfold c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_spec c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2144-2148` (`sys__current_frames_impl`). -/
def c_Python_sysmodule_c_sys__current_frames_impl_L2144_fn : CFunc :=
  { name := "sys__current_frames_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2144
    lineEnd := 2148
    params := ["module"]
    body := (.ret (.call "_PyThread_CurrentFrames" [])) }

def c_Python_sysmodule_c_sys__current_frames_impl_L2144_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__current_frames_impl_L2144_fn [a_module] h = (defaultCEnv "_PyThread_CurrentFrames" [] h).1

theorem c_Python_sysmodule_c_sys__current_frames_impl_L2144_thm : c_Python_sysmodule_c_sys__current_frames_impl_L2144_spec := by unfold c_Python_sysmodule_c_sys__current_frames_impl_L2144_spec c_Python_sysmodule_c_sys__current_frames_impl_L2144_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2160-2164` (`sys__current_exceptions_impl`). -/
def c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_fn : CFunc :=
  { name := "sys__current_exceptions_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2160
    lineEnd := 2164
    params := ["module"]
    body := (.ret (.call "_PyThread_CurrentExceptions" [])) }

def c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_fn [a_module] h = (defaultCEnv "_PyThread_CurrentExceptions" [] h).1

theorem c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_thm : c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_spec := by unfold c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_spec c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2181-2185` (`sys_call_tracing_impl`). -/
def c_Python_sysmodule_c_sys_call_tracing_impl_L2181_fn : CFunc :=
  { name := "sys_call_tracing_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2181
    lineEnd := 2185
    params := ["module", "func", "funcargs"]
    body := (.ret (.call "_PyEval_CallTracing" [(.var "func"), (.var "funcargs")])) }

def c_Python_sysmodule_c_sys_call_tracing_impl_L2181_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_func : CVal) (a_funcargs : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_call_tracing_impl_L2181_fn [a_module, a_func, a_funcargs] h = (defaultCEnv "_PyEval_CallTracing" [a_func, a_funcargs] h).1

theorem c_Python_sysmodule_c_sys_call_tracing_impl_L2181_thm : c_Python_sysmodule_c_sys_call_tracing_impl_L2181_spec := by unfold c_Python_sysmodule_c_sys_call_tracing_impl_L2181_spec c_Python_sysmodule_c_sys_call_tracing_impl_L2181_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2197-2208` (`sys__debugmallocstats_impl`). -/
def c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_fn : CFunc :=
  { name := "sys__debugmallocstats_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2197
    lineEnd := 2208
    params := ["module"]
    body := (.seq (.ifElse (.call "_PyObject_DebugMallocStats" [(.var "stderr")]) (.exprStmt (.call "fputc" [(.int 10), (.var "stderr")])) .nop) (.seq (.exprStmt (.call "_PyObject_DebugTypeStats" [(.var "stderr")])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((defaultCEnv "_PyObject_DebugMallocStats" [.null] h).1).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((defaultCEnv "_PyObject_DebugMallocStats" [.null] h).1).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_thm : c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_spec := by unfold c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_spec c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2223-2236` (`sys__clear_type_cache_impl`). -/
def c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_fn : CFunc :=
  { name := "sys__clear_type_cache_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2223
    lineEnd := 2236
    params := ["module"]
    body := (.seq (.ifElse (.binop .lt (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "sys._clear_type_cache() is deprecated and scheduled for removal in a future vers"), (.int 1)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyType_ClearCache" [])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .lt (defaultCEnv "PyErr_WarnEx" [.null, (.str "sys._clear_type_cache() is deprecated and scheduled for removal in a future vers"), (.int 1)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_fn [a_module] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyErr_WarnEx" [.null, (.str "sys._clear_type_cache() is deprecated and scheduled for removal in a future vers"), (.int 1)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_thm : c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_spec := by unfold c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_spec c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2245-2259` (`sys__clear_internal_caches_impl`). -/
def c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_fn : CFunc :=
  { name := "sys__clear_internal_caches_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2245
    lineEnd := 2259
    params := ["module"]
    body := (.seq (.exprStmt (.call "PyType_ClearCache" [])) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_thm : c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_spec := by unfold c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_spec c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2271-2275` (`sys_is_finalizing_impl`). -/
def c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_fn : CFunc :=
  { name := "sys_is_finalizing_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2271
    lineEnd := 2275
    params := ["module"]
    body := (.ret (.call "PyBool_FromLong" [(.call "Py_IsFinalizing" [])])) }

def c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_fn [a_module] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "Py_IsFinalizing" [] h).1] (defaultCEnv "Py_IsFinalizing" [] h).2).1

theorem c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_thm : c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_spec := by unfold c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_spec c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-flowgraph-c-copy-except-stack-L743"
    pyFile := "Python/flowgraph.c"
    pyFns := ["copy_except_stack"]
    statement := "copy_except_stack satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:743-751"
    status := .proven
    prop := ``c_Python_flowgraph_c_copy_except_stack_L743_spec
    thm := some ``c_Python_flowgraph_c_copy_except_stack_L743_thm },
  { id := "c-wp-Python-flowgraph-c-loads-const-L1308"
    pyFile := "Python/flowgraph.c"
    pyFns := ["loads_const"]
    statement := "loads_const satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:1308-1313"
    status := .proven
    prop := ``c_Python_flowgraph_c_loads_const_L1308_spec
    thm := some ``c_Python_flowgraph_c_loads_const_L1308_thm },
  { id := "c-wp-Python-flowgraph-c-ref-stack-clear-L2796"
    pyFile := "Python/flowgraph.c"
    pyFns := ["ref_stack_clear"]
    statement := "ref_stack_clear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/flowgraph.c:2796-2799"
    status := .proven
    prop := ``c_Python_flowgraph_c_ref_stack_clear_L2796_spec
    thm := some ``c_Python_flowgraph_c_ref_stack_clear_L2796_thm },
  { id := "c-wp-Python-flowgraph-c-is-exit-or-eval-check-without-lineno-L3666"
    pyFile := "Python/flowgraph.c"
    pyFns := ["is_exit_or_eval_check_without_lineno"]
    statement := "is_exit_or_eval_check_without_lineno satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:3666-3673"
    status := .proven
    prop := ``c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_spec
    thm := some ``c_Python_flowgraph_c_is_exit_or_eval_check_without_lineno_L3666_thm },
  { id := "c-wp-Python-flowgraph-c-resolve-line-numbers-L3780"
    pyFile := "Python/flowgraph.c"
    pyFns := ["resolve_line_numbers"]
    statement := "resolve_line_numbers satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:3780-3785"
    status := .proven
    prop := ``c_Python_flowgraph_c_resolve_line_numbers_L3780_spec
    thm := some ``c_Python_flowgraph_c_resolve_line_numbers_L3780_thm },
  { id := "c-wp-Python-flowgraph-c-is-block-push-L101"
    pyFile := "Python/flowgraph.c"
    pyFns := ["is_block_push"]
    statement := "is_block_push satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:101-105"
    status := .proven
    prop := ``c_Python_flowgraph_c_is_block_push_L101_spec
    thm := some ``c_Python_flowgraph_c_is_block_push_L101_thm },
  { id := "c-wp-Python-flowgraph-c-is-jump-L108"
    pyFile := "Python/flowgraph.c"
    pyFns := ["is_jump"]
    statement := "is_jump satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:108-111"
    status := .proven
    prop := ``c_Python_flowgraph_c_is_jump_L108_spec
    thm := some ``c_Python_flowgraph_c_is_jump_L108_thm },
  { id := "c-wp-Python-flowgraph-c-cfg-builder-new-block-L175"
    pyFile := "Python/flowgraph.c"
    pyFns := ["cfg_builder_new_block"]
    statement := "cfg_builder_new_block satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:175-187"
    status := .proven
    prop := ``c_Python_flowgraph_c_cfg_builder_new_block_L175_spec
    thm := some ``c_Python_flowgraph_c_cfg_builder_new_block_L175_thm },
  { id := "c-wp-Python-flowgraph-c-cfg-builder-maybe-start-new-block-L390"
    pyFile := "Python/flowgraph.c"
    pyFns := ["cfg_builder_maybe_start_new_block"]
    statement := "cfg_builder_maybe_start_new_block satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:390-402"
    status := .proven
    prop := ``c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_spec
    thm := some ``c_Python_flowgraph_c_cfg_builder_maybe_start_new_block_L390_thm },
  { id := "c-wp-Python-flowgraph-c-PyCfgBuilder-New-L438"
    pyFile := "Python/flowgraph.c"
    pyFns := ["_PyCfgBuilder_New"]
    statement := "_PyCfgBuilder_New satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:438-451"
    status := .proven
    prop := ``c_Python_flowgraph_c__PyCfgBuilder_New_L438_spec
    thm := some ``c_Python_flowgraph_c__PyCfgBuilder_New_L438_thm },
  { id := "c-wp-Python-flowgraph-c-PyCfgBuilder-Addop-L494"
    pyFile := "Python/flowgraph.c"
    pyFns := ["_PyCfgBuilder_Addop"]
    statement := "_PyCfgBuilder_Addop satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:494-498"
    status := .proven
    prop := ``c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_spec
    thm := some ``c_Python_flowgraph_c__PyCfgBuilder_Addop_L494_thm },
  { id := "c-wp-Python-flowgraph-c-no-redundant-nops-L516"
    pyFile := "Python/flowgraph.c"
    pyFns := ["no_redundant_nops"]
    statement := "no_redundant_nops satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:516-521"
    status := .proven
    prop := ``c_Python_flowgraph_c_no_redundant_nops_L516_spec
    thm := some ``c_Python_flowgraph_c_no_redundant_nops_L516_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getdefaultencoding-impl-L940"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getdefaultencoding_impl"]
    statement := "sys_getdefaultencoding_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:940-944"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_spec
    thm := some ``c_Python_sysmodule_c_sys_getdefaultencoding_impl_L940_thm },
  { id := "c-wp-Python-sysmodule-c-sys-intern-impl-L1005"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_intern_impl"]
    statement := "sys_intern_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:1005-1019"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_intern_impl_L1005_spec
    thm := some ``c_Python_sysmodule_c_sys_intern_impl_L1005_thm },
  { id := "c-wp-Python-sysmodule-c-sys-is-interned-impl-L1032"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__is_interned_impl"]
    statement := "sys__is_interned_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1032-1036"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__is_interned_impl_L1032_spec
    thm := some ``c_Python_sysmodule_c_sys__is_interned_impl_L1032_thm },
  { id := "c-wp-Python-sysmodule-c-sys-is-immortal-impl-L1050"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__is_immortal_impl"]
    statement := "sys__is_immortal_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1050-1054"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__is_immortal_impl_L1050_spec
    thm := some ``c_Python_sysmodule_c_sys__is_immortal_impl_L1050_thm },
  { id := "c-wp-Python-sysmodule-c-call-trampoline-L1073"
    pyFile := "Python/sysmodule.c"
    pyFns := ["call_trampoline"]
    statement := "call_trampoline satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:1073-1084"
    status := .proven
    prop := ``c_Python_sysmodule_c_call_trampoline_L1073_spec
    thm := some ``c_Python_sysmodule_c_call_trampoline_L1073_thm },
  { id := "c-wp-Python-sysmodule-c-sys-setswitchinterval-impl-L1315"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_setswitchinterval_impl"]
    statement := "sys_setswitchinterval_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:1315-1325"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_spec
    thm := some ``c_Python_sysmodule_c_sys_setswitchinterval_impl_L1315_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getswitchinterval-impl-L1335"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getswitchinterval_impl"]
    statement := "sys_getswitchinterval_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1335-1339"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_spec
    thm := some ``c_Python_sysmodule_c_sys_getswitchinterval_impl_L1335_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-coroutine-origin-tracking-depth-impl-L1395"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_coroutine_origin_tracking_depth_impl"]
    statement := "sys_set_coroutine_origin_tracking_depth_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:1395-1402"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_spec
    thm := some ``c_Python_sysmodule_c_sys_set_coroutine_origin_tracking_depth_impl_L1395_thm },
  { id := "c-wp-Python-sysmodule-c-sys-get-coroutine-origin-tracking-depth-impl-L1411"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_get_coroutine_origin_tracking_depth_impl"]
    statement := "sys_get_coroutine_origin_tracking_depth_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1411-1415"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_spec
    thm := some ``c_Python_sysmodule_c_sys_get_coroutine_origin_tracking_depth_impl_L1411_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getrecursionlimit-impl-L1615"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getrecursionlimit_impl"]
    statement := "sys_getrecursionlimit_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1615-1619"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_spec
    thm := some ``c_Python_sysmodule_c_sys_getrecursionlimit_impl_L1615_thm },
  { id := "c-wp-Python-sysmodule-c-sys-setdlopenflags-impl-L1845"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_setdlopenflags_impl"]
    statement := "sys_setdlopenflags_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1845-1851"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_spec
    thm := some ``c_Python_sysmodule_c_sys_setdlopenflags_impl_L1845_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getdlopenflags-impl-L1863"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getdlopenflags_impl"]
    statement := "sys_getdlopenflags_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:1863-1869"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_spec
    thm := some ``c_Python_sysmodule_c_sys_getdlopenflags_impl_L1863_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-int-max-str-digits-impl-L1922"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_int_max_str_digits_impl"]
    statement := "sys_set_int_max_str_digits_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:1922-1929"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_spec
    thm := some ``c_Python_sysmodule_c_sys_set_int_max_str_digits_impl_L1922_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getrefcount-impl-L2029"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getrefcount_impl"]
    statement := "sys_getrefcount_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2029-2033"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getrefcount_impl_L2029_spec
    thm := some ``c_Python_sysmodule_c_sys_getrefcount_impl_L2029_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getallocatedblocks-impl-L2058"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getallocatedblocks_impl"]
    statement := "sys_getallocatedblocks_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2058-2064"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_spec
    thm := some ``c_Python_sysmodule_c_sys_getallocatedblocks_impl_L2058_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getunicodeinternedsize-impl-L2076"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getunicodeinternedsize_impl"]
    statement := "sys_getunicodeinternedsize_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2076-2085"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_spec
    thm := some ``c_Python_sysmodule_c_sys_getunicodeinternedsize_impl_L2076_thm },
  { id := "c-wp-Python-sysmodule-c-sys-current-frames-impl-L2144"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__current_frames_impl"]
    statement := "sys__current_frames_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2144-2148"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__current_frames_impl_L2144_spec
    thm := some ``c_Python_sysmodule_c_sys__current_frames_impl_L2144_thm },
  { id := "c-wp-Python-sysmodule-c-sys-current-exceptions-impl-L2160"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__current_exceptions_impl"]
    statement := "sys__current_exceptions_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2160-2164"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_spec
    thm := some ``c_Python_sysmodule_c_sys__current_exceptions_impl_L2160_thm },
  { id := "c-wp-Python-sysmodule-c-sys-call-tracing-impl-L2181"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_call_tracing_impl"]
    statement := "sys_call_tracing_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2181-2185"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_call_tracing_impl_L2181_spec
    thm := some ``c_Python_sysmodule_c_sys_call_tracing_impl_L2181_thm },
  { id := "c-wp-Python-sysmodule-c-sys-debugmallocstats-impl-L2197"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__debugmallocstats_impl"]
    statement := "sys__debugmallocstats_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2197-2208"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_spec
    thm := some ``c_Python_sysmodule_c_sys__debugmallocstats_impl_L2197_thm },
  { id := "c-wp-Python-sysmodule-c-sys-clear-type-cache-impl-L2223"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__clear_type_cache_impl"]
    statement := "sys__clear_type_cache_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2223-2236"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_spec
    thm := some ``c_Python_sysmodule_c_sys__clear_type_cache_impl_L2223_thm },
  { id := "c-wp-Python-sysmodule-c-sys-clear-internal-caches-impl-L2245"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__clear_internal_caches_impl"]
    statement := "sys__clear_internal_caches_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2245-2259"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_spec
    thm := some ``c_Python_sysmodule_c_sys__clear_internal_caches_impl_L2245_thm },
  { id := "c-wp-Python-sysmodule-c-sys-is-finalizing-impl-L2271"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_is_finalizing_impl"]
    statement := "sys_is_finalizing_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2271-2275"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_spec
    thm := some ``c_Python_sysmodule_c_sys_is_finalizing_impl_L2271_thm }
]

end PyLean.CWP.CWave13a
