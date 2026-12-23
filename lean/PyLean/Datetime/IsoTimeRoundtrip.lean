import PyLean.Datetime.IsoRoundtrip
import PyLean.Datetime.IsoTimeProps
import PyLean.Datetime.DeltaProps
import PyLean.Datetime.OpenProps

/-!
Proofs of `TimeIsoformatRoundtrip` and `DatetimeIsoformatRoundtrip`.
-/

namespace PyLean.Datetime

open PyLean

private theorem dc_ne' (k : Nat) (hk : k < 10) :
    dc k ≠ '-' ∧ dc k ≠ '+' ∧ dc k ≠ 'Z' ∧ dc k ≠ '.' ∧ dc k ≠ ',' ∧ dc k ≠ ':' ∧ (dc k).toNat < 128 := by
  have f := dc_facts k hk
  refine ⟨f.2.2.2.2.2.2.2.1, f.2.2.2.2.2.2.1, ?_, ?_, ?_, ?_, by rw [f.2.1]; omega⟩
  all_goals intro h; have := congrArg Char.toNat h; rw [f.2.1] at this; simp at this; omega

private theorem dc_is_utf8 (k : Nat) (hk : k < 10) : utf8Char (dc k) = [48 + k] := by
  have ht := (dc_facts k hk).2.1
  unfold utf8Char; simp [ht, show 48 + k < 0x80 by omega]

private theorem utf8_append (a b : List Char) : utf8 (a ++ b) = utf8 a ++ utf8 b := List.flatMap_append
private theorem ucol : utf8 [':'] = [58] := by decide
private theorem udot : utf8 ['.'] = [46] := by decide
private theorem udash_c : utf8Char '-' = [45] := by decide

private theorem isDigitC_48 (d : Nat) (hd : d < 10) : isDigitC (48 + d) = true := by
  unfold isDigitC; simp; omega

private theorem padInt_nat (w : Nat) (n : Int) (h : 0 ≤ n) : padInt w n = padNat w n.toNat := by
  unfold padInt; rw [ite_eq_right (by omega)]

private theorem pad2_eq (n : Nat) (hn : n < 100) : padNat 2 n = [dc (n / 10), dc (n % 10)] :=
  padNat2 n hn

private theorem pad6_eq (n : Nat) (hn : n < 1000000) :
    padNat 6 n = [dc (n / 100000), dc (n / 10000 % 10), dc (n / 1000 % 10),
                  dc (n / 100 % 10), dc (n / 10 % 10), dc (n % 10)] := padNat6 n hn

private theorem fmt2_ascii (n : Nat) (hn : n < 100) : isAsciiStr (padNat 2 n) = true ∧ NoDesig (padNat 2 n) := by
  rw [pad2_eq n hn]; have a := dc_ne' (n / 10) (by omega); have b := dc_ne' (n % 10) (by omega)
  exact ⟨by simp [isAsciiStr, a.2.2.2.2.2.2, b.2.2.2.2.2.2],
         fun x hx => by simp only [List.mem_cons, List.not_mem_nil, or_false] at hx; rcases hx with rfl | rfl
                        · exact ⟨a.1, a.2.1, a.2.2.1⟩
                        · exact ⟨b.1, b.2.1, b.2.2.1⟩⟩

private theorem fmt6_ascii (n : Nat) (hn : n < 1000000) : isAsciiStr (padNat 6 n) = true ∧ NoDesig (padNat 6 n) := by
  rw [pad6_eq n hn]
  have d0 := dc_ne' (n / 100000) (by omega); have d1 := dc_ne' (n / 10000 % 10) (by omega)
  have d2 := dc_ne' (n / 1000 % 10) (by omega); have d3 := dc_ne' (n / 100 % 10) (by omega)
  have d4 := dc_ne' (n / 10 % 10) (by omega); have d5 := dc_ne' (n % 10) (by omega)
  refine ⟨by simp [isAsciiStr, d0.2.2.2.2.2.2, d1.2.2.2.2.2.2, d2.2.2.2.2.2.2, d3.2.2.2.2.2.2, d4.2.2.2.2.2.2, d5.2.2.2.2.2.2],
    fun x hx => by simp at hx; rcases hx with rfl|rfl|rfl|rfl|rfl|rfl
                   · exact ⟨d0.1, d0.2.1, d0.2.2.1⟩
                   · exact ⟨d1.1, d1.2.1, d1.2.2.1⟩
                   · exact ⟨d2.1, d2.2.1, d2.2.2.1⟩
                   · exact ⟨d3.1, d3.2.1, d3.2.2.1⟩
                   · exact ⟨d4.1, d4.2.1, d4.2.2.1⟩
                   · exact ⟨d5.1, d5.2.1, d5.2.2.1⟩⟩

private theorem noDesig_app {a b : List Char} (ha : NoDesig a) (hb : NoDesig b) : NoDesig (a ++ b) :=
  fun x hx => by simp at hx; exact hx.elim (ha x) (hb x)

private theorem isAscii_app {a b : List Char} (ha : isAsciiStr a = true) (hb : isAsciiStr b = true) :
    isAsciiStr (a ++ b) = true := by unfold isAsciiStr at *; simp at ha hb ⊢; exact ⟨ha, hb⟩

private theorem noDesig_colon : NoDesig [':'] := fun x hx => by simp at hx; subst hx; decide
private theorem noDesig_dot : NoDesig ['.'] := fun x hx => by simp at hx; subst hx; decide

private theorem parse2_py (n : Nat) (hn : n < 100) : readIsoComponent (padNat 2 n) 2 = .ok n := by
  rw [pad2_eq n hn]
  have h := readIsoComponent_dc [n / 10, n % 10] (by simp) (by simp; omega)
  simp only [List.map_cons, List.map_nil, digitsNat, List.foldl_cons, List.foldl_nil, List.length_cons, List.length_nil] at h
  rw [h]; congr 1; omega

private theorem parse6_py (n : Nat) (hn : n < 1000000) : pyInt (padNat 6 n) = .ok n := by
  rw [pad6_eq n hn]
  have h := pyInt_dc [n / 100000, n / 10000 % 10, n / 1000 % 10, n / 100 % 10, n / 10 % 10, n % 10] (by simp) (by simp; omega)
  simp only [List.map_cons, List.map_nil, digitsNat, List.foldl_cons, List.foldl_nil] at h
  rw [h]; congr 1; omega

private theorem isDigit6 (n : Nat) (hn : n < 1000000) : isDigitStr (padNat 6 n) = true := by
  rw [pad6_eq n hn]
  simpa using isDigitStr_dc [n / 100000, n / 10000 % 10, n / 1000 % 10, n / 100 % 10, n / 10 % 10, n % 10] (by simp) (by simp; omega)

private theorem parseHH_py_mm (h m : Nat) (hh : h < 100) (hm : m < 100) :
    parseHHMMSSFFPy (padNat 2 h ++ [':'] ++ padNat 2 m) = .ok (h, m, 0, 0) := by
  have p1 := parse2_py h hh; have p2 := parse2_py m hm
  rw [pad2_eq h hh] at p1 ⊢; rw [pad2_eq m hm] at p2 ⊢
  simp [parseHHMMSSFFPy, timeCompPy, slice, p1, p2, bind, Except.bind, pure, Except.pure]

private theorem parseHH_py_ss (h m s : Nat) (hh : h < 100) (hm : m < 100) (hs : s < 100) :
    parseHHMMSSFFPy (padNat 2 h ++ [':'] ++ padNat 2 m ++ [':'] ++ padNat 2 s) = .ok (h, m, s, 0) := by
  have p1 := parse2_py h hh; have p2 := parse2_py m hm; have p3 := parse2_py s hs
  rw [pad2_eq h hh] at p1 ⊢; rw [pad2_eq m hm] at p2 ⊢; rw [pad2_eq s hs] at p3 ⊢
  simp [parseHHMMSSFFPy, timeCompPy, fractionPy, slice, p1, p2, p3, bind, Except.bind, pure, Except.pure]

