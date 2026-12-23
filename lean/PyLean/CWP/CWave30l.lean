import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop
import PyLean.CWP.WPLoopV3

namespace PyLean.CWP.CWave30l

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/instruction_sequence.c:189-203` (`PyInstructionSequence_Fini`). -/
def c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_fn : CFunc :=
  { name := "PyInstructionSequence_Fini"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 189
    lineEnd := 203
    params := ["seq"]
    body := (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "seq") "s_nested")])) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "seq") "s_labelmap")])) (.seq (.assignField (.var "seq") "s_labelmap" (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "seq") "s_instrs")])) (.seq (.assignField (.var "seq") "s_instrs" (.int 0)) (.ifElse (.binop .ne (.field (.var "seq") "s_annotations_code") (.int 0)) (.seq (.exprStmt (.call "PyInstructionSequence_Fini" [(.field (.var "seq") "s_annotations_code")])) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "seq") "s_annotations_code"))]))) .nop)))))) }

def c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_seq "s_nested")] h; let s_2 := defaultCEnv "PyInstructionSequence_Fini" [(((s_1.2.setField o_seq "s_labelmap" (CVal.int 0)).setField o_seq "s_instrs" (CVal.int 0)).fields o_seq "s_annotations_code")] ((s_1.2.setField o_seq "s_labelmap" (CVal.int 0)).setField o_seq "s_instrs" (CVal.int 0)); (((evalBinOp .ne (((s_1.2.setField o_seq "s_labelmap" (CVal.int 0)).setField o_seq "s_instrs" (CVal.int 0)).fields o_seq "s_annotations_code") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_fn [(CVal.ptr o_seq)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_fn [(CVal.ptr o_seq)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_seq "s_nested")] h; (((evalBinOp .ne (((s_1.2.setField o_seq "s_labelmap" (CVal.int 0)).setField o_seq "s_instrs" (CVal.int 0)).fields o_seq "s_annotations_code") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_fn [(CVal.ptr o_seq)] h).fields = (((s_1.2.setField o_seq "s_labelmap" (CVal.int 0)).setField o_seq "s_instrs" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_fn [(CVal.ptr o_seq)] h).exc = (((s_1.2.setField o_seq "s_labelmap" (CVal.int 0)).setField o_seq "s_instrs" (CVal.int 0))).exc)))

theorem c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_thm : c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_spec := by unfold c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_spec c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_fn; c_wp_v3

/-- Mirror of `Python/instruction_sequence.c:363-404` (`InstructionSequenceType_get_instructions_impl`). -/
def c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_fn (fuel : Nat) : CFunc :=
  { name := "InstructionSequenceType_get_instructions_impl"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 363
    lineEnd := 404
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyInstructionSequence_ApplyLabelMap" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "instructions" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "instructions") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "self") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "self") "s_instrs") (.var "i")))) (.seq (.assignLocal "loc" (.field (.var "instr") "i_loc")) (.seq (.ifElse (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 1)) (.callAssign "inst_tuple" "Py_BuildValue" [(.str "(iiiiii)"), (.field (.var "instr") "i_opcode"), (.field (.var "instr") "i_oparg"), (.field (.var "loc") "lineno"), (.field (.var "loc") "end_lineno"), (.field (.var "loc") "col_offset"), (.field (.var "loc") "end_col_offset")]) (.callAssign "inst_tuple" "Py_BuildValue" [(.str "(iOiiii)"), (.field (.var "instr") "i_opcode"), (.unop .addr (.opaque "Py_None" [])), (.field (.var "loc") "lineno"), (.field (.var "loc") "end_lineno"), (.field (.var "loc") "col_offset"), (.field (.var "loc") "end_col_offset")])) (.seq (.ifElse (.binop .eq (.var "inst_tuple") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyList_Append" [(.var "instructions"), (.var "inst_tuple")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "inst_tuple")])) (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ret (.var "instructions")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "instructions")])) (.ret (.int 0)))))))) }

def c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_self)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_self "s_used"))).truthy = false → (callCFuncRet (c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_2.1)))

theorem c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_thm : c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_spec := by unfold c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_spec c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_fn; c_wp_v3

/-- Mirror of `Python/marshal.c:500-776` (`w_complex_object`). -/
def c_Python_marshal_c_w_complex_object_L500_fn (fuel : Nat) : CFunc :=
  { name := "w_complex_object"
    pyFile := "Python/marshal.c"
    lineStart := 500
    lineEnd := 776
    params := ["v", "flag", "p"]
    body := (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyLong_Type"))]) (.seq (.callAssign "x" "PyLong_AsLongAndOverflow" [(.var "v"), (.unop .addr (.var "overflow"))]) (.ifElse (.var "overflow") (.exprStmt (.call "w_PyLong" [(.var "v"), (.var "flag"), (.var "p")])) (.seq (.assignLocal "y" (.binop .shr (.var "x") (.int 31))) (.ifElse (.binop .and (.var "y") (.binop .ne (.var "y") (.unop .neg (.int 1)))) (.exprStmt (.call "w_PyLong" [(.var "v"), (.var "flag"), (.var "p")])) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 105) (.var "flag"))) .nop) (.exprStmt (.call "w_long" [(.var "x"), (.var "p")]))))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFloat_Type"))]) (.ifElse (.binop .gt (.field (.var "p") "version") (.int 1)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 103) (.var "flag"))) .nop) (.exprStmt (.call "w_float_bin" [(.call "PyFloat_AS_DOUBLE" [(.var "v")]), (.var "p")]))) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 102) (.var "flag"))) .nop) (.exprStmt (.call "w_float_str" [(.call "PyFloat_AS_DOUBLE" [(.var "v")]), (.var "p")])))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyComplex_Type"))]) (.ifElse (.binop .gt (.field (.var "p") "version") (.int 1)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 121) (.var "flag"))) .nop) (.seq (.exprStmt (.call "w_float_bin" [(.call "PyComplex_RealAsDouble" [(.var "v")]), (.var "p")])) (.exprStmt (.call "w_float_bin" [(.call "PyComplex_ImagAsDouble" [(.var "v")]), (.var "p")])))) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 120) (.var "flag"))) .nop) (.seq (.exprStmt (.call "w_float_str" [(.call "PyComplex_RealAsDouble" [(.var "v")]), (.var "p")])) (.exprStmt (.call "w_float_str" [(.call "PyComplex_ImagAsDouble" [(.var "v")]), (.var "p")]))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyBytes_Type"))]) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 115) (.var "flag"))) .nop) (.exprStmt (.call "w_pstring" [(.call "PyBytes_AS_STRING" [(.var "v")]), (.call "PyBytes_GET_SIZE" [(.var "v")]), (.var "p")]))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyUnicode_Type"))]) (.ifElse (.binop .and (.binop .ge (.field (.var "p") "version") (.int 4)) (.call "PyUnicode_IS_ASCII" [(.var "v")])) (.seq (.assignLocal "is_short" (.binop .lt (.call "PyUnicode_GET_LENGTH" [(.var "v")]) (.int 256))) (.ifElse (.var "is_short") (.seq (.ifElse (.call "PyUnicode_CHECK_INTERNED" [(.var "v")]) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 90) (.var "flag"))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 122) (.var "flag"))) .nop)) (.exprStmt (.call "w_short_pstring" [(.call "_PyUnicode_DATA" [(.var "v")]), (.call "PyUnicode_GET_LENGTH" [(.var "v")]), (.var "p")]))) (.seq (.ifElse (.call "PyUnicode_CHECK_INTERNED" [(.var "v")]) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 65) (.var "flag"))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 97) (.var "flag"))) .nop)) (.exprStmt (.call "w_pstring" [(.call "_PyUnicode_DATA" [(.var "v")]), (.call "PyUnicode_GET_LENGTH" [(.var "v")]), (.var "p")]))))) (.seq (.callAssign "utf8" "PyUnicode_AsEncodedString" [(.var "v"), (.str "utf8"), (.str "surrogatepass")]) (.seq (.ifElse (.binop .eq (.var "utf8") (.int 0)) (.seq (.assignField (.var "p") "depth" (.binop .sub (.field (.var "p") "depth") (.int 1))) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.seq (.ifElse (.binop .and (.binop .ge (.field (.var "p") "version") (.int 3)) (.call "PyUnicode_CHECK_INTERNED" [(.var "v")])) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 116) (.var "flag"))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 117) (.var "flag"))) .nop)) (.seq (.exprStmt (.call "w_pstring" [(.call "PyBytes_AS_STRING" [(.var "utf8")]), (.call "PyBytes_GET_SIZE" [(.var "utf8")]), (.var "p")])) (.exprStmt (.call "Py_DECREF" [(.var "utf8")]))))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.callAssign "n" "PyTuple_GET_SIZE" [(.var "v")]) (.seq (.ifElse (.binop .and (.binop .ge (.field (.var "p") "version") (.int 4)) (.binop .lt (.var "n") (.int 256))) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 41) (.var "flag"))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.var "n")) .nop)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 40) (.var "flag"))) .nop) (.seq (.ifElse (.binop .gt (.var "n") (.int 2147483647)) (.seq (.assignField (.var "p") "depth" (.binop .sub (.field (.var "p") "depth") (.int 1))) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.exprStmt (.call "w_long" [(.var "n"), (.var "p")]))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.exprStmt (.call "w_object" [(.index (.field (.var "v") "ob_item") (.var "i")), (.var "p")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyList_Type"))]) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 91) (.var "flag"))) .nop) (.seq (.callAssign "n" "PyList_GET_SIZE" [(.var "v")]) (.seq (.seq (.ifElse (.binop .gt (.var "n") (.int 2147483647)) (.seq (.assignField (.var "p") "depth" (.binop .sub (.field (.var "p") "depth") (.int 1))) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.exprStmt (.call "w_long" [(.var "n"), (.var "p")]))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.exprStmt (.call "w_object" [(.index (.field (.var "v") "ob_item") (.var "i")), (.var "p")])) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.seq (.ifElse (.binop .lt (.field (.var "p") "version") (.int 6)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.int 63)) .nop) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 125) (.var "flag"))) .nop)) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 123) (.var "flag"))) .nop)) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "v"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.exprStmt (.call "w_object" [(.var "key"), (.var "p")])) (.exprStmt (.call "w_object" [(.var "value"), (.var "p")])))) (.seq (.exprStmt (.call "w_object" [(.int 0), (.var "p")])) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenDict_Type"))]) (.exprStmt (.call "w_complete" [(.var "v"), (.var "p")])) .nop))))) (.ifElse (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PySet_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.seq (.assignLocal "pos" (.int 0)) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyFrozenSet_Type"))]) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 62) (.var "flag"))) .nop) (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 60) (.var "flag"))) .nop)) (.seq (.callAssign "n" "PySet_GET_SIZE" [(.var "v")]) (.seq (.seq (.ifElse (.binop .gt (.var "n") (.int 2147483647)) (.seq (.assignField (.var "p") "depth" (.binop .sub (.field (.var "p") "depth") (.int 1))) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.exprStmt (.call "w_long" [(.var "n"), (.var "p")]))) (.seq (.callAssign "items" "PyList_New" [(.var "n")]) (.seq (.ifElse (.binop .eq (.var "items") (.int 0)) (.seq (.assignField (.var "p") "error" (.int 3)) (.ret .void)) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.assignLocal "changed" (.int 0)) (.seq (.whileLoop fuel (.call "_PySet_NextEntryRef" [(.var "v"), (.unop .addr (.var "pos")), (.unop .addr (.var "value")), (.unop .addr (.var "hash"))]) (.seq (.ifElse (.binop .eq (.var "i") (.var "n")) (.seq (.assignLocal "changed" (.int 1)) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop) (.seq (.callAssign "dump" "_PyMarshal_WriteObjectToString" [(.var "value"), (.field (.var "p") "version"), (.field (.var "p") "allow_code")]) (.seq (.ifElse (.binop .eq (.var "dump") (.int 0)) (.seq (.assignField (.var "p") "error" (.int 1)) (.exprStmt (.call "Py_DECREF" [(.var "value")]))) .nop) (.seq (.callAssign "index" "PyLong_FromSsize_t" [(.var "i")]) (.seq (.assignLocal "item" (.int 0)) (.seq (.ifElse (.binop .ne (.var "index") (.int 0)) (.seq (.callAssign "item" "PyTuple_Pack" [(.int 3), (.var "dump"), (.var "index"), (.var "value")]) (.exprStmt (.call "Py_DECREF" [(.var "index")]))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dump")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.assignField (.var "p") "error" (.int 3)) .nop) (.exprStmt (.call "PyList_SET_ITEM" [(.var "items"), (.binop .add (.var "i") (.int 1)), (.var "item")])))))))))))) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "p") "error") (.int 1)) (.binop .eq (.field (.var "p") "error") (.int 3))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.ret .void)) .nop) (.seq (.ifElse (.binop .or (.var "changed") (.binop .ne (.var "i") (.var "n"))) (.seq (.assignField (.var "p") "error" (.int 5)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.ret .void))) .nop) (.seq (.ifElse (.call "PyList_Sort" [(.var "items")]) (.seq (.assignField (.var "p") "error" (.int 3)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "items")])) (.ret .void))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "item" (.index (.field (.var "items") "ob_item") (.var "i"))) (.seq (.assignLocal "value" (.index (.field (.var "item") "ob_item") (.int 2))) (.exprStmt (.call "w_object" [(.var "value"), (.var "p")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "Py_DECREF" [(.var "items")]))))))))))))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyCode_Type"))]) (.seq (.ifElse (.unop .not (.field (.var "p") "allow_code")) (.seq (.assignField (.var "p") "error" (.int 4)) (.ret .void)) .nop) (.seq (.assignLocal "co" (.var "v")) (.seq (.callAssign "co_code" "_PyCode_GetCode" [(.var "co")]) (.seq (.ifElse (.binop .eq (.var "co_code") (.int 0)) (.seq (.assignField (.var "p") "error" (.int 3)) (.ret .void)) .nop) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 99) (.var "flag"))) .nop) (.seq (.exprStmt (.call "w_long" [(.field (.var "co") "co_argcount"), (.var "p")])) (.seq (.exprStmt (.call "w_long" [(.field (.var "co") "co_posonlyargcount"), (.var "p")])) (.seq (.exprStmt (.call "w_long" [(.field (.var "co") "co_kwonlyargcount"), (.var "p")])) (.seq (.exprStmt (.call "w_long" [(.field (.var "co") "co_stacksize"), (.var "p")])) (.seq (.exprStmt (.call "w_long" [(.field (.var "co") "co_flags"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.var "co_code"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_consts"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_names"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_localsplusnames"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_localspluskinds"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_filename"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_name"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_qualname"), (.var "p")])) (.seq (.exprStmt (.call "w_long" [(.field (.var "co") "co_firstlineno"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_linetable"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "co") "co_exceptiontable"), (.var "p")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co_code")])) (.exprStmt (.call "w_complete" [(.var "v"), (.var "p")])))))))))))))))))))))))) (.ifElse (.call "PyObject_CheckBuffer" [(.var "v")]) (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "v"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.int 63)) .nop) (.seq (.assignField (.var "p") "depth" (.binop .sub (.field (.var "p") "depth") (.int 1))) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void)))) .nop) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 115) (.var "flag"))) .nop) (.seq (.exprStmt (.call "w_pstring" [(.field (.var "view") "buf"), (.field (.var "view") "len"), (.var "p")])) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))]))))) (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.ifElse (.binop .lt (.field (.var "p") "version") (.int 5)) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.int 63)) .nop) (.seq (.assignField (.var "p") "error" (.int 1)) (.ret .void))) .nop) (.seq (.assignLocal "slice" (.var "v")) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 58) (.var "flag"))) .nop) (.seq (.exprStmt (.call "w_object" [(.field (.var "slice") "start"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "slice") "stop"), (.var "p")])) (.seq (.exprStmt (.call "w_object" [(.field (.var "slice") "step"), (.var "p")])) (.exprStmt (.call "w_complete" [(.var "v"), (.var "p")])))))))) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "p") "ptr") (.field (.var "p") "end")) (.call "w_reserve" [(.var "p"), (.int 1)])) (.exprStmt (.binop .bor (.int 63) (.var "flag"))) .nop) (.assignField (.var "p") "error" (.int 1))))))))))))))) }

def c_Python_marshal_c_w_complex_object_L500_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_v : Nat) (a_flag : CVal) (o_p : Nat),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsLongAndOverflow" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "w_PyLong" [(CVal.ptr o_v), a_flag, (CVal.ptr o_p)] s_2.2; ((s_1.1).truthy = true → (CVal.null).truthy = false → ((evalBinOp .and (evalBinOp .shr s_2.1 (CVal.int 31)) (evalBinOp .ne (evalBinOp .shr s_2.1 (CVal.int 31)) (evalUnOp .neg (CVal.int 1))))).truthy = true → ((callCFuncHeap (c_Python_marshal_c_w_complex_object_L500_fn (fuel + 2)) [(CVal.ptr o_v), a_flag, (CVal.ptr o_p)] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_marshal_c_w_complex_object_L500_fn (fuel + 2)) [(CVal.ptr o_v), a_flag, (CVal.ptr o_p)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsLongAndOverflow" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "w_reserve" [(CVal.ptr o_p), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "w_long" [s_2.1, (CVal.ptr o_p)] s_3.2; ((s_1.1).truthy = true → (CVal.null).truthy = false → ((evalBinOp .and (evalBinOp .shr s_2.1 (CVal.int 31)) (evalBinOp .ne (evalBinOp .shr s_2.1 (CVal.int 31)) (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .or (evalBinOp .ne (s_2.2.fields o_p "ptr") (s_2.2.fields o_p "end")) s_3.1)).truthy = true → ((callCFuncHeap (c_Python_marshal_c_w_complex_object_L500_fn (fuel + 2)) [(CVal.ptr o_v), a_flag, (CVal.ptr o_p)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_marshal_c_w_complex_object_L500_fn (fuel + 2)) [(CVal.ptr o_v), a_flag, (CVal.ptr o_p)] h).exc = (s_4.2).exc)))

theorem c_Python_marshal_c_w_complex_object_L500_thm : c_Python_marshal_c_w_complex_object_L500_spec := by unfold c_Python_marshal_c_w_complex_object_L500_spec c_Python_marshal_c_w_complex_object_L500_fn; c_wp_v3

/-- Mirror of `Python/marshal.c:1886-1904` (`PyMarshal_ReadObjectFromFile`). -/
def c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_fn : CFunc :=
  { name := "PyMarshal_ReadObjectFromFile"
    pyFile := "Python/marshal.c"
    lineStart := 1886
    lineEnd := 1904
    params := ["fp"]
    body := (.seq (.assignField (.var "rf") "allow_code" (.int 1)) (.seq (.assignField (.var "rf") "fp" (.var "fp")) (.seq (.assignField (.var "rf") "readable" (.int 0)) (.seq (.assignField (.var "rf") "depth" (.int 0)) (.seq (.assignField (.var "rf") "ptr" (.int 0)) (.seq (.assignField (.var "rf") "buf" (.int 0)) (.seq (.assignField (.var "rf") "refs" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "rf") "refs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "read_object" [(.unop .addr (.var "rf"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "rf") "refs")])) (.seq (.ifElse (.binop .ne (.field (.var "rf") "buf") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.field (.var "rf") "buf")])) .nop) (.ret (.var "result"))))))))))))) }

def c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" (CVal.int 1)) CVal.null "fp" a_fp) CVal.null "readable" (CVal.int 0)) CVal.null "depth" (CVal.int 0)) CVal.null "ptr" (CVal.int 0)) CVal.null "buf" (CVal.int 0)); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "refs" s_1.1) CVal.null "refs") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_fn [a_fp] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" (CVal.int 1)) CVal.null "fp" a_fp) CVal.null "readable" (CVal.int 0)) CVal.null "depth" (CVal.int 0)) CVal.null "ptr" (CVal.int 0)) CVal.null "buf" (CVal.int 0)); let s_2 := defaultCEnv "read_object" [(evalUnOp .addr CVal.null)] (setFieldVal s_1.2 CVal.null "refs" s_1.1); let s_3 := defaultCEnv "Py_DECREF" [(fieldVal s_2.2 CVal.null "refs")] s_2.2; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "refs" s_1.1) CVal.null "refs") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 CVal.null "buf") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_fn [a_fp] h = s_2.1)))

theorem c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_thm : c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_spec := by unfold c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_spec c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_fn; c_wp_v3

/-- Mirror of `Python/marshal.c:1907-1926` (`PyMarshal_ReadObjectFromString`). -/
def c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_fn : CFunc :=
  { name := "PyMarshal_ReadObjectFromString"
    pyFile := "Python/marshal.c"
    lineStart := 1907
    lineEnd := 1926
    params := ["str", "len"]
    body := (.seq (.assignField (.var "rf") "allow_code" (.int 1)) (.seq (.assignField (.var "rf") "fp" (.int 0)) (.seq (.assignField (.var "rf") "readable" (.int 0)) (.seq (.assignField (.var "rf") "ptr" (.var "str")) (.seq (.assignField (.var "rf") "end" (.binop .add (.var "str") (.var "len"))) (.seq (.assignField (.var "rf") "buf" (.int 0)) (.seq (.assignField (.var "rf") "depth" (.int 0)) (.seq (.assignField (.var "rf") "refs" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "rf") "refs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "read_object" [(.unop .addr (.var "rf"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "rf") "refs")])) (.seq (.ifElse (.binop .ne (.field (.var "rf") "buf") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.field (.var "rf") "buf")])) .nop) (.ret (.var "result")))))))))))))) }

def c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" (CVal.int 1)) CVal.null "fp" (CVal.int 0)) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" a_str) CVal.null "end" (evalBinOp .add a_str a_len)) CVal.null "buf" (CVal.int 0)) CVal.null "depth" (CVal.int 0)); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "refs" s_1.1) CVal.null "refs") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_fn [a_str, a_len] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal h CVal.null "allow_code" (CVal.int 1)) CVal.null "fp" (CVal.int 0)) CVal.null "readable" (CVal.int 0)) CVal.null "ptr" a_str) CVal.null "end" (evalBinOp .add a_str a_len)) CVal.null "buf" (CVal.int 0)) CVal.null "depth" (CVal.int 0)); let s_2 := defaultCEnv "read_object" [(evalUnOp .addr CVal.null)] (setFieldVal s_1.2 CVal.null "refs" s_1.1); let s_3 := defaultCEnv "Py_DECREF" [(fieldVal s_2.2 CVal.null "refs")] s_2.2; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "refs" s_1.1) CVal.null "refs") (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 CVal.null "buf") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_fn [a_str, a_len] h = s_2.1)))

theorem c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_thm : c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_spec := by unfold c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_spec c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_fn; c_wp_v3

/-- Mirror of `Python/mystrtoul.c:269-297` (`PyOS_strtol`). -/
def c_Python_mystrtoul_c_PyOS_strtol_L269_fn (fuel : Nat) : CFunc :=
  { name := "PyOS_strtol"
    pyFile := "Python/mystrtoul.c"
    lineStart := 269
    lineEnd := 297
    params := ["str", "ptr", "base"]
    body := (.seq (.whileLoop fuel (.binop .and (.unop .deref (.var "str")) (.binop .band (.index (.var "_Py_ctype_table") (.binop .band (.unop .deref (.var "str")) (.int 255))) (.int 8))) (.assignLocal "str" (.binop .add (.var "str") (.int 1)))) (.seq (.assignLocal "sign" (.unop .deref (.var "str"))) (.seq (.ifElse (.binop .or (.binop .eq (.var "sign") (.int 43)) (.binop .eq (.var "sign") (.int 45))) (.assignLocal "str" (.binop .add (.var "str") (.int 1))) .nop) (.seq (.callAssign "uresult" "PyOS_strtoul" [(.var "str"), (.var "ptr"), (.var "base")]) (.seq (.ifElse (.binop .le (.var "uresult") (.int 9223372036854775807)) (.seq (.assignLocal "result" (.var "uresult")) (.ifElse (.binop .eq (.var "sign") (.int 45)) (.assignLocal "result" (.unop .neg (.var "result"))) .nop)) (.ifElse (.binop .and (.binop .eq (.var "sign") (.int 45)) (.binop .eq (.var "uresult") (.binop .sub (.int 0) (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1))))) (.assignLocal "result" (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1))) (.seq (.exprStmt (.int 34)) (.assignLocal "result" (.int 9223372036854775807))))) (.ret (.var "result"))))))) }

def c_Python_mystrtoul_c_PyOS_strtol_L269_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_str : CVal) (a_ptr : CVal) (a_base : CVal),
    (let s_1 := defaultCEnv "PyOS_strtoul" [a_str, a_ptr, a_base] h; (((evalBinOp .and (evalUnOp .deref a_str) (evalBinOp .band (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_str) (CVal.int 255))) (CVal.int 8)))).truthy = false → ((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_str) (CVal.int 43)) (evalBinOp .eq (evalUnOp .deref a_str) (CVal.int 45)))).truthy = false → ((evalBinOp .le s_1.1 (CVal.int 9223372036854775807))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_str) (CVal.int 45))).truthy = false → (callCFuncRet (c_Python_mystrtoul_c_PyOS_strtol_L269_fn (fuel + 2)) [a_str, a_ptr, a_base] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyOS_strtoul" [a_str, a_ptr, a_base] h; (((evalBinOp .and (evalUnOp .deref a_str) (evalBinOp .band (indexVal h CVal.null (evalBinOp .band (evalUnOp .deref a_str) (CVal.int 255))) (CVal.int 8)))).truthy = false → ((evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_str) (CVal.int 43)) (evalBinOp .eq (evalUnOp .deref a_str) (CVal.int 45)))).truthy = false → ((evalBinOp .le s_1.1 (CVal.int 9223372036854775807))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_str) (CVal.int 45))).truthy = true → (callCFuncRet (c_Python_mystrtoul_c_PyOS_strtol_L269_fn (fuel + 2)) [a_str, a_ptr, a_base] h = (evalUnOp .neg s_1.1))))

theorem c_Python_mystrtoul_c_PyOS_strtol_L269_thm : c_Python_mystrtoul_c_PyOS_strtol_L269_spec := by unfold c_Python_mystrtoul_c_PyOS_strtol_L269_spec c_Python_mystrtoul_c_PyOS_strtol_L269_fn; c_wp_v3

/-- Mirror of `Python/object_stack.c:37-45` (`_PyObjectStack_Clear`). -/
def c_Python_object_stack_c__PyObjectStack_Clear_L37_fn (fuel : Nat) : CFunc :=
  { name := "_PyObjectStack_Clear"
    pyFile := "Python/object_stack.c"
    lineStart := 37
    lineEnd := 45
    params := ["queue"]
    body := (.whileLoop fuel (.binop .ne (.field (.var "queue") "head") (.int 0)) (.seq (.assignLocal "buf" (.field (.var "queue") "head")) (.seq (.assignField (.var "buf") "n" (.int 0)) (.seq (.assignField (.var "queue") "head" (.field (.var "buf") "prev")) (.exprStmt (.call "_PyObjectStackChunk_Free" [(.var "buf")])))))) }

def c_Python_object_stack_c__PyObjectStack_Clear_L37_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_queue : Nat),
    (((evalBinOp .ne (h.fields o_queue "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_object_stack_c__PyObjectStack_Clear_L37_fn (fuel + 2)) [(CVal.ptr o_queue)] h) = h)) ∧
    (let s_1 := defaultCEnv "_PyObjectStackChunk_Free" [(h.fields o_queue "head")] ((setFieldVal h (h.fields o_queue "head") "n" (CVal.int 0)).setField o_queue "head" (fieldVal (setFieldVal h (h.fields o_queue "head") "n" (CVal.int 0)) (h.fields o_queue "head") "prev")); (((evalBinOp .ne (h.fields o_queue "head") (CVal.int 0))).truthy = true → ((evalBinOp .ne (s_1.2.fields o_queue "head") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Python_object_stack_c__PyObjectStack_Clear_L37_fn (fuel + 2)) [(CVal.ptr o_queue)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_object_stack_c__PyObjectStack_Clear_L37_fn (fuel + 2)) [(CVal.ptr o_queue)] h).exc = (s_1.2).exc)))

theorem c_Python_object_stack_c__PyObjectStack_Clear_L37_thm : c_Python_object_stack_c__PyObjectStack_Clear_L37_spec := by unfold c_Python_object_stack_c__PyObjectStack_Clear_L37_spec c_Python_object_stack_c__PyObjectStack_Clear_L37_fn; c_wp_v3

/-- Mirror of `Python/optimizer.c:611-622` (`compute_branch_penalty`). -/
def c_Python_optimizer_c_compute_branch_penalty_L611_fn : CFunc :=
  { name := "compute_branch_penalty"
    pyFile := "Python/optimizer.c"
    lineStart := 611
    lineEnd := 622
    params := ["history"]
    body := (.seq (.assignLocal "branch_taken" (.binop .band (.var "history") (.int 1))) (.seq (.callAssign "taken_count" "_Py_popcount32" [(.var "history")]) (.seq (.assignLocal "on_trace_count" (.ite (.var "branch_taken") (.var "taken_count") (.binop .sub (.int 16) (.var "taken_count")))) (.seq (.assignLocal "off_trace" (.binop .sub (.int 16) (.var "on_trace_count"))) (.seq (.assignLocal "penalty" (.binop .div (.binop .mul (.var "off_trace") (.binop .div (.binop .sub (.binop .sub (.int 2500) (.binop .div (.int 2500) (.int 40))) (.binop .mul (.binop .div (.binop .div (.int 2500) (.int 2)) (.int 14)) (.int 6))) (.int 14))) (.int 8))) (.seq (.ifElse (.binop .gt (.var "penalty") (.binop .div (.binop .sub (.binop .sub (.int 2500) (.binop .div (.int 2500) (.int 40))) (.binop .mul (.binop .div (.binop .div (.int 2500) (.int 2)) (.int 14)) (.int 6))) (.int 14))) (.assignLocal "penalty" (.binop .div (.binop .sub (.binop .sub (.int 2500) (.binop .div (.int 2500) (.int 40))) (.binop .mul (.binop .div (.binop .div (.int 2500) (.int 2)) (.int 14)) (.int 6))) (.int 14))) .nop) (.ret (.var "penalty")))))))) }

def c_Python_optimizer_c_compute_branch_penalty_L611_spec : Prop :=
  ∀ (h : CHeap) (a_history : CVal),
    (let s_1 := defaultCEnv "_Py_popcount32" [a_history] h; (((evalBinOp .gt (evalBinOp .div (evalBinOp .mul (evalBinOp .sub (CVal.int 16) (cond ((evalBinOp .band a_history (CVal.int 1))).truthy s_1.1 (evalBinOp .sub (CVal.int 16) s_1.1))) (evalBinOp .div (evalBinOp .sub (evalBinOp .sub (CVal.int 2500) (evalBinOp .div (CVal.int 2500) (CVal.int 40))) (evalBinOp .mul (evalBinOp .div (evalBinOp .div (CVal.int 2500) (CVal.int 2)) (CVal.int 14)) (CVal.int 6))) (CVal.int 14))) (CVal.int 8)) (evalBinOp .div (evalBinOp .sub (evalBinOp .sub (CVal.int 2500) (evalBinOp .div (CVal.int 2500) (CVal.int 40))) (evalBinOp .mul (evalBinOp .div (evalBinOp .div (CVal.int 2500) (CVal.int 2)) (CVal.int 14)) (CVal.int 6))) (CVal.int 14)))).truthy = true → (callCFuncRet c_Python_optimizer_c_compute_branch_penalty_L611_fn [a_history] h = (evalBinOp .div (evalBinOp .sub (evalBinOp .sub (CVal.int 2500) (evalBinOp .div (CVal.int 2500) (CVal.int 40))) (evalBinOp .mul (evalBinOp .div (evalBinOp .div (CVal.int 2500) (CVal.int 2)) (CVal.int 14)) (CVal.int 6))) (CVal.int 14)))))

theorem c_Python_optimizer_c_compute_branch_penalty_L611_thm : c_Python_optimizer_c_compute_branch_penalty_L611_spec := by unfold c_Python_optimizer_c_compute_branch_penalty_L611_spec c_Python_optimizer_c_compute_branch_penalty_L611_fn; c_wp_v3

/-- Mirror of `Python/optimizer.c:1155-1236` (`_PyJit_TryInitializeTracing`). -/
def c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_fn (fuel : Nat) : CFunc :=
  { name := "_PyJit_TryInitializeTracing"
    pyFile := "Python/optimizer.c"
    lineStart := 1155
    lineEnd := 1236
    params := ["tstate", "frame", "curr_instr", "start_instr", "close_loop_instr", "stack_pointer", "chain_depth", "exit", "oparg", "current_executor"]
    body := (.seq (.assignLocal "_tstate" (.var "tstate")) (.seq (.ifElse (.binop .eq (.field (.var "_tstate") "jit_tracer_state") (.int 0)) (.seq (.assignField (.var "_tstate") "jit_tracer_state" (.call "_PyObject_VirtualAlloc" [(.opaque "sizeof__PyJitTracerState" [])])) (.seq (.ifElse (.binop .eq (.field (.var "_tstate") "jit_tracer_state") (.int 0)) (.ret (.int 0)) .nop) (.assignField (.field (.var "_tstate") "jit_tracer_state") "is_tracing" (.int 0)))) .nop) (.seq (.assignLocal "tracer" (.field (.var "_tstate") "jit_tracer_state")) (.seq (.ifElse (.field (.var "tracer") "is_tracing") (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.var "oparg") (.int 65535)) (.ret (.int 0)) .nop) (.seq (.callAssign "func" "PyStackRef_AsPyObjectBorrow" [(.field (.var "frame") "f_funcobj")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "func") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyFunction_Type"))]))) (.ret (.int 0)) .nop) (.seq (.callAssign "code" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.assignLocal "trace" (.unop .addr (.field (.var "tracer") "code_buffer"))) (.seq (.exprStmt (.call "uop_buffer_init" [(.var "trace"), (.unop .addr (.index (.field (.var "tracer") "uop_array") (.int 0))), (.binop .add (.int 2500) (.int 10))])) (.seq (.assignLocal "ts" (.unop .addr (.field (.var "tracer") "translator_state"))) (.seq (.assignField (.var "ts") "fitness" (.field (.field (.field (.var "tstate") "interp") "opt_config") "fitness_initial")) (.seq (.assignField (.var "ts") "frame_depth" (.int 0)) (.seq (.exprStmt (.call "add_to_trace" [(.var "tracer"), (.int 618), (.int 0), (.var "start_instr"), (.binop .sub (.var "start_instr") (.field (.var "code") "co_code_adaptive"))])) (.seq (.exprStmt (.call "add_to_trace" [(.var "tracer"), (.int 574), (.int 0), (.int 0), (.int 0)])) (.seq (.assignField (.field (.var "tracer") "initial_state") "start_instr" (.var "start_instr")) (.seq (.assignField (.field (.var "tracer") "initial_state") "close_loop_instr" (.var "close_loop_instr")) (.seq (.assignField (.field (.var "tracer") "initial_state") "code" (.call "__cwp_Py_NewRef" [(.var "code")])) (.seq (.assignField (.field (.var "tracer") "initial_state") "func" (.call "__cwp_Py_NewRef" [(.var "func")])) (.seq (.assignField (.field (.var "tracer") "initial_state") "executor" (.call "__cwp_Py_XNewRef" [(.var "current_executor")])) (.seq (.assignField (.field (.var "tracer") "initial_state") "exit" (.var "exit")) (.seq (.assignField (.field (.var "tracer") "initial_state") "stack_depth" (.binop .sub (.var "stack_pointer") (.call "_PyFrame_Stackbase" [(.var "frame")]))) (.seq (.assignField (.field (.var "tracer") "initial_state") "chain_depth" (.var "chain_depth")) (.seq (.assignField (.field (.var "tracer") "prev_state") "instr_code" (.call "__cwp_Py_NewRef" [(.call "_PyFrame_GetCode" [(.var "frame")])])) (.seq (.assignField (.field (.var "tracer") "prev_state") "instr" (.var "curr_instr")) (.seq (.assignField (.field (.var "tracer") "prev_state") "instr_frame" (.var "frame")) (.seq (.assignField (.field (.var "tracer") "prev_state") "instr_oparg" (.var "oparg")) (.seq (.assignField (.field (.var "tracer") "prev_state") "instr_stacklevel" (.field (.field (.var "tracer") "initial_state") "stack_depth")) (.seq (.assignField (.field (.var "tracer") "prev_state") "recorded_count" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 3)) (.seq (.assignIndex (.field (.field (.var "tracer") "prev_state") "recorded_values") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "record_entry" (.unop .addr (.index (.var "_PyOpcode_RecordEntries") (.field (.field (.var "curr_instr") "op") "code")))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "record_entry") "count")) (.seq (.seq (.assignLocal "record_func" (.index (.var "_PyOpcode_RecordFunctions") (.index (.field (.var "record_entry") "indices") (.var "i")))) (.exprStmt (.call "record_func" [(.var "frame"), (.var "stack_pointer"), (.var "oparg"), (.unop .addr (.index (.field (.field (.var "tracer") "prev_state") "recorded_values") (.var "i")))]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.field (.var "tracer") "prev_state") "recorded_count" (.field (.var "record_entry") "count")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.field (.field (.var "curr_instr") "op") "code") (.int 181)) (.binop .eq (.field (.field (.var "curr_instr") "op") "code") (.int 201))) (.binop .ne (.var "exit") (.int 0)))])) (.seq (.assignField (.field (.var "tracer") "initial_state") "jump_backward_instr" (.var "curr_instr")) (.seq (.assignField (.var "tracer") "is_tracing" (.int 1)) (.ret (.int 1)))))))))))))))))))))))))))))))))))))) }

def c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (o_frame : Nat) (o_curr_instr : Nat) (a_start_instr : CVal) (a_close_loop_instr : CVal) (a_stack_pointer : CVal) (a_chain_depth : CVal) (a_exit : CVal) (a_oparg : CVal) (a_current_executor : CVal),
    (let s_1 := defaultCEnv "_PyObject_VirtualAlloc" [(CVal.opaque "sizeof__PyJitTracerState" [])] h; (((evalBinOp .eq (h.fields o_tstate "jit_tracer_state") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((s_1.2.setField o_tstate "jit_tracer_state" s_1.1).fields o_tstate "jit_tracer_state") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_fn (fuel + 2)) [(CVal.ptr o_tstate), (CVal.ptr o_frame), (CVal.ptr o_curr_instr), a_start_instr, a_close_loop_instr, a_stack_pointer, a_chain_depth, a_exit, a_oparg, a_current_executor] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_VirtualAlloc" [(CVal.opaque "sizeof__PyJitTracerState" [])] h; (((evalBinOp .eq (h.fields o_tstate "jit_tracer_state") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((s_1.2.setField o_tstate "jit_tracer_state" s_1.1).fields o_tstate "jit_tracer_state") (CVal.int 0))).truthy = false → ((fieldVal (setFieldVal (s_1.2.setField o_tstate "jit_tracer_state" s_1.1) ((s_1.2.setField o_tstate "jit_tracer_state" s_1.1).fields o_tstate "jit_tracer_state") "is_tracing" (CVal.int 0)) ((setFieldVal (s_1.2.setField o_tstate "jit_tracer_state" s_1.1) ((s_1.2.setField o_tstate "jit_tracer_state" s_1.1).fields o_tstate "jit_tracer_state") "is_tracing" (CVal.int 0)).fields o_tstate "jit_tracer_state") "is_tracing")).truthy = true → (callCFuncRet (c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_fn (fuel + 2)) [(CVal.ptr o_tstate), (CVal.ptr o_frame), (CVal.ptr o_curr_instr), a_start_instr, a_close_loop_instr, a_stack_pointer, a_chain_depth, a_exit, a_oparg, a_current_executor] h = (CVal.int 0))))

theorem c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_thm : c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_spec := by unfold c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_spec c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_fn; c_wp_v3

/-- Mirror of `Python/optimizer.c:1879-1892` (`_PyExecutor_ClearExit`). -/
def c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn : CFunc :=
  { name := "_PyExecutor_ClearExit"
    pyFile := "Python/optimizer.c"
    lineStart := 1879
    lineEnd := 1892
    params := ["exit"]
    body := (.seq (.ifElse (.binop .eq (.var "exit") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "old" (.field (.var "exit") "executor")) (.seq (.ifElse (.field (.var "exit") "is_dynamic") (.assignField (.var "exit") "executor" (.call "_PyExecutor_GetColdDynamicExecutor" [])) (.assignField (.var "exit") "executor" (.call "_PyExecutor_GetColdExecutor" []))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "old")]))))) }

def c_Python_optimizer_c__PyExecutor_ClearExit_L1879_spec : Prop :=
  ∀ (h : CHeap) (o_exit : Nat),
    (((evalBinOp .eq (CVal.ptr o_exit) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn [(CVal.ptr o_exit)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_PyExecutor_GetColdDynamicExecutor" [] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [(h.fields o_exit "executor")] (s_1.2.setField o_exit "executor" s_1.1); (((evalBinOp .eq (CVal.ptr o_exit) (CVal.int 0))).truthy = false → ((h.fields o_exit "is_dynamic")).truthy = true → ((callCFuncHeap c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn [(CVal.ptr o_exit)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn [(CVal.ptr o_exit)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyExecutor_GetColdExecutor" [] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [(h.fields o_exit "executor")] (s_1.2.setField o_exit "executor" s_1.1); (((evalBinOp .eq (CVal.ptr o_exit) (CVal.int 0))).truthy = false → ((h.fields o_exit "is_dynamic")).truthy = false → ((callCFuncHeap c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn [(CVal.ptr o_exit)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn [(CVal.ptr o_exit)] h).exc = (s_2.2).exc)))

theorem c_Python_optimizer_c__PyExecutor_ClearExit_L1879_thm : c_Python_optimizer_c__PyExecutor_ClearExit_L1879_spec := by unfold c_Python_optimizer_c__PyExecutor_ClearExit_L1879_spec c_Python_optimizer_c__PyExecutor_ClearExit_L1879_fn; c_wp_v3

/-- Mirror of `Python/optimizer.c:1954-1988` (`_Py_Executors_InvalidateDependency`). -/
def c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_fn (fuel : Nat) : CFunc :=
  { name := "_Py_Executors_InvalidateDependency"
    pyFile := "Python/optimizer.c"
    lineStart := 1954
    lineEnd := 1988
    params := ["interp", "obj", "is_invalidation"]
    body := (.seq (.exprStmt (.call "_Py_BloomFilter_Init" [(.unop .addr (.var "obj_filter"))])) (.seq (.exprStmt (.call "_Py_BloomFilter_Add" [(.unop .addr (.var "obj_filter")), (.var "obj")])) (.seq (.callAssign "invalidate" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "invalidate") (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "interp") "executor_count")) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.index (.field (.var "interp") "executor_ptrs") (.var "i")) "vm_data") "valid")])) (.ifElse (.binop .and (.call "bloom_filter_may_contain" [(.unop .addr (.index (.field (.var "interp") "executor_blooms") (.var "i"))), (.unop .addr (.var "obj_filter"))]) (.call "PyList_Append" [(.var "invalidate"), (.index (.field (.var "interp") "executor_ptrs") (.var "i"))])) .nop .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.var "invalidate")])) (.seq (.seq (.callAssign "exec" "__cwp_PyList_GET_ITEM" [(.var "invalidate"), (.var "i")]) (.seq (.exprStmt (.call "executor_invalidate" [(.var "exec")])) (.ifElse (.var "is_invalidation") (.seq (.callAssign "s" "_PyThreadState_GetStatsFast" []) (.ifElse (.binop .ne (.var "s") (.int 0)) (.assignField (.field (.var "s") "optimization_stats") "executors_invalidated" (.binop .add (.field (.field (.var "s") "optimization_stats") "executors_invalidated") (.int 1))) .nop)) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "invalidate")])) (.seq (.ret .void) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "invalidate")])) (.exprStmt (.call "_Py_Executors_InvalidateAll" [(.var "interp"), (.var "is_invalidation")])))))))))))) }

def c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_obj : CVal) (a_is_invalidation : CVal),
    (let s_1 := defaultCEnv "_Py_BloomFilter_Init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_BloomFilter_Add" [(evalUnOp .addr CVal.null), a_obj] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_3.1] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_interp "executor_count"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_4.1)).truthy = false → (callCFuncRet (c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_fn (fuel + 2)) [(CVal.ptr o_interp), a_obj, a_is_invalidation] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_BloomFilter_Init" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_BloomFilter_Add" [(evalUnOp .addr CVal.null), a_obj] s_1.2; let s_3 := defaultCEnv "PyList_New" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_3.1] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_3.2.fields o_interp "executor_count"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_4.1)).truthy = false → (callCFuncRet (c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_fn (fuel + 2)) [(CVal.ptr o_interp), a_obj, a_is_invalidation] h = CVal.void)))

theorem c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_thm : c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_spec := by unfold c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_spec c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_fn; c_wp_v3

/-- Mirror of `Python/optimizer.c:2012-2044` (`_Py_Executors_InvalidateCold`). -/
def c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_fn (fuel : Nat) : CFunc :=
  { name := "_Py_Executors_InvalidateCold"
    pyFile := "Python/optimizer.c"
    lineStart := 2012
    lineEnd := 2044
    params := ["interp"]
    body := (.seq (.callAssign "invalidate" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "invalidate") (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "interp") "executor_count")) (.seq (.seq (.assignLocal "exec" (.index (.field (.var "interp") "executor_ptrs") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.var "exec") "vm_data") "valid")])) (.ifElse (.binop .and (.field (.field (.var "exec") "vm_data") "cold") (.binop .lt (.call "PyList_Append" [(.var "invalidate"), (.var "exec")]) (.int 0))) .nop (.assignField (.field (.var "exec") "vm_data") "cold" (.int 1))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.var "invalidate")])) (.seq (.seq (.callAssign "exec" "__cwp_PyList_GET_ITEM" [(.var "invalidate"), (.var "i")]) (.exprStmt (.call "executor_invalidate" [(.var "exec")]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "invalidate")])) (.seq (.ret .void) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "invalidate")])) (.exprStmt (.call "_Py_Executors_InvalidateAll" [(.var "interp"), (.int 0)])))))))))) }

def c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_interp "executor_count"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_fn (fuel + 2)) [(CVal.ptr o_interp)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "__cwp_PyList_GET_SIZE" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_interp "executor_count"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_fn (fuel + 2)) [(CVal.ptr o_interp)] h = CVal.void)))

theorem c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_thm : c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_spec := by unfold c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_spec c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_fn; c_wp_v3

/-- Mirror of `Python/optimizer_analysis.c:321-334` (`check_stack_bounds`). -/
def c_Python_optimizer_analysis_c_check_stack_bounds_L321_fn : CFunc :=
  { name := "check_stack_bounds"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 321
    lineEnd := 334
    params := ["ctx", "stack_pointer", "offset", "opcode"]
    body := (.seq (.assignLocal "stack_level" (.binop .sub (.binop .add (.var "stack_pointer") (.var "offset")) (.field (.field (.var "ctx") "frame") "stack"))) (.seq (.assignLocal "should_check" (.binop .or (.binop .or (.binop .or (.unop .not (.binop .eq (.field (.field (.var "ctx") "frame") "code") (.unop .addr (.var "_Py_InitCleanup")))) (.binop .eq (.var "opcode") (.int 608))) (.binop .eq (.var "opcode") (.int 32))) (.binop .eq (.var "opcode") (.int 655)))) (.seq (.ifElse (.binop .and (.var "should_check") (.binop .or (.binop .lt (.var "stack_level") (.int 0)) (.binop .gt (.var "stack_level") (.binop .add (.field (.field (.var "ctx") "frame") "stack_len") (.int 3))))) (.seq (.assignField (.var "ctx") "contradiction" (.int 1)) (.seq (.assignField (.var "ctx") "done" (.int 1)) (.ret (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Python_optimizer_analysis_c_check_stack_bounds_L321_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_stack_pointer : CVal) (a_offset : CVal) (a_opcode : CVal),
    (((evalBinOp .and (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalUnOp .not (evalBinOp .eq (fieldVal h (h.fields o_ctx "frame") "code") (evalUnOp .addr CVal.null))) (evalBinOp .eq a_opcode (CVal.int 608))) (evalBinOp .eq a_opcode (CVal.int 32))) (evalBinOp .eq a_opcode (CVal.int 655))) (evalBinOp .or (evalBinOp .lt (evalBinOp .sub (evalBinOp .add a_stack_pointer a_offset) (fieldVal h (h.fields o_ctx "frame") "stack")) (CVal.int 0)) (evalBinOp .gt (evalBinOp .sub (evalBinOp .add a_stack_pointer a_offset) (fieldVal h (h.fields o_ctx "frame") "stack")) (evalBinOp .add (fieldVal h (h.fields o_ctx "frame") "stack_len") (CVal.int 3)))))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_check_stack_bounds_L321_fn [(CVal.ptr o_ctx), a_stack_pointer, a_offset, a_opcode] h = (CVal.int 0)))

theorem c_Python_optimizer_analysis_c_check_stack_bounds_L321_thm : c_Python_optimizer_analysis_c_check_stack_bounds_L321_spec := by unfold c_Python_optimizer_analysis_c_check_stack_bounds_L321_spec c_Python_optimizer_analysis_c_check_stack_bounds_L321_fn; c_wp_v3

/-- Mirror of `Python/optimizer_analysis.c:371-394` (`optimize_dict_known_hash`). -/
def c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_fn : CFunc :=
  { name := "optimize_dict_known_hash"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 371
    lineEnd := 394
    params := ["ctx", "dependencies", "this_instr", "sub", "opcode"]
    body := (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyUnicode_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyLong_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyBytes_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyFloat_Type"))])) (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyComplex_Type"))])) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "opcode"), (.int 0), (.call "PyObject_Hash" [(.var "sub")])])) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.assignLocal "hash" (.field (.var "sub") "ob_hash")) (.ifElse (.binop .ne (.var "hash") (.unop .neg (.int 1))) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "opcode"), (.int 0), (.var "hash")])) .nop)) (.ifElse (.binop .eq (.field (.call "__cwp_Py_TYPE" [(.var "sub")]) "tp_hash") (.field (.var "PyBaseObject_Type") "tp_hash")) (.seq (.callAssign "hash" "PyObject_Hash" [(.var "sub")]) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "opcode"), (.int 0), (.var "hash")])) (.exprStmt (.call "watch_type" [(.call "__cwp_Py_TYPE" [(.var "sub")]), (.var "dependencies")])))) .nop))) }

def c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_dependencies : CVal) (a_this_instr : CVal) (o_sub : Nat) (a_opcode : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] s_5.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_3.1) s_4.1) s_5.1)).truthy = false → (s_6.1).truthy = true → ((evalBinOp .ne (s_6.2.fields o_sub "ob_hash") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_fn [a_ctx, a_dependencies, a_this_instr, (CVal.ptr o_sub), a_opcode] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_fn [a_ctx, a_dependencies, a_this_instr, (CVal.ptr o_sub), a_opcode] h).exc = (s_6.2).exc)))

theorem c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_thm : c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_spec := by unfold c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_spec c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_fn; c_wp_v3

/-- Mirror of `Python/optimizer_symbols.c:1511-1550` (`_Py_uop_frame_pop`). -/
def c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_fn : CFunc :=
  { name := "_Py_uop_frame_pop"
    pyFile := "Python/optimizer_symbols.c"
    lineStart := 1511
    lineEnd := 1550
    params := ["ctx", "co"]
    body := (.seq (.assignLocal "frame" (.field (.var "ctx") "frame")) (.seq (.assignField (.field (.var "ctx") "stack") "used" (.field (.var "frame") "stack")) (.seq (.assignField (.field (.var "ctx") "locals") "used" (.field (.var "frame") "locals")) (.seq (.assignField (.var "ctx") "curr_frame_depth" (.binop .sub (.field (.var "ctx") "curr_frame_depth") (.int 1))) (.seq (.ifElse (.binop .ge (.field (.var "ctx") "curr_frame_depth") (.int 1)) (.seq (.assignField (.var "ctx") "frame" (.unop .addr (.index (.field (.var "ctx") "frames") (.binop .sub (.field (.var "ctx") "curr_frame_depth") (.int 1))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "ctx") "frame") "locals") (.int 0))])) (.ifElse (.binop .eq (.var "co") (.field (.field (.var "ctx") "frame") "code")) (.ret (.int 0)) (.assignField (.var "ctx") "curr_frame_depth" (.binop .sub (.field (.var "ctx") "curr_frame_depth") (.int 1)))))) .nop) (.seq (.callAssign "new_frame" "_Py_uop_frame_new" [(.var "ctx"), (.var "co"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "new_frame") (.int 0)) (.seq (.assignField (.var "ctx") "done" (.int 1)) (.ret (.int 1))) .nop) (.seq (.assignField (.var "ctx") "curr_frame_depth" (.binop .add (.field (.var "ctx") "curr_frame_depth") (.int 1))) (.seq (.assignField (.var "ctx") "frame" (.var "new_frame")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "ctx") "frame") "locals") (.int 0))])) (.ret (.int 0)))))))))))) }

def c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat) (a_co : CVal),
    (let s_1 := defaultCEnv "_Py_uop_frame_new" [(CVal.ptr o_ctx), a_co, (CVal.int 0), (CVal.int 0)] ((setFieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) ((setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")).fields o_ctx "locals") "used" (fieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) (h.fields o_ctx "frame") "locals")).setField o_ctx "curr_frame_depth" (evalBinOp .sub ((setFieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) ((setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")).fields o_ctx "locals") "used" (fieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) (h.fields o_ctx "frame") "locals")).fields o_ctx "curr_frame_depth") (CVal.int 1))); (((evalBinOp .ge (((setFieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) ((setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")).fields o_ctx "locals") "used" (fieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) (h.fields o_ctx "frame") "locals")).setField o_ctx "curr_frame_depth" (evalBinOp .sub ((setFieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) ((setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")).fields o_ctx "locals") "used" (fieldVal (setFieldVal h (h.fields o_ctx "stack") "used" (fieldVal h (h.fields o_ctx "frame") "stack")) (h.fields o_ctx "frame") "locals")).fields o_ctx "curr_frame_depth") (CVal.int 1))).fields o_ctx "curr_frame_depth") (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_fn [(CVal.ptr o_ctx), a_co] h = (CVal.int 1))))

theorem c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_thm : c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_spec := by unfold c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_spec c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_fn; c_wp_v3

/-- Mirror of `Python/pystrhex.c:10-22` (`_Py_hexlify_scalar`). -/
def c_Python_pystrhex_c__Py_hexlify_scalar_L10_fn (fuel : Nat) : CFunc :=
  { name := "_Py_hexlify_scalar"
    pyFile := "Python/pystrhex.c"
    lineStart := 10
    lineEnd := 22
    params := ["src", "dst", "len"]
    body := (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "c" (.index (.var "src") (.var "i"))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .shr (.var "c") (.int 4)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "c") (.int 15)))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) }

def c_Python_pystrhex_c__Py_hexlify_scalar_L10_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_src : Nat) (a_dst : CVal) (a_len : CVal),
    (((evalBinOp .lt (CVal.int 0) a_len)).truthy = false → ((callCFuncHeap (c_Python_pystrhex_c__Py_hexlify_scalar_L10_fn (fuel + 2)) [(CVal.ptr o_src), a_dst, a_len] h) = h)) ∧
    (((evalBinOp .lt (CVal.int 0) a_len)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_len)).truthy = false → ((callCFuncHeap (c_Python_pystrhex_c__Py_hexlify_scalar_L10_fn (fuel + 2)) [(CVal.ptr o_src), a_dst, a_len] h) = h))

theorem c_Python_pystrhex_c__Py_hexlify_scalar_L10_thm : c_Python_pystrhex_c__Py_hexlify_scalar_L10_spec := by unfold c_Python_pystrhex_c__Py_hexlify_scalar_L10_spec c_Python_pystrhex_c__Py_hexlify_scalar_L10_fn; c_wp_v3

/-- Mirror of `Python/pythonrun.c:697-768` (`_PyErr_PrintEx`). -/
def c_Python_pythonrun_c__PyErr_PrintEx_L697_fn : CFunc :=
  { name := "_PyErr_PrintEx"
    pyFile := "Python/pythonrun.c"
    lineStart := 697
    lineEnd := 768
    params := ["tstate", "set_sys_last_vars"]
    body := (.seq (.seq (.assignLocal "typ" (.int 0)) (.seq (.assignLocal "tb" (.int 0)) (.assignLocal "hook" (.int 0)))) (.seq (.exprStmt (.call "handle_system_exit" [])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) .nop .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "typ" "_Py_NewRef" [(.call "_Py_TYPE_impl" [(.var "exc")])]) (.seq (.callAssign "tb" "PyException_GetTraceback" [(.var "exc")]) (.seq (.ifElse (.binop .eq (.var "tb") (.int 0)) (.callAssign "tb" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) .nop) (.seq (.ifElse (.var "set_sys_last_vars") (.seq (.ifElse (.binop .lt (.call "_PySys_SetAttr" [(.unop .addr (.opaque "_Py_ID:last_exc" [])), (.var "exc")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) (.seq (.ifElse (.binop .lt (.call "_PySys_SetAttr" [(.unop .addr (.opaque "_Py_ID:last_type" [])), (.var "typ")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) (.seq (.ifElse (.binop .lt (.call "_PySys_SetAttr" [(.unop .addr (.opaque "_Py_ID:last_value" [])), (.var "exc")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) (.ifElse (.binop .lt (.call "_PySys_SetAttr" [(.unop .addr (.opaque "_Py_ID:last_traceback" [])), (.var "tb")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop)))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:excepthook" [])), (.unop .addr (.var "hook"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "tstate"), (.str "sys.excepthook"), (.str "OOOO"), (.ite (.var "hook") (.var "hook") (.unop .addr (.opaque "Py_None" []))), (.var "typ"), (.var "exc"), (.var "tb")]) (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_RuntimeError")]) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in audit hook")]))) .nop) (.seq (.ifElse (.var "hook") (.seq (.assignLocal "args" (.opaque "init_list" [(.var "typ"), (.var "exc"), (.var "tb")])) (.seq (.callAssign "result" "PyObject_Vectorcall" [(.var "hook"), (.var "args"), (.int 3), (.int 0)]) (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "handle_system_exit" [])) (.seq (.callAssign "exc2" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "fflush" [(.var "stdout")])) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "Error in sys.excepthook:\\n")])) (.seq (.exprStmt (.call "PyErr_DisplayException" [(.var "exc2")])) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "\\nOriginal exception was:\\n")])) (.seq (.exprStmt (.call "PyErr_DisplayException" [(.var "exc")])) (.exprStmt (.call "Py_DECREF" [(.var "exc2")])))))))))) (.exprStmt (.call "Py_DECREF" [(.var "result")]))))) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "sys.excepthook is missing\\n")])) (.exprStmt (.call "PyErr_DisplayException" [(.var "exc")])))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "hook")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "typ")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "exc")])) (.exprStmt (.call "Py_XDECREF" [(.var "tb")]))))))))))))))))) }

def c_Python_pythonrun_c__PyErr_PrintEx_L697_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_set_sys_last_vars : CVal),
    (let s_1 := defaultCEnv "handle_system_exit" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyException_GetTraceback" [s_2.1] s_4.2; let s_6 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_5.2; let s_7 := defaultCEnv "_PySys_SetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:last_exc" [])), s_2.1] s_6.2; let s_8 := defaultCEnv "_PyErr_Clear" [a_tstate] s_7.2; let s_9 := defaultCEnv "_PySys_SetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:last_type" [])), s_4.1] s_8.2; let s_10 := defaultCEnv "_PyErr_Clear" [a_tstate] s_9.2; let s_11 := defaultCEnv "_PySys_SetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:last_value" [])), s_2.1] s_10.2; let s_12 := defaultCEnv "_PyErr_Clear" [a_tstate] s_11.2; let s_13 := defaultCEnv "_PySys_SetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:last_traceback" [])), s_6.1] s_12.2; let s_14 := defaultCEnv "_PyErr_Clear" [a_tstate] s_13.2; let s_15 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:excepthook" [])), (evalUnOp .addr (CVal.int 0))] s_14.2; let s_16 := defaultCEnv "_PySys_Audit" [a_tstate, (CVal.str "sys.excepthook"), (CVal.str "OOOO"), (cond ((CVal.int 0)).truthy (CVal.int 0) (evalUnOp .addr (CVal.opaque "Py_None" []))), s_4.1, s_2.1, s_6.1] (s_15.2.setExc none); (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (a_set_sys_last_vars).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_11.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_13.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_15.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_16.1 (CVal.int 0))).truthy = false → ((CVal.int 0)).truthy = false → ((callCFuncHeap c_Python_pythonrun_c__PyErr_PrintEx_L697_fn [a_tstate, a_set_sys_last_vars] h).exc = none)))

theorem c_Python_pythonrun_c__PyErr_PrintEx_L697_thm : c_Python_pythonrun_c__PyErr_PrintEx_L697_spec := by unfold c_Python_pythonrun_c__PyErr_PrintEx_L697_spec c_Python_pythonrun_c__PyErr_PrintEx_L697_fn; c_wp_v3

/-- Mirror of `Python/pythonrun.c:1626-1672` (`_Py_SourceAsString`). -/
def c_Python_pythonrun_c__Py_SourceAsString_L1626_fn : CFunc :=
  { name := "_Py_SourceAsString"
    pyFile := "Python/pythonrun.c"
    lineStart := 1626
    lineEnd := 1672
    params := ["cmd", "funcname", "what", "cf", "cmd_copy"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "cmd")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.assignField (.var "cf") "cf_flags" (.binop .bor (.field (.var "cf") "cf_flags") (.int 2048))) (.seq (.callAssign "str" "PyUnicode_AsUTF8AndSize" [(.var "cmd"), (.unop .addr (.var "size"))]) (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop))) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "cmd")]), (.binop .shl (.int 1) (.int 27))]) (.seq (.callAssign "str" "PyBytes_AS_STRING" [(.var "cmd")]) (.callAssign "size" "PyBytes_GET_SIZE" [(.var "cmd")])) (.ifElse (.call "PyObject_TypeCheck" [(.var "cmd"), (.unop .addr (.var "PyByteArray_Type"))]) (.seq (.callAssign "str" "PyByteArray_AS_STRING" [(.var "cmd")]) (.callAssign "size" "PyByteArray_GET_SIZE" [(.var "cmd")])) (.ifElse (.binop .eq (.call "PyObject_GetBuffer" [(.var "cmd"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "PyBytes_FromStringAndSize" [(.field (.var "view") "buf"), (.field (.var "view") "len")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "cmd_copy")) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "str" "PyBytes_AS_STRING" [(.unop .deref (.var "cmd_copy"))]) (.callAssign "size" "PyBytes_GET_SIZE" [(.unop .deref (.var "cmd_copy"))]))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%s() arg 1 must be a %s object"), (.var "funcname"), (.var "what")])) (.ret (.int 0))))))) (.seq (.ifElse (.binop .ne (.call "strlen" [(.var "str")]) (.var "size")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SyntaxError"), (.str "source code string cannot contain null bytes")])) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.unop .deref (.var "cmd_copy")))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0)))) .nop) (.ret (.var "str"))))) }

def c_Python_pythonrun_c__Py_SourceAsString_L1626_spec : Prop :=
  ∀ (h : CHeap) (a_cmd : CVal) (a_funcname : CVal) (a_what : CVal) (o_cf : Nat) (a_cmd_copy : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_cmd, (evalUnOp .addr CVal.null)] (s_2.2.setField o_cf "cf_flags" (evalBinOp .bor (s_2.2.fields o_cf "cf_flags") (CVal.int 2048))); ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_SourceAsString_L1626_fn [a_cmd, a_funcname, a_what, (CVal.ptr o_cf), a_cmd_copy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_cmd, (evalUnOp .addr CVal.null)] (s_2.2.setField o_cf "cf_flags" (evalBinOp .bor (s_2.2.fields o_cf "cf_flags") (CVal.int 2048))); let s_4 := defaultCEnv "strlen" [s_3.1] s_3.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 CVal.null)).truthy = false → (callCFuncRet c_Python_pythonrun_c__Py_SourceAsString_L1626_fn [a_cmd, a_funcname, a_what, (CVal.ptr o_cf), a_cmd_copy] h = s_3.1)))

theorem c_Python_pythonrun_c__Py_SourceAsString_L1626_thm : c_Python_pythonrun_c__Py_SourceAsString_L1626_spec := by unfold c_Python_pythonrun_c__Py_SourceAsString_L1626_spec c_Python_pythonrun_c__Py_SourceAsString_L1626_fn; c_wp_v3

/-- Mirror of `Python/specialize.c:2351-2369` (`binary_op_extended_specialization`). -/
def c_Python_specialize_c_binary_op_extended_specialization_L2351_fn (fuel : Nat) : CFunc :=
  { name := "binary_op_extended_specialization"
    pyFile := "Python/specialize.c"
    lineStart := 2351
    lineEnd := 2369
    params := ["lhs", "rhs", "oparg", "descr"]
    body := (.seq (.assignLocal "n" (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof__PyBinaryOpSpecializationDescr" []))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "d" (.unop .addr (.index (.var "binaryop_extend_descrs") (.var "i")))) (.seq (.ifElse (.binop .ne (.field (.var "d") "oparg") (.var "oparg")) .nop .nop) (.seq (.assignLocal "match" (.ite (.binop .ne (.field (.var "d") "guard") (.int 0)) (.call "guard" [(.var "lhs"), (.var "rhs")]) (.binop .and (.binop .eq (.call "__cwp_Py_TYPE" [(.var "lhs")]) (.field (.var "d") "lhs_type")) (.binop .eq (.call "__cwp_Py_TYPE" [(.var "rhs")]) (.field (.var "d") "rhs_type"))))) (.ifElse (.var "match") (.seq (.exprStmt (.var "d")) (.ret (.int 1))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_specialize_c_binary_op_extended_specialization_L2351_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_lhs : Nat) (o_rhs : Nat) (a_oparg : CVal) (a_descr : CVal),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof__PyBinaryOpSpecializationDescr" [])))).truthy = false → (callCFuncRet (c_Python_specialize_c_binary_op_extended_specialization_L2351_fn (fuel + 2)) [(CVal.ptr o_lhs), (CVal.ptr o_rhs), a_oparg, a_descr] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "guard" [(CVal.ptr o_lhs), (CVal.ptr o_rhs)] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof__PyBinaryOpSpecializationDescr" [])))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h CVal.null (CVal.int 0))) "oparg") a_oparg)).truthy = true → ((cond ((evalBinOp .ne (fieldVal h (evalUnOp .addr (indexVal h CVal.null (CVal.int 0))) "guard") (CVal.int 0))).truthy s_1.1 (evalBinOp .and (evalBinOp .eq (h.fields o_lhs "__type__") (fieldVal h (evalUnOp .addr (indexVal h CVal.null (CVal.int 0))) "lhs_type")) (evalBinOp .eq (h.fields o_rhs "__type__") (fieldVal h (evalUnOp .addr (indexVal h CVal.null (CVal.int 0))) "rhs_type"))))).truthy = true → (callCFuncRet (c_Python_specialize_c_binary_op_extended_specialization_L2351_fn (fuel + 2)) [(CVal.ptr o_lhs), (CVal.ptr o_rhs), a_oparg, a_descr] h = (CVal.int 1))))

theorem c_Python_specialize_c_binary_op_extended_specialization_L2351_thm : c_Python_specialize_c_binary_op_extended_specialization_L2351_spec := by unfold c_Python_specialize_c_binary_op_extended_specialization_L2351_spec c_Python_specialize_c_binary_op_extended_specialization_L2351_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:980-1000` (`drop_class_free`). -/
def c_Python_symtable_c_drop_class_free_L980_fn : CFunc :=
  { name := "drop_class_free"
    pyFile := "Python/symtable.c"
    lineStart := 980
    lineEnd := 1000
    params := ["ste", "free"]
    body := (.seq (.callAssign "res" "PySet_Discard" [(.var "free"), (.unop .addr (.opaque "_Py_ID:__class__" []))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "res") (.assignField (.var "ste") "ste_needs_class_closure" (.int 1)) .nop) (.seq (.callAssign "res" "PySet_Discard" [(.var "free"), (.unop .addr (.opaque "_Py_ID:__classdict__" []))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "res") (.assignField (.var "ste") "ste_needs_classdict" (.int 1)) .nop) (.seq (.callAssign "res" "PySet_Discard" [(.var "free"), (.unop .addr (.opaque "_Py_ID:__conditional_annotations__" []))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "res") (.assignField (.var "ste") "ste_has_conditional_annotations" (.int 1)) .nop) (.ret (.int 1))))))))))) }

