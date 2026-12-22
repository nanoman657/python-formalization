import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/codegen.c:5165-5169` (`codegen_visit_keyword`). -/
def c_Python_codegen_c_codegen_visit_keyword_L5165_fn : CFunc :=
  { name := "codegen_visit_keyword"
    pyFile := "Python/codegen.c"
    lineStart := 5165
    lineEnd := 5169
    params := ["c", "k"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.field (.var "k") "value")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))) }

def c_Python_codegen_c_codegen_visit_keyword_L5165_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_k : Nat),
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, (h.fields o_k "value")] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_visit_keyword_L5165_fn [a_c, (CVal.ptr o_k)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, (h.fields o_k "value")] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_visit_keyword_L5165_fn [a_c, (CVal.ptr o_k)] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_visit_keyword_L5165_thm : c_Python_codegen_c_codegen_visit_keyword_L5165_spec := by unfold c_Python_codegen_c_codegen_visit_keyword_L5165_spec c_Python_codegen_c_codegen_visit_keyword_L5165_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:5657-5662` (`codegen_check_ann_expr`). -/
def c_Python_codegen_c_codegen_check_ann_expr_L5657_fn : CFunc :=
  { name := "codegen_check_ann_expr"
    pyFile := "Python/codegen.c"
    lineStart := 5657
    lineEnd := 5662
    params := ["c", "e"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_visit_expr" [(.var "c"), (.var "e")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 29), (.opaque "compound_lit" [])]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_check_ann_expr_L5657_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_e : CVal),
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, a_e] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_check_ann_expr_L5657_fn [a_c, a_e] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, a_e] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_noarg" [s_2.1, (CVal.int 29), (CVal.opaque "compound_lit" [])] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_check_ann_expr_L5657_fn [a_c, a_e] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_visit_expr" [a_c, a_e] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_noarg" [s_2.1, (CVal.int 29), (CVal.opaque "compound_lit" [])] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_check_ann_expr_L5657_fn [a_c, a_e] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_check_ann_expr_L5657_thm : c_Python_codegen_c_codegen_check_ann_expr_L5657_spec := by unfold c_Python_codegen_c_codegen_check_ann_expr_L5657_spec c_Python_codegen_c_codegen_check_ann_expr_L5657_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:5908-5917` (`jump_to_fail_pop`). -/
def c_Python_codegen_c_jump_to_fail_pop_L5908_fn : CFunc :=
  { name := "jump_to_fail_pop"
    pyFile := "Python/codegen.c"
    lineStart := 5908
    lineEnd := 5917
    params := ["c", "loc", "pc", "op"]
    body := (.seq (.assignLocal "pops" (.binop .add (.field (.var "pc") "on_top") (.call "__cwp_PyList_GET_SIZE" [(.field (.var "pc") "stores")]))) (.seq (.ifElse (.binop .eq (.call "ensure_fail_pop" [(.var "c"), (.var "pc"), (.var "pops")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_j" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "loc"), (.var "op"), (.index (.field (.var "pc") "fail_pop") (.var "pops"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))) }

def c_Python_codegen_c_jump_to_fail_pop_L5908_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_pc : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_pc "stores")] h; let s_2 := defaultCEnv "ensure_fail_pop" [a_c, (CVal.ptr o_pc), (evalBinOp .add (h.fields o_pc "on_top") s_1.1)] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_jump_to_fail_pop_L5908_fn [a_c, a_loc, (CVal.ptr o_pc), a_op] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_pc "stores")] h; let s_2 := defaultCEnv "ensure_fail_pop" [a_c, (CVal.ptr o_pc), (evalBinOp .add (h.fields o_pc "on_top") s_1.1)] s_1.2; let s_3 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_2.2; let s_4 := defaultCEnv "codegen_addop_j" [s_3.1, a_loc, a_op, (indexVal s_3.2 (s_3.2.fields o_pc "fail_pop") (evalBinOp .add (h.fields o_pc "on_top") s_1.1))] s_3.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_jump_to_fail_pop_L5908_fn [a_c, a_loc, (CVal.ptr o_pc), a_op] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [(h.fields o_pc "stores")] h; let s_2 := defaultCEnv "ensure_fail_pop" [a_c, (CVal.ptr o_pc), (evalBinOp .add (h.fields o_pc "on_top") s_1.1)] s_1.2; let s_3 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_2.2; let s_4 := defaultCEnv "codegen_addop_j" [s_3.1, a_loc, a_op, (indexVal s_3.2 (s_3.2.fields o_pc "fail_pop") (evalBinOp .add (h.fields o_pc "on_top") s_1.1))] s_3.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_jump_to_fail_pop_L5908_fn [a_c, a_loc, (CVal.ptr o_pc), a_op] h = (CVal.int 0))))

theorem c_Python_codegen_c_jump_to_fail_pop_L5908_thm : c_Python_codegen_c_jump_to_fail_pop_L5908_spec := by unfold c_Python_codegen_c_jump_to_fail_pop_L5908_spec c_Python_codegen_c_jump_to_fail_pop_L5908_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:5952-5958` (`codegen_pattern_helper_rotate`). -/
def c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_fn (fuel : Nat) : CFunc :=
  { name := "codegen_pattern_helper_rotate"
    pyFile := "Python/codegen.c"
    lineStart := 5952
    lineEnd := 5958
    params := ["c", "loc", "count"]
    body := (.seq (.whileLoop fuel (.binop .lt (.int 1) (.var "count")) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 116), (.binop .sub (.var "count") (.int 1)), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.int 0))) }

def c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (a_count : CVal),
    (((evalBinOp .lt (CVal.int 1) a_count)).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_fn (fuel + 2)) [a_c, a_loc, a_count] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 116), (evalBinOp .sub a_count (CVal.int 1)), a_loc] s_1.2; (((evalBinOp .lt (CVal.int 1) a_count)).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_fn (fuel + 2)) [a_c, a_loc, a_count] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_thm : c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_spec := by unfold c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_spec c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:5983-6009` (`codegen_pattern_unpack_helper`). -/
def c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_fn (fuel : Nat) : CFunc :=
  { name := "codegen_pattern_unpack_helper"
    pyFile := "Python/codegen.c"
    lineStart := 5983
    lineEnd := 6009
    params := ["c", "loc", "elts"]
    body := (.seq (.assignLocal "n" (.ite (.binop .eq (.var "elts") (.int 0)) (.int 0) (.field (.var "elts") "size"))) (.seq (.assignLocal "seen_star" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "elts") "typed_elements") (.var "i"))) (.ifElse (.binop .and (.binop .eq (.field (.var "elt") "kind") (.int 6)) (.unop .not (.var "seen_star"))) (.seq (.ifElse (.binop .or (.binop .ge (.var "i") (.binop .shl (.int 1) (.int 8))) (.binop .ge (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1)) (.binop .shr (.int 2147483647) (.int 8)))) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "too many expressions in star-unpacking sequence pattern")])) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 117), (.binop .add (.var "i") (.binop .shl (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1)) (.int 8))), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "seen_star" (.int 1)))) (.ifElse (.binop .eq (.field (.var "elt") "kind") (.int 6)) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "multiple starred expressions in sequence pattern")])) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.unop .not (.var "seen_star")) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 118), (.var "n"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0)))))) }