private theorem parseHH_py_us (h m s u : Nat) (hh : h < 100) (hm : m < 100) (hs : s < 100) (hu : u < 1000000) :
    parseHHMMSSFFPy (padNat 2 h ++ [':'] ++ padNat 2 m ++ [':'] ++ padNat 2 s ++ ['.'] ++ padNat 6 u) = .ok (h, m, s, u) := by
  have p1 := parse2_py h hh; have p2 := parse2_py m hm; have p3 := parse2_py s hs
  have p4 := parse6_py u hu; have hd := isDigit6 u hu
  rw [pad2_eq h hh] at p1 ⊢; rw [pad2_eq m hm] at p2 ⊢; rw [pad2_eq s hs] at p3 ⊢; rw [pad6_eq u hu] at p4 hd ⊢
  simp [parseHHMMSSFFPy, timeCompPy, fractionPy, slice, charAt, p1, p2, p3, p4, hd, bind, Except.bind, pure, Except.pure]

private theorem utf8_pad2 (n : Nat) (hn : n < 100) : utf8 (padNat 2 n) = [48 + n / 10, 48 + n % 10] := by
  rw [pad2_eq n hn]; simp [utf8, dc_is_utf8 (n / 10) (by omega), dc_is_utf8 (n % 10) (by omega)]

private theorem utf8_pad6 (n : Nat) (hn : n < 1000000) :
    utf8 (padNat 6 n) = [48 + n / 100000, 48 + n / 10000 % 10, 48 + n / 1000 % 10,
                         48 + n / 100 % 10, 48 + n / 10 % 10, 48 + n % 10] := by
  rw [pad6_eq n hn]
  simp [utf8, dc_is_utf8 (n / 100000) (by omega), dc_is_utf8 (n / 10000 % 10) (by omega),
    dc_is_utf8 (n / 1000 % 10) (by omega), dc_is_utf8 (n / 100 % 10) (by omega),
    dc_is_utf8 (n / 10 % 10) (by omega), dc_is_utf8 (n % 10) (by omega)]

private theorem byteAt_app_mid (a b c : List Nat) (i : Nat) (hi : i < b.length) :
    byteAt (a ++ b ++ c) (a.length + i) = byteAt b i := by
  unfold byteAt; rw [List.append_assoc, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD,
    List.getElem?_append_right (Nat.le_add_right _ _), Nat.add_sub_cancel_left,
    List.getElem?_append_left hi]

private theorem parseDigitsC_step (b : List Nat) (p n d : Nat) (hd : d < 10)
    (hb : byteAt b p = 48 + d) :
    parseDigitsC b p (n + 1) = (parseDigitsC b (p + 1) n).map (fun (v, q) => (d * 10 ^ n + v, q)) := by
  simp only [parseDigitsC, hb, byte_dc d hd, ite_true, Nat.add_sub_cancel_left]
  cases parseDigitsC b (p + 1) n <;> rfl

private theorem parseDigitsC_2 (pre suf : List Nat) (n : Nat) (hn : n < 100) :
    parseDigitsC (pre ++ [48 + n / 10, 48 + n % 10] ++ suf) pre.length 2 = some (n, pre.length + 2) := by
  have b0 := byteAt_app_mid pre [48 + n / 10, 48 + n % 10] suf 0 (by simp)
  have b1 := byteAt_app_mid pre [48 + n / 10, 48 + n % 10] suf 1 (by simp)
  simp only [Nat.add_zero, byteAt, List.getD_cons_zero, List.getD_cons_succ] at b0 b1
  rw [parseDigitsC_step _ pre.length 1 (n / 10) (by omega) b0,
      parseDigitsC_step _ (pre.length + 1) 0 (n % 10) (by omega) b1]
  simp only [parseDigitsC, Option.map_some, Nat.pow_one, Nat.pow_zero, Nat.mul_one, Nat.add_zero, Nat.add_assoc]
  congr 2; omega

private theorem parseDigitsC_6 (pre suf : List Nat) (u : Nat) (hu : u < 1000000) :
    parseDigitsC (pre ++ utf8 (padNat 6 u) ++ suf) pre.length 6 = some (u, pre.length + 6) := by
  rw [utf8_pad6 u hu]
  let ds := [48 + u / 100000, 48 + u / 10000 % 10, 48 + u / 1000 % 10,
             48 + u / 100 % 10, 48 + u / 10 % 10, 48 + u % 10]
  have hb : ∀ i, i < 6 → byteAt (pre ++ ds ++ suf) (pre.length + i) = byteAt ds i :=
    fun i hi => byteAt_app_mid pre ds suf i (by simpa [ds] using hi)
  have b0 := hb 0 (by decide); have b1 := hb 1 (by decide); have b2 := hb 2 (by decide)
  have b3 := hb 3 (by decide); have b4 := hb 4 (by decide); have b5 := hb 5 (by decide)
  simp only [Nat.add_zero, byteAt, ds, List.getD_cons_zero, List.getD_cons_succ] at b0 b1 b2 b3 b4 b5
  change parseDigitsC (pre ++ ds ++ suf) pre.length 6 = _
  rw [parseDigitsC_step _ pre.length 5 (u / 100000) (by omega) b0,
      parseDigitsC_step _ (pre.length + 1) 4 (u / 10000 % 10) (by omega) b1,
      parseDigitsC_step _ (pre.length + 1 + 1) 3 (u / 1000 % 10) (by omega) b2,
      parseDigitsC_step _ (pre.length + 1 + 1 + 1) 2 (u / 100 % 10) (by omega) b3,
      parseDigitsC_step _ (pre.length + 1 + 1 + 1 + 1) 1 (u / 10 % 10) (by omega) b4,
      parseDigitsC_step _ (pre.length + 1 + 1 + 1 + 1 + 1) 0 (u % 10) (by omega) b5]
  simp only [parseDigitsC, Option.map_some, Nat.pow_zero, Nat.pow_one, Nat.mul_one, Nat.add_zero, Nat.add_assoc]
  congr 2; omega

private theorem hhStep_colon (b : List Nat) (pEnd i p : Nat) (hs : Bool)
    (hhi : i = 0 ∨ (i = 1 ∧ hs = true)) (hb : byteAt b p = 58) (hlt : p + 1 < pEnd) :
    hhStep b pEnd i p hs = .next (p + 1) true := by
  unfold hhStep; rcases hhi with rfl | ⟨rfl, rfl⟩ <;> simp [hb, show ¬ (p + 1 ≥ pEnd) by omega]

private theorem hhStep_end (b : List Nat) (pEnd i p : Nat) (hs : Bool)
    (hb : byteAt b p ≠ 46 ∧ byteAt b p ≠ 44) (hge : p + 1 ≥ pEnd) :
    hhStep b pEnd i p hs = .ret (if byteAt b p ≠ 0 then 1 else 0) := by
  unfold hhStep; simp [hb.1, hb.2, hge]

private theorem hhStep_dot (b : List Nat) (pEnd p : Nat) (hs : Bool)
    (hb : byteAt b p = 46) (hlt : p + 1 < pEnd) :
    hhStep b pEnd 2 p hs = .frac (p + 1) := by
  unfold hhStep; simp [hb, show ¬ (p + 1 ≥ pEnd) by omega]

