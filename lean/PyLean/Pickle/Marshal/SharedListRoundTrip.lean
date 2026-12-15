import PyLean.Pickle.Marshal.SharedRoundTrip
import PyLean.Pickle.Marshal.ReaderLists
namespace PyLean.Pickle.Marshal
open PyLean

theorem wObject_shared_first_gen (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g depth cstack a : Nat) (B : List Nat)
    (hi : isInternedStr h (.ref a) = false) (hm : marksIncomplete h (.ref a) = false)
    (hw : Writes (wComplexObject cfg h version ac (g + 1) (depth + 1) (cstack + 1) false (.ref a) 128) B)
    (hv : 3 ≤ version)
    (hu : cfg.unique (.ref a) = false) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack)
    (s : WSt) (t : List (Val × Nat)) (hs : s.table = some t) (hnt : tableGet t (.ref a) = none)
    (ht : t.length < 0x7fffffff) :
    (wObject cfg h version ac (g + 1 + 1) depth cstack false (some (.ref a))).run s =
      .ok ((), { s with table := some (t ++ [(.ref a, t.length)]), out := s.out ++ B }) := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hr : (wRef cfg h false version (.ref a)).run s = .ok (some 128, { s with table := some (t ++ [(.ref a, t.length)]) }) := by
    unfold wRef
    simp [hs, hnt, hu, hi, hm, show ¬ version < 3 by omega, bit31, show ¬ (t.length ≥ 0x7fffffff) by omega]
    rfl
  erw [hbr, hr]
  simp only [bind, Except.bind]
  exact hw _

theorem forM_atoms_writes' (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (sh : Bool) (xs : List (Option Val))
    (hx : ∀ x ∈ xs, (atomByte x).isSome) :
    Writes (xs.forM fun x => wObject cfg h version ac (fuel + 1) depth cstack sh x) (atomBytes xs) := by
  induction xs with
  | nil => exact Writes.pure
  | cons x xs ih =>
    obtain ⟨b, hb⟩ : ∃ b, atomByte x = some b := by
      have := hx x (by simp)
      cases hh : atomByte x with
      | none => simp [hh] at this
      | some b => exact ⟨b, rfl⟩
    have hw := wObject_atom_writes cfg h version ac fuel depth cstack hd hc sh x b hb
    have ih' := ih (fun y hy => hx y (by simp [hy]))
    have := hw.seq ih'
    refine Writes.congr (m := (do (wObject cfg h version ac (fuel + 1) depth cstack sh x); xs.forM _)) this ?_
    simp [atomBytes, hb]

theorem wList_shared_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (items : List (Option Val))
    (hx : h.get a = .list items) (hat : ∀ x ∈ items, (atomByte x).isSome)
    (hn : (items.length : Int) ≤ size32Max) (g d c : Nat) (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (g + 2) d c false (.ref a) 128)
      ((91 + 128) :: (longLE items.length ++ atomBytes items)) := by
  have hit := forM_atoms_writes' wcfg h version ac g d c hd hc false items hat
  rw [wComplexObject]
  simp only [hx]
  have := (wByte_writes (91 + 128)).seq ((wSize_writes items.length hn).seq hit)
  refine Writes.congr this ?_
  simp

theorem shared_nested_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (items : List (Option Val))
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 1), some (.ref 1)]) (h1 : h.get 1 = .list items) (hat : ∀ y ∈ items, (atomByte y).isSome)
    (hn : (items.length : Int) ≤ size32Max)
    (hu0 : wcfg.unique (.ref 0) = true) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 % 256 :: longLE 2) ++ (((91 + 128) % 256 :: (longLE items.length ++ atomBytes items)) ++ ([114 % 256] ++ longLE 0))) := by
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
  have hB := wList_shared_writes wcfg h version ac 1 items h1 hat hn (3 * wcfg.stack + 1) (0 + 1 + 1) (0 + 1 + 1) (by simp [maxDepth]) (by omega)
  have f1 := wObject_shared_first_gen wcfg h version ac (3 * wcfg.stack + 2) (0 + 1) (0 + 1) 1 _ hi1 hm1 hB hv hu1 (by simp [maxDepth])
    (by omega) { out := [91 % 256] ++ longLE 2, table := some ([] : List (Val × Nat)) } [] rfl rfl (by simp)
  have f2 := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 1 ⟨_, rfl⟩ hv hu1 (by simp [maxDepth])
    (by omega) hi1 { out := [91 % 256] ++ longLE 2 ++ ((91 + 128) :: (longLE items.length ++ atomBytes items)), table := some ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) }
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


