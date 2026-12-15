import PyLean.Pickle.Marshal.NestedLeaves

/-!
# Marshal round-trip for dicts with shared empty tuples at versions ≥ 3

In CPython, the empty tuple `()` is a process-wide singleton. At marshal versions ≥ 3, `w_ref`
therefore registers `()` on its first occurrence (`FLAG_REF`, writing `[169, 0]` at version ≥ 4
or `[168, 0, 0, 0, 0]` at version 3) and emits `TYPE_REF` (`[114, 0, 0, 0, 0]`) on every
subsequent occurrence.

This file proves the general round-trip theorem for trees and `KD`-keyed dicts (including empty
tuple keys, nested empty tuple items, and tuples with cross-type-equal earlier items) at any
version `3 ≤ version` under `WGoodE`: `.emptyTuple` is shared (`wcfg.unique .emptyTuple = false`),
while every other object is unique (`∀ x, x ≠ .emptyTuple → wcfg.unique x = true`).

We also prove concrete witnesses matching CPython 3.15.2 at versions 3 and 4 for
`{(): None, ((), 100001): True}`.
-/

namespace PyLean.Pickle.Marshal

/-- Writer configuration where `.emptyTuple` is a shared singleton (as in CPython) and every
other object is unique, with no audit hook raising. -/
def WGoodE (wcfg : WCfg) : Prop :=
  wcfg.unique .emptyTuple = false ∧
  (∀ x, x ≠ .emptyTuple → wcfg.unique x = true) ∧
  (∀ x v, wcfg.audit x v = .pass)

/-- Reader reference table corresponding to whether `.emptyTuple` has been seen yet. -/
def refsOf : Bool → List (Option Val)
  | false => []
  | true => [some .emptyTuple]

/-- Writer reference table corresponding to whether `.emptyTuple` has been seen yet. -/
def tableOf : Bool → List (Val × Nat)
  | false => []
  | true => [(.emptyTuple, 0)]

/-- Reader spec that threads the 1-bit `seen` state (`refsOf b0 → refsOf b1`). -/
def RSpec.okS (cfg : Cfg) (r : RSpec) (b0 b1 : Bool) : Prop :=
  ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + r.hgt ≤ maxDepth → r.need ≤ fuel →
    s.data.drop s.pos = r.ser ++ rest → s.refs = refsOf b0 →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (r.root s.heap.length),
      { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay s.heap.length, refs := refsOf b1 })

/-- Any unshared `RSpec.ok` immediately preserves `refsOf b` for either `b`. -/
theorem RSpec.ok_to_okS {cfg : Cfg} {r : RSpec} (h : r.ok cfg) (b : Bool) : r.okS cfg b b := by
  intro depth fuel s rest hd hf hs hrefs
  have hlt : s.refs.length < 0x7ffffffe := by rw [hrefs]; cases b <;> decide
  have e := h depth fuel s rest hd hf hs hlt
  simpa [hrefs] using e

/-- Writer spec that threads the 1-bit `seen` state (`tableOf b0 → tableOf b1`). -/
def WritesS (m : WM Unit) (b0 b1 : Bool) (out : List Nat) : Prop :=
  ∀ s : WSt, s.table = some (tableOf b0) →
    ∃ t, m.run s = .ok ((), t) ∧ t.out = s.out ++ out ∧ t.table = some (tableOf b1)

theorem WritesS.pure (b : Bool) : WritesS (pure ()) b b [] := by
  intro s hs
  exact ⟨s, rfl, by simp, hs⟩

theorem WritesS.seq {m1 m2 : WM Unit} {b0 b1 b2 : Bool} {o1 o2 : List Nat}
    (h1 : WritesS m1 b0 b1 o1) (h2 : WritesS m2 b1 b2 o2) :
    WritesS (m1 >>= fun _ => m2) b0 b2 (o1 ++ o2) := by
  intro s hs
  obtain ⟨t1, e1, ho1, ht1⟩ := h1 s hs
  obtain ⟨t2, e2, ho2, ht2⟩ := h2 t1 ht1
  refine ⟨t2, ?_, by rw [ho2, ho1, List.append_assoc], ht2⟩
  rw [StateT.run_bind, e1]
  exact e2

theorem WritesS.congr {m : WM Unit} {b0 b1 : Bool} {o1 o2 : List Nat}
    (h : WritesS m b0 b1 o1) (heq : o1 = o2) : WritesS m b0 b1 o2 :=
  heq ▸ h

/-- Any `Writes` (which does not touch `s.table`) lifts to `WritesS` for any `b`. -/
theorem Writes.toS {m : WM Unit} {o : List Nat} (h : Writes m o) (b : Bool) : WritesS m b b o := by
  intro s hs
  exact ⟨{ s with out := s.out ++ o }, h s, rfl, hs⟩

/-! ## Empty-tuple specs under CPython's real sharing (version ≥ 3) -/

/-- First occurrence of `()` at version ≥ 3: `FLAG_REF` is set, registering `()` at ref index 0. -/
def emptyTupleRefSpec (version : Int) : RSpec :=
  if 4 ≤ version then
    ⟨[169, 0], fun _ => [], fun _ => .emptyTuple, 1, 1⟩
  else
    ⟨168 :: longLE 0, fun _ => [], fun _ => .emptyTuple, 1, 1⟩

/-- Subsequent occurrences of `()` at version ≥ 3: `TYPE_REF` (`'r'`) pointing to ref index 0. -/
def emptyTupleBackrefSpec : RSpec :=
  ⟨114 :: longLE 0, fun _ => [], fun _ => .emptyTuple, 0, 1⟩

theorem emptyTupleRefSpec_okS (cfg : Cfg) (version : Int) :
    (emptyTupleRefSpec version).okS cfg false true := by
  intro depth fuel s rest hd hf hs hrefs
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  by_cases hv : 4 ≤ version
  · simp only [emptyTupleRefSpec, hv, ite_true] at hd hf hs ⊢
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have hdep : ¬ (depth + 1 > maxDepth) := by omega
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = 0 :: rest := by
      show s.data.drop (s.pos + 1) = _
      exact drop_succ_of s _ _ hs
    have e1 := rByte_run { s with pos := s.pos + 1 } 0 rest hs1 (by omega)
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
    show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) true n : RM (Option Val)).run _ = _
    erw [hb, e1]
    simp only [bind, Except.bind]
    show (readTuple cfg (f + 1) (depth + 1) true 0).run { s with pos := s.pos + 1 + 1 } = _
    simp [readTuple, rRefIf, rRef, modify, modifyGet, MonadStateOf.modifyGet,
      StateT.run_bind, StateT.run_pure, hrefs, refsOf, Nat.add_assoc]; rfl
  · simp only [emptyTupleRefSpec, hv, ite_false] at hd hf hs ⊢
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have hdep : ¬ (depth + 1 > maxDepth) := by omega
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE 0 ++ rest := by
      show s.data.drop (s.pos + 1) = _
      exact drop_succ_of s _ _ hs
    have hlen : 4 ≤ s.data.length - (s.pos + 1) := by
      have := congrArg List.length hs1
      simp [longLE] at this
      omega
    have e1 : rLong.run { s with pos := s.pos + 1 } = .ok (0, { s with pos := s.pos + 1 + 4 }) := by
      rw [rLong_run]
      simp [hs1, show ¬ (s.data.length - (s.pos + 1) < 4) by omega, longLE, leNat, signed]
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
    show (StateT.bind rLong fun n => StateT.bind (checkSize n "tuple") fun m =>
      readTuple cfg (f + 1) (depth + 1) true m : RM (Option Val)).run _ = _
    erw [hb, e1]
    simp only [bind, Except.bind, checkSize, show ¬ ((0 : Int) < 0) by decide,
      show ¬ ((0 : Int) > size32Max) by simp [size32Max], ite_false]
    show (readTuple cfg (f + 1) (depth + 1) true 0).run { s with pos := s.pos + 1 + 4 } = _
    simp [readTuple, rRefIf, rRef, modify, modifyGet, MonadStateOf.modifyGet,
      StateT.run_bind, StateT.run_pure, hrefs, refsOf, longLE, Nat.add_assoc]; rfl

