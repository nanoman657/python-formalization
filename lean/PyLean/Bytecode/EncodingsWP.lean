import PyLean.Bytecode.WP
import PyLean.Bytecode.EncodingsData
import PyLean.UnicodeObj.CodecDispatch

/-!
Parametric bytecode Weakest-Precondition (WP) verification of all 70 `Lib/encodings/*.py`
charmap-table codecs (`350` functions in CPython 3.15.2) over `PyLean.Bytecode.runLoop` /
`evalFrame`, together with an end-to-end semantic bridge to
`PyLean.UnicodeObj.charmapDecodeString_proven`.
-/

namespace PyLean.Bytecode.EncodingsWP

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Bytecode.Encodings

/-- Inductive universal quantifier over a concrete list (provable via kernel `rfl` without `decide`). -/
inductive ForallList {α : Type _} (P : α → Prop) : List α → Prop
  | nil : ForallList P []
  | cons {x : α} {xs : List α} : P x → ForallList P xs → ForallList P (x :: xs)

theorem ForallList.mem {α : Type _} {P : α → Prop} :
    ∀ {xs : List α}, ForallList P xs → ∀ x ∈ xs, P x
  | _ :: _, .cons hx hxs, x, hmem => by
    cases hmem with
    | head => exact hx
    | tail _ ht => exact hxs.mem x ht

