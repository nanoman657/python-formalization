import UserModels.Basic

/-!
`Base64Decoder` (`python_multipart/decoders.py`) and the CPython 3.15.2 decoder
it calls, `binascii.a2b_base64` (`Modules/binascii.c`, `binascii_a2b_base64_impl`),
with `padded=True`, no `ignorechars`, no `alphabet`, `canonical=False`.

`base64.b64decode(val)` reaches it with `strict_mode=False` (the original code);
`base64.b64decode(val, validate=True)` with `strict_mode=True` (the patch).
The C fast path is an optimisation of the slow loop that is mirrored here; the
difftest covers both. A decoder that raises `DecodeError` is `none`; the class
and message are fixed by `decoders.py`, so nothing else is observable.
-/

namespace UserModels.B64

open UserModels

/-- `table_a2b_base64`; 64 stands for "not in the alphabet". -/
def table (c : UInt8) : UInt8 :=
  if 65 ≤ c ∧ c ≤ 90 then c - 65
  else if 97 ≤ c ∧ c ≤ 122 then c - 71
  else if 48 ≤ c ∧ c ≤ 57 then c + 4
  else if c = 43 then 62
  else if c = 47 then 63
  else 64

/-- The slow loop and the checks after it, for one `strict` mode. The state is
`(quad_pos, leftchar, pads)`; the result is what the rest of the input adds. -/
def go (strict : Bool) : Nat → UInt8 → Nat → Bytes → Option Bytes
  | qp, _, pads, [] =>
    if qp = 1 then none                                   -- "cannot be 1 more than a multiple of 4"
    else if qp ≠ 0 ∧ qp + pads < 4 then none              -- "Incorrect padding"
    else some []
  | qp, l, pads, ch :: rest =>
    if ch = EQ then
      if qp ≥ 2 ∧ qp + (pads + 1) ≤ 4 then go strict qp l (pads + 1) rest
      else if strict then none                            -- leading / excess padding
      else go strict qp l (pads + 1) rest
    else
      let v := table ch
      if v ≥ 64 then
        if strict then none                               -- "Only base64 data is allowed"
        else go strict qp l pads rest
      else if strict = true ∧ pads ≠ 0 then none          -- data after padding
      else
        match qp with
        | 0 => go strict 1 v 0 rest
        | 1 => (go strict 2 (v &&& 15) 0 rest).map (((l <<< 2) ||| (v >>> 4)) :: ·)
        | 2 => (go strict 3 (v &&& 3) 0 rest).map (((l <<< 4) ||| (v >>> 2)) :: ·)
        | _ => (go strict 0 0 0 rest).map (((l <<< 6) ||| v) :: ·)

def a2b (strict : Bool) (d : Bytes) : Option Bytes := go strict 0 0 0 d

/-- `data.translate(None, b" \t\r\n")`. -/
def strip (d : Bytes) : Bytes := d.filter (fun c => !(c == SPACE || c == TAB || c == CR || c == LF))

/-! ## The object -/

structure State where
  cache : Bytes := []
  padded : Bool := false

/-- `data[:decode_len]`, `decode_len = (len(data) // 4) * 4`. -/
def quadLen (d : Bytes) : Nat := d.length / 4 * 4

/-- Original `write` (`decoders.py:54-88`): `none` means `DecodeError`. -/
def writeOrig (s : State) (data : Bytes) : Option (Bytes × State) :=
  let d := s.cache ++ data
  let val := d.take (quadLen d)
  if val = [] then some ([], { s with cache := d.drop (quadLen d) })
  else (a2b false val).map (fun o => (o, { s with cache := d.drop (quadLen d) }))

/-- Patched `write`. -/
def writeFixed (s : State) (data : Bytes) : Option (Bytes × State) :=
  let d := s.cache ++ strip data
  if s.padded = true ∧ d ≠ [] then none
  else
    let val := d.take (quadLen d)
    if val = [] then some ([], { s with cache := d.drop (quadLen d) })
    else (a2b true val).map (fun o =>
      (o, { cache := d.drop (quadLen d), padded := decide (val.getLast? = some EQ) }))

/-- Writes followed by `finalize`: everything the underlying object received, or `none`. -/
def run (write : State → Bytes → Option (Bytes × State)) : State → List Bytes → Option Bytes
  | s, [] => if s.cache = [] then some [] else none
  | s, d :: ds =>
    match write s d with
    | none => none
    | some (o, s') => (run write s' ds).map (o ++ ·)

/-! ## Properties -/

/-- However the input is split into writes, decoding succeeds exactly when the
input without white space is valid base64 (`b64decode(..., validate=True)`),
and the underlying object then receives that decoding. -/
def StreamsLikeStrictB64 (write : State → Bytes → Option (Bytes × State)) : Prop :=
  ∀ chunks : List Bytes, run write {} chunks = a2b true (strip chunks.flatten)