private theorem parseHH_c_mm (pre suf : List Nat) (h m : Nat) (hh : h < 100) (hm : m < 100)
    (hsuf : byteAt suf 0 ≠ 46 ∧ byteAt suf 0 ≠ 44) :
    let mid := utf8 (padNat 2 h ++ [':'] ++ padNat 2 m)
    parseHHMMSSFFC (pre ++ mid ++ suf) pre.length (pre.length + 5) =
      { h, mi := m, rv := if byteAt suf 0 ≠ 0 then 1 else 0 } := by
  dsimp only
  have hmid : utf8 (padNat 2 h ++ [':'] ++ padNat 2 m) = [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10] := by
    rw [utf8_append, utf8_append, utf8_pad2 h hh, utf8_pad2 m hm]; rfl
  rw [hmid]
  have hd0 : parseDigitsC (pre ++ [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10] ++ suf) pre.length 2 =
      some (h, pre.length + 2) := by
    simpa [List.append_assoc] using parseDigitsC_2 pre ([58, 48 + m / 10, 48 + m % 10] ++ suf) h hh
  have hc : byteAt (pre ++ [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10] ++ suf) (pre.length + 2) = 58 := by
    simpa [byteAt] using byteAt_app_mid pre [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10] suf 2 (by simp)
  have hd1 : parseDigitsC (pre ++ [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10] ++ suf) (pre.length + 3) 2 =
      some (m, pre.length + 5) := by
    have := parseDigitsC_2 (pre ++ [48 + h / 10, 48 + h % 10, 58]) suf m hm
    simpa [List.append_assoc, Nat.add_assoc] using this
  have hs0 : byteAt (pre ++ [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10] ++ suf) (pre.length + 5) = byteAt suf 0 := by
    unfold byteAt; rw [List.append_assoc, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD,
      List.getElem?_append_right (by omega)]; simp [Nat.add_sub_cancel_left]
  unfold parseHHMMSSFFC
  rw [hd0]; dsimp only
  rw [hhStep_colon _ _ 0 _ true (Or.inl rfl) hc (by omega), show pre.length + 2 + 1 = pre.length + 3 by omega]; dsimp only
  rw [hd1]; dsimp only
  rw [hhStep_end _ _ 1 _ true (by rw [hs0]; exact hsuf) (by omega), hs0]

private theorem parseHH_c_ss (pre suf : List Nat) (h m s : Nat) (hh : h < 100) (hm : m < 100) (hs : s < 100)
    (hsuf : byteAt suf 0 ≠ 46 ∧ byteAt suf 0 ≠ 44) :
    let mid := utf8 (padNat 2 h ++ [':'] ++ padNat 2 m ++ [':'] ++ padNat 2 s)
    parseHHMMSSFFC (pre ++ mid ++ suf) pre.length (pre.length + 8) =
      { h, mi := m, s, rv := if byteAt suf 0 ≠ 0 then 1 else 0 } := by
  dsimp only
  have hmid : utf8 (padNat 2 h ++ [':'] ++ padNat 2 m ++ [':'] ++ padNat 2 s) =
      [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10, 58, 48 + s / 10, 48 + s % 10] := by
    rw [utf8_append, utf8_append, utf8_append, utf8_append, utf8_pad2 h hh, utf8_pad2 m hm, utf8_pad2 s hs]; rfl
  rw [hmid]
  let m8 := [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10, 58, 48 + s / 10, 48 + s % 10]
  have hd0 : parseDigitsC (pre ++ m8 ++ suf) pre.length 2 = some (h, pre.length + 2) := by
    simpa [m8, List.append_assoc] using parseDigitsC_2 pre ([58, 48 + m / 10, 48 + m % 10, 58, 48 + s / 10, 48 + s % 10] ++ suf) h hh
  have hc1 : byteAt (pre ++ m8 ++ suf) (pre.length + 2) = 58 := by
    simpa [m8, byteAt] using byteAt_app_mid pre m8 suf 2 (by simp [m8])
  have hc2 : byteAt (pre ++ m8 ++ suf) (pre.length + 5) = 58 := by
    simpa [m8, byteAt] using byteAt_app_mid pre m8 suf 5 (by simp [m8])
  have hd1 : parseDigitsC (pre ++ m8 ++ suf) (pre.length + 3) 2 = some (m, pre.length + 5) := by
    simpa [m8, List.append_assoc, Nat.add_assoc, List.length_append] using parseDigitsC_2 (pre ++ [48 + h / 10, 48 + h % 10, 58]) ([58, 48 + s / 10, 48 + s % 10] ++ suf) m hm
  have hd2 : parseDigitsC (pre ++ m8 ++ suf) (pre.length + 6) 2 = some (s, pre.length + 8) := by
    simpa [m8, List.append_assoc, Nat.add_assoc, List.length_append] using parseDigitsC_2 (pre ++ [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10, 58]) suf s hs
  have hs0 : byteAt (pre ++ m8 ++ suf) (pre.length + 8) = byteAt suf 0 := by
    unfold byteAt; rw [List.append_assoc, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD,
      List.getElem?_append_right (by omega)]; simp [m8, Nat.add_sub_cancel_left]
  unfold parseHHMMSSFFC
  rw [hd0]; dsimp only
  rw [hhStep_colon _ _ 0 _ true (Or.inl rfl) hc1 (by omega), show pre.length + 2 + 1 = pre.length + 3 by omega]; dsimp only
  rw [hd1]; dsimp only
  rw [hhStep_colon _ _ 1 _ true (Or.inr ⟨rfl, rfl⟩) hc2 (by omega), show pre.length + 5 + 1 = pre.length + 6 by omega]; dsimp only
  rw [hd2]; dsimp only
  rw [hhStep_end _ _ 2 _ true (by rw [hs0]; exact hsuf) (by omega), hs0]

