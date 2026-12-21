import PyLean.TextLibs.BinasciiEq3
import PyLean.TextLibs.BinasciiA85
import PyLean.TextLibs.PathProps
import PyLean.TextLibs.CsvRoundTrip
import PyLean.TextLibs.DifflibTextProps

/-!
Proofs for Wave 9a-TextLibs `.open` entries:
- `textlibs-path-p-normpath-idempotent` (`Path.PosixNormpathIdempotent`)
- `textlibs-path-p-normpath-twin` (`Path.PosixNormpathTwin`)
- `textlibs-base64-a85-wrap-round-trip` (`Binascii.A85WrapRoundTripC`)
- `textlibs-csv-round-trip-any-quoting` (`Csv.CsvRoundTripAnyQuoting`)
- `textlibs-difflib-same-lines` (`Difflib.SameLinesNoDiff`)
-/

namespace PyLean.TextLibs.OpenProofs

set_option linter.unusedSimpArgs false
set_option linter.deprecated false

/-! ## 0. Small local list helpers -/

private theorem snoc_ind {α : Type} {motive : List α → Prop}
    (hnil : motive []) (hsnoc : ∀ xs x, motive xs → motive (xs ++ [x])) (l : List α) :
    motive l := by
  have h : ∀ r : List α, motive r.reverse := by
    intro r
    induction r with
    | nil => exact hnil
    | cons x xs ih =>
      simp only [List.reverse_cons]
      exact hsnoc xs.reverse x ih
  simpa using h l.reverse

private theorem splitOnPPrepend_append_sep (p : Nat → Bool) :
    ∀ (xs : List Nat) (acc r : List Nat),
      List.splitOnPPrepend p (xs ++ r) acc =
        match xs with
        | [] => List.splitOnPPrepend p r acc
        | _ => List.splitOnPPrepend p (xs ++ r) acc := by
  intro xs acc r
  cases xs <;> rfl

private theorem splitOnPPrepend_no_sep (p : Nat → Bool) :
    ∀ (xs acc : List Nat), (∀ x ∈ xs, p x = false) →
      List.splitOnPPrepend p xs acc = [acc.reverse ++ xs] := by
  intro xs
  induction xs with
  | nil =>
    intro acc _
    simp [List.splitOnPPrepend]
  | cons x xs ih =>
    intro acc hp
    have hx : p x = false := hp x (by simp)
    have hxs : ∀ y ∈ xs, p y = false := fun y hy => hp y (by simp [hy])
    simp only [List.splitOnPPrepend, hx, Bool.false_eq_true, ↓reduceIte]
    rw [ih (x :: acc) hxs]
    simp [List.reverse_cons, List.append_assoc]

private theorem splitOnPPrepend_append_cons (p : Nat → Bool) :
    ∀ (xs acc : List Nat) (sep : Nat) (r : List Nat),
      (∀ x ∈ xs, p x = false) → p sep = true →
      List.splitOnPPrepend p (xs ++ sep :: r) acc =
        (acc.reverse ++ xs) :: List.splitOnPPrepend p r [] := by
  intro xs
  induction xs with
  | nil =>
    intro acc sep r _ hs
    simp [List.splitOnPPrepend, hs]
  | cons x xs ih =>
    intro acc sep r hp hs
    have hx : p x = false := hp x (by simp)
    have hxs : ∀ y ∈ xs, p y = false := fun y hy => hp y (by simp [hy])
    simp only [List.cons_append, List.splitOnPPrepend, hx, Bool.false_eq_true, ↓reduceIte]
    rw [ih (x :: acc) sep r hxs hs]
    simp [List.reverse_cons, List.append_assoc]

private theorem splitOn_nil_eq (sep : Nat) : ([] : List Nat).splitOn sep = [[]] := by
  simp [List.splitOn, List.splitOnP, List.splitOnPPrepend]

private theorem splitOn_cons_sep (sep : Nat) (xs : List Nat) :
    (sep :: xs).splitOn sep = [] :: xs.splitOn sep := by
  have h := splitOnPPrepend_append_cons (fun x => x == sep) [] [] sep xs (by simp) (by simp)
  simpa only [List.nil_append, List.reverse_nil, List.splitOn, List.splitOnP] using h

private theorem splitOn_of_not_mem' {sep : Nat} {s : List Nat} (h : sep ∉ s) :
    s.splitOn sep = [s] := by
  unfold List.splitOn List.splitOnP
  rw [splitOnPPrepend_no_sep (fun x => x == sep) s [] (by
    intro x hx
    have : x ≠ sep := fun e => h (e ▸ hx)
    simp [this])]
  simp

private theorem splitOn_append_cons' {sep : Nat} {s r : List Nat} (h : sep ∉ s) :
    (s ++ sep :: r).splitOn sep = s :: r.splitOn sep := by
  unfold List.splitOn List.splitOnP
  rw [splitOnPPrepend_append_cons (fun x => x == sep) s [] sep r (by
    intro x hx
    have : x ≠ sep := fun e => h (e ▸ hx)
    simp [this]) (by simp)]
  simp

private theorem splitOnPPrepend_not_mem (p : Nat → Bool) :
    ∀ (xs acc : List Nat), (∀ y ∈ acc, p y = false) →
      ∀ c ∈ List.splitOnPPrepend p xs acc, ∀ y ∈ c, p y = false := by
  intro xs
  induction xs with
  | nil =>
    intro acc hacc c hc y hy
    simp only [List.splitOnPPrepend, List.mem_singleton] at hc
    subst hc
    exact hacc y (by simpa using hy)
  | cons x xs ih =>
    intro acc hacc c hc y hy
    simp only [List.splitOnPPrepend] at hc
    by_cases hx : p x = true
    · simp only [hx, ↓reduceIte, List.mem_cons] at hc
      rcases hc with rfl | hc
      · exact hacc y (by simpa using hy)
      · exact ih [] (by simp) c hc y hy
    · have hxf : p x = false := by cases h : p x <;> simp_all
      simp only [hxf, Bool.false_eq_true, ↓reduceIte] at hc
      exact ih (x :: acc) (by
        intro z hz
        rcases List.mem_cons.mp hz with rfl | hz
        · exact hxf
        · exact hacc z hz) c hc y hy

private theorem splitOn_not_mem' (s : List Nat) (sep : Nat) :
    ∀ c ∈ s.splitOn sep, sep ∉ c := by
  intro c hc hm
  have h := splitOnPPrepend_not_mem (fun x => x == sep) s [] (by simp) c hc sep hm
  simp at h

private theorem takeWhile_dropWhile_props (s : List Nat) (hs : ∀ h, s.head? = some h → h ≠ 47) :
    let comp := s.takeWhile (· != 47)
    let tail := s.dropWhile (· != 47)
    s = comp ++ tail ∧
    47 ∉ comp ∧
    (s ≠ [] → comp ≠ []) ∧
    (tail = [] ∨ ∃ r, tail = 47 :: r) := by
  intro comp tail
  have h1 : s = comp ++ tail := (List.takeWhile_append_dropWhile (p := (· != 47)) (l := s)).symm
  have h2 : 47 ∉ comp := by
    have : ∀ l : List Nat, 47 ∉ l.takeWhile (· != 47) := by
      intro l
      induction l with
      | nil => simp
      | cons x xs ih =>
        by_cases hx : x = 47
        · subst hx; simp [List.takeWhile]
        · simp only [List.takeWhile, show (x != 47) = true by simp [hx], ↓reduceIte, List.mem_cons, not_or]; exact ⟨fun e => hx e.symm, ih⟩
    exact this s
  have h3 : s ≠ [] → comp ≠ [] := by
    intro hne
    cases s with
    | nil => exact absurd rfl hne
    | cons x xs =>
      have hx : x ≠ 47 := hs x rfl
      show (x :: xs).takeWhile (· != 47) ≠ []
      simp only [List.takeWhile, show (x != 47) = true by simp [hx], ↓reduceIte]
      exact List.cons_ne_nil _ _
  have h4 : tail = [] ∨ ∃ r, tail = 47 :: r := by
    have : ∀ l : List Nat, l.dropWhile (· != 47) = [] ∨ ∃ r, l.dropWhile (· != 47) = 47 :: r := by
      intro l
      induction l with
      | nil => left; simp
      | cons x xs ih =>
        by_cases hx : x = 47
        · subst hx; right; exact ⟨xs, by simp [List.dropWhile]⟩
        · simpa [List.dropWhile, show (x != 47) = true by simp [hx]] using ih
    exact this s
  exact ⟨h1, h2, h3, h4⟩

private theorem takeWhile_cons_ne (c : Nat) (r : List Nat) (hc : c ≠ 47) :
    (c :: r).takeWhile (· != 47) = c :: r.takeWhile (· != 47) := by
  simp [List.takeWhile, show (c != 47) = true by simp [hc]]

private theorem dropWhile_cons_ne (c : Nat) (r : List Nat) (hc : c ≠ 47) :
    (c :: r).dropWhile (· != 47) = r.dropWhile (· != 47) := by
  simp [List.dropWhile, show (c != 47) = true by simp [hc]]


private theorem getLast?_append_ne {α : Type} (xs ys : List α) (h : ys ≠ []) :
    (xs ++ ys).getLast? = ys.getLast? := by
  induction xs with
  | nil => simp
  | cons a as ih =>
    have hne : as ++ ys ≠ [] := by intro e; exact h (by cases as <;> simp_all)
    rw [List.cons_append, List.getLast?_cons_of_ne_nil hne]
    exact ih

private theorem intercalate_append_singleton (sep : Nat) (xs : List (List Nat)) (x : List Nat)
    (hne : xs ≠ []) :
    List.intercalate [sep] (xs ++ [x]) = List.intercalate [sep] xs ++ sep :: x := by
  cases xs with
  | nil => exact absurd rfl hne
  | cons a as =>
    induction as generalizing a with
    | nil => simp [List.intercalate]
    | cons b bs ih =>
      simp only [List.cons_append, List.intercalate_cons_cons]
      have := ih b (by simp)
      simp only [List.cons_append] at this
      rw [this]
      simp [List.append_assoc]

/-! ## 1. `posixpath.normpath` idempotence and C/Python twin -/

section Path

open PyLean.TextLibs.Path

private def normStep (root : List Nat) (acc : List (List Nat)) (c : List Nat) : List (List Nat) :=
  if c.isEmpty || c == [46] then acc
  else if c != [46, 46] || (root.isEmpty && acc.isEmpty) ||
      (!acc.isEmpty && acc.getLast? == some [46, 46]) then acc ++ [c]
  else if !acc.isEmpty then acc.dropLast
  else acc

private theorem normpathPy_eq (p : List Nat) (hp : p.isEmpty = false) :
    normpathPy p =
      let root := (splitrootP p).2.1
      let rest := (splitrootP p).2.2
      let out := root ++ List.intercalate [47] ((rest.splitOn 47).foldl (normStep root) [])
      if out.isEmpty then [46] else out := by
  unfold normpathPy
  rw [if_neg (by simp [hp])]
  rfl

private def ValidRoot (root : List Nat) : Prop :=
  root = [] ∨ root = [47] ∨ root = [47, 47]

private theorem splitrootP_valid (p : List Nat) : ValidRoot (splitrootP p).2.1 := by
  unfold splitrootP ValidRoot
  split <;> simp

private def NormAcc (root : List Nat) (acc : List (List Nat)) : Prop :=
  (∀ c ∈ acc, c ≠ [] ∧ c ≠ [46] ∧ 47 ∉ c) ∧
  (∀ i (hi : i < acc.length), acc[i] = [46, 46] →
    root.isEmpty = true ∧ ∀ j (hj : j < i), acc[j] = [46, 46])

private theorem normAcc_nil (root : List Nat) : NormAcc root [] :=
  ⟨by simp, by intro i hi; cases hi⟩