def B64OriginalStreams : Prop := StreamsLikeStrictB64 writeOrig
def B64FixedStreams : Prop := StreamsLikeStrictB64 writeFixed

/-- `b"Zm9v\r\nYmFy"`: RFC 2045 line breaks make the original raise. -/
theorem b64OriginalStreams_refuted : ¬ B64OriginalStreams := by
  intro h
  have := h [[90, 109, 57, 118, 13, 10, 89, 109, 70, 121]]
  revert this; decide

/-- A leading quad decodes on its own; after a padded one nothing may follow. -/
theorem a2b_quad (a b c d : UInt8) (r : Bytes) :
    a2b true (a :: b :: c :: d :: r) =
      match a2b true [a, b, c, d] with
      | none => none
      | some o =>
        if d = EQ then (if r = [] then some o else none)
        else (a2b true r).map (o ++ ·) := by
  have tail : ∀ (qp : Nat) (l : UInt8) (pads : Nat), pads ≠ 0 → qp + pads = 4 → 2 ≤ qp →
      go true qp l pads r = if r = [] then some [] else none := by
    intro qp l pads hp hq h2
    cases r with
    | nil =>
      have h1 : qp ≠ 1 := by omega
      have h3 : ¬(qp ≠ 0 ∧ qp + pads < 4) := by omega
      simp [go, h1, h3]
    | cons ch rest =>
      have h3 : ¬(qp ≥ 2 ∧ qp + (pads + 1) ≤ 4) := by omega
      by_cases he : ch = EQ <;> simp [go, he, h3, hp]
  unfold a2b
  by_cases ha : a = EQ
  · simp [go, ha]
  by_cases ta : table a ≥ 64
  · simp [go, ha, ta]
  by_cases hb : b = EQ
  · simp [go, ha, ta, hb]
  by_cases tb : table b ≥ 64
  · simp [go, ha, ta, hb, tb]
  by_cases hc : c = EQ
  · by_cases hd : d = EQ
    · subst hc hd
      simp only [go, ha, ta, hb, tb, if_true, if_false, ne_eq, not_true, and_false,
        show (2:Nat) ≥ 2 ∧ 2 + (0 + 1) ≤ 4 by omega, show (2:Nat) ≥ 2 ∧ 2 + (0 + 1 + 1) ≤ 4 by omega]
      rw [tail 2 _ (0 + 1 + 1) (by omega) (by omega) (by omega)]
      split <;> simp
    · subst hc
      by_cases td : table d ≥ 64
      · simp [go, ha, ta, hb, tb, hd, td]
      · simp [go, ha, ta, hb, tb, hd, td]
  by_cases tc : table c ≥ 64
  · simp [go, ha, ta, hb, tb, hc, tc]
  by_cases hd : d = EQ
  · subst hd
    simp only [go, ha, ta, hb, tb, hc, tc, if_true, if_false, ne_eq, not_true, and_false,
      show (3:Nat) ≥ 2 ∧ 3 + (0 + 1) ≤ 4 by omega]
    rw [tail 3 _ (0 + 1) (by omega) (by omega) (by omega)]
    split <;> simp
  by_cases td : table d ≥ 64
  · simp [go, ha, ta, hb, tb, hc, tc, hd, td]
  · simp [go, ha, ta, hb, tb, hc, tc, hd, td, Option.map_map, Function.comp_def]

theorem a2b_nil : a2b true [] = some [] := by decide

theorem a2b_short (d : Bytes) (h0 : d ≠ []) (h : d.length < 4) : a2b true d = none := by
  match d, h0, h with
  | [a], _, _ =>
    by_cases ha : a = EQ <;> by_cases ta : table a ≥ 64 <;> simp [a2b, go, ha, ta]
  | [a, b], _, _ =>
    by_cases ha : a = EQ <;> by_cases ta : table a ≥ 64 <;> by_cases hb : b = EQ <;>
      by_cases tb : table b ≥ 64 <;> simp [a2b, go, ha, ta, hb, tb]
  | [a, b, c], _, _ =>
    by_cases ha : a = EQ <;> by_cases ta : table a ≥ 64 <;> by_cases hb : b = EQ <;>
      by_cases tb : table b ≥ 64 <;> by_cases hc : c = EQ <;> by_cases tc : table c ≥ 64 <;>
      simp [a2b, go, ha, ta, hb, tb, hc, tc]

