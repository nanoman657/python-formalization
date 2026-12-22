import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29ap

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/instrumentation.c:729-752` (`de_instrument_per_instruction`). -/
def c_Python_instrumentation_c_de_instrument_per_instruction_L729_fn : CFunc :=
  { name := "de_instrument_per_instruction"
    pyFile := "Python/instrumentation.c"
    lineStart := 729
    lineEnd := 752
    params := ["code", "bytecode", "monitoring", "i"]
    body := (.seq (.assignLocal "instr" (.unop .addr (.index (.var "bytecode") (.var "i")))) (.seq (.assignLocal "opcode_ptr" (.unop .addr (.field (.field (.var "instr") "op") "code"))) (.seq (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr"))) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.seq (.callAssign "opcode_ptr" "get_original_opcode_ptr" [(.field (.var "monitoring") "lines"), (.var "i")]) (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr")))) .nop) (.seq (.ifElse (.binop .ne (.var "opcode") (.int 237)) (.ret .void) .nop) (.seq (.assignLocal "original_opcode" (.index (.field (.var "monitoring") "per_instruction_opcodes") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "original_opcode") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "original_opcode") (.index (.var "_PyOpcode_Deopt") (.var "original_opcode")))])) (.seq (.exprStmt (.var "original_opcode")) (.seq (.ifElse (.index (.var "_PyOpcode_Caches") (.var "original_opcode")) (.assignField (.field (.index (.var "instr") (.int 1)) "counter") "value_and_backoff" (.field (.call "adaptive_counter_warmup" []) "value_and_backoff")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.unop .deref (.var "opcode_ptr")) (.int 237))])) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "instr") "op") "code") (.int 237))]))))))))))))) }

def c_Python_instrumentation_c_de_instrument_per_instruction_L729_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_bytecode : Nat) (o_monitoring : Nat) (i_i : Int),
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 237))).truthy = true → (callCFuncRet c_Python_instrumentation_c_de_instrument_per_instruction_L729_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h = CVal.void)) ∧
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 237))).truthy = false → ((indexVal h CVal.null (indexVal h (h.fields o_monitoring "per_instruction_opcodes") (CVal.int i_i)))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_de_instrument_per_instruction_L729_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h) = h))

theorem c_Python_instrumentation_c_de_instrument_per_instruction_L729_thm : c_Python_instrumentation_c_de_instrument_per_instruction_L729_spec := by unfold c_Python_instrumentation_c_de_instrument_per_instruction_L729_spec c_Python_instrumentation_c_de_instrument_per_instruction_L729_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:755-781` (`instrument`). -/
def c_Python_instrumentation_c_instrument_L755_fn : CFunc :=
  { name := "instrument"
    pyFile := "Python/instrumentation.c"
    lineStart := 755
    lineEnd := 781
    params := ["code", "bytecode", "monitoring", "i"]
    body := (.seq (.assignLocal "instr" (.unop .addr (.index (.var "bytecode") (.var "i")))) (.seq (.assignLocal "opcode_ptr" (.unop .addr (.field (.field (.var "instr") "op") "code"))) (.seq (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr"))) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.seq (.callAssign "opcode_ptr" "get_original_opcode_ptr" [(.field (.var "monitoring") "lines"), (.var "i")]) (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr")))) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 237)) (.seq (.assignLocal "opcode_ptr" (.unop .addr (.index (.field (.var "monitoring") "per_instruction_opcodes") (.var "i")))) (.seq (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "opcode") (.int 237)) (.binop .ne (.var "opcode") (.int 253)))])) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "opcode") (.index (.var "_PyOpcode_Deopt") (.var "opcode")))]))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 0))])) (.ifElse (.unop .not (.call "is_instrumented" [(.var "opcode")])) (.seq (.assignLocal "deopt" (.index (.var "_PyOpcode_Deopt") (.var "opcode"))) (.seq (.assignLocal "instrumented" (.index (.var "INSTRUMENTED_OPCODES") (.var "deopt"))) (.seq (.exprStmt (.call "__cwp_assert" [(.var "instrumented")])) (.seq (.exprStmt (.var "instrumented")) (.ifElse (.index (.var "_PyOpcode_Caches") (.var "deopt")) (.assignField (.field (.index (.var "instr") (.int 1)) "counter") "value_and_backoff" (.field (.call "adaptive_counter_warmup" []) "value_and_backoff")) .nop))))) .nop))))))) }

def c_Python_instrumentation_c_instrument_L755_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_bytecode : Nat) (o_monitoring : Nat) (i_i : Int),
    (let s_1 := defaultCEnv "is_instrumented" [(evalUnOp .deref (evalUnOp .addr (indexVal h (h.fields o_monitoring "per_instruction_opcodes") (CVal.int i_i))))] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 237))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_instrument_L755_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_instrument_L755_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).exc = (s_1.2).exc)))

theorem c_Python_instrumentation_c_instrument_L755_thm : c_Python_instrumentation_c_instrument_L755_spec := by unfold c_Python_instrumentation_c_instrument_L755_spec c_Python_instrumentation_c_instrument_L755_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:797-823` (`instrument_per_instruction`). -/
def c_Python_instrumentation_c_instrument_per_instruction_L797_fn : CFunc :=
  { name := "instrument_per_instruction"
    pyFile := "Python/instrumentation.c"
    lineStart := 797
    lineEnd := 823
    params := ["code", "bytecode", "monitoring", "i"]
    body := (.seq (.assignLocal "instr" (.unop .addr (.index (.var "bytecode") (.var "i")))) (.seq (.assignLocal "opcode_ptr" (.unop .addr (.field (.field (.var "instr") "op") "code"))) (.seq (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr"))) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.seq (.callAssign "opcode_ptr" "get_original_opcode_ptr" [(.field (.var "monitoring") "lines"), (.var "i")]) (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr")))) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 237)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.index (.field (.var "monitoring") "per_instruction_opcodes") (.var "i")) (.int 0))])) (.ret .void)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 0))])) (.seq (.ifElse (.call "is_instrumented" [(.var "opcode")]) (.assignIndex (.field (.var "monitoring") "per_instruction_opcodes") (.var "i") (.var "opcode")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.index (.var "_PyOpcode_Deopt") (.var "opcode")) (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.index (.var "_PyOpcode_Deopt") (.var "opcode")) (.int 128))])) (.assignIndex (.field (.var "monitoring") "per_instruction_opcodes") (.var "i") (.index (.var "_PyOpcode_Deopt") (.var "opcode"))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.index (.field (.var "monitoring") "per_instruction_opcodes") (.var "i")) (.int 0))])) (.exprStmt (.int 237)))))))))) }

def c_Python_instrumentation_c_instrument_per_instruction_L797_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_bytecode : Nat) (o_monitoring : Nat) (i_i : Int),
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 237))).truthy = true → (callCFuncRet c_Python_instrumentation_c_instrument_per_instruction_L797_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "get_original_opcode_ptr" [(h.fields o_monitoring "lines"), (CVal.int i_i)] h; (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = true → ((evalBinOp .eq (evalUnOp .deref s_1.1) (CVal.int 237))).truthy = true → (callCFuncRet c_Python_instrumentation_c_instrument_per_instruction_L797_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h = CVal.void)))

theorem c_Python_instrumentation_c_instrument_per_instruction_L797_thm : c_Python_instrumentation_c_instrument_per_instruction_L797_spec := by unfold c_Python_instrumentation_c_instrument_per_instruction_L797_spec c_Python_instrumentation_c_instrument_per_instruction_L797_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:826-849` (`remove_tools`). -/
def c_Python_instrumentation_c_remove_tools_L826_fn : CFunc :=
  { name := "remove_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 826
    lineEnd := 849
    params := ["code", "offset", "event", "tools"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 5))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 6))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "event") (.int 10))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "opcode_has_event" [(.field (.field (.call "_Py_GetBaseCodeUnit" [(.var "code"), (.var "offset")]) "op") "code")])])) (.seq (.assignLocal "monitoring" (.field (.var "code") "_co_monitoring")) (.seq (.exprStmt (.call "__cwp_assert" [(.var "monitoring")])) (.seq (.ifElse (.field (.var "monitoring") "tools") (.seq (.assignIndex (.field (.var "monitoring") "tools") (.var "offset") (.binop .band (.index (.field (.var "monitoring") "tools") (.var "offset")) (.unop .bnot (.var "tools")))) (.assignLocal "should_de_instrument" (.binop .eq (.index (.field (.var "monitoring") "tools") (.var "offset")) (.int 0)))) (.seq (.assignLocal "single_tool" (.index (.field (.field (.var "monitoring") "active_monitors") "tools") (.var "event"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.call "_Py_popcount32" [(.var "single_tool")]) (.int 1))])) (.assignLocal "should_de_instrument" (.binop .eq (.binop .band (.var "single_tool") (.var "tools")) (.var "single_tool")))))) (.ifElse (.var "should_de_instrument") (.exprStmt (.call "de_instrument" [(.var "code"), (.field (.var "code") "co_code_adaptive"), (.var "monitoring"), (.var "offset"), (.var "event")])) .nop)))))))) }

def c_Python_instrumentation_c_remove_tools_L826_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_offset : Int) (i_event : Int) (a_tools : CVal),
    (let s_1 := defaultCEnv "_Py_GetBaseCodeUnit" [(CVal.ptr o_code), (CVal.int i_offset)] h; let s_2 := defaultCEnv "opcode_has_event" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "op") "code")] s_1.2; let s_3 := defaultCEnv "_Py_popcount32" [(indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int i_event))] s_2.2; (((fieldVal s_2.2 (s_2.2.fields o_code "_co_monitoring") "tools")).truthy = false → ((evalBinOp .eq (evalBinOp .band (indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int i_event)) a_tools) (indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int i_event)))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_remove_tools_L826_fn [(CVal.ptr o_code), (CVal.int i_offset), (CVal.int i_event), a_tools] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_remove_tools_L826_fn [(CVal.ptr o_code), (CVal.int i_offset), (CVal.int i_event), a_tools] h).exc = (s_3.2).exc)))

theorem c_Python_instrumentation_c_remove_tools_L826_thm : c_Python_instrumentation_c_remove_tools_L826_spec := by unfold c_Python_instrumentation_c_remove_tools_L826_spec c_Python_instrumentation_c_remove_tools_L826_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:862-892` (`remove_line_tools`). -/
def c_Python_instrumentation_c_remove_line_tools_L862_fn : CFunc :=
  { name := "remove_line_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 862
    lineEnd := 892
    params := ["code", "offset", "tools"]
    body := (.seq (.assignLocal "monitoring" (.field (.var "code") "_co_monitoring")) (.seq (.exprStmt (.call "__cwp_assert" [(.var "monitoring")])) (.seq (.ifElse (.field (.var "monitoring") "line_tools") (.seq (.assignLocal "toolsptr" (.unop .addr (.index (.field (.var "monitoring") "line_tools") (.var "offset")))) (.assignLocal "should_de_instrument" (.binop .eq (.unop .deref (.var "toolsptr")) (.int 0)))) (.seq (.assignLocal "single_tool" (.index (.field (.field (.var "monitoring") "active_monitors") "tools") (.int 5))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.call "_Py_popcount32" [(.var "single_tool")]) (.int 1))])) (.assignLocal "should_de_instrument" (.binop .eq (.binop .band (.var "single_tool") (.var "tools")) (.var "single_tool")))))) (.ifElse (.var "should_de_instrument") (.seq (.exprStmt (.call "de_instrument_line" [(.var "code"), (.field (.var "code") "co_code_adaptive"), (.var "monitoring"), (.var "offset")])) (.ifElse (.binop .eq (.call "_PyCode_GetOriginalOpcode" [(.field (.var "monitoring") "lines"), (.var "offset")]) (.int 237)) (.exprStmt (.call "set_original_opcode" [(.field (.var "monitoring") "lines"), (.var "offset"), (.index (.field (.var "monitoring") "per_instruction_opcodes") (.var "offset"))])) .nop)) .nop)))) }

def c_Python_instrumentation_c_remove_line_tools_L862_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_offset : Int) (a_tools : CVal),
    (((fieldVal h (h.fields o_code "_co_monitoring") "line_tools")).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset)))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_remove_line_tools_L862_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h) = h)) ∧
    (let s_1 := defaultCEnv "_Py_popcount32" [(indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 5))] h; (((fieldVal h (h.fields o_code "_co_monitoring") "line_tools")).truthy = false → ((evalBinOp .eq (evalBinOp .band (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 5)) a_tools) (indexVal h (fieldVal h (fieldVal h (h.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 5)))).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_remove_line_tools_L862_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_remove_line_tools_L862_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = (s_1.2).exc)))

theorem c_Python_instrumentation_c_remove_line_tools_L862_thm : c_Python_instrumentation_c_remove_line_tools_L862_spec := by unfold c_Python_instrumentation_c_remove_line_tools_L862_spec c_Python_instrumentation_c_remove_line_tools_L862_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:934-948` (`add_per_instruction_tools`). -/
def c_Python_instrumentation_c_add_per_instruction_tools_L934_fn : CFunc :=
  { name := "add_per_instruction_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 934
    lineEnd := 948
    params := ["code", "offset", "tools"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "tools_is_subset_for_event" [(.var "code"), (.int 6), (.var "tools")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "code") "_co_monitoring")])) (.seq (.ifElse (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.assignIndex (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.var "offset") (.binop .bor (.index (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.var "offset")) (.var "tools"))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_Py_popcount32" [(.var "tools")]) (.int 1))]))) (.exprStmt (.call "instrument_per_instruction" [(.var "code"), (.field (.var "code") "co_code_adaptive"), (.field (.var "code") "_co_monitoring"), (.var "offset")]))))) }

def c_Python_instrumentation_c_add_per_instruction_tools_L934_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_offset : Int) (a_tools : CVal),
    (let s_1 := defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), (CVal.int 6), a_tools] h; let s_2 := defaultCEnv "_Py_popcount32" [a_tools] s_1.2; let s_3 := defaultCEnv "instrument_per_instruction" [(CVal.ptr o_code), (s_2.2.fields o_code "co_code_adaptive"), (s_2.2.fields o_code "_co_monitoring"), (CVal.int i_offset)] s_2.2; (((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "per_instruction_tools")).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_add_per_instruction_tools_L934_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_add_per_instruction_tools_L934_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = (s_3.2).exc)))