private theorem parseHH_c_us (pre suf : List Nat) (h m s u : Nat)
    (hh : h < 100) (hm : m < 100) (hs : s < 100) (hu : u < 1000000)
    (hsuf : isDigitC (byteAt suf 0) = false) :
    let mid := utf8 (padNat 2 h ++ [':'] ++ padNat 2 m ++ [':'] ++ padNat 2 s ++ ['.'] ++ padNat 6 u)
    parseHHMMSSFFC (pre ++ mid ++ suf) pre.length (pre.length + 15) =
      { h, mi := m, s, us := u, rv := if byteAt suf 0 ≠ 0 then 1 else 0 } := by
  dsimp only
  let head := [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10, 58, 48 + s / 10, 48 + s % 10]
  have hmid : utf8 (padNat 2 h ++ [':'] ++ padNat 2 m ++ [':'] ++ padNat 2 s ++ ['.'] ++ padNat 6 u) =
      head ++ [46] ++ utf8 (padNat 6 u) := by
    simp only [utf8_append, utf8_pad2 h hh, utf8_pad2 m hm, utf8_pad2 s hs]; rfl
  rw [hmid]
  have hd0 : parseDigitsC (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) pre.length 2 = some (h, pre.length + 2) := by
    simpa [head, List.append_assoc] using parseDigitsC_2 pre ([58, 48 + m / 10, 48 + m % 10, 58, 48 + s / 10, 48 + s % 10, 46] ++ utf8 (padNat 6 u) ++ suf) h hh
  have hc1 : byteAt (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 2) = 58 := by
    simpa [head, byteAt] using byteAt_app_mid pre (head ++ [46] ++ utf8 (padNat 6 u)) suf 2 (by simp [head, utf8_pad6 u hu])
  have hc2 : byteAt (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 5) = 58 := by
    simpa [head, byteAt] using byteAt_app_mid pre (head ++ [46] ++ utf8 (padNat 6 u)) suf 5 (by simp [head, utf8_pad6 u hu])
  have hc3 : byteAt (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 8) = 46 := by
    simpa [head, byteAt] using byteAt_app_mid pre (head ++ [46] ++ utf8 (padNat 6 u)) suf 8 (by simp [head, utf8_pad6 u hu])
  have hd1 : parseDigitsC (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 3) 2 = some (m, pre.length + 5) := by
    simpa [head, List.append_assoc, Nat.add_assoc] using parseDigitsC_2 (pre ++ [48 + h / 10, 48 + h % 10, 58]) ([58, 48 + s / 10, 48 + s % 10, 46] ++ utf8 (padNat 6 u) ++ suf) m hm
  have hd2 : parseDigitsC (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 6) 2 = some (s, pre.length + 8) := by
    have := parseDigitsC_2 (pre ++ [48 + h / 10, 48 + h % 10, 58, 48 + m / 10, 48 + m % 10, 58]) ([46] ++ utf8 (padNat 6 u) ++ suf) s hs
    simpa [head, List.append_assoc, Nat.add_assoc, List.length_append] using this
  have hd6 : parseDigitsC (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 9) 6 = some (u, pre.length + 15) := by
    have := parseDigitsC_6 (pre ++ head ++ [46]) suf u hu
    simpa [head, List.append_assoc, Nat.add_assoc] using this
  have hdrop : (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf).drop (pre.length + 15) = suf := by
    have hl : (pre ++ (head ++ [46] ++ utf8 (padNat 6 u))).length = pre.length + 15 := by simp [head, utf8_pad6 u hu]
    rw [← hl, List.drop_left]
  have htw : (suf.takeWhile isDigitC).length = 0 := by
    cases suf with | nil => rfl | cons c r => simp [byteAt] at hsuf; simp [List.takeWhile_cons, hsuf]
  have hs0 : byteAt (pre ++ (head ++ [46] ++ utf8 (padNat 6 u)) ++ suf) (pre.length + 15) = byteAt suf 0 := by
    have hl : (pre ++ (head ++ [46] ++ utf8 (padNat 6 u))).length = pre.length + 15 := by simp [head, utf8_pad6 u hu]
    unfold byteAt; rw [← hl, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_append_right (Nat.le_refl _), Nat.sub_self]
  unfold parseHHMMSSFFC
  rw [hd0]; dsimp only
  rw [hhStep_colon _ _ 0 _ true (Or.inl rfl) hc1 (by omega), show pre.length + 2 + 1 = pre.length + 3 by omega]; dsimp only
  rw [hd1]; dsimp only
  rw [hhStep_colon _ _ 1 _ true (Or.inr ⟨rfl, rfl⟩) hc2 (by omega), show pre.length + 5 + 1 = pre.length + 6 by omega]; dsimp only
  rw [hd2]; dsimp only
  rw [hhStep_dot _ _ _ true hc3 (by omega), show pre.length + 8 + 1 = pre.length + 9 by omega]; dsimp only
  unfold fractionC
  simp only [show min 6 (pre.length + 15 - (pre.length + 9)) = 6 by omega,
    show 6 ≤ pre.length + 15 - (pre.length + 9) by omega, ite_true, hd6,
    show ¬ (6 < 6) by decide, ite_false, hdrop, htw, Nat.add_zero, hs0]

private theorem tzScan_at (pre t tz : List Nat) (ht : ∀ c ∈ t, isTzDesignator c = false)
    (htz : match tz with | [] => True | c :: _ => isTzDesignator c = true) (ht_pos : 1 ≤ t.length) :
    tzScan (pre ++ t ++ tz) pre.length (pre.length + t.length + tz.length) = pre.length + t.length := by
  have hd : ((pre ++ t ++ tz).drop pre.length).take (max 1 (pre.length + t.length + tz.length - pre.length)) = t ++ tz := by
    rw [List.append_assoc, List.drop_left, List.take_of_length_le (by simp; omega)]
  unfold tzScan; rw [hd]
  have hfind : ∀ (a b : List Nat), (∀ c ∈ a, isTzDesignator c = false) →
      (a ++ b).findIdx? isTzDesignator = (b.findIdx? isTzDesignator).map (a.length + ·) := fun a b ha => by
    induction a with
    | nil => simp
    | cons x r ih =>
      simp only [List.cons_append, List.findIdx?_cons, ha x (by simp), List.length_cons,
        ih (fun c hc => ha c (by simp [hc])), Option.map_map]
      cases b.findIdx? isTzDesignator <;> simp [Nat.add_comm] <;> omega
  rw [hfind t tz ht]
  cases tz with
  | nil => simp; omega
  | cons c r => simp [List.findIdx?_cons, htz]

private theorem utf8_noDesig (s : List Char) (ha : isAsciiStr s = true) (hd : NoDesig s) :
    ∀ c ∈ utf8 s, isTzDesignator c = false := by
  intro c hc; unfold utf8 at hc; simp only [List.mem_flatMap] at hc
  obtain ⟨ch, hch, hcm⟩ := hc
  have hlt : ch.toNat < 128 := by unfold isAsciiStr at ha; simpa using (List.all_eq_true.1 ha) ch hch
  have hb : utf8Char ch = [ch.toNat] := by unfold utf8Char; simp [show ch.toNat < 0x80 by omega]
  rw [hb] at hcm; simp at hcm; subst hcm
  have ⟨h1, h2, h3⟩ := hd ch hch
  have n1 : ch.toNat ≠ 45 := fun e => h1 (Char.ext (UInt32.toNat_inj.1 e))
  have n2 : ch.toNat ≠ 43 := fun e => h2 (Char.ext (UInt32.toNat_inj.1 e))
  have n3 : ch.toNat ≠ 90 := fun e => h3 (Char.ext (UInt32.toNat_inj.1 e))
  simp [isTzDesignator, n1, n2, n3]

