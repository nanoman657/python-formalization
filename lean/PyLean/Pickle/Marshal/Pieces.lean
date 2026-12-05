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

theorem wFloatStr_noMemory (x : F64) (hp : Binary64.PyOS_double_to_string x 103 17 {} = none) (s : WSt) :
    (wFloatStr x).run s = .error .noMemory := by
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
`_PyMarshal_WriteObjectToString`, passed to `file.write`, whose result is returned. -/
def marshalDumpFile {α : Type} (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (allowCode : Bool)
    (write : List Nat → Py α) : Py α :=
  do
    let s ← dumps cfg h v version allowCode
    write s

/-- **`marshal.dump` writes exactly what `dumps` produces, and nothing when it fails.** On
success `file.write` receives the `dumps` bytes and its result is returned; on failure the
exception is returned and `file.write` is not called (the `NULL` check at marshal.c:2022-2024). -/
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
bytes it used. A file whose `read` returns the bytes asked for behaves as the reader does on
`contents`; a short read raises `EOFError` as `loads` does (with the stream's message). -/
def marshalLoadFile (cfg : Cfg) (read0 : FileRet) (contents : List Nat) : Py (Val × Heap × Nat) :=
  match read0 with
  | .other t => .error (.typeError s!"file.read() returned not bytes but {t}")
  | .bytes =>
    match (readObject cfg (loadsFuel contents)).run { data := contents } with
    | .ok (v, s) => .ok (v, s.heap, s.pos)
    | .error e => .error e

/-- **A non-bytes `read(0)` result is a `TypeError` naming its type.** `marshal.load` checks
the type before it reads anything (marshal.c:2060-2066). The `%.100s` of the message is not
truncated here; every type name the difftest produces is shorter than 100 characters. -/
theorem marshalLoadFile_other (cfg : Cfg) (t : String) (contents : List Nat) :
    marshalLoadFile cfg (.other t) contents =
      .error (.typeError s!"file.read() returned not bytes but {t}") := rfl

/-- **`marshal.load` on a file whose `read(0)` gives bytes returns what `loads` returns on the
same bytes**: the same object and heap, or the same exception. -/
theorem marshalLoadFile_bytes (cfg : Cfg) (contents : List Nat) :
    (marshalLoadFile cfg .bytes contents).map (fun r => (r.1, r.2.1)) = loads cfg contents := by
  unfold marshalLoadFile loads
  cases hr : (readObject cfg (loadsFuel contents)).run { data := contents } with
  | error e => simp [hr, Except.map]
  | ok r =>
    obtain ⟨v, s⟩ := r
    simp [hr, Except.map]

/-! ## The registry statements -/

/-- The three string encoders write their bytes with the length prefix of their C body. -/
def WriterStrings : Prop :=
  (∀ b : List Nat, (∀ c ∈ b, c < 256) → Writes (wString b) b) ∧
  (∀ b : List Nat, (∀ c ∈ b, c < 256) → (b.length : Int) ≤ size32Max →
    Writes (wPString b) (longLE b.length ++ b)) ∧
  (∀ b : List Nat, (∀ c ∈ b, c < 256) → Writes (wShortPString b) (b.length % 256 :: b))

theorem writerStrings_proven : WriterStrings :=
  ⟨wString_writes, fun b hb hl => wPString_writes b hb hl, fun b hb => wShortPString_writes b hb⟩

/-- The float encoders: `w_float_bin` writes the eight little-endian bits; `w_float_str` writes
the 17-digit text as a short pstring, and a formatter failure is `NoMemory`. -/
def WriterFloats : Prop :=
  (∀ x : F64, Writes (wFloatBin x) (leBytes8 x)) ∧
  (∀ (x : F64) ps k, Binary64.PyOS_double_to_string x 103 17 {} = some (ps, k) →
    (∀ c ∈ Binary64.render ps, c < 256) →
    Writes (wFloatStr x) ((Binary64.render ps).length % 256 :: Binary64.render ps)) ∧
  (∀ (x : F64), Binary64.PyOS_double_to_string x 103 17 {} = none → ∀ s : WSt,
    (wFloatStr x).run s = .error .noMemory)

theorem writerFloats_proven : WriterFloats :=
  ⟨wFloatBin_writes, fun x ps k hp hb => wFloatStr_writes x ps k hp hb,
   fun x hp s => wFloatStr_noMemory x hp s⟩

/-- `w_complete` clears the mark bit of the entry for `v` and leaves the other entries alone,
on the writer path that reaches the table (version 3 or later, not uniquely referenced). -/
def WriterComplete : Prop :=
  ∀ (cfg : WCfg) (version : Int), 3 ≤ version → ∀ (v : Val) (t : List (Val × Nat)) (out : List Nat),
    cfg.unique v = false →
    (wComplete cfg false version v).run { out := out, table := some t } =
      .ok ((), { out := out, table := some (t.map fun kw =>
        if kw.1 == v then (kw.1, kw.2 % bit31) else kw) })

theorem writerComplete_proven : WriterComplete :=
  fun cfg version hv v t out hu => wComplete_clears cfg version hv v t out hu

/-- `r_long64` reads back every value of a signed 64-bit C long, little-endian. -/
def ReaderLong64 : Prop :=
  ∀ x : Int, -(2 ^ 63) ≤ x → x < 2 ^ 63 → Reads rLong64 (longLE64 x) x

theorem readerLong64_proven : ReaderLong64 := fun x h1 h2 => rLong64_reads x h1 h2

/-- The float readers: `r_float_bin` reads back every bit pattern; `r_float_str` reads the text
of a length byte and the text, as `PyOS_string_to_double` gives it. -/
def ReaderFloats : Prop :=
  (∀ x : F64, Reads rFloatBin (leBytes8 x) x) ∧
  (∀ (b : List Nat) (x : F64) (p : Nat), b.length < 256 →
    Binary64.PyOS_string_to_double (b ++ [0]) 0 false none = some (.ok x, p) →
    Reads rFloatStr (b.length :: b) x)

theorem readerFloats_proven : ReaderFloats :=
  ⟨rFloatBin_reads, fun b x p hb hp => rFloatStr_reads b x p hb hp⟩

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

/-- `marshal.dump`: the bytes of `dumps` go to `file.write`, and nothing is written on failure. -/
def FileDump : Prop :=
  ∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool) (write : List Nat → Py Unit),
    (∀ s, dumps cfg h v version ac = .ok s → marshalDumpFile cfg h v version ac write = write s) ∧
    (∀ e, dumps cfg h v version ac = .error e →
      marshalDumpFile cfg h v version ac write = .error e)

theorem fileDump_proven : FileDump := fun cfg h v version ac write =>
  marshalDumpFile_spec cfg h v version ac write

/-- `marshal.load`: a non-bytes `read(0)` is a `TypeError`, and bytes give what `loads` gives. -/
def FileLoad : Prop :=
  (∀ (cfg : Cfg) (t : String) (c : List Nat),
    marshalLoadFile cfg (.other t) c = .error (.typeError s!"file.read() returned not bytes but {t}")) ∧
  (∀ (cfg : Cfg) (c : List Nat),
    (marshalLoadFile cfg .bytes c).map (fun r => (r.1, r.2.1)) = loads cfg c)

theorem fileLoad_proven : FileLoad :=
  ⟨fun cfg t c => marshalLoadFile_other cfg t c, fun cfg c => marshalLoadFile_bytes cfg c⟩

/-- Open: the text that `w_float_str` writes (17 significant digits, `'g'`) reads back as the same
float, for every finite float, sign of zero included. Needs `PyOS_double_to_string(x, 'g', 17)`
and `PyOS_string_to_double` to round-trip; neither is proven in the Binary64 registry. -/
def MarshalFloatStrRoundtrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (x : F64), x.isFinite = true → 1 ≤ wcfg.stack →
    ∃ b, dumps wcfg [Obj.float x] (.ref 0) 1 false = .ok b ∧
      loads cfg b = .ok (.ref 0, [Obj.float x])

end PyLean.Pickle.Marshal
