import PyLean.MathInt.ToBytes
import PyLean.LongObj.Digits

/-!
`_PyLong_AsByteArray(v, bytes, n, little_endian, is_signed, with_exceptions)`,
`Objects/longobject.c:1108-1254` (CPython 3.15.2), with what it leaves in the buffer when
it fails and with `with_exceptions = 0`.

`MathInt.asByteArray` models the raising form, `with_exceptions = 1`, and drops the
buffer on failure. `PyLong_AsNativeBytes` calls this function with
`with_exceptions = 0` (:1406) and reads the buffer afterwards: the comment at
:1154-1157 says it relies on all `n` bytes being written even when the conversion
fails. This mirror keeps the stores made before each `goto Overflow`.
-/

namespace PyLean.LongObj

open PyLean PyLean.MathInt

/-- "Store as many bytes as possible", longobject.c:1191-1200. `.error st` is the jump
to `Overflow` (:1193-1194) with the bytes stored so far in `st.out`. -/
def storeBytesW (n : Nat) : Nat → ABState → Except ABState ABState
  | 0, st => .ok st
  | fuel + 1, st =>
    if st.accumbits ≥ 8 then
      if st.out.length ≥ n then .error st
      else storeBytesW n fuel { st with out := st.out ++ [st.accum % 256],
                                        accumbits := st.accumbits - 8, accum := st.accum / 256 }
    else .ok st

/-- The digit loop, longobject.c:1164-1201: the two's complement step (:1166-1170), the
prepend into `accum` (:1174), the sign-bit count of the top digit (:1178-1189), then
the stores. -/
def asByteArrayLoopW (n : Nat) (twos : Bool) : List Nat → ABState → Except ABState ABState
  | [], st => .ok st
  | d :: ds, st =>
    let (d, carry) :=
      if twos then
        let t := (d ^^^ digitMask) + st.carry
        (t &&& digitMask, t >>> 30)
      else (d, st.carry)
    let accum := st.accum ||| (d <<< st.accumbits)
    let accumbits :=
      if ds = [] then st.accumbits + bitLength (if twos then d ^^^ digitMask else d)
      else st.accumbits + 30
    match storeBytesW n (accumbits + 1) ⟨st.out, accum, accumbits, carry⟩ with
    | .error st => .error st
    | .ok st => asByteArrayLoopW n twos ds st

/-- The return value and the bytes stored, in store order (from `bytes[0]` up for
little endian, from `bytes[n-1]` down for big endian); bytes not stored keep the
caller's contents. `ret` is `.ok ()` for 0, and `.error e` for -1, where `e` is the
exception set, `none` when `with_exceptions` is 0. -/
structure ABResult where
  ret : Except (Option PyExc) Unit
  stored : List Nat

/-- `_PyLong_AsByteArray`, longobject.c:1108-1254: the negative-unsigned refusal
(:1127-1134), the loop, the straggler (:1203-1218), the sign-bit test on an exactly
full buffer (:1219-1237), the sign fill (:1239-1244), and `Overflow` (:1248-1252). -/
def asByteArrayW (v : Long) (n : Nat) (signed withExc : Bool) : ABResult :=
  let exc (msg : String) : Option PyExc := if withExc then some (.overflowError msg) else none
  let overflow (out : List Nat) : ABResult := ⟨.error (exc "int too big to convert"), out⟩
  if v.neg ∧ ¬signed then ⟨.error (exc "can't convert negative int to unsigned"), []⟩
  else
    let twos := v.neg
    match asByteArrayLoopW n twos v.ds ⟨[], 0, 0, if twos then 1 else 0⟩ with
    | .error st => overflow st.out
    | .ok st =>
      let fill (out : List Nat) : ABResult :=
        ⟨.ok (), out ++ List.replicate (n - out.length) (if twos then 255 else 0)⟩
      if st.accumbits > 0 then
        if st.out.length ≥ n then overflow st.out
        else
          let accum := if twos then st.accum ||| (255 <<< st.accumbits) else st.accum
          fill (st.out ++ [accum % 256])
      else if st.out.length = n ∧ signed then
        let signBitSet := decide (n > 0 ∧ st.out.getLastD 0 ≥ 128)
        if signBitSet = twos then ⟨.ok (), st.out⟩ else overflow st.out
      else fill st.out

