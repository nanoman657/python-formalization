import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/jit.c:292-295` (`got_symbol_address`). -/
def c_Python_jit_c_got_symbol_address_L292_fn : CFunc :=
  { name := "got_symbol_address"
    pyFile := "Python/jit.c"
    lineStart := 292
    lineEnd := 295
    params := ["ordinal", "state"]
    body := (.ret (.call "get_symbol_slot" [(.var "ordinal"), (.unop .addr (.field (.var "state") "got_symbols")), (.opaque "sizeof_uintptr_t" [])])) }

def c_Python_jit_c_got_symbol_address_L292_spec : Prop :=
  ∀ (h : CHeap) (a_ordinal : CVal) (o_state : Nat),
    callCFuncRet c_Python_jit_c_got_symbol_address_L292_fn [a_ordinal, (CVal.ptr o_state)] h = (defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "got_symbols")), (CVal.opaque "sizeof_uintptr_t" [])] h).1

theorem c_Python_jit_c_got_symbol_address_L292_thm : c_Python_jit_c_got_symbol_address_L292_spec := by unfold c_Python_jit_c_got_symbol_address_L292_spec c_Python_jit_c_got_symbol_address_L292_fn; c_wp_ext

/-- Mirror of `Python/jit.c:304-310` (`patch_32`). -/
def c_Python_jit_c_patch_32_L304_fn : CFunc :=
  { name := "patch_32"
    pyFile := "Python/jit.c"
    lineStart := 304
    lineEnd := 310
    params := ["location", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "final_value" (.var "value")) (.exprStmt (.call "memcpy" [(.var "location"), (.unop .addr (.var "final_value")), (.opaque "sizeof_" [])])))) }

def c_Python_jit_c_patch_32_L304_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_32_L304_fn [a_location, a_value] h).fields = ((defaultCEnv "memcpy" [a_location, (evalUnOp .addr a_value), (CVal.opaque "sizeof_" [])] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_32_L304_fn [a_location, a_value] h).exc = ((defaultCEnv "memcpy" [a_location, (evalUnOp .addr a_value), (CVal.opaque "sizeof_" [])] h).2).exc

theorem c_Python_jit_c_patch_32_L304_thm : c_Python_jit_c_patch_32_L304_spec := by unfold c_Python_jit_c_patch_32_L304_spec c_Python_jit_c_patch_32_L304_fn; c_wp_ext

/-- Mirror of `Python/jit.c:314-322` (`patch_32r`). -/
def c_Python_jit_c_patch_32r_L314_fn : CFunc :=
  { name := "patch_32r"
    pyFile := "Python/jit.c"
    lineStart := 314
    lineEnd := 322
    params := ["location", "value"]
    body := (.seq (.assignLocal "value" (.binop .sub (.var "value") (.var "location"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "final_value" (.var "value")) (.exprStmt (.call "memcpy" [(.var "location"), (.unop .addr (.var "final_value")), (.opaque "sizeof_" [])])))))) }

def c_Python_jit_c_patch_32r_L314_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_32r_L314_fn [a_location, a_value] h).fields = ((defaultCEnv "memcpy" [a_location, (evalUnOp .addr (evalBinOp .sub a_value a_location)), (CVal.opaque "sizeof_" [])] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_32r_L314_fn [a_location, a_value] h).exc = ((defaultCEnv "memcpy" [a_location, (evalUnOp .addr (evalBinOp .sub a_value a_location)), (CVal.opaque "sizeof_" [])] h).2).exc

theorem c_Python_jit_c_patch_32r_L314_thm : c_Python_jit_c_patch_32r_L314_spec := by unfold c_Python_jit_c_patch_32r_L314_spec c_Python_jit_c_patch_32r_L314_fn; c_wp_ext

/-- Mirror of `Python/jit.c:326-329` (`patch_64`). -/
def c_Python_jit_c_patch_64_L326_fn : CFunc :=
  { name := "patch_64"
    pyFile := "Python/jit.c"
    lineStart := 326
    lineEnd := 329
    params := ["location", "value"]
    body := (.exprStmt (.call "memcpy" [(.var "location"), (.unop .addr (.var "value")), (.opaque "sizeof_" [])])) }

def c_Python_jit_c_patch_64_L326_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_64_L326_fn [a_location, a_value] h).fields = ((defaultCEnv "memcpy" [a_location, (evalUnOp .addr a_value), (CVal.opaque "sizeof_" [])] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_64_L326_fn [a_location, a_value] h).exc = ((defaultCEnv "memcpy" [a_location, (evalUnOp .addr a_value), (CVal.opaque "sizeof_" [])] h).2).exc

theorem c_Python_jit_c_patch_64_L326_thm : c_Python_jit_c_patch_64_L326_spec := by unfold c_Python_jit_c_patch_64_L326_spec c_Python_jit_c_patch_64_L326_fn; c_wp_ext

/-- Mirror of `Python/jit.c:334-349` (`patch_aarch64_12`). -/
def c_Python_jit_c_patch_aarch64_12_L334_fn : CFunc :=
  { name := "patch_aarch64_12"
    pyFile := "Python/jit.c"
    lineStart := 334
    lineEnd := 349
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "shift" (.int 0)) (.seq (.ifElse (.binop .eq (.binop .band (.unop .deref (.var "loc32")) (.int 989855744)) (.int 956301312)) (.seq (.callAssign "shift" "get_bits" [(.unop .deref (.var "loc32")), (.int 30), (.int 2)]) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])]))) .nop) (.seq (.callAssign "value" "get_bits" [(.var "value"), (.int 0), (.int 12)]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 10), (.var "value"), (.var "shift"), (.int 12)])))))))) }

def c_Python_jit_c_patch_aarch64_12_L334_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (((evalBinOp .eq (evalBinOp .band (evalUnOp .deref a_location) (CVal.int 989855744)) (CVal.int 956301312))).truthy = true → ((callCFuncHeap c_Python_jit_c_patch_aarch64_12_L334_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 10), (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] (defaultCEnv "get_bits" [(evalUnOp .deref a_location), (CVal.int 30), (CVal.int 2)] h).2).1, (defaultCEnv "get_bits" [(evalUnOp .deref a_location), (CVal.int 30), (CVal.int 2)] h).1, (CVal.int 12)] (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] (defaultCEnv "get_bits" [(evalUnOp .deref a_location), (CVal.int 30), (CVal.int 2)] h).2).2).2).fields ∧ (callCFuncHeap c_Python_jit_c_patch_aarch64_12_L334_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 10), (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] (defaultCEnv "get_bits" [(evalUnOp .deref a_location), (CVal.int 30), (CVal.int 2)] h).2).1, (defaultCEnv "get_bits" [(evalUnOp .deref a_location), (CVal.int 30), (CVal.int 2)] h).1, (CVal.int 12)] (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] (defaultCEnv "get_bits" [(evalUnOp .deref a_location), (CVal.int 30), (CVal.int 2)] h).2).2).2).exc)) ∧
    (((evalBinOp .eq (evalBinOp .band (evalUnOp .deref a_location) (CVal.int 989855744)) (CVal.int 956301312))).truthy = false → ((callCFuncHeap c_Python_jit_c_patch_aarch64_12_L334_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 10), (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] h).1, (CVal.int 0), (CVal.int 12)] (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] h).2).2).fields ∧ (callCFuncHeap c_Python_jit_c_patch_aarch64_12_L334_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 10), (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] h).1, (CVal.int 0), (CVal.int 12)] (defaultCEnv "get_bits" [a_value, (CVal.int 0), (CVal.int 12)] h).2).2).exc))

theorem c_Python_jit_c_patch_aarch64_12_L334_thm : c_Python_jit_c_patch_aarch64_12_L334_spec := by unfold c_Python_jit_c_patch_aarch64_12_L334_spec c_Python_jit_c_patch_aarch64_12_L334_fn; c_wp_ext

/-- Mirror of `Python/jit.c:354-357` (`patch_aarch64_12x`). -/
def c_Python_jit_c_patch_aarch64_12x_L354_fn : CFunc :=
  { name := "patch_aarch64_12x"
    pyFile := "Python/jit.c"
    lineStart := 354
    lineEnd := 357
    params := ["location", "value"]
    body := (.exprStmt (.call "patch_aarch64_12" [(.var "location"), (.var "value")])) }

def c_Python_jit_c_patch_aarch64_12x_L354_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_12x_L354_fn [a_location, a_value] h).fields = ((defaultCEnv "patch_aarch64_12" [a_location, a_value] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_12x_L354_fn [a_location, a_value] h).exc = ((defaultCEnv "patch_aarch64_12" [a_location, a_value] h).2).exc

theorem c_Python_jit_c_patch_aarch64_12x_L354_thm : c_Python_jit_c_patch_aarch64_12x_L354_spec := by unfold c_Python_jit_c_patch_aarch64_12x_L354_spec c_Python_jit_c_patch_aarch64_12x_L354_fn; c_wp_ext

/-- Mirror of `Python/jit.c:361-368` (`patch_aarch64_16a`). -/
def c_Python_jit_c_patch_aarch64_16a_L361_fn : CFunc :=
  { name := "patch_aarch64_16a"
    pyFile := "Python/jit.c"
    lineStart := 361
    lineEnd := 368
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 5), (.var "value"), (.int 0), (.int 16)]))))) }

def c_Python_jit_c_patch_aarch64_16a_L361_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16a_L361_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 0), (CVal.int 16)] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16a_L361_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 0), (CVal.int 16)] h).2).exc

theorem c_Python_jit_c_patch_aarch64_16a_L361_thm : c_Python_jit_c_patch_aarch64_16a_L361_spec := by unfold c_Python_jit_c_patch_aarch64_16a_L361_spec c_Python_jit_c_patch_aarch64_16a_L361_fn; c_wp_ext

/-- Mirror of `Python/jit.c:372-379` (`patch_aarch64_16b`). -/
def c_Python_jit_c_patch_aarch64_16b_L372_fn : CFunc :=
  { name := "patch_aarch64_16b"
    pyFile := "Python/jit.c"
    lineStart := 372
    lineEnd := 379
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 5), (.var "value"), (.int 16), (.int 16)]))))) }

def c_Python_jit_c_patch_aarch64_16b_L372_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16b_L372_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 16), (CVal.int 16)] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16b_L372_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 16), (CVal.int 16)] h).2).exc

theorem c_Python_jit_c_patch_aarch64_16b_L372_thm : c_Python_jit_c_patch_aarch64_16b_L372_spec := by unfold c_Python_jit_c_patch_aarch64_16b_L372_spec c_Python_jit_c_patch_aarch64_16b_L372_fn; c_wp_ext

/-- Mirror of `Python/jit.c:383-390` (`patch_aarch64_16c`). -/
def c_Python_jit_c_patch_aarch64_16c_L383_fn : CFunc :=
  { name := "patch_aarch64_16c"
    pyFile := "Python/jit.c"
    lineStart := 383
    lineEnd := 390
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 5), (.var "value"), (.int 32), (.int 16)]))))) }

def c_Python_jit_c_patch_aarch64_16c_L383_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16c_L383_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 32), (CVal.int 16)] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16c_L383_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 32), (CVal.int 16)] h).2).exc

theorem c_Python_jit_c_patch_aarch64_16c_L383_thm : c_Python_jit_c_patch_aarch64_16c_L383_spec := by unfold c_Python_jit_c_patch_aarch64_16c_L383_spec c_Python_jit_c_patch_aarch64_16c_L383_fn; c_wp_ext

/-- Mirror of `Python/jit.c:394-401` (`patch_aarch64_16d`). -/
def c_Python_jit_c_patch_aarch64_16d_L394_fn : CFunc :=
  { name := "patch_aarch64_16d"
    pyFile := "Python/jit.c"
    lineStart := 394
    lineEnd := 401
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 5), (.var "value"), (.int 48), (.int 16)]))))) }

def c_Python_jit_c_patch_aarch64_16d_L394_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16d_L394_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 48), (CVal.int 16)] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_16d_L394_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), a_value, (CVal.int 48), (CVal.int 16)] h).2).exc

theorem c_Python_jit_c_patch_aarch64_16d_L394_thm : c_Python_jit_c_patch_aarch64_16d_L394_spec := by unfold c_Python_jit_c_patch_aarch64_16d_L394_spec c_Python_jit_c_patch_aarch64_16d_L394_fn; c_wp_ext

/-- Mirror of `Python/jit.c:406-417` (`patch_aarch64_21r`). -/
def c_Python_jit_c_patch_aarch64_21r_L406_fn : CFunc :=
  { name := "patch_aarch64_21r"
    pyFile := "Python/jit.c"
    lineStart := 406
    lineEnd := 417
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.assignLocal "value" (.binop .sub (.binop .shr (.var "value") (.int 12)) (.binop .shr (.var "location") (.int 12)))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 29), (.var "value"), (.int 0), (.int 2)])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 5), (.var "value"), (.int 2), (.int 19)]))))))) }

def c_Python_jit_c_patch_aarch64_21r_L406_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_21r_L406_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), (evalBinOp .sub (evalBinOp .shr a_value (CVal.int 12)) (evalBinOp .shr a_location (CVal.int 12))), (CVal.int 2), (CVal.int 19)] (defaultCEnv "set_bits" [a_location, (CVal.int 29), (evalBinOp .sub (evalBinOp .shr a_value (CVal.int 12)) (evalBinOp .shr a_location (CVal.int 12))), (CVal.int 0), (CVal.int 2)] h).2).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_21r_L406_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), (evalBinOp .sub (evalBinOp .shr a_value (CVal.int 12)) (evalBinOp .shr a_location (CVal.int 12))), (CVal.int 2), (CVal.int 19)] (defaultCEnv "set_bits" [a_location, (CVal.int 29), (evalBinOp .sub (evalBinOp .shr a_value (CVal.int 12)) (evalBinOp .shr a_location (CVal.int 12))), (CVal.int 0), (CVal.int 2)] h).2).2).exc

theorem c_Python_jit_c_patch_aarch64_21r_L406_thm : c_Python_jit_c_patch_aarch64_21r_L406_spec := by unfold c_Python_jit_c_patch_aarch64_21r_L406_spec c_Python_jit_c_patch_aarch64_21r_L406_fn; c_wp_ext

/-- Mirror of `Python/jit.c:422-425` (`patch_aarch64_21rx`). -/
def c_Python_jit_c_patch_aarch64_21rx_L422_fn : CFunc :=
  { name := "patch_aarch64_21rx"
    pyFile := "Python/jit.c"
    lineStart := 422
    lineEnd := 425
    params := ["location", "value"]
    body := (.exprStmt (.call "patch_aarch64_21r" [(.var "location"), (.var "value")])) }

def c_Python_jit_c_patch_aarch64_21rx_L422_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_21rx_L422_fn [a_location, a_value] h).fields = ((defaultCEnv "patch_aarch64_21r" [a_location, a_value] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_21rx_L422_fn [a_location, a_value] h).exc = ((defaultCEnv "patch_aarch64_21r" [a_location, a_value] h).2).exc

theorem c_Python_jit_c_patch_aarch64_21rx_L422_thm : c_Python_jit_c_patch_aarch64_21rx_L422_spec := by unfold c_Python_jit_c_patch_aarch64_21rx_L422_spec c_Python_jit_c_patch_aarch64_21rx_L422_fn; c_wp_ext

/-- Mirror of `Python/jit.c:429-440` (`patch_aarch64_19r`). -/
def c_Python_jit_c_patch_aarch64_19r_L429_fn : CFunc :=
  { name := "patch_aarch64_19r"
    pyFile := "Python/jit.c"
    lineStart := 429
    lineEnd := 440
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "value" (.binop .sub (.var "value") (.var "location"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 5), (.var "value"), (.int 2), (.int 19)])))))))) }

def c_Python_jit_c_patch_aarch64_19r_L429_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_19r_L429_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), (evalBinOp .sub a_value a_location), (CVal.int 2), (CVal.int 19)] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_19r_L429_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 5), (evalBinOp .sub a_value a_location), (CVal.int 2), (CVal.int 19)] h).2).exc

theorem c_Python_jit_c_patch_aarch64_19r_L429_thm : c_Python_jit_c_patch_aarch64_19r_L429_spec := by unfold c_Python_jit_c_patch_aarch64_19r_L429_spec c_Python_jit_c_patch_aarch64_19r_L429_fn; c_wp_ext

/-- Mirror of `Python/jit.c:444-455` (`patch_aarch64_26r`). -/
def c_Python_jit_c_patch_aarch64_26r_L444_fn : CFunc :=
  { name := "patch_aarch64_26r"
    pyFile := "Python/jit.c"
    lineStart := 444
    lineEnd := 455
    params := ["location", "value"]
    body := (.seq (.assignLocal "loc32" (.var "location")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "value" (.binop .sub (.var "value") (.var "location"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.exprStmt (.call "set_bits" [(.var "loc32"), (.int 0), (.var "value"), (.int 2), (.int 26)])))))))) }

def c_Python_jit_c_patch_aarch64_26r_L444_spec : Prop :=
  ∀ (h : CHeap) (a_location : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_jit_c_patch_aarch64_26r_L444_fn [a_location, a_value] h).fields = ((defaultCEnv "set_bits" [a_location, (CVal.int 0), (evalBinOp .sub a_value a_location), (CVal.int 2), (CVal.int 26)] h).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_aarch64_26r_L444_fn [a_location, a_value] h).exc = ((defaultCEnv "set_bits" [a_location, (CVal.int 0), (evalBinOp .sub a_value a_location), (CVal.int 2), (CVal.int 26)] h).2).exc

theorem c_Python_jit_c_patch_aarch64_26r_L444_thm : c_Python_jit_c_patch_aarch64_26r_L444_spec := by unfold c_Python_jit_c_patch_aarch64_26r_L444_spec c_Python_jit_c_patch_aarch64_26r_L444_fn; c_wp_ext

/-- Mirror of `Python/jit.c:562-567` (`patch_got_symbol`). -/
def c_Python_jit_c_patch_got_symbol_L562_fn : CFunc :=
  { name := "patch_got_symbol"
    pyFile := "Python/jit.c"
    lineStart := 562
    lineEnd := 567
    params := ["state", "ordinal"]
    body := (.seq (.callAssign "location" "get_symbol_slot" [(.var "ordinal"), (.unop .addr (.field (.var "state") "got_symbols")), (.opaque "sizeof_uintptr_t" [])]) (.exprStmt (.call "patch_64" [(.var "location"), (.var "value")]))) }

def c_Python_jit_c_patch_got_symbol_L562_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_ordinal : CVal),
    (callCFuncHeap c_Python_jit_c_patch_got_symbol_L562_fn [(CVal.ptr o_state), a_ordinal] h).fields = ((defaultCEnv "patch_64" [(defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "got_symbols")), (CVal.opaque "sizeof_uintptr_t" [])] h).1, CVal.null] (defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "got_symbols")), (CVal.opaque "sizeof_uintptr_t" [])] h).2).2).fields ∧
    (callCFuncHeap c_Python_jit_c_patch_got_symbol_L562_fn [(CVal.ptr o_state), a_ordinal] h).exc = ((defaultCEnv "patch_64" [(defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "got_symbols")), (CVal.opaque "sizeof_uintptr_t" [])] h).1, CVal.null] (defaultCEnv "get_symbol_slot" [a_ordinal, (evalUnOp .addr (h.fields o_state "got_symbols")), (CVal.opaque "sizeof_uintptr_t" [])] h).2).2).exc

theorem c_Python_jit_c_patch_got_symbol_L562_thm : c_Python_jit_c_patch_got_symbol_L562_spec := by unfold c_Python_jit_c_patch_got_symbol_L562_spec c_Python_jit_c_patch_got_symbol_L562_fn; c_wp_ext

/-- Mirror of `Python/jit.c:730-744` (`_PyJIT_Free`). -/
def c_Python_jit_c__PyJIT_Free_L730_fn : CFunc :=
  { name := "_PyJIT_Free"
    pyFile := "Python/jit.c"
    lineStart := 730
    lineEnd := 744
    params := ["executor"]
    body := (.seq (.assignLocal "memory" (.field (.var "executor") "jit_code")) (.seq (.assignLocal "size" (.field (.var "executor") "jit_size")) (.ifElse (.var "memory") (.seq (.assignField (.var "executor") "jit_code" (.int 0)) (.seq (.assignField (.var "executor") "jit_size" (.int 0)) (.seq (.exprStmt (.call "_PyJit_UnregisterCode" [(.field (.var "executor") "jit_registration")])) (.seq (.assignField (.var "executor") "jit_registration" (.int 0)) (.ifElse (.call "jit_free" [(.var "memory"), (.var "size")]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while freeing JIT memory")])) .nop))))) .nop))) }

def c_Python_jit_c__PyJIT_Free_L730_spec : Prop :=
  ∀ (h : CHeap) (o_executor : Nat),
    (((h.fields o_executor "jit_code")).truthy = true → ((defaultCEnv "jit_free" [(h.fields o_executor "jit_code"), (h.fields o_executor "jit_size")] ((defaultCEnv "_PyJit_UnregisterCode" [(((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0)).fields o_executor "jit_registration")] ((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0))).2.setField o_executor "jit_registration" (CVal.int 0))).1).truthy = true → ((callCFuncHeap c_Python_jit_c__PyJIT_Free_L730_fn [(CVal.ptr o_executor)] h).fields = ((defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while freeing JIT memory")] (defaultCEnv "jit_free" [(h.fields o_executor "jit_code"), (h.fields o_executor "jit_size")] ((defaultCEnv "_PyJit_UnregisterCode" [(((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0)).fields o_executor "jit_registration")] ((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0))).2.setField o_executor "jit_registration" (CVal.int 0))).2).2).fields ∧ (callCFuncHeap c_Python_jit_c__PyJIT_Free_L730_fn [(CVal.ptr o_executor)] h).exc = ((defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while freeing JIT memory")] (defaultCEnv "jit_free" [(h.fields o_executor "jit_code"), (h.fields o_executor "jit_size")] ((defaultCEnv "_PyJit_UnregisterCode" [(((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0)).fields o_executor "jit_registration")] ((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0))).2.setField o_executor "jit_registration" (CVal.int 0))).2).2).exc)) ∧
    (((h.fields o_executor "jit_code")).truthy = true → ((defaultCEnv "jit_free" [(h.fields o_executor "jit_code"), (h.fields o_executor "jit_size")] ((defaultCEnv "_PyJit_UnregisterCode" [(((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0)).fields o_executor "jit_registration")] ((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0))).2.setField o_executor "jit_registration" (CVal.int 0))).1).truthy = false → ((callCFuncHeap c_Python_jit_c__PyJIT_Free_L730_fn [(CVal.ptr o_executor)] h).fields = ((defaultCEnv "jit_free" [(h.fields o_executor "jit_code"), (h.fields o_executor "jit_size")] ((defaultCEnv "_PyJit_UnregisterCode" [(((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0)).fields o_executor "jit_registration")] ((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0))).2.setField o_executor "jit_registration" (CVal.int 0))).2).fields ∧ (callCFuncHeap c_Python_jit_c__PyJIT_Free_L730_fn [(CVal.ptr o_executor)] h).exc = ((defaultCEnv "jit_free" [(h.fields o_executor "jit_code"), (h.fields o_executor "jit_size")] ((defaultCEnv "_PyJit_UnregisterCode" [(((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0)).fields o_executor "jit_registration")] ((h.setField o_executor "jit_code" (CVal.int 0)).setField o_executor "jit_size" (CVal.int 0))).2.setField o_executor "jit_registration" (CVal.int 0))).2).exc)) ∧
    (((h.fields o_executor "jit_code")).truthy = false → ((callCFuncHeap c_Python_jit_c__PyJIT_Free_L730_fn [(CVal.ptr o_executor)] h) = h))

theorem c_Python_jit_c__PyJIT_Free_L730_thm : c_Python_jit_c__PyJIT_Free_L730_spec := by unfold c_Python_jit_c__PyJIT_Free_L730_spec c_Python_jit_c__PyJIT_Free_L730_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:1039-1053` (`_PyCode_SafeAddr2Line`). -/
def c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_fn : CFunc :=
  { name := "_PyCode_SafeAddr2Line"
    pyFile := "Objects/codeobject.c"
    lineStart := 1039
    lineEnd := 1053
    params := ["co", "addrq"]
    body := (.seq (.ifElse (.binop .lt (.var "addrq") (.int 0)) (.ret (.field (.var "co") "co_firstlineno")) .nop) (.seq (.ifElse (.binop .and (.field (.var "co") "_co_monitoring") (.field (.field (.var "co") "_co_monitoring") "lines")) (.ret (.call "_Py_Instrumentation_GetLine" [(.var "co"), (.field (.field (.var "co") "_co_monitoring") "lines"), (.binop .div (.var "addrq") (.opaque "sizeof__Py_CODEUNIT" []))])) .nop) (.seq (.ifElse (.unop .not (.binop .and (.binop .ge (.var "addrq") (.int 0)) (.binop .lt (.var "addrq") (.binop .mul (.call "_Py_SIZE_impl" [(.var "co")]) (.opaque "sizeof__Py_CODEUNIT" []))))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "co"), (.unop .addr (.var "bounds"))])) (.ret (.call "_PyCode_CheckLineNumber" [(.var "addrq"), (.unop .addr (.var "bounds"))])))))) }

