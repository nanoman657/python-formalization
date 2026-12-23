import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop
import PyLean.CWP.WPLoopV3

namespace PyLean.CWP.CWave30i

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/assemble.c:369-405` (`write_instr`). -/
def c_Python_assemble_c_write_instr_L369_fn (fuel : Nat) : CFunc :=
  { name := "write_instr"
    pyFile := "Python/assemble.c"
    lineStart := 369
    lineEnd := 405
    params := ["codestr", "instr", "ilen"]
    body := (.seq (.assignLocal "opcode" (.field (.var "instr") "i_opcode")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 261)) (.binop .eq (.var "opcode") (.int 266))) (.binop .eq (.var "opcode") (.int 256))) (.binop .eq (.var "opcode") (.int 257))) (.binop .eq (.var "opcode") (.int 260))) (.binop .eq (.var "opcode") (.int 258))) (.binop .eq (.var "opcode") (.int 259))) (.binop .eq (.var "opcode") (.int 264))) (.binop .eq (.var "opcode") (.int 263))) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 262))) (.int 0)))])) (.seq (.assignLocal "oparg" (.field (.var "instr") "i_oparg")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 1)) (.binop .eq (.var "oparg") (.int 0)))])) (.seq (.assignLocal "caches" (.index (.var "_PyOpcode_Caches") (.var "opcode"))) (.seq (.switch (.binop .sub (.var "ilen") (.var "caches")) [(4, (.seq (.assignField (.field (.var "codestr") "op") "code" (.int 67)) (.seq (.assignField (.field (.var "codestr") "op") "arg" (.binop .band (.binop .shr (.var "oparg") (.int 24)) (.int 255))) (.assignLocal "codestr" (.binop .add (.var "codestr") (.int 1)))))), (3, (.seq (.assignField (.field (.var "codestr") "op") "code" (.int 67)) (.seq (.assignField (.field (.var "codestr") "op") "arg" (.binop .band (.binop .shr (.var "oparg") (.int 16)) (.int 255))) (.assignLocal "codestr" (.binop .add (.var "codestr") (.int 1)))))), (2, (.seq (.assignField (.field (.var "codestr") "op") "code" (.int 67)) (.seq (.assignField (.field (.var "codestr") "op") "arg" (.binop .band (.binop .shr (.var "oparg") (.int 8)) (.int 255))) (.assignLocal "codestr" (.binop .add (.var "codestr") (.int 1)))))), (1, (.seq (.assignField (.field (.var "codestr") "op") "code" (.var "opcode")) (.seq (.assignField (.field (.var "codestr") "op") "arg" (.binop .band (.var "oparg") (.int 255))) (.assignLocal "codestr" (.binop .add (.var "codestr") (.int 1))))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.whileLoop fuel (.binop .sub (.var "caches") (.int 1)) (.seq (.assignField (.field (.var "codestr") "op") "code" (.int 0)) (.seq (.assignField (.field (.var "codestr") "op") "arg" (.int 0)) (.assignLocal "codestr" (.binop .add (.var "codestr") (.int 1)))))))))))) }

def c_Python_assemble_c_write_instr_L369_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_codestr : Nat) (o_instr : Nat) (a_ilen : CVal),
    ((∀ k ∈ [4, 3, 2, 1], (evalBinOp .sub a_ilen (indexVal h CVal.null (h.fields o_instr "i_opcode"))) ≠ CVal.int k) → ((evalBinOp .sub (indexVal h CVal.null (h.fields o_instr "i_opcode")) (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Python_assemble_c_write_instr_L369_fn (fuel + 2)) [(CVal.ptr o_codestr), (CVal.ptr o_instr), a_ilen] h) = h)) ∧
    ((evalBinOp .sub a_ilen (indexVal h CVal.null (h.fields o_instr "i_opcode"))) = CVal.int 2 → ((evalBinOp .sub (indexVal h CVal.null (h.fields o_instr "i_opcode")) (CVal.int 1))).truthy = false → ((callCFuncHeap (c_Python_assemble_c_write_instr_L369_fn (fuel + 2)) [(CVal.ptr o_codestr), (CVal.ptr o_instr), a_ilen] h).fields = ((setFieldVal (setFieldVal h (h.fields o_codestr "op") "code" (CVal.int 67)) ((setFieldVal h (h.fields o_codestr "op") "code" (CVal.int 67)).fields o_codestr "op") "arg" (evalBinOp .band (evalBinOp .shr (h.fields o_instr "i_oparg") (CVal.int 8)) (CVal.int 255)))).fields ∧ (callCFuncHeap (c_Python_assemble_c_write_instr_L369_fn (fuel + 2)) [(CVal.ptr o_codestr), (CVal.ptr o_instr), a_ilen] h).exc = ((setFieldVal (setFieldVal h (h.fields o_codestr "op") "code" (CVal.int 67)) ((setFieldVal h (h.fields o_codestr "op") "code" (CVal.int 67)).fields o_codestr "op") "arg" (evalBinOp .band (evalBinOp .shr (h.fields o_instr "i_oparg") (CVal.int 8)) (CVal.int 255)))).exc))

theorem c_Python_assemble_c_write_instr_L369_thm : c_Python_assemble_c_write_instr_L369_spec := by unfold c_Python_assemble_c_write_instr_L369_spec c_Python_assemble_c_write_instr_L369_fn; c_wp_v3

/-- Mirror of `Python/assemble.c:576-669` (`makecode`). -/
def c_Python_assemble_c_makecode_L576_fn : CFunc :=
  { name := "makecode"
    pyFile := "Python/assemble.c"
    lineStart := 576
    lineEnd := 669
    params := ["umd", "a", "const_cache", "constslist", "maxdepth", "nlocalsplus", "code_flags", "filename"]
    body := (.seq (.assignLocal "co" (.int 0)) (.seq (.assignLocal "names" (.int 0)) (.seq (.assignLocal "consts" (.int 0)) (.seq (.assignLocal "localsplusnames" (.int 0)) (.seq (.assignLocal "localspluskinds" (.int 0)) (.seq (.callAssign "names" "dict_keys_inorder" [(.field (.var "umd") "u_names"), (.int 0)]) (.seq (.ifElse (.unop .not (.var "names")) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyCompile_ConstCacheMergeOne" [(.var "const_cache"), (.unop .addr (.var "names"))]) (.int 0)) .nop .nop) (.seq (.callAssign "consts" "PyList_AsTuple" [(.var "constslist")]) (.seq (.ifElse (.binop .eq (.var "consts") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyCompile_ConstCacheMergeOne" [(.var "const_cache"), (.unop .addr (.var "consts"))]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "umd") "u_posonlyargcount") (.int 2147483647))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "umd") "u_argcount") (.int 2147483647))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "umd") "u_kwonlyargcount") (.int 2147483647))])) (.seq (.assignLocal "posonlyargcount" (.field (.var "umd") "u_posonlyargcount")) (.seq (.assignLocal "posorkwargcount" (.field (.var "umd") "u_argcount")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.binop .sub (.binop .sub (.int 2147483647) (.var "posonlyargcount")) (.var "posorkwargcount")) (.int 0))])) (.seq (.assignLocal "kwonlyargcount" (.field (.var "umd") "u_kwonlyargcount")) (.seq (.callAssign "localsplusnames" "PyTuple_New" [(.var "nlocalsplus")]) (.seq (.ifElse (.binop .eq (.var "localsplusnames") (.int 0)) .nop .nop) (.seq (.callAssign "localspluskinds" "PyBytes_FromStringAndSize" [(.int 0), (.var "nlocalsplus")]) (.seq (.ifElse (.binop .eq (.var "localspluskinds") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "compute_localsplus_info" [(.var "umd"), (.var "nlocalsplus"), (.var "code_flags"), (.var "localsplusnames"), (.var "localspluskinds")]) (.unop .neg (.int 1))) .nop .nop) (.seq (.assignLocal "con" (.opaque "init_list" [(.var "filename"), (.field (.var "umd") "u_name"), (.ite (.field (.var "umd") "u_qualname") (.field (.var "umd") "u_qualname") (.field (.var "umd") "u_name")), (.var "code_flags")])) (.seq (.ifElse (.binop .lt (.call "_PyCode_Validate" [(.unop .addr (.var "con"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyCompile_ConstCacheMergeOne" [(.var "const_cache"), (.unop .addr (.var "localsplusnames"))]) (.int 0)) .nop .nop) (.seq (.assignField (.var "con") "localsplusnames" (.var "localsplusnames")) (.seq (.callAssign "co" "_PyCode_New" [(.unop .addr (.var "con"))]) (.seq (.ifElse (.binop .eq (.var "co") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "names")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "consts")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "localsplusnames")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "localspluskinds")])) (.ret (.var "co"))))))))))))))))))))))))))))))))))) }

def c_Python_assemble_c_makecode_L576_spec : Prop :=
  ∀ (h : CHeap) (o_umd : Nat) (a_a : CVal) (a_const_cache : CVal) (a_constslist : CVal) (a_maxdepth : CVal) (a_nlocalsplus : CVal) (a_code_flags : CVal) (a_filename : CVal),
    (let s_1 := defaultCEnv "dict_keys_inorder" [(h.fields o_umd "u_names"), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyCompile_ConstCacheMergeOne" [a_const_cache, (evalUnOp .addr s_1.1)] s_1.2; let s_3 := defaultCEnv "PyList_AsTuple" [a_constslist] s_2.2; let s_4 := defaultCEnv "_PyCompile_ConstCacheMergeOne" [a_const_cache, (evalUnOp .addr s_3.1)] s_3.2; let s_5 := defaultCEnv "PyTuple_New" [a_nlocalsplus] s_4.2; let s_6 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), a_nlocalsplus] s_5.2; let s_7 := defaultCEnv "compute_localsplus_info" [(CVal.ptr o_umd), a_nlocalsplus, a_code_flags, s_5.1, s_6.1] s_6.2; let s_8 := defaultCEnv "_PyCode_Validate" [(evalUnOp .addr (CVal.opaque "init_list" [a_filename, (s_7.2.fields o_umd "u_name"), (cond ((s_7.2.fields o_umd "u_qualname")).truthy (s_7.2.fields o_umd "u_qualname") (s_7.2.fields o_umd "u_name")), a_code_flags]))] s_7.2; let s_9 := defaultCEnv "_PyCompile_ConstCacheMergeOne" [a_const_cache, (evalUnOp .addr s_5.1)] s_8.2; let s_10 := defaultCEnv "_PyCode_New" [(evalUnOp .addr (CVal.opaque "init_list" [a_filename, (s_7.2.fields o_umd "u_name"), (cond ((s_7.2.fields o_umd "u_qualname")).truthy (s_7.2.fields o_umd "u_qualname") (s_7.2.fields o_umd "u_name")), a_code_flags]))] (setFieldVal s_9.2 (CVal.opaque "init_list" [a_filename, (s_7.2.fields o_umd "u_name"), (cond ((s_7.2.fields o_umd "u_qualname")).truthy (s_7.2.fields o_umd "u_qualname") (s_7.2.fields o_umd "u_name")), a_code_flags]) "localsplusnames" s_5.1); (((evalUnOp .not s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_7.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_9.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_10.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c_makecode_L576_fn [(CVal.ptr o_umd), a_a, a_const_cache, a_constslist, a_maxdepth, a_nlocalsplus, a_code_flags, a_filename] h = s_10.1)))

theorem c_Python_assemble_c_makecode_L576_thm : c_Python_assemble_c_makecode_L576_spec := by unfold c_Python_assemble_c_makecode_L576_spec c_Python_assemble_c_makecode_L576_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:140-159` (`append_ast_boolop`). -/
def c_Python_ast_unparse_c_append_ast_boolop_L140_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_boolop"
    pyFile := "Python/ast_unparse.c"
    lineStart := 140
    lineEnd := 159
    params := ["writer", "e", "level"]
    body := (.seq (.assignLocal "op" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "BoolOp") "op") (.int 1)) (.str " and ") (.str " or "))) (.seq (.assignLocal "pr" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "BoolOp") "op") (.int 1)) (.int 3) (.int 2))) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.var "pr")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "values" (.field (.field (.field (.var "e") "v") "BoolOp") "values")) (.seq (.assignLocal "value_count" (.ite (.binop .eq (.var "values") (.int 0)) (.int 0) (.field (.var "values") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "value_count")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "op")]))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.var "values") "typed_elements") (.var "i")), (.binop .add (.var "pr") (.int 1))])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.var "pr")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_ast_unparse_c_append_ast_boolop_L140_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .and (evalBinOp .gt a_level (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "BoolOp") "op") (CVal.int 1))).truthy (CVal.int 3) (CVal.int 2))) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_boolop_L140_fn (fuel + 2)) [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str ")")] s_1.2; (((evalBinOp .and (evalBinOp .gt a_level (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "BoolOp") "op") (CVal.int 1))).truthy (CVal.int 3) (CVal.int 2))) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "BoolOp") "values") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "BoolOp") "values") "size")))).truthy = false → ((evalBinOp .and (evalBinOp .gt a_level (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "BoolOp") "op") (CVal.int 1))).truthy (CVal.int 3) (CVal.int 2))) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1))).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_boolop_L140_fn (fuel + 2)) [a_writer, (CVal.ptr o_e), a_level] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_ast_boolop_L140_thm : c_Python_ast_unparse_c_append_ast_boolop_L140_spec := by unfold c_Python_ast_unparse_c_append_ast_boolop_L140_spec c_Python_ast_unparse_c_append_ast_boolop_L140_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:234-297` (`append_ast_args`). -/
def c_Python_ast_unparse_c_append_ast_args_L234_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_args"
    pyFile := "Python/ast_unparse.c"
    lineStart := 234
    lineEnd := 297
    params := ["writer", "args"]
    body := (.seq (.assignLocal "first" (.int 1)) (.seq (.assignLocal "posonlyarg_count" (.ite (.binop .eq (.field (.var "args") "posonlyargs") (.int 0)) (.int 0) (.field (.field (.var "args") "posonlyargs") "size"))) (.seq (.assignLocal "arg_count" (.ite (.binop .eq (.field (.var "args") "args") (.int 0)) (.int 0) (.field (.field (.var "args") "args") "size"))) (.seq (.assignLocal "default_count" (.ite (.binop .eq (.field (.var "args") "defaults") (.int 0)) (.int 0) (.field (.field (.var "args") "defaults") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.var "posonlyarg_count") (.var "arg_count"))) (.seq (.seq (.seq (.ifElse (.binop .and (.unop .not (.var "first")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "first" (.int 0))) (.seq (.ifElse (.binop .lt (.var "i") (.var "posonlyarg_count")) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_arg" [(.var "writer"), (.index (.field (.field (.var "args") "posonlyargs") "typed_elements") (.var "i"))])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_arg" [(.var "writer"), (.index (.field (.field (.var "args") "args") "typed_elements") (.binop .sub (.var "i") (.var "posonlyarg_count")))])) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.assignLocal "di" (.binop .add (.binop .sub (.binop .sub (.var "i") (.var "posonlyarg_count")) (.var "arg_count")) (.var "default_count"))) (.seq (.ifElse (.binop .ge (.var "di") (.int 0)) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 61)])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.var "args") "defaults") "typed_elements") (.var "di")), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.ifElse (.binop .and (.var "posonlyarg_count") (.binop .eq (.binop .add (.var "i") (.int 1)) (.var "posonlyarg_count"))) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", /")])) (.ret (.unop .neg (.int 1))) .nop) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .or (.field (.var "args") "vararg") (.ite (.binop .eq (.field (.var "args") "kwonlyargs") (.int 0)) (.int 0) (.field (.field (.var "args") "kwonlyargs") "size"))) (.seq (.seq (.ifElse (.binop .and (.unop .not (.var "first")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "first" (.int 0))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "*")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.field (.var "args") "vararg") (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_arg" [(.var "writer"), (.field (.var "args") "vararg")])) (.ret (.unop .neg (.int 1))) .nop) .nop))) .nop) (.seq (.assignLocal "arg_count" (.ite (.binop .eq (.field (.var "args") "kwonlyargs") (.int 0)) (.int 0) (.field (.field (.var "args") "kwonlyargs") "size"))) (.seq (.assignLocal "default_count" (.ite (.binop .eq (.field (.var "args") "kw_defaults") (.int 0)) (.int 0) (.field (.field (.var "args") "kw_defaults") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "arg_count")) (.seq (.seq (.seq (.ifElse (.binop .and (.unop .not (.var "first")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "first" (.int 0))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_arg" [(.var "writer"), (.index (.field (.field (.var "args") "kwonlyargs") "typed_elements") (.var "i"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "di" (.binop .add (.binop .sub (.var "i") (.var "arg_count")) (.var "default_count"))) (.ifElse (.binop .ge (.var "di") (.int 0)) (.seq (.assignLocal "default_" (.index (.field (.field (.var "args") "kw_defaults") "typed_elements") (.var "di"))) (.ifElse (.var "default_") (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 61)])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.var "default_"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) .nop)) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.field (.var "args") "kwarg") (.seq (.seq (.ifElse (.binop .and (.unop .not (.var "first")) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "first" (.int 0))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "**")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_arg" [(.var "writer"), (.field (.var "args") "kwarg")])) (.ret (.unop .neg (.int 1))) .nop))) .nop) (.ret (.int 0)))))))))))) }

def c_Python_ast_unparse_c_append_ast_args_L234_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_args : Nat),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str ", ")] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (cond ((evalBinOp .eq (h.fields o_args "posonlyargs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "posonlyargs") "size")) (cond ((evalBinOp .eq (h.fields o_args "args") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "args") "size"))))).truthy = false → ((evalBinOp .or (h.fields o_args "vararg") (cond ((evalBinOp .eq (h.fields o_args "kwonlyargs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "kwonlyargs") "size")))).truthy = true → ((evalBinOp .and (evalUnOp .not (CVal.int 1)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_args_L234_fn (fuel + 2)) [a_writer, (CVal.ptr o_args)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str ", ")] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "*")] s_1.2; (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (cond ((evalBinOp .eq (h.fields o_args "posonlyargs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "posonlyargs") "size")) (cond ((evalBinOp .eq (h.fields o_args "args") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "args") "size"))))).truthy = false → ((evalBinOp .or (h.fields o_args "vararg") (cond ((evalBinOp .eq (h.fields o_args "kwonlyargs") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "kwonlyargs") "size")))).truthy = true → ((evalBinOp .and (evalUnOp .not (CVal.int 1)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_args_L234_fn (fuel + 2)) [a_writer, (CVal.ptr o_args)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_args_L234_thm : c_Python_ast_unparse_c_append_ast_args_L234_spec := by unfold c_Python_ast_unparse_c_append_ast_args_L234_spec c_Python_ast_unparse_c_append_ast_args_L234_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:327-350` (`append_ast_dict`). -/
def c_Python_ast_unparse_c_append_ast_dict_L327_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_dict"
    pyFile := "Python/ast_unparse.c"
    lineStart := 327
    lineEnd := 350
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 123)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "value_count" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "Dict") "values") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "Dict") "values") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "value_count")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "key_node" (.index (.field (.field (.field (.field (.var "e") "v") "Dict") "keys") "typed_elements") (.var "i"))) (.ifElse (.binop .ne (.var "key_node") (.int 0)) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.var "key_node"), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ": ")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "Dict") "values") "typed_elements") (.var "i")), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "**")])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "Dict") "values") "typed_elements") (.var "i")), (.int 6)])) (.ret (.unop .neg (.int 1))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "append_char" [(.var "writer"), (.int 125)]))))) }

