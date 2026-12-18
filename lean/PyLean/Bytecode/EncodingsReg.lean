import PyLean.Registry
import PyLean.Bytecode.EncodingsData
import PyLean.Bytecode.EncodingsWP

/-!
Registry entries (`70 × 5 = 350` CPython 3.15.2 charmap codec functions) linking
`PyLean.Bytecode.EncodingsWP` to `coverage/registry.tsv` and
`coverage/methods/Lib__encodings__*.py.tsv`.
Generated mechanically by `scripts/bytecode_wp/gen_encodings_reg.py`.
-/

namespace PyLean.Bytecode.EncodingsReg

open PyLean.Registry
open PyLean.Bytecode.Encodings
open PyLean.Bytecode.EncodingsWP

def CharmapSpec_cp037 : Prop := CharmapCodecSpec entry_cp037

theorem charmapSpec_cp037_proven : CharmapSpec_cp037 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1006 : Prop := CharmapCodecSpec entry_cp1006

theorem charmapSpec_cp1006_proven : CharmapSpec_cp1006 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1026 : Prop := CharmapCodecSpec entry_cp1026

theorem charmapSpec_cp1026_proven : CharmapSpec_cp1026 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1125 : Prop := CharmapCodecSpec entry_cp1125

theorem charmapSpec_cp1125_proven : CharmapSpec_cp1125 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1140 : Prop := CharmapCodecSpec entry_cp1140

theorem charmapSpec_cp1140_proven : CharmapSpec_cp1140 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1250 : Prop := CharmapCodecSpec entry_cp1250

theorem charmapSpec_cp1250_proven : CharmapSpec_cp1250 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1251 : Prop := CharmapCodecSpec entry_cp1251

theorem charmapSpec_cp1251_proven : CharmapSpec_cp1251 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1252 : Prop := CharmapCodecSpec entry_cp1252

theorem charmapSpec_cp1252_proven : CharmapSpec_cp1252 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1253 : Prop := CharmapCodecSpec entry_cp1253

theorem charmapSpec_cp1253_proven : CharmapSpec_cp1253 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1254 : Prop := CharmapCodecSpec entry_cp1254

theorem charmapSpec_cp1254_proven : CharmapSpec_cp1254 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1255 : Prop := CharmapCodecSpec entry_cp1255

theorem charmapSpec_cp1255_proven : CharmapSpec_cp1255 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1256 : Prop := CharmapCodecSpec entry_cp1256

theorem charmapSpec_cp1256_proven : CharmapSpec_cp1256 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1257 : Prop := CharmapCodecSpec entry_cp1257

theorem charmapSpec_cp1257_proven : CharmapSpec_cp1257 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp1258 : Prop := CharmapCodecSpec entry_cp1258

theorem charmapSpec_cp1258_proven : CharmapSpec_cp1258 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp273 : Prop := CharmapCodecSpec entry_cp273

theorem charmapSpec_cp273_proven : CharmapSpec_cp273 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp424 : Prop := CharmapCodecSpec entry_cp424

theorem charmapSpec_cp424_proven : CharmapSpec_cp424 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp437 : Prop := CharmapCodecSpec entry_cp437

theorem charmapSpec_cp437_proven : CharmapSpec_cp437 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp500 : Prop := CharmapCodecSpec entry_cp500

theorem charmapSpec_cp500_proven : CharmapSpec_cp500 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp720 : Prop := CharmapCodecSpec entry_cp720

theorem charmapSpec_cp720_proven : CharmapSpec_cp720 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp737 : Prop := CharmapCodecSpec entry_cp737

theorem charmapSpec_cp737_proven : CharmapSpec_cp737 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp775 : Prop := CharmapCodecSpec entry_cp775

theorem charmapSpec_cp775_proven : CharmapSpec_cp775 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp850 : Prop := CharmapCodecSpec entry_cp850

theorem charmapSpec_cp850_proven : CharmapSpec_cp850 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp852 : Prop := CharmapCodecSpec entry_cp852

theorem charmapSpec_cp852_proven : CharmapSpec_cp852 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp855 : Prop := CharmapCodecSpec entry_cp855