/-- Whenever `v >= 0` or the conversion is signed, `_PyLong_AsByteArray` stores exactly
`n` bytes holding `v mod 256**n` (two's complement), whether or not it succeeds, as
PyLong_AsNativeBytes relies on (comment at longobject.c:1154-1157); it returns 0
exactly when `v` fits; on failure it sets OverflowError only when `with_exceptions`.
A negative `v` with `is_signed = 0` stores nothing. Canonical objects are the type
invariant. -/
def AsByteArrayStores : Prop :=
  ∀ (v : Int) (n : Nat) (signed withExc : Bool),
    ((0 ≤ v ∨ signed = true) →
      (asByteArrayW (.ofInt v) n signed withExc).stored.length = n ∧
      (bytesVal (asByteArrayW (.ofInt v) n signed withExc).stored : Int) = v % 2 ^ (8 * n) ∧
      ((asByteArrayW (.ofInt v) n signed withExc).ret = .ok () ↔ FitsBytes v n signed) ∧
      (¬ FitsBytes v n signed → (asByteArrayW (.ofInt v) n signed withExc).ret =
        .error (if withExc then some (.overflowError "int too big to convert") else none))) ∧
    (v < 0 → signed = false →
      asByteArrayW (.ofInt v) n signed withExc = ⟨.error (if withExc then
        some (.overflowError "can't convert negative int to unsigned") else none), []⟩)

theorem storeBytesW_spec (n : Nat) : ∀ fuel (st : ABState), st.accumbits < 8 * fuel + 8 →
    st.out.length ≤ n →
    storeBytesW n fuel st =
      if st.out.length + st.accumbits / 8 > n then
        .error ⟨st.out ++ lowBytes st.accum (n - st.out.length),
          st.accum / 256 ^ (n - st.out.length),
          st.accumbits - 8 * (n - st.out.length), st.carry⟩
      else
        .ok ⟨st.out ++ lowBytes st.accum (st.accumbits / 8),
          st.accum / 256 ^ (st.accumbits / 8), st.accumbits % 8, st.carry⟩ := by
  intro fuel
  induction fuel with
  | zero =>
    intro st h hn
    have : st.accumbits / 8 = 0 := by omega
    simp only [storeBytesW, this, Nat.add_zero, show ¬ (st.out.length > n) by omega, ite_false,
      lowBytes, List.append_nil, Nat.pow_zero, Nat.div_one,
      Nat.mod_eq_of_lt (show st.accumbits < 8 by omega)]
  | succ f ih =>
    intro st h hn
    unfold storeBytesW
    by_cases h8 : st.accumbits ≥ 8
    · simp only [h8, ite_true]
      by_cases hfull : st.out.length ≥ n
      · simp only [hfull, ite_true, show st.out.length + st.accumbits / 8 > n by omega]
        have hsub : n - st.out.length = 0 := by omega
        simp [hsub, lowBytes]
      · simp only [hfull, ite_false]
        rw [ih _ (by simp; omega) (by simp; omega)]
        simp only [List.length_append, List.length_singleton]
        have hk : (st.accumbits - 8) / 8 = st.accumbits / 8 - 1 := by omega
        rw [hk]
        by_cases hc : st.out.length + 1 + (st.accumbits / 8 - 1) > n
        · simp only [hc, ite_true, show st.out.length + st.accumbits / 8 > n by omega]
          have e1 : n - st.out.length = 1 + (n - (st.out.length + 1)) := by omega
          congr 1
          congr 1
          · rw [List.append_assoc, e1, lowBytes_add]
            simp [lowBytes, Nat.pow_one]
          · rw [Nat.div_div_eq_div_mul, ← Nat.pow_succ',
              Nat.succ_eq_add_one, show n - (st.out.length + 1) + 1 = n - st.out.length by omega]
          · omega
        · simp only [hc, ite_false, show ¬ (st.out.length + st.accumbits / 8 > n) by omega]
          have e1 : st.accumbits / 8 = 1 + (st.accumbits / 8 - 1) := by omega
          congr 1
          congr 1
          · rw [List.append_assoc, e1, lowBytes_add]
            simp [lowBytes, Nat.pow_one]
          · rw [Nat.div_div_eq_div_mul, ← Nat.pow_succ',
              Nat.succ_eq_add_one, show st.accumbits / 8 - 1 + 1 = st.accumbits / 8 by omega]
          · omega
    · simp only [h8, ite_false]
      have : st.accumbits / 8 = 0 := by omega
      simp only [this, Nat.add_zero, show ¬ (st.out.length > n) by omega, ite_false]
      simp [lowBytes, Nat.mod_eq_of_lt (show st.accumbits < 8 by omega)]

private theorem asByteArrayLoopW_spec (n : Nat) (twos : Bool) : ∀ (ds : List Nat) (st : ABState),
    (∀ d ∈ ds, d < 2 ^ 30) → st.carry ≤ 1 → st.accum < 2 ^ st.accumbits → st.accumbits < 8 →
    st.out.length ≤ n →
    let tot := st.accum + 2 ^ st.accumbits * effVal twos ds st.carry
    let L := st.accumbits + effBits twos ds st.carry
    (asByteArrayLoopW n twos ds st).mapError (·.out) =
      if st.out.length + L / 8 > n then .error (st.out ++ lowBytes tot (n - st.out.length))
      else .ok ⟨st.out ++ lowBytes tot (L / 8), tot / 256 ^ (L / 8), L % 8,
        effCarry twos ds st.carry⟩ := by
  intro ds
  induction ds with
  | nil =>
    intro st _ _ _ hb hn
    simp only [asByteArrayLoopW, Except.mapError, effVal, effBits, effCarry,
      Nat.mul_zero, Nat.add_zero]
    have h0 : st.accumbits / 8 = 0 := by omega
    obtain ⟨o, a, ab, c⟩ := st
    simp only at h0 hb hn ⊢
    simp [h0, lowBytes, Nat.mod_eq_of_lt hb, show ¬ (o.length > n) by omega]
  | cons d ds ih =>
    intro st hall hc ha hb hn
    have hd := hall d (by simp)
    have hrest : ∀ x ∈ ds, x < 2 ^ 30 := fun x hx => hall x (by simp [hx])
    obtain ⟨he, hc'⟩ := effStep_lt twos d st.carry hd hc
    generalize hE : effStep twos d st.carry = E at he hc'
    obtain ⟨e, c'⟩ := E
    simp only at he hc'
    have hstep : (if twos then
        (((d ^^^ digitMask) + st.carry) &&& digitMask, ((d ^^^ digitMask) + st.carry) >>> 30)
        else (d, st.carry)) = (e, c') := by rw [← hE]; rfl
    simp only [asByteArrayLoopW, hstep]
    have hor : st.accum ||| (e <<< st.accumbits) = st.accum + e * 2 ^ st.accumbits :=
      or_shift_eq_add _ _ _ ha
    rw [hor]
    have hval : effVal twos (d :: ds) st.carry = e + 2 ^ 30 * effVal twos ds c' := by
      simp only [effVal, hE]
    have hcar : effCarry twos (d :: ds) st.carry = effCarry twos ds c' := by
      simp only [effCarry, hE]
    rw [hval, hcar]
    have hacc : st.accum + e * 2 ^ st.accumbits < 2 ^ (st.accumbits + 30) := by
      rw [Nat.pow_add, Nat.mul_comm (2 ^ st.accumbits)]
      have : e * 2 ^ st.accumbits + 2 ^ st.accumbits ≤ 2 ^ 30 * 2 ^ st.accumbits := by
        rw [← Nat.succ_mul]; exact Nat.mul_le_mul_right _ he
      omega
    cases ds with
    | nil =>
      have hbits : effBits twos [d] st.carry =
          bitLength (if twos = true then e ^^^ digitMask else e) := by
        simp only [effBits, hE]
      rw [hbits]
      simp only [ite_true, effVal, effCarry, Nat.mul_zero, Nat.add_zero]
      generalize bitLength (if twos = true then e ^^^ digitMask else e) = bl
      rw [storeBytesW_spec n _ ⟨st.out, st.accum + e * 2 ^ st.accumbits, st.accumbits + bl, c'⟩
        (by first | omega | (simp; omega) | simp) hn]
      simp only
      by_cases hov : st.out.length + (st.accumbits + bl) / 8 > n
      · simp only [hov, ite_true, Except.mapError, Nat.mul_comm e]
      · simp only [hov, ite_false, asByteArrayLoopW, Except.mapError, Nat.mul_comm e]
    | cons d2 ds2 =>
      have hbits : effBits twos (d :: d2 :: ds2) st.carry = 30 + effBits twos (d2 :: ds2) c' := by
        simp only [effBits, hE]
      rw [hbits]
      simp only [reduceCtorEq, ite_false]
      rw [storeBytesW_spec n _ ⟨st.out, st.accum + e * 2 ^ st.accumbits, st.accumbits + 30, c'⟩
        (by first | omega | (simp; omega) | simp) hn]
      simp only
      generalize hk : (st.accumbits + 30) / 8 = k
      generalize hab2 : (st.accumbits + 30) % 8 = ab2
      have hsplit : st.accumbits + 30 = 8 * k + ab2 := by omega
      generalize hR : effVal twos (d2 :: ds2) c' = R
      generalize hB : effBits twos (d2 :: ds2) c' = B
      generalize hacc' : st.accum + e * 2 ^ st.accumbits = acc at hacc
      have hpk : 2 ^ (st.accumbits + 30) = 256 ^ k * 2 ^ ab2 := by
        rw [hsplit, Nat.pow_add, Nat.pow_mul]
      have htot : st.accum + 2 ^ st.accumbits * (e + 2 ^ 30 * R) = acc + 256 ^ k * (2 ^ ab2 * R) := by
        rw [← hacc', ← Nat.mul_assoc, ← hpk, Nat.pow_add]
        grind
      rw [htot]
      by_cases hov : st.out.length + k > n
      · simp only [hov, ite_true, show st.out.length + (st.accumbits + (30 + B)) / 8 > n by omega,
          Except.mapError, Except.error.injEq]
        have hmodk : acc % 256 ^ (n - st.out.length) =
            (acc + 256 ^ k * (2 ^ ab2 * R)) % 256 ^ (n - st.out.length) := by
          obtain ⟨q, hq⟩ := Nat.pow_dvd_pow 256 (show n - st.out.length ≤ k by omega)
          rw [hq, Nat.mul_assoc, Nat.add_mul_mod_self_left]
        rw [lowBytes_mod acc (acc + 256 ^ k * (2 ^ ab2 * R)) (n - st.out.length) hmodk]
      · simp only [hov, ite_false]
        have hlt2 : acc / 256 ^ k < 2 ^ ab2 := by
          apply (Nat.div_lt_iff_lt_mul (Nat.pow_pos (by decide))).mpr
          rw [Nat.mul_comm, ← hpk]; exact hacc
        have ih' := ih ⟨st.out ++ lowBytes acc k, acc / 256 ^ k, ab2, c'⟩ hrest hc' hlt2
          (by show ab2 < 8; omega) (by simp [lowBytes_length]; omega)
        simp only [hR, hB] at ih'
        rw [ih']
        simp only [List.length_append, lowBytes_length]
        have hL : (st.accumbits + (30 + B)) / 8 = k + (ab2 + B) / 8 := by omega
        rw [hL]
        have hdiv : (acc + 256 ^ k * (2 ^ ab2 * R)) / 256 ^ k = acc / 256 ^ k + 2 ^ ab2 * R :=
          Nat.add_mul_div_left _ _ (Nat.pow_pos (by decide))
        have hmod : (acc + 256 ^ k * (2 ^ ab2 * R)) % 256 ^ k = acc % 256 ^ k := by
          rw [Nat.add_mul_mod_self_left]
        by_cases hov2 : st.out.length + k + (ab2 + B) / 8 > n
        · simp only [hov2, ite_true, show st.out.length + (k + (ab2 + B) / 8) > n by omega,
            Except.error.injEq]
          rw [List.append_assoc, show n - st.out.length = k + (n - (st.out.length + k)) by omega,
            lowBytes_add, lowBytes_mod _ acc k hmod, hdiv]
        · simp only [hov2, ite_false, show ¬ (st.out.length + (k + (ab2 + B) / 8) > n) by omega]
          have f1 : st.out ++ lowBytes acc k ++
              lowBytes (acc / 256 ^ k + 2 ^ ab2 * R) ((ab2 + B) / 8) =
              st.out ++ lowBytes (acc + 256 ^ k * (2 ^ ab2 * R)) (k + (ab2 + B) / 8) := by
            rw [lowBytes_add, lowBytes_mod _ acc k hmod, hdiv, List.append_assoc]
          have f2 : (acc / 256 ^ k + 2 ^ ab2 * R) / 256 ^ ((ab2 + B) / 8) =
              (acc + 256 ^ k * (2 ^ ab2 * R)) / 256 ^ (k + (ab2 + B) / 8) := by
            rw [Nat.pow_add, ← Nat.div_div_eq_div_mul, hdiv]
          have f3 : (ab2 + B) % 8 = (st.accumbits + (30 + B)) % 8 := by omega
          rw [f1, f2, f3]

private theorem effVal_mod_eq (v : Int) (n : Nat)
    (hK : v < 0 → 8 * n ≤ 30 * digitCount v.natAbs) :
    ((effVal (decide (v < 0)) (digitsOf v.natAbs) (if decide (v < 0) then 1 else 0) %
        2 ^ (8 * n) : Nat) : Int) = v % 2 ^ (8 * n) := by
  by_cases hv : v < 0
  · have hV : 1 ≤ v.natAbs := by omega
    have hE := (twos_facts v.natAbs hV).1
    have hK' := hK hv
    simp only [decide_eq_true hv, ite_true]
    rw [Int.natCast_emod, show ((2 ^ (8 * n) : Nat) : Int) = (2 : Int) ^ (8 * n) by push_cast; rfl]
    have hsplit : 2 ^ (30 * digitCount v.natAbs) =
        2 ^ (30 * digitCount v.natAbs - 8 * n) * 2 ^ (8 * n) := by
      rw [← Nat.pow_add]; congr 1; omega
    have hE_int : (effVal true (digitsOf v.natAbs) 1 : Int) =
        v + ((2 ^ (30 * digitCount v.natAbs - 8 * n) : Nat) : Int) * (2 : Int) ^ (8 * n) := by
      have : ((effVal true (digitsOf v.natAbs) 1 + v.natAbs : Nat) : Int) =
          ((2 ^ (30 * digitCount v.natAbs) : Nat) : Int) := congrArg Nat.cast hE
      rw [hsplit] at this
      push_cast at this ⊢
      omega
    rw [hE_int, Int.add_mul_emod_self_right]
  · simp only [decide_eq_false hv, Bool.false_eq_true, ite_false]
    rw [effVal_unsigned, (digitsOf_spec v.natAbs).2.2,
      show v = (v.natAbs : Int) by omega, Int.natCast_emod]
    push_cast; rfl

theorem asByteArrayStores_proven : AsByteArrayStores := by
  intro v n signed withExc
  constructor
  · intro hok
    have hnot' : ¬ (v < 0 ∧ ¬ signed = true) := by
      rcases hok with h | h <;> simp_all <;> omega
    let twos := decide (v < 0)
    let E := effVal twos (digitsOf v.natAbs) (if twos then 1 else 0)
    let L := effBits twos (digitsOf v.natAbs) (if twos then 1 else 0)
    have hdig : ∀ d ∈ digitsOf v.natAbs, d < 2 ^ 30 := (digitsOf_spec v.natAbs).2.1
    have hloopW := asByteArrayLoopW_spec n twos (digitsOf v.natAbs)
      ⟨[], 0, 0, if twos then 1 else 0⟩ hdig (by cases twos <;> decide)
      (by simp) (by simp) (by simp)
    have hloop := asByteArrayLoop_spec n twos (digitsOf v.natAbs)
      ⟨[], 0, 0, if twos then 1 else 0⟩ hdig (by cases twos <;> decide)
      (by simp) (by simp) (by simp)
    simp only [List.length_nil, Nat.zero_add, Nat.pow_zero, Nat.one_mul, List.nil_append,
      Nat.sub_zero] at hloopW hloop
    change (asByteArrayLoopW n twos (digitsOf v.natAbs) ⟨[], 0, 0, if twos then 1 else 0⟩).mapError
        (·.out) = if L / 8 > n then .error (lowBytes E n)
        else .ok ⟨lowBytes E (L / 8), E / 256 ^ (L / 8), L % 8,
          effCarry twos (digitsOf v.natAbs) (if twos then 1 else 0)⟩ at hloopW
    change asByteArrayLoop n twos (digitsOf v.natAbs) ⟨[], 0, 0, if twos then 1 else 0⟩ =
        if L / 8 > n then none
        else some ⟨lowBytes E (L / 8), E / 256 ^ (L / 8), L % 8,
          effCarry twos (digitsOf v.natAbs) (if twos then 1 else 0)⟩ at hloop
    have hL_le : v < 0 → L ≤ 30 * digitCount v.natAbs := by
      intro hv
      have hV : 1 ≤ v.natAbs := by omega
      have ⟨_, hLb, hL30⟩ := twos_facts v.natAbs hV
      simpa only [L, twos, decide_eq_true hv, ite_true, hLb] using hL30
    have hout : BytesOutcome v n signed (asByteArray v n signed) := by
      by_cases hv : v < 0
      · have hsg : signed = true := hok.resolve_left (by omega)
        subst hsg
        rw [show v = -(v.natAbs : Int) by omega]
        exact asByteArray_neg v.natAbs n (by omega)
      · rw [show v = (v.natAbs : Int) by omega]
        exact asByteArray_nonneg v.natAbs n signed
    have hrel :
        ((asByteArrayW (.ofInt v) n signed withExc).ret = .ok () ∧
          asByteArray v n signed = .ok (asByteArrayW (.ofInt v) n signed withExc).stored) ∨
        ((asByteArrayW (.ofInt v) n signed withExc).ret =
            .error (if withExc then some (.overflowError "int too big to convert") else none) ∧
          (asByteArray v n signed).raises "OverflowError" ∧
          (asByteArrayW (.ofInt v) n signed withExc).stored = lowBytes E n ∧
          (v < 0 → 8 * n ≤ 30 * digitCount v.natAbs)) := by
      unfold asByteArrayW asByteArray
      dsimp only [Long.ofInt]
      have hnot_twos : ¬ (decide (v < 0) = true ∧ ¬ signed = true) := by simpa using hnot'
      simp only [hnot', hnot_twos, ite_false]
      dsimp only [twos] at hloopW hloop
      by_cases hov : L / 8 > n
      · simp only [hov, ite_true] at hloopW hloop
        rw [hloop]
        cases hm : asByteArrayLoopW n (decide (v < 0)) (digitsOf v.natAbs)
            ⟨[], 0, 0, if decide (v < 0) then 1 else 0⟩ with
        | ok _ => rw [hm] at hloopW; simp [Except.mapError] at hloopW
        | error st =>
          rw [hm] at hloopW; simp only [Except.mapError, Except.error.injEq] at hloopW
          right
          exact ⟨rfl, ⟨_, rfl, rfl⟩, hloopW, fun hv => by have := hL_le hv; omega⟩
      · simp only [hov, ite_false] at hloopW hloop
        rw [hloop]
        cases hm : asByteArrayLoopW n (decide (v < 0)) (digitsOf v.natAbs)
            ⟨[], 0, 0, if decide (v < 0) then 1 else 0⟩ with
        | error _ => rw [hm] at hloopW; simp [Except.mapError] at hloopW
        | ok st =>
          rw [hm] at hloopW
          simp only [Except.mapError, Except.ok.injEq] at hloopW
          rw [hloopW]
          simp only [lowBytes_length]
          by_cases hr : L % 8 > 0
          · simp only [hr, ite_true]
            by_cases hfull : L / 8 ≥ n
            · simp only [hfull, ite_true]
              have hqn : L / 8 = n := by omega
              right
              exact ⟨trivial, ⟨_, rfl, rfl⟩, by rw [hqn], fun hv => by have := hL_le hv; omega⟩
            · simp only [hfull, ite_false]
              left; exact ⟨trivial, trivial⟩
          · simp only [hr, ite_false]
            by_cases hs : L / 8 = n ∧ signed = true
            · simp only [hs, and_self, ite_true]
              by_cases hsb : decide (n > 0 ∧ (lowBytes E n).getLastD 0 ≥ 128) = decide (v < 0)
              · simp only [hsb, ite_true]; left; exact ⟨trivial, trivial⟩
              · simp only [hsb, ite_false]; right
                exact ⟨trivial, ⟨_, rfl, rfl⟩, trivial, fun hv => by have := hL_le hv; omega⟩
            · simp only [hs, ite_false]; left; exact ⟨trivial, trivial⟩
    rcases hrel with ⟨hret, heq⟩ | ⟨hret, hraise, hst, hK⟩
    · rw [heq] at hout
      rcases hout with ⟨⟨bs, hbs, hlen, _, hval⟩, hfit⟩ | ⟨⟨_, h, _⟩, _⟩
      · cases hbs
        refine ⟨hlen, hval, ⟨fun _ => hfit, fun _ => hret⟩, fun hn => absurd hfit hn⟩
      · cases h
    · rcases hout with ⟨⟨_, h, _⟩, _⟩ | ⟨_, hnfit⟩
      · rcases hraise with ⟨_, h', _⟩; rw [h] at h'; cases h'
      · refine ⟨by rw [hst, lowBytes_length],
          by rw [hst, bytesVal_lowBytes, pow256]; exact effVal_mod_eq v n hK,
          ⟨(fun h => by rw [hret] at h; cases h), fun hf => absurd hf hnfit⟩,
          fun _ => hret⟩
  · intro hv hs
    simp [asByteArrayW, Long.ofInt, hv, hs]

end PyLean.LongObj