def c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_elts : Nat),
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 118), (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1, a_loc] s_1.2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 118), (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1, a_loc] s_1.2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_thm : c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_spec := by unfold c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_spec c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:6012-6028` (`pattern_helper_sequence_unpack`). -/
def c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn (fuel : Nat) : CFunc :=
  { name := "pattern_helper_sequence_unpack"
    pyFile := "Python/codegen.c"
    lineStart := 6012
    lineEnd := 6028
    params := ["c", "loc", "patterns", "star", "pc"]
    body := (.seq (.ifElse (.binop .eq (.call "codegen_pattern_unpack_helper" [(.var "c"), (.var "loc"), (.var "patterns")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "size" (.ite (.binop .eq (.var "patterns") (.int 0)) (.int 0) (.field (.var "patterns") "size"))) (.seq (.assignField (.var "pc") "on_top" (.binop .add (.field (.var "pc") "on_top") (.var "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.assignField (.var "pc") "on_top" (.binop .sub (.field (.var "pc") "on_top") (.int 1))) (.seq (.assignLocal "pattern" (.index (.field (.var "patterns") "typed_elements") (.var "i"))) (.ifElse (.binop .eq (.call "codegen_pattern_subpattern" [(.var "c"), (.var "pattern"), (.var "pc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))))) }

def c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_patterns : Nat) (a_star : CVal) (o_pc : Nat),
    (let s_1 := defaultCEnv "codegen_pattern_unpack_helper" [a_c, a_loc, (CVal.ptr o_patterns)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_patterns), a_star, (CVal.ptr o_pc)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_pattern_unpack_helper" [a_c, a_loc, (CVal.ptr o_patterns)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_patterns) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_patterns "size"), s_1.2)).1)).truthy = false → ((callCFuncHeap (c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_patterns), a_star, (CVal.ptr o_pc)] h).fields o_pc "on_top" = (evalBinOp .add ((if ((evalBinOp .eq (CVal.ptr o_patterns) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_patterns "size"), s_1.2)).2.fields o_pc "on_top") (if ((evalBinOp .eq (CVal.ptr o_patterns) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_patterns "size"), s_1.2)).1) ∧ (∀ f' : String, f' ≠ "on_top" → (callCFuncHeap (c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_patterns), a_star, (CVal.ptr o_pc)] h).fields o_pc f' = h.fields o_pc f') ∧ callCFuncRet (c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_patterns), a_star, (CVal.ptr o_pc)] h = (CVal.int 0))))

theorem c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_thm : c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_spec := by unfold c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_spec c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:1846-1855` (`is_const_tuple`). -/
def c_Python_codegen_c_is_const_tuple_L1846_fn (fuel : Nat) : CFunc :=
  { name := "is_const_tuple"
    pyFile := "Python/codegen.c"
    lineStart := 1846
    lineEnd := 1855
    params := ["elts"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "elts") (.int 0)) (.int 0) (.field (.var "elts") "size"))) (.seq (.seq (.assignLocal "e" (.index (.field (.var "elts") "typed_elements") (.var "i"))) (.ifElse (.binop .ne (.field (.var "e") "kind") (.int 22)) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_codegen_c_is_const_tuple_L1846_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_elts : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_is_const_tuple_L1846_fn (fuel + 2)) [(CVal.ptr o_elts)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = true → ((evalBinOp .ne (fieldVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 22))).truthy = true → (callCFuncRet (c_Python_codegen_c_is_const_tuple_L1846_fn (fuel + 2)) [(CVal.ptr o_elts)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = true → ((evalBinOp .ne (fieldVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 22))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2) else (((if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2.fields o_elts "size"), (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_is_const_tuple_L1846_fn (fuel + 2)) [(CVal.ptr o_elts)] h = (CVal.int 1)))

theorem c_Python_codegen_c_is_const_tuple_L1846_thm : c_Python_codegen_c_is_const_tuple_L1846_spec := by unfold c_Python_codegen_c_is_const_tuple_L1846_spec c_Python_codegen_c_is_const_tuple_L1846_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:2303-2316` (`codegen_break`). -/
def c_Python_codegen_c_codegen_break_L2303_fn : CFunc :=
  { name := "codegen_break"
    pyFile := "Python/codegen.c"
    lineStart := 2303
    lineEnd := 2316
    params := ["c", "loc"]
    body := (.seq (.assignLocal "loop" (.int 0)) (.seq (.assignLocal "origin_loc" (.var "loc")) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 25), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_unwind_fblock_stack" [(.var "c"), (.unop .addr (.var "loc")), (.int 0), (.unop .addr (.var "loop"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "loop") (.int 0)) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "origin_loc"), (.str "'break' outside loop")])) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_unwind_fblock" [(.var "c"), (.unop .addr (.var "loc")), (.var "loop"), (.int 0)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_j" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "loc"), (.int 257), (.field (.var "loop") "fb_exit")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_codegen_c_codegen_break_L2303_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 25), a_loc] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_break_L2303_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 25), a_loc] s_1.2; let s_3 := defaultCEnv "codegen_unwind_fblock_stack" [a_c, (evalUnOp .addr a_loc), (CVal.int 0), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_break_L2303_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 25), a_loc] s_1.2; let s_3 := defaultCEnv "codegen_unwind_fblock_stack" [a_c, (evalUnOp .addr a_loc), (CVal.int 0), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "_PyCompile_Error" [a_c, a_loc, (CVal.str "'break' outside loop")] s_3.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_break_L2303_fn [a_c, a_loc] h = s_4.1)))

theorem c_Python_codegen_c_codegen_break_L2303_thm : c_Python_codegen_c_codegen_break_L2303_spec := by unfold c_Python_codegen_c_codegen_break_L2303_spec c_Python_codegen_c_codegen_break_L2303_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:2319-2331` (`codegen_continue`). -/
def c_Python_codegen_c_codegen_continue_L2319_fn : CFunc :=
  { name := "codegen_continue"
    pyFile := "Python/codegen.c"
    lineStart := 2319
    lineEnd := 2331
    params := ["c", "loc"]
    body := (.seq (.assignLocal "loop" (.int 0)) (.seq (.assignLocal "origin_loc" (.var "loc")) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 25), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_unwind_fblock_stack" [(.var "c"), (.unop .addr (.var "loc")), (.int 0), (.unop .addr (.var "loop"))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "loop") (.int 0)) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "origin_loc"), (.str "'continue' not properly in loop")])) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_j" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.var "loc"), (.int 257), (.field (.var "loop") "fb_block")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))) }

def c_Python_codegen_c_codegen_continue_L2319_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 25), a_loc] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_continue_L2319_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 25), a_loc] s_1.2; let s_3 := defaultCEnv "codegen_unwind_fblock_stack" [a_c, (evalUnOp .addr a_loc), (CVal.int 0), (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_continue_L2319_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 25), a_loc] s_1.2; let s_3 := defaultCEnv "codegen_unwind_fblock_stack" [a_c, (evalUnOp .addr a_loc), (CVal.int 0), (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "_PyCompile_Error" [a_c, a_loc, (CVal.str "'continue' not properly in loop")] s_3.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_continue_L2319_fn [a_c, a_loc] h = s_4.1)))

theorem c_Python_codegen_c_codegen_continue_L2319_thm : c_Python_codegen_c_codegen_continue_L2319_spec := by unfold c_Python_codegen_c_codegen_continue_L2319_spec c_Python_codegen_c_codegen_continue_L2319_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:3288-3292` (`codegen_load_classdict_freevar`). -/
def c_Python_codegen_c_codegen_load_classdict_freevar_L3288_fn : CFunc :=
  { name := "codegen_load_classdict_freevar"
    pyFile := "Python/codegen.c"
    lineStart := 3288
    lineEnd := 3292
    params := ["c", "loc"]
    body := (.seq (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.int 82)) "flags") (.int 2)))])) (.seq (.callAssign "ret" "codegen_addop_o" [(.var "c"), (.var "loc"), (.int 82), (.field (.call "_PyCompile_Metadata" [(.var "c")]) "u_freevars"), (.unop .addr (.opaque "_Py_ID:__classdict__" []))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.unop .addr (.opaque "_Py_ID:__classdict__" []))])) (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop)))) (.ret (.int 0))) }

def c_Python_codegen_c_codegen_load_classdict_freevar_L3288_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "_PyCompile_Metadata" [a_c] h; let s_2 := defaultCEnv "codegen_addop_o" [a_c, a_loc, (CVal.int 82), (fieldVal s_1.2 s_1.1 "u_freevars"), (evalUnOp .addr (CVal.opaque "_Py_ID:__classdict__" []))] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_load_classdict_freevar_L3288_fn [a_c, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_Metadata" [a_c] h; let s_2 := defaultCEnv "codegen_addop_o" [a_c, a_loc, (CVal.int 82), (fieldVal s_1.2 s_1.1 "u_freevars"), (evalUnOp .addr (CVal.opaque "_Py_ID:__classdict__" []))] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_load_classdict_freevar_L3288_fn [a_c, a_loc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_load_classdict_freevar_L3288_thm : c_Python_codegen_c_codegen_load_classdict_freevar_L3288_spec := by unfold c_Python_codegen_c_codegen_load_classdict_freevar_L3288_spec c_Python_codegen_c_codegen_load_classdict_freevar_L3288_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:3503-3528` (`unpack_helper`). -/
def c_Python_codegen_c_unpack_helper_L3503_fn (fuel : Nat) : CFunc :=
  { name := "unpack_helper"
    pyFile := "Python/codegen.c"
    lineStart := 3503
    lineEnd := 3528
    params := ["c", "loc", "elts"]
    body := (.seq (.assignLocal "n" (.ite (.binop .eq (.var "elts") (.int 0)) (.int 0) (.field (.var "elts") "size"))) (.seq (.assignLocal "seen_star" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "elt" (.index (.field (.var "elts") "typed_elements") (.var "i"))) (.ifElse (.binop .and (.binop .eq (.field (.var "elt") "kind") (.int 25)) (.unop .not (.var "seen_star"))) (.seq (.ifElse (.binop .or (.binop .ge (.var "i") (.binop .shl (.int 1) (.int 8))) (.binop .ge (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1)) (.binop .shr (.int 2147483647) (.int 8)))) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "too many expressions in star-unpacking assignment")])) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 117), (.binop .add (.var "i") (.binop .shl (.binop .sub (.binop .sub (.var "n") (.var "i")) (.int 1)) (.int 8))), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "seen_star" (.int 1)))) (.ifElse (.binop .eq (.field (.var "elt") "kind") (.int 25)) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "multiple starred expressions in assignment")])) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.unop .not (.var "seen_star")) (.ifElse (.binop .eq (.call "codegen_addop_i" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 118), (.var "n"), (.var "loc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0)))))) }

def c_Python_codegen_c_unpack_helper_L3503_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_elts : Nat),
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 118), (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1, a_loc] s_1.2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_codegen_c_unpack_helper_L3503_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2; let s_2 := defaultCEnv "codegen_addop_i" [s_1.1, (CVal.int 118), (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1, a_loc] s_1.2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_codegen_c_unpack_helper_L3503_fn (fuel + 2)) [a_c, a_loc, (CVal.ptr o_elts)] h = (CVal.int 0))))

