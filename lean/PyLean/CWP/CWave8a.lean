import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_ctypes/cfield.c:26-32` (`pymem_destructor`). -/
def c_Modules__ctypes_cfield_c_pymem_destructor_L26_fn : CFunc :=
  { name := "pymem_destructor"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 26
    lineEnd := 32
    params := ["ptr"]
    body := (.seq (.callAssign "p" "PyCapsule_GetPointer" [(.var "ptr"), (.str "_ctypes/cfield.c pymem")]) (.ifElse (.var "p") (.exprStmt (.call "PyMem_Free" [(.var "p")])) .nop)) }

def c_Modules__ctypes_cfield_c_pymem_destructor_L26_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal),
    (((defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).1).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_pymem_destructor_L26_fn [a_ptr] h).fields = ((defaultCEnv "PyMem_Free" [(defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).1] (defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).2).2).fields ∧ (callCFuncHeap c_Modules__ctypes_cfield_c_pymem_destructor_L26_fn [a_ptr] h).exc = ((defaultCEnv "PyMem_Free" [(defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).1] (defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).2).2).exc)) ∧
    (((defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).1).truthy = false → ((callCFuncHeap c_Modules__ctypes_cfield_c_pymem_destructor_L26_fn [a_ptr] h).fields = ((defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).2).fields ∧ (callCFuncHeap c_Modules__ctypes_cfield_c_pymem_destructor_L26_fn [a_ptr] h).exc = ((defaultCEnv "PyCapsule_GetPointer" [a_ptr, (.str "_ctypes/cfield.c pymem")] h).2).exc))

theorem c_Modules__ctypes_cfield_c_pymem_destructor_L26_thm : c_Modules__ctypes_cfield_c_pymem_destructor_L26_spec := by unfold c_Modules__ctypes_cfield_c_pymem_destructor_L26_spec c_Modules__ctypes_cfield_c_pymem_destructor_L26_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:237-244` (`_pack_legacy_size`). -/
def c_Modules__ctypes_cfield_c__pack_legacy_size_L237_fn : CFunc :=
  { name := "_pack_legacy_size"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 237
    lineEnd := 244
    params := ["field"]
    body := (.seq (.ifElse (.field (.var "field") "bitfield_size") (.seq (.assignLocal "bit_offset" (.field (.var "field") "bit_offset")) (.ret (.binop .bor (.binop .shl (.field (.var "field") "bitfield_size") (.int 16)) (.var "bit_offset")))) .nop) (.ret (.field (.var "field") "byte_size"))) }

def c_Modules__ctypes_cfield_c__pack_legacy_size_L237_spec : Prop :=
  ∀ (h : CHeap) (o_field : Nat),
    (((h.fields o_field "bitfield_size")).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c__pack_legacy_size_L237_fn [(.ptr o_field)] h = (evalBinOp .bor (evalBinOp .shl (h.fields o_field "bitfield_size") (.int 16)) (h.fields o_field "bit_offset")))) ∧
    (((h.fields o_field "bitfield_size")).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c__pack_legacy_size_L237_fn [(.ptr o_field)] h = (h.fields o_field "byte_size")))

theorem c_Modules__ctypes_cfield_c__pack_legacy_size_L237_thm : c_Modules__ctypes_cfield_c__pack_legacy_size_L237_spec := by unfold c_Modules__ctypes_cfield_c__pack_legacy_size_L237_spec c_Modules__ctypes_cfield_c__pack_legacy_size_L237_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:270-277` (`PyCField_set`). -/
def c_Modules__ctypes_cfield_c_PyCField_set_L270_fn : CFunc :=
  { name := "PyCField_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 270
    lineEnd := 277
    params := ["op", "inst", "value"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "inst")])) (.seq (.callAssign "res" "PyCField_set_lock_held" [(.var "op"), (.var "inst"), (.var "value")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "res"))))) }

def c_Modules__ctypes_cfield_c_PyCField_set_L270_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_inst : CVal) (a_value : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_PyCField_set_L270_fn [a_op, a_inst, a_value] h = (defaultCEnv "PyCField_set_lock_held" [a_op, a_inst, a_value] h).1

theorem c_Modules__ctypes_cfield_c_PyCField_set_L270_thm : c_Modules__ctypes_cfield_c_PyCField_set_L270_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_set_L270_spec c_Modules__ctypes_cfield_c_PyCField_set_L270_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:304-308` (`PyCField_get_legacy_size`). -/
def c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_fn : CFunc :=
  { name := "PyCField_get_legacy_size"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 304
    lineEnd := 308
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "field" (.var "self")) (.ret (.call "PyLong_FromSsize_t" [(.call "_pack_legacy_size" [(.var "field")])]))) }

def c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_fn [a_self, a__unused_closure] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "_pack_legacy_size" [a_self] h).1] (defaultCEnv "_pack_legacy_size" [a_self] h).2).1

