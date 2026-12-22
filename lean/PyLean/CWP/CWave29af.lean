import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29af

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/assemble.c:106-127` (`assemble_emit_exception_table_item`). -/
def c_Python_assemble_c_assemble_emit_exception_table_item_L106_fn : CFunc :=
  { name := "assemble_emit_exception_table_item"
    pyFile := "Python/assemble.c"
    lineStart := 106
    lineEnd := 127
    params := ["a", "value", "msb"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .bor (.var "msb") (.int 128)) (.int 128))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "value") (.int 0)) (.binop .lt (.var "value") (.binop .shl (.int 1) (.int 30))))])) (.seq (.ifElse (.binop .ge (.var "value") (.binop .shl (.int 1) (.int 24))) (.seq (.exprStmt (.call "write_except_byte" [(.var "a"), (.binop .bor (.binop .bor (.binop .shr (.var "value") (.int 24)) (.int 64)) (.var "msb"))])) (.assignLocal "msb" (.int 0))) .nop) (.seq (.ifElse (.binop .ge (.var "value") (.binop .shl (.int 1) (.int 18))) (.seq (.exprStmt (.call "write_except_byte" [(.var "a"), (.binop .bor (.binop .bor (.binop .band (.binop .shr (.var "value") (.int 18)) (.int 63)) (.int 64)) (.var "msb"))])) (.assignLocal "msb" (.int 0))) .nop) (.seq (.ifElse (.binop .ge (.var "value") (.binop .shl (.int 1) (.int 12))) (.seq (.exprStmt (.call "write_except_byte" [(.var "a"), (.binop .bor (.binop .bor (.binop .band (.binop .shr (.var "value") (.int 12)) (.int 63)) (.int 64)) (.var "msb"))])) (.assignLocal "msb" (.int 0))) .nop) (.seq (.ifElse (.binop .ge (.var "value") (.binop .shl (.int 1) (.int 6))) (.seq (.exprStmt (.call "write_except_byte" [(.var "a"), (.binop .bor (.binop .bor (.binop .band (.binop .shr (.var "value") (.int 6)) (.int 63)) (.int 64)) (.var "msb"))])) (.assignLocal "msb" (.int 0))) .nop) (.exprStmt (.call "write_except_byte" [(.var "a"), (.binop .bor (.binop .band (.var "value") (.int 63)) (.var "msb"))])))))))) }

def c_Python_assemble_c_assemble_emit_exception_table_item_L106_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_value : CVal) (a_msb : CVal),
    (let s_1 := defaultCEnv "write_except_byte" [a_a, (evalBinOp .bor (evalBinOp .bor (evalBinOp .shr a_value (CVal.int 24)) (CVal.int 64)) a_msb)] h; let s_2 := defaultCEnv "write_except_byte" [a_a, (evalBinOp .bor (evalBinOp .bor (evalBinOp .band (evalBinOp .shr a_value (CVal.int 18)) (CVal.int 63)) (CVal.int 64)) (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "write_except_byte" [a_a, (evalBinOp .bor (evalBinOp .band a_value (CVal.int 63)) (CVal.int 0))] s_2.2; (((evalBinOp .ge a_value (evalBinOp .shl (CVal.int 1) (CVal.int 24)))).truthy = true → ((evalBinOp .ge a_value (evalBinOp .shl (CVal.int 1) (CVal.int 18)))).truthy = true → ((evalBinOp .ge a_value (evalBinOp .shl (CVal.int 1) (CVal.int 12)))).truthy = false → ((evalBinOp .ge a_value (evalBinOp .shl (CVal.int 1) (CVal.int 6)))).truthy = false → ((callCFuncHeap c_Python_assemble_c_assemble_emit_exception_table_item_L106_fn [a_a, a_value, a_msb] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_assemble_c_assemble_emit_exception_table_item_L106_fn [a_a, a_value, a_msb] h).exc = (s_3.2).exc)))

theorem c_Python_assemble_c_assemble_emit_exception_table_item_L106_thm : c_Python_assemble_c_assemble_emit_exception_table_item_L106_spec := by unfold c_Python_assemble_c_assemble_emit_exception_table_item_L106_spec c_Python_assemble_c_assemble_emit_exception_table_item_L106_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:158-188` (`assemble_exception_table`). -/
def c_Python_assemble_c_assemble_exception_table_L158_fn (fuel : Nat) : CFunc :=
  { name := "assemble_exception_table"
    pyFile := "Python/assemble.c"
    lineStart := 158
    lineEnd := 188
    params := ["a", "instrs"]
    body := (.seq (.assignLocal "ioffset" (.int 0)) (.seq (.assignField (.var "handler") "h_label" (.unop .neg (.int 1))) (.seq (.assignField (.var "handler") "h_startdepth" (.unop .neg (.int 1))) (.seq (.assignField (.var "handler") "h_preserve_lasti" (.unop .neg (.int 1))) (.seq (.assignLocal "start" (.unop .neg (.int 1))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.ifElse (.binop .ne (.field (.field (.var "instr") "i_except_handler_info") "h_label") (.field (.var "handler") "h_label")) (.seq (.ifElse (.binop .ge (.field (.var "handler") "h_label") (.int 0)) (.seq (.assignLocal "handler_offset" (.field (.index (.field (.var "instrs") "s_instrs") (.field (.var "handler") "h_label")) "i_offset")) (.ifElse (.binop .lt (.call "assemble_emit_exception_table_entry" [(.var "a"), (.var "start"), (.var "ioffset"), (.var "handler_offset"), (.unop .addr (.var "handler"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.assignLocal "start" (.var "ioffset")) (.assignLocal "handler" (.field (.var "instr") "i_except_handler_info")))) .nop) (.assignLocal "ioffset" (.binop .add (.var "ioffset") (.call "instr_size" [(.var "instr")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ge (.field (.var "handler") "h_label") (.int 0)) (.seq (.assignLocal "handler_offset" (.field (.index (.field (.var "instrs") "s_instrs") (.field (.var "handler") "h_label")) "i_offset")) (.ifElse (.binop .lt (.call "assemble_emit_exception_table_entry" [(.var "a"), (.var "start"), (.var "ioffset"), (.var "handler_offset"), (.unop .addr (.var "handler"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ret (.int 0))))))))) }

def c_Python_assemble_c_assemble_exception_table_L158_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_a : CVal) (o_instrs : Nat),
    (((evalBinOp .lt (CVal.int 0) ((setFieldVal (setFieldVal (setFieldVal h CVal.null "h_label" (evalUnOp .neg (CVal.int 1))) CVal.null "h_startdepth" (evalUnOp .neg (CVal.int 1))) CVal.null "h_preserve_lasti" (evalUnOp .neg (CVal.int 1))).fields o_instrs "s_used"))).truthy = false → ((evalBinOp .ge (fieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "h_label" (evalUnOp .neg (CVal.int 1))) CVal.null "h_startdepth" (evalUnOp .neg (CVal.int 1))) CVal.null "h_preserve_lasti" (evalUnOp .neg (CVal.int 1))) CVal.null "h_label") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_assemble_c_assemble_exception_table_L158_fn (fuel + 2)) [a_a, (CVal.ptr o_instrs)] h = (CVal.int 0)))

theorem c_Python_assemble_c_assemble_exception_table_L158_thm : c_Python_assemble_c_assemble_exception_table_L158_spec := by unfold c_Python_assemble_c_assemble_exception_table_L158_spec c_Python_assemble_c_assemble_exception_table_L158_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:286-321` (`write_location_info_entry`). -/
def c_Python_assemble_c_write_location_info_entry_L286_fn : CFunc :=
  { name := "write_location_info_entry"
    pyFile := "Python/assemble.c"
    lineStart := 286
    lineEnd := 321
    params := ["a", "loc", "isize"]
    body := (.seq (.callAssign "len" "__cwp_PyBytes_GET_SIZE" [(.field (.var "a") "a_linetable")]) (.seq (.ifElse (.binop .ge (.binop .add (.field (.var "a") "a_location_off") (.int 25)) (.var "len")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "len") (.int 25))])) (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "a") "a_linetable")), (.binop .mul (.var "len") (.int 2))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "loc") "lineno") (.field (.var "NO_LOCATION") "lineno")) (.seq (.exprStmt (.call "write_location_info_none" [(.var "a"), (.var "isize")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "line_delta" (.binop .sub (.field (.var "loc") "lineno") (.field (.var "a") "a_lineno"))) (.seq (.assignLocal "column" (.field (.var "loc") "col_offset")) (.seq (.assignLocal "end_column" (.field (.var "loc") "end_col_offset")) (.seq (.ifElse (.binop .or (.binop .lt (.var "column") (.int 0)) (.binop .lt (.var "end_column") (.int 0))) (.ifElse (.binop .or (.binop .eq (.field (.var "loc") "end_lineno") (.field (.var "loc") "lineno")) (.binop .lt (.field (.var "loc") "end_lineno") (.int 0))) (.seq (.exprStmt (.call "write_location_info_no_column" [(.var "a"), (.var "isize"), (.var "line_delta")])) (.seq (.assignField (.var "a") "a_lineno" (.field (.var "loc") "lineno")) (.ret (.int 0)))) .nop) (.ifElse (.binop .eq (.field (.var "loc") "end_lineno") (.field (.var "loc") "lineno")) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .eq (.var "line_delta") (.int 0)) (.binop .lt (.var "column") (.int 80))) (.binop .lt (.binop .sub (.var "end_column") (.var "column")) (.int 16))) (.binop .ge (.var "end_column") (.var "column"))) (.seq (.exprStmt (.call "write_location_info_short_form" [(.var "a"), (.var "isize"), (.var "column"), (.var "end_column")])) (.ret (.int 0))) .nop) (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ge (.var "line_delta") (.int 0)) (.binop .lt (.var "line_delta") (.int 3))) (.binop .lt (.var "column") (.int 128))) (.binop .lt (.var "end_column") (.int 128))) (.seq (.exprStmt (.call "write_location_info_oneline_form" [(.var "a"), (.var "isize"), (.var "line_delta"), (.var "column"), (.var "end_column")])) (.seq (.assignField (.var "a") "a_lineno" (.field (.var "loc") "lineno")) (.ret (.int 0)))) .nop)) .nop)) (.seq (.exprStmt (.call "write_location_info_long_form" [(.var "a"), (.var "loc"), (.var "isize")])) (.seq (.assignField (.var "a") "a_lineno" (.field (.var "loc") "lineno")) (.ret (.int 0))))))))))) }

def c_Python_assemble_c_write_location_info_entry_L286_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_loc : Nat) (a_isize : CVal),
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_linetable")] h; let s_2 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_1.2.fields o_a "a_linetable")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_location_off") (CVal.int 25)) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c_write_location_info_entry_L286_fn [(CVal.ptr o_a), (CVal.ptr o_loc), a_isize] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_linetable")] h; let s_2 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_1.2.fields o_a "a_linetable")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_location_off") (CVal.int 25)) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_loc "lineno") (fieldVal s_2.2 CVal.null "lineno"))).truthy = true → (callCFuncRet c_Python_assemble_c_write_location_info_entry_L286_fn [(CVal.ptr o_a), (CVal.ptr o_loc), a_isize] h = (CVal.int 0))))

theorem c_Python_assemble_c_write_location_info_entry_L286_thm : c_Python_assemble_c_write_location_info_entry_L286_spec := by unfold c_Python_assemble_c_write_location_info_entry_L286_spec c_Python_assemble_c_write_location_info_entry_L286_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:433-456` (`assemble_emit`). -/
def c_Python_assemble_c_assemble_emit_L433_fn (fuel : Nat) : CFunc :=
  { name := "assemble_emit"
    pyFile := "Python/assemble.c"
    lineStart := 433
    lineEnd := 456
    params := ["a", "instrs", "first_lineno", "const_cache"]
    body := (.seq (.ifElse (.binop .lt (.call "assemble_init" [(.var "a"), (.var "first_lineno")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.ifElse (.binop .lt (.call "assemble_emit_instr" [(.var "a"), (.var "instr")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .lt (.call "assemble_location_info" [(.var "a"), (.var "instrs"), (.field (.var "a") "a_lineno")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "assemble_exception_table" [(.var "a"), (.var "instrs")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "a") "a_except_table")), (.field (.var "a") "a_except_table_off")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyCompile_ConstCacheMergeOne" [(.var "const_cache"), (.unop .addr (.field (.var "a") "a_except_table"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "a") "a_linetable")), (.field (.var "a") "a_location_off")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyCompile_ConstCacheMergeOne" [(.var "const_cache"), (.unop .addr (.field (.var "a") "a_linetable"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "a") "a_bytecode")), (.binop .mul (.field (.var "a") "a_offset") (.opaque "sizeof__Py_CODEUNIT" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyCompile_ConstCacheMergeOne" [(.var "const_cache"), (.unop .addr (.field (.var "a") "a_bytecode"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))) }

def c_Python_assemble_c_assemble_emit_L433_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (o_instrs : Nat) (a_first_lineno : CVal) (a_const_cache : CVal),
    (let s_1 := defaultCEnv "assemble_init" [(CVal.ptr o_a), a_first_lineno] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_assemble_c_assemble_emit_L433_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_instrs), a_first_lineno, a_const_cache] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "assemble_init" [(CVal.ptr o_a), a_first_lineno] h; let s_2 := defaultCEnv "assemble_location_info" [(CVal.ptr o_a), (CVal.ptr o_instrs), (s_1.2.fields o_a "a_lineno")] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_instrs "s_used"))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_assemble_c_assemble_emit_L433_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_instrs), a_first_lineno, a_const_cache] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_assemble_c_assemble_emit_L433_thm : c_Python_assemble_c_assemble_emit_L433_spec := by unfold c_Python_assemble_c_assemble_emit_L433_spec c_Python_assemble_c_assemble_emit_L433_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:676-747` (`resolve_jump_offsets`). -/
def c_Python_assemble_c_resolve_jump_offsets_L676_fn (fuel : Nat) : CFunc :=
  { name := "resolve_jump_offsets"
    pyFile := "Python/assemble.c"
    lineStart := 676
    lineEnd := 747
    params := ["instrs"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.ifElse (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.assignField (.var "instr") "i_target" (.field (.var "instr") "i_oparg")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.seq (.assignLocal "totsize" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.assignField (.var "instr") "i_offset" (.var "totsize")) (.seq (.callAssign "isize" "instr_size" [(.var "instr")]) (.assignLocal "totsize" (.binop .add (.var "totsize") (.var "isize")))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "extended_arg_recompile" (.int 0)) (.seq (.assignLocal "offset" (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.callAssign "isize" "instr_size" [(.var "instr")]) (.seq (.assignLocal "offset" (.binop .add (.var "offset") (.var "isize"))) (.ifElse (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.seq (.assignLocal "target" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.field (.var "instr") "i_target")))) (.seq (.assignField (.var "instr") "i_oparg" (.field (.var "target") "i_offset")) (.seq (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 66)) (.assignField (.var "instr") "i_oparg" (.binop .sub (.binop .sub (.var "offset") (.field (.var "instr") "i_oparg")) (.int 6))) (.ifElse (.binop .lt (.field (.var "instr") "i_oparg") (.var "offset")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 74)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 75)))])) (.assignField (.var "instr") "i_oparg" (.binop .sub (.var "offset") (.field (.var "instr") "i_oparg")))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 74)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 75))))])) (.assignField (.var "instr") "i_oparg" (.binop .sub (.field (.var "instr") "i_oparg") (.var "offset")))))) (.ifElse (.binop .ne (.call "instr_size" [(.var "instr")]) (.var "isize")) (.assignLocal "extended_arg_recompile" (.int 1)) .nop)))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))) (.whileLoop fuel (.var "extended_arg_recompile") (.seq (.assignLocal "totsize" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.assignField (.var "instr") "i_offset" (.var "totsize")) (.seq (.callAssign "isize" "instr_size" [(.var "instr")]) (.assignLocal "totsize" (.binop .add (.var "totsize") (.var "isize")))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "extended_arg_recompile" (.int 0)) (.seq (.assignLocal "offset" (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.callAssign "isize" "instr_size" [(.var "instr")]) (.seq (.assignLocal "offset" (.binop .add (.var "offset") (.var "isize"))) (.ifElse (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.seq (.assignLocal "target" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.field (.var "instr") "i_target")))) (.seq (.assignField (.var "instr") "i_oparg" (.field (.var "target") "i_offset")) (.seq (.ifElse (.binop .eq (.field (.var "instr") "i_opcode") (.int 66)) (.assignField (.var "instr") "i_oparg" (.binop .sub (.binop .sub (.var "offset") (.field (.var "instr") "i_oparg")) (.int 6))) (.ifElse (.binop .lt (.field (.var "instr") "i_oparg") (.var "offset")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 74)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 75)))])) (.assignField (.var "instr") "i_oparg" (.binop .sub (.var "offset") (.field (.var "instr") "i_oparg")))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 74)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 75))))])) (.assignField (.var "instr") "i_oparg" (.binop .sub (.field (.var "instr") "i_oparg") (.var "offset")))))) (.ifElse (.binop .ne (.call "instr_size" [(.var "instr")]) (.var "isize")) (.assignLocal "extended_arg_recompile" (.int 1)) .nop)))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))))) (.ret (.int 0)))) }

def c_Python_assemble_c_resolve_jump_offsets_L676_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_instrs : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_instrs "s_used"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_instrs "s_used"))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_instrs "s_used"))).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet (c_Python_assemble_c_resolve_jump_offsets_L676_fn (fuel + 2)) [(CVal.ptr o_instrs)] h = (CVal.int 0)))

theorem c_Python_assemble_c_resolve_jump_offsets_L676_thm : c_Python_assemble_c_resolve_jump_offsets_L676_spec := by unfold c_Python_assemble_c_resolve_jump_offsets_L676_spec c_Python_assemble_c_resolve_jump_offsets_L676_fn; c_wp_loop

/-- Mirror of `Python/ast.c:157-207` (`validate_constant`). -/
def c_Python_ast_c_validate_constant_L157_fn (fuel : Nat) : CFunc :=
  { name := "validate_constant"
    pyFile := "Python/ast.c"
    lineStart := 157
    lineEnd := 207
    params := ["value"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.ifElse (.binop .or (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.var "value") (.unop .addr (.var "_Py_EllipsisObject")))) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyLong_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyFloat_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyComplex_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyBool_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyUnicode_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyBytes_Type"))])) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyTuple_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.seq (.ifElse (.call "Py_EnterRecursiveCall" [(.str " during compilation")]) (.ret (.int 0)) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.int 1) (.seq (.callAssign "item" "PyIter_Next" [(.var "it")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) .nop) (.seq (.ifElse (.unop .not (.call "validate_constant" [(.var "item")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.exprStmt (.call "Py_LeaveRecursiveCall" [])) (.ret (.int 1)))))))) .nop) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "got an invalid type in Constant: %s"), (.call "_PyType_Name" [(.call "__cwp_Py_TYPE" [(.var "value")])])])) .nop) (.ret (.int 0))))))) }

def c_Python_ast_c_validate_constant_L157_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_value : Nat),
    (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet (c_Python_ast_c_validate_constant_L157_fn (fuel + 2)) [(CVal.ptr o_value)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_6.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) s_4.1) s_5.1) s_6.1) s_7.1)).truthy = true → (callCFuncRet (c_Python_ast_c_validate_constant_L157_fn (fuel + 2)) [(CVal.ptr o_value)] h = (CVal.int 1))))

theorem c_Python_ast_c_validate_constant_L157_thm : c_Python_ast_c_validate_constant_L157_spec := by unfold c_Python_ast_c_validate_constant_L157_spec c_Python_ast_c_validate_constant_L157_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:171-211` (`parse_literal`). -/
def c_Python_ast_preprocess_c_parse_literal_L171_fn (fuel : Nat) : CFunc :=
  { name := "parse_literal"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 171
    lineEnd := 211
    params := ["fmt", "ppos", "arena"]
    body := (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "fmt")]) (.seq (.assignLocal "kind" (.field (.field (.var "fmt") "state") "kind")) (.seq (.callAssign "size" "__cwp_PyUnicode_GET_LENGTH" [(.var "fmt")]) (.seq (.assignLocal "has_percents" (.int 0)) (.seq (.assignLocal "start" (.unop .deref (.var "ppos"))) (.seq (.whileLoop fuel (.binop .lt (.var "pos") (.var "size")) (.ifElse (.binop .ne (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "pos")]) (.int 37)) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))) (.ifElse (.binop .and (.binop .lt (.binop .add (.var "pos") (.int 1)) (.var "size")) (.binop .eq (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.binop .add (.var "pos") (.int 1))]) (.int 37))) (.seq (.assignLocal "has_percents" (.int 1)) (.assignLocal "pos" (.binop .add (.var "pos") (.int 2)))) .nop))) (.seq (.exprStmt (.var "pos")) (.seq (.ifElse (.binop .eq (.var "pos") (.var "start")) (.ret (.int 0)) .nop) (.seq (.callAssign "str" "PyUnicode_Substring" [(.var "fmt"), (.var "start"), (.var "pos")]) (.seq (.ifElse (.binop .and (.var "str") (.var "has_percents")) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "str")), (.call "PyUnicode_Replace" [(.var "str"), (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_dbl_percent" [])), (.ite (.binop .lt (.int 37) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 37))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 37) (.int 128))))), (.unop .neg (.int 1))])])) .nop) (.seq (.ifElse (.unop .not (.var "str")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyArena_AddPyObject" [(.var "arena"), (.var "str")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "str")])) (.ret (.int 0))) .nop) (.ret (.call "_PyAST_Constant" [(.var "str"), (.int 0), (.unop .neg (.int 1)), (.unop .neg (.int 1)), (.unop .neg (.int 1)), (.unop .neg (.int 1)), (.var "arena")])))))))))))))) }