theorem c_Python_codegen_c_unpack_helper_L3503_thm : c_Python_codegen_c_unpack_helper_L3503_spec := by unfold c_Python_codegen_c_unpack_helper_L3503_spec c_Python_codegen_c_unpack_helper_L3503_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:6109-6115` (`codegen_pattern_star`). -/
def c_Python_codegen_c_codegen_pattern_star_L6109_fn : CFunc :=
  { name := "codegen_pattern_star"
    pyFile := "Python/codegen.c"
    lineStart := 6109
    lineEnd := 6115
    params := ["c", "p", "pc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "p") "kind") (.int 6))])) (.seq (.ifElse (.binop .eq (.call "codegen_pattern_helper_store_name" [(.var "c"), (.opaque "compound_lit" []), (.field (.field (.field (.var "p") "v") "MatchStar") "name"), (.var "pc")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c_codegen_pattern_star_L6109_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_p : Nat) (a_pc : CVal),
    (let s_1 := defaultCEnv "codegen_pattern_helper_store_name" [a_c, (CVal.opaque "compound_lit" []), (fieldVal h (fieldVal h (h.fields o_p "v") "MatchStar") "name"), a_pc] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pattern_star_L6109_fn [a_c, (CVal.ptr o_p), a_pc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_pattern_helper_store_name" [a_c, (CVal.opaque "compound_lit" []), (fieldVal h (fieldVal h (h.fields o_p "v") "MatchStar") "name"), a_pc] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_pattern_star_L6109_fn [a_c, (CVal.ptr o_p), a_pc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_pattern_star_L6109_thm : c_Python_codegen_c_codegen_pattern_star_L6109_spec := by unfold c_Python_codegen_c_codegen_pattern_star_L6109_spec c_Python_codegen_c_codegen_pattern_star_L6109_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:6118-6135` (`validate_kwd_attrs`). -/
def c_Python_codegen_c_validate_kwd_attrs_L6118_fn (fuel : Nat) : CFunc :=
  { name := "validate_kwd_attrs"
    pyFile := "Python/codegen.c"
    lineStart := 6118
    lineEnd := 6135
    params := ["c", "attrs", "patterns"]
    body := (.seq (.assignLocal "nattrs" (.ite (.binop .eq (.var "attrs") (.int 0)) (.int 0) (.field (.var "attrs") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nattrs")) (.seq (.seq (.assignLocal "attr" (.index (.field (.var "attrs") "typed_elements") (.var "i"))) (.seq (.assignLocal "j" (.binop .add (.var "i") (.int 1))) (.whileLoop fuel (.binop .lt (.var "j") (.var "nattrs")) (.seq (.seq (.assignLocal "other" (.index (.field (.var "attrs") "typed_elements") (.var "j"))) (.ifElse (.unop .not (.call "PyUnicode_Compare" [(.var "attr"), (.var "other")])) (.seq (.assignLocal "loc" (.opaque "compound_lit" [])) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "attribute name repeated in class pattern: %U"), (.var "attr")]))) .nop)) (.assignLocal "j" (.binop .add (.var "j") (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_codegen_c_validate_kwd_attrs_L6118_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_c : CVal) (o_attrs : Nat) (a_patterns : CVal),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_attrs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_attrs "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_validate_kwd_attrs_L6118_fn (fuel + 2)) [a_c, (CVal.ptr o_attrs), a_patterns] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_attrs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_attrs "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_attrs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_attrs "size"), h)).1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_attrs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_attrs "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_codegen_c_validate_kwd_attrs_L6118_fn (fuel + 2)) [a_c, (CVal.ptr o_attrs), a_patterns] h = (CVal.int 0)))

theorem c_Python_codegen_c_validate_kwd_attrs_L6118_thm : c_Python_codegen_c_validate_kwd_attrs_L6118_spec := by unfold c_Python_codegen_c_validate_kwd_attrs_L6118_spec c_Python_codegen_c_validate_kwd_attrs_L6118_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:6559-6566` (`codegen_pattern_singleton`). -/
def c_Python_codegen_c_codegen_pattern_singleton_L6559_fn : CFunc :=
  { name := "codegen_pattern_singleton"
    pyFile := "Python/codegen.c"
    lineStart := 6559
    lineEnd := 6566
    params := ["c", "p", "pc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "p") "kind") (.int 2))])) (.seq (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.opaque "compound_lit" []), (.field (.field (.field (.var "p") "v") "MatchSingleton") "value")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addcompare" [(.var "c"), (.opaque "compound_lit" []), (.int 7)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "jump_to_fail_pop" [(.var "c"), (.opaque "compound_lit" []), (.var "pc"), (.int 99)]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_codegen_c_codegen_pattern_singleton_L6559_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_p : Nat) (a_pc : CVal),
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, (CVal.opaque "compound_lit" []), (fieldVal h (fieldVal h (h.fields o_p "v") "MatchSingleton") "value")] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pattern_singleton_L6559_fn [a_c, (CVal.ptr o_p), a_pc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, (CVal.opaque "compound_lit" []), (fieldVal h (fieldVal h (h.fields o_p "v") "MatchSingleton") "value")] h; let s_2 := defaultCEnv "codegen_addcompare" [a_c, (CVal.opaque "compound_lit" []), (CVal.int 7)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pattern_singleton_L6559_fn [a_c, (CVal.ptr o_p), a_pc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, (CVal.opaque "compound_lit" []), (fieldVal h (fieldVal h (h.fields o_p "v") "MatchSingleton") "value")] h; let s_2 := defaultCEnv "codegen_addcompare" [a_c, (CVal.opaque "compound_lit" []), (CVal.int 7)] s_1.2; let s_3 := defaultCEnv "jump_to_fail_pop" [a_c, (CVal.opaque "compound_lit" []), a_pc, (CVal.int 99)] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_pattern_singleton_L6559_fn [a_c, (CVal.ptr o_p), a_pc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, (CVal.opaque "compound_lit" []), (fieldVal h (fieldVal h (h.fields o_p "v") "MatchSingleton") "value")] h; let s_2 := defaultCEnv "codegen_addcompare" [a_c, (CVal.opaque "compound_lit" []), (CVal.int 7)] s_1.2; let s_3 := defaultCEnv "jump_to_fail_pop" [a_c, (CVal.opaque "compound_lit" []), a_pc, (CVal.int 99)] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_pattern_singleton_L6559_fn [a_c, (CVal.ptr o_p), a_pc] h = (CVal.int 0))))

theorem c_Python_codegen_c_codegen_pattern_singleton_L6559_thm : c_Python_codegen_c_codegen_pattern_singleton_L6559_spec := by unfold c_Python_codegen_c_codegen_pattern_singleton_L6559_spec c_Python_codegen_c_codegen_pattern_singleton_L6559_fn; c_wp_loop

/-- Mirror of `Python/codegen.c:6688-6698` (`_PyCodegen_AddReturnAtEnd`). -/
def c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn : CFunc :=
  { name := "_PyCodegen_AddReturnAtEnd"
    pyFile := "Python/codegen.c"
    lineStart := 6688
    lineEnd := 6698
    params := ["c", "addNone"]
    body := (.seq (.ifElse (.var "addNone") (.ifElse (.binop .eq (.call "codegen_addop_load_const" [(.var "c"), (.var "NO_LOCATION"), (.unop .addr (.opaque "Py_None" []))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.ifElse (.binop .eq (.call "codegen_addop_noarg" [(.call "_PyCompile_InstrSequence" [(.var "c")]), (.int 33), (.var "NO_LOCATION")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_addNone : CVal),
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, CVal.null, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; ((a_addNone).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn [a_c, a_addNone] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, CVal.null, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_noarg" [s_2.1, (CVal.int 33), CVal.null] s_2.2; ((a_addNone).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn [a_c, a_addNone] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "codegen_addop_load_const" [a_c, CVal.null, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "_PyCompile_InstrSequence" [a_c] s_1.2; let s_3 := defaultCEnv "codegen_addop_noarg" [s_2.1, (CVal.int 33), CVal.null] s_2.2; ((a_addNone).truthy = true → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn [a_c, a_addNone] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 33), CVal.null] s_1.2; ((a_addNone).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn [a_c, a_addNone] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyCompile_InstrSequence" [a_c] h; let s_2 := defaultCEnv "codegen_addop_noarg" [s_1.1, (CVal.int 33), CVal.null] s_1.2; ((a_addNone).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn [a_c, a_addNone] h = (CVal.int 0))))

theorem c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_thm : c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_spec := by unfold c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_spec c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:3794-3825` (`PyUnicode_EncodeFSDefault`). -/
def c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_fn : CFunc :=
  { name := "PyUnicode_EncodeFSDefault"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 3794
    lineEnd := 3825
    params := ["unicode"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "fs_codec" (.unop .addr (.field (.field (.var "interp") "unicode") "fs_codec"))) (.ifElse (.field (.var "fs_codec") "utf8") (.ret (.call "unicode_encode_utf8" [(.var "unicode"), (.field (.var "fs_codec") "error_handler"), (.field (.var "fs_codec") "errors")])) (.ifElse (.field (.var "fs_codec") "encoding") (.ret (.call "PyUnicode_AsEncodedString" [(.var "unicode"), (.field (.var "fs_codec") "encoding"), (.field (.var "fs_codec") "errors")])) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.var "interp")]) (.seq (.assignLocal "filesystem_errors" (.field (.var "config") "filesystem_errors")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "errors" "get_error_handler_wide" [(.var "filesystem_errors")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "unicode_encode_locale" [(.var "unicode"), (.var "errors"), (.int 0)]))))))))))) }