def c_Python_ast_unparse_c_append_ast_dict_L327_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_dict_L327_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 125)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Dict") "values") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Dict") "values") "size")))).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_dict_L327_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = s_2.1)))

theorem c_Python_ast_unparse_c_append_ast_dict_L327_thm : c_Python_ast_unparse_c_append_ast_dict_L327_spec := by unfold c_Python_ast_unparse_c_append_ast_dict_L327_spec c_Python_ast_unparse_c_append_ast_dict_L327_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:353-365` (`append_ast_set`). -/
def c_Python_ast_unparse_c_append_ast_set_L353_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_set"
    pyFile := "Python/ast_unparse.c"
    lineStart := 353
    lineEnd := 365
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 123)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "elem_count" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "Set") "elts") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "Set") "elts") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "elem_count")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "Set") "elts") "typed_elements") (.var "i")), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "append_char" [(.var "writer"), (.int 125)]))))) }

def c_Python_ast_unparse_c_append_ast_set_L353_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_set_L353_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 123)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 125)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Set") "elts") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Set") "elts") "size")))).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_set_L353_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = s_2.1)))

theorem c_Python_ast_unparse_c_append_ast_set_L353_thm : c_Python_ast_unparse_c_append_ast_set_L353_spec := by unfold c_Python_ast_unparse_c_append_ast_set_L353_spec c_Python_ast_unparse_c_append_ast_set_L353_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:368-380` (`append_ast_list`). -/
def c_Python_ast_unparse_c_append_ast_list_L368_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_list"
    pyFile := "Python/ast_unparse.c"
    lineStart := 368
    lineEnd := 380
    params := ["writer", "e"]
    body := (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_char" [(.var "writer"), (.int 91)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "elem_count" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "List") "elts") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "List") "elts") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "elem_count")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "List") "elts") "typed_elements") (.var "i")), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "append_char" [(.var "writer"), (.int 93)]))))) }

def c_Python_ast_unparse_c_append_ast_list_L368_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] h; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_list_L368_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "append_char" [a_writer, (CVal.int 91)] h; let s_2 := defaultCEnv "append_char" [a_writer, (CVal.int 93)] s_1.2; (((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "List") "elts") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "List") "elts") "size")))).truthy = false → (callCFuncRet (c_Python_ast_unparse_c_append_ast_list_L368_fn (fuel + 2)) [a_writer, (CVal.ptr o_e)] h = s_2.1)))