def c_Python_ast_preprocess_c_parse_literal_L171_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_fmt : Nat) (a_ppos : CVal) (a_arena : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_fmt)] h; (((evalBinOp .lt CVal.null (s_1.2.fields o_fmt "__size__"))).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .deref a_ppos))).truthy = true → (callCFuncRet (c_Python_ast_preprocess_c_parse_literal_L171_fn (fuel + 2)) [(CVal.ptr o_fmt), a_ppos, a_arena] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_fmt)] h; let s_2 := defaultCEnv "PyUnicode_Substring" [(CVal.ptr o_fmt), (evalUnOp .deref a_ppos), CVal.null] s_1.2; (((evalBinOp .lt CVal.null (s_1.2.fields o_fmt "__size__"))).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .deref a_ppos))).truthy = false → ((evalBinOp .and s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_ast_preprocess_c_parse_literal_L171_fn (fuel + 2)) [(CVal.ptr o_fmt), a_ppos, a_arena] h = (CVal.int 0))))

theorem c_Python_ast_preprocess_c_parse_literal_L171_thm : c_Python_ast_preprocess_c_parse_literal_L171_spec := by unfold c_Python_ast_preprocess_c_parse_literal_L171_spec c_Python_ast_preprocess_c_parse_literal_L171_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:216-228` (`simple_format_arg_parse`). -/
def c_Python_ast_preprocess_c_simple_format_arg_parse_L216_fn (fuel : Nat) : CFunc :=
  { name := "simple_format_arg_parse"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 216
    lineEnd := 228
    params := ["fmt", "ppos", "spec", "flags", "width", "prec"]
    body := (.seq (.seq (.assignLocal "pos" (.unop .deref (.var "ppos"))) (.callAssign "len" "__cwp_PyUnicode_GET_LENGTH" [(.var "fmt")])) (.seq (.exprStmt (.int 0)) (.seq (.whileLoop fuel (.int 1) (.seq (.seq (.ifElse (.binop .ge (.var "pos") (.var "len")) (.ret (.int 0)) .nop) (.seq (.callAssign "ch" "PyUnicode_READ_CHAR" [(.var "fmt"), (.var "pos")]) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))) (.switch (.var "ch") [(45, .nop), (43, .nop), (32, .nop), (35, .nop), (48, .nop)] .nop))) (.seq (.ifElse (.binop .and (.binop .le (.int 48) (.var "ch")) (.binop .le (.var "ch") (.int 57))) (.seq (.exprStmt (.int 0)) (.seq (.assignLocal "digits" (.int 0)) (.whileLoop fuel (.binop .and (.binop .le (.int 48) (.var "ch")) (.binop .le (.var "ch") (.int 57))) (.seq (.exprStmt (.binop .add (.binop .mul (.unop .deref (.var "width")) (.int 10)) (.binop .sub (.var "ch") (.int 48)))) (.seq (.seq (.ifElse (.binop .ge (.var "pos") (.var "len")) (.ret (.int 0)) .nop) (.seq (.callAssign "ch" "PyUnicode_READ_CHAR" [(.var "fmt"), (.var "pos")]) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))) (.ifElse (.binop .ge (.binop .add (.var "digits") (.int 1)) (.int 3)) (.ret (.int 0)) .nop)))))) .nop) (.seq (.ifElse (.binop .eq (.var "ch") (.int 46)) (.seq (.seq (.ifElse (.binop .ge (.var "pos") (.var "len")) (.ret (.int 0)) .nop) (.seq (.callAssign "ch" "PyUnicode_READ_CHAR" [(.var "fmt"), (.var "pos")]) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))) (.seq (.exprStmt (.int 0)) (.ifElse (.binop .and (.binop .le (.int 48) (.var "ch")) (.binop .le (.var "ch") (.int 57))) (.seq (.assignLocal "digits" (.int 0)) (.whileLoop fuel (.binop .and (.binop .le (.int 48) (.var "ch")) (.binop .le (.var "ch") (.int 57))) (.seq (.exprStmt (.binop .add (.binop .mul (.unop .deref (.var "prec")) (.int 10)) (.binop .sub (.var "ch") (.int 48)))) (.seq (.seq (.ifElse (.binop .ge (.var "pos") (.var "len")) (.ret (.int 0)) .nop) (.seq (.callAssign "ch" "PyUnicode_READ_CHAR" [(.var "fmt"), (.var "pos")]) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))) (.ifElse (.binop .ge (.binop .add (.var "digits") (.int 1)) (.int 3)) (.ret (.int 0)) .nop))))) .nop))) .nop) (.seq (.exprStmt (.var "ch")) (.seq (.exprStmt (.var "pos")) (.ret (.int 1))))))))) }

def c_Python_ast_preprocess_c_simple_format_arg_parse_L216_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fmt : CVal) (a_ppos : CVal) (a_spec : CVal) (a_flags : CVal) (a_width : CVal) (a_prec : CVal),
    (let s_1 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [a_fmt] h; (((CVal.int 1)).truthy = true → ((evalBinOp .ge (evalUnOp .deref a_ppos) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_preprocess_c_simple_format_arg_parse_L216_fn (fuel + 2)) [a_fmt, a_ppos, a_spec, a_flags, a_width, a_prec] h = (CVal.int 0))))

theorem c_Python_ast_preprocess_c_simple_format_arg_parse_L216_thm : c_Python_ast_preprocess_c_simple_format_arg_parse_L216_spec := by unfold c_Python_ast_preprocess_c_simple_format_arg_parse_L216_spec c_Python_ast_preprocess_c_simple_format_arg_parse_L216_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:162-194` (`append_ast_binop`). -/
def c_Python_ast_unparse_c_append_ast_binop_L162_fn : CFunc :=
  { name := "append_ast_binop"
    pyFile := "Python/ast_unparse.c"
    lineStart := 162
    lineEnd := 194
    params := ["writer", "e", "level"]
    body := (.seq (.assignLocal "rassoc" (.int 0)) (.seq (.switch (.field (.field (.field (.var "e") "v") "BinOp") "op") [(1, (.seq (.assignLocal "op" (.str " + ")) (.assignLocal "pr" (.int 10)))), (2, (.seq (.assignLocal "op" (.str " - ")) (.assignLocal "pr" (.int 10)))), (3, (.seq (.assignLocal "op" (.str " * ")) (.assignLocal "pr" (.int 11)))), (4, (.seq (.assignLocal "op" (.str " @ ")) (.assignLocal "pr" (.int 11)))), (5, (.seq (.assignLocal "op" (.str " / ")) (.assignLocal "pr" (.int 11)))), (6, (.seq (.assignLocal "op" (.str " % ")) (.assignLocal "pr" (.int 11)))), (8, (.seq (.assignLocal "op" (.str " << ")) (.assignLocal "pr" (.int 9)))), (9, (.seq (.assignLocal "op" (.str " >> ")) (.assignLocal "pr" (.int 9)))), (10, (.seq (.assignLocal "op" (.str " | ")) (.assignLocal "pr" (.int 6)))), (11, (.seq (.assignLocal "op" (.str " ^ ")) (.assignLocal "pr" (.int 7)))), (12, (.seq (.assignLocal "op" (.str " & ")) (.assignLocal "pr" (.int 8)))), (13, (.seq (.assignLocal "op" (.str " // ")) (.assignLocal "pr" (.int 11)))), (7, (.seq (.assignLocal "op" (.str " ** ")) (.seq (.assignLocal "pr" (.int 13)) (.assignLocal "rassoc" (.int 1)))))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unknown binary operator")])) (.ret (.unop .neg (.int 1))))) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.var "pr")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "BinOp") "left"), (.binop .add (.var "pr") (.var "rassoc"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "op")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "BinOp") "right"), (.binop .add (.var "pr") (.unop .not (.var "rassoc")))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.var "pr")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_ast_unparse_c_append_ast_binop_L162_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; ((fieldVal h (fieldVal h (h.fields o_e "v") "BinOp") "op") = CVal.int 1 → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 10)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_binop_L162_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "BinOp") "left"), (evalBinOp .add (CVal.int 10) (CVal.int 0))] s_1.2; ((fieldVal h (fieldVal h (h.fields o_e "v") "BinOp") "op") = CVal.int 1 → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 10)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_binop_L162_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_binop_L162_thm : c_Python_ast_unparse_c_append_ast_binop_L162_spec := by unfold c_Python_ast_unparse_c_append_ast_binop_L162_spec c_Python_ast_unparse_c_append_ast_binop_L162_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:197-218` (`append_ast_unaryop`). -/
def c_Python_ast_unparse_c_append_ast_unaryop_L197_fn : CFunc :=
  { name := "append_ast_unaryop"
    pyFile := "Python/ast_unparse.c"
    lineStart := 197
    lineEnd := 218
    params := ["writer", "e", "level"]
    body := (.seq (.switch (.field (.field (.field (.var "e") "v") "UnaryOp") "op") [(1, (.seq (.assignLocal "op" (.str "~")) (.assignLocal "pr" (.int 12)))), (2, (.seq (.assignLocal "op" (.str "not ")) (.assignLocal "pr" (.int 4)))), (3, (.seq (.assignLocal "op" (.str "+")) (.assignLocal "pr" (.int 12)))), (4, (.seq (.assignLocal "op" (.str "-")) (.assignLocal "pr" (.int 12))))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unknown unary operator")])) (.ret (.unop .neg (.int 1))))) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.var "pr")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "op")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "UnaryOp") "operand"), (.var "pr")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.var "pr")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Python_ast_unparse_c_append_ast_unaryop_L197_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; ((fieldVal h (fieldVal h (h.fields o_e "v") "UnaryOp") "op") = CVal.int 2 → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 4)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_unaryop_L197_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; ((fieldVal h (fieldVal h (h.fields o_e "v") "UnaryOp") "op") = CVal.int 1 → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 12)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_unaryop_L197_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_unaryop_L197_thm : c_Python_ast_unparse_c_append_ast_unaryop_L197_spec := by unfold c_Python_ast_unparse_c_append_ast_unaryop_L197_spec c_Python_ast_unparse_c_append_ast_unaryop_L197_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:300-311` (`append_ast_lambda`). -/
def c_Python_ast_unparse_c_append_ast_lambda_L300_fn : CFunc :=
  { name := "append_ast_lambda"
    pyFile := "Python/ast_unparse.c"
    lineStart := 300
    lineEnd := 311
    params := ["writer", "e", "level"]
    body := (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 1)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "n_positional" (.binop .add (.ite (.binop .eq (.field (.field (.field (.field (.var "e") "v") "Lambda") "args") "args") (.int 0)) (.int 0) (.field (.field (.field (.field (.field (.var "e") "v") "Lambda") "args") "args") "size")) (.ite (.binop .eq (.field (.field (.field (.field (.var "e") "v") "Lambda") "args") "posonlyargs") (.int 0)) (.int 0) (.field (.field (.field (.field (.field (.var "e") "v") "Lambda") "args") "posonlyargs") "size")))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.ite (.var "n_positional") (.str "lambda ") (.str "lambda"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_args" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Lambda") "args")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ": ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Lambda") "body"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 1)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_ast_unparse_c_append_ast_lambda_L300_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 1)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_lambda_L300_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_lambda_L300_thm : c_Python_ast_unparse_c_append_ast_lambda_L300_spec := by unfold c_Python_ast_unparse_c_append_ast_lambda_L300_spec c_Python_ast_unparse_c_append_ast_lambda_L300_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:314-324` (`append_ast_ifexp`). -/
def c_Python_ast_unparse_c_append_ast_ifexp_L314_fn : CFunc :=
  { name := "append_ast_ifexp"
    pyFile := "Python/ast_unparse.c"
    lineStart := 314
    lineEnd := 324
    params := ["writer", "e", "level"]
    body := (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 1)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "IfExp") "body"), (.binop .add (.int 1) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str " if ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "IfExp") "test"), (.binop .add (.int 1) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str " else ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "IfExp") "orelse"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 1)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_ast_unparse_c_append_ast_ifexp_L314_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 1)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_ifexp_L314_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "IfExp") "body"), (evalBinOp .add (CVal.int 1) (CVal.int 1))] s_1.2; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 1)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_ifexp_L314_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_ifexp_L314_thm : c_Python_ast_unparse_c_append_ast_ifexp_L314_spec := by unfold c_Python_ast_unparse_c_append_ast_ifexp_L314_spec c_Python_ast_unparse_c_append_ast_ifexp_L314_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:406-421` (`append_ast_comprehension`). -/
def c_Python_ast_unparse_c_append_ast_comprehension_L406_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_comprehension"
    pyFile := "Python/ast_unparse.c"
    lineStart := 406
    lineEnd := 421
    params := ["writer", "gen"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.ite (.field (.var "gen") "is_async") (.str " async for ") (.str " for "))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.var "gen") "target"), (.int 0)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str " in ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.var "gen") "iter"), (.binop .add (.int 1) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "if_count" (.ite (.binop .eq (.field (.var "gen") "ifs") (.int 0)) (.int 0) (.field (.field (.var "gen") "ifs") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "if_count")) (.seq (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str " if ")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.var "gen") "ifs") "typed_elements") (.var "i")), (.binop .add (.int 1) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))))))) }

def c_Python_ast_unparse_c_append_ast_comprehension_L406_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_gen : Nat),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (if ((h.fields o_gen "is_async")).truthy then ((CVal.str " async for "), h) else ((CVal.str " for "), h)).1] (if ((h.fields o_gen "is_async")).truthy then ((CVal.str " async for "), h) else ((CVal.str " for "), h)).2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_comprehension_L406_fn (fuel + 2)) [a_writer, (CVal.ptr o_gen)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (if ((h.fields o_gen "is_async")).truthy then ((CVal.str " async for "), h) else ((CVal.str " for "), h)).1] (if ((h.fields o_gen "is_async")).truthy then ((CVal.str " async for "), h) else ((CVal.str " for "), h)).2; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (s_1.2.fields o_gen "target"), (CVal.int 0)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_comprehension_L406_fn (fuel + 2)) [a_writer, (CVal.ptr o_gen)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_comprehension_L406_thm : c_Python_ast_unparse_c_append_ast_comprehension_L406_spec := by unfold c_Python_ast_unparse_c_append_ast_comprehension_L406_spec c_Python_ast_unparse_c_append_ast_comprehension_L406_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:464-478` (`append_ast_dictcomp`). -/
def c_Python_ast_unparse_c_append_ast_dictcomp_L464_fn : CFunc :=
  { name := "append_ast_dictcomp"
    pyFile := "Python/ast_unparse.c"
    lineStart := 464
    lineEnd := 478
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 123)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.var "e") "v") "DictComp") "value") (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "DictComp") "key"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ": ")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "DictComp") "value"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "**")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "DictComp") "key"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_comprehensions" [(.var "writer"), (.field (.field (.field (.var "e") "v") "DictComp") "generators")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 125)]))))) }

def c_Python_ast_unparse_c_append_ast_dictcomp_L464_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_dictcomp_L464_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "DictComp") "key"), (CVal.int 1)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "DictComp") "value")).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_dictcomp_L464_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_dictcomp_L464_thm : c_Python_ast_unparse_c_append_ast_dictcomp_L464_spec := by unfold c_Python_ast_unparse_c_append_ast_dictcomp_L464_spec c_Python_ast_unparse_c_append_ast_dictcomp_L464_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:481-542` (`append_ast_compare`). -/
def c_Python_ast_unparse_c_append_ast_compare_L481_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_compare"
    pyFile := "Python/ast_unparse.c"
    lineStart := 481
    lineEnd := 542
    params := ["writer", "e", "level"]
    body := (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 5)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "comparators" (.field (.field (.field (.var "e") "v") "Compare") "comparators")) (.seq (.assignLocal "ops" (.field (.field (.field (.var "e") "v") "Compare") "ops")) (.seq (.assignLocal "comparator_count" (.ite (.binop .eq (.var "comparators") (.int 0)) (.int 0) (.field (.var "comparators") "size"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "comparator_count") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "comparator_count") (.ite (.binop .eq (.var "ops") (.int 0)) (.int 0) (.field (.var "ops") "size")))])) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Compare") "left"), (.binop .add (.int 5) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "comparator_count")) (.seq (.seq (.switch (.index (.field (.var "ops") "typed_elements") (.var "i")) [(1, (.assignLocal "op" (.str " == "))), (2, (.assignLocal "op" (.str " != "))), (3, (.assignLocal "op" (.str " < "))), (4, (.assignLocal "op" (.str " <= "))), (5, (.assignLocal "op" (.str " > "))), (6, (.assignLocal "op" (.str " >= "))), (7, (.assignLocal "op" (.str " is "))), (8, (.assignLocal "op" (.str " is not "))), (9, (.assignLocal "op" (.str " in "))), (10, (.assignLocal "op" (.str " not in ")))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unexpected comparison kind")])) (.ret (.unop .neg (.int 1))))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "op")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.var "comparators") "typed_elements") (.var "i")), (.binop .add (.int 5) (.int 1))])) (.ret (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 5)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))) }