/-- Top-level return trampoline placed at program index `0` (`entryFrame.code = 0`, `returnOffset = 1`). -/
def trampolineCode : Code :=
  { name := "<trampoline>"
    qualname := "<trampoline>"
    flags := 0
    argcount := 0
    posonlyargcount := 0
    kwonlyargcount := 0
    nlocalsplus := 0
    ncellvars := 0
    nfreevars := 0
    stacksize := 1
    consts := #[]
    names := #[]
    localsplusnames := #[]
    instrs := #[{ op := .NOP, arg := 0 }, { op := .INTERPRETER_EXIT, arg := 0 }]
    exceptiontable := #[] }

/-- Registered Python codec name string embedded in `getregentry()` (`consts[0]`),
which uses hyphens (`"hp-roman8"`, `"iso8859-1"`, etc.) when the module name uses underscores. -/
def regNameOf (e : CharmapCodecEntry) : String :=
  match (e.codeGetRegEntry .null).consts[0]? with
  | some (Val.str s) => s
  | _ => ""

/-- Structural template-matching predicate relating a concrete extracted codec bundle to
the 5 parametric charmap-codec bytecode generators. -/
def MatchesTemplate (e : CharmapCodecEntry) : Prop :=
  e.codeEncode = mkCodecEncodeCode e.encGlobal ∧
  e.codeDecode = canonicalCodecDecodeCode ∧
  e.codeIncEncode = mkIncEncodeCode e.encGlobal ∧
  e.codeIncDecode = canonicalIncDecodeCode ∧
  ∀ kwRef, e.codeGetRegEntry kwRef = mkGetRegEntryCode (regNameOf e) e.streamSwapped kwRef

/-- Helper lifting a `ForallList` proof across an implication without unfolding the 70-element list. -/
private theorem listForall_imp {α : Type _} {P Q : α → Prop} (f : ∀ a, P a → Q a) :
    ∀ {xs : List α}, ForallList P xs → ForallList Q xs
  | [], .nil => .nil
  | _ :: _, .cons hx hxs => .cons (f _ hx) (listForall_imp f hxs)

/-- Parametric WP theorem for `Codec.encode(self, input, errors)` across any charmap encoding. -/
theorem charmap_codec_encode_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (encGlobal : String) (input errors codecsVal fn encTable res : Val) (rt1 rt2 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some (mkCodecEncodeCode encGlobal))
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf1 : f.fast[1]? = some input) (hf2 : f.fast[2]? = some errors)
    (hgCodecs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r)
    (hattr : ∀ ctx, om.getAttr ctx codecsVal "charmap_encode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1)
    (hgTable : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e encGlobal r = .ok encTable r)
    (hnoMeth : methodParts fn rt1 = .ok none rt1)
    (hnotFn : isFunction fn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx fn [input, errors, encTable] [] rt1 = .ok res rt2)
    (hpend2 : rt2.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .ok res { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 9) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodecs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_PUSH_NULL (hc := hc) (hi := rfl)]
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := hf1) (hb := hf2)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgTable _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [encTable, errors, input]) (self := .null) (callable := fn)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend2)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- Parametric WP theorem for `Codec.decode(self, input, errors)` (canonical across all 70 codecs). -/
theorem charmap_codec_decode_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (input errors codecsVal fn decTable res : Val) (rt1 rt2 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some canonicalCodecDecodeCode)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf1 : f.fast[1]? = some input) (hf2 : f.fast[2]? = some errors)
    (hgCodecs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r)
    (hattr : ∀ ctx, om.getAttr ctx codecsVal "charmap_decode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1)
    (hgTable : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e "decoding_table" r = .ok decTable r)
    (hnoMeth : methodParts fn rt1 = .ok none rt1)
    (hnotFn : isFunction fn rt1 = .ok false rt1)
    (hcall : ∀ ctx, om.call ctx fn [input, errors, decTable] [] rt1 = .ok res rt2)
    (hpend2 : rt2.pendingExc = .null) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .ok res { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 9) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodecs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattr _)]
  rw [runLoop_PUSH_NULL (hc := hc) (hi := rfl)]
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := hf1) (hb := hf2)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgTable _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [decTable, errors, input]) (self := .null) (callable := fn)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend2)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- End-to-end semantic bridge: composes the deep-embedded bytecode proof `charmap_codec_decode_wp`
with `PyLean.UnicodeObj.charmapDecodeString_proven` so that executing the extracted CPython 3.15.2
`Codec.decode` bytecode on a valid decoding table maps every byte through `table.getD x 0`. -/
theorem charmap_codec_decode_unicode_bridge (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (raw : List UInt8) (errors codecsVal fn : Val) (tableStr : String)
    (errH : PyLean.UnicodeObj.ErrHandler) (resOf : PyLean.UnicodeObj.Str → Val) (rt1 rt2 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some canonicalCodecDecodeCode)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf1 : f.fast[1]? = some (.bytes raw)) (hf2 : f.fast[2]? = some errors)
    (hgCodecs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r)
    (hattr : ∀ ctx, om.getAttr ctx codecsVal "charmap_decode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1)
    (hgTable : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e "decoding_table" r = .ok (.str tableStr) r)
    (hnoMeth : methodParts fn rt1 = .ok none rt1)
    (hnotFn : isFunction fn rt1 = .ok false rt1)
    (hdecCall : ∀ ctx s,
      PyLean.UnicodeObj.charmapDecode (raw.map UInt8.toNat)
        (PyLean.UnicodeObj.DecMap.str (tableStr.toList.map Char.toNat)) errH = .ok s →
      om.call ctx fn [.bytes raw, errors, .str tableStr] [] rt1 = .ok (resOf s) rt2)
    (hpend2 : rt2.pendingExc = .null)
    (hbound : ∀ x ∈ raw.map UInt8.toNat,
      x < (tableStr.toList.map Char.toNat).length ∧
        (tableStr.toList.map Char.toNat).getD x 0 ≠ 0xfffe) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .ok (resOf ((raw.map UInt8.toNat).map ((tableStr.toList.map Char.toNat).getD · 0)))
          { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 } := by
  have hdec := PyLean.UnicodeObj.charmapDecodeString_proven
    (tableStr.toList.map Char.toNat) (raw.map UInt8.toNat) errH hbound
  exact charmap_codec_decode_wp P om f rt (.bytes raw) errors codecsVal fn (.str tableStr)
    (resOf ((raw.map UInt8.toNat).map ((tableStr.toList.map Char.toNat).getD · 0))) rt1 rt2
    htr hc hptr hstk hown hrec hpend hf1 hf2
    hgCodecs hattr hgTable hnoMeth hnotFn (fun ctx => hdecCall ctx _ hdec) hpend2

/-- Parametric WP theorem for `IncrementalEncoder.encode(self, input, final)` across all 70 codecs. -/
theorem charmap_inc_encode_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (encGlobal : String) (self input codecsVal fn selfErrs encTable pair res : Val)
    (rt1 rt2 rt3 rt4 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some (mkIncEncodeCode encGlobal))
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self) (hf1 : f.fast[1]? = some input)
    (hgCodecs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r)
    (hattrFn : ∀ ctx, om.getAttr ctx codecsVal "charmap_encode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1)
    (hattrErr : ∀ ctx, om.getAttr ctx self "errors" rt1 = .ok selfErrs rt2)
    (hgTable : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e encGlobal r = .ok encTable r)
    (hnoMeth : methodParts fn rt2 = .ok none rt2)
    (hnotFn : isFunction fn rt2 = .ok false rt2)
    (hcall : ∀ ctx, om.call ctx fn [input, selfErrs, encTable] [] rt2 = .ok pair rt3)
    (hpend3 : rt3.pendingExc = .null)
    (hsubscr : ∀ ctx, om.binaryOp ctx 26 pair (.int 0) rt3 = .ok res rt4) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 12) f none rt =
        .ok res { rt4 with pyRecursionRemaining := rt4.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 12) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodecs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrFn _)]
  rw [runLoop_PUSH_NULL (hc := hc) (hi := rfl)]
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := hf1) (hb := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrErr _)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgTable _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [encTable, selfErrs, input]) (self := .null) (callable := fn)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend3)]
  rw [runLoop_LOAD_SMALL_INT (hc := hc) (hi := rfl)]
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hsubscr _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- Parametric WP theorem for `IncrementalDecoder.decode(self, input, final)` across all 70 codecs. -/
theorem charmap_inc_decode_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (self input codecsVal fn selfErrs decTable pair res : Val)
    (rt1 rt2 rt3 rt4 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some canonicalIncDecodeCode)
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hf0 : f.fast[0]? = some self) (hf1 : f.fast[1]? = some input)
    (hgCodecs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r)
    (hattrFn : ∀ ctx, om.getAttr ctx codecsVal "charmap_decode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1)
    (hattrErr : ∀ ctx, om.getAttr ctx self "errors" rt1 = .ok selfErrs rt2)
    (hgTable : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "decoding_table" r = .ok decTable r)
    (hnoMeth : methodParts fn rt2 = .ok none rt2)
    (hnotFn : isFunction fn rt2 = .ok false rt2)
    (hcall : ∀ ctx, om.call ctx fn [input, selfErrs, decTable] [] rt2 = .ok pair rt3)
    (hpend3 : rt3.pendingExc = .null)
    (hsubscr : ∀ ctx, om.binaryOp ctx 26 pair (.int 0) rt3 = .ok res rt4) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 12) f none rt =
        .ok res { rt4 with pyRecursionRemaining := rt4.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 12) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodecs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrFn _)]
  rw [runLoop_PUSH_NULL (hc := hc) (hi := rfl)]
  rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := hc) (hins := rfl) (ha := hf1) (hb := hf0)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrErr _)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgTable _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [decTable, selfErrs, input]) (self := .null) (callable := fn)
    (hnoMeth := Or.inr hnoMeth) (hnotFn := hnotFn)
    (hcall := hcall _) (hpend := hpend3)]
  rw [runLoop_LOAD_SMALL_INT (hc := hc) (hi := rfl)]
  rw [runLoop_BINARY_OP_ok (hc := hc) (hi := rfl) (hst := rfl) (hbin := hsubscr _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- Parametric WP theorem for `getregentry()`, covering both `streamSwapped = false` (`cp037`, etc.)
and `streamSwapped = true` (`hp_roman8`). -/
theorem charmap_getregentry_wp (P : Program) (om : ObjModel) (f : Frame) (rt : Rt)
    (modName : String) (streamSwapped : Bool) (kwRef : Val) (kw : List String)
    (codecsVal codecInfoCls codecCls cInst1 encFn cInst2 decFn incEncCls incDecCls
      stream1 stream2 res : Val)
    (rt1 rt2 rt3 rt4 rt5 rt6 : Rt)
    (htr : P[0]? = some trampolineCode)
    (hc : P[f.code]? = some (mkGetRegEntryCode modName streamSwapped kwRef))
    (hptr : f.instrPtr = 0) (hstk : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hpend : rt.pendingExc = .null)
    (hgCodecs : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r)
    (hattrCI : ∀ ctx, om.getAttr ctx codecsVal "CodecInfo"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok codecInfoCls rt1)
    (hgCodec1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e "Codec" r = .ok codecCls r)
    (hnoMethCodec1 : methodParts codecCls rt1 = .ok none rt1)
    (hnotFnCodec1 : isFunction codecCls rt1 = .ok false rt1)
    (hcallCodec1 : ∀ ctx, om.call ctx codecCls [] [] rt1 = .ok cInst1 rt2)
    (hpend2 : rt2.pendingExc = .null)
    (hattrEnc : ∀ ctx, om.getAttr ctx cInst1 "encode" rt2 = .ok encFn rt3)
    (hgCodec2 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt3 → loadGlobal e "Codec" r = .ok codecCls r)
    (hnoMethCodec2 : methodParts codecCls rt3 = .ok none rt3)
    (hnotFnCodec2 : isFunction codecCls rt3 = .ok false rt3)
    (hcallCodec2 : ∀ ctx, om.call ctx codecCls [] [] rt3 = .ok cInst2 rt4)
    (hpend4 : rt4.pendingExc = .null)
    (hattrDec : ∀ ctx, om.getAttr ctx cInst2 "decode" rt4 = .ok decFn rt5)
    (hgIncEnc : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e "IncrementalEncoder" r = .ok incEncCls r)
    (hgIncDec : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e "IncrementalDecoder" r = .ok incDecCls r)
    (hgStream1 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e (if streamSwapped then "StreamWriter" else "StreamReader") r = .ok stream1 r)
    (hgStream2 : ∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e (if streamSwapped then "StreamReader" else "StreamWriter") r = .ok stream2 r)
    (hkw : kwNames kwRef rt5 = .ok kw rt5)
    (hnoMethCI : methodParts codecInfoCls rt5 = .ok none rt5)
    (hnotFnCI : isFunction codecInfoCls rt5 = .ok false rt5)
    (hcallCI : ∀ ctx, om.call ctx codecInfoCls
      [.str modName, encFn, decFn, incEncCls, incDecCls, stream1, stream2] kw rt5 = .ok res rt6) :
    ∀ fuel : Nat,
      evalFrame P om (fuel + 19) f none rt =
        .ok res { rt6 with pyRecursionRemaining := rt6.pyRecursionRemaining + 1 } := by
  intro fuel
  rw [evalFrame_enter P om (fuel + 19) f rt hrec]
  simp only [enterState, hptr, hstk]
  rw [runLoop_RESUME (hc := hc) (hi := rfl) (hp := hpend)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodecs _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrCI _)]
  rw [runLoop_PUSH_NULL (hc := hc) (hi := rfl)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodec1 _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := []) (self := .null) (callable := codecCls)
    (hnoMeth := Or.inr hnoMethCodec1) (hnotFn := hnotFnCodec1)
    (hcall := hcallCodec1 _) (hpend := hpend2)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrEnc _)]
  rw [runLoop_LOAD_GLOBAL_ok1 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgCodec2 _ _ rfl rfl rfl)]
  rw [runLoop_CALL_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := []) (self := .null) (callable := codecCls)
    (hnoMeth := Or.inr hnoMethCodec2) (hnotFn := hnotFnCodec2)
    (hcall := hcallCodec2 _) (hpend := hpend4)]
  rw [runLoop_LOAD_ATTR_plain_ok (hc := hc) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl)
    (hattr := hattrDec _)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgIncEnc _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgIncDec _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgStream1 _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_GLOBAL_ok0 (hc := hc) (hi := rfl) (hpnull := rfl) (hname := rfl)
    (hglob := hgStream2 _ _ rfl rfl rfl)]
  rw [runLoop_LOAD_CONST (hc := hc) (hi := rfl) (hk := rfl)]
  rw [runLoop_CALL_KW_ext_ok (hc := hc) (hi := rfl) (hst := rfl) (hlen := rfl)
    (argsRev := [stream2, stream1, incDecCls, incEncCls, decFn, encFn, .str modName])
    (self := .null) (callable := codecInfoCls)
    (hkw := hkw) (hnoMeth := Or.inr hnoMethCI)
    (hnotFn := hnotFnCI) (hcall := hcallCI _)]
  rw [runLoop_RETURN_VALUE_top (htr := htr) (htri := rfl) (hc := hc) (hi := rfl)
    (hst := rfl) (hprev := rfl) (hown := hown)]