def c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat) (a_addrq : CVal),
    (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_fn [(CVal.ptr o_co), a_addrq] h = (h.fields o_co "co_firstlineno"))) ∧
    (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = false → ((evalBinOp .and (h.fields o_co "_co_monitoring") (fieldVal h (h.fields o_co "_co_monitoring") "lines"))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_fn [(CVal.ptr o_co), a_addrq] h = (defaultCEnv "_Py_Instrumentation_GetLine" [(CVal.ptr o_co), (fieldVal h (h.fields o_co "_co_monitoring") "lines"), (evalBinOp .div a_addrq (CVal.opaque "sizeof__Py_CODEUNIT" []))] h).1)) ∧
    (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = false → ((evalBinOp .and (h.fields o_co "_co_monitoring") (fieldVal h (h.fields o_co "_co_monitoring") "lines"))).truthy = false → ((evalUnOp .not (evalBinOp .and (evalBinOp .ge a_addrq (CVal.int 0)) (evalBinOp .lt a_addrq (evalBinOp .mul (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] h).1 (CVal.opaque "sizeof__Py_CODEUNIT" [])))))).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_fn [(CVal.ptr o_co), a_addrq] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt a_addrq (CVal.int 0))).truthy = false → ((evalBinOp .and (h.fields o_co "_co_monitoring") (fieldVal h (h.fields o_co "_co_monitoring") "lines"))).truthy = false → ((evalUnOp .not (evalBinOp .and (evalBinOp .ge a_addrq (CVal.int 0)) (evalBinOp .lt a_addrq (evalBinOp .mul (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] h).1 (CVal.opaque "sizeof__Py_CODEUNIT" [])))))).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_fn [(CVal.ptr o_co), a_addrq] h = (defaultCEnv "_PyCode_CheckLineNumber" [a_addrq, (evalUnOp .addr CVal.null)] (defaultCEnv "_PyCode_InitAddressRange" [(CVal.ptr o_co), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_SIZE_impl" [(CVal.ptr o_co)] h).2).2).1))

theorem c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_thm : c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_spec := by unfold c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_spec c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:1067-1074` (`_PyCode_InitAddressRange`). -/
def c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_fn : CFunc :=
  { name := "_PyCode_InitAddressRange"
    pyFile := "Objects/codeobject.c"
    lineStart := 1067
    lineEnd := 1074
    params := ["co", "bounds"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "linetable" "PyBytes_AS_STRING" [(.field (.var "co") "co_linetable")]) (.seq (.callAssign "length" "PyBytes_GET_SIZE" [(.field (.var "co") "co_linetable")]) (.seq (.exprStmt (.call "_PyLineTable_InitAddressRange" [(.var "linetable"), (.var "length"), (.field (.var "co") "co_firstlineno"), (.var "bounds")])) (.ret (.field (.var "bounds") "ar_line")))))) }

def c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat) (o_bounds : Nat),
    callCFuncRet c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_fn [(CVal.ptr o_co), (CVal.ptr o_bounds)] h = ((defaultCEnv "_PyLineTable_InitAddressRange" [(defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).1, (defaultCEnv "PyBytes_GET_SIZE" [((defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).2.fields o_co "co_linetable")] (defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).2).1, ((defaultCEnv "PyBytes_GET_SIZE" [((defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).2.fields o_co "co_linetable")] (defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).2).2.fields o_co "co_firstlineno"), (CVal.ptr o_bounds)] (defaultCEnv "PyBytes_GET_SIZE" [((defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).2.fields o_co "co_linetable")] (defaultCEnv "PyBytes_AS_STRING" [(h.fields o_co "co_linetable")] h).2).2).2.fields o_bounds "ar_line")

theorem c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_thm : c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_spec := by unfold c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_spec c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:1393-1402` (`new_linesiterator`). -/
def c_Objects_codeobject_c_new_linesiterator_L1393_fn : CFunc :=
  { name := "new_linesiterator"
    pyFile := "Objects/codeobject.c"
    lineStart := 1393
    lineEnd := 1402
    params := ["code"]
    body := (.seq (.callAssign "li" "PyType_GenericAlloc" [(.unop .addr (.var "_PyLineIterator")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "li") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "li") "li_code" (.call "_Py_NewRef" [(.var "code")])) (.seq (.exprStmt (.call "_PyCode_InitAddressRange" [(.var "code"), (.unop .addr (.field (.var "li") "li_line"))])) (.ret (.var "li")))))) }

def c_Objects_codeobject_c_new_linesiterator_L1393_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_new_linesiterator_L1393_fn [a_code] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_new_linesiterator_L1393_fn [a_code] h = (defaultCEnv "PyType_GenericAlloc" [(evalUnOp .addr CVal.null), (CVal.int 0)] h).1))

