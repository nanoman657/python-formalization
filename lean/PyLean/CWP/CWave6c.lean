import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave6c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_codecsmodule.c:687-693` (`_codecs_utf_8_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_fn : CFunc :=
  { name := "_codecs_utf_8_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 687
    lineEnd := 693
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_AsUTF8String" [(.var "str"), (.var "errors")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_AsUTF8String" [a_str, a_errors] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_AsUTF8String" [a_str, a_errors] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_AsUTF8String" [a_str, a_errors] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_thm : c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_spec c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:711-717` (`_codecs_utf_16_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_fn : CFunc :=
  { name := "_codecs_utf_16_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 711
    lineEnd := 717
    params := ["module", "str", "errors", "byteorder"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF16" [(.var "str"), (.var "errors"), (.var "byteorder")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal) (a_byteorder : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_fn [a_module, a_str, a_errors, a_byteorder] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, a_byteorder] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, a_byteorder] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, a_byteorder] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_thm : c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_spec c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:727-733` (`_codecs_utf_16_le_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_fn : CFunc :=
  { name := "_codecs_utf_16_le_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 727
    lineEnd := 733
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF16" [(.var "str"), (.var "errors"), (.unop .neg (.int 1))]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, (evalUnOp .neg (.int 1))] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, (evalUnOp .neg (.int 1))] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, (evalUnOp .neg (.int 1))] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_thm : c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_spec c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:743-749` (`_codecs_utf_16_be_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_fn : CFunc :=
  { name := "_codecs_utf_16_be_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 743
    lineEnd := 749
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF16" [(.var "str"), (.var "errors"), (.unop .pos (.int 1))]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, (evalUnOp .pos (.int 1))] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, (evalUnOp .pos (.int 1))] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF16" [a_str, a_errors, (evalUnOp .pos (.int 1))] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_thm : c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_spec c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:767-773` (`_codecs_utf_32_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_fn : CFunc :=
  { name := "_codecs_utf_32_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 767
    lineEnd := 773
    params := ["module", "str", "errors", "byteorder"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF32" [(.var "str"), (.var "errors"), (.var "byteorder")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal) (a_byteorder : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_fn [a_module, a_str, a_errors, a_byteorder] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, a_byteorder] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, a_byteorder] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, a_byteorder] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_thm : c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_spec c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:783-789` (`_codecs_utf_32_le_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_fn : CFunc :=
  { name := "_codecs_utf_32_le_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 783
    lineEnd := 789
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF32" [(.var "str"), (.var "errors"), (.unop .neg (.int 1))]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, (evalUnOp .neg (.int 1))] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, (evalUnOp .neg (.int 1))] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, (evalUnOp .neg (.int 1))] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_thm : c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_spec c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:799-805` (`_codecs_utf_32_be_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_fn : CFunc :=
  { name := "_codecs_utf_32_be_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 799
    lineEnd := 805
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeUTF32" [(.var "str"), (.var "errors"), (.unop .pos (.int 1))]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, (evalUnOp .pos (.int 1))] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, (evalUnOp .pos (.int 1))] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeUTF32" [a_str, a_errors, (evalUnOp .pos (.int 1))] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_thm : c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_spec := by unfold c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_spec c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:815-821` (`_codecs_unicode_escape_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_fn : CFunc :=
  { name := "_codecs_unicode_escape_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 815
    lineEnd := 821
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "PyUnicode_AsUnicodeEscapeString" [(.var "str")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_AsUnicodeEscapeString" [a_str] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "PyUnicode_AsUnicodeEscapeString" [a_str] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "PyUnicode_AsUnicodeEscapeString" [a_str] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_thm : c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_spec := by unfold c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_spec c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:831-837` (`_codecs_raw_unicode_escape_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_fn : CFunc :=
  { name := "_codecs_raw_unicode_escape_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 831
    lineEnd := 837
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "PyUnicode_AsRawUnicodeEscapeString" [(.var "str")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "PyUnicode_AsRawUnicodeEscapeString" [a_str] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "PyUnicode_AsRawUnicodeEscapeString" [a_str] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "PyUnicode_AsRawUnicodeEscapeString" [a_str] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_thm : c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_spec := by unfold c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_spec c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:847-853` (`_codecs_latin_1_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_fn : CFunc :=
  { name := "_codecs_latin_1_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 847
    lineEnd := 853
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_AsLatin1String" [(.var "str"), (.var "errors")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_AsLatin1String" [a_str, a_errors] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_AsLatin1String" [a_str, a_errors] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_AsLatin1String" [a_str, a_errors] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_thm : c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_spec := by unfold c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_spec c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:863-869` (`_codecs_ascii_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_fn : CFunc :=
  { name := "_codecs_ascii_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 863
    lineEnd := 869
    params := ["module", "str", "errors"]
    body := (.ret (.call "codec_tuple" [(.call "_PyUnicode_AsASCIIString" [(.var "str"), (.var "errors")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])])) }

def c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_fn [a_module, a_str, a_errors] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_AsASCIIString" [a_str, a_errors] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_AsASCIIString" [a_str, a_errors] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_AsASCIIString" [a_str, a_errors] h).2).2).1

theorem c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_thm : c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_spec := by unfold c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_spec c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:880-889` (`_codecs_charmap_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_fn : CFunc :=
  { name := "_codecs_charmap_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 880
    lineEnd := 889
    params := ["module", "str", "errors", "mapping"]
    body := (.seq (.ifElse (.binop .eq (.var "mapping") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "mapping" (.int 0)) .nop) (.ret (.call "codec_tuple" [(.call "_PyUnicode_EncodeCharmap" [(.var "str"), (.var "mapping"), (.var "errors")]), (.call "PyUnicode_GET_LENGTH" [(.var "str")])]))) }

def c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_str : CVal) (a_errors : CVal) (a_mapping : CVal),
    (((evalBinOp .eq a_mapping (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_fn [a_module, a_str, a_errors, a_mapping] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeCharmap" [a_str, (.int 0), a_errors] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeCharmap" [a_str, (.int 0), a_errors] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeCharmap" [a_str, (.int 0), a_errors] h).2).2).1)) ∧
    (((evalBinOp .eq a_mapping (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_fn [a_module, a_str, a_errors, a_mapping] h = (defaultCEnv "codec_tuple" [(defaultCEnv "_PyUnicode_EncodeCharmap" [a_str, a_mapping, a_errors] h).1, (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeCharmap" [a_str, a_mapping, a_errors] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_str] (defaultCEnv "_PyUnicode_EncodeCharmap" [a_str, a_mapping, a_errors] h).2).2).1))

theorem c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_thm : c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_spec := by unfold c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_spec c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:898-902` (`_codecs_charmap_build_impl`). -/
def c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_fn : CFunc :=
  { name := "_codecs_charmap_build_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 898
    lineEnd := 902
    params := ["module", "map"]
    body := (.ret (.call "PyUnicode_BuildEncodingMap" [(.var "map")])) }

def c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_map : CVal),
    callCFuncRet c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_fn [a_module, a_map] h = (defaultCEnv "PyUnicode_BuildEncodingMap" [a_map] h).1

theorem c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_thm : c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_spec := by unfold c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_spec c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:34-38` (`_testfunc_cbk_reg_int`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_fn : CFunc :=
  { name := "_testfunc_cbk_reg_int"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 34
    lineEnd := 38
    params := ["a", "b", "c", "d", "e", "func"]
    body := (.ret (.call "func" [(.binop .mul (.var "a") (.var "a")), (.binop .mul (.var "b") (.var "b")), (.binop .mul (.var "c") (.var "c")), (.binop .mul (.var "d") (.var "d")), (.binop .mul (.var "e") (.var "e"))])) }

def c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal) (a_c : CVal) (a_d : CVal) (a_e : CVal) (a_func : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_fn [a_a, a_b, a_c, a_d, a_e, a_func] h = (defaultCEnv "func" [(evalBinOp .mul a_a a_a), (evalBinOp .mul a_b a_b), (evalBinOp .mul a_c a_c), (evalBinOp .mul a_d a_d), (evalBinOp .mul a_e a_e)] h).1

theorem c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_thm : c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_spec c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:41-45` (`_testfunc_cbk_reg_double`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_fn : CFunc :=
  { name := "_testfunc_cbk_reg_double"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 41
    lineEnd := 45
    params := ["a", "b", "c", "d", "e", "func"]
    body := (.ret (.call "func" [(.binop .mul (.var "a") (.var "a")), (.binop .mul (.var "b") (.var "b")), (.binop .mul (.var "c") (.var "c")), (.binop .mul (.var "d") (.var "d")), (.binop .mul (.var "e") (.var "e"))])) }

def c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal) (a_c : CVal) (a_d : CVal) (a_e : CVal) (a_func : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_fn [a_a, a_b, a_c, a_d, a_e, a_func] h = (defaultCEnv "func" [(evalBinOp .mul a_a a_a), (evalBinOp .mul a_b a_b), (evalBinOp .mul a_c a_c), (evalBinOp .mul a_d a_d), (evalBinOp .mul a_e a_e)] h).1

theorem c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_thm : c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_spec c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:60-63` (`_testfunc_cbk_large_struct`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_fn : CFunc :=
  { name := "_testfunc_cbk_large_struct"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 60
    lineEnd := 63
    params := ["in", "func"]
    body := (.exprStmt (.call "func" [(.var "in")])) }

def c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_spec : Prop :=
  ∀ (h : CHeap) (a_in : CVal) (a_func : CVal),
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_fn [a_in, a_func] h).fields = ((defaultCEnv "func" [a_in] h).2).fields ∧
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_fn [a_in, a_func] h).exc = ((defaultCEnv "func" [a_in] h).2).exc

theorem c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_thm : c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_spec c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:88-93` (`_testfunc_reg_struct_update_value`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_fn : CFunc :=
  { name := "_testfunc_reg_struct_update_value"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 88
    lineEnd := 93
    params := ["in"]
    body := (.seq (.assignLocal "last_tfrsuv_arg" (.var "in")) (.seq (.assignField (.unop .addr (.var "in")) "first" (.int 195948557)) (.assignField (.unop .addr (.var "in")) "second" (.int 195948557)))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_spec : Prop :=
  ∀ (h : CHeap) (a_in : CVal),
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_fn [a_in] h).fields = ((match (evalUnOp .addr a_in) with | CVal.ptr o => (match (evalUnOp .addr a_in) with | CVal.ptr o => h.setField o "first" (.int 195948557) | _ => h).setField o "second" (.int 195948557) | _ => (match (evalUnOp .addr a_in) with | CVal.ptr o => h.setField o "first" (.int 195948557) | _ => h))).fields ∧
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_fn [a_in] h).exc = ((match (evalUnOp .addr a_in) with | CVal.ptr o => (match (evalUnOp .addr a_in) with | CVal.ptr o => h.setField o "first" (.int 195948557) | _ => h).setField o "second" (.int 195948557) | _ => (match (evalUnOp .addr a_in) with | CVal.ptr o => h.setField o "first" (.int 195948557) | _ => h))).exc

theorem c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_thm : c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_spec c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:294-299` (`_testfunc_union_by_reference1`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_fn : CFunc :=
  { name := "_testfunc_union_by_reference1"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 294
    lineEnd := 299
    params := ["in"]
    body := (.seq (.assignLocal "result" (.field (.var "in") "a_long")) (.seq (.exprStmt (.call "memset" [(.var "in"), (.int 0), (.opaque "sizeof_Test4" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_fn [(.ptr o_in)] h = (h.fields o_in "a_long")

theorem c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_thm : c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_spec c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:322-330` (`_testfunc_bitfield_by_value1`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_fn : CFunc :=
  { name := "_testfunc_bitfield_by_value1"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 322
    lineEnd := 330
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.binop .add (.binop .add (.field (.var "in") "A") (.field (.var "in") "B")) (.field (.var "in") "C")) (.field (.var "in") "D"))) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "in")), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_fn [(.ptr o_in)] h = (evalBinOp .add (evalBinOp .add (evalBinOp .add (h.fields o_in "A") (h.fields o_in "B")) (h.fields o_in "C")) (h.fields o_in "D"))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_thm : c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_spec c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:333-338` (`_testfunc_bitfield_by_reference1`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_fn : CFunc :=
  { name := "_testfunc_bitfield_by_reference1"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 333
    lineEnd := 338
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.binop .add (.binop .add (.field (.var "in") "A") (.field (.var "in") "B")) (.field (.var "in") "C")) (.field (.var "in") "D"))) (.seq (.exprStmt (.call "memset" [(.var "in"), (.int 0), (.opaque "sizeof_Test6" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_fn [(.ptr o_in)] h = (evalBinOp .add (evalBinOp .add (evalBinOp .add (h.fields o_in "A") (h.fields o_in "B")) (h.fields o_in "C")) (h.fields o_in "D"))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_thm : c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_spec c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:345-350` (`_testfunc_bitfield_by_reference2`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_fn : CFunc :=
  { name := "_testfunc_bitfield_by_reference2"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 345
    lineEnd := 350
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.binop .add (.binop .add (.field (.var "in") "A") (.field (.var "in") "B")) (.field (.var "in") "C")) (.field (.var "in") "D"))) (.seq (.exprStmt (.call "memset" [(.var "in"), (.int 0), (.opaque "sizeof_Test7" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_fn [(.ptr o_in)] h = (evalBinOp .add (evalBinOp .add (evalBinOp .add (h.fields o_in "A") (h.fields o_in "B")) (h.fields o_in "C")) (h.fields o_in "D"))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_thm : c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_spec c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:366-375` (`_testfunc_bitfield_by_reference3`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_fn : CFunc :=
  { name := "_testfunc_bitfield_by_reference3"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 366
    lineEnd := 375
    params := ["in", "pos"]
    body := (.seq (.assignLocal "data" (.opaque "init_list" [(.field (.var "in") "A"), (.field (.var "in") "B"), (.field (.var "in") "C"), (.field (.var "in") "D")])) (.seq (.assignLocal "data_length" (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" []))) (.seq (.ifElse (.binop .lt (.var "pos") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ge (.var "pos") (.var "data_length")) (.ret (.unop .neg (.int 1))) .nop) (.ret (.index (.var "data") (.var "pos"))))))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat) (i_pos : Int),
    (((evalBinOp .lt (.int i_pos) (.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_fn [(.ptr o_in), (.int i_pos)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (.int i_pos) (.int 0))).truthy = false → ((evalBinOp .ge (.int i_pos) (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_fn [(.ptr o_in), (.int i_pos)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (.int i_pos) (.int 0))).truthy = false → ((evalBinOp .ge (.int i_pos) (evalBinOp .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_fn [(.ptr o_in), (.int i_pos)] h = (match (.opaque "init_list" [(h.fields o_in "A"), (h.fields o_in "B"), (h.fields o_in "C"), (h.fields o_in "D")]), (.int i_pos) with | CVal.ptr o, CVal.int i => h.arr o i | bv, iv => CVal.opaque "index" [bv, iv])))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_thm : c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_spec c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:382-390` (`_testfunc_bitfield_by_value2`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_fn : CFunc :=
  { name := "_testfunc_bitfield_by_value2"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 382
    lineEnd := 390
    params := ["in"]
    body := (.seq (.assignLocal "result" (.binop .add (.binop .add (.binop .add (.field (.var "in") "A") (.field (.var "in") "B")) (.field (.var "in") "C")) (.field (.var "in") "D"))) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "in")), (.int 0), (.opaque "sizeof_" [])])) (.ret (.var "result")))) }

def c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_spec : Prop :=
  ∀ (h : CHeap) (o_in : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_fn [(.ptr o_in)] h = (evalBinOp .add (evalBinOp .add (evalBinOp .add (h.fields o_in "A") (h.fields o_in "B")) (h.fields o_in "C")) (h.fields o_in "D"))

theorem c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_thm : c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_spec c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:696-705` (`_xxx_init`). -/
def c_Modules__ctypes__ctypes_test_c__xxx_init_L696_fn : CFunc :=
  { name := "_xxx_init"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 696
    lineEnd := 705
    params := ["Xalloc", "Xfree"]
    body := (.seq (.exprStmt (.call "printf" [(.str "_xxx_init got %p %p\\n"), (.var "Xalloc"), (.var "Xfree")])) (.seq (.exprStmt (.call "printf" [(.str "calling\\n")])) (.seq (.callAssign "ptr" "Xalloc" [(.int 32)]) (.seq (.exprStmt (.call "Xfree" [(.var "ptr")])) (.exprStmt (.call "printf" [(.str "calls done, ptr was %p\\n"), (.var "ptr")])))))) }

def c_Modules__ctypes__ctypes_test_c__xxx_init_L696_spec : Prop :=
  ∀ (h : CHeap) (a_Xalloc : CVal) (a_Xfree : CVal),
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__xxx_init_L696_fn [a_Xalloc, a_Xfree] h).fields = ((defaultCEnv "printf" [(.str "calls done, ptr was %p\\n"), (defaultCEnv "Xalloc" [(.int 32)] (defaultCEnv "printf" [(.str "calling\\n")] (defaultCEnv "printf" [(.str "_xxx_init got %p %p\\n"), a_Xalloc, a_Xfree] h).2).2).1] (defaultCEnv "Xfree" [(defaultCEnv "Xalloc" [(.int 32)] (defaultCEnv "printf" [(.str "calling\\n")] (defaultCEnv "printf" [(.str "_xxx_init got %p %p\\n"), a_Xalloc, a_Xfree] h).2).2).1] (defaultCEnv "Xalloc" [(.int 32)] (defaultCEnv "printf" [(.str "calling\\n")] (defaultCEnv "printf" [(.str "_xxx_init got %p %p\\n"), a_Xalloc, a_Xfree] h).2).2).2).2).2).fields ∧
    (callCFuncHeap c_Modules__ctypes__ctypes_test_c__xxx_init_L696_fn [a_Xalloc, a_Xfree] h).exc = ((defaultCEnv "printf" [(.str "calls done, ptr was %p\\n"), (defaultCEnv "Xalloc" [(.int 32)] (defaultCEnv "printf" [(.str "calling\\n")] (defaultCEnv "printf" [(.str "_xxx_init got %p %p\\n"), a_Xalloc, a_Xfree] h).2).2).1] (defaultCEnv "Xfree" [(defaultCEnv "Xalloc" [(.int 32)] (defaultCEnv "printf" [(.str "calling\\n")] (defaultCEnv "printf" [(.str "_xxx_init got %p %p\\n"), a_Xalloc, a_Xfree] h).2).2).1] (defaultCEnv "Xalloc" [(.int 32)] (defaultCEnv "printf" [(.str "calling\\n")] (defaultCEnv "printf" [(.str "_xxx_init got %p %p\\n"), a_Xalloc, a_Xfree] h).2).2).2).2).2).exc

theorem c_Modules__ctypes__ctypes_test_c__xxx_init_L696_thm : c_Modules__ctypes__ctypes_test_c__xxx_init_L696_spec := by unfold c_Modules__ctypes__ctypes_test_c__xxx_init_L696_spec c_Modules__ctypes__ctypes_test_c__xxx_init_L696_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:727-734` (`py_func_si`). -/
def c_Modules__ctypes__ctypes_test_c_py_func_si_L727_fn : CFunc :=
  { name := "py_func_si"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 727
    lineEnd := 734
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "si"), (.unop .addr (.var "name")), (.unop .addr (.var "i"))])) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__ctypes__ctypes_test_c_py_func_si_L727_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "si"), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_test_c_py_func_si_L727_fn [a_self, a_args] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_ParseTuple" [a_args, (.str "si"), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_test_c_py_func_si_L727_fn [a_self, a_args] h = (.opaque "Py_None" [])))

theorem c_Modules__ctypes__ctypes_test_c_py_func_si_L727_thm : c_Modules__ctypes__ctypes_test_c_py_func_si_L727_spec := by unfold c_Modules__ctypes__ctypes_test_c_py_func_si_L727_spec c_Modules__ctypes__ctypes_test_c_py_func_si_L727_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:127-136` (`_codecs_encode_impl`). -/
def c_Modules__codecsmodule_c__codecs_encode_impl_L127_fn : CFunc :=
  { name := "_codecs_encode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 127
    lineEnd := 136
    params := ["module", "obj", "encoding", "errors"]
    body := (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.callAssign "encoding" "PyUnicode_GetDefaultEncoding" []) .nop) (.ret (.call "PyCodec_Encode" [(.var "obj"), (.var "encoding"), (.var "errors")]))) }

def c_Modules__codecsmodule_c__codecs_encode_impl_L127_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_encoding : CVal) (a_errors : CVal),
    (((evalBinOp .eq a_encoding (.int 0))).truthy = true → (callCFuncRet c_Modules__codecsmodule_c__codecs_encode_impl_L127_fn [a_module, a_obj, a_encoding, a_errors] h = (defaultCEnv "PyCodec_Encode" [a_obj, (defaultCEnv "PyUnicode_GetDefaultEncoding" [] h).1, a_errors] (defaultCEnv "PyUnicode_GetDefaultEncoding" [] h).2).1)) ∧
    (((evalBinOp .eq a_encoding (.int 0))).truthy = false → (callCFuncRet c_Modules__codecsmodule_c__codecs_encode_impl_L127_fn [a_module, a_obj, a_encoding, a_errors] h = (defaultCEnv "PyCodec_Encode" [a_obj, a_encoding, a_errors] h).1))

theorem c_Modules__codecsmodule_c__codecs_encode_impl_L127_thm : c_Modules__codecsmodule_c__codecs_encode_impl_L127_spec := by unfold c_Modules__codecsmodule_c__codecs_encode_impl_L127_spec c_Modules__codecsmodule_c__codecs_encode_impl_L127_fn; c_wp

/-- Mirror of `Modules/_codecsmodule.c:154-163` (`_codecs_decode_impl`). -/
def c_Modules__codecsmodule_c__codecs_decode_impl_L154_fn : CFunc :=
  { name := "_codecs_decode_impl"
    pyFile := "Modules/_codecsmodule.c"
    lineStart := 154
    lineEnd := 163
    params := ["module", "obj", "encoding", "errors"]
    body := (.seq (.ifElse (.binop .eq (.var "encoding") (.int 0)) (.callAssign "encoding" "PyUnicode_GetDefaultEncoding" []) .nop) (.ret (.call "PyCodec_Decode" [(.var "obj"), (.var "encoding"), (.var "errors")]))) }

def c_Modules__codecsmodule_c__codecs_decode_impl_L154_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal) (a_encoding : CVal) (a_errors : CVal),
    (((evalBinOp .eq a_encoding (.int 0))).truthy = true → (callCFuncRet c_Modules__codecsmodule_c__codecs_decode_impl_L154_fn [a_module, a_obj, a_encoding, a_errors] h = (defaultCEnv "PyCodec_Decode" [a_obj, (defaultCEnv "PyUnicode_GetDefaultEncoding" [] h).1, a_errors] (defaultCEnv "PyUnicode_GetDefaultEncoding" [] h).2).1)) ∧
    (((evalBinOp .eq a_encoding (.int 0))).truthy = false → (callCFuncRet c_Modules__codecsmodule_c__codecs_decode_impl_L154_fn [a_module, a_obj, a_encoding, a_errors] h = (defaultCEnv "PyCodec_Decode" [a_obj, a_encoding, a_errors] h).1))

theorem c_Modules__codecsmodule_c__codecs_decode_impl_L154_thm : c_Modules__codecsmodule_c__codecs_decode_impl_L154_spec := by unfold c_Modules__codecsmodule_c__codecs_decode_impl_L154_spec c_Modules__codecsmodule_c__codecs_decode_impl_L154_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:740-743` (`py_func`). -/
def c_Modules__ctypes__ctypes_test_c_py_func_L740_fn : CFunc :=
  { name := "py_func"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 740
    lineEnd := 743
    params := ["self", "args"]
    body := (.ret (.call "__cwp_Py_None" [])) }

def c_Modules__ctypes__ctypes_test_c_py_func_L740_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_test_c_py_func_L740_fn [a_self, a_args] h = (.opaque "Py_None" [])

theorem c_Modules__ctypes__ctypes_test_c_py_func_L740_thm : c_Modules__ctypes__ctypes_test_c_py_func_L740_spec := by unfold c_Modules__ctypes__ctypes_test_c_py_func_L740_spec c_Modules__ctypes__ctypes_test_c_py_func_L740_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:835-838` (`get_last_tf_arg_s`). -/
def c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_fn : CFunc :=
  { name := "get_last_tf_arg_s"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 835
    lineEnd := 838
    params := ["self", "noargs"]
    body := (.ret (.call "PyLong_FromLongLong" [(.var "last_tf_arg_s")])) }

def c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_noargs : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_fn [a_self, a_noargs] h = (defaultCEnv "PyLong_FromLongLong" [.null] h).1

theorem c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_thm : c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_spec := by unfold c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_spec c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:840-843` (`get_last_tf_arg_u`). -/
def c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_fn : CFunc :=
  { name := "get_last_tf_arg_u"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 840
    lineEnd := 843
    params := ["self", "noargs"]
    body := (.ret (.call "PyLong_FromUnsignedLongLong" [(.var "last_tf_arg_u")])) }

def c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_noargs : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_fn [a_self, a_noargs] h = (defaultCEnv "PyLong_FromUnsignedLongLong" [.null] h).1

theorem c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_thm : c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_spec := by unfold c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_spec c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes_test.c:1273-1276` (`_testfunc_pylist_append`). -/
def c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_fn : CFunc :=
  { name := "_testfunc_pylist_append"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    lineStart := 1273
    lineEnd := 1276
    params := ["list", "item"]
    body := (.ret (.call "PyList_Append" [(.var "list"), (.var "item")])) }

def c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_spec : Prop :=
  ∀ (h : CHeap) (a_list : CVal) (a_item : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_fn [a_list, a_item] h = (defaultCEnv "PyList_Append" [a_list, a_item] h).1

theorem c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_thm : c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_spec := by unfold c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_spec c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:161-168` (`tuple_add`). -/
def c_Objects_genericaliasobject_c_tuple_add_L161_fn : CFunc :=
  { name := "tuple_add"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 161
    lineEnd := 168
    params := ["self", "len", "item"]
    body := (.seq (.ifElse (.binop .lt (.call "tuple_index" [(.var "self"), (.var "len"), (.var "item")]) (.int 0)) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "self"), (.var "len"), (.call "_Py_NewRef" [(.var "item")])])) (.ret (.int 1))) .nop) (.ret (.int 0))) }

def c_Objects_genericaliasobject_c_tuple_add_L161_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_len : CVal) (a_item : CVal),
    (((evalBinOp .lt (defaultCEnv "tuple_index" [a_self, a_len, a_item] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_tuple_add_L161_fn [a_self, a_len, a_item] h = (.int 1))) ∧
    (((evalBinOp .lt (defaultCEnv "tuple_index" [a_self, a_len, a_item] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_tuple_add_L161_fn [a_self, a_len, a_item] h = (.int 0)))

theorem c_Objects_genericaliasobject_c_tuple_add_L161_thm : c_Objects_genericaliasobject_c_tuple_add_L161_spec := by unfold c_Objects_genericaliasobject_c_tuple_add_L161_spec c_Objects_genericaliasobject_c_tuple_add_L161_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:630-643` (`ga_hash`). -/
def c_Objects_genericaliasobject_c_ga_hash_L630_fn : CFunc :=
  { name := "ga_hash"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 630
    lineEnd := 643
    params := ["self"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "h0" "PyObject_Hash" [(.field (.var "alias") "origin")]) (.seq (.ifElse (.binop .eq (.var "h0") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "h1" "PyObject_Hash" [(.field (.var "alias") "args")]) (.seq (.ifElse (.binop .eq (.var "h1") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.binop .bxor (.var "h0") (.var "h1")))))))) }

def c_Objects_genericaliasobject_c_ga_hash_L630_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_hash_L630_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Hash" [((defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).2.fields o_self "args")] (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_hash_L630_fn [(.ptr o_self)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Hash" [((defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).2.fields o_self "args")] (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_hash_L630_fn [(.ptr o_self)] h = (evalBinOp .bxor (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).1 (defaultCEnv "PyObject_Hash" [((defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).2.fields o_self "args")] (defaultCEnv "PyObject_Hash" [(h.fields o_self "origin")] h).2).1)))

theorem c_Objects_genericaliasobject_c_ga_hash_L630_thm : c_Objects_genericaliasobject_c_ga_hash_L630_spec := by unfold c_Objects_genericaliasobject_c_ga_hash_L630_spec c_Objects_genericaliasobject_c_ga_hash_L630_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:663-668` (`ga_call`). -/
def c_Objects_genericaliasobject_c_ga_call_L663_fn : CFunc :=
  { name := "ga_call"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 663
    lineEnd := 668
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "obj" "PyObject_Call" [(.field (.var "alias") "origin"), (.var "args"), (.var "kwds")]) (.ret (.call "set_orig_class" [(.var "obj"), (.var "self")])))) }

def c_Objects_genericaliasobject_c_ga_call_L663_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_genericaliasobject_c_ga_call_L663_fn [(.ptr o_self), a_args, a_kwds] h = (defaultCEnv "set_orig_class" [(defaultCEnv "PyObject_Call" [(h.fields o_self "origin"), a_args, a_kwds] h).1, (.ptr o_self)] (defaultCEnv "PyObject_Call" [(h.fields o_self "origin"), a_args, a_kwds] h).2).1

theorem c_Objects_genericaliasobject_c_ga_call_L663_thm : c_Objects_genericaliasobject_c_ga_call_L663_spec := by unfold c_Objects_genericaliasobject_c_ga_call_L663_spec c_Objects_genericaliasobject_c_ga_call_L663_fn; c_wp

/-- Mirror of `Objects/genericaliasobject.c:671-677` (`ga_vectorcall`). -/
def c_Objects_genericaliasobject_c_ga_vectorcall_L671_fn : CFunc :=
  { name := "ga_vectorcall"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 671
    lineEnd := 677
    params := ["self", "args", "nargsf", "kwnames"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "obj" "PyObject_Vectorcall" [(.field (.var "alias") "origin"), (.var "args"), (.var "nargsf"), (.var "kwnames")]) (.ret (.call "set_orig_class" [(.var "obj"), (.var "self")])))) }

def c_Objects_genericaliasobject_c_ga_vectorcall_L671_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    callCFuncRet c_Objects_genericaliasobject_c_ga_vectorcall_L671_fn [(.ptr o_self), a_args, a_nargsf, a_kwnames] h = (defaultCEnv "set_orig_class" [(defaultCEnv "PyObject_Vectorcall" [(h.fields o_self "origin"), a_args, a_nargsf, a_kwnames] h).1, (.ptr o_self)] (defaultCEnv "PyObject_Vectorcall" [(h.fields o_self "origin"), a_args, a_nargsf, a_kwnames] h).2).1

theorem c_Objects_genericaliasobject_c_ga_vectorcall_L671_thm : c_Objects_genericaliasobject_c_ga_vectorcall_L671_spec := by unfold c_Objects_genericaliasobject_c_ga_vectorcall_L671_spec c_Objects_genericaliasobject_c_ga_vectorcall_L671_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-8-encode-impl-L687"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_8_encode_impl"]
    statement := "_codecs_utf_8_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:687-693"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_8_encode_impl_L687_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-encode-impl-L711"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_encode_impl"]
    statement := "_codecs_utf_16_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:711-717"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_encode_impl_L711_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-le-encode-impl-L727"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_le_encode_impl"]
    statement := "_codecs_utf_16_le_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:727-733"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_le_encode_impl_L727_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-16-be-encode-impl-L743"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_16_be_encode_impl"]
    statement := "_codecs_utf_16_be_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:743-749"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_16_be_encode_impl_L743_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-encode-impl-L767"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_encode_impl"]
    statement := "_codecs_utf_32_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:767-773"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_encode_impl_L767_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-le-encode-impl-L783"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_le_encode_impl"]
    statement := "_codecs_utf_32_le_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:783-789"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_le_encode_impl_L783_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-utf-32-be-encode-impl-L799"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_utf_32_be_encode_impl"]
    statement := "_codecs_utf_32_be_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:799-805"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_utf_32_be_encode_impl_L799_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-unicode-escape-encode-impl-L815"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_unicode_escape_encode_impl"]
    statement := "_codecs_unicode_escape_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:815-821"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_unicode_escape_encode_impl_L815_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-raw-unicode-escape-encode-impl-L831"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_raw_unicode_escape_encode_impl"]
    statement := "_codecs_raw_unicode_escape_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:831-837"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_raw_unicode_escape_encode_impl_L831_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-latin-1-encode-impl-L847"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_latin_1_encode_impl"]
    statement := "_codecs_latin_1_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:847-853"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_latin_1_encode_impl_L847_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-ascii-encode-impl-L863"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_ascii_encode_impl"]
    statement := "_codecs_ascii_encode_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:863-869"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_ascii_encode_impl_L863_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-charmap-encode-impl-L880"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_charmap_encode_impl"]
    statement := "_codecs_charmap_encode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_codecsmodule.c:880-889"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_charmap_encode_impl_L880_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-charmap-build-impl-L898"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_charmap_build_impl"]
    statement := "_codecs_charmap_build_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_codecsmodule.c:898-902"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_charmap_build_impl_L898_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-cbk-reg-int-L34"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_cbk_reg_int"]
    statement := "_testfunc_cbk_reg_int satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:34-38"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_int_L34_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-cbk-reg-double-L41"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_cbk_reg_double"]
    statement := "_testfunc_cbk_reg_double satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:41-45"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_cbk_reg_double_L41_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-cbk-large-struct-L60"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_cbk_large_struct"]
    statement := "_testfunc_cbk_large_struct satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:60-63"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_cbk_large_struct_L60_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-reg-struct-update-value-L88"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_reg_struct_update_value"]
    statement := "_testfunc_reg_struct_update_value satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:88-93"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_reg_struct_update_value_L88_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-union-by-reference1-L294"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_union_by_reference1"]
    statement := "_testfunc_union_by_reference1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:294-299"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_union_by_reference1_L294_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-bitfield-by-value1-L322"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_bitfield_by_value1"]
    statement := "_testfunc_bitfield_by_value1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:322-330"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value1_L322_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-bitfield-by-reference1-L333"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_bitfield_by_reference1"]
    statement := "_testfunc_bitfield_by_reference1 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:333-338"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference1_L333_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-bitfield-by-reference2-L345"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_bitfield_by_reference2"]
    statement := "_testfunc_bitfield_by_reference2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:345-350"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference2_L345_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-bitfield-by-reference3-L366"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_bitfield_by_reference3"]
    statement := "_testfunc_bitfield_by_reference3 satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:366-375"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_reference3_L366_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-bitfield-by-value2-L382"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_bitfield_by_value2"]
    statement := "_testfunc_bitfield_by_value2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:382-390"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_bitfield_by_value2_L382_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-xxx-init-L696"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_xxx_init"]
    statement := "_xxx_init satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:696-705"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__xxx_init_L696_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__xxx_init_L696_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-py-func-si-L727"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["py_func_si"]
    statement := "py_func_si satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes_test.c:727-734"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c_py_func_si_L727_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c_py_func_si_L727_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-encode-impl-L127"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_encode_impl"]
    statement := "_codecs_encode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_codecsmodule.c:127-136"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_encode_impl_L127_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_encode_impl_L127_thm },
  { id := "c-wp-Modules-codecsmodule-c-codecs-decode-impl-L154"
    pyFile := "Modules/_codecsmodule.c"
    pyFns := ["_codecs_decode_impl"]
    statement := "_codecs_decode_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_codecsmodule.c:154-163"
    status := .proven
    prop := ``c_Modules__codecsmodule_c__codecs_decode_impl_L154_spec
    thm := some ``c_Modules__codecsmodule_c__codecs_decode_impl_L154_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-py-func-L740"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["py_func"]
    statement := "py_func satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:740-743"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c_py_func_L740_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c_py_func_L740_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-get-last-tf-arg-s-L835"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["get_last_tf_arg_s"]
    statement := "get_last_tf_arg_s satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:835-838"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_s_L835_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-get-last-tf-arg-u-L840"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["get_last_tf_arg_u"]
    statement := "get_last_tf_arg_u satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:840-843"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c_get_last_tf_arg_u_L840_thm },
  { id := "c-wp-Modules-ctypes-ctypes-test-c-testfunc-pylist-append-L1273"
    pyFile := "Modules/_ctypes/_ctypes_test.c"
    pyFns := ["_testfunc_pylist_append"]
    statement := "_testfunc_pylist_append satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes_test.c:1273-1276"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_spec
    thm := some ``c_Modules__ctypes__ctypes_test_c__testfunc_pylist_append_L1273_thm },
  { id := "c-wp-Objects-genericaliasobject-c-tuple-add-L161"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["tuple_add"]
    statement := "tuple_add satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genericaliasobject.c:161-168"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_tuple_add_L161_spec
    thm := some ``c_Objects_genericaliasobject_c_tuple_add_L161_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-hash-L630"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_hash"]
    statement := "ga_hash satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/genericaliasobject.c:630-643"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_hash_L630_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_hash_L630_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-call-L663"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_call"]
    statement := "ga_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genericaliasobject.c:663-668"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_call_L663_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_call_L663_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-vectorcall-L671"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_vectorcall"]
    statement := "ga_vectorcall satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genericaliasobject.c:671-677"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_vectorcall_L671_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_vectorcall_L671_thm }
]

end PyLean.CWP.CWave6c
