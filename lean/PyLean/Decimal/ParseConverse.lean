import PyLean.Decimal.OpenProps
namespace PyLean.Decimal
open PyLean

private theorem go_some_inv (L acc u : List Char) (h : numericAsAscii.go acc L = some u) :
    (∀ c ∈ L, c = '_' ∨ Valid c) ∧ u = acc.reverse ++ (L.filter (· ≠ '_')).map asc := by
  induction L generalizing acc with
  | nil => simp [numericAsAscii.go] at h; exact ⟨by simp, by simp [h]⟩
  | cons x xs ih =>
    unfold numericAsAscii.go at h
    by_cases hu : x = '_'
    · subst hu; simp only [show (('_' : Char) == '_') = true by decide, ↓reduceIte] at h
      obtain ⟨h1, h2⟩ := ih acc h
      exact ⟨fun c hc => (List.mem_cons.mp hc).elim Or.inl (h1 c), by simpa using h2⟩
    · simp only [beq_false_of_ne hu, Bool.false_eq_true, ↓reduceIte] at h
      rw [show (x :: xs).filter (· ≠ '_') = x :: xs.filter (· ≠ '_') by simp [hu], List.map_cons]
      by_cases ha : 0 < x.toNat ∧ x.toNat ≤ 127
      · rw [ite_eq_left ha] at h; obtain ⟨h1, h2⟩ := ih (x :: acc) h
        exact ⟨fun c hc => (List.mem_cons.mp hc).elim (fun e => Or.inr (Or.inl (e ▸ ha))) (h1 c),
          by simpa [asc, ha] using h2⟩
      · rw [ite_eq_right ha] at h
        by_cases hs : isSpace x = true
        · simp only [hs, ↓reduceIte] at h; obtain ⟨h1, h2⟩ := ih (' ' :: acc) h
          exact ⟨fun c hc => (List.mem_cons.mp hc).elim (fun e => Or.inr (Or.inr (Or.inl (e ▸ hs)))) (h1 c),
            by simpa [asc, ha, hs] using h2⟩
        · simp only [hs, Bool.false_eq_true, ↓reduceIte] at h
          cases hd : digitVal x with
          | none => rw [hd] at h; cases h
          | some d =>
            rw [hd] at h; obtain ⟨h1, h2⟩ := ih (Char.ofNat (48 + d) :: acc) h
            exact ⟨fun c hc => (List.mem_cons.mp hc).elim
              (fun e => Or.inr (Or.inr (Or.inr (by simp [e, hd])))) (h1 c),
              by simpa [asc, ha, hs, hd] using h2⟩

private theorem asc_isDigit_inv {c : Char} (hv : Valid c) (hd : (asc c).isDigit = true) :
    isDigit c = true := by
  by_cases ha : 0 < c.toNat ∧ c.toNat ≤ 127
  · rw [asc_ascii ha] at hd; exact isDigit_of_digitVal hd
  · rcases hv with h | h | h
    · exact absurd h ha
    · simp [asc, ha, h] at hd
    · exact h

