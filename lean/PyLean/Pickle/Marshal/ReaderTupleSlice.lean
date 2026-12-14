import PyLean.Pickle.Marshal.ReaderFrozenDicts

/-!
# `r_object`: tuples with a 32-bit count, empty tuples, slices

`TYPE_TUPLE` (`(`) reads a 32-bit count where `TYPE_SMALL_TUPLE` reads a byte (marshal.c:1432-1459); a count of 0 is
the empty-tuple singleton (`_read_tuple`).  `TYPE_SLICE` (`:`) reserves a reference slot, reads three objects and
builds the slice (marshal.c:1745-1771).  Together with `ReaderContainers` this gives the round trip of every tuple
of atoms at every version.
-/
namespace PyLean.Pickle.Marshal
open PyLean

theorem readTuple_atoms (cfg : Cfg) (fl : Bool) (f depth : Nat) (hd : depth + 1 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h1 : 1 ≤ vs.length)
    (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 2 ≤ f) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = vs.map aByte ++ rest) :
    (readTuple cfg (f + 1) depth fl vs.length).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + vs.length, heap := s.heap ++ [.tuple (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  unfold readTuple
  have hne : vs.length ≠ 0 := by omega
  have hnm : ¬ vs.length > cfg.maxSlots := by omega
  simp only [hne, hnm, ite_false, if_false]
  cases fl
  · simp only [StateT.run_bind]
    have ha : (alloc (Obj.tuple (List.replicate vs.length none))).run s =
        .ok (.ref s.heap.length, { s with heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] }) := rfl
    erw [ha]
    simp only [bind, Except.bind]
    have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
    erw [hri]
    simp only [bind, Except.bind]
    have hfill := fillSlots_atoms cfg depth s.heap.length hd vs f 0 (List.replicate vs.length none)
      { s with refs := s.refs, heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] } rest hat hf
      hs (heap_get_append _ _)
    change (fillSlots cfg f depth s.heap.length "tuple" 0 vs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rw [heap_set_append, fillT_replicate vs 0 rfl]
    simp [Nat.add_comm]
    try rfl
  · simp only [StateT.run_bind]
    have ha : (alloc (Obj.tuple (List.replicate vs.length none))).run s =
        .ok (.ref s.heap.length, { s with heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] }) := rfl
    erw [ha]
    simp only [bind, Except.bind]
    have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
    erw [hri]
    simp only [bind, Except.bind]
    have hfill := fillSlots_atoms cfg depth s.heap.length hd vs f 0 (List.replicate vs.length none)
      { s with refs := s.refs ++ [some (Val.ref s.heap.length)], heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] } rest hat hf
      hs (heap_get_append _ _)
    change (fillSlots cfg f depth s.heap.length "tuple" 0 vs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rw [heap_set_append, fillT_replicate vs 0 rfl]
    simp [Nat.add_comm]
    try rfl

theorem tupleLBody (cfg : Cfg) (fl : Bool) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h1 : 1 ≤ vs.length)
    (h3 : vs.length ≤ cfg.maxSlots) (hl : (vs.length : Int) ≤ size32Max) (hf : vs.length + 3 ≤ fuel)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = longLE vs.length ++ (vs.map aByte ++ rest)) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "tuple") fun n => readTuple cfg fuel depth fl n : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4 + vs.length, heap := s.heap ++ [.tuple (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hlo : -(2 ^ 31) ≤ (vs.length : Int) ∧ (vs.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (vs.length : Int) "tuple" = (pure vs.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((vs.length : Int) < 0 ∨ (vs.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
  have hdrop : ({ s with pos := s.pos + 4 } : RSt).data.drop ({ s with pos := s.pos + 4 } : RSt).pos = vs.map aByte ++ rest := by
    show s.data.drop (s.pos + 4) = _
    rw [← List.drop_drop, hs]; simp [longLE]
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 s _ hs]
  simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  have hp4 : (longLE (vs.length : Int)).length = 4 := rfl
  simp only [hp4]
  erw [hbp]
  have := readTuple_atoms cfg fl f depth hd vs hat h1 h3 (by omega) { s with pos := s.pos + 4 } rest hdrop
  erw [this]

theorem rObject_tuple (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 40 ∧ fl = false) ∨ (c = 168 ∧ fl = true)) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h1 : 1 ≤ vs.length)
    (h3 : vs.length ≤ cfg.maxSlots) (hl : (vs.length : Int) ≤ size32Max) (hf : vs.length + 4 ≤ fuel)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = c :: (longLE vs.length ++ (vs.map aByte ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + vs.length, heap := s.heap ++ [.tuple (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE vs.length ++ (vs.map aByte ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := tupleLBody cfg false fuel (depth + 1) (by omega) vs hat h1 h3 hl (by omega) { s with pos := s.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := tupleLBody cfg true fuel (depth + 1) (by omega) vs hat h1 h3 hl (by omega) { s with pos := s.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem readTuple_empty (cfg : Cfg) (fl : Bool) (f depth : Nat) (s : RSt) :
    (readTuple cfg (f + 1) depth fl 0).run s =
      .ok (some .emptyTuple, { s with refs := if fl then s.refs ++ [some .emptyTuple] else s.refs }) := by
  unfold readTuple
  simp only [ite_true]
  cases fl <;> rfl

theorem rObject_stuple_empty (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 41 ∧ fl = false) ∨ (c = 169 ∧ fl = true)) (hf : 1 ≤ fuel) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: 0 :: rest) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some .emptyTuple,
      { s with pos := s.pos + 2, refs := if fl then s.refs ++ [some .emptyTuple] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = 0 :: rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  have e1 := rByte_run { s with pos := s.pos + 1 } 0 rest hs' (by omega)
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    change (rByte >>= fun n => readTuple cfg (f + 1) (depth + 1) false n : RM (Option Val)).run _ = _
    rw [StateT.run_bind, e1]
    simp only [bind, Except.bind]
    rw [readTuple_empty]
    try simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    change (rByte >>= fun n => readTuple cfg (f + 1) (depth + 1) true n : RM (Option Val)).run _ = _
    rw [StateT.run_bind, e1]
    simp only [bind, Except.bind]
    rw [readTuple_empty]
    try simp [Nat.add_assoc]

theorem rObject_ltuple_empty (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 40 ∧ fl = false) ∨ (c = 168 ∧ fl = true)) (hf : 1 ≤ fuel) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: (longLE 0 ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some .emptyTuple,
      { s with pos := s.pos + 5, refs := if fl then s.refs ++ [some .emptyTuple] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE 0 ++ rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  have hcs : checkSize ((0 : Nat) : Int) "tuple" = (pure 0 : RM Nat) := by
    unfold checkSize
    have h1 : ¬ (((0 : Nat) : Int) < 0 ∨ ((0 : Nat) : Int) > size32Max) := by
      simp only [size32Max]; omega
    simp only [h1, ite_false]
    simp
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
    rw [StateT.run_bind, rLong_reads ((0 : Nat) : Int) (by omega) (by omega) _ _ hs']
    simp only [bind, Except.bind]
    rw [hcs]
    erw [hbp]
    rw [readTuple_empty]
    simp [Nat.add_assoc]
    rfl
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
    rw [StateT.run_bind, rLong_reads ((0 : Nat) : Int) (by omega) (by omega) _ _ hs']
    simp only [bind, Except.bind]
    rw [hcs]
    erw [hbp]
    rw [readTuple_empty]
    simp [Nat.add_assoc]
    rfl

theorem roundtrip_tuple_large (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (vs : List Val)
    (hx : h.get a = .tuple (vs.map some)) (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48)
    (h1 : 1 ≤ vs.length) (h3 : vs.length ≤ cfg.maxSlots) (hl : (vs.length : Int) ≤ size32Max) (version : Int)
    (hna : ¬ (4 ≤ version ∧ vs.length < 256)) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.tuple (vs.map some)]) := by
  have hat' : ∀ x ∈ vs.map some, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨v, hv', rfl⟩ := List.mem_map.mp hx'
    obtain ⟨b, hb, _⟩ := hat v hv'
    simp [hb]
  have hn : ((vs.map some).length : Int) ≤ size32Max := by simpa using hl
  obtain ⟨f, hf, hd⟩ := dumps_tuple_atoms wcfg h a (vs.map some) hx hat' hn version ac hst
  have hat2 : ∀ v ∈ vs, (atomByte (some v)).isSome := by
    intro v hv'; obtain ⟨b, hb, _⟩ := hat v hv'; simp [hb]
  have hhead : tupleHeader version (vs.map some).length f = (40 + f) :: longLE vs.length := by
    unfold tupleHeader; simp only [List.length_map]; rw [if_neg hna]
  rw [hhead, atomBytes_some vs hat2] at hd
  refine ⟨_, hd, ?_⟩
  have hmn : (4 * ((40 + f) :: (longLE vs.length ++ vs.map aByte)).length + 7) ≥ vs.length + 4 := by
    simp [longLE]; omega
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ (vs.length + 4) hmn (fun fuel hfu =>
      rObject_tuple cfg fuel 0 (by simp [maxDepth]) (40 + 0) false (Or.inl ⟨rfl, rfl⟩) vs hat h1 h3 hl hfu
        { data := (40 + 0) :: (longLE vs.length ++ vs.map aByte) } [] (by simp))
  · exact loads_of_rObject_ge cfg _ _ _ (vs.length + 4) hmn (fun fuel hfu =>
      rObject_tuple cfg fuel 0 (by simp [maxDepth]) (40 + 128) true (Or.inr ⟨rfl, rfl⟩) vs hat h1 h3 hl hfu
        { data := (40 + 128) :: (longLE vs.length ++ vs.map aByte) } [] (by simp))

theorem roundtrip_tuple_empty (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (hx : h.get a = .tuple [])
    (version : Int) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.emptyTuple, []) := by
  have hn : (([] : List (Option Val)).length : Int) ≤ size32Max := by simp [size32Max]
  obtain ⟨f, hf, hd⟩ := dumps_tuple_atoms wcfg h a [] hx (by simp) hn version ac hst
  refine ⟨_, hd, ?_⟩
  unfold tupleHeader at hd ⊢
  by_cases hv : version ≥ 4 ∧ ([] : List (Option Val)).length < 256
  · simp only [hv, and_self, ite_true, atomBytes, List.filterMap_nil, List.append_nil] at hd ⊢
    rcases hf with rfl | rfl
    · exact loads_of_rObject_ge cfg _ _ _ 2 (by simp) (fun fuel hfu =>
        rObject_stuple_empty cfg fuel 0 (by simp [maxDepth]) (41 + 0) false (Or.inl ⟨rfl, rfl⟩) (by omega)
          { data := [41 + 0, 0] } [] (by simp))
    · exact loads_of_rObject_ge cfg _ _ _ 2 (by simp) (fun fuel hfu =>
        rObject_stuple_empty cfg fuel 0 (by simp [maxDepth]) (41 + 128) true (Or.inr ⟨rfl, rfl⟩) (by omega)
          { data := [41 + 128, 0] } [] (by simp))
  · simp only [hv, ite_false, atomBytes, List.filterMap_nil, List.append_nil] at hd ⊢
    rcases hf with rfl | rfl
    · exact loads_of_rObject_ge cfg _ _ _ 2 (by simp [longLE]) (fun fuel hfu =>
        rObject_ltuple_empty cfg fuel 0 (by simp [maxDepth]) (40 + 0) false (Or.inl ⟨rfl, rfl⟩) (by omega)
          { data := (40 + 0) :: longLE 0 } [] (by simp))
    · exact loads_of_rObject_ge cfg _ _ _ 2 (by simp [longLE]) (fun fuel hfu =>
        rObject_ltuple_empty cfg fuel 0 (by simp [maxDepth]) (40 + 128) true (Or.inr ⟨rfl, rfl⟩) (by omega)
          { data := (40 + 128) :: longLE 0 } [] (by simp))

theorem rObject_slice (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 58 ∧ fl = false) ∨ (c = 186 ∧ fl = true)) (x y z : Val)
    (hx : AtomB x) (hy : AtomB y) (hz : AtomB z) (hf : 4 ≤ fuel) (s : RSt) (rest : List Nat)
    (hr : s.refs.length < 0x7ffffffe)
    (hs : s.data.drop s.pos = c :: aByte x :: aByte y :: aByte z :: rest) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 4, heap := s.heap ++ [.slice x y z], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 1 := ⟨fuel - 1, by omega⟩
  obtain ⟨bx, hbx, hnx⟩ := hx
  obtain ⟨by', hby, hny⟩ := hy
  obtain ⟨bz, hbz, hnz⟩ := hz
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    erw [hbr, rRefReserve_false]
    simp only [bind, Except.bind]
    have hs1 : ({ s with pos := s.pos + 1, data := s.data } : RSt).data.drop ({ s with pos := s.pos + 1, data := s.data } : RSt).pos =
        aByte x :: aByte y :: aByte z :: rest := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs]
    have r1 := rObject_atom cfg g (depth + 1) (by omega) { s with pos := s.pos + 1, data := s.data } (aByte x) (aByte y :: aByte z :: rest) hs1 x
      (atom_hv x bx hbx hnx) (by simp only [aByte]; omega)
    have hs2 : ({ s with pos := s.pos + 1 + 1, data := s.data } : RSt).data.drop ({ s with pos := s.pos + 1 + 1, data := s.data } : RSt).pos =
        aByte y :: aByte z :: rest := by
      show s.data.drop (s.pos + 1 + 1) = _
      exact drop_succ_of _ _ _ hs1
    have r2 := rObject_atom cfg g (depth + 1) (by omega) { s with pos := s.pos + 1 + 1, data := s.data } (aByte y) (aByte z :: rest) hs2 y
      (atom_hv y by' hby hny) (by simp only [aByte]; omega)
    have hs3 : ({ s with pos := s.pos + 1 + 1 + 1, data := s.data } : RSt).data.drop ({ s with pos := s.pos + 1 + 1 + 1, data := s.data } : RSt).pos =
        aByte z :: rest := by
      show s.data.drop (s.pos + 1 + 1 + 1) = _
      exact drop_succ_of _ _ _ hs2
    have r3 := rObject_atom cfg g (depth + 1) (by omega) { s with pos := s.pos + 1 + 1 + 1, data := s.data } (aByte z) rest hs3 z
      (atom_hv z bz hbz hnz) (by simp only [aByte]; omega)
    erw [hbr, r1]
    simp only [bind, Except.bind]
    erw [hbr, r2]
    simp only [bind, Except.bind]
    erw [hbr, r3]
    simp only [bind, Except.bind]
    have ha : (alloc (Obj.slice x y z)).run { s with pos := s.pos + 1 + 1 + 1 + 1, data := s.data } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1 + 1 + 1 + 1, data := s.data, heap := s.heap ++ [Obj.slice x y z] }) := rfl
    erw [hbr, ha]
    simp only [bind, Except.bind]
    rw [rRefInsert_run]
    simp [Nat.add_assoc]
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    erw [hbr, rRefReserve_true { s with pos := s.pos + 1 } hr]
    simp only [bind, Except.bind]
    have hs1 : ({ s with pos := s.pos + 1, refs := s.refs ++ [none], data := s.data } : RSt).data.drop ({ s with pos := s.pos + 1, refs := s.refs ++ [none], data := s.data } : RSt).pos =
        aByte x :: aByte y :: aByte z :: rest := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs]
    have r1 := rObject_atom cfg g (depth + 1) (by omega) { s with pos := s.pos + 1, refs := s.refs ++ [none], data := s.data } (aByte x) (aByte y :: aByte z :: rest) hs1 x
      (atom_hv x bx hbx hnx) (by simp only [aByte]; omega)
    have hs2 : ({ s with pos := s.pos + 1 + 1, refs := s.refs ++ [none], data := s.data } : RSt).data.drop ({ s with pos := s.pos + 1 + 1, refs := s.refs ++ [none], data := s.data } : RSt).pos =
        aByte y :: aByte z :: rest := by
      show s.data.drop (s.pos + 1 + 1) = _
      exact drop_succ_of _ _ _ hs1
    have r2 := rObject_atom cfg g (depth + 1) (by omega) { s with pos := s.pos + 1 + 1, refs := s.refs ++ [none], data := s.data } (aByte y) (aByte z :: rest) hs2 y
      (atom_hv y by' hby hny) (by simp only [aByte]; omega)
    have hs3 : ({ s with pos := s.pos + 1 + 1 + 1, refs := s.refs ++ [none], data := s.data } : RSt).data.drop ({ s with pos := s.pos + 1 + 1 + 1, refs := s.refs ++ [none], data := s.data } : RSt).pos =
        aByte z :: rest := by
      show s.data.drop (s.pos + 1 + 1 + 1) = _
      exact drop_succ_of _ _ _ hs2
    have r3 := rObject_atom cfg g (depth + 1) (by omega) { s with pos := s.pos + 1 + 1 + 1, refs := s.refs ++ [none], data := s.data } (aByte z) rest hs3 z
      (atom_hv z bz hbz hnz) (by simp only [aByte]; omega)
    erw [hbr, r1]
    simp only [bind, Except.bind]
    erw [hbr, r2]
    simp only [bind, Except.bind]
    erw [hbr, r3]
    simp only [bind, Except.bind]
    have ha : (alloc (Obj.slice x y z)).run { s with pos := s.pos + 1 + 1 + 1 + 1, refs := s.refs ++ [none], data := s.data } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1 + 1 + 1 + 1, refs := s.refs ++ [none], data := s.data, heap := s.heap ++ [Obj.slice x y z] }) := rfl
    erw [hbr, ha]
    simp only [bind, Except.bind]
    rw [rRefInsert_run]
    simp [Nat.add_assoc]

theorem roundtrip_slice_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (x y z : Val)
    (hx : h.get a = .slice x y z) (hax : AtomB x) (hay : AtomB y) (haz : AtomB z) (version : Int) (hv : 5 ≤ version)
    (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.slice x y z]) := by
  obtain ⟨bx, hbx, hnx⟩ := hax
  obtain ⟨by', hby, hny⟩ := hay
  obtain ⟨bz, hbz, hnz⟩ := haz
  obtain ⟨f, hf, hd⟩ := dumps_slice_atoms wcfg h a x y z bx by' bz hx hbx hby hbz version hv ac hst
  have e1 : aByte x = bx % 256 := by simp [aByte, hbx]
  have e2 : aByte y = by' % 256 := by simp [aByte, hby]
  have e3 : aByte z = bz % 256 := by simp [aByte, hbz]
  refine ⟨_, hd, ?_⟩
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ 4 (by simp) (fun fuel hfu =>
      rObject_slice cfg fuel 0 (by simp [maxDepth]) (58 + 0) false (Or.inl ⟨rfl, rfl⟩) x y z ⟨bx, hbx, hnx⟩ ⟨by', hby, hny⟩ ⟨bz, hbz, hnz⟩ hfu
        { data := (58 + 0) :: [bx % 256, by' % 256, bz % 256] } [] (by simp) (by simp [e1, e2, e3]))
  · exact loads_of_rObject_ge cfg _ _ _ 4 (by simp) (fun fuel hfu =>
      rObject_slice cfg fuel 0 (by simp [maxDepth]) (58 + 128) true (Or.inr ⟨rfl, rfl⟩) x y z ⟨bx, hbx, hnx⟩ ⟨by', hby, hny⟩ ⟨bz, hbz, hnz⟩ hfu
        { data := (58 + 128) :: [bx % 256, by' % 256, bz % 256] } [] (by simp) (by simp [e1, e2, e3]))

/-- **Large tuples, empty tuples and slices of atoms.** `TYPE_TUPLE` (`(`, or `0xa8` with `FLAG_REF`) with a 32-bit
count `n` and `n` atoms reads one new tuple, consuming `5 + n` bytes; a count of 0 (with `(` or `)`, or their
`FLAG_REF` forms) reads the empty-tuple singleton, registered when `FLAG_REF` is set and allocating nothing.
`TYPE_SLICE` (`:`, or `0xba`) followed by three atoms (the reference slot reserved before them, so the reference
table must have room) reads one new slice of the three, consuming 4 bytes. And `marshal.loads (marshal.dumps v) = v`
at every version for a tuple of atoms that the writer does not write with `)` (every tuple below version 4, one of
256 or more items from version 4), for the empty tuple (which loads as the singleton, with an empty heap), and for a
slice of atoms from version 5. -/
def ReaderTupleSlice : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 40 ∧ fl = false) ∨ (c = 168 ∧ fl = true)) → ∀ (vs : List Val),
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → 1 ≤ vs.length → vs.length ≤ cfg.maxSlots →
    (vs.length : Int) ≤ size32Max → vs.length + 4 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (longLE vs.length ++ (vs.map aByte ++ rest)) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + vs.length, heap := s.heap ++ [.tuple (vs.map some)],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 41 ∧ fl = false) ∨ (c = 169 ∧ fl = true)) → 1 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: 0 :: rest →
    (rObject cfg (fuel + 1) depth).run s = .ok (some .emptyTuple,
      { s with pos := s.pos + 2, refs := if fl then s.refs ++ [some .emptyTuple] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 40 ∧ fl = false) ∨ (c = 168 ∧ fl = true)) → 1 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (longLE 0 ++ rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some .emptyTuple,
      { s with pos := s.pos + 5, refs := if fl then s.refs ++ [some .emptyTuple] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 58 ∧ fl = false) ∨ (c = 186 ∧ fl = true)) → ∀ (x y z : Val), AtomB x → AtomB y → AtomB z →
    4 ≤ fuel → ∀ (s : RSt) (rest : List Nat), s.refs.length < 0x7ffffffe →
    s.data.drop s.pos = c :: aByte x :: aByte y :: aByte z :: rest →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 4, heap := s.heap ++ [.slice x y z],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (vs : List Val), h.get a = .tuple (vs.map some) →
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → 1 ≤ vs.length → vs.length ≤ cfg.maxSlots →
    (vs.length : Int) ≤ size32Max → ∀ (version : Int), ¬ (4 ≤ version ∧ vs.length < 256) → ∀ (ac : Bool),
    2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.tuple (vs.map some)])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat), h.get a = .tuple [] → ∀ (version : Int) (ac : Bool),
    2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.emptyTuple, [])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (x y z : Val), h.get a = .slice x y z →
    AtomB x → AtomB y → AtomB z → ∀ (version : Int), 5 ≤ version → ∀ (ac : Bool), 2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.slice x y z]))