def c_Python_ast_unparse_c_append_ast_compare_L481_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 5)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_compare_L481_fn (fuel + 2)) [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_compare_L481_thm : c_Python_ast_unparse_c_append_ast_compare_L481_spec := by unfold c_Python_ast_unparse_c_append_ast_compare_L481_spec c_Python_ast_unparse_c_append_ast_compare_L481_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:563-595` (`append_ast_call`). -/
def c_Python_ast_unparse_c_append_ast_call_L563_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_call"
    pyFile := "Python/ast_unparse.c"
    lineStart := 563
    lineEnd := 595
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Call") "func"), (.int 15)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "arg_count" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "Call") "args") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "Call") "args") "size"))) (.seq (.assignLocal "kw_count" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "Call") "keywords") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "Call") "keywords") "size"))) (.seq (.ifElse (.binop .and (.binop .eq (.var "arg_count") (.int 1)) (.binop .eq (.var "kw_count") (.int 0))) (.seq (.assignLocal "expr" (.index (.field (.field (.field (.field (.var "e") "v") "Call") "args") "typed_elements") (.int 0))) (.ifElse (.binop .eq (.field (.var "expr") "kind") (.int 12)) (.ret (.call "append_ast_genexp" [(.var "writer"), (.var "expr")])) .nop)) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 40)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "first" (.int 1)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "arg_count")) (.seq (.seq (.seq (.ifElse (.binop .and (.unop .not (.var "first")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "first" (.int 0))) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "Call") "args") "typed_elements") (.var "i")), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "kw_count")) (.seq (.seq (.seq (.ifElse (.binop .and (.unop .not (.var "first")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "first" (.int 0))) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_keyword" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "Call") "keywords") "typed_elements") (.var "i"))])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "append_char" [(.var "writer"), (.int 41)])))))))))) }

def c_Python_ast_unparse_c_append_ast_call_L563_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Call") "func"), (CVal.int 15)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_call_L563_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_call_L563_thm : c_Python_ast_unparse_c_append_ast_call_L563_spec := by unfold c_Python_ast_unparse_c_append_ast_call_L563_spec c_Python_ast_unparse_c_append_ast_call_L563_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:821-839` (`append_ast_constant`). -/
def c_Python_ast_unparse_c_append_ast_constant_L821_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_constant"
    pyFile := "Python/ast_unparse.c"
    lineStart := 821
    lineEnd := 839
    params := ["writer", "constant"]
    body := (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "constant"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "elem_count" "__cwp_PyTuple_GET_SIZE" [(.var "constant")]) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 40)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "elem_count")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "append_ast_constant" [(.var "writer"), (.call "__cwp_PyTuple_GET_ITEM" [(.var "constant"), (.var "i")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.binop .eq (.var "elem_count") (.int 1)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ",")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_char" [(.var "writer"), (.int 41)])))))) .nop) (.ret (.call "append_repr" [(.var "writer"), (.var "constant")]))) }

def c_Python_ast_unparse_c_append_ast_constant_L821_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_constant : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_constant), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "append_repr" [a_writer, (CVal.ptr o_constant)] s_1.2; ((s_1.1).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_constant_L821_fn (fuel + 2)) [a_writer, (CVal.ptr o_constant)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_constant), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 40)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_constant_L821_fn (fuel + 2)) [a_writer, (CVal.ptr o_constant)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_constant_L821_thm : c_Python_ast_unparse_c_append_ast_constant_L821_spec := by unfold c_Python_ast_unparse_c_append_ast_constant_L821_spec c_Python_ast_unparse_c_append_ast_constant_L821_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:862-879` (`append_ast_slice`). -/
def c_Python_ast_unparse_c_append_ast_slice_L862_fn : CFunc :=
  { name := "append_ast_slice"
    pyFile := "Python/ast_unparse.c"
    lineStart := 862
    lineEnd := 879
    params := ["writer", "e"]
    body := (.seq (.ifElse (.field (.field (.field (.var "e") "v") "Slice") "lower") (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Slice") "lower"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 58)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.var "e") "v") "Slice") "upper") (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Slice") "upper"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.ifElse (.field (.field (.field (.var "e") "v") "Slice") "step") (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 58)])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Slice") "step"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ret (.int 0)))))) }

def c_Python_ast_unparse_c_append_ast_slice_L862_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Slice") "lower"), (CVal.int 1)] h; (((fieldVal h (fieldVal h (h.fields o_e "v") "Slice") "lower")).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_slice_L862_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal h (fieldVal h (h.fields o_e "v") "Slice") "lower"), (CVal.int 1)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 58)] s_1.2; (((fieldVal h (fieldVal h (h.fields o_e "v") "Slice") "lower")).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_ast_slice_L862_fn [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_slice_L862_thm : c_Python_ast_unparse_c_append_ast_slice_L862_spec := by unfold c_Python_ast_unparse_c_append_ast_slice_L862_spec c_Python_ast_unparse_c_append_ast_slice_L862_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:929-937` (`append_named_expr`). -/
def c_Python_ast_unparse_c_append_named_expr_L929_fn : CFunc :=
  { name := "append_named_expr"
    pyFile := "Python/ast_unparse.c"
    lineStart := 929
    lineEnd := 937
    params := ["writer", "e", "level"]
    body := (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "NamedExpr") "target"), (.int 15)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str " := ")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "NamedExpr") "value"), (.int 15)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Python_ast_unparse_c_append_named_expr_L929_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 0)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_named_expr_L929_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_ast_expr" [a_writer, (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "NamedExpr") "target"), (CVal.int 15)] s_1.2; (((evalBinOp .and (evalBinOp .gt a_level (CVal.int 0)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_named_expr_L929_fn [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_named_expr_L929_thm : c_Python_ast_unparse_c_append_named_expr_L929_spec := by unfold c_Python_ast_unparse_c_append_named_expr_L929_spec c_Python_ast_unparse_c_append_named_expr_L929_fn; c_wp_loop

