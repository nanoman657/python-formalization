import PyLean.Pickle.Marshal.SharedListRoundTrip
import PyLean.Pickle.Marshal.ReaderSets
import PyLean.Pickle.Marshal.NestedSet
namespace PyLean.Pickle.Marshal
open PyLean


theorem fset_node_writes_flag (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (xs : List Val)
    (hg : h.get a = .frozenset xs) (hat : ∀ x ∈ xs, AtomB x) (hau : ∀ x v, wcfg.audit x v = .pass)
    (hn : (xs.length : Int) ≤ size32Max) (hsort : (xs.map aByte).Pairwise (· < ·)) (g depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (g + 3 + 1) depth cstack false (.ref a) 128)
      ((62 + 128) :: (longLE xs.length ++ xs.map aByte)) := by
  have hat' : ∀ x ∈ xs, (atomByte (some x)).isSome := fun x hx => by
    obtain ⟨b, hb, _⟩ := hat x hx; simp [hb]
  have hsortid : (sortKeys (keysOf xs 0)) = keysOf xs 0 := sortKeys_id _ (keysOf_pairwise xs 0 hsort)
  have hkb : (keysOf xs 0).map keyByte = xs.map aByte := by
    have := (sortedElems xs).2
    rw [hsortid] at this
    rw [this, keysOf_map]
  rw [wComplexObject]
  simp only [hg]
  refine Writes.congr (b := [(62 + 128) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte))
    ((wByte_writes (62 + 128)).seq
    ((wSize_writes xs.length hn).seq (b₂ := (sortKeys (keysOf xs 0)).map keyByte) ?_)) ?_
  · intro s
    rw [setEntries_pass _ _ xs (fun x hx => hau x version), StateT.run_bind, forIn_ok_of_step_lt xs _
      (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
      (fun _ _ => rfl) ([], 0, false) (by simp) s]
    · rw [foldl_keys]
      simp only [List.nil_append, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
      have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
        intro ks; induction ks <;> simp [*]
      have hM : ∀ t ∈ sortKeys (keysOf xs 0),
          Writes (wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2)) [keyByte t] := by
        intro t ht
        have hk := keysOf_prop xs 0 hat' t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop xs 0 hat' u hu).1)).1.mem_iff.mp ht)
        obtain ⟨_, b, hb, ht1⟩ := hk
        have := wObject_atom_writes wcfg h version ac (g + 2) depth cstack hd hc true (some t.2.2) b hb
        have hkb' : keyByte t = b % 256 := by simp [keyByte, ht1]
        rw [hkb']; exact this
      have hw := forIn_writes (sortKeys (keysOf xs 0))
        (fun t => wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2))
        (fun t => [keyByte t]) hM
      rw [hfm] at hw
      simp only [bind, Except.bind, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
      have e := hw s
      have e2 : ∀ (m : WM PUnit), (StateT.bind m (fun _ => (pure () : WM Unit))).run s =
          (m.run s >>= fun p => (pure () : WM Unit).run p.2) := fun m => rfl
      rw [e2]
      erw [e]
      rfl
    · intro x hxs r s' hi
      have hne : (r.2.1 == xs.length) = false := by simp; omega
      obtain ⟨b, hbx, _⟩ := hat x hxs
      simp only [hne, Bool.false_eq_true, ↓reduceIte, hau x version, liftExcept]
      rw [writeString_atom' wcfg h version ac (g + 1) cstack x b hbx hc]
      simp [aByte, hbx]
      rfl
  · rw [hsortid, hkb]; simp



theorem shared_fset_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (xs : List Val)
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 1), some (.ref 1)]) (h1 : h.get 1 = .frozenset xs) (hat : ∀ x ∈ xs, AtomB x) (hau : ∀ x v, wcfg.audit x v = .pass)
    (hn : (xs.length : Int) ≤ size32Max) (hsort : (xs.map aByte).Pairwise (· < ·))
    (hu0 : wcfg.unique (.ref 0) = true) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 % 256 :: longLE 2) ++ (((62 + 128) % 256 :: (longLE xs.length ++ xs.map aByte)) ++ ([114 % 256] ++ longLE 0))) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  have hi1 : isInternedStr h (.ref 1) = false := by simp [isInternedStr, h1]
  have hm1 : marksIncomplete h (.ref 1) = false := by simp [marksIncomplete, h1]
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega]
  show (match (wObject wcfg h version ac (3 * wcfg.stack + 4 + 1 + 1) 0 0 false (some (.ref 0))).run
      { table := if version ≥ 3 then some [] else none } with
    | .ok (_, s) => Except.ok s.out
    | .error e => Except.error e.toPy) = _
  have hc : ¬ (0 + 1 > wcfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
  rw [hif]
  rw [wObject]
  simp only [hc, hd, ite_false]
  erw [hbr, wRef_zero wcfg h version (.ref 0) hu0 hi0]
  simp only [bind, Except.bind]
  rw [wComplexObject]
  simp only [h0]
  have e1 := wByte_writes (91 + 0) { table := some ([] : List (Val × Nat)) }
  have e2 := wSize_writes 2 (by simp [size32Max]) { out := [91 % 256], table := some ([] : List (Val × Nat)) }
  have hB0 := fset_node_writes_flag wcfg h version ac 1 xs h1 hat hau hn hsort (3 * wcfg.stack - 1) (0 + 1 + 1) (0 + 1 + 1) (by simp [maxDepth]) (by omega)
  have hB : Writes (wComplexObject wcfg h version ac (3 * wcfg.stack + 1 + 2) (0 + 1 + 1) (0 + 1 + 1) false (.ref 1) 128)
      ((62 + 128) :: (longLE xs.length ++ xs.map aByte)) := by
    rw [show 3 * wcfg.stack + 1 + 2 = (3 * wcfg.stack - 1) + 3 + 1 by omega]
    exact hB0
  have f1 := wObject_shared_first_gen wcfg h version ac (3 * wcfg.stack + 2) (0 + 1) (0 + 1) 1 _ hi1 hm1 hB hv hu1 (by simp [maxDepth])
    (by omega) { out := [91 % 256] ++ longLE 2, table := some ([] : List (Val × Nat)) } [] rfl rfl (by simp)
  have f2 := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 1 ⟨_, rfl⟩ hv hu1 (by simp [maxDepth])
    (by omega) hi1 { out := [91 % 256] ++ longLE 2 ++ ((62 + 128) :: (longLE xs.length ++ xs.map aByte)), table := some ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) }
    ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) rfl 0 (by simp [tableGet]) (by simp [bit31])
  change (match (do wByte (91 + 0); wSize 2; (wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some (.ref 1))
      >>= fun _ => wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some (.ref 1)) >>= fun _ => pure ())).run { table := some [] } with
    | Except.ok (fst, s) => Except.ok s.out
    | Except.error e => Except.error e.toPy) = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, e2]
  simp only [bind, Except.bind]
  erw [hbr, f1]
  simp only [bind, Except.bind]
  erw [hbr, f2]
  simp only [bind, Except.bind]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]