def c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "unicode_encode_utf8" [a_unicode, (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "error_handler"), (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "errors")] s_1.2; (((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "utf8")).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_fn [a_unicode] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyUnicode_AsEncodedString" [a_unicode, (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "encoding"), (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "errors")] s_1.2; (((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "utf8")).truthy = false → ((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "encoding")).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_fn [a_unicode] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_error_handler_wide" [(fieldVal s_2.2 s_2.1 "filesystem_errors")] s_2.2; let s_4 := defaultCEnv "unicode_encode_locale" [a_unicode, s_3.1, (CVal.int 0)] s_3.2; (((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "utf8")).truthy = false → ((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "encoding")).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_fn [a_unicode] h = s_4.1)))

theorem c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_thm : c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_spec c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:4026-4058` (`PyUnicode_DecodeFSDefaultAndSize`). -/
def c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_fn : CFunc :=
  { name := "PyUnicode_DecodeFSDefaultAndSize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4026
    lineEnd := 4058
    params := ["s", "size"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "fs_codec" (.unop .addr (.field (.field (.var "interp") "unicode") "fs_codec"))) (.ifElse (.field (.var "fs_codec") "utf8") (.ret (.call "unicode_decode_utf8" [(.var "s"), (.var "size"), (.field (.var "fs_codec") "error_handler"), (.field (.var "fs_codec") "errors"), (.int 0)])) (.ifElse (.field (.var "fs_codec") "encoding") (.ret (.call "PyUnicode_Decode" [(.var "s"), (.var "size"), (.field (.var "fs_codec") "encoding"), (.field (.var "fs_codec") "errors")])) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.var "interp")]) (.seq (.assignLocal "filesystem_errors" (.field (.var "config") "filesystem_errors")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "errors" "get_error_handler_wide" [(.var "filesystem_errors")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "unicode_decode_locale" [(.var "s"), (.var "size"), (.var "errors"), (.int 0)]))))))))))) }

def c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "unicode_decode_utf8" [a_s, a_size, (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "error_handler"), (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "errors"), (CVal.int 0)] s_1.2; (((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "utf8")).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_fn [a_s, a_size] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "PyUnicode_Decode" [a_s, a_size, (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "encoding"), (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "errors")] s_1.2; (((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "utf8")).truthy = false → ((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "encoding")).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_fn [a_s, a_size] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_error_handler_wide" [(fieldVal s_2.2 s_2.1 "filesystem_errors")] s_2.2; let s_4 := defaultCEnv "unicode_decode_locale" [a_s, a_size, s_3.1, (CVal.int 0)] s_3.2; (((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "utf8")).truthy = false → ((fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "fs_codec")) "encoding")).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_fn [a_s, a_size] h = s_4.1)))

theorem c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_thm : c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_spec c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:4164-4185` (`PyUnicode_AsUTF8AndSize`). -/
def c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn : CFunc :=
  { name := "PyUnicode_AsUTF8AndSize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4164
    lineEnd := 4185
    params := ["unicode", "psize"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.seq (.ifElse (.var "psize") (.exprStmt (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.call "unicode_ensure_utf8" [(.var "unicode")]) (.unop .neg (.int 1))) (.seq (.ifElse (.var "psize") (.exprStmt (.unop .neg (.int 1))) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.var "psize") (.exprStmt (.call "PyUnicode_UTF8_LENGTH" [(.var "unicode")])) .nop) (.ret (.call "PyUnicode_UTF8" [(.var "unicode")]))))) }

def c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal) (a_psize : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (a_psize).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (a_psize).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_ensure_utf8" [a_unicode] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (a_psize).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_ensure_utf8" [a_unicode] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (a_psize).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_ensure_utf8" [a_unicode] s_2.2; let s_4 := defaultCEnv "PyUnicode_UTF8_LENGTH" [a_unicode] s_3.2; let s_5 := defaultCEnv "PyUnicode_UTF8" [a_unicode] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (a_psize).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_unicode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "unicode_ensure_utf8" [a_unicode] s_2.2; let s_4 := defaultCEnv "PyUnicode_UTF8" [a_unicode] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (a_psize).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn [a_unicode, a_psize] h = s_4.1)))

theorem c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_thm : c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_spec c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:4232-4248` (`PyUnicode_ReadChar`). -/
def c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn : CFunc :=
  { name := "PyUnicode_ReadChar"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 4232
    lineEnd := 4248
    params := ["unicode", "index"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.var "index") (.int 0)) (.binop .ge (.var "index") (.call "PyUnicode_GET_LENGTH" [(.var "unicode")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_IndexError"), (.str "string index out of range")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "unicode")]) (.seq (.assignLocal "kind" (.field (.field (.var "unicode") "state") "kind")) (.ret (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "index")])))))) }

def c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_spec : Prop :=
  ∀ (h : CHeap) (o_unicode : Nat) (a_index : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn [(CVal.ptr o_unicode), a_index] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn [(CVal.ptr o_unicode), a_index] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_unicode)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index s_3.1))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn [(CVal.ptr o_unicode), a_index] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn [(CVal.ptr o_unicode), a_index] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_unicode)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] s_3.2; let s_5 := defaultCEnv "PyUnicode_READ" [(fieldVal s_4.2 (s_4.2.fields o_unicode "state") "kind"), s_4.1, a_index] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index s_3.1))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn [(CVal.ptr o_unicode), a_index] h = s_5.1)))

theorem c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_thm : c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_spec c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:6503-6517` (`_PyUnicode_GetNameCAPI`). -/
def c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_fn : CFunc :=
  { name := "_PyUnicode_GetNameCAPI"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 6503
    lineEnd := 6517
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "ucnhash_capi" "_Py_atomic_load_ptr" [(.unop .addr (.field (.field (.var "interp") "unicode") "ucnhash_capi"))]) (.seq (.ifElse (.binop .eq (.var "ucnhash_capi") (.int 0)) (.seq (.callAssign "ucnhash_capi" "PyCapsule_Import" [(.str "unicodedata._ucnhash_CAPI"), (.int 1)]) (.exprStmt (.call "_Py_atomic_store_ptr" [(.unop .addr (.field (.field (.var "interp") "unicode") "ucnhash_capi")), (.var "ucnhash_capi")]))) .nop) (.ret (.var "ucnhash_capi"))))) }

def c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_ptr" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "ucnhash_capi"))] s_1.2; let s_3 := defaultCEnv "PyCapsule_Import" [(CVal.str "unicodedata._ucnhash_CAPI"), (CVal.int 1)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_fn [] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_Py_atomic_load_ptr" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "unicode") "ucnhash_capi"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_fn [] h = s_2.1)))

theorem c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_thm : c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_spec c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:6772-6808` (`_PyUnicode_DecodeUnicodeEscapeStateful`). -/
def c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_fn : CFunc :=
  { name := "_PyUnicode_DecodeUnicodeEscapeStateful"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 6772
    lineEnd := 6808
    params := ["s", "size", "errors", "consumed"]
    body := (.seq (.callAssign "result" "_PyUnicode_DecodeUnicodeEscapeInternal2" [(.var "s"), (.var "size"), (.var "errors"), (.var "consumed"), (.unop .addr (.var "first_invalid_escape_char")), (.unop .addr (.var "first_invalid_escape_ptr"))]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "first_invalid_escape_char") (.unop .neg (.int 1))) (.ifElse (.binop .gt (.var "first_invalid_escape_char") (.int 255)) (.ifElse (.binop .lt (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 1), (.str "\\\"\\\\%o\\\" is an invalid octal escape sequence. Such sequences will not work in th"), (.var "first_invalid_escape_char")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ifElse (.binop .lt (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 1), (.str "\\\"\\\\%c\\\" is an invalid escape sequence. Such sequences will not work in the futu"), (.var "first_invalid_escape_char")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop)) .nop) (.ret (.var "result"))))) }

def c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_size : CVal) (a_errors : CVal) (a_consumed : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_DecodeUnicodeEscapeInternal2" [a_s, a_size, a_errors, a_consumed, (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_fn [a_s, a_size, a_errors, a_consumed] h = (CVal.int 0))))

theorem c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_thm : c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_spec c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:9337-9385` (`unicode_fast_translate`). -/
def c_Objects_unicodeobject_c_unicode_fast_translate_L9337_fn (fuel : Nat) : CFunc :=
  { name := "unicode_fast_translate"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 9337
    lineEnd := 9385
    params := ["input", "mapping", "writer", "ignore", "input_pos"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "input")]) (.seq (.exprStmt (.call "memset" [(.var "ascii_table"), (.int 255), (.int 128)])) (.seq (.callAssign "in" "_PyUnicode_DATA" [(.var "input")]) (.seq (.assignLocal "end" (.binop .add (.var "in") (.var "len"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "out" "_PyUnicode_DATA" [(.field (.var "writer") "buffer")]) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "in") (.var "end")) (.seq (.seq (.assignLocal "ch" (.unop .deref (.var "in"))) (.seq (.assignLocal "ch2" (.index (.var "ascii_table") (.var "ch"))) (.seq (.ifElse (.binop .eq (.var "ch2") (.int 255)) (.seq (.callAssign "translate" "unicode_fast_translate_lookup" [(.var "mapping"), (.var "ch"), (.var "ascii_table")]) (.seq (.ifElse (.binop .lt (.var "translate") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "translate") (.int 0)) .nop .nop) (.assignLocal "ch2" (.index (.var "ascii_table") (.var "ch")))))) .nop) (.seq (.ifElse (.binop .eq (.var "ch2") (.int 254)) (.ifElse (.var "ignore") .nop .nop) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.var "ch2")) (.assignLocal "out" (.binop .add (.var "out") (.int 1))))))))) (.assignLocal "in" (.binop .add (.var "in") (.int 1)))))) (.seq (.assignLocal "res" (.int 1)) (.seq (.assignField (.var "writer") "pos" (.binop .sub (.var "out") (.call "_PyUnicode_DATA" [(.field (.var "writer") "buffer")]))) (.seq (.exprStmt (.binop .sub (.var "in") (.call "_PyUnicode_DATA" [(.var "input")]))) (.ret (.var "res")))))))))))))) }