theorem c_Objects_codeobject_c_new_linesiterator_L1393_thm : c_Objects_codeobject_c_new_linesiterator_L1393_spec := by unfold c_Objects_codeobject_c_new_linesiterator_L1393_spec c_Objects_codeobject_c_new_linesiterator_L1393_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:1686-1692` (`_PyCode_GetVarnames`). -/
def c_Objects_codeobject_c__PyCode_GetVarnames_L1686_fn : CFunc :=
  { name := "_PyCode_GetVarnames"
    pyFile := "Objects/codeobject.c"
    lineStart := 1686
    lineEnd := 1692
    params := ["co"]
    body := (.seq (.ifElse (.call "init_co_cached" [(.var "co")]) (.ret (.int 0)) .nop) (.ret (.call "get_cached_locals" [(.var "co"), (.unop .addr (.field (.field (.var "co") "_co_cached") "_co_varnames")), (.int 32), (.field (.var "co") "co_nlocals")]))) }

def c_Objects_codeobject_c__PyCode_GetVarnames_L1686_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat),
    (((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).1).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_GetVarnames_L1686_fn [(CVal.ptr o_co)] h = (CVal.int 0))) ∧
    (((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).1).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_GetVarnames_L1686_fn [(CVal.ptr o_co)] h = (defaultCEnv "get_cached_locals" [(CVal.ptr o_co), (evalUnOp .addr (fieldVal (defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2 ((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2.fields o_co "_co_cached") "_co_varnames")), (CVal.int 32), ((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2.fields o_co "co_nlocals")] (defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2).1))

theorem c_Objects_codeobject_c__PyCode_GetVarnames_L1686_thm : c_Objects_codeobject_c__PyCode_GetVarnames_L1686_spec := by unfold c_Objects_codeobject_c__PyCode_GetVarnames_L1686_spec c_Objects_codeobject_c__PyCode_GetVarnames_L1686_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:1701-1707` (`_PyCode_GetCellvars`). -/
def c_Objects_codeobject_c__PyCode_GetCellvars_L1701_fn : CFunc :=
  { name := "_PyCode_GetCellvars"
    pyFile := "Objects/codeobject.c"
    lineStart := 1701
    lineEnd := 1707
    params := ["co"]
    body := (.seq (.ifElse (.call "init_co_cached" [(.var "co")]) (.ret (.int 0)) .nop) (.ret (.call "get_cached_locals" [(.var "co"), (.unop .addr (.field (.field (.var "co") "_co_cached") "_co_cellvars")), (.int 64), (.field (.var "co") "co_ncellvars")]))) }

