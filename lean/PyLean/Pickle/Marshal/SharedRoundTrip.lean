import PyLean.Pickle.Marshal.NestedLeaves
namespace PyLean.Pickle.Marshal
open PyLean

theorem wObject_shared_first (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g depth cstack a : Nat) (x : Int)
    (hx : h.get a = .int x) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) (hv : 3 ≤ version)
    (hu : cfg.unique (.ref a) = false) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack)
    (s : WSt) (t : List (Val × Nat)) (hs : s.table = some t) (hnt : tableGet t (.ref a) = none)
    (ht : t.length < 0x7fffffff) :
    (wObject cfg h version ac (g + 1 + 1) depth cstack false (some (.ref a))).run s =
      .ok ((), { s with table := some (t ++ [(.ref a, t.length)]), out := s.out ++ intBytes x 128 }) := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hr : (wRef cfg h false version (.ref a)).run s = .ok (some 128, { s with table := some (t ++ [(.ref a, t.length)]) }) := by
    unfold wRef
    have hi : isInternedStr h (.ref a) = false := by simp [isInternedStr, hx]
    have hm : marksIncomplete h (.ref a) = false := by simp [marksIncomplete, hx]
    simp [hs, hnt, hu, hi, hm, show ¬ version < 3 by omega, bit31, show ¬ (t.length ≥ 0x7fffffff) by omega]
    rfl
  erw [hbr, hr]
  simp only [bind, Except.bind]
  have hw := wComplexObject_int cfg h a x hx version ac g (depth + 1) (cstack + 1) false 128 (by omega) hl
  exact hw _

theorem wObject_shared_second (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g depth cstack a : Nat)
    (hx : ∃ o, h.get a = o) (hv : 3 ≤ version)
    (hu : cfg.unique (.ref a) = false) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack)
    (hint : isInternedStr h (.ref a) = false)
    (s : WSt) (t : List (Val × Nat)) (hs : s.table = some t) (w : Nat) (hnt : tableGet t (.ref a) = some w)
    (hw : w < bit31) :
    (wObject cfg h version ac (g + 1) depth cstack false (some (.ref a))).run s =
      .ok ((), { s with out := s.out ++ ([114 % 256] ++ longLE w) }) := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hr : (wRef cfg h false version (.ref a)).run s = .ok (none, { s with out := s.out ++ ([114 % 256] ++ longLE w) }) := by
    unfold wRef
    simp [hs, hnt, hu, hint, show ¬ version < 3 by omega, show ¬ (w ≥ bit31) by omega]
    rw [wByte_writes 114 s]
    simp only [bind, Except.bind]
    rw [wLong_writes (w : Int) _]
    simp [List.append_assoc]
    rw [hs]
    rfl
  erw [hbr, hr]
  rfl

theorem shared_list_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (x : Int)
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 1), some (.ref 1)]) (h1 : h.get 1 = .int x)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max)
    (hu0 : wcfg.unique (.ref 0) = true) (hu1 : wcfg.unique (.ref 1) = false) (hst : 2 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0))) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  have hi1 : isInternedStr h (.ref 1) = false := by simp [isInternedStr, h1]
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
  have f1 := wObject_shared_first wcfg h version ac (3 * wcfg.stack + 2) (0 + 1) (0 + 1) 1 x h1 hl hv hu1 (by simp [maxDepth])
    (by omega) { out := [91 % 256] ++ longLE 2, table := some ([] : List (Val × Nat)) } [] rfl rfl (by simp)
  have f2 := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 1 ⟨_, rfl⟩ hv hu1 (by simp [maxDepth])
    (by omega) hi1 { out := [91 % 256] ++ longLE 2 ++ intBytes x 128, table := some ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) }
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

