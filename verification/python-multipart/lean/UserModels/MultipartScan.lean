import UserModels.Multipart

/-! What the byte machine does on the stretches `_internal_write` skips over. -/

namespace UserModels.MP

open UserModels

theorem emit_nil (r : Out) : emit [] r = r := by cases r <;> simp [emit]
theorem emit_emit (a b : List Ev) (r : Out) : emit a (emit b r) = emit (a ++ b) r := by
  cases r <;> simp [emit]
theorem emit_ret (a b : List Ev) (x : A) : emit a (ret b x) = ret (a ++ b) x := rfl
theorem emit_none (a : List Ev) : emit a none = none := rfl

theorem steps_nil (g : Cfg) (a : A) : steps g a [] = ret [] a := rfl

theorem steps_to {g : Cfg} {a a' : A} {c : UInt8} {es : List Ev} (s : Bytes)
    (h : step g a c = ret es a') : steps g a (c :: s) = emit es (steps g a' s) := by
  simp [steps, h, ret]

theorem steps_to0 {g : Cfg} {a a' : A} {c : UInt8} (s : Bytes)
    (h : step g a c = ret [] a') : steps g a (c :: s) = steps g a' s := by
  rw [steps_to s h, emit_nil]

theorem steps_err {g : Cfg} {a : A} {c : UInt8} (s : Bytes) (h : step g a c = none) :
    steps g a (c :: s) = none := by simp [steps, h]

/-- A step that emits `es` and re-reads the byte in state `a'`. -/
theorem steps_re {g : Cfg} {a a' : A} {c : UInt8} {es : List Ev} (s : Bytes)
    (h : step g a c = emit es (step g a' c)) : steps g a (c :: s) = emit es (steps g a' (c :: s)) := by
  simp only [steps, h]
  cases hs : step g a' c with
  | none => simp [emit]
  | some p =>
    obtain ⟨es', a''⟩ := p
    simp [emit]
    cases steps g a'' s <;> simp

theorem steps_same {g : Cfg} {a a' : A} {c : UInt8} (s : Bytes) (h : step g a c = step g a' c) :
    steps g a (c :: s) = steps g a' (c :: s) := by
  simp only [steps, h]

/-! ## Facts about the delimiter `B = CR LF "--" boundary` -/

theorem B_len (g : Cfg) : g.B.length = g.b.length + 4 := by simp [Cfg.B]
theorem B_cons (g : Cfg) : g.B = CR :: g.B.drop 1 := by simp [Cfg.B]
theorem B_0 (g : Cfg) : g.B[0]? = some CR := by simp [Cfg.B]
theorem B_1 (g : Cfg) : g.B[1]? = some LF := by simp [Cfg.B]

/-- `__init__` rejects boundaries containing CR, so only the first byte of `B` is CR. -/
def NoCR (g : Cfg) : Prop := CR ∉ g.b

theorem B_noCR {g : Cfg} (hg : NoCR g) {k : Nat} (hk : 1 ≤ k) : g.B[k]? ≠ some CR := by
  intro h
  match k, hk with
  | 1, _ => simp [Cfg.B] at h; exact absurd h (by decide)
  | 2, _ => simp [Cfg.B] at h; exact absurd h (by decide)
  | 3, _ => simp [Cfg.B] at h; exact absurd h (by decide)
  | n + 4, _ =>
    simp [Cfg.B] at h
    exact hg (List.mem_of_getElem? h)

/-! ## Matching a prefix of the delimiter -/

theorem pre_match (g : Cfg) (a : A) (ha : a.st = .preamble) (t r : Bytes) :
    ∀ k, a.ix = k → k + t.length ≤ g.B.length → t <+: g.B.drop k →
      steps g a (t ++ r) = steps g { a with ix := k + t.length } r := by
  induction t generalizing a with
  | nil => intro k hk _ _; subst hk; simp
  | cons c t ih =>
    intro k hk hl hp
    have hkl : a.ix < g.B.length := by simp at hl; omega
    have hc : g.B[a.ix]? = some c := by
      obtain ⟨z, hz⟩ := hp
      have : (g.B.drop k)[0]? = some c := by rw [← hz]; rfl
      simpa [hk] using this
    have hs : step g a c = ret [] { a with ix := a.ix + 1 } := by
      simp only [step, ha, stepPre, if_pos hkl, if_pos hc]
    rw [List.cons_append, steps_to0 _ hs]
    have hp' : t <+: g.B.drop (k + 1) := by
      obtain ⟨z, hz⟩ := hp
      refine ⟨z, ?_⟩
      have := congrArg (List.drop 1) hz
      simpa [List.drop_drop] using this
    rw [ih { a with ix := a.ix + 1 } ha (k + 1) (by simp [hk]) (by simp at hl; omega) hp']
    simp [show k + 1 + t.length = k + (t.length + 1) by omega]

theorem pd_match (g : Cfg) (a : A) (ha : a.st = .partData) (t r : Bytes) :
    ∀ k, a.ix = k → 1 ≤ k → k + t.length ≤ g.B.length → t <+: g.B.drop k →
      steps g a (t ++ r) = steps g { a with ix := k + t.length } r := by
  induction t generalizing a with
  | nil => intro k hk _ _ _; subst hk; simp
  | cons c t ih =>
    intro k hk h1 hl hp
    have hkl : a.ix < g.B.length := by simp at hl; omega
    have hc : g.B[a.ix]? = some c := by
      obtain ⟨z, hz⟩ := hp
      have : (g.B.drop k)[0]? = some c := by rw [← hz]; rfl
      simpa [hk] using this
    have h0 : a.ix ≠ 0 := by omega
    have hs : step g a c = ret [] { a with ix := a.ix + 1 } := by
      simp only [step, ha, stepPD, if_neg h0, if_pos hkl, if_pos hc]
    rw [List.cons_append, steps_to0 _ hs]
    have hp' : t <+: g.B.drop (k + 1) := by
      obtain ⟨z, hz⟩ := hp
      refine ⟨z, ?_⟩
      have := congrArg (List.drop 1) hz
      simpa [List.drop_drop] using this
    rw [ih { a with ix := a.ix + 1 } ha (k + 1) (by simp [hk]) (by omega) (by simp at hl; omega) hp']
    simp [show k + 1 + t.length = k + (t.length + 1) by omega]

/-- From `index = 0`, a non-empty prefix of `B` is matched silently. -/
theorem pre_match0 (g : Cfg) (a : A) (ha : a.st = .preamble) (h0 : a.ix = 0) (t r : Bytes)
    (hp : t <+: g.B) : steps g a (t ++ r) = steps g { a with ix := t.length } r := by
  have := pre_match g a ha t r 0 h0 (by have := hp.length_le; omega) (by simpa using hp)
  simpa using this

theorem pd_match0 (g : Cfg) (a : A) (ha : a.st = .partData) (h0 : a.ix = 0) (t r : Bytes)
    (hp : t <+: g.B) : steps g a (t ++ r) = steps g { a with ix := t.length } r := by
  cases t with
  | nil => cases a; simp_all
  | cons c t =>
    have hc : c = CR ∧ t <+: g.B.drop 1 := by
      rw [B_cons g] at hp
      rw [List.cons_prefix_cons] at hp
      exact hp
    have hs : step g a c = ret [] { a with ix := 1 } := by
      simp [step, ha, stepPD, h0, stepPD0, B_0, hc.1]
    rw [List.cons_append, steps_to0 _ hs]
    have hl := hp.length_le
    rw [pd_match g { a with ix := 1 } ha t r 1 rfl (by omega) (by simp at hl; omega) hc.2]
    simp [Nat.add_comm]

/-! ## The longest proper prefix of `B` that ends a buffer -/

def tailLen (g : Cfg) : Bytes → Nat
  | [] => 0
  | c :: s => if (c :: s) <+: g.B ∧ s.length + 1 < g.B.length then s.length + 1 else tailLen g s

theorem tailLen_le (g : Cfg) : ∀ s, tailLen g s ≤ s.length ∧ tailLen g s < g.B.length
  | [] => by simp [tailLen, B_len]
  | c :: s => by
    have := tailLen_le g s
    simp only [tailLen]
    split
    · rename_i h; simp; exact h.2
    · simp; omega

theorem tail_drop (g : Cfg) (s : Bytes) (k : Nat)
    (h : ∀ j, j < k → j < s.length → ¬(s.drop j <+: g.B ∧ (s.drop j).length < g.B.length)) :
    tailLen g s = tailLen g (s.drop k) := by
  induction k generalizing s with
  | zero => simp
  | succ k ih =>
    cases s with
    | nil => simp
    | cons c s =>
      have h0 := h 0 (by omega) (by simp)
      simp only [List.drop_zero, List.length_cons] at h0
      simp only [tailLen, List.drop_succ_cons]
      rw [if_neg h0]
      exact ih s fun j hj hl => h (j + 1) (by omega) (by simpa using hl)

theorem search_drop (B : Bytes) (look : Bytes → Bool) (s : Bytes) (k : Nat) (hk : k ≤ s.length)
    (h : ∀ j, j < k → ¬(B.isPrefixOf (s.drop j) = true ∧ look ((s.drop j).drop B.length) = true)) :
    searchRe B look s = (searchRe B look (s.drop k)).map (· + k) := by
  induction k generalizing s with
  | zero => cases h' : searchRe B look s <;> simp [h']
  | succ k ih =>
    cases s with
    | nil => simp at hk
    | cons c s =>
      have h0 := h 0 (by omega)
      simp only [List.drop_zero] at h0
      simp only [searchRe, List.drop_succ_cons]
      rw [if_neg (by simpa [Bool.and_eq_true] using h0)]
      rw [ih s (by simpa using hk) fun j hj => h (j + 1) (by omega)]
      cases searchRe B look (s.drop k) <;> simp [Nat.add_assoc]

/-- No occurrence of `B`, proper or partial, starts at a byte that is not CR, or
at a CR that is not followed by LF. -/
def Dead (s : Bytes) (j : Nat) : Prop :=
  s[j]? ≠ some CR ∨ (s[j]? = some CR ∧ ∃ x, s[j + 1]? = some x ∧ x ≠ LF)

theorem dead_no (g : Cfg) (s : Bytes) (j : Nat) (hj : j < s.length) (h : Dead s j) :
    ¬ (s.drop j <+: g.B) ∧ g.B.isPrefixOf (s.drop j) = false := by
  have h0 : (s.drop j)[0]? = s[j]? := by simp
  have h1 : (s.drop j)[1]? = s[j + 1]? := by simp
  have hne : s.drop j ≠ [] := by simp; omega
  have key : ∀ t : Bytes, t ≠ [] → Dead t 0 → ¬ t <+: g.B ∧ ¬ g.B <+: t := by
    intro t ht hd
    cases t with
    | nil => exact absurd rfl ht
    | cons c t =>
      rcases hd with hd | ⟨hc, x, hx, hxl⟩
      · have hc : c ≠ CR := by simpa using hd
        constructor
        · rw [B_cons g, List.cons_prefix_cons]; exact fun h => hc h.1
        · rw [B_cons g, List.cons_prefix_cons]; exact fun h => hc h.1.symm
      · cases t with
        | nil => simp at hx
        | cons y t =>
          have hy : y = x := by simpa using hx
          have hB : g.B = CR :: LF :: g.B.drop 2 := by simp [Cfg.B]
          constructor
          · rw [hB, List.cons_prefix_cons, List.cons_prefix_cons, hy]; exact fun h => hxl h.2.1
          · rw [hB, List.cons_prefix_cons, List.cons_prefix_cons, hy]; exact fun h => hxl h.2.1.symm
  have hd : Dead (s.drop j) 0 := by simpa [Dead] using h
  have := key _ hne hd
  exact ⟨this.1, Bool.eq_false_iff.2 fun h => this.2 (List.isPrefixOf_iff_prefix.1 h)⟩

theorem skip_dead (g : Cfg) (look : Bytes → Bool) (s : Bytes) (k : Nat) (hk : k ≤ s.length)
    (h : ∀ j, j < k → Dead s j) :
    searchRe g.B look s = (searchRe g.B look (s.drop k)).map (· + k)
      ∧ tailLen g s = tailLen g (s.drop k) := by
  constructor
  · refine search_drop g.B look s k hk fun j hj => ?_
    have := (dead_no g s j (by omega) (h j hj)).2
    simp [this]
  · refine tail_drop g s k fun j hj hl => ?_
    have := (dead_no g s j hl (h j hj)).1
    exact fun x => this x.1

/-! ## A buffer that does not start with `B` -/

theorem prefix_get {t B : Bytes} (h : t <+: B) {j : Nat} (hj : j < t.length) : B[j]? = t[j]? := by
  obtain ⟨z, rfl⟩ := h
  exact List.getElem?_append_left hj

def common (B : Bytes) : Bytes → Nat
  | [] => 0
  | c :: s =>
    match B with
    | [] => 0
    | b :: B' => if b = c then common B' s + 1 else 0

theorem common_spec (B : Bytes) : ∀ s : Bytes,
    s.take (common B s) <+: B ∧ common B s ≤ s.length ∧ common B s ≤ B.length
      ∧ (common B s < s.length → common B s < B.length → B[common B s]? ≠ s[common B s]?) := by
  intro s
  induction s generalizing B with
  | nil => simp [common]
  | cons c s ih =>
    cases B with
    | nil => simp [common]
    | cons b B' =>
      by_cases h : b = c
      · subst h
        have := ih B'
        simp only [common, if_true, List.take_succ_cons, List.cons_prefix_cons, List.length_cons,
          List.getElem?_cons_succ]
        exact ⟨⟨by trivial, this.1⟩, by omega, by omega, fun h1 h2 => this.2.2.2 (by omega) (by omega)⟩
      · simp [common, h]

theorem noprefix {B s : Bytes} (h : B.isPrefixOf s = false) (hp : B <+: s) : False := by
  have := List.isPrefixOf_iff_prefix.2 hp
  rw [h] at this; cases this

/-- The shape of a buffer `s` that does not start with `B`: either all of `s` is a
proper prefix of `B`, or a mismatch is found after `p` matched bytes. -/
theorem mismatch (g : Cfg) (hg : NoCR g) (s : Bytes) (h : g.B.isPrefixOf s = false) :
    (s <+: g.B ∧ s.length < g.B.length) ∨
    ∃ p c r, p < g.B.length ∧ s.drop p = c :: r ∧ s.take p <+: g.B ∧ g.B[p]? ≠ some c
      ∧ p < s.length ∧ (∀ j, 1 ≤ j → j < p → Dead s j) := by
  have hc := common_spec g.B s
  have hlt : common g.B s < g.B.length := by
    rcases Nat.lt_or_ge (common g.B s) g.B.length with h' | h'
    · exact h'
    have heq : common g.B s = g.B.length := by omega
    have : s.take (common g.B s) = g.B := by
      apply hc.1.eq_of_length
      simp; omega
    exact (noprefix h (this ▸ List.take_prefix _ _)).elim
  rcases Nat.lt_or_ge (common g.B s) s.length with h' | h'
  · right
    refine ⟨common g.B s, s[common g.B s], s.drop (common g.B s + 1), hlt,
      List.drop_eq_getElem_cons h', hc.1, ?_, h', ?_⟩
    · have := hc.2.2.2 h' hlt
      rwa [List.getElem?_eq_getElem h'] at this
    · intro j h1 hj
      refine Or.inl ?_
      have : s[j]? = g.B[j]? := by
        have hp := prefix_get hc.1 (j := j) (by simp; omega)
        rw [List.getElem?_take_of_lt hj] at hp
        exact hp.symm
      rw [this]; exact B_noCR hg h1
  · left
    have heq : s.take (common g.B s) = s := List.take_of_length_le h'
    exact ⟨heq ▸ hc.1, by omega⟩

/-! ## Preamble scan -/

theorem pre_reset (g : Cfg) (a : A) (c : UInt8) : resetPre a c = stepPre g { a with ix := 0 } c := by
  have h : 0 < g.B.length := by rw [B_len]; omega
  simp only [stepPre, h, if_true, B_0, resetPre, Option.some.injEq]
  by_cases hc : c = CR
  · simp [hc]
  · simp [hc, show ¬CR = c from fun e => hc e.symm]

theorem pre_reset_steps (g : Cfg) (a : A) (ha : a.st = .preamble) (c : UInt8) (r : Bytes)
    (h : step g a c = resetPre a c) :
    steps g a (c :: r) = steps g { a with ix := 0 } (c :: r) := by
  refine steps_same r ?_
  rw [h, pre_reset g a c]
  simp [step, ha]

theorem pre_padding (g : Cfg) (a : A) (ha : a.st = .preamble) (hix : a.ix = g.B.length + 3)
    (w r : Bytes) (hw : ∀ x ∈ w, isWS x = true) : steps g a (w ++ r) = steps g a r := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hc := hw c (by simp)
    have hs : step g a c = ret [] a := by
      simp [step, ha, stepPre, hix, hc, show ¬(g.B.length + 3 < g.B.length) by omega]
    rw [List.cons_append, steps_to0 _ hs]
    exact ih fun x hx => hw x (by simp [hx])

/-- Bytes after a whole delimiter that are not a line ending, "--" or padding: the
machine starts over at some later byte, and nothing was skipped that matters. -/
def Restart (g : Cfg) (r : Bytes) (P : Nat → Prop) : Prop :=
  ∃ k, k < r.length ∧ (∀ j, j < k → Dead r j) ∧ P k

theorem dead_ws {r : Bytes} {j : Nat} {w t : Bytes} (hr : r = w ++ t) (hw : ∀ x ∈ w, isWS x = true)
    (hj : j < w.length) : Dead r j := by
  refine Or.inl ?_
  rw [hr, List.getElem?_append_left hj, List.getElem?_eq_getElem hj]
  intro h
  have := hw _ (List.getElem_mem hj)
  rw [Option.some.injEq] at h
  rw [h] at this
  exact absurd this (by decide)

theorem all_takeWhile (p : UInt8 → Bool) (l : Bytes) : ∀ x ∈ l.takeWhile p, p x = true := by
  induction l with
  | nil => simp
  | cons c l ih =>
    intro x hx
    rw [List.takeWhile_cons] at hx
    split at hx
    · rcases List.mem_cons.1 hx with h | h
      · subst h; assumption
      · exact ih x h
    · simp at hx

theorem head_dropWhile (p : UInt8 → Bool) (l : Bytes) {c t} (h : l.dropWhile p = c :: t) :
    p c = false := by
  induction l with
  | nil => simp at h
  | cons x l ih =>
    rw [List.dropWhile_cons] at h
    split at h
    · exact ih h
    · obtain ⟨rfl, -⟩ := List.cons.inj h
      simpa using ‹¬p x = true›

theorem pre_reject (g : Cfg) (a : A) (ha : a.st = .preamble) (hix : a.ix = g.B.length) (r : Bytes)
    (h : lookPre r = false) :
    Restart g r (fun k => steps g a r = steps g { a with ix := 0 } (r.drop k)) := by
  have n0 : ¬g.B.length < g.B.length := by omega
  have n1 : ¬g.B.length + 1 < g.B.length := by omega
  have n2 : ¬g.B.length + 2 < g.B.length := by omega
  have n3 : ¬g.B.length + 3 < g.B.length := by omega
  unfold lookPre at h
  simp only [Bool.or_eq_false_iff, beq_eq_false_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨hcrlf, hhh⟩, hws⟩, hcr⟩, hhy⟩, hnil⟩ := h
  cases r with
  | nil => exact absurd rfl hnil
  | cons c r =>
    by_cases hc : c = CR
    · subst hc
      cases r with
      | nil => exact absurd rfl hcr
      | cons x r =>
        have hx : x ≠ LF := fun e => by subst e; simp [List.isPrefixOf] at hcrlf
        have h1 : step g a CR = ret [] { a with ix := g.B.length + 1 } := by
          simp [step, ha, stepPre, hix]
        have h2 : step g { a with ix := g.B.length + 1 } x = resetPre { a with ix := g.B.length + 1 } x := by
          simp [step, ha, stepPre, n1, hx]
        refine ⟨1, by simp, fun j hj => ?_, ?_⟩
        · obtain rfl : j = 0 := by omega
          exact Or.inr ⟨rfl, x, rfl, hx⟩
        · rw [steps_to0 _ h1, pre_reset_steps g { a with ix := g.B.length + 1 } ha x r h2]
          rfl
    by_cases hy : c = HYPHEN
    · subst hy
      cases r with
      | nil => exact absurd rfl hhy
      | cons x r =>
        have hx : x ≠ HYPHEN := fun e => by subst e; simp [List.isPrefixOf] at hhh
        have h1 : step g a HYPHEN = ret [] { a with ix := g.B.length + 2 } := by
          simp [step, ha, stepPre, hix, show HYPHEN ≠ CR by decide]
        have h2 : step g { a with ix := g.B.length + 2 } x = resetPre { a with ix := g.B.length + 2 } x := by
          simp [step, ha, stepPre, n2, hx]
        refine ⟨1, by simp, fun j hj => ?_, ?_⟩
        · obtain rfl : j = 0 := by omega
          exact Or.inl (by simp [show HYPHEN ≠ CR by decide])
        · rw [steps_to0 _ h1, pre_reset_steps g { a with ix := g.B.length + 2 } ha x r h2]
          rfl
    by_cases hw : isWS c = true
    · have h1 : step g a c = ret [] { a with ix := g.B.length + 3 } := by
        simp [step, ha, stepPre, hix, hc, hy, hw]
      have hsplit : c :: r = (c :: r.takeWhile isWS) ++ r.dropWhile isWS := by simp
      have hall : ∀ x ∈ c :: r.takeWhile isWS, isWS x = true := by
        intro x hx
        rcases List.mem_cons.1 hx with h | h
        · exact h ▸ hw
        · exact all_takeWhile _ _ x h
      have htw : (c :: r).takeWhile isWS = c :: r.takeWhile isWS := by simp [hw]
      have hdw : (c :: r).dropWhile isWS = r.dropWhile isWS := by simp [hw]
      rw [htw, hdw] at hws
      simp only [bne_iff_ne, ne_eq, reduceCtorEq, not_false_eq_true, decide_true, Bool.true_and,
        show (c :: r.takeWhile isWS != []) = true from rfl, Bool.or_eq_false_iff,
        beq_eq_false_iff_ne] at hws
      obtain ⟨⟨h_crlf, h_cr⟩, h_nil⟩ := hws
      have h3 : steps g a (c :: r) = steps g { a with ix := g.B.length + 3 } (r.dropWhile isWS) := by
        rw [steps_to0 _ h1]
        have := pre_padding g { a with ix := g.B.length + 3 } ha rfl (r.takeWhile isWS)
          (r.dropWhile isWS) (all_takeWhile _ _)
        rwa [List.takeWhile_append_dropWhile] at this
      cases hd : r.dropWhile isWS with
      | nil => exact absurd hd h_nil
      | cons x t =>
        have hxw : isWS x = false := head_dropWhile _ _ hd
        have hlen : r.length = (r.takeWhile isWS).length + (x :: t).length := by
          rw [← hd, ← List.length_append, List.takeWhile_append_dropWhile]
        have hdrop : (c :: r).drop ((r.takeWhile isWS).length + 1) = x :: t := by
          rw [List.drop_succ_cons, ← hd]
          have := List.drop_left (l₁ := r.takeWhile isWS) (l₂ := r.dropWhile isWS)
          rwa [List.takeWhile_append_dropWhile] at this
        rw [hd] at h3 hsplit
        by_cases hx : x = CR
        · subst hx
          cases t with
          | nil => exact absurd hd h_cr
          | cons y t =>
            have hyl : y ≠ LF := fun e => by subst e; rw [hd] at h_crlf; simp [List.isPrefixOf] at h_crlf
            have h4 : step g { a with ix := g.B.length + 3 } CR = ret [] { a with ix := g.B.length + 1 } := by
              simp [step, ha, stepPre, n3, hxw]
            have h5 : step g { a with ix := g.B.length + 1 } y = resetPre { a with ix := g.B.length + 1 } y := by
              simp [step, ha, stepPre, n1, hyl]
            have hdrop2 : (c :: r).drop ((r.takeWhile isWS).length + 2) = y :: t := by
              rw [show (r.takeWhile isWS).length + 2 = ((r.takeWhile isWS).length + 1) + 1 from rfl,
                ← List.drop_drop, hdrop]
              rfl
            refine ⟨(r.takeWhile isWS).length + 2, by simp at hlen ⊢; omega, fun j hj => ?_, ?_⟩
            · rcases Nat.lt_or_ge j ((r.takeWhile isWS).length + 1) with hj' | hj'
              · exact dead_ws hsplit hall (by simpa using hj')
              · have hj2 : j = (r.takeWhile isWS).length + 1 := by omega
                have e0 : (c :: r)[j]? = some CR := by
                  have := congrArg (fun l => l[0]?) hdrop
                  simpa [hj2] using this
                have e1 : (c :: r)[j + 1]? = some y := by
                  have := congrArg (fun l => l[1]?) hdrop
                  simpa [hj2, Nat.add_comm, Nat.add_left_comm] using this
                exact Or.inr ⟨e0, y, e1, hyl⟩
            · dsimp only
              rw [h3, steps_to0 _ h4, pre_reset_steps g { a with ix := g.B.length + 1 } ha y t h5, hdrop2]
        · have h4 : step g { a with ix := g.B.length + 3 } x = resetPre { a with ix := g.B.length + 3 } x := by
            simp [step, ha, stepPre, n3, hxw, hx]
          refine ⟨(r.takeWhile isWS).length + 1, by simp at hlen ⊢; omega, fun j hj => ?_, ?_⟩
          · exact dead_ws hsplit hall (by simpa using hj)
          · dsimp only
            rw [h3, pre_reset_steps g { a with ix := g.B.length + 3 } ha x t h4, hdrop]
    · have h1 : step g a c = resetPre a c := by
        simp [step, ha, stepPre, hix, hc, hy, hw]
      refine ⟨0, by simp, fun j hj => absurd hj (by omega), ?_⟩
      dsimp only
      rw [List.drop_zero, pre_reset_steps g a ha c r h1]

/-- What the preamble bulk search (`find`, the regex, `rfind`) computes. -/
theorem pre_scan (g : Cfg) (hg : NoCR g) (a : A) (ha : a.st = .preamble) (h0 : a.ix = 0) (s : Bytes) :
    (∀ j, searchRe g.B lookPre s = some j →
        j + g.B.length ≤ s.length
        ∧ steps g a s = steps g { a with ix := g.B.length } (s.drop (j + g.B.length)))
    ∧ (searchRe g.B lookPre s = none → steps g a s = ret [] { a with ix := tailLen g s }) := by
  generalize hn : s.length = n
  induction n using Nat.strongRecOn generalizing s with
  | ind n ih =>
    have hbl : 0 < g.B.length := by rw [B_len]; omega
    -- it is enough to get back to `index = 0` at a later byte
    have back : ∀ (lead : Nat) (k : Nat), 1 ≤ lead + k → lead + k ≤ s.length →
        steps g a s = steps g a (s.drop (lead + k)) →
        searchRe g.B lookPre s = (searchRe g.B lookPre (s.drop (lead + k))).map (· + (lead + k)) →
        tailLen g s = tailLen g (s.drop (lead + k)) →
        (∀ j, searchRe g.B lookPre s = some j →
            j + g.B.length ≤ n
            ∧ steps g a s = steps g { a with ix := g.B.length } (s.drop (j + g.B.length)))
        ∧ (searchRe g.B lookPre s = none → steps g a s = ret [] { a with ix := tailLen g s }) := by
      intro lead k h1 h2 hs hsr ht
      have := ih (s.length - (lead + k)) (by omega) (s.drop (lead + k)) (by simp)
      constructor
      · intro j hj
        rw [hsr, Option.map_eq_some_iff] at hj
        obtain ⟨j', hj', rfl⟩ := hj
        have h' := this.1 j' hj'
        refine ⟨by omega, ?_⟩
        rw [hs, h'.2, List.drop_drop]
        congr 2; omega
      · intro hj
        rw [hsr, Option.map_eq_none_iff] at hj
        rw [hs, this.2 hj, ht]
    by_cases hp : g.B.isPrefixOf s = true
    · obtain ⟨r, rfl⟩ := List.isPrefixOf_iff_prefix.1 hp
      have hm : steps g a (g.B ++ r) = steps g { a with ix := g.B.length } r :=
        pre_match0 g a ha h0 g.B r (List.prefix_refl _)
      by_cases hl : lookPre r = true
      · have hsr : searchRe g.B lookPre (g.B ++ r) = some 0 := by
          conv => lhs; rw [B_cons g]
          rw [List.cons_append, searchRe]
          rw [← List.cons_append, ← B_cons g]
          simp [hp, hl]
        constructor
        · intro j hj
          rw [hsr] at hj
          obtain rfl : 0 = j := Option.some.inj hj
          refine ⟨by simp at hn ⊢; omega, ?_⟩
          rw [hm, Nat.zero_add, List.drop_left]
        · intro hj; rw [hsr] at hj; cases hj
      · obtain ⟨k, hk, hdead, hsteps⟩ :=
          pre_reject g { a with ix := g.B.length } ha rfl r (by simpa using hl)
        have ha0 : ({ a with ix := 0 } : A) = a := by
          obtain ⟨st, i, _, _, _, _⟩ := a; simp only at ha h0; subst ha h0; rfl
        have hd : (g.B ++ r).drop (g.B.length + k) = r.drop k := by
          rw [← List.drop_drop, List.drop_left]
        -- nothing can start inside the delimiter, nor in the rejected bytes
        have hdeadB : ∀ j, 1 ≤ j → j < g.B.length → Dead (g.B ++ r) j := by
          intro j h1 h2
          refine Or.inl ?_
          rw [List.getElem?_append_left h2]; exact B_noCR hg h1
        have hfirst : ¬(g.B.isPrefixOf (g.B ++ r) = true
            ∧ lookPre ((g.B ++ r).drop g.B.length) = true) := by
          rw [List.drop_left]; simp [hl]
        have hdeadr : ∀ j, g.B.length ≤ j → j < g.B.length + k → Dead (g.B ++ r) j := by
          intro j h1 h2
          have := hdead (j - g.B.length) (by omega)
          unfold Dead at this ⊢
          rw [List.getElem?_append_right h1, List.getElem?_append_right (by omega),
            show j + 1 - g.B.length = j - g.B.length + 1 by omega]
          exact this
        have hdeadall : ∀ j, 1 ≤ j → j < g.B.length + k → Dead (g.B ++ r) j := by
          intro j h1 h2
          rcases Nat.lt_or_ge j g.B.length with h | h
          · exact hdeadB j h1 h
          · exact hdeadr j h h2
        have hsr : searchRe g.B lookPre (g.B ++ r)
            = (searchRe g.B lookPre ((g.B ++ r).drop (g.B.length + k))).map (· + (g.B.length + k)) := by
          refine search_drop _ _ _ _ (by simp; omega) fun j hj => ?_
          rcases Nat.eq_zero_or_pos j with h | h
          · subst h; simpa using hfirst
          · have := (dead_no g (g.B ++ r) j (by simp; omega) (hdeadall j h hj)).2
            simp [this]
        have ht : tailLen g (g.B ++ r) = tailLen g ((g.B ++ r).drop (g.B.length + k)) := by
          refine tail_drop _ _ _ fun j hj hl' => ?_
          rcases Nat.eq_zero_or_pos j with h | h
          · subst h
            intro x
            have := x.2
            simp at this
            omega
          · have := (dead_no g (g.B ++ r) j hl' (hdeadall j h hj)).1
            exact fun x => this x.1
        refine back g.B.length k (by omega) (by simp; omega) ?_ hsr ht
        rw [hm, hsteps, hd]
        show steps g { a with ix := 0 } (r.drop k) = _
        rw [ha0]
    · have hp' : g.B.isPrefixOf s = false := Bool.eq_false_iff.2 hp
      rcases mismatch g hg s hp' with ⟨hpre, hlen⟩ | ⟨p, c, r, hpl, hdrop, htake, hne, hps, hdead⟩
      · have hsr : searchRe g.B lookPre s = none := by
          have : ∀ t : Bytes, t.length < g.B.length → searchRe g.B lookPre t = none := by
            intro t
            induction t with
            | nil => intro _; rfl
            | cons x t iht =>
              intro h
              have hnp : g.B.isPrefixOf (x :: t) = false := by
                cases hb : g.B.isPrefixOf (x :: t)
                · rfl
                · have := (List.isPrefixOf_iff_prefix.1 hb).length_le; omega
              simp [searchRe, hnp, iht (by simp at h; omega)]
          exact this s hlen
        have ht : tailLen g s = s.length := by
          cases s with
          | nil => rfl
          | cons x t => rw [tailLen, if_pos ⟨hpre, by simpa using hlen⟩]; rfl
        constructor
        · intro j hj; rw [hsr] at hj; cases hj
        · intro _
          have := pre_match0 g a ha h0 s [] hpre
          rw [List.append_nil] at this
          rw [this, steps_nil, ht]
      · have hsplit : s = s.take p ++ (c :: r) := by rw [← hdrop, List.take_append_drop]
        have hlt : (s.take p).length = p := by simp; omega
        have hm : steps g a s = steps g { a with ix := p } (c :: r) := by
          conv => lhs; rw [hsplit]
          rw [pre_match0 g a ha h0 _ _ htake, hlt]
        rcases Nat.eq_zero_or_pos p with hp0 | hp0
        · subst hp0
          rw [List.drop_zero] at hdrop
          have hc : c ≠ CR := by rw [B_0] at hne; exact fun e => hne (by rw [e])
          have hs : step g a c = ret [] a := by
            have h1 : a.ix < g.B.length := by omega
            have h2 : ¬g.B[a.ix]? = some c := by rw [h0]; exact hne
            simp only [step, ha, stepPre, if_pos h1, if_neg h2, resetPre, if_neg hc]
            obtain ⟨st, i, _, _, _, _⟩ := a
            simp only at ha h0; subst ha h0; rfl
          have hd0 : ∀ j, j < 1 → Dead s j := by
            intro j hj
            obtain rfl : j = 0 := by omega
            refine Or.inl ?_
            rw [hdrop]; simpa using hc
          have := skip_dead g lookPre s 1 (by omega) hd0
          refine back 0 1 (by omega) (by omega) ?_ (by simpa using this.1) (by simpa using this.2)
          rw [hdrop, steps_to0 _ hs]
          rfl
        · have hs : step g { a with ix := p } c = resetPre { a with ix := p } c := by
            simp only [step, ha, stepPre, if_pos hpl, if_neg hne]
          have h2 : steps g a s = steps g a (s.drop (0 + p)) := by
            rw [Nat.zero_add, hm, pre_reset_steps g { a with ix := p } ha c r hs, hdrop]
            have : ({ a with ix := 0 } : A) = a := by
              obtain ⟨st, i, _, _, _, _⟩ := a; simp only at ha h0; subst ha h0; rfl
            exact congrArg (fun x => steps g x (c :: r)) this
          have hall : ∀ j, 1 ≤ j → j < p → Dead s j := hdead
          have hsr : searchRe g.B lookPre s = (searchRe g.B lookPre (s.drop p)).map (· + p) := by
            refine search_drop _ _ _ _ (by omega) fun j hj => ?_
            rcases Nat.eq_zero_or_pos j with h | h
            · subst h; simp [hp']
            · simp [(dead_no g s j (by omega) (hall j h hj)).2]
          have ht : tailLen g s = tailLen g (s.drop p) := by
            refine tail_drop _ _ _ fun j hj hl' => ?_
            rcases Nat.eq_zero_or_pos j with h | h
            · subst h
              intro x
              rw [List.drop_zero] at x
              have hx := prefix_get x.1 hps
              apply hne
              rw [hx]
              have := congrArg (fun l => l[0]?) hdrop
              simpa using this
            · exact fun x => (dead_no g s j hl' (hall j h hj)).1 x.1
          exact back 0 p (by omega) (by omega) h2 (by simpa using hsr) (by simpa using ht)

end UserModels.MP