theorem c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_thm : c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_spec c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:343-346` (`PyCField_is_bitfield`). -/
def c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_fn : CFunc :=
  { name := "PyCField_is_bitfield"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 343
    lineEnd := 346
    params := ["self", "_unused_closure"]
    body := (.ret (.call "PyBool_FromLong" [(.field (.var "self") "bitfield_size")])) }

def c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "bitfield_size")] h).1

theorem c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_thm : c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_spec c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:349-352` (`PyCField_is_anonymous`). -/
def c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_fn : CFunc :=
  { name := "PyCField_is_anonymous"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 349
    lineEnd := 352
    params := ["self", "_unused_closure"]
    body := (.ret (.call "PyBool_FromLong" [(.field (.var "self") "anonymous")])) }

def c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_fn [(.ptr o_self), a__unused_closure] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "anonymous")] h).1

theorem c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_thm : c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_spec c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:686-690` (`v_get`). -/
def c_Modules__ctypes_cfield_c_v_get_L686_fn : CFunc :=
  { name := "v_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 686
    lineEnd := 690
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_short" [])))])) (.ret (.call "PyBool_FromLong" [(.unop .deref (.var "ptr"))]))) }

def c_Modules__ctypes_cfield_c_v_get_L686_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_v_get_L686_fn [a_ptr, a_size] h = (defaultCEnv "PyBool_FromLong" [(evalUnOp .deref a_ptr)] h).1

theorem c_Modules__ctypes_cfield_c_v_get_L686_thm : c_Modules__ctypes_cfield_c_v_get_L686_spec := by unfold c_Modules__ctypes_cfield_c_v_get_L686_spec c_Modules__ctypes_cfield_c_v_get_L686_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:710-714` (`bool_get`). -/
def c_Modules__ctypes_cfield_c_bool_get_L710_fn : CFunc :=
  { name := "bool_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 710
    lineEnd := 714
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_bool" [])))])) (.ret (.call "PyBool_FromLong" [(.unop .deref (.var "ptr"))]))) }

def c_Modules__ctypes_cfield_c_bool_get_L710_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_bool_get_L710_fn [a_ptr, a_size] h = (defaultCEnv "PyBool_FromLong" [(evalUnOp .deref a_ptr)] h).1

theorem c_Modules__ctypes_cfield_c_bool_get_L710_thm : c_Modules__ctypes_cfield_c_bool_get_L710_spec := by unfold c_Modules__ctypes_cfield_c_bool_get_L710_spec c_Modules__ctypes_cfield_c_bool_get_L710_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:731-737` (`g_get`). -/
def c_Modules__ctypes_cfield_c_g_get_L731_fn : CFunc :=
  { name := "g_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 731
    lineEnd := 737
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_long_double" [])))])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "val")), (.var "ptr"), (.opaque "sizeof_long_double" [])])) (.ret (.call "PyFloat_FromDouble" [(.var "val")])))) }

def c_Modules__ctypes_cfield_c_g_get_L731_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_g_get_L731_fn [a_ptr, a_size] h = (defaultCEnv "PyFloat_FromDouble" [.null] (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_long_double" [])] h).2).1

theorem c_Modules__ctypes_cfield_c_g_get_L731_thm : c_Modules__ctypes_cfield_c_g_get_L731_spec := by unfold c_Modules__ctypes_cfield_c_g_get_L731_spec c_Modules__ctypes_cfield_c_g_get_L731_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:754-760` (`d_get`). -/
def c_Modules__ctypes_cfield_c_d_get_L754_fn : CFunc :=
  { name := "d_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 754
    lineEnd := 760
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_double" [])))])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "val")), (.var "ptr"), (.opaque "sizeof_" [])])) (.ret (.call "PyFloat_FromDouble" [(.var "val")])))) }

def c_Modules__ctypes_cfield_c_d_get_L754_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_d_get_L754_fn [a_ptr, a_size] h = (defaultCEnv "PyFloat_FromDouble" [.null] (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2).1

theorem c_Modules__ctypes_cfield_c_d_get_L754_thm : c_Modules__ctypes_cfield_c_d_get_L754_spec := by unfold c_Modules__ctypes_cfield_c_d_get_L754_spec c_Modules__ctypes_cfield_c_d_get_L754_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:786-793` (`Zd_get`). -/
def c_Modules__ctypes_cfield_c_Zd_get_L786_fn : CFunc :=
  { name := "Zd_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 786
    lineEnd := 793
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_double" []))))])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "x")), (.var "ptr"), (.opaque "sizeof_" [])])) (.ret (.call "PyComplex_FromDoubles" [(.index (.var "x") (.int 0)), (.index (.var "x") (.int 1))])))) }

def c_Modules__ctypes_cfield_c_Zd_get_L786_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_Zd_get_L786_fn [a_ptr, a_size] h = (defaultCEnv "PyComplex_FromDoubles" [(match .null, (.int 0) with | CVal.ptr o, CVal.int i => (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv]), (match .null, (.int 1) with | CVal.ptr o, CVal.int i => (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv])] (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2).1

theorem c_Modules__ctypes_cfield_c_Zd_get_L786_thm : c_Modules__ctypes_cfield_c_Zd_get_L786_spec := by unfold c_Modules__ctypes_cfield_c_Zd_get_L786_spec c_Modules__ctypes_cfield_c_Zd_get_L786_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:821-831` (`Zd_get_sw`). -/
def c_Modules__ctypes_cfield_c_Zd_get_sw_L821_fn : CFunc :=
  { name := "Zd_get_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 821
    lineEnd := 831
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_double" []))))])) (.ret (.call "PyComplex_FromDoubles" [(.call "PyFloat_Unpack8" [(.var "ptr"), (.int 0)]), (.call "PyFloat_Unpack8" [(.binop .add (.var "ptr") (.opaque "sizeof_double" [])), (.int 0)])]))) }

def c_Modules__ctypes_cfield_c_Zd_get_sw_L821_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_Zd_get_sw_L821_fn [a_ptr, a_size] h = (defaultCEnv "PyComplex_FromDoubles" [(defaultCEnv "PyFloat_Unpack8" [a_ptr, (.int 0)] h).1, (defaultCEnv "PyFloat_Unpack8" [(evalBinOp .add a_ptr (.opaque "sizeof_double" [])), (.int 0)] (defaultCEnv "PyFloat_Unpack8" [a_ptr, (.int 0)] h).2).1] (defaultCEnv "PyFloat_Unpack8" [(evalBinOp .add a_ptr (.opaque "sizeof_double" [])), (.int 0)] (defaultCEnv "PyFloat_Unpack8" [a_ptr, (.int 0)] h).2).2).1

theorem c_Modules__ctypes_cfield_c_Zd_get_sw_L821_thm : c_Modules__ctypes_cfield_c_Zd_get_sw_L821_spec := by unfold c_Modules__ctypes_cfield_c_Zd_get_sw_L821_spec c_Modules__ctypes_cfield_c_Zd_get_sw_L821_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:849-856` (`Zf_get`). -/
def c_Modules__ctypes_cfield_c_Zf_get_L849_fn : CFunc :=
  { name := "Zf_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 849
    lineEnd := 856
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_float" []))))])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "x")), (.var "ptr"), (.opaque "sizeof_" [])])) (.ret (.call "PyComplex_FromDoubles" [(.index (.var "x") (.int 0)), (.index (.var "x") (.int 1))])))) }

def c_Modules__ctypes_cfield_c_Zf_get_L849_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_Zf_get_L849_fn [a_ptr, a_size] h = (defaultCEnv "PyComplex_FromDoubles" [(match .null, (.int 0) with | CVal.ptr o, CVal.int i => (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv]), (match .null, (.int 1) with | CVal.ptr o, CVal.int i => (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv])] (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2).1

theorem c_Modules__ctypes_cfield_c_Zf_get_L849_thm : c_Modules__ctypes_cfield_c_Zf_get_L849_spec := by unfold c_Modules__ctypes_cfield_c_Zf_get_L849_spec c_Modules__ctypes_cfield_c_Zf_get_L849_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:884-894` (`Zf_get_sw`). -/
def c_Modules__ctypes_cfield_c_Zf_get_sw_L884_fn : CFunc :=
  { name := "Zf_get_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 884
    lineEnd := 894
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_float" []))))])) (.ret (.call "PyComplex_FromDoubles" [(.call "PyFloat_Unpack4" [(.var "ptr"), (.int 0)]), (.call "PyFloat_Unpack4" [(.binop .add (.var "ptr") (.opaque "sizeof_float" [])), (.int 0)])]))) }

def c_Modules__ctypes_cfield_c_Zf_get_sw_L884_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_Zf_get_sw_L884_fn [a_ptr, a_size] h = (defaultCEnv "PyComplex_FromDoubles" [(defaultCEnv "PyFloat_Unpack4" [a_ptr, (.int 0)] h).1, (defaultCEnv "PyFloat_Unpack4" [(evalBinOp .add a_ptr (.opaque "sizeof_float" [])), (.int 0)] (defaultCEnv "PyFloat_Unpack4" [a_ptr, (.int 0)] h).2).1] (defaultCEnv "PyFloat_Unpack4" [(evalBinOp .add a_ptr (.opaque "sizeof_float" [])), (.int 0)] (defaultCEnv "PyFloat_Unpack4" [a_ptr, (.int 0)] h).2).2).1

theorem c_Modules__ctypes_cfield_c_Zf_get_sw_L884_thm : c_Modules__ctypes_cfield_c_Zf_get_sw_L884_spec := by unfold c_Modules__ctypes_cfield_c_Zf_get_sw_L884_spec c_Modules__ctypes_cfield_c_Zf_get_sw_L884_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:912-919` (`Zg_get`). -/
def c_Modules__ctypes_cfield_c_Zg_get_L912_fn : CFunc :=
  { name := "Zg_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 912
    lineEnd := 919
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_long_double" []))))])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "x")), (.var "ptr"), (.opaque "sizeof_" [])])) (.ret (.call "PyComplex_FromDoubles" [(.index (.var "x") (.int 0)), (.index (.var "x") (.int 1))])))) }

def c_Modules__ctypes_cfield_c_Zg_get_L912_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_Zg_get_L912_fn [a_ptr, a_size] h = (defaultCEnv "PyComplex_FromDoubles" [(match .null, (.int 0) with | CVal.ptr o, CVal.int i => (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv]), (match .null, (.int 1) with | CVal.ptr o, CVal.int i => (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2.arr o i | bv, iv => CVal.opaque "index" [bv, iv])] (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2).1

theorem c_Modules__ctypes_cfield_c_Zg_get_L912_thm : c_Modules__ctypes_cfield_c_Zg_get_L912_spec := by unfold c_Modules__ctypes_cfield_c_Zg_get_L912_spec c_Modules__ctypes_cfield_c_Zg_get_L912_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:944-952` (`d_get_sw`). -/
def c_Modules__ctypes_cfield_c_d_get_sw_L944_fn : CFunc :=
  { name := "d_get_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 944
    lineEnd := 952
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_double" [])))])) (.ret (.call "PyFloat_FromDouble" [(.call "PyFloat_Unpack8" [(.var "ptr"), (.int 0)])]))) }

def c_Modules__ctypes_cfield_c_d_get_sw_L944_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_d_get_sw_L944_fn [a_ptr, a_size] h = (defaultCEnv "PyFloat_FromDouble" [(defaultCEnv "PyFloat_Unpack8" [a_ptr, (.int 0)] h).1] (defaultCEnv "PyFloat_Unpack8" [a_ptr, (.int 0)] h).2).1

theorem c_Modules__ctypes_cfield_c_d_get_sw_L944_thm : c_Modules__ctypes_cfield_c_d_get_sw_L944_spec := by unfold c_Modules__ctypes_cfield_c_d_get_sw_L944_spec c_Modules__ctypes_cfield_c_d_get_sw_L944_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:969-975` (`f_get`). -/
def c_Modules__ctypes_cfield_c_f_get_L969_fn : CFunc :=
  { name := "f_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 969
    lineEnd := 975
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_float" [])))])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "val")), (.var "ptr"), (.opaque "sizeof_" [])])) (.ret (.call "PyFloat_FromDouble" [(.var "val")])))) }

def c_Modules__ctypes_cfield_c_f_get_L969_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_f_get_L969_fn [a_ptr, a_size] h = (defaultCEnv "PyFloat_FromDouble" [.null] (defaultCEnv "memcpy" [(evalUnOp .addr .null), a_ptr, (.opaque "sizeof_" [])] h).2).1

theorem c_Modules__ctypes_cfield_c_f_get_L969_thm : c_Modules__ctypes_cfield_c_f_get_L969_spec := by unfold c_Modules__ctypes_cfield_c_f_get_L969_spec c_Modules__ctypes_cfield_c_f_get_L969_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:997-1005` (`f_get_sw`). -/
def c_Modules__ctypes_cfield_c_f_get_sw_L997_fn : CFunc :=
  { name := "f_get_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 997
    lineEnd := 1005
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_float" [])))])) (.ret (.call "PyFloat_FromDouble" [(.call "PyFloat_Unpack4" [(.var "ptr"), (.int 0)])]))) }

def c_Modules__ctypes_cfield_c_f_get_sw_L997_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_f_get_sw_L997_fn [a_ptr, a_size] h = (defaultCEnv "PyFloat_FromDouble" [(defaultCEnv "PyFloat_Unpack4" [a_ptr, (.int 0)] h).1] (defaultCEnv "PyFloat_Unpack4" [a_ptr, (.int 0)] h).2).1

theorem c_Modules__ctypes_cfield_c_f_get_sw_L997_thm : c_Modules__ctypes_cfield_c_f_get_sw_L997_spec := by unfold c_Modules__ctypes_cfield_c_f_get_sw_L997_spec c_Modules__ctypes_cfield_c_f_get_sw_L997_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1034-1040` (`O_set`). -/
def c_Modules__ctypes_cfield_c_O_set_L1034_fn : CFunc :=
  { name := "O_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1034
    lineEnd := 1040
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_PyObject__" [])))])) (.seq (.exprStmt (.var "value")) (.ret (.call "__cwp_Py_NewRef" [(.var "value")])))) }

def c_Modules__ctypes_cfield_c_O_set_L1034_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_O_set_L1034_fn [a_ptr, (.ptr o_value), a_size] h = (.ptr o_value)

theorem c_Modules__ctypes_cfield_c_O_set_L1034_thm : c_Modules__ctypes_cfield_c_O_set_L1034_spec := by unfold c_Modules__ctypes_cfield_c_O_set_L1034_spec c_Modules__ctypes_cfield_c_O_set_L1034_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1092-1096` (`c_get`). -/
def c_Modules__ctypes_cfield_c_c_get_L1092_fn : CFunc :=
  { name := "c_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1092
    lineEnd := 1096
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_char" [])))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "ptr"), (.int 1)]))) }

def c_Modules__ctypes_cfield_c_c_get_L1092_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_c_get_L1092_fn [a_ptr, a_size] h = (defaultCEnv "PyBytes_FromStringAndSize" [a_ptr, (.int 1)] h).1

theorem c_Modules__ctypes_cfield_c_c_get_L1092_thm : c_Modules__ctypes_cfield_c_c_get_L1092_spec := by unfold c_Modules__ctypes_cfield_c_c_get_L1092_spec c_Modules__ctypes_cfield_c_c_get_L1092_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1134-1138` (`u_get`). -/
def c_Modules__ctypes_cfield_c_u_get_L1134_fn : CFunc :=
  { name := "u_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1134
    lineEnd := 1138
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_wchar_t" [])))])) (.ret (.call "PyUnicode_FromWideChar" [(.var "ptr"), (.int 1)]))) }

def c_Modules__ctypes_cfield_c_u_get_L1134_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    callCFuncRet c_Modules__ctypes_cfield_c_u_get_L1134_fn [a_ptr, a_size] h = (defaultCEnv "PyUnicode_FromWideChar" [a_ptr, (.int 1)] h).1

theorem c_Modules__ctypes_cfield_c_u_get_L1134_thm : c_Modules__ctypes_cfield_c_u_get_L1134_spec := by unfold c_Modules__ctypes_cfield_c_u_get_L1134_spec c_Modules__ctypes_cfield_c_u_get_L1134_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1275-1284` (`z_get`). -/
def c_Modules__ctypes_cfield_c_z_get_L1275_fn : CFunc :=
  { name := "z_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1275
    lineEnd := 1284
    params := ["ptr", "size"]
    body := (.ifElse (.unop .deref (.var "ptr")) (.ret (.call "PyBytes_FromStringAndSize" [(.unop .deref (.var "ptr")), (.call "strlen" [(.unop .deref (.var "ptr"))])])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__ctypes_cfield_c_z_get_L1275_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalUnOp .deref a_ptr)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_z_get_L1275_fn [a_ptr, a_size] h = (defaultCEnv "PyBytes_FromStringAndSize" [(evalUnOp .deref a_ptr), (defaultCEnv "strlen" [(evalUnOp .deref a_ptr)] h).1] (defaultCEnv "strlen" [(evalUnOp .deref a_ptr)] h).2).1)) ∧
    (((evalUnOp .deref a_ptr)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_z_get_L1275_fn [a_ptr, a_size] h = (.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_z_get_L1275_thm : c_Modules__ctypes_cfield_c_z_get_L1275_spec := by unfold c_Modules__ctypes_cfield_c_z_get_L1275_spec c_Modules__ctypes_cfield_c_z_get_L1275_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1328-1337` (`Z_get`). -/
def c_Modules__ctypes_cfield_c_Z_get_L1328_fn : CFunc :=
  { name := "Z_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1328
    lineEnd := 1337
    params := ["ptr", "size"]
    body := (.seq (.assignLocal "p" (.unop .deref (.var "ptr"))) (.ifElse (.var "p") (.ret (.call "PyUnicode_FromWideChar" [(.var "p"), (.unop .neg (.int 1))])) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__ctypes_cfield_c_Z_get_L1328_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalUnOp .deref a_ptr)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Z_get_L1328_fn [a_ptr, a_size] h = (defaultCEnv "PyUnicode_FromWideChar" [(evalUnOp .deref a_ptr), (evalUnOp .neg (.int 1))] h).1)) ∧
    (((evalUnOp .deref a_ptr)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Z_get_L1328_fn [a_ptr, a_size] h = (.opaque "Py_None" [])))

theorem c_Modules__ctypes_cfield_c_Z_get_L1328_thm : c_Modules__ctypes_cfield_c_Z_get_L1328_spec := by unfold c_Modules__ctypes_cfield_c_Z_get_L1328_spec c_Modules__ctypes_cfield_c_Z_get_L1328_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1436-1443` (`P_get`). -/
def c_Modules__ctypes_cfield_c_P_get_L1436_fn : CFunc :=
  { name := "P_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1436
    lineEnd := 1443
    params := ["ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_void__" [])))])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "ptr")) (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "PyLong_FromVoidPtr" [(.unop .deref (.var "ptr"))])))) }

def c_Modules__ctypes_cfield_c_P_get_L1436_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_ptr) (.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_P_get_L1436_fn [a_ptr, a_size] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_ptr) (.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_P_get_L1436_fn [a_ptr, a_size] h = (defaultCEnv "PyLong_FromVoidPtr" [(evalUnOp .deref a_ptr)] h).1))