theorem sharedFS_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (ys : List Val)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hne : ys ≠ []) (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (hf : ys.length + 1 ≤ g + 1) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = (190 :: (longLE ys.length ++ ys.map aByte)) ++ (114 :: (longLE 0 ++ rest)))
    (hH : s.heap = [.list [none, none]]) (hr0 : s.refs = []) :
    (fillSlots cfg (g + 3) depth 0 "list" 0 2).run s =
      .ok ((), { s with pos := s.pos + (5 + ys.length) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .frozenset ys], refs := [some (.ref 1)] }) := by
  have r1 := rObject_frozenset cfg (g + 1) depth hd 190 true (Or.inr ⟨rfl, rfl⟩) ys hs1 he1 hne hat hnd hl hf s (114 :: (longLE 0 ++ rest)) (by simp [hr0]) (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hg1 : Heap.get (s.heap ++ [Obj.frozenset ys]) 0 = .list [none, none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + 5 + ys.length, refs := s.refs ++ [some (.ref 1)], heap := s.heap ++ [Obj.frozenset ys] } [none, none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  simp only [if_true]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  have hH2 : List.set (s.heap ++ [Obj.frozenset ys]) 0 (Obj.list ([none, none].set 0 (some (Val.ref 1)))) =
      [Obj.list [some (Val.ref 1), none], Obj.frozenset ys] := by rw [hH]; rfl
  rw [hH2]
  have hs2 : ({ data := s.data, pos := s.pos + 5 + ys.length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.frozenset ys], readable := s.readable, hashed := s.hashed } : RSt).data.drop ({ data := s.data, pos := s.pos + 5 + ys.length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.frozenset ys], readable := s.readable, hashed := s.hashed } : RSt).pos = 114 :: (longLE 0 ++ rest) := by
    show s.data.drop (s.pos + 5 + ys.length) = _
    rw [Nat.add_assoc, ← List.drop_drop, hs]
    have : (5 + ys.length) = (190 :: (longLE ys.length ++ ys.map aByte)).length := by simp [longLE]; omega
    rw [this, List.drop_left]
  have := sharedN_second cfg g depth (by omega) _ _ rest hs2 (by simp [hr0]) rfl
  rw [this]
  simp [hr0]
  omega