theorem c_Python_instrumentation_c_add_per_instruction_tools_L934_thm : c_Python_instrumentation_c_add_per_instruction_tools_L934_spec := by unfold c_Python_instrumentation_c_add_per_instruction_tools_L934_spec c_Python_instrumentation_c_add_per_instruction_tools_L934_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1444-1494` (`_Py_call_instrumentation_instruction`). -/
def c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_fn (fuel : Nat) : CFunc :=
  { name := "_Py_call_instrumentation_instruction"
    pyFile := "Python/instrumentation.c"
    lineStart := 1444
    lineEnd := 1494
    params := ["tstate", "frame", "instr"]
    body := (.seq (.callAssign "code" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.assignLocal "offset" (.binop .sub (.var "instr") (.call "_PyFrame_GetBytecode" [(.var "frame")]))) (.seq (.assignLocal "instrumentation_data" (.field (.var "code") "_co_monitoring")) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "instrumentation_data") "per_instruction_opcodes")])) (.seq (.assignLocal "next_opcode" (.index (.field (.var "instrumentation_data") "per_instruction_opcodes") (.var "offset"))) (.seq (.ifElse (.field (.var "tstate") "tracing") (.ret (.var "next_opcode")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "debug_check_sanity" [(.field (.var "tstate") "interp"), (.var "code")])])) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.assignLocal "tools" (.ite (.binop .ne (.field (.var "instrumentation_data") "per_instruction_tools") (.int 0)) (.index (.field (.var "instrumentation_data") "per_instruction_tools") (.var "offset")) (.binop .bor (.index (.field (.field (.var "interp") "monitors") "tools") (.int 6)) (.index (.field (.field (.field (.var "code") "_co_monitoring") "local_monitors") "tools") (.int 6))))) (.seq (.assignLocal "bytes_offset" (.binop .mul (.var "offset") (.opaque "sizeof__Py_CODEUNIT" []))) (.seq (.callAssign "offset_obj" "PyLong_FromLong" [(.var "bytes_offset")]) (.seq (.ifElse (.binop .eq (.var "offset_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.var "code"), (.var "offset_obj")])) (.seq (.whileLoop fuel (.var "tools") (.seq (.callAssign "tool" "most_significant_bit" [(.var "tools")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "tool") (.int 0)) (.binop .lt (.var "tool") (.int 8)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.var "tools") (.binop .shl (.int 1) (.var "tool")))])) (.seq (.assignLocal "tools" (.binop .band (.var "tools") (.unop .bnot (.binop .shl (.int 1) (.var "tool"))))) (.seq (.callAssign "res" "call_one_instrument" [(.var "interp"), (.var "tstate"), (.unop .addr (.index (.var "args") (.int 1))), (.binop .bor (.int 2) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1)))), (.var "tool"), (.int 6)]) (.ifElse (.binop .eq (.var "res") (.int 0)) .nop (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "offset_obj")])) (.ret (.unop .neg (.int 1)))) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "remove_per_instruction_tools" [(.var "code"), (.var "offset"), (.binop .shl (.int 1) (.var "tool"))])) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")]))))))))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "offset_obj")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "next_opcode") (.int 0))])) (.ret (.var "next_opcode")))))))))))))))))) }

def c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (a_frame : CVal) (a_instr : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [a_frame] h; let s_2 := defaultCEnv "_PyFrame_GetBytecode" [a_frame] s_1.2; (((s_2.2.fields o_tstate "tracing")).truthy = true → (callCFuncRet (c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_fn (fuel + 2)) [(CVal.ptr o_tstate), a_frame, a_instr] h = (indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "_co_monitoring") "per_instruction_opcodes") (evalBinOp .sub a_instr s_2.1)))))

theorem c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_thm : c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_spec := by unfold c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_spec c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1497-1550` (`initialize_tools`). -/
def c_Python_instrumentation_c_initialize_tools_L1497_fn (fuel : Nat) : CFunc :=
  { name := "initialize_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 1497
    lineEnd := 1550
    params := ["code"]
    body := (.seq (.assignLocal "tools" (.field (.field (.var "code") "_co_monitoring") "tools")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tools") (.int 0))])) (.seq (.callAssign "code_len" "__cwp_Py_SIZE" [(.var "code")]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "code") "co_code_adaptive") (.var "i")))) (.seq (.assignLocal "opcode" (.field (.field (.var "instr") "op") "code")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 254))])) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.callAssign "opcode" "_PyCode_GetOriginalOpcode" [(.field (.field (.var "code") "_co_monitoring") "lines"), (.var "i")]) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 237)) (.assignLocal "opcode" (.index (.field (.field (.var "code") "_co_monitoring") "per_instruction_opcodes") (.var "i"))) .nop) (.seq (.callAssign "instrumented" "is_instrumented" [(.var "opcode")]) (.seq (.ifElse (.var "instrumented") (.seq (.assignLocal "opcode" (.index (.var "DE_INSTRUMENT") (.var "opcode"))) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 0))]))) .nop) (.seq (.assignLocal "opcode" (.index (.var "_PyOpcode_Deopt") (.var "opcode"))) (.seq (.ifElse (.call "opcode_has_event" [(.var "opcode")]) (.ifElse (.var "instrumented") (.seq (.ifElse (.binop .eq (.var "opcode") (.int 128)) (.assignLocal "event" (.binop .ne (.field (.field (.var "instr") "op") "arg") (.int 0))) (.seq (.assignLocal "event" (.index (.var "EVENT_FOR_OPCODE") (.var "opcode"))) (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "event") (.int 0))])))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "event") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "event") (.int 10))])) (.seq (.assignIndex (.var "tools") (.var "i") (.index (.field (.field (.field (.var "code") "_co_monitoring") "active_monitors") "tools") (.var "event"))) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.index (.var "tools") (.var "i")) (.int 0))])))))) (.assignIndex (.var "tools") (.var "i") (.int 0))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.index (.var "_PyOpcode_Caches") (.var "opcode"))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) }

def c_Python_instrumentation_c_initialize_tools_L1497_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = false → ((callCFuncHeap (c_Python_instrumentation_c_initialize_tools_L1497_fn (fuel + 2)) [(CVal.ptr o_code)] h) = h))

theorem c_Python_instrumentation_c_initialize_tools_L1497_thm : c_Python_instrumentation_c_initialize_tools_L1497_spec := by unfold c_Python_instrumentation_c_initialize_tools_L1497_spec c_Python_instrumentation_c_initialize_tools_L1497_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1715-1817` (`update_instrumentation_data`). -/
def c_Python_instrumentation_c_update_instrumentation_data_L1715_fn (fuel : Nat) : CFunc :=
  { name := "update_instrumentation_data"
    pyFile := "Python/instrumentation.c"
    lineStart := 1715
    lineEnd := 1817
    params := ["code", "interp"]
    body := (.seq (.callAssign "code_len" "__cwp_Py_SIZE" [(.var "code")]) (.seq (.ifElse (.call "allocate_instrumentation_data" [(.var "code")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "local_monitors" (.unop .addr (.field (.field (.var "code") "_co_monitoring") "local_monitors"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 8)) (.seq (.ifElse (.binop .ne (.index (.field (.field (.var "code") "_co_monitoring") "tool_versions") (.var "i")) (.index (.field (.var "interp") "monitoring_tool_versions") (.var "i"))) (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.int 16)) (.seq (.assignIndex (.field (.var "local_monitors") "tools") (.var "j") (.binop .band (.index (.field (.var "local_monitors") "tools") (.var "j")) (.unop .bnot (.binop .shl (.int 1) (.var "i"))))) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "all_events" "local_union" [(.field (.var "interp") "monitors"), (.field (.field (.var "code") "_co_monitoring") "local_monitors")]) (.seq (.callAssign "multitools" "multiple_tools" [(.unop .addr (.var "all_events"))]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.field (.var "code") "_co_monitoring") "tools") (.int 0)) (.var "multitools")) (.seq (.assignField (.field (.var "code") "_co_monitoring") "tools" (.call "PyMem_Malloc" [(.var "code_len")])) (.seq (.ifElse (.binop .eq (.field (.field (.var "code") "_co_monitoring") "tools") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "initialize_tools" [(.var "code")])))) .nop) (.seq (.ifElse (.index (.field (.var "all_events") "tools") (.int 5)) (.seq (.ifElse (.binop .eq (.field (.field (.var "code") "_co_monitoring") "lines") (.int 0)) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "code"), (.unop .addr (.var "range"))])) (.seq (.assignLocal "max_line" (.binop .add (.field (.var "code") "co_firstlineno") (.int 1))) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "code"), (.unop .addr (.var "range"))])) (.seq (.seq (.assignLocal "i" (.field (.var "code") "_co_firsttraceable")) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.callAssign "line" "_PyCode_CheckLineNumber" [(.binop .mul (.var "i") (.opaque "sizeof__Py_CODEUNIT" [])), (.unop .addr (.var "range"))]) (.seq (.ifElse (.binop .gt (.var "line") (.var "max_line")) (.assignLocal "max_line" (.var "line")) .nop) (.seq (.callAssign "length" "_PyInstruction_GetLength" [(.var "code"), (.var "i")]) (.assignLocal "i" (.binop .add (.var "i") (.var "length")))))))) (.seq (.assignLocal "max_delta" (.binop .sub (.var "max_line") (.field (.var "code") "co_firstlineno"))) (.seq (.ifElse (.binop .lt (.var "max_delta") (.binop .add (.int 256) (.unop .neg (.int 2)))) (.assignLocal "bytes_per_entry" (.int 2)) (.ifElse (.binop .lt (.var "max_delta") (.binop .add (.binop .shl (.int 1) (.int 16)) (.unop .neg (.int 2)))) (.assignLocal "bytes_per_entry" (.int 3)) (.ifElse (.binop .lt (.var "max_delta") (.binop .add (.binop .shl (.int 1) (.int 24)) (.unop .neg (.int 2)))) (.assignLocal "bytes_per_entry" (.int 4)) (.assignLocal "bytes_per_entry" (.int 5))))) (.seq (.callAssign "lines" "PyMem_Malloc" [(.binop .add (.int 1) (.binop .mul (.var "code_len") (.var "bytes_per_entry")))]) (.seq (.ifElse (.binop .eq (.var "lines") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "initialize_lines" [(.var "lines"), (.var "code"), (.var "bytes_per_entry")])) (.exprStmt (.call "_Py_atomic_store_ptr_release" [(.unop .addr (.field (.field (.var "code") "_co_monitoring") "lines")), (.var "lines")]))))))))))) .nop) (.ifElse (.binop .and (.var "multitools") (.binop .eq (.field (.field (.var "code") "_co_monitoring") "line_tools") (.int 0))) (.seq (.assignField (.field (.var "code") "_co_monitoring") "line_tools" (.call "PyMem_Malloc" [(.var "code_len")])) (.seq (.ifElse (.binop .eq (.field (.field (.var "code") "_co_monitoring") "line_tools") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "initialize_line_tools" [(.var "code"), (.unop .addr (.var "all_events"))])))) .nop)) .nop) (.seq (.ifElse (.index (.field (.var "all_events") "tools") (.int 6)) (.seq (.ifElse (.binop .eq (.field (.field (.var "code") "_co_monitoring") "per_instruction_opcodes") (.int 0)) (.seq (.assignField (.field (.var "code") "_co_monitoring") "per_instruction_opcodes" (.call "PyMem_Malloc" [(.binop .mul (.var "code_len") (.opaque "sizeof__PyCoLineInstrumentationData" []))])) (.seq (.ifElse (.binop .eq (.field (.field (.var "code") "_co_monitoring") "per_instruction_opcodes") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.seq (.assignLocal "opcode" (.field (.field (.index (.field (.var "code") "co_code_adaptive") (.var "i")) "op") "code")) (.assignIndex (.field (.field (.var "code") "_co_monitoring") "per_instruction_opcodes") (.var "i") (.index (.var "_PyOpcode_Deopt") (.var "opcode")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) .nop) (.ifElse (.binop .and (.var "multitools") (.binop .eq (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.int 0))) (.seq (.assignField (.field (.var "code") "_co_monitoring") "per_instruction_tools" (.call "PyMem_Malloc" [(.var "code_len")])) (.seq (.ifElse (.binop .eq (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.assignIndex (.field (.field (.var "code") "_co_monitoring") "per_instruction_tools") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) .nop)) .nop) (.ret (.int 0))))))))))) }

def c_Python_instrumentation_c_update_instrumentation_data_L1715_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat) (o_interp : Nat),
    (let s_1 := defaultCEnv "allocate_instrumentation_data" [(CVal.ptr o_code)] h; ((s_1.1).truthy = true → (callCFuncRet (c_Python_instrumentation_c_update_instrumentation_data_L1715_fn (fuel + 2)) [(CVal.ptr o_code), (CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_instrumentation_c_update_instrumentation_data_L1715_thm : c_Python_instrumentation_c_update_instrumentation_data_L1715_spec := by unfold c_Python_instrumentation_c_update_instrumentation_data_L1715_spec c_Python_instrumentation_c_update_instrumentation_data_L1715_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1820-1948` (`force_instrument_lock_held`). -/
def c_Python_instrumentation_c_force_instrument_lock_held_L1820_fn (fuel : Nat) : CFunc :=
  { name := "force_instrument_lock_held"
    pyFile := "Python/instrumentation.c"
    lineStart := 1820
    lineEnd := 1948
    params := ["code", "interp"]
    body := (.seq (.callAssign "code_len" "__cwp_Py_SIZE" [(.var "code")]) (.seq (.ifElse (.binop .band (.field (.var "code") "co_flags") (.int 33554432)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "update_instrumentation_data" [(.var "code"), (.var "interp")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "active_events" "local_union" [(.field (.var "interp") "monitors"), (.field (.field (.var "code") "_co_monitoring") "local_monitors")]) (.seq (.assignLocal "restarted" (.binop .gt (.field (.var "interp") "last_restart_version") (.field (.var "code") "_co_instrumentation_version"))) (.seq (.ifElse (.var "restarted") (.seq (.assignLocal "removed_events" (.field (.field (.var "code") "_co_monitoring") "active_monitors")) (.assignLocal "new_events" (.var "active_events"))) (.seq (.callAssign "removed_events" "monitors_sub" [(.field (.field (.var "code") "_co_monitoring") "active_monitors"), (.var "active_events")]) (.seq (.callAssign "new_events" "monitors_sub" [(.var "active_events"), (.field (.field (.var "code") "_co_monitoring") "active_monitors")]) (.exprStmt (.call "__cwp_assert" [(.call "monitors_are_empty" [(.call "monitors_and" [(.var "new_events"), (.var "removed_events")])])]))))) (.seq (.assignField (.field (.var "code") "_co_monitoring") "active_monitors" (.var "active_events")) (.seq (.ifElse (.binop .and (.call "monitors_are_empty" [(.var "new_events")]) (.call "monitors_are_empty" [(.var "removed_events")])) .nop .nop) (.seq (.seq (.assignLocal "i" (.field (.var "code") "_co_firsttraceable")) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.index (.field (.var "code") "co_code_adaptive") (.var "i")) "op") "code") (.int 254))])) (.seq (.callAssign "instr" "_Py_GetBaseCodeUnit" [(.var "code"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "instr") "op") "code") (.int 0))])) (.seq (.assignLocal "base_opcode" (.field (.field (.var "instr") "op") "code")) (.ifElse (.call "opcode_has_event" [(.var "base_opcode")]) (.seq (.ifElse (.binop .eq (.var "base_opcode") (.int 128)) (.assignLocal "event" (.binop .gt (.field (.field (.var "instr") "op") "arg") (.int 0))) (.seq (.assignLocal "event" (.index (.var "EVENT_FOR_OPCODE") (.var "base_opcode"))) (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "event") (.int 0))])))) (.seq (.assignLocal "removed_tools" (.index (.field (.var "removed_events") "tools") (.var "event"))) (.seq (.ifElse (.var "removed_tools") (.exprStmt (.call "remove_tools" [(.var "code"), (.var "i"), (.var "event"), (.var "removed_tools")])) .nop) (.seq (.assignLocal "new_tools" (.index (.field (.var "new_events") "tools") (.var "event"))) (.ifElse (.var "new_tools") (.exprStmt (.call "add_tools" [(.var "code"), (.var "i"), (.var "event"), (.var "new_tools")])) .nop))))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")])))))) (.seq (.assignLocal "removed_line_tools" (.index (.field (.var "removed_events") "tools") (.int 5))) (.seq (.assignLocal "removed_per_instruction_tools" (.index (.field (.var "removed_events") "tools") (.int 6))) (.seq (.ifElse (.var "removed_line_tools") (.seq (.assignLocal "line_data" (.field (.field (.var "code") "_co_monitoring") "lines")) (.seq (.assignLocal "i" (.field (.var "code") "_co_firsttraceable")) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.ifElse (.call "_PyCode_GetOriginalOpcode" [(.var "line_data"), (.var "i")]) (.exprStmt (.call "remove_line_tools" [(.var "code"), (.var "i"), (.var "removed_line_tools")])) .nop) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")]))))))) .nop) (.seq (.ifElse (.var "removed_per_instruction_tools") (.seq (.assignLocal "i" (.field (.var "code") "_co_firsttraceable")) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.assignLocal "opcode" (.field (.field (.call "_Py_GetBaseCodeUnit" [(.var "code"), (.var "i")]) "op") "code")) (.seq (.ifElse (.binop .or (.binop .eq (.var "opcode") (.int 128)) (.binop .eq (.var "opcode") (.int 9))) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")]))) .nop) (.seq (.exprStmt (.call "remove_per_instruction_tools" [(.var "code"), (.var "i"), (.var "removed_per_instruction_tools")])) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")])))))))) .nop) (.seq (.assignLocal "new_line_tools" (.index (.field (.var "new_events") "tools") (.int 5))) (.seq (.assignLocal "new_per_instruction_tools" (.index (.field (.var "new_events") "tools") (.int 6))) (.seq (.ifElse (.var "new_line_tools") (.seq (.assignLocal "line_data" (.field (.field (.var "code") "_co_monitoring") "lines")) (.seq (.assignLocal "i" (.field (.var "code") "_co_firsttraceable")) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.ifElse (.call "_PyCode_GetOriginalOpcode" [(.var "line_data"), (.var "i")]) (.exprStmt (.call "add_line_tools" [(.var "code"), (.var "i"), (.var "new_line_tools")])) .nop) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")]))))))) .nop) (.seq (.ifElse (.var "new_per_instruction_tools") (.seq (.assignLocal "i" (.field (.var "code") "_co_firsttraceable")) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.assignLocal "opcode" (.field (.field (.call "_Py_GetBaseCodeUnit" [(.var "code"), (.var "i")]) "op") "code")) (.seq (.ifElse (.binop .or (.binop .eq (.var "opcode") (.int 128)) (.binop .eq (.var "opcode") (.int 9))) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")]))) .nop) (.seq (.exprStmt (.call "add_per_instruction_tools" [(.var "code"), (.var "i"), (.var "new_per_instruction_tools")])) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")])))))))) .nop) (.seq (.assignField (.var "code") "_co_instrumentation_version" (.call "global_version" [(.var "interp")])) (.ret (.int 0)))))))))))))))))))) }

def c_Python_instrumentation_c_force_instrument_lock_held_L1820_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat) (o_interp : Nat),
    (((evalBinOp .band (h.fields o_code "co_flags") (CVal.int 33554432))).truthy = true → (callCFuncRet (c_Python_instrumentation_c_force_instrument_lock_held_L1820_fn (fuel + 2)) [(CVal.ptr o_code), (CVal.ptr o_interp)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "update_instrumentation_data" [(CVal.ptr o_code), (CVal.ptr o_interp)] h; (((evalBinOp .band (h.fields o_code "co_flags") (CVal.int 33554432))).truthy = false → (s_1.1).truthy = true → (callCFuncRet (c_Python_instrumentation_c_force_instrument_lock_held_L1820_fn (fuel + 2)) [(CVal.ptr o_code), (CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_instrumentation_c_force_instrument_lock_held_L1820_thm : c_Python_instrumentation_c_force_instrument_lock_held_L1820_spec := by unfold c_Python_instrumentation_c_force_instrument_lock_held_L1820_spec c_Python_instrumentation_c_force_instrument_lock_held_L1820_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2077-2106` (`_PyMonitoring_SetLocalEvents`). -/
def c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_fn : CFunc :=
  { name := "_PyMonitoring_SetLocalEvents"
    pyFile := "Python/instrumentation.c"
    lineStart := 2077
    lineEnd := 2106
    params := ["code", "tool_id", "events"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "tool_id")) (.binop .lt (.var "tool_id") (.int 8)))])) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "events") (.binop .shl (.int 1) (.int 16)))])) (.seq (.ifElse (.binop .ge (.field (.var "code") "_co_firsttraceable") (.call "__cwp_Py_SIZE" [(.var "code")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "cannot instrument shim code object '%U'"), (.field (.var "code") "co_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "check_tool" [(.var "interp"), (.var "tool_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "allocate_instrumentation_data" [(.var "code")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignIndex (.field (.field (.var "code") "_co_monitoring") "tool_versions") (.var "tool_id") (.index (.field (.var "interp") "monitoring_tool_versions") (.var "tool_id"))) (.seq (.assignLocal "local" (.unop .addr (.field (.field (.var "code") "_co_monitoring") "local_monitors"))) (.seq (.callAssign "existing_events" "get_local_events" [(.var "local"), (.var "tool_id")]) (.seq (.ifElse (.binop .eq (.var "existing_events") (.var "events")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "set_local_events" [(.var "local"), (.var "tool_id"), (.var "events")])) (.ret (.call "force_instrument_lock_held" [(.var "code"), (.var "interp")]))))))))))))) }

def c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_tool_id : Int) (a_events : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; (((evalBinOp .ge (s_1.2.fields o_code "_co_firsttraceable") (s_1.2.fields o_code "__size__"))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_fn [(CVal.ptr o_code), (CVal.int i_tool_id), a_events] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_fn [(CVal.ptr o_code), (CVal.int i_tool_id), a_events] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "check_tool" [s_1.1, (CVal.int i_tool_id)] s_1.2; (((evalBinOp .ge (s_1.2.fields o_code "_co_firsttraceable") (s_1.2.fields o_code "__size__"))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_fn [(CVal.ptr o_code), (CVal.int i_tool_id), a_events] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_thm : c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_spec := by unfold c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_spec c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2304-2331` (`monitoring_register_callback_impl`). -/
def c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_fn : CFunc :=
  { name := "monitoring_register_callback_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2304
    lineEnd := 2331
    params := ["module", "tool_id", "event", "func"]
    body := (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "_Py_popcount32" [(.var "event")]) (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "The callback can only be set for one event at a time")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "event_id" (.binop .sub (.call "_Py_bit_length" [(.var "event")]) (.int 1))) (.seq (.ifElse (.binop .or (.binop .lt (.var "event_id") (.int 0)) (.binop .ge (.var "event_id") (.int 19))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid event %d"), (.var "event")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "sys.monitoring.register_callback"), (.str "O"), (.var "func")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "func") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "func" (.int 0)) .nop) (.seq (.callAssign "func" "_PyMonitoring_RegisterCallback" [(.var "tool_id"), (.var "event_id"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.var "func")))))))))) }

def c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_tool_id : CVal) (a_event : CVal) (a_func : CVal),
    (let s_1 := defaultCEnv "check_valid_tool" [a_tool_id] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_fn [a_module, a_tool_id, a_event, a_func] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_valid_tool" [a_tool_id] h; let s_2 := defaultCEnv "_Py_popcount32" [a_event] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 1))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_fn [a_module, a_tool_id, a_event, a_func] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_fn [a_module, a_tool_id, a_event, a_func] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_thm : c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_spec := by unfold c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_spec c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2363-2390` (`monitoring_set_events_impl`). -/
def c_Python_instrumentation_c_monitoring_set_events_impl_L2363_fn : CFunc :=
  { name := "monitoring_set_events_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2363
    lineEnd := 2390
    params := ["module", "tool_id", "event_set"]
    body := (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.var "event_set") (.int 0)) (.binop .ge (.var "event_set") (.binop .shl (.int 1) (.int 19)))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid event set 0x%x"), (.var "event_set")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .band (.var "event_set") (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17)))) (.binop .ne (.binop .band (.var "event_set") (.binop .bor (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17))) (.binop .shl (.int 1) (.int 4)))) (.binop .bor (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17))) (.binop .shl (.int 1) (.int 4))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "cannot set C_RETURN or C_RAISE events independently")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "event_set" (.binop .band (.var "event_set") (.unop .bnot (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17)))))) (.seq (.ifElse (.binop .band (.var "event_set") (.binop .shl (.int 1) (.int 18))) (.seq (.assignLocal "event_set" (.binop .band (.var "event_set") (.unop .bnot (.binop .shl (.int 1) (.int 18))))) (.assignLocal "event_set" (.binop .bor (.var "event_set") (.binop .bor (.binop .shl (.int 1) (.int 9)) (.binop .shl (.int 1) (.int 8)))))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "err" "_PyMonitoring_SetEvents" [(.var "tool_id"), (.var "event_set")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.ifElse (.var "err") (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))))))) }

def c_Python_instrumentation_c_monitoring_set_events_impl_L2363_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_tool_id : CVal) (a_event_set : CVal),
    (let s_1 := defaultCEnv "check_valid_tool" [a_tool_id] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_set_events_impl_L2363_fn [a_module, a_tool_id, a_event_set] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_valid_tool" [a_tool_id] h; ((s_1.1).truthy = false → ((evalBinOp .or (evalBinOp .lt a_event_set (CVal.int 0)) (evalBinOp .ge a_event_set (evalBinOp .shl (CVal.int 1) (CVal.int 19))))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_monitoring_set_events_impl_L2363_fn [a_module, a_tool_id, a_event_set] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_monitoring_set_events_impl_L2363_fn [a_module, a_tool_id, a_event_set] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_monitoring_set_events_impl_L2363_thm : c_Python_instrumentation_c_monitoring_set_events_impl_L2363_spec := by unfold c_Python_instrumentation_c_monitoring_set_events_impl_L2363_spec c_Python_instrumentation_c_monitoring_set_events_impl_L2363_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2402-2426` (`monitoring_get_local_events_impl`). -/
def c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_fn (fuel : Nat) : CFunc :=
  { name := "monitoring_get_local_events_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2402
    lineEnd := 2426
    params := ["module", "tool_id", "code"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "code"), (.unop .addr (.var "PyCode_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "code must be a code object")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "event_set" (.int 0)) (.seq (.assignLocal "data" (.field (.var "code") "_co_monitoring")) (.seq (.ifElse (.binop .ne (.var "data") (.int 0)) (.seq (.assignLocal "e" (.int 0)) (.whileLoop fuel (.binop .lt (.var "e") (.int 16)) (.seq (.ifElse (.binop .band (.binop .shr (.index (.field (.field (.var "data") "local_monitors") "tools") (.var "e")) (.var "tool_id")) (.int 1)) (.assignLocal "event_set" (.binop .bor (.var "event_set") (.binop .shl (.int 1) (.var "e")))) .nop) (.assignLocal "e" (.binop .add (.var "e") (.int 1)))))) .nop) (.ret (.var "event_set"))))))) }

def c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_tool_id : CVal) (o_code : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap (c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_fn (fuel + 2)) [a_module, a_tool_id, (CVal.ptr o_code)] h).exc.isSome = true ∧ callCFuncRet (c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_fn (fuel + 2)) [a_module, a_tool_id, (CVal.ptr o_code)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "check_valid_tool" [a_tool_id] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet (c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_fn (fuel + 2)) [a_module, a_tool_id, (CVal.ptr o_code)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "check_valid_tool" [a_tool_id] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalBinOp .ne (s_2.2.fields o_code "_co_monitoring") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_fn (fuel + 2)) [a_module, a_tool_id, (CVal.ptr o_code)] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_thm : c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_spec := by unfold c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_spec c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2439-2475` (`monitoring_set_local_events_impl`). -/
def c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_fn : CFunc :=
  { name := "monitoring_set_local_events_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2439
    lineEnd := 2475
    params := ["module", "tool_id", "code", "event_set"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "code"), (.unop .addr (.var "PyCode_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "code must be a code object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .band (.var "event_set") (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17)))) (.binop .ne (.binop .band (.var "event_set") (.binop .bor (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17))) (.binop .shl (.int 1) (.int 4)))) (.binop .bor (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17))) (.binop .shl (.int 1) (.int 4))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "cannot set C_RETURN or C_RAISE events independently")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "event_set" (.binop .band (.var "event_set") (.unop .bnot (.binop .bor (.binop .shl (.int 1) (.int 16)) (.binop .shl (.int 1) (.int 17)))))) (.seq (.ifElse (.binop .band (.var "event_set") (.binop .shl (.int 1) (.int 18))) (.seq (.assignLocal "event_set" (.binop .band (.var "event_set") (.unop .bnot (.binop .shl (.int 1) (.int 18))))) (.assignLocal "event_set" (.binop .bor (.var "event_set") (.binop .bor (.binop .shl (.int 1) (.int 9)) (.binop .shl (.int 1) (.int 8)))))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.var "event_set") (.int 0)) (.binop .ge (.var "event_set") (.binop .shl (.int 1) (.int 16)))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid local event set 0x%x"), (.var "event_set")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "err" "_PyMonitoring_SetLocalEvents" [(.var "code"), (.var "tool_id"), (.var "event_set")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.ifElse (.var "err") (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))))))))))) }

def c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_tool_id : CVal) (o_code : Nat) (a_event_set : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_fn [a_module, a_tool_id, (CVal.ptr o_code), a_event_set] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_fn [a_module, a_tool_id, (CVal.ptr o_code), a_event_set] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_code), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "check_valid_tool" [a_tool_id] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_fn [a_module, a_tool_id, (CVal.ptr o_code), a_event_set] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_thm : c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_spec := by unfold c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_spec c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2579-2631` (`_Py_CreateMonitoringObject`). -/
def c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_fn (fuel : Nat) : CFunc :=
  { name := "_Py_CreateMonitoringObject"
    pyFile := "Python/instrumentation.c"
    lineStart := 2579
    lineEnd := 2631
    params := []
    body := (.seq (.callAssign "mod" "_PyModule_CreateInitialized" [(.unop .addr (.var "monitoring_module")), (.int 1013)]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyObject_SetAttrString" [(.var "mod"), (.str "DISABLE"), (.unop .addr (.var "_PyInstrumentation_DISABLE"))]) .nop .nop) (.seq (.ifElse (.call "PyObject_SetAttrString" [(.var "mod"), (.str "MISSING"), (.unop .addr (.var "_PyInstrumentation_MISSING"))]) .nop .nop) (.seq (.callAssign "events" "_PyNamespace_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "events") (.int 0)) .nop .nop) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "mod"), (.str "events"), (.var "events")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "events")])) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 19)) (.seq (.ifElse (.call "add_power2_constant" [(.var "events"), (.index (.var "event_names") (.var "i")), (.var "i")]) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "events"), (.str "NO_EVENTS"), (.call "_PyLong_GetZero" [])]) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.callAssign "val" "PyLong_FromLong" [(.int 0)]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "val") (.int 0))])) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "mod"), (.str "DEBUGGER_ID"), (.var "val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "val")])) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.callAssign "val" "PyLong_FromLong" [(.int 1)]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "val") (.int 0))])) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "mod"), (.str "COVERAGE_ID"), (.var "val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "val")])) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.callAssign "val" "PyLong_FromLong" [(.int 2)]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "val") (.int 0))])) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "mod"), (.str "PROFILER_ID"), (.var "val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "val")])) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.callAssign "val" "PyLong_FromLong" [(.int 5)]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "val") (.int 0))])) (.seq (.callAssign "err" "PyObject_SetAttrString" [(.var "mod"), (.str "OPTIMIZER_ID"), (.var "val")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "val")])) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.ret (.var "mod")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.int 0)))))))))))))))))))))))))))))))))))) }

def c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "_PyModule_CreateInitialized" [(evalUnOp .addr CVal.null), (CVal.int 1013)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_thm : c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_spec := by unfold c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_spec c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2635-2691` (`capi_call_instrumentation`). -/
def c_Python_instrumentation_c_capi_call_instrumentation_L2635_fn (fuel : Nat) : CFunc :=
  { name := "capi_call_instrumentation"
    pyFile := "Python/instrumentation.c"
    lineStart := 2635
    lineEnd := 2691
    params := ["state", "codelike", "offset", "args", "nargs", "event"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.assignLocal "tools" (.field (.var "state") "active")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "args") (.int 1)) (.int 0))])) (.seq (.assignIndex (.var "args") (.int 1) (.var "codelike")) (.seq (.ifElse (.binop .lt (.var "offset") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "offset must be non-negative")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.var "event") (.int 5)) (.seq (.callAssign "offset_obj" "PyLong_FromLong" [(.var "offset")]) (.seq (.ifElse (.binop .eq (.var "offset_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "args") (.int 2)) (.int 0))])) (.assignIndex (.var "args") (.int 2) (.var "offset_obj"))))) .nop) (.seq (.assignLocal "nargsf" (.binop .bor (.var "nargs") (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.seq (.assignLocal "callargs" (.unop .addr (.index (.var "args") (.int 1)))) (.seq (.assignLocal "err" (.int 0)) (.seq (.whileLoop fuel (.var "tools") (.seq (.callAssign "tool" "most_significant_bit" [(.var "tools")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "tool") (.int 0)) (.binop .lt (.var "tool") (.int 8)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.var "tools") (.binop .shl (.int 1) (.var "tool")))])) (.seq (.assignLocal "tools" (.binop .bxor (.var "tools") (.binop .shl (.int 1) (.var "tool")))) (.seq (.callAssign "res" "call_one_instrument" [(.var "interp"), (.var "tstate"), (.var "callargs"), (.var "nargsf"), (.var "tool"), (.var "event")]) (.ifElse (.binop .eq (.var "res") (.int 0)) .nop (.ifElse (.binop .lt (.var "res") (.int 0)) (.assignLocal "err" (.unop .neg (.int 1))) (.ifElse (.unop .not (.binop .le (.var "event") (.int 10))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Cannot disable %s events. Callback removed."), (.index (.var "event_names") (.var "event"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.index (.index (.field (.var "interp") "monitoring_callables") (.var "tool")) (.var "event")))])) (.assignLocal "err" (.unop .neg (.int 1))))) (.assignField (.var "state") "active" (.binop .band (.field (.var "state") "active") (.unop .bnot (.binop .shl (.int 1) (.var "tool")))))))))))))) (.ret (.var "err"))))))))))))) }

def c_Python_instrumentation_c_capi_call_instrumentation_L2635_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_codelike : CVal) (a_offset : CVal) (o_args : Nat) (a_nargs : CVal) (i_event : Int),
    (((evalBinOp .lt a_offset (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_instrumentation_c_capi_call_instrumentation_L2635_fn (fuel + 2)) [(CVal.ptr o_state), a_codelike, a_offset, (CVal.ptr o_args), a_nargs, (CVal.int i_event)] h).exc.isSome = true ∧ callCFuncRet (c_Python_instrumentation_c_capi_call_instrumentation_L2635_fn (fuel + 2)) [(CVal.ptr o_state), a_codelike, a_offset, (CVal.ptr o_args), a_nargs, (CVal.int i_event)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .lt a_offset (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.int i_event) (CVal.int 5))).truthy = false → ((s_1.2.fields o_state "active")).truthy = false → (callCFuncRet (c_Python_instrumentation_c_capi_call_instrumentation_L2635_fn (fuel + 2)) [(CVal.ptr o_state), a_codelike, a_offset, (CVal.ptr o_args), a_nargs, (CVal.int i_event)] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_capi_call_instrumentation_L2635_thm : c_Python_instrumentation_c_capi_call_instrumentation_L2635_spec := by unfold c_Python_instrumentation_c_capi_call_instrumentation_L2635_spec c_Python_instrumentation_c_capi_call_instrumentation_L2635_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:3068-3112` (`_PyMonitoring_RegisterCallback`). -/
def c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_fn : CFunc :=
  { name := "_PyMonitoring_RegisterCallback"
    pyFile := "Python/instrumentation.c"
    lineStart := 3068
    lineEnd := 3112
    params := ["tool_id", "event_id", "obj"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "tool_id")) (.binop .lt (.var "tool_id") (.int 8)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "event_id")) (.binop .lt (.var "event_id") (.int 19)))])) (.seq (.ifElse (.binop .eq (.var "event_id") (.int 18)) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.assignLocal "left" (.int 0)) (.assignLocal "right" (.int 0))) (.seq (.callAssign "right" "make_branch_handler" [(.var "tool_id"), (.var "obj"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "right") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "left" "make_branch_handler" [(.var "tool_id"), (.var "obj"), (.int 0)]) (.ifElse (.binop .eq (.var "left") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "right")])) (.ret (.int 0))) .nop))))) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "old_right" (.index (.index (.field (.var "interp") "monitoring_callables") (.var "tool_id")) (.int 9))) (.seq (.assignIndex (.index (.field (.var "interp") "monitoring_callables") (.var "tool_id")) (.int 9) (.var "right")) (.seq (.assignLocal "res" (.index (.index (.field (.var "interp") "monitoring_callables") (.var "tool_id")) (.int 8))) (.seq (.assignIndex (.index (.field (.var "interp") "monitoring_callables") (.var "tool_id")) (.int 8) (.var "left")) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_right")])))))))))) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "res" (.index (.index (.field (.var "interp") "monitoring_callables") (.var "tool_id")) (.var "event_id"))) (.seq (.assignIndex (.index (.field (.var "interp") "monitoring_callables") (.var "tool_id")) (.var "event_id") (.call "__cwp_Py_XNewRef" [(.var "obj")])) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")]))))))) (.seq (.ifElse (.binop .and (.binop .ne (.var "res") (.int 0)) (.binop .eq (.call "__cwp_Py_TYPE" [(.var "res")]) (.unop .addr (.var "_PyLegacyBranchEventHandler_Type")))) (.seq (.assignLocal "wrapper" (.var "res")) (.seq (.callAssign "res" "__cwp_Py_NewRef" [(.field (.var "wrapper") "handler")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "wrapper")])))) .nop) (.ret (.var "res")))))) }

