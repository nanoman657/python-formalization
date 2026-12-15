import PyLean.Pickle.Marshal.SharedListRoundTrip
import PyLean.Pickle.Marshal.ReaderContainers
namespace PyLean.Pickle.Marshal
open PyLean

theorem wSTuple_shared_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (items : List (Option Val))
    (hx : h.get a = .tuple items) (hat : ∀ x ∈ items, (atomByte x).isSome)
    (hn : (items.length : Int) ≤ size32Max) (hshort : version ≥ 4 ∧ items.length < 256)
    (g d c : Nat) (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (g + 2) d c false (.ref a) 128)
      ((41 + 128) :: (items.length % 256 :: atomBytes items)) := by
  have hit := forM_atoms_writes' wcfg h version ac g d c hd hc false items hat
  rw [wComplexObject]
  simp only [hx]
  have hv' : (decide (version ≥ 4) && decide (items.length < 256)) = true := by simpa using hshort
  simp only [hv', ite_true]
  have := (wByte_writes (41 + 128)).seq ((wByte_writes items.length).seq hit)
  refine Writes.congr this ?_
  simp

theorem shared_stuple_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (items : List (Option Val))
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 1), some (.ref 1)]) (h1 : h.get 1 = .tuple items) (hat : ∀ y ∈ items, (atomByte y).isSome)
    (hn : (items.length : Int) ≤ size32Max) (hshort : version ≥ 4 ∧ items.length < 256)
    (hu0 : wcfg.unique (.ref 0) = true) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 % 256 :: longLE 2) ++ (((41 + 128) % 256 :: (items.length % 256 :: atomBytes items)) ++ ([114 % 256] ++ longLE 0))) := by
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
  have hB := wSTuple_shared_writes wcfg h version ac 1 items h1 hat hn hshort (3 * wcfg.stack + 1) (0 + 1 + 1) (0 + 1 + 1) (by simp [maxDepth]) (by omega)
  have f1 := wObject_shared_first_gen wcfg h version ac (3 * wcfg.stack + 2) (0 + 1) (0 + 1) 1 _ hi1 hm1 hB hv hu1 (by simp [maxDepth])
    (by omega) { out := [91 % 256] ++ longLE 2, table := some ([] : List (Val × Nat)) } [] rfl rfl (by simp)
  have f2 := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 1 ⟨_, rfl⟩ hv hu1 (by simp [maxDepth])
    (by omega) hi1 { out := [91 % 256] ++ longLE 2 ++ ((41 + 128) :: (items.length % 256 :: atomBytes items)), table := some ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) }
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


theorem sharedS_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (hl : (vs.length : Int) ≤ size32Max)
    (h1 : 1 ≤ vs.length) (h2 : vs.length < 256) (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 4 ≤ g + 1) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = (169 :: (vs.length :: vs.map aByte)) ++ (114 :: (longLE 0 ++ rest)))
    (hH : s.heap = [.list [none, none]]) (hr0 : s.refs = []) :
    (fillSlots cfg (g + 3) depth 0 "list" 0 2).run s =
      .ok ((), { s with pos := s.pos + (2 + vs.length) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .tuple (vs.map some)], refs := [some (.ref 1)] }) := by
  have r1 := rObject_smalltuple cfg (g + 1) depth hd 169 true (Or.inr ⟨rfl, rfl⟩) vs hat h1 h2 h3 hf s (114 :: (longLE 0 ++ rest)) (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hg1 : Heap.get (s.heap ++ [Obj.tuple (vs.map some)]) 0 = .list [none, none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + 2 + vs.length, refs := s.refs ++ [some (.ref 1)], heap := s.heap ++ [Obj.tuple (vs.map some)] } [none, none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  simp only [if_true]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  have hH2 : List.set (s.heap ++ [Obj.tuple (vs.map some)]) 0 (Obj.list ([none, none].set 0 (some (Val.ref 1)))) =
      [Obj.list [some (Val.ref 1), none], Obj.tuple (vs.map some)] := by rw [hH]; rfl
  rw [hH2]
  have hs2 : ({ data := s.data, pos := s.pos + 2 + vs.length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.tuple (vs.map some)], readable := s.readable, hashed := s.hashed } : RSt).data.drop ({ data := s.data, pos := s.pos + 2 + vs.length, refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.tuple (vs.map some)], readable := s.readable, hashed := s.hashed } : RSt).pos = 114 :: (longLE 0 ++ rest) := by
    show s.data.drop (s.pos + 2 + vs.length) = _
    rw [Nat.add_assoc, ← List.drop_drop, hs]
    have : (2 + vs.length) = (169 :: (vs.length :: vs.map aByte)).length := by simp [longLE]; omega
    rw [this, List.drop_left]
  have := sharedN_second cfg g depth (by omega) _ _ rest hs2 (by simp [hr0]) rfl
  rw [this]
  simp [hr0]
  omega