theorem c_Modules__ctypes_cfield_c_P_get_L1436_thm : c_Modules__ctypes_cfield_c_P_get_L1436_spec := by unfold c_Modules__ctypes_cfield_c_P_get_L1436_spec c_Modules__ctypes_cfield_c_P_get_L1436_fn; c_wp

/-- Mirror of `Modules/_ctypes/cfield.c:1761-1763` (`_ctypes_get_simple_type_chars`). -/
def c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_fn : CFunc :=
  { name := "_ctypes_get_simple_type_chars"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1761
    lineEnd := 1763
    params := []
    body := (.ret (.field (.var "formattable") "simple_type_chars")) }

def c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_fn [] h = (match .null with | CVal.ptr o => h.fields o "simple_type_chars" | v => CVal.opaque "field:simple_type_chars" [v])

theorem c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_thm : c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_spec := by unfold c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_spec c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:93-97` (`_io__BufferedIOBase_readinto_impl`). -/
def c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_fn : CFunc :=
  { name := "_io__BufferedIOBase_readinto_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 93
    lineEnd := 97
    params := ["self", "buffer"]
    body := (.ret (.call "_bufferediobase_readinto_generic" [(.var "self"), (.var "buffer"), (.int 0)])) }

def c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_buffer : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_fn [a_self, a_buffer] h = (defaultCEnv "_bufferediobase_readinto_generic" [a_self, a_buffer, (.int 0)] h).1

theorem c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_thm : c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_spec := by unfold c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_spec c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:107-111` (`_io__BufferedIOBase_readinto1_impl`). -/
def c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_fn : CFunc :=
  { name := "_io__BufferedIOBase_readinto1_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 107
    lineEnd := 111
    params := ["self", "buffer"]
    body := (.ret (.call "_bufferediobase_readinto_generic" [(.var "self"), (.var "buffer"), (.int 1)])) }

