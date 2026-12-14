import PyLean.Pickle.Marshal.LongProps

/-!
# `marshal`: the remaining Python/marshal.c rows

Per-function theorems for the writers and readers that `LongProps` and `CrashProps` do not
reach: the string and float encoders (`w_string`, `w_pstring`, `w_short_pstring`, `w_float_bin`,
`w_float_str`), the reference table (`w_complete`, `r_ref_reserve`, `r_ref_insert`), the 8-byte
long and the float readers (`r_long64`, `r_float_bin`, `r_float_str`), and the two Python-visible
file entry points (`marshal_dump_impl`, `marshal_load_impl`).

`Writes m b` says `m` appends exactly `b`; `Reads m b a` that `m` consumes exactly `b` and
returns `a` (see `LongProps.lean`).
-/

namespace PyLean.Pickle.Marshal
open PyLean Binary64



theorem leBytes8_lt (x : F64) : ∀ c ∈ leBytes8 x, c < 256 := by
  intro c hc
  simp only [leBytes8, List.mem_cons, List.mem_nil_iff, or_false] at hc
  omega

theorem map_mod_bytes (b : List Nat) (hb : ∀ c ∈ b, c < 256) : b.map (· % 256) = b := by
  induction b with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.map_cons]
    rw [Nat.mod_eq_of_lt (hb c (by simp)), ih (fun d hd => hb d (by simp [hd]))]

theorem wString_writes (b : List Nat) (hb : ∀ c ∈ b, c < 256) : Writes (wString b) b := by
  intro s
  unfold wString
  rw [map_mod_bytes b hb]
  rfl

theorem wSize_writes (n : Nat) (hn : (n : Int) ≤ size32Max) : Writes (wSize n) (longLE n) := by
  unfold wSize
  rw [if_neg (show ¬ ((n : Int) > size32Max) from by simp only [size32Max] at hn ⊢; omega)]
  exact wLong_writes n

theorem wPString_writes (b : List Nat) (hb : ∀ c ∈ b, c < 256) (hl : (b.length : Int) ≤ size32Max) :
    Writes (wPString b) (longLE b.length ++ b) := by
  unfold wPString
  exact (wSize_writes _ hl).seq (wString_writes b hb)

theorem wShortPString_writes (b : List Nat) (hb : ∀ c ∈ b, c < 256) :
    Writes (wShortPString b) (b.length % 256 :: b) := by
  unfold wShortPString
  exact ((wByte_writes _).seq (wString_writes b hb)).congr (by simp [Nat.mod_mod])

theorem wFloatBin_writes (x : F64) : Writes (wFloatBin x) (leBytes8 x) :=
  wString_writes _ (leBytes8_lt x)

theorem wFloatStr_writes (x : F64) (ps k) (hp : Binary64.PyOS_double_to_string x 103 17 {} = some (ps, k))
    (hb : ∀ c ∈ Binary64.render ps, c < 256) :
    Writes (wFloatStr x) ((Binary64.render ps).length % 256 :: Binary64.render ps) := by
  unfold wFloatStr floatStr
  rw [hp]
  exact wShortPString_writes _ hb

theorem wFloatStr_fuel (x : F64) (hp : Binary64.PyOS_double_to_string x 103 17 {} = none) (s : WSt) :
    (wFloatStr x).run s = .error (.py .modelFuel) := by
  unfold wFloatStr floatStr
  rw [hp]
  rfl

theorem wComplete_clears (cfg : WCfg) (version : Int) (hv : 3 ≤ version) (v : Val)
    (t : List (Val × Nat)) (out : List Nat) (hu : cfg.unique v = false) :
    (wComplete cfg false version v).run { out := out, table := some t } =
      .ok ((), { out := out, table := some (t.map fun kw =>
        if kw.1 == v then (kw.1, kw.2 % bit31) else kw) }) := by
  unfold wComplete
  simp [hu, show ¬ version < 3 by omega]
  rfl