private theorem fmtTime_props (t : TimeV) (hh : 0 ≤ t.h ∧ t.h ≤ 23) (hm : 0 ≤ t.mi ∧ t.mi ≤ 59)
    (hs : 0 ≤ t.s ∧ t.s ≤ 59) (hu : 0 ≤ t.us ∧ t.us ≤ 999999) :
    let s := formatTime t.h t.mi t.s t.us .auto
    isAsciiStr s = true ∧ NoDesig s ∧ 2 ≤ s.length ∧
    parseHHMMSSFFPy s = .ok (t.h, t.mi, t.s, t.us) ∧
    (∀ pre suf, isDigitC (byteAt suf 0) = false ∧ byteAt suf 0 ≠ 46 ∧ byteAt suf 0 ≠ 44 →
      parseHHMMSSFFC (pre ++ utf8 s ++ suf) pre.length (pre.length + s.length) =
        { h := t.h, mi := t.mi, s := t.s, us := t.us, rv := if byteAt suf 0 ≠ 0 then 1 else 0 } ∧
      (utf8 s).length = s.length) := by
  have ah := fmt2_ascii t.h.toNat (by omega); have am := fmt2_ascii t.mi.toNat (by omega)
  have asec := fmt2_ascii t.s.toNat (by omega); have aus := fmt6_ascii t.us.toNat (by omega)
  have hlen2 : ∀ n < 100, (padNat 2 n).length = 2 := fun n hn => by rw [pad2_eq n hn]; rfl
  have hlen6 : ∀ n < 1000000, (padNat 6 n).length = 6 := fun n hn => by rw [pad6_eq n hn]; rfl
  unfold formatTime; dsimp only
  by_cases hz : t.us = 0
  · have lh := hlen2 t.h.toNat (by omega); have lm := hlen2 t.mi.toNat (by omega); have ls := hlen2 t.s.toNat (by omega)
    have uh := utf8_pad2 t.h.toNat (by omega); have um := utf8_pad2 t.mi.toNat (by omega); have us_ := utf8_pad2 t.s.toNat (by omega)
    simp only [hz, ne_eq, not_true_eq_false, ite_false, padInt_nat 2 t.h hh.1, padInt_nat 2 t.mi hm.1, padInt_nat 2 t.s hs.1]
    refine ⟨isAscii_app (isAscii_app (isAscii_app (isAscii_app ah.1 (by decide)) am.1) (by decide)) asec.1,
      noDesig_app (noDesig_app (noDesig_app (noDesig_app ah.2 noDesig_colon) am.2) noDesig_colon) asec.2,
      by simp [lh, lm, ls],
      by simpa [Int.toNat_of_nonneg hh.1, Int.toNat_of_nonneg hm.1, Int.toNat_of_nonneg hs.1, hz] using parseHH_py_ss t.h.toNat t.mi.toNat t.s.toNat (by omega) (by omega) (by omega),
      fun pre suf hsuf => ⟨by simpa [lh, lm, ls, Int.toNat_of_nonneg hh.1, Int.toNat_of_nonneg hm.1, Int.toNat_of_nonneg hs.1, hz] using parseHH_c_ss pre suf t.h.toNat t.mi.toNat t.s.toNat (by omega) (by omega) (by omega) hsuf.2,
        by simp only [utf8_append, lh, lm, ls, uh, um, us_, ucol, List.length_append, List.length_cons, List.length_nil]⟩⟩
  · have lh := hlen2 t.h.toNat (by omega); have lm := hlen2 t.mi.toNat (by omega); have ls := hlen2 t.s.toNat (by omega); have lu := hlen6 t.us.toNat (by omega)
    have uh := utf8_pad2 t.h.toNat (by omega); have um := utf8_pad2 t.mi.toNat (by omega); have us_ := utf8_pad2 t.s.toNat (by omega); have uu := utf8_pad6 t.us.toNat (by omega)
    simp only [hz, ne_eq, not_false_eq_true, ite_true, padInt_nat 2 t.h hh.1, padInt_nat 2 t.mi hm.1, padInt_nat 2 t.s hs.1, padInt_nat 6 t.us hu.1]
    refine ⟨isAscii_app (isAscii_app (isAscii_app (isAscii_app (isAscii_app (isAscii_app ah.1 (by decide)) am.1) (by decide)) asec.1) (by decide)) aus.1,
      noDesig_app (noDesig_app (noDesig_app (noDesig_app (noDesig_app (noDesig_app ah.2 noDesig_colon) am.2) noDesig_colon) asec.2) noDesig_dot) aus.2,
      by simp [lh, lm, ls, lu],
      by simpa [Int.toNat_of_nonneg hh.1, Int.toNat_of_nonneg hm.1, Int.toNat_of_nonneg hs.1, Int.toNat_of_nonneg hu.1] using parseHH_py_us t.h.toNat t.mi.toNat t.s.toNat t.us.toNat (by omega) (by omega) (by omega) (by omega),
      fun pre suf hsuf => ⟨by simpa [lh, lm, ls, lu, Int.toNat_of_nonneg hh.1, Int.toNat_of_nonneg hm.1, Int.toNat_of_nonneg hs.1, Int.toNat_of_nonneg hu.1] using parseHH_c_us pre suf t.h.toNat t.mi.toNat t.s.toNat t.us.toNat (by omega) (by omega) (by omega) (by omega) hsuf.1,
        by simp only [utf8_append, lh, lm, ls, lu, uh, um, us_, uu, ucol, udot, List.length_append, List.length_cons, List.length_nil]⟩⟩

private theorem fmtOff_props (off : Int) (hoff : -86400000000 < off ∧ off < 86400000000) :
    ∃ (c : Char) (tz : List Char) (oh om os ous : Nat),
      formatOffset (some off) = c :: tz ∧ (c = '+' ∨ c = '-') ∧
      isAsciiStr tz = true ∧ NoDesig tz ∧ ¬ (tz.length = 0 ∨ tz.length = 1 ∨ tz.length = 3) ∧
      oh ≤ 23 ∧ om ≤ 59 ∧ os ≤ 59 ∧ ous ≤ 999999 ∧
      (if c = '-' then (-1 : Int) else 1) * (((oh : Int) * 3600 + om * 60 + os) * 1000000 + ous) = off ∧
      parseHHMMSSFFPy tz = .ok (oh, om, os, ous) ∧
      ∀ pre, (utf8 tz).length = tz.length ∧
        parseHHMMSSFFC (pre ++ utf8 tz) pre.length (pre.length + tz.length) =
          { h := oh, mi := om, s := os, us := ous, rv := 0 } := by
  let a := off.natAbs; let oh := a / 3600000000; let om := a % 3600000000 / 60000000
  let ss := a % 60000000; let os := ss / 1000000; let ous := ss % 1000000
  let c : Char := if off < 0 then '-' else '+'
  have hoh : oh ≤ 23 := by omega
  have hom : om ≤ 59 := by omega
  have hos : os ≤ 59 := by omega
  have hous : ous ≤ 999999 := by omega
  have hsign : (if c = '-' then (-1 : Int) else 1) * (((oh : Int) * 3600 + om * 60 + os) * 1000000 + ous) = off := by
    have hss_eq : ss = a % 3600000000 % 60000000 := by omega
    have ha_eq : ((oh : Int) * 3600 + om * 60 + os) * 1000000 + ous = (a : Int) := by omega
    rw [ha_eq]; by_cases h : off < 0 <;> simp [c, h] <;> omega
  have aoh := fmt2_ascii oh (by omega); have aom := fmt2_ascii om (by omega)
  have aos := fmt2_ascii os (by omega); have aous := fmt6_ascii ous (by omega)
  have hl2 : ∀ n < 100, (padNat 2 n).length = 2 := fun n hn => by rw [pad2_eq n hn]; rfl
  have hl6 : ∀ n < 1000000, (padNat 6 n).length = 6 := fun n hn => by rw [pad6_eq n hn]; rfl
  unfold formatOffset formatOffsetSep; dsimp only
  have lh := hl2 oh (by omega); have lm := hl2 om (by omega); have ls := hl2 os (by omega); have lu := hl6 ous (by omega)
  have uh := utf8_pad2 oh (by omega); have um := utf8_pad2 om (by omega); have us_ := utf8_pad2 os (by omega); have uu := utf8_pad6 ous (by omega)
  by_cases hss : ss = 0
  · refine ⟨c, padNat 2 oh ++ [':'] ++ padNat 2 om, oh, om, 0, 0, ?_, by by_cases h : off < 0 <;> simp [c, h],
      isAscii_app (isAscii_app aoh.1 (by decide)) aom.1,
      noDesig_app (noDesig_app aoh.2 noDesig_colon) aom.2,
      by simp [lh, lm], hoh, hom, by omega, by omega,
      by have h1 : os = 0 := by omega
         have h2 : ous = 0 := by omega
         rw [h1, h2] at hsign; exact hsign,
      parseHH_py_mm oh om (by omega) (by omega),
      fun pre => ⟨by simp only [utf8_append, lh, lm, uh, um, ucol, List.length_append, List.length_cons, List.length_nil],
        by simpa [lh, lm, byteAt] using parseHH_c_mm pre [] oh om (by omega) (by omega) ⟨by decide, by decide⟩⟩⟩
    simp [c, a, oh, om, ss, hss, List.append_assoc]
  · by_cases hus : ous = 0
    · refine ⟨c, padNat 2 oh ++ [':'] ++ padNat 2 om ++ [':'] ++ padNat 2 os, oh, om, os, 0, ?_, by by_cases h : off < 0 <;> simp [c, h],
        isAscii_app (isAscii_app (isAscii_app (isAscii_app aoh.1 (by decide)) aom.1) (by decide)) aos.1,
        noDesig_app (noDesig_app (noDesig_app (noDesig_app aoh.2 noDesig_colon) aom.2) noDesig_colon) aos.2,
        by simp [lh, lm, ls], hoh, hom, hos, by omega, by simpa [hus] using hsign,
        parseHH_py_ss oh om os (by omega) (by omega) (by omega),
        fun pre => ⟨by simp only [utf8_append, lh, lm, ls, uh, um, us_, ucol, List.length_append, List.length_cons, List.length_nil],
          by simpa [lh, lm, ls, byteAt] using parseHH_c_ss pre [] oh om os (by omega) (by omega) (by omega) ⟨by decide, by decide⟩⟩⟩
      simp [c, a, oh, om, ss, os, ous, hss, hus, List.append_assoc]
    · refine ⟨c, padNat 2 oh ++ [':'] ++ padNat 2 om ++ [':'] ++ padNat 2 os ++ ['.'] ++ padNat 6 ous, oh, om, os, ous, ?_, by by_cases h : off < 0 <;> simp [c, h],
        isAscii_app (isAscii_app (isAscii_app (isAscii_app (isAscii_app (isAscii_app aoh.1 (by decide)) aom.1) (by decide)) aos.1) (by decide)) aous.1,
        noDesig_app (noDesig_app (noDesig_app (noDesig_app (noDesig_app (noDesig_app aoh.2 noDesig_colon) aom.2) noDesig_colon) aos.2) noDesig_dot) aous.2,
        by simp [lh, lm, ls, lu], hoh, hom, hos, hous, hsign,
        parseHH_py_us oh om os ous (by omega) (by omega) (by omega) (by omega),
        fun pre => ⟨by simp only [utf8_append, lh, lm, ls, lu, uh, um, us_, uu, ucol, udot, List.length_append, List.length_cons, List.length_nil],
          by simpa [lh, lm, ls, lu, byteAt, isDigitC] using parseHH_c_us pre [] oh om os ous (by omega) (by omega) (by omega) (by omega) (by decide)⟩⟩
      simp [c, a, oh, om, ss, os, ous, hss, hus, show ¬ (a % 1000000 = 0) by omega, List.append_assoc]