def c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_buffer : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_fn [a_self, a_buffer] h = (defaultCEnv "_bufferediobase_readinto_generic" [a_self, a_buffer, (.int 1)] h).1

theorem c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_thm : c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_spec := by unfold c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_spec c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:133-138` (`_io__BufferedIOBase_detach_impl`). -/
def c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_fn : CFunc :=
  { name := "_io__BufferedIOBase_detach_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 133
    lineEnd := 138
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "bufferediobase_unsupported" [(.var "state"), (.str "detach")]))) }

def c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_fn [a_self, a_cls] h = (defaultCEnv "bufferediobase_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "detach")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_thm : c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_spec := by unfold c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_spec c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:166-172` (`_io__BufferedIOBase_read_impl`). -/
def c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_fn : CFunc :=
  { name := "_io__BufferedIOBase_read_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 166
    lineEnd := 172
    params := ["self", "cls", "_unused_size"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "bufferediobase_unsupported" [(.var "state"), (.str "read")]))) }

def c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a__unused_size : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_fn [a_self, a_cls, a__unused_size] h = (defaultCEnv "bufferediobase_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "read")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_thm : c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_spec := by unfold c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_spec c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:189-195` (`_io__BufferedIOBase_read1_impl`). -/
def c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_fn : CFunc :=
  { name := "_io__BufferedIOBase_read1_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 189
    lineEnd := 195
    params := ["self", "cls", "_unused_size"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "bufferediobase_unsupported" [(.var "state"), (.str "read1")]))) }