private theorem strneq_map_inv (w b r : List Char) (nul : Bool)
    (hw : ∀ p ∈ w, Lett p ∧ p ≠ ' ' ∧ p.isDigit = false ∧ p.toUpper ≠ ' ' ∧ p.toUpper.isDigit = false)
    (hb : ∀ c ∈ b, Valid c) (h : strneq w (b.map asc) nul = some r) :
    ∃ br, matchWord w b = some br ∧ r = br.map asc ∧ (nul = true → br = []) ∧ ∀ x ∈ br, x ∈ b := by
  induction w generalizing b with
  | nil =>
    simp only [strneq] at h
    cases nul
    · simp only [Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at h
      exact ⟨b, rfl, h.symm, by simp, fun _ hx => hx⟩
    · simp only [↓reduceIte] at h; split at h
      · rename_i hm; have hb0 := List.map_eq_nil_iff.mp hm; subst hb0; cases h
        exact ⟨[], rfl, rfl, fun _ => rfl, by simp⟩
      · cases h
  | cons p ps ih =>
    cases b with
    | nil => cases h
    | cons c cs =>
      simp only [List.map_cons, strneq] at h; split at h
      · rename_i hpc
        obtain ⟨_, hp1, hp2, hu1, hu2⟩ := hw p (by simp)
        have hvc := hb c (by simp)
        simp only [Bool.or_eq_true, beq_iff_eq] at hpc
        have hci : ciMatch p c = true := by
          unfold ciMatch; rcases hpc.imp (asc_eq hvc · hp1 hp2) (asc_eq hvc · hu1 hu2) with rfl | rfl <;> simp
        obtain ⟨br, hm, hr, hn, hsub⟩ := ih cs (fun x hx => hw x (by simp [hx])) (fun x hx => hb x (by simp [hx])) h
        exact ⟨br, by simp [matchWord, hci, hm], hr, hn, fun x hx => List.mem_cons_of_mem _ (hsub x hx)⟩
      · cases h

private theorem scanPayload_inv (b ds : List Char) (hb : ∀ c ∈ b, Valid c)
    (h : scanPayload (b.map asc) = some ds) :
    (∀ c ∈ b, isDigit c = true) ∧ digitsValue ds = digitsValue b := by
  unfold scanPayload at h; dsimp only at h; split at h
  · rename_i hall; simp only [Option.some.injEq] at h; subst h
    have hZ : ∀ x ∈ (b.map asc).takeWhile (· == '0'), x = '0' := fun _ hx => by simpa using mem_takeWhile' hx
    have hsp : (b.map asc).takeWhile (· == '0') ++ (b.map asc).dropWhile (· == '0') = b.map asc :=
      List.takeWhile_append_dropWhile
    have hDig : ∀ c ∈ b, isDigit c = true := fun c hc =>
      (List.mem_append.mp (hsp ▸ List.mem_map_of_mem hc)).elim
        (fun hz => asc_isDigit_inv (hb c hc) (by rw [hZ _ hz]; exact zero_isDigit))
        (fun hr => asc_isDigit_inv (hb c hc) (isAsciiDigit_iff.mp (List.all_eq_true.mp hall _ hr)))
    exact ⟨hDig, by rw [← digitsValue_zeros _ _ hZ, hsp]; exact digitsValue_map b hDig 0⟩
  · cases h

private def ExS : ExPart → Prop
  | none => True
  | some (ind, sg, D) => (ind = 'e' ∨ ind = 'E') ∧ (sg = [] ∨ sg = ['+'] ∨ sg = ['-']) ∧ AD D

private theorem scanLoop_C (i : Nat) (cs : List Char) (st st' : ScanState) (ep : Nat)
    (he : st.exp = some ep) (h : scanLoop i cs st = some st') :
    st'.exp = some ep ∧ st'.dpoint = st.dpoint ∧ st'.coeff = st.coeff ∧
    (if st.afterE then ∃ sg D, cs = sg ++ D ∧ (sg = [] ∨ sg = ['+'] ∨ sg = ['-']) ∧ AD D else AD cs) := by
  induction cs generalizing i st with
  | nil =>
    cases h; refine ⟨he, rfl, rfl, ?_⟩
    cases st'.afterE
    · intro c hc; cases hc
    · exact ⟨[], [], rfl, Or.inl rfl, fun _ hc => by cases hc⟩
  | cons c cs ih =>
    unfold scanLoop at h
    by_cases hs : (st.afterE && (c == '+' || c == '-')) = true
    · rw [ite_eq_left hs] at h; simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at hs
      obtain ⟨h1, h2, h3, h4⟩ := ih (i + 1) { st with afterE := false } he h
      simp only [Bool.false_eq_true, ↓reduceIte] at h4
      exact ⟨h1, h2, h3, by rw [ite_eq_left hs.1]; exact ⟨[c], cs, rfl,
        hs.2.elim (fun e => Or.inr (Or.inl (by simp [e]))) (fun e => Or.inr (Or.inr (by simp [e]))), h4⟩⟩
    · rw [ite_eq_right hs] at h; dsimp only at h
      split at h; · simp [he] at h
      · split at h; · simp [he] at h
        · split at h; · cases h
          · rename_i hdig
            have hd : c.isDigit = true := isAsciiDigit_iff.mp (by simpa using hdig)
            simp only [he, Option.isNone_some, Bool.and_false, Bool.false_eq_true, ↓reduceIte] at h
            obtain ⟨h1, h2, h3, h4⟩ := ih (i + 1) { st with afterE := false } he (by simpa [he] using h)
            simp only [Bool.false_eq_true, ↓reduceIte] at h4
            refine ⟨h1, h2, h3, ?_⟩
            cases st.afterE
            · exact fun x hx => (List.mem_cons.mp hx).elim (· ▸ hd) (h4 x)
            · exact ⟨[], c :: cs, rfl, Or.inl rfl, fun x hx => (List.mem_cons.mp hx).elim (· ▸ hd) (h4 x)⟩

private theorem scanMant (i : Nat) (cs : List Char) (st st' : ScanState)
    (he : st.exp = none) (ha : st.afterE = false) (h : scanLoop i cs st = some st') :
    ∃ I' fr' ex',
      cs = numBody I' fr' ++ expPart ex' ∧ AD I' ∧ AD (fr'.getD []) ∧ ExS ex' ∧
      (st.dpoint.isSome = true → fr' = none ∧ st'.dpoint = st.dpoint) ∧
      (st.dpoint = none → st'.dpoint = fr'.map fun _ => i + I'.length) ∧
      st'.exp = ex'.map (fun _ => i + (numBody I' fr').length) ∧
      (st.coeff = none → st'.coeff.isSome = true → I' ++ fr'.getD [] ≠ []) := by
  induction cs generalizing i st with
  | nil =>
    cases h
    exact ⟨[], none, none, rfl, (fun _ x => by cases x), (fun _ x => by cases x), trivial,
      fun _ => ⟨rfl, rfl⟩, fun h0 => h0, he, fun hc hs => by simp [hc] at hs⟩
  | cons c cs ih =>
    unfold scanLoop at h; simp only [ha, Bool.false_and, Bool.false_eq_true, ↓reduceIte] at h
    split at h
    · rename_i hdot; have hcd : c = '.' := by simpa using hdot
      cases hdp : st.dpoint with
      | some d => simp [hdp] at h
      | none =>
        simp only [hdp, he, Option.isSome_none, Bool.false_or, Bool.false_eq_true, ↓reduceIte] at h
        obtain ⟨F', fr2, ex', hcs, hF, _, hE, hds, _, hex, hne⟩ :=
          ih (i + 1) { st with afterE := false, dpoint := some i } he rfl (by simpa [he] using h)
        obtain ⟨rfl, hd'⟩ := hds rfl
        refine ⟨[], some F', ex', by simp [numBody, hcd, hcs], (fun _ x => by cases x), hF, hE,
          by simp, fun _ => by simpa using hd',
          by rw [hex]; cases ex' <;> simp [numBody]; omega,
          fun hc hs => by simpa using hne hc hs⟩
    · split at h
      · rename_i hind
        have hi' : c = 'e' ∨ c = 'E' := by simp only [Bool.or_eq_true, beq_iff_eq] at hind; exact hind.symm
        simp only [he, Option.isSome_none, Bool.false_eq_true, ↓reduceIte] at h
        obtain ⟨h1, h2, h3, sg, D, hcs, hsg, hD⟩ :=
          scanLoop_C (i + 1) cs { st with exp := some i, afterE := true } st' i rfl h
        exact ⟨[], none, some (c, sg, D), by simp [numBody, expPart, hcs], (fun _ x => by cases x),
          (fun _ x => by cases x), ⟨hi', hsg, hD⟩, fun _ => ⟨rfl, h2⟩, fun h0 => by simpa [h0] using h2,
          by simpa [numBody] using h1, fun hc hs => by simp [hc, h3] at hs⟩
      · split at h; · cases h
        · rename_i hdig; have hcd : c.isDigit = true := isAsciiDigit_iff.mp (by simpa using hdig)
          have ⟨st1, h1e, h1d, h1a, hrec⟩ : ∃ st1, st1.exp = none ∧ st1.dpoint = st.dpoint ∧
              st1.afterE = false ∧ scanLoop (i + 1) cs st1 = some st' := by
            split at h
            · split at h
              · split at h
                · exact ⟨{ st with afterE := false, coeff := some i }, he, rfl, rfl, h⟩
                · exact ⟨{ st with afterE := false }, he, rfl, rfl, h⟩
              · exact ⟨{ st with afterE := false, coeff := some i }, he, rfl, rfl, h⟩
            · exact ⟨{ st with afterE := false }, he, rfl, rfl, h⟩
          obtain ⟨I0, fr0, ex0, hcs, hI, hF, hE, hds, hdn, hex, _⟩ := ih (i + 1) st1 h1e h1a hrec
          refine ⟨c :: I0, fr0, ex0, by simp [numBody, hcs],
            (fun x hx => (List.mem_cons.mp hx).elim (· ▸ hcd) (hI x)), hF, hE,
            fun hs => by rw [← h1d]; exact hds (h1d ▸ hs),
            fun h0 => by rw [hdn (h1d ▸ h0)]; cases fr0 <;> simp; omega,
            by rw [hex]; cases ex0 <;> simp [numBody]; omega,
            fun _ _ => by simp⟩

private theorem numDigits_le (L : List Char) (h : AD L) (hne : L ≠ []) :
    numDigits (digitsValue L) ≤ L.length := by
  obtain ⟨Z, c, R, rfl, hZ, h0⟩ := digit_split L h hne
  rw [digitsValue_zeros Z _ hZ, numDigits_sig c R (h c (by simp)) (fun x hx => h x (by simp [hx])) h0]
  simp

private theorem finalExp_eq (neg : Bool) (c : Nat) (f : Option Nat) (eRaw : Int) (hf : fracOk f = true)
    (hl : InCLimits (.fin neg c (finalExp (max mpdSsizeMin (min mpdSsizeMax eRaw)) f))) :
    finalExp (max mpdSsizeMin (min mpdSsizeMax eRaw)) f = eRaw - (f.getD 0 : Int) := by
  have hp := numDigits_pos c
  cases f with
  | none =>
    simp only [finalExp, InCLimits, mpdSsizeMax, mpdSsizeMin, mpdMaxPrec, mpdMaxEmax,
      mpdMinEmin, mpdMinEtiny, mpdExpInf, Option.getD_none] at hl ⊢; omega
  | some fv =>
    generalize hx : max mpdSsizeMin (min mpdSsizeMax eRaw) = x at hl ⊢
    simp only [fracOk, finalExp, InCLimits, Option.getD_some, decide_eq_true_eq] at hf hl ⊢
    have hmpd : mpdSsizeMax = 2 ^ 63 - 1 ∧ mpdSsizeMin = -(2 ^ 63) ∧ mpdMaxPrec = 999999999999999999 ∧
      mpdMaxEmax = 999999999999999999 ∧ mpdMinEmin = -999999999999999999 ∧
      mpdMinEtiny = mpdMinEmin - (mpdMaxPrec - 1) ∧ mpdExpInf = 2000000000000000001 := ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    by_cases h1 : x < mpdSsizeMin + (fv : Int)
    · simp only [h1, ↓reduceIte] at hl ⊢; omega
    · simp only [h1, ↓reduceIte] at hl ⊢
      by_cases h2 : x - (fv : Int) > mpdExpInf
      · simp only [h2, ↓reduceIte] at hl ⊢; omega
      · simp only [h2, ↓reduceIte] at hl ⊢
        by_cases h3 : x - (fv : Int) = mpdSsizeMin <;> simp only [h3, ↓reduceIte] at hl ⊢ <;> omega

private theorem lift_body (b I' : List Char) (fr' : Option (List Char)) (ex' : ExPart)
    (hv : ∀ c ∈ b, Valid c) (heq : b.map asc = numBody I' fr' ++ expPart ex')
    (hI' : AD I') (hF' : AD (fr'.getD [])) (hE' : ExOk ex') :
    ∃ I fr ex, b = numBody I fr ++ expPart ex ∧ I.map asc = I' ∧ fr.map (List.map asc) = fr' ∧
      exAsc ex = ex' ∧ (∀ c ∈ I, isDigit c = true) ∧ (∀ c ∈ fr.getD [], isDigit c = true) ∧ ExRaw ex := by
  have md : ∀ {L L' : List Char}, (∀ c ∈ L, Valid c) → L.map asc = L' → AD L' → ∀ c ∈ L, isDigit c = true :=
    fun hV hM hA c hc => asc_isDigit_inv (hV c hc) (hA _ (hM ▸ List.mem_map_of_mem hc))
  obtain ⟨M, E, rfl, hM, hE⟩ := List.map_eq_append_iff.mp heq
  have hvM : ∀ c ∈ M, Valid c := fun c hc => hv c (by simp [hc])
  have hvE : ∀ c ∈ E, Valid c := fun c hc => hv c (by simp [hc])
  obtain ⟨I, fr, hMb, hIm, hFm, hId, hFd⟩ :
      ∃ I fr, M = numBody I fr ∧ I.map asc = I' ∧ fr.map (List.map asc) = fr' ∧
        (∀ c ∈ I, isDigit c = true) ∧ (∀ c ∈ fr.getD [], isDigit c = true) := by
    cases fr' with
    | none =>
      simp only [numBody, List.append_nil] at hM
      exact ⟨M, none, by simp [numBody], hM, rfl, md hvM hM hI', by simp⟩
    | some F' =>
      simp only [Option.getD_some] at hF'
      obtain ⟨I, R, rfl, hIm, hRm⟩ := List.map_eq_append_iff.mp hM
      obtain ⟨d0, F, rfl, hd0, hFm⟩ := List.map_eq_cons_iff.mp hRm
      have hdot := asc_eq (hvM d0 (by simp)) hd0 (by decide) (by decide)
      exact ⟨I, some F, by simp [numBody, hdot], hIm, congrArg some hFm,
        md (fun c hc => hvM c (by simp [hc])) hIm hI',
        md (fun c hc => hvM c (List.mem_append_right _ (List.mem_cons_of_mem _ hc))) hFm hF'⟩
  obtain ⟨ex, hEb, hEa, hEr⟩ : ∃ ex, E = expPart ex ∧ exAsc ex = ex' ∧ ExRaw ex := by
    cases ex' with
    | none => exact ⟨none, by simpa [expPart] using hE, rfl, trivial⟩
    | some t =>
      obtain ⟨ind, sg, D'⟩ := t; obtain ⟨hi, hs, hDne, hDA⟩ := hE'
      obtain ⟨i0, R, rfl, hi0, hRm⟩ := List.map_eq_cons_iff.mp hE
      have hind : i0 = ind := asc_eq (hvE i0 (by simp)) hi0
        (by rcases hi with rfl | rfl <;> decide) (by rcases hi with rfl | rfl <;> decide)
      obtain ⟨sg0, D, rfl, hsm, hDm⟩ := List.map_eq_append_iff.mp hRm
      have hsg : sg0 = sg := by
        rcases hs with rfl | rfl | rfl
        · exact List.map_eq_nil_iff.mp hsm
        · obtain ⟨c, r, rfl, hc, hr⟩ := List.map_eq_cons_iff.mp hsm
          simp [asc_eq (hvE c (by simp)) hc (by decide) (by decide), List.map_eq_nil_iff.mp hr]
        · obtain ⟨c, r, rfl, hc, hr⟩ := List.map_eq_cons_iff.mp hsm
          simp [asc_eq (hvE c (by simp)) hc (by decide) (by decide), List.map_eq_nil_iff.mp hr]
      exact ⟨some (ind, sg, D), by simp [expPart, hind, hsg], by simp [exAsc, hDm],
        ⟨hi, hs, fun e => hDne (by simp [← hDm, e]), md (fun c hc => hvE c (by simp [hc])) hDm hDA⟩⟩
  exact ⟨I, fr, ex, by simp [hMb, hEb], hIm, hFm, hEa, hId, hFd, hEr⟩

private theorem tw_app (I R : List Char) (hI : ∀ c ∈ I, isDigit c = true)
    (hR : ∀ x, R.head? = some x → isDigit x = false) :
    (I ++ R).takeWhile isDigit = I ∧ (I ++ R).dropWhile isDigit = R := by
  induction I with
  | nil => cases R with | nil => simp | cons x xs => simp [hR x rfl]
  | cons c cs ih =>
    have ⟨h1, h2⟩ := ih (fun x hx => hI x (by simp [hx]))
    exact ⟨by simp [hI c (by simp), h1], by simp [hI c (by simp), h2]⟩

private theorem matchNum_of_shape (neg : Bool) (I : List Char) (fr : Option (List Char)) (ex : ExPart)
    (hI : ∀ c ∈ I, isDigit c = true) (hF : ∀ c ∈ fr.getD [], isDigit c = true)
    (hE : ExRaw ex) (hne : I ++ fr.getD [] ≠ []) :
    pyLook (numBody I fr ++ expPart ex) = true ∧
      matchNum neg (numBody I fr ++ expPart ex) = some (.num neg I (fr.getD []) (exGroup ex)) := by
  have hhdE : ∀ x, (expPart ex).head? = some x → isDigit x = false := by
    cases ex with | none => simp [expPart] | some t =>
      obtain ⟨ind, _, _⟩ := t; have := hE.1; simp only [expPart, List.head?_cons, Option.some.injEq]
      rintro x rfl; rcases this with rfl | rfl <;> decide
  have hlook : pyLook (numBody I fr ++ expPart ex) = true := by
    cases I with
    | nil => cases fr with | none => simp at hne | some F =>
        cases F with | nil => simp at hne | cons d ds => simp [numBody, pyLook, hF d (by simp)]
    | cons d ds => simp [numBody, pyLook, hI d (by simp)]
  have hex : matchExpEnd (expPart ex) = some (exGroup ex) := by
    cases ex with | none => rfl | some t =>
      obtain ⟨ind, sg, D⟩ := t; obtain ⟨hi, hs, hDne, hDA⟩ := hE
      have hind : (ind == 'e' || ind == 'E') = true := by rcases hi with rfl | rfl <;> decide
      have hsg : expSign (sg ++ D) = (decide (sg = ['-']), D) := by
        cases D with | nil => exact absurd rfl hDne | cons d ds =>
          rcases hs with rfl | rfl | rfl
          · have : d ≠ '-' ∧ d ≠ '+' := by
              have := hDA d (by simp); constructor <;> (rintro rfl; exact absurd this (by decide))
            unfold expSign; split <;> simp_all
          · rfl
          · rfl
      simp [expPart, matchExpEnd, hind, hsg, hDne, List.all_eq_true.mpr hDA, exGroup]
  refine ⟨hlook, ?_⟩
  cases fr with
  | none =>
    have ⟨ht, hd⟩ := tw_app I (expPart ex) hI hhdE
    have hmf : matchFrac (expPart ex) = ([], expPart ex) := by
      cases ex with | none => rfl | some t =>
        obtain ⟨ind, _, _⟩ := t; have := hE.1
        unfold matchFrac expPart; split <;> simp_all <;> (rcases this with rfl | rfl <;> simp_all)
    simp [numBody, matchNum, ht, hd, hmf, hex]
  | some F =>
    have ⟨ht, hd⟩ := tw_app I ('.' :: (F ++ expPart ex)) hI (fun x hx => by simp at hx; subst hx; decide)
    have ⟨ht2, hd2⟩ := tw_app F (expPart ex) hF hhdE
    simp [numBody, List.append_assoc, matchNum, ht, hd, matchFrac, ht2, hd2, hex]

private theorem expSign_map (t : List Char) (hv : ∀ c ∈ t, Valid c) :
    let p := expSign t; expSign (t.map asc) = (p.1, p.2.map asc) := by
  cases t with | nil => rfl | cons c cs =>
    have hvc := hv c (by simp)
    by_cases h1 : c = '-'
    · subst h1; simp [expSign, show asc '-' = '-' by decide]
    · by_cases h2 : c = '+'
      · subst h2; simp [expSign, show asc '+' = '+' by decide]
      · have : asc c ≠ '-' ∧ asc c ≠ '+' := ⟨fun e => h1 (asc_eq hvc e (by decide) (by decide)),
          fun e => h2 (asc_eq hvc e (by decide) (by decide))⟩
        simp only [List.map_cons, expSign]; split <;> simp_all

private def cOut : MpdParse → Py Dec
  | .syntax => .error invalidOp
  | .inf n => .ok (.inf n)
  | .nan n sg p _ => .ok (.nan n sg p)
  | .fin n c _ e => if InCLimits (.fin n c e) then .ok (.fin n c e) else .error invalidOp

private theorem word_ok (w : List Char)
    (hw : w = "nan".toList ∨ w = "snan".toList ∨ w = "inf".toList ∨ w = "inity".toList) :
    ∀ p ∈ w, Lett p ∧ p ≠ ' ' ∧ p.isDigit = false ∧ p.toUpper ≠ ' ' ∧ p.toUpper.isDigit = false := by
  rcases hw with rfl | rfl | rfl | rfl <;> decide

private theorem strneq_head {p : Char} {ps b r : List Char} (hv : ∀ c ∈ b, Valid c)
    (h : strneq (p :: ps) (b.map asc) false = some r)
    (hp : p ≠ ' ' ∧ p.isDigit = false ∧ p.toUpper ≠ ' ' ∧ p.toUpper.isDigit = false) :
    ∃ c cs, b = c :: cs ∧ (c = p ∨ c = p.toUpper) := by
  cases b with
  | nil => cases h
  | cons c cs =>
    simp only [List.map_cons, strneq] at h
    split at h
    · rename_i hpc
      simp only [Bool.or_eq_true, beq_iff_eq] at hpc
      exact ⟨c, cs, rfl, hpc.imp (asc_eq (hv c (by simp)) · hp.1 hp.2.1)
        (asc_eq (hv c (by simp)) · hp.2.2.1 hp.2.2.2)⟩
    · cases h

private theorem nan_br {neg sig : Bool} {t b r : List Char} {d : Dec}
    (hes : expSign t = (neg, b)) (hvb : ∀ c ∈ b, Valid c)
    (hs : strneq (if sig then "snan" else "nan").toList (b.map asc) false = some r)
    (hd : cOut (mpdPayload neg sig r) = .ok d) :
    (match pyMatch t with
      | none => Except.error invalidOp | some (.num n I F e) => pyNum n I F e
      | some (.inf n) => Except.ok (.inf n) | some (.nan n sg dg) => pyNanVal n sg dg) = .ok d ∨
    ∃ msg, (match pyMatch t with
      | none => Except.error invalidOp | some (.num n I F e) => pyNum n I F e
      | some (.inf n) => Except.ok (.inf n) | some (.nan n sg dg) => pyNanVal n sg dg) = .error (.valueError msg) := by
  have ⟨br, hm, hr, hsub, c, cs, hb', hc'⟩ : ∃ br,
      matchWord (if sig then "snan" else "nan").toList b = some br ∧ r = br.map asc ∧
      (∀ x ∈ br, x ∈ b) ∧ ∃ c cs, b = c :: cs ∧
      (c = (if sig then 's' else 'n') ∨ c = (if sig then 'S' else 'N')) := by
    cases sig
    · simp only [Bool.false_eq_true, ↓reduceIte] at hs ⊢
      have ⟨br, hm, hr, _, hsub⟩ := strneq_map_inv _ b r false (word_ok _ (Or.inl rfl)) hvb hs
      have ⟨c, cs, hb', hc'⟩ := strneq_head hvb hs (by decide)
      exact ⟨br, hm, hr, hsub, c, cs, hb', hc'⟩
    · simp only [↓reduceIte] at hs ⊢
      have ⟨br, hm, hr, _, hsub⟩ := strneq_map_inv _ b r false (word_ok _ (Or.inr (Or.inl rfl))) hvb hs
      have ⟨c, cs, hb', hc'⟩ := strneq_head hvb hs (by decide)
      exact ⟨br, hm, hr, hsub, c, cs, hb', hc'⟩
  have hinf : matchWord "inf".toList b = none := by
    rw [hb']; cases sig <;> (rcases hc' with rfl | rfl <;> simp [show "inf".toList = ['i','n','f'] by decide, matchWord, ciMatch])
  have hlk : pyLook b = false := by
    rw [hb']; cases sig <;> (rcases hc' with rfl | rfl <;> simp [pyLook, isDigit, digitVal, ndZeros])
  have hmn : matchNan neg b = if br.all isDigit then some (.nan neg sig br) else none := by
    rw [hb'] at hm ⊢
    cases sig
    · simp only [Bool.false_eq_true, ↓reduceIte] at hm ⊢
      unfold matchNan
      rw [show matchSig (c :: cs) = (false, c :: cs) by rcases hc' with rfl | rfl <;> simp [matchSig, ciMatch]]
      dsimp only; rw [hm]
    · simp only [↓reduceIte] at hm ⊢
      have hci : ciMatch 's' c = true := by rcases hc' with rfl | rfl <;> decide
      unfold matchNan
      rw [show matchSig (c :: cs) = (true, cs) by rcases hc' with rfl | rfl <;> simp [matchSig, ciMatch]]
      dsimp only
      rw [show matchWord "nan".toList cs = some br by simpa [matchWord, hci] using hm]
  subst hr; unfold mpdPayload at hd
  have ⟨hbd, hdv⟩ : (∀ c ∈ br, isDigit c = true) ∧ d = .nan neg sig (digitsValue br) := by
    by_cases h0 : br = []
    · subst h0; simp only [List.map_nil, ↓reduceIte, cOut, Except.ok.injEq] at hd; exact ⟨by simp, hd.symm⟩
    · have hm0 : br.map asc ≠ [] := by simpa using h0
      rw [ite_eq_right hm0] at hd
      cases hsp : scanPayload (br.map asc) with
      | none => rw [hsp] at hd; cases hd
      | some ds =>
        rw [hsp] at hd; simp only at hd; split at hd
        · cases hd
        · obtain ⟨hdig, hval⟩ := scanPayload_inv br ds (fun c h => hvb c (hsub c h)) hsp
          simp only [cOut, Except.ok.injEq] at hd; exact ⟨hdig, by rw [← hd, hval]⟩
  simp only [pyMatch, hes, hlk, hinf, hmn, List.all_eq_true.mpr hbd, Bool.false_eq_true, ↓reduceIte,
    pyNanVal, intLimit, bind, Except.bind, pure, Except.pure]
  by_cases hgt : (if br = [] then 1 else br.length) > maxStrDigits
  · rw [ite_eq_left hgt]; exact Or.inr ⟨_, rfl⟩
  · rw [ite_eq_right hgt]; exact Or.inl (congrArg Except.ok hdv.symm)

private theorem num_br {neg : Bool} {t b : List Char} {d : Dec}
    (hes : expSign t = (neg, b)) (hvb : ∀ c ∈ b, Valid c)
    (hc : cOut (mpdNumeric neg (b.map asc)) = .ok d) :
    (match pyMatch t with
      | none => Except.error invalidOp | some (.num n I F e) => pyNum n I F e
      | some (.inf n) => Except.ok (.inf n) | some (.nan n sg dg) => pyNanVal n sg dg) = .ok d ∨
    ∃ msg, (match pyMatch t with
      | none => Except.error invalidOp | some (.num n I F e) => pyNum n I F e
      | some (.inf n) => Except.ok (.inf n) | some (.nan n sg dg) => pyNanVal n sg dg) = .error (.valueError msg) := by
  unfold mpdNumeric at hc
  cases hsc : scanLoop 0 (b.map asc) {} with
  | none => simp [hsc, cOut] at hc
  | some st =>
  rw [hsc] at hc
  cases hcf : st.coeff with
  | none => simp [hcf, cOut] at hc
  | some coeff =>
  simp only [hcf] at hc
  cases he0 : scanExponent st (b.map asc) with
  | none => simp [he0, cOut] at hc
  | some ex0 =>
  rw [he0] at hc; simp only at hc
  split at hc
  · cases hc
  split at hc
  · cases hc
  rename_i hfk _
  have hfk' : fracOk (digitsFrac st.dpoint coeff (st.exp.getD (b.map asc).length)).2 = true := by simpa using hfk
  simp only [cOut] at hc
  have hlim : InCLimits (Dec.fin neg (digitsValue (((b.map asc).drop coeff).take
      (st.exp.getD (b.map asc).length - coeff) |>.filter (· != '.')))
      (finalExp (ex0.getD 0) (digitsFrac st.dpoint coeff (st.exp.getD (b.map asc).length)).2)) :=
    Classical.byContradiction fun hn => by rw [ite_eq_right hn] at hc; cases hc
  rw [ite_eq_left hlim] at hc; simp only [Except.ok.injEq] at hc; subst hc
  obtain ⟨I', fr', ex', hcs, hI', hF', hE', _, hdn, hex, hne⟩ := scanMant 0 (b.map asc) {} st rfl rfl hsc
  have hne' := hne rfl (by simp [hcf])
  have hExOk : ExOk ex' ∧ ex0.getD 0 = max mpdSsizeMin (min mpdSsizeMax (exVal ex')) := by
    cases ex' with
    | none =>
      simp only [Option.map_none] at hex; simp [scanExponent, hex] at he0; subst he0
      exact ⟨trivial, by simp [exVal, mpdSsizeMin, mpdSsizeMax]; omega⟩
    | some te =>
      obtain ⟨ind, sg', D'⟩ := te; obtain ⟨hi, hs', hDA⟩ := hE'
      simp only [Option.map_some, Nat.zero_add] at hex
      unfold scanExponent at he0; rw [hex] at he0; dsimp only at he0
      cases hstx : strtoexp ((b.map asc).drop ((numBody I' fr').length + 1)) with
      | none => rw [hstx] at he0; cases he0
      | some v =>
      rw [hstx] at he0; simp [Functor.map, Option.map] at he0; subst he0
      rw [show (b.map asc).drop ((numBody I' fr').length + 1) = sg' ++ D' by rw [hcs]; simp [expPart]] at hstx
      have hsgD : expSign (sg' ++ D') = (decide (sg' = ['-']), D') := by
        rcases hs' with rfl | rfl | rfl
        · cases D' with
          | nil => simp [expSign, strtoexp] at hstx
          | cons a as =>
            have hd := hDA a (by simp)
            have : a ≠ '-' ∧ a ≠ '+' := ⟨by rintro rfl; exact absurd hd (by decide), by rintro rfl; exact absurd hd (by decide)⟩
            unfold expSign; split <;> simp_all
        · rfl
        · rfl
      simp only [strtoexp, hsgD] at hstx
      split at hstx
      · cases hstx
      · rename_i hDne; simp only [Option.some.injEq] at hstx
        refine ⟨⟨hi, hs', hDne, hDA⟩, ?_⟩
        simp only [Option.getD_some, ← hstx, exVal]
        cases hq : decide (sg' = ['-']) <;> simp_all
  have hendc : st.exp.getD (b.map asc).length = (numBody I' fr').length := by
    cases ex' <;> simp [hex, hcs, numBody, expPart]
  have hdf2 : (digitsFrac st.dpoint coeff (st.exp.getD (b.map asc).length)).2 = fr'.map List.length := by
    rw [hdn rfl, hendc]; cases fr' <;> simp [digitsFrac, numBody]
  rw [hdf2] at hfk' hlim ⊢
  have hfeq := finalExp_eq neg _ (fr'.map List.length) (exVal ex') hfk' (by rw [← hExOk.2]; exact hlim)
  rw [← hExOk.2] at hfeq; rw [hfeq] at hlim ⊢
  have hfrlen : (fr'.map List.length).getD 0 = (fr'.getD []).length := by cases fr' <;> rfl
  rw [hfrlen] at hlim
  have hp_pos := numDigits_pos (digitsValue (((b.map asc).drop coeff).take
    (st.exp.getD (b.map asc).length - coeff) |>.filter (· != '.')))
  have he1 : mpdMinEtiny ≤ exVal ex' - (fr'.getD []).length := hlim.2.2
  have he2 : exVal ex' - ((fr'.getD []).length : Int) ≤ mpdMaxEmax := by have := hlim.2.1; omega
  obtain ⟨I, fr, ex, hbb, hIm, hFm, hEa, hId, hFd, hEr⟩ := lift_body b I' fr' ex' hvb hcs hI' hF' hExOk.1
  have hfm' : fr'.getD [] = (fr.getD []).map asc := by subst hFm; cases fr <;> simp
  have hne_raw : I ++ fr.getD [] ≠ [] := fun e => hne' (by rw [← hIm, hfm', ← List.map_append, e]; rfl)
  obtain ⟨hlook, hmn⟩ := matchNum_of_shape neg I fr ex hId hFd hEr hne_raw
  simp only [pyMatch, hes, hbb, hlook, ↓reduceIte, hmn, pyNum]
  have hfl : (fr'.getD []).length = (fr.getD []).length := by rw [hfm', List.length_map]
  have hdv_eq : digitsValue (I' ++ fr'.getD []) = digitsValue (I ++ fr.getD []) := by
    rw [← hIm, hfm', ← List.map_append]
    exact digitsValue_map _ (fun x hx => (List.mem_append.mp hx).elim (hId x) (hFd x)) 0
  have hex_eq : exVal ex' = exVal ex := by rw [← hEa]; exact exVal_asc hEr
  have hok : (I ++ fr.getD []).length ≤ maxStrDigits →
      Dec.fin neg (digitsValue (I ++ fr.getD [])) (exVal ex - (fr.getD []).length) =
      Dec.fin neg (digitsValue (((b.map asc).drop coeff).take
        (st.exp.getD (b.map asc).length - coeff) |>.filter (· != '.')))
        (exVal ex' - (fr'.map List.length).getD 0) := by
    intro hlen
    have hD : (numDigits (digitsValue (I' ++ fr'.getD [])) : Int) ≤ mpdMaxPrec := by
      have := numDigits_le (I' ++ fr'.getD []) (fun x hx => (List.mem_append.mp hx).elim (hI' x) (hF' x)) hne'
      have : (I' ++ fr'.getD []).length = (I ++ fr.getD []).length := by simp [← hIm, hfl]
      simp only [maxStrDigits, mpdMaxPrec] at hlen ⊢; omega
    have hf' : ((fr'.getD []).length : Int) ≤ mpdMaxPrec := by
      cases fr' with
      | none => simp [mpdMaxPrec]
      | some F' => simpa [fracOk] using hfk'
    have hnum := mpd_num neg I' fr' ex' hI' hF' hne' hExOk.1 hf' hD he1 he2
    rw [← hcs] at hnum; unfold mpdNumeric at hnum
    simp only [hsc, hcf, he0, hdf2, hfk', Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hnum
    split at hnum
    · cases hnum
    · simp only [MpdParse.fin.injEq] at hnum; rw [hnum.2.1, hdv_eq, hex_eq, hfrlen, hfl]
  cases ex with
  | none =>
    simp only [exGroup, bind, Except.bind, pure, Except.pure, intLimit, List.length_append]
    by_cases hgt : maxStrDigits < I.length + (fr.getD []).length
    · simp only [hgt, ↓reduceIte]; exact Or.inr ⟨_, rfl⟩
    · simp only [hgt, ↓reduceIte]
      have h' := hok (by rw [List.length_append]; omega)
      rw [hbb] at h'; exact Or.inl (congrArg Except.ok (by simpa [exVal] using h'))
  | some t =>
    obtain ⟨_, _, D0⟩ := t
    simp only [exGroup, bind, Except.bind, pure, Except.pure, intLimit, List.length_append]
    by_cases hg1 : maxStrDigits < D0.length
    · simp only [hg1, ↓reduceIte]; exact Or.inr ⟨_, rfl⟩
    · simp only [hg1, ↓reduceIte]
      by_cases hg2 : maxStrDigits < I.length + (fr.getD []).length
      · simp only [hg2, ↓reduceIte]; exact Or.inr ⟨_, rfl⟩
      · simp only [hg2, ↓reduceIte]
        have h' := hok (by rw [List.length_append]; omega)
        rw [hbb] at h'; exact Or.inl (congrArg Except.ok (by simpa [exVal] using h'))

theorem parseConverse_proven : ParseConverse := by
  intro s d hc
  change cOut (mpdSetString (numericAsAscii s)) = .ok d at hc
  simp only [numericAsAscii] at hc
  cases hg : numericAsAscii.go [] (strip s) with
  | none => rw [hg] at hc; cases hc
  | some u =>
  rw [hg] at hc; simp only [Option.getD_some] at hc
  obtain ⟨hval0, hu⟩ := go_some_inv (strip s) [] u hg
  simp only [List.reverse_nil, List.nil_append] at hu
  rw [hu] at hc; clear hu hg u
  unfold pyParse
  generalize ht : (strip s).filter (· ≠ '_') = t at hc ⊢
  have hvt : ∀ c ∈ t, Valid c := fun c hm => by
    rw [← ht] at hm; obtain ⟨h1, h2⟩ := List.mem_filter.mp hm
    exact (hval0 c h1).resolve_left (by simpa using h2)
  have hes0 := expSign_map t hvt
  generalize hes : expSign t = pr at hes0 ⊢
  obtain ⟨neg, b⟩ := pr
  obtain ⟨sg, htt, _, _⟩ := expSign_inv hes
  have hvb : ∀ c ∈ b, Valid c := fun c hm => hvt c (by rw [htt]; simp [hm])
  simp only [mpdSetString, hes0, mpdBody] at hc
  cases h1 : strneq "nan".toList (b.map asc) false with
  | some r => rw [h1] at hc; exact nan_br hes hvb (sig := false) h1 hc
  | none =>
  rw [h1] at hc
  cases h2 : strneq "snan".toList (b.map asc) false with
  | some r => rw [h2] at hc; exact nan_br hes hvb (sig := true) h2 hc
  | none =>
  rw [h2] at hc
  cases h3 : strneq "inf".toList (b.map asc) false with
  | some r =>
    rw [h3] at hc
    obtain ⟨br, hm, hr, _, hsub⟩ := strneq_map_inv _ b r false (word_ok _ (Or.inr (Or.inr (Or.inl rfl)))) hvb h3
    subst hr
    have hinf_eq : "inf".toList = ['i', 'n', 'f'] := by decide
    have hiny_eq : "inity".toList = ['i', 'n', 'i', 't', 'y'] := by decide
    have ⟨c, cs, hb', hc'⟩ := strneq_head (p := 'i') hvb (by rwa [hinf_eq] at h3) (by decide)
    have hlk : pyLook b = false := by
      rw [hb']; rcases hc' with rfl | rfl <;> simp [pyLook, isDigit, digitVal, ndZeros]
    rw [hinf_eq] at hm
    by_cases h0 : br = []
    · subst h0; simp only [List.map_nil, decide_true, Bool.true_or, ↓reduceIte, cOut, Except.ok.injEq] at hc
      left; unfold pyMatch; rw [hes]; dsimp only; rw [hlk]; simp only [Bool.false_eq_true, ↓reduceIte]
      rw [hinf_eq, hm]; simp [← hc]
    · cases h4 : strneq "inity".toList (br.map asc) true with
      | none => rw [hiny_eq] at h4; simp [h0, h4, cOut] at hc
      | some r' =>
        have h4' : strneq ['i', 'n', 'i', 't', 'y'] (br.map asc) true = some r' := by rwa [hiny_eq] at h4
        rw [hiny_eq] at hc
        simp only [List.map_eq_nil_iff, h0, h4', Option.isSome_some, decide_false, Bool.false_or,
          ↓reduceIte, cOut, Except.ok.injEq] at hc
        obtain ⟨br2, hm2, _, hnil, _⟩ :=
          strneq_map_inv _ br r' true (word_ok _ (Or.inr (Or.inr (Or.inr rfl)))) (fun c h => hvb c (hsub c h)) h4
        have := hnil rfl; subst this; rw [hiny_eq] at hm2
        cases br with
        | nil => exact absurd rfl h0
        | cons x xs =>
          left; unfold pyMatch; rw [hes]; dsimp only; rw [hlk]; simp only [Bool.false_eq_true, ↓reduceIte]
          rw [hinf_eq, hm]; simp [hiny_eq, hm2, ← hc]
  | none => rw [h3] at hc; exact num_br hes hvb hc

end PyLean.Decimal