private theorem normStep_preserves (root : List Nat) {acc : List (List Nat)} {c : List Nat}
    (ha : NormAcc root acc) (hc : 47 ∉ c) :
    NormAcc root (normStep root acc c) := by
  unfold normStep
  split
  · exact ha
  · rename_i hne
    have hc1 : c ≠ [] := by intro h; apply hne; simp [h]
    have hc2 : c ≠ [46] := by intro h; apply hne; simp [h]
    split
    · rename_i hcond
      refine ⟨?_, ?_⟩
      · intro x hx
        rcases List.mem_append.mp hx with h | h
        · exact ha.1 x h
        · simp only [List.mem_singleton] at h
          subst h; exact ⟨hc1, hc2, hc⟩
      · intro i hi heq
        simp only [List.length_append, List.length_singleton] at hi
        by_cases hlt : i < acc.length
        · rw [List.getElem_append_left hlt] at heq
          obtain ⟨hr, hall⟩ := ha.2 i hlt heq
          refine ⟨hr, fun j hj => ?_⟩
          rw [List.getElem_append_left (by omega)]
          exact hall j hj
        · have hieq : i = acc.length := by omega
          subst hieq
          rw [List.getElem_append_right (Nat.le_refl _)] at heq
          simp only [Nat.sub_self, List.getElem_singleton] at heq
          have hcond' : (root.isEmpty = true ∧ acc.isEmpty = true) ∨
              (acc.isEmpty = false ∧ acc.getLast? = some [46, 46]) := by
            simp only [heq, bne_self_eq_false, Bool.false_or, Bool.or_eq_true, Bool.and_eq_true,
              Bool.not_eq_true', beq_iff_eq] at hcond
            exact hcond
          rcases hcond' with ⟨hr, he⟩ | ⟨hne', hl⟩
          · have : acc = [] := List.isEmpty_iff.mp he
            subst this
            exact ⟨hr, fun j hj => absurd hj (by simp)⟩
          · have hpos : 0 < acc.length := by
              cases acc with
              | nil => simp at hne'
              | cons _ _ => simp
            have hlast : acc[acc.length - 1]'(by omega) = [46, 46] := by
              rw [List.getLast?_eq_getElem?] at hl
              rw [List.getElem?_eq_getElem (by omega)] at hl
              exact Option.some.inj hl
            obtain ⟨hr, hall⟩ := ha.2 (acc.length - 1) (by omega) hlast
            refine ⟨hr, fun j hj => ?_⟩
            rw [List.getElem_append_left hj]
            by_cases hjl : j = acc.length - 1
            · subst hjl; exact hlast
            · exact hall j (by omega)
    · split
      · refine ⟨fun x hx => ha.1 x (List.dropLast_sublist acc |>.subset hx), ?_⟩
        intro i hi heq
        have hlt : i < acc.length := by simp only [List.length_dropLast] at hi; omega
        rw [List.getElem_dropLast] at heq
        obtain ⟨hr, hall⟩ := ha.2 i hlt heq
        exact ⟨hr, fun j hj => by rw [List.getElem_dropLast]; exact hall j hj⟩
      · exact ha

private theorem foldl_normStep_acc (root : List Nat) (cs : List (List Nat))
    (hcs : ∀ c ∈ cs, 47 ∉ c) {acc : List (List Nat)} (ha : NormAcc root acc) :
    NormAcc root (cs.foldl (normStep root) acc) := by
  induction cs generalizing acc with
  | nil => exact ha
  | cons c cs ih =>
    simp only [List.foldl_cons]
    exact ih (fun x hx => hcs x (by simp [hx])) (normStep_preserves root ha (hcs c (by simp)))

private theorem normStep_idemp (root : List Nat) (acc : List (List Nat)) (c : List Nat)
    (hacc : NormAcc root (acc ++ [c])) :
    normStep root acc c = acc ++ [c] := by
  have hc := hacc.1 c (by simp)
  have hne : (c.isEmpty || c == [46]) = false := by
    cases c with
    | nil => exact absurd rfl hc.1
    | cons x xs =>
      simp only [List.isEmpty_cons, Bool.false_or, beq_eq_false_iff_ne, ne_eq]
      exact hc.2.1
  unfold normStep
  rw [if_neg (by simp [hne])]
  by_cases hdd : c = [46, 46]
  · have hlast := hacc.2 acc.length (by simp) (by simp [hdd])
    have hr : root.isEmpty = true := hlast.1
    cases acc with
    | nil => simp [hr]
    | cons a as =>
      have : (a :: as).getLast? = some [46, 46] := by
        rw [List.getLast?_eq_getElem?]
        have hlen : (a :: as).length - 1 < (a :: as).length := by simp
        rw [List.getElem?_eq_getElem hlen]
        have := hlast.2 ((a :: as).length - 1) (by simp)
        rw [List.getElem_append_left hlen] at this
        simpa using this
      simp [this]
  · simp [hdd]

private theorem normAcc_append_left (root : List Nat) (acc : List (List Nat)) (c : List Nat)
    (h : NormAcc root (acc ++ [c])) : NormAcc root acc := by
  refine ⟨fun x hx => h.1 x (List.mem_append_left _ hx), ?_⟩
  intro i hi heq
  have := h.2 i (by simp; omega) (by rw [List.getElem_append_left hi]; exact heq)
  exact ⟨this.1, fun j hj => by
    have := this.2 j hj
    rwa [List.getElem_append_left (by omega)] at this⟩

private theorem foldl_normStep_self (root : List Nat) (acc : List (List Nat))
    (ha : NormAcc root acc) : acc.foldl (normStep root) [] = acc := by
  revert ha
  refine snoc_ind (motive := fun l => NormAcc root l → l.foldl (normStep root) [] = l)
    (by intro _; rfl) ?_ acc
  intro xs x ih h
  rw [List.foldl_append, List.foldl_cons, List.foldl_nil, ih (normAcc_append_left root xs x h)]
  exact normStep_idemp root xs x h

private theorem splitOn_intercalate (sep : Nat) :
    ∀ (acc : List (List Nat)), acc ≠ [] → (∀ c ∈ acc, sep ∉ c) →
      (List.intercalate [sep] acc).splitOn sep = acc := by
  intro acc
  induction acc with
  | nil => intro h; exact absurd rfl h
  | cons c cs ih =>
    intro _ hns
    have hc : sep ∉ c := hns c (by simp)
    cases cs with
    | nil =>
      simp only [List.intercalate_singleton]
      exact splitOn_of_not_mem' hc
    | cons d ds =>
      have heq : List.intercalate [sep] (c :: d :: ds) = c ++ sep :: List.intercalate [sep] (d :: ds) := by
        simp [List.intercalate]
      rw [heq, splitOn_append_cons' hc, ih (by simp) (fun x hx => hns x (by simp [hx]))]

private theorem splitrootP_intercalate (root : List Nat) (acc : List (List Nat))
    (hr : ValidRoot root) (ha : ∀ c ∈ acc, c ≠ [] ∧ 47 ∉ c) :
    splitrootP (root ++ List.intercalate [47] acc) =
      ([], root, List.intercalate [47] acc) := by
  have hhead : ∀ x xs, List.intercalate [47] acc = x :: xs → x ≠ 47 := by
    intro x xs ht
    cases acc with
    | nil => simp at ht
    | cons c cs =>
      have hc := ha c (by simp)
      cases c with
      | nil => exact absurd rfl hc.1
      | cons a as =>
        have ha47 : a ≠ 47 := fun e => hc.2 (by simp [e])
        cases cs <;> simp [List.intercalate] at ht <;> (rcases ht with ⟨rfl, _⟩; exact ha47)
  rcases hr with rfl | rfl | rfl
  · simp only [List.nil_append]
    cases ht : List.intercalate [47] acc with
    | nil => rfl
    | cons x xs =>
      have hx := hhead x xs ht
      simp [splitrootP, hx]
  · simp only [List.singleton_append]
    cases ht : List.intercalate [47] acc with
    | nil => rfl
    | cons x xs =>
      have hx := hhead x xs ht
      simp [splitrootP, hx]
  · simp only [List.cons_append, List.nil_append]
    cases ht : List.intercalate [47] acc with
    | nil => rfl
    | cons x xs =>
      have hx := hhead x xs ht
      simp [splitrootP, hx]

theorem posixNormpathIdempotent_proven : PosixNormpathIdempotent := by
  intro p
  by_cases hp : p.isEmpty = true
  · simp only [normpathPy, hp, ite_true]
    decide +kernel
  · have hpf : p.isEmpty = false := by simpa using hp
    rw [normpathPy_eq p hpf]
    dsimp only
    have hrv : ValidRoot (splitrootP p).2.1 := splitrootP_valid p
    let root := (splitrootP p).2.1
    let rest := (splitrootP p).2.2
    let acc := (rest.splitOn 47).foldl (normStep root) []
    have hacc : NormAcc root acc :=
      foldl_normStep_acc root (rest.splitOn 47) (splitOn_not_mem' rest 47) (normAcc_nil root)
    by_cases hemp : (root ++ List.intercalate [47] acc).isEmpty = true
    · rw [if_pos hemp]
      decide +kernel
    · have hne : (root ++ List.intercalate [47] acc).isEmpty = false := by simpa using hemp
      rw [if_neg hemp]
      rw [normpathPy_eq _ hne]
      dsimp only
      have hsr := splitrootP_intercalate root acc hrv (fun c hc => ⟨(hacc.1 c hc).1, (hacc.1 c hc).2.2⟩)
      rw [hsr]
      dsimp only
      rw [show (rest.splitOn 47).foldl (normStep root) [] = acc from rfl]
      cases hacc_eq : acc with
      | nil =>
        have hrne : root ≠ [] := by intro hr0; rw [hacc_eq, hr0] at hne; simp at hne
        simp only [List.intercalate_nil, List.append_nil, splitOn_nil_eq, List.foldl_cons, List.foldl_nil]
        have : normStep root [] [] = [] := rfl
        rw [this, List.intercalate_nil, List.append_nil]
        rw [if_neg (by intro e; exact hrne (List.isEmpty_iff.mp e))]
      | cons c cs =>
        rw [hacc_eq] at hacc hemp
        have hsp := splitOn_intercalate 47 (c :: cs) (by simp) (fun x hx => (hacc.1 x hx).2.2)
        rw [hsp, foldl_normStep_self root (c :: cs) hacc, if_neg hemp]

/-! ### `PosixNormpathTwin` -/

private def bufOf (root : List Nat) (acc : List (List Nat)) : List Nat :=
  root ++ List.intercalate [47] acc

private def cOut (root : List Nat) (acc : List (List Nat)) : List Nat :=
  if acc.isEmpty then root else bufOf root acc ++ [47]

private theorem intercalate_not_mem_last (sep : Nat) (acc : List (List Nat)) (hne : acc ≠ [])
    (ha : ∀ c ∈ acc, c ≠ [] ∧ sep ∉ c) :
    (List.intercalate [sep] acc).getLast? ≠ some sep := by
  revert hne ha
  refine snoc_ind (motive := fun l => l ≠ [] → (∀ c ∈ l, c ≠ [] ∧ sep ∉ c) →
    (List.intercalate [sep] l).getLast? ≠ some sep) (by intro h; exact absurd rfl h) ?_ acc
  intro xs x _ _ ha
  have hx := ha x (by simp)
  cases xs with
  | nil =>
    simp only [List.nil_append, List.intercalate_singleton]
    rw [List.getLast?_eq_some_getLast hx.1]
    intro e
    exact hx.2 (by rw [← Option.some.inj e]; exact List.getLast_mem hx.1)
  | cons a as =>
    rw [intercalate_append_singleton sep (a :: as) x (by simp)]
    rw [getLast?_append_ne _ _ (List.cons_ne_nil _ _)]
    rw [List.getLast?_cons_of_ne_nil hx.1]
    rw [List.getLast?_eq_some_getLast hx.1]
    intro e
    exact hx.2 (by rw [← Option.some.inj e]; exact List.getLast_mem hx.1)

private theorem cTrim_go_stop (out : List Nat) (m : Nat) :
    ∀ (f i : Nat), i ≤ out.length → (i - 1 = m ∨ out.getD (i - 1) 0 ≠ 47) →
      cTrim.go out m f i = i := by
  intro f
  cases f with
  | zero => intro i _ _; rfl
  | succ f =>
    intro i _ h
    simp only [cTrim.go]
    split
    · rename_i hc
      simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq] at hc
      rcases h with h1 | h2
      · exact absurd h1 hc.1
      · exact absurd hc.2 h2
    · rfl

private theorem bufOf_len_gt_m (root : List Nat) (c : List Nat) (cs : List (List Nat))
    (hr : ValidRoot root) (hc : c ≠ []) :
    (if root.isEmpty then 0 else root.length - 1) < (bufOf root (c :: cs)).length := by
  have hne : (List.intercalate [47] (c :: cs)).length ≥ 1 := by
    cases cs with
    | nil => simp only [List.intercalate_singleton]; exact List.length_pos_iff.mpr hc
    | cons d ds => rw [List.intercalate_cons_cons]; simp; omega
  rcases hr with rfl | rfl | rfl <;>
    simp only [bufOf, List.isEmpty_nil, List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte,
      List.length_nil, List.length_cons, List.length_append] <;> (try change _ ≥ 1 at hne) <;> omega

private theorem bufOf_last_ne_sep (root : List Nat) (c : List Nat) (cs : List (List Nat))
    (hr : ValidRoot root) (ha : NormAcc root (c :: cs)) :
    let b := bufOf root (c :: cs)
    b.getD (b.length - 1) 0 ≠ 47 := by
  intro b
  have hblen := bufOf_len_gt_m root c cs hr (ha.1 c (by simp)).1
  have hnl := intercalate_not_mem_last 47 (c :: cs) (by simp)
    (fun x hx => ⟨(ha.1 x hx).1, (ha.1 x hx).2.2⟩)
  have hne_i : List.intercalate [47] (c :: cs) ≠ [] := by
    cases cs with
    | nil => simpa [List.intercalate] using (ha.1 c (by simp)).1
    | cons d ds => simp [List.intercalate]
  have hlb : b.getLast? = (List.intercalate [47] (c :: cs)).getLast? :=
    getLast?_append_ne root _ hne_i
  have hpos : 0 < b.length := by change _ < b.length at hblen; omega
  intro e
  have hget : b[b.length - 1]'(by omega) = 47 := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by omega)] at e
    simpa using e
  have : b.getLast? = some 47 := by
    rw [List.getLast?_eq_getElem?, List.getElem?_eq_getElem (by omega), hget]
  exact hnl (hlb.symm.trans this)

private theorem cTrim_cOut (root : List Nat) (acc : List (List Nat))
    (hr : ValidRoot root) (ha : NormAcc root acc) :
    cTrim (cOut root acc) (if root.isEmpty then 0 else root.length - 1) = bufOf root acc := by
  cases acc with
  | nil =>
    simp only [cOut, List.isEmpty_nil, ↓reduceIte, bufOf, List.intercalate_nil, List.append_nil]
    rcases hr with rfl | rfl | rfl
    · decide +kernel
    · decide +kernel
    · decide +kernel
  | cons c cs =>
    let m := if root.isEmpty then 0 else root.length - 1
    let b := bufOf root (c :: cs)
    have hblen : m < b.length := bufOf_len_gt_m root c cs hr (ha.1 c (by simp)).1
    have hlast : b.getD (b.length - 1) 0 ≠ 47 := bufOf_last_ne_sep root c cs hr ha
    have hcOut : cOut root (c :: cs) = b ++ [47] := rfl
    rw [hcOut]
    unfold cTrim
    have hbl : (b ++ [47]).length = b.length + 1 := by simp
    rw [if_pos (by rw [hbl]; simp only [bne_iff_ne]; omega)]
    change (b ++ [47]).take (cTrim.go (b ++ [47]) m (b ++ [47]).length (b ++ [47]).length) = b
    rw [hbl]
    rw [cTrim.go]
    have hstep : ((b.length + 1 - 1 != m) && ((b ++ [47]).getD (b.length + 1 - 1) 0 == 47)) = true := by
      simp only [Nat.add_sub_cancel, Bool.and_eq_true, bne_iff_ne, beq_iff_eq]
      exact ⟨by omega, by simp [List.getD_eq_getElem?_getD]⟩
    rw [if_pos hstep, Nat.add_sub_cancel]
    have hstop : cTrim.go (b ++ [47]) m b.length b.length = b.length := by
      apply cTrim_go_stop (b ++ [47]) m b.length b.length (by simp)
      right
      rw [List.getD_eq_getElem?_getD, List.getElem?_append_left (by omega),
        ← List.getD_eq_getElem?_getD]
      exact hlast
    rw [hstop]
    simp

private theorem cTrim_bufOf (root : List Nat) (acc : List (List Nat))
    (hr : ValidRoot root) (ha : NormAcc root acc) :
    cTrim (bufOf root acc) (if root.isEmpty then 0 else root.length - 1) = bufOf root acc := by
  cases acc with
  | nil =>
    have := cTrim_cOut root [] hr ha
    simpa [cOut, bufOf] using this
  | cons c cs =>
    let m := if root.isEmpty then 0 else root.length - 1
    let b := bufOf root (c :: cs)
    have hblen : m < b.length := bufOf_len_gt_m root c cs hr (ha.1 c (by simp)).1
    have hlast : b.getD (b.length - 1) 0 ≠ 47 := bufOf_last_ne_sep root c cs hr ha
    unfold cTrim
    rw [if_pos (by show (b.length != m) = true; simp only [bne_iff_ne]; omega)]
    change b.take (cTrim.go b m b.length b.length) = b
    rw [cTrim_go_stop b m b.length b.length (Nat.le_refl _) (.inr hlast)]
    exact List.take_length

private theorem backScan_first_step_ne (out : List Nat) (m f i : Nat)
    (hm : i ≠ m) (h : out.getD (i - 1) 0 ≠ 47) :
    backScan.first out m (f + 1) i = i - 1 := by
  unfold backScan.first
  simp only [beq_iff_eq, hm, ↓reduceIte]
  rw [if_neg (by intro e; apply h; simpa [List.getD_eq_getElem?_getD] using e)]

private theorem backScan_second_no_sep (out : List Nat) (m : Nat) :
    ∀ (k f i : Nat), k ≤ f → k ≤ i → m ≤ i - k →
      (∀ t, t < k → out.getD (i - 1 - t) 0 ≠ 47) →
      (i - k = m ∨ out.getD (i - k - 1) 0 = 47) →
      backScan.second out m f i = i - k := by
  intro k
  induction k with
  | zero =>
    intro f i _ _ _ _ hstop
    cases f with
    | zero => simp [backScan.second]
    | succ f =>
      unfold backScan.second
      simp only [Nat.sub_zero] at hstop ⊢
      rcases hstop with rfl | hstop
      · simp
      · rw [if_neg (by simp only [List.getD_eq_getElem?_getD] at hstop; simp [hstop])]
  | succ k ih =>
    intro f i hk hki hm hno hstop
    cases f with
    | zero => exact absurd hk (Nat.not_succ_le_zero _)
    | succ f =>
      unfold backScan.second
      have hne : i ≠ m := by omega
      have hch : out.getD (i - 1) 0 ≠ 47 := by simpa using hno 0 (Nat.zero_lt_succ k)
      have hcond : (i != m && out.getD (i - 1) 0 != 47) = true := by
        simp only [Bool.and_eq_true, bne_iff_ne, ne_eq]
        exact ⟨hne, hch⟩
      rw [if_pos hcond]
      have hfk : k ≤ f := Nat.le_of_succ_le_succ hk
      have hmk : m ≤ i - 1 - k := by
        have h1 : i - 1 - k = i - (k + 1) := by rw [Nat.sub_sub, Nat.add_comm]
        rw [h1]; exact hm
      have := ih f (i - 1) hfk (by omega) hmk
        (fun t ht => by
          have := hno (t + 1) (Nat.succ_lt_succ ht)
          rwa [show i - 1 - (t + 1) = i - 1 - 1 - t by omega] at this)
        (by rwa [show i - 1 - k = i - (k + 1) by omega])
      rwa [show i - 1 - k = i - (k + 1) by omega] at this

private theorem backScan_cOut (root : List Nat) (acc : List (List Nat))
    (hr : ValidRoot root) (ha : NormAcc root acc) :
    let m := if root.isEmpty then 0 else root.length - 1
    let out := cOut root acc
    let p3 := backScan out m
    let prevUp := out.getD p3 0 == 46 && out.getD (p3 + 1) 0 == 46 && out.getD (p3 + 2) 0 == 47
    (acc = [] → out.length = m ∨ out.getD p3 0 = 47 ∧ out.take (p3 + 1) = root) ∧
    (acc ≠ [] →
      (prevUp = true ↔ acc.getLast? = some [46, 46]) ∧
      out.length ≠ m ∧
      (prevUp = false → out.getD p3 0 ≠ 47 ∧ out.take p3 = cOut root acc.dropLast)) := by
  intro m out p3 prevUp
  constructor
  · intro hnil
    subst hnil
    rcases hr with rfl | rfl | rfl
    · left; rfl
    · right; decide +kernel
    · right; decide +kernel
  · intro hne
    have hmain : ∀ l, l ≠ [] → NormAcc root l →
        let o := cOut root l
        let q := backScan o m
        let pu := o.getD q 0 == 46 && o.getD (q + 1) 0 == 46 && o.getD (q + 2) 0 == 47
        (pu = true ↔ l.getLast? = some [46, 46]) ∧
        o.length ≠ m ∧
        (pu = false → o.getD q 0 ≠ 47 ∧ o.take q = cOut root l.dropLast) := by
      intro l
      refine snoc_ind (motive := fun l => l ≠ [] → NormAcc root l →
        let o := cOut root l
        let q := backScan o m
        let pu := o.getD q 0 == 46 && o.getD (q + 1) 0 == 46 && o.getD (q + 2) 0 == 47
        (pu = true ↔ l.getLast? = some [46, 46]) ∧
        o.length ≠ m ∧
        (pu = false → o.getD q 0 ≠ 47 ∧ o.take q = cOut root l.dropLast))
        (by intro h; exact absurd rfl h) ?_ l
      intro xs x _ _ hxa
      have hx := hxa.1 x (by simp)
      have hxpos : 0 < x.length := List.length_pos_iff.mpr hx.1
      have hxno : ∀ t, t < x.length → x.getD t 0 ≠ 47 := by
        intro t ht e
        apply hx.2.2
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem ht] at e
        simp only [Option.getD_some] at e
        rw [← e]; exact List.getElem_mem ht
      have hlen_m : (cOut root (xs ++ [x])).length ≠ m := by
        rcases hr with rfl | rfl | rfl <;>
          simp only [cOut, List.isEmpty_eq_false_iff.mpr (by simp : xs ++ [x] ≠ []),
            Bool.false_eq_true, ↓reduceIte, bufOf, List.length_append, List.length_singleton,
            List.length_nil, m, List.isEmpty_nil, List.isEmpty_cons] <;> omega
      have hsplit_out : cOut root (xs ++ [x]) = cOut root xs ++ x ++ [47] := by
        simp only [cOut, List.isEmpty_eq_false_iff.mpr (by simp : xs ++ [x] ≠ []),
          Bool.false_eq_true, ↓reduceIte, bufOf]
        cases xs with
        | nil => simp [List.intercalate, List.append_assoc]
        | cons a as =>
          rw [intercalate_append_singleton 47 (a :: as) x (by simp)]
          simp [List.append_assoc]
      let pref := cOut root xs
      have hpref_m : m ≤ pref.length := by
        cases xs with
        | nil => rcases hr with rfl | rfl | rfl <;> simp [pref, cOut, m]
        | cons a as => rcases hr with rfl | rfl | rfl <;> simp [pref, cOut, bufOf, m]
      have hpref_stop : pref.length = m ∨ pref.getD (pref.length - 1) 0 = 47 := by
        cases xs with
        | nil =>
          rcases hr with rfl | rfl | rfl
          · left; rfl
          · right; decide +kernel
          · right; decide +kernel
        | cons a as =>
          right
          simp only [pref, cOut, List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte,
            List.length_append, List.length_singleton, Nat.add_sub_cancel,
            List.getD_eq_getElem?_getD, List.getElem?_append_right (Nat.le_refl _),
            Nat.sub_self, List.getElem?_singleton, Option.getD_some]
      have hq_eq : backScan (cOut root (xs ++ [x])) m = pref.length := by
        unfold backScan
        have hlen_o : (cOut root (xs ++ [x])).length = pref.length + x.length + 1 := by
          rw [hsplit_out, List.length_append, List.length_append, List.length_singleton]
        have hpl : (pref ++ x).length = pref.length + x.length := List.length_append
        have hget_x : ∀ t, t < x.length → (cOut root (xs ++ [x])).getD (pref.length + t) 0 = x.getD t 0 := by
          intro t ht
          rw [hsplit_out, List.getD_eq_getElem?_getD,
            List.getElem?_append_left (by rw [hpl]; omega),
            List.getElem?_append_right (Nat.le_add_right _ _),
            Nat.add_sub_cancel_left, ← List.getD_eq_getElem?_getD]
        have hget_p : ∀ t, t < pref.length → (cOut root (xs ++ [x])).getD t 0 = pref.getD t 0 := by
          intro t ht
          rw [hsplit_out, List.getD_eq_getElem?_getD,
            List.getElem?_append_left (by rw [hpl]; omega),
            List.getElem?_append_left ht, ← List.getD_eq_getElem?_getD]
        have hget_end : (cOut root (xs ++ [x])).getD (pref.length + x.length) 0 = 47 := by
          rw [hsplit_out, List.getD_eq_getElem?_getD, ← hpl,
            List.getElem?_append_right (Nat.le_refl _), Nat.sub_self]
          rfl
        have hf1 : backScan.first (cOut root (xs ++ [x])) m (cOut root (xs ++ [x])).length (cOut root (xs ++ [x])).length =
            pref.length + x.length - 1 := by
          have hlen_o' : (cOut root (xs ++ [x])).length = (pref.length + x.length - 1) + 2 := by omega
          rw [hlen_o']
          unfold backScan.first
          have hsub1 : (pref.length + x.length - 1) + 2 - 1 = pref.length + x.length := by omega
          rw [if_neg (by simp only [beq_iff_eq]; omega), hsub1,
            if_pos (by simp only [List.getD_eq_getElem?_getD] at hget_end; simp [hget_end])]
          apply backScan_first_step_ne _ m (pref.length + x.length - 1) (pref.length + x.length) (by omega)
          have heq_idx : pref.length + x.length - 1 = pref.length + (x.length - 1) := by omega
          rw [heq_idx, hget_x (x.length - 1) (by omega)]
          exact hxno (x.length - 1) (by omega)
        rw [hf1]
        have hs := backScan_second_no_sep (cOut root (xs ++ [x])) m (x.length - 1)
          (cOut root (xs ++ [x])).length (pref.length + x.length - 1)
          (by omega) (by omega) (by omega)
          (fun t ht => by
            have heq_idx : pref.length + x.length - 1 - 1 - t = pref.length + (x.length - 2 - t) := by omega
            rw [heq_idx, hget_x (x.length - 2 - t) (by omega)]
            exact hxno (x.length - 2 - t) (by omega))
          (by
            rw [show pref.length + x.length - 1 - (x.length - 1) = pref.length by omega]
            rcases hpref_stop with h | h
            · left; exact h
            · right
              have hpp : 0 < pref.length := by
                cases xs with
                | nil => rcases hr with rfl | rfl | rfl <;> simp [pref, cOut] at h ⊢
                | cons a as => simp [pref, cOut]
              rw [hget_p (pref.length - 1) (by omega)]
              exact h)
        rwa [show pref.length + x.length - 1 - (x.length - 1) = pref.length by omega] at hs
      have hget_at : ∀ t, (cOut root (xs ++ [x])).getD (pref.length + t) 0 = (x ++ [47]).getD t 0 := by
        intro t
        rw [hsplit_out, List.append_assoc, List.getD_eq_getElem?_getD,
          List.getElem?_append_right (Nat.le_add_right _ _),
          Nat.add_sub_cancel_left, ← List.getD_eq_getElem?_getD]
      have hprev_iff :
          ((cOut root (xs ++ [x])).getD (backScan (cOut root (xs ++ [x])) m) 0 == 46 &&
            (cOut root (xs ++ [x])).getD (backScan (cOut root (xs ++ [x])) m + 1) 0 == 46 &&
            (cOut root (xs ++ [x])).getD (backScan (cOut root (xs ++ [x])) m + 2) 0 == 47) = true ↔
          x = [46, 46] := by
        rw [hq_eq]
        have g0 := hget_at 0; simp only [Nat.add_zero] at g0
        rw [g0, hget_at 1, hget_at 2]
        constructor
        · intro h
          simp only [Bool.and_eq_true, beq_iff_eq] at h
          obtain ⟨⟨h0, h1⟩, h2⟩ := h
          cases x with
          | nil => exact absurd rfl hx.1
          | cons a r =>
            cases r with
            | nil => simp [List.getD_eq_getElem?_getD] at h1
            | cons b r2 =>
              cases r2 with
              | nil =>
                simp [List.getD_eq_getElem?_getD] at h0 h1
                simp [h0, h1]
              | cons c r3 =>
                simp only [List.cons_append, List.getD_cons_succ, List.getD_cons_zero] at h2
                exact absurd (by rw [← h2]; simp) hx.2.2
        · rintro rfl; decide
      refine ⟨?_, hlen_m, ?_⟩
      · rw [getLast?_append_ne xs [x] (by simp)]
        simpa using hprev_iff
      · intro _
        refine ⟨?_, ?_⟩
        · rw [hq_eq, show (cOut root (xs ++ [x])).getD pref.length 0 = (x ++ [47]).getD 0 0 by
            simpa using hget_at 0]
          rw [List.getD_eq_getElem?_getD, List.getElem?_append_left hxpos, ← List.getD_eq_getElem?_getD]; exact hxno 0 hxpos
        · rw [hq_eq, hsplit_out, List.dropLast_concat]
          simp [List.append_assoc, pref]
    exact hmain acc hne ha

private theorem foldl_normStep_dropWhile_sep (root : List Nat) (acc : List (List Nat)) :
    ∀ (l : List Nat),
      ((l.dropWhile (· == 47)).splitOn 47).foldl (normStep root) acc =
        (l.splitOn 47).foldl (normStep root) acc := by
  intro l
  induction l with
  | nil => rfl
  | cons x xs ih =>
    by_cases hx : x = 47
    · subst hx
      rw [show (47 :: xs).dropWhile (· == 47) = xs.dropWhile (· == 47) by simp [List.dropWhile],
        splitOn_cons_sep, List.foldl_cons]
      have hnil : normStep root acc [] = acc := rfl
      rw [hnil]
      exact ih
    · rw [show (x :: xs).dropWhile (· == 47) = x :: xs by simp [List.dropWhile, show (x == 47) = false by simp [hx]]]

private theorem cLoop_word (m : Nat) :
    ∀ (w : List Nat) (f : Nat) (tail out : List Nat) (lastC : Nat),
      lastC ≠ 47 → 47 ∉ w → w.length < f →
      (tail = [] ∨ ∃ r, tail = 47 :: r) →
      cLoop m f (w ++ tail) out lastC =
        match tail with
        | [] => out ++ w
        | _ :: r => cLoop m (f - w.length - 1) r (out ++ w ++ [47]) 47 := by
  intro w
  induction w with
  | nil =>
    intro f tail out lastC hlast _ hf htail
    rcases htail with rfl | ⟨r, rfl⟩
    · cases f with
      | zero => omega
      | succ f => simp [cLoop]
    · cases f with
      | zero => omega
      | succ f =>
        simp only [List.nil_append, List.length_nil, Nat.sub_zero, Nat.add_sub_cancel,
          cLoop, beq_iff_eq, hlast, ↓reduceIte, List.append_nil]
  | cons x xs ih =>
    intro f tail out lastC hlast hw hf htail
    cases f with
    | zero => exact absurd hf (Nat.not_lt_zero _)
    | succ f =>
      have hx : x ≠ 47 := fun e => hw (by simp [e])
      have hxs : 47 ∉ xs := fun e => hw (by simp [e])
      simp only [List.cons_append, cLoop, beq_iff_eq, hlast, ↓reduceIte]
      have hstep := ih f tail (out ++ [x]) x hx hxs (by simp at hf; omega) htail
      rw [hstep]
      rcases htail with rfl | ⟨r, rfl⟩
      · simp [List.append_assoc]
      · simp only [List.length_cons, List.append_assoc]
        congr 1
        omega

private theorem cLoop_step_other (m f c : Nat) (r out : List Nat)
    (hc47 : c ≠ 47) (hnot1 : ¬(c = 46 ∧ sepOrEnd r = true))
    (hnot2 : ¬(c = 46 ∧ !sepOrEnd r = true ∧ sepOrEnd (r.drop 1) = true ∧ r.head? = some 46)) :
    cLoop m (f + 1) (c :: r) out 47 = cLoop m f r (out ++ [c]) c := by
  rw [cLoop]
  simp only [beq_self_eq_true, ↓reduceIte]
  by_cases hc46 : c = 46
  · subst hc46
    have hs1 : sepOrEnd r = false := by cases h : sepOrEnd r <;> simp_all
    have hns1 : (!sepOrEnd r) = true := by simp [hs1]
    have hcond : ¬(sepOrEnd (r.drop 1) = true ∧ r.head? = some 46) := by
      intro ⟨h1, h2⟩; exact hnot2 ⟨rfl, hns1, h1, h2⟩
    have htail : r.tail = r.drop 1 := by cases r <;> rfl
    simp only [beq_self_eq_true, hs1, htail, Bool.not_false, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
    rw [if_neg (by intro he; exact hcond (by simpa only [Bool.and_eq_true, beq_iff_eq] using he))]
  · simp [hc46, hc47]

private theorem cLoop_step_sep (m f : Nat) (r out : List Nat) :
    cLoop m (f + 1) (47 :: r) out 47 = cLoop m f r out 47 := by
  rw [cLoop]
  simp

private theorem cLoop_step_dot (m f : Nat) (r out : List Nat) (hs : sepOrEnd r = true) :
    cLoop m (f + 1) (46 :: r) out 47 = cLoop m f r out 47 := by
  rw [cLoop]
  simp [hs]

private theorem cLoop_step_dd (m f : Nat) (r' out : List Nat) (hs2 : sepOrEnd r' = true) :
    let p3 := backScan out m
    let prevUp := out.getD p3 0 == 46 && out.getD (p3 + 1) 0 == 46 && out.getD (p3 + 2) 0 == 47
    cLoop m (f + 1) (46 :: 46 :: r') out 47 =
      if out.length == m || prevUp then cLoop m f r' (out ++ [46, 46]) 46
      else if out.getD p3 0 == 47 then cLoop m f r' (out.take (p3 + 1)) 47
      else cLoop m f r' (out.take p3) 47 := by
  rw [cLoop]
  have hs1 : sepOrEnd (46 :: r') = false := rfl
  simp [hs1, hs2]

private theorem cLoop_comp_other (m f c : Nat) (r out : List Nat)
    (hc47 : c ≠ 47) (hnot1 : ¬(c = 46 ∧ sepOrEnd r = true))
    (hnot2 : ¬(c = 46 ∧ !sepOrEnd r = true ∧ sepOrEnd (r.drop 1) = true ∧ r.head? = some 46))
    (hf : r.length + 1 < f) :
    let comp := (c :: r).takeWhile (· != 47)
    let tail := (c :: r).dropWhile (· != 47)
    cLoop m f (c :: r) out 47 =
      match tail with
      | [] => out ++ comp
      | _ :: r' => cLoop m (f - comp.length - 1) r' (out ++ comp ++ [47]) 47 := by
  intro comp tail
  have hspec := takeWhile_dropWhile_props (c :: r) (by intro h hh; simp at hh; subst hh; exact hc47)
  have hcomp_eq : comp = c :: r.takeWhile (· != 47) := takeWhile_cons_ne c r hc47
  have htail_eq : tail = r.dropWhile (· != 47) := dropWhile_cons_ne c r hc47
  have hw47 : 47 ∉ r.takeWhile (· != 47) := fun hm =>
    hspec.2.1 (by show 47 ∈ comp; rw [hcomp_eq]; simp [hm])
  cases f with
  | zero => omega
  | succ f =>
    have hlen : (r.takeWhile (· != 47)).length < f := by
      have := congrArg List.length hspec.1
      have : (c :: r).length = comp.length + tail.length := by rw [hspec.1, List.length_append]
      rw [hcomp_eq, List.length_cons, List.length_cons] at this
      omega
    rw [cLoop_step_other m f c r out hc47 hnot1 hnot2]
    have hr_split : r = r.takeWhile (· != 47) ++ tail := by
      rw [htail_eq]; exact (List.takeWhile_append_dropWhile (p := (· != 47)) (l := r)).symm
    conv => lhs; rw [hr_split]
    rw [cLoop_word m (r.takeWhile (· != 47)) f tail (out ++ [c]) c hc47 hw47 hlen hspec.2.2.2]
    rcases hspec.2.2.2 with ht | ⟨r', ht⟩
    · simp only [show tail = [] from ht, hcomp_eq, List.append_assoc, List.cons_append, List.nil_append]
    · simp only [ht, hcomp_eq, List.length_cons, List.append_assoc, List.cons_append, List.nil_append]
      have : f - (r.takeWhile (· != 47)).length - 1 = f + 1 - ((r.takeWhile (· != 47)).length + 1) - 1 := by omega
      rw [this]

private theorem cOut_append (root : List Nat) (acc : List (List Nat)) (c : List Nat) :
    cOut root acc ++ c = bufOf root (acc ++ [c]) := by
  cases acc with
  | nil => simp [cOut, bufOf, List.intercalate]
  | cons a as =>
    simp only [cOut, List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte, bufOf]
    rw [intercalate_append_singleton 47 (a :: as) c (by simp)]
    simp [List.append_assoc]

private theorem cLoop_spec (root : List Nat) (hr : ValidRoot root) :
    ∀ (f : Nat) (rest : List Nat) (acc : List (List Nat)),
      rest.length < f → NormAcc root acc →
      cTrim (cLoop (if root.isEmpty then 0 else root.length - 1) f rest (cOut root acc) 47)
        (if root.isEmpty then 0 else root.length - 1) =
        bufOf root ((rest.splitOn 47).foldl (normStep root) acc) := by
  intro f
  induction f using Nat.strongRecOn with
  | _ f ih =>
    intro rest acc hf ha
    let m := if root.isEmpty then 0 else root.length - 1
    cases rest with
    | nil =>
      cases f with
      | zero => omega
      | succ f =>
        simp only [cLoop, splitOn_nil_eq, List.foldl_cons, List.foldl_nil]
        have : normStep root acc [] = acc := rfl
        rw [this]
        exact cTrim_cOut root acc hr ha
    | cons c r =>
      by_cases hc47 : c = 47
      · subst hc47
        cases f with
        | zero => omega
        | succ f =>
          rw [cLoop_step_sep, splitOn_cons_sep, List.foldl_cons]
          have : normStep root acc [] = acc := rfl
          rw [this]
          exact ih f (by omega) r acc (by simp at hf; omega) ha
      · by_cases hdot : c = 46 ∧ sepOrEnd r = true
        · rcases hdot with ⟨rfl, hsep⟩
          cases f with
          | zero => omega
          | succ f =>
            rw [cLoop_step_dot m f r (cOut root acc) hsep]
            have hsp : ((46 :: r).splitOn 47).foldl (normStep root) acc =
                (r.splitOn 47).foldl (normStep root) acc := by
              cases r with
              | nil =>
                rw [splitOn_of_not_mem' (by decide), splitOn_nil_eq]
                rfl
              | cons x xs =>
                have hx : x = 47 := by simpa [sepOrEnd] using hsep
                subst hx
                rw [show (46 :: 47 :: xs) = [46] ++ 47 :: xs from rfl, splitOn_append_cons' (by decide), splitOn_cons_sep]
                rfl
            rw [hsp]
            exact ih f (by omega) r acc (by simp at hf; omega) ha
        · by_cases hdd : c = 46 ∧ !sepOrEnd r = true ∧ sepOrEnd (r.drop 1) = true ∧ r.head? = some 46
          · rcases hdd with ⟨rfl, hns1, hs2, hh⟩
            cases r with
            | nil => simp at hh
            | cons x r' =>
              simp only [List.head?_cons, Option.some.injEq] at hh
              subst hh
              simp only [List.drop_succ_cons, List.drop_zero] at hs2
              cases f with
              | zero => omega
              | succ f =>
                have hbs := backScan_cOut root acc hr ha
                dsimp only at hbs
                have hsp : ((46 :: 46 :: r').splitOn 47).foldl (normStep root) acc =
                    (r'.splitOn 47).foldl (normStep root) (normStep root acc [46, 46]) := by
                  cases r' with
                  | nil =>
                    rw [splitOn_of_not_mem' (by decide), splitOn_nil_eq]
                    rfl
                  | cons y ys =>
                    have hy : y = 47 := by simpa [sepOrEnd] using hs2
                    subst hy
                    rw [show (46 :: 46 :: 47 :: ys) = [46, 46] ++ 47 :: ys from rfl, splitOn_append_cons' (by decide), splitOn_cons_sep]
                    rfl
                rw [hsp]
                rw [cLoop_step_dd m f r' (cOut root acc) hs2]
                have push_dd : (root.isEmpty = true ∧ acc.isEmpty = true) ∨
                    (acc.isEmpty = false ∧ acc.getLast? = some [46, 46]) →
                    normStep root acc [46, 46] = acc ++ [[46, 46]] ∧
                    cTrim (cLoop m f r' (cOut root acc ++ [46, 46]) 46) m =
                      bufOf root ((r'.splitOn 47).foldl (normStep root) (acc ++ [[46, 46]])) := by
                  intro hcond
                  have hns : normStep root acc [46, 46] = acc ++ [[46, 46]] := by
                    rcases hcond with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> simp [normStep, h1, h2]
                  refine ⟨hns, ?_⟩
                  have hna' : NormAcc root (acc ++ [[46, 46]]) := by
                    rw [← hns]; exact normStep_preserves root ha (by decide)
                  cases r' with
                  | nil =>
                    cases f with
                    | zero => simp only [List.length_cons, List.length_nil] at hf; exact absurd hf (by omega)
                    | succ f =>
                      simp only [cLoop, cOut_append, splitOn_nil_eq, List.foldl_cons, List.foldl_nil]
                      exact cTrim_bufOf root (acc ++ [[46, 46]]) hr hna'
                  | cons y ys =>
                    have hy : y = 47 := by simpa [sepOrEnd] using hs2
                    subst hy
                    cases f with
                    | zero => simp only [List.length_cons, List.length_nil] at hf; exact absurd hf (by omega)
                    | succ f =>
                      rw [cLoop, if_neg (by decide : ¬((46 : Nat) == 47) = true),
                        cOut_append, splitOn_cons_sep, List.foldl_cons]
                      change cTrim (cLoop m f ys (bufOf root (acc ++ [[46, 46]]) ++ [47]) 47) m = bufOf root ((ys.splitOn 47).foldl (normStep root) (acc ++ [[46, 46]]))
                      have heq_out : bufOf root (acc ++ [[46, 46]]) ++ [47] =
                          cOut root (acc ++ [[46, 46]]) := by simp [cOut]
                      rw [heq_out]
                      exact ih f (by omega) ys (acc ++ [[46, 46]]) (by simp at hf; omega) hna'
                by_cases hacc0 : acc = []
                · subst hacc0
                  rcases hr with rfl | rfl | rfl
                  · have hcond : ((cOut [] []).length == m ||
                        ((cOut [] []).getD (backScan (cOut [] []) m) 0 == 46 &&
                          (cOut [] []).getD (backScan (cOut [] []) m + 1) 0 == 46 &&
                          (cOut [] []).getD (backScan (cOut [] []) m + 2) 0 == 47)) = true := by
                      simp [cOut, m]
                    rw [if_pos hcond]
                    have hp := push_dd (.inl ⟨rfl, rfl⟩)
                    rw [hp.1]; exact hp.2
                  · have h := hbs.1 rfl
                    have hm0 : ((cOut [47] []).length == m) = false := by simp [cOut, m]
                    have ⟨h47, htake⟩ : (cOut [47] []).getD (backScan (cOut [47] []) m) 0 = 47 ∧
                        (cOut [47] []).take (backScan (cOut [47] []) m + 1) = [47] := by
                      rcases h with h | h
                      · simp [cOut, m] at h
                      · exact h
                    have hcond : ((cOut [47] []).length == m ||
                        ((cOut [47] []).getD (backScan (cOut [47] []) m) 0 == 46 &&
                          (cOut [47] []).getD (backScan (cOut [47] []) m + 1) 0 == 46 &&
                          (cOut [47] []).getD (backScan (cOut [47] []) m + 2) 0 == 47)) = false := by
                      simp only [hm0, h47, Bool.false_or, Bool.false_and]; decide
                    rw [if_neg (by intro e; rw [hcond] at e; cases e),
                        if_pos (by rw [h47]; rfl), htake]
                    have hns : normStep [47] [] [46, 46] = [] := by simp [normStep]
                    rw [hns]
                    exact ih f (by omega) r' [] (by simp at hf; omega) ha
                  · have h := hbs.1 rfl
                    have hm0 : ((cOut [47, 47] []).length == m) = false := by simp [cOut, m]
                    have ⟨h47, htake⟩ : (cOut [47, 47] []).getD (backScan (cOut [47, 47] []) m) 0 = 47 ∧
                        (cOut [47, 47] []).take (backScan (cOut [47, 47] []) m + 1) = [47, 47] := by
                      rcases h with h | h
                      · simp [cOut, m] at h
                      · exact h
                    have hcond : ((cOut [47, 47] []).length == m ||
                        ((cOut [47, 47] []).getD (backScan (cOut [47, 47] []) m) 0 == 46 &&
                          (cOut [47, 47] []).getD (backScan (cOut [47, 47] []) m + 1) 0 == 46 &&
                          (cOut [47, 47] []).getD (backScan (cOut [47, 47] []) m + 2) 0 == 47)) = false := by
                      simp only [hm0, h47, Bool.false_or, Bool.false_and]; decide
                    rw [if_neg (by intro e; rw [hcond] at e; cases e),
                        if_pos (by rw [h47]; rfl), htake]
                    have hns : normStep [47, 47] [] [46, 46] = [] := by simp [normStep]
                    rw [hns]
                    exact ih f (by omega) r' [] (by simp at hf; omega) ha
                · obtain ⟨hpu_iff, hlen_m, hnotpu⟩ := hbs.2 hacc0
                  have hm0 : ((cOut root acc).length == m) = false := by simp only [beq_eq_false_iff_ne]; exact hlen_m
                  have hne_acc : acc.isEmpty = false := List.isEmpty_eq_false_iff.mpr hacc0
                  by_cases hlast : acc.getLast? = some [46, 46]
                  · have hpu : ((cOut root acc).getD (backScan (cOut root acc) m) 0 == 46 &&
                        (cOut root acc).getD (backScan (cOut root acc) m + 1) 0 == 46 &&
                        (cOut root acc).getD (backScan (cOut root acc) m + 2) 0 == 47) = true :=
                      hpu_iff.mpr hlast
                    rw [if_pos (by rw [hpu, Bool.or_true])]
                    have hp := push_dd (.inr ⟨hne_acc, hlast⟩)
                    rw [hp.1]; exact hp.2
                  · have hpu : ((cOut root acc).getD (backScan (cOut root acc) m) 0 == 46 &&
                        (cOut root acc).getD (backScan (cOut root acc) m + 1) 0 == 46 &&
                        (cOut root acc).getD (backScan (cOut root acc) m + 2) 0 == 47) = false := by
                      cases hp : ((cOut root acc).getD (backScan (cOut root acc) m) 0 == 46 &&
                        (cOut root acc).getD (backScan (cOut root acc) m + 1) 0 == 46 &&
                        (cOut root acc).getD (backScan (cOut root acc) m + 2) 0 == 47)
                      · rfl
                      · exact absurd (hpu_iff.mp hp) hlast
                    obtain ⟨hne47, htake⟩ := hnotpu hpu
                    rw [if_neg (by rw [hm0, hpu]; decide), if_neg (by simp only [beq_iff_eq]; exact hne47), htake]
                    have hns : normStep root acc [46, 46] = acc.dropLast := by
                      simp [normStep, hne_acc, hlast]
                    rw [hns]
                    have hna' : NormAcc root acc.dropLast := by
                      rw [← hns]; exact normStep_preserves root ha (by decide)
                    exact ih f (by omega) r' acc.dropLast (by simp at hf; omega) hna'
          · have hcomp := cLoop_comp_other m f c r (cOut root acc) hc47 hdot hdd hf
            dsimp only at hcomp
            let comp := (c :: r).takeWhile (· != 47)
            let tail := (c :: r).dropWhile (· != 47)
            have hspec := takeWhile_dropWhile_props (c :: r) (by intro h hh; simp at hh; subst hh; exact hc47)
            have hcomp_ne : comp ≠ [] := hspec.2.2.1 (by simp)
            have hcomp_ndot : comp ≠ [46] := by
              intro e
              apply hdot
              have heq := hspec.1
              rw [show (c :: r).takeWhile (· != 47) = comp from rfl, e] at heq
              rcases hspec.2.2.2 with h | ⟨r', h⟩
              · rw [h, List.append_nil] at heq
                cases heq; exact ⟨rfl, rfl⟩
              · rw [h] at heq
                cases heq; exact ⟨rfl, rfl⟩
            have hcomp_ndd : comp ≠ [46, 46] := by
              intro e
              apply hdd
              have heq := hspec.1
              rw [show (c :: r).takeWhile (· != 47) = comp from rfl, e] at heq
              rcases hspec.2.2.2 with h | ⟨r', h⟩
              · rw [h, List.append_nil] at heq
                cases heq; exact ⟨rfl, rfl, rfl, rfl⟩
              · rw [h] at heq
                cases heq; exact ⟨rfl, rfl, rfl, rfl⟩
            have hns : normStep root acc comp = acc ++ [comp] := by
              have h1 : comp.isEmpty = false := List.isEmpty_eq_false_iff.mpr hcomp_ne
              simp [normStep, h1, hcomp_ndot, hcomp_ndd]
            have hna' : NormAcc root (acc ++ [comp]) := by
              rw [← hns]; exact normStep_preserves root ha hspec.2.1
            have ht_cases : tail = [] ∨ ∃ r', tail = 47 :: r' := hspec.2.2.2
            have heq_sp : (c :: r) = comp ++ tail := hspec.1
            rcases ht_cases with ht | ⟨r', ht⟩
            · have hsp : ((c :: r).splitOn 47).foldl (normStep root) acc = acc ++ [comp] := by
                rw [heq_sp, ht, List.append_nil, splitOn_of_not_mem' hspec.2.1]
                rw [List.foldl_cons, List.foldl_nil, hns]
              rw [hsp, hcomp, show (c :: r).dropWhile (· != 47) = [] from ht]
              rw [show (c :: r).takeWhile (· != 47) = comp from rfl, cOut_append]
              exact cTrim_bufOf root (acc ++ [comp]) hr hna'
            · have hsp : ((c :: r).splitOn 47).foldl (normStep root) acc =
                  (r'.splitOn 47).foldl (normStep root) (acc ++ [comp]) := by
                rw [heq_sp, ht, splitOn_append_cons' hspec.2.1]
                rw [List.foldl_cons, hns]
              rw [hsp, hcomp, show (c :: r).dropWhile (· != 47) = 47 :: r' from ht]
              rw [show (c :: r).takeWhile (· != 47) = comp from rfl, cOut_append]
              have heq_out : bufOf root (acc ++ [comp]) ++ [47] = cOut root (acc ++ [comp]) := by
                simp [cOut]
              rw [heq_out]
              have hlen_lt : r'.length < f - comp.length - 1 := by
                have hlen_eq : (c :: r).length = comp.length + tail.length := by
                  rw [hspec.1, List.length_append]
                have htail_len : tail.length = r'.length + 1 := by rw [ht]; rfl
                omega
              have hcomp_pos : 0 < comp.length := List.length_pos_iff.mpr hcomp_ne
              exact ih (f - comp.length - 1) (by omega) r' (acc ++ [comp]) hlen_lt hna'

theorem posixNormpathTwin_proven : PosixNormpathTwin := by
  intro p
  by_cases hp : p.isEmpty = true
  · simp [normpathC, normpathPy, hp]
  · have hpf : p.isEmpty = false := by simpa using hp
    rw [normpathPy_eq p hpf]
    unfold normpathC
    rw [if_neg (by simp [hpf])]
    dsimp only
    have hrv : ValidRoot (splitrootP p).2.1 := splitrootP_valid p
    let root := (splitrootP p).2.1
    have htwin := fun (rest' : List Nat) =>
      cLoop_spec root hrv (rest'.length + 1) rest' [] (by omega) (normAcc_nil root)
    have hbuf_eq : ∀ acc, bufOf root acc = root ++ List.intercalate [47] acc := fun _ => rfl
    cases hr_eq : (splitrootP p).2.2 with
    | nil =>
      simp only [List.length_nil, Nat.zero_add, cLoop, splitOn_nil_eq, List.foldl_cons, List.foldl_nil]
      have : normStep root [] [] = [] := rfl
      rw [this, List.intercalate_nil, List.append_nil]
      have hct : cTrim root (if root.isEmpty then 0 else root.length - 1) = root := by
        simpa [cOut, bufOf] using cTrim_cOut root [] hrv (normAcc_nil root)
      exact congrArg (fun x => if x.isEmpty then [46] else x) hct
    | cons c r =>
      by_cases hdot : c = 46 ∧ sepOrEnd r = true
      · rcases hdot with ⟨rfl, hsep⟩
        have hsp : ((46 :: r).splitOn 47).foldl (normStep root) [] =
            ((r.dropWhile (· == 47)).splitOn 47).foldl (normStep root) [] := by
          rw [foldl_normStep_dropWhile_sep]
          cases r with
          | nil =>
            rw [splitOn_of_not_mem' (by decide), splitOn_nil_eq]
            rfl
          | cons x xs =>
            have hx : x = 47 := by simpa [sepOrEnd] using hsep
            subst hx
            rw [show (46 :: 47 :: xs) = [46] ++ 47 :: xs from rfl, splitOn_append_cons' (by decide), splitOn_cons_sep]
            rfl
        simp only [hsep, ↓reduceIte]
        rw [hsp]
        cases r with
        | nil =>
          simp only [List.dropWhile_nil, List.length_nil, Nat.zero_add, List.headD_nil, cLoop,
            splitOn_nil_eq, List.foldl_cons, List.foldl_nil]
          have : normStep root [] [] = [] := rfl
          rw [this, List.intercalate_nil, List.append_nil]
          have hct : cTrim root (if root.isEmpty then 0 else root.length - 1) = root := by
            simpa [cOut, bufOf] using cTrim_cOut root [] hrv (normAcc_nil root)
          exact congrArg (fun x => if x.isEmpty then [46] else x) hct
        | cons x xs =>
          have hx : x = 47 := by simpa [sepOrEnd] using hsep
          subst hx
          simp only [List.headD_cons]
          have := htwin ((47 :: xs).dropWhile (· == 47))
          have hco : cOut root [] = root := rfl
          rw [hco, hbuf_eq] at this
          exact congrArg (fun x => if x.isEmpty then [46] else x) this
      · have heq_f : (match (c :: r) with
          | 46 :: r' => if sepOrEnd r' then (r'.dropWhile (· == 47), r'.headD 0) else (c :: r, if root.isEmpty then 0 else 47)
          | _ => (c :: r, if root.isEmpty then 0 else 47)).1 = c :: r := by
          by_cases hc46 : c = 46
          · subst hc46; have hs : sepOrEnd r = false := by cases h : sepOrEnd r <;> simp_all
            simp [hs]
          · simp [hc46]
        have heq_s : (match (c :: r) with
          | 46 :: r' => if sepOrEnd r' then (r'.dropWhile (· == 47), r'.headD 0) else (c :: r, if root.isEmpty then 0 else 47)
          | _ => (c :: r, if root.isEmpty then 0 else 47)).2 = if root.isEmpty then 0 else 47 := by
          by_cases hc46 : c = 46
          · subst hc46; have hs : sepOrEnd r = false := by cases h : sepOrEnd r <;> simp_all
            simp [hs]
          · simp [hc46]
        have hcore_goal :
            cTrim (cLoop (if root.isEmpty then 0 else root.length - 1) ((c :: r).length + 1) (c :: r) root
              (if root.isEmpty then 0 else 47)) (if root.isEmpty then 0 else root.length - 1) =
            root ++ List.intercalate [47] (((c :: r).splitOn 47).foldl (normStep root) []) := by
          rcases hrv with hre | hre | hre
          · -- root = []
            have hc47 : c ≠ 47 := by
              intro e
              subst e
              cases p with
              | nil => simp at hpf
              | cons a as =>
                simp only [splitrootP] at hr_eq hre root
                split at hr_eq <;> simp_all
            have hre' : root = [] := hre
            rw [hre']
            have hstep_init : cLoop 0 ((c :: r).length + 1) (c :: r) [] 0 =
                cLoop 0 (c :: r).length r [c] c := by
              simp [cLoop]
            simp only [List.isEmpty_nil, ↓reduceIte, hstep_init]
            have hspec := takeWhile_dropWhile_props (c :: r) (by intro h hh; simp at hh; subst hh; exact hc47)
            let comp := (c :: r).takeWhile (· != 47)
            let tail := (c :: r).dropWhile (· != 47)
            have hcomp_eq : comp = c :: r.takeWhile (· != 47) := takeWhile_cons_ne c r hc47
            have htail_eq : tail = r.dropWhile (· != 47) := dropWhile_cons_ne c r hc47
            have hr_split : r = r.takeWhile (· != 47) ++ tail := by
              rw [htail_eq]; exact (List.takeWhile_append_dropWhile (p := (· != 47)) (l := r)).symm
            have hw47 : 47 ∉ r.takeWhile (· != 47) := fun hm =>
              hspec.2.1 (by show 47 ∈ comp; rw [hcomp_eq]; simp [hm])
            have hlen_w : (r.takeWhile (· != 47)).length < (c :: r).length := by
              have hle : (c :: r).length = comp.length + tail.length := by
                rw [hspec.1, List.length_append]
              have hcl : comp.length = (r.takeWhile (· != 47)).length + 1 := by
                rw [show comp = c :: r.takeWhile (· != 47) from hcomp_eq]; rfl
              omega
            have hcomp_ne : comp ≠ [] := hspec.2.2.1 (by simp)
            have hcomp_ndot : comp ≠ [46] := by
              intro e
              apply hdot
              have heq := hspec.1
              rw [show (c :: r).takeWhile (· != 47) = comp from rfl, e] at heq
              rcases hspec.2.2.2 with h | ⟨r', h⟩
              · rw [h, List.append_nil] at heq
                cases heq; exact ⟨rfl, rfl⟩
              · rw [h] at heq
                cases heq; exact ⟨rfl, rfl⟩
            have hns : normStep [] [] comp = [comp] := by
              simp [normStep, List.isEmpty_eq_false_iff.mpr hcomp_ne, hcomp_ndot]
            have hna1 : NormAcc [] [comp] := by
              rw [← hns]; exact normStep_preserves [] (normAcc_nil []) hspec.2.1
            have ht_cases : tail = [] ∨ ∃ r', tail = 47 :: r' := hspec.2.2.2
            have heq_sp : (c :: r) = comp ++ tail := hspec.1
            rcases ht_cases with ht | ⟨r', ht⟩
            · have hword : cLoop 0 (c :: r).length r [c] c = comp := by
                have h1 := cLoop_word 0 (r.takeWhile (· != 47)) (c :: r).length [] [c] c hc47 hw47 hlen_w (.inl rfl)
                have hr_eq' : r.takeWhile (· != 47) ++ [] = r := by rw [← ht, ← hr_split]
                rw [hr_eq'] at h1
                simpa [hcomp_eq] using h1
              have hsp : ((c :: r).splitOn 47).foldl (normStep []) [] = [comp] := by
                rw [heq_sp, ht, List.append_nil, splitOn_of_not_mem' hspec.2.1, List.foldl_cons, List.foldl_nil, hns]
              rw [hword, hsp]
              have := cTrim_bufOf [] [comp] (.inl rfl) hna1
              simpa [bufOf] using this
            · have hword : cLoop 0 (c :: r).length r [c] c =
                  cLoop 0 ((c :: r).length - (r.takeWhile (· != 47)).length - 1) r' (comp ++ [47]) 47 := by
                have h1 := cLoop_word 0 (r.takeWhile (· != 47)) (c :: r).length (47 :: r') [c] c hc47 hw47 hlen_w (.inr ⟨r', rfl⟩)
                have hr_eq' : r.takeWhile (· != 47) ++ 47 :: r' = r := by rw [← ht, ← hr_split]
                rw [hr_eq'] at h1
                simpa [hcomp_eq] using h1
              have hsp : ((c :: r).splitOn 47).foldl (normStep []) [] = (r'.splitOn 47).foldl (normStep []) [comp] := by
                rw [heq_sp, ht, splitOn_append_cons' hspec.2.1, List.foldl_cons, hns]
              rw [hword, hsp]
              have hlen_r' : r'.length < (c :: r).length - (r.takeWhile (· != 47)).length - 1 := by
                have hlen_eq : (c :: r).length = comp.length + tail.length := by
                  rw [hspec.1, List.length_append]
                have hcomp_len : comp.length = (r.takeWhile (· != 47)).length + 1 := by
                  rw [show comp = c :: r.takeWhile (· != 47) from hcomp_eq]; rfl
                have htail_len : tail.length = r'.length + 1 := by rw [ht]; rfl
                omega
              have := cLoop_spec [] (.inl rfl) ((c :: r).length - (r.takeWhile (· != 47)).length - 1) r' [comp]
                hlen_r' hna1
              simpa [cOut, bufOf] using this
          · -- root = [47]
            have := htwin (c :: r)
            have hre' : root = [47] := hre
            rw [hre'] at this ⊢
            simp only [List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte]
            simpa [cOut, bufOf] using this
          · -- root = [47, 47]
            have := htwin (c :: r)
            have hre' : root = [47, 47] := hre
            rw [hre'] at this ⊢
            simp only [List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte]
            simpa [cOut, bufOf] using this
        have hpair_eq : (match (c :: r) with
            | 46 :: r' => if sepOrEnd r' then (r'.dropWhile (· == 47), r'.headD 0) else (c :: r, if root.isEmpty then 0 else 47)
            | _ => (c :: r, if root.isEmpty then 0 else 47)) = (c :: r, if root.isEmpty then 0 else 47) :=
          Prod.ext heq_f heq_s
        have hres :
            cTrim (cLoop (if root.isEmpty then 0 else root.length - 1)
              ((match (c :: r) with
                | 46 :: r' => if sepOrEnd r' then (r'.dropWhile (· == 47), r'.headD 0) else (c :: r, if root.isEmpty then 0 else 47)
                | _ => (c :: r, if root.isEmpty then 0 else 47)).1.length + 1)
              ((match (c :: r) with
                | 46 :: r' => if sepOrEnd r' then (r'.dropWhile (· == 47), r'.headD 0) else (c :: r, if root.isEmpty then 0 else 47)
                | _ => (c :: r, if root.isEmpty then 0 else 47)).1)
              root
              ((match (c :: r) with
                | 46 :: r' => if sepOrEnd r' then (r'.dropWhile (· == 47), r'.headD 0) else (c :: r, if root.isEmpty then 0 else 47)
                | _ => (c :: r, if root.isEmpty then 0 else 47)).2))
              (if root.isEmpty then 0 else root.length - 1) =
            root ++ List.intercalate [47] (((c :: r).splitOn 47).foldl (normStep root) []) := by
          have : ∀ (q : List Nat × Nat), q = (c :: r, if root.isEmpty then 0 else 47) →
              cTrim (cLoop (if root.isEmpty then 0 else root.length - 1) (q.1.length + 1) q.1 root q.2)
                (if root.isEmpty then 0 else root.length - 1) =
              root ++ List.intercalate [47] (((c :: r).splitOn 47).foldl (normStep root) []) := by
            intro q hq; rw [hq]; exact hcore_goal
          exact this _ hpair_eq
        exact congrArg (fun x => if x.isEmpty then [46] else x) hres

end Path

/-! ## 2. `a85decode(a85encode(d, foldspaces=f, wrapcol=w, adobe=adobe)) == d` -/

section Binascii

open PyLean.TextLibs.Binascii

private theorem mem_digits85 (w c : Nat) (hc : c ∈ digits85 a85Alpha w) : c ∈ a85Alpha := by
  simp only [digits85, List.mem_map, List.mem_range] at hc
  obtain ⟨i, _, rfl⟩ := hc
  have hlt : w / 85 ^ (4 - i) % 85 < a85Alpha.length := by
    have : a85Alpha.length = 85 := by decide +kernel
    rw [this]; exact Nat.mod_lt _ (by decide)
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt]
  exact List.getElem_mem hlt

private theorem keepA_a85Alpha (fs : Bool) (c : Nat) (hc : c ∈ a85Alpha) :
    keepA fs a85Ignore c = true := by
  have h : ∀ x ∈ a85Alpha, x ∉ a85Ignore := by decide +kernel
  simp [keepA, h c hc]

private theorem keepA_10 (fs : Bool) : keepA fs a85Ignore 10 = false := by
  cases fs <;> decide +kernel

private theorem enc85A_keep (fs : Bool) :
    ∀ (fe : Nat) (d : List Nat) (c : Nat), c ∈ enc85A fs fe d → keepA fs a85Ignore c = true := by
  intro fe d
  induction fe generalizing d with
  | zero =>
    intro c hc
    unfold enc85A at hc
    simp only [fullA85, List.nil_append, partA85] at hc
    by_cases hd0 : d.isEmpty = true
    · simp [hd0] at hc
    · simp only [hd0, Bool.false_eq_true, ↓reduceIte, Bool.false_and] at hc
      exact keepA_a85Alpha fs c (mem_digits85 _ c (List.mem_of_mem_take hc))
  | succ fe ih =>
    intro c hc
    unfold enc85A at hc
    simp only [fullA85] at hc
    split at hc
    · simp only [List.append_assoc] at hc
      rcases List.mem_append.mp hc with h1 | h2
      · split at h1
        · simp only [List.mem_singleton] at h1; subst h1; cases fs <;> decide +kernel
        · split at h1
          · simp only [List.mem_singleton] at h1; subst h1; cases fs <;> decide +kernel
          · exact keepA_a85Alpha fs c (mem_digits85 _ c h1)
      · exact ih _ c h2
    · simp only [List.nil_append, partA85] at hc
      split at hc
      · simp at hc
      · exact keepA_a85Alpha fs c (mem_digits85 _ c (List.mem_of_mem_take hc))

private theorem wraplinesC_snoc2 (w a b : Nat) (hw : 2 ≤ w) :
    ∀ (f : Nat) (p : List Nat), p.length + 2 ≤ f →
      (∃ t, wraplinesC (p ++ [a, b]) w = t ++ [a, b]) ∨
      (∃ t, wraplinesC (p ++ [a, b]) w = t ++ [a, 10, b]) := by
  intro f
  induction f with
  | zero => intro p hp; omega
  | succ f ih =>
    intro p hp
    by_cases hshort : (p ++ [a, b]).length ≤ w
    · left; exact ⟨p, wraplinesC_short _ _ hshort⟩
    · have hlong := wraplinesC_long (p ++ [a, b]) w (by omega) (by omega)
      rw [hlong]
      by_cases hwp : w ≤ p.length
      · have hdrop : (p ++ [a, b]).drop w = p.drop w ++ [a, b] :=
          List.drop_append_of_le_length hwp
        rw [hdrop]
        have hf' : (p.drop w).length + 2 ≤ f := by simp only [List.length_drop]; omega
        rcases ih (p.drop w) hf' with ⟨t, ht⟩ | ⟨t, ht⟩
        · left; exact ⟨(p ++ [a, b]).take w ++ 10 :: t, by rw [ht]; simp [List.append_assoc]⟩
        · right; exact ⟨(p ++ [a, b]).take w ++ 10 :: t, by rw [ht]; simp [List.append_assoc]⟩
      · have hw_eq : w = p.length + 1 := by
          simp only [List.length_append, List.length_cons, List.length_nil] at hshort
          omega
        have htake : (p ++ [a, b]).take w = p ++ [a] := by
          rw [hw_eq, List.take_append]
          simp [List.take_of_length_le (by omega : p.length ≤ p.length + 1)]
        have hdrop : (p ++ [a, b]).drop w = [b] := by
          rw [hw_eq, List.drop_append]
          simp
        rw [htake, hdrop, wraplinesC_short [b] w (by simp; omega)]
        right
        exact ⟨p, by simp [List.append_assoc]⟩

private theorem wraplinesC_prefix2 (w : Nat) (hw : 2 ≤ w) (s : List Nat) (a b : Nat)
    (hpre : ∃ r, s = [a, b] ++ r) :
    ∃ r, wraplinesC s w = [a, b] ++ r := by
  obtain ⟨r, rfl⟩ := hpre
  by_cases hshort : ([a, b] ++ r).length ≤ w
  · exact ⟨r, wraplinesC_short _ _ hshort⟩
  · rw [wraplinesC_long _ w (by omega) (by omega)]
    have htake : ([a, b] ++ r).take w = [a, b] ++ r.take (w - 2) := by
      rw [List.take_append]
      simp [List.take_of_length_le (show [a, b].length ≤ w by simpa using hw)]
    exact ⟨r.take (w - 2) ++ 10 :: wraplinesC (([a, b] ++ r).drop w) w,
      by rw [htake]; simp [List.append_assoc]⟩

private theorem adobe_strip_wrap (fs : Bool) (body : List Nat) (w : Nat) (hw : 2 ≤ w)
    (hkeep : ∀ c ∈ body, keepA fs a85Ignore c = true) :
    let out0 := [60, 126] ++ body ++ [126, 62]
    let wr := wraplinesC out0 w
    let n := wr.length
    let res := if n ≥ 2 && wr.getD (n - 2) 0 == 10 then wr.take (n - 3) ++ [10, 126, 62] else wr
    ∃ mid, res = [60, 126] ++ mid ++ [126, 62] ∧ mid.filter (keepA fs a85Ignore) = body := by
  intro out0 wr n res
  have hno10 : 10 ∉ out0 := by
    intro hm
    simp only [out0, List.mem_append, List.mem_cons, List.mem_nil_iff, or_false] at hm
    rcases hm with ((h | h) | h) | (h | h)
    · cases h
    · cases h
    · have := hkeep 10 h; rw [keepA_10] at this; cases this
    · cases h
    · cases h
  have hfilt0 : wr.filter (· != 10) = out0 :=
    wraplinesC_filter w (by omega) out0.length out0 (Nat.le_refl _) hno10
  have hpre0 : ∃ r, out0 = [60, 126] ++ r := ⟨body ++ [126, 62], by simp [out0, List.append_assoc]⟩
  obtain ⟨r_pre, hr_pre⟩ := wraplinesC_prefix2 w hw out0 60 126 hpre0
  have hlen_wr : 4 ≤ wr.length := by
    have := congrArg List.length hfilt0
    have hle : (wr.filter (· != 10)).length ≤ wr.length := List.length_filter_le _ _
    simp only [out0, List.length_append, List.length_cons, List.length_nil] at this
    omega
  have hend_cases := wraplinesC_snoc2 w 126 62 hw (([60, 126] ++ body).length + 2) ([60, 126] ++ body) (Nat.le_refl _)
  have hres_shape : ∃ t, res = t ++ [126, 62] ∧ t.filter (· != 10) = [60, 126] ++ body ∧
      ∃ mid, t = [60, 126] ++ mid := by
    rcases hend_cases with ⟨t, ht⟩ | ⟨t, ht⟩
    · have ht' : wr = t ++ [126, 62] := ht
      have hnd : wr.getD (n - 2) 0 = 126 := by
        simp only [n, ht', List.length_append, List.length_cons, List.length_nil]
        rw [List.getD_eq_getElem?_getD, show t.length + 2 - 2 = t.length by omega,
          List.getElem?_append_right (Nat.le_refl _), Nat.sub_self]
        rfl
      have hres_eq : res = t ++ [126, 62] := by
        show (if (decide (n ≥ 2) && (wr.getD (n - 2) 0 == 10)) = true then _ else wr) = _
        rw [if_neg (by simp only [List.getD_eq_getElem?_getD] at hnd; simp [hnd]), ht']
      have hf : t.filter (· != 10) = [60, 126] ++ body := by
        rw [ht', List.filter_append] at hfilt0
        have : ([126, 62] : List Nat).filter (· != 10) = [126, 62] := by decide
        rw [this] at hfilt0
        exact List.append_cancel_right hfilt0
      have ht_pre : ∃ mid, t = [60, 126] ++ mid := by
        have htlen : 2 ≤ t.length := by
          have := congrArg List.length ht'
          simp only [List.length_append, List.length_cons, List.length_nil] at this
          omega
        have heq := hr_pre.symm.trans ht'
        refine ⟨t.drop 2, ?_⟩
        have htake := congrArg (List.take 2) heq
        rw [List.take_left' (show [60, 126].length = 2 by rfl),
          List.take_append_of_le_length htlen] at htake
        calc t = t.take 2 ++ t.drop 2 := (List.take_append_drop 2 t).symm
          _ = [60, 126] ++ t.drop 2 := by rw [← htake]
      exact ⟨t, hres_eq, hf, ht_pre⟩
    · have ht' : wr = t ++ [126, 10, 62] := ht
      have hnd : wr.getD (n - 2) 0 = 10 := by
        simp only [n, ht', List.length_append, List.length_cons, List.length_nil]
        rw [List.getD_eq_getElem?_getD, show t.length + 3 - 2 = t.length + 1 by omega,
          List.getElem?_append_right (by omega), show t.length + 1 - t.length = 1 by omega]
        rfl
      have hge2 : n ≥ 2 := by omega
      have htake_eq : wr.take (n - 3) = t := by
        simp only [n, ht', List.length_append, List.length_cons, List.length_nil,
          Nat.add_sub_cancel, List.take_left]
      have hres_eq : res = (t ++ [10]) ++ [126, 62] := by
        show (if (decide (n ≥ 2) && (wr.getD (n - 2) 0 == 10)) = true then wr.take (n - 3) ++ [10, 126, 62] else wr) = _
        rw [if_pos (by simp only [List.getD_eq_getElem?_getD] at hnd; simp [hge2, hnd]), htake_eq]
        simp [List.append_assoc]
      have hf : (t ++ [10]).filter (· != 10) = [60, 126] ++ body := by
        rw [ht', List.filter_append] at hfilt0
        have : ([126, 10, 62] : List Nat).filter (· != 10) = [126, 62] := by decide
        rw [this] at hfilt0
        have ht_f := List.append_cancel_right hfilt0
        simp [List.filter_append, ht_f]
      have ht_pre : ∃ mid, t ++ [10] = [60, 126] ++ mid := by
        have htlen : 2 ≤ t.length := by
          have hf1 : t.filter (· != 10) = [60, 126] ++ body := by
            have : ([10] : List Nat).filter (· != 10) = [] := by decide
            simpa [List.filter_append, this] using hf
          have hle : (t.filter (· != 10)).length ≤ t.length := List.length_filter_le _ _
          rw [hf1] at hle
          simp only [List.length_append, List.length_cons, List.length_nil] at hle
          omega
        have heq := hr_pre.symm.trans ht'
        refine ⟨t.drop 2 ++ [10], ?_⟩
        have htake := congrArg (List.take 2) heq
        rw [List.take_left' (show [60, 126].length = 2 by rfl),
          List.take_append_of_le_length htlen] at htake
        calc t ++ [10] = (t.take 2 ++ t.drop 2) ++ [10] := by rw [List.take_append_drop]
          _ = [60, 126] ++ (t.drop 2 ++ [10]) := by rw [← htake, List.append_assoc]
      exact ⟨t ++ [10], hres_eq, hf, ht_pre⟩
  obtain ⟨t, hres_eq, htf, mid, ht_eq⟩ := hres_shape
  have hmid_f : mid.filter (· != 10) = body := by
    rw [ht_eq, List.filter_append] at htf
    have : ([60, 126] : List Nat).filter (· != 10) = [60, 126] := by decide
    rw [this] at htf
    exact List.append_cancel_left htf
  have hmid_keep : mid.filter (keepA fs a85Ignore) = body := by
    rw [← hmid_f]
    apply List.filter_congr
    intro c hc
    have hmem : c ∈ mid.filter (· != 10) ∨ c = 10 := by
      by_cases h10 : c = 10
      · exact .inr h10
      · exact .inl (List.mem_filter.mpr ⟨hc, by simpa using h10⟩)
    rcases hmem with hb | rfl
    · rw [hmid_f] at hb
      have h10 : (c != 10) = true := by
        cases h : (c == 10)
        · simp [bne, h]
        · have : c = 10 := beq_iff_eq.mp h
          subst this
          have := hkeep 10 hb
          rw [keepA_10] at this
          cases this
      rw [hkeep c hb, h10]
    · rw [keepA_10]
      simp
  exact ⟨mid, by rw [hres_eq, ht_eq], hmid_keep⟩

theorem a85WrapRoundTripC_proven : A85WrapRoundTripC := by
  intro d out f adobe w hd h
  have hw_ok : ∃ wn : Nat, sizeT w = .ok wn := by
    cases hs : sizeT w with
    | error e => simp [b2aA85, bufData, hs, bind, Except.bind] at h
    | ok wn => exact ⟨wn, rfl⟩
  obtain ⟨wn, hwn⟩ := hw_ok
  have hout : out = b2aA85Core d f wn false adobe := by
    simp [b2aA85, bufData, hwn, bind, Except.bind, pure, Except.pure] at h
    exact h.symm
  subst hout
  let body := enc85A f d.length d
  have hkeep : ∀ c ∈ body, keepA f a85Ignore c = true := enc85A_keep f d.length d
  have hdec : ∀ (s : List Nat), s.filter (keepA f a85Ignore) = body →
      a2bA85Loop f false a85Ignore (s.length + 6) s s.length {} = .ok { out := d } := by
    intro s hs
    have hfilt := a85_filter f false a85Ignore s {} (s.length + 6) (body.length + 6)
      (by decide) (Nat.le_refl _) (by rw [hs]; exact Nat.le_refl _)
    rw [hs] at hfilt
    rw [hfilt]
    simpa using dec85A_main [] f d.length d (Nat.le_refl _) hd d.length (body.length + 6) []
      (Nat.le_refl _) (Nat.le_refl _)
  have hbody_eq : (fullA85 f d.length d).1 ++ partA85 false (fullA85 f d.length d).2 = body := rfl
  cases adobe with
  | false =>
    have hf : (b2aA85Core d f wn false false).filter (keepA f a85Ignore) = body := by
      unfold b2aA85Core
      simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte, hbody_eq]
      by_cases hcond : wn ≠ 0 ∧
          (d.length + 3) / 4 * 5 + 0 - (if !false && d.length % 4 != 0 then 4 - d.length % 4 else 0) ≠ 0
      · rw [if_pos hcond]
        have hw0 : 0 < wn := by omega
        exact wraplinesC_filterP wn hw0 (keepA f a85Ignore) (keepA_10 f) body.length body (Nat.le_refl _) hkeep
      · rw [if_neg hcond]
        exact List.filter_eq_self.mpr hkeep
    simp only [a2bA85, asciiBuffer, bufData, a2bA85Core, Bool.false_eq_true, ↓reduceIte,
      bind, Except.bind, pure, Except.pure]
    have hdec' := hdec (b2aA85Core d f wn false false) hf
    rw [hdec']
  | true =>
    have hmid : ∃ mid, b2aA85Core d f wn false true = [60, 126] ++ mid ++ [126, 62] ∧
        mid.filter (keepA f a85Ignore) = body := by
      unfold b2aA85Core
      simp only [Bool.true_and, ↓reduceIte, hbody_eq]
      by_cases hcond : (if (wn == 1) = true then 2 else wn) ≠ 0 ∧
          (d.length + 3) / 4 * 5 + 4 - (if !false && d.length % 4 != 0 then 4 - d.length % 4 else 0) ≠ 0
      · rw [if_pos hcond]
        have hw2 : 2 ≤ (if (wn == 1) = true then 2 else wn) := by
          by_cases h1 : wn = 1 <;> simp [h1] at hcond ⊢; omega
        exact adobe_strip_wrap f body _ hw2 hkeep
      · rw [if_neg hcond]
        exact ⟨body, rfl, List.filter_eq_self.mpr hkeep⟩
    obtain ⟨mid, hshape, hf⟩ := hmid
    have hcore : a2bA85Core f true a85Ignore false (b2aA85Core d f wn false true) = Except.ok d := by
      unfold a2bA85Core
      simp only [↓reduceIte, hshape]
      have hlen : ([60, 126] ++ mid ++ [126, 62]).length = mid.length + 4 := by simp
      have g1 : ([60, 126] ++ mid ++ [126, 62]).getD (mid.length + 2) 0 = 126 := by
        rw [List.getD_eq_getElem?_getD,
          show mid.length + 2 = ([60, 126] ++ mid).length by simp,
          List.getElem?_append_right (Nat.le_refl _), Nat.sub_self]
        rfl
      have g2 : ([60, 126] ++ mid ++ [126, 62]).getD (mid.length + 3) 0 = 62 := by
        rw [List.getD_eq_getElem?_getD,
          show mid.length + 3 = ([60, 126] ++ mid).length + 1 by simp,
          List.getElem?_append_right (Nat.le_succ _)]
        simp
      have ht : ([60, 126] ++ mid ++ [126, 62]).take (mid.length + 2) = [60, 126] ++ mid := by
        rw [show mid.length + 2 = ([60, 126] ++ mid).length by simp, List.take_left]
      simp only [hlen, g1, g2, ht, show mid.length + 4 - 2 = mid.length + 2 by omega,
        show mid.length + 4 - 1 = mid.length + 3 by omega,
        show (decide (mid.length + 4 < 2) || (126 : Nat) != 126 || (62 : Nat) != 62) = false by simp,
        Bool.false_eq_true, ↓reduceIte,
        show ([60, 126] ++ mid).length ≥ 2 by simp,
        show ([60, 126] ++ mid).getD 0 0 = 60 by rfl,
        show ([60, 126] ++ mid).getD 1 0 = 126 by rfl,
        show ([60, 126] ++ mid).drop 2 = mid by rfl,
        bind, Except.bind, pure, Except.pure, beq_self_eq_true, Bool.and_self, decide_true]
      rw [hdec mid hf]
    simp only [a2bA85, asciiBuffer, bufData, bind, Except.bind]
    exact hcore

end Binascii

section Csv

open PyLean PyLean.TextLibs PyLean.TextLibs.Csv

set_option linter.unusedSimpArgs false
set_option linter.deprecated false

/-- Dialect facts shared by all 6 quoting styles (everything except `quoting`). -/
structure GoodAny (d : Dialect) : Prop where
  skip : d.skipinitialspace = false
  dnl : isNl d.delimiter = false
  qnl : isNl d.quotechar = false
  enl : isNl d.escapechar = false
  deol : d.delimiter ≠ EOL
  qeol : d.quotechar ≠ EOL
  eeol : d.escapechar ≠ EOL
  dq : d.delimiter ≠ d.quotechar
  de : d.delimiter ≠ d.escapechar
  qe : d.quotechar ≠ d.escapechar
  lt : d.lineterminator = [13, 10] ∨ d.lineterminator = [10] ∨ d.lineterminator = [13]

private theorem goodAny_of {a : DArgs} {d : Dialect} (h : dialectBuild a = .ok d)
    (h2 : d.skipinitialspace = false)
    (h3 : d.lineterminator = [13, 10] ∨ d.lineterminator = [10] ∨ d.lineterminator = [13])
    (h4 : d.delimiter < 0x110000) (h5 : d.quotechar < 0x110000)
    (h6 : d.escapechar < 0x110000 ∨ d.escapechar = NOT_SET) :
    GoodAny d ∧ 0 ≤ d.quoting ∧ d.quoting ≤ 5 := by
  obtain ⟨⟨hq0, hq5⟩, _, ⟨d13, d10, _⟩, ⟨e13, e10, _⟩, ⟨q13, q10, _⟩, _, c1, c2, c3⟩ :=
    dialectValid_proven a d h
  have hNS : ∀ x : Nat, x < 0x110000 → x ≠ NOT_SET := by
    intro x hx e; rw [e] at hx; revert hx; decide
  have hEOL : ∀ x : Nat, x < 0x110000 → x ≠ EOL := by
    intro x hx e; rw [e] at hx; revert hx; decide
  have hnl : ∀ x : Nat, x ≠ 13 → x ≠ 10 → isNl x = false := by
    intro x a b; simp [isNl, a, b]
  refine ⟨⟨h2, hnl _ d13 d10, hnl _ q13 q10, hnl _ e13 e10, hEOL _ h4, hEOL _ h5, ?_, ?_, ?_, ?_, h3⟩, hq0, hq5⟩
  · rcases h6 with h6 | h6
    · exact hEOL _ h6
    · rw [h6]; decide
  · exact fun e => hNS _ h4 (c2 e)
  · exact fun e => hNS _ h4 (c1 e)
  · exact fun e => hNS _ h5 (by rw [e]; exact c3 e.symm)

private theorem save_ok_gen {d : Dialect} {s : RSt} (hn : s.nullFields = false)
    (h : s.unquoted = false ∨ d.quoting = QUOTE_NONE) :
    parseSaveField d s = .ok { s with field := [], fields := s.fields ++ [.str s.field] } := by
  rcases h with hu | hq
  · simp [parseSaveField, hu, appendField, hn]
  · simp [parseSaveField, hq, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn]

private theorem joinChar_cases_q {d : Dialect} (hq : d.quoting ≠ QUOTE_NONE) {c : Nat}
    {pre : List Nat} {q1 : Bool} (h : joinChar d c = .ok (pre, q1)) :
    (pre = [] ∧ q1 = false ∧ c ≠ d.delimiter ∧ c ≠ d.escapechar ∧ c ≠ d.quotechar ∧ isNl c = false) ∨
    (pre = [d.quotechar] ∧ q1 = true ∧ c = d.quotechar ∧ d.doublequote = true) ∨
    (pre = [d.escapechar] ∧ q1 = false ∧ (c = d.quotechar ∨ c = d.escapechar)) ∨
    (pre = [] ∧ q1 = true ∧ c ≠ d.escapechar ∧ c ≠ d.quotechar) := by
  by_cases hs : c = d.delimiter ∨ c = d.escapechar ∨ c = d.quotechar ∨ c = 10 ∨ c = 13 ∨
      d.lineterminator.contains c = true
  · by_cases h1 : c = d.quotechar
    · by_cases h2 : d.doublequote = true
      · have hv : joinChar d c = .ok ([d.quotechar], true) := by
          unfold joinChar; rw [if_pos hs, if_neg hq, if_pos h1, if_pos h2]; rfl
        rw [hv] at h; cases h; exact .inr (.inl ⟨rfl, rfl, h1, h2⟩)
      · by_cases he : d.escapechar = NOT_SET
        · have hv : joinChar d c = .error (csvErr "need to escape, but no escapechar set") := by
            unfold joinChar; rw [if_pos hs, if_neg hq, if_pos h1, if_neg h2]; simp [he]
          rw [hv] at h; cases h
        · have hv : joinChar d c = .ok ([d.escapechar], false) := by
            unfold joinChar; rw [if_pos hs, if_neg hq, if_pos h1, if_neg h2]; simp [he]
          rw [hv] at h; cases h; exact .inr (.inr (.inl ⟨rfl, rfl, .inl h1⟩))
    · by_cases h3 : c = d.escapechar
      · by_cases he : d.escapechar = NOT_SET
        · have hv : joinChar d c = .error (csvErr "need to escape, but no escapechar set") := by
            unfold joinChar; rw [if_pos hs, if_neg hq, if_neg h1, if_pos h3]; simp [he]
          rw [hv] at h; cases h
        · have hv : joinChar d c = .ok ([d.escapechar], false) := by
            unfold joinChar; rw [if_pos hs, if_neg hq, if_neg h1, if_pos h3]; simp [he]
          rw [hv] at h; cases h; exact .inr (.inr (.inl ⟨rfl, rfl, .inr h3⟩))
      · have hv : joinChar d c = .ok ([], true) := by
          unfold joinChar; rw [if_pos hs, if_neg hq, if_neg h1, if_neg h3]; rfl
        rw [hv] at h; cases h; exact .inr (.inr (.inr ⟨rfl, rfl, h3, h1⟩))
  · have hv : joinChar d c = .ok ([], false) := by unfold joinChar; rw [if_neg hs]
    rw [hv] at h; cases h
    exact .inl ⟨rfl, rfl, fun e => hs (.inl e), fun e => hs (.inr (.inl e)),
      fun e => hs (.inr (.inr (.inl e))),
      by simp [isNl, show c ≠ 10 from fun e => hs (.inr (.inr (.inr (.inl e)))),
                    show c ≠ 13 from fun e => hs (.inr (.inr (.inr (.inr (.inl e)))))]⟩

private theorem joinChar_cases_none {d : Dialect} (hq : d.quoting = QUOTE_NONE) {c : Nat}
    {pre : List Nat} {q1 : Bool} (h : joinChar d c = .ok (pre, q1)) :
    q1 = false ∧
    ((pre = [] ∧ c ≠ d.delimiter ∧ c ≠ d.escapechar ∧ c ≠ d.quotechar ∧ isNl c = false) ∨
     (pre = [d.escapechar] ∧ (c = d.delimiter ∨ c = d.escapechar ∨ c = d.quotechar ∨ c = 10 ∨ c = 13 ∨ d.lineterminator.contains c = true))) := by
  by_cases hs : c = d.delimiter ∨ c = d.escapechar ∨ c = d.quotechar ∨ c = 10 ∨ c = 13 ∨
      d.lineterminator.contains c = true
  · by_cases he : d.escapechar = NOT_SET
    · have hv : joinChar d c = .error (csvErr "need to escape, but no escapechar set") := by
        unfold joinChar; rw [if_pos hs, if_pos hq]; simp [he]
      rw [hv] at h; cases h
    · have hv : joinChar d c = .ok ([d.escapechar], false) := by
        unfold joinChar; rw [if_pos hs, if_pos hq]; simp [he]
      rw [hv] at h; cases h; exact ⟨rfl, .inr ⟨rfl, hs⟩⟩
  · have hv : joinChar d c = .ok ([], false) := by unfold joinChar; rw [if_neg hs]
    rw [hv] at h; cases h
    exact ⟨rfl, .inl ⟨rfl, fun e => hs (.inl e), fun e => hs (.inr (.inl e)),
      fun e => hs (.inr (.inr (.inl e))),
      by simp [isNl, show c ≠ 10 from fun e => hs (.inr (.inr (.inr (.inl e)))),
                    show c ≠ 13 from fun e => hs (.inr (.inr (.inr (.inr (.inl e)))))]⟩⟩

private theorem joinField_none_false {d : Dialect} (hq : d.quoting = QUOTE_NONE) :
    ∀ (f : List Nat) (body : List Nat) (q2 : Bool), joinField d f false = .ok (body, q2) → q2 = false := by
  intro f
  induction f with
  | nil =>
    intro body q2 h
    simp only [joinField, Except.ok.injEq, Prod.mk.injEq] at h
    exact h.2.symm
  | cons c cs ih =>
    intro body q2 h
    obtain ⟨pre, q1, rest, h1, h2, _⟩ := joinField_cons h
    obtain ⟨hq1, _⟩ := joinChar_cases_none hq h1
    subst hq1
    exact ih rest q2 (by simpa using h2)

private theorem body_quoted_q {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting ≠ QUOTE_NONE) :
    ∀ (f : List Nat) (s : RSt) (body : List Nat),
      (∀ c ∈ f, c ≠ EOL) → joinField d f true = .ok (body, true) → s.state = .IN_QUOTED_FIELD →
      (s.field.length : Int) + (f.length : Int) ≤ lim →
      ∃ s', parseChars d lim s body = (s', Option.none) ∧ After s s' f ∧
        s'.state = .IN_QUOTED_FIELD ∧ s'.unquoted = s.unquoted := by
  intro f
  induction f with
  | nil =>
    intro s body _ h hst _
    simp only [joinField, Except.ok.injEq, Prod.mk.injEq, and_true] at h
    subst h; exact ⟨s, rfl, ⟨rfl, rfl, by simp⟩, hst, rfl⟩
  | cons c cs ih =>
    intro s body hv h hst hl
    obtain ⟨pre, q1, rest, h1, h2, hb⟩ := joinField_cons h
    have hc : c ≠ EOL := hv c (by simp)
    have hv2 : ∀ x ∈ cs, x ≠ EOL := fun x hx => hv x (by simp [hx])
    obtain ⟨hl1, _⟩ := valid_tail hl
    have h2' : joinField d cs true = .ok (rest, true) := by simpa using h2
    have fin : ∀ (s1 : RSt), parseChars d lim s (pre ++ [c]) = (s1, Option.none) →
        s1.state = .IN_QUOTED_FIELD → s1.fields = s.fields → s1.nullFields = s.nullFields →
        s1.field = s.field ++ [c] → s1.unquoted = s.unquoted →
        ∃ s', parseChars d lim s body = (s', Option.none) ∧ After s s' (c :: cs) ∧
          s'.state = .IN_QUOTED_FIELD ∧ s'.unquoted = s.unquoted := by
      intro s1 a5 a1 a2 a3 a4 a6
      obtain ⟨s', r1, r2, r3, r4⟩ := ih s1 rest hv2 h2' a1 (by
        rw [a4]; simp only [List.length_append, List.length_cons, List.length_nil]
        simp only [List.length_cons] at hl; omega)
      refine ⟨s', by rw [hb]; exact reach_append a5 r1,
        ⟨r2.fields.trans a2, r2.nulls.trans a3, by rw [r2.field, a4]; simp⟩, r3, r4.trans a6⟩
    have step_q_esc' : parseProcessChar d lim s d.escapechar = .ok { s with state := .ESCAPE_IN_QUOTED_FIELD } := by
      simp [parseProcessChar, hst, g.eeol]
    have step_q_quote' : parseProcessChar d lim s d.quotechar =
        .ok { s with state := if d.doublequote then .QUOTE_IN_QUOTED_FIELD else .IN_FIELD } := by
      cases hdq : d.doublequote <;> simp [parseProcessChar, hst, g.qeol, g.qe, hq, hdq]
    have step_qq' : ∀ s1 : RSt, s1.state = .QUOTE_IN_QUOTED_FIELD → (s1.field.length : Int) < lim →
        parseProcessChar d lim s1 d.quotechar =
          .ok { s1 with field := s1.field ++ [d.quotechar], state := .IN_QUOTED_FIELD } := by
      intro s1 hs1 hlt
      simp [parseProcessChar, hs1, hq, addOk hlt, bind, Except.bind, pure, Except.pure]
    rcases joinChar_cases_q hq h1 with ⟨e1, _, _, a2, a3, _⟩ | ⟨e1, _, a1, a2⟩ | ⟨e1, _, _⟩ | ⟨e1, _, a2, a3⟩
    · subst e1
      exact fin _ (reach_cons (step_q_plain hst hc a3 a2 hl1) rfl) hst rfl rfl rfl rfl
    · subst e1; subst a1
      simp only [a2, if_true] at step_q_quote'
      exact fin _ (reach_cons step_q_quote' (reach_cons (step_qq' _ rfl hl1) rfl)) rfl rfl rfl rfl rfl
    · subst e1
      exact fin _ (reach_cons step_q_esc' (reach_cons (step_esc_q rfl hc hl1) rfl)) rfl rfl rfl rfl rfl
    · subst e1
      exact fin _ (reach_cons (step_q_plain hst hc a3 a2 hl1) rfl) hst rfl rfl rfl rfl

private theorem ppc_in_eq_after {d : Dialect} {lim : Int} {s : RSt} {c : Nat}
    (h1 : s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL) (hc : c ≠ EOL) :
    parseProcessChar d lim s c = inFieldStep d lim s c := by
  rcases h1 with h | h
  · simp [parseProcessChar, h]
  · simp [parseProcessChar, h, hc]

private theorem step_open_any {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting ≠ QUOTE_NONE)
    {s : RSt} (hs : s.state = .START_RECORD ∨ s.state = .START_FIELD) :
    parseProcessChar d lim s d.quotechar = .ok { s with state := .IN_QUOTED_FIELD, unquoted := false } := by
  rcases hs with h | h <;>
    simp [parseProcessChar, h, startFieldStep, g.qeol, g.qnl, g.skip, g.qe, hq, g.dq.symm, pure, Except.pure]

private theorem step_q_quote_any {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting ≠ QUOTE_NONE)
    {s : RSt} (hs : s.state = .IN_QUOTED_FIELD) :
    parseProcessChar d lim s d.quotechar =
      .ok { s with state := if d.doublequote then .QUOTE_IN_QUOTED_FIELD else .IN_FIELD } := by
  cases hdq : d.doublequote <;> simp [parseProcessChar, hs, g.qeol, g.qe, hq, hdq]

private theorem read_field_q {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting ≠ QUOTE_NONE)
    (f : List Nat) (s : RSt) (body : List Nat) (q1 : Bool)
    (hv : ∀ c ∈ f, c ≠ EOL) (hj : joinField d f q1 = .ok (body, true))
    (hst : s.state = .START_RECORD ∨ s.state = .START_FIELD) (he : s.field = [])
    (hl : (f.length : Int) ≤ lim) :
    ∃ s', parseChars d lim s ([d.quotechar] ++ body ++ [d.quotechar]) = (s', Option.none) ∧
      After s s' f ∧ (s'.state = .IN_FIELD ∨ s'.state = .QUOTE_IN_QUOTED_FIELD) ∧
      s'.unquoted = false := by
  have hb := joinField_body hj
  have hopen := step_open_any (lim := lim) g hq hst
  obtain ⟨s1, r1, r2, r3, r4⟩ := body_quoted_q (lim := lim) g hq f
    { s with state := .IN_QUOTED_FIELD, unquoted := false } body hv hb rfl (by simpa [he] using hl)
  have hclose := step_q_quote_any (lim := lim) g hq r3
  refine ⟨{ s1 with state := if d.doublequote then .QUOTE_IN_QUOTED_FIELD else .IN_FIELD }, ?_,
    ⟨r2.fields, r2.nulls, r2.field⟩, ?_, r4⟩
  · have hrest := reach_append r1 (reach_cons hclose (rfl :
      parseChars d lim { s1 with state := if d.doublequote then .QUOTE_IN_QUOTED_FIELD else .IN_FIELD } [] = _))
    simp only [List.cons_append, List.nil_append, List.singleton_append]
    exact reach_cons hopen (by simpa [List.append_assoc] using hrest)
  · cases hdq : d.doublequote <;> simp [hdq]

private theorem close_delim_none {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting = QUOTE_NONE) {s : RSt}
    (hc : s.state = .START_RECORD ∨ s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL)
    (hn : s.nullFields = false) :
    ∃ s', parseProcessChar d lim s d.delimiter = .ok s' ∧ s'.state = .START_FIELD ∧
      s'.field = [] ∧ s'.nullFields = false ∧ s'.fields = s.fields ++ [.str s.field] := by
  rcases hc with h | h | h | h
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .START_FIELD, unquoted := true },
      by simp [parseProcessChar, h, startFieldStep, g.deol, g.dnl, g.de, g.dq, g.skip, hq,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl, hn, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .START_FIELD, unquoted := true },
      by simp [parseProcessChar, h, startFieldStep, g.deol, g.dnl, g.de, g.dq, g.skip, hq,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl, hn, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .START_FIELD },
      by simp [parseProcessChar, h, inFieldStep, g.deol, g.dnl, g.de, hq,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl, hn, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .START_FIELD },
      by simp [parseProcessChar, h, inFieldStep, g.deol, g.dnl, g.de, hq,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl, hn, rfl⟩

private theorem close_delim_q {d : Dialect} {lim : Int} (g : GoodAny d) {s : RSt}
    (hc : s.state = .IN_FIELD ∨ s.state = .QUOTE_IN_QUOTED_FIELD)
    (hn : s.nullFields = false) (hu : s.unquoted = false) :
    ∃ s', parseProcessChar d lim s d.delimiter = .ok s' ∧ s'.state = .START_FIELD ∧
      s'.field = [] ∧ s'.nullFields = false ∧ s'.fields = s.fields ++ [.str s.field] := by
  rcases hc with h | h
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .START_FIELD },
      by simp [parseProcessChar, h, inFieldStep, g.deol, g.dnl, g.de,
        parseSaveField, hu, appendField, hn, bind, Except.bind, pure, Except.pure], rfl, rfl, hn, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .START_FIELD },
      by simp [parseProcessChar, h, inFieldStep, g.deol, g.dnl, g.de, g.dq,
        parseSaveField, hu, appendField, hn, bind, Except.bind, pure, Except.pure], rfl, rfl, hn, rfl⟩

private theorem close_nl_q {d : Dialect} {lim : Int} {s : RSt}
    (hc : s.state = .IN_FIELD ∨ s.state = .QUOTE_IN_QUOTED_FIELD)
    (hn : s.nullFields = false) (hu : s.unquoted = false)
    {c : Nat} (hnl : isNl c = true) (hq : c ≠ d.quotechar) (hd : c ≠ d.delimiter) (he : c ≠ EOL) :
    ∃ s', parseProcessChar d lim s c = .ok s' ∧ s'.state = .EAT_CRNL ∧
      s'.fields = s.fields ++ [.str s.field] := by
  rcases hc with h | h
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .EAT_CRNL },
      by simp [parseProcessChar, h, inFieldStep, hnl, he,
        parseSaveField, hu, appendField, hn, bind, Except.bind, pure, Except.pure], rfl, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .EAT_CRNL },
      by simp [parseProcessChar, h, inFieldStep, hnl, he, hq, hd,
        parseSaveField, hu, appendField, hn, bind, Except.bind, pure, Except.pure], rfl, rfl⟩

private theorem close_nl_none {d : Dialect} {lim : Int} (hqn : d.quoting = QUOTE_NONE) {s : RSt}
    (hc : s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL)
    (hn : s.nullFields = false) {c : Nat} (hnl : isNl c = true) (he : c ≠ EOL) :
    ∃ s', parseProcessChar d lim s c = .ok s' ∧ s'.state = .EAT_CRNL ∧
      s'.fields = s.fields ++ [.str s.field] := by
  rcases hc with h | h | h
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .EAT_CRNL, unquoted := true },
      by simp [parseProcessChar, h, startFieldStep, hnl, he, hqn,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .EAT_CRNL },
      by simp [parseProcessChar, h, inFieldStep, hnl, he, hqn,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl⟩
  · exact ⟨{ s with fields := s.fields ++ [.str s.field], field := [], state := .EAT_CRNL },
      by simp [parseProcessChar, h, inFieldStep, hnl, he, hqn,
        parseSaveField, QUOTE_NONE, QUOTE_NOTNULL, QUOTE_STRINGS, QUOTE_NONNUMERIC, appendField, hn,
        bind, Except.bind, pure, Except.pure], rfl, rfl⟩

private theorem line_end_q {d : Dialect} {lim : Int} (g : GoodAny d) (s : RSt)
    (hc : s.state = .IN_FIELD ∨ s.state = .QUOTE_IN_QUOTED_FIELD)
    (hn : s.nullFields = false) (hu : s.unquoted = false) :
    ∃ s1 s2, parseChars d lim s d.lineterminator = (s1, Option.none) ∧
      parseProcessCharP d lim s1 EOL = (s2, Option.none) ∧ s2.state = .START_RECORD ∧
      s2.fields = s.fields ++ [.str s.field] := by
  have n13 : isNl 13 = true := by decide
  have n10 : isNl 10 = true := by decide
  have e13 : (13 : Nat) ≠ EOL := by decide
  have e10 : (10 : Nat) ≠ EOL := by decide
  rcases g.lt with h | h | h
  · obtain ⟨t, a1, a2, a5⟩ := close_nl_q (lim := lim) hc hn hu n13 (nl_ne g.qnl n13) (nl_ne g.dnl n13) e13
    have h3 := (eatCrnl_proven d lim t 10 a2).2.1 n10
    have h4 := (eatCrnl_proven d lim t 10 a2).2.2
    exact ⟨t, _, by rw [h]; exact reach_cons a1 (reach_cons h3 rfl), pP_ok h4, rfl, a5⟩
  · obtain ⟨t, a1, a2, a5⟩ := close_nl_q (lim := lim) hc hn hu n10 (nl_ne g.qnl n10) (nl_ne g.dnl n10) e10
    have h4 := (eatCrnl_proven d lim t 10 a2).2.2
    exact ⟨t, _, by rw [h]; exact reach_cons a1 rfl, pP_ok h4, rfl, a5⟩
  · obtain ⟨t, a1, a2, a5⟩ := close_nl_q (lim := lim) hc hn hu n13 (nl_ne g.qnl n13) (nl_ne g.dnl n13) e13
    have h4 := (eatCrnl_proven d lim t 10 a2).2.2
    exact ⟨t, _, by rw [h]; exact reach_cons a1 rfl, pP_ok h4, rfl, a5⟩

private theorem line_end_none {d : Dialect} {lim : Int} (g : GoodAny d) (hqn : d.quoting = QUOTE_NONE) (s : RSt)
    (hc : s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL)
    (hn : s.nullFields = false) :
    ∃ s1 s2, parseChars d lim s d.lineterminator = (s1, Option.none) ∧
      parseProcessCharP d lim s1 EOL = (s2, Option.none) ∧ s2.state = .START_RECORD ∧
      s2.fields = s.fields ++ [.str s.field] := by
  have n13 : isNl 13 = true := by decide
  have n10 : isNl 10 = true := by decide
  have e13 : (13 : Nat) ≠ EOL := by decide
  have e10 : (10 : Nat) ≠ EOL := by decide
  rcases g.lt with h | h | h
  · obtain ⟨t, a1, a2, a5⟩ := close_nl_none (lim := lim) hqn hc hn n13 e13
    have h3 := (eatCrnl_proven d lim t 10 a2).2.1 n10
    have h4 := (eatCrnl_proven d lim t 10 a2).2.2
    exact ⟨t, _, by rw [h]; exact reach_cons a1 (reach_cons h3 rfl), pP_ok h4, rfl, a5⟩
  · obtain ⟨t, a1, a2, a5⟩ := close_nl_none (lim := lim) hqn hc hn n10 e10
    have h4 := (eatCrnl_proven d lim t 10 a2).2.2
    exact ⟨t, _, by rw [h]; exact reach_cons a1 rfl, pP_ok h4, rfl, a5⟩
  · obtain ⟨t, a1, a2, a5⟩ := close_nl_none (lim := lim) hqn hc hn n13 e13
    have h4 := (eatCrnl_proven d lim t 10 a2).2.2
    exact ⟨t, _, by rw [h]; exact reach_cons a1 rfl, pP_ok h4, rfl, a5⟩

private theorem line_end_empty_any {d : Dialect} {lim : Int} (g : GoodAny d) (s : RSt) (hst : s.state = .START_RECORD) :
    ∃ s1 s2, parseChars d lim s d.lineterminator = (s1, Option.none) ∧
      parseProcessCharP d lim s1 EOL = (s2, Option.none) ∧ s2.state = .START_RECORD ∧
      s2.fields = s.fields := by
  have n13 : isNl 13 = true := by decide
  have n10 : isNl 10 = true := by decide
  have e13 : (13 : Nat) ≠ EOL := by decide
  have e10 : (10 : Nat) ≠ EOL := by decide
  have st : ∀ c, isNl c = true → c ≠ EOL →
      parseProcessChar d lim s c = .ok { s with state := .EAT_CRNL } := by
    intro c h1 h2; simp [parseProcessChar, hst, h1, h2]
  rcases g.lt with h | h | h
  · have h3 := (eatCrnl_proven d lim { s with state := .EAT_CRNL } 10 rfl).2.1 n10
    have h4 := (eatCrnl_proven d lim { s with state := .EAT_CRNL } 10 rfl).2.2
    exact ⟨_, _, by rw [h]; exact reach_cons (st 13 n13 e13) (reach_cons h3 rfl), pP_ok h4, rfl, rfl⟩
  · have h4 := (eatCrnl_proven d lim { s with state := .EAT_CRNL } 10 rfl).2.2
    exact ⟨_, _, by rw [h]; exact reach_cons (st 10 n10 e10) rfl, pP_ok h4, rfl, rfl⟩
  · have h4 := (eatCrnl_proven d lim { s with state := .EAT_CRNL } 10 rfl).2.2
    exact ⟨_, _, by rw [h]; exact reach_cons (st 13 n13 e13) rfl, pP_ok h4, rfl, rfl⟩

/-! `ChainQ` carries `q = initialQuoted d (.str f)` on each step. -/
private inductive ChainQ (d : Dialect) : List (List Nat) → List Nat → Int → List Nat → Int → Prop
  | nil (b : List Nat) (n : Int) : ChainQ d [] b n b n
  | cons {f : List Nat} {fs : List (List Nat)} {b b1 b2 : List Nat} {n n1 n2 : Int} :
      joinAppend d b n (some f) (initialQuoted d (.str f)) = .ok (b1, n1) →
      ChainQ d fs b1 n1 b2 n2 →
      ChainQ d (f :: fs) b n b2 n2

private theorem fieldLoop_strsQ {d : Dialect} : ∀ (fields : List (List Nat)) (fuel : Nat) (c c' : WCtx) (nf nf' : Bool),
    fieldLoop d fuel c (fields.map fun f => .ret (.str f)) nf = (c', .ok nf') →
    ChainQ d fields c.buf c.numFields c'.buf c'.numFields ∧ c'.written = c.written ∧ c'.calls = c.calls ∧
      (fields ≠ [] → nf' = false) := by
  intro fields
  induction fields with
  | nil =>
    intro fuel c c' nf nf' h
    cases fuel with
    | zero => simp [fieldLoop] at h
    | succ k =>
      simp only [List.map_nil, fieldLoop, Prod.mk.injEq, Except.ok.injEq] at h
      rw [← h.1]
      exact ⟨.nil _ _, rfl, rfl, fun e => absurd rfl e⟩
  | cons f fs ih =>
    intro fuel c c' nf nf' h
    cases fuel with
    | zero => simp [fieldLoop] at h
    | succ k =>
      simp only [List.map_cons, fieldLoop, Obj.asStr] at h
      cases hj : joinAppend d c.buf c.numFields (some f) (initialQuoted d (.str f)) with
      | error e => simp [hj] at h
      | ok v =>
        obtain ⟨b, n⟩ := v
        simp only [hj] at h
        obtain ⟨r1, r2, r3, r4⟩ := ih k _ _ _ _ h
        refine ⟨.cons hj r1, r2, r3, fun _ => ?_⟩
        by_cases he : fs = []
        · subst he
          cases k with
          | zero => simp [fieldLoop] at h
          | succ j =>
            simp only [List.map_nil, fieldLoop, Prod.mk.injEq, Except.ok.injEq] at h
            exact h.2.symm
        · exact r4 he

private theorem body_none {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting = QUOTE_NONE) :
    ∀ (f : List Nat) (s : RSt) (body : List Nat),
      (∀ c ∈ f, c ≠ EOL) → joinField d f false = .ok (body, false) →
      (s.state = .START_RECORD ∨ s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL) →
      (s.field.length : Int) + (f.length : Int) ≤ lim →
      ∃ s', parseChars d lim s body = (s', Option.none) ∧ After s s' f ∧
        (f = [] → s' = s ∧ body = []) ∧
        (f ≠ [] → s'.state = .IN_FIELD ∨ s'.state = .AFTER_ESCAPED_CRNL) := by
  intro f
  induction f with
  | nil =>
    intro s body _ h _ _
    simp only [joinField, Except.ok.injEq, Prod.mk.injEq, and_true] at h
    subst h; exact ⟨s, rfl, ⟨rfl, rfl, by simp⟩, fun _ => ⟨rfl, rfl⟩, fun h => absurd rfl h⟩
  | cons c cs ih =>
    intro s body hv h hst hl
    obtain ⟨pre, q1, rest, h1, h2, hb⟩ := joinField_cons h
    have hc : c ≠ EOL := hv c (by simp)
    have hv2 : ∀ x ∈ cs, x ≠ EOL := fun x hx => hv x (by simp [hx])
    obtain ⟨hl1, _⟩ := valid_tail hl
    obtain ⟨hq1, hcases⟩ := joinChar_cases_none hq h1
    subst hq1
    have h2' : joinField d cs false = .ok (rest, false) := by simpa using h2
    have hcases_s : s.state = .START_RECORD ∨ s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL := hst
    have fin : ∀ (s1 : RSt), parseChars d lim s (pre ++ [c]) = (s1, Option.none) →
        (s1.state = .IN_FIELD ∨ s1.state = .AFTER_ESCAPED_CRNL) →
        s1.fields = s.fields → s1.nullFields = s.nullFields → s1.field = s.field ++ [c] →
        ∃ s', parseChars d lim s body = (s', Option.none) ∧ After s s' (c :: cs) ∧
          (c :: cs = [] → s' = s ∧ body = []) ∧
          (c :: cs ≠ [] → s'.state = .IN_FIELD ∨ s'.state = .AFTER_ESCAPED_CRNL) := by
      intro s1 a5 a1 a2 a3 a4
      obtain ⟨s', r1, r2, r3, r4⟩ := ih s1 rest hv2 h2' (.inr (.inr a1)) (by
        rw [a4]; simp only [List.length_append, List.length_cons, List.length_nil]
        simp only [List.length_cons] at hl; omega)
      refine ⟨s', by rw [hb]; exact reach_append a5 r1,
        ⟨r2.fields.trans a2, r2.nulls.trans a3, by rw [r2.field, a4]; simp⟩,
        (fun e => by cases e), fun _ => ?_⟩
      by_cases he : cs = []
      · obtain ⟨e1, _⟩ := r3 he; rw [e1]; exact a1
      · exact r4 he
    have step_s_esc : ∀ (hs : s.state = .START_RECORD ∨ s.state = .START_FIELD),
        parseProcessChar d lim s d.escapechar = .ok { s with state := .ESCAPED_CHAR, unquoted := true } := by
      intro hs; rcases hs with hs | hs <;> simp [parseProcessChar, hs, startFieldStep, g.eeol, g.enl, hq, pure, Except.pure]
    have step_i_esc : (s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL) →
        parseProcessChar d lim s d.escapechar = .ok { s with state := .ESCAPED_CHAR } := by
      intro hs; rw [ppc_in_eq_after hs g.eeol]; simp [inFieldStep, g.eeol, g.enl, pure, Except.pure]
    have step_s_plain : ∀ (hs : s.state = .START_RECORD ∨ s.state = .START_FIELD),
        c ≠ d.delimiter → c ≠ d.escapechar → c ≠ d.quotechar → isNl c = false →
        parseProcessChar d lim s c =
          .ok { s with state := .IN_FIELD, field := s.field ++ [c], unquoted := true } := by
      intro hs a1 a2 a3 a4
      have ha : ∀ t : RSt, t.field = s.field → parseAddChar lim t c = .ok { t with field := s.field ++ [c] } := by
        intro t ht; rw [addOk (by rw [ht]; exact hl1) c, ht]
      rcases hs with hs | hs <;> simp [parseProcessChar, hs, startFieldStep, hc, a1, a2, a3, a4, g.skip, ha,
        bind, Except.bind, pure, Except.pure]
    have step_i_plain : ∀ (hs : s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL),
        c ≠ d.delimiter → c ≠ d.escapechar → isNl c = false →
        parseProcessChar d lim s c = .ok { s with field := s.field ++ [c] } := by
      intro hs a1 a2 a4
      rw [ppc_in_eq_after hs hc]
      simp [inFieldStep, hc, a1, a2, a4, addOk hl1, bind, Except.bind, pure, Except.pure]
    rcases hcases with ⟨e1, a1, a2, a3, a4⟩ | ⟨e1, _⟩
    · subst e1
      rcases hcases_s with hs | hs | hs | hs
      · exact fin _ (reach_cons (step_s_plain (.inl hs) a1 a2 a3 a4) rfl) (.inl rfl) rfl rfl rfl
      · exact fin _ (reach_cons (step_s_plain (.inr hs) a1 a2 a3 a4) rfl) (.inl rfl) rfl rfl rfl
      · exact fin _ (reach_cons (step_i_plain (.inl hs) a1 a2 a4) rfl) (.inl hs) rfl rfl rfl
      · exact fin _ (reach_cons (step_i_plain (.inr hs) a1 a2 a4) rfl) (.inr hs) rfl rfl rfl
    · subst e1
      by_cases hnlc : isNl c = true
      · have step_esc_nl : ∀ s1 : RSt, s1.state = .ESCAPED_CHAR → (s1.field.length : Int) < lim →
            parseProcessChar d lim s1 c = .ok { s1 with field := s1.field ++ [c], state := .AFTER_ESCAPED_CRNL } := by
          intro s1 hs1 hlt; simp [parseProcessChar, hs1, hc, hnlc, addOk hlt, bind, Except.bind, pure, Except.pure]
        rcases hcases_s with hs | hs | hs | hs
        · exact fin _ (reach_cons (step_s_esc (.inl hs)) (reach_cons (step_esc_nl _ rfl hl1) rfl)) (.inr rfl) rfl rfl rfl
        · exact fin _ (reach_cons (step_s_esc (.inr hs)) (reach_cons (step_esc_nl _ rfl hl1) rfl)) (.inr rfl) rfl rfl rfl
        · exact fin _ (reach_cons (step_i_esc (.inl hs)) (reach_cons (step_esc_nl _ rfl hl1) rfl)) (.inr rfl) rfl rfl rfl
        · exact fin _ (reach_cons (step_i_esc (.inr hs)) (reach_cons (step_esc_nl _ rfl hl1) rfl)) (.inr rfl) rfl rfl rfl
      · have hnlf : isNl c = false := by cases h' : isNl c <;> simp_all
        rcases hcases_s with hs | hs | hs | hs
        · exact fin _ (reach_cons (step_s_esc (.inl hs)) (reach_cons (step_escaped rfl hc hnlf hl1) rfl)) (.inl rfl) rfl rfl rfl
        · exact fin _ (reach_cons (step_s_esc (.inr hs)) (reach_cons (step_escaped rfl hc hnlf hl1) rfl)) (.inl rfl) rfl rfl rfl
        · exact fin _ (reach_cons (step_i_esc (.inl hs)) (reach_cons (step_escaped rfl hc hnlf hl1) rfl)) (.inl rfl) rfl rfl rfl
        · exact fin _ (reach_cons (step_i_esc (.inr hs)) (reach_cons (step_escaped rfl hc hnlf hl1) rfl)) (.inl rfl) rfl rfl rfl

private theorem joinAppend_ok_q {d : Dialect} (g : GoodAny d) {b b1 : List Nat} {n n1 : Int} {f : List Nat} {q : Bool}
    (h : joinAppend d b n (some f) q = .ok (b1, n1)) :
    ∃ body q2, joinField d f q = .ok (body, q2) ∧ n1 = cIntWrap (n + 1) ∧
      b1 = b ++ (if n > 0 then [d.delimiter] else []) ++
        (if q2 then [d.quotechar] else []) ++ body ++ (if q2 then [d.quotechar] else []) := by
  unfold joinAppend at h
  simp only [Option.getD_some, g.skip, and_false, Bool.false_eq_true, ↓reduceIte,
    bind, Except.bind, pure, Except.pure] at h
  cases hj : joinField d f q with
  | error e => simp [hj] at h
  | ok v =>
    obtain ⟨body, q2⟩ := v
    simp only [hj, Except.ok.injEq, Prod.mk.injEq] at h
    exact ⟨body, q2, rfl, h.2.symm, h.1.symm⟩

private theorem read_rest_q' {d : Dialect} {lim : Int} (g : GoodAny d)
    (hq : d.quoting = QUOTE_NONNUMERIC ∨ d.quoting = QUOTE_STRINGS ∨ d.quoting = QUOTE_NOTNULL) :
    ∀ {fs : List (List Nat)} {b b2 : List Nat} {n n2 : Int},
      ChainQ d fs b n b2 n2 → 1 ≤ n → n + fs.length ≤ 2 ^ 31 - 1 →
      (∀ f ∈ fs, (∀ c ∈ f, c ≠ EOL) ∧ (f.length : Int) ≤ lim) →
      ∀ s : RSt, (s.state = .IN_FIELD ∨ s.state = .QUOTE_IN_QUOTED_FIELD) →
        s.nullFields = false → s.unquoted = false →
      ∃ X s', b2 = b ++ X ∧ parseChars d lim s X = (s', Option.none) ∧
        (s'.state = .IN_FIELD ∨ s'.state = .QUOTE_IN_QUOTED_FIELD) ∧
        s'.nullFields = false ∧ s'.unquoted = false ∧
        s'.fields ++ [.str s'.field] = s.fields ++ [.str s.field] ++ fs.map Field.str := by
  have hqne : d.quoting ≠ QUOTE_NONE := by rcases hq with h | h | h <;> rw [h] <;> decide
  have hiq : ∀ f : List Nat, initialQuoted d (.str f) = true := by
    intro f; rcases hq with h | h | h <;> simp [initialQuoted, h, Obj.isNumber, Obj.asStr,
      QUOTE_NONNUMERIC, QUOTE_ALL, QUOTE_STRINGS, QUOTE_NOTNULL]
  intro fs b b2 n n2 h
  induction h with
  | nil b n =>
    intro _ _ _ s hc hn hu
    exact ⟨[], s, by simp, rfl, hc, hn, hu, by simp⟩
  | @cons f fs b b1 b2 n n1 n2 h1 _ ih =>
    intro h3 h4 hv s hc hn hu
    rw [hiq f] at h1
    obtain ⟨body, q2, hj, hw, hb⟩ := joinAppend_ok_q g h1
    have hq2 : q2 = true := joinField_true hj
    subst hq2
    simp only [List.length_cons] at h4
    have hw' : cIntWrap (n + 1) = n + 1 := by unfold cIntWrap; omega
    have e : n1 = n + 1 := by rw [hw, hw']
    subst e
    obtain ⟨hv1, hv2⟩ := hv f (by simp)
    obtain ⟨s1, a1, a2, a3, a4, a5⟩ := close_delim_q (lim := lim) g hc hn hu
    obtain ⟨s2, r1, r2, r3, r4⟩ := read_field_q (lim := lim) g hqne f s1 body true hv1 hj (.inr a2) a3 hv2
    obtain ⟨X, s', e1, e2, e3, e4, e5, e6⟩ := ih (by omega) (by omega)
      (fun x hx => hv x (by simp [hx])) s2 r3 (by rw [r2.nulls]; exact a4) r4
    have hp : (n > 0) := by omega
    rw [if_pos hp] at hb
    simp only [if_true] at hb
    refine ⟨d.delimiter :: ([d.quotechar] ++ body ++ [d.quotechar]) ++ X,
      s', ?_, reach_cons a1 (reach_append r1 e2), e3, e4, e5, ?_⟩
    · rw [e1, hb]; simp [List.append_assoc]
    · rw [e6, r2.fields, a5, r2.field, a3]; simp [List.append_assoc]

private theorem read_rest_none {d : Dialect} {lim : Int} (g : GoodAny d) (hq : d.quoting = QUOTE_NONE) :
    ∀ {fs : List (List Nat)} {b b2 : List Nat} {n n2 : Int},
      ChainQ d fs b n b2 n2 → 1 ≤ n → n + fs.length ≤ 2 ^ 31 - 1 →
      (∀ f ∈ fs, (∀ c ∈ f, c ≠ EOL) ∧ (f.length : Int) ≤ lim) →
      ∀ s : RSt, (s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL) →
        s.nullFields = false →
      ∃ X s', b2 = b ++ X ∧ parseChars d lim s X = (s', Option.none) ∧
        (s'.state = .START_FIELD ∨ s'.state = .IN_FIELD ∨ s'.state = .AFTER_ESCAPED_CRNL) ∧
        s'.nullFields = false ∧
        s'.fields ++ [.str s'.field] = s.fields ++ [.str s.field] ++ fs.map Field.str := by
  have hiq : ∀ f : List Nat, initialQuoted d (.str f) = false := by
    intro f; simp [initialQuoted, hq, QUOTE_NONE, QUOTE_NONNUMERIC, QUOTE_ALL, QUOTE_STRINGS, QUOTE_NOTNULL]
  intro fs b b2 n n2 h
  induction h with
  | nil b n =>
    intro _ _ _ s hc hn
    exact ⟨[], s, by simp, rfl, hc, hn, by simp⟩
  | @cons f fs b b1 b2 n n1 n2 h1 _ ih =>
    intro h3 h4 hv s hc hn
    rw [hiq f] at h1
    obtain ⟨body, q2, hj, hw, hb⟩ := joinAppend_ok_q g h1
    have hq2 : q2 = false := joinField_none_false hq f body q2 hj
    subst hq2
    simp only [List.length_cons] at h4
    have hw' : cIntWrap (n + 1) = n + 1 := by unfold cIntWrap; omega
    have e : n1 = n + 1 := by rw [hw, hw']
    subst e
    obtain ⟨hv1, hv2⟩ := hv f (by simp)
    have hc' : s.state = .START_RECORD ∨ s.state = .START_FIELD ∨ s.state = .IN_FIELD ∨ s.state = .AFTER_ESCAPED_CRNL := by
      rcases hc with h | h | h
      · exact .inr (.inl h)
      · exact .inr (.inr (.inl h))
      · exact .inr (.inr (.inr h))
    obtain ⟨s1, a1, a2, a3, a4, a5⟩ := close_delim_none (lim := lim) g hq hc' hn
    obtain ⟨s2, r1, r2, r3, r4⟩ := body_none (lim := lim) g hq f s1 body hv1 hj (.inr (.inl a2)) (by rw [a3]; simpa using hv2)
    have hs2 : s2.state = .START_FIELD ∨ s2.state = .IN_FIELD ∨ s2.state = .AFTER_ESCAPED_CRNL := by
      by_cases hf : f = []
      · rw [(r3 hf).1]; exact .inl a2
      · exact .inr (r4 hf)
    obtain ⟨X, s', e1, e2, e3, e4, e5⟩ := ih (by omega) (by omega)
      (fun x hx => hv x (by simp [hx])) s2 hs2 (by rw [r2.nulls]; exact a4)
    have hp : (n > 0) := by omega
    rw [if_pos hp] at hb
    simp only [Bool.false_eq_true, if_false, List.nil_append, List.append_nil] at hb
    refine ⟨d.delimiter :: body ++ X, s', ?_, reach_cons a1 (reach_append r1 e2), e3, e4, ?_⟩
    · rw [e1, hb]; simp [List.append_assoc]
    · rw [e5, r2.fields, a5, r2.field, a3]; simp [List.append_assoc]

private theorem chainQ_nil_inv {d : Dialect} {b b2 : List Nat} {n n2 : Int} (h : ChainQ d [] b n b2 n2) :
    b2 = b ∧ n2 = n := by
  cases h; exact ⟨rfl, rfl⟩

private theorem chainQ_cons_inv {d : Dialect} {f : List Nat} {fs : List (List Nat)} {b b2 : List Nat} {n n2 : Int}
    (h : ChainQ d (f :: fs) b n b2 n2) :
    ∃ b1 n1, joinAppend d b n (some f) (initialQuoted d (.str f)) = .ok (b1, n1) ∧ ChainQ d fs b1 n1 b2 n2 := by
  cases h with
  | cons h1 h2 => exact ⟨_, _, h1, h2⟩

private theorem finish_none_no_empty {d : Dialect} (hq : d.quoting = QUOTE_NONE)
    {k : Nat} {c c' : WCtx} {nf : Bool} {o : Obj}
    (h : finishRow d k c nf = (c', .ok o)) : ¬(c.numFields > 0 ∧ c.buf.isEmpty = true) := by
  cases k with
  | zero => simp [finishRow] at h
  | succ j =>
    intro hb
    simp only [finishRow] at h
    rw [if_pos hb, if_pos (Or.inl hq)] at h
    cases h

theorem csvRoundTripAnyQuoting_proven : CsvRoundTripAnyQuoting := by
  intro a d row lim fuel g' c o t hd h2 h3 h4 h5 h6 hlen hv hw ht
  obtain ⟨g, hq0, hq5⟩ := goodAny_of hd h2 h3 h4 h5 h6
  have hcases_q : (d.quoting = QUOTE_MINIMAL ∨ d.quoting = QUOTE_ALL) ∨
      (d.quoting = QUOTE_NONNUMERIC ∨ d.quoting = QUOTE_STRINGS ∨ d.quoting = QUOTE_NOTNULL) ∨
      d.quoting = QUOTE_NONE := by
    unfold QUOTE_MINIMAL QUOTE_ALL QUOTE_NONNUMERIC QUOTE_NONE QUOTE_STRINGS QUOTE_NOTNULL
    omega
  rcases hcases_q with hmin | hq_str | hq_none
  · exact csvRoundTripNoSkip_proven a d row lim fuel g' c o t hd hmin h2 h3 h4 h5 h6 hlen hv hw ht
  · -- QUOTE_NONNUMERIC / QUOTE_STRINGS / QUOTE_NOTNULL
    have hqne : d.quoting ≠ QUOTE_NONE := by rcases hq_str with h | h | h <;> rw [h] <;> decide
    have hiq : ∀ f : List Nat, initialQuoted d (.str f) = true := by
      intro f; rcases hq_str with h | h | h <;> simp [initialQuoted, h, Obj.isNumber, Obj.asStr,
        QUOTE_NONNUMERIC, QUOTE_ALL, QUOTE_STRINGS, QUOTE_NOTNULL]
    have hEOL : ∀ x : Nat, x < 0x110000 → x ≠ EOL := by intro x hx e; rw [e] at hx; revert hx; decide
    have hv' : ∀ f ∈ row, (∀ x ∈ f, x ≠ EOL) ∧ (f.length : Int) ≤ lim :=
      fun f hf => ⟨fun x hx => hEOL x ((hv f hf).2 x hx), (hv f hf).1⟩
    cases fuel with
    | zero => simp [writerowM] at hw
    | succ k =>
      have hi : (rowObj row).getIter = .ok (row.map fun f => .ret (.str f)) := rfl
      simp only [writerowM, hi] at hw
      cases hf : fieldLoop d k { ({} : WCtx) with buf := [], numFields := 0 }
          (row.map fun f => .ret (.str f)) false with
      | mk c1 r =>
        cases r with
        | error e => simp [hf] at hw
        | ok nf =>
          simp only [hf] at hw
          obtain ⟨hchain, hwr, hca, _⟩ := fieldLoop_strsQ row k _ c1 false nf hf
          have hfinal : ∃ s, parseLine d lim (parseReset {}) t = (s, Option.none) ∧
              s.state = .START_RECORD ∧ s.fields = row.map Field.str := by
            have hs0 : (parseReset ({} : RSt)).state = .START_RECORD := rfl
            cases row with
            | nil =>
              obtain ⟨hb, hn⟩ := chainQ_nil_inv hchain
              obtain ⟨s1, s2, a1, a2, a3, a4⟩ := line_end_empty_any (lim := lim) g (parseReset {}) hs0
              have := finish_plain hw hca hwr (by rw [hn]; simp)
              rw [ht] at this
              have ht' : t = d.lineterminator := by simpa [hb] using this
              exact ⟨s2, by rw [ht']; exact parseLine_of (rfl : parseChars d lim (parseReset {}) [] = _) a1 a2, a3, a4⟩
            | cons f0 rest =>
              obtain ⟨b1, n1, hj, hrest⟩ := chainQ_cons_inv hchain
              rw [hiq f0] at hj
              obtain ⟨body, q2, hjf, hn1, hb1⟩ := joinAppend_ok_q g hj
              have hq2 : q2 = true := joinField_true hjf
              subst hq2
              have hn1' : n1 = 1 := by rw [hn1]; decide
              subst hn1'
              obtain ⟨hv1, hv2⟩ := hv' f0 (by simp)
              obtain ⟨s1, r1, r2, r3, r4⟩ := read_field_q (lim := lim) g hqne f0 (parseReset {}) body true hv1
                hjf (.inl hs0) rfl hv2
              have hb1' : b1 = [d.quotechar] ++ body ++ [d.quotechar] := by
                simpa [List.append_assoc] using hb1
              simp only [List.length_cons] at hlen
              obtain ⟨X, s', e1, e2, e3, e4, e5, e6⟩ := read_rest_q' (lim := lim) g hq_str hrest (Int.le_refl 1)
                (by omega) (fun x hx => hv' x (by simp [hx])) s1 r3 (by rw [r2.nulls]; rfl) r4
              have hall := reach_append r1 e2
              rw [← hb1'] at hall
              have hfields : s'.fields ++ [.str s'.field] = (f0 :: rest).map Field.str := by
                rw [e6, r2.fields, r2.field]; simp [parseReset]
              obtain ⟨s3, s4, a1, a2, a3, a4⟩ := line_end_q (lim := lim) g s' e3 e4 e5
              have hnb : ¬(c1.numFields > 0 ∧ c1.buf.isEmpty = true) := by
                rintro ⟨_, hemp⟩
                have hnil : c1.buf = [] := List.isEmpty_iff.1 hemp
                rw [e1, hb1'] at hnil; simp at hnil
              have := finish_plain hw hca hwr hnb
              rw [ht] at this
              have ht' : t = c1.buf ++ d.lineterminator := by simpa using this
              exact ⟨s4, by rw [ht', e1]; exact parseLine_of hall a1 a2, a3, by rw [a4]; exact hfields⟩
          obtain ⟨s, hp, hst, hfs⟩ := hfinal
          have hl := loop_line d (g' + 1) { s := parseReset {}, acts := [.ret (.str t)], limit := lim }
            (.str t) t [] s rfl rfl rfl hp hst
          rw [show g' + 4 = (g' + 3) + 1 from rfl, readerNext_succ]
          have hk := congrArg Prod.snd hl
          rw [← hfs]; exact hk
  · -- QUOTE_NONE
    have hiq : ∀ f : List Nat, initialQuoted d (.str f) = false := by
      intro f; simp [initialQuoted, hq_none, QUOTE_NONE, QUOTE_NONNUMERIC, QUOTE_ALL, QUOTE_STRINGS, QUOTE_NOTNULL]
    have hEOL : ∀ x : Nat, x < 0x110000 → x ≠ EOL := by intro x hx e; rw [e] at hx; revert hx; decide
    have hv' : ∀ f ∈ row, (∀ x ∈ f, x ≠ EOL) ∧ (f.length : Int) ≤ lim :=
      fun f hf => ⟨fun x hx => hEOL x ((hv f hf).2 x hx), (hv f hf).1⟩
    cases fuel with
    | zero => simp [writerowM] at hw
    | succ k =>
      have hi : (rowObj row).getIter = .ok (row.map fun f => .ret (.str f)) := rfl
      simp only [writerowM, hi] at hw
      cases hf : fieldLoop d k { ({} : WCtx) with buf := [], numFields := 0 }
          (row.map fun f => .ret (.str f)) false with
      | mk c1 r =>
        cases r with
        | error e => simp [hf] at hw
        | ok nf =>
          simp only [hf] at hw
          obtain ⟨hchain, hwr, hca, _⟩ := fieldLoop_strsQ row k _ c1 false nf hf
          have hnb : ¬(c1.numFields > 0 ∧ c1.buf.isEmpty = true) := finish_none_no_empty hq_none hw
          have hfin_eq : t = c1.buf ++ d.lineterminator := by
            have := finish_plain hw hca hwr hnb
            rw [ht] at this; simpa using this
          have hfinal : ∃ s, parseLine d lim (parseReset {}) t = (s, Option.none) ∧
              s.state = .START_RECORD ∧ s.fields = row.map Field.str := by
            have hs0 : (parseReset ({} : RSt)).state = .START_RECORD := rfl
            cases row with
            | nil =>
              obtain ⟨hb, _⟩ := chainQ_nil_inv hchain
              obtain ⟨s1, s2, a1, a2, a3, a4⟩ := line_end_empty_any (lim := lim) g (parseReset {}) hs0
              exact ⟨s2, by rw [hfin_eq, hb]; exact parseLine_of (rfl : parseChars d lim (parseReset {}) [] = _) a1 a2, a3, a4⟩
            | cons f0 rest =>
              obtain ⟨b1, n1, hj, hrest⟩ := chainQ_cons_inv hchain
              rw [hiq f0] at hj
              obtain ⟨body, q2, hjf, hn1, hb1⟩ := joinAppend_ok_q g hj
              have hq2 : q2 = false := joinField_none_false hq_none f0 body q2 hjf
              subst hq2
              have hn1' : n1 = 1 := by rw [hn1]; decide
              subst hn1'
              obtain ⟨hv1, hv2⟩ := hv' f0 (by simp)
              obtain ⟨s1, r1, r2, r3, r4⟩ := body_none (lim := lim) g hq_none f0 (parseReset {}) body hv1
                hjf (.inl hs0) (by simpa [parseReset] using hv2)
              have hb1' : b1 = body := by
                simpa [Bool.false_eq_true, if_false] using hb1
              have hs1_st : s1.state = .START_RECORD ∨ s1.state = .START_FIELD ∨ s1.state = .IN_FIELD ∨ s1.state = .AFTER_ESCAPED_CRNL := by
                by_cases hf0 : f0 = []
                · rw [(r3 hf0).1]; exact .inl hs0
                · exact .inr (.inr (r4 hf0))
              simp only [List.length_cons] at hlen
              cases rest with
              | nil =>
                obtain ⟨hb2, hn2⟩ := chainQ_nil_inv hrest
                have hf0_ne : f0 ≠ [] := by
                  intro hf0
                  have hbody_nil : body = [] := (r3 hf0).2
                  apply hnb
                  refine ⟨by omega, ?_⟩
                  rw [hb2, hb1', hbody_nil]; rfl
                have hc3 : s1.state = .START_FIELD ∨ s1.state = .IN_FIELD ∨ s1.state = .AFTER_ESCAPED_CRNL := .inr (r4 hf0_ne)
                obtain ⟨s3, s4, a1, a2, a3, a4⟩ := line_end_none (lim := lim) g hq_none s1 hc3 (by rw [r2.nulls]; rfl)
                have hfields : s4.fields = [Field.str f0] := by
                  rw [a4, r2.fields, r2.field]; simp [parseReset]
                exact ⟨s4, by rw [hfin_eq, hb2, hb1']; exact parseLine_of r1 a1 a2, a3, hfields⟩
              | cons f1 rest' =>
                obtain ⟨b2, n2, hj1, hrest'⟩ := chainQ_cons_inv hrest
                rw [hiq f1] at hj1
                obtain ⟨body1, q2', hjf1, hn2, hb2⟩ := joinAppend_ok_q g hj1
                have hq2' : q2' = false := joinField_none_false hq_none f1 body1 q2' hjf1
                subst hq2'
                have hn2' : n2 = 2 := by rw [hn2]; decide
                subst hn2'
                obtain ⟨hv1', hv2'⟩ := hv' f1 (by simp)
                obtain ⟨s1d, d1, d2, d3, d4, d5⟩ := close_delim_none (lim := lim) g hq_none hs1_st (by rw [r2.nulls]; rfl)
                obtain ⟨s2, r1', r2', r3', r4'⟩ := body_none (lim := lim) g hq_none f1 s1d body1 hv1'
                  hjf1 (.inr (.inl d2)) (by rw [d3]; simpa using hv2')
                have hs2_st : s2.state = .START_FIELD ∨ s2.state = .IN_FIELD ∨ s2.state = .AFTER_ESCAPED_CRNL := by
                  by_cases hf1 : f1 = []
                  · rw [(r3' hf1).1]; exact .inl d2
                  · exact .inr (r4' hf1)
                obtain ⟨X, s', e1, e2, e3, e4, e5⟩ := read_rest_none (lim := lim) g hq_none hrest' (by decide)
                  (by simp only [List.length_cons] at hlen; omega)
                  (fun x hx => hv' x (by simp [hx])) s2 hs2_st (by rw [r2'.nulls]; exact d4)
                have hb2' : b2 = b1 ++ d.delimiter :: body1 := by
                  simp only [Bool.false_eq_true, if_false, List.nil_append, List.append_nil,
                    show (1 : Int) > 0 by decide, if_true] at hb2
                  simpa [List.append_assoc] using hb2
                have hall : parseChars d lim (parseReset {}) c1.buf = (s', Option.none) := by
                  rw [e1, hb2', hb1', List.append_assoc]
                  exact reach_append r1 (reach_cons d1 (reach_append r1' e2))
                obtain ⟨s3, s4, a1, a2, a3, a4⟩ := line_end_none (lim := lim) g hq_none s' e3 e4
                have hfields : s4.fields = (f0 :: f1 :: rest').map Field.str := by
                  rw [a4, e5, r2'.fields, d5, r2.fields, r2'.field, d3, r2.field]
                  simp [parseReset]
                exact ⟨s4, by rw [hfin_eq]; exact parseLine_of hall a1 a2, a3, hfields⟩
          obtain ⟨s, hp, hst, hfs⟩ := hfinal
          have hl := loop_line d (g' + 1) { s := parseReset {}, acts := [.ret (.str t)], limit := lim }
            (.str t) t [] s rfl rfl rfl hp hst
          rw [show g' + 4 = (g' + 3) + 1 from rfl, readerNext_succ]
          have hk := congrArg Prod.snd hl
          rw [← hfs]; exact hk


end Csv

section Difflib

open PyLean PyLean.TextLibs.Difflib

set_option linter.unusedSimpArgs false
set_option linter.deprecated false

private def diagLen (b : List Nat) (pop : List Nat) (alo : Nat) : Nat → Nat
  | 0 => 0
  | i + 1 =>
    if i < alo then 0
    else match b[i]? with
      | some x => if pop.contains x then 0 else diagLen b pop alo i + 1
      | none => 0

private theorem diagLen_le (b pop : List Nat) (alo i : Nat) : diagLen b pop alo i ≤ i - alo := by
  induction i with
  | zero => simp [diagLen]
  | succ i ih =>
    unfold diagLen
    split
    · omega
    · split
      · split <;> omega
      · omega

private theorem diagLen_zero_of_le (b pop : List Nat) (alo i : Nat) (h : i ≤ alo) :
    diagLen b pop alo i = 0 := by
  cases i with
  | zero => rfl
  | succ i => unfold diagLen; rw [if_pos (by omega)]

private def NonPopB (s : SM) : Prop :=
  ∀ e x, s.b[e]? = some x → s.bpopular.contains x = false → e ∈ lookupIdx s.b2j x

private def RowInv (s : SM) (alo i : Nat) (m : List (Nat × Nat)) : Prop :=
  (∀ j v, m.lookup j = some v → alo ≤ j ∧ v ≤ diagLen s.b s.bpopular alo i ∧ v ≤ diagLen s.b s.bpopular alo (j + 1)) ∧
  (i = alo ∨ diagLen s.b s.bpopular alo i = 0 ∨ m.lookup (i - 1) = some (diagLen s.b s.bpopular alo i))

private def BestInv (s : SM) (alo i : Nat) (b : Best) : Prop :=
  b.1 = b.2.1 ∧ alo ≤ b.1 ∧ b.1 + b.2.2 ≤ i ∧
  (∀ t, alo ≤ t → t < i → diagLen s.b s.bpopular alo (t + 1) ≤ b.2.2) ∧
  (b.2.2 = 0 → b = (alo, alo, 0))

private theorem j2get_bound (s : SM) (alo i j : Nat) (old : List (Nat × Nat))
    (hrow : RowInv s alo i old) :
    j2get old j ≤ diagLen s.b s.bpopular alo i ∧ j2get old j ≤ diagLen s.b s.bpopular alo j := by
  cases j with
  | zero => simp [j2get]
  | succ j =>
    simp only [j2get]
    cases hl : old.lookup j with
    | none => simp
    | some v =>
      obtain ⟨_, h2, h3⟩ := hrow.1 j v hl
      exact ⟨h2, h3⟩

private theorem j2get_diag (s : SM) (alo i : Nat) (old : List (Nat × Nat))
    (hrow : RowInv s alo i old) (hi : alo ≤ i) :
    j2get old i = diagLen s.b s.bpopular alo i := by
  by_cases he : i = alo
  · subst he
    cases i with
    | zero => simp [j2get, diagLen]
    | succ k =>
      simp only [j2get]
      cases hl : old.lookup k with
      | none => simp [diagLen_zero_of_le s.b s.bpopular (k + 1) (k + 1) (Nat.le_refl _)]
      | some v => exact absurd (hrow.1 k v hl).1 (by omega)
  · obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    simp only [j2get]
    rcases hrow.2 with h1 | h2 | h3
    · exact absurd h1 he
    · cases hl : old.lookup k with
      | none => simp [h2]
      | some v =>
        have hv := (hrow.1 k v hl).2.1
        have hv0 : v = 0 := by omega
        simp [h2, hv0]
    · rw [show k + 1 - 1 = k from Nat.add_sub_cancel k 1] at h3
      simp only [h3, Option.getD_some]

private theorem inner_diag_step (s : SM) (hs : Ready s) (hnp : NonPopB s)
    (alo ahi i x : Nat) (old : List (Nat × Nat)) (best : Best)
    (hi : s.b[i]? = some x) (hpop : s.bpopular.contains x = false)
    (hlo : alo ≤ i) (hhi : i < ahi)
    (hrow : RowInv s alo i old) (hbest : BestInv s alo i best) :
    let r := innerLoop alo ahi i old (lookupIdx s.b2j x) [] best
    RowInv s alo (i + 1) r.1 ∧ BestInv s alo (i + 1) r.2 := by
  have hd_pos : ∀ j, alo ≤ j → s.b[j]? = some x →
      diagLen s.b s.bpopular alo (j + 1) = diagLen s.b s.bpopular alo j + 1 := by
    intro j hj hbj
    conv => lhs; unfold diagLen
    rw [if_neg (by omega), hbj]
    dsimp only
    rw [hpop]
    simp only [Bool.false_eq_true, ↓reduceIte]
  have hd_eq := hd_pos i hlo hi
  have hwalk : ∀ (l : List Nat) (new : List (Nat × Nat)) (b : Best),
      (∀ j ∈ l, s.b[j]? = some x) → l.Pairwise (· < ·) →
      (∀ j v, new.lookup j = some v → alo ≤ j ∧ v ≤ diagLen s.b s.bpopular alo (i + 1) ∧
        v ≤ diagLen s.b s.bpopular alo (j + 1)) →
      b.1 = b.2.1 → alo ≤ b.1 → b.1 + b.2.2 ≤ i + 1 →
      (∀ t, alo ≤ t → t < i → diagLen s.b s.bpopular alo (t + 1) ≤ b.2.2) →
      (b.2.2 = 0 → b = (alo, alo, 0)) →
      ((i ∈ l ∧ ∀ j' v, new.lookup j' = some v → j' < i) ∨
        (new.lookup i = some (diagLen s.b s.bpopular alo (i + 1)) ∧ diagLen s.b s.bpopular alo (i + 1) ≤ b.2.2)) →
      (∀ j ∈ l, ∀ j' v, new.lookup j' = some v → j' < j) →
      let r := innerLoop alo ahi i old l new b
      RowInv s alo (i + 1) r.1 ∧ BestInv s alo (i + 1) r.2 := by
    intro l
    induction l with
    | nil =>
      intro new b _ _ hnew hb1 hb2 hb3 hb4 hb5 hst _
      rcases hst with ⟨hin, _⟩ | ⟨hl, hdle⟩
      · cases hin
      · refine ⟨⟨hnew, .inr (.inr hl)⟩, hb1, hb2, hb3, ?_, hb5⟩
        intro t ht1 ht2
        by_cases he : t = i
        · subst he; exact hdle
        · exact hb4 t ht1 (by omega)
    | cons j rest ih =>
      intro new b hls hpw hnew hb1 hb2 hb3 hb4 hb5 hst hlt_all
      obtain ⟨hp1, hp2⟩ := List.pairwise_cons.mp hpw
      have hbj : s.b[j]? = some x := hls j (by simp)
      have hrls : ∀ y ∈ rest, s.b[y]? = some x := fun y hy => hls y (by simp [hy])
      simp only [innerLoop]
      split
      · rename_i hlt
        have hst' : (i ∈ rest ∧ ∀ j' v, new.lookup j' = some v → j' < i) ∨
            (new.lookup i = some (diagLen s.b s.bpopular alo (i + 1)) ∧ diagLen s.b s.bpopular alo (i + 1) ≤ b.2.2) := by
          rcases hst with ⟨hin, hlt'⟩ | hr
          · rcases List.mem_cons.mp hin with rfl | hmem
            · omega
            · exact .inl ⟨hmem, hlt'⟩
          · exact .inr hr
        exact ih new b hrls hp2 hnew hb1 hb2 hb3 hb4 hb5 hst'
          (fun y hy => hlt_all y (by simp [hy]))
      · rename_i hge
        have hjal : alo ≤ j := by omega
        split
        · rename_i hgehi
          rcases hst with ⟨hin, _⟩ | ⟨hl, hdle⟩
          · rcases List.mem_cons.mp hin with rfl | hmem
            · omega
            · have := hp1 i hmem; omega
          · refine ⟨⟨hnew, .inr (.inr hl)⟩, hb1, hb2, hb3, ?_, hb5⟩
            intro t ht1 ht2
            by_cases he : t = i
            · subst he; exact hdle
            · exact hb4 t ht1 (by omega)
        · obtain ⟨hg1, hg2⟩ := j2get_bound s alo i j old hrow
          let k := j2get old j + 1
          have hk1 : k ≤ diagLen s.b s.bpopular alo (i + 1) := by rw [hd_eq]; omega
          have hk2 : k ≤ diagLen s.b s.bpopular alo (j + 1) := by rw [hd_pos j hjal hbj]; omega
          have hnew' : ∀ j' v, ((j, k) :: new).lookup j' = some v →
              alo ≤ j' ∧ v ≤ diagLen s.b s.bpopular alo (i + 1) ∧ v ≤ diagLen s.b s.bpopular alo (j' + 1) := by
            intro j' v hv
            by_cases he : j' = j
            · subst he
              simp only [List.lookup, beq_self_eq_true, Option.some.injEq] at hv
              subst hv
              exact ⟨hjal, hk1, hk2⟩
            · have hne : (j' == j) = false := by simp [he]
              simp only [List.lookup, hne] at hv
              exact hnew j' v hv
          have hlt_all' : ∀ y ∈ rest, ∀ j' v, ((j, k) :: new).lookup j' = some v → j' < y := by
            intro y hy j' v hv
            by_cases he : j' = j
            · subst he; exact hp1 y hy
            · have hne : (j' == j) = false := by simp [he]
              simp only [List.lookup, hne] at hv
              exact hlt_all y (by simp [hy]) j' v hv
          by_cases hji : j < i
          · have hnotgt : ¬ (k > b.2.2) := by have := hb4 j hjal hji; omega
            have hst' : (i ∈ rest ∧ ∀ j' v, ((j, k) :: new).lookup j' = some v → j' < i) ∨
                (((j, k) :: new).lookup i = some (diagLen s.b s.bpopular alo (i + 1)) ∧ diagLen s.b s.bpopular alo (i + 1) ≤ b.2.2) := by
              rcases hst with ⟨hin, hlt'⟩ | ⟨hl, _⟩
              · rcases List.mem_cons.mp hin with rfl | hmem
                · omega
                · left
                  refine ⟨hmem, fun j' v hv => ?_⟩
                  by_cases he : j' = j
                  · subst he; exact hji
                  · have hne : (j' == j) = false := by simp [he]
                    simp only [List.lookup, hne] at hv
                    exact hlt' j' v hv
              · exact absurd (hlt_all j (by simp) i _ hl) (by omega)
            rw [show (if k > b.2.2 then (i + 1 - k, j + 1 - k, k) else b) = b from if_neg hnotgt]
            exact ih ((j, k) :: new) b hrls hp2 hnew' hb1 hb2 hb3 hb4 hb5 hst' hlt_all'
          · by_cases heq : j = i
            · subst heq
              have hk_eq : k = diagLen s.b s.bpopular alo (j + 1) := by
                show j2get old j + 1 = diagLen s.b s.bpopular alo (j + 1)
                rw [j2get_diag s alo j old hrow hjal, hd_eq]
              have hni : ((j, k) :: new).lookup j = some (diagLen s.b s.bpopular alo (j + 1)) := by
                simp [hk_eq]
              by_cases hgt : k > b.2.2
              · have hble : k ≤ j + 1 - alo := by rw [hk_eq]; exact diagLen_le _ _ _ _
                rw [if_pos hgt]
                refine ih ((j, k) :: new) (j + 1 - k, j + 1 - k, k) hrls hp2 hnew'
                  rfl (by dsimp only; omega) (by dsimp only; omega) ?_
                  (by intro h; dsimp only at h; omega) (.inr ⟨hni, by dsimp only; rw [hk_eq]; exact Nat.le_refl _⟩) hlt_all'
                intro t ht1 ht2
                have := hb4 t ht1 ht2
                simp only
                omega
              · rw [show (if k > b.2.2 then (j + 1 - k, j + 1 - k, k) else b) = b from if_neg hgt]
                exact ih ((j, k) :: new) b hrls hp2 hnew' hb1 hb2 hb3 hb4 hb5
                  (.inr ⟨hni, by omega⟩) hlt_all'
            · rcases hst with ⟨hin, _⟩ | ⟨hl, hdle⟩
              · rcases List.mem_cons.mp hin with rfl | hmem
                · omega
                · have := hp1 i hmem; omega
              · have hnotgt : ¬ (k > b.2.2) := by omega
                have hni : ((j, k) :: new).lookup i = some (diagLen s.b s.bpopular alo (i + 1)) := by
                  have hne : (i == j) = false := by simp [Ne.symm heq]
                  simp only [List.lookup, hne]
                  exact hl
                rw [show (if k > b.2.2 then (i + 1 - k, j + 1 - k, k) else b) = b from if_neg hnotgt]
                exact ih ((j, k) :: new) b hrls hp2 hnew' hb1 hb2 hb3 hb4 hb5 (.inr ⟨hni, hdle⟩) hlt_all'
  have hasc : (lookupIdx s.b2j x).Pairwise (· < ·) := by
    unfold lookupIdx
    cases hl : s.b2j.lookup x with
    | none => simp
    | some l => exact (hs x l hl).2
  exact hwalk (lookupIdx s.b2j x) [] best (lookupIdx_ok s hs x) hasc (by simp)
    hbest.1 hbest.2.1 (by have := hbest.2.2.1; omega) hbest.2.2.2.1 hbest.2.2.2.2
    (.inl ⟨hnp i x hi hpop, by simp⟩) (by simp)

private theorem outer_diag (s : SM) (hs : Ready s) (hnp : NonPopB s) (hab : s.a = s.b)
    (hpop_empty : ∀ x, s.bpopular.contains x = true → lookupIdx s.b2j x = [])
    (alo ahi : Nat) (hhi : ahi ≤ s.b.length) :
    ∀ (fuel i : Nat) (old : List (Nat × Nat)) (best : Best),
      i + fuel = ahi → alo ≤ i → RowInv s alo i old → BestInv s alo i best →
      ∃ b', outerLoop s alo ahi ahi fuel i old best = .ok b' ∧ BestInv s alo ahi b' := by
  intro fuel
  induction fuel with
  | zero =>
    intro i old best h1 _ _ h4
    have : i = ahi := by omega
    subst this
    exact ⟨best, rfl, h4⟩
  | succ f ih =>
    intro i old best h1 h2 h3 h4
    obtain ⟨x, hx, hxb⟩ := at_ok s.b i (by omega)
    have hxa : at? s.a i = .ok x := by rw [hab]; exact hx
    simp only [outerLoop, hxa]
    cases hp : s.bpopular.contains x with
    | true =>
      have hl : lookupIdx s.b2j x = [] := hpop_empty x hp
      rw [hl]
      simp only [innerLoop]
      have hd0 : diagLen s.b s.bpopular alo (i + 1) = 0 := by
        unfold diagLen; rw [if_neg (by omega), hxb]; dsimp only; rw [if_pos hp]
      have hrow' : RowInv s alo (i + 1) [] := ⟨by simp, .inr (.inl hd0)⟩
      have hbest' : BestInv s alo (i + 1) best := by
        refine ⟨h4.1, h4.2.1, by have := h4.2.2.1; omega, ?_, h4.2.2.2.2⟩
        intro t ht1 ht2
        by_cases he : t = i
        · subst he; rw [hd0]; omega
        · exact h4.2.2.2.1 t ht1 (by omega)
      exact ih (i + 1) [] best (by omega) (by omega) hrow' hbest'
    | false =>
      obtain ⟨hrow', hbest'⟩ := inner_diag_step s hs hnp alo ahi i x old best hxb hp h2 (by omega) h3 h4
      exact ih (i + 1) _ _ (by omega) (by omega) hrow' hbest'

private theorem extL_full (s : SM) (hab : s.a = s.b) (hj : s.bjunk = []) (alo : Nat) :
    ∀ (f i k : Nat), alo ≤ i → i - alo ≤ f → i + k ≤ s.b.length →
      extendLeft s false alo alo f (i, i, k) = .ok (alo, alo, k + (i - alo)) := by
  intro f
  induction f with
  | zero =>
    intro i k h1 h2 _
    have : i = alo := by omega
    subst this; simp [extendLeft]
  | succ f ih =>
    intro i k h1 h2 h3
    by_cases hgt : i > alo
    · obtain ⟨y, hy, _⟩ := at_ok s.b (i - 1) (by omega)
      have ha : at? s.a (i - 1) = .ok y := by rw [hab]; exact hy
      have ht : extTest s false (i - 1) (i - 1) = .ok true := by
        simp [extTest, hy, ha, hj]
      simp only [extendLeft, hgt, decide_true, Bool.and_self, ↓reduceIte, ht]
      have := ih (i - 1) (k + 1) (by omega) (by omega) (by omega)
      rwa [show k + 1 + (i - 1 - alo) = k + (i - alo) by omega] at this
    · have : i = alo := by omega
      subst this; simp [extendLeft]

private theorem extR_full (s : SM) (hab : s.a = s.b) (hj : s.bjunk = []) (alo ahi : Nat)
    (hhi : ahi ≤ s.b.length) :
    ∀ (f k : Nat), alo + k ≤ ahi → ahi - (alo + k) ≤ f →
      extendRight s false ahi ahi f (alo, alo, k) = .ok (alo, alo, ahi - alo) := by
  intro f
  induction f with
  | zero =>
    intro k h1 h2
    have : k = ahi - alo := by omega
    subst this; simp [extendRight]
  | succ f ih =>
    intro k h1 h2
    by_cases hlt : alo + k < ahi
    · obtain ⟨y, hy, _⟩ := at_ok s.b (alo + k) (by omega)
      have ha : at? s.a (alo + k) = .ok y := by rw [hab]; exact hy
      have ht : extTest s false (alo + k) (alo + k) = .ok true := by
        simp [extTest, hy, ha, hj]
      simp only [extendRight, hlt, decide_true, Bool.and_self, ↓reduceIte, ht]
      exact ih (k + 1) (by omega) (by omega)
    · have : k = ahi - alo := by omega
      subst this; simp [extendRight, show ¬(alo + (ahi - alo) < ahi) by omega]

private theorem findLongest_self (s : SM) (hs : Ready s) (hnp : NonPopB s) (hab : s.a = s.b)
    (hj : s.bjunk = [])
    (hpop_empty : ∀ x, s.bpopular.contains x = true → lookupIdx s.b2j x = []) :
    findLongest s 0 s.b.length 0 s.b.length = .ok (0, 0, s.b.length) := by
  obtain ⟨⟨i, j, k⟩, ho, hb1, hb2, hb3, _, _⟩ := outer_diag s hs hnp hab hpop_empty 0 s.b.length
    (Nat.le_refl _) s.b.length 0 [] (0, 0, 0) (by omega) (Nat.le_refl _)
    ⟨by simp, .inl rfl⟩ ⟨rfl, Nat.le_refl _, by simp, fun _ _ h => absurd h (Nat.not_lt_zero _), fun _ => rfl⟩
  simp only at hb1 hb2 hb3
  subst hb1
  have hl := extL_full s hab hj 0 (s.b.length + s.b.length + 1) i k (Nat.zero_le _) (by omega) (by omega)
  have hr := extR_full s hab hj 0 s.b.length (Nat.le_refl _) (s.b.length + s.b.length + 1) (k + (i - 0))
    (by omega) (by omega)
  have hlt_stop : extendLeft s true 0 0 (s.b.length + s.b.length + 1) (0, 0, s.b.length - 0) =
      .ok (0, 0, s.b.length) := by
    cases h : s.b.length + s.b.length + 1 with
    | zero => omega
    | succ n => simp [extendLeft]
  have hrt_stop : extendRight s true s.b.length s.b.length (s.b.length + s.b.length + 1) (0, 0, s.b.length) =
      .ok (0, 0, s.b.length) := by
    cases h : s.b.length + s.b.length + 1 with
    | zero => omega
    | succ n => simp [extendRight]
  have hl' : extendLeft s false 0 0 (s.b.length + s.b.length + 1) (i, i, k) = .ok (0, 0, k + i) := by
    simpa [Nat.sub_zero] using hl
  have hr' : extendRight s false s.b.length s.b.length (s.b.length + s.b.length + 1) (0, 0, k + i) = .ok (0, 0, s.b.length) := by
    simpa [Nat.sub_zero] using hr
  have hlt_stop' : extendLeft s true 0 0 (s.b.length + s.b.length + 1) (0, 0, s.b.length) =
      .ok (0, 0, s.b.length) := by
    simpa [Nat.sub_zero] using hlt_stop
  simp only [findLongest, Nat.sub_zero, ho, hl', hr', hlt_stop', hrt_stop]

private theorem lookup_filter_keep {α : Type} (pop : List Nat) (x : Nat) (hx : pop.contains x = false) :
    ∀ l : List (Nat × α), (l.filter fun p => !pop.contains p.1).lookup x = l.lookup x := by
  intro l
  induction l with
  | nil => rfl
  | cons p ps ih =>
    by_cases hpx : p.1 = x
    · have hk : (!pop.contains p.1) = true := by rw [hpx, hx]; rfl
      rw [List.filter_cons_of_pos (p := fun (p : Nat × α) => !pop.contains p.1) hk]
      simp only [List.lookup, hpx, beq_self_eq_true]
    · have hne : (x == p.1) = false := by simp [Ne.symm hpx]
      by_cases hk : (!pop.contains p.1) = true
      · rw [List.filter_cons_of_pos (p := fun (p : Nat × α) => !pop.contains p.1) hk]
        simp only [List.lookup, hne, ih]
      · rw [List.filter_cons_of_neg (p := fun (p : Nat × α) => !pop.contains p.1) hk]
        simp only [List.lookup, hne, ih]

private theorem lookup_filter_drop {α : Type} (pop : List Nat) (x : Nat) (hx : pop.contains x = true) :
    ∀ l : List (Nat × α), (l.filter fun p => !pop.contains p.1).lookup x = none := by
  intro l
  induction l with
  | nil => rfl
  | cons p ps ih =>
    by_cases hk : (!pop.contains p.1) = true
    · rw [List.filter_cons_of_pos (p := fun (p : Nat × α) => !pop.contains p.1) hk]
      have hpx : p.1 ≠ x := by
        intro e
        rw [e, hx] at hk
        cases hk
      have hne : (x == p.1) = false := by simp [Ne.symm hpx]
      simp only [List.lookup, hne, ih]
    · rw [List.filter_cons_of_neg (p := fun (p : Nat × α) => !pop.contains p.1) hk]
      exact ih

private theorem make_self_props (xs : List Nat) (auto : Bool) (s : SM)
    (hm : make none xs xs auto = .ok s) :
    Ready s ∧ NonPopB s ∧ s.a = s.b ∧ s.bjunk = [] ∧
      (∀ x, s.bpopular.contains x = true → lookupIdx s.b2j x = []) := by
  obtain ⟨hr, _, _⟩ := make_ready _ _ _ _ _ hm
  have h' := make_ok _ _ _ _ _ hm
  have hnil_filt : ∀ (l : List (Nat × List Nat)), l.filter (fun p => ![].contains p.1) = l := by
    intro l; exact List.filter_eq_self.mpr (fun _ _ => rfl)
  simp only [chainB, junkStep, hnil_filt, Prod.mk.injEq, and_true] at h'
  subst h'
  refine ⟨hr, ?_, rfl, rfl, ?_⟩
  · intro e x hx hnp
    have hcomp : e ∈ lookupIdx (buildB2j xs) x := buildB2j_comp xs e x hx
    unfold lookupIdx at hcomp ⊢
    dsimp only at hnp ⊢
    rw [lookup_filter_keep _ x hnp (buildB2j xs)]
    exact hcomp
  · intro x hp
    unfold lookupIdx
    dsimp only at hp ⊢
    rw [lookup_filter_drop _ x hp (buildB2j xs)]
    rfl

private theorem getGrouped_self (xs : List Nat) (auto : Bool) (n : Nat) (s : SM)
    (hm : make none xs xs auto = .ok s) :
    ∃ s1 ops s2, getOpcodes s = .ok (s1, ops) ∧ getGrouped s n = .ok (s2, []) := by
  obtain ⟨hr, hnp, hab, hj, hpop⟩ := make_self_props xs auto s hm
  obtain ⟨_, ha, hb⟩ := make_ready _ _ _ _ _ hm
  have hfl := findLongest_self s hr hnp hab hj hpop
  have hbl : s.blocks = none := (make_fresh _ _ _ _ _ hm).1
  have hop : s.opcodes = none := (make_fresh _ _ _ _ _ hm).2
  have hfl' : findLongest s 0 xs.length 0 xs.length = .ok (0, 0, xs.length) := by
    rwa [← hb]
  by_cases hz : xs.length = 0
  · rw [hz] at hfl'
    have hgb : getBlocks s = .ok ({ s with blocks := some [(0, 0, 0)] }, [(0, 0, 0)]) := by
      simp [getBlocks, hbl, ha, hb, hz, blockLoop, hfl', collapse, sortT, insertT]
    have hgo : getOpcodes s = .ok ({ s with blocks := some [(0, 0, 0)], opcodes := some [] }, []) := by
      simp [getOpcodes, hop, hgb, hz, opLoop]
    refine ⟨_, [], { s with blocks := some [(0, 0, 0)], opcodes := some [] }, hgo, ?_⟩
    simp only [getGrouped, hgo, List.isEmpty_nil, ↓reduceIte, fixFirst, fixLast, groupLoop, closeGroup,
      Except.ok.injEq, Prod.mk.injEq, true_and]
    rw [if_neg (by simp; omega)]
    simp
  · have hne : (xs.length != 0) = true := by simp [hz]
    have h0 : 0 < xs.length := Nat.pos_of_ne_zero hz
    have hgb : getBlocks s = .ok ({ s with blocks := some [(0, 0, xs.length), (xs.length, xs.length, 0)] },
        [(0, 0, xs.length), (xs.length, xs.length, 0)]) := by
      simp [getBlocks, hbl, ha, hb, hz, hne, h0, blockLoop, hfl', collapse, sortT, insertT]
    have hgo : getOpcodes s = .ok ({ s with blocks := some [(0, 0, xs.length), (xs.length, xs.length, 0)], opcodes := some [(.equal, 0, xs.length, 0, xs.length)] },
        [(.equal, 0, xs.length, 0, xs.length)]) := by
      simp [getOpcodes, hop, hgb, hz, opLoop]
    let codes := fixLast n (fixFirst n [(.equal, 0, xs.length, 0, xs.length)])
    refine ⟨_, [(.equal, 0, xs.length, 0, xs.length)],
      { s with blocks := some [(0, 0, xs.length), (xs.length, xs.length, 0)], opcodes := some codes }, hgo, ?_⟩
    simp only [getGrouped, hgo, List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte, codes, fixFirst, fixLast, groupLoop, closeGroup,
      Except.ok.injEq, Prod.mk.injEq, true_and]
    rw [if_neg (by simp; omega)]
    simp

theorem sameLinesNoDiff_proven : SameLinesNoDiff := by
  intro a f t fd td lt n
  have L : Lawful lineOps (a.map LineO.str ++ a.map LineO.str) := by
    apply lineOps_lawful
    intro x hx
    rcases List.mem_append.mp hx with h | h <;> (obtain ⟨s, _, rfl⟩ := List.mem_map.mp h; exact ⟨s, rfl⟩)
  obtain ⟨s, hs⟩ := make_total L true
  obtain ⟨F, tm, hF, h5, S, h6, _⟩ := make_sim L none true s hs
  rw [hF rfl] at h5
  obtain ⟨t1, ops, t2, e1, e2⟩ := getGrouped_self ((a.map LineO.str).map (cls lineOps (a.map LineO.str ++ a.map LineO.str))) true n tm h5
  obtain ⟨s1, e3, _⟩ := opcodes_val L S h6 (make_fresh _ _ _ _ _ h5).2 e1
  obtain ⟨s2, e4⟩ := grouped_val e3 e1 e2
  have hc := check_strs a a f t fd td lt
  simp only [unifiedDiff, hc, bind, Except.bind, seqLines, hs, e4, List.isEmpty_nil, ↓reduceIte, pure, Except.pure]


end Difflib

end PyLean.TextLibs.OpenProofs