theorem c_Python_ast_unparse_c_append_ast_list_L368_thm : c_Python_ast_unparse_c_append_ast_list_L368_spec := by unfold c_Python_ast_unparse_c_append_ast_list_L368_spec c_Python_ast_unparse_c_append_ast_list_L368_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:383-403` (`append_ast_tuple`). -/
def c_Python_ast_unparse_c_append_ast_tuple_L383_fn (fuel : Nat) : CFunc :=
  { name := "append_ast_tuple"
    pyFile := "Python/ast_unparse.c"
    lineStart := 383
    lineEnd := 403
    params := ["writer", "e", "level"]
    body := (.seq (.assignLocal "elem_count" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "Tuple") "elts") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "Tuple") "elts") "size"))) (.seq (.ifElse (.binop .eq (.var "elem_count") (.int 0)) (.ret (.call "append_charp" [(.var "writer"), (.str "()")])) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str "(")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "elem_count")) (.seq (.seq (.ifElse (.binop .and (.binop .gt (.var "i") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ", ")]))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_ast_expr" [(.var "writer"), (.index (.field (.field (.field (.field (.var "e") "v") "Tuple") "elts") "typed_elements") (.var "i")), (.int 1)])) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .and (.binop .eq (.var "elem_count") (.int 1)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ",")]))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "level") (.int 0)) (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.str ")")]))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))) }

def c_Python_ast_unparse_c_append_ast_tuple_L383_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (o_e : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "()")] h; (((evalBinOp .eq (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Tuple") "elts") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_e "v") "Tuple") "elts") "size")) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_tuple_L383_fn (fuel + 2)) [a_writer, (CVal.ptr o_e), a_level] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "(")] h; (((evalBinOp .eq (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_e "v") "Tuple") "elts") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_e "v") "Tuple") "elts") "size")) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .gt a_level (CVal.int 0)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1))).truthy = true → (callCFuncRet (c_Python_ast_unparse_c_append_ast_tuple_L383_fn (fuel + 2)) [a_writer, (CVal.ptr o_e), a_level] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_ast_tuple_L383_thm : c_Python_ast_unparse_c_append_ast_tuple_L383_spec := by unfold c_Python_ast_unparse_c_append_ast_tuple_L383_spec c_Python_ast_unparse_c_append_ast_tuple_L383_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:713-728` (`append_interpolation_str`). -/
def c_Python_ast_unparse_c_append_interpolation_str_L713_fn : CFunc :=
  { name := "append_interpolation_str"
    pyFile := "Python/ast_unparse.c"
    lineStart := 713
    lineEnd := 728
    params := ["writer", "str"]
    body := (.seq (.assignLocal "outer_brace" (.str "{")) (.seq (.ifElse (.binop .eq (.call "PyUnicode_Find" [(.var "str"), (.ite (.binop .lt (.int 123) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 123))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 123) (.int 128))))), (.int 0), (.int 1), (.int 1)]) (.int 0)) (.assignLocal "outer_brace" (.str "{ ")) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "outer_brace")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.var "str")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_ast_unparse_c_append_interpolation_str_L713_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (a_str : CVal),
    (let s_1 := defaultCEnv "PyUnicode_Find" [a_str, (cond ((evalBinOp .lt (CVal.int 123) (CVal.int 128))).truthy (evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 123))) (evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 123) (CVal.int 128))))), (CVal.int 0), (CVal.int 1), (CVal.int 1)] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "{ ")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_str_L713_fn [a_writer, a_str] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Find" [a_str, (cond ((evalBinOp .lt (CVal.int 123) (CVal.int 128))).truthy (evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 123))) (evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 123) (CVal.int 128))))), (CVal.int 0), (CVal.int 1), (CVal.int 1)] h; let s_2 := defaultCEnv "append_charp" [a_writer, (CVal.str "{")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_str_L713_fn [a_writer, a_str] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ast_unparse_c_append_interpolation_str_L713_thm : c_Python_ast_unparse_c_append_interpolation_str_L713_spec := by unfold c_Python_ast_unparse_c_append_interpolation_str_L713_spec c_Python_ast_unparse_c_append_interpolation_str_L713_fn; c_wp_v3

/-- Mirror of `Python/ast_unparse.c:745-769` (`append_interpolation_conversion`). -/
def c_Python_ast_unparse_c_append_interpolation_conversion_L745_fn : CFunc :=
  { name := "append_interpolation_conversion"
    pyFile := "Python/ast_unparse.c"
    lineStart := 745
    lineEnd := 769
    params := ["writer", "conversion"]
    body := (.seq (.ifElse (.binop .lt (.var "conversion") (.int 0)) (.ret (.int 0)) .nop) (.seq (.switch (.var "conversion") [(97, (.assignLocal "conversion_str" (.str "!a"))), (114, (.assignLocal "conversion_str" (.str "!r"))), (115, (.assignLocal "conversion_str" (.str "!s")))] (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "unknown f-value conversion kind")])) (.ret (.unop .neg (.int 1))))) (.seq (.ifElse (.binop .eq (.unop .neg (.int 1)) (.call "append_charp" [(.var "writer"), (.var "conversion_str")])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Python_ast_unparse_c_append_interpolation_conversion_L745_spec : Prop :=
  ∀ (h : CHeap) (a_writer : CVal) (i_conversion : Int),
    (((evalBinOp .lt (CVal.int i_conversion) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_conversion_L745_fn [a_writer, (CVal.int i_conversion)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int i_conversion) (CVal.int 0))).truthy = false → (i_conversion == 97) = false → (i_conversion == 114) = false → (i_conversion == 115) = false → ((callCFuncHeap c_Python_ast_unparse_c_append_interpolation_conversion_L745_fn [a_writer, (CVal.int i_conversion)] h).exc.isSome = true ∧ callCFuncRet c_Python_ast_unparse_c_append_interpolation_conversion_L745_fn [a_writer, (CVal.int i_conversion)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "append_charp" [a_writer, (CVal.str "!a")] h; (((evalBinOp .lt (CVal.int i_conversion) (CVal.int 0))).truthy = false → i_conversion = 97 → ((evalBinOp .eq (evalUnOp .neg (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet c_Python_ast_unparse_c_append_interpolation_conversion_L745_fn [a_writer, (CVal.int i_conversion)] h = (CVal.int 0))))

theorem c_Python_ast_unparse_c_append_interpolation_conversion_L745_thm : c_Python_ast_unparse_c_append_interpolation_conversion_L745_spec := by unfold c_Python_ast_unparse_c_append_interpolation_conversion_L745_spec c_Python_ast_unparse_c_append_interpolation_conversion_L745_fn; c_wp_v3

/-- Mirror of `Python/bltinmodule.c:1167-1310` (`builtin_exec_impl`). -/
def c_Python_bltinmodule_c_builtin_exec_impl_L1167_fn (fuel : Nat) : CFunc :=
  { name := "builtin_exec_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1167
    lineEnd := 1310
    params := ["module", "source", "globals", "locals", "closure"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "fromframe" (.int 0)) (.seq (.ifElse (.binop .ne (.var "globals") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")])) (.ifElse (.binop .ne (.call "_PyEval_GetFrame" []) (.int 0)) (.seq (.assignLocal "fromframe" (.int 1)) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "globals") (.int 0))])) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")]))))) (.seq (.callAssign "globals" "_PyEval_GetGlobalsFromRunningMain" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "globals and locals cannot be NULL")])) .nop) .nop) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")])))))) (.seq (.ifElse (.binop .ne (.var "locals") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "locals")])) (.ifElse (.var "fromframe") (.seq (.callAssign "locals" "_PyEval_GetFrameLocals" []) (.ifElse (.binop .eq (.var "locals") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "globals")])) (.ret (.int 0)))) .nop)) (.callAssign "locals" "__cwp_Py_NewRef" [(.var "globals")]))) (.seq (.ifElse (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "globals")]), (.binop .shl (.int 1) (.int 29))]) (.call "__cwp_PyObject_TypeCheck" [(.var "globals"), (.unop .addr (.var "PyFrozenDict_Type"))]))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "exec() globals must be a dict or a frozendict, not %T"), (.var "globals")])) .nop) (.seq (.ifElse (.unop .not (.call "PyMapping_Check" [(.var "locals")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "locals must be a mapping or None, not %.100s"), (.field (.call "__cwp_Py_TYPE" [(.var "locals")]) "tp_name")])) .nop) (.seq (.ifElse (.binop .lt (.call "_PyEval_EnsureBuiltins" [(.var "tstate"), (.var "globals"), (.int 0)]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "closure") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "closure" (.int 0)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "source"), (.unop .addr (.var "PyCode_Type"))]) (.seq (.callAssign "num_free" "PyCode_GetNumFree" [(.var "source")]) (.seq (.ifElse (.binop .eq (.var "num_free") (.int 0)) (.ifElse (.var "closure") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "cannot use a closure with this code object")])) .nop) (.seq (.assignLocal "closure_is_ok" (.binop .and (.binop .and (.var "closure") (.call "__cwp_Py_IS_TYPE" [(.var "closure"), (.unop .addr (.var "PyTuple_Type"))])) (.binop .eq (.call "__cwp_PyTuple_GET_SIZE" [(.var "closure")]) (.var "num_free")))) (.seq (.ifElse (.var "closure_is_ok") (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "num_free")) (.seq (.seq (.callAssign "cell" "__cwp_PyTuple_GET_ITEM" [(.var "closure"), (.var "i")]) (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "cell"), (.unop .addr (.var "PyCell_Type"))])) (.assignLocal "closure_is_ok" (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) .nop) (.ifElse (.unop .not (.var "closure_is_ok")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "code object requires a closure of exactly length %zd"), (.var "num_free")])) .nop)))) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "exec"), (.str "O"), (.var "source")]) (.int 0)) .nop .nop) (.ifElse (.unop .not (.var "closure")) (.callAssign "v" "PyEval_EvalCode" [(.var "source"), (.var "globals"), (.var "locals")]) (.callAssign "v" "PyEval_EvalCodeEx" [(.var "source"), (.var "globals"), (.var "locals"), (.int 0), (.int 0), (.int 0), (.int 0)]))))) (.seq (.ifElse (.binop .ne (.var "closure") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "closure can only be used when source is a code object")])) .nop) (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.assignField (.var "cf") "cf_flags" (.int 256)) (.seq (.callAssign "str" "_Py_SourceAsString" [(.var "source"), (.str "exec"), (.str "string, bytes or code"), (.unop .addr (.var "cf")), (.unop .addr (.var "source_copy"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) .nop .nop) (.seq (.ifElse (.call "PyEval_MergeCompilerFlags" [(.unop .addr (.var "cf"))]) (.callAssign "v" "PyRun_StringFlags" [(.var "str"), (.int 257), (.var "globals"), (.var "locals"), (.unop .addr (.var "cf"))]) (.callAssign "v" "PyRun_StringFlags" [(.var "str"), (.int 257), (.var "globals"), (.var "locals"), (.int 0)])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source_copy")]))))))))) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "globals")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "locals")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.seq (.ret (.call "__cwp_Py_None" [])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "globals")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "locals")])) (.ret (.int 0)))))))))))))))))) }

def c_Python_bltinmodule_c_builtin_exec_impl_L1167_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_source : Nat) (o_globals : Nat) (o_locals : Nat) (o_closure : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_HasFeature" [(((s_1.2.incRef o_globals).incRef o_locals).fields o_globals "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] ((s_1.2.incRef o_globals).incRef o_locals); let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_globals), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "exec() globals must be a dict or a frozendict, not %T"), (CVal.ptr o_globals)] s_3.2; let s_5 := defaultCEnv "PyMapping_Check" [(CVal.ptr o_locals)] s_4.2; let s_6 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "locals must be a mapping or None, not %.100s"), (fieldVal s_5.2 (s_5.2.fields o_locals "__type__") "tp_name")] s_5.2; let s_7 := defaultCEnv "_PyEval_EnsureBuiltins" [s_1.1, (CVal.ptr o_globals), (CVal.int 0)] s_6.2; let s_8 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_source), (evalUnOp .addr CVal.null)] s_7.2; let s_9 := defaultCEnv "PyCode_GetNumFree" [(CVal.ptr o_source)] s_8.2; let s_10 := defaultCEnv "PySys_Audit" [(CVal.str "exec"), (CVal.str "O"), (CVal.ptr o_source)] s_9.2; let s_11 := defaultCEnv "PyEval_EvalCode" [(CVal.ptr o_source), (CVal.ptr o_globals), (CVal.ptr o_locals)] s_10.2; (((evalBinOp .ne (CVal.ptr o_globals) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .ne (CVal.ptr o_locals) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalUnOp .not (evalBinOp .or s_2.1 s_3.1))).truthy = true → ((evalUnOp .not s_5.1)).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.ptr o_closure) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (s_8.1).truthy = true → ((evalBinOp .eq s_9.1 (CVal.int 0))).truthy = true → ((CVal.int 0)).truthy = false → ((evalBinOp .lt s_10.1 (CVal.int 0))).truthy = true → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_11.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_bltinmodule_c_builtin_exec_impl_L1167_fn (fuel + 2)) [a_module, (CVal.ptr o_source), (CVal.ptr o_globals), (CVal.ptr o_locals), (CVal.ptr o_closure)] h).exc.isSome = true ∧ callCFuncRet (c_Python_bltinmodule_c_builtin_exec_impl_L1167_fn (fuel + 2)) [a_module, (CVal.ptr o_source), (CVal.ptr o_globals), (CVal.ptr o_locals), (CVal.ptr o_closure)] h = (CVal.opaque "Py_None" []))))

