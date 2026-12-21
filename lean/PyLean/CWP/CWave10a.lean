import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave10a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_io/textio.c:813-817` (`utf16be_encode`). -/
def c_Modules__io_textio_c_utf16be_encode_L813_fn : CFunc :=
  { name := "utf16be_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 813
    lineEnd := 817
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_EncodeUTF16" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")]), (.int 1)]))) }

def c_Modules__io_textio_c_utf16be_encode_L813_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_utf16be_encode_L813_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_EncodeUTF16" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1, (.int 1)] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_utf16be_encode_L813_thm : c_Modules__io_textio_c_utf16be_encode_L813_spec := by unfold c_Modules__io_textio_c_utf16be_encode_L813_spec c_Modules__io_textio_c_utf16be_encode_L813_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:820-824` (`utf16le_encode`). -/
def c_Modules__io_textio_c_utf16le_encode_L820_fn : CFunc :=
  { name := "utf16le_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 820
    lineEnd := 824
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_EncodeUTF16" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")]), (.unop .neg (.int 1))]))) }

def c_Modules__io_textio_c_utf16le_encode_L820_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_utf16le_encode_L820_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_EncodeUTF16" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1, (evalUnOp .neg (.int 1))] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_utf16le_encode_L820_thm : c_Modules__io_textio_c_utf16le_encode_L820_spec := by unfold c_Modules__io_textio_c_utf16le_encode_L820_spec c_Modules__io_textio_c_utf16le_encode_L820_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:827-839` (`utf16_encode`). -/
def c_Modules__io_textio_c_utf16_encode_L827_fn : CFunc :=
  { name := "utf16_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 827
    lineEnd := 839
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "encoding_start_of_stream")) (.ret (.call "utf16le_encode" [(.var "op"), (.var "text")])) .nop) (.ret (.call "_PyUnicode_EncodeUTF16" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")]), (.int 0)])))) }

def c_Modules__io_textio_c_utf16_encode_L827_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    (((evalUnOp .not (h.fields o_op "encoding_start_of_stream"))).truthy = true → (callCFuncRet c_Modules__io_textio_c_utf16_encode_L827_fn [(.ptr o_op), a_text] h = (defaultCEnv "utf16le_encode" [(.ptr o_op), a_text] h).1)) ∧
    (((evalUnOp .not (h.fields o_op "encoding_start_of_stream"))).truthy = false → (callCFuncRet c_Modules__io_textio_c_utf16_encode_L827_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_EncodeUTF16" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1, (.int 0)] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1))

theorem c_Modules__io_textio_c_utf16_encode_L827_thm : c_Modules__io_textio_c_utf16_encode_L827_spec := by unfold c_Modules__io_textio_c_utf16_encode_L827_spec c_Modules__io_textio_c_utf16_encode_L827_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:842-846` (`utf32be_encode`). -/
def c_Modules__io_textio_c_utf32be_encode_L842_fn : CFunc :=
  { name := "utf32be_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 842
    lineEnd := 846
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_EncodeUTF32" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")]), (.int 1)]))) }

def c_Modules__io_textio_c_utf32be_encode_L842_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_utf32be_encode_L842_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_EncodeUTF32" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1, (.int 1)] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_utf32be_encode_L842_thm : c_Modules__io_textio_c_utf32be_encode_L842_spec := by unfold c_Modules__io_textio_c_utf32be_encode_L842_spec c_Modules__io_textio_c_utf32be_encode_L842_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:849-853` (`utf32le_encode`). -/
def c_Modules__io_textio_c_utf32le_encode_L849_fn : CFunc :=
  { name := "utf32le_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 849
    lineEnd := 853
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_EncodeUTF32" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")]), (.unop .neg (.int 1))]))) }

