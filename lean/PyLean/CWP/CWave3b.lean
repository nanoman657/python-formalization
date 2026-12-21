import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave3b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_zstd/zstddict.c:173-177` (`_zstd_ZstdDict_as_digested_dict_get_impl`). -/
def c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_fn : CFunc :=
  { name := "_zstd_ZstdDict_as_digested_dict_get_impl"
    pyFile := "Modules/_zstd/zstddict.c"
    lineStart := 173
    lineEnd := 177
    params := ["self"]
    body := (.ret (.call "Py_BuildValue" [(.str "Oi"), (.var "self"), (.var "DICT_TYPE_DIGESTED")])) }

def c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_fn [a_self] h = (defaultCEnv "Py_BuildValue" [(.str "Oi"), a_self, .null] h).1

theorem c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_thm : c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_spec := by unfold c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_spec c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_fn; c_wp

/-- Mirror of `Modules/_zstd/zstddict.c:196-200` (`_zstd_ZstdDict_as_undigested_dict_get_impl`). -/
def c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_fn : CFunc :=
  { name := "_zstd_ZstdDict_as_undigested_dict_get_impl"
    pyFile := "Modules/_zstd/zstddict.c"
    lineStart := 196
    lineEnd := 200
    params := ["self"]
    body := (.ret (.call "Py_BuildValue" [(.str "Oi"), (.var "self"), (.var "DICT_TYPE_UNDIGESTED")])) }

def c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_fn [a_self] h = (defaultCEnv "Py_BuildValue" [(.str "Oi"), a_self, .null] h).1

theorem c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_thm : c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_spec := by unfold c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_spec c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_fn; c_wp

/-- Mirror of `Modules/_zstd/zstddict.c:219-223` (`_zstd_ZstdDict_as_prefix_get_impl`). -/
def c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_fn : CFunc :=
  { name := "_zstd_ZstdDict_as_prefix_get_impl"
    pyFile := "Modules/_zstd/zstddict.c"
    lineStart := 219
    lineEnd := 223
    params := ["self"]
    body := (.ret (.call "Py_BuildValue" [(.str "Oi"), (.var "self"), (.var "DICT_TYPE_PREFIX")])) }

def c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_fn [a_self] h = (defaultCEnv "Py_BuildValue" [(.str "Oi"), a_self, .null] h).1

theorem c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_thm : c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_spec := by unfold c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_spec c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_fn; c_wp

/-- Mirror of `Modules/_zstd/zstddict.c:234-238` (`ZstdDict_length`). -/
def c_Modules__zstd_zstddict_c_ZstdDict_length_L234_fn : CFunc :=
  { name := "ZstdDict_length"
    pyFile := "Modules/_zstd/zstddict.c"
    lineStart := 234
    lineEnd := 238
    params := ["ob"]
    body := (.seq (.assignLocal "self" (.var "ob")) (.ret (.field (.var "self") "dict_len"))) }

def c_Modules__zstd_zstddict_c_ZstdDict_length_L234_spec : Prop :=
  ∀ (h : CHeap) (o_ob : Nat),
    callCFuncRet c_Modules__zstd_zstddict_c_ZstdDict_length_L234_fn [(.ptr o_ob)] h = (h.fields o_ob "dict_len")

theorem c_Modules__zstd_zstddict_c_ZstdDict_length_L234_thm : c_Modules__zstd_zstddict_c_ZstdDict_length_L234_spec := by unfold c_Modules__zstd_zstddict_c_ZstdDict_length_L234_spec c_Modules__zstd_zstddict_c_ZstdDict_length_L234_fn; c_wp

/-- Mirror of `Objects/cellobject.c:56-63` (`PyCell_Get`). -/
def c_Objects_cellobject_c_PyCell_Get_L56_fn : CFunc :=
  { name := "PyCell_Get"
    pyFile := "Objects/cellobject.c"
    lineStart := 56
    lineEnd := 63
    params := ["op"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyCell_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/cellobject.c"), (.int 59)])) (.ret (.int 0))) .nop) (.ret (.call "PyCell_GetRef" [(.var "op")]))) }

def c_Objects_cellobject_c_PyCell_Get_L56_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_cellobject_c_PyCell_Get_L56_fn [a_op] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_cellobject_c_PyCell_Get_L56_fn [a_op] h = (defaultCEnv "PyCell_GetRef" [a_op] (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_cellobject_c_PyCell_Get_L56_thm : c_Objects_cellobject_c_PyCell_Get_L56_spec := by unfold c_Objects_cellobject_c_PyCell_Get_L56_spec c_Objects_cellobject_c_PyCell_Get_L56_fn; c_wp

/-- Mirror of `Objects/cellobject.c:66-74` (`PyCell_Set`). -/
def c_Objects_cellobject_c_PyCell_Set_L66_fn : CFunc :=
  { name := "PyCell_Set"
    pyFile := "Objects/cellobject.c"
    lineStart := 66
    lineEnd := 74
    params := ["op", "value"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "op"), (.unop .addr (.var "PyCell_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/cellobject.c"), (.int 69)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "PyCell_SetTakeRef" [(.var "op"), (.call "_Py_XNewRef" [(.var "value")])])) (.ret (.int 0)))) }

def c_Objects_cellobject_c_PyCell_Set_L66_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_cellobject_c_PyCell_Set_L66_fn [a_op, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_op, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_cellobject_c_PyCell_Set_L66_fn [a_op, a_value] h = (.int 0)))

theorem c_Objects_cellobject_c_PyCell_Set_L66_thm : c_Objects_cellobject_c_PyCell_Set_L66_spec := by unfold c_Objects_cellobject_c_PyCell_Set_L66_spec c_Objects_cellobject_c_PyCell_Set_L66_fn; c_wp

/-- Mirror of `Objects/cellobject.c:118-128` (`cell_repr`). -/
def c_Objects_cellobject_c_cell_repr_L118_fn : CFunc :=
  { name := "cell_repr"
    pyFile := "Objects/cellobject.c"
    lineStart := 118
    lineEnd := 128
    params := ["self"]
    body := (.seq (.callAssign "ref" "PyCell_GetRef" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "<cell at %p: empty>"), (.var "self")])) .nop) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "<cell at %p: %.80s object at %p>"), (.var "self"), (.field (.call "_Py_TYPE_impl" [(.var "ref")]) "tp_name"), (.var "ref")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ref")])) (.ret (.var "res")))))) }

def c_Objects_cellobject_c_cell_repr_L118_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (defaultCEnv "PyCell_GetRef" [a_self] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_cellobject_c_cell_repr_L118_fn [a_self] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<cell at %p: empty>"), a_self] (defaultCEnv "PyCell_GetRef" [a_self] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyCell_GetRef" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_cellobject_c_cell_repr_L118_fn [a_self] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<cell at %p: %.80s object at %p>"), a_self, (match (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "PyCell_GetRef" [a_self] h).1] (defaultCEnv "PyCell_GetRef" [a_self] h).2).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "PyCell_GetRef" [a_self] h).1] (defaultCEnv "PyCell_GetRef" [a_self] h).2).2.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v]), (defaultCEnv "PyCell_GetRef" [a_self] h).1] (defaultCEnv "_Py_TYPE_impl" [(defaultCEnv "PyCell_GetRef" [a_self] h).1] (defaultCEnv "PyCell_GetRef" [a_self] h).2).2).1))

theorem c_Objects_cellobject_c_cell_repr_L118_thm : c_Objects_cellobject_c_cell_repr_L118_spec := by unfold c_Objects_cellobject_c_cell_repr_L118_spec c_Objects_cellobject_c_cell_repr_L118_fn; c_wp

/-- Mirror of `Objects/cellobject.c:147-156` (`cell_get_contents`). -/
def c_Objects_cellobject_c_cell_get_contents_L147_fn : CFunc :=
  { name := "cell_get_contents"
    pyFile := "Objects/cellobject.c"
    lineStart := 147
    lineEnd := 156
    params := ["self", "closure"]
    body := (.seq (.assignLocal "op" (.var "self")) (.seq (.callAssign "res" "PyCell_GetRef" [(.var "op")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Cell is empty")])) (.ret (.int 0))) .nop) (.ret (.var "res"))))) }

def c_Objects_cellobject_c_cell_get_contents_L147_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    (((evalBinOp .eq (defaultCEnv "PyCell_GetRef" [a_self] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Objects_cellobject_c_cell_get_contents_L147_fn [a_self, a_closure] h).exc.isSome = true ∧ callCFuncRet c_Objects_cellobject_c_cell_get_contents_L147_fn [a_self, a_closure] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyCell_GetRef" [a_self] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_cellobject_c_cell_get_contents_L147_fn [a_self, a_closure] h = (defaultCEnv "PyCell_GetRef" [a_self] h).1))

theorem c_Objects_cellobject_c_cell_get_contents_L147_thm : c_Objects_cellobject_c_cell_get_contents_L147_spec := by unfold c_Objects_cellobject_c_cell_get_contents_L147_spec c_Objects_cellobject_c_cell_get_contents_L147_fn; c_wp

/-- Mirror of `Parser/string_parser.c:242-248` (`_PyPegen_decode_string`). -/
def c_Parser_string_parser_c__PyPegen_decode_string_L242_fn : CFunc :=
  { name := "_PyPegen_decode_string"
    pyFile := "Parser/string_parser.c"
    lineStart := 242
    lineEnd := 248
    params := ["p", "raw", "s", "len", "t"]
    body := (.seq (.ifElse (.var "raw") (.ret (.call "PyUnicode_DecodeUTF8Stateful" [(.var "s"), (.var "len"), (.int 0), (.int 0)])) .nop) (.ret (.call "decode_unicode_with_escapes" [(.var "p"), (.var "s"), (.var "len"), (.var "t")]))) }

def c_Parser_string_parser_c__PyPegen_decode_string_L242_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal) (a_raw : CVal) (a_s : CVal) (a_len : CVal) (a_t : CVal),
    ((a_raw).truthy = true → (callCFuncRet c_Parser_string_parser_c__PyPegen_decode_string_L242_fn [a_p, a_raw, a_s, a_len, a_t] h = (defaultCEnv "PyUnicode_DecodeUTF8Stateful" [a_s, a_len, (.int 0), (.int 0)] h).1)) ∧
    ((a_raw).truthy = false → (callCFuncRet c_Parser_string_parser_c__PyPegen_decode_string_L242_fn [a_p, a_raw, a_s, a_len, a_t] h = (defaultCEnv "decode_unicode_with_escapes" [a_p, a_s, a_len, a_t] h).1))

theorem c_Parser_string_parser_c__PyPegen_decode_string_L242_thm : c_Parser_string_parser_c__PyPegen_decode_string_L242_spec := by unfold c_Parser_string_parser_c__PyPegen_decode_string_L242_spec c_Parser_string_parser_c__PyPegen_decode_string_L242_fn; c_wp

/-- Mirror of `Parser/tokenizer/string_tokenizer.c:31-33` (`buf_getc`). -/
def c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_fn : CFunc :=
  { name := "buf_getc"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    lineStart := 31
    lineEnd := 33
    params := ["tok"]
    body := (.ret (.binop .band (.unop .deref (.binop .add (.field (.var "tok") "str") (.int 1))) (.int 255))) }

def c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat),
    callCFuncRet c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_fn [(.ptr o_tok)] h = (evalBinOp .band (evalUnOp .deref (evalBinOp .add (h.fields o_tok "str") (.int 1))) (.int 255))

theorem c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_thm : c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_spec := by unfold c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_spec c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_fn; c_wp

/-- Mirror of `Parser/tokenizer/string_tokenizer.c:37-40` (`buf_ungetc`). -/
def c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_fn : CFunc :=
  { name := "buf_ungetc"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    lineStart := 37
    lineEnd := 40
    params := ["c", "tok"]
    body := (.seq (.assignField (.var "tok") "str" (.binop .sub (.field (.var "tok") "str") (.int 1))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .band (.unop .deref (.field (.var "tok") "str")) (.int 255)) (.var "c"))]))) }

def c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (o_tok : Nat),
    (callCFuncHeap c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_fn [a_c, (.ptr o_tok)] h).fields o_tok "str" = (evalBinOp .sub (h.fields o_tok "str") (.int 1)) ∧
    (∀ f' : String, f' ≠ "str" → (callCFuncHeap c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_fn [a_c, (.ptr o_tok)] h).fields o_tok f' = h.fields o_tok f')

theorem c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_thm : c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_spec := by unfold c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_spec c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_fn; c_wp

/-- Mirror of `Parser/tokenizer/string_tokenizer.c:45-48` (`buf_setreadl`). -/
def c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_fn : CFunc :=
  { name := "buf_setreadl"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    lineStart := 45
    lineEnd := 48
    params := ["tok", "enc"]
    body := (.seq (.assignField (.var "tok") "enc" (.var "enc")) (.ret (.int 1))) }

def c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_spec : Prop :=
  ∀ (h : CHeap) (o_tok : Nat) (a_enc : CVal),
    (callCFuncHeap c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_fn [(.ptr o_tok), a_enc] h).fields o_tok "enc" = a_enc ∧
    (∀ f' : String, f' ≠ "enc" → (callCFuncHeap c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_fn [(.ptr o_tok), a_enc] h).fields o_tok f' = h.fields o_tok f') ∧
    callCFuncRet c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_fn [(.ptr o_tok), a_enc] h = (.int 1)

theorem c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_thm : c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_spec := by unfold c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_spec c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_fn; c_wp

/-- Mirror of `Python/lock.c:44-51` (`_Py_yield`). -/
def c_Python_lock_c__Py_yield_L44_fn : CFunc :=
  { name := "_Py_yield"
    pyFile := "Python/lock.c"
    lineStart := 44
    lineEnd := 51
    params := []
    body := (.exprStmt (.call "sched_yield" [])) }

def c_Python_lock_c__Py_yield_L44_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_lock_c__Py_yield_L44_fn [] h).fields = ((defaultCEnv "sched_yield" [] h).2).fields ∧
    (callCFuncHeap c_Python_lock_c__Py_yield_L44_fn [] h).exc = ((defaultCEnv "sched_yield" [] h).2).exc

theorem c_Python_lock_c__Py_yield_L44_thm : c_Python_lock_c__Py_yield_L44_spec := by unfold c_Python_lock_c__Py_yield_L44_spec c_Python_lock_c__Py_yield_L44_fn; c_wp

/-- Mirror of `Python/lock.c:277-281` (`_PyEvent_IsSet`). -/
def c_Python_lock_c__PyEvent_IsSet_L277_fn : CFunc :=
  { name := "_PyEvent_IsSet"
    pyFile := "Python/lock.c"
    lineStart := 277
    lineEnd := 281
    params := ["evt"]
    body := (.seq (.callAssign "v" "_Py_atomic_load_uint8" [(.unop .addr (.field (.var "evt") "v"))]) (.ret (.binop .eq (.var "v") (.int 1)))) }

def c_Python_lock_c__PyEvent_IsSet_L277_spec : Prop :=
  ∀ (h : CHeap) (o_evt : Nat),
    callCFuncRet c_Python_lock_c__PyEvent_IsSet_L277_fn [(.ptr o_evt)] h = (evalBinOp .eq (defaultCEnv "_Py_atomic_load_uint8" [(evalUnOp .addr (h.fields o_evt "v"))] h).1 (.int 1))

theorem c_Python_lock_c__PyEvent_IsSet_L277_thm : c_Python_lock_c__PyEvent_IsSet_L277_spec := by unfold c_Python_lock_c__PyEvent_IsSet_L277_spec c_Python_lock_c__PyEvent_IsSet_L277_fn; c_wp

/-- Mirror of `Python/lock.c:284-299` (`_PyEvent_Notify`). -/
def c_Python_lock_c__PyEvent_Notify_L284_fn : CFunc :=
  { name := "_PyEvent_Notify"
    pyFile := "Python/lock.c"
    lineStart := 284
    lineEnd := 299
    params := ["evt"]
    body := (.seq (.callAssign "v" "_Py_atomic_exchange_uint8" [(.unop .addr (.field (.var "evt") "v")), (.int 1)]) (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret .void) (.ifElse (.binop .eq (.var "v") (.int 1)) (.ret .void) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "v") (.int 2))])) (.exprStmt (.call "_PyParkingLot_UnparkAll" [(.unop .addr (.field (.var "evt") "v"))])))))) }

def c_Python_lock_c__PyEvent_Notify_L284_spec : Prop :=
  ∀ (h : CHeap) (o_evt : Nat),
    (((evalBinOp .eq (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_lock_c__PyEvent_Notify_L284_fn [(.ptr o_evt)] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).1 (.int 1))).truthy = true → (callCFuncRet c_Python_lock_c__PyEvent_Notify_L284_fn [(.ptr o_evt)] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).1 (.int 1))).truthy = false → ((callCFuncHeap c_Python_lock_c__PyEvent_Notify_L284_fn [(.ptr o_evt)] h).fields = ((defaultCEnv "_PyParkingLot_UnparkAll" [(evalUnOp .addr ((defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).2.fields o_evt "v"))] (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).2).2).fields ∧ (callCFuncHeap c_Python_lock_c__PyEvent_Notify_L284_fn [(.ptr o_evt)] h).exc = ((defaultCEnv "_PyParkingLot_UnparkAll" [(evalUnOp .addr ((defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).2.fields o_evt "v"))] (defaultCEnv "_Py_atomic_exchange_uint8" [(evalUnOp .addr (h.fields o_evt "v")), (.int 1)] h).2).2).exc))

theorem c_Python_lock_c__PyEvent_Notify_L284_thm : c_Python_lock_c__PyEvent_Notify_L284_spec := by unfold c_Python_lock_c__PyEvent_Notify_L284_spec c_Python_lock_c__PyEvent_Notify_L284_fn; c_wp

/-- Mirror of `Python/pyarena.c:154-174` (`_PyArena_Free`). -/
def c_Python_pyarena_c__PyArena_Free_L154_fn : CFunc :=
  { name := "_PyArena_Free"
    pyFile := "Python/pyarena.c"
    lineStart := 154
    lineEnd := 174
    params := ["arena"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.var "arena")])) (.seq (.exprStmt (.call "block_free" [(.field (.var "arena") "a_head")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.field (.var "arena") "a_objects")])) (.exprStmt (.call "PyMem_Free" [(.var "arena")]))))) }

def c_Python_pyarena_c__PyArena_Free_L154_spec : Prop :=
  ∀ (h : CHeap) (o_arena : Nat),
    (callCFuncHeap c_Python_pyarena_c__PyArena_Free_L154_fn [(.ptr o_arena)] h).fields = ((defaultCEnv "PyMem_Free" [(.ptr o_arena)] (defaultCEnv "__cwp_Py_DECREF" [((defaultCEnv "block_free" [(h.fields o_arena "a_head")] h).2.fields o_arena "a_objects")] (defaultCEnv "block_free" [(h.fields o_arena "a_head")] h).2).2).2).fields ∧
    (callCFuncHeap c_Python_pyarena_c__PyArena_Free_L154_fn [(.ptr o_arena)] h).exc = ((defaultCEnv "PyMem_Free" [(.ptr o_arena)] (defaultCEnv "__cwp_Py_DECREF" [((defaultCEnv "block_free" [(h.fields o_arena "a_head")] h).2.fields o_arena "a_objects")] (defaultCEnv "block_free" [(h.fields o_arena "a_head")] h).2).2).2).exc

theorem c_Python_pyarena_c__PyArena_Free_L154_thm : c_Python_pyarena_c__PyArena_Free_L154_spec := by unfold c_Python_pyarena_c__PyArena_Free_L154_spec c_Python_pyarena_c__PyArena_Free_L154_fn; c_wp

/-- Mirror of `Python/pyarena.c:200-207` (`_PyArena_AddPyObject`). -/
def c_Python_pyarena_c__PyArena_AddPyObject_L200_fn : CFunc :=
  { name := "_PyArena_AddPyObject"
    pyFile := "Python/pyarena.c"
    lineStart := 200
    lineEnd := 207
    params := ["arena", "obj"]
    body := (.seq (.callAssign "r" "PyList_Append" [(.field (.var "arena") "a_objects"), (.var "obj")]) (.seq (.ifElse (.binop .ge (.var "r") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) .nop) (.ret (.var "r")))) }

def c_Python_pyarena_c__PyArena_AddPyObject_L200_spec : Prop :=
  ∀ (h : CHeap) (o_arena : Nat) (o_obj : Nat),
    (((evalBinOp .ge (defaultCEnv "PyList_Append" [(h.fields o_arena "a_objects"), (.ptr o_obj)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pyarena_c__PyArena_AddPyObject_L200_fn [(.ptr o_arena), (.ptr o_obj)] h = (defaultCEnv "PyList_Append" [(h.fields o_arena "a_objects"), (.ptr o_obj)] h).1)) ∧
    (((evalBinOp .ge (defaultCEnv "PyList_Append" [(h.fields o_arena "a_objects"), (.ptr o_obj)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pyarena_c__PyArena_AddPyObject_L200_fn [(.ptr o_arena), (.ptr o_obj)] h = (defaultCEnv "PyList_Append" [(h.fields o_arena "a_objects"), (.ptr o_obj)] h).1))

theorem c_Python_pyarena_c__PyArena_AddPyObject_L200_thm : c_Python_pyarena_c__PyArena_AddPyObject_L200_spec := by unfold c_Python_pyarena_c__PyArena_AddPyObject_L200_spec c_Python_pyarena_c__PyArena_AddPyObject_L200_fn; c_wp

/-- Mirror of `Modules/_io/stringio.c:399-407` (`_io_StringIO_readline_impl`). -/
def c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn : CFunc :=
  { name := "_io_StringIO_readline_impl"
    pyFile := "Modules/_io/stringio.c"
    lineStart := 399
    lineEnd := 407
    params := ["self", "size"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "closed") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on closed file")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "realize" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_stringio_readline" [(.var "self"), (.var "size")]))))) }

def c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_size : CVal),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn [(.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "closed")).truthy = true → ((callCFuncHeap c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn [(.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "closed")).truthy = false → ((evalBinOp .lt (defaultCEnv "realize" [(.ptr o_self)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "closed")).truthy = false → ((evalBinOp .lt (defaultCEnv "realize" [(.ptr o_self)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn [(.ptr o_self), a_size] h = (defaultCEnv "_stringio_readline" [(.ptr o_self), a_size] (defaultCEnv "realize" [(.ptr o_self)] h).2).1))

theorem c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_thm : c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_spec := by unfold c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_spec c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_fn; c_wp

/-- Mirror of `Objects/enumobject.c:275-289` (`enum_reduce`). -/
def c_Objects_enumobject_c_enum_reduce_L275_fn : CFunc :=
  { name := "enum_reduce"
    pyFile := "Objects/enumobject.c"
    lineStart := 275
    lineEnd := 289
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "en" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "en") "en_longindex") (.int 0)) (.callAssign "result" "Py_BuildValue" [(.str "O(OO)"), (.call "_Py_TYPE_impl" [(.var "en")]), (.field (.var "en") "en_sit"), (.field (.var "en") "en_longindex")]) (.seq (.assignLocal "en_index" (.field (.var "en") "en_index")) (.callAssign "result" "Py_BuildValue" [(.str "O(On)"), (.call "_Py_TYPE_impl" [(.var "en")]), (.field (.var "en") "en_sit"), (.var "en_index")]))) (.ret (.var "result")))) }

def c_Objects_enumobject_c_enum_reduce_L275_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .ne (h.fields o_op "en_longindex") (.int 0))).truthy = true → (callCFuncRet c_Objects_enumobject_c_enum_reduce_L275_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "O(OO)"), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1, ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "en_sit"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "en_longindex")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1)) ∧
    (((evalBinOp .ne (h.fields o_op "en_longindex") (.int 0))).truthy = false → (callCFuncRet c_Objects_enumobject_c_enum_reduce_L275_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "O(On)"), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1, ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "en_sit"), (h.fields o_op "en_index")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1))

theorem c_Objects_enumobject_c_enum_reduce_L275_thm : c_Objects_enumobject_c_enum_reduce_L275_spec := by unfold c_Objects_enumobject_c_enum_reduce_L275_spec c_Objects_enumobject_c_enum_reduce_L275_fn; c_wp

/-- Mirror of `Objects/enumobject.c:486-496` (`reversed_reduce`). -/
def c_Objects_enumobject_c_reversed_reduce_L486_fn : CFunc :=
  { name := "reversed_reduce"
    pyFile := "Objects/enumobject.c"
    lineStart := 486
    lineEnd := 496
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "ro" (.var "op")) (.seq (.assignLocal "index" (.field (.var "ro") "index")) (.ifElse (.binop .ne (.var "index") (.unop .neg (.int 1))) (.ret (.call "Py_BuildValue" [(.str "O(O)n"), (.call "_Py_TYPE_impl" [(.var "ro")]), (.field (.var "ro") "seq"), (.field (.var "ro") "index")])) (.ret (.call "Py_BuildValue" [(.str "O(())"), (.call "_Py_TYPE_impl" [(.var "ro")])]))))) }

def c_Objects_enumobject_c_reversed_reduce_L486_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalBinOp .ne (h.fields o_op "index") (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_enumobject_c_reversed_reduce_L486_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "O(O)n"), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1, ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "seq"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "index")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1)) ∧
    (((evalBinOp .ne (h.fields o_op "index") (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_enumobject_c_reversed_reduce_L486_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "Py_BuildValue" [(.str "O(())"), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1))

theorem c_Objects_enumobject_c_reversed_reduce_L486_thm : c_Objects_enumobject_c_reversed_reduce_L486_spec := by unfold c_Objects_enumobject_c_reversed_reduce_L486_spec c_Objects_enumobject_c_reversed_reduce_L486_fn; c_wp

/-- Mirror of `Objects/sentinelobject.c:76-90` (`sentinel_new_impl`). -/
def c_Objects_sentinelobject_c_sentinel_new_impl_L76_fn : CFunc :=
  { name := "sentinel_new_impl"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 76
    lineEnd := 90
    params := ["type", "name", "repr"]
    body := (.seq (.ifElse (.binop .eq (.var "repr") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "repr" (.int 0)) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "repr")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "_PyArg_BadArgument" [(.str "sentinel"), (.str "argument 'repr'"), (.str "str or None"), (.var "repr")])) (.ret (.int 0))) .nop)) (.seq (.callAssign "module" "caller" []) (.seq (.callAssign "self" "sentinel_new_with_module" [(.var "type"), (.var "name"), (.var "module"), (.var "repr")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "module")])) (.ret (.var "self")))))) }

def c_Objects_sentinelobject_c_sentinel_new_impl_L76_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal) (a_repr : CVal),
    (((evalBinOp .eq a_repr (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_sentinel_new_impl_L76_fn [a_type, a_name, a_repr] h = (defaultCEnv "sentinel_new_with_module" [a_type, a_name, (defaultCEnv "caller" [] h).1, (.int 0)] (defaultCEnv "caller" [] h).2).1)) ∧
    (((evalBinOp .eq a_repr (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_repr] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_repr] h).2).1)).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_sentinel_new_impl_L76_fn [a_type, a_name, a_repr] h = (.int 0))) ∧
    (((evalBinOp .eq a_repr (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_repr] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_repr] h).2).1)).truthy = false → (callCFuncRet c_Objects_sentinelobject_c_sentinel_new_impl_L76_fn [a_type, a_name, a_repr] h = (defaultCEnv "sentinel_new_with_module" [a_type, a_name, (defaultCEnv "caller" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_repr] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_repr] h).2).2).1, a_repr] (defaultCEnv "caller" [] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_repr] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_repr] h).2).2).2).1))

theorem c_Objects_sentinelobject_c_sentinel_new_impl_L76_thm : c_Objects_sentinelobject_c_sentinel_new_impl_L76_spec := by unfold c_Objects_sentinelobject_c_sentinel_new_impl_L76_spec c_Objects_sentinelobject_c_sentinel_new_impl_L76_fn; c_wp

/-- Mirror of `Objects/sentinelobject.c:153-160` (`sentinel_repr`). -/
def c_Objects_sentinelobject_c_sentinel_repr_L153_fn : CFunc :=
  { name := "sentinel_repr"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 153
    lineEnd := 160
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "repr") (.int 0)) (.ret (.call "_Py_NewRef" [(.field (.var "self") "repr")])) .nop) (.ret (.call "_Py_NewRef" [(.field (.var "self") "name")])))) }

def c_Objects_sentinelobject_c_sentinel_repr_L153_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .ne (h.fields o_op "repr") (.int 0))).truthy = true → (callCFuncRet c_Objects_sentinelobject_c_sentinel_repr_L153_fn [(.ptr o_op)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "repr")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "repr") (.int 0))).truthy = false → (callCFuncRet c_Objects_sentinelobject_c_sentinel_repr_L153_fn [(.ptr o_op)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "name")] h).1))

theorem c_Objects_sentinelobject_c_sentinel_repr_L153_thm : c_Objects_sentinelobject_c_sentinel_repr_L153_spec := by unfold c_Objects_sentinelobject_c_sentinel_repr_L153_spec c_Objects_sentinelobject_c_sentinel_repr_L153_fn; c_wp

/-- Mirror of `Objects/sentinelobject.c:163-166` (`sentinel_copy`). -/
def c_Objects_sentinelobject_c_sentinel_copy_L163_fn : CFunc :=
  { name := "sentinel_copy"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 163
    lineEnd := 166
    params := ["self", "_unused_ignored"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Objects_sentinelobject_c_sentinel_copy_L163_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_sentinelobject_c_sentinel_copy_L163_fn [a_self, a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Objects_sentinelobject_c_sentinel_copy_L163_thm : c_Objects_sentinelobject_c_sentinel_copy_L163_spec := by unfold c_Objects_sentinelobject_c_sentinel_copy_L163_spec c_Objects_sentinelobject_c_sentinel_copy_L163_fn; c_wp

/-- Mirror of `Objects/sentinelobject.c:169-172` (`sentinel_deepcopy`). -/
def c_Objects_sentinelobject_c_sentinel_deepcopy_L169_fn : CFunc :=
  { name := "sentinel_deepcopy"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 169
    lineEnd := 172
    params := ["self", "_unused_memo"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Objects_sentinelobject_c_sentinel_deepcopy_L169_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_memo : CVal),
    callCFuncRet c_Objects_sentinelobject_c_sentinel_deepcopy_L169_fn [a_self, a__unused_memo] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Objects_sentinelobject_c_sentinel_deepcopy_L169_thm : c_Objects_sentinelobject_c_sentinel_deepcopy_L169_spec := by unfold c_Objects_sentinelobject_c_sentinel_deepcopy_L169_spec c_Objects_sentinelobject_c_sentinel_deepcopy_L169_fn; c_wp

/-- Mirror of `Objects/sentinelobject.c:175-179` (`sentinel_reduce`). -/
def c_Objects_sentinelobject_c_sentinel_reduce_L175_fn : CFunc :=
  { name := "sentinel_reduce"
    pyFile := "Objects/sentinelobject.c"
    lineStart := 175
    lineEnd := 179
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_Py_NewRef" [(.field (.var "self") "name")]))) }

def c_Objects_sentinelobject_c_sentinel_reduce_L175_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_sentinelobject_c_sentinel_reduce_L175_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "_Py_NewRef" [(h.fields o_op "name")] h).1

theorem c_Objects_sentinelobject_c_sentinel_reduce_L175_thm : c_Objects_sentinelobject_c_sentinel_reduce_L175_spec := by unfold c_Objects_sentinelobject_c_sentinel_reduce_L175_spec c_Objects_sentinelobject_c_sentinel_reduce_L175_fn; c_wp

/-- Mirror of `Python/frame.c:21-45` (`_PyFrame_MakeAndSetFrameObject`). -/
def c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_fn : CFunc :=
  { name := "_PyFrame_MakeAndSetFrameObject"
    pyFile := "Python/frame.c"
    lineStart := 21
    lineEnd := 45
    params := ["frame"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "frame") "frame_obj") (.int 0))])) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "f" "_PyFrame_New_NoTrack" [(.call "_PyFrame_GetCode" [(.var "frame")])]) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "exc")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "frame") "frame_obj") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "frame") "owner") (.var "FRAME_OWNED_BY_FRAME_OBJECT"))])) (.seq (.assignField (.var "f") "f_frame" (.var "frame")) (.seq (.assignField (.var "frame") "frame_obj" (.var "f")) (.ret (.var "f"))))))))))) }

def c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    (((evalBinOp .eq (defaultCEnv "_PyFrame_New_NoTrack" [(defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_fn [(.ptr o_frame)] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFrame_New_NoTrack" [(defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_fn [(.ptr o_frame)] h = (defaultCEnv "_PyFrame_New_NoTrack" [(defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "PyErr_GetRaisedException" [] h).2).1] (defaultCEnv "_PyFrame_GetCode" [(.ptr o_frame)] (defaultCEnv "PyErr_GetRaisedException" [] h).2).2).1))

theorem c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_thm : c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_spec := by unfold c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_spec c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_fn; c_wp

/-- Mirror of `Python/frame.c:133-136` (`PyUnstable_InterpreterFrame_GetCode`). -/
def c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_fn : CFunc :=
  { name := "PyUnstable_InterpreterFrame_GetCode"
    pyFile := "Python/frame.c"
    lineStart := 133
    lineEnd := 136
    params := ["frame"]
    body := (.ret (.call "__cwp_Py_NewRef" [(.call "PyStackRef_AsPyObjectBorrow" [(.field (.var "frame") "f_executable")])])) }

def c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    callCFuncRet c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_fn [(.ptr o_frame)] h = (defaultCEnv "__cwp_Py_NewRef" [(defaultCEnv "PyStackRef_AsPyObjectBorrow" [(h.fields o_frame "f_executable")] h).1] (defaultCEnv "PyStackRef_AsPyObjectBorrow" [(h.fields o_frame "f_executable")] h).2).1

theorem c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_thm : c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_spec := by unfold c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_spec c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_fn; c_wp

/-- Mirror of `Python/frame.c:141-144` (`PyUnstable_InterpreterFrame_GetLasti`). -/
def c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_fn : CFunc :=
  { name := "PyUnstable_InterpreterFrame_GetLasti"
    pyFile := "Python/frame.c"
    lineStart := 141
    lineEnd := 144
    params := ["frame"]
    body := (.ret (.binop .mul (.binop .sub (.field (.var "frame") "instr_ptr") (.call "_PyFrame_GetBytecode" [(.var "frame")])) (.opaque "sizeof__Py_CODEUNIT" []))) }

def c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat),
    callCFuncRet c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_fn [(.ptr o_frame)] h = (evalBinOp .mul (evalBinOp .sub (h.fields o_frame "instr_ptr") (defaultCEnv "_PyFrame_GetBytecode" [(.ptr o_frame)] h).1) (.opaque "sizeof__Py_CODEUNIT" []))

theorem c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_thm : c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_spec := by unfold c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_spec c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_fn; c_wp

/-- Mirror of `Objects/cellobject.c:159-165` (`cell_set_contents`). -/
def c_Objects_cellobject_c_cell_set_contents_L159_fn : CFunc :=
  { name := "cell_set_contents"
    pyFile := "Objects/cellobject.c"
    lineStart := 159
    lineEnd := 165
    params := ["self", "obj", "_unused_ignored"]
    body := (.seq (.assignLocal "cell" (.var "self")) (.seq (.exprStmt (.call "Py_XINCREF" [(.var "obj")])) (.seq (.exprStmt (.call "PyCell_SetTakeRef" [(.var "cell"), (.var "obj")])) (.ret (.int 0))))) }

def c_Objects_cellobject_c_cell_set_contents_L159_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_obj : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_cellobject_c_cell_set_contents_L159_fn [a_self, a_obj, a__unused_ignored] h = (.int 0)

theorem c_Objects_cellobject_c_cell_set_contents_L159_thm : c_Objects_cellobject_c_cell_set_contents_L159_spec := by unfold c_Objects_cellobject_c_cell_set_contents_L159_spec c_Objects_cellobject_c_cell_set_contents_L159_fn; c_wp

/-- Mirror of `Objects/interpolationobject.c:129-135` (`interpolation_reduce`). -/
def c_Objects_interpolationobject_c_interpolation_reduce_L129_fn : CFunc :=
  { name := "interpolation_reduce"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 129
    lineEnd := 135
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "Py_BuildValue" [(.str "(O(OOOO))"), (.call "_Py_TYPE_impl" [(.var "op")]), (.field (.var "self") "value"), (.field (.var "self") "expression"), (.field (.var "self") "conversion"), (.field (.var "self") "format_spec")]))) }

def c_Objects_interpolationobject_c_interpolation_reduce_L129_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    callCFuncRet c_Objects_interpolationobject_c_interpolation_reduce_L129_fn [(.ptr o_op), a__unused_dummy] h = (defaultCEnv "Py_BuildValue" [(.str "(O(OOOO))"), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1, ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "value"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "expression"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "conversion"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "format_spec")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1

theorem c_Objects_interpolationobject_c_interpolation_reduce_L129_thm : c_Objects_interpolationobject_c_interpolation_reduce_L129_spec := by unfold c_Objects_interpolationobject_c_interpolation_reduce_L129_spec c_Objects_interpolationobject_c_interpolation_reduce_L129_fn; c_wp

/-- Mirror of `Objects/interpolationobject.c:228-231` (`_PyInterpolation_GetValueRef`). -/
def c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_fn : CFunc :=
  { name := "_PyInterpolation_GetValueRef"
    pyFile := "Objects/interpolationobject.c"
    lineStart := 228
    lineEnd := 231
    params := ["interpolation"]
    body := (.ret (.call "_Py_NewRef" [(.field (.var "interpolation") "value")])) }

def c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_spec : Prop :=
  ∀ (h : CHeap) (o_interpolation : Nat),
    callCFuncRet c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_fn [(.ptr o_interpolation)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_interpolation "value")] h).1

theorem c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_thm : c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_spec := by unfold c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_spec c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_fn; c_wp

/-- Mirror of `Objects/namespaceobject.c:196-207` (`namespace_richcompare`). -/
def c_Objects_namespaceobject_c_namespace_richcompare_L196_fn : CFunc :=
  { name := "namespace_richcompare"
    pyFile := "Objects/namespaceobject.c"
    lineStart := 196
    lineEnd := 207
    params := ["self", "other", "op"]
    body := (.seq (.ifElse (.binop .and (.binop .and (.binop .or (.binop .eq (.var "op") (.int 2)) (.binop .eq (.var "op") (.int 3))) (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "_PyNamespace_Type"))])) (.call "PyObject_TypeCheck" [(.var "other"), (.unop .addr (.var "_PyNamespace_Type"))])) (.ret (.call "PyObject_RichCompare" [(.field (.var "self") "ns_dict"), (.field (.var "other") "ns_dict"), (.var "op")])) .nop) (.ret (.unop .addr (.var "_Py_NotImplementedStruct")))) }

def c_Objects_namespaceobject_c_namespace_richcompare_L196_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_other : Nat) (a_op : CVal),
    (((evalBinOp .and (evalBinOp .and (evalBinOp .or (evalBinOp .eq a_op (.int 2)) (evalBinOp .eq a_op (.int 3))) (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).1) (defaultCEnv "PyObject_TypeCheck" [(.ptr o_other), (evalUnOp .addr .null)] (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).2).1)).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_richcompare_L196_fn [(.ptr o_self), (.ptr o_other), a_op] h = (defaultCEnv "PyObject_RichCompare" [((defaultCEnv "PyObject_TypeCheck" [(.ptr o_other), (evalUnOp .addr .null)] (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).2).2.fields o_self "ns_dict"), ((defaultCEnv "PyObject_TypeCheck" [(.ptr o_other), (evalUnOp .addr .null)] (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).2).2.fields o_other "ns_dict"), a_op] (defaultCEnv "PyObject_TypeCheck" [(.ptr o_other), (evalUnOp .addr .null)] (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .or (evalBinOp .eq a_op (.int 2)) (evalBinOp .eq a_op (.int 3))) (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).1) (defaultCEnv "PyObject_TypeCheck" [(.ptr o_other), (evalUnOp .addr .null)] (defaultCEnv "PyObject_TypeCheck" [(.ptr o_self), (evalUnOp .addr .null)] h).2).1)).truthy = false → (callCFuncRet c_Objects_namespaceobject_c_namespace_richcompare_L196_fn [(.ptr o_self), (.ptr o_other), a_op] h = (evalUnOp .addr .null)))

theorem c_Objects_namespaceobject_c_namespace_richcompare_L196_thm : c_Objects_namespaceobject_c_namespace_richcompare_L196_spec := by unfold c_Objects_namespaceobject_c_namespace_richcompare_L196_spec c_Objects_namespaceobject_c_namespace_richcompare_L196_fn; c_wp

/-- Mirror of `Objects/namespaceobject.c:213-224` (`namespace_reduce`). -/
def c_Objects_namespaceobject_c_namespace_reduce_L213_fn : CFunc :=
  { name := "namespace_reduce"
    pyFile := "Objects/namespaceobject.c"
    lineStart := 213
    lineEnd := 224
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "ns" (.var "op")) (.seq (.callAssign "args" "PyTuple_New" [(.int 0)]) (.seq (.ifElse (.unop .not (.var "args")) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyTuple_Pack" [(.int 3), (.call "_Py_TYPE_impl" [(.var "ns")]), (.var "args"), (.field (.var "ns") "ns_dict")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "result"))))))) }

def c_Objects_namespaceobject_c_namespace_reduce_L213_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_ignored : CVal),
    (((evalUnOp .not (defaultCEnv "PyTuple_New" [(.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_namespaceobject_c_namespace_reduce_L213_fn [(.ptr o_op), a__unused_ignored] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyTuple_New" [(.int 0)] h).1)).truthy = false → (callCFuncRet c_Objects_namespaceobject_c_namespace_reduce_L213_fn [(.ptr o_op), a__unused_ignored] h = (defaultCEnv "PyTuple_Pack" [(.int 3), (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] (defaultCEnv "PyTuple_New" [(.int 0)] h).2).1, (defaultCEnv "PyTuple_New" [(.int 0)] h).1, ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] (defaultCEnv "PyTuple_New" [(.int 0)] h).2).2.fields o_op "ns_dict")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] (defaultCEnv "PyTuple_New" [(.int 0)] h).2).2).1))

theorem c_Objects_namespaceobject_c_namespace_reduce_L213_thm : c_Objects_namespaceobject_c_namespace_reduce_L213_spec := by unfold c_Objects_namespaceobject_c_namespace_reduce_L213_spec c_Objects_namespaceobject_c_namespace_reduce_L213_fn; c_wp

/-- Mirror of `Modules/_zoneinfo.c:480-491` (`zoneinfo_ZoneInfo_no_cache_impl`). -/
def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_fn : CFunc :=
  { name := "zoneinfo_ZoneInfo_no_cache_impl"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 480
    lineEnd := 491
    params := ["type", "cls", "key"]
    body := (.seq (.callAssign "state" "zoneinfo_get_state_by_cls" [(.var "cls")]) (.seq (.callAssign "out" "zoneinfo_new_instance" [(.var "state"), (.var "type"), (.var "key")]) (.seq (.ifElse (.binop .ne (.var "out") (.int 0)) (.assignField (.var "out") "source" (.var "SOURCE_NOCACHE")) .nop) (.ret (.var "out"))))) }

def c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_key : CVal),
    (((evalBinOp .ne (defaultCEnv "zoneinfo_new_instance" [(defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).1, a_type, a_key] (defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_fn [a_type, a_cls, a_key] h = (defaultCEnv "zoneinfo_new_instance" [(defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).1, a_type, a_key] (defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "zoneinfo_new_instance" [(defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).1, a_type, a_key] (defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_fn [a_type, a_cls, a_key] h = (defaultCEnv "zoneinfo_new_instance" [(defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).1, a_type, a_key] (defaultCEnv "zoneinfo_get_state_by_cls" [a_cls] h).2).1))

theorem c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_thm : c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_spec c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_fn; c_wp

/-- Mirror of `Modules/_zoneinfo.c:777-784` (`zoneinfo_str`). -/
def c_Modules__zoneinfo_c_zoneinfo_str_L777_fn : CFunc :=
  { name := "zoneinfo_str"
    pyFile := "Modules/_zoneinfo.c"
    lineStart := 777
    lineEnd := 784
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .ne (.field (.var "self") "key") (.unop .addr (.opaque "Py_None" []))) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "key")])) .nop) (.ret (.call "zoneinfo_repr" [(.var "op")])))) }

def c_Modules__zoneinfo_c_zoneinfo_str_L777_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .ne (h.fields o_op "key") (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_str_L777_fn [(.ptr o_op)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_op "key")] h).1)) ∧
    (((evalBinOp .ne (h.fields o_op "key") (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules__zoneinfo_c_zoneinfo_str_L777_fn [(.ptr o_op)] h = (defaultCEnv "zoneinfo_repr" [(.ptr o_op)] h).1))

theorem c_Modules__zoneinfo_c_zoneinfo_str_L777_thm : c_Modules__zoneinfo_c_zoneinfo_str_L777_spec := by unfold c_Modules__zoneinfo_c_zoneinfo_str_L777_spec c_Modules__zoneinfo_c_zoneinfo_str_L777_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-zstd-zstddict-c-zstd-ZstdDict-as-digested-dict-get-impl-L173"
    pyFile := "Modules/_zstd/zstddict.c"
    pyFns := ["_zstd_ZstdDict_as_digested_dict_get_impl"]
    statement := "_zstd_ZstdDict_as_digested_dict_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/zstddict.c:173-177"
    status := .proven
    prop := ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_spec
    thm := some ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_digested_dict_get_impl_L173_thm },
  { id := "c-wp-Modules-zstd-zstddict-c-zstd-ZstdDict-as-undigested-dict-get-impl-L196"
    pyFile := "Modules/_zstd/zstddict.c"
    pyFns := ["_zstd_ZstdDict_as_undigested_dict_get_impl"]
    statement := "_zstd_ZstdDict_as_undigested_dict_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/zstddict.c:196-200"
    status := .proven
    prop := ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_spec
    thm := some ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_undigested_dict_get_impl_L196_thm },
  { id := "c-wp-Modules-zstd-zstddict-c-zstd-ZstdDict-as-prefix-get-impl-L219"
    pyFile := "Modules/_zstd/zstddict.c"
    pyFns := ["_zstd_ZstdDict_as_prefix_get_impl"]
    statement := "_zstd_ZstdDict_as_prefix_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/zstddict.c:219-223"
    status := .proven
    prop := ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_spec
    thm := some ``c_Modules__zstd_zstddict_c__zstd_ZstdDict_as_prefix_get_impl_L219_thm },
  { id := "c-wp-Modules-zstd-zstddict-c-ZstdDict-length-L234"
    pyFile := "Modules/_zstd/zstddict.c"
    pyFns := ["ZstdDict_length"]
    statement := "ZstdDict_length satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/zstddict.c:234-238"
    status := .proven
    prop := ``c_Modules__zstd_zstddict_c_ZstdDict_length_L234_spec
    thm := some ``c_Modules__zstd_zstddict_c_ZstdDict_length_L234_thm },
  { id := "c-wp-Objects-cellobject-c-PyCell-Get-L56"
    pyFile := "Objects/cellobject.c"
    pyFns := ["PyCell_Get"]
    statement := "PyCell_Get satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/cellobject.c:56-63"
    status := .proven
    prop := ``c_Objects_cellobject_c_PyCell_Get_L56_spec
    thm := some ``c_Objects_cellobject_c_PyCell_Get_L56_thm },
  { id := "c-wp-Objects-cellobject-c-PyCell-Set-L66"
    pyFile := "Objects/cellobject.c"
    pyFns := ["PyCell_Set"]
    statement := "PyCell_Set satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/cellobject.c:66-74"
    status := .proven
    prop := ``c_Objects_cellobject_c_PyCell_Set_L66_spec
    thm := some ``c_Objects_cellobject_c_PyCell_Set_L66_thm },
  { id := "c-wp-Objects-cellobject-c-cell-repr-L118"
    pyFile := "Objects/cellobject.c"
    pyFns := ["cell_repr"]
    statement := "cell_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/cellobject.c:118-128"
    status := .proven
    prop := ``c_Objects_cellobject_c_cell_repr_L118_spec
    thm := some ``c_Objects_cellobject_c_cell_repr_L118_thm },
  { id := "c-wp-Objects-cellobject-c-cell-get-contents-L147"
    pyFile := "Objects/cellobject.c"
    pyFns := ["cell_get_contents"]
    statement := "cell_get_contents satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/cellobject.c:147-156"
    status := .proven
    prop := ``c_Objects_cellobject_c_cell_get_contents_L147_spec
    thm := some ``c_Objects_cellobject_c_cell_get_contents_L147_thm },
  { id := "c-wp-Parser-string-parser-c-PyPegen-decode-string-L242"
    pyFile := "Parser/string_parser.c"
    pyFns := ["_PyPegen_decode_string"]
    statement := "_PyPegen_decode_string satisfies exact postconditions on all 2 branch path(s)"
    source := "Parser/string_parser.c:242-248"
    status := .proven
    prop := ``c_Parser_string_parser_c__PyPegen_decode_string_L242_spec
    thm := some ``c_Parser_string_parser_c__PyPegen_decode_string_L242_thm },
  { id := "c-wp-Parser-tokenizer-string-tokenizer-c-buf-getc-L31"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    pyFns := ["buf_getc"]
    statement := "buf_getc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Parser/tokenizer/string_tokenizer.c:31-33"
    status := .proven
    prop := ``c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_spec
    thm := some ``c_Parser_tokenizer_string_tokenizer_c_buf_getc_L31_thm },
  { id := "c-wp-Parser-tokenizer-string-tokenizer-c-buf-ungetc-L37"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    pyFns := ["buf_ungetc"]
    statement := "buf_ungetc satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Parser/tokenizer/string_tokenizer.c:37-40"
    status := .proven
    prop := ``c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_spec
    thm := some ``c_Parser_tokenizer_string_tokenizer_c_buf_ungetc_L37_thm },
  { id := "c-wp-Parser-tokenizer-string-tokenizer-c-buf-setreadl-L45"
    pyFile := "Parser/tokenizer/string_tokenizer.c"
    pyFns := ["buf_setreadl"]
    statement := "buf_setreadl satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Parser/tokenizer/string_tokenizer.c:45-48"
    status := .proven
    prop := ``c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_spec
    thm := some ``c_Parser_tokenizer_string_tokenizer_c_buf_setreadl_L45_thm },
  { id := "c-wp-Python-lock-c-Py-yield-L44"
    pyFile := "Python/lock.c"
    pyFns := ["_Py_yield"]
    statement := "_Py_yield satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/lock.c:44-51"
    status := .proven
    prop := ``c_Python_lock_c__Py_yield_L44_spec
    thm := some ``c_Python_lock_c__Py_yield_L44_thm },
  { id := "c-wp-Python-lock-c-PyEvent-IsSet-L277"
    pyFile := "Python/lock.c"
    pyFns := ["_PyEvent_IsSet"]
    statement := "_PyEvent_IsSet satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/lock.c:277-281"
    status := .proven
    prop := ``c_Python_lock_c__PyEvent_IsSet_L277_spec
    thm := some ``c_Python_lock_c__PyEvent_IsSet_L277_thm },
  { id := "c-wp-Python-lock-c-PyEvent-Notify-L284"
    pyFile := "Python/lock.c"
    pyFns := ["_PyEvent_Notify"]
    statement := "_PyEvent_Notify satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/lock.c:284-299"
    status := .proven
    prop := ``c_Python_lock_c__PyEvent_Notify_L284_spec
    thm := some ``c_Python_lock_c__PyEvent_Notify_L284_thm },
  { id := "c-wp-Python-pyarena-c-PyArena-Free-L154"
    pyFile := "Python/pyarena.c"
    pyFns := ["_PyArena_Free"]
    statement := "_PyArena_Free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pyarena.c:154-174"
    status := .proven
    prop := ``c_Python_pyarena_c__PyArena_Free_L154_spec
    thm := some ``c_Python_pyarena_c__PyArena_Free_L154_thm },
  { id := "c-wp-Python-pyarena-c-PyArena-AddPyObject-L200"
    pyFile := "Python/pyarena.c"
    pyFns := ["_PyArena_AddPyObject"]
    statement := "_PyArena_AddPyObject satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pyarena.c:200-207"
    status := .proven
    prop := ``c_Python_pyarena_c__PyArena_AddPyObject_L200_spec
    thm := some ``c_Python_pyarena_c__PyArena_AddPyObject_L200_thm },
  { id := "c-wp-Modules-io-stringio-c-io-StringIO-readline-impl-L399"
    pyFile := "Modules/_io/stringio.c"
    pyFns := ["_io_StringIO_readline_impl"]
    statement := "_io_StringIO_readline_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/stringio.c:399-407"
    status := .proven
    prop := ``c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_spec
    thm := some ``c_Modules__io_stringio_c__io_StringIO_readline_impl_L399_thm },
  { id := "c-wp-Objects-enumobject-c-enum-reduce-L275"
    pyFile := "Objects/enumobject.c"
    pyFns := ["enum_reduce"]
    statement := "enum_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/enumobject.c:275-289"
    status := .proven
    prop := ``c_Objects_enumobject_c_enum_reduce_L275_spec
    thm := some ``c_Objects_enumobject_c_enum_reduce_L275_thm },
  { id := "c-wp-Objects-enumobject-c-reversed-reduce-L486"
    pyFile := "Objects/enumobject.c"
    pyFns := ["reversed_reduce"]
    statement := "reversed_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/enumobject.c:486-496"
    status := .proven
    prop := ``c_Objects_enumobject_c_reversed_reduce_L486_spec
    thm := some ``c_Objects_enumobject_c_reversed_reduce_L486_thm },
  { id := "c-wp-Objects-sentinelobject-c-sentinel-new-impl-L76"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["sentinel_new_impl"]
    statement := "sentinel_new_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/sentinelobject.c:76-90"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_sentinel_new_impl_L76_spec
    thm := some ``c_Objects_sentinelobject_c_sentinel_new_impl_L76_thm },
  { id := "c-wp-Objects-sentinelobject-c-sentinel-repr-L153"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["sentinel_repr"]
    statement := "sentinel_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/sentinelobject.c:153-160"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_sentinel_repr_L153_spec
    thm := some ``c_Objects_sentinelobject_c_sentinel_repr_L153_thm },
  { id := "c-wp-Objects-sentinelobject-c-sentinel-copy-L163"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["sentinel_copy"]
    statement := "sentinel_copy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sentinelobject.c:163-166"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_sentinel_copy_L163_spec
    thm := some ``c_Objects_sentinelobject_c_sentinel_copy_L163_thm },
  { id := "c-wp-Objects-sentinelobject-c-sentinel-deepcopy-L169"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["sentinel_deepcopy"]
    statement := "sentinel_deepcopy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sentinelobject.c:169-172"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_sentinel_deepcopy_L169_spec
    thm := some ``c_Objects_sentinelobject_c_sentinel_deepcopy_L169_thm },
  { id := "c-wp-Objects-sentinelobject-c-sentinel-reduce-L175"
    pyFile := "Objects/sentinelobject.c"
    pyFns := ["sentinel_reduce"]
    statement := "sentinel_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/sentinelobject.c:175-179"
    status := .proven
    prop := ``c_Objects_sentinelobject_c_sentinel_reduce_L175_spec
    thm := some ``c_Objects_sentinelobject_c_sentinel_reduce_L175_thm },
  { id := "c-wp-Python-frame-c-PyFrame-MakeAndSetFrameObject-L21"
    pyFile := "Python/frame.c"
    pyFns := ["_PyFrame_MakeAndSetFrameObject"]
    statement := "_PyFrame_MakeAndSetFrameObject satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/frame.c:21-45"
    status := .proven
    prop := ``c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_spec
    thm := some ``c_Python_frame_c__PyFrame_MakeAndSetFrameObject_L21_thm },
  { id := "c-wp-Python-frame-c-PyUnstable-InterpreterFrame-GetCode-L133"
    pyFile := "Python/frame.c"
    pyFns := ["PyUnstable_InterpreterFrame_GetCode"]
    statement := "PyUnstable_InterpreterFrame_GetCode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/frame.c:133-136"
    status := .proven
    prop := ``c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_spec
    thm := some ``c_Python_frame_c_PyUnstable_InterpreterFrame_GetCode_L133_thm },
  { id := "c-wp-Python-frame-c-PyUnstable-InterpreterFrame-GetLasti-L141"
    pyFile := "Python/frame.c"
    pyFns := ["PyUnstable_InterpreterFrame_GetLasti"]
    statement := "PyUnstable_InterpreterFrame_GetLasti satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/frame.c:141-144"
    status := .proven
    prop := ``c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_spec
    thm := some ``c_Python_frame_c_PyUnstable_InterpreterFrame_GetLasti_L141_thm },
  { id := "c-wp-Objects-cellobject-c-cell-set-contents-L159"
    pyFile := "Objects/cellobject.c"
    pyFns := ["cell_set_contents"]
    statement := "cell_set_contents satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/cellobject.c:159-165"
    status := .proven
    prop := ``c_Objects_cellobject_c_cell_set_contents_L159_spec
    thm := some ``c_Objects_cellobject_c_cell_set_contents_L159_thm },
  { id := "c-wp-Objects-interpolationobject-c-interpolation-reduce-L129"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["interpolation_reduce"]
    statement := "interpolation_reduce satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/interpolationobject.c:129-135"
    status := .proven
    prop := ``c_Objects_interpolationobject_c_interpolation_reduce_L129_spec
    thm := some ``c_Objects_interpolationobject_c_interpolation_reduce_L129_thm },
  { id := "c-wp-Objects-interpolationobject-c-PyInterpolation-GetValueRef-L228"
    pyFile := "Objects/interpolationobject.c"
    pyFns := ["_PyInterpolation_GetValueRef"]
    statement := "_PyInterpolation_GetValueRef satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/interpolationobject.c:228-231"
    status := .proven
    prop := ``c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_spec
    thm := some ``c_Objects_interpolationobject_c__PyInterpolation_GetValueRef_L228_thm },
  { id := "c-wp-Objects-namespaceobject-c-namespace-richcompare-L196"
    pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "namespace_richcompare satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/namespaceobject.c:196-207"
    status := .proven
    prop := ``c_Objects_namespaceobject_c_namespace_richcompare_L196_spec
    thm := some ``c_Objects_namespaceobject_c_namespace_richcompare_L196_thm },
  { id := "c-wp-Objects-namespaceobject-c-namespace-reduce-L213"
    pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_reduce"]
    statement := "namespace_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/namespaceobject.c:213-224"
    status := .proven
    prop := ``c_Objects_namespaceobject_c_namespace_reduce_L213_spec
    thm := some ``c_Objects_namespaceobject_c_namespace_reduce_L213_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-ZoneInfo-no-cache-impl-L480"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_ZoneInfo_no_cache_impl"]
    statement := "zoneinfo_ZoneInfo_no_cache_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zoneinfo.c:480-491"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_ZoneInfo_no_cache_impl_L480_thm },
  { id := "c-wp-Modules-zoneinfo-c-zoneinfo-str-L777"
    pyFile := "Modules/_zoneinfo.c"
    pyFns := ["zoneinfo_str"]
    statement := "zoneinfo_str satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zoneinfo.c:777-784"
    status := .proven
    prop := ``c_Modules__zoneinfo_c_zoneinfo_str_L777_spec
    thm := some ``c_Modules__zoneinfo_c_zoneinfo_str_L777_thm }
]

end PyLean.CWP.CWave3b