theorem c_Python_bltinmodule_c_builtin_exec_impl_L1167_thm : c_Python_bltinmodule_c_builtin_exec_impl_L1167_spec := by unfold c_Python_bltinmodule_c_builtin_exec_impl_L1167_spec c_Python_bltinmodule_c_builtin_exec_impl_L1167_fn; c_wp_v3

/-- Mirror of `Python/bltinmodule.c:1450-1504` (`map_new`). -/
def c_Python_bltinmodule_c_map_new_L1450_fn (fuel : Nat) : CFunc :=
  { name := "map_new"
    pyFile := "Python/bltinmodule.c"
    lineStart := 1450
    lineEnd := 1504
    params := ["type", "args", "kwds"]
    body := (.seq (.assignLocal "strict" (.int 0)) (.seq (.ifElse (.var "kwds") (.seq (.callAssign "empty" "PyTuple_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "empty") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "strict"), (.int 0)])) (.seq (.callAssign "parsed" "PyArg_ParseTupleAndKeywords" [(.var "empty"), (.var "kwds"), (.str "|$p:map"), (.var "kwlist"), (.unop .addr (.var "strict"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "empty")])) (.ifElse (.unop .not (.var "parsed")) (.ret (.int 0)) .nop)))))) .nop) (.seq (.callAssign "numargs" "PyTuple_Size" [(.var "args")]) (.seq (.ifElse (.binop .lt (.var "numargs") (.int 2)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "map() must have at least two arguments.")])) (.ret (.int 0))) .nop) (.seq (.callAssign "iters" "PyTuple_New" [(.binop .sub (.var "numargs") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "iters") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.var "numargs")) (.seq (.seq (.callAssign "it" "PyObject_GetIter" [(.call "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.var "i")])]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iters")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "iters"), (.binop .sub (.var "i") (.int 1)), (.var "it")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "lz" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "lz") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "iters")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "lz") "iters" (.var "iters")) (.seq (.callAssign "func" "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.int 0)]) (.seq (.assignField (.var "lz") "func" (.call "__cwp_Py_NewRef" [(.var "func")])) (.seq (.assignField (.var "lz") "strict" (.var "strict")) (.ret (.var "lz"))))))))))))))) }

def c_Python_bltinmodule_c_map_new_L1450_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_args : Nat) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 0)] h; ((a_kwds).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_map_new_L1450_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyArg_ParseTupleAndKeywords" [s_1.1, a_kwds, (CVal.str "|$p:map"), (CVal.opaque "init_list" [(CVal.str "strict"), (CVal.int 0)]), (evalUnOp .addr (CVal.int 0))] s_1.2; ((a_kwds).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_map_new_L1450_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_map_new_L1450_thm : c_Python_bltinmodule_c_map_new_L1450_spec := by unfold c_Python_bltinmodule_c_map_new_L1450_spec c_Python_bltinmodule_c_map_new_L1450_fn; c_wp_v3

/-- Mirror of `Python/bltinmodule.c:2420-2659` (`builtin_input_impl`). -/
def c_Python_bltinmodule_c_builtin_input_impl_L2420_fn : CFunc :=
  { name := "builtin_input_impl"
    pyFile := "Python/bltinmodule.c"
    lineStart := 2420
    lineEnd := 2659
    params := ["module", "prompt"]
    body := (.seq (.assignLocal "fin" (.int 0)) (.seq (.assignLocal "fout" (.int 0)) (.seq (.assignLocal "ferr" (.int 0)) (.seq (.callAssign "fin" "PySys_GetAttr" [(.unop .addr (.opaque "_Py_ID:stdin" []))]) (.seq (.ifElse (.binop .eq (.var "fin") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "fin") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "lost sys.stdin")])) .nop) (.seq (.callAssign "fout" "PySys_GetAttr" [(.unop .addr (.opaque "_Py_ID:stdout" []))]) (.seq (.ifElse (.binop .eq (.var "fout") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "fout") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "lost sys.stdout")])) .nop) (.seq (.callAssign "ferr" "PySys_GetAttr" [(.unop .addr (.opaque "_Py_ID:stderr" []))]) (.seq (.ifElse (.binop .eq (.var "ferr") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "ferr") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "lost sys.stderr")])) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "builtins.input"), (.str "O"), (.ite (.var "prompt") (.var "prompt") (.unop .addr (.opaque "Py_None" [])))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "ferr")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.callAssign "tmp" "PyObject_CallMethodNoArgs" [(.var "fin"), (.unop .addr (.opaque "_Py_ID:fileno" []))]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "tty" (.int 0))) (.seq (.callAssign "fd" "PyLong_AsLong" [(.var "tmp")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tmp")])) (.seq (.ifElse (.binop .and (.binop .lt (.var "fd") (.int 0)) (.call "PyErr_Occurred" [])) .nop .nop) (.assignLocal "tty" (.binop .and (.binop .eq (.var "fd") (.call "fileno" [(.var "stdin")])) (.call "isatty" [(.var "fd")]))))))) (.seq (.ifElse (.var "tty") (.seq (.callAssign "tmp" "PyObject_CallMethodNoArgs" [(.var "fout"), (.unop .addr (.opaque "_Py_ID:fileno" []))]) (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "tty" (.int 0))) (.seq (.callAssign "fd" "PyLong_AsLong" [(.var "tmp")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tmp")])) (.seq (.ifElse (.binop .and (.binop .lt (.var "fd") (.int 0)) (.call "PyErr_Occurred" [])) .nop .nop) (.assignLocal "tty" (.binop .and (.binop .eq (.var "fd") (.call "fileno" [(.var "stdout")])) (.call "isatty" [(.var "fd")])))))))) .nop) (.seq (.ifElse (.var "tty") (.seq (.assignLocal "po" (.int 0)) (.seq (.assignLocal "s" (.int 0)) (.seq (.seq (.assignLocal "stdin_encoding" (.int 0)) (.assignLocal "stdin_errors" (.int 0))) (.seq (.seq (.assignLocal "stdout_encoding" (.int 0)) (.assignLocal "stdout_errors" (.int 0))) (.seq (.callAssign "stdin_encoding" "PyObject_GetAttr" [(.var "fin"), (.unop .addr (.opaque "_Py_ID:encoding" []))]) (.seq (.ifElse (.binop .eq (.var "stdin_encoding") (.int 0)) (.assignLocal "tty" (.int 0)) .nop) (.seq (.callAssign "stdin_errors" "PyObject_GetAttr" [(.var "fin"), (.unop .addr (.opaque "_Py_ID:errors" []))]) (.seq (.ifElse (.binop .eq (.var "stdin_errors") (.int 0)) (.assignLocal "tty" (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "stdin_encoding")]), (.binop .shl (.int 1) (.int 28))])) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "stdin_errors")]), (.binop .shl (.int 1) (.int 28))]))) (.assignLocal "tty" (.int 0)) .nop) (.seq (.callAssign "stdin_encoding_str" "PyUnicode_AsUTF8" [(.var "stdin_encoding")]) (.seq (.ifElse (.binop .eq (.var "stdin_encoding_str") (.int 0)) .nop .nop) (.seq (.callAssign "stdin_errors_str" "PyUnicode_AsUTF8" [(.var "stdin_errors")]) (.seq (.ifElse (.binop .eq (.var "stdin_errors_str") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "fout")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.ifElse (.binop .ne (.var "prompt") (.int 0)) (.seq (.callAssign "stdout_encoding" "PyObject_GetAttr" [(.var "fout"), (.unop .addr (.opaque "_Py_ID:encoding" []))]) (.seq (.ifElse (.binop .eq (.var "stdout_encoding") (.int 0)) (.assignLocal "tty" (.int 0)) .nop) (.seq (.callAssign "stdout_errors" "PyObject_GetAttr" [(.var "fout"), (.unop .addr (.opaque "_Py_ID:errors" []))]) (.seq (.ifElse (.binop .eq (.var "stdout_errors") (.int 0)) (.assignLocal "tty" (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "stdout_encoding")]), (.binop .shl (.int 1) (.int 28))])) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "stdout_errors")]), (.binop .shl (.int 1) (.int 28))]))) (.assignLocal "tty" (.int 0)) .nop) (.seq (.callAssign "stdout_encoding_str" "PyUnicode_AsUTF8" [(.var "stdout_encoding")]) (.seq (.ifElse (.binop .eq (.var "stdout_encoding_str") (.int 0)) .nop .nop) (.seq (.callAssign "stdout_errors_str" "PyUnicode_AsUTF8" [(.var "stdout_errors")]) (.seq (.ifElse (.binop .eq (.var "stdout_errors_str") (.int 0)) .nop .nop) (.seq (.callAssign "stringpo" "PyObject_Str" [(.var "prompt")]) (.seq (.ifElse (.binop .eq (.var "stringpo") (.int 0)) .nop .nop) (.seq (.callAssign "po" "PyUnicode_AsEncodedString" [(.var "stringpo"), (.var "stdout_encoding_str"), (.var "stdout_errors_str")]) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "stdout_encoding"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "stdout_errors"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "stringpo"))])) (.seq (.ifElse (.binop .eq (.var "po") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "po")]), (.binop .shl (.int 1) (.int 27))])])) (.seq (.callAssign "promptstr" "__cwp_PyBytes_AS_STRING" [(.var "po")]) (.ifElse (.binop .ne (.call "strlen" [(.var "promptstr")]) (.call "__cwp_PyBytes_GET_SIZE" [(.var "po")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "input: prompt string cannot contain null characters")])) .nop))))))))))))))))))) (.seq (.assignLocal "po" (.int 0)) (.assignLocal "promptstr" (.str "")))) (.seq (.callAssign "s" "PyOS_Readline" [(.var "stdin"), (.var "stdout"), (.var "promptstr")]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.seq (.exprStmt (.call "PyErr_CheckSignals" [])) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_KeyboardInterrupt")])) .nop)) .nop) (.seq (.callAssign "len" "strlen" [(.var "s")]) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_EOFError")])) (.assignLocal "result" (.int 0))) (.ifElse (.binop .gt (.var "len") (.int 9223372036854775807)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "input: input too long")])) (.assignLocal "result" (.int 0))) (.seq (.assignLocal "len" (.binop .sub (.var "len") (.int 1))) (.seq (.ifElse (.binop .and (.binop .ne (.var "len") (.int 0)) (.binop .eq (.index (.var "s") (.binop .sub (.var "len") (.int 1))) (.int 13))) (.assignLocal "len" (.binop .sub (.var "len") (.int 1))) .nop) (.callAssign "result" "PyUnicode_Decode" [(.var "s"), (.var "len"), (.var "stdin_encoding_str"), (.var "stdin_errors_str")]))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "stdin_encoding")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "stdin_errors")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "po")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "s")])) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "builtins.input/result"), (.str "O"), (.var "result")]) (.int 0)) .nop .nop) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fin")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fout")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ferr")])) (.seq (.ret (.var "result")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "stdin_encoding")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "stdout_encoding")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "stdin_errors")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "stdout_errors")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "po")])) (.seq (.ifElse (.var "tty") .nop .nop) (.exprStmt (.call "PyErr_Clear" [])))))))))))))))))))))))))))))))))))) .nop) (.seq (.ifElse (.binop .ne (.var "prompt") (.int 0)) (.ifElse (.binop .ne (.call "PyFile_WriteObject" [(.var "prompt"), (.var "fout"), (.int 1)]) (.int 0)) .nop .nop) .nop) (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "fout")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.callAssign "tmp" "PyFile_GetLine" [(.var "fin"), (.unop .neg (.int 1))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fin")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fout")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ferr")])) (.seq (.ret (.var "tmp")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "fin")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "fout")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "ferr")])) (.ret (.int 0)))))))))))))))))))))))))))))) }