def c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_spec : Prop :=
  ∀ (h : CHeap) (i_tool_id : Int) (i_event_id : Int) (a_obj : CVal),
    (let s_1 := defaultCEnv "make_branch_handler" [(CVal.int i_tool_id), a_obj, (CVal.int 1)] h; (((evalBinOp .eq (CVal.int i_event_id) (CVal.int 18))).truthy = true → ((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_fn [(CVal.int i_tool_id), (CVal.int i_event_id), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "make_branch_handler" [(CVal.int i_tool_id), a_obj, (CVal.int 1)] h; let s_2 := defaultCEnv "make_branch_handler" [(CVal.int i_tool_id), a_obj, (CVal.int 0)] s_1.2; (((evalBinOp .eq (CVal.int i_event_id) (CVal.int 18))).truthy = true → ((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_fn [(CVal.int i_tool_id), (CVal.int i_event_id), a_obj] h = (CVal.int 0))))

theorem c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_thm : c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_spec := by unfold c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_spec c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_fn; c_wp_loop

/-- Mirror of `Python/interpconfig.c:55-102` (`_PyInterpreterConfig_AsDict`). -/
def c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_fn : CFunc :=
  { name := "_PyInterpreterConfig_AsDict"
    pyFile := "Python/interpconfig.c"
    lineStart := 55
    lineEnd := 102
    params := ["config"]
    body := (.seq (.callAssign "dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "use_main_obmalloc"), (.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "use_main_obmalloc") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "use_main_obmalloc") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) (.seq (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "allow_fork"), (.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_fork") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_fork") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) (.seq (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "allow_exec"), (.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_exec") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_exec") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) (.seq (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "allow_threads"), (.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_threads") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_threads") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) (.seq (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "allow_daemon_threads"), (.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_daemon_threads") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "allow_daemon_threads") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) (.seq (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "check_multi_interp_extensions"), (.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "check_multi_interp_extensions") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.call "__cwp_Py_NewRef" [(.ite (.field (.var "config") "check_multi_interp_extensions") (.unop .addr (.bool true)) (.unop .addr (.bool false)))])])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) (.seq (.seq (.ifElse (.binop .eq (.call "gil_flag_to_str" [(.field (.var "config") "gil")]) (.int 0)) .nop .nop) (.seq (.callAssign "obj" "PyUnicode_FromString" [(.call "gil_flag_to_str" [(.field (.var "config") "gil")])]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "dict"), (.str "gil"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop)))))) (.seq (.ret (.var "dict")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.ret (.int 0))))))))))))) }