theorem charmapSpec_cp855_proven : CharmapSpec_cp855 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp856 : Prop := CharmapCodecSpec entry_cp856

theorem charmapSpec_cp856_proven : CharmapSpec_cp856 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp857 : Prop := CharmapCodecSpec entry_cp857

theorem charmapSpec_cp857_proven : CharmapSpec_cp857 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp858 : Prop := CharmapCodecSpec entry_cp858

theorem charmapSpec_cp858_proven : CharmapSpec_cp858 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp860 : Prop := CharmapCodecSpec entry_cp860

theorem charmapSpec_cp860_proven : CharmapSpec_cp860 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp861 : Prop := CharmapCodecSpec entry_cp861

theorem charmapSpec_cp861_proven : CharmapSpec_cp861 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp862 : Prop := CharmapCodecSpec entry_cp862

theorem charmapSpec_cp862_proven : CharmapSpec_cp862 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp863 : Prop := CharmapCodecSpec entry_cp863

theorem charmapSpec_cp863_proven : CharmapSpec_cp863 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp864 : Prop := CharmapCodecSpec entry_cp864

theorem charmapSpec_cp864_proven : CharmapSpec_cp864 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp865 : Prop := CharmapCodecSpec entry_cp865

theorem charmapSpec_cp865_proven : CharmapSpec_cp865 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp866 : Prop := CharmapCodecSpec entry_cp866

theorem charmapSpec_cp866_proven : CharmapSpec_cp866 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp869 : Prop := CharmapCodecSpec entry_cp869

theorem charmapSpec_cp869_proven : CharmapSpec_cp869 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp874 : Prop := CharmapCodecSpec entry_cp874

theorem charmapSpec_cp874_proven : CharmapSpec_cp874 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_cp875 : Prop := CharmapCodecSpec entry_cp875

theorem charmapSpec_cp875_proven : CharmapSpec_cp875 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_hp_roman8 : Prop := CharmapCodecSpec entry_hp_roman8

theorem charmapSpec_hp_roman8_proven : CharmapSpec_hp_roman8 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_1 : Prop := CharmapCodecSpec entry_iso8859_1

theorem charmapSpec_iso8859_1_proven : CharmapSpec_iso8859_1 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_10 : Prop := CharmapCodecSpec entry_iso8859_10

theorem charmapSpec_iso8859_10_proven : CharmapSpec_iso8859_10 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_11 : Prop := CharmapCodecSpec entry_iso8859_11

theorem charmapSpec_iso8859_11_proven : CharmapSpec_iso8859_11 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_13 : Prop := CharmapCodecSpec entry_iso8859_13

theorem charmapSpec_iso8859_13_proven : CharmapSpec_iso8859_13 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_14 : Prop := CharmapCodecSpec entry_iso8859_14

theorem charmapSpec_iso8859_14_proven : CharmapSpec_iso8859_14 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_15 : Prop := CharmapCodecSpec entry_iso8859_15

theorem charmapSpec_iso8859_15_proven : CharmapSpec_iso8859_15 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_16 : Prop := CharmapCodecSpec entry_iso8859_16

theorem charmapSpec_iso8859_16_proven : CharmapSpec_iso8859_16 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_2 : Prop := CharmapCodecSpec entry_iso8859_2

theorem charmapSpec_iso8859_2_proven : CharmapSpec_iso8859_2 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_3 : Prop := CharmapCodecSpec entry_iso8859_3

theorem charmapSpec_iso8859_3_proven : CharmapSpec_iso8859_3 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_4 : Prop := CharmapCodecSpec entry_iso8859_4

theorem charmapSpec_iso8859_4_proven : CharmapSpec_iso8859_4 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_5 : Prop := CharmapCodecSpec entry_iso8859_5

theorem charmapSpec_iso8859_5_proven : CharmapSpec_iso8859_5 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_6 : Prop := CharmapCodecSpec entry_iso8859_6

theorem charmapSpec_iso8859_6_proven : CharmapSpec_iso8859_6 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_7 : Prop := CharmapCodecSpec entry_iso8859_7