theorem emptyTupleBackrefSpec_okS (cfg : Cfg) :
    emptyTupleBackrefSpec.okS cfg true true := by
  intro depth fuel s rest hd _ hs hrefs
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  simp only [emptyTupleBackrefSpec] at hd hs ⊢
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE 0 ++ rest := by
    show s.data.drop (s.pos + 1) = _
    exact drop_succ_of s _ _ hs
  have hlen : 4 ≤ s.data.length - (s.pos + 1) := by
    have := congrArg List.length hs1
    simp [longLE] at this
    omega
  have e1 : rLong.run { s with pos := s.pos + 1 } = .ok (0, { s with pos := s.pos + 1 + 4 }) := by
    rw [rLong_run]
    simp [hs1, show ¬ (s.data.length - (s.pos + 1) < 4) by omega, longLE, leNat, signed]
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  erw [hb, e1]
  simp only [bind, Except.bind, get, MonadStateOf.get, StateT.get, hrefs, refsOf, List.length_singleton,
    show ¬ ((0 : Int) < 0 ∨ (0 : Int) ≥ (1 : Nat)) by decide, ite_false, List.getD, List.getElem?_cons_zero,
    Option.getD_some, List.append_nil, longLE, Nat.add_assoc]
  rfl

/-! ## Writer lemmas for `WGoodE` at version ≥ 3 -/