def c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_spec : Prop :=
  ∀ (h : CHeap) (o_config : Nat),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_fn [(CVal.ptr o_config)] h = (CVal.int 0))))

theorem c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_thm : c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_spec := by unfold c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_spec c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_fn; c_wp_loop

/-- Mirror of `Python/interpconfig.c:148-226` (`interp_config_from_dict`). -/
def c_Python_interpconfig_c_interp_config_from_dict_L148_fn : CFunc :=
  { name := "interp_config_from_dict"
    pyFile := "Python/interpconfig.c"
    lineStart := 148
    lineEnd := 226
    params := ["origdict", "config", "missing_allowed"]
    body := (.seq (.callAssign "dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Update" [(.var "dict"), (.var "origdict")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_config_dict_get_bool" [(.var "dict"), (.str "use_main_obmalloc"), (.unop .addr (.var "flag"))]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "use_main_obmalloc")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.assignField (.var "config") "use_main_obmalloc" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "use_main_obmalloc"), (.int 0)])))) (.seq (.ifElse (.binop .lt (.call "_config_dict_get_bool" [(.var "dict"), (.str "allow_fork"), (.unop .addr (.var "flag"))]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "allow_fork")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.assignField (.var "config") "allow_fork" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "allow_fork"), (.int 0)])))) (.seq (.ifElse (.binop .lt (.call "_config_dict_get_bool" [(.var "dict"), (.str "allow_exec"), (.unop .addr (.var "flag"))]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "allow_exec")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.assignField (.var "config") "allow_exec" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "allow_exec"), (.int 0)])))) (.seq (.ifElse (.binop .lt (.call "_config_dict_get_bool" [(.var "dict"), (.str "allow_threads"), (.unop .addr (.var "flag"))]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "allow_threads")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.assignField (.var "config") "allow_threads" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "allow_threads"), (.int 0)])))) (.seq (.ifElse (.binop .lt (.call "_config_dict_get_bool" [(.var "dict"), (.str "allow_daemon_threads"), (.unop .addr (.var "flag"))]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "allow_daemon_threads")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.assignField (.var "config") "allow_daemon_threads" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "allow_daemon_threads"), (.int 0)])))) (.seq (.ifElse (.binop .lt (.call "_config_dict_get_bool" [(.var "dict"), (.str "check_multi_interp_extensions"), (.unop .addr (.var "flag"))]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "check_multi_interp_extensions")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.assignField (.var "config") "check_multi_interp_extensions" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "check_multi_interp_extensions"), (.int 0)])))) (.seq (.ifElse (.binop .lt (.call "_config_dict_copy_str" [(.var "dict"), (.str "gil"), (.var "buf"), (.int 20)]) (.int 0)) (.ifElse (.call "PyErr_Occurred" []) .nop (.ifElse (.unop .not (.var "missing_allowed")) (.seq (.exprStmt (.call "config_dict_get" [(.var "dict"), (.str "gil")])) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))) .nop)) (.seq (.ifElse (.binop .lt (.call "gil_flag_from_str" [(.var "buf"), (.unop .addr (.var "flag"))]) (.int 0)) .nop .nop) (.seq (.assignField (.var "config") "gil" (.var "flag")) (.exprStmt (.call "PyDict_PopString" [(.var "dict"), (.str "gil"), (.int 0)]))))) (.seq (.callAssign "unused" "__cwp_PyDict_GET_SIZE" [(.var "dict")]) (.seq (.ifElse (.binop .eq (.var "unused") (.int 1)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "config dict has 1 extra item (%R)"), (.var "dict")])) (.ifElse (.binop .gt (.var "unused") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "config dict has %zd extra items (%R)"), (.var "unused"), (.var "dict")])) .nop)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.ret (.unop .neg (.int 1)))))))))))))))))) }

def c_Python_interpconfig_c_interp_config_from_dict_L148_spec : Prop :=
  ∀ (h : CHeap) (a_origdict : CVal) (o_config : Nat) (a_missing_allowed : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c_interp_config_from_dict_L148_fn [a_origdict, (CVal.ptr o_config), a_missing_allowed] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_interpconfig_c_interp_config_from_dict_L148_thm : c_Python_interpconfig_c_interp_config_from_dict_L148_spec := by unfold c_Python_interpconfig_c_interp_config_from_dict_L148_spec c_Python_interpconfig_c_interp_config_from_dict_L148_fn; c_wp_loop

/-- Mirror of `Python/intrinsics.c:38-119` (`import_all_from`). -/
def c_Python_intrinsics_c_import_all_from_L38_fn (fuel : Nat) : CFunc :=
  { name := "import_all_from"
    pyFile := "Python/intrinsics.c"
    lineStart := 38
    lineEnd := 119
    params := ["tstate", "locals", "v"]
    body := (.seq (.assignLocal "skip_leading_underscores" (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "v"), (.unop .addr (.opaque "_Py_ID:__all__" [])), (.unop .addr (.var "all"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "all") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "v"), (.unop .addr (.opaque "_Py_ID:__dict__" [])), (.unop .addr (.var "dict"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ImportError"), (.str "from-import-* object has no __dict__ and no __all__")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "all" "PyMapping_Keys" [(.var "dict")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.seq (.ifElse (.binop .eq (.var "all") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "skip_leading_underscores" (.int 1))))))) .nop) (.seq (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.bool true) (.seq (.seq (.callAssign "name" "PySequence_GetItem" [(.var "all"), (.var "pos")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ifElse (.unop .not (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_IndexError")])) (.assignLocal "err" (.unop .neg (.int 1))) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")]))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.callAssign "modname" "PyObject_GetAttr" [(.var "v"), (.unop .addr (.opaque "_Py_ID:__name__" []))]) (.seq (.ifElse (.binop .eq (.var "modname") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.assignLocal "err" (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "modname")]), (.binop .shl (.int 1) (.int 28))])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "module __name__ must be a string, not %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "modname")]) "tp_name")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "%s in %U.%s must be str, not %.100s"), (.ite (.var "skip_leading_underscores") (.str "Key") (.str "Item")), (.var "modname"), (.ite (.var "skip_leading_underscores") (.str "__dict__") (.str "__all__")), (.field (.call "__cwp_Py_TYPE" [(.var "name")]) "tp_name")]))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "modname")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.assignLocal "err" (.unop .neg (.int 1)))))))) .nop) (.seq (.ifElse (.var "skip_leading_underscores") (.ifElse (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "name"), (.int 0)]) (.int 95)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) .nop) .nop) (.seq (.callAssign "value" "PyObject_GetAttr" [(.var "v"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.assignLocal "err" (.unop .neg (.int 1))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "locals"), (.unop .addr (.var "PyDict_Type"))]) (.callAssign "err" "PyDict_SetItem" [(.var "locals"), (.var "name"), (.var "value")]) (.callAssign "err" "PyObject_SetItem" [(.var "locals"), (.var "name"), (.var "value")]))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "value")])) (.ifElse (.binop .lt (.var "err") (.int 0)) .nop .nop))))))))) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "all")])) (.ret (.var "err"))))))) }

