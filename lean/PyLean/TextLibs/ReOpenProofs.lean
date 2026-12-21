import PyLean.TextLibs.ReParseProps
import PyLean.TextLibs.ReMisc

/-!
Proofs for Wave 9b-TextLibs regex `.open` entries.
-/

namespace PyLean.TextLibs.ReOpenProofs

open PyLean
open PyLean.TextLibs.Re

set_option linter.unusedSimpArgs false
set_option linter.deprecated false

/-! ## `textlibs-re-escape-round-trip` (`PyLean.TextLibs.Re.EscapeRoundTrip`) -/

private def escChar (c : Nat) : List Nat :=
  if specialChars.contains c then [92, c] else [c]

private theorem escape_nil : escape [] = [] := rfl

private theorem escape_cons (c : Nat) (r : List Nat) :
    escape (c :: r) = escChar c ++ escape r := rfl

private theorem specialChars_list :
    specialChars = [40, 41, 91, 93, 123, 125, 63, 42, 43, 45, 124, 94, 36, 92, 46, 38, 126, 35,
      32, 9, 10, 13, 11, 12] := by
  decide

private theorem not_special_facts (c : Nat) (hc : specialChars.contains c = false) :
    c ≠ 92 ∧ isSpecial c = false ∧ isWhitespace [c] = false ∧ c ≠ 35 ∧ c ≠ 124 ∧ c ≠ 41 := by
  have hmem : c ∉ specialChars := by
    intro h
    have : specialChars.contains c = true := List.contains_iff_mem.2 h
    rw [hc] at this
    cases this
  have hne : ∀ x : Nat, x ∈ specialChars → c ≠ x := fun x hx he => hmem (he ▸ hx)
  refine ⟨hne 92 (by decide), ?_, ?_, hne 35 (by decide), hne 124 (by decide), hne 41 (by decide)⟩
  · simp only [isSpecial, Bool.or_eq_false_iff, beq_eq_false_iff_ne]
    exact ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨hne 46 (by decide), hne 92 (by decide)⟩, hne 91 (by decide)⟩, hne 123 (by decide)⟩,
      hne 40 (by decide)⟩, hne 41 (by decide)⟩, hne 42 (by decide)⟩, hne 43 (by decide)⟩,
      hne 63 (by decide)⟩, hne 94 (by decide)⟩, hne 36 (by decide)⟩, hne 124 (by decide)⟩
  · simp only [isWhitespace, Bool.or_eq_false_iff, beq_eq_false_iff_ne]
    exact ⟨⟨⟨⟨⟨hne 32 (by decide), hne 9 (by decide)⟩, hne 10 (by decide)⟩, hne 13 (by decide)⟩,
      hne 11 (by decide)⟩, hne 12 (by decide)⟩

private theorem special_escape_code (c : Nat) (hc : specialChars.contains c = true) (st : PSt) :
    escapeCode [92, c] st = .ok (.literal c, st) := by
  have hmem : c ∈ specialChars := List.contains_iff_mem.1 hc
  rw [specialChars_list] at hmem
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hmem
  rcases hmem with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
                   rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
                   rfl | rfl | rfl | rfl <;>
  simp [escapeCode, categoriesGet, escapesGet, plainEscape, isDigit, isLetter,
    pure, StateT.pure, Except.pure, bind, StateT.bind, Except.bind,
    get, getThe, MonadStateOf.get, StateT.get]

private def EscTkInv (t : Tk) : List Nat → Prop
  | [] => t.next = none ∧ t.s.drop t.index = []
  | c :: r => t.next = some (escChar c) ∧ t.s.drop t.index = escape r

private def EscInv (st : PSt) (rest : List Nat) : Prop := EscTkInv st.tk rest