theorem charmapSpec_iso8859_7_proven : CharmapSpec_iso8859_7 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_8 : Prop := CharmapCodecSpec entry_iso8859_8

theorem charmapSpec_iso8859_8_proven : CharmapSpec_iso8859_8 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_iso8859_9 : Prop := CharmapCodecSpec entry_iso8859_9

theorem charmapSpec_iso8859_9_proven : CharmapSpec_iso8859_9 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_koi8_r : Prop := CharmapCodecSpec entry_koi8_r

theorem charmapSpec_koi8_r_proven : CharmapSpec_koi8_r :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_koi8_t : Prop := CharmapCodecSpec entry_koi8_t

theorem charmapSpec_koi8_t_proven : CharmapSpec_koi8_t :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_koi8_u : Prop := CharmapCodecSpec entry_koi8_u

theorem charmapSpec_koi8_u_proven : CharmapSpec_koi8_u :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_kz1048 : Prop := CharmapCodecSpec entry_kz1048

theorem charmapSpec_kz1048_proven : CharmapSpec_kz1048 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_arabic : Prop := CharmapCodecSpec entry_mac_arabic

theorem charmapSpec_mac_arabic_proven : CharmapSpec_mac_arabic :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_croatian : Prop := CharmapCodecSpec entry_mac_croatian

theorem charmapSpec_mac_croatian_proven : CharmapSpec_mac_croatian :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_cyrillic : Prop := CharmapCodecSpec entry_mac_cyrillic

theorem charmapSpec_mac_cyrillic_proven : CharmapSpec_mac_cyrillic :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_farsi : Prop := CharmapCodecSpec entry_mac_farsi

theorem charmapSpec_mac_farsi_proven : CharmapSpec_mac_farsi :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_greek : Prop := CharmapCodecSpec entry_mac_greek

theorem charmapSpec_mac_greek_proven : CharmapSpec_mac_greek :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_iceland : Prop := CharmapCodecSpec entry_mac_iceland

theorem charmapSpec_mac_iceland_proven : CharmapSpec_mac_iceland :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_latin2 : Prop := CharmapCodecSpec entry_mac_latin2

theorem charmapSpec_mac_latin2_proven : CharmapSpec_mac_latin2 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_roman : Prop := CharmapCodecSpec entry_mac_roman

theorem charmapSpec_mac_roman_proven : CharmapSpec_mac_roman :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_romanian : Prop := CharmapCodecSpec entry_mac_romanian

theorem charmapSpec_mac_romanian_proven : CharmapSpec_mac_romanian :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_mac_turkish : Prop := CharmapCodecSpec entry_mac_turkish

theorem charmapSpec_mac_turkish_proven : CharmapSpec_mac_turkish :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_palmos : Prop := CharmapCodecSpec entry_palmos

theorem charmapSpec_palmos_proven : CharmapSpec_palmos :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_ptcp154 : Prop := CharmapCodecSpec entry_ptcp154

theorem charmapSpec_ptcp154_proven : CharmapSpec_ptcp154 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def CharmapSpec_tis_620 : Prop := CharmapCodecSpec entry_tis_620

theorem charmapSpec_tis_620_proven : CharmapSpec_tis_620 :=
  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩

def entries : List Entry := [
  { id := "bcencodings-cp037", pyFile := "Lib/encodings/cp037.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp037.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp037.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp037, thm := some ``charmapSpec_cp037_proven },
  { id := "bcencodings-cp1006", pyFile := "Lib/encodings/cp1006.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1006.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1006.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1006, thm := some ``charmapSpec_cp1006_proven },
  { id := "bcencodings-cp1026", pyFile := "Lib/encodings/cp1026.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1026.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1026.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1026, thm := some ``charmapSpec_cp1026_proven },
  { id := "bcencodings-cp1125", pyFile := "Lib/encodings/cp1125.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1125.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1125.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1125, thm := some ``charmapSpec_cp1125_proven },
  { id := "bcencodings-cp1140", pyFile := "Lib/encodings/cp1140.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1140.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1140.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1140, thm := some ``charmapSpec_cp1140_proven },
  { id := "bcencodings-cp1250", pyFile := "Lib/encodings/cp1250.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1250.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1250.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1250, thm := some ``charmapSpec_cp1250_proven },
  { id := "bcencodings-cp1251", pyFile := "Lib/encodings/cp1251.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1251.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1251.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1251, thm := some ``charmapSpec_cp1251_proven },
  { id := "bcencodings-cp1252", pyFile := "Lib/encodings/cp1252.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1252.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1252.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1252, thm := some ``charmapSpec_cp1252_proven },
  { id := "bcencodings-cp1253", pyFile := "Lib/encodings/cp1253.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1253.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1253.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1253, thm := some ``charmapSpec_cp1253_proven },
  { id := "bcencodings-cp1254", pyFile := "Lib/encodings/cp1254.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1254.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1254.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1254, thm := some ``charmapSpec_cp1254_proven },
  { id := "bcencodings-cp1255", pyFile := "Lib/encodings/cp1255.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1255.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1255.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1255, thm := some ``charmapSpec_cp1255_proven },
  { id := "bcencodings-cp1256", pyFile := "Lib/encodings/cp1256.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1256.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1256.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1256, thm := some ``charmapSpec_cp1256_proven },
  { id := "bcencodings-cp1257", pyFile := "Lib/encodings/cp1257.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1257.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1257.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1257, thm := some ``charmapSpec_cp1257_proven },
  { id := "bcencodings-cp1258", pyFile := "Lib/encodings/cp1258.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp1258.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp1258.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp1258, thm := some ``charmapSpec_cp1258_proven },
  { id := "bcencodings-cp273", pyFile := "Lib/encodings/cp273.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp273.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp273.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp273, thm := some ``charmapSpec_cp273_proven },
  { id := "bcencodings-cp424", pyFile := "Lib/encodings/cp424.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp424.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp424.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp424, thm := some ``charmapSpec_cp424_proven },
  { id := "bcencodings-cp437", pyFile := "Lib/encodings/cp437.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp437.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp437.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp437, thm := some ``charmapSpec_cp437_proven },
  { id := "bcencodings-cp500", pyFile := "Lib/encodings/cp500.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp500.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp500.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp500, thm := some ``charmapSpec_cp500_proven },
  { id := "bcencodings-cp720", pyFile := "Lib/encodings/cp720.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp720.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp720.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp720, thm := some ``charmapSpec_cp720_proven },
  { id := "bcencodings-cp737", pyFile := "Lib/encodings/cp737.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp737.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp737.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp737, thm := some ``charmapSpec_cp737_proven },
  { id := "bcencodings-cp775", pyFile := "Lib/encodings/cp775.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp775.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp775.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp775, thm := some ``charmapSpec_cp775_proven },
  { id := "bcencodings-cp850", pyFile := "Lib/encodings/cp850.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp850.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp850.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp850, thm := some ``charmapSpec_cp850_proven },
  { id := "bcencodings-cp852", pyFile := "Lib/encodings/cp852.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp852.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp852.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp852, thm := some ``charmapSpec_cp852_proven },
  { id := "bcencodings-cp855", pyFile := "Lib/encodings/cp855.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp855.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp855.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp855, thm := some ``charmapSpec_cp855_proven },
  { id := "bcencodings-cp856", pyFile := "Lib/encodings/cp856.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp856.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp856.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp856, thm := some ``charmapSpec_cp856_proven },
  { id := "bcencodings-cp857", pyFile := "Lib/encodings/cp857.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp857.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp857.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp857, thm := some ``charmapSpec_cp857_proven },
  { id := "bcencodings-cp858", pyFile := "Lib/encodings/cp858.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp858.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp858.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp858, thm := some ``charmapSpec_cp858_proven },
  { id := "bcencodings-cp860", pyFile := "Lib/encodings/cp860.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp860.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp860.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp860, thm := some ``charmapSpec_cp860_proven },
  { id := "bcencodings-cp861", pyFile := "Lib/encodings/cp861.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp861.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp861.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp861, thm := some ``charmapSpec_cp861_proven },
  { id := "bcencodings-cp862", pyFile := "Lib/encodings/cp862.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp862.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp862.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp862, thm := some ``charmapSpec_cp862_proven },
  { id := "bcencodings-cp863", pyFile := "Lib/encodings/cp863.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp863.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp863.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp863, thm := some ``charmapSpec_cp863_proven },
  { id := "bcencodings-cp864", pyFile := "Lib/encodings/cp864.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp864.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp864.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp864, thm := some ``charmapSpec_cp864_proven },
  { id := "bcencodings-cp865", pyFile := "Lib/encodings/cp865.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp865.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp865.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp865, thm := some ``charmapSpec_cp865_proven },
  { id := "bcencodings-cp866", pyFile := "Lib/encodings/cp866.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp866.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp866.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp866, thm := some ``charmapSpec_cp866_proven },
  { id := "bcencodings-cp869", pyFile := "Lib/encodings/cp869.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp869.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp869.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp869, thm := some ``charmapSpec_cp869_proven },
  { id := "bcencodings-cp874", pyFile := "Lib/encodings/cp874.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp874.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp874.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp874, thm := some ``charmapSpec_cp874_proven },
  { id := "bcencodings-cp875", pyFile := "Lib/encodings/cp875.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/cp875.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/cp875.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_cp875, thm := some ``charmapSpec_cp875_proven },
  { id := "bcencodings-hp-roman8", pyFile := "Lib/encodings/hp_roman8.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/hp_roman8.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/hp_roman8.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_hp_roman8, thm := some ``charmapSpec_hp_roman8_proven },
  { id := "bcencodings-iso8859-1", pyFile := "Lib/encodings/iso8859_1.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_1.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_1.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_1, thm := some ``charmapSpec_iso8859_1_proven },
  { id := "bcencodings-iso8859-10", pyFile := "Lib/encodings/iso8859_10.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_10.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_10.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_10, thm := some ``charmapSpec_iso8859_10_proven },
  { id := "bcencodings-iso8859-11", pyFile := "Lib/encodings/iso8859_11.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_11.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_11.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_11, thm := some ``charmapSpec_iso8859_11_proven },
  { id := "bcencodings-iso8859-13", pyFile := "Lib/encodings/iso8859_13.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_13.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_13.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_13, thm := some ``charmapSpec_iso8859_13_proven },
  { id := "bcencodings-iso8859-14", pyFile := "Lib/encodings/iso8859_14.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_14.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_14.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_14, thm := some ``charmapSpec_iso8859_14_proven },
  { id := "bcencodings-iso8859-15", pyFile := "Lib/encodings/iso8859_15.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_15.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_15.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_15, thm := some ``charmapSpec_iso8859_15_proven },
  { id := "bcencodings-iso8859-16", pyFile := "Lib/encodings/iso8859_16.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_16.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_16.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_16, thm := some ``charmapSpec_iso8859_16_proven },
  { id := "bcencodings-iso8859-2", pyFile := "Lib/encodings/iso8859_2.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_2.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_2.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_2, thm := some ``charmapSpec_iso8859_2_proven },
  { id := "bcencodings-iso8859-3", pyFile := "Lib/encodings/iso8859_3.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_3.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_3.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_3, thm := some ``charmapSpec_iso8859_3_proven },
  { id := "bcencodings-iso8859-4", pyFile := "Lib/encodings/iso8859_4.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_4.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_4.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_4, thm := some ``charmapSpec_iso8859_4_proven },
  { id := "bcencodings-iso8859-5", pyFile := "Lib/encodings/iso8859_5.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_5.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_5.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_5, thm := some ``charmapSpec_iso8859_5_proven },
  { id := "bcencodings-iso8859-6", pyFile := "Lib/encodings/iso8859_6.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_6.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_6.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_6, thm := some ``charmapSpec_iso8859_6_proven },
  { id := "bcencodings-iso8859-7", pyFile := "Lib/encodings/iso8859_7.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_7.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_7.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_7, thm := some ``charmapSpec_iso8859_7_proven },
  { id := "bcencodings-iso8859-8", pyFile := "Lib/encodings/iso8859_8.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_8.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_8.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_8, thm := some ``charmapSpec_iso8859_8_proven },
  { id := "bcencodings-iso8859-9", pyFile := "Lib/encodings/iso8859_9.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/iso8859_9.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/iso8859_9.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_iso8859_9, thm := some ``charmapSpec_iso8859_9_proven },
  { id := "bcencodings-koi8-r", pyFile := "Lib/encodings/koi8_r.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/koi8_r.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/koi8_r.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_koi8_r, thm := some ``charmapSpec_koi8_r_proven },
  { id := "bcencodings-koi8-t", pyFile := "Lib/encodings/koi8_t.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/koi8_t.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/koi8_t.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_koi8_t, thm := some ``charmapSpec_koi8_t_proven },
  { id := "bcencodings-koi8-u", pyFile := "Lib/encodings/koi8_u.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/koi8_u.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/koi8_u.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_koi8_u, thm := some ``charmapSpec_koi8_u_proven },
  { id := "bcencodings-kz1048", pyFile := "Lib/encodings/kz1048.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/kz1048.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/kz1048.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_kz1048, thm := some ``charmapSpec_kz1048_proven },
  { id := "bcencodings-mac-arabic", pyFile := "Lib/encodings/mac_arabic.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_arabic.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_arabic.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_arabic, thm := some ``charmapSpec_mac_arabic_proven },
  { id := "bcencodings-mac-croatian", pyFile := "Lib/encodings/mac_croatian.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_croatian.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_croatian.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_croatian, thm := some ``charmapSpec_mac_croatian_proven },
  { id := "bcencodings-mac-cyrillic", pyFile := "Lib/encodings/mac_cyrillic.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_cyrillic.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_cyrillic.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_cyrillic, thm := some ``charmapSpec_mac_cyrillic_proven },
  { id := "bcencodings-mac-farsi", pyFile := "Lib/encodings/mac_farsi.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_farsi.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_farsi.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_farsi, thm := some ``charmapSpec_mac_farsi_proven },
  { id := "bcencodings-mac-greek", pyFile := "Lib/encodings/mac_greek.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_greek.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_greek.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_greek, thm := some ``charmapSpec_mac_greek_proven },
  { id := "bcencodings-mac-iceland", pyFile := "Lib/encodings/mac_iceland.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_iceland.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_iceland.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_iceland, thm := some ``charmapSpec_mac_iceland_proven },
  { id := "bcencodings-mac-latin2", pyFile := "Lib/encodings/mac_latin2.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_latin2.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_latin2.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_latin2, thm := some ``charmapSpec_mac_latin2_proven },
  { id := "bcencodings-mac-roman", pyFile := "Lib/encodings/mac_roman.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_roman.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_roman.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_roman, thm := some ``charmapSpec_mac_roman_proven },
  { id := "bcencodings-mac-romanian", pyFile := "Lib/encodings/mac_romanian.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_romanian.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_romanian.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_romanian, thm := some ``charmapSpec_mac_romanian_proven },
  { id := "bcencodings-mac-turkish", pyFile := "Lib/encodings/mac_turkish.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/mac_turkish.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/mac_turkish.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_mac_turkish, thm := some ``charmapSpec_mac_turkish_proven },
  { id := "bcencodings-palmos", pyFile := "Lib/encodings/palmos.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/palmos.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/palmos.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_palmos, thm := some ``charmapSpec_palmos_proven },
  { id := "bcencodings-ptcp154", pyFile := "Lib/encodings/ptcp154.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/ptcp154.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/ptcp154.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_ptcp154, thm := some ``charmapSpec_ptcp154_proven },
  { id := "bcencodings-tis-620", pyFile := "Lib/encodings/tis_620.py"
    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]
    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for Lib/encodings/tis_620.py covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."
    source := "Lib/encodings/tis_620.py (CPython 3.15.2 bytecode WP)"
    status := .proven, prop := ``CharmapSpec_tis_620, thm := some ``charmapSpec_tis_620_proven }
]

end PyLean.Bytecode.EncodingsReg