def c_Python_bltinmodule_c_builtin_input_impl_L2420_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_prompt : CVal),
    (let s_1 := defaultCEnv "PySys_GetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stdin" []))] h; let s_2 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "lost sys.stdin")] s_1.2; let s_3 := defaultCEnv "PySys_GetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stdout" []))] s_2.2; let s_4 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "lost sys.stdout")] s_3.2; let s_5 := defaultCEnv "PySys_GetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" []))] s_4.2; let s_6 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "lost sys.stderr")] s_5.2; let s_7 := defaultCEnv "PySys_Audit" [(CVal.str "builtins.input"), (CVal.str "O"), (cond (a_prompt).truthy a_prompt (evalUnOp .addr (CVal.opaque "Py_None" [])))] s_6.2; let s_8 := defaultCEnv "_PyFile_Flush" [s_5.1] s_7.2; let s_9 := defaultCEnv "PyObject_CallMethodNoArgs" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:fileno" []))] (s_8.2.setExc none); let s_10 := defaultCEnv "PyFile_WriteObject" [a_prompt, s_3.1, (CVal.int 1)] (s_9.2.setExc none); let s_11 := defaultCEnv "_PyFile_Flush" [s_3.1] s_10.2; let s_12 := defaultCEnv "PyFile_GetLine" [s_1.1, (evalUnOp .neg (CVal.int 1))] s_11.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_9.1 (CVal.int 0))).truthy = true → ((CVal.int 0)).truthy = false → ((CVal.int 0)).truthy = false → ((evalBinOp .ne a_prompt (CVal.int 0))).truthy = true → ((evalBinOp .ne s_10.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_11.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_bltinmodule_c_builtin_input_impl_L2420_fn [a_module, a_prompt] h).exc = none ∧ callCFuncRet c_Python_bltinmodule_c_builtin_input_impl_L2420_fn [a_module, a_prompt] h = s_12.1)))

theorem c_Python_bltinmodule_c_builtin_input_impl_L2420_thm : c_Python_bltinmodule_c_builtin_input_impl_L2420_spec := by unfold c_Python_bltinmodule_c_builtin_input_impl_L2420_spec c_Python_bltinmodule_c_builtin_input_impl_L2420_fn; c_wp_v3

/-- Mirror of `Python/bltinmodule.c:3181-3245` (`zip_new`). -/
def c_Python_bltinmodule_c_zip_new_L3181_fn (fuel : Nat) : CFunc :=
  { name := "zip_new"
    pyFile := "Python/bltinmodule.c"
    lineStart := 3181
    lineEnd := 3245
    params := ["type", "args", "kwds"]
    body := (.seq (.assignLocal "strict" (.int 0)) (.seq (.ifElse (.var "kwds") (.seq (.callAssign "empty" "PyTuple_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "empty") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "strict"), (.int 0)])) (.seq (.callAssign "parsed" "PyArg_ParseTupleAndKeywords" [(.var "empty"), (.var "kwds"), (.str "|$p:zip"), (.var "kwlist"), (.unop .addr (.var "strict"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "empty")])) (.ifElse (.unop .not (.var "parsed")) (.ret (.int 0)) .nop)))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])])) (.seq (.callAssign "tuplesize" "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.seq (.callAssign "ittuple" "PyTuple_New" [(.var "tuplesize")]) (.seq (.ifElse (.binop .eq (.var "ittuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "tuplesize")) (.seq (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "args"), (.var "i")]) (.seq (.callAssign "it" "PyObject_GetIter" [(.var "item")]) (.seq (.ifElse (.binop .eq (.var "it") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ittuple")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "ittuple"), (.var "i"), (.var "it")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "result" "PyTuple_New" [(.var "tuplesize")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ittuple")])) (.ret (.int 0))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "tuplesize")) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "result"), (.var "i"), (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "lz" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "lz") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ittuple")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "lz") "ittuple" (.var "ittuple")) (.seq (.assignField (.var "lz") "tuplesize" (.var "tuplesize")) (.seq (.assignField (.var "lz") "result" (.var "result")) (.seq (.assignField (.var "lz") "strict" (.var "strict")) (.ret (.var "lz")))))))))))))))))) }

def c_Python_bltinmodule_c_zip_new_L3181_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_type : CVal) (o_args : Nat) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 0)] h; ((a_kwds).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_zip_new_L3181_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyArg_ParseTupleAndKeywords" [s_1.1, a_kwds, (CVal.str "|$p:zip"), (CVal.opaque "init_list" [(CVal.str "strict"), (CVal.int 0)]), (evalUnOp .addr (CVal.int 0))] s_1.2; ((a_kwds).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_bltinmodule_c_zip_new_L3181_fn (fuel + 2)) [a_type, (CVal.ptr o_args), a_kwds] h = (CVal.int 0))))

theorem c_Python_bltinmodule_c_zip_new_L3181_thm : c_Python_bltinmodule_c_zip_new_L3181_spec := by unfold c_Python_bltinmodule_c_zip_new_L3181_spec c_Python_bltinmodule_c_zip_new_L3181_fn; c_wp_v3

/-- Mirror of `Python/codecs.c:1565-1695` (`_PyCodec_InitRegistry`). -/
def c_Python_codecs_c__PyCodec_InitRegistry_L1565_fn (fuel : Nat) : CFunc :=
  { name := "_PyCodec_InitRegistry"
    pyFile := "Python/codecs.c"
    lineStart := 1565
    lineEnd := 1695
    params := ["interp"]
    body := (.seq (.assignLocal "methods" (.opaque "init_list" [(.opaque "init_list" [(.str "strict"), (.opaque "init_list" [(.str "strict_errors"), (.var "strict_errors"), (.int 8), (.str "Implements the 'strict' error handling, which raises a UnicodeError on coding er")])]), (.opaque "init_list" [(.str "ignore"), (.opaque "init_list" [(.str "ignore_errors"), (.var "ignore_errors"), (.int 8), (.str "Implements the 'ignore' error handling, which ignores malformed data and continu")])]), (.opaque "init_list" [(.str "replace"), (.opaque "init_list" [(.str "replace_errors"), (.var "replace_errors"), (.int 8), (.str "Implements the 'replace' error handling, which replaces malformed data with a re")])]), (.opaque "init_list" [(.str "xmlcharrefreplace"), (.opaque "init_list" [(.str "xmlcharrefreplace_errors"), (.var "xmlcharrefreplace_errors"), (.int 8), (.str "Implements the 'xmlcharrefreplace' error handling, which replaces an unencodable")])])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "interp") "codecs") "initialized") (.int 0))])) (.seq (.assignField (.field (.var "interp") "codecs") "search_path" (.call "PyList_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "codecs") "search_path") (.int 0)) (.ret (.call "PyStatus_NoMemory" [])) .nop) (.seq (.assignField (.field (.var "interp") "codecs") "search_cache" (.call "PyDict_New" [])) (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "codecs") "search_cache") (.int 0)) (.ret (.call "PyStatus_NoMemory" [])) .nop) (.seq (.assignField (.field (.var "interp") "codecs") "error_registry" (.call "PyDict_New" [])) (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "codecs") "error_registry") (.int 0)) (.ret (.call "PyStatus_NoMemory" [])) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.seq (.callAssign "func" "PyCMethod_New" [(.unop .addr (.field (.index (.var "methods") (.var "i")) "def")), (.int 0), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.call "PyStatus_NoMemory" [])) .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.field (.field (.var "interp") "codecs") "error_registry"), (.field (.index (.var "methods") (.var "i")) "name"), (.var "func")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])) (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.call "PyStatus_Error" [(.str "Failed to insert into codec error registry")])) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.field (.var "interp") "codecs") "initialized" (.int 1)) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "encodings")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_Py_DumpPathConfig" [(.var "tstate")])) (.ret (.call "PyStatus_Error" [(.str "Failed to import encodings module")])))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.call "PyStatus_Ok" [])))))))))))))))) }

def c_Python_codecs_c__PyCodec_InitRegistry_L1565_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyStatus_NoMemory" [] (setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1) ((setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1).fields o_interp "codecs") "search_path") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_codecs_c__PyCodec_InitRegistry_L1565_fn (fuel + 2)) [(CVal.ptr o_interp)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; let s_2 := defaultCEnv "PyDict_New" [] (setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1); let s_3 := defaultCEnv "PyStatus_NoMemory" [] (setFieldVal s_2.2 ((setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1).fields o_interp "codecs") "search_cache" s_2.1); (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1) ((setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1).fields o_interp "codecs") "search_path") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 ((setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1).fields o_interp "codecs") "search_cache" s_2.1) ((setFieldVal s_2.2 ((setFieldVal s_1.2 (h.fields o_interp "codecs") "search_path" s_1.1).fields o_interp "codecs") "search_cache" s_2.1).fields o_interp "codecs") "search_cache") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_codecs_c__PyCodec_InitRegistry_L1565_fn (fuel + 2)) [(CVal.ptr o_interp)] h = s_3.1)))