def c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a__unused_size : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_fn [a_self, a_cls, a__unused_size] h = (defaultCEnv "bufferediobase_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "read1")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_thm : c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_spec := by unfold c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_spec c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:214-220` (`_io__BufferedIOBase_write_impl`). -/
def c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_fn : CFunc :=
  { name := "_io__BufferedIOBase_write_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 214
    lineEnd := 220
    params := ["self", "cls", "_unused_b"]
    body := (.seq (.callAssign "state" "get_io_state_by_cls" [(.var "cls")]) (.ret (.call "bufferediobase_unsupported" [(.var "state"), (.str "write")]))) }

def c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a__unused_b : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_fn [a_self, a_cls, a__unused_b] h = (defaultCEnv "bufferediobase_unsupported" [(defaultCEnv "get_io_state_by_cls" [a_cls] h).1, (.str "write")] (defaultCEnv "get_io_state_by_cls" [a_cls] h).2).1

theorem c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_thm : c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_spec := by unfold c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_spec c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:454-462` (`_io__Buffered___sizeof___impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_fn : CFunc :=
  { name := "_io__Buffered___sizeof___impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 454
    lineEnd := 462
    params := ["self"]
    body := (.seq (.callAssign "res" "_PyObject_SIZE" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.field (.var "self") "buffer") (.assignLocal "res" (.binop .add (.var "res") (.field (.var "self") "buffer_size"))) .nop) (.ret (.call "PyLong_FromSize_t" [(.var "res")])))) }