def c_Objects_codeobject_c__PyCode_GetCellvars_L1701_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat),
    (((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).1).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCellvars_L1701_fn [(CVal.ptr o_co)] h = (CVal.int 0))) ∧
    (((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).1).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_GetCellvars_L1701_fn [(CVal.ptr o_co)] h = (defaultCEnv "get_cached_locals" [(CVal.ptr o_co), (evalUnOp .addr (fieldVal (defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2 ((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2.fields o_co "_co_cached") "_co_cellvars")), (CVal.int 64), ((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2.fields o_co "co_ncellvars")] (defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2).1))

theorem c_Objects_codeobject_c__PyCode_GetCellvars_L1701_thm : c_Objects_codeobject_c__PyCode_GetCellvars_L1701_spec := by unfold c_Objects_codeobject_c__PyCode_GetCellvars_L1701_spec c_Objects_codeobject_c__PyCode_GetCellvars_L1701_fn; c_wp_ext

/-- Mirror of `Objects/codeobject.c:1716-1722` (`_PyCode_GetFreevars`). -/
def c_Objects_codeobject_c__PyCode_GetFreevars_L1716_fn : CFunc :=
  { name := "_PyCode_GetFreevars"
    pyFile := "Objects/codeobject.c"
    lineStart := 1716
    lineEnd := 1722
    params := ["co"]
    body := (.seq (.ifElse (.call "init_co_cached" [(.var "co")]) (.ret (.int 0)) .nop) (.ret (.call "get_cached_locals" [(.var "co"), (.unop .addr (.field (.field (.var "co") "_co_cached") "_co_freevars")), (.int 128), (.field (.var "co") "co_nfreevars")]))) }

def c_Objects_codeobject_c__PyCode_GetFreevars_L1716_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat),
    (((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).1).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyCode_GetFreevars_L1716_fn [(CVal.ptr o_co)] h = (CVal.int 0))) ∧
    (((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).1).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyCode_GetFreevars_L1716_fn [(CVal.ptr o_co)] h = (defaultCEnv "get_cached_locals" [(CVal.ptr o_co), (evalUnOp .addr (fieldVal (defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2 ((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2.fields o_co "_co_cached") "_co_freevars")), (CVal.int 128), ((defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2.fields o_co "co_nfreevars")] (defaultCEnv "init_co_cached" [(CVal.ptr o_co)] h).2).1))

theorem c_Objects_codeobject_c__PyCode_GetFreevars_L1716_thm : c_Objects_codeobject_c__PyCode_GetFreevars_L1716_spec := by unfold c_Objects_codeobject_c__PyCode_GetFreevars_L1716_spec c_Objects_codeobject_c__PyCode_GetFreevars_L1716_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:796-812` (`_PyStats_Attach`). -/
def c_Python_pystats_c__PyStats_Attach_L796_fn : CFunc :=
  { name := "_PyStats_Attach"
    pyFile := "Python/pystats.c"
    lineStart := 796
    lineEnd := 812
    params := ["tstate_impl"]
    body := (.seq (.assignLocal "tstate" (.var "tstate_impl")) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.ifElse (.field (.var "interp") "pystats_enabled") (.assignLocal "s" (.field (.field (.var "tstate") "interp") "pystats_struct")) (.assignLocal "s" (.int 0))) (.assignField (.var "tstate") "pystats" (.var "s"))))) }

def c_Python_pystats_c__PyStats_Attach_L796_spec : Prop :=
  ∀ (h : CHeap) (o_tstate_impl : Nat),
    (((fieldVal h (h.fields o_tstate_impl "interp") "pystats_enabled")).truthy = true → ((callCFuncHeap c_Python_pystats_c__PyStats_Attach_L796_fn [(CVal.ptr o_tstate_impl)] h).fields o_tstate_impl "pystats" = (fieldVal h (h.fields o_tstate_impl "interp") "pystats_struct") ∧ (∀ f' : String, f' ≠ "pystats" → (callCFuncHeap c_Python_pystats_c__PyStats_Attach_L796_fn [(CVal.ptr o_tstate_impl)] h).fields o_tstate_impl f' = h.fields o_tstate_impl f'))) ∧
    (((fieldVal h (h.fields o_tstate_impl "interp") "pystats_enabled")).truthy = false → ((callCFuncHeap c_Python_pystats_c__PyStats_Attach_L796_fn [(CVal.ptr o_tstate_impl)] h).fields o_tstate_impl "pystats" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "pystats" → (callCFuncHeap c_Python_pystats_c__PyStats_Attach_L796_fn [(CVal.ptr o_tstate_impl)] h).fields o_tstate_impl f' = h.fields o_tstate_impl f')))

theorem c_Python_pystats_c__PyStats_Attach_L796_thm : c_Python_pystats_c__PyStats_Attach_L796_spec := by unfold c_Python_pystats_c__PyStats_Attach_L796_spec c_Python_pystats_c__PyStats_Attach_L796_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:815-818` (`_PyStats_Detach`). -/
def c_Python_pystats_c__PyStats_Detach_L815_fn : CFunc :=
  { name := "_PyStats_Detach"
    pyFile := "Python/pystats.c"
    lineStart := 815
    lineEnd := 818
    params := ["tstate_impl"]
    body := (.assignField (.var "tstate_impl") "pystats" (.int 0)) }

def c_Python_pystats_c__PyStats_Detach_L815_spec : Prop :=
  ∀ (h : CHeap) (o_tstate_impl : Nat),
    (callCFuncHeap c_Python_pystats_c__PyStats_Detach_L815_fn [(CVal.ptr o_tstate_impl)] h).fields o_tstate_impl "pystats" = (CVal.int 0) ∧
    (∀ f' : String, f' ≠ "pystats" → (callCFuncHeap c_Python_pystats_c__PyStats_Detach_L815_fn [(CVal.ptr o_tstate_impl)] h).fields o_tstate_impl f' = h.fields o_tstate_impl f')

theorem c_Python_pystats_c__PyStats_Detach_L815_thm : c_Python_pystats_c__PyStats_Detach_L815_spec := by unfold c_Python_pystats_c__PyStats_Detach_L815_spec c_Python_pystats_c__PyStats_Detach_L815_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:120-125` (`get_mutations`). -/
def c_Python_optimizer_analysis_c_get_mutations_L120_fn : CFunc :=
  { name := "get_mutations"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 120
    lineEnd := 125
    params := ["dict"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "dict"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.assignLocal "d" (.var "dict")) (.seq (.assignLocal "tag" (.field (.var "d") "_ma_watcher_tag")) (.ret (.binop .band (.binop .shr (.var "tag") (.int 8)) (.binop .sub (.binop .shl (.int 1) (.int 4)) (.int 1))))))) }

def c_Python_optimizer_analysis_c_get_mutations_L120_spec : Prop :=
  ∀ (h : CHeap) (o_dict : Nat),
    callCFuncRet c_Python_optimizer_analysis_c_get_mutations_L120_fn [(CVal.ptr o_dict)] h = (evalBinOp .band (evalBinOp .shr ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_dict), (evalUnOp .addr CVal.null)] h).2.fields o_dict "_ma_watcher_tag") (CVal.int 8)) (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 4)) (CVal.int 1)))

theorem c_Python_optimizer_analysis_c_get_mutations_L120_thm : c_Python_optimizer_analysis_c_get_mutations_L120_spec := by unfold c_Python_optimizer_analysis_c_get_mutations_L120_spec c_Python_optimizer_analysis_c_get_mutations_L120_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:128-132` (`increment_mutations`). -/
def c_Python_optimizer_analysis_c_increment_mutations_L128_fn : CFunc :=
  { name := "increment_mutations"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 128
    lineEnd := 132
    params := ["dict"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "dict"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.assignLocal "d" (.var "dict")) (.assignField (.var "d") "_ma_watcher_tag" (.binop .add (.field (.var "d") "_ma_watcher_tag") (.binop .shl (.int 1) (.int 8)))))) }

def c_Python_optimizer_analysis_c_increment_mutations_L128_spec : Prop :=
  ∀ (h : CHeap) (o_dict : Nat),
    (callCFuncHeap c_Python_optimizer_analysis_c_increment_mutations_L128_fn [(CVal.ptr o_dict)] h).fields o_dict "_ma_watcher_tag" = (evalBinOp .add ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_dict), (evalUnOp .addr CVal.null)] h).2.fields o_dict "_ma_watcher_tag") (evalBinOp .shl (CVal.int 1) (CVal.int 8))) ∧
    (∀ f' : String, f' ≠ "_ma_watcher_tag" → (callCFuncHeap c_Python_optimizer_analysis_c_increment_mutations_L128_fn [(CVal.ptr o_dict)] h).fields o_dict f' = h.fields o_dict f')