/-- Mirror of `Python/ast_unparse.c:940-1014` (`append_ast_expr`). -/
def c_Python_ast_unparse_c_append_ast_expr_L940_fn : CFunc :=
  { name := "append_ast_expr"
    pyFile := "Python/ast_unparse.c"
    lineStart := 940
    lineEnd := 1014
    params := ["writer", "e", "level"]
    body := (.seq (.switch (.field (.var "e") "kind") [(1, (.ret (.call "append_ast_boolop" [(.var "writer"), (.var "e"), (.var "level")]))), (3, (.ret (.call "append_ast_binop" [(.var "writer"), (.var "e"), (.var "level")]))), (4, (.ret (.call "append_ast_unaryop" [(.var "writer"), (.var "e"), (.var "level")]))), (5, (.ret (.call "append_ast_lambda" [(.var "writer"), (.var "e"), (.var "level")]))), (6, (.ret (.call "append_ast_ifexp" [(.var "writer"), (.var "e"), (.var "level")]))), (7, (.ret (.call "append_ast_dict" [(.var "writer"), (.var "e")]))), (8, (.ret (.call "append_ast_set" [(.var "writer"), (.var "e")]))), (12, (.ret (.call "append_ast_genexp" [(.var "writer"), (.var "e")]))), (9, (.ret (.call "append_ast_listcomp" [(.var "writer"), (.var "e")]))), (10, (.ret (.call "append_ast_setcomp" [(.var "writer"), (.var "e")]))), (11, (.ret (.call "append_ast_dictcomp" [(.var "writer"), (.var "e")]))), (14, (.ret (.call "append_ast_yield" [(.var "writer"), (.var "e")]))), (15, (.ret (.call "append_ast_yield_from" [(.var "writer"), (.var "e")]))), (13, (.ret (.call "append_ast_await" [(.var "writer"), (.var "e"), (.var "level")]))), (16, (.ret (.call "append_ast_compare" [(.var "writer"), (.var "e"), (.var "level")]))), (17, (.ret (.call "append_ast_call" [(.var "writer"), (.var "e")]))), (22, (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "e") "v") "Constant") "value") (.unop .addr (.var "_Py_EllipsisObject"))) (.ret (.call "append_charp" [(.var "writer"), (.str "...")])) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.field (.field (.var "e") "v") "Constant") "kind") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Constant") "kind")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "append_ast_constant" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Constant") "value")]))))), (20, (.ret (.call "append_joinedstr" [(.var "writer"), (.var "e"), (.int 0)]))), (21, (.ret (.call "append_templatestr" [(.var "writer"), (.var "e")]))), (18, (.ret (.call "append_formattedvalue" [(.var "writer"), (.var "e")]))), (19, (.ret (.call "append_interpolation" [(.var "writer"), (.var "e")]))), (23, (.ret (.call "append_ast_attribute" [(.var "writer"), (.var "e")]))), (24, (.ret (.call "append_ast_subscript" [(.var "writer"), (.var "e")]))), (25, (.ret (.call "append_ast_starred" [(.var "writer"), (.var "e")]))), (29, (.ret (.call "append_ast_slice" [(.var "writer"), (.var "e")]))), (26, (.ret (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.field (.field (.field (.var "e") "v") "Name") "id")]))), (27, (.ret (.call "append_ast_list" [(.var "writer"), (.var "e")]))), (28, (.ret (.call "append_ast_tuple" [(.var "writer"), (.var "e"), (.var "level")]))), (2, (.ret (.call "append_named_expr" [(.var "writer"), (.var "e"), (.var "level")])))] .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unknown expression kind")])) (.ret (.unop .neg (.int 1))))) }

