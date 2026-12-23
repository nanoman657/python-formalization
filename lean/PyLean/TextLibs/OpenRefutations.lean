import PyLean.TextLibs.ReEngineProps
import PyLean.TextLibs.ReCharset3
import PyLean.TextLibs.CsvRoundTrip

/-!
Kernel-verified refutations of false-as-written open statements in `PyLean.TextLibs`.
All registered `Prop` definitions are unchanged:
- `textlibs-re-possessive-star-is-atomic`: `x = "a)|(a"` breaks out of `(?:...)` interpolation.
- `textlibs-re-sem-agrees-no-self-test`: `pat = "[0a]"`, `s = [2^32 + 48]` wraps mod `2^32`.
- `textlibs-re-charset-preserved-ignorecase`: `items = [.literal 48, .literal 300]`,
  `ch = 2^32 + 48` wraps mod `2^32` (missing `ch < 0x110000`).
- `textlibs-csv-round-trip-not-code-points`: model sentinel `EOL = 2^32 - 2` breaks round-trip.
-/

namespace PyLean.TextLibs.OpenRefutations

open PyLean PyLean.TextLibs

/-- `PossessiveStarIsAtomic` interpolates raw `x` into `(?:x)q+` and `(?>(?:x)q)`:
`x = "a)|(a"` (`[97, 41, 124, 40, 97]`) breaks out of the non-capturing group on `"aa"` with
`fullmatch` and `q = "*"`. -/
theorem possessiveStarIsAtomic_refuted : ¬ Re.PossessiveStarIsAtomic := by
  intro h
  have := h [97, 41, 124, 40, 97] [97, 97] true [42] (Or.inl rfl)
  revert this
  decide +kernel

/-- `SemAgreesNoSelfTest` omits `∀ c ∈ s, c < 0x110000`: on `pat = "[0a]"` under
`IGNORECASE | UNICODE`, input `[2^32 + 48]` wraps mod `2^32` in the engine and disagrees with
`semSeq`. -/
theorem semAgreesNoSelfTest_refuted : ¬ Re.SemAgreesNoSelfTest := by
  intro h
  let flags : Nat := Re.FLAG_IGNORECASE ||| Re.FLAG_UNICODE
  have hok : (match Re.parse true [91, 48, 97, 93] flags with
      | .ok p => Re.condsClosedL [] p.p
      | .error _ => false) = true := by
    decide +kernel
  have hbad : Re.semAgrees true [91, 48, 97, 93] flags [2 ^ 32 + 48] false = false := by
    decide +kernel
  cases hres : Re.parse true [91, 48, 97, 93] flags with
  | error _ => simp [hres] at hok
  | ok p =>
    simp [hres] at hok
    have := h [91, 48, 97, 93] [2 ^ 32 + 48] flags false p hres hok
    rw [hbad] at this
    cases this

private def csFlags : Nat := Re.FLAG_IGNORECASE ||| Re.FLAG_UNICODE
private def csItems : List Re.SetItem := [.literal 48, .literal 97]
private def csCf : Re.CaseFns := ⟨Re.unicodeIscased, Re.lowerUnicode, Re.extraCases⟩
private def csOpt : List Re.CItem × Bool := Re.optimizeCharset (csItems.map Re.ofSetItem) (some csCf)
private def csCode : List Nat := Re.compileCharset csOpt.1 csFlags
private def csEnv : Re.Env := ⟨csCode.toArray, #[], 0, false, true⟩

set_option maxRecDepth 4000 in
private theorem cs_lhs :
    Re.sreCharset csEnv (if csOpt.2 then csCf.tolower (2 ^ 32 + 48) else (2 ^ 32 + 48))
      (csCode.length + 1) 0 true = true := by
  decide +kernel

private theorem cs_rhs : Re.setHit csFlags csItems (2 ^ 32 + 48) = false := by
  decide +kernel

