import PyLean.Pickle.OpenProps
import PyLean.Pickle.ToolsGen

/-!
Kernel-verified refutations of false-as-written open statements in `PyLean.Pickle`.
The registered `Prop` definitions are unchanged:
- `pickle-dumps-twins-exact-sized`: `x = 2 ^ 17179869184` triggers `OverflowError` in `cDumps`
  vs `struct.error` in `pyDumps` (proven symbolically without evaluating `2 ^ E`).
- `pickle-optimize-sound`: real C-side memo bug (`cLoadMemoize` uses `memoLen` excluding
  `memoDict` keys while `optimize` uses `oldids.length`), witnessed by a 16-byte stream.
-/

namespace PyLean.Pickle.OpenRefutations

open PyLean PyLean.Pickle

/-! ### 1. `pickle-dumps-twins-exact-sized` -/

private theorem bitLength_eq_of_bounds (n b : Nat) (h1 : 2 ^ b ≤ n) (h2 : n < 2 ^ (b + 1)) :
    bitLength n = b + 1 := by
  have hpos : n ≠ 0 := Nat.ne_of_gt (Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) h1)
  have hle : b ≤ Nat.log2 n := (Nat.le_log2 hpos).mpr h1
  have hlt : Nat.log2 n < b + 1 := (Nat.log2_lt hpos).mpr h2
  have hdef : bitLength n = Nat.log2 n + 1 := by
    unfold bitLength
    simp [hpos]
  omega

private theorem leBytes_length (n k : Nat) : (leBytes n k).length = k := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => simp [leBytes, ih]

private theorem toBytesSigned_length (x : Int) (n : Nat) : (toBytesSigned x n).length = n := by
  unfold toBytesSigned
  exact leBytes_length _ n