def c_Python_ast_unparse_c_append_ast_expr_L940_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_ast_boolop" [a_writer, (CVal.ptr o_e), a_level] h; ((h.fields o_e "kind") = CVal.int 1 → (callCFuncRet c_Python_ast_unparse_c_append_ast_expr_L940_fn [a_writer, (CVal.ptr o_e), a_level] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "append_ast_binop" [a_writer, (CVal.ptr o_e), a_level] h; ((h.fields o_e "kind") = CVal.int 3 → (callCFuncRet c_Python_ast_unparse_c_append_ast_expr_L940_fn [a_writer, (CVal.ptr o_e), a_level] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "append_ast_unaryop" [a_writer, (CVal.ptr o_e), a_level] h; ((h.fields o_e "kind") = CVal.int 4 → (callCFuncRet c_Python_ast_unparse_c_append_ast_expr_L940_fn [a_writer, (CVal.ptr o_e), a_level] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "append_ast_lambda" [a_writer, (CVal.ptr o_e), a_level] h; ((h.fields o_e "kind") = CVal.int 5 → (callCFuncRet c_Python_ast_unparse_c_append_ast_expr_L940_fn [a_writer, (CVal.ptr o_e), a_level] h = s_1.1)))

theorem c_Python_ast_unparse_c_append_ast_expr_L940_thm : c_Python_ast_unparse_c_append_ast_expr_L940_spec := by unfold c_Python_ast_unparse_c_append_ast_expr_L940_spec c_Python_ast_unparse_c_append_ast_expr_L940_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:29-98` (`update_bases`). -/
def c_Python_bltinmodule_c_update_bases_L29_fn (fuel : Nat) : CFunc :=
  { name := "update_bases"
    pyFile := "Python/bltinmodule.c"
    lineStart := 29
    lineEnd := 98
    params := ["bases", "args", "nargs"]
    body := (.seq (.assignLocal "new_bases" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "bases")]), (.binop .shl (.int 1) (.int 26))])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.seq (.assignLocal "base" (.index (.var "args") (.var "i"))) (.seq (.ifElse (.call "PyType_Check" [(.var "base")]) (.ifElse (.var "new_bases") (.ifElse (.binop .lt (.call "PyList_Append" [(.var "new_bases"), (.var "base")]) (.int 0)) .nop .nop) .nop) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "base"), (.unop .addr (.opaque "_Py_ID:__mro_entries__" [])), (.unop .addr (.var "meth"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.var "meth")) (.ifElse (.var "new_bases") (.ifElse (.binop .lt (.call "PyList_Append" [(.var "new_bases"), (.var "base")]) (.int 0)) .nop .nop) .nop) .nop) (.seq (.callAssign "new_base" "PyObject_CallOneArg" [(.var "meth"), (.var "bases")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "meth")])) (.seq (.ifElse (.unop .not (.var "new_base")) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "new_base")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__mro_entries__ must return a tuple")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_base")]))) .nop) (.seq (.ifElse (.unop .not (.var "new_bases")) (.seq (.ifElse (.unop .not (.call "PyList_New" [(.var "i")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_base")])) .nop) (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "i")) (.seq (.seq (.assignLocal "base" (.index (.var "args") (.var "j"))) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "new_bases"), (.var "j"), (.call "__cwp_Py_NewRef" [(.var "base")])]))) (.assignLocal "j" (.binop .add (.var "j") (.int 1))))))) .nop) (.seq (.callAssign "j" "__cwp_PyList_GET_SIZE" [(.var "new_bases")]) (.seq (.ifElse (.binop .lt (.call "PyList_SetSlice" [(.var "new_bases"), (.var "j"), (.var "j"), (.var "new_base")]) (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_base")])) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_base")]))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.unop .not (.var "new_bases")) (.ret (.var "bases")) .nop) (.seq (.callAssign "result" "PyList_AsTuple" [(.var "new_bases")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_bases")])) (.seq (.ret (.var "result")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "new_bases")])) (.ret (.int 0)))))))))) }

def c_Python_bltinmodule_c_update_bases_L29_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_bases : Nat) (o_args : Nat) (a_nargs : CVal),
    (((evalBinOp .lt (CVal.int 0) a_nargs)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_update_bases_L29_fn (fuel + 2)) [(CVal.ptr o_bases), (CVal.ptr o_args), a_nargs] h = (CVal.ptr o_bases)))

theorem c_Python_bltinmodule_c_update_bases_L29_thm : c_Python_bltinmodule_c_update_bases_L29_spec := by unfold c_Python_bltinmodule_c_update_bases_L29_spec c_Python_bltinmodule_c_update_bases_L29_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:102-247` (`builtin___build_class__`). -/
def c_Python_bltinmodule_c_builtin___build_class___L102_fn : CFunc :=
  { name := "builtin___build_class__"
    pyFile := "Python/bltinmodule.c"
    lineStart := 102
    lineEnd := 247
    params := ["self", "args", "nargs", "kwnames"]
    body := (.seq (.seq (.assignLocal "cls" (.int 0)) (.seq (.assignLocal "cell" (.int 0)) (.seq (.assignLocal "ns" (.int 0)) (.seq (.assignLocal "meta" (.int 0)) (.assignLocal "orig_bases" (.int 0)))))) (.seq (.seq (.assignLocal "mkw" (.int 0)) (.assignLocal "bases" (.int 0))) (.seq (.assignLocal "isclass" (.int 0)) (.seq (.ifElse (.binop .lt (.var "nargs") (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__build_class__: not enough arguments")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "func" (.index (.var "args") (.int 0))) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__build_class__: func must be a function")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "name" (.index (.var "args") (.int 1))) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__build_class__: name is not a string")])) (.ret (.int 0))) .nop) (.seq (.callAssign "orig_bases" "PyTuple_FromArray" [(.binop .add (.var "args") (.int 2)), (.binop .sub (.var "nargs") (.int 2))]) (.seq (.ifElse (.binop .eq (.var "orig_bases") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "bases" "update_bases" [(.var "orig_bases"), (.binop .add (.var "args") (.int 2)), (.binop .sub (.var "nargs") (.int 2))]) (.seq (.ifElse (.binop .eq (.var "bases") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "orig_bases")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "kwnames") (.int 0)) (.seq (.assignLocal "meta" (.int 0)) (.assignLocal "mkw" (.int 0))) (.seq (.callAssign "mkw" "_PyStack_AsDict" [(.binop .add (.var "args") (.var "nargs")), (.var "kwnames")]) (.seq (.ifElse (.binop .eq (.var "mkw") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_Pop" [(.var "mkw"), (.unop .addr (.opaque "_Py_ID:metaclass" [])), (.unop .addr (.var "meta"))]) (.int 0)) .nop .nop) (.ifElse (.binop .ne (.var "meta") (.int 0)) (.callAssign "isclass" "PyType_Check" [(.var "meta")]) .nop))))) (.seq (.ifElse (.binop .eq (.var "meta") (.int 0)) (.seq (.ifElse (.binop .eq (.call "__cwp_PyTuple_GET_SIZE" [(.var "bases")]) (.int 0)) (.assignLocal "meta" (.unop .addr (.var "PyType_Type"))) (.seq (.callAssign "base0" "__cwp_PyTuple_GET_ITEM" [(.var "bases"), (.int 0)]) (.callAssign "meta" "__cwp_Py_TYPE" [(.var "base0")]))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "meta")])) (.assignLocal "isclass" (.int 1)))) .nop) (.seq (.ifElse (.var "isclass") (.seq (.callAssign "winner" "_PyType_CalculateMetaclass" [(.var "meta"), (.var "bases")]) (.seq (.ifElse (.binop .eq (.var "winner") (.int 0)) .nop .nop) (.ifElse (.binop .ne (.var "winner") (.var "meta")) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "meta")), (.call "__cwp_Py_NewRef" [(.var "winner")])])) .nop))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "meta"), (.unop .addr (.opaque "_Py_ID:__prepare__" [])), (.unop .addr (.var "prep"))]) (.int 0)) (.assignLocal "ns" (.int 0)) (.ifElse (.binop .eq (.var "prep") (.int 0)) (.callAssign "ns" "PyDict_New" []) (.seq (.assignLocal "pargs" (.opaque "init_list" [(.var "name"), (.var "bases")])) (.seq (.callAssign "ns" "PyObject_VectorcallDict" [(.var "prep"), (.var "pargs"), (.int 2), (.var "mkw")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "prep")])))))) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "PyMapping_Check" [(.var "ns")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%.200s.__prepare__() must return a mapping, not %.200s"), (.ite (.var "isclass") (.field (.var "meta") "tp_name") (.str "<metaclass>")), (.field (.call "__cwp_Py_TYPE" [(.var "ns")]) "tp_name")])) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "cell" "_PyEval_Vector" [(.var "tstate"), (.var "func"), (.var "ns"), (.int 0), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "cell") (.int 0)) (.seq (.ifElse (.binop .ne (.var "bases") (.var "orig_bases")) (.ifElse (.binop .lt (.call "PyMapping_SetItemString" [(.var "ns"), (.str "__orig_bases__"), (.var "orig_bases")]) (.int 0)) .nop .nop) .nop) (.seq (.assignLocal "margs" (.opaque "init_list" [(.var "name"), (.var "bases"), (.var "ns")])) (.seq (.callAssign "cls" "PyObject_VectorcallDict" [(.var "meta"), (.var "margs"), (.int 3), (.var "mkw")]) (.ifElse (.binop .and (.binop .and (.binop .ne (.var "cls") (.int 0)) (.call "PyType_Check" [(.var "cls")])) (.call "__cwp_Py_IS_TYPE" [(.var "cell"), (.unop .addr (.var "PyCell_Type"))])) (.seq (.callAssign "cell_cls" "PyCell_GetRef" [(.var "cell")]) (.ifElse (.binop .ne (.var "cell_cls") (.var "cls")) (.seq (.ifElse (.binop .eq (.var "cell_cls") (.int 0)) (.seq (.assignLocal "msg" (.str "__class__ not set defining %.200R as %.200R. Was __classcell__ propagated to typ")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.var "msg"), (.var "name"), (.var "cls")]))) (.seq (.assignLocal "msg" (.str "__class__ set to %.200R defining %.200R as %.200R")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.var "msg"), (.var "cell_cls"), (.var "name"), (.var "cls")])))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "cell_cls")])) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "cls")), (.int 0)])))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cell_cls")])))) .nop)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "cell")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "ns")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "meta")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mkw")])) (.seq (.ifElse (.binop .ne (.var "bases") (.var "orig_bases")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "orig_bases")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bases")])) (.ret (.var "cls"))))))))))))))))))))))))))))) }