theorem c_Python_optimizer_analysis_c_increment_mutations_L128_thm : c_Python_optimizer_analysis_c_increment_mutations_L128_spec := by unfold c_Python_optimizer_analysis_c_increment_mutations_L128_spec c_Python_optimizer_analysis_c_increment_mutations_L128_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:153-158` (`type_watcher_callback`). -/
def c_Python_optimizer_analysis_c_type_watcher_callback_L153_fn : CFunc :=
  { name := "type_watcher_callback"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 153
    lineEnd := 158
    params := ["type"]
    body := (.seq (.exprStmt (.call "_Py_Executors_InvalidateDependency" [(.call "_PyInterpreterState_GET" []), (.var "type"), (.int 1)])) (.seq (.exprStmt (.call "PyType_Unwatch" [(.int 0), (.var "type")])) (.ret (.int 0)))) }

def c_Python_optimizer_analysis_c_type_watcher_callback_L153_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Python_optimizer_analysis_c_type_watcher_callback_L153_fn [a_type] h = (CVal.int 0)

theorem c_Python_optimizer_analysis_c_type_watcher_callback_L153_thm : c_Python_optimizer_analysis_c_type_watcher_callback_L153_spec := by unfold c_Python_optimizer_analysis_c_type_watcher_callback_L153_spec c_Python_optimizer_analysis_c_type_watcher_callback_L153_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:161-169` (`_setup_optimizer_watchers`). -/
def c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_fn : CFunc :=
  { name := "_setup_optimizer_watchers"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 161
    lineEnd := 169
    params := ["_unused_arg"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignIndex (.field (.field (.var "interp") "dict_state") "watchers") (.int 1) (.var "globals_watcher_callback")) (.seq (.assignIndex (.field (.var "interp") "type_watchers") (.int 0) (.var "type_watcher_callback")) (.ret (.int 0))))) }