theorem sharedN_second (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (o : Obj) (s2 : RSt) (rest : List Nat)
    (hs : s2.data.drop s2.pos = 114 :: (longLE 0 ++ rest)) (hr : s2.refs = [some (.ref 1)])
    (hH : s2.heap = [.list [some (.ref 1), none], o]) :
    (fillSlots cfg (g + 2) depth 0 "list" 1 1).run s2 =
      .ok ((), { s2 with pos := s2.pos + 5, heap := [.list [some (.ref 1), some (.ref 1)], o] }) := by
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

theorem sharedN_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (hl : (vs.length : Int) ≤ size32Max)
    (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 3 ≤ g + 1) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = (219 :: (longLE vs.length ++ vs.map aByte)) ++ (114 :: (longLE 0 ++ rest)))
    (hH : s.heap = [.list [none, none]]) (hr0 : s.refs = []) :
    (fillSlots cfg (g + 3) depth 0 "list" 0 2).run s =
      .ok ((), { s with pos := s.pos + (5 + vs.length) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .list (vs.map some)], refs := [some (.ref 1)] }) := by
  have r1 := rObject_list cfg (g + 1) depth hd 219 true (Or.inr ⟨rfl, rfl⟩) vs hat h3 hl hf s (114 :: (longLE 0 ++ rest)) (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hg1 : Heap.get (s.heap ++ [Obj.list (vs.map some)]) 0 = .list [none, none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + 5 + vs.length, refs := s.refs ++ [some (.ref 1)], heap := s.heap ++ [Obj.list (vs.map some)] } [none, none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  simp only [if_true]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  have hH2 : List.set (s.heap ++ [Obj.list (vs.map some)]) 0 (Obj.list ([none, none].set 0 (some (Val.ref 1)))) =
      [Obj.list [some (Val.ref 1), none], Obj.list (vs.map some)] := by rw [hH]; rfl
  rw [hH2]
  have hs2 : ({ data := s.data, pos := s.pos + 5 + vs.length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.list (vs.map some)], readable := s.readable, hashed := s.hashed } : RSt).data.drop ({ data := s.data, pos := s.pos + 5 + vs.length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.list (vs.map some)], readable := s.readable, hashed := s.hashed } : RSt).pos = 114 :: (longLE 0 ++ rest) := by
    show s.data.drop (s.pos + 5 + vs.length) = _
    rw [Nat.add_assoc, ← List.drop_drop, hs]
    have : (5 + vs.length) = (219 :: (longLE vs.length ++ vs.map aByte)).length := by simp [longLE]; omega
    rw [this, List.drop_left]
  have := sharedN_second cfg g depth (by omega) _ _ rest hs2 (by simp [hr0]) rfl
  rw [this]
  simp [hr0]
  omega

theorem sharedN_body (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (hl : (vs.length : Int) ≤ size32Max)
    (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 3 ≤ g + 1) (hm : 2 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE 2 ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ (114 :: (longLE 0 ++ rest)))) (hH : s.heap = []) (hr0 : s.refs = []) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref 0), { s with pos := s.pos + 4 + (5 + vs.length) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .list (vs.map some)], refs := [some (.ref 1)] }) := by
  have e1 := Reads.run_bind (rLong_reads (2 : Int) (by omega) (by omega))
    (fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v))
    s ((219 :: (longLE vs.length ++ vs.map aByte)) ++ (114 :: (longLE 0 ++ rest))) (by simpa using hs)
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
  have hfill := sharedN_fill cfg g depth hd vs hat hl h3 hf { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate 2 none)] } rest (by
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

theorem sharedN_reads (cfg : Cfg) (vs : List Val) (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48)
    (hl : (vs.length : Int) ≤ size32Max) (h3 : vs.length ≤ cfg.maxSlots) (hm : 2 ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0))) =
      .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .list (vs.map some)]) := by
  have hN : vs.length + 5 ≤ 4 * ((91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0))).length + 7 := by
    simp [longLE]
    omega
  exact loads_of_rObject_ge cfg _ _
    { data := (91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0)), pos := 4 + (5 + vs.length) + 5 + 1, refs := [some (.ref 1)], heap := [.list [some (.ref 1), some (.ref 1)], .list (vs.map some)] } (vs.length + 5) hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hg : vs.length + 3 ≤ g + 1 := by omega
    have hd1 : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hD : ({ data := (91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0)) } : RSt).data.drop
        ({ data := (91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0)) } : RSt).pos =
        91 :: (longLE 2 ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ (114 :: (longLE 0 ++ [])))) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 91 _ hD (by omega)]
    simp only [hd1, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := sharedN_body cfg g 1 (by simp [maxDepth]) vs hat hl h3 hg hm { data := (91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0)), pos := 1 } [] (by simp) rfl rfl
    erw [this]
    simp
    omega)




/-- **A shared list of atoms.** For a heap whose address 0 is a list of two items that are both address 1, a list of
atoms (`None`, `StopIteration`, `Ellipsis`, `False`, `True`; not `NULL`) of any length within the limits, written at
version 3 or later, with the outer list not shared and the inner list shared (a reference count above one), with
room for three C frames and the reader's allocation cap allowing both lists: `marshal.dumps` writes `[`, the count 2,
the inner list with `FLAG_REF` (`[` with the high bit, its count and atoms, which registers it as entry 0), then
`TYPE_REF` and the index 0; `marshal.loads` of those bytes reads an outer list whose two slots are the one inner list
(the same address, registered by `r_ref` before the inner list's items were read), in a heap of just the two lists. -/
def SharedListRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (vs : List Val), 3 ≤ version →
    h.get 0 = .list [some (.ref 1), some (.ref 1)] → h.get 1 = .list (vs.map some) →
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → (vs.length : Int) ≤ size32Max →
    wcfg.unique (.ref 0) = true → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack →
    vs.length ≤ cfg.maxSlots → 2 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0))) ∧
      loadsCore cfg ((91 % 256 :: longLE 2) ++ ((219 :: (longLE vs.length ++ vs.map aByte)) ++ ([114 % 256] ++ longLE 0))) =
        .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .list (vs.map some)])

theorem sharedListRoundTrip_proven : SharedListRoundTrip := by
  intro wcfg cfg h version ac vs hv h0 h1 hat hl hu0 hu1 hst h3 hm
  have hat2 : ∀ v ∈ vs, (atomByte (some v)).isSome := fun v hv' => by
    obtain ⟨b, hb, _⟩ := hat v hv'
    simp [hb]
  refine ⟨?_, sharedN_reads cfg vs hat hl h3 hm⟩
  have := shared_nested_writes wcfg h version ac (vs.map some) hv h0 h1
    (fun y hy => by
      obtain ⟨v, hv', rfl⟩ := List.mem_map.mp hy
      exact hat2 v hv')
    (by simpa using hl) hu0 hu1 hst
  rw [this, List.length_map, atomBytes_some vs hat2]

end PyLean.Pickle.Marshal