theorem readerTupleSlice_proven : ReaderTupleSlice :=
  ⟨fun cfg fuel depth hd c fl hc vs hat h1 h3 hl hf s rest hs =>
     rObject_tuple cfg fuel depth hd c fl hc vs hat h1 h3 hl hf s rest hs,
   fun cfg fuel depth hd c fl hc hf s rest hs => rObject_stuple_empty cfg fuel depth hd c fl hc hf s rest hs,
   fun cfg fuel depth hd c fl hc hf s rest hs => rObject_ltuple_empty cfg fuel depth hd c fl hc hf s rest hs,
   fun cfg fuel depth hd c fl hc x y z hx hy hz hf s rest hr hs =>
     rObject_slice cfg fuel depth hd c fl hc x y z hx hy hz hf s rest hr hs,
   fun wcfg cfg h a vs hx hat h1 h3 hl version hna ac hst =>
     roundtrip_tuple_large wcfg cfg h a vs hx hat h1 h3 hl version hna ac hst,
   fun wcfg cfg h a hx version ac hst => roundtrip_tuple_empty wcfg cfg h a hx version ac hst,
   fun wcfg cfg h a x y z hx hax hay haz version hv ac hst =>
     roundtrip_slice_atoms wcfg cfg h a x y z hx hax hay haz version hv ac hst⟩

end PyLean.Pickle.Marshal