def c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_spec : Prop :=
  ∀ (h : CHeap) (a__unused_arg : CVal),
    callCFuncRet c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_fn [a__unused_arg] h = (CVal.int 0)

theorem c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_thm : c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_spec := by unfold c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_spec c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:172-179` (`watch_type`). -/
def c_Python_optimizer_analysis_c_watch_type_L172_fn : CFunc :=
  { name := "watch_type"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 172
    lineEnd := 179
    params := ["type", "filter"]
    body := (.seq (.ifElse (.binop .and (.call "_Py_IsImmortal" [(.var "type")]) (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 8)))) (.ret .void) .nop) (.seq (.exprStmt (.call "PyType_Watch" [(.int 0), (.var "type")])) (.exprStmt (.call "_Py_BloomFilter_Add" [(.var "filter"), (.var "type")])))) }

def c_Python_optimizer_analysis_c_watch_type_L172_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_filter : CVal),
    (((evalBinOp .and (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_type)] h).1 (evalBinOp .band ((defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_type)] h).2.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 8))))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_watch_type_L172_fn [(CVal.ptr o_type), a_filter] h = CVal.void)) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_type)] h).1 (evalBinOp .band ((defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_type)] h).2.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 8))))).truthy = false → ((callCFuncHeap c_Python_optimizer_analysis_c_watch_type_L172_fn [(CVal.ptr o_type), a_filter] h).fields = ((defaultCEnv "_Py_BloomFilter_Add" [a_filter, (CVal.ptr o_type)] (defaultCEnv "PyType_Watch" [(CVal.int 0), (CVal.ptr o_type)] (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_type)] h).2).2).2).fields ∧ (callCFuncHeap c_Python_optimizer_analysis_c_watch_type_L172_fn [(CVal.ptr o_type), a_filter] h).exc = ((defaultCEnv "_Py_BloomFilter_Add" [a_filter, (CVal.ptr o_type)] (defaultCEnv "PyType_Watch" [(CVal.int 0), (CVal.ptr o_type)] (defaultCEnv "_Py_IsImmortal" [(CVal.ptr o_type)] h).2).2).2).exc))

theorem c_Python_optimizer_analysis_c_watch_type_L172_thm : c_Python_optimizer_analysis_c_watch_type_L172_spec := by unfold c_Python_optimizer_analysis_c_watch_type_L172_spec c_Python_optimizer_analysis_c_watch_type_L172_fn; c_wp_ext

/-- Mirror of `Python/optimizer_analysis.c:212-219` (`incorrect_keys`). -/
def c_Python_optimizer_analysis_c_incorrect_keys_L212_fn : CFunc :=
  { name := "incorrect_keys"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 212
    lineEnd := 219
    params := ["obj", "version"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyDict_Type"))])) (.ret (.int 1)) .nop) (.seq (.assignLocal "dict" (.var "obj")) (.ret (.binop .ne (.field (.field (.var "dict") "ma_keys") "dk_version") (.var "version"))))) }

def c_Python_optimizer_analysis_c_incorrect_keys_L212_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (a_version : CVal),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_incorrect_keys_L212_fn [(CVal.ptr o_obj), a_version] h = (CVal.int 1))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).1)).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_incorrect_keys_L212_fn [(CVal.ptr o_obj), a_version] h = (evalBinOp .ne (fieldVal (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2 ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h).2.fields o_obj "ma_keys") "dk_version") a_version)))

theorem c_Python_optimizer_analysis_c_incorrect_keys_L212_thm : c_Python_optimizer_analysis_c_incorrect_keys_L212_spec := by unfold c_Python_optimizer_analysis_c_incorrect_keys_L212_spec c_Python_optimizer_analysis_c_incorrect_keys_L212_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:18-25` (`_PyStats_GetLocal`). -/
def c_Python_pystats_c__PyStats_GetLocal_L18_fn : CFunc :=
  { name := "_PyStats_GetLocal"
    pyFile := "Python/pystats.c"
    lineStart := 18
    lineEnd := 25
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.var "tstate") (.ret (.field (.var "tstate") "pystats")) .nop) (.ret (.int 0)))) }