def c_Python_intrinsics_c_import_all_from_L38_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_locals : Nat) (a_v : CVal),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [a_v, (evalUnOp .addr (CVal.opaque "_Py_ID:__all__" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_intrinsics_c_import_all_from_L38_fn (fuel + 2)) [a_tstate, (CVal.ptr o_locals), a_v] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_intrinsics_c_import_all_from_L38_thm : c_Python_intrinsics_c_import_all_from_L38_spec := by unfold c_Python_intrinsics_c_import_all_from_L38_spec c_Python_intrinsics_c_import_all_from_L38_fn; c_wp_loop

/-- Mirror of `Python/jit.c:459-505` (`patch_aarch64_33rx`). -/
def c_Python_jit_c_patch_aarch64_33rx_L459_fn : CFunc :=
  { name := "patch_aarch64_33rx"
    pyFile := "Python/jit.c"
    lineStart := 459
    lineEnd := 505
    params := ["location_a", "location_b", "value"]
    body := (.seq (.assignLocal "loc32_a" (.var "location_a")) (.seq (.assignLocal "loc32_b" (.var "location_b")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "reg" "get_bits" [(.unop .deref (.var "loc32_a")), (.int 0), (.int 5)]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "relaxed" (.unop .deref (.var "value"))) (.seq (.ifElse (.binop .lt (.var "relaxed") (.binop .shl (.int 1) (.int 16))) (.seq (.exprStmt (.binop .bor (.binop .bor (.int 3531603968) (.binop .shl (.call "get_bits" [(.var "relaxed"), (.int 0), (.int 16)]) (.int 5))) (.var "reg"))) (.seq (.exprStmt (.int 3573751839)) (.ret .void))) .nop) (.seq (.ifElse (.binop .lt (.var "relaxed") (.binop .shl (.int 1) (.int 32))) (.seq (.exprStmt (.binop .bor (.binop .bor (.int 3531603968) (.binop .shl (.call "get_bits" [(.var "relaxed"), (.int 0), (.int 16)]) (.int 5))) (.var "reg"))) (.seq (.exprStmt (.binop .bor (.binop .bor (.int 4070572032) (.binop .shl (.call "get_bits" [(.var "relaxed"), (.int 16), (.int 16)]) (.int 5))) (.var "reg"))) (.ret .void))) .nop) (.seq (.assignLocal "page_delta" (.binop .sub (.binop .shr (.var "relaxed") (.int 12)) (.binop .shr (.var "location_a") (.int 12)))) (.seq (.ifElse (.binop .and (.binop .ge (.var "page_delta") (.unop .neg (.binop .shl (.int 1) (.int 20)))) (.binop .lt (.var "page_delta") (.binop .shl (.int 1) (.int 20)))) (.seq (.exprStmt (.call "patch_aarch64_21rx" [(.var "location_a"), (.var "relaxed")])) (.seq (.exprStmt (.binop .bor (.binop .bor (.binop .bor (.int 2432696320) (.binop .shl (.call "get_bits" [(.var "relaxed"), (.int 0), (.int 12)]) (.int 10))) (.binop .shl (.var "reg") (.int 5))) (.var "reg"))) (.ret .void))) .nop) (.seq (.assignLocal "relaxed" (.binop .sub (.var "value") (.var "location_a"))) (.seq (.ifElse (.binop .and (.binop .and (.binop .eq (.binop .band (.var "relaxed") (.int 3)) (.int 0)) (.binop .ge (.var "relaxed") (.unop .neg (.binop .shl (.int 1) (.int 19))))) (.binop .lt (.var "relaxed") (.binop .shl (.int 1) (.int 19)))) (.seq (.exprStmt (.binop .bor (.binop .bor (.int 1476395008) (.binop .shl (.call "get_bits" [(.var "relaxed"), (.int 2), (.int 19)]) (.int 5))) (.var "reg"))) (.seq (.exprStmt (.int 3573751839)) (.ret .void))) .nop) (.seq (.exprStmt (.call "patch_aarch64_21rx" [(.var "location_a"), (.var "value")])) (.exprStmt (.call "patch_aarch64_12x" [(.var "location_b"), (.var "value")]))))))))))))))))) }