def c_Modules__io_textio_c_utf32le_encode_L849_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_utf32le_encode_L849_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_EncodeUTF32" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1, (evalUnOp .neg (.int 1))] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_utf32le_encode_L849_thm : c_Modules__io_textio_c_utf32le_encode_L849_spec := by unfold c_Modules__io_textio_c_utf32le_encode_L849_spec c_Modules__io_textio_c_utf32le_encode_L849_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:856-868` (`utf32_encode`). -/
def c_Modules__io_textio_c_utf32_encode_L856_fn : CFunc :=
  { name := "utf32_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 856
    lineEnd := 868
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "encoding_start_of_stream")) (.ret (.call "utf32le_encode" [(.var "op"), (.var "text")])) .nop) (.ret (.call "_PyUnicode_EncodeUTF32" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")]), (.int 0)])))) }

def c_Modules__io_textio_c_utf32_encode_L856_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    (((evalUnOp .not (h.fields o_op "encoding_start_of_stream"))).truthy = true → (callCFuncRet c_Modules__io_textio_c_utf32_encode_L856_fn [(.ptr o_op), a_text] h = (defaultCEnv "utf32le_encode" [(.ptr o_op), a_text] h).1)) ∧
    (((evalUnOp .not (h.fields o_op "encoding_start_of_stream"))).truthy = false → (callCFuncRet c_Modules__io_textio_c_utf32_encode_L856_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_EncodeUTF32" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1, (.int 0)] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1))

theorem c_Modules__io_textio_c_utf32_encode_L856_thm : c_Modules__io_textio_c_utf32_encode_L856_spec := by unfold c_Modules__io_textio_c_utf32_encode_L856_spec c_Modules__io_textio_c_utf32_encode_L856_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:871-875` (`utf8_encode`). -/
def c_Modules__io_textio_c_utf8_encode_L871_fn : CFunc :=
  { name := "utf8_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 871
    lineEnd := 875
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_AsUTF8String" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")])]))) }

def c_Modules__io_textio_c_utf8_encode_L871_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_utf8_encode_L871_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_AsUTF8String" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_utf8_encode_L871_thm : c_Modules__io_textio_c_utf8_encode_L871_spec := by unfold c_Modules__io_textio_c_utf8_encode_L871_spec c_Modules__io_textio_c_utf8_encode_L871_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:878-882` (`latin1_encode`). -/
def c_Modules__io_textio_c_latin1_encode_L878_fn : CFunc :=
  { name := "latin1_encode"
    pyFile := "Modules/_io/textio.c"
    lineStart := 878
    lineEnd := 882
    params := ["op", "text"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "_PyUnicode_AsLatin1String" [(.var "text"), (.call "PyUnicode_AsUTF8" [(.field (.var "self") "errors")])]))) }

def c_Modules__io_textio_c_latin1_encode_L878_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_text : CVal),
    callCFuncRet c_Modules__io_textio_c_latin1_encode_L878_fn [(.ptr o_op), a_text] h = (defaultCEnv "_PyUnicode_AsLatin1String" [a_text, (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).1] (defaultCEnv "PyUnicode_AsUTF8" [(h.fields o_op "errors")] h).2).1

theorem c_Modules__io_textio_c_latin1_encode_L878_thm : c_Modules__io_textio_c_latin1_encode_L878_spec := by unfold c_Modules__io_textio_c_latin1_encode_L878_spec c_Modules__io_textio_c_latin1_encode_L878_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:886-889` (`is_asciicompat_encoding`). -/
def c_Modules__io_textio_c_is_asciicompat_encoding_L886_fn : CFunc :=
  { name := "is_asciicompat_encoding"
    pyFile := "Modules/_io/textio.c"
    lineStart := 886
    lineEnd := 889
    params := ["f"]
    body := (.ret (.binop .or (.binop .or (.binop .eq (.var "f") (.var "ascii_encode")) (.binop .eq (.var "f") (.var "latin1_encode"))) (.binop .eq (.var "f") (.var "utf8_encode")))) }

def c_Modules__io_textio_c_is_asciicompat_encoding_L886_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal),
    callCFuncRet c_Modules__io_textio_c_is_asciicompat_encoding_L886_fn [a_f] h = (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_f .null) (evalBinOp .eq a_f .null)) (evalBinOp .eq a_f .null))

theorem c_Modules__io_textio_c_is_asciicompat_encoding_L886_thm : c_Modules__io_textio_c_is_asciicompat_encoding_L886_spec := by unfold c_Modules__io_textio_c_is_asciicompat_encoding_L886_spec c_Modules__io_textio_c_is_asciicompat_encoding_L886_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:1341-1353` (`convert_optional_bool`). -/
def c_Modules__io_textio_c_convert_optional_bool_L1341_fn : CFunc :=
  { name := "convert_optional_bool"
    pyFile := "Modules/_io/textio.c"
    lineStart := 1341
    lineEnd := 1353
    params := ["obj", "default_value"]
    body := (.seq (.ifElse (.binop .eq (.var "obj") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "v" (.var "default_value")) (.seq (.callAssign "v" "PyLong_AsLong" [(.var "obj")]) (.ifElse (.binop .and (.binop .eq (.var "v") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop))) (.ret (.binop .ne (.var "v") (.int 0)))) }

def c_Modules__io_textio_c_convert_optional_bool_L1341_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_default_value : CVal),
    (((evalBinOp .eq a_obj (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__io_textio_c_convert_optional_bool_L1341_fn [a_obj, a_default_value] h = (evalBinOp .ne a_default_value (.int 0)))) ∧
    (((evalBinOp .eq a_obj (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLong" [a_obj] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLong" [a_obj] h).2).1)).truthy = true → (callCFuncRet c_Modules__io_textio_c_convert_optional_bool_L1341_fn [a_obj, a_default_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_obj (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "PyLong_AsLong" [a_obj] h).1 (evalUnOp .neg (.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsLong" [a_obj] h).2).1)).truthy = false → (callCFuncRet c_Modules__io_textio_c_convert_optional_bool_L1341_fn [a_obj, a_default_value] h = (evalBinOp .ne (defaultCEnv "PyLong_AsLong" [a_obj] h).1 (.int 0))))

theorem c_Modules__io_textio_c_convert_optional_bool_L1341_thm : c_Modules__io_textio_c_convert_optional_bool_L1341_spec := by unfold c_Modules__io_textio_c_convert_optional_bool_L1341_spec c_Modules__io_textio_c_convert_optional_bool_L1341_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:1634-1649` (`_io_TextIOWrapper_detach_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_fn : CFunc :=
  { name := "_io_TextIOWrapper_detach_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 1634
    lineEnd := 1649
    params := ["self"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "buffer" "buffer_access_safe" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "self") "buffer"))])) (.seq (.assignField (.var "self") "detached" (.int 1)) (.ret (.var "buffer"))))))) }