def c_Python_pystats_c__PyStats_GetLocal_L18_spec : Prop :=
  ∀ (h : CHeap),
    (((defaultCEnv "_PyThreadState_GET" [] h).1).truthy = true → (callCFuncRet c_Python_pystats_c__PyStats_GetLocal_L18_fn [] h = (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "pystats"))) ∧
    (((defaultCEnv "_PyThreadState_GET" [] h).1).truthy = false → (callCFuncRet c_Python_pystats_c__PyStats_GetLocal_L18_fn [] h = (CVal.int 0)))

theorem c_Python_pystats_c__PyStats_GetLocal_L18_thm : c_Python_pystats_c__PyStats_GetLocal_L18_spec := by unfold c_Python_pystats_c__PyStats_GetLocal_L18_spec c_Python_pystats_c__PyStats_GetLocal_L18_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:635-653` (`stats_merge_all`). -/
def c_Python_pystats_c_stats_merge_all_L635_fn : CFunc :=
  { name := "stats_merge_all"
    pyFile := "Python/pystats.c"
    lineStart := 635
    lineEnd := 653
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret .void) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "tstate") "interp") "pystats_struct") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")]))))))) }

def c_Python_pystats_c_stats_merge_all_L635_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystats_c_stats_merge_all_L635_fn [] h = CVal.void)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "pystats_struct") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystats_c_stats_merge_all_L635_fn [] h = CVal.void)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp") "pystats_struct") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystats_c_stats_merge_all_L635_fn [] h).fields = ((defaultCEnv "_PyEval_StartTheWorld" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyEval_StopTheWorld" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_pystats_c_stats_merge_all_L635_fn [] h).exc = ((defaultCEnv "_PyEval_StartTheWorld" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyEval_StopTheWorld" [(fieldVal (defaultCEnv "_PyThreadState_GET" [] h).2 (defaultCEnv "_PyThreadState_GET" [] h).1 "interp")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc))

theorem c_Python_pystats_c_stats_merge_all_L635_thm : c_Python_pystats_c_stats_merge_all_L635_spec := by unfold c_Python_pystats_c_stats_merge_all_L635_spec c_Python_pystats_c_stats_merge_all_L635_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:656-660` (`_Py_StatsOn`). -/
def c_Python_pystats_c__Py_StatsOn_L656_fn : CFunc :=
  { name := "_Py_StatsOn"
    pyFile := "Python/pystats.c"
    lineStart := 656
    lineEnd := 660
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "stats_toggle_on_off" [(.var "tstate"), (.int 1)]))) }