private theorem dumpsTwinsExactSized_aux (E : Nat) (hE : E ≥ 8 * 0x80000000)
    (h : DumpsTwinsExactSized) : False := by
  let X : Int := (2 : Int) ^ E
  have hcast : X = ((2 ^ E : Nat) : Int) := by
    show (2 : Int) ^ E = ((2 ^ E : Nat) : Int)
    exact (Int.natCast_pow 2 E).symm
  have hnat : X.natAbs = 2 ^ E := by
    rw [hcast, Int.natAbs_natCast]
  have hbl : bitLength X.natAbs = E + 1 := by
    rw [hnat]
    exact bitLength_eq_of_bounds (2 ^ E) E (Nat.le_refl _)
      (Nat.pow_lt_pow_right (by decide) (by omega))
  have hXpos : (0 : Int) < X := by
    rw [hcast]
    exact Int.natCast_pos.mpr (Nat.pow_pos (by decide))
  have hgt_i32 : ¬ (-0x80000000 ≤ X ∧ X ≤ 0x7fffffff) := by
    intro ⟨_, hle⟩
    have hpow : (2 : Nat) ^ 31 ≤ 2 ^ E := Nat.pow_le_pow_right (by decide) (by omega)
    have hXge : ((2 ^ 31 : Nat) : Int) ≤ X := by rw [hcast]; exact Int.ofNat_le.mpr hpow
    have h231 : ((2 ^ 31 : Nat) : Int) = 2147483648 := by decide
    omega
  have hnot_long4 : X ≠ long4Edge := by
    have hneg : long4Edge < 0 := by
      unfold long4Edge
      have hpos : (0 : Int) < ((2 ^ long4Exp : Nat) : Int) :=
        Int.natCast_pos.mpr (Nat.pow_pos (by decide))
      rw [Int.natCast_pow] at hpos
      exact (fun (a : Int) (ha : 0 < a) => by omega : ∀ a : Int, 0 < a → -a < 0) _ hpos
    exact Int.ne_of_gt (Int.lt_trans hneg hXpos)
  have hgt0 : ¬ (X ≥ 0 ∧ X ≤ 0xff) := fun ⟨_, hle⟩ => hgt_i32 ⟨by omega, by omega⟩
  have hgt1 : ¬ (X ≥ 0 ∧ X ≤ 0xffff) := fun ⟨_, hle⟩ => hgt_i32 ⟨by omega, by omega⟩
  have hXne0 : X ≠ 0 := Int.ne_of_gt hXpos
  have hnot_neg : ¬ (X < 0) := by omega
  have hnb_gt : (E + 1) / 8 + 1 > 0x7fffffff := by omega
  have hcLong : cSaveLong 2 X = .error (.overflowError "int too large to pickle") := by
    unfold cSaveLong cLongBytes
    rw [ite_eq_right hgt_i32, ite_eq_left (show (2 : Nat) ≥ 2 by decide), hbl]
    dsimp only
    rw [ite_eq_left hnb_gt]
    rfl
  have hlen : (toBytesSigned X ((E + 1) / 8 + 1)).length = (E + 1) / 8 + 1 :=
    toBytesSigned_length X _
  have hpyLong : pySaveLong 2 X =
      .error (structError "'i' format requires -2147483648 <= number <= 2147483647") := by
    unfold pySaveLong encodeLong
    have hfalse0 : ¬ ((2 : Nat) ≥ 1 ∧ X ≥ 0 ∧ X ≤ 0xff) := fun p => hgt0 p.2
    have hfalse1 : ¬ ((2 : Nat) ≥ 1 ∧ X ≥ 0 ∧ X ≤ 0xffff) := fun p => hgt1 p.2
    have hfalse2 : ¬ ((2 : Nat) ≥ 1 ∧ (-0x80000000 ≤ X ∧ X ≤ 0x7fffffff)) := fun p => hgt_i32 p.2
    simp only [hfalse0, hfalse1, hfalse2, ite_false, show (2 : Nat) ≥ 2 by decide, ite_true,
      hXne0, hbl, hnot_neg, false_and, hlen]
    rw [ite_eq_right (show ¬ ((E + 1) / 8 + 1 < 256) by omega)]
    unfold packI32
    rw [ite_eq_right (show ¬ (-2147483648 ≤ (((E + 1) / 8 + 1 : Nat) : Int) ∧
      (((E + 1) / 8 + 1 : Nat) : Int) ≤ 2147483647) by omega)]
    rfl
  have hres := h (.int X) 2 (by decide) (by decide) hnot_long4 trivial (by simp [nodes])
  have hc : cDumps (.int X) 2 = .error (.overflowError "int too large to pickle") := by
    unfold cDumps cProtocol cBody cSave
    simp only [bind, Except.bind, StateT.run, StateT.bind, emit, wr, liftPy, hcLong,
      show ¬ ((2 : Int) < longMin) by decide, show ¬ ((2 : Int) > longMax) by decide,
      show ¬ ((2 : Int) < 0) by decide, show ¬ ((2 : Int) > 5) by decide,
      show (2 : Int).toNat = 2 by decide, show (2 : Nat) ≥ 2 by decide,
      show ¬ ((2 : Nat) ≥ 4) by decide, or_self, ite_false, ite_true,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet]
    rfl
  have hp : pyDumps (.int X) 2 =
      .error (structError "'i' format requires -2147483648 <= number <= 2147483647") := by
    unfold pyDumps pyProtocol pyBody pySave
    simp only [bind, Except.bind, StateT.run, StateT.bind, emit, wr, liftPy, hpyLong,
      show ¬ ((2 : Int) < 0) by decide, show (2 : Int) ≤ 5 by decide,
      show (2 : Int).toNat = 2 by decide, show (2 : Nat) ≥ 2 by decide,
      show ¬ ((2 : Nat) ≥ 4) by decide, ite_false, ite_true,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet]
    rfl
  rw [hc, hp] at hres
  cases hres

/-- `DumpsTwinsExactSized` is refuted at `x = 2 ^ 17179869184`, `protocol = 2`:
`cSaveLong` raises `OverflowError` (`nbytes > 0x7fffffff`), whereas `pySaveLong` calls
`packI32 n` and raises `struct.error`. -/
theorem dumpsTwinsExactSized_refuted : ¬ DumpsTwinsExactSized :=
  dumpsTwinsExactSized_aux 17179869184 (by decide)