def c_Python_bltinmodule_c_builtin___build_class___L102_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_args : Nat) (a_nargs : CVal) (a_kwnames : CVal),
    (((evalBinOp .lt a_nargs (CVal.int 2))).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin___build_class___L102_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin___build_class___L102_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(h.arr o_args 0), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt a_nargs (CVal.int 2))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin___build_class___L102_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin___build_class___L102_fn [a_self, (CVal.ptr o_args), a_nargs, a_kwnames] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_builtin___build_class___L102_thm : c_Python_bltinmodule_c_builtin___build_class___L102_spec := by unfold c_Python_bltinmodule_c_builtin___build_class___L102_spec c_Python_bltinmodule_c_builtin___build_class___L102_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:307-356` (`builtin___lazy_import___impl`). -/
def c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_fn : CFunc :=
  { name := "builtin___lazy_import___impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 307
    lineEnd := 356
    params := ["module", "name", "globals", "locals", "fromlist", "level"]
    body := (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.ifElse (.binop .eq (.var "globals") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "__lazy_import__() missing globals when called without a frame")])) (.ret (.int 0))) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "locals") (.int 0)) (.assignLocal "locals" (.var "globals")) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "globals")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect dict for globals, got %T"), (.var "globals")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__builtins__" [])), (.unop .addr (.var "builtins"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "builtins") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "unable to get builtins for lazy import")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "builtins"), (.unop .addr (.var "PyModule_Type"))]) (.seq (.callAssign "builtins_dict" "__cwp_Py_XNewRef" [(.call "PyModule_GetDict" [(.var "builtins")])]) (.seq (.ifElse (.binop .eq (.var "builtins_dict") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "builtins")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "builtins module has no dict")])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.var "builtins")), (.var "builtins_dict")])))) .nop) (.seq (.callAssign "res" "_PyImport_LazyImportModuleLevelObject" [(.var "tstate"), (.var "name"), (.var "builtins"), (.var "globals"), (.var "locals"), (.var "fromlist"), (.var "level")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "builtins")])) (.ret (.var "res"))))))))))) }

def c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal) (o_globals : Nat) (a_locals : CVal) (a_fromlist : CVal) (a_level : CVal),
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "PyEval_GetGlobals" [] s_1.2; (((evalBinOp .eq (CVal.ptr o_globals) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_fn [a_module, a_name, (CVal.ptr o_globals), a_locals, a_fromlist, a_level] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_fn [a_module, a_name, (CVal.ptr o_globals), a_locals, a_fromlist, a_level] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "PyEval_GetGlobals" [] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_3.2; (((evalBinOp .eq (CVal.ptr o_globals) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_locals (CVal.int 0))).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_fn [a_module, a_name, (CVal.ptr o_globals), a_locals, a_fromlist, a_level] h).exc.isSome = true ∧ callCFuncRet c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_fn [a_module, a_name, (CVal.ptr o_globals), a_locals, a_fromlist, a_level] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_thm : c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_spec := by unfold c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_spec c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:386-421` (`builtin_all`). -/
def c_Python_bltinmodule_c_builtin_all_L386_fn (fuel : Nat) : CFunc :=
  { name := "builtin_all"
    pyFile := "Python/bltinmodule.c"
    lineStart := 386
    lineEnd := 421
    params := ["module", "iterable"]
    body := (.seq (.callAssign "it" "PyObject_GetIter" [(.var "iterable")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "iternext" (.unop .deref (.field (.call "__cwp_Py_TYPE" [(.var "it")]) "tp_iternext"))) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "item" "iternext" [(.var "it")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) .nop .nop) (.seq (.callAssign "cmp" "PyObject_IsTrue" [(.var "item")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .lt (.var "cmp") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.ifElse (.binop .eq (.var "cmp") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.call "__cwp_Py_False" []))) .nop)))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_StopIteration")]) (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_True" [])))))))) }

def c_Python_bltinmodule_c_builtin_all_L386_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_iterable : CVal),
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_iterable] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_builtin_all_L386_fn (fuel + 2)) [a_module, a_iterable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_iterable] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; let s_3 := defaultCEnv "iternext" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyObject_IsTrue" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((CVal.bool true)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_builtin_all_L386_fn (fuel + 2)) [a_module, a_iterable] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_builtin_all_L386_thm : c_Python_bltinmodule_c_builtin_all_L386_spec := by unfold c_Python_bltinmodule_c_builtin_all_L386_spec c_Python_bltinmodule_c_builtin_all_L386_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:435-470` (`builtin_any`). -/
def c_Python_bltinmodule_c_builtin_any_L435_fn (fuel : Nat) : CFunc :=
  { name := "builtin_any"
    pyFile := "Python/bltinmodule.c"
    lineStart := 435
    lineEnd := 470
    params := ["module", "iterable"]
    body := (.seq (.callAssign "it" "PyObject_GetIter" [(.var "iterable")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "iternext" (.unop .deref (.field (.call "__cwp_Py_TYPE" [(.var "it")]) "tp_iternext"))) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "item" "iternext" [(.var "it")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) .nop .nop) (.seq (.callAssign "cmp" "PyObject_IsTrue" [(.var "item")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.ifElse (.binop .lt (.var "cmp") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.ifElse (.binop .gt (.var "cmp") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.call "__cwp_Py_True" []))) .nop)))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_StopIteration")]) (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_False" [])))))))) }