theorem wObject_emptyTuple_first_writesS (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (hu : wcfg.unique .emptyTuple = false)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesS (wObject wcfg h version ac (fuel + 2) depth cstack false (some .emptyTuple))
      false true (emptyTupleRefSpec version).ser := by
  intro s htab
  have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  have hv3 : ¬ (version < 3) := by omega
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have href : (wRef wcfg h false version .emptyTuple).run s =
      .ok (some 0x80, { s with table := some (tableOf true) }) := by
    unfold wRef
    simp [htab, tableOf, hv3, hu, isInternedStr, tableGet, marksIncomplete]
    rfl
  rw [wObject]
  simp only [hc', hd', ite_false]
  erw [hbr, href]
  simp only [bind, Except.bind]
  rw [wComplexObject]
  by_cases hv4 : 4 ≤ version
  · simp only [emptyTupleRefSpec, hv4, ite_true, show (0 : Nat) < 256 by omega,
      decide_true, Bool.and_true, List.length_nil]
    have hw := (wByte_writes (41 + 0x80)).seq (wByte_writes 0)
    have e := hw { s with table := some (tableOf true) }
    refine ⟨_, e, by simp, rfl⟩
  · simp only [emptyTupleRefSpec, hv4, ite_false, decide_false, Bool.false_and,
      List.length_nil]
    have hw := (wByte_writes (40 + 0x80)).seq (wSize_writes 0 (by simp [size32Max]))
    have e := hw { s with table := some (tableOf true) }
    refine ⟨_, e, by simp, rfl⟩

theorem wObject_emptyTuple_backref_writesS (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (hu : wcfg.unique .emptyTuple = false)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesS (wObject wcfg h version ac (fuel + 1) depth cstack false (some .emptyTuple))
      true true emptyTupleBackrefSpec.ser := by
  intro s htab
  have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  have hv3 : ¬ (version < 3) := by omega
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have href : (wRef wcfg h false version .emptyTuple).run s =
      .ok (none, { s with out := s.out ++ (114 :: longLE 0) }) := by
    unfold wRef
    simp [htab, tableOf, hv3, hu, isInternedStr, tableGet, bit31]
    have e1 := wByte_writes 114 s
    have e2 := wLong_writes 0 { s with out := s.out ++ [114 % 256] }
    rw [e1]
    simp only [bind, Except.bind, e2, Functor.map, Except.map]
    simp [htab, tableOf]
  rw [wObject]
  simp only [hc', hd', ite_false]
  erw [hbr, href]
  simp only [bind, Except.bind, StateT.run_pure, emptyTupleBackrefSpec]
  exact ⟨{ s with out := s.out ++ (114 :: longLE 0) }, rfl, rfl, htab⟩

theorem wObject_node_writesS (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack a : Nat)
    (hu : cfg.unique (.ref a) = true) (hi : isInternedStr h (.ref a) = false)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (b0 b1 : Bool) (b : List Nat)
    (hw : WritesS (wComplexObject cfg h version ac fuel (depth + 1) (cstack + 1) false (.ref a) 0) b0 b1 b) :
    WritesS (wObject cfg h version ac (fuel + 1) depth cstack false (some (.ref a))) b0 b1 b := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s htab
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hbr, wRef_zero cfg h version (.ref a) hu hi s]
  simp only [bind, Except.bind]
  exact hw s htab

/-! ## State-threaded sequences, tuples, and `KD` keys -/

/-- A list of specs whose `okS` states chain from `b0` to `b1`. -/
inductive OkSL (cfg : Cfg) : List RSpec → Bool → Bool → Prop
  | nil (b : Bool) : OkSL cfg [] b b
  | cons (r : RSpec) (rs : List RSpec) (b0 b1 b2 : Bool) :
      r.okS cfg b0 b1 → OkSL cfg rs b1 b2 → OkSL cfg (r :: rs) b0 b2

theorem fillSlots_specsS (cfg : Cfg) (depth a : Nat) (what : String) (mk : List (Option Val) → Obj)
    (hset : ∀ (s : RSt) (i : Nat) (x : Val) (items : List (Option Val)), Heap.get s.heap a = mk items →
       (setSlot a i x).run s = .ok ((), { s with heap := s.heap.set a (mk (items.set i (some x))) }))
    (hne : ∀ items, mk items ≠ default) :
    ∀ (rs : List RSpec) (b0 b1 : Bool), OkSL cfg rs b0 b1 →
    (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) →
    ∀ (fuel i : Nat) (items : List (Option Val)) (s : RSt) (rest : List Nat),
    needSeq rs ≤ fuel → s.data.drop s.pos = sersAll rs ++ rest → Heap.get s.heap a = mk items →
    s.refs = refsOf b0 →
    (fillSlots cfg fuel depth a what i rs.length).run s =
      .ok ((), { s with
        pos := s.pos + (sersAll rs).length
        heap := (s.heap ++ layAll rs s.heap.length).set a (mk (fillT items i (rootsAll rs s.heap.length)))
        refs := refsOf b1 })
  | [], _, _, .nil b, _, fuel, i, items, s, rest, hf, _, hg, hrefs => by
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    have := heap_set_self s.heap a _ (heap_lt_of_ne s.heap a _ (hne items) hg) hg
    simp [fillSlots, fillT, layAll, rootsAll, sersAll, this]
    rw [← hrefs]; rfl
  | r :: rs, b0, b2, .cons _ _ _ b1 _ hr htl, hhg, fuel, i, items, s, rest, hf, hs, hg, hrefs => by
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    have hs0 : s.data.drop s.pos = r.ser ++ (sersAll rs ++ rest) := by
      simpa [sersAll, List.append_assoc] using hs
    have e1 := hr depth g s (sersAll rs ++ rest) (hhg r (by simp)) (by omega) hs0 hrefs
    let s1 : RSt := { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay s.heap.length, refs := refsOf b1 }
    have hlt : a < s.heap.length := heap_lt_of_ne s.heap a _ (hne items) hg
    have hg1 : Heap.get s1.heap a = mk items := by
      show Heap.get (s.heap ++ r.lay s.heap.length) a = mk items
      rw [heap_get_append_left _ _ _ hlt]; exact hg
    have e2 := hset s1 i (r.root s.heap.length) items hg1
    let s2 : RSt := { s1 with heap := s1.heap.set a (mk (items.set i (some (r.root s.heap.length)))) }
    have hs2 : s2.data.drop s2.pos = sersAll rs ++ rest := by
      show s.data.drop (s.pos + r.ser.length) = sersAll rs ++ rest
      rw [← List.drop_drop, hs0]; simp
    have hg2 : Heap.get s2.heap a = mk (items.set i (some (r.root s.heap.length))) := by
      show Heap.get (s1.heap.set a _) a = _
      have hlt1 : a < s1.heap.length := by simp [s1]; omega
      simp [Heap.get, hlt1]
    have ih := fillSlots_specsS cfg depth a what mk hset hne rs b1 b2 htl (fun q hq => hhg q (by simp [hq]))
      (g + 1) (i + 1) (items.set i (some (r.root s.heap.length))) s2 rest (by omega) hs2 hg2 rfl
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    unfold fillSlots
    simp only [List.length_cons]
    erw [hbr, e1]
    simp only [bind, Except.bind]
    erw [hbr, e2]
    simp only [bind, Except.bind]
    rw [ih]
    have hlt1 : a < (s.heap ++ r.lay s.heap.length).length := by simp; omega
    have hset2 : ((s.heap ++ r.lay s.heap.length).set a (mk (items.set i (some (r.root s.heap.length)))) ++
        layAll rs (s.heap.length + (r.lay s.heap.length).length)).set a
          (mk (fillT (items.set i (some (r.root s.heap.length))) (i + 1) (rootsAll rs (s.heap.length + (r.lay s.heap.length).length)))) =
        ((s.heap ++ r.lay s.heap.length) ++ layAll rs (s.heap.length + (r.lay s.heap.length).length)).set a
          (mk (fillT (items.set i (some (r.root s.heap.length))) (i + 1) (rootsAll rs (s.heap.length + (r.lay s.heap.length).length)))) := by
      rw [← List.set_append_left _ _ hlt1, List.set_set]
    simp only [s2, s1, sersAll, layAll, rootsAll, fillT, List.length_set, List.length_append]
    rw [hset2, List.append_assoc, Nat.add_assoc]
    simp [List.length_append]

theorem readTuple_specsS (cfg : Cfg) (depth : Nat) (rs : List RSpec) (b0 b1 : Bool)
    (hok : OkSL cfg rs b0 b1) (h1 : rs ≠ []) (h3 : rs.length ≤ cfg.maxSlots)
    (hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth)
    (fuel : Nat) (s : RSt) (rest : List Nat) (hf : needSeq rs ≤ fuel)
    (hs : s.data.drop s.pos = sersAll rs ++ rest) (hrefs : s.refs = refsOf b0) :
    (readTuple cfg (fuel + 1) (depth + 1) false rs.length).run s =
      .ok (some (.ref s.heap.length),
        { s with
          pos := s.pos + (sersAll rs).length
          heap := s.heap ++ ([.tuple ((rootsAll rs (s.heap.length + 1)).map some)] ++ layAll rs (s.heap.length + 1))
          refs := refsOf b1 }) := by
  have hne : ¬ (rs.length = 0) := by intro hz; exact h1 (List.length_eq_zero_iff.mp hz)
  have hm : ¬ (rs.length > cfg.maxSlots) := by omega
  rw [readTuple]
  simp only [hne, hm, ite_false]
  simp only [StateT.run_bind]
  have ha : (alloc (Obj.tuple (List.replicate rs.length none))).run s =
      .ok (.ref s.heap.length, { s with heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] }) := rfl
  erw [ha]
  simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  erw [hri]
  simp only [Except.bind]
  have hfill := fillSlots_specsS cfg (depth + 1) s.heap.length "tuple" Obj.tuple
    (fun st i x items hg => setSlot_tuple s.heap.length i x st items hg) (by intro items hh; cases hh) rs b0 b1 hok hhg fuel 0
    (List.replicate rs.length none) { s with refs := s.refs, heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] } rest
    hf hs (heap_get_append _ _) hrefs
  change (fillSlots cfg fuel (depth + 1) s.heap.length "tuple" 0 rs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]
  simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (s.heap.length + 1)
  have hfr := fillT_replicate (rootsAll rs (s.heap.length + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.tuple (List.replicate rs.length none)] ++ layAll rs (s.heap.length + 1)).set s.heap.length
      (Obj.tuple ((rootsAll rs (s.heap.length + 1)).map some)) =
      s.heap ++ ([Obj.tuple ((rootsAll rs (s.heap.length + 1)).map some)] ++ layAll rs (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add] at hfill ⊢
  rw [hfr, hset2]
  rfl

theorem tupleSSpec_okS (cfg : Cfg) (rs : List RSpec) (b0 b1 : Bool) (hok : OkSL cfg rs b0 b1)
    (h1 : rs ≠ []) (h2 : rs.length < 256) (h3 : rs.length ≤ cfg.maxSlots) :
    (tupleSSpec rs).okS cfg b0 b1 := by
  intro depth fuel s rest hd hf hs hrefs
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleSSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleSSpec] at hd; omega
  have hs' : s.data.drop s.pos = 41 :: rs.length :: (sersAll rs ++ rest) := by simpa [tupleSSpec] using hs
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleSSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = rs.length :: (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  have e1 := rByte_run { s with pos := s.pos + 1 } rs.length (sersAll rs ++ rest) hs1 (by omega)
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) false n : RM (Option Val)).run _ = _
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hb, e1]
  simp only [bind, Except.bind]
  have hsr : ({ s with pos := s.pos + 1 + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 + 1 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 1) = _
    rw [drop_succ_of { s with pos := s.pos + 1 } _ _ hs1]
  have hrt := readTuple_specsS cfg depth rs b0 b1 hok h1 h3 hhg f { s with pos := s.pos + 1 + 1 } rest
    (by simp only [tupleSSpec] at hf; omega) hsr hrefs
  rw [hrt]
  simp only [tupleSSpec, List.length_cons]
  show Except.ok _ = Except.ok _
  congr 3; omega

theorem tupleLSpec_okS (cfg : Cfg) (rs : List RSpec) (b0 b1 : Bool) (hok : OkSL cfg rs b0 b1)
    (h1 : rs ≠ []) (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
    (tupleLSpec rs).okS cfg b0 b1 := by
  intro depth fuel s rest hd hf hs hrefs
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleLSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleLSpec] at hd; omega
  have hs' : s.data.drop s.pos = 40 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [tupleLSpec] using hs
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleLSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "tuple" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1' : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1', ite_false]; simp
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]
  simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]
  erw [hbp]
  have hsr : ({ s with pos := s.pos + 1 + 4 } : RSt).data.drop ({ s with pos := s.pos + 1 + 4 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _
    rw [← List.drop_drop, hs1]; simp [longLE]
  have hrt := readTuple_specsS cfg depth rs b0 b1 hok h1 h3 hhg f { s with pos := s.pos + 1 + 4 } rest
    (by simp only [tupleLSpec] at hf; omega) hsr hrefs
  erw [hrt]
  simp only [tupleLSpec, longLE, List.length_cons, List.length_append, List.length_nil]
  show Except.ok _ = Except.ok _
  congr 3; omega

/-! ## `KD` keys with shared `.emptyTuple` -/

mutual
  /-- State-threaded reader spec for a tuple item at version ≥ 3. -/
  def tiSpecS (version : Int) (b : Bool) : TI → RSpec × Bool
    | .a v => (atomSpec v, b)
    | .o ob => (objSpec version ob, b)
    | .t ns =>
      if ns.isEmpty then
        (if b then emptyTupleBackrefSpec else emptyTupleRefSpec version, true)
      else
        let p := tiSpecsS version b ns
        (if 4 ≤ version ∧ ns.length < 256 then tupleSSpec p.1 else tupleLSpec p.1, p.2)

  def tiSpecsS (version : Int) (b : Bool) : List TI → List RSpec × Bool
    | [] => ([], b)
    | i :: r =>
      let p1 := tiSpecS version b i
      let p2 := tiSpecsS version p1.2 r
      (p1.1 :: p2.1, p2.2)
end

/-- State-threaded reader spec for a dict key `KD` at version ≥ 3. -/
def keySpecS (version : Int) (b : Bool) : KD → RSpec × Bool
  | .a v => (atomSpec v, b)
  | .s s => (strSpec version s, b)
  | .i n => (intSpec n, b)
  | .b bs => (bytesSpec bs, b)
  | .f x => (floatSpec x, b)
  | .t [] => (if b then emptyTupleBackrefSpec else emptyTupleRefSpec version, true)
  | .t (i :: r) =>
    let p := tiSpecsS version b (i :: r)
    (if 4 ≤ version ∧ (i :: r).length < 256 then tupleSSpec p.1 else tupleLSpec p.1, p.2)

/-! `lay` and `root` of `tiSpecS`/`keySpecS` are identical to `tiSpec`/`keySpec`, so all
`KeyRep`/`KM`/`dictSetItem_M` lemmas from `NestedDictM.lean` apply directly! -/

mutual
  theorem tiSpecS_lay (version : Int) (b : Bool) : ∀ (i : TI) (p : Nat),
      (tiSpecS version b i).1.lay p = (tiSpec version i).lay p
    | .a _, _ => by simp [tiSpecS, tiSpec]
    | .o _, _ => by simp [tiSpecS, tiSpec]
    | .t [], _ => by
      cases b <;> by_cases hv : 4 ≤ version <;>
        simp [tiSpecS, tiSpec, emptyTupleBackrefSpec, emptyTupleRefSpec, emptyTupleSpec, hv]
    | .t (i :: r), p => by
      have hlay : ∀ q, layAll (tiSpecsS version b (i :: r)).1 q = layAll ((i :: r).map (tiSpec version)) q :=
        tiSpecsS_lay version b (i :: r)
      have hroot : ∀ q, rootsAll (tiSpecsS version b (i :: r)).1 q = rootsAll ((i :: r).map (tiSpec version)) q :=
        tiSpecsS_roots version b (i :: r)
      by_cases hc : 4 ≤ version ∧ r.length + 1 < 256
      · simp [tiSpecS, tiSpec, hc, tupleSSpec, hlay, hroot]
      · simp [tiSpecS, tiSpec, hc, tupleLSpec, hlay, hroot]

  theorem tiSpecS_root (version : Int) (b : Bool) : ∀ (i : TI) (p : Nat),
      (tiSpecS version b i).1.root p = (tiSpec version i).root p
    | .a _, _ => by simp [tiSpecS, tiSpec]
    | .o _, _ => by simp [tiSpecS, tiSpec]
    | .t [], _ => by
      cases b <;> by_cases hv : 4 ≤ version <;>
        simp [tiSpecS, tiSpec, emptyTupleBackrefSpec, emptyTupleRefSpec, emptyTupleSpec, hv]
    | .t (i :: r), p => by
      by_cases hc : 4 ≤ version ∧ r.length + 1 < 256 <;>
        simp [tiSpecS, tiSpec, hc, tupleSSpec, tupleLSpec]

  theorem tiSpecsS_length (version : Int) (b : Bool) : ∀ (ns : List TI),
      (tiSpecsS version b ns).1.length = ns.length
    | [] => rfl
    | i :: r => by simp [tiSpecsS, tiSpecsS_length version (tiSpecS version b i).2 r]

  theorem tiSpecsS_lay (version : Int) (b : Bool) : ∀ (ns : List TI) (p : Nat),
      layAll (tiSpecsS version b ns).1 p = layAll (ns.map (tiSpec version)) p
    | [], _ => rfl
    | i :: r, p => by
      simp only [tiSpecsS, List.map_cons, layAll]
      rw [tiSpecS_lay version b i p, tiSpecsS_lay version (tiSpecS version b i).2 r]

  theorem tiSpecsS_roots (version : Int) (b : Bool) : ∀ (ns : List TI) (p : Nat),
      rootsAll (tiSpecsS version b ns).1 p = rootsAll (ns.map (tiSpec version)) p
    | [], _ => rfl
    | i :: r, p => by
      simp only [tiSpecsS, List.map_cons, rootsAll]
      rw [tiSpecS_root version b i p, tiSpecS_lay version b i p, tiSpecsS_roots version (tiSpecS version b i).2 r]
end

theorem keySpecS_lay (version : Int) (b : Bool) (d : KD) (p : Nat) :
    (keySpecS version b d).1.lay p = (keySpec version d).lay p := by
  cases d with
  | a _ | s _ | i _ | b _ | f _ => rfl
  | t ns =>
    cases ns with
    | nil =>
      cases b <;> by_cases hv : 4 ≤ version <;>
        simp [keySpecS, keySpec, emptyTupleBackrefSpec, emptyTupleRefSpec, emptyTupleSpec, hv]
    | cons i r =>
      have hlay := tiSpecsS_lay version b (i :: r)
      have hroot := tiSpecsS_roots version b (i :: r)
      by_cases hc : 4 ≤ version ∧ r.length + 1 < 256
      · simp [keySpecS, keySpec, hc, tupleSSpec, hlay, hroot]
      · simp [keySpecS, keySpec, hc, tupleLSpec, hlay, hroot]

theorem keySpecS_root (version : Int) (b : Bool) (d : KD) (p : Nat) :
    (keySpecS version b d).1.root p = (keySpec version d).root p := by
  cases d with
  | a _ | s _ | i _ | b _ | f _ => rfl
  | t ns =>
    cases ns with
    | nil =>
      cases b <;> by_cases hv : 4 ≤ version <;>
        simp [keySpecS, keySpec, emptyTupleBackrefSpec, emptyTupleRefSpec, emptyTupleSpec, hv]
    | cons i r =>
      by_cases hc : 4 ≤ version ∧ r.length + 1 < 256 <;>
        simp [keySpecS, keySpec, hc, tupleSSpec, tupleLSpec]

/-! ## Dict loop with state-threaded `(key, val)` specs -/

/-- Interleave state-threaded key specs and value specs. -/
def interleaveMS (version : Int) (b : Bool) : List KD → List RSpec → List RSpec
  | [], _ => []
  | d :: ds, r :: rs =>
    let pk := keySpecS version b d
    -- value specs are passed in already matching the post-key state
    pk.1 :: r :: interleaveMS version pk.2 ds rs
  | _, [] => []

/-- Predicate that a list of `(key, val)` pairs has valid state-threaded specs from `b0` to `b1`. -/
inductive PairsOkS (cfg : Cfg) (version : Int) : List KD → List RSpec → Bool → Bool → List RSpec → Prop
  | nil (b : Bool) : PairsOkS cfg version [] [] b b []
  | cons (d : KD) (ds : List KD) (r : RSpec) (rs : List RSpec) (b0 b1 b2 b3 : Bool) (rest : List RSpec) :
      (keySpecS version b0 d).2 = b1 →
      (keySpecS version b0 d).1.okS cfg b0 b1 →
      r.okS cfg b1 b2 →
      PairsOkS cfg version ds rs b2 b3 rest →
      PairsOkS cfg version (d :: ds) (r :: rs) b0 b3 ((keySpecS version b0 d).1 :: r :: rest)

theorem dictLoopMS_specs (cfg : Cfg) (version : Int) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) :
    ∀ (kds : List KD) (rs : List RSpec) (b0 b1 : Bool) (ivs : List RSpec),
    PairsOkS cfg version kds rs b0 b1 ivs →
    (∀ d ∈ kds, KDgood d) →
    (∀ r ∈ ivs, depth + r.hgt ≤ maxDepth) →
    (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
    (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
    kds.Pairwise KDsep2 →
    ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (ds0 : List KD) (s : RSt) (rest : List Nat),
    KM s.heap kvs0 ds0 → (∀ t ∈ kds, ∀ d ∈ ds0, KDsep2 d t) → (∀ d ∈ ds0, kdDepth d + 1 ≤ cfg.eqStack) →
    needSeq ivs + 1 ≤ fuel →
    s.data.drop s.pos = sersAll ivs ++ 48 :: rest →
    Heap.get s.heap a = .dict kvs0 →
    s.refs = refsOf b0 →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with
        pos := s.pos + (sersAll ivs).length + 1
        heap := (s.heap ++ layAll ivs s.heap.length).set a (.dict (kvs0 ++ pairsFlat (rootsAll ivs s.heap.length)))
        refs := refsOf b1 }) := by
  intro kds rs b0 b1 ivs hpok
  induction hpok with
  | nil b =>
    intro _ _ _ _ _ fuel kvs0 ds0 s rest _ _ _ hf hs hg hrefs
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq] at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [sersAll] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, sersAll, layAll, rootsAll, pairsFlat, hrefs]
    simp only [bind, Except.bind]
    rfl
  | cons kd kds r rs' b0 b1 b2 b3 ivs' hkb hkt hr _ ih =>
    intro hgood hhg hhs0 hhe0 hnd fuel kvs0 ds0 s rest hks hdis hds0 hf hs hg hrefs
    have hgk := hgood kd (by simp)
    have hkh1 := hhg (keySpecS version b0 kd).1 (by simp)
    have hrh := hhg r (by simp)
    have hhs_kd : kdDepth kd + 1 ≤ cfg.hashStack := hhs0 kd (by simp)
    have hhe_kd : kdDepth kd + 1 ≤ cfg.eqStack := hhe0 kd (by simp)
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    let ks := (keySpecS version b0 kd).1
    have hs0 : s.data.drop s.pos = ks.ser ++ (r.ser ++ (sersAll ivs' ++ 48 :: rest)) := by
      simpa [ks, sersAll, List.append_assoc] using hs
    have e1 := hkt depth g s (r.ser ++ (sersAll ivs' ++ 48 :: rest)) hkh1 (by omega) hs0 hrefs
    let s1 : RSt := { s with pos := s.pos + ks.ser.length, heap := s.heap ++ ks.lay s.heap.length, refs := refsOf b1 }
    have hs1' : s1.data.drop s1.pos = r.ser ++ (sersAll ivs' ++ 48 :: rest) := by
      show s.data.drop (s.pos + ks.ser.length) = _
      rw [← List.drop_drop, hs0]; simp
    have e2 := hr depth g s1 (sersAll ivs' ++ 48 :: rest) hrh (by omega) hs1' rfl
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hlt : a < s.heap.length := heap_lt_of_dict s.heap a kvs0 hg
    have hnd' := List.pairwise_cons.mp hnd
    have hklay : ks.lay s.heap.length = (keySpec version kd).lay s.heap.length := keySpecS_lay version b0 kd s.heap.length
    have hkroot : ks.root s.heap.length = (keySpec version kd).root s.heap.length := keySpecS_root version b0 kd s.heap.length
    let h2 : Heap := (s.heap ++ ks.lay s.heap.length) ++ r.lay (s.heap ++ ks.lay s.heap.length).length
    have hg1 : Heap.get h2 a = .dict kvs0 := by
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hlt]; exact hg
    have hRep : KeyRep h2 kd (ks.root s.heap.length) := by
      rw [hkroot]
      have := KeyRep_after version kd hgk s.heap (r.lay (s.heap ++ ks.lay s.heap.length).length)
      simpa [h2, hklay] using this
    have hKS2 : KM h2 kvs0 ds0 := by
      refine KM_mono s.heap h2 ?_ (by simp [h2]) kvs0 ds0 hks
      intro p u _ hpl hp
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hpl]; exact hp
    have hdn := dictSetItem_M h2 s.hashed (cfg.hashVal h2) hs' he' kd _ hRep (r.root (s.heap ++ ks.lay s.heap.length).length) kvs0 ds0 hKS2
      (hdis kd (by simp)) (by omega) (fun d hm => by have := hds0 d hm; omega)
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    unfold dictLoop
    simp only [StateT.run_bind, e1]
    simp only [bind, Except.bind]
    erw [hbr, e2]
    simp only [bind, Except.bind]
    erw [hbr, hget]
    simp only [bind, Except.bind]
    rw [hg1, hhs, hes]
    dsimp only
    rw [hdn]
    erw [hbr, hlp]
    simp only [bind, Except.bind]
    erw [hbr, setObj_run]
    simp only [bind, Except.bind]
    erw [hbr, modify_hashed_run]
    simp only [bind, Except.bind]
    have hXlen : a < h2.length := by simp [h2]; omega
    let kvs1 := kvs0 ++ [(ks.root s.heap.length, r.root (s.heap ++ ks.lay s.heap.length).length)]
    have hKS3 : KM (h2.set a (Obj.dict kvs1)) kvs0 ds0 := by
      refine KM_mono h2 _ ?_ (by simp) kvs0 ds0 hKS2
      intro p u hu _ hp
      have hpa : p ≠ a := by
        intro hh; subst hh; rw [hg1] at hp; rcases hu with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨T, rfl⟩ | ⟨x, rfl⟩ <;> cases hp
      rw [heap_get_set_ne _ _ _ _ hpa]; exact hp
    have hRep3 := KeyRep_set h2 a kvs0 (Obj.dict kvs1) hg1 kd _ hRep
    have hKS4 := KM_snoc (h2.set a (Obj.dict kvs1)) kd _ hRep3
      (r.root (s.heap ++ ks.lay s.heap.length).length) kvs0 ds0 hKS3
    have hs3 : ({ s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refsOf b2 } : RSt).data.drop
        ({ s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refsOf b2 } : RSt).pos =
        sersAll ivs' ++ 48 :: rest := by
      show s.data.drop (s.pos + ks.ser.length + r.ser.length) = _
      have h1 : s.data.drop (s.pos + ks.ser.length) = r.ser ++ (sersAll ivs' ++ 48 :: rest) := hs1'
      rw [← List.drop_drop, h1]
      simp
    have hg3 : Heap.get (h2.set a (Obj.dict kvs1)) a = .dict kvs1 := heap_get_set _ _ _ hXlen
    have hih := ih (fun d hm => hgood d (by simp [hm])) (fun q hm => hhg q (by simp [hm]))
      (fun d hm => hhs0 d (by simp [hm])) (fun d hm => hhe0 d (by simp [hm])) hnd'.2
      (g + 1) kvs1 (ds0 ++ [kd])
      { s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refsOf b2 } rest
      hKS4 (by
        intro t' ht' d hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hdis t' (by simp [ht']) d h
        · rw [List.mem_singleton] at h; subst h; exact hnd'.1 t' ht')
      (by
        intro d hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hds0 d h
        · rw [List.mem_singleton] at h; subst h; exact hhe_kd)
      (by omega) hs3 hg3 rfl
    rw [hih]
    have hset2 : ∀ (R : List Obj) (T1 T2 : Obj), (h2.set a T1 ++ R).set a T2 = (h2 ++ R).set a T2 := by
      intro R T1 T2
      have h1 : (h2.set a T1 ++ R).set a T2 = (h2.set a T1).set a T2 ++ R := List.set_append_left a T2 (by simp; exact hXlen)
      have h2' : (h2 ++ R).set a T2 = h2.set a T2 ++ R := List.set_append_left a T2 hXlen
      rw [h1, h2', List.set_set]
    have hlenX : h2.length = s.heap.length + (ks.lay s.heap.length).length + (r.lay (s.heap.length + (ks.lay s.heap.length).length)).length := by
      simp [h2]; omega
    simp only [List.length_set, hlenX, hset2, layAll, rootsAll, pairsFlat, sersAll, kvs1]
    simp [ks, h2, List.append_assoc, Nat.add_assoc]

/-- Reader spec for a `KD`-keyed dict whose keys/values thread the shared `.emptyTuple` state. -/
def dictMSSpec (ivs : List RSpec) : RSpec :=
  ⟨123 :: sersAll ivs ++ [48],
   fun p => .dict (pairsFlat (rootsAll ivs (p + 1))) :: layAll ivs (p + 1),
   fun p => .ref p,
   needSeq ivs + 2,
   max 1 (hgtSeq ivs) + 1⟩

theorem dictMSSpec_okS (cfg : Cfg) (version : Int) (kds : List KD) (rs : List RSpec)
    (b0 b1 : Bool) (ivs : List RSpec)
    (hpok : PairsOkS cfg version kds rs b0 b1 ivs)
    (hgood : ∀ d ∈ kds, KDgood d)
    (hhs : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack)
    (hhe : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack)
    (hnd : kds.Pairwise KDsep2) :
    (dictMSSpec ivs).okS cfg b0 b1 := by
  intro depth fuel s rest hd hf hs hrefs
  have hhg : ∀ r ∈ ivs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge ivs r hr; simp only [dictMSSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [dictMSSpec] at hd; omega
  have hs' : s.data.drop s.pos = 123 :: (sersAll ivs ++ 48 :: rest) := by simpa [dictMSSpec] using hs
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      sersAll ivs ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  simp only [dictMSSpec] at hf
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  have hdl := dictLoopMS_specs cfg version (depth + 1) s.heap.length (by simp only [dictMSSpec] at hd; omega)
    kds rs b0 b1 ivs hpok hgood hhg hhs hhe hnd fuel [] []
    { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest trivial (by simp) (by simp) (by omega)
    hs1' (heap_get_append _ _) hrefs
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hdl]
  simp only [bind, Except.bind]
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll ivs (s.heap.length + 1)).set s.heap.length
      (Obj.dict ([] ++ pairsFlat (rootsAll ivs (s.heap.length + 1)))) =
      s.heap ++ ([Obj.dict (pairsFlat (rootsAll ivs (s.heap.length + 1)))] ++ layAll ivs (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add]
  rw [hset2]
  simp [dictMSSpec, Nat.add_assoc]
  show Except.ok _ = Except.ok _
  congr 3
  omega

theorem PairsOkS.even_len {cfg : Cfg} {version : Int} {kds : List KD} {rs ivs : List RSpec} {b0 b1 : Bool} :
    PairsOkS cfg version kds rs b0 b1 ivs → ivs.length % 2 = 0
  | .nil _ => rfl
  | .cons _ _ _ _ _ _ _ _ _ _ _ _ htl => by
      have := htl.even_len
      simp; omega

/-- A `LeafSpec` whose writer preserves `s.table` (i.e. satisfies `Writes`, not just `WritesOut`). -/
structure LeafSpecS (cfg : Cfg) (version : Int) (o : Obj) (r : RSpec) extends LeafSpec cfg version o r where
  WS : ∀ (wcfg : WCfg) (h : Heap) (ac : Bool) (fuel depth cstack a : Nat),
    h.get a = o → Writes (wComplexObject wcfg h version ac (fuel + 1) depth cstack false (.ref a) 0) r.ser

theorem intLeafS (cfg : Cfg) (version : Int) (x : Int) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
    LeafSpecS cfg version (.int x) (intSpec x) where
  toLeafSpec := intLeaf cfg version x hl
  WS := fun wcfg h ac fuel depth cstack a hg =>
    wComplexObject_int wcfg h a x hg version ac fuel depth cstack false 0 (by omega) hl

theorem bytesLeafS (cfg : Cfg) (version : Int) (b : List Nat) (hb : ∀ c ∈ b, c < 256)
    (hl : (b.length : Int) ≤ size32Max) : LeafSpecS cfg version (.bytes b) (bytesSpec b) where
  toLeafSpec := bytesLeaf cfg version b hb hl
  WS := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg]
    exact ((wByte_writes (115 + 0)).seq (wPString_writes b hb hl)).congr (by simp [bytesSpec])

/-! ## General realization predicate `RtS` for trees/dicts with shared `.emptyTuple` at version ≥ 3 -/

mutual
  inductive RtS (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) : Val → RSpec → Bool → Bool → Prop
    | atom (v : Val) (b : Bool) : AtomB v → RtS cfg version ac h v (atomSpec v) b b
    | leaf (a : Nat) (o : Obj) (r : RSpec) (b : Bool) :
        h.get a = o → LeafSpecS cfg version o r → RtS cfg version ac h (.ref a) r b b
    | emptyTupFirst : RtS cfg version ac h .emptyTuple (emptyTupleRefSpec version) false true
    | emptyTupRef : RtS cfg version ac h .emptyTuple emptyTupleBackrefSpec true true
    | tupS (a : Nat) (vs : List Val) (rs : List RSpec) (b0 b1 : Bool) :
        h.get a = .tuple (vs.map some) → RtSL cfg version ac h vs rs b0 b1 →
        rs ≠ [] → 4 ≤ version → rs.length < 256 → rs.length ≤ cfg.maxSlots →
        RtS cfg version ac h (.ref a) (tupleSSpec rs) b0 b1
    | tupL (a : Nat) (vs : List Val) (rs : List RSpec) (b0 b1 : Bool) :
        h.get a = .tuple (vs.map some) → RtSL cfg version ac h vs rs b0 b1 →
        rs ≠ [] → ¬ (4 ≤ version ∧ rs.length < 256) → (rs.length : Int) ≤ size32Max → rs.length ≤ cfg.maxSlots →
        RtS cfg version ac h (.ref a) (tupleLSpec rs) b0 b1
    | dictMS (a : Nat) (kds : List KD) (flat : List Val) (rs ivs : List RSpec) (b0 b1 : Bool) :
        h.get a = .dict (pairsFlat flat) →
        RtSL cfg version ac h flat ivs b0 b1 →
        PairsOkS cfg version kds rs b0 b1 ivs →
        (∀ d ∈ kds, KDgood d) →
        kds.Pairwise KDsep2 →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
        RtS cfg version ac h (.ref a) (dictMSSpec ivs) b0 b1

  inductive RtSL (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) : List Val → List RSpec → Bool → Bool → Prop
    | nil (b : Bool) : RtSL cfg version ac h [] [] b b
    | cons (v : Val) (r : RSpec) (vs : List Val) (rs : List RSpec) (b0 b1 b2 : Bool) :
        RtS cfg version ac h v r b0 b1 → RtSL cfg version ac h vs rs b1 b2 →
        RtSL cfg version ac h (v :: vs) (r :: rs) b0 b2
end

theorem RtSL.length_eq {cfg : Cfg} {version : Int} {ac : Bool} {h : Heap}
    {vs : List Val} {rs : List RSpec} {b0 b1 : Bool} :
    RtSL cfg version ac h vs rs b0 b1 → vs.length = rs.length
  | .nil _ => rfl
  | .cons _ _ _ _ _ _ _ _ hl => by simp [hl.length_eq]

mutual
  theorem rtS_okS (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {v : Val} {r : RSpec} {b0 b1 : Bool}, RtS cfg version ac h v r b0 b1 → r.okS cfg b0 b1
    | _, _, _, _, .atom v b hat => RSpec.ok_to_okS (atomSpec_ok cfg v hat) b
    | _, _, _, _, .leaf _ _ _ b _ hs => RSpec.ok_to_okS hs.R b
    | _, _, _, _, .emptyTupFirst => emptyTupleRefSpec_okS cfg version
    | _, _, _, _, .emptyTupRef => emptyTupleBackrefSpec_okS cfg
    | _, _, _, _, .tupS _ _ rs b0 b1 _ hl h1 _ h2 h3 =>
        tupleSSpec_okS cfg rs b0 b1 (rtSL_okS cfg version ac h hl) h1 h2 h3
    | _, _, _, _, .tupL _ _ rs b0 b1 _ hl h1 _ h2 h3 =>
        tupleLSpec_okS cfg rs b0 b1 (rtSL_okS cfg version ac h hl) h1 h2 h3
    | _, _, _, _, .dictMS _ kds _ rs ivs b0 b1 _ _ hpok hgood hnd hhs hhe =>
        dictMSSpec_okS cfg version kds rs b0 b1 ivs hpok hgood hhs hhe hnd

  theorem rtSL_okS (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {vs : List Val} {rs : List RSpec} {b0 b1 : Bool}, RtSL cfg version ac h vs rs b0 b1 → OkSL cfg rs b0 b1
    | _, _, _, _, .nil b => .nil b
    | _, _, _, _, .cons _ _ _ _ _ _ _ hv hl =>
        .cons _ _ _ _ _ (rtS_okS cfg version ac h hv) (rtSL_okS cfg version ac h hl)
end

mutual
  theorem rtS_wf (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {v : Val} {r : RSpec} {b0 b1 : Bool}, RtS cfg version ac h v r b0 b1 → r.wf
    | _, _, _, _, .atom _ _ _ => ⟨by simp [atomSpec], by simp [atomSpec]⟩
    | _, _, _, _, .leaf _ _ _ _ _ hs => hs.wf
    | _, _, _, _, .emptyTupFirst => by
        by_cases hv : 4 ≤ version <;> simp [RSpec.wf, emptyTupleRefSpec, hv, longLE]
    | _, _, _, _, .emptyTupRef => by simp [RSpec.wf, emptyTupleBackrefSpec, longLE]
    | _, _, _, _, .tupS _ _ rs _ _ _ hl _ _ _ _ => by
        have hw := rtSL_wf cfg version ac h hl
        simp [RSpec.wf, tupleSSpec]; omega
    | _, _, _, _, .tupL _ _ rs _ _ _ hl _ _ _ _ => by
        have hw := rtSL_wf cfg version ac h hl
        simp [RSpec.wf, tupleLSpec, longLE]; omega
    | _, _, _, _, .dictMS _ _ _ _ ivs _ _ _ hl _ _ _ _ _ => by
        have hw := rtSL_wf cfg version ac h hl
        simp [RSpec.wf, dictMSSpec]; omega

  theorem rtSL_wf (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {vs : List Val} {rs : List RSpec} {b0 b1 : Bool}, RtSL cfg version ac h vs rs b0 b1 →
        needSeq rs ≤ 2 * (sersAll rs).length + 2
    | _, _, _, _, .nil _ => by simp [needSeq, sersAll]
    | _, _, _, _, .cons _ _ _ _ _ _ _ hv hl => by
        have h1 := rtS_wf cfg version ac h hv
        have h2 := rtSL_wf cfg version ac h hl
        simp [needSeq, sersAll, RSpec.wf] at h1 h2 ⊢; omega
end

mutual
  theorem rtS_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
      (hv3 : 3 ≤ version) (hu : WGoodE wcfg) (cfg : Cfg) :
      ∀ {v : Val} {r : RSpec} {b0 b1 : Bool}, RtS cfg version ac h v r b0 b1 →
      ∀ (fuel depth cstack : Nat),
        depth + r.hgt ≤ maxDepth → cstack + r.hgt ≤ wcfg.stack → 2 * r.hgt ≤ fuel →
        WritesS (wObject wcfg h version ac (fuel + 1) depth cstack false (some v)) b0 b1 r.ser
    | _, _, _, _, .atom v b hat, fuel, depth, cstack, hd, hc, _ => by
        obtain ⟨by_, hb, _⟩ := hat
        simp only [atomSpec] at hd hc ⊢
        have hw := wObject_atom_writes wcfg h version ac fuel depth cstack hd hc false (some v) by_ hb
        exact (hw.toS b).congr (by simp [aByte, hb])
    | _, _, _, _, .leaf a o r b hg hs, fuel, depth, cstack, hd, hc, hf => by
        have h1 := hs.hgt
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        refine wObject_node_writesS wcfg h version ac (g + 2) depth cstack a (hu.2.1 _ (by simp))
          (by show objInterned (h.get a) = false; rw [hg]; exact hs.noint) (by omega) (by omega) b b _ ?_
        exact (hs.WS wcfg h ac (g + 1) (depth + 1) (cstack + 1) a hg).toS b
    | _, _, _, _, .emptyTupFirst, fuel, depth, cstack, hd, hc, hf => by
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by by_cases hv : 4 ≤ version <;> simp [emptyTupleRefSpec, hv] at hf <;> omega⟩
        have hd1 : depth + 1 ≤ maxDepth := by by_cases hv : 4 ≤ version <;> simp [emptyTupleRefSpec, hv] at hd <;> omega
        have hc1 : cstack + 1 ≤ wcfg.stack := by by_cases hv : 4 ≤ version <;> simp [emptyTupleRefSpec, hv] at hc <;> omega
        exact wObject_emptyTuple_first_writesS wcfg h version ac hv3 hu.1 (g + 1) depth cstack hd1 hc1
    | _, _, _, _, .emptyTupRef, fuel, depth, cstack, hd, hc, hf => by
        simp only [emptyTupleBackrefSpec] at hd hc hf ⊢
        exact wObject_emptyTuple_backref_writesS wcfg h version ac hv3 hu.1 fuel depth cstack hd hc
    | _, _, _, _, .tupS a vs rs b0 b1 hg hl _ hv h2 _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [tupleSSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtSL_writes wcfg h version ac hv3 hu cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_writesS wcfg h version ac (g + 2) depth cstack a (hu.2.1 _ (by simp))
          (by simp [isInternedStr, hg]) (by omega) (by omega) b0 b1 _ ?_
        rw [wComplexObject]
        simp only [hg, hlen, List.length_map]
        have hnn : rs.length % 256 = rs.length := Nat.mod_eq_of_lt h2
        have hv' : version ≥ 4 ∧ rs.length < 256 := ⟨hv, h2⟩
        simp only [hv', decide_true, Bool.and_true, ite_true]
        have := ((wByte_writes (41 + 0)).toS b0).seq (((wByte_writes rs.length).toS b0).seq hit)
        exact this.congr (by simp [hnn])
    | _, _, _, _, .tupL a vs rs b0 b1 hg hl _ hv hz _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [tupleLSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtSL_writes wcfg h version ac hv3 hu cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_writesS wcfg h version ac (g + 2) depth cstack a (hu.2.1 _ (by simp))
          (by simp [isInternedStr, hg]) (by omega) (by omega) b0 b1 _ ?_
        rw [wComplexObject]
        simp only [hg, hlen, List.length_map]
        have hv' : ¬ (decide (version ≥ 4) && decide (rs.length < 256)) = true := by simpa using hv
        simp only [hv']
        have := ((wByte_writes (40 + 0)).toS b0).seq (((wSize_writes rs.length hz).toS b0).seq hit)
        exact this.congr (by simp)
    | _, _, _, _, .dictMS a kds flat rs ivs b0 b1 hg hl hpok _ _ _ _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge ivs
        simp only [dictMSSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hit := rtSL_writes wcfg h version ac hv3 hu cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        have hnull : WritesS (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false none) b1 b1 [48] :=
          (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).toS b1
        refine wObject_node_writesS wcfg h version ac (g + 2) depth cstack a (hu.2.1 _ (by simp))
          (by simp [isInternedStr, hg]) (by omega) (by omega) b0 b1 _ ?_
        rw [wComplexObject]
        simp only [hg]
        have hflat : ((pairsFlat flat).forM fun (kx : Val × Val) => do
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.1)
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.2)) =
            (flat.map some).forM (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) := by
          have heven : flat.length % 2 = 0 := by
            rw [hl.length_eq]
            exact hpok.even_len
          exact pairs_forM_eq _ flat heven
        rw [hflat]
        have := ((wByte_writes (123 + 0)).toS b0).seq (hit.seq hnull)
        exact this.congr (by simp)

  theorem rtSL_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
      (hv3 : 3 ≤ version) (hu : WGoodE wcfg) (cfg : Cfg) :
      ∀ {vs : List Val} {rs : List RSpec} {b0 b1 : Bool}, RtSL cfg version ac h vs rs b0 b1 →
      ∀ (fuel depth cstack : Nat),
        (∀ r ∈ rs, depth + r.hgt ≤ maxDepth ∧ cstack + r.hgt ≤ wcfg.stack ∧ 2 * r.hgt ≤ fuel) →
        WritesS ((vs.map some).forM fun x => wObject wcfg h version ac (fuel + 1) depth cstack false x) b0 b1 (sersAll rs)
    | _, _, _, _, .nil b, _, _, _, _ => WritesS.pure b
    | _, _, _, _, .cons v r vs rs b0 b1 b2 hv hl, fuel, depth, cstack, hr => by
        obtain ⟨h1, h2, h3⟩ := hr r (by simp)
        have hhead := rtS_writes wcfg h version ac hv3 hu cfg hv fuel depth cstack h1 h2 h3
        have htail := rtSL_writes wcfg h version ac hv3 hu cfg hl fuel depth cstack (fun q hq => hr q (by simp [hq]))
        exact (hhead.seq htail).congr (by simp [sersAll])
end

/-- General round-trip property for dicts and trees with shared `.emptyTuple` at versions ≥ 3. -/
def SharedEmptyTupleDictRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (v : Val) (r : RSpec) (b1 : Bool),
    3 ≤ version → WGoodE wcfg → RtS cfg version ac h v r false b1 →
    r.hgt ≤ wcfg.stack → r.hgt ≤ maxDepth →
    dumpsCore wcfg h v version ac = .ok r.ser ∧
    loadsCore cfg r.ser = .ok (r.root 0, r.lay 0)

theorem sharedEmptyTupleDictRoundTrip_proven : SharedEmptyTupleDictRoundTrip := by
  intro wcfg cfg h version ac v r b1 hv3 hu hrt hst hmd
  have hwf := rtS_wf cfg version ac h hrt
  have hok := rtS_okS cfg version ac h hrt
  constructor
  · unfold dumpsCore
    have hv3' : version ≥ 3 := hv3
    simp only [hv3', ite_true]
    have hf : 2 * r.hgt ≤ dumpsFuel wcfg - 1 := by
      unfold dumpsFuel; omega
    have hw := rtS_writes wcfg h version ac hv3 hu cfg hrt (dumpsFuel wcfg - 1) 0 0
      (by omega) (by omega) hf
    obtain ⟨t, ht, hout, _⟩ := hw { table := some [] } rfl
    have hfuel : dumpsFuel wcfg - 1 + 1 = dumpsFuel wcfg := by unfold dumpsFuel; omega
    rw [hfuel] at ht
    simp [ht, hout]
  · unfold loadsCore readObjectCore
    have hf : r.need ≤ loadsFuel r.ser - 1 := by
      have := hwf.1; unfold loadsFuel; omega
    have e := hok 0 (loadsFuel r.ser - 1) { data := r.ser } [] (by omega) hf (by simp) rfl
    have hfuel : loadsFuel r.ser - 1 + 1 = loadsFuel r.ser := by unfold loadsFuel; omega
    rw [hfuel] at e
    erw [StateT.run_bind, e]
    simp [bind, Except.bind, StateT.run_pure]; rfl

/-! ## CPython 3.15.2 verified witnesses at versions 4 and 3 -/

/-- Heap for `{(): None, ((), 100001): True}`. -/
def wHeapSE : Heap :=
  [ .dict [(.emptyTuple, .none), (.ref 1, .true)],
    .tuple [some .emptyTuple, some (.ref 2)],
    .int 100001 ]

theorem sharedEmptyTupDict_v4_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool)
    (hu : WGoodE wcfg) (hst : 3 ≤ wcfg.stack) (hmax : 2 ≤ cfg.maxSlots)
    (hs1 : 3 ≤ cfg.hashStack) (he1 : 3 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapSE (.ref 0) 4 ac =
      .ok [123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48] ∧
    loadsCore cfg [123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48] =
      .ok (.ref 0, wHeapSE) := by
  have hi1 := intLeafS cfg 4 100001 (by simp [b15, size32Max])
  let ivs : List RSpec := [emptyTupleRefSpec 4, atomSpec .none, tupleSSpec [emptyTupleBackrefSpec, intSpec 100001], atomSpec .true]
  have hpok : PairsOkS cfg 4 [.t [], .t [.t [], .o (.int 100001)]] [atomSpec .none, atomSpec .true] false true ivs := by
    refine PairsOkS.cons (.t []) [.t [.t [], .o (.int 100001)]] (atomSpec .none) [atomSpec .true] false true true true _
      rfl (emptyTupleRefSpec_okS cfg 4) (RSpec.ok_to_okS (atomSpec_ok cfg .none ⟨_, rfl, by decide⟩) true) ?_
    refine PairsOkS.cons (.t [.t [], .o (.int 100001)]) [] (atomSpec .true) [] true true true true []
      (by simp [keySpecS, tiSpecsS, tiSpecS]) ?_ (RSpec.ok_to_okS (atomSpec_ok cfg .true ⟨_, rfl, by decide⟩) true) (PairsOkS.nil true)
    simpa [keySpecS, tiSpecsS, tiSpecS, objSpec] using
      tupleSSpec_okS cfg [emptyTupleBackrefSpec, intSpec 100001] true true
        (OkSL.cons _ _ true true true (emptyTupleBackrefSpec_okS cfg)
          (OkSL.cons _ _ true true true (RSpec.ok_to_okS hi1.R true) (OkSL.nil true)))
        (by simp) (by decide) hmax
  have hrt : RtS cfg 4 ac wHeapSE (.ref 0) (dictMSSpec ivs) false true := by
    refine RtS.dictMS 0 [.t [], .t [.t [], .o (.int 100001)]] [.emptyTuple, .none, .ref 1, .true]
      [atomSpec .none, atomSpec .true] ivs false true rfl ?_ hpok ?_ ?_ ?_ ?_
    · exact RtSL.cons _ _ _ _ false true true RtS.emptyTupFirst
        (RtSL.cons _ _ _ _ true true true (RtS.atom .none true ⟨_, rfl, by decide⟩)
        (RtSL.cons _ _ _ _ true true true
          (RtS.tupS 1 [.emptyTuple, .ref 2] [emptyTupleBackrefSpec, intSpec 100001] true true rfl
            (RtSL.cons _ _ _ _ true true true RtS.emptyTupRef
              (RtSL.cons _ _ _ _ true true true (RtS.leaf 2 (.int 100001) _ true rfl hi1) (RtSL.nil true)))
            (by simp) (by decide) (by decide) hmax)
        (RtSL.cons _ _ _ _ true true true (RtS.atom .true true ⟨_, rfl, by decide⟩) (RtSL.nil true))))
    · intro d hd; simp at hd; rcases hd with rfl | rfl
      · intro i hi; simp at hi
      · intro i hi; simp at hi; rcases hi with rfl | rfl; trivial; exact Or.inl ⟨_, rfl⟩
    · simp [List.pairwise_cons, KDsep2, KDsep, kn, fnum, TSep]
    · intro d hd; simp at hd; rcases hd with rfl | rfl <;> simp [kdDepth, tisDepth, tiDepth] <;> omega
    · intro d hd; simp at hd; rcases hd with rfl | rfl <;> simp [kdDepth, tisDepth, tiDepth] <;> omega
  have h := sharedEmptyTupleDictRoundTrip_proven wcfg cfg wHeapSE 4 ac (.ref 0) (dictMSSpec ivs) true (by decide) hu hrt
    (by simpa [ivs, dictMSSpec, hgtSeq, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleSSpec, intSpec] using hst)
    (by simp [ivs, dictMSSpec, hgtSeq, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleSSpec, intSpec, maxDepth])
  have hser : (dictMSSpec ivs).ser = [123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48] := by
    simp [ivs, dictMSSpec, sersAll, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleSSpec, intSpec, intBytes, fitsLong, longLE, aByte, atomByte]
  have hlay : (dictMSSpec ivs).lay 0 = wHeapSE := by
    simp [ivs, dictMSSpec, layAll, rootsAll, pairsFlat, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleSSpec, intSpec, wHeapSE]
  rw [hser, hlay] at h
  exact h

theorem sharedEmptyTupDict_v3_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool)
    (hu : WGoodE wcfg) (hst : 3 ≤ wcfg.stack) (hmax : 2 ≤ cfg.maxSlots)
    (hs1 : 3 ≤ cfg.hashStack) (he1 : 3 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapSE (.ref 0) 3 ac =
      .ok [123, 168, 0, 0, 0, 0, 78, 40, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48] ∧
    loadsCore cfg [123, 168, 0, 0, 0, 0, 78, 40, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48] =
      .ok (.ref 0, wHeapSE) := by
  have hi1 := intLeafS cfg 3 100001 (by simp [b15, size32Max])
  let ivs : List RSpec := [emptyTupleRefSpec 3, atomSpec .none, tupleLSpec [emptyTupleBackrefSpec, intSpec 100001], atomSpec .true]
  have hpok : PairsOkS cfg 3 [.t [], .t [.t [], .o (.int 100001)]] [atomSpec .none, atomSpec .true] false true ivs := by
    refine PairsOkS.cons (.t []) [.t [.t [], .o (.int 100001)]] (atomSpec .none) [atomSpec .true] false true true true _
      rfl (emptyTupleRefSpec_okS cfg 3) (RSpec.ok_to_okS (atomSpec_ok cfg .none ⟨_, rfl, by decide⟩) true) ?_
    refine PairsOkS.cons (.t [.t [], .o (.int 100001)]) [] (atomSpec .true) [] true true true true []
      (by simp [keySpecS, tiSpecsS, tiSpecS]) ?_ (RSpec.ok_to_okS (atomSpec_ok cfg .true ⟨_, rfl, by decide⟩) true) (PairsOkS.nil true)
    simpa [keySpecS, tiSpecsS, tiSpecS, objSpec] using
      tupleLSpec_okS cfg [emptyTupleBackrefSpec, intSpec 100001] true true
        (OkSL.cons _ _ true true true (emptyTupleBackrefSpec_okS cfg)
          (OkSL.cons _ _ true true true (RSpec.ok_to_okS hi1.R true) (OkSL.nil true)))
        (by simp) (by simp [size32Max]) hmax
  have hrt : RtS cfg 3 ac wHeapSE (.ref 0) (dictMSSpec ivs) false true := by
    refine RtS.dictMS 0 [.t [], .t [.t [], .o (.int 100001)]] [.emptyTuple, .none, .ref 1, .true]
      [atomSpec .none, atomSpec .true] ivs false true rfl ?_ hpok ?_ ?_ ?_ ?_
    · exact RtSL.cons _ _ _ _ false true true RtS.emptyTupFirst
        (RtSL.cons _ _ _ _ true true true (RtS.atom .none true ⟨_, rfl, by decide⟩)
        (RtSL.cons _ _ _ _ true true true
          (RtS.tupL 1 [.emptyTuple, .ref 2] [emptyTupleBackrefSpec, intSpec 100001] true true rfl
            (RtSL.cons _ _ _ _ true true true RtS.emptyTupRef
              (RtSL.cons _ _ _ _ true true true (RtS.leaf 2 (.int 100001) _ true rfl hi1) (RtSL.nil true)))
            (by simp) (by decide) (by simp [size32Max]) hmax)
        (RtSL.cons _ _ _ _ true true true (RtS.atom .true true ⟨_, rfl, by decide⟩) (RtSL.nil true))))
    · intro d hd; simp at hd; rcases hd with rfl | rfl
      · intro i hi; simp at hi
      · intro i hi; simp at hi; rcases hi with rfl | rfl; trivial; exact Or.inl ⟨_, rfl⟩
    · simp [List.pairwise_cons, KDsep2, KDsep, kn, fnum, TSep]
    · intro d hd; simp at hd; rcases hd with rfl | rfl <;> simp [kdDepth, tisDepth, tiDepth] <;> omega
    · intro d hd; simp at hd; rcases hd with rfl | rfl <;> simp [kdDepth, tisDepth, tiDepth] <;> omega
  have h := sharedEmptyTupleDictRoundTrip_proven wcfg cfg wHeapSE 3 ac (.ref 0) (dictMSSpec ivs) true (by decide) hu hrt
    (by simpa [ivs, dictMSSpec, hgtSeq, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleLSpec, intSpec] using hst)
    (by simp [ivs, dictMSSpec, hgtSeq, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleLSpec, intSpec, maxDepth])
  have hser : (dictMSSpec ivs).ser = [123, 168, 0, 0, 0, 0, 78, 40, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 48] := by
    simp [ivs, dictMSSpec, sersAll, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleLSpec, intSpec, intBytes, fitsLong, longLE, aByte, atomByte]
  have hlay : (dictMSSpec ivs).lay 0 = wHeapSE := by
    simp [ivs, dictMSSpec, layAll, rootsAll, pairsFlat, emptyTupleRefSpec, emptyTupleBackrefSpec, atomSpec, tupleLSpec, intSpec, wHeapSE]
  rw [hser, hlay] at h
  exact h

end PyLean.Pickle.Marshal