theorem sharedS_body (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (hl : (vs.length : Int) ≤ size32Max)
    (h1 : 1 ≤ vs.length) (h2 : vs.length < 256) (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 4 ≤ g + 1) (hm : 2 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE 2 ++ ((169 :: (vs.length :: vs.map aByte)) ++ (114 :: (longLE 0 ++ rest)))) (hH : s.heap = []) (hr0 : s.refs = []) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref 0), { s with pos := s.pos + 4 + (2 + vs.length) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .tuple (vs.map some)], refs := [some (.ref 1)] }) := by
  have e1 := Reads.run_bind (rLong_reads (2 : Int) (by omega) (by omega))
    (fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v))
    s ((169 :: (vs.length :: vs.map aByte)) ++ (114 :: (longLE 0 ++ rest))) (by simpa using hs)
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
  have hfill := sharedS_fill cfg g depth hd vs hat hl h1 h2 h3 hf { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate 2 none)] } rest (by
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

theorem sharedS_reads (cfg : Cfg) (vs : List Val) (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48)
    (hl : (vs.length : Int) ≤ size32Max) (h1 : 1 ≤ vs.length) (h2 : vs.length < 256) (h3 : vs.length ≤ cfg.maxSlots) (hm : 2 ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0))) =
      .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .tuple (vs.map some)]) := by
  have hN : vs.length + 6 ≤ 4 * ((91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0))).length + 7 := by
    simp [longLE]
    omega
  exact loads_of_rObject_ge cfg _ _
    { data := (91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0)), pos := 4 + (2 + vs.length) + 5 + 1, refs := [some (.ref 1)], heap := [.list [some (.ref 1), some (.ref 1)], .tuple (vs.map some)] } (vs.length + 6) hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hg : vs.length + 4 ≤ g + 1 := by omega
    have hd1 : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hD : ({ data := (91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0)) } : RSt).data.drop
        ({ data := (91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0)) } : RSt).pos =
        91 :: (longLE 2 ++ ((169 :: (vs.length :: vs.map aByte)) ++ (114 :: (longLE 0 ++ [])))) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 91 _ hD (by omega)]
    simp only [hd1, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := sharedS_body cfg g 1 (by simp [maxDepth]) vs hat hl h1 h2 h3 hg hm { data := (91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0)), pos := 1 } [] (by simp) rfl rfl
    erw [this]
    simp
    omega)





/-- **A shared tuple of atoms, short form.** As `SharedTupleRoundTrip`, for a tuple of 1 to 255 atoms written from
version 4 with `)` (`FLAG_REF` set, so 0xa9) and a one-byte count: `[`, the count 2, the tuple with `FLAG_REF`, then
`TYPE_REF` and the index 0; the reader reads the flagged small tuple (registered on allocation) and the second slot is
the same tuple. -/
def SharedShortTupleRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (vs : List Val), 3 ≤ version →
    (version ≥ 4 ∧ vs.length < 256) →
    h.get 0 = .list [some (.ref 1), some (.ref 1)] → h.get 1 = .tuple (vs.map some) →
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → 1 ≤ vs.length → (vs.length : Int) ≤ size32Max →
    wcfg.unique (.ref 0) = true → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack →
    vs.length ≤ cfg.maxSlots → 2 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0))) ∧
      loadsCore cfg ((91 % 256 :: longLE 2) ++ ((169 :: (vs.length :: vs.map aByte)) ++ ([114 % 256] ++ longLE 0))) =
        .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .tuple (vs.map some)])

theorem sharedShortTupleRoundTrip_proven : SharedShortTupleRoundTrip := by
  intro wcfg cfg h version ac vs hv hshort h0 h1 hat h1l hl hu0 hu1 hst h3 hm
  have hat2 : ∀ v ∈ vs, (atomByte (some v)).isSome := fun v hv' => by
    obtain ⟨b, hb, _⟩ := hat v hv'
    simp [hb]
  refine ⟨?_, sharedS_reads cfg vs hat hl h1l hshort.2 h3 hm⟩
  have := shared_stuple_writes wcfg h version ac (vs.map some) hv h0 h1
    (fun y hy => by
      obtain ⟨v, hv', rfl⟩ := List.mem_map.mp hy
      exact hat2 v hv')
    (by simpa using hl) (by simpa using hshort) hu0 hu1 hst
  rw [this, List.length_map, atomBytes_some vs hat2, Nat.mod_eq_of_lt hshort.2]

end PyLean.Pickle.Marshal