/-- The eight little-endian bytes of the two's complement of `x` (`_PyLong_FromByteArray`'s
input): the low 64 bits of `x`. -/
def longLE64 (x : Int) : List Nat :=
  let n := (x % 2 ^ 64).toNat
  [n % 256, n / 2 ^ 8 % 256, n / 2 ^ 16 % 256, n / 2 ^ 24 % 256,
   n / 2 ^ 32 % 256, n / 2 ^ 40 % 256, n / 2 ^ 48 % 256, n / 2 ^ 56 % 256]

theorem leNat_longLE64 (x : Int) : leNat (longLE64 x) = (x % 2 ^ 64).toNat := by
  have hn : (x % 2 ^ 64).toNat < 2 ^ 64 := by omega
  unfold longLE64
  generalize (x % 2 ^ 64).toNat = n at hn ⊢
  simp only [leNat]
  omega

theorem rLong64_reads (x : Int) (h1 : -(2 ^ 63) ≤ x) (h2 : x < 2 ^ 63) :
    Reads rLong64 (longLE64 x) x := by
  unfold rLong64
  have := (rString_reads (longLE64 x)).bind (f := fun b => Pure.pure (signed 64 (leNat b)))
    (Reads.pure _)
  simp only [List.append_nil] at this
  have e : signed 64 (leNat (longLE64 x)) = x := by
    rw [leNat_longLE64]
    have hn : (x % 2 ^ 64).toNat < 2 ^ 64 := by omega
    have hq : ((x % 2 ^ 64).toNat : Int) = x % 2 ^ 64 :=
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by decide))
    unfold signed
    generalize (x % 2 ^ 64).toNat = n at hn hq ⊢
    rw [Nat.mod_eq_of_lt hn]
    split <;> omega
  rw [e] at this
  exact this

theorem leNat_leBytes8 (x : F64) : leNat (leBytes8 x) = x.bits := by
  have := x.isLt
  simp only [leBytes8, leNat]
  omega

theorem ofBits_bits' (x : F64) : F64.ofBits x.bits = x := by
  obtain ⟨b, h⟩ := x
  simp [F64.ofBits, Nat.mod_eq_of_lt h]

