import UserModels.MultipartScan

/-! The `PART_DATA` bulk search, and the runs of header bytes. -/

namespace UserModels.MP

open UserModels

/-- `PART_DATA`, `index = 0`, no flags: where the bulk search starts from. -/
def PD0 (a : A) : Prop := a.st = .partData ∧ a.ix = 0 ∧ a.part = false ∧ a.last = false

theorem B_succ (g : Cfg) : 1 < g.B.length := by rw [B_len]; omega

/-- A mismatch after `p` held bytes: they are data, and `c` is read again from `index = 0`. -/
theorem pd_miss (g : Cfg) (a : A) (p : Nat) (fp fl : Bool) (c : UInt8) (r : Bytes)
    (h : step g { a with ix := p, part := fp, last := fl } c
      = miss g { a with ix := p, part := fp, last := fl } c)
    (ha : PD0 a) :
    steps g { a with ix := p, part := fp, last := fl } (c :: r)
      = emit ((held g { a with ix := p, part := fp, last := fl }).map .data) (steps g a (c :: r)) := by
  obtain ⟨st, ix, part, last, cnt, hs⟩ := a
  obtain ⟨h1, h2, h3, h4⟩ := ha
  simp only at h1 h2 h3 h4
  subst h1 h2 h3 h4
  refine steps_re r ?_
  rw [h]
  simp [miss, step, stepPD]

theorem held_le (g : Cfg) (a : A) (h : a.ix ≤ g.B.length) : held g a = g.B.take a.ix := by
  simp [held, List.take_append_of_le_length h]

theorem held_succ (g : Cfg) (a : A) (h : a.ix = g.B.length + 1) :
    held g a = g.B ++ [if a.part then CR else HYPHEN] := by
  simp only [held, h]
  exact List.take_of_length_le (by simp)

theorem data_cons (c : UInt8) (l : Bytes) (r : Out) :
    emit [.data c] (emit (l.map .data) r) = emit ((c :: l).map .data) r := by
  simp [emit_emit]

theorem pd_reject (g : Cfg) (a : A) (ha : PD0 a) (r : Bytes) (h : lookData r = false) :
    Restart g r (fun k =>
      steps g { a with ix := g.B.length } r
        = emit ((g.B ++ r.take k).map .data) (steps g a (r.drop k))) := by
  have hbl := B_succ g
  have e0 : ({ a with ix := g.B.length, part := false, last := false } : A)
      = { a with ix := g.B.length } := by
    obtain ⟨st, i, pt, lt, cnt, hs⟩ := a
    have h3 := ha.2.2.1
    have h4 := ha.2.2.2
    simp only at h3 h4
    subst h3 h4; rfl
  unfold lookData at h
  simp only [Bool.or_eq_false_iff, beq_eq_false_iff_ne, ne_eq] at h
  obtain ⟨⟨⟨⟨⟨hcrlf, hhh⟩, hws⟩, hcr⟩, hhy⟩, hnil⟩ := h
  cases r with
  | nil => exact absurd rfl hnil
  | cons c r =>
    have hw : isWS c = false := by simpa using hws
    have h0 : g.B.length ≠ 0 := by omega
    have n0 : ¬g.B.length < g.B.length := by omega
    by_cases hc : c = CR
    · subst hc
      cases r with
      | nil => exact absurd rfl hcr
      | cons x r =>
        have hx : x ≠ LF := fun e => by subst e; simp [List.isPrefixOf] at hcrlf
        have h1 : step g { a with ix := g.B.length } CR
            = ret [] { a with part := true, ix := g.B.length + 1 } := by
          simp [step, ha.1, stepPD, h0, n0]
        have n1 : ¬g.B.length + 1 < g.B.length := by omega
        have h2 := pd_miss g a (g.B.length + 1) true a.last x r
          (by simp [step, ha.1, stepPD, n1, hx]) ha
        refine ⟨1, by simp, fun j hj => ?_, ?_⟩
        · obtain rfl : j = 0 := by omega
          exact Or.inr ⟨rfl, x, rfl, hx⟩
        · dsimp only
          rw [steps_to0 _ h1, h2, held_succ g _ rfl]
          simp
    by_cases hy : c = HYPHEN
    · subst hy
      cases r with
      | nil => exact absurd rfl hhy
      | cons x r =>
        have hx : x ≠ HYPHEN := fun e => by subst e; simp [List.isPrefixOf] at hhh
        have h1 : step g { a with ix := g.B.length } HYPHEN
            = ret [] { a with last := true, ix := g.B.length + 1 } := by
          simp [step, ha.1, stepPD, h0, n0, show HYPHEN ≠ CR by decide]
        have n1 : ¬g.B.length + 1 < g.B.length := by omega
        have h2 := pd_miss g a (g.B.length + 1) a.part true x r
          (by simp [step, ha.1, ha.2.2.1, stepPD, n1, hx]) ha
        refine ⟨1, by simp, fun j hj => ?_, ?_⟩
        · obtain rfl : j = 0 := by omega
          exact Or.inl (by simp [show HYPHEN ≠ CR by decide])
        · dsimp only
          rw [steps_to0 _ h1, h2, held_succ g _ rfl]
          simp [ha.2.2.1]
    · have h1 := pd_miss g a g.B.length false false c r
        (by simp [step, ha.1, stepPD, h0, n0, hc, hy, hw]) ha
      rw [e0] at h1
      refine ⟨0, by simp, fun j hj => absurd hj (by omega), ?_⟩
      dsimp only
      rw [List.drop_zero, h1, held_le g _ (Nat.le_refl _)]
      simp

