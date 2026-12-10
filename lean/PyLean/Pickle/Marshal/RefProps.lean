import PyLean.Pickle.Marshal.LongProps
import PyLean.Pickle.Marshal.CrashProps
import PyLean.Pickle.Marshal.ReadLong

/-!
# `marshal`: what the writer puts down for an int and for a shared object, and the reference table

* `w_PyLong` (Python/marshal.c:299-357): the first byte is `TYPE_LONG | flag`, and `flag` is the
  `FLAG_REF` bit that `w_ref` set.
* `w_ref` (:383-435): `TYPE_REF` with the table index for an object written before; the bit-31
  mark while a code object, slice or frozendict is being written; "too many objects"; "cannot
  marshal recursion".
* `w_init_refs` (:786-798): the table exists only from version 3.
* `r_ref` (:1186-1196) and the `TYPE_REF` case of `r_object` (:1728-1743): a flagged object is
  registered, a later `TYPE_REF` returns the same object.
* `w_reserve` (:138-170): how the output buffer grows, and when it reports `NOMEMORY`.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-! ## `w_PyLong`: the first byte -/

theorem wPyLongDigits_err (x : Int) (hx : x ≠ 0) (hl : size32Max < ((b15 x.natAbs).length : Int))
    (s : WSt) : (wPyLongDigits x).run s = .error .unmarshallable := by
  have hpos : 0 < x.natAbs := by omega
  obtain ⟨_, h2, h3, h4⟩ := digits30_split x.natAbs
  obtain ⟨s1, s2⟩ := low30_shorts x.natAbs hpos
  unfold wPyLongDigits rDigits32
  simp only [h2, h3, h4, Nat.add_sub_cancel]
  have hl' : (low30 x.natAbs).length * marshalRatio + shortCount (top30 x.natAbs) =
      (b15 x.natAbs).length := by
    simp only [marshalRatio]; omega
  rw [hl']
  rw [if_pos (by omega)]
  rfl

/-- **`w_PyLong` writes `TYPE_LONG | flag` first.** For every int `x`, every `flag` (`0` or
`FLAG_REF = 0x80`, the two values `w_complex_object` passes) and every writer state: byte
`108 + flag` (`'l'`, with the flag bit), then the count and the base-`2 ^ 15` digits. Zero is
the count `0` and no digits. A count past `SIZE32_MAX` shorts (`|x| ≥ 2 ^ (15 * (2 ^ 31))`
roughly; no such int fits in memory) is `WFERR_UNMARSHALLABLE`.
And through `dumpsCore`: for an int object outside the 32-bit range, the first byte of `marshal.dumps`
is `0xec` exactly when `w_ref` set the flag, that is, from version 3 on when the object is not
uniquely referenced, and `0x6c` otherwise. -/
def WPyLongBytes : Prop :=
  (∀ (x : Int) (flag : Nat), (flag = 0 ∨ flag = 128) → ∀ s : WSt,
    (x = 0 → (wPyLong x flag).run s =
      .ok ((), { s with out := s.out ++ [108 + flag, 0, 0, 0, 0] })) ∧
    (x ≠ 0 → ((b15 x.natAbs).length : Int) ≤ size32Max → (wPyLong x flag).run s =
      .ok ((), { s with out := s.out ++ ((108 + flag) :: longPayload x) })) ∧
    (x ≠ 0 → size32Max < ((b15 x.natAbs).length : Int) →
      (wPyLong x flag).run s = .error .unmarshallable)) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (x : Int) (version : Int) (allowCode : Bool),
    h.get a = .int x → 1 ≤ wcfg.stack → (x < -(2 ^ 31) ∨ 2 ^ 31 ≤ x) →
    ((b15 x.natAbs).length : Int) ≤ size32Max →
    dumpsCore wcfg h (.ref a) version allowCode =
      .ok ((if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 236 else 108) :: longPayload x))

