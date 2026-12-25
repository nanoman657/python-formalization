import UserModels.MultipartData

/-! `_internal_write`, marks and look-behind included, is the byte machine. -/

namespace UserModels.MP

open UserModels

/-! ## Invariants -/

/-- Between bytes, what the parser attributes can be. -/
def Inv (g : Cfg) (a : A) : Prop :=
  a.hs ≤ g.maxSize ∧
  match a.st with
  | .start => a.part = false ∧ a.last = false
  | .startBoundary => a.ix ≤ g.B.length - 1 ∧ a.part = false ∧ a.last = false
  | .preamble => a.ix ≤ g.B.length + 3 ∧ a.part = false ∧ a.last = false
  | .partData => a.ix ≤ g.B.length + 1 ∧ (a.ix ≤ g.B.length → a.part = false ∧ a.last = false)
      ∧ (a.ix = g.B.length + 1 → a.part = !a.last)
  | .partDataStart => 2 ≤ a.ix ∧ a.ix ≤ g.B.length + 1 ∧ (a.ix ≤ g.B.length → a.part = false ∧ a.last = false)
      ∧ (a.ix = g.B.length + 1 → a.part = !a.last)
  | .boundaryPadding => a.ix ≤ 1 ∧ a.last = false
  | _ => True

/-- The bytes held back at entry of this `write`, and the stream the marks index. -/
def H (g : Cfg) (entry : A) : Bytes := if entry.st = .partData then held g entry else []
def V (g : Cfg) (entry : A) (d : Bytes) : Bytes := H g entry ++ d

/-- `V[x:y]`, with `x`, `y` positions relative to `data`. -/
def vs (g : Cfg) (entry : A) (d : Bytes) (x y : Int) : Bytes :=
  slice (V g entry d) (x + (H g entry).length).toNat (y + (H g entry).length).toNat

structure Pos (g : Cfg) (entry : A) (d : Bytes) (s : S) : Prop where
  inv : Inv g s.a
  le : s.i ≤ d.length
  hfs : s.hf.isSome = true ↔ s.a.st = .headerField
  hvs : s.hv.isSome = true ↔ s.a.st = .headerValue
  pds : s.pd.isSome = true ↔ s.a.st = .partData
  hfm : ∀ m, s.hf = some m → m ≤ s.i ∧ (s.a.ix = 0 → m = s.i)
  hvm : ∀ m, s.hv = some m → m ≤ s.i
  pdm : ∀ m, s.pd = some m →
    -((H g entry).length : Int) ≤ m ∧ m ≤ (s.i : Int) - s.a.ix
      ∧ ((s.i : Int) - s.a.ix = -((H g entry).length : Int) ∨ 0 ≤ (s.i : Int) - s.a.ix)
      ∧ (m < 0 → m = -((H g entry).length : Int))
  hd : s.a.st = .partData → held g s.a = vs g entry d ((s.i : Int) - s.a.ix) s.i

def pf (d : Bytes) (s : S) : List Ev := match s.hf with | some m => (slice d m s.i).map .field | none => []
def pv (d : Bytes) (s : S) : List Ev := match s.hv with | some m => (slice d m s.i).map .value | none => []

/-- Marked but not yet handed to a callback. -/
def pend (g : Cfg) (entry : A) (d : Bytes) (s : S) : List Ev :=
  pf d s ++ pv d s ++ partData g entry d s.pd ((s.i : Int) - s.a.ix)

def rank (a : A) : Nat :=
  match a.st with
  | .start => 2
  | .startBoundary => if a.ix = 0 then 1 else 0
  | .headerFieldStart => 1
  | .headerValueStart => 1
  | .partDataStart => 1
  | .partData => if a.ix = 0 then 0 else 1
  | .preamble => if a.ix = 0 then 0 else 1
  | _ => 0

def mu (d : Bytes) (s : S) : Nat := 3 * (d.length - s.i) + rank s.a

theorem rank_le (a : A) : rank a ≤ 2 := by
  unfold rank; split <;> (try split) <;> omega

/-! ## Slices -/

theorem slice_self (l : Bytes) (n : Nat) : slice l n n = [] := by
  simp [slice]