def c_Objects_unicodeobject_c_unicode_fast_translate_L9337_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_input : CVal) (a_mapping : CVal) (o_writer : Nat) (a_ignore : CVal) (a_input_pos : CVal),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [a_input] h; let s_2 := defaultCEnv "memset" [CVal.null, (CVal.int 255), (CVal.int 128)] s_1.2; let s_3 := defaultCEnv "_PyUnicode_DATA" [a_input] s_2.2; (((evalBinOp .lt s_3.1 (evalBinOp .add s_3.1 s_1.1))).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_fast_translate_L9337_fn (fuel + 2)) [a_input, a_mapping, (CVal.ptr o_writer), a_ignore, a_input_pos] h = (CVal.int 1))))

theorem c_Objects_unicodeobject_c_unicode_fast_translate_L9337_thm : c_Objects_unicodeobject_c_unicode_fast_translate_L9337_spec := by unfold c_Objects_unicodeobject_c_unicode_fast_translate_L9337_spec c_Objects_unicodeobject_c_unicode_fast_translate_L9337_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:10300-10332` (`PyUnicode_Splitlines`). -/
def c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn : CFunc :=
  { name := "PyUnicode_Splitlines"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 10300
    lineEnd := 10332
    params := ["string", "keepends"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyUnicode_EnsureUnicode" [(.var "string")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.switch (.field (.field (.var "string") "state") "kind") [(1, (.ifElse (.call "PyUnicode_IS_ASCII" [(.var "string")]) (.callAssign "list" "asciilib_splitlines" [(.var "string"), (.call "_PyUnicode_DATA" [(.var "string")]), (.call "PyUnicode_GET_LENGTH" [(.var "string")]), (.var "keepends")]) (.callAssign "list" "ucs1lib_splitlines" [(.var "string"), (.call "_PyUnicode_DATA" [(.var "string")]), (.call "PyUnicode_GET_LENGTH" [(.var "string")]), (.var "keepends")]))), (2, (.callAssign "list" "ucs2lib_splitlines" [(.var "string"), (.call "_PyUnicode_DATA" [(.var "string")]), (.call "PyUnicode_GET_LENGTH" [(.var "string")]), (.var "keepends")])), (4, (.callAssign "list" "ucs4lib_splitlines" [(.var "string"), (.call "_PyUnicode_DATA" [(.var "string")]), (.call "PyUnicode_GET_LENGTH" [(.var "string")]), (.var "keepends")]))] (.exprStmt (.call "__builtin_unreachable" []))) (.ret (.var "list")))) }

def c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_spec : Prop :=
  ∀ (h : CHeap) (o_string : Nat) (a_keepends : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_EnsureUnicode" [(CVal.ptr o_string)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn [(CVal.ptr o_string), a_keepends] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EnsureUnicode" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyUnicode_IS_ASCII" [(CVal.ptr o_string)] s_1.2; let s_3 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_string)] s_2.2; let s_4 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_string)] s_3.2; let s_5 := defaultCEnv "asciilib_splitlines" [(CVal.ptr o_string), s_3.1, s_4.1, a_keepends] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (fieldVal s_1.2 (s_1.2.fields o_string "state") "kind") = CVal.int 1 → (s_2.1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn [(CVal.ptr o_string), a_keepends] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EnsureUnicode" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "PyUnicode_IS_ASCII" [(CVal.ptr o_string)] s_1.2; let s_3 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_string)] s_2.2; let s_4 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_string)] s_3.2; let s_5 := defaultCEnv "ucs1lib_splitlines" [(CVal.ptr o_string), s_3.1, s_4.1, a_keepends] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (fieldVal s_1.2 (s_1.2.fields o_string "state") "kind") = CVal.int 1 → (s_2.1).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn [(CVal.ptr o_string), a_keepends] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EnsureUnicode" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_string)] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_string)] s_2.2; let s_4 := defaultCEnv "ucs2lib_splitlines" [(CVal.ptr o_string), s_2.1, s_3.1, a_keepends] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (fieldVal s_1.2 (s_1.2.fields o_string "state") "kind") = CVal.int 2 → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn [(CVal.ptr o_string), a_keepends] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EnsureUnicode" [(CVal.ptr o_string)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_string)] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_string)] s_2.2; let s_4 := defaultCEnv "ucs4lib_splitlines" [(CVal.ptr o_string), s_2.1, s_3.1, a_keepends] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (fieldVal s_1.2 (s_1.2.fields o_string "state") "kind") = CVal.int 4 → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn [(CVal.ptr o_string), a_keepends] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EnsureUnicode" [(CVal.ptr o_string)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (∀ k ∈ [1, 2, 4], (fieldVal s_1.2 (s_1.2.fields o_string "state") "kind") ≠ CVal.int k) → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn [(CVal.ptr o_string), a_keepends] h = CVal.null)))

theorem c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_thm : c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_spec c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:11107-11121` (`PyUnicode_Compare`). -/
def c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_fn : CFunc :=
  { name := "PyUnicode_Compare"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11107
    lineEnd := 11121
    params := ["left", "right"]
    body := (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "left")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "right")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.ifElse (.binop .eq (.var "left") (.var "right")) (.ret (.int 0)) .nop) (.ret (.call "unicode_compare" [(.var "left"), (.var "right")]))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Can't compare %.100s and %.100s"), (.field (.call "_Py_TYPE_impl" [(.var "left")]) "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "right")]) "tp_name")])) (.ret (.unop .neg (.int 1))))) }