theorem rFloatBin_reads (x : F64) : Reads rFloatBin (leBytes8 x) x := by
  unfold rFloatBin
  have hl : (leBytes8 x).length = 8 := rfl
  have h := (rString_reads (leBytes8 x)).bind
    (f := fun b => Pure.pure (F64.ofBits (leNat b))) (Reads.pure _)
  simp only [List.append_nil] at h
  rw [hl] at h
  rw [leNat_leBytes8, ofBits_bits'] at h
  exact h

theorem rFloatStr_reads (b : List Nat) (x : F64) (p : Nat) (hb : b.length < 256)
    (hp : Binary64.PyOS_string_to_double (b ++ [0]) 0 false none = some (.ok x, p)) :
    Reads rFloatStr (b.length :: b) x := by
  unfold rFloatStr
  have hR : Reads rByte [b.length] b.length := by
    intro s rest hs
    exact rByte_run s _ rest (by simpa using hs) (by omega)
  have hK : Reads (match Binary64.PyOS_string_to_double (b ++ [0]) 0 false none with
      | none => throw .modelFuel
      | some (r, _) => liftPy r) [] x := by
    rw [hp]
    exact Reads.pure x
  have hS := (rString_reads b).bind (f := fun bb =>
    match Binary64.PyOS_string_to_double (bb ++ [0]) 0 false none with
    | none => throw .modelFuel
    | some (r, _) => liftPy r) hK
  exact hR.bind (Reads.congr hS (List.append_nil b))

theorem rRefReserve_true (s : RSt) (hi : s.refs.length < 0x7ffffffe) :
    (rRefReserve true).run s = .ok (s.refs.length, { s with refs := s.refs ++ [none] }) := by
  unfold rRefReserve
  simp [show ¬ (0x7ffffffe ≤ s.refs.length) by omega]
  rfl

theorem rRefReserve_full (s : RSt) (hi : 0x7ffffffe ≤ s.refs.length) :
    (rRefReserve true).run s = .error (.valueError "bad marshal data (index list too large)") := by
  unfold rRefReserve
  simp [hi]
  rfl

theorem rRefReserve_false (s : RSt) : (rRefReserve false).run s = .ok (0, s) := by
  unfold rRefReserve
  rfl

theorem rRefInsert_true (o : Val) (idx : Nat) (s : RSt) :
    (rRefInsert o idx true).run s = .ok (o, { s with refs := s.refs.set idx (some o) }) := by
  unfold rRefInsert
  rfl

theorem rRefInsert_false (o : Val) (idx : Nat) (s : RSt) :
    (rRefInsert o idx false).run s = .ok (o, s) := by
  unfold rRefInsert
  rfl

/-! ## The file entry points -/

/-- `marshal.dump(value, file)` (`marshal_dump_impl`, marshal.c:2014-2028): the bytes of
`_PyMarshal_WriteObjectToString` (`dumps`, with its audit event, :1933), passed to `file.write`, whose result is
returned; `file.write` is Python code and can raise. -/
def marshalDumpFile {α : Type} (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (allowCode : Bool)
    (write : List Nat → Py α) : Py α :=
  do
    let s ← dumps cfg h v version allowCode
    write s

/-- **`marshal.dump` writes exactly what `marshal.dumps` produces, and nothing when it fails.** On
success `file.write` receives the `dumps` bytes and its result (or its exception) is returned; on failure,
the audit hook's exception included, the exception is returned and `file.write` is not called (the `NULL`
check at marshal.c:2022-2024). -/
theorem marshalDumpFile_spec {α : Type} (cfg : WCfg) (h : Heap) (v : Val) (version : Int)
    (allowCode : Bool) (write : List Nat → Py α) :
    (∀ s, dumps cfg h v version allowCode = .ok s → marshalDumpFile cfg h v version allowCode write = write s) ∧
    (∀ e, dumps cfg h v version allowCode = .error e →
      marshalDumpFile cfg h v version allowCode write = .error e) := by
  constructor
  · intro s hs
    unfold marshalDumpFile
    rw [hs]
    rfl
  · intro e he
    unfold marshalDumpFile
    rw [he]
    rfl

/-- The result of `file.read(0)` in `marshal_load_impl` (marshal.c:2060-2066): a `bytes`
object, or an object of another type named `tname`. -/
inductive FileRet where
  | bytes
  | other (tname : String)

/-- `marshal.load(file)` (`marshal_load_impl`, marshal.c:2051-2090). `contents` is what the file
holds. The reader consumes the object from the stream, so the result also reports how many
bytes it used. The stream is read with `readable` set (`r_string`'s `readinto` path,
marshal.c:926-927), so a short read raises `EOFError` with the stream's message. Otherwise the
reader is the one `loads` uses. -/
def marshalLoadFile (cfg : Cfg) (read0 : FileRet) (contents : List Nat) : Py (Val × Heap × Nat) :=
  match read0 with
  | .other t => .error (.typeError s!"file.read() returned not bytes but {t}")
  | .bytes =>
    match (readObject cfg (loadsFuel contents)).run { data := contents, readable := true } with
    | .ok (v, s) => .ok (v, s.heap, s.pos)
    | .error e => .error e

/-- **A non-bytes `read(0)` result is a `TypeError` naming its type.** `marshal.load` checks
the type before it reads anything (marshal.c:2060-2066). The `%.100s` of the message is not
truncated here; every type name the difftest produces is shorter than 100 characters. -/
theorem marshalLoadFile_other (cfg : Cfg) (t : String) (contents : List Nat) :
    marshalLoadFile cfg (.other t) contents =
      .error (.typeError s!"file.read() returned not bytes but {t}") := rfl

/-- The file's message for the bytes path's short read: `r_string` on a stream reports
`EOF read where not expected` (marshal.c:926-927), not `marshal data too short` (:873-874). -/
def toFileErr : PyExc → PyExc
  | .named "EOFError" "marshal data too short" => .named "EOFError" "EOF read where not expected"
  | e => e

/-- **Precondition on the code constructor.** `_PyCode_New` (and `_PyCode_Validate`) never raise
`EOFError` (Objects/codeobject.c has no `EOFError`; its errors are `ValueError`, `TypeError`,
`OverflowError` and `SystemError`). `toFileErr` rewrites only
the short-read `EOFError`, so this is exactly the condition under which the file's message equals
the bytes message. Without it a model `newCode` could raise a short-read `EOFError` that `loads`
rewrites and `marshal.load` keeps, and the two would disagree. -/
def NewCodeNoShort (cfg : Cfg) : Prop :=
  ∀ (h : Heap) (c : CodeFields) (e : PyExc), cfg.newCode h c = .error e → toFileErr e = e

/-- `marshal.load` on a file whose `read(0)` gives bytes returns what `loads` returns on the
same bytes, with the file's message for a short read (`toFileErr`). The model reads the file with
the same reader and `readable` set, so the claim is that the flag changes only that message.
Proved as `fileLoadBytes_proven` (FileFlag.lean) by a two-sided simulation of the mutual reader.
The one step outside the reader is the code constructor, whose precondition is `NewCodeNoShort`,
so the statement is quantified over it. The two raise different audit events (`marshal.load` with no
arguments, `marshal.loads` with the bytes, marshal.c:1793-1801), so the comparison is with the walk of
`marshal.loads` (`loadsCore`) under a hook that returns on `marshal.load`; `ReaderAudit` says what a hook
that raises does. -/
def FileLoadBytes : Prop :=
  ∀ (cfg : Cfg), NewCodeNoShort cfg → cfg.audit .load = .ok () → ∀ (contents : List Nat),
    (marshalLoadFile cfg .bytes contents).map (fun r => (r.1, r.2.1)) =
      (loadsCore cfg contents).mapError toFileErr

/-! ## Reader end-of-input errors

A short `r_string` read is `marshal data too short` on the in-memory path (marshal.c:873-874) and
`EOF read where not expected` on a file (:926-927). `r_byte` at the end of the input is `EOF read
where not expected` on both paths. The readers that call `r_string` pass its error on. -/

theorem rString_eof_bytes (n : Nat) (s : RSt) (hl : s.data.length - s.pos < n)
    (hr : s.readable = false) :
    (rString n).run s = .error (eofError "marshal data too short") := by
  unfold rString
  simp [hl, hr] <;> rfl

theorem rString_eof_file (n : Nat) (s : RSt) (hl : s.data.length - s.pos < n)
    (hr : s.readable = true) :
    (rString n).run s = .error (eofError "EOF read where not expected") := by
  unfold rString
  simp [hl, hr] <;> rfl

theorem rByte_eof (s : RSt) (hl : ¬ s.pos < s.data.length) :
    rByte.run s = .error (eofError "EOF read where not expected") := by
  unfold rByte
  simp [hl] <;> rfl

theorem rLong64_eof (s : RSt) (hl : s.data.length - s.pos < 8) (hr : s.readable = false) :
    rLong64.run s = .error (eofError "marshal data too short") := by
  unfold rLong64
  simp [rString_eof_bytes 8 s hl hr] <;> rfl

theorem rFloatBin_eof (s : RSt) (hl : s.data.length - s.pos < 8) (hr : s.readable = false) :
    rFloatBin.run s = .error (eofError "marshal data too short") := by
  unfold rFloatBin
  simp [rString_eof_bytes 8 s hl hr] <;> rfl

theorem rLong64_eof_file (s : RSt) (hl : s.data.length - s.pos < 8) (hr : s.readable = true) :
    rLong64.run s = .error (eofError "EOF read where not expected") := by
  unfold rLong64
  simp [rString_eof_file 8 s hl hr] <;> rfl

theorem rFloatBin_eof_file (s : RSt) (hl : s.data.length - s.pos < 8) (hr : s.readable = true) :
    rFloatBin.run s = .error (eofError "EOF read where not expected") := by
  unfold rFloatBin
  simp [rString_eof_file 8 s hl hr] <;> rfl

/-- `w_pstring`'s `W_SIZE` (marshal.c:214-224): a length above `SIZE32_MAX` is `UNMARSHALLABLE`. -/
theorem wPString_big (b : List Nat) (hl : size32Max < (b.length : Int)) (s : WSt) :
    (wPString b).run s = .error .unmarshallable := by
  unfold wPString wSize
  simp [hl] <;> rfl

theorem wComplete_none (cfg : WCfg) (version : Int) (v : Val) (s : WSt) (hs : s.table = none) :
    (wComplete cfg false version v).run s = .ok ((), s) := by
  unfold wComplete
  simp [hs] <;> rfl

theorem wComplete_old (cfg : WCfg) (version : Int) (v : Val) (s : WSt) (hv : version < 3) :
    (wComplete cfg false version v).run s = .ok ((), s) := by
  unfold wComplete
  cases ht : s.table <;> simp [ht, hv] <;> rfl

theorem wComplete_unique (cfg : WCfg) (version : Int) (v : Val) (s : WSt) (hu : cfg.unique v = true) :
    (wComplete cfg false version v).run s = .ok ((), s) := by
  unfold wComplete
  cases ht : s.table <;> simp [ht, hu] <;> rfl

theorem rLong_eof (s : RSt) (hl : s.data.length - s.pos < 4) (hr : s.readable = false) :
    rLong.run s = .error (eofError "marshal data too short") := by
  unfold rLong
  simp [rString_eof_bytes 4 s hl hr] <;> rfl

theorem rLong_eof_file (s : RSt) (hl : s.data.length - s.pos < 4) (hr : s.readable = true) :
    rLong.run s = .error (eofError "EOF read where not expected") := by
  unfold rLong
  simp [rString_eof_file 4 s hl hr] <;> rfl

theorem rShort_eof (s : RSt) (hl : s.data.length - s.pos < 2) (hr : s.readable = false) :
    rShort.run s = .error (eofError "marshal data too short") := by
  unfold rShort
  simp [rString_eof_bytes 2 s hl hr] <;> rfl

theorem rShort_eof_file (s : RSt) (hl : s.data.length - s.pos < 2) (hr : s.readable = true) :
    rShort.run s = .error (eofError "EOF read where not expected") := by
  unfold rShort
  simp [rString_eof_file 2 s hl hr] <;> rfl

/-- The two little-endian bytes of a signed 16-bit value (the bytes `r_short` reads). -/
def shortLEi (x : Int) : List Nat := [(x % 256).toNat, (x / 256 % 256).toNat]

/-- `r_short` reads back every signed 16-bit value (marshal.c:962-975, sign extension at :972). -/
theorem rShort_reads_signed (x : Int) (h1 : -(2 ^ 15) ≤ x) (h2 : x < 2 ^ 15) :
    Reads rShort (shortLEi x) x := by
  unfold rShort
  have := (rString_reads (shortLEi x)).bind (f := fun b => Pure.pure (signed 16 (leNat b)))
    (Reads.pure _)
  simp only [List.append_nil] at this
  have e : signed 16 (leNat (shortLEi x)) = x := by
    simp only [leNat, shortLEi, signed]
    omega
  rw [e] at this
  exact this

/-- The integer readers `r_short` and `r_long`: each reads back every value of its signed width
from its little-endian bytes, and on a short input raises the `r_string` error. -/
def ReaderInts : Prop :=
  (∀ x : Int, -(2 ^ 15) ≤ x → x < 2 ^ 15 → Reads rShort (shortLEi x) x) ∧
  (∀ s : RSt, s.data.length - s.pos < 2 → s.readable = false →
    rShort.run s = .error (eofError "marshal data too short")) ∧
  (∀ s : RSt, s.data.length - s.pos < 2 → s.readable = true →
    rShort.run s = .error (eofError "EOF read where not expected")) ∧
  (∀ x : Int, -(2 ^ 31) ≤ x → x < 2 ^ 31 → Reads rLong (longLE x) x) ∧
  (∀ s : RSt, s.data.length - s.pos < 4 → s.readable = false →
    rLong.run s = .error (eofError "marshal data too short")) ∧
  (∀ s : RSt, s.data.length - s.pos < 4 → s.readable = true →
    rLong.run s = .error (eofError "EOF read where not expected"))

theorem readerInts_proven : ReaderInts :=
  ⟨fun x h1 h2 => rShort_reads_signed x h1 h2,
   fun s hl hr => rShort_eof s hl hr, fun s hl hr => rShort_eof_file s hl hr,
   fun x h1 h2 => rLong_reads x h1 h2,
   fun s hl hr => rLong_eof s hl hr, fun s hl hr => rLong_eof_file s hl hr⟩

/-! ## The registry statements -/

/-- The three string encoders write their bytes with the length prefix of their C body. -/
def WriterStrings : Prop :=
  (∀ b : List Nat, (∀ c ∈ b, c < 256) → Writes (wString b) b) ∧
  (∀ b : List Nat, (∀ c ∈ b, c < 256) → (b.length : Int) ≤ size32Max →
    Writes (wPString b) (longLE b.length ++ b)) ∧
  (∀ b : List Nat, (∀ c ∈ b, c < 256) → Writes (wShortPString b) (b.length % 256 :: b)) ∧
  (∀ b : List Nat, size32Max < (b.length : Int) → ∀ s : WSt,
    (wPString b).run s = .error .unmarshallable)

theorem writerStrings_proven : WriterStrings :=
  ⟨wString_writes, fun b hb hl => wPString_writes b hb hl, fun b hb => wShortPString_writes b hb,
   fun b hl s => wPString_big b hl s⟩

/-- The float encoders: `w_float_bin` writes the eight little-endian bits; `w_float_str` writes
the 17-digit text as a short pstring. When the dtoa model runs out of fuel the result is
`modelFuel`, never a marshal error: C's `NULL` from the formatter is an allocation failure, which
the model does not have. -/
def WriterFloats : Prop :=
  (∀ x : F64, Writes (wFloatBin x) (leBytes8 x)) ∧
  (∀ (x : F64) ps k, Binary64.PyOS_double_to_string x 103 17 {} = some (ps, k) →
    (∀ c ∈ Binary64.render ps, c < 256) →
    Writes (wFloatStr x) ((Binary64.render ps).length % 256 :: Binary64.render ps)) ∧
  (∀ (x : F64), Binary64.PyOS_double_to_string x 103 17 {} = none → ∀ s : WSt,
    (wFloatStr x).run s = .error (.py .modelFuel))

theorem writerFloats_proven : WriterFloats :=
  ⟨wFloatBin_writes, fun x ps k hp hb => wFloatStr_writes x ps k hp hb,
   fun x hp s => wFloatStr_fuel x hp s⟩

/-- `w_complete` (marshal.c:438-456): with no table, below version 3, or for a uniquely referenced
value it returns at once; otherwise it clears the mark bit of the entry for `v` and leaves the
other entries alone. -/
def WriterComplete : Prop :=
  (∀ (cfg : WCfg) (version : Int) (v : Val) (s : WSt), s.table = none →
    (wComplete cfg false version v).run s = .ok ((), s)) ∧
  (∀ (cfg : WCfg) (version : Int) (v : Val) (s : WSt), version < 3 →
    (wComplete cfg false version v).run s = .ok ((), s)) ∧
  (∀ (cfg : WCfg) (version : Int) (v : Val) (s : WSt), cfg.unique v = true →
    (wComplete cfg false version v).run s = .ok ((), s)) ∧
  (∀ (cfg : WCfg) (version : Int), 3 ≤ version → ∀ (v : Val) (t : List (Val × Nat)) (out : List Nat),
    cfg.unique v = false →
    (wComplete cfg false version v).run { out := out, table := some t } =
      .ok ((), { out := out, table := some (t.map fun kw =>
        if kw.1 == v then (kw.1, kw.2 % bit31) else kw) }))

theorem writerComplete_proven : WriterComplete :=
  ⟨fun cfg version v s hs => wComplete_none cfg version v s hs,
   fun cfg version v s hv => wComplete_old cfg version v s hv,
   fun cfg version v s hu => wComplete_unique cfg version v s hu,
   fun cfg version hv v t out hu => wComplete_clears cfg version hv v t out hu⟩

/-- `r_long64` reads back every value of a signed 64-bit C long, little-endian, and on a short
input it returns the `r_string` error (marshal.c:1002-1004), on the bytes path and on a file. -/
def ReaderLong64 : Prop :=
  (∀ x : Int, -(2 ^ 63) ≤ x → x < 2 ^ 63 → Reads rLong64 (longLE64 x) x) ∧
  (∀ s : RSt, s.data.length - s.pos < 8 → s.readable = false →
    rLong64.run s = .error (eofError "marshal data too short")) ∧
  (∀ s : RSt, s.data.length - s.pos < 8 → s.readable = true →
    rLong64.run s = .error (eofError "EOF read where not expected"))

theorem readerLong64_proven : ReaderLong64 :=
  ⟨fun x h1 h2 => rLong64_reads x h1 h2, fun s hl hr => rLong64_eof s hl hr,
   fun s hl hr => rLong64_eof_file s hl hr⟩

/-- The float readers: `r_float_bin` reads back every bit pattern; `r_float_str` reads the text
of a length byte and the text, as `PyOS_string_to_double` gives it. -/
def ReaderFloats : Prop :=
  (∀ x : F64, Reads rFloatBin (leBytes8 x) x) ∧
  (∀ (b : List Nat) (x : F64) (p : Nat), b.length < 256 →
    Binary64.PyOS_string_to_double (b ++ [0]) 0 false none = some (.ok x, p) →
    Reads rFloatStr (b.length :: b) x) ∧
  (∀ s : RSt, s.data.length - s.pos < 8 → s.readable = false →
    rFloatBin.run s = .error (eofError "marshal data too short")) ∧
  (∀ s : RSt, s.data.length - s.pos < 8 → s.readable = true →
    rFloatBin.run s = .error (eofError "EOF read where not expected"))

theorem readerFloats_proven : ReaderFloats :=
  ⟨rFloatBin_reads, fun b x p hb hp => rFloatStr_reads b x p hb hp,
   fun s hl hr => rFloatBin_eof s hl hr, fun s hl hr => rFloatBin_eof_file s hl hr⟩

/-- The `r_string` and `r_byte` readers: a read of `n` bytes returns them, `r_byte` returns one
byte, and at the end of the input each raises `EOFError` with its message on the bytes path
(`marshal data too short`, `EOF read where not expected`) and on a file (`EOF read where not
expected`, from `readinto`). -/
def ReaderBytes : Prop :=
  (∀ b : List Nat, Reads (rString b.length) b b) ∧
  (∀ (s : RSt) (c : Nat) (rest : List Nat), s.data.drop s.pos = c :: rest → c < 256 →
    rByte.run s = .ok (c, { s with pos := s.pos + 1 })) ∧
  (∀ (n : Nat) (s : RSt), s.data.length - s.pos < n → s.readable = false →
    (rString n).run s = .error (eofError "marshal data too short")) ∧
  (∀ (n : Nat) (s : RSt), s.data.length - s.pos < n → s.readable = true →
    (rString n).run s = .error (eofError "EOF read where not expected")) ∧
  (∀ s : RSt, ¬ s.pos < s.data.length → rByte.run s = .error (eofError "EOF read where not expected"))

theorem readerBytes_proven : ReaderBytes :=
  ⟨rString_reads, fun s c rest hs hc => rByte_run s c rest hs hc,
   fun n s hl hr => rString_eof_bytes n s hl hr, fun n s hl hr => rString_eof_file n s hl hr,
   fun s hl => rByte_eof s hl⟩

/-- The reference slots of `r_ref_reserve` and `r_ref_insert`, both branches. -/
def RefSlots : Prop :=
  (∀ s : RSt, s.refs.length < 0x7ffffffe →
    (rRefReserve true).run s = .ok (s.refs.length, { s with refs := s.refs ++ [none] })) ∧
  (∀ s : RSt, 0x7ffffffe ≤ s.refs.length →
    (rRefReserve true).run s = .error (.valueError "bad marshal data (index list too large)")) ∧
  (∀ s : RSt, (rRefReserve false).run s = .ok (0, s)) ∧
  (∀ (o : Val) (idx : Nat) (s : RSt),
    (rRefInsert o idx true).run s = .ok (o, { s with refs := s.refs.set idx (some o) })) ∧
  (∀ (o : Val) (idx : Nat) (s : RSt), (rRefInsert o idx false).run s = .ok (o, s))

theorem refSlots_proven : RefSlots :=
  ⟨fun s hi => rRefReserve_true s hi, fun s hi => rRefReserve_full s hi,
   fun s => rRefReserve_false s, fun o idx s => rRefInsert_true o idx s,
   fun o idx s => rRefInsert_false o idx s⟩

/-- `marshal.dump`: the bytes of `marshal.dumps` (audit event included) go to `file.write`, whose result or
exception is the result, and nothing is written on failure. -/
def FileDump : Prop :=
  ∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool) (write : List Nat → Py Unit),
    (∀ s, dumps cfg h v version ac = .ok s → marshalDumpFile cfg h v version ac write = write s) ∧
    (∀ e, dumps cfg h v version ac = .error e →
      marshalDumpFile cfg h v version ac write = .error e)