theorem c_Python_codecs_c__PyCodec_InitRegistry_L1565_thm : c_Python_codecs_c__PyCodec_InitRegistry_L1565_spec := by unfold c_Python_codecs_c__PyCodec_InitRegistry_L1565_spec c_Python_codecs_c__PyCodec_InitRegistry_L1565_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:1206-1212` (`codegen_defaults`). -/
def c_Python_codegen_c_codegen_defaults_L1206_fn (fuel : Nat) : CFunc :=
  { name := "codegen_defaults"
    pyFile := "Python/codegen.c"
    lineStart := 1206
    lineEnd := 1212
    params := ["c", "args", "loc"]
    body := (.seq (.seq (.assignLocal "seq" (.field (.var "args") "defaults")) (.seq (.assignLocal "_i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "_i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "_i"))) (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.var "elt")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "_i" (.binop .add (.var "_i") (.int 1))))))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 49), (.ite (.binop .eq (.field (.var "args") "defaults") (.int 0)) (.int 0) (.field (.field (.var "args") "defaults") "size")), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_defaults_L1206_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_args : Nat) (a_loc : CVal),
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, (indexVal h (fieldVal h (h.fields o_args "defaults") "typed_elements") (CVal.int 0))] h; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (h.fields o_args "defaults") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "defaults") "size")))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_defaults_L1206_fn (fuel + 2)) [a_c, (CVal.ptr o_args), a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 49), (cond ((evalBinOp .eq (s_1.2.fields o_args "defaults") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (s_1.2.fields o_args "defaults") "size")), a_loc] s_1.2; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (h.fields o_args "defaults") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "defaults") "size")))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_defaults_L1206_fn (fuel + 2)) [a_c, (CVal.ptr o_args), a_loc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_defaults_L1206_thm : c_Python_codegen_c_codegen_defaults_L1206_spec := by unfold c_Python_codegen_c_codegen_defaults_L1206_spec c_Python_codegen_c_codegen_defaults_L1206_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:1215-1233` (`codegen_default_arguments`). -/
def c_Python_codegen_c_codegen_default_arguments_L1215_fn : CFunc :=
  { name := "codegen_default_arguments"
    pyFile := "Python/codegen.c"
    lineStart := 1215
    lineEnd := 1233
    params := ["c", "loc", "args"]
    body := (.seq (.assignLocal "funcflags" (.int 0)) (.seq (.ifElse (.binop .and (.field (.var "args") "defaults") (.binop .gt (.ite (.binop .eq (.field (.var "args") "defaults") (.int 0)) (.int 0) (.field (.field (.var "args") "defaults") "size")) (.int 0))) (.seq (.ifElse (.binop .eq (.call "codegen_defaults" [(.var "c"), (.var "args"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "funcflags" (.binop .bor (.var "funcflags") (.int 1)))) .nop) (.seq (.ifElse (.field (.var "args") "kwonlyargs") (.seq (.callAssign "res" "codegen_kwonlydefaults" [(.var "c"), (.var "loc"), (.field (.var "args") "kwonlyargs"), (.field (.var "args") "kw_defaults")]) (.seq (.ifElse (.binop .eq (.var "res") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .gt (.var "res") (.int 0)) (.assignLocal "funcflags" (.binop .bor (.var "funcflags") (.int 2))) .nop))) .nop) (.ret (.var "funcflags"))))) }

def c_Python_codegen_c_codegen_default_arguments_L1215_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_args : Nat),
    (((evalBinOp .and (h.fields o_args "defaults") (evalBinOp .gt (cond ((evalBinOp .eq (h.fields o_args "defaults") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "defaults") "size")) (CVal.int 0)))).truthy = false → ((h.fields o_args "kwonlyargs")).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_default_arguments_L1215_fn [a_c, a_loc, (CVal.ptr o_args)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "codegen_defaults" [a_c, (CVal.ptr o_args), a_loc] h; (((evalBinOp .and (h.fields o_args "defaults") (evalBinOp .gt (cond ((evalBinOp .eq (h.fields o_args "defaults") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (h.fields o_args "defaults") "size")) (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_default_arguments_L1215_fn [a_c, a_loc, (CVal.ptr o_args)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_default_arguments_L1215_thm : c_Python_codegen_c_codegen_default_arguments_L1215_spec := by unfold c_Python_codegen_c_codegen_default_arguments_L1215_spec c_Python_codegen_c_codegen_default_arguments_L1215_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:1797-1843` (`codegen_typealias`). -/
def c_Python_codegen_c_codegen_typealias_L1797_fn : CFunc :=
  { name := "codegen_typealias"
    pyFile := "Python/codegen.c"
    lineStart := 1797
    lineEnd := 1843
    params := ["c", "s"]
    body := (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.seq (.assignLocal "type_params" (.field (.field (.field (.var "s") "v") "TypeAlias") "type_params")) (.seq (.assignLocal "is_generic" (.binop .gt (.ite (.binop .eq (.var "type_params") (.int 0)) (.int 0) (.field (.var "type_params") "size")) (.int 0))) (.seq (.assignLocal "name" (.field (.field (.field (.field (.field (.field (.var "s") "v") "TypeAlias") "name") "v") "Name") "id")) (.seq (.ifElse (.var "is_generic") (.seq (.callAssign "type_params_name" "PyUnicode_FromFormat" [(.str "<generic parameters of %U>"), (.var "name")]) (.seq (.ifElse (.unop .not (.var "type_params_name")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "codegen_enter_scope" [(.var "c"), (.var "type_params_name"), (.int 6), (.var "type_params"), (.field (.var "loc") "lineno"), (.int 0), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "type_params_name")])) (.seq (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.var "name")]) (.int 0)) (.seq (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .lt (.call "codegen_type_params" [(.var "c"), (.var "type_params")]) (.int 0)) (.seq (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) (.ret (.unop .neg (.int 1)))) .nop))))))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.var "name")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "Py_None" []))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.callAssign "ret" "codegen_typealias_body" [(.var "c"), (.var "s")]) (.seq (.ifElse (.var "is_generic") (.ifElse (.binop .lt (.var "ret") (.int 0)) (.seq (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.ifElse (.var "is_generic") (.seq (.callAssign "co" "_PyCompile_OptimizeAndAssemble" [(.var "c"), (.int 0)]) (.seq (.exprStmt (.call "_PyCompile_ExitScope" [(.var "c")])) (.seq (.ifElse (.binop .eq (.var "co") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "codegen_make_closure" [(.var "c"), (.var "loc"), (.var "co"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "co")])) (.seq (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 31), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 50), (.int 0), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.var "name"), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))) }

def c_Python_codegen_c_codegen_typealias_L1797_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_s : Nat),
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<generic parameters of %U>"), (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "name") "v") "Name") "id")] h; (((evalBinOp .gt (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "type_params") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "type_params") "size")) (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_typealias_L1797_fn [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<generic parameters of %U>"), (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "name") "v") "Name") "id")] h; let s_2 := defaultCEnv "codegen_enter_scope" [a_c, s_1.1, (CVal.int 6), (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "type_params"), (fieldVal s_1.2 (CVal.opaque "compound_lit" []) "lineno"), (CVal.int 0), (CVal.int 0)] s_1.2; (((evalBinOp .gt (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "type_params") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "TypeAlias") "type_params") "size")) (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_typealias_L1797_fn [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_typealias_L1797_thm : c_Python_codegen_c_codegen_typealias_L1797_spec := by unfold c_Python_codegen_c_codegen_typealias_L1797_spec c_Python_codegen_c_codegen_typealias_L1797_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:1881-1906` (`codegen_check_compare`). -/
def c_Python_codegen_c_codegen_check_compare_L1881_fn (fuel : Nat) : CFunc :=
  { name := "codegen_check_compare"
    pyFile := "Python/codegen.c"
    lineStart := 1881
    lineEnd := 1906
    params := ["c", "e"]
    body := (.seq (.callAssign "left" "check_is_arg" [(.field (.field (.field (.var "e") "v") "Compare") "left")]) (.seq (.assignLocal "left_expr" (.field (.field (.field (.var "e") "v") "Compare") "left")) (.seq (.assignLocal "n" (.ite (.binop .eq (.field (.field (.field (.var "e") "v") "Compare") "ops") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "e") "v") "Compare") "ops") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "op" (.index (.field (.field (.field (.field (.var "e") "v") "Compare") "ops") "typed_elements") (.var "i"))) (.seq (.assignLocal "right_expr" (.index (.field (.field (.field (.field (.var "e") "v") "Compare") "comparators") "typed_elements") (.var "i"))) (.seq (.callAssign "right" "check_is_arg" [(.var "right_expr")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "op") (.int 7)) (.binop .eq (.var "op") (.int 8))) (.ifElse (.binop .or (.unop .not (.var "right")) (.unop .not (.var "left"))) (.seq (.assignLocal "msg" (.ite (.binop .eq (.var "op") (.int 7)) (.str "\\\"is\\\" with '%.200s' literal. Did you mean \\\"==\\\"?") (.str "\\\"is not\\\" with '%.200s' literal. Did you mean \\\"!=\\\"?"))) (.seq (.assignLocal "literal" (.ite (.unop .not (.var "left")) (.var "left_expr") (.var "right_expr"))) (.ret (.call "_PyCompile_Warn" [(.var "c"), (.opaque "compound_lit" []), (.var "msg"), (.field (.call "infer_type" [(.var "literal")]) "tp_name")])))) .nop) .nop) (.seq (.assignLocal "left" (.var "right")) (.assignLocal "left_expr" (.var "right_expr"))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))))) }

def c_Python_codegen_c_codegen_check_compare_L1881_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_e : Nat),
    (let s_1 := defaultCEnv "check_is_arg" [(fieldVal h (fieldVal h (h.fields o_e "v") "Compare") "left")] h; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") "size")))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_check_compare_L1881_fn (fuel + 2)) [a_c, (CVal.ptr o_e)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_is_arg" [(fieldVal h (fieldVal h (h.fields o_e "v") "Compare") "left")] h; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") "size")))).truthy = true → ((evalBinOp .or (evalBinOp .eq (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") "typed_elements") (CVal.int 0)) (CVal.int 7)) (evalBinOp .eq (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") "typed_elements") (CVal.int 0)) (CVal.int 8)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (cond ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_e "v") "Compare") "ops") "size")))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_check_compare_L1881_fn (fuel + 2)) [a_c, (CVal.ptr o_e)] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_check_compare_L1881_thm : c_Python_codegen_c_codegen_check_compare_L1881_spec := by unfold c_Python_codegen_c_codegen_check_compare_L1881_spec c_Python_codegen_c_codegen_check_compare_L1881_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:2113-2138` (`codegen_if`). -/
def c_Python_codegen_c_codegen_if_L2113_fn (fuel : Nat) : CFunc :=
  { name := "codegen_if"
    pyFile := "Python/codegen.c"
    lineStart := 2113
    lineEnd := 2138
    params := ["c", "s"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "s") "kind") (.int 13))])) (.seq (.callAssign "end" "_PyInstructionSequence_NewLabel" [(.call "_PyCompile_InstrSequence" [(.var "c")])]) (.seq (.ifElse (.unop .not (.unop .not (.binop .eq (.field (.var "end") "id") (.field (.opaque "compound_lit" []) "id")))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.ite (.binop .eq (.field (.field (.field (.var "s") "v") "If") "orelse") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "s") "v") "If") "orelse") "size")) (.seq (.callAssign "orelse" "_PyInstructionSequence_NewLabel" [(.call "_PyCompile_InstrSequence" [(.var "c")])]) (.seq (.ifElse (.unop .not (.unop .not (.binop .eq (.field (.var "orelse") "id") (.field (.opaque "compound_lit" []) "id")))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "next" (.var "orelse")))) (.assignLocal "next" (.var "end"))) (.seq (.ifElse (.binop .eq (.call "codegen_jump_if" [(.var "c"), (.opaque "compound_lit" []), (.field (.field (.field (.var "s") "v") "If") "test"), (.var "next"), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "seq" (.field (.field (.field (.var "s") "v") "If") "body")) (.seq (.assignLocal "_i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "_i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "_i"))) (.ifElse (.binop .eq (.call "codegen_visit_stmt" [(.var "c"), (.var "elt")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "_i" (.binop .add (.var "_i") (.int 1))))))) (.seq (.ifElse (.ite (.binop .eq (.field (.field (.field (.var "s") "v") "If") "orelse") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "s") "v") "If") "orelse") "size")) (.seq (.ifElse (.binop .eq (.call "codegen_addop_j" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "NO_LOCATION"), (.int 260), (.var "end")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "_PyInstructionSequence_UseLabel" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.field (.var "next") "id")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "seq" (.field (.field (.field (.var "s") "v") "If") "orelse")) (.seq (.assignLocal "_i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "_i") (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "seq") "typed_elements") (.var "_i"))) (.ifElse (.binop .eq (.call "codegen_visit_stmt" [(.var "c"), (.var "elt")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "_i" (.binop .add (.var "_i") (.int 1))))))))) .nop) (.seq (.ifElse (.binop .eq (.call "_PyInstructionSequence_UseLabel" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.field (.var "end") "id")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))) }

def c_Python_codegen_c_codegen_if_L2113_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_s : Nat),
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "_PyInstructionSequence_NewLabel" [s_1.1] s_1.2; (((evalUnOp .not (evalUnOp .not (evalBinOp .eq (fieldVal s_2.2 s_2.1 "id") (fieldVal s_2.2 (CVal.opaque "compound_lit" []) "id"))))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_if_L2113_fn (fuel + 2)) [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "_PyInstructionSequence_NewLabel" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_2.2; let s_4 := defaultCEnv "_PyInstructionSequence_NewLabel" [s_3.1] s_3.2; (((evalUnOp .not (evalUnOp .not (evalBinOp .eq (fieldVal s_2.2 s_2.1 "id") (fieldVal s_2.2 (CVal.opaque "compound_lit" []) "id"))))).truthy = false → ((cond ((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_s "v") "If") "orelse") (CVal.int 0))).truthy (CVal.int 0) (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_s "v") "If") "orelse") "size"))).truthy = true → ((evalUnOp .not (evalUnOp .not (evalBinOp .eq (fieldVal s_4.2 s_4.1 "id") (fieldVal s_4.2 (CVal.opaque "compound_lit" []) "id"))))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_if_L2113_fn (fuel + 2)) [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_if_L2113_thm : c_Python_codegen_c_codegen_if_L2113_spec := by unfold c_Python_codegen_c_codegen_if_L2113_spec c_Python_codegen_c_codegen_if_L2113_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:2845-2850` (`codegen_try`). -/
def c_Python_codegen_c_codegen_try_L2845_fn : CFunc :=
  { name := "codegen_try"
    pyFile := "Python/codegen.c"
    lineStart := 2845
    lineEnd := 2850
    params := ["c", "s"]
    body := (.ifElse (.binop .and (.field (.field (.field (.var "s") "v") "Try") "finalbody") (.ite (.binop .eq (.field (.field (.field (.var "s") "v") "Try") "finalbody") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "s") "v") "Try") "finalbody") "size"))) (.ret (.call "codegen_try_finally" [(.var "c"), (.var "s")])) (.ret (.call "codegen_try_except" [(.var "c"), (.var "s")]))) }

def c_Python_codegen_c_codegen_try_L2845_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_s : Nat),
    (let s_1 := defaultCEnv "codegen_try_finally" [a_c, (CVal.ptr o_s)] h; (((evalBinOp .and (fieldVal h (fieldVal h (h.fields o_s "v") "Try") "finalbody") (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Try") "finalbody") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Try") "finalbody") "size")))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_try_L2845_fn [a_c, (CVal.ptr o_s)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "codegen_try_except" [a_c, (CVal.ptr o_s)] h; (((evalBinOp .and (fieldVal h (fieldVal h (h.fields o_s "v") "Try") "finalbody") (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Try") "finalbody") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Try") "finalbody") "size")))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_try_L2845_fn [a_c, (CVal.ptr o_s)] h = s_1.1)))

theorem c_Python_codegen_c_codegen_try_L2845_thm : c_Python_codegen_c_codegen_try_L2845_spec := by unfold c_Python_codegen_c_codegen_try_L2845_spec c_Python_codegen_c_codegen_try_L2845_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:2853-2861` (`codegen_try_star`). -/
def c_Python_codegen_c_codegen_try_star_L2853_fn : CFunc :=
  { name := "codegen_try_star"
    pyFile := "Python/codegen.c"
    lineStart := 2853
    lineEnd := 2861
    params := ["c", "s"]
    body := (.ifElse (.binop .and (.field (.field (.field (.var "s") "v") "TryStar") "finalbody") (.ite (.binop .eq (.field (.field (.field (.var "s") "v") "TryStar") "finalbody") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "s") "v") "TryStar") "finalbody") "size"))) (.ret (.call "codegen_try_star_finally" [(.var "c"), (.var "s")])) (.ret (.call "codegen_try_star_except" [(.var "c"), (.var "s")]))) }