def c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_spec : Prop :=
  ∀ (h : CHeap) (a_left : CVal) (a_right : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_left] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_right] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; (((evalBinOp .and s_2.1 s_4.1)).truthy = true → ((evalBinOp .eq a_left a_right)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_fn [a_left, a_right] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_left] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_right] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "unicode_compare" [a_left, a_right] s_4.2; (((evalBinOp .and s_2.1 s_4.1)).truthy = true → ((evalBinOp .eq a_left a_right)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_fn [a_left, a_right] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_left] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_right] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; (((evalBinOp .and s_2.1 s_4.1)).truthy = false → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_fn [a_left, a_right] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_fn [a_left, a_right] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_thm : c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_spec c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:11245-11260` (`_PyUnicode_EqualToASCIIString`). -/
def c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn (fuel : Nat) : CFunc :=
  { name := "_PyUnicode_EqualToASCIIString"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11245
    lineEnd := 11260
    params := ["unicode", "str"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "p" (.var "str")) (.whileLoop fuel (.unop .deref (.var "p")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.ifElse (.unop .not (.call "PyUnicode_IS_ASCII" [(.var "unicode")])) (.ret (.int 0)) .nop) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "unicode")]) (.ret (.binop .and (.binop .eq (.call "strlen" [(.var "str")]) (.var "len")) (.binop .eq (.call "memcmp" [(.call "_PyUnicode_DATA" [(.var "unicode")]), (.var "str"), (.var "len")]) (.int 0))))))))) }

def c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_unicode : CVal) (a_str : CVal),
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_unicode] h; (((evalUnOp .deref a_str)).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn (fuel + 2)) [a_unicode, a_str] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_unicode] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [a_unicode] s_1.2; let s_3 := defaultCEnv "strlen" [a_str] s_2.2; let s_4 := defaultCEnv "_PyUnicode_DATA" [a_unicode] s_3.2; let s_5 := defaultCEnv "memcmp" [s_4.1, a_str, s_2.1] s_4.2; (((evalUnOp .deref a_str)).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn (fuel + 2)) [a_unicode, a_str] h = (evalBinOp .and (evalBinOp .eq s_3.1 s_2.1) (evalBinOp .eq s_5.1 (CVal.int 0)))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_unicode] h; (((evalUnOp .deref a_str)).truthy = true → ((evalUnOp .deref (evalBinOp .add a_str (CVal.int 1)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn (fuel + 2)) [a_unicode, a_str] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_IS_ASCII" [a_unicode] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [a_unicode] s_1.2; let s_3 := defaultCEnv "strlen" [a_str] s_2.2; let s_4 := defaultCEnv "_PyUnicode_DATA" [a_unicode] s_3.2; let s_5 := defaultCEnv "memcmp" [s_4.1, a_str, s_2.1] s_4.2; (((evalUnOp .deref a_str)).truthy = true → ((evalUnOp .deref (evalBinOp .add a_str (CVal.int 1)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn (fuel + 2)) [a_unicode, a_str] h = (evalBinOp .and (evalBinOp .eq s_3.1 s_2.1) (evalBinOp .eq s_5.1 (CVal.int 0))))))

theorem c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_thm : c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_spec c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:11730-11746` (`unicode_hash`). -/
def c_Objects_unicodeobject_c_unicode_hash_L11730_fn : CFunc :=
  { name := "unicode_hash"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11730
    lineEnd := 11746
    params := ["self"]
    body := (.seq (.callAssign "hash" "PyUnstable_Unicode_GET_CACHED_HASH" [(.var "self")]) (.seq (.ifElse (.binop .ne (.var "hash") (.unop .neg (.int 1))) (.ret (.var "hash")) .nop) (.seq (.callAssign "x" "Py_HashBuffer" [(.call "_PyUnicode_DATA" [(.var "self")]), (.binop .mul (.call "PyUnicode_GET_LENGTH" [(.var "self")]) (.field (.field (.var "self") "state") "kind"))]) (.seq (.exprStmt (.call "PyUnicode_SET_HASH" [(.var "self"), (.var "x")])) (.ret (.var "x")))))) }

def c_Objects_unicodeobject_c_unicode_hash_L11730_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [(CVal.ptr o_self)] h; (((evalBinOp .ne s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_hash_L11730_fn [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnstable_Unicode_GET_CACHED_HASH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] s_2.2; let s_4 := defaultCEnv "Py_HashBuffer" [s_2.1, (evalBinOp .mul s_3.1 (fieldVal s_3.2 (s_3.2.fields o_self "state") "kind"))] s_3.2; (((evalBinOp .ne s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_hash_L11730_fn [(CVal.ptr o_self)] h = s_4.1)))

theorem c_Objects_unicodeobject_c_unicode_hash_L11730_thm : c_Objects_unicodeobject_c_unicode_hash_L11730_spec := by unfold c_Objects_unicodeobject_c_unicode_hash_L11730_spec c_Objects_unicodeobject_c_unicode_hash_L11730_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:11886-11930` (`unicode_istitle_impl`). -/
def c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel : Nat) : CFunc :=
  { name := "unicode_istitle_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11886
    lineEnd := 11930
    params := ["self"]
    body := (.seq (.callAssign "length" "PyUnicode_GET_LENGTH" [(.var "self")]) (.seq (.assignLocal "kind" (.field (.field (.var "self") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "length") (.int 1)) (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 0)]) (.ret (.call "PyBool_FromLong" [(.binop .or (.binop .ne (.call "_PyUnicode_IsTitlecase" [(.var "ch")]) (.int 0)) (.binop .ne (.call "_PyUnicode_IsUppercase" [(.var "ch")]) (.int 0)))]))) .nop) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.seq (.assignLocal "cased" (.int 0)) (.seq (.assignLocal "previous_is_cased" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.binop .or (.call "_PyUnicode_IsUppercase" [(.var "ch")]) (.call "_PyUnicode_IsTitlecase" [(.var "ch")])) (.seq (.ifElse (.var "previous_is_cased") (.ret (.unop .addr (.bool false))) .nop) (.seq (.assignLocal "previous_is_cased" (.int 1)) (.assignLocal "cased" (.int 1)))) (.ifElse (.call "_PyUnicode_IsLowercase" [(.var "ch")]) (.seq (.ifElse (.unop .not (.var "previous_is_cased")) (.ret (.unop .addr (.bool false))) .nop) (.seq (.assignLocal "previous_is_cased" (.int 1)) (.assignLocal "cased" (.int 1)))) (.assignLocal "previous_is_cased" (.int 0))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "PyBool_FromLong" [(.var "cased")])))))))))) }

def c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsTitlecase" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyUnicode_IsUppercase" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyBool_FromLong" [(evalBinOp .or (evalBinOp .ne s_4.1 (CVal.int 0)) (evalBinOp .ne s_5.1 (CVal.int 0)))] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyBool_FromLong" [(CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsUppercase" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyUnicode_IsTitlecase" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyBool_FromLong" [(CVal.int 1)] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .or s_4.1 s_5.1)).truthy = true → ((CVal.int 0)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsUppercase" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyUnicode_IsTitlecase" [s_3.1] s_4.2; let s_6 := defaultCEnv "_PyUnicode_IsLowercase" [s_3.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .or s_4.1 s_5.1)).truthy = false → (s_6.1).truthy = true → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsUppercase" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyUnicode_IsTitlecase" [s_3.1] s_4.2; let s_6 := defaultCEnv "_PyUnicode_IsLowercase" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyBool_FromLong" [(CVal.int 0)] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .or s_4.1 s_5.1)).truthy = false → (s_6.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_7.1)))

theorem c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_thm : c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_spec := by unfold c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_spec c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:11942-11968` (`unicode_isspace_impl`). -/
def c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn (fuel : Nat) : CFunc :=
  { name := "unicode_isspace_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11942
    lineEnd := 11968
    params := ["self"]
    body := (.seq (.callAssign "length" "PyUnicode_GET_LENGTH" [(.var "self")]) (.seq (.assignLocal "kind" (.field (.field (.var "self") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "length") (.int 1)) (.ret (.call "PyBool_FromLong" [(.call "Py_UNICODE_ISSPACE" [(.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 0)])])])) .nop) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.unop .not (.call "Py_UNICODE_ISSPACE" [(.var "ch")])) (.ret (.unop .addr (.bool false))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .addr (.bool true))))))))) }

def c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_UNICODE_ISSPACE" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyBool_FromLong" [s_4.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool true))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_UNICODE_ISSPACE" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_UNICODE_ISSPACE" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool true)))))

theorem c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_thm : c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_spec := by unfold c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_spec c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:11980-12005` (`unicode_isalpha_impl`). -/
def c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn (fuel : Nat) : CFunc :=
  { name := "unicode_isalpha_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 11980
    lineEnd := 12005
    params := ["self"]
    body := (.seq (.callAssign "length" "PyUnicode_GET_LENGTH" [(.var "self")]) (.seq (.assignLocal "kind" (.field (.field (.var "self") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "length") (.int 1)) (.ret (.call "PyBool_FromLong" [(.call "_PyUnicode_IsAlpha" [(.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 0)])])])) .nop) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.ifElse (.unop .not (.call "_PyUnicode_IsAlpha" [(.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")])])) (.ret (.unop .addr (.bool false))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .addr (.bool true))))))))) }

def c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsAlpha" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyBool_FromLong" [s_4.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool true))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsAlpha" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal s_1.2 (s_1.2.fields o_self "state") "kind"), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyUnicode_IsAlpha" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool true)))))

theorem c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_thm : c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_spec := by unfold c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_spec c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:12018-12045` (`unicode_isalnum_impl`). -/
def c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn (fuel : Nat) : CFunc :=
  { name := "unicode_isalnum_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 12018
    lineEnd := 12045
    params := ["self"]
    body := (.seq (.assignLocal "kind" (.field (.field (.var "self") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "self")]) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "len") (.int 1)) (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 0)]) (.ret (.call "PyBool_FromLong" [(.call "Py_UNICODE_ISALNUM" [(.var "ch")])]))) .nop) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.ret (.unop .addr (.bool false))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.unop .not (.call "Py_UNICODE_ISALNUM" [(.var "ch")])) (.ret (.unop .addr (.bool false))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .addr (.bool true))))))))) }

def c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal h (h.fields o_self "state") "kind"), s_1.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_UNICODE_ISALNUM" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyBool_FromLong" [s_4.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool true))))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal h (h.fields o_self "state") "kind"), s_1.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_UNICODE_ISALNUM" [s_3.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool false))))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ" [(fieldVal h (h.fields o_self "state") "kind"), s_1.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "Py_UNICODE_ISALNUM" [s_3.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn (fuel + 2)) [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.bool true)))))