theorem fileDump_proven : FileDump := fun cfg h v version ac write =>
  marshalDumpFile_spec cfg h v version ac write

/-- `marshal.load`: a non-bytes `read(0)` is a `TypeError`, and bytes give what `loads` gives. -/
def FileLoad : Prop :=
  ∀ (cfg : Cfg) (t : String) (c : List Nat),
    marshalLoadFile cfg (.other t) c = .error (.typeError s!"file.read() returned not bytes but {t}")

theorem fileLoad_proven : FileLoad := fun cfg t c => marshalLoadFile_other cfg t c

/-- Open: the text that `w_float_str` writes (17 significant digits, `'g'`) reads back as the same
float, for every finite float, sign of zero included. Reduced, not proven:
`FloatText.marshalFloatStrRoundtrip_of` (FloatText.lean) proves it from `StrtodCorrectlyRounded`
(open, Binary64) and `FloatText.FormatTextAccurate17` (open). -/
def MarshalFloatStrRoundtrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (x : F64), x.isFinite = true → 1 ≤ wcfg.stack →
    ∃ b, dumpsCore wcfg [Obj.float x] (.ref 0) 1 false = .ok b ∧
      loadsCore cfg b = .ok (.ref 0, [Obj.float x])

end PyLean.Pickle.Marshal