private theorem tk_adv_escape (t : Tk) (rest : List Nat) (hd : t.s.drop t.index = escape rest) :
    ∃ t2 : Tk, t.adv = .ok t2 ∧ EscTkInv t2 rest := by
  cases rest with
  | nil =>
    have h0 : t.s[t.index]? = none := by
      have : (t.s.drop t.index).head? = none := by rw [hd]; rfl
      rwa [List.head?_drop] at this
    refine ⟨{ t with next := none }, ?_, rfl, hd⟩
    simp [Tk.adv, h0]
  | cons c r =>
    rw [escape_cons] at hd
    by_cases hsp : specialChars.contains c = true
    · have hesc : escChar c = [92, c] := by unfold escChar; exact if_pos hsp
      rw [hesc] at hd
      simp only [List.cons_append, List.nil_append] at hd
      have h0 : t.s[t.index]? = some 92 := by
        have : (t.s.drop t.index).head? = some 92 := by rw [hd]; rfl
        rwa [List.head?_drop] at this
      have hd1 : t.s.drop (t.index + 1) = c :: escape r := by
        rw [← List.drop_drop, hd]; rfl
      have h1 : t.s[t.index + 1]? = some c := by
        have : (t.s.drop (t.index + 1)).head? = some c := by rw [hd1]; rfl
        rwa [List.head?_drop] at this
      have hd2 : t.s.drop (t.index + 2) = escape r := by
        have : t.s.drop (t.index + 1 + 1) = (t.s.drop (t.index + 1)).drop 1 :=
          (List.drop_drop).symm
        rw [show t.index + 2 = t.index + 1 + 1 by omega, this, hd1]; rfl
      refine ⟨{ t with index := t.index + 2, next := some [92, c] }, ?_, ?_, hd2⟩
      · simp [Tk.adv, h0, h1]
      · simp [hesc]
    · have hsp' : specialChars.contains c = false := by
        cases h : specialChars.contains c <;> simp_all
      have hnm : c ∉ specialChars := fun hm => hsp (List.contains_iff_mem.2 hm)
      have hesc : escChar c = [c] := by unfold escChar; exact if_neg (by rw [hsp']; decide)
      have h92 : c ≠ 92 := (not_special_facts c hsp').1
      rw [hesc] at hd
      simp only [List.cons_append, List.nil_append] at hd
      have h0 : t.s[t.index]? = some c := by
        have : (t.s.drop t.index).head? = some c := by rw [hd]; rfl
        rwa [List.head?_drop] at this
      have hd1 : t.s.drop (t.index + 1) = escape r := by
        rw [← List.drop_drop, hd]; rfl
      refine ⟨{ t with index := t.index + 1, next := some [c] }, ?_, ?_, hd1⟩
      · simp [Tk.adv, h0, h92]
      · simp [hesc]

private theorem sget_escape (st : PSt) (c : Nat) (r : List Nat) (hi : EscInv st (c :: r)) :
    ∃ st2 : PSt, sget st = .ok (some (escChar c), st2) ∧ EscInv st2 r ∧
      st2.flags = st.flags ∧ st2.groupwidths = st.groupwidths ∧
      st2.groupdict = st.groupdict ∧ st2.grouprefpos = st.grouprefpos := by
  obtain ⟨hnext, hdrop⟩ := hi
  obtain ⟨t2, hadv, hinv2⟩ := tk_adv_escape st.tk r hdrop
  refine ⟨{ st with tk := t2 }, ?_, hinv2, rfl, rfl, rfl, rfl⟩
  simp only [sget, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    liftM, monadLift, MonadLift.monadLift, StateT.lift, Except.bind, hadv,
    set, StateT.set, pure, StateT.pure, Except.pure, hnext]

private theorem seq_escape (verbose : Bool) (nested : Nat) (first : Bool) :
    ∀ (rest : List Nat) (f : Nat) (pre : List Nat) (st : PSt),
      rest.length < f → EscInv st rest →
      ∃ st', parseSeq f verbose nested first (pre.map .literal) st =
          .ok ((pre ++ rest).map .literal, st') ∧
        st'.tk.next = none ∧ st'.flags = st.flags ∧
        st'.groupwidths = st.groupwidths ∧ st'.groupdict = st.groupdict ∧
        st'.grouprefpos = st.grouprefpos := by
  intro rest
  induction rest with
  | nil =>
    intro f pre st hf hi
    match f, hf with
    | g + 1, _ =>
      refine ⟨st, ?_, hi.1, rfl, rfl, rfl, rfl⟩
      rw [parseSeq]
      simp only [peek, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
        pure, StateT.pure, Except.bind, Except.pure, hi.1, List.append_nil, unpack_lits]
  | cons c r ih =>
    intro f pre st hf hi
    match f, hf with
    | g + 1, hf =>
      obtain ⟨st2, hget, hi2, e1, e2, e3, e4⟩ := sget_escape st c r hi
      obtain ⟨st3, h3, h4, e5, e6, e7, e8⟩ := ih g (pre ++ [c]) st2 (by simp at hf; omega) hi2
      refine ⟨st3, ?_, h4, e5.trans e1, e6.trans e2, e7.trans e3, e8.trans e4⟩
      have happ : pre ++ c :: r = (pre ++ [c]) ++ r := by simp
      rw [happ, parseSeq]
      by_cases hsp : specialChars.contains c = true
      · have hesc : escChar c = [92, c] := by unfold escChar; exact if_pos hsp
        have hn : st.tk.next = some [92, c] := by rw [← hesc]; exact hi.1
        have hget' : sget st = .ok (some [92, c], st2) := by rwa [← hesc]
        have hec := special_escape_code c hsp st2
        simp only [peek, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
          pure, StateT.pure, Except.bind, Except.pure, hn]
        simp only [List.cons_beq_cons, show (92 == 124) = false by decide,
          show (92 == 41) = false by decide, Bool.false_and, Bool.or_self,
          Bool.false_eq_true, if_false, hget',
          show isWhitespace [92, c] = false from rfl,
          show ([92, c] == [35]) = false from rfl,
          Bool.and_false, List.head?_cons, Option.some_beq_some,
          beq_self_eq_true, if_true, StateT.bind, Except.bind, hec]
        dsimp only [bind, Except.bind]
        simp only [hec]
        simpa only [List.map_append, List.map_cons, List.map_nil] using h3
      · have hsp' : specialChars.contains c = false := by
          cases h : specialChars.contains c
          · rfl
          · exact absurd h hsp
        have hesc : escChar c = [c] := by unfold escChar; exact if_neg (by rw [hsp']; decide)
        obtain ⟨h92, hns, hws, h35, h124, h41⟩ := not_special_facts c hsp'
        have hn : st.tk.next = some [c] := by rw [← hesc]; exact hi.1
        have hget' : sget st = .ok (some [c], st2) := by rwa [← hesc]
        simp only [peek, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
          pure, StateT.pure, Except.bind, Except.pure, hn]
        simp only [show ([c] == [124]) = false by simpa using h124,
          show ([c] == [41]) = false by simpa using h41,
          show ([c] == [35]) = false by simpa using h35,
          hws, Bool.and_false, Bool.or_self, Bool.false_eq_true, if_false, hget',
          List.head?_cons, Option.some_beq_some,
          show (c == 92) = false by simpa using h92,
          List.headD_cons, hns, Bool.not_false, if_true, StateT.bind, Except.bind]
        dsimp only [bind, Except.bind]
        simpa only [List.map_append, List.map_cons, List.map_nil] using h3

private theorem sub_escape (verbose : Bool) (s : List Nat) (st : PSt) (f : Nat)
    (hf : s.length + 2 < f) (hi : EscInv st s) :
    ∃ st', parseSub f verbose 0 st = .ok (s.map .literal, st') ∧
      st'.tk.next = none ∧ st'.flags = st.flags ∧
      st'.groupwidths = st.groupwidths ∧ st'.groupdict = st.groupdict ∧
      st'.grouprefpos = st.grouprefpos := by
  match f, hf with
  | g + 2, hf =>
    obtain ⟨st', h1, h2, e1, e2, e3, e4⟩ := seq_escape verbose 1 true s g [] st (by omega) hi
    refine ⟨st', ?_, h2, e1, e2, e3, e4⟩
    rw [parseSub, parseAlts]
    have hm : (smatch 124) st' = .ok (false, st') := matchLaw_proven st' 124 (by rw [h2]; simp)
    have h1' : parseSeq g verbose 1 true [] st = .ok (s.map .literal, st') := by simpa using h1
    simp [bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure, finishSub, hm, h1']

private theorem length_le_escape (s : List Nat) : s.length ≤ (escape s).length := by
  induction s with
  | nil => simp [escape]
  | cons c r ih =>
    rw [escape_cons, List.length_append, List.length_cons]
    have : 1 ≤ (escChar c).length := by unfold escChar; split <;> simp
    omega

theorem escapeRoundTrip_proven : EscapeRoundTrip := by
  intro s flags hflags _
  obtain ⟨t, hadv, hinv⟩ := tk_adv_escape ⟨true, escape s, 0, none⟩ s (by simp)
  have hfl : ∃ fl, fixFlags true flags = .ok fl := by
    rcases hflags with rfl | rfl
    · exact ⟨FLAG_UNICODE, by decide⟩
    · exact ⟨FLAG_VERBOSE ||| FLAG_UNICODE, by decide⟩
  obtain ⟨fl, hfl⟩ := hfl
  have hf : s.length + 2 < 4 * (escape s).length + 16 := by
    have := length_le_escape s; omega
  obtain ⟨st', hsub, hnext, e1, e2, e3, e4⟩ :=
    sub_escape (decide ((flags &&& FLAG_VERBOSE) ≠ 0)) s { tk := t, flags, maxDigits := 4300 }
      (4 * (escape s).length + 16) hf hinv
  have hsub' : parseSub (4 * (escape s).length + 16) (decide ((flags &&& FLAG_VERBOSE) ≠ 0)) 0
      { tk := t, flags, maxDigits := 4300 } = .ok (s.map .literal, st') := hsub
  refine ⟨⟨s.map .literal, fl, 1, [], [none]⟩, ?_, rfl⟩
  simp only [parse, hadv, bind, Except.bind, StateT.run, hsub', e1, hfl, hnext,
    Option.isSome_none, Bool.false_eq_true, if_false, e4]
  simp [e2, e3, forIn, pure, Except.pure]

#print axioms escapeRoundTrip_proven

end PyLean.TextLibs.ReOpenProofs