theorem slice_split (l : Bytes) {x y z : Nat} (h1 : x ≤ y) (h2 : y ≤ z) :
    slice l x z = slice l x y ++ slice l y z := by
  unfold slice
  rcases Nat.lt_or_ge l.length x with h | h
  · rw [List.drop_eq_nil_of_le (by simp; omega), List.drop_eq_nil_of_le (by simp; omega),
      List.drop_eq_nil_of_le (by simp; omega)]
    rfl
  have e : l.take z = l.take y ++ (l.drop y).take (z - y) := by
    conv => lhs; rw [show z = y + (z - y) by omega]
    exact List.take_add
  rcases Nat.lt_or_ge l.length y with h' | h'
  · rw [List.take_of_length_le (show l.length ≤ z by omega),
      List.take_of_length_le (show l.length ≤ y by omega),
      List.drop_eq_nil_of_le (show l.length ≤ y by omega), List.append_nil]
  rw [e, List.drop_append_of_le_length (by simp; omega), List.drop_left' (by simp; omega)]

theorem slice_to (l : Bytes) (i n : Nat) : slice l i (i + n) = (l.drop i).take n := by
  unfold slice
  rw [List.drop_take]
  congr 1; omega

theorem vs_split (g : Cfg) (e : A) (d : Bytes) {x y z : Int}
    (h0 : -((H g e).length : Int) ≤ x) (h1 : x ≤ y) (h2 : y ≤ z) :
    vs g e d x z = vs g e d x y ++ vs g e d y z :=
  slice_split _ (by omega) (by omega)

theorem vs_self (g : Cfg) (e : A) (d : Bytes) (x : Int) : vs g e d x x = [] := slice_self _ _

theorem vs_data (g : Cfg) (e : A) (d : Bytes) (i n : Nat) :
    vs g e d (i : Int) ((i + n : Nat) : Int) = (d.drop i).take n := by
  unfold vs V
  have e1 : ((i : Int) + (H g e).length).toNat = (H g e).length + i := by omega
  have e2 : (((i + n : Nat) : Int) + (H g e).length).toNat = (H g e).length + (i + n) := by omega
  rw [e1, e2]
  unfold slice
  rw [List.take_length_add_append, List.drop_length_add_append]
  exact slice_to d i n

theorem vs_one (g : Cfg) (e : A) (d : Bytes) (i : Nat) (c : UInt8) (h : d[i]? = some c) :
    vs g e d (i : Int) ((i : Int) + 1) = [c] := by
  have hi : i < d.length := (List.getElem?_eq_some_iff.1 h).1
  have := vs_data g e d i 1
  rw [show ((i + 1 : Nat) : Int) = (i : Int) + 1 by omega] at this
  rw [this, List.drop_eq_getElem_cons hi]
  simp [(List.getElem?_eq_some_iff.1 h).2]

theorem H_len (g : Cfg) (e : A) (he : Inv g e) (h : e.st = .partData) :
    (H g e).length = e.ix := by
  have : e.ix ≤ g.B.length + 1 := by have := he.2; rw [h] at this; exact this.1
  simp [H, h, held]; omega

/-- `data_callback`'s slice, look-behind included, is a slice of the stream. -/
theorem look (g : Cfg) (e : A) (d : Bytes) (he : Inv g e) (m x : Int)
    (h0 : -((H g e).length : Int) ≤ m) (h1 : m ≤ x) (h2 : m < 0 → m = -((H g e).length : Int))
    (h3 : x = -((H g e).length : Int) ∨ 0 ≤ x) :
    lookBehind g e d m x = vs g e d m x := by
  unfold lookBehind
  by_cases hx : x ≤ m
  · have : x = m := by omega
    rw [if_pos hx, this, vs_self]
  rw [if_neg hx]
  by_cases hm : 0 ≤ m
  · rw [if_pos hm]
    have em : m = (m.toNat : Int) := by omega
    have ex : x = ((m.toNat + (x.toNat - m.toNat) : Nat) : Int) := by omega
    conv => rhs; rw [em, ex]
    rw [vs_data, ← slice_to]
    congr 1; omega
  rw [if_neg hm]
  have hmv : m = -((H g e).length : Int) := h2 (by omega)
  have hx0 : 0 ≤ x := by omega
  have hst : e.st = .partData := by
    refine Classical.byContradiction fun hn => ?_
    have : (H g e).length = 0 := by simp [H, hn]
    omega
  have hn := H_len g e he hst
  have hinv := he.2
  rw [hst] at hinv
  have hmn : (-m).toNat = e.ix := by omega
  have pre : (if (-m).toNat ≤ g.B.length then g.B.take (-m).toNat
      else if e.part then (g.B ++ [CR, LF]).take (-m).toNat
      else if e.last then (g.B ++ [HYPHEN, HYPHEN, CR, LF]).take (-m).toNat else []) = H g e := by
    rw [hmn]
    have hH : H g e = held g e := by simp [H, hst]
    rw [hH]
    by_cases hb : e.ix ≤ g.B.length
    · rw [if_pos hb, held_le g e hb]
    have hix : e.ix = g.B.length + 1 := by have := hinv.1; omega
    rw [if_neg hb, held_succ g e hix]
    have two : ∀ (t : UInt8) (rest : Bytes), (g.B ++ t :: rest).take e.ix = g.B ++ [t] := by
      intro t rest
      rw [hix, List.take_length_add_append]; rfl
    cases hp : e.part
    · have hl : e.last = true := by have := hinv.2.2 hix; rw [hp] at this; simpa using this.symm
      simp [hl, two]
    · simp [two]
  have tail : (if 0 < x then slice d 0 x.toNat else []) = d.take x.toNat := by
    by_cases h : 0 < x
    · rw [if_pos h]; rfl
    · rw [if_neg h, show x.toNat = 0 by omega]; rfl
  simp only []
  rw [pre, tail]
  unfold vs V slice
  rw [hmv, show (-((H g e).length : Int) + (H g e).length).toNat = 0 by omega,
    show (x + (H g e).length).toNat = (H g e).length + x.toNat by omega, List.drop_zero,
    List.take_length_add_append]

theorem pd_eq (g : Cfg) (e : A) (d : Bytes) (he : Inv g e) (m x : Int)
    (h0 : -((H g e).length : Int) ≤ m) (h1 : m ≤ x) (h2 : m < 0 → m = -((H g e).length : Int))
    (h3 : x = -((H g e).length : Int) ∨ 0 ≤ x) :
    partData g e d (some m) x = (vs g e d m x).map .data := by
  simp only [partData, look g e d he m x h0 h1 h2 h3]

/-- Extending the marked stretch. -/
theorem pd_ext (g : Cfg) (e : A) (d : Bytes) (he : Inv g e) (m x y : Int)
    (h0 : -((H g e).length : Int) ≤ m) (h1 : m ≤ x) (h2 : m < 0 → m = -((H g e).length : Int))
    (h3 : x = -((H g e).length : Int) ∨ 0 ≤ x) (h4 : x ≤ y) (h5 : y = -((H g e).length : Int) ∨ 0 ≤ y) :
    partData g e d (some m) y = partData g e d (some m) x ++ (vs g e d x y).map .data := by
  rw [pd_eq g e d he m y h0 (by omega) h2 h5, pd_eq g e d he m x h0 h1 h2 h3, ← List.map_append,
    ← vs_split g e d h0 h1 h4]

/-! ## One iteration -/

/-- What one iteration of the loop must preserve. -/
def Good (g : Cfg) (e : A) (d : Bytes) (s : S) : It → Prop
  | none => steps g s.a (d.drop s.i) = none
  | some (es, s') => Pos g e d s' ∧ mu d s' < mu d s
      ∧ emit (pend g e d s) (steps g s.a (d.drop s.i))
        = emit (es ++ pend g e d s') (steps g s'.a (d.drop s'.i))

theorem drop_cons {d : Bytes} {i : Nat} {c : UInt8} (h : d[i]? = some c) :
    d.drop i = c :: d.drop (i + 1) := by
  obtain ⟨hi, hc⟩ := List.getElem?_eq_some_iff.1 h
  rw [List.drop_eq_getElem_cons hi, hc]

theorem lt_of_get {d : Bytes} {i : Nat} {c : UInt8} (h : d[i]? = some c) : i < d.length :=
  (List.getElem?_eq_some_iff.1 h).1

def Unmarked (st : St) : Prop := st ≠ .headerField ∧ st ≠ .headerValue ∧ st ≠ .partData

theorem marks_none {g e d s} (hp : Pos g e d s) (hu : Unmarked s.a.st) :
    s.hf = none ∧ s.hv = none ∧ s.pd = none := by
  refine ⟨?_, ?_, ?_⟩
  · cases h : s.hf with
    | none => rfl
    | some m => exact absurd (hp.hfs.1 (by simp [h])) hu.1
  · cases h : s.hv with
    | none => rfl
    | some m => exact absurd (hp.hvs.1 (by simp [h])) hu.2.1
  · cases h : s.pd with
    | none => rfl
    | some m => exact absurd (hp.pds.1 (by simp [h])) hu.2.2

theorem pend_none {g e d s} (h : s.hf = none ∧ s.hv = none ∧ s.pd = none) : pend g e d s = [] := by
  simp [pend, pf, pv, partData, h.1, h.2.1, h.2.2]

/-- An iteration between two states with no marks. -/
theorem good_plain {g : Cfg} {e : A} {d : Bytes} {s : S} {i' : Nat} {es : List Ev} {a' : A}
    (hp : Pos g e d s) (hu : Unmarked s.a.st) (hu' : Unmarked a'.st) (hi : Inv g a') (hl : i' ≤ d.length)
    (hm : 3 * (d.length - i') + rank a' < mu d s)
    (heq : steps g s.a (d.drop s.i) = emit es (steps g a' (d.drop i'))) :
    Good g e d s (some (es, { s with i := i', a := a' })) := by
  have hn := marks_none hp hu
  refine ⟨?_, hm, ?_⟩
  · refine ⟨hi, hl, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [hn.1, hu'.1]
    · simp [hn.2.1, hu'.2.1]
    · simp [hn.2.2, hu'.2.2]
    · intro m h; simp [hn.1] at h
    · intro m h; simp [hn.2.1] at h
    · intro m h; simp [hn.2.2] at h
    · exact fun h => absurd h hu'.2.2
  · rw [pend_none hn, pend_none (s := { s with i := i', a := a' }) hn, emit_nil, List.append_nil, heq]

/-- A consumed byte, between two states with no marks. -/
theorem good_byte {g : Cfg} {e : A} {d : Bytes} {s : S} {c : UInt8} {es : List Ev} {a' : A}
    (hp : Pos g e d s) (hc : d[s.i]? = some c) (hu : Unmarked s.a.st) (hu' : Unmarked a'.st)
    (hi : Inv g a') (h : step g s.a c = ret es a') :
    Good g e d s (some (es, { s with i := s.i + 1, a := a' })) := by
  have hl := lt_of_get hc
  refine good_plain hp hu hu' hi (by omega) ?_ ?_
  · have := rank_le a'; unfold mu; omega
  · rw [drop_cons hc, steps_to _ h]

theorem good_err {g : Cfg} {e : A} {d : Bytes} {s : S} {c : UInt8}
    (hc : d[s.i]? = some c) (h : step g s.a c = none) : Good g e d s none := by
  show steps g s.a (d.drop s.i) = none
  rw [drop_cons hc, steps_err _ h]

theorem drop_run (d : Bytes) (i : Nat) (p : UInt8 → Bool) :
    d.drop i = (d.drop i).takeWhile p ++ d.drop (i + ((d.drop i).takeWhile p).length) := by
  conv => lhs; rw [← List.takeWhile_append_dropWhile (p := p) (l := d.drop i)]
  congr 1
  rw [← List.drop_drop]
  have := List.drop_left (l₁ := (d.drop i).takeWhile p) (l₂ := (d.drop i).dropWhile p)
  rw [List.takeWhile_append_dropWhile] at this
  exact this.symm

theorem run_le (d : Bytes) (i : Nat) (p : UInt8 → Bool) (h : i ≤ d.length) :
    i + ((d.drop i).takeWhile p).length ≤ d.length := by
  have := (List.takeWhile_prefix p (l := d.drop i)).length_le
  simp at this; omega

theorem run_stop (d : Bytes) (i : Nat) (p : UInt8 → Bool) (c : UInt8)
    (h : d[i + ((d.drop i).takeWhile p).length]? = some c) : p c = false := by
  have e : (d.drop i).dropWhile p = d.drop (i + ((d.drop i).takeWhile p).length) := by
    have h1 := drop_run d i p
    conv at h1 => lhs; rw [← List.takeWhile_append_dropWhile (p := p) (l := d.drop i)]
    exact List.append_cancel_left h1
  rw [drop_cons h] at e
  exact head_dropWhile p _ e

theorem starts {d : Bytes} {i : Nat} {p : Bytes} (h : startsAt d i p = true) (hi : i ≤ d.length) :
    d.drop i = p ++ d.drop (i + p.length) ∧ i + p.length ≤ d.length := by
  obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.1 h
  have hl := congrArg List.length ht
  simp at hl
  refine ⟨?_, by omega⟩
  rw [← List.drop_drop, ← ht, List.drop_left]

/-! ### Each state -/

theorem it_start {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c) (hst : s.a.st = .start) :
    Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hinv := hp.inv
  have hflags : s.a.part = false ∧ s.a.last = false := by have := hinv.2; rw [hst] at this; exact this
  let p : UInt8 → Bool := fun x => x == CR || x == LF
  have hw : (if c = CR ∨ c = LF then s.i + ((d.drop s.i).takeWhile p).length else s.i)
      = s.i + ((d.drop s.i).takeWhile p).length := by
    split
    · rfl
    · rename_i h
      have : p c = false := by simpa [p] using h
      rw [drop_cons hc, List.takeWhile_cons, if_neg (by simp [this])]
      rfl
  have hrun := drop_run d s.i p
  have hle := run_le d s.i p hp.le
  have hsr := start_run g s.a hst ((d.drop s.i).takeWhile p)
    (d.drop (s.i + ((d.drop s.i).takeWhile p).length)) (all_takeWhile p _)
  rw [← hrun] at hsr
  have hrank : rank s.a = 2 := by simp [rank, hst]
  have hi := lt_of_get hc
  simp only [iter, hst]
  rw [show (if c = CR ∨ c = LF then s.i + ((d.drop s.i).takeWhile fun x => x == CR || x == LF).length
      else s.i) = s.i + ((d.drop s.i).takeWhile p).length from hw]
  cases hg : d[s.i + ((d.drop s.i).takeWhile p).length]? with
  | none =>
    simp only
    have hlen : d.length ≤ s.i + ((d.drop s.i).takeWhile p).length := List.getElem?_eq_none_iff.1 hg
    refine good_plain hp hu hu hinv (Nat.le_refl _) (by simp [mu, hrank]; omega) ?_
    rw [hsr, emit_nil, List.drop_eq_nil_of_le hlen, List.drop_eq_nil_of_le (Nat.le_refl _)]
  | some c' =>
    simp only
    have hc' : p c' = false := run_stop d s.i p c' hg
    have hne : ¬(c' = CR ∨ c' = LF) := by simpa [p] using hc'
    have hbl := B_len g
    refine good_plain hp hu ?_ ?_ (by omega) ?_ ?_
    · by_cases h : c' = HYPHEN <;> simp [h, Unmarked]
    · refine ⟨hinv.1, ?_⟩
      by_cases h : c' = HYPHEN <;> simp [h, hflags]
    · have h1 := lt_of_get hg
      unfold mu
      rw [hrank]
      have h2 : rank { s.a with st := (if c' = HYPHEN then .startBoundary else .preamble), ix := 0 } ≤ 1 := by
        by_cases h : c' = HYPHEN <;> simp [h, rank]
      refine Nat.lt_of_le_of_lt (Nat.add_le_add_left h2 _) ?_
      omega
    · rw [emit_nil, hsr, drop_cons hg]
      refine steps_same _ ?_
      by_cases h : c' = HYPHEN
      · subst h
        simp [step, hst, hne]
      · simp [step, hst, hne, h]

theorem sb_match (g : Cfg) (t r : Bytes) :
    ∀ (a : A) (k : Nat), a.st = .startBoundary → a.ix = k → k + t.length ≤ g.B.length - 2 →
      t <+: g.B.drop (k + 2) → steps g a (t ++ r) = steps g { a with ix := k + t.length } r := by
  induction t with
  | nil => intro a k _ hk _ _; subst hk; simp
  | cons c t ih =>
    intro a k ha hk hl hpre
    have hc : g.B[k + 2]? = some c := by
      obtain ⟨z, hz⟩ := hpre
      have : (g.B.drop (k + 2))[0]? = some c := by rw [← hz]; rfl
      simpa using this
    have hbl := B_len g
    have h1 : ¬a.ix = g.B.length - 2 := by simp at hl; omega
    have h2 : ¬a.ix = g.B.length - 1 := by simp at hl; omega
    have h3 : ¬g.B[a.ix + 2]? ≠ some c := by simpa [hk] using hc
    have hs : step g a c = ret [] { a with ix := a.ix + 1 } := by
      simp only [step, ha, stepSB, if_neg h1, if_neg h2, if_neg h3]
    rw [List.cons_append, steps_to0 _ hs]
    have hpre' : t <+: g.B.drop (k + 1 + 2) := by
      obtain ⟨z, hz⟩ := hpre
      refine ⟨z, ?_⟩
      have := congrArg (List.drop 1) hz
      simpa [List.drop_drop, Nat.add_comm, Nat.add_left_comm] using this
    rw [ih { a with ix := a.ix + 1 } (k + 1) ha (by simp [hk]) (by simp at hl; omega) hpre']
    simp [show k + 1 + t.length = k + (t.length + 1) by omega]

theorem it_sb {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c) (hst : s.a.st = .startBoundary) :
    Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hinv := hp.inv
  have hi2 := hinv.2; rw [hst] at hi2
  obtain ⟨hix, hpt, hlt⟩ := hi2
  have hbl := B_len g
  have hi := lt_of_get hc
  have uSB : Unmarked St.startBoundary := ⟨by decide, by decide, by decide⟩
  simp only [iter, hst]
  by_cases h0 : s.a.ix = 0 ∧ startsAt d s.i (g.B.drop 2) = true
  · rw [if_pos h0]
    have hs := starts h0.2 hp.le
    have hlen : (g.B.drop 2).length = g.B.length - 2 := by simp
    rw [hlen] at hs
    have hm := sb_match g (g.B.drop 2) (d.drop (s.i + (g.B.length - 2))) s.a 0 hst h0.1
      (by omega) (by simp)
    rw [← hs.1, Nat.zero_add, hlen] at hm
    have hr : rank s.a = 1 := by simp [rank, hst, h0.1]
    refine good_plain (es := []) (a' := { s.a with st := .startBoundary, ix := g.B.length - 2 }) hp hu
      uSB ⟨hinv.1, by show _ ∧ _ ∧ _; exact ⟨by simp; omega, hpt, hlt⟩⟩ hs.2 ?_
      (by rw [emit_nil, ← hst]; exact hm)
    have : ¬g.B.length - 2 = 0 := by omega
    simp [rank, hst, mu, hr, this]; omega
  rw [if_neg h0]
  by_cases h1 : s.a.ix = g.B.length - 2
  · rw [if_pos h1]
    have hstep : step g s.a c = stepSB g s.a c := by simp [step, hst]
    by_cases hy : c = HYPHEN
    · rw [if_pos hy]
      refine good_byte hp hc hu ⟨by simp, by simp, by simp⟩ ⟨hinv.1, trivial⟩ ?_
      rw [hstep, stepSB, if_pos h1, if_pos hy]
    rw [if_neg hy]
    by_cases hw : isWS c = true
    · rw [if_pos hw]
      refine good_byte hp hc hu ⟨by simp, by simp, by simp⟩ ⟨hinv.1, by simp [hlt]⟩ ?_
      rw [hstep, stepSB, if_pos h1, if_neg hy, if_pos hw]
    rw [if_neg hw]
    by_cases hcr : c ≠ CR
    · rw [if_pos hcr]
      refine good_err hc ?_
      rw [hstep, stepSB, if_pos h1, if_neg hy, if_neg hw, if_pos hcr]
    rw [if_neg hcr]
    refine good_byte hp hc hu uSB
      ⟨hinv.1, by show _ ∧ _ ∧ _; exact ⟨by simp; omega, hpt, hlt⟩⟩ ?_
    rw [hstep, stepSB, if_pos h1, if_neg hy, if_neg hw, if_neg hcr]
    try rw [hst]
  rw [if_neg h1]
  have hstep : step g s.a c = stepSB g s.a c := by simp [step, hst]
  by_cases h2 : s.a.ix = g.B.length - 1
  · rw [if_pos h2]
    by_cases hlf : c ≠ LF
    · rw [if_pos hlf]
      refine good_err hc ?_
      rw [hstep, stepSB, if_neg h1, if_pos h2, if_pos hlf]
    rw [if_neg hlf]
    refine good_byte hp hc hu ⟨by simp [A.newPart], by simp [A.newPart], by simp [A.newPart]⟩
      ⟨by simp [A.newPart], trivial⟩ ?_
    rw [hstep, stepSB, if_neg h1, if_pos h2, if_neg hlf]
  rw [if_neg h2]
  by_cases h3 : g.B[s.a.ix + 2]? ≠ some c
  · rw [if_pos h3]
    refine good_err hc ?_
    rw [hstep, stepSB, if_neg h1, if_neg h2, if_pos h3]
  rw [if_neg h3]
  refine good_byte hp hc hu uSB
    ⟨hinv.1, by show _ ∧ _ ∧ _; exact ⟨by simp; omega, hpt, hlt⟩⟩ ?_
  rw [hstep, stepSB, if_neg h1, if_neg h2, if_neg h3]
  try rw [hst]

theorem tail_spec (g : Cfg) : ∀ s : Bytes, s.drop (s.length - tailLen g s) <+: g.B := by
  intro s
  induction s with
  | nil => simp
  | cons c s ih =>
    simp only [tailLen]
    split
    · rename_i h; simpa using h.1
    · have := (tailLen_le g s).1
      rw [List.length_cons, show s.length + 1 - tailLen g s = (s.length - tailLen g s) + 1 by omega,
        List.drop_succ_cons]
      exact ih

theorem findSub_some (p : Bytes) : ∀ (s : Bytes) (j : Nat), findSub p s = some j →
    p <+: s.drop j ∧ ∀ k, k < j → p.isPrefixOf (s.drop k) = false := by
  intro s
  induction s with
  | nil =>
    intro j h
    simp only [findSub] at h
    split at h
    · rename_i hp; subst hp
      obtain rfl : 0 = j := Option.some.inj h
      exact ⟨List.prefix_refl _, fun k hk => absurd hk (by omega)⟩
    · cases h
  | cons c s ih =>
    intro j h
    simp only [findSub] at h
    split at h
    · rename_i hp
      obtain rfl : 0 = j := Option.some.inj h
      exact ⟨List.isPrefixOf_iff_prefix.1 hp, fun k hk => absurd hk (by omega)⟩
    · rename_i hp
      rw [Option.map_eq_some_iff] at h
      obtain ⟨j', hj', rfl⟩ := h
      obtain ⟨h1, h2⟩ := ih j' hj'
      refine ⟨by simpa using h1, fun k hk => ?_⟩
      cases k with
      | zero => exact Bool.eq_false_iff.2 hp
      | succ k => simpa using h2 k (by omega)

theorem findSub_none (B : Bytes) (look : Bytes → Bool) :
    ∀ s : Bytes, findSub B s = none → searchRe B look s = none := by
  intro s
  induction s with
  | nil => intro _; rfl
  | cons c s ih =>
    intro h
    simp only [findSub] at h
    split at h
    · cases h
    · rename_i hp
      rw [Option.map_eq_none_iff] at h
      simp [searchRe, hp, ih h]

theorem searchRe_some (B : Bytes) (look : Bytes → Bool) : ∀ (s : Bytes) (j : Nat),
    searchRe B look s = some j → B <+: s.drop j := by
  intro s
  induction s with
  | nil => intro j h; cases h
  | cons c s ih =>
    intro j h
    simp only [searchRe] at h
    split at h
    · rename_i hp
      obtain rfl : 0 = j := Option.some.inj h
      simp only [Bool.and_eq_true] at hp
      exact List.isPrefixOf_iff_prefix.1 hp.1
    · rw [Option.map_eq_some_iff] at h
      obtain ⟨j', hj', rfl⟩ := h
      simpa using ih j' hj'

/-- A search may start at the first occurrence that `find` reports. -/
theorem search_from (B : Bytes) (look : Bytes → Bool) (s : Bytes) (j : Nat)
    (h : findSub B s = some j) (hB : 0 < B.length) :
    searchRe B look s = (searchRe B look (s.drop j)).map (· + j) := by
  obtain ⟨h1, h2⟩ := findSub_some B s j h
  refine search_drop _ _ _ _ ?_ fun k hk => by simp [h2 k hk]
  have := h1.length_le; simp at this; omega

/-! ### `rfind` and the held tail -/

theorem rfind_some (d : Bytes) (lo k : Nat) (h : rfindCR d lo = some k) :
    lo ≤ k ∧ d[k]? = some CR ∧ ∀ j, k < j → d[j]? ≠ some CR := by
  unfold rfindCR at h
  split at h
  · rename_i m hm
    obtain rfl := Option.some.inj h
    rw [List.findIdx?_eq_some_iff_getElem] at hm
    obtain ⟨hlt, hv, hfirst⟩ := hm
    simp at hlt
    have hv' : (d.drop lo).reverse[m]? = some CR := by
      rw [List.getElem?_eq_getElem (by simpa using hlt)]; simpa using hv
    rw [List.getElem?_reverse (by simpa using hlt), List.getElem?_drop, List.length_drop] at hv'
    have e : lo + (d.length - lo - 1 - m) = d.length - 1 - m := by omega
    rw [e] at hv'
    refine ⟨by omega, hv', fun j hj hc => ?_⟩
    have hjl : j < d.length := (List.getElem?_eq_some_iff.1 hc).1
    have hm' : d.length - 1 - j < m := by omega
    have := hfirst (d.length - 1 - j) hm'
    have hr : (d.drop lo).reverse[d.length - 1 - j]? = some CR := by
      rw [List.getElem?_reverse (by simp; omega), List.getElem?_drop, List.length_drop,
        show lo + (d.length - lo - 1 - (d.length - 1 - j)) = j by omega]
      exact hc
    rw [List.getElem?_eq_getElem (by simp; omega), Option.some.injEq] at hr
    exact this (by rw [hr]; rfl)
  · cases h

theorem rfind_none (d : Bytes) (lo : Nat) (h : rfindCR d lo = none) :
    ∀ j, lo ≤ j → d[j]? ≠ some CR := by
  intro j hj hc
  unfold rfindCR at h
  split at h
  · cases h
  · rename_i hm
    rw [List.findIdx?_eq_none_iff] at hm
    have : CR ∈ (d.drop lo).reverse := by
      rw [List.mem_reverse]
      refine List.mem_of_getElem? (i := j - lo) ?_
      rw [List.getElem?_drop, show lo + (j - lo) = j by omega]; exact hc
    exact absurd (hm CR this) (by decide)

theorem tail_index (g : Cfg) (hg : NoCR g) (d : Bytes) (i : Nat) (hi : i ≤ d.length) :
    tailIndex g d i = tailLen g (d.drop i) := by
  have hbl := B_len g
  -- a proper prefix of `B` that ends the buffer starts at a CR, the last one
  have q : ∀ j, j < (d.drop i).length →
      (d.drop i).drop j <+: g.B ∧ ((d.drop i).drop j).length < g.B.length →
      d[i + j]? = some CR ∧ d.length + 1 - g.B.length ≤ i + j ∧ ∀ m, i + j < m → d[m]? ≠ some CR := by
    intro j hj ⟨hp, hl⟩
    rw [List.drop_drop] at hp hl
    simp at hj hl
    have get : ∀ n, n < (d.drop (i + j)).length → g.B[n]? = d[i + j + n]? := by
      intro n hn
      rw [prefix_get hp hn, List.getElem?_drop]
    refine ⟨?_, by omega, fun m hm hc => ?_⟩
    · have := get 0 (by simp; omega)
      rw [B_0, Nat.add_zero] at this
      exact this.symm
    · have hml : m < d.length := (List.getElem?_eq_some_iff.1 hc).1
      have := get (m - (i + j)) (by simp; omega)
      rw [show i + j + (m - (i + j)) = m by omega, hc] at this
      exact B_noCR hg (by omega) this
  have zero : (∀ j, j < (d.drop i).length →
      ¬((d.drop i).drop j <+: g.B ∧ ((d.drop i).drop j).length < g.B.length)) →
      tailLen g (d.drop i) = 0 := by
    intro h
    rw [tail_drop g (d.drop i) (d.drop i).length (fun j _ hj => h j hj), List.drop_length]
    rfl
  unfold tailIndex
  cases hf : rfindCR d (max i (d.length + 1 - g.B.length)) with
  | none =>
    refine (zero fun j hj h => ?_).symm
    have := q j hj h
    exact rfind_none d _ hf (i + j) (by omega) this.1
  | some k =>
    obtain ⟨hlo, hk, hlast⟩ := rfind_some d _ k hf
    have hkl : k < d.length := (List.getElem?_eq_some_iff.1 hk).1
    have only : ∀ j, j < (d.drop i).length →
        ((d.drop i).drop j <+: g.B ∧ ((d.drop i).drop j).length < g.B.length) → i + j = k := by
      intro j hj h
      obtain ⟨h1, h2, h3⟩ := q j hj h
      rcases Nat.lt_trichotomy (i + j) k with c | c | c
      · exact absurd hk (h3 k c)
      · exact c
      · exact absurd h1 (hlast _ c)
    have ek : (d.drop i).drop (k - i) = d.drop k := by
      rw [List.drop_drop, show i + (k - i) = k by omega]
    have skip : tailLen g (d.drop i) = tailLen g (d.drop k) := by
      rw [← ek]
      refine tail_drop _ _ _ fun j hj hjl h => ?_
      have := only j hjl h; omega
    have hlen : (d.drop k).length = d.length - k := by simp
    have hshort : (d.drop k).length < g.B.length := by simp; omega
    simp only []
    rw [skip]
    cases hd : d.drop k with
    | nil => have := congrArg List.length hd; simp at this; omega
    | cons c t =>
      rw [hd] at hlen hshort
      by_cases hp : g.B.isPrefixOf (c :: t) = true ∨ (c :: t).isPrefixOf g.B = true
      · by_cases hp2 : (c :: t).isPrefixOf g.B = true
        · rw [if_pos hp2, tailLen, if_pos ⟨List.isPrefixOf_iff_prefix.1 hp2, by simpa using hshort⟩]
          simp at hlen ⊢; omega
        · rcases hp with h | h
          · have := (List.isPrefixOf_iff_prefix.1 h).length_le; omega
          · exact absurd h hp2
      · have hp2 : ¬(c :: t).isPrefixOf g.B = true := fun h => hp (Or.inr h)
        rw [if_neg hp2, tailLen, if_neg fun h => hp2 (List.isPrefixOf_iff_prefix.2 h.1)]
        symm
        rw [tail_drop g t t.length, List.drop_length]
        · rfl
        intro j _ hj h
        have e : t.drop j = (d.drop i).drop (k - i + 1 + j) := by
          rw [List.drop_drop, show i + (k - i + 1 + j) = k + (1 + j) by omega, ← List.drop_drop, hd,
            Nat.add_comm 1 j, List.drop_succ_cons]
        rw [e] at h
        have hl2 : k - i + 1 + j < (d.drop i).length := by
          have : t.length + 1 = d.length - k := by simpa using hlen
          simp; omega
        have := only _ hl2 h; omega

theorem it_pre {g e d s c} (hg : NoCR g) (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .preamble) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hinv := hp.inv
  have hi2 := hinv.2; rw [hst] at hi2
  obtain ⟨hix, hpt, hlt⟩ := hi2
  have hbl := B_len g
  have hi := lt_of_get hc
  have u : Unmarked St.preamble := ⟨by decide, by decide, by decide⟩
  have inv' : ∀ k, k ≤ g.B.length + 3 → Inv g { s.a with st := .preamble, ix := k } :=
    fun k hk => ⟨hinv.1, hk, hpt, hlt⟩
  have hr : ∀ k, rank { s.a with st := .preamble, ix := k } = if k = 0 then 0 else 1 := fun k => rfl
  have hrs : rank s.a = if s.a.ix = 0 then 0 else 1 := by simp [rank, hst]
  have dc := drop_cons hc
  -- a consumed byte
  have byte : ∀ k, k ≤ g.B.length + 3 → step g s.a c = ret [] { s.a with st := .preamble, ix := k } →
      Good g e d s (some ([], { s with i := s.i + 1, a := { s.a with st := .preamble, ix := k } })) :=
    fun k hk h => good_byte hp hc hu u (inv' k hk) h
  -- a mismatch: the byte is read again from `index = 0`
  have again : s.a.ix ≠ 0 → step g s.a c = resetPre s.a c →
      Good g e d s (some ([], { s with i := s.i, a := { s.a with st := .preamble, ix := 0 } })) := by
    intro h0 h
    refine good_plain hp hu u (inv' 0 (by omega)) hp.le ?_ ?_
    · rw [hr, mu, hrs, if_pos rfl, if_neg h0]; omega
    · rw [emit_nil, dc, pre_reset_steps g s.a hst c _ h, ← hst]
  have hstep : step g s.a c = stepPre g s.a c := by simp [step, hst]
  simp only [iter, hst]
  by_cases h0 : s.a.ix = 0
  · rw [if_pos h0]
    have hscan := pre_scan g hg s.a hst h0 (d.drop s.i)
    have hfound : preFound g.B d s.i = (searchRe g.B lookPre (d.drop s.i)).map (· + s.i) := by
      unfold preFound
      unfold findFrom
      cases hf : findSub g.B (d.drop s.i) with
      | none => simp [findSub_none g.B lookPre _ hf]
      | some j =>
        simp only [Option.map_some]
        have hpre := (findSub_some g.B _ j hf).1
        rw [List.drop_drop] at hpre
        have hsf := search_from g.B lookPre _ j hf (by omega)
        rw [List.drop_drop] at hsf
        have comp : (searchFrom d g.B lookPre (j + s.i))
            = (searchRe g.B lookPre (d.drop s.i)).map (· + s.i) := by
          rw [hsf]
          unfold searchFrom
          rw [Nat.add_comm j s.i]
          cases searchRe g.B lookPre (d.drop (s.i + j)) <;> simp; omega
        split
        · rename_i hq
          obtain ⟨r, hrr⟩ := hpre
          have hdr : d.drop (j + s.i + g.B.length) = r := by
            rw [show j + s.i + g.B.length = (s.i + j) + g.B.length by omega, ← List.drop_drop, ← hrr,
              List.drop_left]
          have hlen := congrArg List.length hrr
          simp at hlen
          have hl : lookPre r = true := by
            unfold lookPre
            rcases hq with q | q | q | ⟨q, q'⟩
            · have : r = [] := by rw [← hdr]; exact List.drop_eq_nil_of_le (by omega)
              simp [this]
            · have : [CR, LF].isPrefixOf r = true := by rw [← hdr]; exact q
              simp [this]
            · have : [HYPHEN, HYPHEN].isPrefixOf r = true := by rw [← hdr]; exact q
              simp [this]
            · have hr1 : r.length = 1 := by rw [← hdr]; simp; omega
              have h0r : r[0]? = d[j + s.i + g.B.length]? := by rw [← hdr]; simp
              match r, hr1 with
              | [x], _ =>
                rcases q' with q' | q'
                · have : x = CR := by rw [q'] at h0r; simpa using h0r
                  simp [this]
                · have : x = HYPHEN := by rw [q'] at h0r; simpa using h0r
                  simp [this]
          have h00 : searchRe g.B lookPre (d.drop (s.i + j)) = some 0 := by
            rw [← hrr]
            conv => lhs; rw [B_cons g]
            rw [List.cons_append, searchRe]
            rw [← List.cons_append, ← B_cons g]
            simp [hl]
          rw [hsf, h00]
          simp [Nat.add_comm]
        · exact comp
    rw [hfound]
    cases hsr : searchRe g.B lookPre (d.drop s.i) with
    | some j =>
      simp only [Option.map_some]
      have h := hscan.1 j hsr
      have hjl : j + s.i + g.B.length ≤ d.length := by have := h.1; simp at this; omega
      refine good_plain (es := []) (a' := { s.a with st := .preamble, ix := g.B.length }) hp hu u
        (inv' _ (by omega)) hjl ?_ ?_
      · rw [hr, mu, hrs, if_pos h0, if_neg (by omega)]; omega
      · rw [emit_nil, h.2, List.drop_drop, ← hst]
        congr 2; omega
    | none =>
      simp only [Option.map_none]
      have h := hscan.2 hsr
      have ht := tail_index g hg d s.i hp.le
      have htl := (tailLen_le g (d.drop s.i)).2
      refine good_plain (es := []) (a' := { s.a with st := .preamble, ix := tailIndex g d s.i }) hp hu u
        (inv' _ (by omega)) (Nat.le_refl _) ?_ ?_
      · rw [hr, mu, hrs, if_pos h0, Nat.sub_self]; split <;> omega
      · rw [emit_nil, h, List.drop_length, steps_nil, ht, ← hst]
  rw [if_neg h0]
  by_cases h1 : s.a.ix < g.B.length
  · rw [if_pos h1]
    by_cases hm : g.B[s.a.ix]? = some c
    · rw [if_pos hm]
      refine byte _ (by omega) ?_
      rw [hstep, stepPre, if_pos h1, if_pos hm, ← hst]
    · rw [if_neg hm]
      refine again h0 ?_
      rw [hstep, stepPre, if_pos h1, if_neg hm]
  rw [if_neg h1]
  by_cases h2 : s.a.ix = g.B.length
  · rw [if_pos h2]
    by_cases hcr : c = CR
    · rw [if_pos hcr]
      refine byte _ (by omega) ?_
      rw [hstep, stepPre, if_neg h1, if_pos h2, if_pos hcr, ← hst]
    rw [if_neg hcr]
    by_cases hy : c = HYPHEN
    · rw [if_pos hy]
      refine byte _ (by omega) ?_
      rw [hstep, stepPre, if_neg h1, if_pos h2, if_neg hcr, if_pos hy, ← hst]
    rw [if_neg hy]
    by_cases hw : isWS c = true
    · rw [if_pos hw]
      refine byte _ (by omega) ?_
      rw [hstep, stepPre, if_neg h1, if_pos h2, if_neg hcr, if_neg hy, if_pos hw, ← hst]
    · rw [if_neg hw]
      refine again h0 ?_
      rw [hstep, stepPre, if_neg h1, if_pos h2, if_neg hcr, if_neg hy, if_neg hw]
  rw [if_neg h2]
  by_cases h3 : s.a.ix = g.B.length + 1
  · rw [if_pos h3]
    by_cases hlf : c = LF
    · rw [if_pos hlf]
      refine good_byte hp hc hu ⟨by simp [A.newPart], by simp [A.newPart], by simp [A.newPart]⟩
        ⟨by simp [A.newPart], trivial⟩ ?_
      rw [hstep, stepPre, if_neg h1, if_neg h2, if_pos h3, if_pos hlf]
    · rw [if_neg hlf]
      refine again h0 ?_
      rw [hstep, stepPre, if_neg h1, if_neg h2, if_pos h3, if_neg hlf]
  rw [if_neg h3]
  by_cases h4 : s.a.ix = g.B.length + 2
  · rw [if_pos h4]
    by_cases hy : c = HYPHEN
    · rw [if_pos hy]
      refine good_byte hp hc hu ⟨by simp, by simp, by simp⟩ ⟨hinv.1, trivial⟩ ?_
      rw [hstep, stepPre, if_neg h1, if_neg h2, if_neg h3, if_pos h4, if_pos hy]
    · rw [if_neg hy]
      refine again h0 ?_
      rw [hstep, stepPre, if_neg h1, if_neg h2, if_neg h3, if_pos h4, if_neg hy]
  rw [if_neg h4]
  have h5 : s.a.ix = g.B.length + 3 := by omega
  have hrun := drop_run d s.i isWS
  have hle := run_le d s.i isWS hp.le
  have hpad := pre_padding g s.a hst h5 ((d.drop s.i).takeWhile isWS)
    (d.drop (s.i + ((d.drop s.i).takeWhile isWS).length)) (all_takeWhile _ _)
  rw [← hrun] at hpad
  cases hg' : d[s.i + ((d.drop s.i).takeWhile isWS).length]? with
  | none =>
    simp only
    have hlen : d.length ≤ s.i + ((d.drop s.i).takeWhile isWS).length := List.getElem?_eq_none_iff.1 hg'
    refine good_plain (es := []) (a' := s.a) hp hu hu hinv (Nat.le_refl _) ?_ ?_
    · rw [mu, hrs, if_neg h0]; omega
    · rw [emit_nil, hpad, List.drop_eq_nil_of_le hlen, List.drop_length]
  | some c' =>
    simp only
    have hw' : isWS c' = false := run_stop d s.i isWS c' hg'
    have hl' := lt_of_get hg'
    have dc' := drop_cons hg'
    have hstep' : step g s.a c' = stepPre g s.a c' := by simp [step, hst]
    by_cases hcr : c' = CR
    · rw [if_pos hcr]
      refine good_plain (es := []) (a' := { s.a with st := .preamble, ix := g.B.length + 1 }) hp hu u
        (inv' _ (by omega)) hl' ?_ ?_
      · rw [hr, mu, hrs, if_neg h0, if_neg (by omega)]; omega
      · rw [emit_nil, hpad, dc', steps_to0 (a' := { s.a with st := .preamble, ix := g.B.length + 1 })]
        rw [hstep', stepPre, if_neg h1, if_neg h2, if_neg h3, if_neg h4, if_neg (by simp [hw']),
          if_pos hcr, ← hst]
    · rw [if_neg hcr]
      refine good_plain (es := []) (a' := { s.a with st := .preamble, ix := 0 }) hp hu u
        (inv' _ (by omega)) (by omega) ?_ ?_
      · rw [hr, mu, hrs, if_pos rfl, if_neg h0]; omega
      · have hres : step g s.a c' = resetPre s.a c' := by
          rw [hstep', stepPre, if_neg h1, if_neg h2, if_neg h3, if_neg h4, if_neg (by simp [hw']),
            if_neg hcr]
        rw [emit_nil, hpad, dc', pre_reset_steps g s.a hst c' _ hres, ← hst]

/-! ### Header states -/

theorem it_had {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .headersAlmostDone) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hbl := B_len g
  simp only [iter, hst]
  by_cases h : c ≠ LF
  · rw [if_pos h]
    exact good_err hc (by simp [step, hst, h])
  rw [if_neg h]
  refine good_byte hp hc hu ⟨by simp, by simp, by simp⟩
    ⟨hp.inv.1, by simp, by simp; omega, by simp, by simp; omega⟩ ?_
  simp [step, hst, h]

theorem it_hvad {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .headerValueAlmostDone) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  simp only [iter, hst]
  by_cases h : c ≠ LF
  · rw [if_pos h]
    exact good_err hc (by simp [step, hst, h])
  rw [if_neg h]
  refine good_byte hp hc hu ⟨by simp, by simp, by simp⟩ ⟨hp.inv.1, trivial⟩ ?_
  simp [step, hst, h]

theorem it_eb {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .endBoundary) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have u : Unmarked St.endBoundary := ⟨by decide, by decide, by decide⟩
  simp only [iter, hst]
  by_cases h1 : s.a.ix = g.B.length - 1
  · rw [if_pos h1]
    by_cases h : c ≠ HYPHEN
    · rw [if_pos h]
      exact good_err hc (by simp only [step, hst, if_pos h1, if_pos h])
    rw [if_neg h]
    refine good_byte hp hc hu ⟨by simp, by simp, by simp⟩ ⟨hp.inv.1, trivial⟩ ?_
    simp only [step, hst, if_pos h1, if_neg h]
  rw [if_neg h1]
  refine good_byte (a' := s.a) hp hc hu hu hp.inv ?_
  simp only [step, hst, if_neg h1]

theorem it_end {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .end_) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have u : Unmarked St.end_ := ⟨by decide, by decide, by decide⟩
  have hi := lt_of_get hc
  simp only [iter, hst]
  refine good_plain (es := []) (a' := s.a) hp hu hu hp.inv (Nat.le_refl _) ?_ ?_
  · have h1 : rank s.a = 0 := by simp [rank, hst]
    simp only [mu, h1]; omega
  · rw [emit_nil, end_run g s.a hst, List.drop_length, steps_nil]

theorem it_pad {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .boundaryPadding) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have u : Unmarked St.boundaryPadding := ⟨by decide, by decide, by decide⟩
  have hinv := hp.inv
  have hi2 := hinv.2; rw [hst] at hi2
  obtain ⟨hix, hlt⟩ := hi2
  have hi := lt_of_get hc
  have hr : ∀ a : A, a.st = .boundaryPadding → rank a = 0 := fun a h => by simp [rank, h]
  have np : ∀ b : A, b.last = false → Inv g b.newPart := by
    intro b hb; exact ⟨by simp [A.newPart], trivial⟩
  simp only [iter, hst]
  by_cases h0 : s.a.ix = 0
  · rw [if_pos h0]
    have hrun := drop_run d s.i isWS
    have hle := run_le d s.i isWS hp.le
    have hpad := pad_run g s.a hst h0 ((d.drop s.i).takeWhile isWS)
      (d.drop (s.i + ((d.drop s.i).takeWhile isWS).length)) (all_takeWhile _ _)
    rw [← hrun] at hpad
    cases hg' : d[s.i + ((d.drop s.i).takeWhile isWS).length]? with
    | none =>
      simp only
      have hlen : d.length ≤ s.i + ((d.drop s.i).takeWhile isWS).length := List.getElem?_eq_none_iff.1 hg'
      refine good_plain (es := []) (a' := s.a) hp hu hu hinv (Nat.le_refl _) ?_ ?_
      · simp only [mu, hr _ hst]; omega
      · rw [emit_nil, hpad, List.drop_eq_nil_of_le hlen, List.drop_length]
    | some c' =>
      simp only
      have hw' : isWS c' = false := run_stop d s.i isWS c' hg'
      have hl' := lt_of_get hg'
      have dc' := drop_cons hg'
      by_cases hcr : c' = CR
      · rw [if_pos hcr]
        refine good_plain (es := []) (a' := { s.a with st := .boundaryPadding, ix := 1 }) hp hu u
          ⟨hinv.1, Nat.le_refl _, hlt⟩ hl' ?_ ?_
        · simp only [mu, hr _ hst, hr { s.a with st := .boundaryPadding, ix := 1 } rfl]; omega
        · rw [emit_nil, hpad, dc', steps_to0 (a' := { s.a with st := .boundaryPadding, ix := 1 })]
          have hw2 : ¬isWS c' = true := by simp [hw']
          simp only [step, hst, stepPad, if_pos h0, if_neg hw2, if_pos hcr]
          try rw [← hst]
      · rw [if_neg hcr]
        show steps g s.a (d.drop s.i) = none
        rw [hpad, dc']
        refine steps_err _ ?_
        simp only [step, hst, stepPad, if_pos h0, if_neg (show ¬isWS c' = true by simp [hw']), if_neg hcr]
  rw [if_neg h0]
  by_cases hlf : c = LF
  · rw [if_pos hlf]
    have hne : ¬c ≠ LF := by simpa using hlf
    cases hpt : s.a.part
    · rw [if_neg (by simp)]
      refine good_byte hp hc hu ⟨by simp [A.newPart], by simp [A.newPart], by simp [A.newPart]⟩
        (np _ hlt) ?_
      simp [step, hst, stepPad, h0, hlf, hpt]
    · rw [if_pos rfl]
      refine good_byte hp hc hu ⟨by simp [A.newPart], by simp [A.newPart], by simp [A.newPart]⟩
        ⟨by simp [A.newPart], trivial⟩ ?_
      simp [step, hst, stepPad, h0, hlf, hpt]
  · rw [if_neg hlf]
    exact good_err hc (by simp [step, hst, stepPad, h0, hlf])

/-! ### Marked states -/

theorem find_split (p : UInt8) (d : Bytes) (i k : Nat)
    (h : (d.drop i).findIdx? (· == p) = some k) :
    d.drop i = slice d i (i + k) ++ p :: d.drop (i + k + 1) ∧ p ∉ slice d i (i + k)
      ∧ (slice d i (i + k)).length = k ∧ i + k < d.length := by
  rw [List.findIdx?_eq_some_iff_getElem] at h
  obtain ⟨hlt, hv, hf⟩ := h
  have hl : i + k < d.length := by simp at hlt; omega
  have hv' : d[i + k] = p := by
    have := hv; rw [List.getElem_drop] at this; simpa using this
  rw [slice_to]
  refine ⟨?_, ?_, by simp at hlt ⊢; omega, hl⟩
  · conv => lhs; rw [← List.take_append_drop k (d.drop i)]
    rw [List.drop_drop, List.drop_eq_getElem_cons hl, hv']
  · intro hm
    obtain ⟨j, hj, hje⟩ := List.mem_iff_getElem.1 hm
    have hjk : j < k := by simp at hj; omega
    rw [List.getElem_take] at hje
    exact hf j hjk (by simp [hje])

theorem find_none (p : UInt8) (d : Bytes) (i : Nat)
    (h : (d.drop i).findIdx? (· == p) = none) :
    slice d i d.length = d.drop i ∧ p ∉ d.drop i := by
  rw [List.findIdx?_eq_none_iff] at h
  refine ⟨by simp [slice], fun hm => ?_⟩
  have := h p hm
  simp at this

theorem it_hfs {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .headerFieldStart) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hn := marks_none hp hu
  have hi := lt_of_get hc
  have hbl := B_len g
  have dc := drop_cons hc
  have hr : rank s.a = 1 := by simp [rank, hst]
  simp only [iter, hst]
  by_cases h : startsAt d s.i [CR, LF] = true
  · rw [if_pos h]
    have hs := starts h hp.le
    simp only [List.length_cons, List.length_nil, Nat.zero_add, Nat.reduceAdd] at hs
    refine good_plain (es := [.headersFinished])
      (a' := { s.a with st := .partDataStart, ix := 2, part := false, last := false }) hp hu
      (show Unmarked St.partDataStart from ⟨by decide, by decide, by decide⟩)
      ⟨hp.inv.1, Nat.le_refl _, by simp; omega, by simp, by simp; omega⟩ hs.2 ?_ ?_
    · have : rank { s.a with st := .partDataStart, ix := 2, part := false, last := false } = 1 := rfl
      simp only [mu, hr, this]; omega
    · rw [hs.1]
      simp only [List.cons_append, List.nil_append]
      rw [steps_to0 (a' := { s.a with st := .headersAlmostDone, ix := 0 })]
      · rw [steps_to (es := [.headersFinished])
          (a' := { s.a with st := .partDataStart, ix := 2, part := false, last := false })]
        simp [step]
      · simp [step, hst, stepHFS, stepHF]
  rw [if_neg h]
  -- entering `HEADER_FIELD` with a fresh mark at `i`
  have enter : ∀ (a' : A), a'.st = .headerField → a'.ix = 0 → a'.hs ≤ g.maxSize → ∀ es,
      steps g s.a (c :: d.drop (s.i + 1)) = emit es (steps g a' (c :: d.drop (s.i + 1))) →
      Good g e d s (some (es, { s with a := a', hf := some s.i })) := by
    intro a' hs' h0 hm es heq
    refine ⟨?_, ?_, ?_⟩
    · refine ⟨⟨hm, by simp [hs']⟩, hp.le, by simp [hs'], by simp [hn.2.1, hs'], by simp [hn.2.2, hs'],
        ?_, ?_, ?_, ?_⟩
      · intro m hm'; obtain rfl := Option.some.inj hm'; exact ⟨Nat.le_refl _, fun _ => rfl⟩
      · intro m hm'; simp [hn.2.1] at hm'
      · intro m hm'; simp [hn.2.2] at hm'
      · intro hh; rw [hs'] at hh; cases hh
    · have : rank a' = 0 := by simp [rank, hs']
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with a := a', hf := some s.i } = [] := by
        simp [pend, pf, pv, partData, hn.2.1, hn.2.2, slice_self]
      rw [pend_none hn, hps, emit_nil, List.append_nil, dc, heq]
  by_cases hcr : c ≠ CR
  · rw [if_pos hcr]
    by_cases hcnt : s.a.cnt + 1 > g.maxCount
    · rw [if_pos hcnt]
      exact good_err hc (by simp only [step, hst, stepHFS, if_neg hcr, if_pos hcnt])
    rw [if_neg hcnt]
    refine enter { s.a with st := .headerField, ix := 0, cnt := s.a.cnt + 1, hs := 0 } rfl rfl
      (Nat.zero_le _) [.headerBegin] ?_
    refine steps_re _ ?_
    simp only [step, hst, stepHFS, if_neg hcr, if_neg hcnt]
  · rw [if_neg hcr]
    have hcr' : c = CR := by simpa using hcr
    refine enter { s.a with st := .headerField, ix := 0 } rfl rfl hp.inv.1 [] ?_
    rw [emit_nil]
    refine steps_same _ ?_
    simp only [step, hst, stepHFS, if_pos hcr']

theorem it_hf {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .headerField) : Good g e d s (iter g e d s c) := by
  have hi := lt_of_get hc
  have dc := drop_cons hc
  have hr : rank s.a = 0 := by simp [rank, hst]
  have hn2 : s.hv = none := by
    cases h : s.hv with
    | none => rfl
    | some m => have := hp.hvs.1 (by simp [h]); rw [hst] at this; cases this
  have hn3 : s.pd = none := by
    cases h : s.pd with
    | none => rfl
    | some m => have := hp.pds.1 (by simp [h]); rw [hst] at this; cases this
  obtain ⟨m, hm⟩ := Option.isSome_iff_exists.1 (hp.hfs.2 hst)
  obtain ⟨hmi, hm0⟩ := hp.hfm m hm
  have hpend : pend g e d s = (slice d m s.i).map .field := by
    simp [pend, pf, pv, partData, hm, hn2, hn3]
  simp only [iter, hst]
  by_cases h0 : c = CR ∧ s.a.ix = 0
  · rw [if_pos h0]
    have hmi' := hm0 h0.2
    refine ⟨?_, ?_, ?_⟩
    · refine ⟨⟨hp.inv.1, trivial⟩, hi, by simp, by simp [hn2], by simp [hn3],
        by simp, by simp [hn2], by simp [hn3], by simp⟩
    · have : rank { s.a with st := .headersAlmostDone } = 0 := rfl
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with i := s.i + 1, a := { s.a with st := .headersAlmostDone }, hf := none }
          = [] := by simp [pend, pf, pv, partData, hn2, hn3]
      rw [hpend, hps, hmi', slice_self, List.map_nil, emit_nil, List.append_nil, emit_nil, dc,
        steps_to0 (a' := { s.a with st := .headersAlmostDone })]
      simp [step, hst, stepHF, h0]
  rw [if_neg h0]
  have head : ∀ t r : Bytes, d.drop s.i = t ++ r → s.a.ix = 0 → t.head? ≠ some CR := by
    intro t r ht hix
    cases t with
    | nil => simp
    | cons x t =>
      rw [dc] at ht
      have := (List.cons.inj ht).1
      intro hx
      have hx : x = CR := by simpa using hx
      exact h0 ⟨this.trans hx, hix⟩
  cases hf : (d.drop s.i).findIdx? (· == COLON) with
  | some k =>
    obtain ⟨hsplit, hnc, hlen, hkl⟩ := find_split COLON d s.i k hf
    have e1 : ((some k).map (· + s.i)) = some (s.i + k) := by simp [Nat.add_comm]
    simp only [e1, Option.getD_some, reduceCtorEq, if_false]
    have hrun := hf_run g (slice d s.i (s.i + k)) (COLON :: d.drop (s.i + k + 1)) hnc s.a hst
      (head _ _ hsplit) hp.inv.1
    rw [← hsplit, hlen] at hrun
    have eamt : s.i + k - s.i + 1 = k + 1 := by omega
    have eix : s.i + k - s.i = k := by omega
    rw [eamt, eix]
    by_cases hsz : s.a.hs + (k + 1) > g.maxSize
    · rw [if_pos hsz]
      show steps g s.a (d.drop s.i) = none
      rw [hrun]
      split
      · rename_i h
        rw [steps_err]
        · rfl
        have h1 : ¬(COLON = CR ∧ s.a.ix + k = 0) := fun x => absurd x.1 (by decide)
        have h2 : s.a.hs + k + 1 > g.maxSize := by omega
        simp only [step, hst, stepHF, if_neg h1, if_pos h2]
      · rfl
    rw [if_neg hsz]
    by_cases htok : (slice d s.i (s.i + k)).any (fun x => !isToken x) = true
    · rw [if_pos htok]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg]
      intro h
      rw [List.any_eq_true] at htok
      obtain ⟨x, hx, hx'⟩ := htok
      rw [List.all_eq_true] at h
      simp [h.2 x hx] at hx'
    rw [if_neg htok]
    have hall : (slice d s.i (s.i + k)).all isToken = true := by
      rw [List.all_eq_true]
      intro x hx
      rw [Bool.not_eq_true, List.any_eq_false] at htok
      simpa using htok x hx
    rw [if_pos ⟨by omega, hall⟩] at hrun
    have h1 : ¬(COLON = CR ∧ s.a.ix + k = 0) := fun x => absurd x.1 (by decide)
    have h2 : ¬s.a.hs + k + 1 > g.maxSize := by omega
    by_cases hz : s.a.ix + k = 0
    · rw [if_pos hz]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, steps_err, emit_none]
      simp only [step, hst, stepHF, if_neg h1, if_neg h2, if_true, if_pos hz]
    rw [if_neg hz]
    refine ⟨?_, ?_, ?_⟩
    · refine ⟨⟨by show s.a.hs + (k + 1) ≤ g.maxSize; omega, trivial⟩, by show s.i + k + 1 ≤ d.length; omega,
        by simp, by simp [hn2], by simp [hn3], by simp, by simp [hn2], by simp [hn3], by simp⟩
    · have : rank { s.a with st := .headerValueStart, ix := s.a.ix + k, hs := s.a.hs + (k + 1) } = 1 := rfl
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with i := s.i + k + 1, a := { s.a with st := .headerValueStart, ix := s.a.ix + k, hs := s.a.hs + (k + 1) }, hf := none } = [] := by
        simp [pend, pf, pv, partData, hn2, hn3]
      rw [hpend, hps, List.append_nil, hm]
      simp only []
      rw [hrun, steps_to0 (a' := { s.a with st := .headerValueStart, ix := s.a.ix + k, hs := s.a.hs + (k + 1) }),
        emit_emit, ← List.map_append, slice_split d hmi (Nat.le_add_right s.i k)]
      have h3 : s.a.hs + k + 1 = s.a.hs + (k + 1) := by omega
      have h4 : ¬s.a.hs + (k + 1) > g.maxSize := by omega
      simp only [step, hst, stepHF, if_neg h1, if_neg h2, if_true, if_neg hz, h3]
      try rw [if_neg h4]
  | none =>
    obtain ⟨hsl, hnc⟩ := find_none COLON d s.i hf
    simp only [Option.map_none, Option.getD_none, if_true]
    have hrun := hf_run g (d.drop s.i) [] hnc s.a hst (head _ [] (by simp)) hp.inv.1
    rw [List.append_nil] at hrun
    have hlen : (d.drop s.i).length = d.length - s.i := by simp
    rw [hlen] at hrun
    rw [hsl]
    by_cases hsz : s.a.hs + (d.length - s.i) > g.maxSize
    · rw [if_pos hsz]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg (by omega)]
    rw [if_neg hsz]
    by_cases htok : (d.drop s.i).any (fun x => !isToken x) = true
    · rw [if_pos htok]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg]
      intro h
      rw [List.any_eq_true] at htok
      obtain ⟨x, hx, hx'⟩ := htok
      rw [List.all_eq_true] at h
      simp [h.2 x hx] at hx'
    rw [if_neg htok]
    have hall : (d.drop s.i).all isToken = true := by
      rw [List.all_eq_true]
      intro x hx
      rw [Bool.not_eq_true, List.any_eq_false] at htok
      simpa using htok x hx
    rw [if_pos ⟨by omega, hall⟩, steps_nil] at hrun
    refine ⟨?_, ?_, ?_⟩
    · refine ⟨⟨by show s.a.hs + (d.length - s.i) ≤ g.maxSize; omega, by simp [hst]⟩, Nat.le_refl _,
        by simp [hm, hst], by simp [hn2, hst], by simp [hn3, hst], ?_, by simp [hn2], by simp [hn3],
        by simp [hst]⟩
      intro m' hm'
      rw [hm] at hm'
      obtain rfl := Option.some.inj hm'
      refine ⟨by show m ≤ d.length; omega, fun h => ?_⟩
      have h : s.a.ix + (d.length - s.i) = 0 := h
      omega
    · have : rank { s.a with st := .headerField, ix := s.a.ix + (d.length - s.i), hs := s.a.hs + (d.length - s.i) } = 0 := rfl
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with i := d.length, a := { s.a with st := .headerField, ix := s.a.ix + (d.length - s.i), hs := s.a.hs + (d.length - s.i) } }
          = (slice d m d.length).map .field := by
        simp [pend, pf, pv, partData, hm, hn2, hn3]
      rw [hpend, hps, List.nil_append, hrun, List.drop_length, steps_nil, emit_emit, ← List.map_append,
        ← hsl, ← slice_split d hmi hp.le]
      try rw [hst]

theorem it_hvs {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .headerValueStart) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hn := marks_none hp hu
  have dc := drop_cons hc
  have hr : rank s.a = 1 := by simp [rank, hst]
  simp only [iter, hst]
  by_cases h : c = SPACE
  · rw [if_pos h]
    by_cases hsz : s.a.hs + 1 > g.maxSize
    · rw [if_pos hsz]
      exact good_err hc (by simp only [step, hst, if_pos h, if_pos hsz])
    rw [if_neg hsz]
    refine good_byte (a' := { s.a with st := .headerValueStart, hs := s.a.hs + 1 }) hp hc hu
      (show Unmarked St.headerValueStart from ⟨by decide, by decide, by decide⟩)
      ⟨by show s.a.hs + 1 ≤ g.maxSize; omega, trivial⟩ ?_
    simp only [step, hst, if_pos h, if_neg hsz]
  rw [if_neg h]
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨⟨hp.inv.1, trivial⟩, hp.le, by simp [hn.1], by simp, by simp [hn.2.2], by simp [hn.1], ?_,
      by simp [hn.2.2], by simp⟩
    intro m hm; obtain rfl := Option.some.inj hm; exact Nat.le_refl _
  · have : rank { s.a with st := .headerValue } = 0 := rfl
    simp only [mu, hr, this]; omega
  · have hps : pend g e d { s with a := { s.a with st := .headerValue }, hv := some s.i } = [] := by
      simp [pend, pf, pv, partData, hn.1, hn.2.2, slice_self]
    rw [pend_none hn, hps, emit_nil, List.append_nil, emit_nil, dc]
    refine steps_same _ ?_
    simp only [step, hst, if_neg h]

theorem it_hv {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .headerValue) : Good g e d s (iter g e d s c) := by
  have hi := lt_of_get hc
  have hr : rank s.a = 0 := by simp [rank, hst]
  have hn1 : s.hf = none := by
    cases h : s.hf with
    | none => rfl
    | some m => have := hp.hfs.1 (by simp [h]); rw [hst] at this; cases this
  have hn3 : s.pd = none := by
    cases h : s.pd with
    | none => rfl
    | some m => have := hp.pds.1 (by simp [h]); rw [hst] at this; cases this
  obtain ⟨m, hm⟩ := Option.isSome_iff_exists.1 (hp.hvs.2 hst)
  have hmi := hp.hvm m hm
  have hpend : pend g e d s = (slice d m s.i).map .value := by
    simp [pend, pf, pv, partData, hm, hn1, hn3]
  simp only [iter, hst]
  cases hf : (d.drop s.i).findIdx? (· == CR) with
  | some k =>
    obtain ⟨hsplit, hnc, hlen, hkl⟩ := find_split CR d s.i k hf
    have e1 : ((some k).map (· + s.i)) = some (s.i + k) := by simp [Nat.add_comm]
    simp only [e1, Option.getD_some]
    have eix : s.i + k - s.i = k := by omega
    rw [eix]
    have hrun := hv_run g (slice d s.i (s.i + k)) (CR :: d.drop (s.i + k + 1)) hnc s.a hst hp.inv.1
    rw [← hsplit, hlen] at hrun
    by_cases hsz : s.a.hs + k > g.maxSize
    · rw [if_pos hsz]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg (by omega)]
    rw [if_neg hsz]
    by_cases hlf : (slice d s.i (s.i + k)).contains LF = true
    · rw [if_pos hlf]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg (by rw [hlf]; simp)]
    rw [if_neg hlf, hm]
    simp only []
    rw [if_pos ⟨by omega, by simpa using hlf⟩] at hrun
    have hcr : step g { s.a with hs := s.a.hs + k } CR
        = ret [.headerEnd] { s.a with st := .headerValueAlmostDone, hs := 0 } := by
      simp [step, hst, stepHV]
    rw [steps_to _ hcr, emit_emit] at hrun
    have pre : (slice d m s.i).map Ev.value ++ ((slice d s.i (s.i + k)).map Ev.value ++ [.headerEnd])
        = (slice d m (s.i + k)).map Ev.value ++ [.headerEnd] := by
      rw [← List.append_assoc, ← List.map_append, ← slice_split d hmi (Nat.le_add_right s.i k)]
    by_cases hcl : startsAt d (s.i + k) [CR, LF] = true
    · rw [if_pos hcl]
      have hs := starts hcl (by omega)
      simp only [List.length_cons, List.length_nil, Nat.zero_add, Nat.reduceAdd] at hs
      have hlf' : d.drop (s.i + k + 1) = LF :: d.drop (s.i + k + 2) := by
        have := hs.1
        rw [List.drop_eq_getElem_cons hkl] at this
        exact (List.cons.inj this).2
      refine ⟨?_, ?_, ?_⟩
      · exact ⟨⟨Nat.zero_le _, trivial⟩, hs.2, by simp [hn1], by simp, by simp [hn3], by simp [hn1],
          by simp, by simp [hn3], by simp⟩
      · have : rank { s.a with st := .headerFieldStart, hs := 0 } = 1 := rfl
        simp only [mu, hr, this]; omega
      · have hps : pend g e d { s with i := s.i + k + 2, a := { s.a with st := .headerFieldStart, hs := 0 }, hv := none } = [] := by
          simp [pend, pf, pv, partData, hn1, hn3]
        rw [hpend, hps, List.append_nil, hrun, hlf',
          steps_to0 (a' := { s.a with st := .headerFieldStart, hs := 0 }), emit_emit, pre]
        simp [step]
    · rw [if_neg hcl]
      refine ⟨?_, ?_, ?_⟩
      · exact ⟨⟨Nat.zero_le _, trivial⟩, by show s.i + k + 1 ≤ d.length; omega, by simp [hn1], by simp,
          by simp [hn3], by simp [hn1], by simp, by simp [hn3], by simp⟩
      · have : rank { s.a with st := .headerValueAlmostDone, hs := 0 } = 0 := rfl
        simp only [mu, hr, this]; omega
      · have hps : pend g e d { s with i := s.i + k + 1, a := { s.a with st := .headerValueAlmostDone, hs := 0 }, hv := none } = [] := by
          simp [pend, pf, pv, partData, hn1, hn3]
        rw [hpend, hps, List.append_nil, hrun, emit_emit, pre]
  | none =>
    obtain ⟨hsl, hnc⟩ := find_none CR d s.i hf
    simp only [Option.map_none, Option.getD_none]
    have hrun := hv_run g (d.drop s.i) [] hnc s.a hst hp.inv.1
    rw [List.append_nil] at hrun
    have hlen : (d.drop s.i).length = d.length - s.i := by simp
    rw [hlen] at hrun
    rw [hsl]
    by_cases hsz : s.a.hs + (d.length - s.i) > g.maxSize
    · rw [if_pos hsz]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg (by omega)]
    rw [if_neg hsz]
    by_cases hlf : (d.drop s.i).contains LF = true
    · rw [if_pos hlf]
      show steps g s.a (d.drop s.i) = none
      rw [hrun, if_neg (by rw [hlf]; simp)]
    rw [if_neg hlf]
    rw [if_pos ⟨by omega, by simpa using hlf⟩, steps_nil] at hrun
    refine ⟨?_, ?_, ?_⟩
    · refine ⟨⟨by show s.a.hs + (d.length - s.i) ≤ g.maxSize; omega, by simp [hst]⟩, Nat.le_refl _,
        by simp [hn1, hst], by simp [hm, hst], by simp [hn3, hst], by simp [hn1], ?_, by simp [hn3],
        by simp [hst]⟩
      intro m' hm'
      rw [hm] at hm'
      obtain rfl := Option.some.inj hm'
      show m ≤ d.length
      have := hp.le
      omega
    · have : rank { s.a with st := .headerValue, hs := s.a.hs + (d.length - s.i) } = 0 := rfl
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with i := d.length, a := { s.a with st := .headerValue, hs := s.a.hs + (d.length - s.i) } }
          = (slice d m d.length).map .value := by
        simp [pend, pf, pv, partData, hm, hn1, hn3]
      rw [hpend, hps, List.nil_append, hrun, List.drop_length, steps_nil, emit_emit, ← List.map_append,
        ← hsl, ← slice_split d hmi hp.le]
      try rw [hst]

/-! ### Part data -/

theorem it_pds {g e d s c} (hp : Pos g e d s) (hc : d[s.i]? = some c)
    (hst : s.a.st = .partDataStart) : Good g e d s (iter g e d s c) := by
  have hu : Unmarked s.a.st := by simp only [hst]; exact ⟨by decide, by decide, by decide⟩
  have hn := marks_none hp hu
  have hi := lt_of_get hc
  have dc := drop_cons hc
  have hbl := B_len g
  have hinv := hp.inv
  have hi2 := hinv.2; rw [hst] at hi2
  obtain ⟨h2, hix, hfl, hxor⟩ := hi2
  have hr : rank s.a = 1 := by simp [rank, hst]
  have u : Unmarked St.partDataStart := ⟨by decide, by decide, by decide⟩
  -- giving up: enter `PART_DATA` with a mark here, and read the byte again
  have give : ∀ (bytes : Bytes) (a0 : A), a0.part = false → a0.last = false → a0.hs = s.a.hs →
      a0.cnt = s.a.cnt → step g s.a c = giveUp g a0 bytes c →
      Good g e d s (some (bytes.map .data,
        { s with a := { a0 with st := .partData, ix := 0 }, pd := some s.i })) := by
    intro bytes a0 hpt hlt hhs hcnt hstep
    refine ⟨?_, ?_, ?_⟩
    · refine ⟨⟨by show a0.hs ≤ g.maxSize; rw [hhs]; exact hinv.1, Nat.zero_le _, fun _ => ⟨hpt, hlt⟩,
        fun h => absurd h (by show ¬0 = g.B.length + 1; omega)⟩, hp.le, by simp [hn.1], by simp [hn.2.1],
        by simp, by simp [hn.1], by simp [hn.2.1], ?_, ?_⟩
      · intro m hm; obtain rfl := Option.some.inj hm
        show -((H g e).length : Int) ≤ (s.i : Int) ∧ (s.i : Int) ≤ (s.i : Int) - 0
          ∧ ((s.i : Int) - 0 = -((H g e).length : Int) ∨ 0 ≤ (s.i : Int) - 0)
          ∧ ((s.i : Int) < 0 → (s.i : Int) = -((H g e).length : Int))
        omega
      · intro _
        show held g { a0 with st := .partData, ix := 0 } = vs g e d ((s.i : Int) - 0) s.i
        rw [Int.sub_zero, vs_self]
        simp [held]
    · have : rank { a0 with st := .partData, ix := 0 } = 0 := rfl
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with a := { a0 with st := .partData, ix := 0 }, pd := some s.i } = [] := by
        simp [pend, pf, pv, partData, lookBehind, hn.1, hn.2.1]
      rw [pend_none hn, hps, emit_nil, List.append_nil, dc]
      refine steps_re _ ?_
      rw [hstep]
      simp [giveUp, step, stepPD, hpt, hlt]
  have hstep : step g s.a c = stepPDS g s.a c := by simp [step, hst]
  have byte : ∀ (es : List Ev) (a' : A), Unmarked a'.st → Inv g a' → stepPDS g s.a c = ret es a' →
      Good g e d s (some (es, { s with i := s.i + 1, a := a' })) :=
    fun es a' hu' hi' h => good_byte hp hc hu hu' hi' (hstep.trans h)
  simp only [iter, hst]
  by_cases h0 : s.a.ix = 2 ∧ c ≠ HYPHEN
  · rw [if_pos h0]
    have hf := hfl (by omega)
    refine give [] { s.a with st := .partDataStart } hf.1 hf.2 rfl rfl ?_
    rw [hstep, stepPDS, if_pos h0, ← hst]
  rw [if_neg h0]
  by_cases h1 : s.a.ix < g.B.length
  · rw [if_pos h1]
    have hf := hfl (by omega)
    by_cases hm : g.B[s.a.ix]? = some c
    · rw [if_pos hm]
      refine byte [] { s.a with st := .partDataStart, ix := s.a.ix + 1 } u
        ⟨hinv.1, by show 2 ≤ s.a.ix + 1; omega, by show s.a.ix + 1 ≤ g.B.length + 1; omega,
          fun _ => hf, fun h => by
            have h : s.a.ix + 1 = g.B.length + 1 := h
            omega⟩ ?_
      rw [stepPDS, if_neg h0, if_pos h1, if_pos hm, ← hst]
    · rw [if_neg hm]
      refine give _ { s.a with st := .partDataStart } hf.1 hf.2 rfl rfl ?_
      rw [hstep, stepPDS, if_neg h0, if_pos h1, if_neg hm, ← hst]
  rw [if_neg h1]
  by_cases h3 : s.a.ix = g.B.length
  · rw [if_pos h3]
    have hf := hfl (by omega)
    by_cases hcr : c = CR
    · rw [if_pos hcr]
      refine byte [] { s.a with st := .partDataStart, part := true, last := false, ix := s.a.ix + 1 } u
        ⟨hinv.1, by show 2 ≤ s.a.ix + 1; omega, by show s.a.ix + 1 ≤ g.B.length + 1; omega,
          fun h => by
            have h : s.a.ix + 1 ≤ g.B.length := h
            omega, fun _ => rfl⟩ ?_
      rw [stepPDS, if_neg h0, if_neg h1, if_pos h3, if_pos hcr, ← hst]
    rw [if_neg hcr]
    by_cases hy : c = HYPHEN
    · rw [if_pos hy]
      refine byte [] { s.a with st := .partDataStart, part := false, last := true, ix := s.a.ix + 1 } u
        ⟨hinv.1, by show 2 ≤ s.a.ix + 1; omega, by show s.a.ix + 1 ≤ g.B.length + 1; omega,
          fun h => by
            have h : s.a.ix + 1 ≤ g.B.length := h
            omega, fun _ => rfl⟩ ?_
      rw [stepPDS, if_neg h0, if_neg h1, if_pos h3, if_neg hcr, if_pos hy, ← hst]
    rw [if_neg hy]
    by_cases hw : isWS c = true
    · rw [if_pos hw]
      refine byte [] { s.a with st := .boundaryPadding, part := true, last := false, ix := 0 }
        ⟨by show St.boundaryPadding ≠ _; decide, by show St.boundaryPadding ≠ _; decide,
          by show St.boundaryPadding ≠ _; decide⟩ ⟨hinv.1, Nat.zero_le _, rfl⟩ ?_
      rw [stepPDS, if_neg h0, if_neg h1, if_pos h3, if_neg hcr, if_neg hy, if_pos hw]
    · rw [if_neg hw]
      refine give _ { s.a with st := .partDataStart } hf.1 hf.2 rfl rfl ?_
      rw [hstep, stepPDS, if_neg h0, if_neg h1, if_pos h3, if_neg hcr, if_neg hy, if_neg hw, ← hst]
  rw [if_neg h3]
  have h4 : s.a.ix = g.B.length + 1 := by omega
  by_cases hpl : s.a.part = true ∧ c = LF
  · rw [if_pos hpl]
    refine byte [.partEnd, .partBegin] { s.a.newPart with part := false, last := false }
      ⟨by show St.headerFieldStart ≠ _; decide, by show St.headerFieldStart ≠ _; decide,
        by show St.headerFieldStart ≠ _; decide⟩ ⟨Nat.zero_le _, trivial⟩ ?_
    rw [stepPDS, if_neg h0, if_neg h1, if_neg h3, if_pos hpl]
  rw [if_neg hpl]
  by_cases hll : s.a.last = true ∧ c = HYPHEN
  · rw [if_pos hll]
    refine byte [.partEnd, .end_] { s.a with st := .end_, part := false, last := false }
      ⟨by show St.end_ ≠ _; decide, by show St.end_ ≠ _; decide, by show St.end_ ≠ _; decide⟩
      ⟨hinv.1, trivial⟩ ?_
    rw [stepPDS, if_neg h0, if_neg h1, if_neg h3, if_neg hpl, if_pos hll]
  rw [if_neg hll]
  refine give _ { s.a with st := .partDataStart, part := false, last := false } rfl rfl rfl rfl ?_
  rw [hstep, stepPDS, if_neg h0, if_neg h1, if_neg h3, if_neg hpl, if_neg hll]
  simp [held, giveUp]

/-- The marks in `PART_DATA`, unpacked. -/
structure InData (g : Cfg) (e : A) (d : Bytes) (s : S) (m : Int) : Prop where
  st : s.a.st = .partData
  hf : s.hf = none
  hv : s.hv = none
  pd : s.pd = some m
  h0 : -((H g e).length : Int) ≤ m
  h1 : m ≤ (s.i : Int) - s.a.ix
  h2 : m < 0 → m = -((H g e).length : Int)
  h3 : (s.i : Int) - s.a.ix = -((H g e).length : Int) ∨ 0 ≤ (s.i : Int) - s.a.ix
  held : held g s.a = vs g e d ((s.i : Int) - s.a.ix) s.i

theorem inData {g e d s} (hp : Pos g e d s) (hst : s.a.st = .partData) : ∃ m, InData g e d s m := by
  obtain ⟨m, hm⟩ := Option.isSome_iff_exists.1 (hp.pds.2 hst)
  have hn1 : s.hf = none := by
    cases h : s.hf with
    | none => rfl
    | some m => have := hp.hfs.1 (by simp [h]); rw [hst] at this; cases this
  have hn2 : s.hv = none := by
    cases h : s.hv with
    | none => rfl
    | some m => have := hp.hvs.1 (by simp [h]); rw [hst] at this; cases this
  obtain ⟨h0, h1, h3, h2⟩ := hp.pdm m hm
  exact ⟨m, hst, hn1, hn2, hm, h0, h1, h2, h3, hp.hd hst⟩

theorem pend_data {g e d s m} (h : InData g e d s m) :
    pend g e d s = partData g e d (some m) ((s.i : Int) - s.a.ix) := by
  simp [pend, pf, pv, h.hf, h.hv, h.pd]

/-- A successor still in `PART_DATA`, with the same mark. -/
theorem pos_data {g e d s m} (h : InData g e d s m) (i' : Nat) (a' : A) (hst : a'.st = .partData)
    (hi : Inv g a') (hl : i' ≤ d.length) (h1 : m ≤ (i' : Int) - a'.ix)
    (h3 : (i' : Int) - a'.ix = -((H g e).length : Int) ∨ 0 ≤ (i' : Int) - a'.ix)
    (hh : held g a' = vs g e d ((i' : Int) - a'.ix) i') :
    Pos g e d { s with i := i', a := a' } := by
  refine ⟨hi, hl, by simp [h.hf, hst], by simp [h.hv, hst], by simp [h.pd, hst], by simp [h.hf],
    by simp [h.hv], ?_, fun _ => hh⟩
  intro m' hm'
  have hm' : s.pd = some m' := hm'
  rw [h.pd] at hm'
  obtain rfl := Option.some.inj hm'
  exact ⟨h.h0, h1, h3, h.h2⟩

/-- A successor outside `PART_DATA`. -/
theorem pos_left {g e d s m} (h : InData g e d s m) (i' : Nat) (a' : A) (hu : Unmarked a'.st)
    (hi : Inv g a') (hl : i' ≤ d.length) : Pos g e d { s with i := i', a := a', pd := none } := by
  refine ⟨hi, hl, by simp [h.hf, hu.1], by simp [h.hv, hu.2.1], by simp [hu.2.2], by simp [h.hf],
    by simp [h.hv], by simp, fun x => absurd x hu.2.2⟩

theorem it_data {g e d s c m} (he : Inv g e) (hp : Pos g e d s) (h : InData g e d s m)
    (hc : d[s.i]? = some c) (hix : s.a.ix ≠ 0) :
    Good g e d s (iterData g e d s s.i s.a.ix s.a.ix c) := by
  have hi := lt_of_get hc
  have dc := drop_cons hc
  have hbl := B_len g
  have hinv := hp.inv
  have hi2 := hinv.2; rw [h.st] at hi2
  obtain ⟨hle, hfl, hxor⟩ := hi2
  have hr : rank s.a = 1 := by simp [rank, h.st, hix]
  have hstep : step g s.a c = stepPD g s.a c := by simp [step, h.st]
  have eta : ({ s.a with ix := s.a.ix } : A) = s.a := rfl
  -- the byte extends the partial delimiter
  have adv : ∀ a' : A, a'.st = .partData → a'.ix = s.a.ix + 1 → Inv g a' → held g a' = held g s.a ++ [c] →
      step g s.a c = ret [] a' → Good g e d s (some ([], { s with i := s.i + 1, a := a' })) := by
    intro a' ha' hix' hinv' hheld hs
    have ee : ((s.i + 1 : Nat) : Int) - a'.ix = (s.i : Int) - s.a.ix := by rw [hix']; omega
    refine ⟨pos_data h _ a' ha' hinv' (by omega) (by rw [ee]; exact h.h1) (by rw [ee]; exact h.h3) ?_,
      ?_, ?_⟩
    · rw [ee, hheld, h.held, show ((s.i + 1 : Nat) : Int) = (s.i : Int) + 1 by omega,
        vs_split g e d (x := (s.i : Int) - s.a.ix) (y := s.i) (z := (s.i : Int) + 1)
          (by have := h.h0; have := h.h1; omega) (by omega) (by omega), vs_one g e d s.i c hc]
    · have : rank a' = 1 := by
        have : a'.ix ≠ 0 := by omega
        simp [rank, ha', this]
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with i := s.i + 1, a := a' } = pend g e d s := by
        have h' : pend g e d { s with i := s.i + 1, a := a' }
            = partData g e d (some m) (((s.i + 1 : Nat) : Int) - a'.ix) := by
          simp [pend, pf, pv, h.hf, h.hv, h.pd]
        rw [h', ee, pend_data h]
      rw [hps, List.nil_append, dc, steps_to0 _ hs]
  -- not a delimiter: the held bytes are data, and the byte is read again
  have miss' : ∀ a' : A, a'.st = .partData → a'.ix = 0 → a'.part = false → a'.last = false →
      a'.hs = s.a.hs → step g s.a c = miss g s.a c →
      { s.a with ix := 0, part := false, last := false } = a' →
      Good g e d s (some ([], { s with i := s.i, a := a' })) := by
    intro a' ha' hix' hp' hl' hhs hs heq
    have ee : (s.i : Int) - a'.ix = (s.i : Int) := by rw [hix']; omega
    have hmi : m ≤ (s.i : Int) := by have := h.h1; omega
    refine ⟨pos_data h _ a' ha' ?_ (by omega) (by rw [ee]; exact hmi) (by rw [ee]; omega) ?_, ?_, ?_⟩
    · refine ⟨by rw [hhs]; exact hinv.1, ?_⟩
      rw [ha']
      exact ⟨by omega, fun _ => ⟨hp', hl'⟩, fun x => by omega⟩
    · rw [ee, vs_self]; simp [held, hix']
    · have : rank a' = 0 := by simp [rank, ha', hix']
      simp only [mu, hr, this]; omega
    · have hps : pend g e d { s with i := s.i, a := a' }
          = pend g e d s ++ (held g s.a).map .data := by
        have h' : pend g e d { s with i := s.i, a := a' }
            = partData g e d (some m) ((s.i : Int) - a'.ix) := by
          simp [pend, pf, pv, h.hf, h.hv, h.pd]
        rw [h', ee, pend_data h, h.held]
        exact pd_ext g e d he m _ _ h.h0 h.h1 h.h2 h.h3 (by omega) (by omega)
      rw [hps, List.nil_append, dc, ← emit_emit]
      congr 1
      refine steps_re _ ?_
      rw [hs, miss, heq]
      simp [step, ha', stepPD, hix']
  have unfold_miss : step g s.a c = miss g s.a c →
      ∀ a' : A, a'.st = .partData → a'.ix = 0 → a'.part = false → a'.last = false → a'.hs = s.a.hs →
        { s.a with ix := 0, part := false, last := false } = a' →
        Good g e d s (some ([], { s with i := s.i, a := a' })) :=
    fun hs a' x y z w v q => miss' a' x y z w v hs q
  have same : ∀ (p l : Bool), s.a.part = p → s.a.last = l →
      ({ st := St.partData, ix := 0, part := false, last := false, cnt := s.a.cnt, hs := s.a.hs } : A)
        = { s.a with ix := 0, part := false, last := false } := by
    intro _ _ _ _; rw [← h.st]
  have zpos : 0 < s.a.ix := by omega
  simp only [iterData, eta]
  by_cases h1 : s.a.ix < g.B.length
  · rw [if_pos h1]
    have hf := hfl (by omega)
    by_cases hm : g.B[s.a.ix]? = some c
    · rw [if_pos hm]
      have hne : ¬(s.a.ix + 1 = 0 ∧ 0 < s.a.ix) := by omega
      simp only [if_neg hne]
      refine adv _ h.st rfl ⟨hinv.1, ?_⟩ ?_ ?_
      · show match s.a.st with | _ => _
        rw [h.st]
        exact ⟨by show s.a.ix + 1 ≤ g.B.length + 1; omega, fun _ => hf, fun x => by
          have x : s.a.ix + 1 = g.B.length + 1 := x
          omega⟩
      · rw [held_le g _ (show s.a.ix + 1 ≤ g.B.length by omega), held_le g _ (by omega),
          List.take_add_one, hm]
        rfl
      · rw [hstep, stepPD, if_neg hix, if_pos h1, if_pos hm]
    · rw [if_neg hm]
      have hz : (0 = 0 ∧ 0 < s.a.ix) := ⟨rfl, zpos⟩
      try simp only [true_and, if_pos zpos]
      refine unfold_miss ?_ _ h.st rfl hf.1 hf.2 rfl ?_
      · rw [hstep, stepPD, if_neg hix, if_pos h1, if_neg hm]
      · simp [hf.1, hf.2]
  rw [if_neg h1]
  by_cases h2 : s.a.ix = g.B.length
  · rw [if_pos h2]
    have hf := hfl (by omega)
    have hne : ¬(s.a.ix + 1 = 0 ∧ 0 < s.a.ix) := by omega
    by_cases hcr : c = CR
    · rw [if_pos hcr]
      simp only [if_neg hne]
      refine adv _ h.st rfl ⟨hinv.1, ?_⟩ ?_ ?_
      · show match s.a.st with | _ => _
        rw [h.st]
        exact ⟨by show s.a.ix + 1 ≤ g.B.length + 1; omega, fun x => by
          have x : s.a.ix + 1 ≤ g.B.length := x
          omega, fun _ => by show true = !s.a.last; rw [hf.2]; rfl⟩
      · rw [held_succ g _ (show s.a.ix + 1 = g.B.length + 1 by omega), held_le g _ (by omega), h2,
          List.take_length, hcr]
        rfl
      · rw [hstep, stepPD, if_neg hix, if_neg h1, if_pos h2, if_pos hcr]
    rw [if_neg hcr]
    by_cases hy : c = HYPHEN
    · rw [if_pos hy]
      simp only [if_neg hne]
      refine adv _ h.st rfl ⟨hinv.1, ?_⟩ ?_ ?_
      · show match s.a.st with | _ => _
        rw [h.st]
        exact ⟨by show s.a.ix + 1 ≤ g.B.length + 1; omega, fun x => by
          have x : s.a.ix + 1 ≤ g.B.length := x
          omega, fun _ => by show s.a.part = !true; rw [hf.1]; rfl⟩
      · rw [held_succ g _ (show s.a.ix + 1 = g.B.length + 1 by omega), held_le g _ (by omega), h2,
          List.take_length, hy]
        simp [hf.1]
      · rw [hstep, stepPD, if_neg hix, if_neg h1, if_pos h2, if_neg hcr, if_pos hy]
    rw [if_neg hy]
    by_cases hw : isWS c = true
    · rw [if_pos hw]
      have hz : (0 = 0 ∧ 0 < s.a.ix) := ⟨rfl, zpos⟩
      try simp only [true_and, if_pos zpos]
      have hpe : partData g e d s.pd ((s.i : Int) - (g.B.length : Nat)) = pend g e d s := by
        rw [pend_data h, h.pd, h2]
      rw [hpe]
      have u : Unmarked St.boundaryPadding := ⟨by decide, by decide, by decide⟩
      have hpos := pos_left h s.i { s.a with st := .boundaryPadding, part := true, ix := 0 } u
        ⟨hinv.1, Nat.zero_le _, hf.2⟩ (by omega)
      refine ⟨hpos, ?_, ?_⟩
      · have : rank { s.a with st := .boundaryPadding, part := true, ix := 0 } = 0 := rfl
        simp only [mu, hr, this]; omega
      · have hps : pend g e d { s with i := s.i, a := { s.a with st := .boundaryPadding, part := true, ix := 0 }, pd := none } = [] := by
          simp [pend, pf, pv, partData, h.hf, h.hv]
        have s1 : step g s.a c = ret [] { s.a with st := .boundaryPadding, part := true, ix := 0 } := by
          rw [hstep, stepPD, if_neg hix, if_neg h1, if_pos h2, if_neg hcr, if_neg hy, if_pos hw]
        have s2 : step g { s.a with st := .boundaryPadding, part := true, ix := 0 } c
            = ret [] { s.a with st := .boundaryPadding, part := true, ix := 0 } := by
          simp [step, stepPad, hw]
        rw [hps, List.append_nil, dc, steps_to0 _ s1, steps_to0 _ s2]
    · rw [if_neg hw]
      have hz : (0 = 0 ∧ 0 < s.a.ix) := ⟨rfl, zpos⟩
      try simp only [true_and, if_pos zpos]
      refine unfold_miss ?_ _ h.st rfl hf.1 hf.2 rfl ?_
      · rw [hstep, stepPD, if_neg hix, if_neg h1, if_pos h2, if_neg hcr, if_neg hy, if_neg hw]
      · simp [hf.1, hf.2]
  rw [if_neg h2]
  have h4 : s.a.ix = g.B.length + 1 := by omega
  have hx := hxor h4
  rw [if_pos h4]
  have hne : ¬(s.a.ix = 0 ∧ 0 < s.a.ix) := by omega
  have hz : (0 = 0 ∧ 0 < s.a.ix) := ⟨rfl, zpos⟩
  have hpe : partData g e d s.pd ((s.i : Int) - s.a.ix) = pend g e d s := by rw [pend_data h, h.pd]
  have leave : ∀ (es : List Ev) (a' : A), Unmarked a'.st → Inv g a' → rank a' ≤ 1 →
      step g s.a c = ret es a' →
      Good g e d s (some (pend g e d s ++ es, { s with i := s.i + 1, a := a', pd := none })) := by
    intro es a' hu hinv' hrk hs
    refine ⟨pos_left h _ a' hu hinv' (by omega), by simp only [mu, hr]; omega, ?_⟩
    have hps : pend g e d { s with i := s.i + 1, a := a', pd := none } = [] := by
      simp [pend, pf, pv, partData, h.hf, h.hv]
    rw [hps, List.append_nil, dc, steps_to _ hs, emit_emit]
  cases hpt : s.a.part
  · rw [if_neg (by simp)]
    have hlt : s.a.last = true := by rw [hpt] at hx; simpa using hx.symm
    rw [if_pos hlt]
    by_cases hy : c = HYPHEN
    · rw [if_pos hy]
      simp only [if_neg hne]
      rw [hpe]
      refine leave [.partEnd, .end_] { s.a with st := .end_, part := false }
        ⟨by show St.end_ ≠ _; decide, by show St.end_ ≠ _; decide, by show St.end_ ≠ _; decide⟩
        ⟨hinv.1, trivial⟩ (by show 0 ≤ 1; omega) ?_
      simp [step, h.st, stepPD, hix, h1, h2, hpt, hy]
    · rw [if_neg hy]
      try simp only [true_and, if_pos zpos]
      refine unfold_miss ?_ { s.a with ix := 0, part := false, last := false } h.st rfl rfl rfl rfl rfl
      rw [hstep, stepPD, if_neg hix, if_neg h1, if_neg h2, if_neg (by simp [hpt]), if_neg hy]
  · rw [if_pos rfl]
    have hlf : s.a.last = false := by rw [hpt] at hx; simpa using hx.symm
    by_cases hc2 : c = LF
    · rw [if_pos hc2, hpe]
      refine leave [.partEnd, .partBegin] { s.a.newPart with part := false }
        ⟨by show St.headerFieldStart ≠ _; decide, by show St.headerFieldStart ≠ _; decide,
          by show St.headerFieldStart ≠ _; decide⟩ ⟨Nat.zero_le _, trivial⟩ (by show 1 ≤ 1; omega) ?_
      rw [hstep, stepPD, if_neg hix, if_neg h1, if_neg h2, if_pos hpt, if_pos hc2]
    · rw [if_neg hc2]
      try simp only [true_and, if_pos zpos]
      refine unfold_miss ?_ { s.a with ix := 0, part := false } h.st rfl rfl hlf rfl (by rw [← hlf])
      rw [hstep, stepPD, if_neg hix, if_neg h1, if_neg h2, if_pos hpt, if_neg hc2]

theorem it_bulk {g e d s c m} (hg : NoCR g) (he : Inv g e) (hp : Pos g e d s) (h : InData g e d s m)
    (hc : d[s.i]? = some c) (hix : s.a.ix = 0) (hst : s.a.st = .partData) :
    Good g e d s (iter g e d s c) := by
  have hi := lt_of_get hc
  have hbl := B_len g
  have hinv := hp.inv
  have hi2 := hinv.2; rw [h.st] at hi2
  obtain ⟨hle, hfl, hxor⟩ := hi2
  have hf := hfl (by omega)
  have ha : PD0 s.a := ⟨h.st, hix, hf.1, hf.2⟩
  have hr : rank s.a = 0 := by simp [rank, h.st, hix]
  have hmi : m ≤ (s.i : Int) := by have := h.h1; omega
  have hpend : pend g e d s = partData g e d (some m) (s.i : Int) := by
    rw [pend_data h, hix]; simp
  have hscan := pd_scan g hg s.a ha (d.drop s.i)
  -- the pending bytes after skipping `j` more bytes of data
  have ext : ∀ j, s.i + j ≤ d.length →
      partData g e d (some m) ((s.i + j : Nat) : Int)
        = pend g e d s ++ ((d.drop s.i).take j).map .data := by
    intro j _
    rw [hpend, ← vs_data g e d s.i j]
    exact pd_ext g e d he m _ _ h.h0 hmi h.h2 (by omega) (by omega) (by omega)
  have ia : ∀ k, k ≤ g.B.length → Inv g { s.a with st := .partData, ix := k } := fun k hk =>
    ⟨hinv.1, by show k ≤ g.B.length + 1; omega, fun _ => hf, fun x => by
      have x : k = g.B.length + 1 := x
      omega⟩
  -- no delimiter: everything but a possible partial one is data
  have tail : searchRe g.B lookData (d.drop s.i) = none →
      Good g e d s (some ([], { s with i := d.length, a := { s.a with st := .partData, ix := tailIndex g d s.i } })) := by
    intro hsr
    have hs := hscan.2 hsr
    have ht := tail_index g hg d s.i hp.le
    have htl := tailLen_le g (d.drop s.i)
    have hlen : (d.drop s.i).length = d.length - s.i := by simp
    rw [ht]
    have htb : tailLen g (d.drop s.i) ≤ d.length - s.i := by omega
    have ee : ((d.length : Nat) : Int) - (tailLen g (d.drop s.i) : Int)
        = ((s.i + (d.length - s.i - tailLen g (d.drop s.i)) : Nat) : Int) := by omega
    have hheld : held g { s.a with st := .partData, ix := tailLen g (d.drop s.i) }
        = vs g e d ((d.length : Int) - (tailLen g (d.drop s.i) : Int)) d.length := by
      rw [ee]
      have e2 : ((d.length : Nat) : Int)
          = ((s.i + (d.length - s.i - tailLen g (d.drop s.i)) + tailLen g (d.drop s.i) : Nat) : Int) := by
        omega
      conv => rhs; arg 5; rw [e2]
      rw [vs_data, held_le g _ (by show tailLen g (d.drop s.i) ≤ g.B.length; omega)]
      have hsuf := tail_spec g (d.drop s.i)
      rw [hlen, List.drop_drop] at hsuf
      have hl3 : (d.drop (s.i + (d.length - s.i - tailLen g (d.drop s.i)))).length
          = tailLen g (d.drop s.i) := by simp; omega
      have := List.prefix_iff_eq_take.1 hsuf
      rw [hl3] at this
      rw [← this, List.take_of_length_le (by omega)]
    refine ⟨pos_data h _ _ rfl (ia _ (by omega)) (Nat.le_refl _)
      (by show m ≤ (d.length : Int) - (tailLen g (d.drop s.i) : Int); omega)
      (by right; show 0 ≤ (d.length : Int) - (tailLen g (d.drop s.i) : Int); omega) hheld, ?_, ?_⟩
    · have : rank { s.a with st := .partData, ix := tailLen g (d.drop s.i) } ≤ 1 := by
        show (if tailLen g (d.drop s.i) = 0 then 0 else 1) ≤ 1
        split <;> omega
      refine Nat.lt_of_le_of_lt (Nat.add_le_add_left this _) ?_
      rw [mu, hr]; dsimp only; omega
    · have hps : pend g e d { s with i := d.length, a := { s.a with st := .partData, ix := tailLen g (d.drop s.i) } }
          = pend g e d s ++ ((d.drop s.i).take (d.length - s.i - tailLen g (d.drop s.i))).map .data := by
        have h' : pend g e d { s with i := d.length, a := { s.a with st := .partData, ix := tailLen g (d.drop s.i) } }
            = partData g e d (some m) ((d.length : Int) - (tailLen g (d.drop s.i) : Int)) := by
          simp [pend, pf, pv, h.hf, h.hv, h.pd]
        rw [h', ee]
        exact ext _ (by omega)
      rw [hps, List.nil_append, hs, List.drop_length, steps_nil, emit_ret, emit_ret, hlen, List.append_nil, ← h.st]
  simp only [iter, hst, if_pos hix]
  unfold findFrom
  cases hfs : findSub g.B (d.drop s.i) with
  | none =>
    simp only [Option.map_none]
    exact tail (findSub_none g.B lookData _ hfs)
  | some j =>
    simp only [Option.map_some]
    have hpre := (findSub_some g.B _ j hfs).1
    have hsf := search_from g.B lookData _ j hfs (by omega)
    rw [List.drop_drop] at hpre hsf
    obtain ⟨r, hrr⟩ := hpre
    have hjl := congrArg List.length hrr
    simp at hjl
    have hdr : d.drop (j + s.i + g.B.length) = r := by
      rw [show j + s.i + g.B.length = (s.i + j) + g.B.length by omega, ← List.drop_drop, ← hrr,
        List.drop_left]
    have at0 : ∀ (x : Nat), searchRe g.B lookData r = some x ∨ True := fun _ => Or.inr trivial
    have hit : lookData r = true → searchRe g.B lookData (d.drop s.i) = some j := by
      intro hl
      have h00 : searchRe g.B lookData (d.drop (s.i + j)) = some 0 := by
        rw [← hrr]
        conv => lhs; rw [B_cons g]
        rw [List.cons_append, searchRe]
        rw [← List.cons_append, ← B_cons g]
        simp [hl]
      rw [hsf, h00]
      simp
    by_cases hcl : startsAt d (j + s.i + g.B.length) [CR, LF] = true
    · rw [if_pos hcl]
      have hs := starts hcl (by omega)
      simp only [List.length_cons, List.length_nil, Nat.zero_add, Nat.reduceAdd] at hs
      have hr2 : r = CR :: LF :: d.drop (j + s.i + g.B.length + 2) := by
        have := hs.1; rwa [hdr] at this
      have hsr := hit (by rw [hr2]; simp [lookData, List.isPrefixOf])
      have h1 := (hscan.1 j hsr).2
      rw [List.drop_drop, show s.i + (j + g.B.length) = j + s.i + g.B.length by omega, hdr] at h1
      have hpe : partData g e d s.pd ((j + s.i : Nat) : Int)
          = pend g e d s ++ ((d.drop s.i).take j).map .data := by
        rw [h.pd, Nat.add_comm j s.i]; exact ext j (by omega)
      rw [hpe]
      have u : Unmarked St.headerFieldStart := ⟨by decide, by decide, by decide⟩
      refine ⟨pos_left h _ s.a.newPart u ⟨Nat.zero_le _, trivial⟩ hs.2, ?_, ?_⟩
      · have : rank s.a.newPart = 1 := rfl
        simp only [mu, hr, this]; omega
      · have hps : pend g e d { s with i := j + s.i + g.B.length + 2, a := s.a.newPart, pd := none } = [] := by
          simp [pend, pf, pv, partData, h.hf, h.hv]
        have s1 : step g { s.a with ix := g.B.length } CR
            = ret [] { s.a with part := true, ix := g.B.length + 1 } := by
          have n0 : g.B.length ≠ 0 := by omega
          simp [step, h.st, stepPD, n0]
        have s2 : step g { s.a with part := true, ix := g.B.length + 1 } LF
            = ret [.partEnd, .partBegin] s.a.newPart := by
          have n1 : ¬g.B.length + 1 < g.B.length := by omega
          have : ({ s.a.newPart with part := false } : A) = s.a.newPart := by
            simp [A.newPart, ← hf.1]
          simp [step, h.st, stepPD, n1, A.newPart, hf.1]
        rw [hps, List.append_nil, h1, hr2, steps_to0 _ s1, steps_to _ s2, emit_emit, emit_emit,
          List.append_assoc]
    rw [if_neg hcl]
    have hcl' : [CR, LF].isPrefixOf r = false := by
      have : ¬startsAt d (j + s.i + g.B.length) [CR, LF] = true := hcl
      rw [startsAt, hdr] at this
      exact Bool.eq_false_iff.2 this
    have hfound : pdFound g.B d (j + s.i) = (searchRe g.B lookData (d.drop s.i)).map (· + s.i) := by
      unfold pdFound
      simp only []
      split
      · rename_i hq
        have hl : lookData r = true := by
          unfold lookData
          rcases hq with q | q | q | q | ⟨q, q'⟩
          · have : r = [] := by rw [← hdr]; exact List.drop_eq_nil_of_le (by omega)
            simp [this]
          · have : [HYPHEN, HYPHEN].isPrefixOf r = true := by rw [← hdr]; exact q
            simp [this]
          · have q : [SPACE].isPrefixOf r = true := by rw [← hdr]; exact q
            obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.1 q
            have : r.head?.any isWS = true := by rw [← ht]; rfl
            simp [this]
          · have q : [TAB].isPrefixOf r = true := by rw [← hdr]; exact q
            obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.1 q
            have : r.head?.any isWS = true := by rw [← ht]; rfl
            simp [this]
          · have hr1 : r.length = 1 := by rw [← hdr]; simp; omega
            have h0r : r[0]? = d[j + s.i + g.B.length]? := by rw [← hdr]; simp
            match r, hr1 with
            | [x], _ =>
              rcases q' with q' | q'
              · have : x = CR := by rw [q'] at h0r; simpa using h0r
                simp [this]
              · have : x = HYPHEN := by rw [q'] at h0r; simpa using h0r
                simp [this]
        rw [hit hl]
        simp
      · by_cases hl : lookData r = true
        · exfalso
          rename_i hq
          apply hq
          unfold lookData at hl
          rw [hcl', Bool.false_or] at hl
          simp only [Bool.or_eq_true, beq_iff_eq] at hl
          rcases hl with (((h' | h') | h') | h') | h'
          · exact Or.inr (Or.inl (by rw [startsAt, hdr]; exact h'))
          · cases hr0 : r with
            | nil => rw [hr0] at h'; simp at h'
            | cons x t =>
              rw [hr0] at h'
              have hw : x = SPACE ∨ x = TAB := by simpa [isWS] using h'
              rcases hw with hw | hw
              · refine Or.inr (Or.inr (Or.inl ?_))
                rw [startsAt, hdr, hr0, hw]; simp [List.isPrefixOf]
              · refine Or.inr (Or.inr (Or.inr (Or.inl ?_)))
                rw [startsAt, hdr, hr0, hw]; simp [List.isPrefixOf]
          · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨?_, Or.inl ?_⟩)))
            · rw [h'] at hdr; have := congrArg List.length hdr; simp at this; omega
            · rw [h'] at hdr; have := congrArg (fun l => l[0]?) hdr; simpa using this
          · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨?_, Or.inr ?_⟩)))
            · rw [h'] at hdr; have := congrArg List.length hdr; simp at this; omega
            · rw [h'] at hdr; have := congrArg (fun l => l[0]?) hdr; simpa using this
          · refine Or.inl ?_
            rw [h'] at hdr; have := congrArg List.length hdr; simp at this; omega
        · unfold searchFrom
          have hl : lookData r = false := by simpa using hl
          have hk : searchRe g.B lookData (d.drop (s.i + j))
              = (searchRe g.B lookData r).map (· + g.B.length) := by
            have := search_drop g.B lookData (d.drop (s.i + j)) g.B.length
              (by rw [← hrr]; simp) (fun k hk => by
                rcases Nat.eq_zero_or_pos k with h0 | h0
                · subst h0
                  rw [List.drop_zero, ← hrr, List.drop_left]
                  simp [hl]
                · have : Dead (d.drop (s.i + j)) k := by
                    refine Or.inl ?_
                    rw [← hrr, List.getElem?_append_left hk]
                    exact B_noCR hg h0
                  intro x
                  rw [(dead_no g _ k (by rw [← hrr]; simp; omega) this).2] at x
                  exact Bool.noConfusion x.1)
            rw [this, ← hrr, List.drop_left]
          rw [hsf, hk, hdr]
          cases searchRe g.B lookData r <;> simp; omega
    rw [hfound]
    cases hsr : searchRe g.B lookData (d.drop s.i) with
    | none =>
      simp only [Option.map_none]
      exact tail hsr
    | some k =>
      simp only [Option.map_some]
      have h1 := hscan.1 k hsr
      have hkl : s.i + k + g.B.length ≤ d.length := by have := h1.1; simp at this; omega
      have hB := searchRe_some g.B lookData _ k hsr
      rw [List.drop_drop] at hB
      have hget : ∀ n, n < g.B.length → d[s.i + k + n]? = g.B[n]? := by
        intro n hn
        rw [prefix_get (B := d.drop (s.i + k)) hB hn |>.symm] <;> try rfl
        simp
      have hlast : d[k + s.i + g.B.length - 1]? = some (g.B[g.B.length - 1]'(by omega)) := by
        rw [show k + s.i + g.B.length - 1 = s.i + k + (g.B.length - 1) by omega, hget _ (by omega),
          List.getElem?_eq_getElem]
      rw [hlast]
      simp only []
      have n1 : g.B.length - 1 < g.B.length := by omega
      have n2 : g.B[g.B.length - 1]? = some (g.B[g.B.length - 1]'n1) := List.getElem?_eq_getElem n1
      have n3 : g.B.length - 1 + 1 = g.B.length := by omega
      have n4 : ¬(g.B.length = 0 ∧ 0 < 0) := by omega
      simp only [iterData, if_pos n1, if_pos n2, n3, if_neg n4]
      have n5 : k + s.i + g.B.length - 1 + 1 = s.i + k + g.B.length := by omega
      rw [n5]
      have ee : ((s.i + k + g.B.length : Nat) : Int) - (g.B.length : Int) = ((s.i + k : Nat) : Int) := by
        omega
      have hheld : held g { s.a with st := .partData, ix := g.B.length }
          = vs g e d (((s.i + k + g.B.length : Nat) : Int) - (g.B.length : Int))
              ((s.i + k + g.B.length : Nat) : Int) := by
        rw [ee, vs_data, held_le g _ (Nat.le_refl _)]
        show g.B.take g.B.length = _
        rw [List.take_length]
        exact List.prefix_iff_eq_take.1 hB
      have hpos := pos_data h (s.i + k + g.B.length) { s.a with st := .partData, ix := g.B.length } rfl
        (ia _ (Nat.le_refl _)) hkl
        (by show m ≤ ((s.i + k + g.B.length : Nat) : Int) - (g.B.length : Int); omega)
        (by right; show 0 ≤ ((s.i + k + g.B.length : Nat) : Int) - (g.B.length : Int); omega) hheld
      have e_st : ({ s.a with ix := g.B.length } : A) = { s.a with st := .partData, ix := g.B.length } := by
        rw [← h.st]
      rw [e_st]
      refine ⟨hpos, ?_, ?_⟩
      · have : rank { s.a with st := .partData, ix := g.B.length } ≤ 1 := by
          show (if g.B.length = 0 then 0 else 1) ≤ 1
          split <;> omega
        refine Nat.lt_of_le_of_lt (Nat.add_le_add_left this _) ?_
        rw [mu, hr]; dsimp only; omega
      · have hps : pend g e d { s with i := s.i + k + g.B.length, a := { s.a with st := .partData, ix := g.B.length } }
            = pend g e d s ++ ((d.drop s.i).take k).map .data := by
          have h' : pend g e d { s with i := s.i + k + g.B.length, a := { s.a with st := .partData, ix := g.B.length } }
              = partData g e d (some m) (((s.i + k + g.B.length : Nat) : Int) - (g.B.length : Int)) := by
            simp [pend, pf, pv, h.hf, h.hv, h.pd]
          rw [h', ee]
          exact ext _ (by omega)
        rw [hps, List.nil_append, h1.2, emit_emit, List.drop_drop,
          show s.i + (k + g.B.length) = s.i + k + g.B.length by omega, ← h.st]

/-! ## The loop -/

theorem iter_good {g e d s c} (hg : NoCR g) (he : Inv g e) (hp : Pos g e d s)
    (hc : d[s.i]? = some c) : Good g e d s (iter g e d s c) := by
  cases hst : s.a.st with
  | start => exact it_start hp hc hst
  | startBoundary => exact it_sb hp hc hst
  | headerFieldStart => exact it_hfs hp hc hst
  | headerField => exact it_hf hp hc hst
  | headerValueStart => exact it_hvs hp hc hst
  | headerValue => exact it_hv hp hc hst
  | headerValueAlmostDone => exact it_hvad hp hc hst
  | headersAlmostDone => exact it_had hp hc hst
  | partDataStart => exact it_pds hp hc hst
  | partData =>
    obtain ⟨m, h⟩ := inData hp hst
    by_cases hix : s.a.ix = 0
    · exact it_bulk hg he hp h hc hix hst
    · have : iter g e d s c = iterData g e d s s.i s.a.ix s.a.ix c := by
        simp only [iter, hst, if_neg hix]
      rw [this]; exact it_data he hp h hc hix
  | endBoundary => exact it_eb hp hc hst
  | end_ => exact it_end hp hc hst
  | boundaryPadding => exact it_pad hp hc hst
  | preamble => exact it_pre hg hp hc hst

/-- The loop, from any consistent position, is the byte machine; it also never
runs out of fuel. -/
theorem loop_steps {g e d} (hg : NoCR g) (he : Inv g e) :
    ∀ (fuel : Nat) (s : S), Pos g e d s → mu d s ≤ fuel →
      match loop g e d fuel s with
      | none => steps g s.a (d.drop s.i) = none
      | some (es, s') => Pos g e d s' ∧ s'.i = d.length
          ∧ emit (pend g e d s) (steps g s.a (d.drop s.i)) = ret (es ++ pend g e d s') s'.a := by
  intro fuel
  induction fuel with
  | zero =>
    intro s hp hmu
    have hi : d.length ≤ s.i := by unfold mu at hmu; omega
    have h0 : s.i = d.length := by have := hp.le; omega
    have hn : d[s.i]? = none := List.getElem?_eq_none_iff.2 hi
    rw [loop]
    simp only [hn]
    refine ⟨hp, h0, ?_⟩
    rw [List.drop_eq_nil_of_le hi, steps_nil, emit_ret, List.append_nil, List.nil_append]
  | succ fuel ih =>
    intro s hp hmu
    rw [loop]
    cases hc : d[s.i]? with
    | none =>
      simp only []
      have hi : d.length ≤ s.i := List.getElem?_eq_none_iff.1 hc
      have h0 : s.i = d.length := by have := hp.le; omega
      refine ⟨hp, h0, ?_⟩
      rw [List.drop_eq_nil_of_le hi, steps_nil, emit_ret, List.append_nil, List.nil_append]
    | some c =>
      simp only []
      have hgood := iter_good hg he hp hc
      cases hit : iter g e d s c with
      | none =>
        rw [hit] at hgood
        exact hgood
      | some r =>
        obtain ⟨es, s'⟩ := r
        rw [hit] at hgood
        obtain ⟨hp', hmu', heq⟩ := hgood
        have hrec := ih s' hp' (by omega)
        simp only []
        cases hl : loop g e d fuel s' with
        | none =>
          rw [hl] at hrec
          simp only [Option.map_none]
          have h1 : emit (pend g e d s) (steps g s.a (d.drop s.i)) = none := by
            rw [heq, show steps g s'.a (d.drop s'.i) = none from hrec]; rfl
          cases hh : steps g s.a (d.drop s.i) with
          | none => rfl
          | some q => rw [hh] at h1; simp [emit] at h1
        | some q =>
          obtain ⟨es2, s2⟩ := q
          rw [hl] at hrec
          obtain ⟨hp2, hi2, heq2⟩ := hrec
          simp only [Option.map_some]
          refine ⟨hp2, hi2, ?_⟩
          rw [heq, ← emit_emit, heq2, emit_ret, List.append_assoc]

/-! ## One `write`, and many -/

/-- A parser between writes: its attributes are consistent and its marks are the
ones those attributes determine. -/
def objOf (a : A) : Obj := { a := a, marks := marksOf a }

theorem write_steps (g : Cfg) (hg : NoCR g) (a : A) (ha : Inv g a) (d : Bytes) :
    match steps g a d with
    | none => write g (objOf a) d = none
    | some (es, a') => Inv g a' ∧ write g (objOf a) d = some (es, objOf a') := by
  have hH : a.st = .partData → (H g a).length = a.ix := H_len g a ha
  have h0 : Pos g a d { i := 0, a := a, hf := (marksOf a).1, hv := (marksOf a).2.1, pd := (marksOf a).2.2 } := by
    refine ⟨ha, Nat.zero_le _, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · show (if a.st = .headerField then some 0 else none : Option Nat).isSome = true ↔ a.st = .headerField
      split <;> simp [*]
    · show (if a.st = .headerValue then some 0 else none : Option Nat).isSome = true ↔ a.st = .headerValue
      split <;> simp [*]
    · show (if a.st = .partData then some (-(a.ix : Int)) else none).isSome = true ↔ a.st = .partData
      split <;> simp [*]
    · intro m hm
      have hm : (if a.st = .headerField then some 0 else none : Option Nat) = some m := hm
      split at hm <;> cases hm
      exact ⟨Nat.le_refl _, fun _ => rfl⟩
    · intro m hm
      have hm : (if a.st = .headerValue then some 0 else none : Option Nat) = some m := hm
      split at hm <;> cases hm
      exact Nat.le_refl _
    · intro m hm
      have hm : (if a.st = .partData then some (-(a.ix : Int)) else none) = some m := hm
      split at hm <;> cases hm
      rename_i hst
      have := hH hst
      show -((H g a).length : Int) ≤ -(a.ix : Int) ∧ -(a.ix : Int) ≤ ((0 : Nat) : Int) - a.ix
        ∧ (((0 : Nat) : Int) - a.ix = -((H g a).length : Int) ∨ 0 ≤ ((0 : Nat) : Int) - a.ix)
        ∧ (-(a.ix : Int) < 0 → -(a.ix : Int) = -((H g a).length : Int))
      omega
    · intro hst
      have hl := hH hst
      show held g a = vs g a d (((0 : Nat) : Int) - a.ix) ((0 : Nat) : Int)
      unfold vs V
      have e1 : (((0 : Nat) : Int) - a.ix + (H g a).length).toNat = 0 := by omega
      have e2 : (((0 : Nat) : Int) + (H g a).length).toNat = (H g a).length := by omega
      rw [e1, e2]
      unfold slice
      rw [List.drop_zero, List.take_left]
      have hst' : a.st = .partData := hst
      simp [H, hst']
  have hpend : pend g a d { i := 0, a := a, hf := (marksOf a).1, hv := (marksOf a).2.1, pd := (marksOf a).2.2 } = [] := by
    have e1 : pf d { i := 0, a := a, hf := (marksOf a).1, hv := (marksOf a).2.1, pd := (marksOf a).2.2 } = [] := by
      unfold pf marksOf; simp only []; split
      · rename_i m hm; split at hm <;> cases hm; simp [slice_self]
      · rfl
    have e2 : pv d { i := 0, a := a, hf := (marksOf a).1, hv := (marksOf a).2.1, pd := (marksOf a).2.2 } = [] := by
      unfold pv marksOf; simp only []; split
      · rename_i m hm; split at hm <;> cases hm; simp [slice_self]
      · rfl
    unfold pend
    rw [e1, e2]
    simp only [List.nil_append]
    unfold partData marksOf
    by_cases hst : a.st = .partData
    · simp [hst, lookBehind]
    · simp [hst]
  have hfuel : mu d { i := 0, a := a, hf := (marksOf a).1, hv := (marksOf a).2.1, pd := (marksOf a).2.2 }
      ≤ 4 * d.length + 4 := by
    have := rank_le a
    show 3 * (d.length - 0) + rank a ≤ 4 * d.length + 4
    omega
  have hloop := loop_steps hg ha _ _ h0 hfuel
  rw [hpend, emit_nil] at hloop
  simp only [List.drop_zero] at hloop
  unfold write objOf
  simp only []
  cases hl : loop g a d (4 * d.length + 4)
      { i := 0, a := a, hf := (marksOf a).1, hv := (marksOf a).2.1, pd := (marksOf a).2.2 } with
  | none =>
    rw [hl] at hloop
    simp only at hloop
    rw [hloop]
  | some r =>
    obtain ⟨es, s'⟩ := r
    rw [hl] at hloop
    obtain ⟨hp', hi', heq⟩ := hloop
    rw [heq]
    simp only [ret]
    have hfl : flush g a d s' = (pend g a d s', marksOf s'.a) := by
      have m1 : (s'.hf.map fun _ => 0) = (marksOf s'.a).1 := by
        show _ = (if s'.a.st = .headerField then some 0 else none)
        cases h : s'.hf with
        | none => rw [if_neg (fun x => by have := hp'.hfs.2 x; rw [h] at this; cases this)]; rfl
        | some m => rw [if_pos (hp'.hfs.1 (by rw [h]; rfl))]; rfl
      have m2 : (s'.hv.map fun _ => 0) = (marksOf s'.a).2.1 := by
        show _ = (if s'.a.st = .headerValue then some 0 else none)
        cases h : s'.hv with
        | none => rw [if_neg (fun x => by have := hp'.hvs.2 x; rw [h] at this; cases this)]; rfl
        | some m => rw [if_pos (hp'.hvs.1 (by rw [h]; rfl))]; rfl
      have m3 : (s'.pd.map fun _ => (d.length : Int) - s'.a.ix - d.length) = (marksOf s'.a).2.2 := by
        show _ = (if s'.a.st = .partData then some (-(s'.a.ix : Int)) else none)
        cases h : s'.pd with
        | none => rw [if_neg (fun x => by have := hp'.pds.2 x; rw [h] at this; cases this)]; rfl
        | some m =>
          rw [if_pos (hp'.pds.1 (by rw [h]; rfl))]
          simp only [Option.map_some, Option.some.injEq]
          omega
      unfold flush pend pf pv
      simp only [hi']
      rw [m1, m2, m3]
      try rfl
    rw [hfl]
    exact ⟨hp'.inv, rfl⟩

end UserModels.MP