theorem wRef_int_flag (cfg : WCfg) (h : Heap) (a : Nat) (x : Int) (hx : h.get a = .int x)
    (version : Int) :
    ∃ t : WSt, (wRef cfg h false version (.ref a)).run
      { table := if version ≥ 3 then some [] else none } =
      .ok (some (if 3 ≤ version ∧ cfg.unique (.ref a) = false then 128 else 0), t) ∧ t.out = [] := by
  unfold wRef
  have hi : isInternedStr h (.ref a) = false := by simp [isInternedStr, hx]
  have hm : marksIncomplete h (.ref a) = false := by simp [marksIncomplete, hx]
  by_cases hv : version ≥ 3
  · by_cases hu : cfg.unique (.ref a) = true
    · exact ⟨_, by simp [hv, hu, hi, show ¬ version < 3 by omega]; rfl, rfl⟩
    · have hu' : cfg.unique (.ref a) = false := by simpa using hu
      exact ⟨_, by simp [hv, hu', hi, hm, tableGet, show ¬ version < 3 by omega, bit31]; rfl, rfl⟩
  · exact ⟨_, by simp [hv]; rfl, rfl⟩

theorem wPyLong_zero (flag : Nat) : Writes (wPyLong 0 flag) ([(108 + flag) % 256] ++ longLE 0) := by
  unfold wPyLong
  refine (wByte_writes (108 + flag)).seq ?_
  rw [if_pos rfl]
  exact ((wLong_writes 0).seq Writes.pure).congr (by simp)

theorem wPyLong_err (x : Int) (flag : Nat) (hx : x ≠ 0)
    (hl : size32Max < ((b15 x.natAbs).length : Int)) (s : WSt) :
    (wPyLong x flag).run s = .error .unmarshallable := by
  have hfit : fitsLong x = false := by
    cases hf' : fitsLong x
    · rfl
    · exfalso
      simp only [fitsLong, Bool.and_eq_true, decide_eq_true_eq] at hf'
      have h5 : x.natAbs < 2 ^ (15 * 5) := by omega
      have := b15_length_le _ 5 h5
      simp [size32Max] at hl; omega
  unfold wPyLong
  rw [if_neg hx, hfit]
  simp only [Bool.false_eq_true, ite_false]
  rw [StateT.run_bind, wByte_writes (108 + flag) s]
  show (wPyLongDigits x).run _ = _
  exact wPyLongDigits_err x hx hl _

theorem wPyLongBytes_proven : WPyLongBytes := by
  refine ⟨?_, ?_⟩
  · intro x flag hf s
    refine ⟨?_, ?_, ?_⟩
    · intro hx; subst hx
      have h := wPyLong_zero flag s
      rw [h]
      simp [longLE]
      omega
    · intro hx hl
      have hf' : flag ≤ 128 := by omega
      rw [wPyLong_writes x flag hf' hx hl s]
    · intro hx hl
      exact wPyLong_err x flag hx hl s
  · intro wcfg h a x version allowCode hx hst hout hl
    obtain ⟨t, hr, ht⟩ := wRef_int_flag wcfg h a x hx version
    have hc : ¬ (0 + 1 > wcfg.stack) := by omega
    have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    unfold dumpsCore dumpsFuel
    rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega, wObject]
    simp only [StateT.run_bind, hc, hd, ite_false]
    rw [hr]
    have hw := wComplexObject_int wcfg h a x hx version allowCode (3 * wcfg.stack + 4) (0 + 1) (0 + 1)
      false (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0) (by split <;> omega) hl t
    simp only [bind, Except.bind]
    rw [hw]
    have hib : intBytes x (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0) =
        (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 236 else 108) :: longPayload x := by
      unfold intBytes
      have hfl : ¬ (fitsLong x = true ∧ ¬ (x / 2 ^ 31 ≠ 0 ∧ x / 2 ^ 31 ≠ -1)) := by
        rintro ⟨_, h2⟩
        apply h2
        constructor <;> omega
      rw [if_neg hfl]
      split <;> rfl
    simp [ht, hib]

/-! ## `w_ref` and `w_init_refs` -/

/-- `_PyObject_IsUniquelyReferenced(v) && !(PyUnicode_CheckExact(v) && PyUnicode_CHECK_INTERNED(v))`
(marshal.c:391-394): `w_ref` returns at once, writing nothing and leaving no table entry. -/
def refSkipped (cfg : WCfg) (h : Heap) (sh : Bool) (v : Val) : Prop :=
  cfg.unique v = true ∧ sh = false ∧ isInternedStr h v = false

theorem tableGet_append_fresh (t : List (Val × Nat)) (v : Val) (n : Nat) (h : tableGet t v = none) :
    tableGet (t ++ [(v, n)]) v = some n := by
  unfold tableGet at *
  have : t.find? (·.1 == v) = none := by
    cases e : t.find? (·.1 == v)
    · rfl
    · simp [e] at h
  simp [List.find?_append, this]

/-- **What `w_ref` writes.** `wRef cfg h sh version v` from a writer state `s`:
* with no table (`version < 3`, see `w_init_refs`) it writes nothing and gives flag `0`;
* with a table, a uniquely referenced object that is not an interned str is not entered and gets
  flag `0` (the early return);
* otherwise, an object already in the table with its bit-31 mark set (a code object, slice or
  frozendict still being written) is the ValueError "cannot marshal recursion", which
  `_PyMarshal_WriteObjectToString` reports as "unmarshallable object" (`WErr.unmarshallable`);
* an object in the table without the mark writes `TYPE_REF` (`'r'`, 114) and its index as a
  32-bit little-endian int, and `w_object` stops there (`none`);
* an object not in the table, with `0x7fffffff` entries already, is the ValueError "too many
  objects" (`WErr.unmarshallable`);
* otherwise it is entered at index `table.length`, with bit 31 added for code, slice and
  frozendict, and the writer goes on with `FLAG_REF` (`0x80`) set. -/
def WRefBehaviour : Prop :=
  ∀ (cfg : WCfg) (h : Heap) (sh : Bool) (version : Int) (v : Val) (s : WSt),
    ((s.table = none ∨ version < 3) → (wRef cfg h sh version v).run s = .ok (some 0, s)) ∧
    (∀ t, s.table = some t → 3 ≤ version →
      (refSkipped cfg h sh v → (wRef cfg h sh version v).run s = .ok (some 0, s)) ∧
      (¬ refSkipped cfg h sh v →
        (∀ w, tableGet t v = some w →
          (bit31 ≤ w → (wRef cfg h sh version v).run s = .error .unmarshallable) ∧
          (w < bit31 → (wRef cfg h sh version v).run s =
            .ok (none, { s with out := s.out ++ (114 :: longLE w) }))) ∧
        (tableGet t v = none →
          (0x7fffffff ≤ t.length → (wRef cfg h sh version v).run s = .error .unmarshallable) ∧
          (t.length < 0x7fffffff → (wRef cfg h sh version v).run s =
            .ok (some 0x80, { s with table := some (t ++
              [(v, if marksIncomplete h v = true then t.length + bit31 else t.length)]) })))))

theorem wRef_behaviour_proven : WRefBehaviour := by
  intro cfg h sh version v s
  refine ⟨?_, ?_⟩
  · intro hc
    unfold wRef
    rcases hc with ht | hv
    · simp [ht]; rfl
    · cases hs : s.table <;> simp [hs, hv] <;> rfl
  · intro t ht hv
    have hv' : ¬ version < 3 := by omega
    refine ⟨?_, ?_⟩
    · intro hk
      obtain ⟨h1, h2, h3⟩ := hk
      unfold wRef
      simp [ht, hv', h1, h2, h3]; rfl
    · intro hk
      have hk' : ¬ (cfg.unique v = true ∧ sh = false ∧ isInternedStr h v = false) := hk
      have hk2 : (cfg.unique v && !sh && !isInternedStr h v) = false := by
        cases h1 : cfg.unique v <;> cases h2 : sh <;> cases h3 : isInternedStr h v <;> simp_all
      refine ⟨?_, ?_⟩
      · intro w hw
        refine ⟨?_, ?_⟩
        · intro hb
          unfold wRef
          simp [ht, hv', hk2, hw, hb]
          rfl
        · intro hb
          have hb' : ¬ bit31 ≤ w := by omega
          unfold wRef
          simp [ht, hv', hk2, hw, hb']
          rw [wByte_writes 114 s]
          simp only [bind, Except.bind]
          rw [wLong_writes w]
          simp [Functor.map, Except.map]
          exact ht
      · intro hw
        refine ⟨?_, ?_⟩
        · intro hl
          unfold wRef
          simp [ht, hv', hk2, hw, hl]
          rfl
        · intro hl
          have hl' : ¬ 2147483647 ≤ t.length := by omega
          unfold wRef
          simp [ht, hv', hk2, hw, hl']
          rfl

theorem wbind_run {α β : Type} (m : WM α) (f : α → WM β) (s : WSt) :
    (StateT.bind m f).run s = (m.run s >>= fun p => (f p.1).run p.2) := rfl

/-- **An object written twice is entered once, then written as a reference to its first index.**
From a writer state with table `t` (version 3 or later), an object `v` that is not uniquely
referenced and not in `t`, with room in the table: the first `w_ref` enters it at index
`t.length` and asks for `FLAG_REF`; the second writes `TYPE_REF` and that index, and `w_object`
stops (`none`). For a code object, slice or frozendict (bit-31 mark) the second call comes
before `w_complete` and is the "cannot marshal recursion" error. -/
def WRefTwice : Prop :=
  ∀ (cfg : WCfg) (h : Heap) (sh : Bool) (version : Int) (v : Val) (t : List (Val × Nat)) (s : WSt),
    s.table = some t → 3 ≤ version → ¬ refSkipped cfg h sh v → tableGet t v = none →
    t.length < 0x7fffffff →
    (marksIncomplete h v = false →
      (do let f1 ← wRef cfg h sh version v
          let f2 ← wRef cfg h sh version v
          pure (f1, f2) : WM _).run s =
        .ok ((some 0x80, none),
          { s with out := s.out ++ 114 :: longLE t.length, table := some (t ++ [(v, t.length)]) })) ∧
    (marksIncomplete h v = true →
      (do let f1 ← wRef cfg h sh version v
          let f2 ← wRef cfg h sh version v
          pure (f1, f2) : WM _).run s = .error .unmarshallable)

theorem wRefTwice_proven : WRefTwice := by
  intro cfg h sh version v t s ht hv hk hg hl
  have B := wRef_behaviour_proven cfg h sh version v s
  have hlt : (t.length : Nat) < bit31 := by simp [bit31]; omega
  have first := (B.2 t ht hv).2 hk |>.2 hg |>.2 hl
  refine ⟨?_, ?_⟩
  · intro hm
    simp only [hm, Bool.false_eq_true, ite_false] at first
    rw [StateT.run_bind, first]
    simp only [bind, Except.bind]
    have B2 := wRef_behaviour_proven cfg h sh version v
      { s with table := some (t ++ [(v, t.length)]) }
    have hg2 := tableGet_append_fresh t v t.length hg
    have second := ((B2.2 (t ++ [(v, t.length)]) rfl hv).2 hk |>.1 t.length hg2).2 hlt
    rw [wbind_run, second]
    rfl
  · intro hm
    simp only [hm, ite_true] at first
    rw [StateT.run_bind, first]
    simp only [bind, Except.bind]
    have B2 := wRef_behaviour_proven cfg h sh version v
      { s with table := some (t ++ [(v, t.length + bit31)]) }
    have hg2 := tableGet_append_fresh t v (t.length + bit31) hg
    have second := ((B2.2 (t ++ [(v, t.length + bit31)]) rfl hv).2 hk |>.1 (t.length + bit31) hg2).1
      (by omega)
    rw [wbind_run, second]
    rfl

/-- **`w_init_refs` creates the reference table only from version 3 on, and `dumpsCore` starts from it.**
`initW version` (the model of `w_init_refs`, marshal.c:786-798) is an empty output and a table
that exists exactly when `version >= 3`. `marshal.dumps` runs the walk from that state. Observable
effects: below version 3, `w_ref` never writes a `TYPE_REF` or sets `FLAG_REF`, for any object
and any `unique` oracle; from version 3, an object that is not uniquely referenced gets `FLAG_REF`
and the entry `(v, 0)` (with bit 31 for code, slice and frozendict), as the first entry.
The allocation failure of `_Py_hashtable_new_full` (`PyErr_NoMemory`) is an allocator outcome the
model does not have. -/
def WInitRefs : Prop :=
  (∀ version : Int, (initW version).out = [] ∧
      (initW version).table = (if version ≥ 3 then some [] else none)) ∧
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool),
      dumpsCore cfg h v version ac =
        match (wObject cfg h version ac (dumpsFuel cfg) 0 0 false (some v)).run (initW version) with
        | .ok (_, s) => .ok s.out
        | .error e => .error e.toPy) ∧
  (∀ (cfg : WCfg) (h : Heap) (sh : Bool) (version : Int) (v : Val), version < 3 →
      (wRef cfg h sh version v).run (initW version) = .ok (some 0, initW version)) ∧
  (∀ (cfg : WCfg) (h : Heap) (sh : Bool) (version : Int) (v : Val), 3 ≤ version →
      ¬ refSkipped cfg h sh v →
      (wRef cfg h sh version v).run (initW version) =
        .ok (some 0x80, { initW version with
          table := some [(v, if marksIncomplete h v = true then bit31 else 0)] })) ∧
  (∀ (cfg : WCfg) (h : Heap) (sh : Bool) (version : Int) (v : Val), 3 ≤ version →
      refSkipped cfg h sh v → (wRef cfg h sh version v).run (initW version) = .ok (some 0, initW version))

theorem wInitRefs_proven : WInitRefs := by
  refine ⟨fun version => ⟨rfl, rfl⟩, fun _ _ _ _ _ => rfl, ?_, ?_, ?_⟩
  · intro cfg h sh version v hv
    have := (wRef_behaviour_proven cfg h sh version v (initW version)).1 (Or.inr hv)
    exact this
  · intro cfg h sh version v hv hk
    have hs : (initW version).table = some [] := by simp [initW]; omega
    have := (((wRef_behaviour_proven cfg h sh version v (initW version)).2 [] hs hv).2 hk).2 rfl
    have := (this.2 (by simp [bit31]))
    simp [Nat.zero_add] at this
    exact this
  · intro cfg h sh version v hv hk
    have hs : (initW version).table = some [] := by simp [initW]; omega
    exact ((wRef_behaviour_proven cfg h sh version v (initW version)).2 [] hs hv).1 hk

/-! ## `r_ref` and `TYPE_REF` -/

theorem getbind_run {β : Type} (f : RSt → RM β) (st : RSt) :
    (StateT.bind get f).run st = (f st).run st := rfl

theorem rObject_ref (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt) (n : Int)
    (h1 : -(2 ^ 31) ≤ n) (h2 : n < 2 ^ 31) (rest : List Nat)
    (hs : s.data.drop s.pos = 114 :: (longLE n ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s =
      if n < 0 ∨ (s.refs.length : Int) ≤ n then
        .error (.valueError "bad marshal data (invalid reference)")
      else
        match s.refs.getD n.toNat none with
        | none => .error (.valueError "bad marshal data (invalid reference)")
        | some v => .ok (some v, { s with pos := s.pos + 5 }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s 114 _ hs (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceAdd, Nat.reduceMod]
  have hs' := drop_succ_of s _ _ hs
  rw [statebind_run, rLong_reads n h1 h2 { s with pos := s.pos + 1 } rest hs']
  simp only [bind, Except.bind]
  rw [getbind_run]
  by_cases hc : n < 0 ∨ (s.refs.length : Int) ≤ n
  · simp only [ge_iff_le, hc, ite_true]
    rfl
  · simp only [ge_iff_le, hc, ite_false]
    cases hg : s.refs.getD n.toNat none <;> rfl

/-- **Reading an object twice: `r_ref` registers it, `TYPE_REF` returns it.**
Reader side of "an object written twice" (the model of `r_ref`, marshal.c:1186-1196, through the
`R_REF` macro, and the `TYPE_REF` case of `r_object`, :1728-1743):
* a flagged int is registered at index `refs.length` (the number of objects registered so far),
  and a `TYPE_REF` to that index afterwards returns the very same object (the same heap address)
  without allocating, leaving the table as it was;
* `TYPE_REF n` for `n` negative, `n` at or past the table's length, or the placeholder of an
  object not yet read (`Py_None`, a flagged container before its items are read) is
  `ValueError "bad marshal data (invalid reference)"`; for a registered `n` it returns that
  object and consumes the five bytes. -/
def RRefBehaviour : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (x : Int) (rest : List Nat),
      ((b15 x.natAbs).length : Int) ≤ size32Max → s.refs.length < 2 ^ 31 →
      s.data.drop s.pos = intBytes x 128 ++ (114 :: (longLE s.refs.length ++ rest)) →
      (do let a ← rObject cfg (fuel + 1) depth
          let b ← rObject cfg (fuel + 1) depth
          pure (a, b) : RM _).run s =
        .ok ((some (.ref s.heap.length), some (.ref s.heap.length)),
          { s with pos := s.pos + (intBytes x 128).length + 5,
                   heap := s.heap ++ [.int x],
                   refs := s.refs ++ [some (.ref s.heap.length)] })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (n : Int) (rest : List Nat),
      -(2 ^ 31) ≤ n → n < 2 ^ 31 → s.data.drop s.pos = 114 :: (longLE n ++ rest) →
      ((n < 0 ∨ (s.refs.length : Int) ≤ n) →
        (rObject cfg (fuel + 1) depth).run s =
          .error (.valueError "bad marshal data (invalid reference)")) ∧
      (0 ≤ n → n < s.refs.length → s.refs.getD n.toNat none = none →
        (rObject cfg (fuel + 1) depth).run s =
          .error (.valueError "bad marshal data (invalid reference)")) ∧
      (∀ v, 0 ≤ n → n < s.refs.length → s.refs.getD n.toNat none = some v →
        (rObject cfg (fuel + 1) depth).run s = .ok (some v, { s with pos := s.pos + 5 })))

theorem rRefBehaviour_proven : RRefBehaviour := by
  refine ⟨?_, ?_⟩
  · intro cfg fuel depth hd s x rest hl hr hs
    have hs1 : s.data.drop s.pos = intBytes x (if true then 128 else 0) ++
        (114 :: (longLE s.refs.length ++ rest)) := by simpa using hs
    have h1 := rObject_int cfg fuel depth hd x true hl s _ hs1
    simp only [if_true] at h1 hs1
    show (StateT.bind (rObject cfg (fuel + 1) depth) fun a =>
      StateT.bind (rObject cfg (fuel + 1) depth) fun b => pure (a, b)).run s = _
    rw [statebind_run, h1]
    simp only [bind, Except.bind]
    rw [statebind_run]
    have hs2 : s.data.drop (s.pos + (intBytes x 128).length) = 114 :: (longLE s.refs.length ++ rest) :=
      drop_after hs1
    have R := rObject_ref cfg fuel depth hd
      { s with pos := s.pos + (intBytes x 128).length, heap := s.heap ++ [Obj.int x],
               refs := s.refs ++ [some (Val.ref s.heap.length)] }
      s.refs.length (by omega) (by omega) rest hs2
    rw [R]
    simp [List.getD_eq_getElem?_getD]
    rw [if_neg (by omega)]
    rfl
  · intro cfg fuel depth hd s n rest h1 h2 hs
    have R := rObject_ref cfg fuel depth hd s n h1 h2 rest hs
    refine ⟨?_, ?_, ?_⟩
    · intro hc; rw [R]; simp [hc]
    · intro hn0 hn1 hg
      rw [R]
      have hc : ¬ (n < 0 ∨ (s.refs.length : Int) ≤ n) := by omega
      rw [if_neg hc, hg]
    · intro v hn0 hn1 hg
      rw [R]
      have hc : ¬ (n < 0 ∨ (s.refs.length : Int) ≤ n) := by omega
      rw [if_neg hc, hg]

/-! ## `w_reserve` -/

/-- What `w_reserve` does on a bytes writer (`p->fp == NULL`). -/
inductive ReserveOut where
  /-- `p->ptr == NULL`: an error already occurred, return 0 without a new one (:143-144). -/
  | alreadyFailed
  /-- The bytes object was resized to this many bytes, and the writer goes on (return 1). -/
  | grown (newSize : Nat)
  /-- `p->error = WFERR_NOMEMORY`, return 0 (:158-161). -/
  | noMemory
  deriving DecidableEq, Repr

/-- `PY_SSIZE_T_MAX` on a 64-bit build. -/
def pySsizeMax : Nat := 2 ^ 63 - 1

/-- `w_reserve(p, needed)` for a bytes writer (marshal.c:138-170): `size` is
`PyBytes_GET_SIZE(p->str)`. The file branch (`w_flush`) is reachable only from the excluded
`FILE *` writers, and a failing `_PyBytes_Resize` (:163-166) is an allocator failure the model
does not have. -/
def wReserve (ptrNull : Bool) (size needed : Nat) : ReserveOut :=
  if ptrNull then .alreadyFailed
  else
    let delta := if size > 16 * 1024 * 1024 then size / 8 else size + 1024
    let delta := max delta needed
    if delta > pySsizeMax - size then .noMemory else .grown (size + delta)

/-- **`w_reserve` grows the buffer enough, or reports `NOMEMORY` exactly when the size would
overflow `Py_ssize_t`.**
* With `p->ptr == NULL` it returns 0 and sets no new error.
* Otherwise the new size is `size + max(delta, needed)`, where `delta` is `size + 1024` up to
  16 MiB and 12.5% of `size` above it; it is `NOMEMORY` exactly when that sum exceeds
  `PY_SSIZE_T_MAX`.
* Whenever it grows, the new size holds the `needed` bytes, doubles the buffer (plus 1024) up to
  16 MiB, and adds at least an eighth above that.
* `WFERR_NOMEMORY` surfaces from `marshal.dumps` as `MemoryError` (`WErr.toPy`).
`NOMEMORY` needs a buffer of about `2 ^ 62` bytes, so it is a model-only outcome; the difftest
cannot reach it. -/
def WReserve : Prop :=
  (∀ size needed, wReserve true size needed = .alreadyFailed) ∧
  (∀ size needed, size ≤ pySsizeMax →
    (size + max (if size > 16 * 1024 * 1024 then size / 8 else size + 1024) needed ≤ pySsizeMax →
      wReserve false size needed =
        .grown (size + max (if size > 16 * 1024 * 1024 then size / 8 else size + 1024) needed)) ∧
    (pySsizeMax < size + max (if size > 16 * 1024 * 1024 then size / 8 else size + 1024) needed →
      wReserve false size needed = .noMemory)) ∧
  (∀ size needed n, wReserve false size needed = .grown n →
    size + needed ≤ n ∧ (size ≤ 16 * 1024 * 1024 → 2 * size + 1024 ≤ n) ∧
    (16 * 1024 * 1024 < size → size + size / 8 ≤ n)) ∧
  WErr.noMemory.toPy = .named "MemoryError" ""

theorem wReserve_proven : WReserve := by
  refine ⟨fun _ _ => rfl, ?_, ?_, rfl⟩
  · intro size needed hs
    unfold wReserve
    simp only [Bool.false_eq_true, ite_false]
    generalize (if size > 16 * 1024 * 1024 then size / 8 else size + 1024) = d
    refine ⟨fun h => ?_, fun h => ?_⟩
    · by_cases hc : max d needed > pySsizeMax - size
      · exfalso; simp only [pySsizeMax] at hc h hs; omega
      · rw [if_neg hc]
    · by_cases hc : max d needed > pySsizeMax - size
      · rw [if_pos hc]
      · exfalso; simp only [pySsizeMax] at hc h hs; omega
  · intro size needed n h
    unfold wReserve at h
    simp only [Bool.false_eq_true, ite_false] at h
    by_cases hb : size > 16 * 1024 * 1024
    · simp only [hb, ite_true] at h
      by_cases hc : max (size / 8) needed > pySsizeMax - size
      · simp [hc] at h
      · simp only [hc, ite_false] at h
        injection h with h
        subst h
        refine ⟨by omega, fun hs => by omega, fun hs => by omega⟩
    · simp only [hb, ite_false] at h
      by_cases hc : max (size + 1024) needed > pySsizeMax - size
      · simp [hc] at h
      · simp only [hc, ite_false] at h
        injection h with h
        subst h
        refine ⟨by omega, fun hs => by omega, fun hs => by omega⟩

end PyLean.Pickle.Marshal