theorem c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_thm : c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_spec := by unfold c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_spec c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:13135-13171` (`unicode_maketrans_from_dict`). -/
def c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_fn (fuel : Nat) : CFunc :=
  { name := "unicode_maketrans_from_dict"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13135
    lineEnd := 13171
    params := ["x", "newdict"]
    body := (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "x"), (.unop .addr (.var "i")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "key")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.ifElse (.binop .ne (.call "PyUnicode_GET_LENGTH" [(.var "key")]) (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "string keys in translatetable must be of length 1")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "kind" (.field (.field (.var "key") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "key")]) (.seq (.callAssign "newkey" "PyLong_FromLong" [(.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.int 0)])]) (.seq (.ifElse (.unop .not (.var "newkey")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyDict_SetItem" [(.var "newdict"), (.var "newkey"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newkey")])) (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))))))) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "key")]), (.binop .shl (.int 1) (.int 24))]) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "newdict"), (.var "key"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "keys in translate table mustbe strings or integers")])) (.ret (.unop .neg (.int 1))))))) (.ret (.int 0)))) }

def c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_x : CVal) (a_newdict : CVal),
    (let s_1 := defaultCEnv "PyDict_Next" [a_x, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_fn (fuel + 2)) [a_x, a_newdict] h = (CVal.int 0))))

theorem c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_thm : c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_spec := by unfold c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_spec c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:13894-13913` (`unicode_new_impl`). -/
def c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn : CFunc :=
  { name := "unicode_new_impl"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 13894
    lineEnd := 13913
    params := ["type", "x", "encoding", "errors"]
    body := (.seq (.ifElse (.binop .eq (.var "x") (.int 0)) (.callAssign "unicode" "_PyUnicode_GetEmpty" []) (.ifElse (.binop .and (.binop .eq (.var "encoding") (.int 0)) (.binop .eq (.var "errors") (.int 0))) (.callAssign "unicode" "PyObject_Str" [(.var "x")]) (.callAssign "unicode" "PyUnicode_FromEncodedObject" [(.var "x"), (.var "encoding"), (.var "errors")]))) (.seq (.ifElse (.binop .and (.binop .ne (.var "unicode") (.int 0)) (.binop .ne (.var "type") (.unop .addr (.var "PyUnicode_Type")))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "unicode"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "unicode_subtype_new" [(.var "type"), (.var "unicode")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.var "unicode")))) }

def c_Objects_unicodeobject_c_unicode_new_impl_L13894_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_x : CVal) (a_encoding : CVal) (a_errors : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_GetEmpty" [] h; (((evalBinOp .eq a_x (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne a_type (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn [a_type, a_x, a_encoding, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_GetEmpty" [] h; (((evalBinOp .eq a_x (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne a_type (evalUnOp .addr CVal.null)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn [a_type, a_x, a_encoding, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_Str" [a_x] h; (((evalBinOp .eq a_x (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq a_encoding (CVal.int 0)) (evalBinOp .eq a_errors (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne a_type (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn [a_type, a_x, a_encoding, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_Str" [a_x] h; (((evalBinOp .eq a_x (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq a_encoding (CVal.int 0)) (evalBinOp .eq a_errors (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne a_type (evalUnOp .addr CVal.null)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn [a_type, a_x, a_encoding, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromEncodedObject" [a_x, a_encoding, a_errors] h; (((evalBinOp .eq a_x (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq a_encoding (CVal.int 0)) (evalBinOp .eq a_errors (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne a_type (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn [a_type, a_x, a_encoding, a_errors] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromEncodedObject" [a_x, a_encoding, a_errors] h; (((evalBinOp .eq a_x (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq a_encoding (CVal.int 0)) (evalBinOp .eq a_errors (CVal.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne a_type (evalUnOp .addr CVal.null)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn [a_type, a_x, a_encoding, a_errors] h = s_1.1)))

theorem c_Objects_unicodeobject_c_unicode_new_impl_L13894_thm : c_Objects_unicodeobject_c_unicode_new_impl_L13894_spec := by unfold c_Objects_unicodeobject_c_unicode_new_impl_L13894_spec c_Objects_unicodeobject_c_unicode_new_impl_L13894_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:14052-14063` (`unicode_iteritem`). -/
def c_Objects_unicodeobject_c_unicode_iteritem_L14052_fn : CFunc :=
  { name := "unicode_iteritem"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 14052
    lineEnd := 14063
    params := ["obj", "index"]
    body := (.seq (.ifElse (.binop .ge (.var "index") (.call "PyUnicode_GET_LENGTH" [(.var "obj")])) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "obj")]) (.seq (.assignLocal "kind" (.field (.field (.var "obj") "state") "kind")) (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "index")]) (.seq (.callAssign "result" "unicode_char" [(.var "ch")]) (.seq (.assignLocal "index" (.ite (.binop .eq (.var "result") (.int 0)) (.unop .neg (.int 1)) (.binop .add (.var "index") (.int 1)))) (.ret (.opaque "compound_lit" [])))))))) }

def c_Objects_unicodeobject_c_unicode_iteritem_L14052_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (a_index : CVal),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_obj)] h; (((evalBinOp .ge a_index s_1.1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_iteritem_L14052_fn [(CVal.ptr o_obj), a_index] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_obj)] h; (((evalBinOp .ge a_index s_1.1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_iteritem_L14052_fn [(CVal.ptr o_obj), a_index] h = (CVal.opaque "compound_lit" []))))

theorem c_Objects_unicodeobject_c_unicode_iteritem_L14052_thm : c_Objects_unicodeobject_c_unicode_iteritem_L14052_spec := by unfold c_Objects_unicodeobject_c_unicode_iteritem_L14052_spec c_Objects_unicodeobject_c_unicode_iteritem_L14052_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:231-249` (`_PyUnicode_InternedSize_Immortal`). -/
def c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_fn (fuel : Nat) : CFunc :=
  { name := "_PyUnicode_InternedSize_Immortal"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 231
    lineEnd := 249
    params := []
    body := (.seq (.callAssign "dict" "get_interned_dict" [(.call "_PyInterpreterState_GET" [])]) (.seq (.assignLocal "pos" (.int 0)) (.seq (.assignLocal "count" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "dict"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.call "PyUnicode_CHECK_INTERNED" [(.var "key")]) (.int 2)) (.assignLocal "count" (.binop .add (.var "count") (.int 1))) .nop))) (.ret (.binop .add (.call "_Py_hashtable_len" [(.field (.field (.var "_PyRuntime") "cached_objects") "interned_strings")]) (.var "count"))))))) }

def c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "get_interned_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_hashtable_len" [(fieldVal s_3.2 (fieldVal s_3.2 CVal.null "cached_objects") "interned_strings")] s_3.2; ((s_3.1).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_fn (fuel + 2)) [] h = (evalBinOp .add s_4.1 (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "get_interned_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyUnicode_CHECK_INTERNED" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_Py_hashtable_len" [(fieldVal s_5.2 (fieldVal s_5.2 CVal.null "cached_objects") "interned_strings")] s_5.2; ((s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 2))).truthy = true → (s_5.1).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_fn (fuel + 2)) [] h = (evalBinOp .add s_6.1 (evalBinOp .add (CVal.int 0) (CVal.int 1)))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "get_interned_dict" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyUnicode_CHECK_INTERNED" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_Next" [s_2.1, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "_Py_hashtable_len" [(fieldVal s_5.2 (fieldVal s_5.2 CVal.null "cached_objects") "interned_strings")] s_5.2; ((s_3.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 2))).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_fn (fuel + 2)) [] h = (evalBinOp .add s_6.1 (CVal.int 0)))))

theorem c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_thm : c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_spec c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_fn; c_wp_loop

/-- Mirror of `Objects/unicodeobject.c:763-825` (`backslashreplace`). -/
def c_Objects_unicodeobject_c_backslashreplace_L763_fn (fuel : Nat) : CFunc :=
  { name := "backslashreplace"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 763
    lineEnd := 825
    params := ["writer", "str", "unicode", "collstart", "collend"]
    body := (.seq (.assignLocal "kind" (.field (.field (.var "unicode") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "unicode")]) (.seq (.assignLocal "size" (.int 0)) (.seq (.seq (.assignLocal "i" (.var "collstart")) (.whileLoop fuel (.binop .lt (.var "i") (.var "collend")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.seq (.ifElse (.binop .lt (.var "ch") (.int 256)) (.assignLocal "incr" (.binop .add (.int 2) (.int 2))) (.ifElse (.binop .lt (.var "ch") (.int 65536)) (.assignLocal "incr" (.binop .add (.int 2) (.int 4))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "incr" (.binop .add (.int 2) (.int 8)))))) (.seq (.ifElse (.binop .gt (.var "size") (.binop .sub (.int 9223372036854775807) (.var "incr"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "encoded result is too long for a Python string")])) (.ret (.int 0))) .nop) (.assignLocal "size" (.binop .add (.var "size") (.var "incr")))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "str" "PyBytesWriter_GrowAndUpdatePointer" [(.var "writer"), (.var "size"), (.var "str")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.var "collstart")) (.whileLoop fuel (.binop .lt (.var "i") (.var "collend")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.seq (.exprStmt (.int 92)) (.seq (.ifElse (.binop .ge (.var "ch") (.int 65536)) (.seq (.exprStmt (.int 85)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 28)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 24)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 20)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 16)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 8)) (.int 15)))))))))) (.ifElse (.binop .ge (.var "ch") (.int 256)) (.seq (.exprStmt (.int 117)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 8)) (.int 15)))))) (.exprStmt (.int 120)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "str"))))))))) }