def c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [(.ptr o_self)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [(.ptr o_self)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "buffer_access_safe" [(.ptr o_self)] (defaultCEnv "_PyFile_Flush" [(.ptr o_self)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyFile_Flush" [(.ptr o_self)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "buffer_access_safe" [(.ptr o_self)] (defaultCEnv "_PyFile_Flush" [(.ptr o_self)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_fn [(.ptr o_self)] h = (defaultCEnv "buffer_access_safe" [(.ptr o_self)] (defaultCEnv "_PyFile_Flush" [(.ptr o_self)] h).2).1))

theorem c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_thm : c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_spec c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:1895-1899` (`textiowrapper_set_decoded_chars`). -/
def c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_fn : CFunc :=
  { name := "textiowrapper_set_decoded_chars"
    pyFile := "Modules/_io/textio.c"
    lineStart := 1895
    lineEnd := 1899
    params := ["self", "chars"]
    body := (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "decoded_chars")), (.var "chars")])) (.assignField (.var "self") "decoded_chars_used" (.int 0))) }

def c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_chars : CVal),
    (callCFuncHeap c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_fn [(.ptr o_self), a_chars] h).fields = (((defaultCEnv "__cwp_Py_XSETREF" [(evalUnOp .addr (h.fields o_self "decoded_chars")), a_chars] h).2.setField o_self "decoded_chars_used" (.int 0))).fields ∧
    (callCFuncHeap c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_fn [(.ptr o_self), a_chars] h).exc = (((defaultCEnv "__cwp_Py_XSETREF" [(evalUnOp .addr (h.fields o_self "decoded_chars")), a_chars] h).2.setField o_self "decoded_chars_used" (.int 0))).exc

theorem c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_thm : c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_spec := by unfold c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_spec c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:2456-2461` (`_io_TextIOWrapper_readline_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn : CFunc :=
  { name := "_io_TextIOWrapper_readline_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 2456
    lineEnd := 2461
    params := ["self", "size"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "detached") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "underlying buffer has been detached")])) (.ret (.int 0))) .nop) (.ret (.call "_textiowrapper_readline" [(.var "self"), (.var "size")])))) }

def c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_size : CVal),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn [(.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn [(.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn [(.ptr o_self), a_size] h = (defaultCEnv "_textiowrapper_readline" [(.ptr o_self), a_size] h).1))

theorem c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_thm : c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_spec c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:2588-2593` (`_textiowrapper_encoder_setstate`). -/
def c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_fn : CFunc :=
  { name := "_textiowrapper_encoder_setstate"
    pyFile := "Modules/_io/textio.c"
    lineStart := 2588
    lineEnd := 2593
    params := ["self", "cookie"]
    body := (.ret (.call "_textiowrapper_encoder_reset" [(.var "self"), (.binop .and (.binop .eq (.field (.var "cookie") "start_pos") (.int 0)) (.binop .eq (.field (.var "cookie") "dec_flags") (.int 0)))])) }

def c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_cookie : Nat),
    callCFuncRet c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_fn [a_self, (.ptr o_cookie)] h = (defaultCEnv "_textiowrapper_encoder_reset" [a_self, (evalBinOp .and (evalBinOp .eq (h.fields o_cookie "start_pos") (.int 0)) (evalBinOp .eq (h.fields o_cookie "dec_flags") (.int 0)))] h).1

theorem c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_thm : c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_spec := by unfold c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_spec c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:3322-3329` (`textiowrapper_iternext`). -/
def c_Modules__io_textio_c_textiowrapper_iternext_L3322_fn : CFunc :=
  { name := "textiowrapper_iternext"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3322
    lineEnd := 3329
    params := ["op"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "op")])) (.seq (.callAssign "result" "textiowrapper_iternext_lock_held" [(.var "op")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "result"))))) }

def c_Modules__io_textio_c_textiowrapper_iternext_L3322_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Modules__io_textio_c_textiowrapper_iternext_L3322_fn [a_op] h = (defaultCEnv "textiowrapper_iternext_lock_held" [a_op] h).1

theorem c_Modules__io_textio_c_textiowrapper_iternext_L3322_thm : c_Modules__io_textio_c_textiowrapper_iternext_L3322_spec := by unfold c_Modules__io_textio_c_textiowrapper_iternext_L3322_spec c_Modules__io_textio_c_textiowrapper_iternext_L3322_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:3394-3399` (`_io_TextIOWrapper_errors_get_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_fn : CFunc :=
  { name := "_io_TextIOWrapper_errors_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3394
    lineEnd := 3399
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "errors")]))) }

def c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "errors")] h).1))

theorem c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_thm : c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_spec c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:3408-3413` (`_io_TextIOWrapper__CHUNK_SIZE_get_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn : CFunc :=
  { name := "_io_TextIOWrapper__CHUNK_SIZE_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3408
    lineEnd := 3413
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "detached") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "underlying buffer has been detached")])) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromSsize_t" [(.field (.var "self") "chunk_size")])))) }

def c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → ((h.fields o_self "detached")).truthy = false → (callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromSsize_t" [(h.fields o_self "chunk_size")] h).1))

theorem c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_thm : c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_spec c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_fn; c_wp

/-- Mirror of `Modules/_io/textio.c:3446-3450` (`_io_TextIOWrapper_buffer_get_impl`). -/
def c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_fn : CFunc :=
  { name := "_io_TextIOWrapper_buffer_get_impl"
    pyFile := "Modules/_io/textio.c"
    lineStart := 3446
    lineEnd := 3450
    params := ["self"]
    body := (.ret (.call "buffer_access_safe" [(.var "self")])) }

def c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_fn [a_self] h = (defaultCEnv "buffer_access_safe" [a_self] h).1

theorem c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_thm : c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_spec := by unfold c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_spec c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_fn; c_wp

/-- Mirror of `Objects/abstract.c:24-28` (`type_error`). -/
def c_Objects_abstract_c_type_error_L24_fn : CFunc :=
  { name := "type_error"
    pyFile := "Objects/abstract.c"
    lineStart := 24
    lineEnd := 28
    params := ["msg", "obj"]
    body := (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.var "msg"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.int 0))) }

def c_Objects_abstract_c_type_error_L24_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (a_obj : CVal),
    (callCFuncHeap c_Objects_abstract_c_type_error_L24_fn [a_msg, a_obj] h).exc.isSome = true ∧
    callCFuncRet c_Objects_abstract_c_type_error_L24_fn [a_msg, a_obj] h = (.int 0)

theorem c_Objects_abstract_c_type_error_L24_thm : c_Objects_abstract_c_type_error_L24_spec := by unfold c_Objects_abstract_c_type_error_L24_spec c_Objects_abstract_c_type_error_L24_fn; c_wp

/-- Mirror of `Objects/abstract.c:31-39` (`null_error`). -/
def c_Objects_abstract_c_null_error_L31_fn : CFunc :=
  { name := "null_error"
    pyFile := "Objects/abstract.c"
    lineStart := 31
    lineEnd := 39
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "null argument to internal routine")])) .nop) (.ret (.int 0)))) }

def c_Objects_abstract_c_null_error_L31_spec : Prop :=
  ∀ (h : CHeap),
    (((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = true → (callCFuncRet c_Objects_abstract_c_null_error_L31_fn [] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = false → (callCFuncRet c_Objects_abstract_c_null_error_L31_fn [] h = (.int 0)))

theorem c_Objects_abstract_c_null_error_L31_thm : c_Objects_abstract_c_null_error_L31_spec := by unfold c_Objects_abstract_c_null_error_L31_spec c_Objects_abstract_c_null_error_L31_fn; c_wp

/-- Mirror of `Objects/abstract.c:44-54` (`PyObject_Type`). -/
def c_Objects_abstract_c_PyObject_Type_L44_fn : CFunc :=
  { name := "PyObject_Type"
    pyFile := "Objects/abstract.c"
    lineStart := 44
    lineEnd := 54
    params := ["o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.callAssign "v" "_Py_TYPE_impl" [(.var "o")]) (.ret (.call "_Py_NewRef" [(.var "v")])))) }

def c_Objects_abstract_c_PyObject_Type_L44_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal),
    (((evalBinOp .eq a_o (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_Type_L44_fn [a_o] h = (defaultCEnv "null_error" [] h).1)) ∧
    (((evalBinOp .eq a_o (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_Type_L44_fn [a_o] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [a_o] h).1] (defaultCEnv "_Py_TYPE_impl" [a_o] h).2).1))

theorem c_Objects_abstract_c_PyObject_Type_L44_thm : c_Objects_abstract_c_PyObject_Type_L44_spec := by unfold c_Objects_abstract_c_PyObject_Type_L44_spec c_Objects_abstract_c_PyObject_Type_L44_fn; c_wp

/-- Mirror of `Objects/abstract.c:228-233` (`_PyMapping_GetOptionalItem2`). -/
def c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_fn : CFunc :=
  { name := "_PyMapping_GetOptionalItem2"
    pyFile := "Objects/abstract.c"
    lineStart := 228
    lineEnd := 233
    params := ["obj", "key", "err"]
    body := (.seq (.exprStmt (.call "PyMapping_GetOptionalItem" [(.var "obj"), (.var "key"), (.unop .addr (.var "result"))])) (.ret (.var "result"))) }

def c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_key : CVal) (a_err : CVal),
    callCFuncRet c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_fn [a_obj, a_key, a_err] h = .null

theorem c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_thm : c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_spec := by unfold c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_spec c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_fn; c_wp

/-- Mirror of `Objects/abstract.c:304-319` (`PyObject_DelItemString`). -/
def c_Objects_abstract_c_PyObject_DelItemString_L304_fn : CFunc :=
  { name := "PyObject_DelItemString"
    pyFile := "Objects/abstract.c"
    lineStart := 304
    lineEnd := 319
    params := ["o", "key"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "o") (.int 0)) (.binop .eq (.var "key") (.int 0))) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "okey" "PyUnicode_FromString" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "okey") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "PyObject_DelItem" [(.var "o"), (.var "okey")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "okey")])) (.ret (.var "ret"))))))) }

def c_Objects_abstract_c_PyObject_DelItemString_L304_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_key : CVal),
    (((evalBinOp .or (evalBinOp .eq a_o (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_DelItemString_L304_fn [a_o, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq a_o (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_DelItemString_L304_fn [a_o, a_key] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq a_o (.int 0)) (evalBinOp .eq a_key (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_key] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_DelItemString_L304_fn [a_o, a_key] h = (defaultCEnv "PyObject_DelItem" [a_o, (defaultCEnv "PyUnicode_FromString" [a_key] h).1] (defaultCEnv "PyUnicode_FromString" [a_key] h).2).1))

theorem c_Objects_abstract_c_PyObject_DelItemString_L304_thm : c_Objects_abstract_c_PyObject_DelItemString_L304_spec := by unfold c_Objects_abstract_c_PyObject_DelItemString_L304_spec c_Objects_abstract_c_PyObject_DelItemString_L304_fn; c_wp

/-- Mirror of `Objects/abstract.c:324-328` (`PyObject_CheckBuffer`). -/
def c_Objects_abstract_c_PyObject_CheckBuffer_L324_fn : CFunc :=
  { name := "PyObject_CheckBuffer"
    pyFile := "Objects/abstract.c"
    lineStart := 324
    lineEnd := 328
    params := ["obj"]
    body := (.seq (.assignLocal "tp_as_buffer" (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_as_buffer")) (.ret (.binop .and (.binop .ne (.var "tp_as_buffer") (.int 0)) (.binop .ne (.field (.var "tp_as_buffer") "bf_getbuffer") (.int 0))))) }

def c_Objects_abstract_c_PyObject_CheckBuffer_L324_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_abstract_c_PyObject_CheckBuffer_L324_fn [a_obj] h = (evalBinOp .and (evalBinOp .ne (match (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2.fields o "tp_as_buffer" | v => CVal.opaque "field:tp_as_buffer" [v]) (.int 0)) (evalBinOp .ne (match (match (defaultCEnv "_Py_TYPE_impl" [a_obj] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2.fields o "tp_as_buffer" | v => CVal.opaque "field:tp_as_buffer" [v]) with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [a_obj] h).2.fields o "bf_getbuffer" | v => CVal.opaque "field:bf_getbuffer" [v]) (.int 0)))

theorem c_Objects_abstract_c_PyObject_CheckBuffer_L324_thm : c_Objects_abstract_c_PyObject_CheckBuffer_L324_spec := by unfold c_Objects_abstract_c_PyObject_CheckBuffer_L324_spec c_Objects_abstract_c_PyObject_CheckBuffer_L324_fn; c_wp

/-- Mirror of `Objects/abstract.c:358-373` (`as_read_buffer`). -/
def c_Objects_abstract_c_as_read_buffer_L358_fn : CFunc :=
  { name := "as_read_buffer"
    pyFile := "Objects/abstract.c"
    lineStart := 358
    lineEnd := 373
    params := ["obj", "buffer", "buffer_len"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "buffer") (.int 0))) (.binop .eq (.var "buffer_len") (.int 0))) (.seq (.exprStmt (.call "null_error" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "obj"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.field (.var "view") "buf")) (.seq (.exprStmt (.field (.var "view") "len")) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.int 0))))))) }

def c_Objects_abstract_c_as_read_buffer_L358_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_buffer : CVal) (a_buffer_len : CVal),
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_buffer (.int 0))) (evalBinOp .eq a_buffer_len (.int 0)))).truthy = true → (callCFuncRet c_Objects_abstract_c_as_read_buffer_L358_fn [a_obj, a_buffer, a_buffer_len] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_buffer (.int 0))) (evalBinOp .eq a_buffer_len (.int 0)))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyObject_GetBuffer" [a_obj, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_as_read_buffer_L358_fn [a_obj, a_buffer, a_buffer_len] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_buffer (.int 0))) (evalBinOp .eq a_buffer_len (.int 0)))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyObject_GetBuffer" [a_obj, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_as_read_buffer_L358_fn [a_obj, a_buffer, a_buffer_len] h = (.int 0)))

theorem c_Objects_abstract_c_as_read_buffer_L358_thm : c_Objects_abstract_c_as_read_buffer_L358_spec := by unfold c_Objects_abstract_c_as_read_buffer_L358_spec c_Objects_abstract_c_as_read_buffer_L358_fn; c_wp

/-- Mirror of `Objects/abstract.c:382-387` (`PyObject_AsCharBuffer`). -/
def c_Objects_abstract_c_PyObject_AsCharBuffer_L382_fn : CFunc :=
  { name := "PyObject_AsCharBuffer"
    pyFile := "Objects/abstract.c"
    lineStart := 382
    lineEnd := 387
    params := ["obj", "buffer", "buffer_len"]
    body := (.ret (.call "as_read_buffer" [(.var "obj"), (.var "buffer"), (.var "buffer_len")])) }

def c_Objects_abstract_c_PyObject_AsCharBuffer_L382_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_buffer : CVal) (a_buffer_len : CVal),
    callCFuncRet c_Objects_abstract_c_PyObject_AsCharBuffer_L382_fn [a_obj, a_buffer, a_buffer_len] h = (defaultCEnv "as_read_buffer" [a_obj, a_buffer, a_buffer_len] h).1

theorem c_Objects_abstract_c_PyObject_AsCharBuffer_L382_thm : c_Objects_abstract_c_PyObject_AsCharBuffer_L382_spec := by unfold c_Objects_abstract_c_PyObject_AsCharBuffer_L382_spec c_Objects_abstract_c_PyObject_AsCharBuffer_L382_fn; c_wp

/-- Mirror of `Objects/abstract.c:396-401` (`PyObject_AsReadBuffer`). -/
def c_Objects_abstract_c_PyObject_AsReadBuffer_L396_fn : CFunc :=
  { name := "PyObject_AsReadBuffer"
    pyFile := "Objects/abstract.c"
    lineStart := 396
    lineEnd := 401
    params := ["obj", "buffer", "buffer_len"]
    body := (.ret (.call "as_read_buffer" [(.var "obj"), (.var "buffer"), (.var "buffer_len")])) }

def c_Objects_abstract_c_PyObject_AsReadBuffer_L396_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_buffer : CVal) (a_buffer_len : CVal),
    callCFuncRet c_Objects_abstract_c_PyObject_AsReadBuffer_L396_fn [a_obj, a_buffer, a_buffer_len] h = (defaultCEnv "as_read_buffer" [a_obj, a_buffer, a_buffer_len] h).1

theorem c_Objects_abstract_c_PyObject_AsReadBuffer_L396_thm : c_Objects_abstract_c_PyObject_AsReadBuffer_L396_spec := by unfold c_Objects_abstract_c_PyObject_AsReadBuffer_L396_spec c_Objects_abstract_c_PyObject_AsReadBuffer_L396_fn; c_wp

/-- Mirror of `Objects/abstract.c:839-843` (`_PyBuffer_ReleaseInInterpreter`). -/
def c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_fn : CFunc :=
  { name := "_PyBuffer_ReleaseInInterpreter"
    pyFile := "Objects/abstract.c"
    lineStart := 839
    lineEnd := 843
    params := ["interp", "view"]
    body := (.ret (.call "_Py_CallInInterpreter" [(.var "interp"), (.var "_buffer_release_call"), (.var "view")])) }

def c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_view : CVal),
    callCFuncRet c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_fn [a_interp, a_view] h = (defaultCEnv "_Py_CallInInterpreter" [a_interp, .null, a_view] h).1

theorem c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_thm : c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_spec := by unfold c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_spec c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_fn; c_wp

/-- Mirror of `Objects/abstract.c:846-850` (`_PyBuffer_ReleaseInInterpreterAndRawFree`). -/
def c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_fn : CFunc :=
  { name := "_PyBuffer_ReleaseInInterpreterAndRawFree"
    pyFile := "Objects/abstract.c"
    lineStart := 846
    lineEnd := 850
    params := ["interp", "view"]
    body := (.ret (.call "_Py_CallInInterpreterAndRawFree" [(.var "interp"), (.var "_buffer_release_call"), (.var "view")])) }

def c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_view : CVal),
    callCFuncRet c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_fn [a_interp, a_view] h = (defaultCEnv "_Py_CallInInterpreterAndRawFree" [a_interp, .null, a_view] h).1

theorem c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_thm : c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_spec := by unfold c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_spec c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_fn; c_wp

/-- Mirror of `Objects/abstract.c:1200-1203` (`PyNumber_Power`). -/
def c_Objects_abstract_c_PyNumber_Power_L1200_fn : CFunc :=
  { name := "PyNumber_Power"
    pyFile := "Objects/abstract.c"
    lineStart := 1200
    lineEnd := 1203
    params := ["v", "w", "z"]
    body := (.ret (.call "ternary_op" [(.var "v"), (.var "w"), (.var "z"), (.opaque "OffsetOfExpr" []), (.str "** or pow()")])) }

def c_Objects_abstract_c_PyNumber_Power_L1200_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_w : CVal) (a_z : CVal),
    callCFuncRet c_Objects_abstract_c_PyNumber_Power_L1200_fn [a_v, a_w, a_z] h = (defaultCEnv "ternary_op" [a_v, a_w, a_z, (.opaque "OffsetOfExpr" []), (.str "** or pow()")] h).1

theorem c_Objects_abstract_c_PyNumber_Power_L1200_thm : c_Objects_abstract_c_PyNumber_Power_L1200_spec := by unfold c_Objects_abstract_c_PyNumber_Power_L1200_spec c_Objects_abstract_c_PyNumber_Power_L1200_fn; c_wp

/-- Mirror of `Objects/abstract.c:1206-1209` (`_PyNumber_PowerNoMod`). -/
def c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_fn : CFunc :=
  { name := "_PyNumber_PowerNoMod"
    pyFile := "Objects/abstract.c"
    lineStart := 1206
    lineEnd := 1209
    params := ["lhs", "rhs"]
    body := (.ret (.call "PyNumber_Power" [(.var "lhs"), (.var "rhs"), (.unop .addr (.opaque "Py_None" []))])) }

def c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_spec : Prop :=
  ∀ (h : CHeap) (a_lhs : CVal) (a_rhs : CVal),
    callCFuncRet c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_fn [a_lhs, a_rhs] h = (defaultCEnv "PyNumber_Power" [a_lhs, a_rhs, (evalUnOp .addr (.opaque "Py_None" []))] h).1

theorem c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_thm : c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_spec := by unfold c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_spec c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_fn; c_wp

/-- Mirror of `Objects/abstract.c:1398-1401` (`PyIndex_Check`). -/
def c_Objects_abstract_c_PyIndex_Check_L1398_fn : CFunc :=
  { name := "PyIndex_Check"
    pyFile := "Objects/abstract.c"
    lineStart := 1398
    lineEnd := 1401
    params := ["obj"]
    body := (.ret (.call "_PyIndex_Check" [(.var "obj")])) }

def c_Objects_abstract_c_PyIndex_Check_L1398_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_abstract_c_PyIndex_Check_L1398_fn [a_obj] h = (defaultCEnv "_PyIndex_Check" [a_obj] h).1

theorem c_Objects_abstract_c_PyIndex_Check_L1398_thm : c_Objects_abstract_c_PyIndex_Check_L1398_spec := by unfold c_Objects_abstract_c_PyIndex_Check_L1398_spec c_Objects_abstract_c_PyIndex_Check_L1398_fn; c_wp

/-- Mirror of `Objects/abstract.c:1662-1675` (`PyNumber_ToBase`). -/
def c_Objects_abstract_c_PyNumber_ToBase_L1662_fn : CFunc :=
  { name := "PyNumber_ToBase"
    pyFile := "Objects/abstract.c"
    lineStart := 1662
    lineEnd := 1675
    params := ["n", "base"]
    body := (.seq (.ifElse (.unop .not (.binop .or (.binop .or (.binop .or (.binop .eq (.var "base") (.int 2)) (.binop .eq (.var "base") (.int 8))) (.binop .eq (.var "base") (.int 10))) (.binop .eq (.var "base") (.int 16)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyNumber_ToBase: base must be 2, 8, 10 or 16")])) (.ret (.int 0))) .nop) (.seq (.callAssign "index" "_PyNumber_Index" [(.var "n")]) (.seq (.ifElse (.unop .not (.var "index")) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "_PyLong_Format" [(.var "index"), (.var "base")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "index")])) (.ret (.var "res"))))))) }

def c_Objects_abstract_c_PyNumber_ToBase_L1662_spec : Prop :=
  ∀ (h : CHeap) (a_n : CVal) (a_base : CVal),
    (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_base (.int 2)) (evalBinOp .eq a_base (.int 8))) (evalBinOp .eq a_base (.int 10))) (evalBinOp .eq a_base (.int 16))))).truthy = true → ((callCFuncHeap c_Objects_abstract_c_PyNumber_ToBase_L1662_fn [a_n, a_base] h).exc.isSome = true ∧ callCFuncRet c_Objects_abstract_c_PyNumber_ToBase_L1662_fn [a_n, a_base] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_base (.int 2)) (evalBinOp .eq a_base (.int 8))) (evalBinOp .eq a_base (.int 10))) (evalBinOp .eq a_base (.int 16))))).truthy = false → ((evalUnOp .not (defaultCEnv "_PyNumber_Index" [a_n] h).1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyNumber_ToBase_L1662_fn [a_n, a_base] h = (.int 0))) ∧
    (((evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_base (.int 2)) (evalBinOp .eq a_base (.int 8))) (evalBinOp .eq a_base (.int 10))) (evalBinOp .eq a_base (.int 16))))).truthy = false → ((evalUnOp .not (defaultCEnv "_PyNumber_Index" [a_n] h).1)).truthy = false → (callCFuncRet c_Objects_abstract_c_PyNumber_ToBase_L1662_fn [a_n, a_base] h = (defaultCEnv "_PyLong_Format" [(defaultCEnv "_PyNumber_Index" [a_n] h).1, a_base] (defaultCEnv "_PyNumber_Index" [a_n] h).2).1))

theorem c_Objects_abstract_c_PyNumber_ToBase_L1662_thm : c_Objects_abstract_c_PyNumber_ToBase_L1662_spec := by unfold c_Objects_abstract_c_PyNumber_ToBase_L1662_spec c_Objects_abstract_c_PyNumber_ToBase_L1662_fn; c_wp

/-- Mirror of `Objects/abstract.c:2081-2101` (`PySequence_List`). -/
def c_Objects_abstract_c_PySequence_List_L2081_fn : CFunc :=
  { name := "PySequence_List"
    pyFile := "Objects/abstract.c"
    lineStart := 2081
    lineEnd := 2101
    params := ["v"]
    body := (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.call "null_error" [])) .nop) (.seq (.callAssign "result" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "rv" "_PyList_Extend" [(.var "result"), (.var "v")]) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "rv")])) (.ret (.var "result")))))))) }

def c_Objects_abstract_c_PySequence_List_L2081_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((evalBinOp .eq a_v (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_List_L2081_fn [a_v] h = (defaultCEnv "null_error" [] h).1)) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyList_New" [(.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_List_L2081_fn [a_v] h = (.int 0))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyList_New" [(.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyList_Extend" [(defaultCEnv "PyList_New" [(.int 0)] h).1, a_v] (defaultCEnv "PyList_New" [(.int 0)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_abstract_c_PySequence_List_L2081_fn [a_v] h = (.int 0))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyList_New" [(.int 0)] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyList_Extend" [(defaultCEnv "PyList_New" [(.int 0)] h).1, a_v] (defaultCEnv "PyList_New" [(.int 0)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PySequence_List_L2081_fn [a_v] h = (defaultCEnv "PyList_New" [(.int 0)] h).1))

theorem c_Objects_abstract_c_PySequence_List_L2081_thm : c_Objects_abstract_c_PySequence_List_L2081_spec := by unfold c_Objects_abstract_c_PySequence_List_L2081_spec c_Objects_abstract_c_PySequence_List_L2081_fn; c_wp

/-- Mirror of `Objects/abstract.c:2231-2234` (`PySequence_Count`). -/
def c_Objects_abstract_c_PySequence_Count_L2231_fn : CFunc :=
  { name := "PySequence_Count"
    pyFile := "Objects/abstract.c"
    lineStart := 2231
    lineEnd := 2234
    params := ["s", "o"]
    body := (.ret (.call "_PySequence_IterSearch" [(.var "s"), (.var "o"), (.int 1)])) }

def c_Objects_abstract_c_PySequence_Count_L2231_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal) (a_o : CVal),
    callCFuncRet c_Objects_abstract_c_PySequence_Count_L2231_fn [a_s, a_o] h = (defaultCEnv "_PySequence_IterSearch" [a_s, a_o, (.int 1)] h).1

theorem c_Objects_abstract_c_PySequence_Count_L2231_thm : c_Objects_abstract_c_PySequence_Count_L2231_spec := by unfold c_Objects_abstract_c_PySequence_Count_L2231_spec c_Objects_abstract_c_PySequence_Count_L2231_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-io-textio-c-utf16be-encode-L813"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf16be_encode"]
    statement := "utf16be_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:813-817"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf16be_encode_L813_spec
    thm := some ``c_Modules__io_textio_c_utf16be_encode_L813_thm },
  { id := "c-wp-Modules-io-textio-c-utf16le-encode-L820"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf16le_encode"]
    statement := "utf16le_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:820-824"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf16le_encode_L820_spec
    thm := some ``c_Modules__io_textio_c_utf16le_encode_L820_thm },
  { id := "c-wp-Modules-io-textio-c-utf16-encode-L827"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf16_encode"]
    statement := "utf16_encode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:827-839"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf16_encode_L827_spec
    thm := some ``c_Modules__io_textio_c_utf16_encode_L827_thm },
  { id := "c-wp-Modules-io-textio-c-utf32be-encode-L842"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf32be_encode"]
    statement := "utf32be_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:842-846"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf32be_encode_L842_spec
    thm := some ``c_Modules__io_textio_c_utf32be_encode_L842_thm },
  { id := "c-wp-Modules-io-textio-c-utf32le-encode-L849"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf32le_encode"]
    statement := "utf32le_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:849-853"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf32le_encode_L849_spec
    thm := some ``c_Modules__io_textio_c_utf32le_encode_L849_thm },
  { id := "c-wp-Modules-io-textio-c-utf32-encode-L856"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf32_encode"]
    statement := "utf32_encode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:856-868"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf32_encode_L856_spec
    thm := some ``c_Modules__io_textio_c_utf32_encode_L856_thm },
  { id := "c-wp-Modules-io-textio-c-utf8-encode-L871"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["utf8_encode"]
    statement := "utf8_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:871-875"
    status := .proven
    prop := ``c_Modules__io_textio_c_utf8_encode_L871_spec
    thm := some ``c_Modules__io_textio_c_utf8_encode_L871_thm },
  { id := "c-wp-Modules-io-textio-c-latin1-encode-L878"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["latin1_encode"]
    statement := "latin1_encode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:878-882"
    status := .proven
    prop := ``c_Modules__io_textio_c_latin1_encode_L878_spec
    thm := some ``c_Modules__io_textio_c_latin1_encode_L878_thm },
  { id := "c-wp-Modules-io-textio-c-is-asciicompat-encoding-L886"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["is_asciicompat_encoding"]
    statement := "is_asciicompat_encoding satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:886-889"
    status := .proven
    prop := ``c_Modules__io_textio_c_is_asciicompat_encoding_L886_spec
    thm := some ``c_Modules__io_textio_c_is_asciicompat_encoding_L886_thm },
  { id := "c-wp-Modules-io-textio-c-convert-optional-bool-L1341"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["convert_optional_bool"]
    statement := "convert_optional_bool satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:1341-1353"
    status := .proven
    prop := ``c_Modules__io_textio_c_convert_optional_bool_L1341_spec
    thm := some ``c_Modules__io_textio_c_convert_optional_bool_L1341_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-detach-impl-L1634"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_detach_impl"]
    statement := "_io_TextIOWrapper_detach_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:1634-1649"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_detach_impl_L1634_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-set-decoded-chars-L1895"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["textiowrapper_set_decoded_chars"]
    statement := "textiowrapper_set_decoded_chars satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/textio.c:1895-1899"
    status := .proven
    prop := ``c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_spec
    thm := some ``c_Modules__io_textio_c_textiowrapper_set_decoded_chars_L1895_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-readline-impl-L2456"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_readline_impl"]
    statement := "_io_TextIOWrapper_readline_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:2456-2461"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_readline_impl_L2456_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-encoder-setstate-L2588"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_textiowrapper_encoder_setstate"]
    statement := "_textiowrapper_encoder_setstate satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:2588-2593"
    status := .proven
    prop := ``c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_spec
    thm := some ``c_Modules__io_textio_c__textiowrapper_encoder_setstate_L2588_thm },
  { id := "c-wp-Modules-io-textio-c-textiowrapper-iternext-L3322"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["textiowrapper_iternext"]
    statement := "textiowrapper_iternext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3322-3329"
    status := .proven
    prop := ``c_Modules__io_textio_c_textiowrapper_iternext_L3322_spec
    thm := some ``c_Modules__io_textio_c_textiowrapper_iternext_L3322_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-errors-get-impl-L3394"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_errors_get_impl"]
    statement := "_io_TextIOWrapper_errors_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/textio.c:3394-3399"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_errors_get_impl_L3394_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-CHUNK-SIZE-get-impl-L3408"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper__CHUNK_SIZE_get_impl"]
    statement := "_io_TextIOWrapper__CHUNK_SIZE_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/textio.c:3408-3413"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper__CHUNK_SIZE_get_impl_L3408_thm },
  { id := "c-wp-Modules-io-textio-c-io-TextIOWrapper-buffer-get-impl-L3446"
    pyFile := "Modules/_io/textio.c"
    pyFns := ["_io_TextIOWrapper_buffer_get_impl"]
    statement := "_io_TextIOWrapper_buffer_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/textio.c:3446-3450"
    status := .proven
    prop := ``c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_spec
    thm := some ``c_Modules__io_textio_c__io_TextIOWrapper_buffer_get_impl_L3446_thm },
  { id := "c-wp-Objects-abstract-c-type-error-L24"
    pyFile := "Objects/abstract.c"
    pyFns := ["type_error"]
    statement := "type_error satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/abstract.c:24-28"
    status := .proven
    prop := ``c_Objects_abstract_c_type_error_L24_spec
    thm := some ``c_Objects_abstract_c_type_error_L24_thm },
  { id := "c-wp-Objects-abstract-c-null-error-L31"
    pyFile := "Objects/abstract.c"
    pyFns := ["null_error"]
    statement := "null_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/abstract.c:31-39"
    status := .proven
    prop := ``c_Objects_abstract_c_null_error_L31_spec
    thm := some ``c_Objects_abstract_c_null_error_L31_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-Type-L44"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_Type"]
    statement := "PyObject_Type satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/abstract.c:44-54"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_Type_L44_spec
    thm := some ``c_Objects_abstract_c_PyObject_Type_L44_thm },
  { id := "c-wp-Objects-abstract-c-PyMapping-GetOptionalItem2-L228"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyMapping_GetOptionalItem2"]
    statement := "_PyMapping_GetOptionalItem2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:228-233"
    status := .proven
    prop := ``c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_spec
    thm := some ``c_Objects_abstract_c__PyMapping_GetOptionalItem2_L228_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-DelItemString-L304"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_DelItemString"]
    statement := "PyObject_DelItemString satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:304-319"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_DelItemString_L304_spec
    thm := some ``c_Objects_abstract_c_PyObject_DelItemString_L304_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-CheckBuffer-L324"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_CheckBuffer"]
    statement := "PyObject_CheckBuffer satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:324-328"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_CheckBuffer_L324_spec
    thm := some ``c_Objects_abstract_c_PyObject_CheckBuffer_L324_thm },
  { id := "c-wp-Objects-abstract-c-as-read-buffer-L358"
    pyFile := "Objects/abstract.c"
    pyFns := ["as_read_buffer"]
    statement := "as_read_buffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:358-373"
    status := .proven
    prop := ``c_Objects_abstract_c_as_read_buffer_L358_spec
    thm := some ``c_Objects_abstract_c_as_read_buffer_L358_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-AsCharBuffer-L382"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_AsCharBuffer"]
    statement := "PyObject_AsCharBuffer satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:382-387"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_AsCharBuffer_L382_spec
    thm := some ``c_Objects_abstract_c_PyObject_AsCharBuffer_L382_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-AsReadBuffer-L396"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_AsReadBuffer"]
    statement := "PyObject_AsReadBuffer satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:396-401"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_AsReadBuffer_L396_spec
    thm := some ``c_Objects_abstract_c_PyObject_AsReadBuffer_L396_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-ReleaseInInterpreter-L839"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyBuffer_ReleaseInInterpreter"]
    statement := "_PyBuffer_ReleaseInInterpreter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:839-843"
    status := .proven
    prop := ``c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_spec
    thm := some ``c_Objects_abstract_c__PyBuffer_ReleaseInInterpreter_L839_thm },
  { id := "c-wp-Objects-abstract-c-PyBuffer-ReleaseInInterpreterAndRawFree-L846"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyBuffer_ReleaseInInterpreterAndRawFree"]
    statement := "_PyBuffer_ReleaseInInterpreterAndRawFree satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:846-850"
    status := .proven
    prop := ``c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_spec
    thm := some ``c_Objects_abstract_c__PyBuffer_ReleaseInInterpreterAndRawFree_L846_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-Power-L1200"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_Power"]
    statement := "PyNumber_Power satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:1200-1203"
    status := .proven
    prop := ``c_Objects_abstract_c_PyNumber_Power_L1200_spec
    thm := some ``c_Objects_abstract_c_PyNumber_Power_L1200_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-PowerNoMod-L1206"
    pyFile := "Objects/abstract.c"
    pyFns := ["_PyNumber_PowerNoMod"]
    statement := "_PyNumber_PowerNoMod satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:1206-1209"
    status := .proven
    prop := ``c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_spec
    thm := some ``c_Objects_abstract_c__PyNumber_PowerNoMod_L1206_thm },
  { id := "c-wp-Objects-abstract-c-PyIndex-Check-L1398"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyIndex_Check"]
    statement := "PyIndex_Check satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:1398-1401"
    status := .proven
    prop := ``c_Objects_abstract_c_PyIndex_Check_L1398_spec
    thm := some ``c_Objects_abstract_c_PyIndex_Check_L1398_thm },
  { id := "c-wp-Objects-abstract-c-PyNumber-ToBase-L1662"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyNumber_ToBase"]
    statement := "PyNumber_ToBase satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/abstract.c:1662-1675"
    status := .proven
    prop := ``c_Objects_abstract_c_PyNumber_ToBase_L1662_spec
    thm := some ``c_Objects_abstract_c_PyNumber_ToBase_L1662_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-List-L2081"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_List"]
    statement := "PySequence_List satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/abstract.c:2081-2101"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_List_L2081_spec
    thm := some ``c_Objects_abstract_c_PySequence_List_L2081_thm },
  { id := "c-wp-Objects-abstract-c-PySequence-Count-L2231"
    pyFile := "Objects/abstract.c"
    pyFns := ["PySequence_Count"]
    statement := "PySequence_Count satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/abstract.c:2231-2234"
    status := .proven
    prop := ``c_Objects_abstract_c_PySequence_Count_L2231_spec
    thm := some ``c_Objects_abstract_c_PySequence_Count_L2231_thm }
]

end PyLean.CWP.CWave10a