def c_Python_jit_c_patch_aarch64_33rx_L459_spec : Prop :=
  ∀ (h : CHeap) (a_location_a : CVal) (a_location_b : CVal) (a_value : CVal),
    (((evalBinOp .lt (evalUnOp .deref a_value) (evalBinOp .shl (CVal.int 1) (CVal.int 16)))).truthy = true → (callCFuncRet c_Python_jit_c_patch_aarch64_33rx_L459_fn [a_location_a, a_location_b, a_value] h = CVal.void)) ∧
    (((evalBinOp .lt (evalUnOp .deref a_value) (evalBinOp .shl (CVal.int 1) (CVal.int 16)))).truthy = false → ((evalBinOp .lt (evalUnOp .deref a_value) (evalBinOp .shl (CVal.int 1) (CVal.int 32)))).truthy = true → (callCFuncRet c_Python_jit_c_patch_aarch64_33rx_L459_fn [a_location_a, a_location_b, a_value] h = CVal.void))

theorem c_Python_jit_c_patch_aarch64_33rx_L459_thm : c_Python_jit_c_patch_aarch64_33rx_L459_spec := by unfold c_Python_jit_c_patch_aarch64_33rx_L459_spec c_Python_jit_c_patch_aarch64_33rx_L459_fn; c_wp_loop