def c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    ((((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2.fields o_self "buffer")).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromSize_t" [(evalBinOp .add (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).1 ((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2.fields o_self "buffer_size"))] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2).1)) ∧
    ((((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2.fields o_self "buffer")).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromSize_t" [(defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).1] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_self)] h).2).2).1))

theorem c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_thm : c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_spec c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:756-765` (`_set_BlockingIOError`). -/
def c_Modules__io_bufferedio_c__set_BlockingIOError_L756_fn : CFunc :=
  { name := "_set_BlockingIOError"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 756
    lineEnd := 765
    params := ["msg", "written"]
    body := (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "err" "PyObject_CallFunction" [(.var "PyExc_BlockingIOError"), (.str "isn"), (.unop .deref (.call "__errno_location" [])), (.var "msg"), (.var "written")]) (.seq (.ifElse (.var "err") (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_BlockingIOError"), (.var "err")])) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "err")]))))) }

def c_Modules__io_bufferedio_c__set_BlockingIOError_L756_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (a_written : CVal),
    (((defaultCEnv "PyObject_CallFunction" [.null, (.str "isn"), (evalUnOp .deref (defaultCEnv "__errno_location" [] (h.setExc none)).1), a_msg, a_written] (defaultCEnv "__errno_location" [] (h.setExc none)).2).1).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__set_BlockingIOError_L756_fn [a_msg, a_written] h).exc.isSome = true)) ∧
    (((defaultCEnv "PyObject_CallFunction" [.null, (.str "isn"), (evalUnOp .deref (defaultCEnv "__errno_location" [] (h.setExc none)).1), a_msg, a_written] (defaultCEnv "__errno_location" [] (h.setExc none)).2).1).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__set_BlockingIOError_L756_fn [a_msg, a_written] h).exc = none))

theorem c_Modules__io_bufferedio_c__set_BlockingIOError_L756_thm : c_Modules__io_bufferedio_c__set_BlockingIOError_L756_spec := by unfold c_Modules__io_bufferedio_c__set_BlockingIOError_L756_spec c_Modules__io_bufferedio_c__set_BlockingIOError_L756_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:770-781` (`_buffered_check_blocking_error`). -/
def c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_fn : CFunc :=
  { name := "_buffered_check_blocking_error"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 770
    lineEnd := 781
    params := []
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "exc") (.int 0)) (.unop .not (.call "PyErr_GivenExceptionMatches" [(.var "exc"), (.var "PyExc_BlockingIOError")]))) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "err" (.var "exc")) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.unop .addr (.field (.var "err") "written"))))))) }