/-- Full 5-method behavioral bytecode specification instantiated for one extracted `CharmapCodecEntry`. -/
def CharmapCodecSpec (entry : CharmapCodecEntry) : Prop :=
  (∀ P om f rt input errors codecsVal fn encTable res rt1 rt2,
    P[0]? = some trampolineCode → P[f.code]? = some entry.codeEncode →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[1]? = some input → f.fast[2]? = some errors →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r) →
    (∀ ctx, om.getAttr ctx codecsVal "charmap_encode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e entry.encGlobal r = .ok encTable r) →
    methodParts fn rt1 = .ok none rt1 →
    isFunction fn rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx fn [input, errors, encTable] [] rt1 = .ok res rt2) →
    rt2.pendingExc = .null →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .ok res { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt (raw : List UInt8) errors codecsVal fn (tableStr : String)
      (errH : PyLean.UnicodeObj.ErrHandler) (resOf : PyLean.UnicodeObj.Str → Val) rt1 rt2,
    P[0]? = some trampolineCode → P[f.code]? = some entry.codeDecode →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[1]? = some (.bytes raw) → f.fast[2]? = some errors →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r) →
    (∀ ctx, om.getAttr ctx codecsVal "charmap_decode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e "decoding_table" r = .ok (.str tableStr) r) →
    methodParts fn rt1 = .ok none rt1 →
    isFunction fn rt1 = .ok false rt1 →
    (∀ ctx s,
      PyLean.UnicodeObj.charmapDecode (raw.map UInt8.toNat)
        (PyLean.UnicodeObj.DecMap.str (tableStr.toList.map Char.toNat)) errH = .ok s →
      om.call ctx fn [.bytes raw, errors, .str tableStr] [] rt1 = .ok (resOf s) rt2) →
    rt2.pendingExc = .null →
    (∀ x ∈ raw.map UInt8.toNat,
      x < (tableStr.toList.map Char.toNat).length ∧
        (tableStr.toList.map Char.toNat).getD x 0 ≠ 0xfffe) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 9) f none rt =
        .ok (resOf ((raw.map UInt8.toNat).map ((tableStr.toList.map Char.toNat).getD · 0)))
          { rt2 with pyRecursionRemaining := rt2.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt self input codecsVal fn selfErrs encTable pair res rt1 rt2 rt3 rt4,
    P[0]? = some trampolineCode → P[f.code]? = some entry.codeIncEncode →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self → f.fast[1]? = some input →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r) →
    (∀ ctx, om.getAttr ctx codecsVal "charmap_encode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1) →
    (∀ ctx, om.getAttr ctx self "errors" rt1 = .ok selfErrs rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e entry.encGlobal r = .ok encTable r) →
    methodParts fn rt2 = .ok none rt2 →
    isFunction fn rt2 = .ok false rt2 →
    (∀ ctx, om.call ctx fn [input, selfErrs, encTable] [] rt2 = .ok pair rt3) →
    rt3.pendingExc = .null →
    (∀ ctx, om.binaryOp ctx 26 pair (.int 0) rt3 = .ok res rt4) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 12) f none rt =
        .ok res { rt4 with pyRecursionRemaining := rt4.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt self input codecsVal fn selfErrs decTable pair res rt1 rt2 rt3 rt4,
    P[0]? = some trampolineCode → P[f.code]? = some entry.codeIncDecode →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    f.fast[0]? = some self → f.fast[1]? = some input →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r) →
    (∀ ctx, om.getAttr ctx codecsVal "charmap_decode"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok fn rt1) →
    (∀ ctx, om.getAttr ctx self "errors" rt1 = .ok selfErrs rt2) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt2 → loadGlobal e "decoding_table" r = .ok decTable r) →
    methodParts fn rt2 = .ok none rt2 →
    isFunction fn rt2 = .ok false rt2 →
    (∀ ctx, om.call ctx fn [input, selfErrs, decTable] [] rt2 = .ok pair rt3) →
    rt3.pendingExc = .null →
    (∀ ctx, om.binaryOp ctx 26 pair (.int 0) rt3 = .ok res rt4) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 12) f none rt =
        .ok res { rt4 with pyRecursionRemaining := rt4.pyRecursionRemaining + 1 }) ∧
  (∀ P om f rt kwRef kw codecsVal codecInfoCls codecCls cInst1 encFn cInst2 decFn
      incEncCls incDecCls stream1 stream2 res rt1 rt2 rt3 rt4 rt5 rt6,
    P[0]? = some trampolineCode → P[f.code]? = some (entry.codeGetRegEntry kwRef) →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } →
      loadGlobal e "codecs" r = .ok codecsVal r) →
    (∀ ctx, om.getAttr ctx codecsVal "CodecInfo"
      { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 } = .ok codecInfoCls rt1) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt1 → loadGlobal e "Codec" r = .ok codecCls r) →
    methodParts codecCls rt1 = .ok none rt1 →
    isFunction codecCls rt1 = .ok false rt1 →
    (∀ ctx, om.call ctx codecCls [] [] rt1 = .ok cInst1 rt2) →
    rt2.pendingExc = .null →
    (∀ ctx, om.getAttr ctx cInst1 "encode" rt2 = .ok encFn rt3) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt3 → loadGlobal e "Codec" r = .ok codecCls r) →
    methodParts codecCls rt3 = .ok none rt3 →
    isFunction codecCls rt3 = .ok false rt3 →
    (∀ ctx, om.call ctx codecCls [] [] rt3 = .ok cInst2 rt4) →
    rt4.pendingExc = .null →
    (∀ ctx, om.getAttr ctx cInst2 "decode" rt4 = .ok decFn rt5) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e "IncrementalEncoder" r = .ok incEncCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e "IncrementalDecoder" r = .ok incDecCls r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e (if entry.streamSwapped then "StreamWriter" else "StreamReader") r = .ok stream1 r) →
    (∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins →
      r.rt = rt5 → loadGlobal e (if entry.streamSwapped then "StreamReader" else "StreamWriter") r = .ok stream2 r) →
    kwNames kwRef rt5 = .ok kw rt5 →
    methodParts codecInfoCls rt5 = .ok none rt5 →
    isFunction codecInfoCls rt5 = .ok false rt5 →
    (∀ ctx, om.call ctx codecInfoCls
      [.str (regNameOf entry), encFn, decFn, incEncCls, incDecCls, stream1, stream2] kw rt5 = .ok res rt6) →
    ∀ fuel : Nat,
      evalFrame P om (fuel + 19) f none rt =
        .ok res { rt6 with pyRecursionRemaining := rt6.pyRecursionRemaining + 1 })