def c_Python_pystats_c__Py_StatsOn_L656_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystats_c__Py_StatsOn_L656_fn [] h = (defaultCEnv "stats_toggle_on_off" [(defaultCEnv "_PyThreadState_GET" [] h).1, (CVal.int 1)] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_pystats_c__Py_StatsOn_L656_thm : c_Python_pystats_c__Py_StatsOn_L656_spec := by unfold c_Python_pystats_c__Py_StatsOn_L656_spec c_Python_pystats_c__Py_StatsOn_L656_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:663-667` (`_Py_StatsOff`). -/
def c_Python_pystats_c__Py_StatsOff_L663_fn : CFunc :=
  { name := "_Py_StatsOff"
    pyFile := "Python/pystats.c"
    lineStart := 663
    lineEnd := 667
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "stats_toggle_on_off" [(.var "tstate"), (.int 0)]))) }

def c_Python_pystats_c__Py_StatsOff_L663_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_pystats_c__Py_StatsOff_L663_fn [] h).fields = ((defaultCEnv "stats_toggle_on_off" [(defaultCEnv "_PyThreadState_GET" [] h).1, (CVal.int 0)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_pystats_c__Py_StatsOff_L663_fn [] h).exc = ((defaultCEnv "stats_toggle_on_off" [(defaultCEnv "_PyThreadState_GET" [] h).1, (CVal.int 0)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_pystats_c__Py_StatsOff_L663_thm : c_Python_pystats_c__Py_StatsOff_L663_spec := by unfold c_Python_pystats_c__Py_StatsOff_L663_spec c_Python_pystats_c__Py_StatsOff_L663_fn; c_wp_ext

/-- Mirror of `Python/pystats.c:670-673` (`_Py_StatsClear`). -/
def c_Python_pystats_c__Py_StatsClear_L670_fn : CFunc :=
  { name := "_Py_StatsClear"
    pyFile := "Python/pystats.c"
    lineStart := 670
    lineEnd := 673
    params := []
    body := (.exprStmt (.call "stats_zero_all" [])) }

def c_Python_pystats_c__Py_StatsClear_L670_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_pystats_c__Py_StatsClear_L670_fn [] h).fields = ((defaultCEnv "stats_zero_all" [] h).2).fields ∧
    (callCFuncHeap c_Python_pystats_c__Py_StatsClear_L670_fn [] h).exc = ((defaultCEnv "stats_zero_all" [] h).2).exc

theorem c_Python_pystats_c__Py_StatsClear_L670_thm : c_Python_pystats_c__Py_StatsClear_L670_spec := by unfold c_Python_pystats_c__Py_StatsClear_L670_spec c_Python_pystats_c__Py_StatsClear_L670_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-jit-c-got-symbol-address-L292"
    pyFile := "Python/jit.c"
    pyFns := ["got_symbol_address"]
    statement := "got_symbol_address satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/jit.c:292-295"
    status := .proven
    prop := ``c_Python_jit_c_got_symbol_address_L292_spec
    thm := some ``c_Python_jit_c_got_symbol_address_L292_thm },
  { id := "c-wp-Python-jit-c-patch-32-L304"
    pyFile := "Python/jit.c"
    pyFns := ["patch_32"]
    statement := "patch_32 satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:304-310"
    status := .proven
    prop := ``c_Python_jit_c_patch_32_L304_spec
    thm := some ``c_Python_jit_c_patch_32_L304_thm },
  { id := "c-wp-Python-jit-c-patch-32r-L314"
    pyFile := "Python/jit.c"
    pyFns := ["patch_32r"]
    statement := "patch_32r satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:314-322"
    status := .proven
    prop := ``c_Python_jit_c_patch_32r_L314_spec
    thm := some ``c_Python_jit_c_patch_32r_L314_thm },
  { id := "c-wp-Python-jit-c-patch-64-L326"
    pyFile := "Python/jit.c"
    pyFns := ["patch_64"]
    statement := "patch_64 satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:326-329"
    status := .proven
    prop := ``c_Python_jit_c_patch_64_L326_spec
    thm := some ``c_Python_jit_c_patch_64_L326_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-12-L334"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_12"]
    statement := "patch_aarch64_12 satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/jit.c:334-349"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_12_L334_spec
    thm := some ``c_Python_jit_c_patch_aarch64_12_L334_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-12x-L354"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_12x"]
    statement := "patch_aarch64_12x satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:354-357"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_12x_L354_spec
    thm := some ``c_Python_jit_c_patch_aarch64_12x_L354_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-16a-L361"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_16a"]
    statement := "patch_aarch64_16a satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:361-368"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_16a_L361_spec
    thm := some ``c_Python_jit_c_patch_aarch64_16a_L361_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-16b-L372"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_16b"]
    statement := "patch_aarch64_16b satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:372-379"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_16b_L372_spec
    thm := some ``c_Python_jit_c_patch_aarch64_16b_L372_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-16c-L383"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_16c"]
    statement := "patch_aarch64_16c satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:383-390"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_16c_L383_spec
    thm := some ``c_Python_jit_c_patch_aarch64_16c_L383_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-16d-L394"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_16d"]
    statement := "patch_aarch64_16d satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:394-401"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_16d_L394_spec
    thm := some ``c_Python_jit_c_patch_aarch64_16d_L394_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-21r-L406"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_21r"]
    statement := "patch_aarch64_21r satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:406-417"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_21r_L406_spec
    thm := some ``c_Python_jit_c_patch_aarch64_21r_L406_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-21rx-L422"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_21rx"]
    statement := "patch_aarch64_21rx satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:422-425"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_21rx_L422_spec
    thm := some ``c_Python_jit_c_patch_aarch64_21rx_L422_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-19r-L429"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_19r"]
    statement := "patch_aarch64_19r satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:429-440"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_19r_L429_spec
    thm := some ``c_Python_jit_c_patch_aarch64_19r_L429_thm },
  { id := "c-wp-Python-jit-c-patch-aarch64-26r-L444"
    pyFile := "Python/jit.c"
    pyFns := ["patch_aarch64_26r"]
    statement := "patch_aarch64_26r satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:444-455"
    status := .proven
    prop := ``c_Python_jit_c_patch_aarch64_26r_L444_spec
    thm := some ``c_Python_jit_c_patch_aarch64_26r_L444_thm },
  { id := "c-wp-Python-jit-c-patch-got-symbol-L562"
    pyFile := "Python/jit.c"
    pyFns := ["patch_got_symbol"]
    statement := "patch_got_symbol satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/jit.c:562-567"
    status := .proven
    prop := ``c_Python_jit_c_patch_got_symbol_L562_spec
    thm := some ``c_Python_jit_c_patch_got_symbol_L562_thm },
  { id := "c-wp-Python-jit-c-PyJIT-Free-L730"
    pyFile := "Python/jit.c"
    pyFns := ["_PyJIT_Free"]
    statement := "_PyJIT_Free satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/jit.c:730-744"
    status := .proven
    prop := ``c_Python_jit_c__PyJIT_Free_L730_spec
    thm := some ``c_Python_jit_c__PyJIT_Free_L730_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-SafeAddr2Line-L1039"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_SafeAddr2Line"]
    statement := "_PyCode_SafeAddr2Line satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/codeobject.c:1039-1053"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_spec
    thm := some ``c_Objects_codeobject_c__PyCode_SafeAddr2Line_L1039_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-InitAddressRange-L1067"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_InitAddressRange"]
    statement := "_PyCode_InitAddressRange satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1067-1074"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_spec
    thm := some ``c_Objects_codeobject_c__PyCode_InitAddressRange_L1067_thm },
  { id := "c-wp-Objects-codeobject-c-new-linesiterator-L1393"
    pyFile := "Objects/codeobject.c"
    pyFns := ["new_linesiterator"]
    statement := "new_linesiterator satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1393-1402"
    status := .proven
    prop := ``c_Objects_codeobject_c_new_linesiterator_L1393_spec
    thm := some ``c_Objects_codeobject_c_new_linesiterator_L1393_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetVarnames-L1686"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_GetVarnames"]
    statement := "_PyCode_GetVarnames satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1686-1692"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_GetVarnames_L1686_spec
    thm := some ``c_Objects_codeobject_c__PyCode_GetVarnames_L1686_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetCellvars-L1701"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_GetCellvars"]
    statement := "_PyCode_GetCellvars satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1701-1707"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_GetCellvars_L1701_spec
    thm := some ``c_Objects_codeobject_c__PyCode_GetCellvars_L1701_thm },
  { id := "c-wp-Objects-codeobject-c-PyCode-GetFreevars-L1716"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyCode_GetFreevars"]
    statement := "_PyCode_GetFreevars satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1716-1722"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyCode_GetFreevars_L1716_spec
    thm := some ``c_Objects_codeobject_c__PyCode_GetFreevars_L1716_thm },
  { id := "c-wp-Python-pystats-c-PyStats-Attach-L796"
    pyFile := "Python/pystats.c"
    pyFns := ["_PyStats_Attach"]
    statement := "_PyStats_Attach satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystats.c:796-812"
    status := .proven
    prop := ``c_Python_pystats_c__PyStats_Attach_L796_spec
    thm := some ``c_Python_pystats_c__PyStats_Attach_L796_thm },
  { id := "c-wp-Python-pystats-c-PyStats-Detach-L815"
    pyFile := "Python/pystats.c"
    pyFns := ["_PyStats_Detach"]
    statement := "_PyStats_Detach satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystats.c:815-818"
    status := .proven
    prop := ``c_Python_pystats_c__PyStats_Detach_L815_spec
    thm := some ``c_Python_pystats_c__PyStats_Detach_L815_thm },
  { id := "c-wp-Python-optimizer-analysis-c-get-mutations-L120"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["get_mutations"]
    statement := "get_mutations satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:120-125"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_get_mutations_L120_spec
    thm := some ``c_Python_optimizer_analysis_c_get_mutations_L120_thm },
  { id := "c-wp-Python-optimizer-analysis-c-increment-mutations-L128"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["increment_mutations"]
    statement := "increment_mutations satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer_analysis.c:128-132"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_increment_mutations_L128_spec
    thm := some ``c_Python_optimizer_analysis_c_increment_mutations_L128_thm },
  { id := "c-wp-Python-optimizer-analysis-c-type-watcher-callback-L153"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["type_watcher_callback"]
    statement := "type_watcher_callback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:153-158"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_type_watcher_callback_L153_spec
    thm := some ``c_Python_optimizer_analysis_c_type_watcher_callback_L153_thm },
  { id := "c-wp-Python-optimizer-analysis-c-setup-optimizer-watchers-L161"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["_setup_optimizer_watchers"]
    statement := "_setup_optimizer_watchers satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/optimizer_analysis.c:161-169"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_spec
    thm := some ``c_Python_optimizer_analysis_c__setup_optimizer_watchers_L161_thm },
  { id := "c-wp-Python-optimizer-analysis-c-watch-type-L172"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["watch_type"]
    statement := "watch_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_analysis.c:172-179"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_watch_type_L172_spec
    thm := some ``c_Python_optimizer_analysis_c_watch_type_L172_thm },
  { id := "c-wp-Python-optimizer-analysis-c-incorrect-keys-L212"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["incorrect_keys"]
    statement := "incorrect_keys satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_analysis.c:212-219"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_incorrect_keys_L212_spec
    thm := some ``c_Python_optimizer_analysis_c_incorrect_keys_L212_thm },
  { id := "c-wp-Python-pystats-c-PyStats-GetLocal-L18"
    pyFile := "Python/pystats.c"
    pyFns := ["_PyStats_GetLocal"]
    statement := "_PyStats_GetLocal satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystats.c:18-25"
    status := .proven
    prop := ``c_Python_pystats_c__PyStats_GetLocal_L18_spec
    thm := some ``c_Python_pystats_c__PyStats_GetLocal_L18_thm },
  { id := "c-wp-Python-pystats-c-stats-merge-all-L635"
    pyFile := "Python/pystats.c"
    pyFns := ["stats_merge_all"]
    statement := "stats_merge_all satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystats.c:635-653"
    status := .proven
    prop := ``c_Python_pystats_c_stats_merge_all_L635_spec
    thm := some ``c_Python_pystats_c_stats_merge_all_L635_thm },
  { id := "c-wp-Python-pystats-c-Py-StatsOn-L656"
    pyFile := "Python/pystats.c"
    pyFns := ["_Py_StatsOn"]
    statement := "_Py_StatsOn satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystats.c:656-660"
    status := .proven
    prop := ``c_Python_pystats_c__Py_StatsOn_L656_spec
    thm := some ``c_Python_pystats_c__Py_StatsOn_L656_thm },
  { id := "c-wp-Python-pystats-c-Py-StatsOff-L663"
    pyFile := "Python/pystats.c"
    pyFns := ["_Py_StatsOff"]
    statement := "_Py_StatsOff satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystats.c:663-667"
    status := .proven
    prop := ``c_Python_pystats_c__Py_StatsOff_L663_spec
    thm := some ``c_Python_pystats_c__Py_StatsOff_L663_thm },
  { id := "c-wp-Python-pystats-c-Py-StatsClear-L670"
    pyFile := "Python/pystats.c"
    pyFns := ["_Py_StatsClear"]
    statement := "_Py_StatsClear satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystats.c:670-673"
    status := .proven
    prop := ``c_Python_pystats_c__Py_StatsClear_L670_spec
    thm := some ``c_Python_pystats_c__Py_StatsClear_L670_thm }
]

end PyLean.CWP.CWave19e
