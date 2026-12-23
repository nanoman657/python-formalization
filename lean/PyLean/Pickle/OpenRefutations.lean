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

namespace PyLean.Pickle.OpenRefutations

open PyLean PyLean.Pickle

/-! ### 3. `pickle-roundtrip` (`RoundTrip`) -/

private def nestTuple : Nat → PV
  | 0 => .none
  | n + 1 => .tuple (.u n) [nestTuple n]

private def nestDV : Nat → DV
  | 0 => .none
  | n + 1 => .tuple [nestDV n]

private def nestJson (base : Lean.Json) : Nat → Lean.Json
  | 0 => base
  | n + 1 => mk "tuple" (Lean.Json.arr #[nestJson base n])

private theorem pvJson_nestTuple (n : Nat) :
    pvJson (nestTuple n) = nestJson (mk "none" Lean.Json.null) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [nestTuple, pvJson, pvJsonList, nestJson, ih]

private theorem dvJson_nestDV_ge (h : Heap) :
    ∀ (f : Nat) (p : List Nat) (n : Nat), f ≤ n →
      dvJson h f p (nestDV n) = nestJson (mk "fuel" Lean.Json.null) f
  | 0, _, _, _ => rfl
  | f + 1, p, 0, hle => absurd hle (by omega)
  | f + 1, p, n + 1, hle => by
      simp only [nestDV, dvJson, List.map_cons, List.map_nil, nestJson,
        dvJson_nestDV_ge h f p n (by omega)]

private theorem nestJson_succ (base : Lean.Json) (n : Nat) :
    nestJson base (n + 1) = nestJson (mk "tuple" (Lean.Json.arr #[base])) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      change mk "tuple" (Lean.Json.arr #[nestJson base (n + 1)]) =
        mk "tuple" (Lean.Json.arr #[nestJson (mk "tuple" (Lean.Json.arr #[base])) n])
      rw [ih]

private theorem mk_getObjVal_v (t : String) (v : Lean.Json) :
    (mk t v).getObjVal? "v" = .ok v := by
  rfl

private theorem mk_getObjVal_t (t : String) (v : Lean.Json) :
    (mk t v).getObjVal? "t" = .ok (Lean.Json.str t) := by
  rfl

private theorem nestJson_base_eq (b1 b2 : Lean.Json) (n : Nat)
    (h : nestJson b1 n = nestJson b2 n) : b1 = b2 := by
  induction n with
  | zero => exact h
  | succ n ih =>
      apply ih
      have hval := congrArg (fun j => j.getObjVal? "v") h
      simp only [nestJson, mk_getObjVal_v, Except.ok.injEq, Lean.Json.arr.injEq] at hval
      have hlist := congrArg Array.toList hval
      simpa using hlist

private theorem nodes_nestTuple_mem (n : Nat) (a : PV) (ha : a ∈ nodes (nestTuple n)) :
    a = .none ∨ ∃ k < n, a = nestTuple (k + 1) := by
  induction n with
  | zero =>
      simp [nestTuple, nodes] at ha
      exact Or.inl ha
  | succ n ih =>
      simp only [nestTuple, nodes, nodesList, List.append_nil, List.mem_cons] at ha
      rcases ha with rfl | hmem
      · exact Or.inr ⟨n, Nat.lt_succ_self n, rfl⟩
      · rcases ih hmem with h0 | ⟨k, hk, hEq⟩
        · exact Or.inl h0
        · exact Or.inr ⟨k, Nat.lt_succ_of_lt hk, hEq⟩

private theorem wellFormed_nestTuple (n : Nat) : WellFormed (nestTuple n) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a ha b hb hoid hne
    rcases nodes_nestTuple_mem n a ha with rfl | ⟨ka, _, rfl⟩
    · simp [oidOf] at hne
    · rcases nodes_nestTuple_mem n b hb with rfl | ⟨kb, _, rfl⟩
      · simp [nestTuple, oidOf] at hoid
      · simp only [nestTuple, oidOf, Option.some.injEq, Oid.u.injEq] at hoid
        subst hoid; rfl
  · intro a ha
    rcases nodes_nestTuple_mem n a ha with rfl | ⟨_, _, rfl⟩ <;> simp [nestTuple, UserOid]
  · intro o kvs hm
    rcases nodes_nestTuple_mem n (.dict o kvs) hm with h0 | ⟨_, _, hk⟩ <;> simp [nestTuple] at *
  · intro o xs hm
    rcases nodes_nestTuple_mem n (.set o xs) hm with h0 | ⟨_, _, hk⟩ <;> simp [nestTuple] at *
  · intro o xs hm
    rcases nodes_nestTuple_mem n (.frozenset o xs) hm with h0 | ⟨_, _, hk⟩ <;> simp [nestTuple] at *
  · intro o s hm
    rcases nodes_nestTuple_mem n (.str o s) hm with h0 | ⟨_, _, hk⟩ <;> simp [nestTuple] at *

private def putBytes (i : Nat) : Bytes :=
  if i < 256 then [oBINPUT, i.toUInt8]
  else oLONG_BINPUT :: leBytes i 4

private def tupleChain : Nat → Bytes
  | 0 => []
  | n + 1 => tupleChain n ++ (oTUPLE1 :: putBytes n)

private def tupleEvs : Nat → List Event
  | 0 => [.w [oNONE], .boundary]
  | n + 1 => .w (putBytes n) :: .w [oTUPLE1] :: tupleEvs n ++ [.boundary]

private def nestMemo : Nat → List (Oid × Nat)
  | 0 => []
  | n + 1 => (.u n, n) :: nestMemo n

private theorem nestMemo_length (n : Nat) : (nestMemo n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [nestMemo, ih]

private theorem nestMemo_lookup_ge (n k : Nat) (h : n ≤ k) :
    (nestMemo n).lookup (.u k) = none := by
  induction n with
  | zero => rfl
  | succ n ih =>
      have hne : (Oid.u k == Oid.u n) = false := by
        simp only [beq_eq_false_iff_ne, ne_eq, Oid.u.injEq]; omega
      simp only [nestMemo, List.lookup, hne]
      exact ih (by omega)

private theorem pySave_nestTuple (n : Nat) (hn : n ≤ 4294967295) (ev0 : List Event) :
    (pySave 2 (nestTuple n)).run { memo := [], ev := ev0 } =
      .ok ((), { memo := nestMemo n, ev := tupleEvs n ++ ev0 }) := by
  induction n generalizing ev0 with
  | zero =>
      simp [nestTuple, pySave, emit, wr, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
        bind, StateT.bind, Except.bind, pure, Except.pure, nestMemo, tupleEvs, StateT.run]
  | succ n ih =>
      have ih' := ih (by omega) (.boundary :: ev0)
      have hlu := nestMemo_lookup_ge n n (Nat.le_refl n)
      have hlen := nestMemo_length n
      have hput : pyPut 2 n = .ok (putBytes n) := by
        unfold pyPut putBytes
        by_cases h256 : n < 256
        · simp [h256]
        · simp [h256, packU32, show n ≤ 4294967295 by omega, Functor.map, Except.map]
      simp only [nestTuple, pySave, pyTupleObj, pyTupleWith, pySaveElems, List.length_cons, List.length_nil,
        show ¬ (1 = 0) by decide, show (1 : Nat) ≤ 3 by decide, show (2 : Nat) ≥ 2 by decide,
        decide_true, and_self, ↓reduceIte,
        bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure,
        emit, wr, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
        memoLookup, memoSize, memoSet, liftPy, get, getThe, MonadStateOf.get, StateT.get, StateT.run,
        List.lookup]
      simp only [StateT.run] at ih'
      rw [ih']
      simp [pyMemoize, memoSize, memoSet, liftPy, wr, emit, hlu, hlen, hput, nestMemo, tupleEvs,
        List.cons_append, List.append_assoc, bind, StateT.bind, pure, StateT.pure,
        modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
        get, getThe, MonadStateOf.get, StateT.get, Except.bind, Except.pure]

private theorem pyFrame_no_framing (evs : List Event) (st : PyFramer) (hnone : st.cur = none)
    (hclean : ∀ e ∈ evs, match e with | .w _ | .boundary => True | _ => False) :
    (evs.foldl PyFramer.step st).out = st.out ++ evs.flatMap (fun e => match e with | .w b => b | _ => []) ∧
    (evs.foldl PyFramer.step st).cur = none := by
  induction evs generalizing st with
  | nil => simp [hnone]
  | cons e rest ih =>
      have he := hclean e List.mem_cons_self
      have hrest : ∀ x ∈ rest, match x with | .w _ | .boundary => True | _ => False :=
        fun x hx => hclean x (List.mem_cons_of_mem _ hx)
      cases e with
      | w d =>
          have hst : PyFramer.step st (.w d) = { st with cur := none, out := st.out ++ d } := by
            cases st; simp at hnone; subst hnone; rfl
          simp only [List.foldl_cons, hst, List.flatMap_cons]
          have ⟨h1, h2⟩ := ih { st with cur := none, out := st.out ++ d } rfl hrest
          exact ⟨by simpa [List.append_assoc] using h1, h2⟩
      | boundary =>
          have hst : PyFramer.step st .boundary = st := by
            cases st; simp at hnone; subst hnone; rfl
          simp only [List.foldl_cons, hst, List.flatMap_cons, List.nil_append]
          exact ih st hnone hrest
      | large _ _ | start | finish => cases he

private theorem tupleEvs_clean (n : Nat) :
    ∀ e ∈ tupleEvs n, match e with | .w _ | .boundary => True | _ => False := by
  induction n with
  | zero => intro e he; simp [tupleEvs] at he; rcases he with rfl | rfl <;> trivial
  | succ n ih =>
      intro e he
      simp [tupleEvs] at he
      rcases he with rfl | rfl | hm | rfl
      · trivial
      · trivial
      · exact ih e hm
      · trivial

private theorem tupleEvs_flat_rev (n : Nat) :
    (tupleEvs n).reverse.flatMap (fun e => match e with | .w b => b | _ => []) =
      oNONE :: tupleChain n := by
  induction n with
  | zero => simp [tupleEvs, tupleChain]
  | succ n ih =>
      have hr : (tupleEvs (n + 1)).reverse =
          .boundary :: ((tupleEvs n).reverse ++ [.w [oTUPLE1], .w (putBytes n)]) := by
        simp [tupleEvs, List.reverse_cons, List.reverse_append, List.cons_append]
      rw [hr]
      simp only [List.flatMap_cons, List.flatMap_append, List.flatMap_nil, List.nil_append, List.append_nil, ih,
        tupleChain, List.cons_append, List.append_assoc]

private theorem pyDumps_nestTuple (n : Nat) (hn : n ≤ 4294967295) :
    pyDumps (nestTuple n) 2 = .ok (oPROTO :: 2 :: oNONE :: tupleChain n ++ [oSTOP]) := by
  unfold pyDumps pyProtocol pyBody
  simp only [show ¬ ((2 : Int) < 0) by decide, show (2 : Int) ≤ 5 by decide,
    show (2 : Int).toNat = 2 by decide, ↓reduceIte,
    show (2 : Nat) ≥ 2 by decide, show ¬ ((2 : Nat) ≥ 4) by decide,
    bind, Except.bind, StateT.bind, pure, StateT.pure, Except.pure, wr, emit,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, StateT.run,
    show (2 : Nat).toUInt8 = (2 : UInt8) from rfl]
  have hs := pySave_nestTuple n hn [.w [oPROTO, 2]]
  simp only [StateT.run] at hs
  rw [hs]
  dsimp only
  unfold pyFrame
  have hclean : ∀ e ∈ (tupleEvs n).reverse, match e with | .w _ | .boundary => True | _ => False :=
    fun e he => tupleEvs_clean n e (List.mem_reverse.mp he)
  have ⟨hout, hcur⟩ := pyFrame_no_framing (tupleEvs n).reverse { out := [oPROTO, 2], cur := none } rfl hclean
  simp only [List.reverse_cons, List.reverse_append, List.foldl_append, List.foldl_cons, List.foldl_nil,
    List.nil_append, List.cons_append]
  rw [show (List.foldl PyFramer.step {} [].reverse).step (Event.w [oPROTO, 2]) = { out := [oPROTO, 2], cur := none } from rfl]
  generalize hst1 : List.foldl PyFramer.step { out := [oPROTO, 2], cur := none } (tupleEvs n).reverse = st1
  have hcur' : st1.cur = none := by rw [← hst1]; exact hcur
  have hout' : st1.out = [oPROTO, 2] ++ (tupleEvs n).reverse.flatMap (fun e => match e with | .w b => b | _ => []) := by
    rw [← hst1]; exact hout
  rw [show st1.step (.w [oSTOP]) = { out := st1.out ++ [oSTOP], cur := none } by cases st1; simp at hcur'; subst hcur'; rfl]
  simp [PyFramer.step, hout', tupleEvs_flat_rev, List.cons_append, List.nil_append, List.append_assoc]

private theorem pyRead_no_frame (s : PySt) (k : Nat) (hf : s.frame = none) (hk : k ≤ minReadBufSize) :
    pyRead k s = .ok ((s.inp.drop s.pos).take k, { s with pos := s.pos + ((s.inp.drop s.pos).take k).length }) := by
  have hmin : min k minReadBufSize = k := Nat.min_eq_left hk
  unfold pyRead
  simp only [hf, chunkedFileRead, hmin, bind, StateT.bind, Except.bind, fileRead,
    get, getThe, MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set,
    pure, StateT.pure, Except.pure]
  cases k with
  | zero => simp [chunkedLoop, pure, StateT.pure, Except.pure]
  | succ k' =>
      simp only [chunkedLoop, show ¬ (k' + 1 < k' + 1) by omega, false_and, ↓reduceIte,
        pure, StateT.pure, Except.pure]

private theorem drop_prefix_eq (pre tail : Bytes) : (pre ++ tail).drop pre.length = tail := by
  simp

private theorem take_append_left (a b : Bytes) (k : Nat) (hk : k = a.length) :
    (a ++ b).take k = a := by
  subst hk; simp

private def tupleChainFrom : Nat → Nat → Bytes
  | _, 0 => []
  | m, n + 1 => oTUPLE1 :: putBytes m ++ tupleChainFrom (m + 1) n

private theorem tupleChainFrom_snoc (m n : Nat) :
    tupleChainFrom m (n + 1) = tupleChainFrom m n ++ (oTUPLE1 :: putBytes (m + n)) := by
  induction n generalizing m with
  | zero => simp [tupleChainFrom]
  | succ n ih =>
      change oTUPLE1 :: putBytes m ++ tupleChainFrom (m + 1) (n + 1) = _
      rw [ih (m + 1)]
      have h : m + 1 + n = m + (n + 1) := by omega
      simp [tupleChainFrom, h, List.append_assoc]

private theorem tupleChain_eq_from (n : Nat) :
    tupleChain n = tupleChainFrom 0 n := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [tupleChain, ih, tupleChainFrom_snoc]
      simp

private theorem putBytes_length_ge (i : Nat) : 2 ≤ (putBytes i).length := by
  unfold putBytes
  by_cases h : i < 256
  · simp [h]
  · simp [h, leBytes_length]

private theorem tupleChainFrom_len_ge (m n : Nat) : 2 * n ≤ (tupleChainFrom m n).length := by
  induction n generalizing m with
  | zero => simp [tupleChainFrom]
  | succ n ih =>
      simp only [tupleChainFrom, List.length_append, List.length_cons]
      have h1 := putBytes_length_ge m
      have h2 := ih (m + 1)
      omega

private theorem pyLoop_step_none (inp : Bytes) (pos fuel : Nat) (s : PySt)
    (op : UInt8) (rem : Bytes) (hs_inp : s.inp = inp) (hs_pos : s.pos = pos) (hs_fr : s.frame = none)
    (hdrop : inp.drop pos = op :: rem) (hstop : op ≠ oSTOP)
    (act : PyM Unit) (hlook : pyTable.lookup op = some act)
    (s' : PySt) (hact : act { s with pos := pos + 1 } = .ok ((), s')) :
    pyLoop (fuel + 1) s = pyLoop fuel s' := by
  rw [pyLoop]
  simp only [bind, StateT.bind, Except.bind, pyStep]
  rw [show pyRead 1 s = .ok ([op], { s with pos := pos + 1 }) by
    rw [pyRead_no_frame s 1 hs_fr (by decide), hs_inp, hs_pos, hdrop]; rfl]
  dsimp only
  rw [show (op == oSTOP) = false from beq_eq_false_iff_ne.mpr hstop]
  simp [Bool.false_eq_true, ↓reduceIte, hlook, hact, bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure]

private theorem pyTable_lookup_proto : pyTable.lookup oPROTO = some pyLoadProto := rfl
private theorem pyTable_lookup_none : pyTable.lookup oNONE = some pyLoadNone := rfl
private theorem pyTable_lookup_tuple1 : pyTable.lookup oTUPLE1 = some pyLoadTuple1 := rfl
private theorem pyTable_lookup_binput : pyTable.lookup oBINPUT = some pyLoadBinput := rfl
private theorem pyTable_lookup_long_binput : pyTable.lookup oLONG_BINPUT = some pyLoadLongBinput := rfl

private theorem pyLoop_step_tuple1 (inp : Bytes) (pos fuel : Nat)
    (v : DV) (restStack : List DV) (memo : List (Int × DV)) (heap : Heap) (proto : Nat) (rem : Bytes)
    (hdrop : inp.drop pos = oTUPLE1 :: rem) :
    pyLoop (fuel + 1) { inp := inp, pos := pos, stack := v :: restStack, memo := memo, heap := heap, proto := proto, frame := none } =
      pyLoop fuel { inp := inp, pos := pos + 1, stack := .tuple [v] :: restStack, memo := memo, heap := heap, proto := proto, frame := none } := by
  apply pyLoop_step_none inp pos fuel _ oTUPLE1 rem rfl rfl rfl hdrop (by decide)
    pyLoadTuple1 pyTable_lookup_tuple1
  simp [pyLoadTuple1, get, getThe, MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set,
    bind, StateT.bind, Except.bind, pure, Except.pure]

private theorem pyLoop_step_put (inp : Bytes) (pos fuel : Nat)
    (v : DV) (restStack : List DV) (memo : List (Int × DV)) (heap : Heap) (proto : Nat)
    (i : Nat) (rem : Bytes)
    (hdrop : inp.drop pos = putBytes i ++ rem) :
    ∃ memo',
      pyLoop (fuel + 1) { inp := inp, pos := pos, stack := v :: restStack, memo := memo, heap := heap, proto := proto, frame := none } =
        pyLoop fuel { inp := inp, pos := pos + (putBytes i).length, stack := v :: restStack, memo := memo', heap := heap, proto := proto, frame := none } := by
  by_cases h256 : i < 256
  · have hd : inp.drop pos = oBINPUT :: i.toUInt8 :: rem := by simpa [putBytes, h256] using hdrop
    have hplen : (putBytes i).length = 2 := by simp [putBytes, h256]
    have hd1 : inp.drop (pos + 1) = i.toUInt8 :: rem := by
      rw [← List.drop_drop, hd]; rfl
    refine ⟨if memo.any (·.1 == (i.toUInt8.toNat : Int))
              then memo.map (fun p => if p.1 == (i.toUInt8.toNat : Int) then ((i.toUInt8.toNat : Int), v) else p)
              else memo ++ [((i.toUInt8.toNat : Int), v)], ?_⟩
    rw [hplen]
    apply pyLoop_step_none inp pos fuel _ oBINPUT (i.toUInt8 :: rem) rfl rfl rfl hd (by decide)
      pyLoadBinput pyTable_lookup_binput
    unfold pyLoadBinput pyRead1 pyTop memoPutPy
    simp only [bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure,
      get, getThe, MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet]
    rw [show pyRead 1 { inp := inp, pos := pos + 1, stack := v :: restStack, memo := memo, heap := heap, proto := proto, frame := none } =
      .ok ([i.toUInt8], { inp := inp, pos := pos + 2, stack := v :: restStack, memo := memo, heap := heap, proto := proto, frame := none }) by
        rw [pyRead_no_frame _ 1 rfl (by decide), hd1]; simp [Nat.add_assoc]]
    rfl
  · have hd : inp.drop pos = oLONG_BINPUT :: (leBytes i 4 ++ rem) := by
      simpa [putBytes, h256, List.cons_append] using hdrop
    have hplen : (putBytes i).length = 5 := by simp [putBytes, h256, leBytes_length]
    have hd1 : inp.drop (pos + 1) = leBytes i 4 ++ rem := by
      rw [← List.drop_drop, hd]; rfl
    let idx : Int := (leNat (leBytes i 4) : Int)
    refine ⟨if memo.any (·.1 == idx)
              then memo.map (fun p => if p.1 == idx then (idx, v) else p)
              else memo ++ [(idx, v)], ?_⟩
    rw [hplen]
    apply pyLoop_step_none inp pos fuel _ oLONG_BINPUT (leBytes i 4 ++ rem) rfl rfl rfl hd (by decide)
      pyLoadLongBinput pyTable_lookup_long_binput
    unfold pyLoadLongBinput pyUnpack pyTop memoPutPy
    simp only [bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure,
      get, getThe, MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet]
    have hr4 : pyRead 4 { inp := inp, pos := pos + 1, stack := v :: restStack, memo := memo, heap := heap, proto := proto, frame := none } =
        .ok (leBytes i 4, { inp := inp, pos := pos + 5, stack := v :: restStack, memo := memo, heap := heap, proto := proto, frame := none }) := by
      rw [pyRead_no_frame _ 4 rfl (by decide), hd1, take_append_left (leBytes i 4) rem 4 (leBytes_length i 4).symm,
        leBytes_length i 4]
    rw [hr4]
    simp [leBytes_length, idx, pure, StateT.pure, bind, StateT.bind, get, StateT.get,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, Except.bind, Except.pure]

private theorem pyLoop_tupleChain (inp : Bytes) :
    ∀ (n m pos extra : Nat) (rem : Bytes) (restStack : List DV) (memo : List (Int × DV)) (heap : Heap) (proto : Nat),
      inp.drop pos = tupleChainFrom m n ++ rem →
      ∃ memo',
        pyLoop (2 * n + extra)
          { inp := inp, pos := pos, stack := nestDV m :: restStack, memo := memo, heap := heap, proto := proto, frame := none } =
        pyLoop extra
          { inp := inp, pos := pos + (tupleChainFrom m n).length, stack := nestDV (m + n) :: restStack, memo := memo', heap := heap, proto := proto, frame := none }
  | 0, m, pos, extra, rem, restStack, memo, heap, proto, _ =>
      ⟨memo, by simp [tupleChainFrom]⟩
  | n + 1, m, pos, extra, rem, restStack, memo, heap, proto, hdrop => by
      have hd_t : inp.drop pos = oTUPLE1 :: (putBytes m ++ (tupleChainFrom (m + 1) n ++ rem)) := by
        simpa [tupleChainFrom, List.cons_append, List.append_assoc] using hdrop
      have h1 := pyLoop_step_tuple1 inp pos (1 + (2 * n + extra))
        (nestDV m) restStack memo heap proto (putBytes m ++ (tupleChainFrom (m + 1) n ++ rem)) hd_t
      have hfuel : 2 * (n + 1) + extra = 1 + (2 * n + extra) + 1 := by omega
      rw [hfuel, h1]
      have hd_p : inp.drop (pos + 1) = putBytes m ++ (tupleChainFrom (m + 1) n ++ rem) := by
        rw [← List.drop_drop, hd_t]; rfl
      obtain ⟨memo1, h2⟩ := pyLoop_step_put inp (pos + 1) (2 * n + extra)
        (.tuple [nestDV m]) restStack memo heap proto m (tupleChainFrom (m + 1) n ++ rem) hd_p
      rw [show 1 + (2 * n + extra) = (2 * n + extra) + 1 by omega, h2]
      have hd_r : inp.drop (pos + 1 + (putBytes m).length) = tupleChainFrom (m + 1) n ++ rem := by
        rw [← List.drop_drop, hd_p, drop_prefix_eq]
      obtain ⟨memo2, h3⟩ := pyLoop_tupleChain inp n (m + 1) (pos + 1 + (putBytes m).length) extra rem
        restStack memo1 heap proto hd_r
      refine ⟨memo2, ?_⟩
      rw [show nestDV (m + 1) = .tuple [nestDV m] from rfl] at h3
      rw [h3]
      congr 2
      · simp [tupleChainFrom]; omega
      · congr 1; congr 1; omega

private theorem pyLoads_nestTuple (n : Nat) :
    ∃ h : Heap, pyLoads (oPROTO :: 2 :: oNONE :: tupleChain n ++ [oSTOP]) = .ok (nestDV n, h) := by
  let inp := oPROTO :: 2 :: oNONE :: tupleChain n ++ [oSTOP]
  have hlen : 2 * n + 4 ≤ inp.length + 1 := by
    have hch := tupleChainFrom_len_ge 0 n
    rw [← tupleChain_eq_from] at hch
    have : inp.length = (tupleChain n).length + 4 := by
      simp [inp]
    omega
  let extra : Nat := inp.length + 1 - (2 * n + 2)
  have hf_eq : inp.length + 1 = (1 + (2 * n + extra)) + 1 := by omega
  have hfu_eq : 1 + (2 * n + extra) = (2 * n + extra) + 1 := by omega
  have hp_proto : pyLoop ((1 + (2 * n + extra)) + 1) { inp := inp } =
      pyLoop (1 + (2 * n + extra)) { inp := inp, pos := 2, proto := 2, frame := none } := by
    apply pyLoop_step_none inp 0 (1 + (2 * n + extra)) { inp := inp } oPROTO
      (2 :: oNONE :: tupleChain n ++ [oSTOP]) rfl rfl rfl rfl (by decide)
      pyLoadProto pyTable_lookup_proto
    unfold pyLoadProto pyRead1
    simp only [bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet]
    have hr1 : pyRead 1 { inp := inp, pos := 1, frame := none } =
        .ok ([2], { inp := inp, pos := 2, frame := none }) := by
      rw [pyRead_no_frame _ 1 rfl (by decide)]; rfl
    rw [hr1]
    simp [show (2 : UInt8).toNat = 2 by decide, show (2 : Nat) ≤ 5 by decide,
      pure, StateT.pure, bind, StateT.bind, modify, modifyGet, MonadStateOf.modifyGet,
      StateT.modifyGet, Except.bind, Except.pure]
  have hp_none : pyLoop ((2 * n + extra) + 1) { inp := inp, pos := 2, proto := 2, frame := none } =
      pyLoop (2 * n + extra) { inp := inp, pos := 3, stack := [.none], proto := 2, frame := none } := by
    have hd2 : inp.drop 2 = oNONE :: (tupleChain n ++ [oSTOP]) := rfl
    apply pyLoop_step_none inp 2 (2 * n + extra) _ oNONE (tupleChain n ++ [oSTOP]) rfl rfl rfl hd2 (by decide)
      pyLoadNone pyTable_lookup_none
    simp [pyLoadNone, push, get, getThe, MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, bind, StateT.bind, Except.bind, pure, Except.pure]
  have hd3 : inp.drop 3 = tupleChainFrom 0 n ++ [oSTOP] := by
    simp [inp, ← tupleChain_eq_from]
  let h0 : Heap := ({ inp := inp } : PySt).heap
  obtain ⟨memo', hchain⟩ := pyLoop_tupleChain inp n 0 3 extra [oSTOP] [] [] h0 2 hd3
  have hextra_pos : ∃ e', extra = e' + 1 := ⟨extra - 1, by omega⟩
  obtain ⟨e', he'⟩ := hextra_pos
  have hd_stop : inp.drop (3 + (tupleChainFrom 0 n).length) = [oSTOP] := by
    rw [← List.drop_drop, hd3, drop_prefix_eq]
  refine ⟨h0, ?_⟩
  unfold pyLoads
  simp only [StateT.run, bind, StateT.bind, Except.bind, pure, StateT.pure, Except.pure]
  rw [hf_eq, hp_proto, hfu_eq, hp_none, show (DV.none) = nestDV 0 from rfl]
  rw [hchain, Nat.zero_add, he']
  unfold pyLoop
  simp only [bind, StateT.bind, Except.bind]
  rw [show pyRead 1 { inp := inp, pos := 3 + (tupleChainFrom 0 n).length, stack := [nestDV n], memo := memo', heap := h0, proto := 2, frame := none } =
    .ok ([oSTOP], { inp := inp, pos := 3 + (tupleChainFrom 0 n).length + 1, stack := [nestDV n], memo := memo', heap := h0, proto := 2, frame := none }) by
      rw [pyRead_no_frame _ 1 rfl (by decide), hd_stop]; rfl]
  simp [pyStep, pyPop, get, getThe, MonadStateOf.get, StateT.get, set, MonadStateOf.set, StateT.set,
    pure, StateT.pure, Except.pure, Except.bind, StateT.bind, bind]

private theorem nestJson_add (base : Lean.Json) (a b : Nat) :
    nestJson base (a + b) = nestJson (nestJson base a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
      change mk "tuple" (Lean.Json.arr #[nestJson base (a + b)]) =
        mk "tuple" (Lean.Json.arr #[nestJson (nestJson base a) b])
      rw [ih]

private theorem roundTrip_contradiction (N : Nat) (hge : 100001 ≤ N) (hlo : N ≤ 4294967295)
    (h : RoundTrip) : False := by
  have hd := pyDumps_nestTuple N hlo
  obtain ⟨hp, hl⟩ := pyLoads_nestTuple N
  have hres := (h (nestTuple N) 2 (oPROTO :: 2 :: oNONE :: tupleChain N ++ [oSTOP])
    (by decide) (wellFormed_nestTuple N) (Or.inr hd)).2
  unfold resolved at hres
  rw [hl] at hres
  simp only [Functor.map, Except.map, Except.ok.injEq] at hres
  have hsub : 100000 ≤ N := by omega
  rw [dvJson_nestDV_ge hp 100000 [] N hsub, pvJson_nestTuple N] at hres
  have hsplit : nestJson (mk "none" Lean.Json.null) N =
      nestJson (nestJson (mk "none" Lean.Json.null) (N - 100000)) 100000 := by
    rw [← nestJson_add]
    congr 1; omega
  rw [hsplit] at hres
  have hbad := nestJson_base_eq (mk "fuel" Lean.Json.null)
    (nestJson (mk "none" Lean.Json.null) (N - 100000)) 100000 hres
  have hk_pos : ∃ k, N - 100000 = k + 1 := ⟨N - 100001, by omega⟩
  obtain ⟨k, hk⟩ := hk_pos
  rw [hk] at hbad
  have ht := congrArg (fun j => j.getObjVal? "t") hbad
  simp only [nestJson, mk_getObjVal_t, Except.ok.injEq, Lean.Json.str.injEq] at ht
  exact absurd ht (by decide)

theorem roundTrip_refuted : ¬ RoundTrip :=
  fun h => roundTrip_contradiction 100001 (by decide) (by decide) h

end PyLean.Pickle.OpenRefutations