theorem sharedFS_body (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (ys : List Val)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hne : ys ≠ []) (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (hf : ys.length + 1 ≤ g + 1) (hm : 2 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE 2 ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ (114 :: (longLE 0 ++ rest)))) (hH : s.heap = []) (hr0 : s.refs = []) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref 0), { s with pos := s.pos + 4 + (5 + ys.length) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .frozenset ys], refs := [some (.ref 1)] }) := by
  have e1 := Reads.run_bind (rLong_reads (2 : Int) (by omega) (by omega))
    (fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v))
    s ((190 :: (longLE ys.length ++ ys.map aByte)) ++ (114 :: (longLE 0 ++ rest))) (by simpa using hs)
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  erw [e1]
  have hcs : checkSize (2 : Int) "list" = (pure 2 : RM Nat) := by
    unfold checkSize
    simp [size32Max]
  rw [hcs]
  have hp4 : (longLE 2).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hnm : ¬ (2 > cfg.maxSlots) := by omega
  have ha : (alloc (Obj.list (List.replicate 2 none))).run { s with pos := s.pos + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.list (List.replicate 2 none)] }) := rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  have hfill := sharedFS_fill cfg g depth hd ys hs1 he1 hne hat hnd hl hf { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate 2 none)] } rest (by
      show s.data.drop (s.pos + 4) = _
      rw [← List.drop_drop, hs]; simp [longLE]) (by rw [hH]; rfl) hr0
  simp only [hnm, ite_false]
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (fillSlots cfg (g + 3) depth s.heap.length "list" 0 2 >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  have hl0 : s.heap.length = 0 := by rw [hH]; rfl
  rw [hl0, StateT.run_bind, hfill]
  simp only [bind, Except.bind, hH]
  simp [Nat.add_assoc]
  try rfl

theorem sharedFS_reads (cfg : Cfg) (ys : List Val) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hne : ys ≠ []) (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup)
    (hl : (ys.length : Int) ≤ size32Max) (hm : 2 ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE 2) ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ ([114 % 256] ++ longLE 0))) =
      .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .frozenset ys]) := by
  have hN : ys.length + 3 ≤ 4 * ((91 % 256 :: longLE 2) ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ ([114 % 256] ++ longLE 0))).length + 7 := by
    simp [longLE]
    omega
  exact loads_of_rObject_ge cfg _ _
    { data := (91 % 256 :: longLE 2) ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ ([114 % 256] ++ longLE 0)), pos := 4 + (5 + ys.length) + 5 + 1, refs := [some (.ref 1)], heap := [.list [some (.ref 1), some (.ref 1)], .frozenset ys] } (ys.length + 3) hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hg : ys.length + 1 ≤ g + 1 := by omega
    have hd1 : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hD : ({ data := (91 % 256 :: longLE 2) ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ ([114 % 256] ++ longLE 0)) } : RSt).data.drop
        ({ data := (91 % 256 :: longLE 2) ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ ([114 % 256] ++ longLE 0)) } : RSt).pos =
        91 :: (longLE 2 ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ (114 :: (longLE 0 ++ [])))) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 91 _ hD (by omega)]
    simp only [hd1, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := sharedFS_body cfg g 1 (by simp [maxDepth]) ys hs1 he1 hne hat hnd hl hg hm { data := (91 % 256 :: longLE 2) ++ ((190 :: (longLE ys.length ++ ys.map aByte)) ++ ([114 % 256] ++ longLE 0)), pos := 1 } [] (by simp) rfl rfl
    erw [this]
    simp
    omega)






/-- **A shared frozenset of atoms.** As `SharedSetRoundTrip`, for a non-empty frozenset (`>` with `FLAG_REF`: 0xbe):
`marshal.dumps` writes `[`, the count 2, the frozenset with `FLAG_REF`, its count and its elements' bytes in ascending
order, then `TYPE_REF` and the index 0, and `marshal.loads` of those bytes reads a list whose two slots are the one
frozenset (the reader reserves the reference entry for it before reading its elements, as it does for `FLAG_REF`
frozensets). -/
def SharedFrozensetRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (xs : List Val), 3 ≤ version →
    h.get 0 = .list [some (.ref 1), some (.ref 1)] → h.get 1 = .frozenset xs →
    (∀ x ∈ xs, AtomB x) → (∀ x v, wcfg.audit x v = .pass) → (xs.length : Int) ≤ size32Max →
    (xs.map aByte).Pairwise (· < ·) → xs ≠ [] →
    wcfg.unique (.ref 0) = true → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack →
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → 2 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE 2) ++ ((190 :: (longLE xs.length ++ xs.map aByte)) ++ ([114 % 256] ++ longLE 0))) ∧
      loadsCore cfg ((91 % 256 :: longLE 2) ++ ((190 :: (longLE xs.length ++ xs.map aByte)) ++ ([114 % 256] ++ longLE 0))) =
        .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .frozenset xs])

theorem sharedFrozensetRoundTrip_proven : SharedFrozensetRoundTrip := by
  intro wcfg cfg h version ac xs hv h0 h1 hat hau hn hsort hne hu0 hu1 hst hs1 he1 hm
  have hnd : xs.Nodup := by
    exact List.Pairwise.of_map aByte (fun a b (h : aByte a < aByte b) heq => by subst heq; exact absurd h (Nat.lt_irrefl _)) hsort
  refine ⟨?_, sharedFS_reads cfg xs hs1 he1 hne hat hnd hn hm⟩
  have := shared_fset_writes wcfg h version ac xs hv h0 h1 hat hau hn hsort hu0 hu1 hst
  rw [this]

end PyLean.Pickle.Marshal
