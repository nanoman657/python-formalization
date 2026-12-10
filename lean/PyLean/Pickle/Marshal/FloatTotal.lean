import PyLean.Pickle.Marshal.DtoaGlue
import PyLean.Pickle.Marshal.Write
import PyLean.Pickle.Marshal.NoErr
open PyLean PyLean.Binary64
namespace PyLean.Binary64

/-- `fixedDigits` ends in a result, not fuel, when the fuel exceeds the digits still to come. -/
theorem fixedDigits_some (S : Bigint) (ilim : Int) :
    ∀ (fuel i : Nat) (b : Bigint) (s : List Nat) (k : Int), 0 < fuel → ilim - (i : Int) < fuel →
      fixedDigits S ilim fuel i b s k ≠ none := by
  intro fuel
  induction fuel with
  | zero => intro i b s k h0 h; omega
  | succ f ih =>
    intro i b s k h0 h
    unfold fixedDigits
    simp only []
    split
    · simp
    · split
      · split <;> simp
      · exact ih _ _ _ _ (by omega) (by omega)

/-- Mode 2 of `dtoaBig` with at most 17 digits (`ilim`, `ilim1`): never `none`. -/
theorem dtoaBig_mode2_some (u : F64) (b0 : Bigint) (be : Int) (bbits : Nat) (denorm k_check : Bool)
    (b20 s20 : Int) (b5 s5 : Nat) (k0 ilim0 ilim1 ndigits : Int)
    (h0 : ilim0 ≤ 17) (h1 : ilim1 ≤ 17) :
    dtoaBig u 2 b0 be bbits denorm k_check b20 s20 b5 s5 k0 ilim0 ilim1 ndigits ≠ none := by
  unfold dtoaBig
  intro h
  dsimp only at h
  split at h
  · rename_i r hr
    simp at hr
  · simp at h
    refine fixedDigits_some _ _ _ _ _ _ _ (by decide) ?_ h
    simp only [apply_ite Prod.snd, apply_ite Prod.fst]
    split <;> omega

end PyLean.Binary64

namespace PyLean.Binary64
end PyLean.Binary64

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64

theorem dTail_some (sign : Bool) (u : F64) (b : Bigint) (be : Int) (bbits : Nat) (denorm : Bool)
    (k : Int) (kc : Bool) (b2 s2 : Int) (b5 s5 : Nat) :
    dTail sign u b be bbits denorm k kc b2 s2 b5 s5 ≠ none := by
  unfold dTail
  dsimp only
  repeat' split
  all_goals first | (simp; done) | (split <;> simp; done) | skip
  all_goals
    rename_i hh
    exact absurd hh (dtoaBig_mode2_some _ _ _ _ _ _ _ _ _ _ _ _ _ _ (by decide) (by decide))

theorem dFull_some (dd : F64) : dFull dd ≠ none := by
  unfold dFull
  repeat' split
  all_goals first | exact Option.some_ne_none _ | exact dTail_some _ _ _ _ _ _ _ _ _ _ _ _

/-- `_Py_dg_dtoa dd 2 17` (the call of `PyOS_double_to_string(v, 'g', 17, 0)`) gives a result for every double. -/
theorem dtoa_17_some (dd : F64) : _Py_dg_dtoa dd 2 17 ≠ none := dFull_some dd


theorem ite_some_ne {α : Type} (c : Prop) [Decidable c] (a b : Option α) (ha : a ≠ none)
    (hb : b ≠ none) : (if c then a else b) ≠ none := by
  by_cases hc : c <;> simp [hc, ha, hb]

/-- The formatter has a result for every double. -/
theorem pyOS_double_to_string_17_some (x : F64) :
    Binary64.PyOS_double_to_string x 103 17 {} ≠ none := by
  unfold Binary64.PyOS_double_to_string
  simp only [show (103 == 69) = false from rfl, show (103 == 101) = false from rfl,
    show (103 == 70) = false from rfl, show (103 == 102) = false from rfl,
    show (103 == 71) = false from rfl, show (103 == 103) = true from rfl, Bool.false_eq_true,
    ite_false, ite_true]
  unfold Binary64.format_float_short
  split
  · rename_i hh
    exact absurd hh (dtoa_17_some x)
  · dsimp only
    repeat' (first | exact Option.some_ne_none _ | refine ite_some_ne _ _ _ ?_ ?_)

/-- **`floatStr` never ends in `modelFuel`**, so the writer's `PyOS_double_to_string(v, 'g', 17, 0)`
(marshal.c:373) is a total function on doubles in the model. -/
theorem floatStr_noFuel (x : F64) : NoErr (fun e : WErr => e = .py .modelFuel) (floatStr x) := by
  unfold floatStr
  split
  · exact NoErr.pure' _
  · rename_i hh
    exact absurd hh (pyOS_double_to_string_17_some x)

end PyLean.Pickle.Marshal