private theorem parseIsoTimeC_fmt (pre : List Nat) (t : TimeV) (hh : 0 ≤ t.h ∧ t.h ≤ 23)
    (hm : 0 ≤ t.mi ∧ t.mi ≤ 59) (hs : 0 ≤ t.s ∧ t.s ≤ 59) (hu : 0 ≤ t.us ∧ t.us ≤ 999999)
    (hoff : ∀ o, t.tz = some o → -86400000000 < o ∧ o < 86400000000) :
    let s := formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz
    let r := parseIsoTimeC (pre ++ utf8 s) pre.length s.length
    r.rv ≥ 0 ∧ r.h = t.h ∧ r.mi = t.mi ∧ r.s = t.s ∧ r.us = t.us ∧
    tzinfoFromIsoResults r.rv r.tzoffset r.tzus = .ok t.tz := by
  have ⟨hta, htd, htl, _, htc⟩ := fmtTime_props t hh hm hs hu
  cases htz : t.tz with
  | none =>
    simp only [formatOffset, formatOffsetSep, List.append_nil]
    have ⟨hr, hul⟩ := htc pre [] ⟨by decide, by decide, by decide⟩
    simp only [List.append_nil] at hr
    have hscan := tzScan_at pre (utf8 (formatTime t.h t.mi t.s t.us .auto)) [] (utf8_noDesig _ hta htd) trivial (by omega)
    simp only [List.append_nil, List.length_nil, Nat.add_zero, hul] at hscan
    simp only [parseIsoTimeC, hscan, hr, byteAt, List.getD_nil, ne_eq, not_true_eq_false, ite_false,
      ite_true, show ¬ ((0 : Int) = 1) by decide, tzinfoFromIsoResults]
    exact ⟨by simp, rfl, rfl, rfl, rfl, rfl⟩
  | some off =>
    obtain ⟨c, tz, oh, om, os, ous, hfmt, hc, hza, hzd, _, hoh, hom, hos, hous, hsign, _, htzc⟩ := fmtOff_props off (hoff off htz)
    simp only [hfmt]
    have hcb : utf8Char c = [if c = '-' then 45 else 43] := by rcases hc with rfl | rfl <;> decide
    have hdig : isDigitC (if c = '-' then 45 else 43) = false := by rcases hc with rfl | rfl <;> decide
    have hne0 : (if c = '-' then (45 : Nat) else 43) ≠ 0 := by rcases hc with rfl | rfl <;> decide
    have hnz90 : (if c = '-' then (45 : Nat) else 43) ≠ 90 := by rcases hc with rfl | rfl <;> decide
    have hdes : isTzDesignator (if c = '-' then 45 else 43) = true := by rcases hc with rfl | rfl <;> decide
    have ⟨hr, hul⟩ := htc pre ((if c = '-' then 45 else 43) :: utf8 tz) ⟨by simpa [byteAt] using hdig, by rcases hc with rfl | rfl <;> simp [byteAt], by rcases hc with rfl | rfl <;> simp [byteAt]⟩
    have ⟨htzl, htr2⟩ := htzc (pre ++ utf8 (formatTime t.h t.mi t.s t.us .auto) ++ [if c = '-' then 45 else 43])
    have hu_eq : utf8 (formatTime t.h t.mi t.s t.us .auto ++ c :: tz) =
        utf8 (formatTime t.h t.mi t.s t.us .auto) ++ (if c = '-' then 45 else 43) :: utf8 tz := by
      simp [utf8, hcb]
    have hscan := tzScan_at pre (utf8 (formatTime t.h t.mi t.s t.us .auto)) ((if c = '-' then 45 else 43) :: utf8 tz)
      (utf8_noDesig _ hta htd) hdes (by omega)
    have hlen : (formatTime t.h t.mi t.s t.us .auto ++ c :: tz).length = (utf8 (formatTime t.h t.mi t.s t.us .auto)).length + 1 + (utf8 tz).length := by
      simp [hul, htzl]; omega
    have hbyte : byteAt (pre ++ utf8 (formatTime t.h t.mi t.s t.us .auto) ++ (if c = '-' then 45 else 43) :: utf8 tz)
        (pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length) = if c = '-' then 45 else 43 := by
      unfold byteAt; rw [List.append_assoc, List.getD_eq_getElem?_getD,
        List.getElem?_append_right (Nat.le_add_right _ _), Nat.add_sub_cancel_left,
        List.getElem?_append_right (Nat.le_refl _), Nat.sub_self]; rfl
    have hck_o := checkTime_ok oh om os ous ⟨by omega, by omega⟩ ⟨by omega, by omega⟩ ⟨by omega, by omega⟩ ⟨by omega, by omega⟩
    have hr2 : parseHHMMSSFFC (pre ++ utf8 (formatTime t.h t.mi t.s t.us .auto) ++ (if c = '-' then 45 else 43) :: utf8 tz)
        (pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length + 1)
        (pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length + 1 + (utf8 tz).length) =
        { h := oh, mi := om, s := os, us := ous, rv := 0 } := by
      simpa only [List.length_append, List.length_singleton, List.append_assoc, Nat.add_assoc, htzl, List.cons_append, List.nil_append] using htr2
    have hsc' : tzScan (pre ++ utf8 (formatTime t.h t.mi t.s t.us .auto) ++ (if c = '-' then 45 else 43) :: utf8 tz)
        pre.length (pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length + 1 + (utf8 tz).length) =
        pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length := by
      simpa only [List.length_cons, List.append_assoc, Nat.add_assoc, Nat.add_comm 1 (utf8 tz).length] using hscan
    have htz_res : tzinfoFromIsoResults 1 ((if (if c = '-' then 45 else 43) = 45 then (-1 : Int) else 1) * (oh * 3600 + om * 60 + os))
        (ous * (if (if c = '-' then 45 else 43) = 45 then (-1 : Int) else 1)) = .ok (some off) := by
      have hsg_eq : (if (if c = '-' then (45 : Nat) else 43) = 45 then (-1 : Int) else 1) = if c = '-' then -1 else 1 := by
        rcases hc with rfl | rfl <;> decide
      rw [hsg_eq]; unfold tzinfoFromIsoResults; simp only [ite_true]
      by_cases h0 : off = 0
      · subst h0; have : oh = 0 ∧ om = 0 ∧ os = 0 ∧ ous = 0 := by rcases hc with rfl | rfl <;> simp at hsign <;> omega
        simp [this]
      · have htot : ((if c = '-' then (-1 : Int) else 1) * ((oh : Int) * 3600 + om * 60 + os) * 1000000 +
            ous * (if c = '-' then (-1 : Int) else 1)) = off := by
          rw [← hsign]; rcases hc with rfl | rfl <;> simp <;> omega
        have hnz : ¬ ((if c = '-' then (-1 : Int) else 1) * ((oh : Int) * 3600 + om * 60 + os) = 0 ∧
            ous * (if c = '-' then (-1 : Int) else 1) = 0) := fun ⟨a, b⟩ => by rw [a, b] at htot; omega
        simp only [hnz, ite_false, newDeltaNormC_eq, Int.zero_mul, Int.zero_add, htot]
        have ⟨hlo, hhi⟩ := hoff off htz
        have hmd : mkDeltaN off = .ok ⟨off / 86400000000, off / 1000000 % 86400, off % 1000000⟩ := by
          unfold mkDeltaN MAX_DELTA_DAYS; rw [ite_eq_left (by omega)]
        rw [hmd]; simp only [bind, Except.bind, Functor.map, Except.map, newTimezoneC, Delta.toUs]
        have htu : (off / 86400000000 * 86400 + off / 1000000 % 86400) * 1000000 + off % 1000000 = off := by omega
        simp only [htu, ite_eq_right h0,
          ite_eq_right (show ¬ (off / 86400000000 = -1 ∧ off / 1000000 % 86400 = 0 ∧ off % 1000000 < 1 ∨ off / 86400000000 < -1 ∨ off / 86400000000 ≥ 1) by omega)]
    rw [hu_eq, hlen, ← List.append_assoc]
    have hr' : parseHHMMSSFFC (pre ++ utf8 (formatTime t.h t.mi t.s t.us .auto) ++ (if c = '-' then 45 else 43) :: utf8 tz)
        pre.length (pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length) =
        { h := t.h, mi := t.mi, s := t.s, us := t.us, rv := 1 } := by
      simpa [hul, byteAt, hne0] using hr
    unfold parseIsoTimeC; simp only [← List.append_assoc, ← Nat.add_assoc, hsc', hr', show ¬ ((1 : Int) < 0) by decide, ite_false,
      show pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length ≠ pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length + 1 + (utf8 tz).length by omega]
    have hbp : byteAt (pre ++ utf8 (formatTime t.h t.mi t.s t.us .auto) ++ (if c = '-' then 45 else 43) :: utf8 tz)
        (pre.length + (utf8 (formatTime t.h t.mi t.s t.us .auto)).length) = if c = '-' then 45 else 43 := hbyte
    simp only [hbp, hnz90, ite_false, hr2, hck_o, ne_eq, not_true_eq_false, show ¬ ((0 : Int) < 0) by decide]
    exact ⟨by decide, trivial, trivial, trivial, trivial, htz_res⟩