def c_Python_bltinmodule_c_builtin_any_L435_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_iterable : CVal),
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_iterable] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_builtin_any_L435_fn (fuel + 2)) [a_module, a_iterable] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetIter" [a_iterable] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; let s_3 := defaultCEnv "iternext" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyObject_IsTrue" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((CVal.bool true)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_builtin_any_L435_fn (fuel + 2)) [a_module, a_iterable] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_builtin_any_L435_thm : c_Python_bltinmodule_c_builtin_any_L435_spec := by unfold c_Python_bltinmodule_c_builtin_any_L435_spec c_Python_bltinmodule_c_builtin_any_L435_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:569-598` (`filter_new`). -/
def c_Python_bltinmodule_c_filter_new_L569_fn : CFunc :=
  { name := "filter_new"
    pyFile := "Python/bltinmodule.c"
    lineStart := 569
    lineEnd := 598
    params := ["type", "args", "kwds"]
    body := (.seq (.ifElse (.binop .and (.binop .or (.binop .eq (.var "type") (.unop .addr (.var "PyFilter_Type"))) (.binop .eq (.field (.var "type") "tp_init") (.field (.var "PyFilter_Type") "tp_init"))) (.unop .not (.binop .or (.binop .eq (.var "kwds") (.int 0)) (.call "_PyArg_NoKeywords" [(.str "filter"), (.var "kwds")])))) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "filter"), (.int 2), (.int 2), (.unop .addr (.var "func")), (.unop .addr (.var "seq"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "lz" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "lz") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "lz") "func" (.call "__cwp_Py_NewRef" [(.var "func")])) (.seq (.assignField (.var "lz") "it" (.var "it")) (.ret (.var "lz")))))))))) }

def c_Python_bltinmodule_c_filter_new_L569_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "filter"), a_kwds] h; (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (CVal.ptr o_type) (evalUnOp .addr CVal.null)) (evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1)))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_filter_new_L569_fn [(CVal.ptr o_type), a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKeywords" [(CVal.str "filter"), a_kwds] h; let s_2 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "filter"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (CVal.ptr o_type) (evalUnOp .addr CVal.null)) (evalBinOp .eq (h.fields o_type "tp_init") (fieldVal h CVal.null "tp_init"))) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwds (CVal.int 0)) s_1.1)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_bltinmodule_c_filter_new_L569_fn [(CVal.ptr o_type), a_args, a_kwds] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_filter_new_L569_thm : c_Python_bltinmodule_c_filter_new_L569_spec := by unfold c_Python_bltinmodule_c_filter_new_L569_spec c_Python_bltinmodule_c_filter_new_L569_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:601-630` (`filter_vectorcall`). -/
def c_Python_bltinmodule_c_filter_vectorcall_L601_fn : CFunc :=
  { name := "filter_vectorcall"
    pyFile := "Python/bltinmodule.c"
    lineStart := 601
    lineEnd := 630
    params := ["type", "args", "nargsf", "kwnames"]
    body := (.seq (.assignLocal "tp" (.var "type")) (.seq (.ifElse (.binop .and (.binop .eq (.var "tp") (.unop .addr (.var "PyFilter_Type"))) (.unop .not (.binop .or (.binop .eq (.var "kwnames") (.int 0)) (.call "_PyArg_NoKwnames" [(.str "filter"), (.var "kwnames")])))) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.unop .not (.binop .or (.binop .and (.binop .le (.int 2) (.var "nargs")) (.binop .le (.var "nargs") (.int 2))) (.call "_PyArg_CheckPositional" [(.str "filter"), (.var "nargs"), (.int 2), (.int 2)]))) (.ret (.int 0)) .nop) (.seq (.callAssign "it" "PyObject_GetIter" [(.index (.var "args") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "lz" "tp_alloc" [(.var "tp"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "lz") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "it")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "lz") "func" (.call "__cwp_Py_NewRef" [(.index (.var "args") (.int 0))])) (.seq (.assignField (.var "lz") "it" (.var "it")) (.ret (.var "lz")))))))))))) }

def c_Python_bltinmodule_c_filter_vectorcall_L601_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "filter"), a_kwnames] h; (((evalBinOp .and (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1)))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_filter_vectorcall_L601_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArg_NoKwnames" [(CVal.str "filter"), a_kwnames] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "_PyArg_CheckPositional" [(CVal.str "filter"), s_2.1, (CVal.int 2), (CVal.int 2)] s_2.2; (((evalBinOp .and (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalUnOp .not (evalBinOp .or (evalBinOp .eq a_kwnames (CVal.int 0)) s_1.1)))).truthy = false → ((evalUnOp .not (evalBinOp .or (evalBinOp .and (evalBinOp .le (CVal.int 2) s_2.1) (evalBinOp .le s_2.1 (CVal.int 2))) s_3.1))).truthy = true → (callCFuncRet c_Python_bltinmodule_c_filter_vectorcall_L601_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_filter_vectorcall_L601_thm : c_Python_bltinmodule_c_filter_vectorcall_L601_spec := by unfold c_Python_bltinmodule_c_filter_vectorcall_L601_spec c_Python_bltinmodule_c_filter_vectorcall_L601_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:652-685` (`filter_next`). -/
def c_Python_bltinmodule_c_filter_next_L652_fn (fuel : Nat) : CFunc :=
  { name := "filter_next"
    pyFile := "Python/bltinmodule.c"
    lineStart := 652
    lineEnd := 685
    params := ["self"]
    body := (.seq (.assignLocal "lz" (.var "self")) (.seq (.assignLocal "it" (.field (.var "lz") "it")) (.seq (.assignLocal "checktrue" (.binop .or (.binop .eq (.field (.var "lz") "func") (.unop .addr (.opaque "Py_None" []))) (.binop .eq (.field (.var "lz") "func") (.unop .addr (.var "PyBool_Type"))))) (.seq (.assignLocal "iternext" (.unop .deref (.field (.call "__cwp_Py_TYPE" [(.var "it")]) "tp_iternext"))) (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "item" "iternext" [(.var "it")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "checktrue") (.callAssign "ok" "PyObject_IsTrue" [(.var "item")]) (.seq (.callAssign "good" "PyObject_CallOneArg" [(.field (.var "lz") "func"), (.var "item")]) (.seq (.ifElse (.binop .eq (.var "good") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ret (.int 0))) .nop) (.seq (.callAssign "ok" "PyObject_IsTrue" [(.var "good")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "good")])))))) (.seq (.ifElse (.binop .gt (.var "ok") (.int 0)) (.ret (.var "item")) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.ifElse (.binop .lt (.var "ok") (.int 0)) (.ret (.int 0)) .nop)))))))))))) }

def c_Python_bltinmodule_c_filter_next_L652_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [(h.fields o_self "it")] h; let s_2 := defaultCEnv "iternext" [(h.fields o_self "it")] s_1.2; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_filter_next_L652_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [(h.fields o_self "it")] h; let s_2 := defaultCEnv "iternext" [(h.fields o_self "it")] s_1.2; let s_3 := defaultCEnv "PyObject_IsTrue" [s_2.1] s_2.2; (((CVal.bool true)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_self "func") (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalBinOp .eq (h.fields o_self "func") (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .gt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_filter_next_L652_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_2.1)))