theorem MatchesTemplate.toSpec {e : CharmapCodecEntry} (hm : MatchesTemplate e) :
    CharmapCodecSpec e := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro P om f rt input errors codecsVal fn encTable res rt1 rt2
      htr hc hptr hstk hown hrec hpend hf1 hf2 hgC hattr hgT hnm hnf hcall hp2
    rw [hm.1] at hc
    exact charmap_codec_encode_wp P om f rt e.encGlobal input errors codecsVal fn encTable res rt1 rt2
      htr hc hptr hstk hown hrec hpend hf1 hf2 hgC hattr hgT hnm hnf hcall hp2
  · intro P om f rt raw errors codecsVal fn tableStr errH resOf rt1 rt2
      htr hc hptr hstk hown hrec hpend hf1 hf2 hgC hattr hgT hnm hnf hdc hp2 hb
    rw [hm.2.1] at hc
    exact charmap_codec_decode_unicode_bridge P om f rt raw errors codecsVal fn tableStr errH resOf rt1 rt2
      htr hc hptr hstk hown hrec hpend hf1 hf2 hgC hattr hgT hnm hnf hdc hp2 hb
  · intro P om f rt self input codecsVal fn selfErrs encTable pair res rt1 rt2 rt3 rt4
      htr hc hptr hstk hown hrec hpend hf0 hf1 hgC hattrF hattrE hgT hnm hnf hcall hp3 hsub
    rw [hm.2.2.1] at hc
    exact charmap_inc_encode_wp P om f rt e.encGlobal self input codecsVal fn selfErrs encTable pair res
      rt1 rt2 rt3 rt4 htr hc hptr hstk hown hrec hpend hf0 hf1 hgC hattrF hattrE hgT hnm hnf hcall hp3 hsub
  · intro P om f rt self input codecsVal fn selfErrs decTable pair res rt1 rt2 rt3 rt4
      htr hc hptr hstk hown hrec hpend hf0 hf1 hgC hattrF hattrE hgT hnm hnf hcall hp3 hsub
    rw [hm.2.2.2.1] at hc
    exact charmap_inc_decode_wp P om f rt self input codecsVal fn selfErrs decTable pair res
      rt1 rt2 rt3 rt4 htr hc hptr hstk hown hrec hpend hf0 hf1 hgC hattrF hattrE hgT hnm hnf hcall hp3 hsub
  · intro P om f rt kwRef kw codecsVal codecInfoCls codecCls cInst1 encFn cInst2 decFn
      incEncCls incDecCls stream1 stream2 res rt1 rt2 rt3 rt4 rt5 rt6
      htr hc hptr hstk hown hrec hpend hgC hattrCI hgC1 hnm1 hnf1 hcallC1 hp2 hattrEnc
      hgC2 hnm2 hnf2 hcallC2 hp4 hattrDec hgIE hgID hgS1 hgS2 hkw hnmCI hnfCI hcallCI
    rw [hm.2.2.2.2 kwRef] at hc
    exact charmap_getregentry_wp P om f rt (regNameOf e) e.streamSwapped kwRef kw codecsVal codecInfoCls
      codecCls cInst1 encFn cInst2 decFn incEncCls incDecCls stream1 stream2 res
      rt1 rt2 rt3 rt4 rt5 rt6 htr hc hptr hstk hown hrec hpend hgC hattrCI hgC1 hnm1 hnf1 hcallC1 hp2
      hattrEnc hgC2 hnm2 hnf2 hcallC2 hp4 hattrDec hgIE hgID hgS1 hgS2 hkw hnmCI hnfCI hcallCI

/-- Kernel definitional verification (`rfl`) that all 70 extracted `Lib/encodings/*.py` charmap
codecs match the 5 canonical bytecode templates identically (including all `.CACHE` slots). -/
theorem all70_encodings_match_template :
    ForallList MatchesTemplate allCharmapCodecs := by
  unfold allCharmapCodecs
  repeat (first | exact .nil | refine .cons ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩ ?_)

theorem all70_encodings_mem_match :
    ∀ e ∈ allCharmapCodecs, MatchesTemplate e :=
  all70_encodings_match_template.mem

theorem all70_encodings_count : allCharmapCodecs.length = 70 := rfl

/-- End-to-end WP verification covering all `70 × 5 = 350` `Lib/encodings/*.py` charmap-table functions. -/
theorem all70_charmap_codecs_proven :
    ForallList CharmapCodecSpec allCharmapCodecs :=
  listForall_imp (fun _ h => h.toSpec) all70_encodings_match_template

theorem all70_charmap_codecs_mem_proven :
    ∀ e ∈ allCharmapCodecs, CharmapCodecSpec e :=
  all70_charmap_codecs_proven.mem

end PyLean.Bytecode.EncodingsWP