theorem searchRe_short (B : Bytes) (look : Bytes → Bool) :
    ∀ t : Bytes, t.length < B.length → searchRe B look t = none := by
  intro t
  induction t with
  | nil => intro _; rfl
  | cons x t ih =>
    intro h
    have hnp : B.isPrefixOf (x :: t) = false := by
      cases hb : B.isPrefixOf (x :: t)
      · rfl
      · have := (List.isPrefixOf_iff_prefix.1 hb).length_le; omega
    simp [searchRe, hnp, ih (by simp at h; omega)]

/-- What the part-data bulk search (`find`, the regex, `rfind`) computes. -/
theorem pd_scan (g : Cfg) (hg : NoCR g) (a : A) (ha : PD0 a) (s : Bytes) :
    (∀ j, searchRe g.B lookData s = some j →
        j + g.B.length ≤ s.length
        ∧ steps g a s = emit ((s.take j).map .data)
            (steps g { a with ix := g.B.length } (s.drop (j + g.B.length))))
    ∧ (searchRe g.B lookData s = none →
        steps g a s = ret ((s.take (s.length - tailLen g s)).map .data) { a with ix := tailLen g s }) := by
  generalize hn : s.length = n
  induction n using Nat.strongRecOn generalizing s with
  | ind n ih =>
    have hbl := B_succ g
    have ha0 : ({ a with ix := 0 } : A) = a := by
      obtain ⟨st, i, _, _, _, _⟩ := a
      have := ha.2.1
      simp only at this; subst this; rfl
    have back : ∀ (k : Nat), 1 ≤ k → k ≤ s.length →
        steps g a s = emit ((s.take k).map .data) (steps g a (s.drop k)) →
        searchRe g.B lookData s = (searchRe g.B lookData (s.drop k)).map (· + k) →
        tailLen g s = tailLen g (s.drop k) →
        (∀ j, searchRe g.B lookData s = some j →
            j + g.B.length ≤ n
            ∧ steps g a s = emit ((s.take j).map .data)
                (steps g { a with ix := g.B.length } (s.drop (j + g.B.length))))
        ∧ (searchRe g.B lookData s = none →
            steps g a s = ret ((s.take (n - tailLen g s)).map .data) { a with ix := tailLen g s }) := by
      intro k h1 h2 hs hsr ht
      have := ih (s.length - k) (by omega) (s.drop k) (by simp)
      have take_split : ∀ m, s.take (k + m) = s.take k ++ (s.drop k).take m := fun m => List.take_add
      constructor
      · intro j hj
        rw [hsr, Option.map_eq_some_iff] at hj
        obtain ⟨j', hj', rfl⟩ := hj
        have h' := this.1 j' hj'
        refine ⟨by omega, ?_⟩
        rw [hs, h'.2, emit_emit, List.drop_drop, Nat.add_comm j' k, take_split, List.map_append,
          show k + (j' + g.B.length) = k + j' + g.B.length by omega]
      · intro hj
        rw [hsr, Option.map_eq_none_iff] at hj
        have hle := (tailLen_le g (s.drop k)).1
        simp only [List.length_drop] at hle
        rw [hs, this.2 hj, emit_ret, ← ht,
          show n - tailLen g s = k + (s.length - k - tailLen g s) by rw [ht]; omega, take_split,
          List.map_append]
    by_cases hp : g.B.isPrefixOf s = true
    · obtain ⟨r, rfl⟩ := List.isPrefixOf_iff_prefix.1 hp
      have hm : steps g a (g.B ++ r) = steps g { a with ix := g.B.length } r :=
        pd_match0 g a ha.1 ha.2.1 g.B r (List.prefix_refl _)
      by_cases hl : lookData r = true
      · have hsr : searchRe g.B lookData (g.B ++ r) = some 0 := by
          conv => lhs; rw [B_cons g]
          rw [List.cons_append, searchRe]
          rw [← List.cons_append, ← B_cons g]
          simp [hp, hl]
        constructor
        · intro j hj
          rw [hsr] at hj
          obtain rfl : 0 = j := Option.some.inj hj
          refine ⟨by simp at hn ⊢; omega, ?_⟩
          rw [hm, Nat.zero_add, List.drop_left, List.take_zero, List.map_nil, emit_nil]
        · intro hj; rw [hsr] at hj; cases hj
      · obtain ⟨k, hk, hdead, hsteps⟩ := pd_reject g a ha r (by simpa using hl)
        have hdeadall : ∀ j, 1 ≤ j → j < g.B.length + k → Dead (g.B ++ r) j := by
          intro j h1 h2
          rcases Nat.lt_or_ge j g.B.length with h | h
          · refine Or.inl ?_
            rw [List.getElem?_append_left h]; exact B_noCR hg h1
          · have := hdead (j - g.B.length) (by omega)
            unfold Dead at this ⊢
            rw [List.getElem?_append_right h, List.getElem?_append_right (by omega),
              show j + 1 - g.B.length = j - g.B.length + 1 by omega]
            exact this
        have hfirst : ¬(g.B.isPrefixOf (g.B ++ r) = true
            ∧ lookData ((g.B ++ r).drop g.B.length) = true) := by
          rw [List.drop_left]; simp [hl]
        have hsr : searchRe g.B lookData (g.B ++ r)
            = (searchRe g.B lookData ((g.B ++ r).drop (g.B.length + k))).map (· + (g.B.length + k)) := by
          refine search_drop _ _ _ _ (by simp; omega) fun j hj => ?_
          rcases Nat.eq_zero_or_pos j with h | h
          · subst h; simpa using hfirst
          · simp [(dead_no g (g.B ++ r) j (by simp; omega) (hdeadall j h hj)).2]
        have ht : tailLen g (g.B ++ r) = tailLen g ((g.B ++ r).drop (g.B.length + k)) := by
          refine tail_drop _ _ _ fun j hj hl' => ?_
          rcases Nat.eq_zero_or_pos j with h | h
          · subst h
            intro x
            have := x.2
            simp at this
            omega
          · exact fun x => (dead_no g (g.B ++ r) j hl' (hdeadall j h hj)).1 x.1
        refine back (g.B.length + k) (by omega) (by simp; omega) ?_ hsr ht
        have hd : (g.B ++ r).drop (g.B.length + k) = r.drop k := by
          rw [← List.drop_drop, List.drop_left]
        have htk : (g.B ++ r).take (g.B.length + k) = g.B ++ r.take k := by
          rw [List.take_add, List.take_left, List.drop_left]
        rw [hm, hsteps, hd, htk]
    · have hp' : g.B.isPrefixOf s = false := Bool.eq_false_iff.2 hp
      rcases mismatch g hg s hp' with ⟨hpre, hlen⟩ | ⟨p, c, r, hpl, hdrop, htake, hne, hps, hdead⟩
      · have hsr := searchRe_short g.B lookData s hlen
        have ht : tailLen g s = s.length := by
          cases s with
          | nil => rfl
          | cons x t => rw [tailLen, if_pos ⟨hpre, by simpa using hlen⟩]; rfl
        constructor
        · intro j hj; rw [hsr] at hj; cases hj
        · intro _
          have := pd_match0 g a ha.1 ha.2.1 s [] hpre
          rw [List.append_nil] at this
          rw [this, steps_nil, ht, hn, Nat.sub_self, List.take_zero]
          rfl
      · have hsplit : s = s.take p ++ (c :: r) := by rw [← hdrop, List.take_append_drop]
        have hlt : (s.take p).length = p := by simp; omega
        have hm : steps g a s = steps g { a with ix := p } (c :: r) := by
          conv => lhs; rw [hsplit]
          rw [pd_match0 g a ha.1 ha.2.1 _ _ htake, hlt]
        have htkp : g.B.take p = s.take p := by
          have := List.prefix_iff_eq_take.1 htake
          rw [hlt] at this
          exact this.symm
        rcases Nat.eq_zero_or_pos p with hp0 | hp0
        · subst hp0
          rw [List.drop_zero] at hdrop
          have hc : c ≠ CR := by rw [B_0] at hne; exact fun e => hne (by rw [e])
          have hs : step g a c = ret [.data c] a := by
            have h2 : ¬g.B[0]? = some c := hne
            simp [step, ha.1, ha.2.1, stepPD, stepPD0, h2]
          have hd0 : ∀ j, j < 1 → Dead s j := by
            intro j hj
            obtain rfl : j = 0 := by omega
            refine Or.inl ?_
            rw [hdrop]; simpa using hc
          have := skip_dead g lookData s 1 (by omega) hd0
          refine back 1 (by omega) (by omega) ?_ this.1 this.2
          rw [hdrop, steps_to _ hs]
          rfl
        · have e0 : ({ a with ix := p, part := false, last := false } : A) = { a with ix := p } := by
            obtain ⟨st, i, pt, lt, cnt, hs⟩ := a
            have h3 := ha.2.2.1
            have h4 := ha.2.2.2
            simp only at h3 h4
            subst h3 h4; rfl
          have h0 : p ≠ 0 := by omega
          have hs := pd_miss g a p false false c r
            (by simp only [step, ha.1, stepPD, if_neg h0, if_pos hpl, if_neg hne]) ha
          rw [e0, held_le g _ (by simp; omega)] at hs
          have h2 : steps g a s = emit ((s.take p).map .data) (steps g a (s.drop p)) := by
            rw [hm, hs, hdrop, ← htkp]
          have hsr : searchRe g.B lookData s = (searchRe g.B lookData (s.drop p)).map (· + p) := by
            refine search_drop _ _ _ _ (by omega) fun j hj => ?_
            rcases Nat.eq_zero_or_pos j with h | h
            · subst h; simp [hp']
            · simp [(dead_no g s j (by omega) (hdead j h hj)).2]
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
            · exact fun x => (dead_no g s j hl' (hdead j h hj)).1 x.1
          exact back p (by omega) (by omega) h2 hsr ht

/-! ## Runs of header bytes -/

theorem hf_run (g : Cfg) (t r : Bytes) (ht : COLON ∉ t) :
    ∀ a : A, a.st = .headerField → (a.ix = 0 → t.head? ≠ some CR) → a.hs ≤ g.maxSize →
      steps g a (t ++ r) =
        if a.hs + t.length ≤ g.maxSize ∧ t.all isToken = true
        then emit (t.map .field) (steps g { a with ix := a.ix + t.length, hs := a.hs + t.length } r)
        else none := by
  induction t with
  | nil => intro a _ _ h; simp [emit_nil, h]
  | cons c t ih =>
    intro a ha hcr hle
    have hcc : c ≠ COLON := fun e => ht (by simp [e])
    have h1 : ¬(c = CR ∧ a.ix = 0) := fun h => hcr h.2 (by simp [h.1])
    by_cases hsz : a.hs + 1 > g.maxSize
    · have : step g a c = none := by simp only [step, ha, stepHF, if_neg h1, if_pos hsz]
      rw [List.cons_append, steps_err _ this, if_neg (by simp; omega)]
    by_cases htok : isToken c = true
    · have hs : step g a c = ret [.field c] { a with ix := a.ix + 1, hs := a.hs + 1 } := by
        simp only [step, ha, stepHF, if_neg h1, if_neg hsz, if_neg hcc, if_pos htok]
      rw [List.cons_append, steps_to _ hs,
        ih (fun h => ht (by simp [h])) { a with ix := a.ix + 1, hs := a.hs + 1 } ha (by simp)
          (by simp; omega)]
      simp only [List.length_cons, List.all_cons, htok, Bool.true_and,
        show a.hs + 1 + t.length = a.hs + (t.length + 1) by omega,
        show a.ix + 1 + t.length = a.ix + (t.length + 1) by omega]
      split
      · rw [emit_emit]; rfl
      · rfl
    · have : step g a c = none := by
        simp only [step, ha, stepHF, if_neg h1, if_neg hsz, if_neg hcc, if_neg htok]
      rw [List.cons_append, steps_err _ this, if_neg (by simp [htok])]

theorem hv_run (g : Cfg) (t r : Bytes) (ht : CR ∉ t) :
    ∀ a : A, a.st = .headerValue → a.hs ≤ g.maxSize →
      steps g a (t ++ r) =
        if a.hs + t.length ≤ g.maxSize ∧ t.contains LF = false
        then emit (t.map .value) (steps g { a with hs := a.hs + t.length } r)
        else none := by
  induction t with
  | nil => intro a _ h; simp [emit_nil, h]
  | cons c t ih =>
    intro a ha hle
    have hcr : c ≠ CR := fun e => ht (by simp [e])
    by_cases hsz : a.hs + 1 > g.maxSize
    · have : step g a c = none := by simp only [step, ha, stepHV, if_neg hcr, if_pos hsz]
      rw [List.cons_append, steps_err _ this, if_neg (by simp; omega)]
    by_cases hlf : c = LF
    · have : step g a c = none := by simp only [step, ha, stepHV, if_neg hcr, if_neg hsz, if_pos hlf]
      rw [List.cons_append, steps_err _ this, if_neg (by simp [hlf])]
    · have hs : step g a c = ret [.value c] { a with hs := a.hs + 1 } := by
        simp only [step, ha, stepHV, if_neg hcr, if_neg hsz, if_neg hlf]
      rw [List.cons_append, steps_to _ hs,
        ih (fun h => ht (by simp [h])) { a with hs := a.hs + 1 } ha (by simp; omega)]
      have hb : (c :: t).contains LF = t.contains LF := by
        rw [List.contains_cons]
        simp [show ¬(LF == c) = true from by simpa using fun e => hlf e.symm]
      simp only [List.length_cons, hb, show a.hs + 1 + t.length = a.hs + (t.length + 1) by omega]
      split
      · rw [emit_emit]; rfl
      · rfl

theorem pad_run (g : Cfg) (a : A) (ha : a.st = .boundaryPadding) (h0 : a.ix = 0)
    (w r : Bytes) (hw : ∀ x ∈ w, isWS x = true) : steps g a (w ++ r) = steps g a r := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hs : step g a c = ret [] a := by
      simp [step, ha, stepPad, h0, hw c (by simp)]
    rw [List.cons_append, steps_to0 _ hs]
    exact ih fun x hx => hw x (by simp [hx])

theorem end_run (g : Cfg) (a : A) (ha : a.st = .end_) (s : Bytes) : steps g a s = ret [] a := by
  induction s with
  | nil => rfl
  | cons c s ih =>
    have hs : step g a c = ret [] a := by simp [step, ha]
    rw [steps_to0 _ hs, ih]

theorem start_run (g : Cfg) (a : A) (ha : a.st = .start) (w r : Bytes)
    (hw : ∀ x ∈ w, (x == CR || x == LF) = true) : steps g a (w ++ r) = steps g a r := by
  induction w with
  | nil => rfl
  | cons c w ih =>
    have hc : c = CR ∨ c = LF := by simpa using hw c (by simp)
    have hs : step g a c = ret [] a := by simp only [step, ha, if_pos hc]
    rw [List.cons_append, steps_to0 _ hs]
    exact ih fun x hx => hw x (by simp [hx])

end UserModels.MP