def c_Objects_unicodeobject_c_backslashreplace_L763_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_writer : CVal) (a_str : CVal) (o_unicode : Nat) (a_collstart : CVal) (a_collend : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyBytesWriter_GrowAndUpdatePointer" [a_writer, (CVal.int 0), a_str] s_1.2; (((evalBinOp .lt a_collstart a_collend)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_unicodeobject_c_backslashreplace_L763_fn (fuel + 2)) [a_writer, a_str, (CVal.ptr o_unicode), a_collstart, a_collend] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_unicode)] h; let s_2 := defaultCEnv "PyBytesWriter_GrowAndUpdatePointer" [a_writer, (CVal.int 0), a_str] s_1.2; (((evalBinOp .lt a_collstart a_collend)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt a_collstart a_collend)).truthy = false → (callCFuncRet (c_Objects_unicodeobject_c_backslashreplace_L763_fn (fuel + 2)) [a_writer, a_str, (CVal.ptr o_unicode), a_collstart, a_collend] h = s_2.1)))

theorem c_Objects_unicodeobject_c_backslashreplace_L763_thm : c_Objects_unicodeobject_c_backslashreplace_L763_spec := by unfold c_Objects_unicodeobject_c_backslashreplace_L763_spec c_Objects_unicodeobject_c_backslashreplace_L763_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-codegen-c-codegen-visit-keyword-L5165"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_visit_keyword"]
    statement := "codegen_visit_keyword satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:5165-5169"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_visit_keyword_L5165_spec
    thm := some ``c_Python_codegen_c_codegen_visit_keyword_L5165_thm },
  { id := "c-wp-Python-codegen-c-codegen-check-ann-expr-L5657"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_check_ann_expr"]
    statement := "codegen_check_ann_expr satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:5657-5662"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_check_ann_expr_L5657_spec
    thm := some ``c_Python_codegen_c_codegen_check_ann_expr_L5657_thm },
  { id := "c-wp-Python-codegen-c-jump-to-fail-pop-L5908"
    pyFile := "Python/codegen.c"
    pyFns := ["jump_to_fail_pop"]
    statement := "jump_to_fail_pop satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:5908-5917"
    status := .proven
    prop := ``c_Python_codegen_c_jump_to_fail_pop_L5908_spec
    thm := some ``c_Python_codegen_c_jump_to_fail_pop_L5908_thm },
  { id := "c-wp-Python-codegen-c-codegen-pattern-helper-rotate-L5952"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_pattern_helper_rotate"]
    statement := "codegen_pattern_helper_rotate satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:5952-5958"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_spec
    thm := some ``c_Python_codegen_c_codegen_pattern_helper_rotate_L5952_thm },
  { id := "c-wp-Python-codegen-c-codegen-pattern-unpack-helper-L5983"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_pattern_unpack_helper"]
    statement := "codegen_pattern_unpack_helper satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:5983-6009"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_spec
    thm := some ``c_Python_codegen_c_codegen_pattern_unpack_helper_L5983_thm },
  { id := "c-wp-Python-codegen-c-pattern-helper-sequence-unpack-L6012"
    pyFile := "Python/codegen.c"
    pyFns := ["pattern_helper_sequence_unpack"]
    statement := "pattern_helper_sequence_unpack satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:6012-6028"
    status := .proven
    prop := ``c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_spec
    thm := some ``c_Python_codegen_c_pattern_helper_sequence_unpack_L6012_thm },
  { id := "c-wp-Python-codegen-c-is-const-tuple-L1846"
    pyFile := "Python/codegen.c"
    pyFns := ["is_const_tuple"]
    statement := "is_const_tuple satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/codegen.c:1846-1855"
    status := .proven
    prop := ``c_Python_codegen_c_is_const_tuple_L1846_spec
    thm := some ``c_Python_codegen_c_is_const_tuple_L1846_thm },
  { id := "c-wp-Python-codegen-c-codegen-break-L2303"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_break"]
    statement := "codegen_break satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:2303-2316"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_break_L2303_spec
    thm := some ``c_Python_codegen_c_codegen_break_L2303_thm },
  { id := "c-wp-Python-codegen-c-codegen-continue-L2319"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_continue"]
    statement := "codegen_continue satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/codegen.c:2319-2331"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_continue_L2319_spec
    thm := some ``c_Python_codegen_c_codegen_continue_L2319_thm },
  { id := "c-wp-Python-codegen-c-codegen-load-classdict-freevar-L3288"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_load_classdict_freevar"]
    statement := "codegen_load_classdict_freevar satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:3288-3292"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_load_classdict_freevar_L3288_spec
    thm := some ``c_Python_codegen_c_codegen_load_classdict_freevar_L3288_thm },
  { id := "c-wp-Python-codegen-c-unpack-helper-L3503"
    pyFile := "Python/codegen.c"
    pyFns := ["unpack_helper"]
    statement := "unpack_helper satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:3503-3528"
    status := .proven
    prop := ``c_Python_codegen_c_unpack_helper_L3503_spec
    thm := some ``c_Python_codegen_c_unpack_helper_L3503_thm },
  { id := "c-wp-Python-codegen-c-codegen-pattern-star-L6109"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_pattern_star"]
    statement := "codegen_pattern_star satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:6109-6115"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_pattern_star_L6109_spec
    thm := some ``c_Python_codegen_c_codegen_pattern_star_L6109_thm },
  { id := "c-wp-Python-codegen-c-validate-kwd-attrs-L6118"
    pyFile := "Python/codegen.c"
    pyFns := ["validate_kwd_attrs"]
    statement := "validate_kwd_attrs satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/codegen.c:6118-6135"
    status := .proven
    prop := ``c_Python_codegen_c_validate_kwd_attrs_L6118_spec
    thm := some ``c_Python_codegen_c_validate_kwd_attrs_L6118_thm },
  { id := "c-wp-Python-codegen-c-codegen-pattern-singleton-L6559"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_pattern_singleton"]
    statement := "codegen_pattern_singleton satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/codegen.c:6559-6566"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_pattern_singleton_L6559_spec
    thm := some ``c_Python_codegen_c_codegen_pattern_singleton_L6559_thm },
  { id := "c-wp-Python-codegen-c-PyCodegen-AddReturnAtEnd-L6688"
    pyFile := "Python/codegen.c"
    pyFns := ["_PyCodegen_AddReturnAtEnd"]
    statement := "_PyCodegen_AddReturnAtEnd satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/codegen.c:6688-6698"
    status := .proven
    prop := ``c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_spec
    thm := some ``c_Python_codegen_c__PyCodegen_AddReturnAtEnd_L6688_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-EncodeFSDefault-L3794"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_EncodeFSDefault"]
    statement := "PyUnicode_EncodeFSDefault satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:3794-3825"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_EncodeFSDefault_L3794_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeFSDefaultAndSize-L4026"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_DecodeFSDefaultAndSize"]
    statement := "PyUnicode_DecodeFSDefaultAndSize satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:4026-4058"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_DecodeFSDefaultAndSize_L4026_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsUTF8AndSize-L4164"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AsUTF8AndSize"]
    statement := "PyUnicode_AsUTF8AndSize satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/unicodeobject.c:4164-4185"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AsUTF8AndSize_L4164_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-ReadChar-L4232"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_ReadChar"]
    statement := "PyUnicode_ReadChar satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:4232-4248"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_ReadChar_L4232_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-GetNameCAPI-L6503"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_GetNameCAPI"]
    statement := "_PyUnicode_GetNameCAPI satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:6503-6517"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_GetNameCAPI_L6503_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-DecodeUnicodeEscapeStateful-L6772"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_DecodeUnicodeEscapeStateful"]
    statement := "_PyUnicode_DecodeUnicodeEscapeStateful satisfies exact postconditions on all 1 branch path(s)"
    source := "Objects/unicodeobject.c:6772-6808"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_DecodeUnicodeEscapeStateful_L6772_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-fast-translate-L9337"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_fast_translate"]
    statement := "unicode_fast_translate satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/unicodeobject.c:9337-9385"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_fast_translate_L9337_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_fast_translate_L9337_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Splitlines-L10300"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Splitlines"]
    statement := "PyUnicode_Splitlines satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/unicodeobject.c:10300-10332"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Splitlines_L10300_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Compare-L11107"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Compare"]
    statement := "PyUnicode_Compare satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:11107-11121"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Compare_L11107_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-EqualToASCIIString-L11245"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_EqualToASCIIString"]
    statement := "_PyUnicode_EqualToASCIIString satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/unicodeobject.c:11245-11260"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_EqualToASCIIString_L11245_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-hash-L11730"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_hash"]
    statement := "unicode_hash satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:11730-11746"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_hash_L11730_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_hash_L11730_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-istitle-impl-L11886"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_istitle_impl"]
    statement := "unicode_istitle_impl satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Objects/unicodeobject.c:11886-11930"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_istitle_impl_L11886_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-isspace-impl-L11942"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_isspace_impl"]
    statement := "unicode_isspace_impl satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/unicodeobject.c:11942-11968"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_isspace_impl_L11942_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-isalpha-impl-L11980"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_isalpha_impl"]
    statement := "unicode_isalpha_impl satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/unicodeobject.c:11980-12005"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_isalpha_impl_L11980_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-isalnum-impl-L12018"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_isalnum_impl"]
    statement := "unicode_isalnum_impl satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/unicodeobject.c:12018-12045"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_isalnum_impl_L12018_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-maketrans-from-dict-L13135"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_maketrans_from_dict"]
    statement := "unicode_maketrans_from_dict satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Objects/unicodeobject.c:13135-13171"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_maketrans_from_dict_L13135_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-new-impl-L13894"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_new_impl"]
    statement := "unicode_new_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/unicodeobject.c:13894-13913"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_new_impl_L13894_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_new_impl_L13894_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-iteritem-L14052"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_iteritem"]
    statement := "unicode_iteritem satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:14052-14063"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_iteritem_L14052_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_iteritem_L14052_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-InternedSize-Immortal-L231"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_InternedSize_Immortal"]
    statement := "_PyUnicode_InternedSize_Immortal satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/unicodeobject.c:231-249"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_InternedSize_Immortal_L231_thm },
  { id := "c-wp-Objects-unicodeobject-c-backslashreplace-L763"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["backslashreplace"]
    statement := "backslashreplace satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/unicodeobject.c:763-825"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_backslashreplace_L763_spec
    thm := some ``c_Objects_unicodeobject_c_backslashreplace_L763_thm }
]

end PyLean.CWP.CWave23d