private theorem parseIsoTimePy_fmt (t : TimeV) (hh : 0 ≤ t.h ∧ t.h ≤ 23) (hm : 0 ≤ t.mi ∧ t.mi ≤ 59)
    (hs : 0 ≤ t.s ∧ t.s ≤ 59) (hu : 0 ≤ t.us ∧ t.us ≤ 999999)
    (hoff : ∀ o, t.tz = some o → -86400000000 < o ∧ o < 86400000000) :
    parseIsoTimePy (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz) =
      .ok (t, false, false, none) := by
  have ⟨hta, htd, htl, htp, _⟩ := fmtTime_props t hh hm hs hu
  cases t with | mk th tmi ts tus ttz =>
  dsimp only at hh hm hs hu hoff hta htd htl htp ⊢
  cases htz : ttz with
  | none =>
    simp only [formatOffset, formatOffsetSep, List.append_nil]
    exact tz_pre _ hta htl htd th tmi ts tus htp (by omega)
  | some off =>
    obtain ⟨c, tz, oh, om, os, ous, hfmt, hc, hza, hzd, hzl, hoh, hom, hos, hous, hsign, htp_tz, _⟩ := fmtOff_props off (hoff off htz)
    rw [hfmt, tz_off _ tz c hc hta htl htd hza hzd hzl th tmi ts tus htp (by omega) oh om os ous htp_tz]
    have hck := checkTime_ok oh om os ous ⟨by omega, by omega⟩ ⟨by omega, by omega⟩ ⟨by omega, by omega⟩ ⟨by omega, by omega⟩
    by_cases hz : (oh : Int) = 0 ∧ (om : Int) = 0 ∧ (os : Int) = 0 ∧ (ous : Int) = 0
    · obtain ⟨h1, h2, h3, h4⟩ := hz
      have : off = 0 := by rw [← hsign, h1, h2, h3, h4]; simp
      simp [h1, h2, h3, h4, this]
    · simp only [hck, hsign]; split
      · rename_i h0; exfalso; exact hz ⟨by omega, by omega, by omega, by omega⟩
      · rfl

private theorem removePrefixT_fmt (t : TimeV) (hh : 0 ≤ t.h ∧ t.h ≤ 23) (_hm : 0 ≤ t.mi ∧ t.mi ≤ 59)
    (_hs : 0 ≤ t.s ∧ t.s ≤ 59) (_hu : 0 ≤ t.us ∧ t.us ≤ 999999) (suf : List Char) :
    removePrefixT (formatTime t.h t.mi t.s t.us .auto ++ suf) = formatTime t.h t.mi t.s t.us .auto ++ suf := by
  have h0 : (dc (t.h.toNat / 10)) ≠ 'T' := by
    intro h; have := congrArg Char.toNat h; rw [(dc_facts (t.h.toNat / 10) (by omega)).2.1] at this; simp at this; omega
  unfold formatTime; dsimp only
  split <;> simp [padInt_nat 2 t.h hh.1, pad2_eq t.h.toNat (by omega), removePrefixT, h0]