def c_Python_codegen_c_codegen_try_star_L2853_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_s : Nat),
    (let s_1 := defaultCEnv "codegen_try_star_finally" [a_c, (CVal.ptr o_s)] h; (((evalBinOp .and (fieldVal h (fieldVal h (h.fields o_s "v") "TryStar") "finalbody") (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "TryStar") "finalbody") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "TryStar") "finalbody") "size")))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_try_star_L2853_fn [a_c, (CVal.ptr o_s)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "codegen_try_star_except" [a_c, (CVal.ptr o_s)] h; (((evalBinOp .and (fieldVal h (fieldVal h (h.fields o_s "v") "TryStar") "finalbody") (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "TryStar") "finalbody") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "TryStar") "finalbody") "size")))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_try_star_L2853_fn [a_c, (CVal.ptr o_s)] h = s_1.1)))

theorem c_Python_codegen_c_codegen_try_star_L2853_thm : c_Python_codegen_c_codegen_try_star_L2853_spec := by unfold c_Python_codegen_c_codegen_try_star_L2853_spec c_Python_codegen_c_codegen_try_star_L2853_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:2864-2903` (`codegen_import_as`). -/
def c_Python_codegen_c_codegen_import_as_L2864_fn (fuel : Nat) : CFunc :=
  { name := "codegen_import_as"
    pyFile := "Python/codegen.c"
    lineStart := 2864
    lineEnd := 2903
    params := ["c", "loc", "name", "asname"]
    body := (.seq (.callAssign "len" "__cwp_PyUnicode_GET_LENGTH" [(.var "name")]) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.var "len"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "dot") (.unop .neg (.int 1))) (.seq (.whileLoop fuel (.int 1) (.seq (.assignLocal "pos" (.binop .add (.var "dot") (.int 1))) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.var "pos"), (.var "len"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "attr" "PyUnicode_Substring" [(.var "name"), (.var "pos"), (.ite (.binop .ne (.var "dot") (.unop .neg (.int 1))) (.var "dot") (.var "len"))]) (.seq (.ifElse (.unop .not (.var "attr")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 71)) "flags") (.int 2)))])) (.seq (.callAssign "ret" "codegen_addop_o" [(.var "c"), (.var "loc"), (.int 71), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.var "attr")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attr")])) (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.seq (.ifElse (.binop .eq (.var "dot") (.unop .neg (.int 1))) .nop .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 116), (.int 2), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 29), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))))))) (.seq (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.var "asname"), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 29), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) .nop) (.ret (.call "codegen_nameop" [(.var "c"), (.var "loc"), (.var "asname"), (.int 2)])))))) }

def c_Python_codegen_c_codegen_import_as_L2864_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_name : CVal) (a_asname : CVal),
    (let s_1 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [a_name] h; let s_2 := defaultCEnv "PyUnicode_FindChar" [a_name, (CVal.int 46), (CVal.int 0), s_1.1, (CVal.int 1)] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_import_as_L2864_fn (fuel + 2)) [a_c, a_loc, a_name, a_asname] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [a_name] h; let s_2 := defaultCEnv "PyUnicode_FindChar" [a_name, (CVal.int 46), (CVal.int 0), s_1.1, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyUnicode_FindChar" [a_name, (CVal.int 46), (evalBinOp .add s_2.1 (CVal.int 1)), s_1.1, (CVal.int 1)] s_2.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 2)))).truthy = false → ((evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((CVal.int 1)).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 2)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_import_as_L2864_fn (fuel + 2)) [a_c, a_loc, a_name, a_asname] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_import_as_L2864_thm : c_Python_codegen_c_codegen_import_as_L2864_spec := by unfold c_Python_codegen_c_codegen_import_as_L2864_spec c_Python_codegen_c_codegen_import_as_L2864_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:2917-2971` (`codegen_import`). -/