/-! ### 2. `pickle-optimize-sound` -/

/-- Real C-side memo bug: `BINPUT 99` goes into `memoDict` in C (leaving `memoLen = 0`),
`BINPUT 1` sets `memo[1] = 1` (`memoLen = 1`), and `MEMOIZE` writes `2` to `memo[memoLen]`
overwriting `memo[1]`. Thus `cLoads` returns `2`, whereas `optimize` assigns `MEMOIZE` key
`oldids.length = 2` (dropping it as unused) so `cLoads (optimize p)` returns `1`. -/
def badOptStream : Bytes :=
  [0x80, 0x04, 0x4b, 0x01, 0x71, 0x63, 0x71, 0x01, 0x30, 0x4b, 0x02, 0x94, 0x30, 0x68, 0x01, 0x2e]

private def runOptCLoadsInt (p : Bytes) : Option Int :=
  match optimize p with
  | .error _ => none
  | .ok q =>
    match cLoads q with
    | .ok (.int n, _) => some n
    | _ => none

private def runCLoadsInt (p : Bytes) : Option Int :=
  match cLoads p with
  | .ok (.int n, _) => some n
  | _ => none

private def jsonV (j : Lean.Json) : Option Lean.Json :=
  j.getObjVal? "v" |>.toOption

private def jsonT (j : Lean.Json) : Option String :=
  match j.getObjVal? "t" |>.toOption with
  | some (.str s) => some s
  | _ => none

theorem optimizeSound_refuted : ¬ OptimizeSound := by
  intro h
  have h1 : runCLoadsInt badOptStream = some 2 := by decide +kernel
  have h2 : runOptCLoadsInt badOptStream = some 1 := by decide +kernel
  cases ho : optimize badOptStream with
  | error _ => simp [runOptCLoadsInt, ho] at h2
  | ok q =>
    cases hc1 : cLoads badOptStream with
    | error _ => simp [runCLoadsInt, hc1] at h1
    | ok p1 =>
      cases p1 with
      | mk v1 h1st =>
        cases hv1 : v1 with
        | int n1 =>
          have hn1 : n1 = 2 := by
            unfold runCLoadsInt at h1
            rw [hc1, hv1] at h1
            exact Option.some.inj h1
          cases hc2 : cLoads q with
          | error _ =>
            unfold runOptCLoadsInt at h2
            rw [ho] at h2; dsimp only at h2; rw [hc2] at h2; cases h2
          | ok p2 =>
            cases p2 with
            | mk v2 h2st =>
              cases hv2 : v2 with
              | int n2 =>
                have hn2 : n2 = 1 := by
                  unfold runOptCLoadsInt at h2
                  rw [ho] at h2; dsimp only at h2; rw [hc2, hv2] at h2
                  exact Option.some.inj h2
                have heq := (h badOptStream q ho).2 (by simp [isErr, hc1])
                unfold resolved at heq
                rw [hc1, hc2, hv1, hv2, hn1, hn2] at heq
                have hpay : jsonV (dvJson h2st 100000 [] (.int 1)) =
                    jsonV (dvJson h1st 100000 [] (.int 2)) := by
                  simp only [Functor.map, Except.map] at heq
                  exact congrArg jsonV (Except.ok.inj heq)
                have hneq : jsonV (dvJson h2st 100000 [] (.int 1)) ≠
                    jsonV (dvJson h1st 100000 [] (.int 2)) := by
                  change some (Lean.Json.str (hexInt 1)) ≠ some (Lean.Json.str (hexInt 2))
                  intro hsame
                  have := Lean.Json.str.inj (Option.some.inj hsame)
                  exact absurd this (by decide)
                exact hneq hpay
              | _ =>
                all_goals (
                  unfold runOptCLoadsInt at h2
                  rw [ho] at h2; dsimp only at h2; rw [hc2, hv2] at h2; cases h2)
        | _ =>
          all_goals (unfold runCLoadsInt at h1; rw [hc1, hv1] at h1; cases h1)

end PyLean.Pickle.OpenRefutations