/-- Mirror of `Python/jit.c:509-539` (`patch_x86_64_32rx`). -/
def c_Python_jit_c_patch_x86_64_32rx_L509_fn : CFunc :=
  { name := "patch_x86_64_32rx"
    pyFile := "Python/jit.c"
    lineStart := 509
    lineEnd := 539
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc8" (.var "location")) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "relaxed")), (.binop .add (.var "value") (.int 4)), (.opaque "sizeof_" [])])) (.seq (.assignLocal "relaxed" (.binop .sub (.var "relaxed") (.int 4))) (.seq (.ifElse (.binop .and (.binop .ge (.binop .sub (.var "relaxed") (.var "location")) (.unop .neg (.binop .shl (.int 1) (.int 31)))) (.binop .lt (.binop .add (.binop .sub (.var "relaxed") (.var "location")) (.int 1)) (.binop .shl (.int 1) (.int 31)))) (.ifElse (.binop .eq (.index (.var "loc8") (.unop .neg (.int 2))) (.int 139)) (.seq (.assignIndex (.var "loc8") (.unop .neg (.int 2)) (.int 141)) (.assignLocal "value" (.var "relaxed"))) (.ifElse (.binop .and (.binop .eq (.index (.var "loc8") (.unop .neg (.int 2))) (.int 255)) (.binop .eq (.index (.var "loc8") (.unop .neg (.int 1))) (.int 21))) (.seq (.assignIndex (.var "loc8") (.unop .neg (.int 2)) (.int 144)) (.seq (.assignIndex (.var "loc8") (.unop .neg (.int 1)) (.int 232)) (.assignLocal "value" (.var "relaxed")))) (.ifElse (.binop .and (.binop .eq (.index (.var "loc8") (.unop .neg (.int 2))) (.int 255)) (.binop .eq (.index (.var "loc8") (.unop .neg (.int 1))) (.int 37))) (.seq (.assignIndex (.var "loc8") (.unop .neg (.int 2)) (.int 144)) (.seq (.assignIndex (.var "loc8") (.unop .neg (.int 1)) (.int 233)) (.assignLocal "value" (.var "relaxed")))) .nop))) .nop) (.exprStmt (.call "patch_32r" [(.var "location"), (.var "value")])))))) }

def c_Python_jit_c_patch_x86_64_32rx_L509_spec : Prop :=
  ∀ (h : CHeap) (o_location : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "memcpy" [(evalUnOp .addr CVal.null), (evalBinOp .add a_value (CVal.int 4)), (CVal.opaque "sizeof_" [])] h; let s_2 := defaultCEnv "patch_32r" [(CVal.ptr o_location), a_value] s_1.2; (((evalBinOp .and (evalBinOp .ge (evalBinOp .sub (evalBinOp .sub CVal.null (CVal.int 4)) (CVal.ptr o_location)) (evalUnOp .neg (evalBinOp .shl (CVal.int 1) (CVal.int 31)))) (evalBinOp .lt (evalBinOp .add (evalBinOp .sub (evalBinOp .sub CVal.null (CVal.int 4)) (CVal.ptr o_location)) (CVal.int 1)) (evalBinOp .shl (CVal.int 1) (CVal.int 31))))).truthy = false → ((callCFuncHeap c_Python_jit_c_patch_x86_64_32rx_L509_fn [(CVal.ptr o_location), a_value] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_jit_c_patch_x86_64_32rx_L509_fn [(CVal.ptr o_location), a_value] h).exc = (s_2.2).exc)))

theorem c_Python_jit_c_patch_x86_64_32rx_L509_thm : c_Python_jit_c_patch_x86_64_32rx_L509_spec := by unfold c_Python_jit_c_patch_x86_64_32rx_L509_spec c_Python_jit_c_patch_x86_64_32rx_L509_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:455-496` (`setup_profile_callbacks`). -/
def c_Python_legacy_tracing_c_setup_profile_callbacks_L455_fn : CFunc :=
  { name := "setup_profile_callbacks"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 455
    lineEnd := 496
    params := ["_unused_arg"]
    body := (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_start"), (.int 0), (.int 0), (.int 1)]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_throw"), (.int 0), (.int 14), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_return"), (.int 3), (.int 2), (.int 3)]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_unwind"), (.int 3), (.int 13), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_call_or_return"), (.int 4), (.int 4), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_call_or_return"), (.int 6), (.int 16), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 6), (.var "sys_profile_call_or_return"), (.int 5), (.int 17), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_legacy_tracing_c_setup_profile_callbacks_L455_spec : Prop :=
  ∀ (h : CHeap) (a__unused_arg : CVal),
    (let s_1 := defaultCEnv "set_callbacks" [(CVal.int 6), CVal.null, (CVal.int 0), (CVal.int 0), (CVal.int 1)] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_setup_profile_callbacks_L455_fn [a__unused_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "set_callbacks" [(CVal.int 6), CVal.null, (CVal.int 0), (CVal.int 0), (CVal.int 1)] h; let s_2 := defaultCEnv "set_callbacks" [(CVal.int 6), CVal.null, (CVal.int 0), (CVal.int 14), (evalUnOp .neg (CVal.int 1))] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_setup_profile_callbacks_L455_fn [a__unused_arg] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_legacy_tracing_c_setup_profile_callbacks_L455_thm : c_Python_legacy_tracing_c_setup_profile_callbacks_L455_spec := by unfold c_Python_legacy_tracing_c_setup_profile_callbacks_L455_spec c_Python_legacy_tracing_c_setup_profile_callbacks_L455_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:553-590` (`_PyEval_SetProfileAllThreads`). -/
def c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_fn (fuel : Nat) : CFunc :=
  { name := "_PyEval_SetProfileAllThreads"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 553
    lineEnd := 590
    params := ["interp", "func", "arg"]
    body := (.seq (.callAssign "current_tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_tstate_valid" [(.var "current_tstate")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "current_tstate") "interp") (.var "interp"))])) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "current_tstate"), (.str "sys.setprofile"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyOnceFlag_CallOnce" [(.unop .addr (.field (.var "interp") "sys_profile_once_flag")), (.var "setup_profile_callbacks"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "old_profileobjs" (.int 0)) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex")), (.int 0)])) (.seq (.assignLocal "num_thread_states" (.int 0)) (.seq (.seq (.assignLocal "p" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "p") (.seq (.assignLocal "num_thread_states" (.binop .add (.var "num_thread_states") (.int 1))) (.assignLocal "p" (.field (.var "p") "next"))))) (.seq (.callAssign "old_profileobjs" "PyTuple_New" [(.var "num_thread_states")]) (.seq (.ifElse (.binop .eq (.var "old_profileobjs") (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.seq (.assignLocal "tstate" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "tstate") (.seq (.seq (.callAssign "old" "swap_profile_func_arg" [(.var "tstate"), (.var "func"), (.var "arg")]) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "old_profileobjs"), (.binop .sub (.var "num_thread_states") (.int 1)), (.var "old")]))) (.assignLocal "tstate" (.field (.var "tstate") "next"))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])) (.seq (.callAssign "ret" "set_monitoring_profile_events" [(.var "interp")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_profileobjs")])) (.ret (.var "ret"))))))))))))))))))) }

def c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_func : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "is_tstate_valid" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys.setprofile"), (CVal.int 0)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_fn (fuel + 2)) [(CVal.ptr o_interp), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "is_tstate_valid" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys.setprofile"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (s_3.2.fields o_interp "sys_profile_once_flag")), CVal.null, (CVal.int 0)] s_3.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_fn (fuel + 2)) [(CVal.ptr o_interp), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_thm : c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_spec := by unfold c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_spec c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:593-644` (`setup_trace_callbacks`). -/
def c_Python_legacy_tracing_c_setup_trace_callbacks_L593_fn : CFunc :=
  { name := "setup_trace_callbacks"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 593
    lineEnd := 644
    params := ["_unused_arg"]
    body := (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_start"), (.int 0), (.int 0), (.int 1)]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_throw"), (.int 0), (.int 14), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_return"), (.int 3), (.int 2), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_yield"), (.int 3), (.int 3), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_exception_func"), (.int 1), (.int 11), (.int 10)]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_line_func"), (.int 2), (.int 5), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_unwind"), (.int 3), (.int 13), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_jump_func"), (.int 2), (.int 7), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "set_callbacks" [(.int 7), (.var "sys_trace_instruction_func"), (.int 7), (.int 6), (.unop .neg (.int 1))]) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))) }

def c_Python_legacy_tracing_c_setup_trace_callbacks_L593_spec : Prop :=
  ∀ (h : CHeap) (a__unused_arg : CVal),
    (let s_1 := defaultCEnv "set_callbacks" [(CVal.int 7), CVal.null, (CVal.int 0), (CVal.int 0), (CVal.int 1)] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_setup_trace_callbacks_L593_fn [a__unused_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "set_callbacks" [(CVal.int 7), CVal.null, (CVal.int 0), (CVal.int 0), (CVal.int 1)] h; let s_2 := defaultCEnv "set_callbacks" [(CVal.int 7), CVal.null, (CVal.int 0), (CVal.int 14), (evalUnOp .neg (CVal.int 1))] s_1.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_legacy_tracing_c_setup_trace_callbacks_L593_fn [a__unused_arg] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_legacy_tracing_c_setup_trace_callbacks_L593_thm : c_Python_legacy_tracing_c_setup_trace_callbacks_L593_spec := by unfold c_Python_legacy_tracing_c_setup_trace_callbacks_L593_spec c_Python_legacy_tracing_c_setup_trace_callbacks_L593_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:690-723` (`_PyEval_SetTrace`). -/
def c_Python_legacy_tracing_c__PyEval_SetTrace_L690_fn : CFunc :=
  { name := "_PyEval_SetTrace"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 690
    lineEnd := 723
    params := ["tstate", "func", "arg"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_tstate_valid" [(.var "tstate")])])) (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.callAssign "current_tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "current_tstate"), (.str "sys.settrace"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.ifElse (.binop .lt (.call "_PyOnceFlag_CallOnce" [(.unop .addr (.field (.var "interp") "sys_trace_once_flag")), (.var "setup_trace_callbacks"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "err" (.int 0)) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.callAssign "old_traceobj" "swap_trace_func_arg" [(.var "tstate"), (.var "func"), (.var "arg")]) (.seq (.callAssign "err" "set_monitoring_trace_events" [(.var "interp")]) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) .nop .nop) (.seq (.ifElse (.field (.var "interp") "sys_tracing_threads") (.callAssign "err" "maybe_set_opcode_trace" [(.var "tstate")]) .nop) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_traceobj")])) (.ret (.var "err")))))))))))))))) }

def c_Python_legacy_tracing_c__PyEval_SetTrace_L690_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_func : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "is_tstate_valid" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PySys_Audit" [s_3.1, (CVal.str "sys.settrace"), (CVal.int 0)] s_3.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c__PyEval_SetTrace_L690_fn [(CVal.ptr o_tstate), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "is_tstate_valid" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PySys_Audit" [s_3.1, (CVal.str "sys.settrace"), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (fieldVal s_4.2 (s_4.2.fields o_tstate "interp") "sys_trace_once_flag")), CVal.null, (CVal.int 0)] s_4.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_legacy_tracing_c__PyEval_SetTrace_L690_fn [(CVal.ptr o_tstate), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_legacy_tracing_c__PyEval_SetTrace_L690_thm : c_Python_legacy_tracing_c__PyEval_SetTrace_L690_spec := by unfold c_Python_legacy_tracing_c__PyEval_SetTrace_L690_spec c_Python_legacy_tracing_c__PyEval_SetTrace_L690_fn; c_wp_loop

/-- Mirror of `Python/legacy_tracing.c:726-774` (`_PyEval_SetTraceAllThreads`). -/
def c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_fn (fuel : Nat) : CFunc :=
  { name := "_PyEval_SetTraceAllThreads"
    pyFile := "Python/legacy_tracing.c"
    lineStart := 726
    lineEnd := 774
    params := ["interp", "func", "arg"]
    body := (.seq (.callAssign "current_tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_tstate_valid" [(.var "current_tstate")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "current_tstate") "interp") (.var "interp"))])) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "current_tstate"), (.str "sys.settrace"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyOnceFlag_CallOnce" [(.unop .addr (.field (.var "interp") "sys_trace_once_flag")), (.var "setup_trace_callbacks"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "old_trace_objs" (.int 0)) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex")), (.int 0)])) (.seq (.assignLocal "num_thread_states" (.int 0)) (.seq (.seq (.assignLocal "p" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "p") (.seq (.assignLocal "num_thread_states" (.binop .add (.var "num_thread_states") (.int 1))) (.assignLocal "p" (.field (.var "p") "next"))))) (.seq (.callAssign "old_trace_objs" "PyTuple_New" [(.var "num_thread_states")]) (.seq (.ifElse (.binop .eq (.var "old_trace_objs") (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.seq (.assignLocal "tstate" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "tstate") (.seq (.seq (.callAssign "old" "swap_trace_func_arg" [(.var "tstate"), (.var "func"), (.var "arg")]) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "old_trace_objs"), (.binop .sub (.var "num_thread_states") (.int 1)), (.var "old")]))) (.assignLocal "tstate" (.field (.var "tstate") "next"))))) (.seq (.ifElse (.field (.var "interp") "sys_tracing_threads") (.seq (.assignLocal "tstate" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "tstate") (.seq (.seq (.callAssign "err" "maybe_set_opcode_trace" [(.var "tstate")]) (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_trace_objs")])) (.ret (.unop .neg (.int 1)))))) .nop)) (.assignLocal "tstate" (.field (.var "tstate") "next"))))) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.unop .addr (.var "_PyRuntime")) "interpreters") "mutex"))])) (.seq (.callAssign "err" "set_monitoring_trace_events" [(.var "interp")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old_trace_objs")])) (.ret (.var "err")))))))))))))))))))) }

def c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_func : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "is_tstate_valid" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys.settrace"), (CVal.int 0)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_fn (fuel + 2)) [(CVal.ptr o_interp), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "is_tstate_valid" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys.settrace"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyOnceFlag_CallOnce" [(evalUnOp .addr (s_3.2.fields o_interp "sys_trace_once_flag")), CVal.null, (CVal.int 0)] s_3.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_fn (fuel + 2)) [(CVal.ptr o_interp), a_func, a_arg] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_thm : c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_spec := by unfold c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_spec c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_fn; c_wp_loop

/-- Mirror of `Python/lock.c:356-387` (`_PyOnceFlag_CallOnceSlow`). -/
def c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_fn (fuel : Nat) : CFunc :=
  { name := "_PyOnceFlag_CallOnceSlow"
    pyFile := "Python/lock.c"
    lineStart := 356
    lineEnd := 387
    params := ["flag", "fn", "arg"]
    body := (.seq (.callAssign "v" "_Py_atomic_load_uint8" [(.unop .addr (.field (.var "flag") "v"))]) (.seq .nop (.whileLoop fuel (.bool true) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.ifElse (.unop .not (.call "_Py_atomic_compare_exchange_uint8" [(.unop .addr (.field (.var "flag") "v")), (.unop .addr (.var "v")), (.int 1)])) .nop .nop) (.seq (.callAssign "res" "fn" [(.var "arg")]) (.ret (.call "unlock_once" [(.var "flag"), (.var "res")])))) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 4)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.var "v") (.int 1))])) (.seq (.ifElse (.unop .not (.binop .band (.var "v") (.int 2))) (.seq (.assignLocal "new_value" (.binop .bor (.var "v") (.int 2))) (.seq (.ifElse (.unop .not (.call "_Py_atomic_compare_exchange_uint8" [(.unop .addr (.field (.var "flag") "v")), (.unop .addr (.var "v")), (.var "new_value")])) .nop .nop) (.assignLocal "v" (.var "new_value")))) .nop) (.seq (.exprStmt (.call "_PyParkingLot_Park" [(.unop .addr (.field (.var "flag") "v")), (.unop .addr (.var "v")), (.opaque "sizeof_" []), (.unop .neg (.int 1)), (.int 0), (.int 1)])) (.callAssign "v" "_Py_atomic_load_uint8" [(.unop .addr (.field (.var "flag") "v"))]))))))))) }

def c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_flag : Nat) (a_fn : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_flag "v"))] h; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 4))).truthy = true → (callCFuncRet (c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_fn (fuel + 2)) [(CVal.ptr o_flag), a_fn, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_flag "v"))] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uint8" [(evalUnOp .addr (s_1.2.fields o_flag "v")), (evalUnOp .addr s_1.1), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "fn" [a_arg] s_2.2; let s_4 := defaultCEnv "unlock_once" [(CVal.ptr o_flag), s_3.1] s_3.2; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_fn (fuel + 2)) [(CVal.ptr o_flag), a_fn, a_arg] h = s_4.1)))

theorem c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_thm : c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_spec := by unfold c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_spec c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_fn; c_wp_loop