def c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "PyErr_GetRaisedException" [] h).1 (.int 0)) (evalUnOp .not (defaultCEnv "PyErr_GivenExceptionMatches" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_fn [] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq (defaultCEnv "PyErr_GetRaisedException" [] h).1 (.int 0)) (evalUnOp .not (defaultCEnv "PyErr_GivenExceptionMatches" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_fn [] h = (evalUnOp .addr (match (defaultCEnv "PyErr_GetRaisedException" [] h).1 with | CVal.ptr o => (defaultCEnv "PyErr_SetRaisedException" [(defaultCEnv "PyErr_GetRaisedException" [] h).1] (defaultCEnv "PyErr_GivenExceptionMatches" [(defaultCEnv "PyErr_GetRaisedException" [] h).1, .null] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).2.fields o "written" | v => CVal.opaque "field:written" [v]))))

theorem c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_thm : c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_spec := by unfold c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_spec c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:1184-1188` (`_io__Buffered_readinto_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_fn : CFunc :=
  { name := "_io__Buffered_readinto_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 1184
    lineEnd := 1188
    params := ["self", "buffer"]
    body := (.ret (.call "_buffered_readinto_generic" [(.var "self"), (.var "buffer"), (.int 0)])) }

def c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_buffer : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_fn [a_self, a_buffer] h = (defaultCEnv "_buffered_readinto_generic" [a_self, a_buffer, (.int 0)] h).1

theorem c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_thm : c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_spec c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-ctypes-cfield-c-pymem-destructor-L26"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["pymem_destructor"]
    statement := "pymem_destructor satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:26-32"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_pymem_destructor_L26_spec
    thm := some ``c_Modules__ctypes_cfield_c_pymem_destructor_L26_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-pack-legacy-size-L237"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["_pack_legacy_size"]
    statement := "_pack_legacy_size satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:237-244"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c__pack_legacy_size_L237_spec
    thm := some ``c_Modules__ctypes_cfield_c__pack_legacy_size_L237_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-set-L270"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_set"]
    statement := "PyCField_set satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:270-277"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_set_L270_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_set_L270_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-get-legacy-size-L304"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_get_legacy_size"]
    statement := "PyCField_get_legacy_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:304-308"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_get_legacy_size_L304_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-is-bitfield-L343"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_is_bitfield"]
    statement := "PyCField_is_bitfield satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:343-346"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_is_bitfield_L343_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-is-anonymous-L349"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_is_anonymous"]
    statement := "PyCField_is_anonymous satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:349-352"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_is_anonymous_L349_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-v-get-L686"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["v_get"]
    statement := "v_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:686-690"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_v_get_L686_spec
    thm := some ``c_Modules__ctypes_cfield_c_v_get_L686_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-bool-get-L710"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["bool_get"]
    statement := "bool_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:710-714"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_bool_get_L710_spec
    thm := some ``c_Modules__ctypes_cfield_c_bool_get_L710_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-g-get-L731"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["g_get"]
    statement := "g_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:731-737"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_g_get_L731_spec
    thm := some ``c_Modules__ctypes_cfield_c_g_get_L731_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-d-get-L754"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["d_get"]
    statement := "d_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:754-760"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_d_get_L754_spec
    thm := some ``c_Modules__ctypes_cfield_c_d_get_L754_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zd-get-L786"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zd_get"]
    statement := "Zd_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:786-793"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zd_get_L786_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zd_get_L786_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zd-get-sw-L821"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zd_get_sw"]
    statement := "Zd_get_sw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:821-831"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zd_get_sw_L821_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zd_get_sw_L821_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zf-get-L849"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zf_get"]
    statement := "Zf_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:849-856"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zf_get_L849_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zf_get_L849_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zf-get-sw-L884"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zf_get_sw"]
    statement := "Zf_get_sw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:884-894"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zf_get_sw_L884_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zf_get_sw_L884_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zg-get-L912"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zg_get"]
    statement := "Zg_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:912-919"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zg_get_L912_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zg_get_L912_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-d-get-sw-L944"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["d_get_sw"]
    statement := "d_get_sw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:944-952"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_d_get_sw_L944_spec
    thm := some ``c_Modules__ctypes_cfield_c_d_get_sw_L944_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-f-get-L969"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["f_get"]
    statement := "f_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:969-975"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_f_get_L969_spec
    thm := some ``c_Modules__ctypes_cfield_c_f_get_L969_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-f-get-sw-L997"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["f_get_sw"]
    statement := "f_get_sw satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:997-1005"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_f_get_sw_L997_spec
    thm := some ``c_Modules__ctypes_cfield_c_f_get_sw_L997_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-O-set-L1034"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["O_set"]
    statement := "O_set satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:1034-1040"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_O_set_L1034_spec
    thm := some ``c_Modules__ctypes_cfield_c_O_set_L1034_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-c-get-L1092"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["c_get"]
    statement := "c_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:1092-1096"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_c_get_L1092_spec
    thm := some ``c_Modules__ctypes_cfield_c_c_get_L1092_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-u-get-L1134"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["u_get"]
    statement := "u_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:1134-1138"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_u_get_L1134_spec
    thm := some ``c_Modules__ctypes_cfield_c_u_get_L1134_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-z-get-L1275"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["z_get"]
    statement := "z_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1275-1284"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_z_get_L1275_spec
    thm := some ``c_Modules__ctypes_cfield_c_z_get_L1275_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Z-get-L1328"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Z_get"]
    statement := "Z_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1328-1337"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Z_get_L1328_spec
    thm := some ``c_Modules__ctypes_cfield_c_Z_get_L1328_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-P-get-L1436"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["P_get"]
    statement := "P_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1436-1443"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_P_get_L1436_spec
    thm := some ``c_Modules__ctypes_cfield_c_P_get_L1436_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-ctypes-get-simple-type-chars-L1761"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["_ctypes_get_simple_type_chars"]
    statement := "_ctypes_get_simple_type_chars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/cfield.c:1761-1763"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_spec
    thm := some ``c_Modules__ctypes_cfield_c__ctypes_get_simple_type_chars_L1761_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-BufferedIOBase-readinto-impl-L93"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__BufferedIOBase_readinto_impl"]
    statement := "_io__BufferedIOBase_readinto_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:93-97"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_spec
    thm := some ``c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto_impl_L93_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-BufferedIOBase-readinto1-impl-L107"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__BufferedIOBase_readinto1_impl"]
    statement := "_io__BufferedIOBase_readinto1_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:107-111"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_spec
    thm := some ``c_Modules__io_bufferedio_c__io__BufferedIOBase_readinto1_impl_L107_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-BufferedIOBase-detach-impl-L133"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__BufferedIOBase_detach_impl"]
    statement := "_io__BufferedIOBase_detach_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:133-138"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_spec
    thm := some ``c_Modules__io_bufferedio_c__io__BufferedIOBase_detach_impl_L133_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-BufferedIOBase-read-impl-L166"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__BufferedIOBase_read_impl"]
    statement := "_io__BufferedIOBase_read_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:166-172"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_spec
    thm := some ``c_Modules__io_bufferedio_c__io__BufferedIOBase_read_impl_L166_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-BufferedIOBase-read1-impl-L189"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__BufferedIOBase_read1_impl"]
    statement := "_io__BufferedIOBase_read1_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:189-195"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_spec
    thm := some ``c_Modules__io_bufferedio_c__io__BufferedIOBase_read1_impl_L189_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-BufferedIOBase-write-impl-L214"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__BufferedIOBase_write_impl"]
    statement := "_io__BufferedIOBase_write_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:214-220"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_spec
    thm := some ``c_Modules__io_bufferedio_c__io__BufferedIOBase_write_impl_L214_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-sizeof-impl-L454"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered___sizeof___impl"]
    statement := "_io__Buffered___sizeof___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/bufferedio.c:454-462"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered___sizeof___impl_L454_thm },
  { id := "c-wp-Modules-io-bufferedio-c-set-BlockingIOError-L756"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_set_BlockingIOError"]
    statement := "_set_BlockingIOError satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/bufferedio.c:756-765"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__set_BlockingIOError_L756_spec
    thm := some ``c_Modules__io_bufferedio_c__set_BlockingIOError_L756_thm },
  { id := "c-wp-Modules-io-bufferedio-c-buffered-check-blocking-error-L770"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_buffered_check_blocking_error"]
    statement := "_buffered_check_blocking_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/bufferedio.c:770-781"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_spec
    thm := some ``c_Modules__io_bufferedio_c__buffered_check_blocking_error_L770_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-readinto-impl-L1184"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_readinto_impl"]
    statement := "_io__Buffered_readinto_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:1184-1188"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_readinto_impl_L1184_thm }
]

end PyLean.CWP.CWave8a