private theorem fmtFull_blen (t : TimeV) (hh : 0 ≤ t.h ∧ t.h ≤ 23) (hm : 0 ≤ t.mi ∧ t.mi ≤ 59)
    (hs : 0 ≤ t.s ∧ t.s ≤ 59) (hu : 0 ≤ t.us ∧ t.us ≤ 999999)
    (hoff : ∀ o, t.tz = some o → -86400000000 < o ∧ o < 86400000000) :
    (utf8 (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)).length =
      (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz).length := by
  have ⟨_, _, _, _, htc⟩ := fmtTime_props t hh hm hs hu
  cases htz' : t.tz with
  | none => simp [formatOffset, formatOffsetSep, (htc [] [] ⟨by decide, by decide, by decide⟩).2]
  | some o =>
    obtain ⟨c, tz, _, _, _, _, hf, hc, _, _, _, _, _, _, _, _, _, htzc⟩ := fmtOff_props o (hoff o htz')
    have hcl : (utf8Char c).length = 1 := by rcases hc with rfl | rfl <;> decide
    simp [hf, utf8_append, show utf8 (c :: tz) = utf8Char c ++ utf8 tz from rfl, (htc [] [] ⟨by decide, by decide, by decide⟩).2, hcl, (htzc []).1]; omega

theorem timeIsoformatRoundtrip_proven : TimeIsoformatRoundtrip := by
  intro t hh hm hs hu hoff
  have hck := checkTime_ok t.h t.mi t.s t.us hh hm hs hu
  constructor
  · unfold timeFromIsoPy; dsimp +zetaHave only
    rw [removePrefixT_fmt t hh hm hs hu, parseIsoTimePy_fmt t hh hm hs hu hoff]
    simp [hck, bind, Except.bind, pure, Except.pure]
  · unfold timeFromIsoC
    have hsuf_ne : byteAt (utf8 (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)) 0 ≠ 84 := by
      have hne : 48 + t.h.toNat / 10 ≠ 84 := by omega
      have hd0 := dc_is_utf8 (t.h.toNat / 10) (by omega)
      unfold formatTime; dsimp only
      by_cases hu0 : t.us ≠ 0 <;> simp [hu0, padInt_nat 2 t.h hh.1, pad2_eq t.h.toNat (by omega), utf8, hd0, byteAt, hne]
    have ⟨hrc, h1, h2, h3, h4, htz⟩ := parseIsoTimeC_fmt [] t hh hm hs hu hoff
    simp only [List.nil_append, List.length_nil, Nat.zero_add] at hrc h1 h2 h3 h4 htz
    have hblen := fmtFull_blen t hh hm hs hu hoff
    simp only [hsuf_ne, ite_false, hblen]
    simp only [show ¬ ((parseIsoTimeC (utf8 (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)) 0
      (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz).length).rv < 0) by omega, ite_false,
      h1, h2, h3, h4, show t.h ≠ 24 by omega, htz, hck, bind, Except.bind, pure, Except.pure]

theorem datetimeIsoformatRoundtrip_proven : DatetimeIsoformatRoundtrip := by
  intro y m d t hvd hh hm hs hu hoff
  have hv := hvd; rw [validDate_iff] at hv; unfold MINYEAR MAXYEAR at hv
  have hd_b := dimL_bounds (isLeap y) m ⟨hv.2.2.1, hv.2.2.2.1⟩
  have hdeq := dateIsoformat_eq y m d hvd
  have hckd := checkDate_ok y m d hvd
  have hckt := checkTime_ok t.h t.mi t.s t.us hh hm hs hu
  have htf := parseIsoTimePy_fmt t hh hm hs hu hoff
  have hdu : utf8 (dateIsoformat y m d) =
      [48 + y.toNat / 1000, 48 + y.toNat / 100 % 10, 48 + y.toNat / 10 % 10, 48 + y.toNat % 10, 45,
       48 + m.toNat / 10, 48 + m.toNat % 10, 45, 48 + d.toNat / 10, 48 + d.toNat % 10] := by
    rw [hdeq]; simp [utf8, udash_c, dc_is_utf8 (y.toNat / 1000) (by omega), dc_is_utf8 (y.toNat / 100 % 10) (by omega),
      dc_is_utf8 (y.toNat / 10 % 10) (by omega), dc_is_utf8 (y.toNat % 10) (by omega),
      dc_is_utf8 (m.toNat / 10) (by omega), dc_is_utf8 (m.toNat % 10) (by omega),
      dc_is_utf8 (d.toNat / 10) (by omega), dc_is_utf8 (d.toNat % 10) (by omega)]
  have hp_py := parseIsoDatePy_ext (y.toNat / 1000) (y.toNat / 100 % 10) (y.toNat / 10 % 10) (y.toNat % 10)
    (m.toNat / 10) (m.toNat % 10) (d.toNat / 10) (d.toNat % 10)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  rw [← hdeq] at hp_py
  have hye : ((y.toNat / 1000 * 1000 + y.toNat / 100 % 10 * 100 + y.toNat / 10 % 10 * 10 + y.toNat % 10 : Nat) : Int) = y := by omega
  have hme : ((m.toNat / 10 * 10 + m.toNat % 10 : Nat) : Int) = m := by omega
  have hde : ((d.toNat / 10 * 10 + d.toNat % 10 : Nat) : Int) = d := by omega
  rw [hye, hme, hde] at hp_py
  have ⟨_, _, htl, _, _⟩ := fmtTime_props t hh hm hs hu
  have hlen_s : ¬ (dateIsoformat y m d ++ ['T'] ++ (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)).length < 7 := by
    rw [hdeq]; simp
  constructor
  · unfold datetimeFromIsoPy
    have hsep : findSepPy (dateIsoformat y m d ++ ['T'] ++ (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)) = .ok 10 := by
      unfold findSepPy; rw [hdeq]; simp [charAt, (dc_ne' (m.toNat / 10) (by omega)).2.2.2.2.2.2,
        show dc (m.toNat / 10) ≠ 'W' from (dc_facts _ (by omega)).2.2.2.2.2.2.2.2.1]
    have hne_t : formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz ≠ [] := fun h => by
      have := congrArg List.length h; simp only [List.length_append, List.length_nil] at this; omega
    rw [List.append_assoc]
    simp only [hlen_s, ite_false, hsep, show (dateIsoformat y m d ++ ['T'] ++ (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)).take 10 = dateIsoformat y m d by rw [hdeq]; simp,
      show (dateIsoformat y m d ++ ['T'] ++ (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)).drop 11 = formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz by rw [hdeq]; simp,
      hp_py, hne_t, ite_true, htf, hckd, hckt, Bool.false_eq_true, ite_false, bind, Except.bind, pure, Except.pure]
    rw [ite_eq_left hne_t]
  · let full := dateIsoformat y m d ++ ['T'] ++ (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)
    rw [List.append_assoc]; change datetimeFromIsoC full = .ok ⟨y, m, d, t⟩; unfold datetimeFromIsoC
    have hblen_t := fmtFull_blen t hh hm hs hu hoff
    have hufull : utf8 full = (utf8 (dateIsoformat y m d) ++ [84]) ++ utf8 (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz) := by
      simp [full, utf8, utf8Char, List.append_assoc]
    have hsep_c : findSepC (utf8 full) = 10 := by
      rw [hufull, hdu]; unfold findSepC
      have hl : (utf8 (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)).length ≥ 2 := by rw [hblen_t]; simp; omega
      simp [byteAt, show 48 + m.toNat / 10 ≠ 87 by omega, show ¬ (10 + 1 + (utf8 (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz)).length = 7) by omega]
    have hpc : parseIsoDateC (utf8 full) 10 = .ok (y, m, d) := by
      rw [hufull, hdu, List.append_assoc]; unfold parseIsoDateC
      simp [parseDigitsC, byteAt,
        byte_dc (y.toNat / 1000) (by omega), byte_dc (y.toNat / 100 % 10) (by omega),
        byte_dc (y.toNat / 10 % 10) (by omega), byte_dc (y.toNat % 10) (by omega),
        byte_dc (m.toNat / 10) (by omega), byte_dc (m.toNat % 10) (by omega),
        byte_dc (d.toNat / 10) (by omega), byte_dc (d.toNat % 10) (by omega),
        show 48 + m.toNat / 10 ≠ 87 by omega]
      exact ⟨by omega, by omega, by omega⟩
    have ⟨hrc, h1, h2, h3, h4, htz⟩ := parseIsoTimeC_fmt (utf8 (dateIsoformat y m d) ++ [84]) t hh hm hs hu hoff
    have hpre_l : (utf8 (dateIsoformat y m d) ++ [84]).length = 11 := by rw [hdu]; rfl
    rw [hpre_l] at hrc h1 h2 h3 h4 htz
    have hlen_gt : ((utf8 full).length : Int) > 10 := by rw [hufull, List.length_append, hpre_l]; omega
    have hsk : utf8SkipC (byteAt (utf8 full) 10) = 1 := by rw [hufull, hdu]; simp [byteAt, utf8SkipC]
    have hdtlen : (((utf8 full).length : Int) - ((10 + 1 : Nat) : Int)).toNat = (formatTime t.h t.mi t.s t.us .auto ++ formatOffset t.tz).length := by
      rw [hufull, List.length_append, hpre_l, hblen_t]; omega
    simp only [show ¬ full.length < 7 from hlen_s, ite_false, hsep_c, show ¬ ((10 : Int) < 0) by decide, show (10 : Int).toNat = 10 by decide,
      hpc, hlen_gt, ite_true, hsk, hdtlen, show (10 : Nat) + 1 = 11 by decide]
    rw [hufull]
    simp only [show ¬ ((parseIsoTimeC _ 11 _).rv < 0) from Int.not_lt.2 hrc, ite_false, h1, h2, h3, h4,
      show t.h ≠ 24 by omega, false_and, htz, hckd, hckt, bind, Except.bind, pure, Except.pure]

end PyLean.Datetime