/-- Mirror of `Python/marshal.c:138-170` (`w_reserve`). -/
def c_Python_marshal_c_w_reserve_L138_fn : CFunc :=
  { name := "w_reserve"
    pyFile := "Python/marshal.c"
    lineStart := 138
    lineEnd := 170
    params := ["p", "needed"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "p") "ptr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "p") "fp") (.int 0)) (.seq (.exprStmt (.call "w_flush" [(.var "p")])) (.ret (.binop .le (.var "needed") (.binop .sub (.field (.var "p") "end") (.field (.var "p") "ptr"))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "pos" (.binop .sub (.field (.var "p") "ptr") (.field (.var "p") "buf"))) (.seq (.callAssign "size" "PyBytes_GET_SIZE" [(.field (.var "p") "str")]) (.seq (.ifElse (.binop .gt (.var "size") (.binop .mul (.binop .mul (.int 16) (.int 1024)) (.int 1024))) (.assignLocal "delta" (.binop .shr (.var "size") (.int 3))) (.assignLocal "delta" (.binop .add (.var "size") (.int 1024)))) (.seq (.assignLocal "delta" (.ite (.binop .gt (.var "delta") (.var "needed")) (.var "delta") (.var "needed"))) (.seq (.ifElse (.binop .gt (.var "delta") (.binop .sub (.int 9223372036854775807) (.var "size"))) (.seq (.assignField (.var "p") "error" (.int 3)) (.ret (.int 0))) .nop) (.seq (.assignLocal "size" (.binop .add (.var "size") (.var "delta"))) (.ifElse (.binop .ne (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "p") "str")), (.var "size")]) (.int 0)) (.seq (.assignField (.var "p") "end" (.int 0)) (.ret (.int 0))) (.seq (.assignField (.var "p") "buf" (.call "PyBytes_AS_STRING" [(.field (.var "p") "str")])) (.seq (.assignField (.var "p") "ptr" (.binop .add (.field (.var "p") "buf") (.var "pos"))) (.seq (.assignField (.var "p") "end" (.binop .add (.field (.var "p") "buf") (.var "size"))) (.ret (.int 1))))))))))))))) }

def c_Python_marshal_c_w_reserve_L138_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_needed : CVal),
    (((evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_w_reserve_L138_fn [(CVal.ptr o_p), a_needed] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "w_flush" [(CVal.ptr o_p)] h; (((evalBinOp .eq (h.fields o_p "ptr") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_p "fp") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_w_reserve_L138_fn [(CVal.ptr o_p), a_needed] h = (evalBinOp .le a_needed (evalBinOp .sub (s_1.2.fields o_p "end") (s_1.2.fields o_p "ptr"))))))

theorem c_Python_marshal_c_w_reserve_L138_thm : c_Python_marshal_c_w_reserve_L138_spec := by unfold c_Python_marshal_c_w_reserve_L138_spec c_Python_marshal_c_w_reserve_L138_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-instrumentation-c-de-instrument-per-instruction-L729"
    pyFile := "Python/instrumentation.c"
    pyFns := ["de_instrument_per_instruction"]
    statement := "de_instrument_per_instruction satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:729-752"
    status := .proven
    prop := ``c_Python_instrumentation_c_de_instrument_per_instruction_L729_spec
    thm := some ``c_Python_instrumentation_c_de_instrument_per_instruction_L729_thm },
  { id := "c-wp-Python-instrumentation-c-instrument-L755"
    pyFile := "Python/instrumentation.c"
    pyFns := ["instrument"]
    statement := "instrument satisfies exact postconditions on 1 branch path(s)"
    source := "Python/instrumentation.c:755-781"
    status := .proven
    prop := ``c_Python_instrumentation_c_instrument_L755_spec
    thm := some ``c_Python_instrumentation_c_instrument_L755_thm },
  { id := "c-wp-Python-instrumentation-c-instrument-per-instruction-L797"
    pyFile := "Python/instrumentation.c"
    pyFns := ["instrument_per_instruction"]
    statement := "instrument_per_instruction satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:797-823"
    status := .proven
    prop := ``c_Python_instrumentation_c_instrument_per_instruction_L797_spec
    thm := some ``c_Python_instrumentation_c_instrument_per_instruction_L797_thm },
  { id := "c-wp-Python-instrumentation-c-remove-tools-L826"
    pyFile := "Python/instrumentation.c"
    pyFns := ["remove_tools"]
    statement := "remove_tools satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/instrumentation.c:826-849"
    status := .proven
    prop := ``c_Python_instrumentation_c_remove_tools_L826_spec
    thm := some ``c_Python_instrumentation_c_remove_tools_L826_thm },
  { id := "c-wp-Python-instrumentation-c-remove-line-tools-L862"
    pyFile := "Python/instrumentation.c"
    pyFns := ["remove_line_tools"]
    statement := "remove_line_tools satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:862-892"
    status := .proven
    prop := ``c_Python_instrumentation_c_remove_line_tools_L862_spec
    thm := some ``c_Python_instrumentation_c_remove_line_tools_L862_thm },
  { id := "c-wp-Python-instrumentation-c-add-per-instruction-tools-L934"
    pyFile := "Python/instrumentation.c"
    pyFns := ["add_per_instruction_tools"]
    statement := "add_per_instruction_tools satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/instrumentation.c:934-948"
    status := .proven
    prop := ``c_Python_instrumentation_c_add_per_instruction_tools_L934_spec
    thm := some ``c_Python_instrumentation_c_add_per_instruction_tools_L934_thm },
  { id := "c-wp-Python-instrumentation-c-Py-call-instrumentation-instruction-L1444"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_call_instrumentation_instruction"]
    statement := "_Py_call_instrumentation_instruction satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/instrumentation.c:1444-1494"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_spec
    thm := some ``c_Python_instrumentation_c__Py_call_instrumentation_instruction_L1444_thm },
  { id := "c-wp-Python-instrumentation-c-initialize-tools-L1497"
    pyFile := "Python/instrumentation.c"
    pyFns := ["initialize_tools"]
    statement := "initialize_tools satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/instrumentation.c:1497-1550"
    status := .proven
    prop := ``c_Python_instrumentation_c_initialize_tools_L1497_spec
    thm := some ``c_Python_instrumentation_c_initialize_tools_L1497_thm },
  { id := "c-wp-Python-instrumentation-c-update-instrumentation-data-L1715"
    pyFile := "Python/instrumentation.c"
    pyFns := ["update_instrumentation_data"]
    statement := "update_instrumentation_data satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/instrumentation.c:1715-1817"
    status := .proven
    prop := ``c_Python_instrumentation_c_update_instrumentation_data_L1715_spec
    thm := some ``c_Python_instrumentation_c_update_instrumentation_data_L1715_thm },
  { id := "c-wp-Python-instrumentation-c-force-instrument-lock-held-L1820"
    pyFile := "Python/instrumentation.c"
    pyFns := ["force_instrument_lock_held"]
    statement := "force_instrument_lock_held satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/instrumentation.c:1820-1948"
    status := .proven
    prop := ``c_Python_instrumentation_c_force_instrument_lock_held_L1820_spec
    thm := some ``c_Python_instrumentation_c_force_instrument_lock_held_L1820_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-SetLocalEvents-L2077"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_SetLocalEvents"]
    statement := "_PyMonitoring_SetLocalEvents satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:2077-2106"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_SetLocalEvents_L2077_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-register-callback-impl-L2304"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_register_callback_impl"]
    statement := "monitoring_register_callback_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:2304-2331"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_spec
    thm := some ``c_Python_instrumentation_c_monitoring_register_callback_impl_L2304_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-set-events-impl-L2363"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_set_events_impl"]
    statement := "monitoring_set_events_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:2363-2390"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_set_events_impl_L2363_spec
    thm := some ``c_Python_instrumentation_c_monitoring_set_events_impl_L2363_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-get-local-events-impl-L2402"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_get_local_events_impl"]
    statement := "monitoring_get_local_events_impl satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Python/instrumentation.c:2402-2426"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_spec
    thm := some ``c_Python_instrumentation_c_monitoring_get_local_events_impl_L2402_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-set-local-events-impl-L2439"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_set_local_events_impl"]
    statement := "monitoring_set_local_events_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/instrumentation.c:2439-2475"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_spec
    thm := some ``c_Python_instrumentation_c_monitoring_set_local_events_impl_L2439_thm },
  { id := "c-wp-Python-instrumentation-c-Py-CreateMonitoringObject-L2579"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_CreateMonitoringObject"]
    statement := "_Py_CreateMonitoringObject satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/instrumentation.c:2579-2631"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_spec
    thm := some ``c_Python_instrumentation_c__Py_CreateMonitoringObject_L2579_thm },
  { id := "c-wp-Python-instrumentation-c-capi-call-instrumentation-L2635"
    pyFile := "Python/instrumentation.c"
    pyFns := ["capi_call_instrumentation"]
    statement := "capi_call_instrumentation satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instrumentation.c:2635-2691"
    status := .proven
    prop := ``c_Python_instrumentation_c_capi_call_instrumentation_L2635_spec
    thm := some ``c_Python_instrumentation_c_capi_call_instrumentation_L2635_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-RegisterCallback-L3068"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_RegisterCallback"]
    statement := "_PyMonitoring_RegisterCallback satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:3068-3112"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_RegisterCallback_L3068_thm },
  { id := "c-wp-Python-interpconfig-c-PyInterpreterConfig-AsDict-L55"
    pyFile := "Python/interpconfig.c"
    pyFns := ["_PyInterpreterConfig_AsDict"]
    statement := "_PyInterpreterConfig_AsDict satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/interpconfig.c:55-102"
    status := .proven
    prop := ``c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_spec
    thm := some ``c_Python_interpconfig_c__PyInterpreterConfig_AsDict_L55_thm },
  { id := "c-wp-Python-interpconfig-c-interp-config-from-dict-L148"
    pyFile := "Python/interpconfig.c"
    pyFns := ["interp_config_from_dict"]
    statement := "interp_config_from_dict satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/interpconfig.c:148-226"
    status := .proven
    prop := ``c_Python_interpconfig_c_interp_config_from_dict_L148_spec
    thm := some ``c_Python_interpconfig_c_interp_config_from_dict_L148_thm },
  { id := "c-wp-Python-intrinsics-c-import-all-from-L38"
    pyFile := "Python/intrinsics.c"
    pyFns := ["import_all_from"]
    statement := "import_all_from satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/intrinsics.c:38-119"
    status := .proven
    prop := ``c_Python_intrinsics_c_import_all_from_L38_spec
    thm := some ``c_Python_intrinsics_c_import_all_from_L38_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-33rx-L459"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_33rx"]
    statement := "patch_aarch64_33rx satisfies exact postconditions on 2 branch path(s)"
    source := "Python/jit.c:459-505"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_33rx_L459_spec
    thm := some ``c_Python_jit_c_patch_aarch64_33rx_L459_thm },
  { id := "c-wp-Python-jit-c-patch-x86-64-32rx-L509"
    pyFile := "Python/jit.c"
    pyFns := ["patch_x86_64_32rx"]
    statement := "patch_x86_64_32rx satisfies exact postconditions on 1 branch path(s)"
    source := "Python/jit.c:509-539"
    status := .proven
    prop := ``c_Python_jit_c_patch_x86_64_32rx_L509_spec
    thm := some ``c_Python_jit_c_patch_x86_64_32rx_L509_thm },
  { id := "c-wp-Python-legacy-tracing-c-setup-profile-callbacks-L455"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["setup_profile_callbacks"]
    statement := "setup_profile_callbacks satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/legacy_tracing.c:455-496"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_setup_profile_callbacks_L455_spec
    thm := some ``c_Python_legacy_tracing_c_setup_profile_callbacks_L455_thm },
  { id := "c-wp-Python-legacy-tracing-c-PyEval-SetProfileAllThreads-L553"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["_PyEval_SetProfileAllThreads"]
    statement := "_PyEval_SetProfileAllThreads satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/legacy_tracing.c:553-590"
    status := .proven
    prop := ``c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_spec
    thm := some ``c_Python_legacy_tracing_c__PyEval_SetProfileAllThreads_L553_thm },
  { id := "c-wp-Python-legacy-tracing-c-setup-trace-callbacks-L593"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["setup_trace_callbacks"]
    statement := "setup_trace_callbacks satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/legacy_tracing.c:593-644"
    status := .proven
    prop := ``c_Python_legacy_tracing_c_setup_trace_callbacks_L593_spec
    thm := some ``c_Python_legacy_tracing_c_setup_trace_callbacks_L593_thm },
  { id := "c-wp-Python-legacy-tracing-c-PyEval-SetTrace-L690"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["_PyEval_SetTrace"]
    statement := "_PyEval_SetTrace satisfies exact postconditions on 2 branch path(s)"
    source := "Python/legacy_tracing.c:690-723"
    status := .proven
    prop := ``c_Python_legacy_tracing_c__PyEval_SetTrace_L690_spec
    thm := some ``c_Python_legacy_tracing_c__PyEval_SetTrace_L690_thm },
  { id := "c-wp-Python-legacy-tracing-c-PyEval-SetTraceAllThreads-L726"
    pyFile := "Python/legacy_tracing.c"
    pyFns := ["_PyEval_SetTraceAllThreads"]
    statement := "_PyEval_SetTraceAllThreads satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/legacy_tracing.c:726-774"
    status := .proven
    prop := ``c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_spec
    thm := some ``c_Python_legacy_tracing_c__PyEval_SetTraceAllThreads_L726_thm },
  { id := "c-wp-Python-lock-c-PyOnceFlag-CallOnceSlow-L356"
    pyFile := "Python/lock.c"
    pyFns := ["_PyOnceFlag_CallOnceSlow"]
    statement := "_PyOnceFlag_CallOnceSlow satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/lock.c:356-387"
    status := .proven
    prop := ``c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_spec
    thm := some ``c_Python_lock_c__PyOnceFlag_CallOnceSlow_L356_thm },
  { id := "c-wp-Python-marshal-c-w-reserve-L138"
    pyFile := "Python/marshal.c"
    pyFns := ["w_reserve"]
    statement := "w_reserve satisfies exact postconditions on 2 branch path(s)"
    source := "Python/marshal.c:138-170"
    status := .proven
    prop := ``c_Python_marshal_c_w_reserve_L138_spec
    thm := some ``c_Python_marshal_c_w_reserve_L138_thm }
]

end PyLean.CWP.CWave29ap