def c_Python_symtable_c_drop_class_free_L980_spec : Prop :=
  ∀ (h : CHeap) (o_ste : Nat) (a_free : CVal),
    (let s_1 := defaultCEnv "PySet_Discard" [a_free, (evalUnOp .addr (CVal.opaque "_Py_ID:__class__" []))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_drop_class_free_L980_fn [(CVal.ptr o_ste), a_free] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySet_Discard" [a_free, (evalUnOp .addr (CVal.opaque "_Py_ID:__class__" []))] h; let s_2 := defaultCEnv "PySet_Discard" [a_free, (evalUnOp .addr (CVal.opaque "_Py_ID:__classdict__" []))] (s_1.2.setField o_ste "ste_needs_class_closure" (CVal.int 1)); (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_drop_class_free_L980_fn [(CVal.ptr o_ste), a_free] h = (CVal.int 0))))

theorem c_Python_symtable_c_drop_class_free_L980_thm : c_Python_symtable_c_drop_class_free_L980_spec := by unfold c_Python_symtable_c_drop_class_free_L980_spec c_Python_symtable_c_drop_class_free_L980_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:1153-1344` (`analyze_block`). -/
def c_Python_symtable_c_analyze_block_L1153_fn (fuel : Nat) : CFunc :=
  { name := "analyze_block"
    pyFile := "Python/symtable.c"
    lineStart := 1153
    lineEnd := 1344
    params := ["ste", "bound", "free", "global", "type_params", "class_entry"]
    body := (.seq (.seq (.assignLocal "local" (.int 0)) (.seq (.assignLocal "scopes" (.int 0)) (.assignLocal "newbound" (.int 0)))) (.seq (.seq (.assignLocal "newglobal" (.int 0)) (.seq (.assignLocal "newfree" (.int 0)) (.assignLocal "inlined_cells" (.int 0)))) (.seq (.assignLocal "success" (.int 0)) (.seq (.assignLocal "pos" (.int 0)) (.seq (.callAssign "local" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "local")) .nop .nop) (.seq (.callAssign "scopes" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "scopes")) .nop .nop) (.seq (.callAssign "newglobal" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "newglobal")) .nop .nop) (.seq (.callAssign "newfree" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "newfree")) .nop .nop) (.seq (.callAssign "newbound" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "newbound")) .nop .nop) (.seq (.callAssign "inlined_cells" "PySet_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "inlined_cells")) .nop .nop) (.seq (.ifElse (.binop .eq (.field (.var "ste") "ste_type") (.int 1)) (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "newglobal"), (.var "global")]) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])) (.ifElse (.var "bound") (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "newbound"), (.var "bound")]) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])))) .nop)))) .nop) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.field (.var "ste") "ste_symbols"), (.unop .addr (.var "pos")), (.unop .addr (.var "name")), (.unop .addr (.var "v"))]) (.seq (.callAssign "flags" "PyLong_AsLong" [(.var "v")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "flags") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) .nop .nop) (.ifElse (.unop .not (.call "analyze_name" [(.var "ste"), (.var "scopes"), (.var "name"), (.var "flags"), (.var "bound"), (.var "local"), (.var "free")])) .nop .nop)))) (.seq (.ifElse (.binop .ne (.field (.var "ste") "ste_type") (.int 1)) (.seq (.ifElse (.call "_PyST_IsFunctionLike" [(.var "ste")]) (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "newbound"), (.var "local")]) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])))) .nop) (.seq (.ifElse (.var "bound") (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "newbound"), (.var "bound")]) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])))) .nop) (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "newglobal"), (.var "global")]) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])))))) (.seq (.ifElse (.binop .lt (.call "PySet_Add" [(.var "newbound"), (.unop .addr (.opaque "_Py_ID:__class__" []))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PySet_Add" [(.var "newbound"), (.unop .addr (.opaque "_Py_ID:__classdict__" []))]) (.int 0)) .nop .nop) (.ifElse (.binop .lt (.call "PySet_Add" [(.var "newbound"), (.unop .addr (.opaque "_Py_ID:__conditional_annotations__" []))]) (.int 0)) .nop .nop)))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "ste") "ste_children")])) (.seq (.seq (.assignLocal "child_free" (.int 0)) (.seq (.callAssign "c" "__cwp_PyList_GET_ITEM" [(.field (.var "ste") "ste_children"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.var "c") (.call "__cwp_Py_IS_TYPE" [(.var "c"), (.unop .addr (.var "PySTEntry_Type"))]))])) (.seq (.assignLocal "entry" (.var "c")) (.seq (.assignLocal "new_class_entry" (.int 0)) (.seq (.ifElse (.field (.var "entry") "ste_can_see_class_scope") (.ifElse (.binop .eq (.field (.var "ste") "ste_type") (.int 1)) (.assignLocal "new_class_entry" (.var "ste")) (.ifElse (.var "class_entry") (.assignLocal "new_class_entry" (.var "class_entry")) .nop)) .nop) (.seq (.assignLocal "inline_comp" (.binop .and (.binop .and (.field (.var "entry") "ste_comprehension") (.unop .not (.field (.var "entry") "ste_generator"))) (.unop .not (.field (.var "ste") "ste_can_see_class_scope")))) (.seq (.ifElse (.unop .not (.call "analyze_child_block" [(.var "entry"), (.var "newbound"), (.var "newfree"), (.var "newglobal"), (.var "type_params"), (.var "new_class_entry"), (.unop .addr (.var "child_free"))])) .nop .nop) (.seq (.ifElse (.var "inline_comp") (.seq (.ifElse (.unop .not (.call "inline_comprehension" [(.var "ste"), (.var "entry"), (.var "scopes"), (.var "child_free"), (.var "inlined_cells")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child_free")])) .nop) (.assignField (.var "entry") "ste_comp_inlined" (.int 1))) .nop) (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "newfree"), (.var "child_free")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child_free")])) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.binop .sub (.call "__cwp_PyList_GET_SIZE" [(.field (.var "ste") "ste_children")]) (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.seq (.callAssign "c" "__cwp_PyList_GET_ITEM" [(.field (.var "ste") "ste_children"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.var "c") (.call "__cwp_Py_IS_TYPE" [(.var "c"), (.unop .addr (.var "PySTEntry_Type"))]))])) (.seq (.assignLocal "entry" (.var "c")) (.ifElse (.binop .and (.field (.var "entry") "ste_comp_inlined") (.binop .lt (.call "PyList_SetSlice" [(.field (.var "ste") "ste_children"), (.var "i"), (.binop .add (.var "i") (.int 1)), (.field (.var "entry") "ste_children")]) (.int 0))) .nop .nop)))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.call "_PyST_IsFunctionLike" [(.var "ste")]) (.unop .not (.call "analyze_cells" [(.var "scopes"), (.var "newfree"), (.var "inlined_cells")]))) .nop (.ifElse (.binop .and (.binop .eq (.field (.var "ste") "ste_type") (.int 1)) (.unop .not (.call "drop_class_free" [(.var "ste"), (.var "newfree")]))) .nop .nop)) (.seq (.ifElse (.unop .not (.call "update_symbols" [(.field (.var "ste") "ste_symbols"), (.var "scopes"), (.var "bound"), (.var "newfree"), (.var "inlined_cells"), (.binop .or (.binop .eq (.field (.var "ste") "ste_type") (.int 1)) (.field (.var "ste") "ste_can_see_class_scope"))])) .nop .nop) (.seq (.callAssign "temp" "PyNumber_InPlaceOr" [(.var "free"), (.var "newfree")]) (.seq (.ifElse (.unop .not (.var "temp")) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])) (.seq (.assignLocal "success" (.int 1)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "scopes")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "local")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "newbound")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "newglobal")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "newfree")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "inlined_cells")])) (.seq (.ifElse (.unop .not (.var "success")) (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) .nop) (.ret (.var "success")))))))))))))))))))))))))))))))))))) }

def c_Python_symtable_c_analyze_block_L1153_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ste : Nat) (a_bound : CVal) (a_free : CVal) (a_global : CVal) (a_type_params : CVal) (a_class_entry : CVal),
    (let s_1 := defaultCEnv "PySet_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; let s_3 := defaultCEnv "PySet_New" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PySet_New" [(CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PySet_New" [(CVal.int 0)] s_4.2; let s_6 := defaultCEnv "PySet_New" [(CVal.int 0)] s_5.2; let s_7 := defaultCEnv "PyDict_Next" [(s_6.2.fields o_ste "ste_symbols"), (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_6.2; let s_8 := defaultCEnv "_PyST_IsFunctionLike" [(CVal.ptr o_ste)] s_7.2; let s_9 := defaultCEnv "PyNumber_InPlaceOr" [s_3.1, a_global] s_8.2; let s_10 := defaultCEnv "__cwp_Py_DECREF" [s_9.1] s_9.2; let s_11 := defaultCEnv "__cwp_PyList_GET_SIZE" [(s_10.2.fields o_ste "ste_children")] s_10.2; let s_12 := defaultCEnv "__cwp_PyList_GET_SIZE" [(s_11.2.fields o_ste "ste_children")] s_11.2; let s_13 := defaultCEnv "_PyST_IsFunctionLike" [(CVal.ptr o_ste)] s_12.2; let s_14 := defaultCEnv "analyze_cells" [s_2.1, s_4.1, s_6.1] s_13.2; let s_15 := defaultCEnv "update_symbols" [(s_14.2.fields o_ste "ste_symbols"), s_2.1, a_bound, s_4.1, s_6.1, (evalBinOp .or (evalBinOp .eq (s_14.2.fields o_ste "ste_type") (CVal.int 1)) (s_14.2.fields o_ste "ste_can_see_class_scope"))] s_14.2; let s_16 := defaultCEnv "PyNumber_InPlaceOr" [a_free, s_4.1] s_15.2; (((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → ((evalUnOp .not s_6.1)).truthy = true → ((evalBinOp .eq (s_6.2.fields o_ste "ste_type") (CVal.int 1))).truthy = false → (s_7.1).truthy = false → ((evalBinOp .ne (s_7.2.fields o_ste "ste_type") (CVal.int 1))).truthy = true → (s_8.1).truthy = false → (a_bound).truthy = false → ((evalUnOp .not s_9.1)).truthy = true → ((evalBinOp .lt (CVal.int 0) s_11.1)).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_12.1 (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .and s_13.1 (evalUnOp .not s_14.1))).truthy = true → ((evalUnOp .not s_15.1)).truthy = true → ((evalUnOp .not s_16.1)).truthy = true → ((evalUnOp .not (CVal.int 1))).truthy = false → (callCFuncRet (c_Python_symtable_c_analyze_block_L1153_fn (fuel + 2)) [(CVal.ptr o_ste), a_bound, a_free, a_global, a_type_params, a_class_entry] h = (CVal.int 1))))

theorem c_Python_symtable_c_analyze_block_L1153_thm : c_Python_symtable_c_analyze_block_L1153_spec := by unfold c_Python_symtable_c_analyze_block_L1153_spec c_Python_symtable_c_analyze_block_L1153_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:1423-1436` (`symtable_exit_block`). -/
def c_Python_symtable_c_symtable_exit_block_L1423_fn : CFunc :=
  { name := "symtable_exit_block"
    pyFile := "Python/symtable.c"
    lineStart := 1423
    lineEnd := 1436
    params := ["st"]
    body := (.seq (.assignField (.var "st") "st_cur" (.int 0)) (.seq (.callAssign "size" "__cwp_PyList_GET_SIZE" [(.field (.var "st") "st_stack")]) (.seq (.ifElse (.var "size") (.seq (.ifElse (.binop .lt (.call "PyList_SetSlice" [(.field (.var "st") "st_stack"), (.binop .sub (.var "size") (.int 1)), (.var "size"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .sub (.var "size") (.int 1)) (.assignField (.var "st") "st_cur" (.call "__cwp_PyList_GET_ITEM" [(.field (.var "st") "st_stack"), (.binop .sub (.var "size") (.int 1))])) .nop)) .nop) (.ret (.int 1))))) }

def c_Python_symtable_c_symtable_exit_block_L1423_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat),
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [((h.setField o_st "st_cur" (CVal.int 0)).fields o_st "st_stack")] (h.setField o_st "st_cur" (CVal.int 0)); let s_2 := defaultCEnv "PyList_SetSlice" [(s_1.2.fields o_st "st_stack"), (evalBinOp .sub s_1.1 (CVal.int 1)), s_1.1, (CVal.int 0)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_exit_block_L1423_fn [(CVal.ptr o_st)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [((h.setField o_st "st_cur" (CVal.int 0)).fields o_st "st_stack")] (h.setField o_st "st_cur" (CVal.int 0)); let s_2 := defaultCEnv "PyList_SetSlice" [(s_1.2.fields o_st "st_stack"), (evalBinOp .sub s_1.1 (CVal.int 1)), s_1.1, (CVal.int 0)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .sub s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_exit_block_L1423_fn [(CVal.ptr o_st)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [((h.setField o_st "st_cur" (CVal.int 0)).fields o_st "st_stack")] (h.setField o_st "st_cur" (CVal.int 0)); let s_2 := defaultCEnv "PyList_SetSlice" [(s_1.2.fields o_st "st_stack"), (evalBinOp .sub s_1.1 (CVal.int 1)), s_1.1, (CVal.int 0)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .sub s_1.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_exit_block_L1423_fn [(CVal.ptr o_st)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [((h.setField o_st "st_cur" (CVal.int 0)).fields o_st "st_stack")] (h.setField o_st "st_cur" (CVal.int 0)); ((s_1.1).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_exit_block_L1423_fn [(CVal.ptr o_st)] h = (CVal.int 1))))

theorem c_Python_symtable_c_symtable_exit_block_L1423_thm : c_Python_symtable_c_symtable_exit_block_L1423_spec := by unfold c_Python_symtable_c_symtable_exit_block_L1423_spec c_Python_symtable_c_symtable_exit_block_L1423_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:1650-1662` (`check_kwd_patterns`). -/
def c_Python_symtable_c_check_kwd_patterns_L1650_fn (fuel : Nat) : CFunc :=
  { name := "check_kwd_patterns"
    pyFile := "Python/symtable.c"
    lineStart := 1650
    lineEnd := 1662
    params := ["st", "p"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "p") "kind") (.int 5))])) (.seq (.assignLocal "kwd_attrs" (.field (.field (.field (.var "p") "v") "MatchClass") "kwd_attrs")) (.seq (.assignLocal "kwd_patterns" (.field (.field (.field (.var "p") "v") "MatchClass") "kwd_patterns")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "kwd_attrs") (.int 0)) (.int 0) (.field (.var "kwd_attrs") "size"))) (.seq (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.ifElse (.unop .not (.call "check_name" [(.var "st"), (.index (.field (.var "kwd_attrs") "typed_elements") (.var "i")), (.var "loc"), (.int 2)])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1)))))) }

def c_Python_symtable_c_check_kwd_patterns_L1650_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (o_p : Nat),
    (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") "size")))).truthy = false → (callCFuncRet (c_Python_symtable_c_check_kwd_patterns_L1650_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "check_name" [a_st, (indexVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") "typed_elements") (CVal.int 0)), (CVal.opaque "compound_lit" []), (CVal.int 2)] h; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") "size")))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_check_kwd_patterns_L1650_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_name" [a_st, (indexVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") "typed_elements") (CVal.int 0)), (CVal.opaque "compound_lit" []), (CVal.int 2)] h; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") "size")))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal h (fieldVal h (h.fields o_p "v") "MatchClass") "kwd_attrs") "size")))).truthy = false → (callCFuncRet (c_Python_symtable_c_check_kwd_patterns_L1650_fn (fuel + 2)) [a_st, (CVal.ptr o_p)] h = (CVal.int 1))))

theorem c_Python_symtable_c_check_kwd_patterns_L1650_thm : c_Python_symtable_c_check_kwd_patterns_L1650_spec := by unfold c_Python_symtable_c_check_kwd_patterns_L1650_spec c_Python_symtable_c_check_kwd_patterns_L1650_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:1818-1837` (`symtable_record_directive`). -/
def c_Python_symtable_c_symtable_record_directive_L1818_fn : CFunc :=
  { name := "symtable_record_directive"
    pyFile := "Python/symtable.c"
    lineStart := 1818
    lineEnd := 1837
    params := ["st", "name", "loc"]
    body := (.seq (.ifElse (.unop .not (.field (.field (.var "st") "st_cur") "ste_directives")) (.seq (.assignField (.field (.var "st") "st_cur") "ste_directives" (.call "PyList_New" [(.int 0)])) (.ifElse (.unop .not (.field (.field (.var "st") "st_cur") "ste_directives")) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "mangled" "_Py_MaybeMangle" [(.field (.var "st") "st_private"), (.field (.var "st") "st_cur"), (.var "name")]) (.seq (.ifElse (.unop .not (.var "mangled")) (.ret (.int 0)) .nop) (.seq (.callAssign "data" "Py_BuildValue" [(.str "(Niiii)"), (.var "mangled"), (.field (.var "loc") "lineno"), (.field (.var "loc") "col_offset"), (.field (.var "loc") "end_lineno"), (.field (.var "loc") "end_col_offset")]) (.seq (.ifElse (.unop .not (.var "data")) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyList_Append" [(.field (.field (.var "st") "st_cur") "ste_directives"), (.var "data")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "data")])) (.ret (.binop .eq (.var "res") (.int 0)))))))))) }

def c_Python_symtable_c_symtable_record_directive_L1818_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_name : CVal) (o_loc : Nat),
    (let s_1 := defaultCEnv "_Py_MaybeMangle" [(h.fields o_st "st_private"), (h.fields o_st "st_cur"), a_name] h; (((evalUnOp .not (fieldVal h (h.fields o_st "st_cur") "ste_directives"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_record_directive_L1818_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalUnOp .not (fieldVal h (h.fields o_st "st_cur") "ste_directives"))).truthy = true → ((evalUnOp .not (fieldVal (setFieldVal s_1.2 (h.fields o_st "st_cur") "ste_directives" s_1.1) ((setFieldVal s_1.2 (h.fields o_st "st_cur") "ste_directives" s_1.1).fields o_st "st_cur") "ste_directives"))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_record_directive_L1818_fn [(CVal.ptr o_st), a_name, (CVal.ptr o_loc)] h = (CVal.int 0))))

theorem c_Python_symtable_c_symtable_record_directive_L1818_thm : c_Python_symtable_c_symtable_record_directive_L1818_spec := by unfold c_Python_symtable_c_symtable_record_directive_L1818_spec c_Python_symtable_c_symtable_record_directive_L1818_fn; c_wp_v3

/-- Mirror of `Python/symtable.c:1852-1868` (`check_import_from`). -/
def c_Python_symtable_c_check_import_from_L1852_fn : CFunc :=
  { name := "check_import_from"
    pyFile := "Python/symtable.c"
    lineStart := 1852
    lineEnd := 1868
    params := ["st", "s"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "s") "kind") (.int 22))])) (.seq (.assignLocal "fut" (.field (.field (.var "st") "st_future") "ff_location")) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.field (.field (.field (.var "s") "v") "ImportFrom") "module") (.binop .eq (.field (.field (.field (.var "s") "v") "ImportFrom") "level") (.int 0))) (.call "_PyUnicode_EqualToASCIIString" [(.field (.field (.field (.var "s") "v") "ImportFrom") "module"), (.str "__future__")])) (.binop .or (.binop .gt (.field (.var "s") "lineno") (.field (.var "fut") "lineno")) (.binop .and (.binop .eq (.field (.var "s") "lineno") (.field (.var "fut") "end_lineno")) (.binop .gt (.field (.var "s") "col_offset") (.field (.var "fut") "end_col_offset"))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SyntaxError"), (.str "from __future__ imports must occur at the beginning of the file")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.opaque "compound_lit" []) "lineno"), (.binop .add (.field (.opaque "compound_lit" []) "col_offset") (.int 1)), (.field (.opaque "compound_lit" []) "end_lineno"), (.binop .add (.field (.opaque "compound_lit" []) "end_col_offset") (.int 1))])) (.ret (.int 0)))) .nop) (.ret (.int 1))))) }

def c_Python_symtable_c_check_import_from_L1852_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_s : Nat),
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "module"), (CVal.str "__future__")] h; (((evalBinOp .and (evalBinOp .and (evalBinOp .and (fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "module") (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "level") (CVal.int 0))) s_1.1) (evalBinOp .or (evalBinOp .gt (s_1.2.fields o_s "lineno") (fieldVal s_1.2 (fieldVal h (h.fields o_st "st_future") "ff_location") "lineno")) (evalBinOp .and (evalBinOp .eq (s_1.2.fields o_s "lineno") (fieldVal s_1.2 (fieldVal h (h.fields o_st "st_future") "ff_location") "end_lineno")) (evalBinOp .gt (s_1.2.fields o_s "col_offset") (fieldVal s_1.2 (fieldVal h (h.fields o_st "st_future") "ff_location") "end_col_offset")))))).truthy = true → ((callCFuncHeap c_Python_symtable_c_check_import_from_L1852_fn [(CVal.ptr o_st), (CVal.ptr o_s)] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_check_import_from_L1852_fn [(CVal.ptr o_st), (CVal.ptr o_s)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "module"), (CVal.str "__future__")] h; (((evalBinOp .and (evalBinOp .and (evalBinOp .and (fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "module") (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "level") (CVal.int 0))) s_1.1) (evalBinOp .or (evalBinOp .gt (s_1.2.fields o_s "lineno") (fieldVal s_1.2 (fieldVal h (h.fields o_st "st_future") "ff_location") "lineno")) (evalBinOp .and (evalBinOp .eq (s_1.2.fields o_s "lineno") (fieldVal s_1.2 (fieldVal h (h.fields o_st "st_future") "ff_location") "end_lineno")) (evalBinOp .gt (s_1.2.fields o_s "col_offset") (fieldVal s_1.2 (fieldVal h (h.fields o_st "st_future") "ff_location") "end_col_offset")))))).truthy = false → (callCFuncRet c_Python_symtable_c_check_import_from_L1852_fn [(CVal.ptr o_st), (CVal.ptr o_s)] h = (CVal.int 1))))

theorem c_Python_symtable_c_check_import_from_L1852_thm : c_Python_symtable_c_check_import_from_L1852_spec := by unfold c_Python_symtable_c_check_import_from_L1852_spec c_Python_symtable_c_check_import_from_L1852_fn; c_wp_v3

def entries : List Entry := [
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-Fini-L189"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["PyInstructionSequence_Fini"]
    statement := "PyInstructionSequence_Fini satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instruction_sequence.c:189-203"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_spec
    thm := some ``c_Python_instruction_sequence_c_PyInstructionSequence_Fini_L189_thm },
  { id := "c-wp-Python-instruction-sequence-c-InstructionSequenceType-get-instruc-d4f752-L363"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["InstructionSequenceType_get_instructions_impl"]
    statement := "InstructionSequenceType_get_instructions_impl satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/instruction_sequence.c:363-404"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_spec
    thm := some ``c_Python_instruction_sequence_c_InstructionSequenceType_get_instructions_impl_L363_thm },
  { id := "c-wp-Python-marshal-c-w-complex-object-L500"
    pyFile := "Python/marshal.c"
    pyFns := ["w_complex_object"]
    statement := "w_complex_object satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/marshal.c:500-776"
    status := .proven
    prop := ``c_Python_marshal_c_w_complex_object_L500_spec
    thm := some ``c_Python_marshal_c_w_complex_object_L500_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-ReadObjectFromFile-L1886"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadObjectFromFile"]
    statement := "PyMarshal_ReadObjectFromFile satisfies exact postconditions on 2 branch path(s)"
    source := "Python/marshal.c:1886-1904"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_spec
    thm := some ``c_Python_marshal_c_PyMarshal_ReadObjectFromFile_L1886_thm },
  { id := "c-wp-Python-marshal-c-PyMarshal-ReadObjectFromString-L1907"
    pyFile := "Python/marshal.c"
    pyFns := ["PyMarshal_ReadObjectFromString"]
    statement := "PyMarshal_ReadObjectFromString satisfies exact postconditions on 2 branch path(s)"
    source := "Python/marshal.c:1907-1926"
    status := .proven
    prop := ``c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_spec
    thm := some ``c_Python_marshal_c_PyMarshal_ReadObjectFromString_L1907_thm },
  { id := "c-wp-Python-mystrtoul-c-PyOS-strtol-L269"
    pyFile := "Python/mystrtoul.c"
    pyFns := ["PyOS_strtol"]
    statement := "PyOS_strtol satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/mystrtoul.c:269-297"
    status := .proven
    prop := ``c_Python_mystrtoul_c_PyOS_strtol_L269_spec
    thm := some ``c_Python_mystrtoul_c_PyOS_strtol_L269_thm },
  { id := "c-wp-Python-object-stack-c-PyObjectStack-Clear-L37"
    pyFile := "Python/object_stack.c"
    pyFns := ["_PyObjectStack_Clear"]
    statement := "_PyObjectStack_Clear satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/object_stack.c:37-45"
    status := .proven
    prop := ``c_Python_object_stack_c__PyObjectStack_Clear_L37_spec
    thm := some ``c_Python_object_stack_c__PyObjectStack_Clear_L37_thm },
  { id := "c-wp-Python-optimizer-c-compute-branch-penalty-L611"
    pyFile := "Python/optimizer.c"
    pyFns := ["compute_branch_penalty"]
    statement := "compute_branch_penalty satisfies exact postconditions on 1 branch path(s)"
    source := "Python/optimizer.c:611-622"
    status := .proven
    prop := ``c_Python_optimizer_c_compute_branch_penalty_L611_spec
    thm := some ``c_Python_optimizer_c_compute_branch_penalty_L611_thm },
  { id := "c-wp-Python-optimizer-c-PyJit-TryInitializeTracing-L1155"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyJit_TryInitializeTracing"]
    statement := "_PyJit_TryInitializeTracing satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/optimizer.c:1155-1236"
    status := .proven
    prop := ``c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_spec
    thm := some ``c_Python_optimizer_c__PyJit_TryInitializeTracing_L1155_thm },
  { id := "c-wp-Python-optimizer-c-PyExecutor-ClearExit-L1879"
    pyFile := "Python/optimizer.c"
    pyFns := ["_PyExecutor_ClearExit"]
    statement := "_PyExecutor_ClearExit satisfies exact postconditions on 3 branch path(s)"
    source := "Python/optimizer.c:1879-1892"
    status := .proven
    prop := ``c_Python_optimizer_c__PyExecutor_ClearExit_L1879_spec
    thm := some ``c_Python_optimizer_c__PyExecutor_ClearExit_L1879_thm },
  { id := "c-wp-Python-optimizer-c-Py-Executors-InvalidateDependency-L1954"
    pyFile := "Python/optimizer.c"
    pyFns := ["_Py_Executors_InvalidateDependency"]
    statement := "_Py_Executors_InvalidateDependency satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/optimizer.c:1954-1988"
    status := .proven
    prop := ``c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_spec
    thm := some ``c_Python_optimizer_c__Py_Executors_InvalidateDependency_L1954_thm },
  { id := "c-wp-Python-optimizer-c-Py-Executors-InvalidateCold-L2012"
    pyFile := "Python/optimizer.c"
    pyFns := ["_Py_Executors_InvalidateCold"]
    statement := "_Py_Executors_InvalidateCold satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/optimizer.c:2012-2044"
    status := .proven
    prop := ``c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_spec
    thm := some ``c_Python_optimizer_c__Py_Executors_InvalidateCold_L2012_thm },
  { id := "c-wp-Python-optimizer-analysis-c-check-stack-bounds-L321"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["check_stack_bounds"]
    statement := "check_stack_bounds satisfies exact postconditions on 1 branch path(s)"
    source := "Python/optimizer_analysis.c:321-334"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_check_stack_bounds_L321_spec
    thm := some ``c_Python_optimizer_analysis_c_check_stack_bounds_L321_thm },
  { id := "c-wp-Python-optimizer-analysis-c-optimize-dict-known-hash-L371"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["optimize_dict_known_hash"]
    statement := "optimize_dict_known_hash satisfies exact postconditions on 1 branch path(s)"
    source := "Python/optimizer_analysis.c:371-394"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_spec
    thm := some ``c_Python_optimizer_analysis_c_optimize_dict_known_hash_L371_thm },
  { id := "c-wp-Python-optimizer-symbols-c-Py-uop-frame-pop-L1511"
    pyFile := "Python/optimizer_symbols.c"
    pyFns := ["_Py_uop_frame_pop"]
    statement := "_Py_uop_frame_pop satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/optimizer_symbols.c:1511-1550"
    status := .proven
    prop := ``c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_spec
    thm := some ``c_Python_optimizer_symbols_c__Py_uop_frame_pop_L1511_thm },
  { id := "c-wp-Python-pystrhex-c-Py-hexlify-scalar-L10"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_hexlify_scalar"]
    statement := "_Py_hexlify_scalar satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pystrhex.c:10-22"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_hexlify_scalar_L10_spec
    thm := some ``c_Python_pystrhex_c__Py_hexlify_scalar_L10_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-PrintEx-L697"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyErr_PrintEx"]
    statement := "_PyErr_PrintEx satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pythonrun.c:697-768"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyErr_PrintEx_L697_spec
    thm := some ``c_Python_pythonrun_c__PyErr_PrintEx_L697_thm },
  { id := "c-wp-Python-pythonrun-c-Py-SourceAsString-L1626"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_Py_SourceAsString"]
    statement := "_Py_SourceAsString satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pythonrun.c:1626-1672"
    status := .proven
    prop := ``c_Python_pythonrun_c__Py_SourceAsString_L1626_spec
    thm := some ``c_Python_pythonrun_c__Py_SourceAsString_L1626_thm },
  { id := "c-wp-Python-specialize-c-binary-op-extended-specialization-L2351"
    pyFile := "Python/specialize.c"
    pyFns := ["binary_op_extended_specialization"]
    statement := "binary_op_extended_specialization satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/specialize.c:2351-2369"
    status := .proven
    prop := ``c_Python_specialize_c_binary_op_extended_specialization_L2351_spec
    thm := some ``c_Python_specialize_c_binary_op_extended_specialization_L2351_thm },
  { id := "c-wp-Python-symtable-c-drop-class-free-L980"
    pyFile := "Python/symtable.c"
    pyFns := ["drop_class_free"]
    statement := "drop_class_free satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/symtable.c:980-1000"
    status := .proven
    prop := ``c_Python_symtable_c_drop_class_free_L980_spec
    thm := some ``c_Python_symtable_c_drop_class_free_L980_thm },
  { id := "c-wp-Python-symtable-c-analyze-block-L1153"
    pyFile := "Python/symtable.c"
    pyFns := ["analyze_block"]
    statement := "analyze_block satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/symtable.c:1153-1344"
    status := .proven
    prop := ``c_Python_symtable_c_analyze_block_L1153_spec
    thm := some ``c_Python_symtable_c_analyze_block_L1153_thm },
  { id := "c-wp-Python-symtable-c-symtable-exit-block-L1423"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_exit_block"]
    statement := "symtable_exit_block satisfies exact postconditions on 4 branch path(s)"
    source := "Python/symtable.c:1423-1436"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_exit_block_L1423_spec
    thm := some ``c_Python_symtable_c_symtable_exit_block_L1423_thm },
  { id := "c-wp-Python-symtable-c-check-kwd-patterns-L1650"
    pyFile := "Python/symtable.c"
    pyFns := ["check_kwd_patterns"]
    statement := "check_kwd_patterns satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/symtable.c:1650-1662"
    status := .proven
    prop := ``c_Python_symtable_c_check_kwd_patterns_L1650_spec
    thm := some ``c_Python_symtable_c_check_kwd_patterns_L1650_thm },
  { id := "c-wp-Python-symtable-c-symtable-record-directive-L1818"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_record_directive"]
    statement := "symtable_record_directive satisfies exact postconditions on 2 branch path(s)"
    source := "Python/symtable.c:1818-1837"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_record_directive_L1818_spec
    thm := some ``c_Python_symtable_c_symtable_record_directive_L1818_thm },
  { id := "c-wp-Python-symtable-c-check-import-from-L1852"
    pyFile := "Python/symtable.c"
    pyFns := ["check_import_from"]
    statement := "check_import_from satisfies exact postconditions on 2 branch path(s)"
    source := "Python/symtable.c:1852-1868"
    status := .proven
    prop := ``c_Python_symtable_c_check_import_from_L1852_spec
    thm := some ``c_Python_symtable_c_check_import_from_L1852_thm }
]

end PyLean.CWP.CWave30l