def c_Python_codegen_c_codegen_import_L2917_fn (fuel : Nat) : CFunc :=
  { name := "codegen_import"
    pyFile := "Python/codegen.c"
    lineStart := 2917
    lineEnd := 2971
    params := ["c", "s"]
    body := (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.seq (.assignLocal "n" (.ite (.binop .eq (.field (.field (.field (.var "s") "v") "Import") "names") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "s") "v") "Import") "names") "size"))) (.seq (.callAssign "zero" "_PyLong_GetZero" []) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "alias" (.index (.field (.field (.field (.field (.var "s") "v") "Import") "names") "typed_elements") (.var "i"))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.var "zero")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.unop .addr (.opaque "Py_None" []))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.field (.field (.var "s") "v") "Import") "is_lazy") (.seq (.ifElse (.binop .eq (.call "codegen_validate_lazy_import" [(.var "c"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_name_custom" [(.var "c"), (.var "loc"), (.int 72), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.field (.var "alias") "name"), (.int 2), (.int 1)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.ifElse (.binop .or (.call "_PyCompile_InExceptionHandler" [(.var "c")]) (.binop .ne (.call "_PyCompile_ScopeType" [(.var "c")]) (.int 0))) (.ifElse (.binop .eq (.call "codegen_addop_name_custom" [(.var "c"), (.var "loc"), (.int 72), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.field (.var "alias") "name"), (.int 2), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_name_custom" [(.var "c"), (.var "loc"), (.int 72), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.field (.var "alias") "name"), (.int 2), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))) (.ifElse (.field (.var "alias") "asname") (.seq (.callAssign "r" "codegen_import_as" [(.var "c"), (.var "loc"), (.field (.var "alias") "name"), (.field (.var "alias") "asname")]) (.ifElse (.binop .eq (.var "r") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.seq (.assignLocal "tmp" (.field (.var "alias") "name")) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.field (.var "alias") "name"), (.int 46), (.int 0), (.call "__cwp_PyUnicode_GET_LENGTH" [(.field (.var "alias") "name")]), (.int 1)]) (.seq (.ifElse (.binop .ne (.var "dot") (.unop .neg (.int 1))) (.seq (.callAssign "tmp" "PyUnicode_Substring" [(.field (.var "alias") "name"), (.int 0), (.var "dot")]) (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.callAssign "r" "codegen_nameop" [(.var "c"), (.var "loc"), (.var "tmp"), (.int 2)]) (.seq (.ifElse (.binop .ne (.var "dot") (.unop .neg (.int 1))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tmp")])) .nop) (.ifElse (.binop .eq (.var "r") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))))) }

def c_Python_codegen_c_codegen_import_L2917_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_s : Nat),
    (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Import") "names") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Import") "names") "size")))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_import_L2917_fn (fuel + 2)) [a_c, (CVal.ptr o_s)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyLong_GetZero" [] h; let s_2 := defaultCEnv "codegen_addop_load_const" [a_c, (CVal.opaque "compound_lit" []), s_1.1] s_1.2; (((evalBinOp .lt (CVal.int 0) (cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "Import") "names") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "Import") "names") "size")))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_import_L2917_fn (fuel + 2)) [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_import_L2917_thm : c_Python_codegen_c_codegen_import_L2917_spec := by unfold c_Python_codegen_c_codegen_import_L2917_spec c_Python_codegen_c_codegen_import_L2917_fn; c_wp_v3

/-- Mirror of `Python/codegen.c:2974-3038` (`codegen_from_import`). -/
def c_Python_codegen_c_codegen_from_import_L2974_fn (fuel : Nat) : CFunc :=
  { name := "codegen_from_import"
    pyFile := "Python/codegen.c"
    lineStart := 2974
    lineEnd := 3038
    params := ["c", "s"]
    body := (.seq (.assignLocal "n" (.ite (.binop .eq (.field (.field (.field (.var "s") "v") "ImportFrom") "names") (.int 0)) (.int 0) (.field (.field (.field (.field (.var "s") "v") "ImportFrom") "names") "size"))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const_new" [(.var "c"), (.opaque "compound_lit" []), (.call "PyLong_FromLong" [(.field (.field (.field (.var "s") "v") "ImportFrom") "level")])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "names" "PyTuple_New" [(.var "n")]) (.seq (.ifElse (.unop .not (.var "names")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "alias" (.index (.field (.field (.field (.field (.var "s") "v") "ImportFrom") "names") "typed_elements") (.var "i"))) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "names"), (.var "i"), (.call "__cwp_Py_NewRef" [(.field (.var "alias") "name")])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const_new" [(.var "c"), (.opaque "compound_lit" []), (.var "names")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "from" (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" []))) (.seq (.ifElse (.field (.field (.field (.var "s") "v") "ImportFrom") "module") (.assignLocal "from" (.field (.field (.field (.var "s") "v") "ImportFrom") "module")) .nop) (.seq (.ifElse (.field (.field (.field (.var "s") "v") "ImportFrom") "is_lazy") (.seq (.assignLocal "alias" (.index (.field (.field (.field (.field (.var "s") "v") "ImportFrom") "names") "typed_elements") (.int 0))) (.seq (.ifElse (.binop .eq (.call "PyUnicode_READ_CHAR" [(.field (.var "alias") "name"), (.int 0)]) (.int 42)) (.ret (.call "_PyCompile_Error" [(.var "c"), (.opaque "compound_lit" []), (.str "cannot lazy import *")])) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_validate_lazy_import" [(.var "c"), (.opaque "compound_lit" [])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_name_custom" [(.var "c"), (.opaque "compound_lit" []), (.int 72), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.var "from"), (.int 2), (.int 1)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.seq (.assignLocal "alias" (.index (.field (.field (.field (.field (.var "s") "v") "ImportFrom") "names") "typed_elements") (.int 0))) (.ifElse (.binop .or (.binop .or (.call "_PyCompile_InExceptionHandler" [(.var "c")]) (.binop .ne (.call "_PyCompile_ScopeType" [(.var "c")]) (.int 0))) (.binop .eq (.call "PyUnicode_READ_CHAR" [(.field (.var "alias") "name"), (.int 0)]) (.int 42))) (.ifElse (.binop .eq (.call "codegen_addop_name_custom" [(.var "c"), (.opaque "compound_lit" []), (.int 72), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.var "from"), (.int 2), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.call "codegen_addop_name_custom" [(.var "c"), (.opaque "compound_lit" []), (.int 72), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.var "from"), (.int 2), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "alias" (.index (.field (.field (.field (.field (.var "s") "v") "ImportFrom") "names") "typed_elements") (.var "i"))) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.int 0)) (.binop .eq (.call "PyUnicode_READ_CHAR" [(.field (.var "alias") "name"), (.int 0)]) (.int 42))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "n") (.int 1))])) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 51), (.int 2), (.opaque "compound_lit" [])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 29), (.var "NO_LOCATION")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_name" [(.var "c"), (.opaque "compound_lit" []), (.int 71), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_names"), (.field (.var "alias") "name")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "store_name" (.field (.var "alias") "name")) (.seq (.ifElse (.field (.var "alias") "asname") (.assignLocal "store_name" (.field (.var "alias") "asname")) .nop) (.ifElse (.binop .eq (.call "codegen_nameop" [(.var "c"), (.opaque "compound_lit" []), (.var "store_name"), (.int 2)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 29), (.opaque "compound_lit" [])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))))) }

def c_Python_codegen_c_codegen_from_import_L2974_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_s : Nat),
    (let s_1 := defaultCEnv "PyLong_FromLong" [(fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "level")] h; let s_2 := defaultCEnv "codegen_addop_load_const_new" [a_c, (CVal.opaque "compound_lit" []), s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_from_import_L2974_fn (fuel + 2)) [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [(fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "level")] h; let s_2 := defaultCEnv "codegen_addop_load_const_new" [a_c, (CVal.opaque "compound_lit" []), s_1.1] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [(cond ((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "names") (CVal.int 0))).truthy (CVal.int 0) (fieldVal h (fieldVal h (fieldVal h (h.fields o_s "v") "ImportFrom") "names") "size"))] s_2.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_from_import_L2974_fn (fuel + 2)) [a_c, (CVal.ptr o_s)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_from_import_L2974_thm : c_Python_codegen_c_codegen_from_import_L2974_spec := by unfold c_Python_codegen_c_codegen_from_import_L2974_spec c_Python_codegen_c_codegen_from_import_L2974_fn; c_wp_v3

def entries : List Entry := [
  { id := "c-wp-Python-assemble-c-write-instr-L369"
    pyFile := "Python/assemble.c"
    pyFns := ["write_instr"]
    statement := "write_instr satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/assemble.c:369-405"
    status := .proven
    prop := ``c_Python_assemble_c_write_instr_L369_spec
    thm := some ``c_Python_assemble_c_write_instr_L369_thm },
  { id := "c-wp-Python-assemble-c-makecode-L576"
    pyFile := "Python/assemble.c"
    pyFns := ["makecode"]
    statement := "makecode satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/assemble.c:576-669"
    status := .proven
    prop := ``c_Python_assemble_c_makecode_L576_spec
    thm := some ``c_Python_assemble_c_makecode_L576_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-boolop-L140"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_boolop"]
    statement := "append_ast_boolop satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_unparse.c:140-159"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_boolop_L140_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_boolop_L140_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-args-L234"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_args"]
    statement := "append_ast_args satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/ast_unparse.c:234-297"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_args_L234_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_args_L234_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-dict-L327"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_dict"]
    statement := "append_ast_dict satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/ast_unparse.c:327-350"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_dict_L327_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_dict_L327_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-set-L353"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_set"]
    statement := "append_ast_set satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_unparse.c:353-365"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_set_L353_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_set_L353_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-list-L368"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_list"]
    statement := "append_ast_list satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_unparse.c:368-380"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_list_L368_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_list_L368_thm },
  { id := "c-wp-Python-ast-unparse-c-append-ast-tuple-L383"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_ast_tuple"]
    statement := "append_ast_tuple satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_unparse.c:383-403"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_ast_tuple_L383_spec
    thm := some ``c_Python_ast_unparse_c_append_ast_tuple_L383_thm },
  { id := "c-wp-Python-ast-unparse-c-append-interpolation-str-L713"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_interpolation_str"]
    statement := "append_interpolation_str satisfies exact postconditions on 2 branch path(s)"
    source := "Python/ast_unparse.c:713-728"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_interpolation_str_L713_spec
    thm := some ``c_Python_ast_unparse_c_append_interpolation_str_L713_thm },
  { id := "c-wp-Python-ast-unparse-c-append-interpolation-conversion-L745"
    pyFile := "Python/ast_unparse.c"
    pyFns := ["append_interpolation_conversion"]
    statement := "append_interpolation_conversion satisfies exact postconditions on 3 branch path(s)"
    source := "Python/ast_unparse.c:745-769"
    status := .proven
    prop := ``c_Python_ast_unparse_c_append_interpolation_conversion_L745_spec
    thm := some ``c_Python_ast_unparse_c_append_interpolation_conversion_L745_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-exec-impl-L1167"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_exec_impl"]
    statement := "builtin_exec_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/bltinmodule.c:1167-1310"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_exec_impl_L1167_spec
    thm := some ``c_Python_bltinmodule_c_builtin_exec_impl_L1167_thm },
  { id := "c-wp-Python-bltinmodule-c-map-new-L1450"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["map_new"]
    statement := "map_new satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/bltinmodule.c:1450-1504"
    status := .proven
    prop := ``c_Python_bltinmodule_c_map_new_L1450_spec
    thm := some ``c_Python_bltinmodule_c_map_new_L1450_thm },
  { id := "c-wp-Python-bltinmodule-c-builtin-input-impl-L2420"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["builtin_input_impl"]
    statement := "builtin_input_impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/bltinmodule.c:2420-2659"
    status := .proven
    prop := ``c_Python_bltinmodule_c_builtin_input_impl_L2420_spec
    thm := some ``c_Python_bltinmodule_c_builtin_input_impl_L2420_thm },
  { id := "c-wp-Python-bltinmodule-c-zip-new-L3181"
    pyFile := "Python/bltinmodule.c"
    pyFns := ["zip_new"]
    statement := "zip_new satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/bltinmodule.c:3181-3245"
    status := .proven
    prop := ``c_Python_bltinmodule_c_zip_new_L3181_spec
    thm := some ``c_Python_bltinmodule_c_zip_new_L3181_thm },
  { id := "c-wp-Python-codecs-c-PyCodec-InitRegistry-L1565"
    pyFile := "Python/codecs.c"
    pyFns := ["_PyCodec_InitRegistry"]
    statement := "_PyCodec_InitRegistry satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codecs.c:1565-1695"
    status := .proven
    prop := ``c_Python_codecs_c__PyCodec_InitRegistry_L1565_spec
    thm := some ``c_Python_codecs_c__PyCodec_InitRegistry_L1565_thm },
  { id := "c-wp-Python-codegen-c-codegen-defaults-L1206"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_defaults"]
    statement := "codegen_defaults satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:1206-1212"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_defaults_L1206_spec
    thm := some ``c_Python_codegen_c_codegen_defaults_L1206_thm },
  { id := "c-wp-Python-codegen-c-codegen-default-arguments-L1215"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_default_arguments"]
    statement := "codegen_default_arguments satisfies exact postconditions on 2 branch path(s)"
    source := "Python/codegen.c:1215-1233"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_default_arguments_L1215_spec
    thm := some ``c_Python_codegen_c_codegen_default_arguments_L1215_thm },
  { id := "c-wp-Python-codegen-c-codegen-typealias-L1797"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_typealias"]
    statement := "codegen_typealias satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/codegen.c:1797-1843"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_typealias_L1797_spec
    thm := some ``c_Python_codegen_c_codegen_typealias_L1797_thm },
  { id := "c-wp-Python-codegen-c-codegen-check-compare-L1881"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_check_compare"]
    statement := "codegen_check_compare satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:1881-1906"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_check_compare_L1881_spec
    thm := some ``c_Python_codegen_c_codegen_check_compare_L1881_thm },
  { id := "c-wp-Python-codegen-c-codegen-if-L2113"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_if"]
    statement := "codegen_if satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/codegen.c:2113-2138"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_if_L2113_spec
    thm := some ``c_Python_codegen_c_codegen_if_L2113_thm },
  { id := "c-wp-Python-codegen-c-codegen-try-L2845"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_try"]
    statement := "codegen_try satisfies exact postconditions on 2 branch path(s)"
    source := "Python/codegen.c:2845-2850"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_try_L2845_spec
    thm := some ``c_Python_codegen_c_codegen_try_L2845_thm },
  { id := "c-wp-Python-codegen-c-codegen-try-star-L2853"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_try_star"]
    statement := "codegen_try_star satisfies exact postconditions on 2 branch path(s)"
    source := "Python/codegen.c:2853-2861"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_try_star_L2853_spec
    thm := some ``c_Python_codegen_c_codegen_try_star_L2853_thm },
  { id := "c-wp-Python-codegen-c-codegen-import-as-L2864"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_import_as"]
    statement := "codegen_import_as satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/codegen.c:2864-2903"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_import_as_L2864_spec
    thm := some ``c_Python_codegen_c_codegen_import_as_L2864_thm },
  { id := "c-wp-Python-codegen-c-codegen-import-L2917"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_import"]
    statement := "codegen_import satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/codegen.c:2917-2971"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_import_L2917_spec
    thm := some ``c_Python_codegen_c_codegen_import_L2917_thm },
  { id := "c-wp-Python-codegen-c-codegen-from-import-L2974"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_from_import"]
    statement := "codegen_from_import satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/codegen.c:2974-3038"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_from_import_L2974_spec
    thm := some ``c_Python_codegen_c_codegen_from_import_L2974_thm }
]

end PyLean.CWP.CWave30i