theorem shared_second (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (x : Int) (s2 : RSt) (rest : List Nat)
    (hs : s2.data.drop s2.pos = 114 :: (longLE 0 ++ rest)) (hr : s2.refs = [some (.ref 1)])
    (hH : s2.heap = [.list [some (.ref 1), none], .int x]) :
    (fillSlots cfg (g + 2) depth 0 "list" 1 1).run s2 =
      .ok ((), { s2 with pos := s2.pos + 5, heap := [.list [some (.ref 1), some (.ref 1)], .int x] }) := by
  have r := rObject_ref cfg g depth hd s2 0 (by omega) (by omega) rest (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hg : Heap.get s2.heap 0 = .list [some (.ref 1), none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 1 (.ref 1) { data := s2.data, pos := s2.pos + 5, refs := [some (.ref 1)], heap := s2.heap, readable := s2.readable, hashed := s2.hashed } [some (.ref 1), none] hg
  unfold fillSlots
  simp only [StateT.run_bind]
  simp [hr] at r
  rw [r]
  simp only [bind, Except.bind]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hH, hr]
  rfl

theorem shared_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (x : Int)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = intBytes x 128 ++ (114 :: (longLE 0 ++ rest)))
    (hH : s.heap = [.list [none, none]]) (hr0 : s.refs = []) :
    (fillSlots cfg (g + 3) depth 0 "list" 0 2).run s =
      .ok ((), { s with pos := s.pos + (intBytes x 128).length + 5, heap := [.list [some (.ref 1), some (.ref 1)], .int x], refs := [some (.ref 1)] }) := by
  have r1 := rObject_int cfg (g + 1) depth hd x true hl s (114 :: (longLE 0 ++ rest)) (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hg1 : Heap.get (s.heap ++ [Obj.int x]) 0 = .list [none, none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + (intBytes x 128).length, refs := s.refs ++ [some (.ref 1)], heap := s.heap ++ [Obj.int x] } [none, none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  simp only [if_true]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  have hH2 : List.set (s.heap ++ [Obj.int x]) 0 (Obj.list ([none, none].set 0 (some (Val.ref 1)))) =
      [Obj.list [some (Val.ref 1), none], Obj.int x] := by rw [hH]; rfl
  rw [hH2]
  have hs2 : ({ data := s.data, pos := s.pos + (intBytes x 128).length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.int x], readable := s.readable, hashed := s.hashed } : RSt).data.drop ({ data := s.data, pos := s.pos + (intBytes x 128).length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.int x], readable := s.readable, hashed := s.hashed } : RSt).pos = 114 :: (longLE 0 ++ rest) := by
    show s.data.drop (s.pos + (intBytes x 128).length) = _
    rw [← List.drop_drop, hs]; simp
  have := shared_second cfg g depth hd x _ rest hs2 (by simp [hr0]) rfl
  rw [this]
  simp [hr0]

theorem shared_list_body (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (x : Int)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) (hm : 2 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE 2 ++ (intBytes x 128 ++ (114 :: (longLE 0 ++ rest)))) (hH : s.heap = []) (hr0 : s.refs = []) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref 0), { s with pos := s.pos + 4 + (intBytes x 128).length + 5, heap := [.list [some (.ref 1), some (.ref 1)], .int x], refs := [some (.ref 1)] }) := by
  have e1 := Reads.run_bind (rLong_reads (2 : Int) (by omega) (by omega))
    (fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v))
    s (intBytes x 128 ++ (114 :: (longLE 0 ++ rest))) (by simpa using hs)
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
  have hfill := shared_fill cfg g depth hd x hl { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate 2 none)] } rest (by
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

theorem shared_list_reads (cfg : Cfg) (x : Int) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) (hm : 2 ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0))) =
      .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .int x]) := by
  have hlen : (intBytes x 128).length ≥ 1 := intBytes_ne x 128
  have hN : 4 ≤ 4 * ((91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0))).length + 7 := by
    simp [longLE]
  exact loads_of_rObject_ge cfg _ _
    { data := (91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0)), pos := 4 + (intBytes x 128).length + 5 + 1, refs := [some (.ref 1)], heap := [.list [some (.ref 1), some (.ref 1)], .int x] } 4 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hd1 : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hD : ({ data := (91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0)) } : RSt).data.drop
        ({ data := (91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0)) } : RSt).pos =
        91 :: (longLE 2 ++ (intBytes x 128 ++ (114 :: (longLE 0 ++ [])))) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 91 _ hD (by omega)]
    simp only [hd1, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := shared_list_body cfg g 1 (by simp [maxDepth]) x hl hm { data := (91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0)), pos := 1 } [] (by simp) rfl rfl
    erw [this]
    simp
    omega)

/-- **A shared object: the same int twice in a list.** For a heap whose address 0 is a list of two items that are both
the address 1, an int, written at a version of 3 or more (the versions with `FLAG_REF`), the list not shared (so no
`FLAG_REF` on it) and the int shared (`wcfg.unique` false for it, a reference count above one), with the int within
the size limit and the writer's C stack and the reader's allocation cap allowing two items: `marshal.dumps` writes
`[`, the count 2, the int with `FLAG_REF` set (registering it as entry 0 of the table) and then `TYPE_REF` (`r`) and
the entry's index, 0; and `marshal.loads` of those bytes reads the list whose two slots are the one int object (the
same address, the reference entry the `FLAG_REF` int registered), in a heap of just the list and that int. -/
def SharedRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (x : Int), 3 ≤ version →
    h.get 0 = .list [some (.ref 1), some (.ref 1)] → h.get 1 = .int x →
    ((b15 x.natAbs).length : Int) ≤ size32Max →
    wcfg.unique (.ref 0) = true → wcfg.unique (.ref 1) = false → 2 ≤ wcfg.stack → 2 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0))) ∧
      loadsCore cfg ((91 % 256 :: longLE 2) ++ (intBytes x 128 ++ ([114 % 256] ++ longLE 0))) =
        .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .int x])

theorem sharedRoundTrip_proven : SharedRoundTrip :=
  fun wcfg cfg h version ac x hv h0 h1 hl hu0 hu1 hst hm =>
    ⟨shared_list_writes wcfg h version ac x hv h0 h1 hl hu0 hu1 hst, shared_list_reads cfg x hl hm⟩

end PyLean.Pickle.Marshal
