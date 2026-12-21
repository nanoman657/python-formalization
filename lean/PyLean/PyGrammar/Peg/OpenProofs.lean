import PyLean.PyGrammar.Peg.Facts

/-!
Proofs for `.open` entries in `PyLean.PyGrammar.Peg.Entries`:
- `IdentifierNeverConstant` (`pygrammar-peg-identifier-not-constant`)
- `DecimalValue` (`pygrammar-peg-decimal-value`)
-/

namespace PyLean.PyGrammar.Peg

open Lexer

theorem identifierNeverConstant_proven : IdentifierNeverConstant := by
  intro bytes p
  unfold newIdentifier
  dsimp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, setErr]
  generalize
    (if ((utf8Decode bytes).all fun x => decide (x < 128)) = true then utf8Decode bytes
    else
      match List.find? (fun e => e.fst == utf8Decode bytes) p.cfg.nfkc with
      | some (_, n) => n
      | none => utf8Decode bytes) = id
  by_cases h1 : id = [78, 111, 110, 101]
  · simp [List.find?, h1, StateT.bind, StateT.modifyGet, StateT.pure]
  · by_cases h2 : id = [84, 114, 117, 101]
    · simp [List.find?, h2, StateT.bind, StateT.modifyGet, StateT.pure]
    · by_cases h3 : id = [70, 97, 108, 115, 101]
      · simp [List.find?, h3, StateT.bind, StateT.modifyGet, StateT.pure]
      · have hb1 : (([78, 111, 110, 101] : List Nat) == id) = false :=
          beq_false_of_ne (Ne.symm h1)
        have hb2 : (([84, 114, 117, 101] : List Nat) == id) = false :=
          beq_false_of_ne (Ne.symm h2)
        have hb3 : (([70, 97, 108, 115, 101] : List Nat) == id) = false :=
          beq_false_of_ne (Ne.symm h3)
        simp only [List.find?, hb1, hb2, hb3]
        exact ⟨h1, h2, h3⟩

private theorem digitVal_nonzero_dec (d : Nat) (h1 : 49 ≤ d) (h2 : d ≤ 57) :
    digitVal d = d - 48 := by
  unfold digitVal
  have hc : (48 ≤ d && d ≤ 57) = true := by
    simp only [Bool.and_eq_true, decide_eq_true_eq]
    omega
  simp [hc]

private theorem foldl_digitVal_eq (ds : List Nat) (acc : Nat)
    (hd : ∀ d ∈ ds, 49 ≤ d ∧ d ≤ 57) :
    ds.foldl (fun a d => a * 10 + digitVal d) acc =
      ds.foldl (fun a d => a * 10 + (d - 48)) acc := by
  induction ds generalizing acc with
  | nil => rfl
  | cons x xs ih =>
    have hx := hd x (by simp)
    simp only [List.foldl_cons, digitVal_nonzero_dec x hx.1 hx.2]
    exact ih (acc * 10 + (x - 48)) (fun d hm => hd d (by simp [hm]))

theorem decimalValue_proven : DecimalValue := by
  intro ds _hne hd hlen
  suffices h : parseNumber ds = .ok (.int (ds.foldl (fun a d => a * 10 + (d - 48)) 0 : Nat)) by
    rw [h]
  unfold parseNumber
  have hfilt : ds.filter (· != 95) = ds := by
    apply List.filter_eq_self.mpr
    intro d hm
    have := hd d hm
    simp only [bne_iff_ne]
    omega
  have hisInt : (ds.all fun c => digitVal c < 10) = true := by
    apply List.all_eq_true.mpr
    intro d hm
    have h := hd d hm
    rw [digitVal_nonzero_dec d h.1 h.2]
    simp only [decide_eq_true_eq]
    omega
  have hnotlim : ¬(ds.length > maxStrDigits) := by
    unfold maxStrDigits
    omega
  rw [hfilt]
  have hm :
      ∀ (x : Nat) (xs : List Nat), x ≠ 48 →
      parseNumber.match_1 (fun _ => Nat × List Nat) (x :: xs)
        (fun r => (16, r)) (fun r => (16, r)) (fun r => (8, r)) (fun r => (8, r))
        (fun r => (2, r)) (fun r => (2, r)) (fun _ => (10, x :: xs)) = (10, x :: xs) := by
    intro x xs hxne
    unfold parseNumber.match_1 stringToDouble._sparseCasesOn_1
    simp [hxne]
  cases ds with
  | nil => contradiction
  | cons x xs =>
    have hx := hd x (by simp)
    have hxne : x ≠ 48 := by omega
    have hmeq := hm x xs hxne
    show
      (match
         parseNumber.match_1 (fun _ => Nat × List Nat) (x :: xs)
           (fun r => (16, r)) (fun r => (16, r)) (fun r => (8, r)) (fun r => (8, r))
           (fun r => (2, r)) (fun r => (2, r)) (fun _ => (10, x :: xs)) with
       | (base, ds') =>
         if (ds'.all fun c => decide (digitVal c < base)) = true then
           if (base == 10 && decide (ds'.foldl (fun a d => a * base + digitVal d) 0 ≥ 2 ^ 64) &&
                 decide (ds'.length > maxStrDigits)) = true then
             NumResult.limit (limitMessage ds'.length)
           else NumResult.ok (PyConst.int ↑(ds'.foldl (fun a d => a * base + digitVal d) 0))
         else
           if (match (x :: xs).getLast? with | some c => c == 106 || c == 74 | none => false) = true then
             NumResult.ok (PyConst.complex 0 (stringToDouble (x :: xs)))
           else NumResult.ok (PyConst.float (stringToDouble (x :: xs)))) =
      NumResult.ok (PyConst.int ((x :: xs).foldl (fun a d => a * 10 + (d - 48)) 0 : Nat))
    rw [hmeq]
    simp only [hisInt, ↓reduceIte, hnotlim, Bool.and_false, decide_false,
      Bool.false_eq_true, foldl_digitVal_eq (x :: xs) 0 hd]

end PyLean.PyGrammar.Peg