/-- Concatenation law for the strict decoder at a quad boundary. -/
theorem a2b_append (q r : Bytes) (h : q.length % 4 = 0) :
    a2b true (q ++ r) =
      match a2b true q with
      | none => none
      | some o =>
        if q.getLast? = some EQ then (if r = [] then some o else none)
        else (a2b true r).map (o ++ ·) := by
  induction hn : q.length using Nat.strongRecOn generalizing q with
  | ind n ih =>
    subst hn
    match q, h with
    | [], _ => simp [a2b_nil]
    | [_], h => simp at h
    | [_, _], h => simp at h
    | [_, _, _], h => simp at h
    | a :: b :: c :: d :: q', h =>
      have h' : q'.length % 4 = 0 := by simp at h; omega
      have IH := ih q'.length (by simp; omega) q' h' rfl
      simp only [List.cons_append]
      rw [a2b_quad a b c d (q' ++ r), a2b_quad a b c d q']
      cases hq : a2b true [a, b, c, d] with
      | none => rfl
      | some o =>
        simp only
        by_cases hd : d = EQ
        · simp only [hd, if_true]
          cases q' with
          | nil => simp
          | cons x xs =>
            -- a padded quad followed by more data
            have hne : (x :: xs ++ r) ≠ [] := by simp
            simp only [hne, if_false, reduceCtorEq]
        · simp only [hd, if_false]
          rw [IH]
          cases q' with
          | nil => simp [a2b_nil, hd]
          | cons x xs =>
            have hl : (a :: b :: c :: d :: x :: xs).getLast? = (x :: xs).getLast? := by
              simp [List.getLast?_cons_cons]
            rw [hl]
            cases a2b true (x :: xs) with
            | none => rfl
            | some o' =>
              simp only [Option.map_some]
              by_cases hlast : (x :: xs).getLast? = some EQ
              · simp only [hlast, if_true]; split <;> rfl
              · simp only [hlast, if_false, Option.map_map, Function.comp_def,
                  List.append_assoc]

theorem strip_append (a b : Bytes) : strip (a ++ b) = strip a ++ strip b := by
  simp [strip]

theorem quad_take (d : Bytes) : (d.take (quadLen d)).length % 4 = 0 := by
  have : quadLen d ≤ d.length := Nat.div_mul_le_self _ _
  rw [List.length_take, Nat.min_eq_left this]
  simp [quadLen]

theorem quadLen_drop (d : Bytes) : (d.drop (quadLen d)).length < 4 := by
  simp [quadLen]; omega

/-- A short string that is not a whole number of quads is rejected. -/
theorem a2b_leftover (c : Bytes) (h : c.length < 4) :
    a2b true c = if c = [] then some [] else none := by
  split
  · next hc => rw [hc, a2b_nil]
  · next hc => exact a2b_short c hc h

theorem run_writeFixed (chunks : List Bytes) :
    ∀ s : State, s.cache.length < 4 →
      run writeFixed s chunks =
        if s.padded = true then
          (if s.cache ++ strip chunks.flatten = [] then some [] else none)
        else a2b true (s.cache ++ strip chunks.flatten) := by
  induction chunks with
  | nil =>
    intro s hs
    have : strip ([] : List Bytes).flatten = [] := rfl
    rw [this, List.append_nil, run, a2b_leftover _ hs]
    split <;> simp
  | cons data ds ih =>
    intro s hs
    simp only [run, writeFixed, List.flatten_cons, strip_append, ← List.append_assoc]
    generalize hd : s.cache ++ strip data = d
    generalize hrest : strip ds.flatten = rest at *
    by_cases hp : s.padded = true ∧ d ≠ []
    · have : d ++ rest ≠ [] := by simp [hp.2]
      simp [hp.1, hp.2, this]
    simp only [hp, if_false]
    have hsplit : d.take (quadLen d) ++ d.drop (quadLen d) = d := List.take_append_drop _ _
    by_cases hv : d.take (quadLen d) = []
    · have hdd : d.drop (quadLen d) = d := by rw [hv] at hsplit; simpa using hsplit
      have hlen : d.length < 4 := hdd ▸ quadLen_drop d
      simp only [hv, if_true, hdd]
      rw [ih _ hlen]
      simp only [hrest]
      cases ds' : s.padded <;> cases ho : (if d ++ rest = [] then some [] else none : Option Bytes)
        <;> simp [Option.map_id'] <;> simp_all
    · have hnp : s.padded = false := by
        cases h : s.padded
        · rfl
        · exact absurd ⟨h, fun e => hv (by simp [e])⟩ hp
      simp only [hv, if_false, hnp, Bool.false_eq_true]
      conv => rhs; rw [← hsplit, List.append_assoc, a2b_append _ _ (quad_take d)]
      cases hq : a2b true (d.take (quadLen d)) with
      | none => rfl
      | some o =>
        simp only [Option.map_some]
        rw [ih _ (quadLen_drop d)]
        simp only [hrest]
        by_cases hlast : (d.take (quadLen d)).getLast? = some EQ
        · simp only [hlast, decide_true, if_true]
          split <;> simp
        · simp only [hlast, decide_false, Bool.false_eq_true, if_false]

theorem b64FixedStreams_proven : B64FixedStreams := by
  intro chunks
  simpa using run_writeFixed chunks {} (by simp)

end UserModels.B64