theorem c_Python_bltinmodule_c_filter_next_L652_thm : c_Python_bltinmodule_c_filter_next_L652_spec := by unfold c_Python_bltinmodule_c_filter_next_L652_spec c_Python_bltinmodule_c_filter_next_L652_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1041-1143` (`builtin_eval_impl`). -/
def c_Python_bltinmodule_c_builtin_eval_impl_L1041_fn (fuel : Nat) : CFunc :=
  { name := "builtin_eval_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1041
    lineEnd := 1143
    params := ["module", "source", "globals", "locals"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "result" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "locals") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.call "PyMapping_Check" [(.var "locals")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "locals must be a mapping")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "globals") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "globals")]), (.binop .shl (.int 1) (.int 29))]) (.call "__cwp_PyObject_TypeCheck" [(.var "globals"), (.unop .addr (.var "PyFrozenDict_Type"))])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.ite (.call "PyMapping_Check" [(.var "globals")]) (.str "globals must be a real dict or a frozendict; try eval(expr, {}, mapping)") (.str "globals must be a dict or a frozendict"))])) (.ret (.int 0))) .nop) (.seq (.assignLocal "fromframe" (.int 0)) (.seq (.ifElse (.binop .ne (.var "globals") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")])) (.ifElse (.binop .ne (.call "_PyEval_GetFrame" []) (.int 0)) (.seq (.assignLocal "fromframe" (.int 1)) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "globals") (.int 0))])) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")]))))) (.seq (.callAssign "globals" "_PyEval_GetGlobalsFromRunningMain" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.seq (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "eval must be given globals and locals when called without a frame")])) .nop) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")])))))) (.seq (.ifElse (.binop .ne (.var "locals") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "locals")])) (.ifElse (.var "fromframe") (.seq (.callAssign "locals" "_PyEval_GetFrameLocals" []) (.ifElse (.binop .eq (.var "locals") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "globals")])) (.ret (.int 0)))) .nop)) (.callAssign "locals" "__cwp_Py_NewRef" [(.var "globals")]))) (.seq (.ifElse (.binop .lt (.call "_PyEval_EnsureBuiltins" [(.var "tstate"), (.var "globals"), (.int 0)]) (.int 0)) .nop .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "source"), (.unop .addr (.var "PyCode_Type"))]) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "exec"), (.str "O"), (.var "source")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .gt (.call "PyCode_GetNumFree" [(.var "source")]) (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "code object passed to eval() may not contain free variables")])) .nop) (.callAssign "result" "PyEval_EvalCode" [(.var "source"), (.var "globals"), (.var "locals")]))) (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.assignField (.var "cf") "cf_flags" (.int 256)) (.seq (.callAssign "str" "_Py_SourceAsString" [(.var "source"), (.str "eval"), (.str "string, bytes or code"), (.unop .addr (.var "cf")), (.unop .addr (.var "source_copy"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) .nop .nop) (.seq (.whileLoop fuel (.binop .or (.binop .eq (.unop .deref (.var "str")) (.int 32)) (.binop .eq (.unop .deref (.var "str")) (.int 9))) (.assignLocal "str" (.binop .add (.var "str") (.int 1)))) (.seq (.exprStmt (.call "PyEval_MergeCompilerFlags" [(.unop .addr (.var "cf"))])) (.seq (.callAssign "result" "PyRun_StringFlags" [(.var "str"), (.int 258), (.var "globals"), (.var "locals"), (.unop .addr (.var "cf"))]) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source_copy")])))))))))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "globals")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "locals")])) (.ret (.var "result"))))))))))))) }

def c_Python_bltinmodule_c_builtin_eval_impl_L1041_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_source : Nat) (o_globals : Nat) (o_locals : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyMapping_Check" [(CVal.ptr o_locals)] s_1.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_locals) (evalUnOp .addr (CVal.opaque "Py_None" []))) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap (c_Python_bltinmodule_c_builtin_eval_impl_L1041_fn (fuel + 2)) [a_module, (CVal.ptr o_source), (CVal.ptr o_globals), (CVal.ptr o_locals)] h).exc.isSome = true ∧ callCFuncRet (c_Python_bltinmodule_c_builtin_eval_impl_L1041_fn (fuel + 2)) [a_module, (CVal.ptr o_source), (CVal.ptr o_globals), (CVal.ptr o_locals)] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_builtin_eval_impl_L1041_thm : c_Python_bltinmodule_c_builtin_eval_impl_L1041_spec := by unfold c_Python_bltinmodule_c_builtin_eval_impl_L1041_spec c_Python_bltinmodule_c_builtin_eval_impl_L1041_fn; c_wp_loop

/-- Mirror of `Python/bltinmodule.c:1507-1549` (`map_vectorcall`). -/
def c_Python_bltinmodule_c_map_vectorcall_L1507_fn (fuel : Nat) : CFunc :=
  { name := "map_vectorcall"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1507
    lineEnd := 1549
    params := ["type", "args", "nargsf", "kwnames"]
    body := (.seq (.assignLocal "tp" (.var "type")) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwnames") (.int 0)) (.binop .ne (.call "__cwp_PyTuple_GET_SIZE" [(.var "kwnames")]) (.int 0))) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyObject_MakeTpCall" [(.var "tstate"), (.var "type"), (.var "args"), (.var "nargs"), (.var "kwnames")]))) .nop) (.seq (.ifElse (.binop .lt (.var "nargs") (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "map() must have at least two arguments.")])) (.ret (.int 0))) .nop) (.seq (.callAssign "iters" "PyTuple_New" [(.binop .sub (.var "nargs") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "iters") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nargs")) (.seq (.seq (.callAssign "it" "PyObject_GetIter" [(.index (.var "args") (.var "i"))]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iters")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "iters"), (.binop .sub (.var "i") (.int 1)), (.var "it")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "lz" "tp_alloc" [(.var "tp"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "lz") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iters")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "lz") "iters" (.var "iters")) (.seq (.assignField (.var "lz") "func" (.call "__cwp_Py_NewRef" [(.index (.var "args") (.int 0))])) (.seq (.assignField (.var "lz") "strict" (.int 0)) (.ret (.var "lz")))))))))))))) }

def c_Python_bltinmodule_c_map_vectorcall_L1507_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_args : Nat) (a_nargsf : CVal) (o_kwnames : Nat),
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0)) (evalBinOp .ne (s_1.2.fields o_kwnames "__size__") (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 2))).truthy = true → ((callCFuncHeap (c_Python_bltinmodule_c_map_vectorcall_L1507_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h).exc.isSome = true ∧ callCFuncRet (c_Python_bltinmodule_c_map_vectorcall_L1507_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyTuple_New" [(evalBinOp .sub s_1.1 (CVal.int 1))] s_1.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0)) (evalBinOp .ne (s_1.2.fields o_kwnames "__size__") (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 2))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_map_vectorcall_L1507_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_map_vectorcall_L1507_thm : c_Python_bltinmodule_c_map_vectorcall_L1507_spec := by unfold c_Python_bltinmodule_c_map_vectorcall_L1507_spec c_Python_bltinmodule_c_map_vectorcall_L1507_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-assemble-c-assemble-emit-exception-table-item-L106"
    pyFile := "Python/assemble.c"
    pyFns := ["assemble_emit_exception_table_item"]
    statement := "assemble_emit_exception_table_item satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/assemble.c:106-127"
    status := .proven
    prop := ``c_Python_assemble_c_assemble_emit_exception_table_item_L106_spec
    thm := some ``c_Python_assemble_c_assemble_emit_exception_table_item_L106_thm },
  { id := "c-wp-Python-assemble-c-assemble-exception-table-L158"
    pyFile := "Python/assemble.c"
    pyFns := ["assemble_exception_table"]
    statement := "assemble_exception_table satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/assemble.c:158-188"
    status := .proven
    prop := ``c_Python_assemble_c_assemble_exception_table_L158_spec
    thm := some ``c_Python_assemble_c_assemble_exception_table_L158_thm },
  { id := "c-wp-Python-assemble-c-write-location-info-entry-L286"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_info_entry"]
    statement := "write_location_info_entry satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/assemble.c:286-321"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_info_entry_L286_spec
    thm := some ``c_Python_assemble_c_write_location_info_entry_L286_thm },
  { id := "c-wp-Python-assemble-c-assemble-emit-L433"
    pyFile := "Python/assemble.c"
    pyFns := ["assemble_emit"]
    statement := "assemble_emit satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/assemble.c:433-456"
    status := .proven
    prop := ``c_Python_assemble_c_assemble_emit_L433_spec
    thm := some ``c_Python_assemble_c_assemble_emit_L433_thm },
  { id := "c-wp-Python-assemble-c-resolve-jump-offsets-L676"
    pyFile := "Python/assemble.c"
    pyFns := ["resolve_jump_offsets"]
    statement := "resolve_jump_offsets satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/assemble.c:676-747"
    status := .proven
    prop := ``c_Python_assemble_c_resolve_jump_offsets_L676_spec
    thm := some ``c_Python_assemble_c_resolve_jump_offsets_L676_thm },
  { id := "c-wp-Python-ast-c-validate-constant-L157"
    pyFile := "Python/ast.c"
    pyFns := ["validate_constant"]
    statement := "validate_constant satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/ast.c:157-207"
    status := .proven
    prop := ``c_Python_ast_c_validate_constant_L157_spec
    thm := some ``c_Python_ast_c_validate_constant_L157_thm },
  { id := "c-wp-Python-ast-preprocess-c-parse-literal-L171"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["parse_literal"]
    statement := "parse_literal satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_preprocess.c:171-211"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_parse_literal_L171_spec
    thm := some ``c_Python_ast_preprocess_c_parse_literal_L171_thm },
  { id := "c-wp-Python-ast-preprocess-c-simple-format-arg-parse-L216"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["simple_format_arg_parse"]
    statement := "simple_format_arg_parse satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/ast_preprocess.c:216-228"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_simple_format_arg_parse_L216_spec
    thm := some ``c_Python_ast_preprocess_c_simple_format_arg_parse_L216_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-binop-L162"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_binop"]
    statement := "append_ast_binop satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/ast_unparse.c:162-194"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_binop_L162_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_binop_L162_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-unaryop-L197"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_unaryop"]
    statement := "append_ast_unaryop satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/ast_unparse.c:197-218"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_unaryop_L197_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_unaryop_L197_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-lambda-L300"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_lambda"]
    statement := "append_ast_lambda satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/ast_unparse.c:300-311"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_lambda_L300_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_lambda_L300_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-ifexp-L314"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_ifexp"]
    statement := "append_ast_ifexp satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/ast_unparse.c:314-324"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_ifexp_L314_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_ifexp_L314_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-comprehension-L406"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_comprehension"]
    statement := "append_ast_comprehension satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_unparse.c:406-421"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_comprehension_L406_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_comprehension_L406_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-dictcomp-L464"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_dictcomp"]
    statement := "append_ast_dictcomp satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/ast_unparse.c:464-478"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_dictcomp_L464_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_dictcomp_L464_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-compare-L481"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_compare"]
    statement := "append_ast_compare satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/ast_unparse.c:481-542"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_compare_L481_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_compare_L481_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-call-L563"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_call"]
    statement := "append_ast_call satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/ast_unparse.c:563-595"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_call_L563_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_call_L563_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-constant-L821"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_constant"]
    statement := "append_ast_constant satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_unparse.c:821-839"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_constant_L821_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_constant_L821_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-slice-L862"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_slice"]
    statement := "append_ast_slice satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/ast_unparse.c:862-879"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_slice_L862_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_slice_L862_thm },
  { id := "c-wp-Python-ast-unparse-c-append-named-expr-L929"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_named_expr"]
    statement := "append_named_expr satisfies exact postconditions on 2 branch path(s)"
    source := "Python/ast_unparse.c:929-937"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_named_expr_L929_spec
    thm := some ``c_Python_ast_unparse_c_append_named_expr_L929_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-expr-L940"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_expr"]
    statement := "append_ast_expr satisfies exact postconditions on 4 concrete branch path(s)"
    source := "Python/ast_unparse.c:940-1014"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_expr_L940_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_expr_L940_thm },
  { id := "c-wp-Python-bltinmodule-c-update-bases-L29"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["update_bases"]
    statement := "update_bases satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/bltinmodule.c:29-98"
    status := .proven
    prop := ``c_Python_bltinmodule_c_update_bases_L29_spec
    thm := some ``c_Python_bltinmodule_c_update_bases_L29_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-build-class-L102"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin___build_class__"]
    statement := "builtin___build_class__ satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/bltinmodule.c:102-247"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin___build_class___L102_spec
    thm := some ``c_Python_bltinmodule_c_builtin___build_class___L102_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-lazy-import-impl-L307"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin___lazy_import___impl"]
    statement := "builtin___lazy_import___impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/bltinmodule.c:307-356"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_spec
    thm := some ``c_Python_bltinmodule_c_builtin___lazy_import___impl_L307_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-all-L386"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_all"]
    statement := "builtin_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/bltinmodule.c:386-421"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_all_L386_spec
    thm := some ``c_Python_bltinmodule_c_builtin_all_L386_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-any-L435"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_any"]
    statement := "builtin_any satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/bltinmodule.c:435-470"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_any_L435_spec
    thm := some ``c_Python_bltinmodule_c_builtin_any_L435_thm },
  { id := "c-wp-Python-bltinmodule-c-filter-new-L569"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["filter_new"]
    statement := "filter_new satisfies exact postconditions on 2 branch path(s)"
    source := "Python/bltinmodule.c:569-598"
    status := .proven
    prop := ``c_Python_bltinmodule_c_filter_new_L569_spec
    thm := some ``c_Python_bltinmodule_c_filter_new_L569_thm },
  { id := "c-wp-Python-bltinmodule-c-filter-vectorcall-L601"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["filter_vectorcall"]
    statement := "filter_vectorcall satisfies exact postconditions on 2 branch path(s)"
    source := "Python/bltinmodule.c:601-630"
    status := .proven
    prop := ``c_Python_bltinmodule_c_filter_vectorcall_L601_spec
    thm := some ``c_Python_bltinmodule_c_filter_vectorcall_L601_thm },
  { id := "c-wp-Python-bltinmodule-c-filter-next-L652"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["filter_next"]
    statement := "filter_next satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/bltinmodule.c:652-685"
    status := .proven
    prop := ``c_Python_bltinmodule_c_filter_next_L652_spec
    thm := some ``c_Python_bltinmodule_c_filter_next_L652_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-eval-impl-L1041"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_eval_impl"]
    statement := "builtin_eval_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/bltinmodule.c:1041-1143"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_eval_impl_L1041_spec
    thm := some ``c_Python_bltinmodule_c_builtin_eval_impl_L1041_thm },
  { id := "c-wp-Python-bltinmodule-c-map-vectorcall-L1507"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["map_vectorcall"]
    statement := "map_vectorcall satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/bltinmodule.c:1507-1549"
    status := .proven
    prop := ``c_Python_bltinmodule_c_map_vectorcall_L1507_spec
    thm := some ``c_Python_bltinmodule_c_map_vectorcall_L1507_thm }
]

end PyLean.CWP.CWave29af