private theorem slice_toArray (l : List Nat) :
    Re.Slice ⟨l.toArray, #[], 0, false, true⟩ 0 l := by
  intro i hi
  simp [Re.Env.c, Array.getD, List.getD_eq_getElem?_getD, hi]

set_option maxRecDepth 4000 in
private theorem cs_len : csOpt.1.length ≤ csCode.length := by decide +kernel

/-- `CharsetPreservedIgnorecase` omits `ch < 0x110000`: with `items = [.literal 48, .literal 97]`
under `IGNORECASE | UNICODE`, `ch = 2^32 + 48` wraps to `48` inside `sreCharset` and returns
`true` while `setHit` returns `false`. -/
theorem charsetPreservedIgnorecase_refuted : ¬ Re.CharsetPreservedIgnorecase := by
  intro h
  have hcase : Re.caseFor csFlags = some csCf := by
    unfold Re.caseFor
    have h1 : Re.hasFlag csFlags Re.FLAG_IGNORECASE = true := by decide
    have h2 : Re.hasFlag csFlags Re.FLAG_LOCALE = false := by decide
    have h3 : Re.hasFlag csFlags Re.FLAG_UNICODE = true := by decide
    simp [h1, h2, h3, csCf]
  have hres := h csEnv csFlags (2 ^ 32 + 48) 0 (csCode.length + 1) csItems csCf hcase
    (by simp [Re.NegHead, csItems]) (Nat.add_le_add_right cs_len 1) (slice_toArray csCode)
  change Re.sreCharset csEnv (if csOpt.2 then csCf.tolower (2 ^ 32 + 48) else (2 ^ 32 + 48))
      (csCode.length + 1) 0 true = Re.setHit csFlags csItems (2 ^ 32 + 48) at hres
  rw [cs_lhs, cs_rhs] at hres
  cases hres

/-- `CsvRoundTripNotCodePoints` fails at the model sentinel `Csv.EOL = 2^32 - 2`,
which no Python `str` can contain: `writerowM` emits `[Csv.EOL, 13, 10]` and `readerNext`
reads back `some []`. -/
theorem csvRoundTripNotCodePoints_refuted : ¬ Csv.CsvRoundTripNotCodePoints := by
  intro h
  let a : Csv.DArgs := {}
  let row : List (List Nat) := [[Csv.EOL]]
  have hcheck :
      (match Csv.dialectBuild a with
       | .ok d =>
         d.quoting == Csv.QUOTE_MINIMAL &&
         !d.skipinitialspace &&
         d.lineterminator == [13, 10] &&
         (match Csv.writerowM d 20 {} (Csv.rowObj row) with
          | (c, .ok _) =>
            (match c.written with
             | [t] => (Csv.readerNext d 24 { acts := [.ret (.str t)], limit := 100 }).2 !=
                        .ok (some (row.map Csv.Field.str))
             | _ => false)
          | _ => false)
       | .error _ => false) = true := by
    decide +kernel
  cases hdb : Csv.dialectBuild a with
  | error _ => simp [hdb] at hcheck
  | ok d =>
    simp only [hdb, Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true'] at hcheck
    rcases hcheck with ⟨⟨⟨hq, hsk⟩, hlt⟩, hwcheck⟩
    cases hwr : Csv.writerowM d 20 {} (Csv.rowObj row) with
    | mk c res =>
      rw [hwr] at hwcheck
      cases res with
      | error _ => simp at hwcheck
      | ok o =>
        cases hcw : c.written with
        | nil => simp [hcw] at hwcheck
        | cons t rest =>
          cases rest with
          | cons _ _ => simp [hcw] at hwcheck
          | nil =>
            simp only [hcw, bne_iff_ne] at hwcheck
            have heq := h a d row 100 20 20 c o t hdb (Or.inl hq) hsk (Or.inl hlt)
              (by decide) (by intro f hf; simp [row] at hf; subst hf; decide) hwr hcw
            exact hwcheck heq

end PyLean.TextLibs.OpenRefutations
