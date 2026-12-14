import PyLean.Pickle.Marshal.ReaderContainers

/-!
# `r_object`: lists of atoms, and their round trip

`TYPE_LIST` (`[`) with a 32-bit count and `n` atoms reads one new list with those atoms in its slots
(marshal.c:1457-1470), and `marshal.loads (marshal.dumps l) = l` for such lists.
-/

namespace PyLean.Pickle.Marshal
open PyLean

theorem heap_lt_of_list (h : Heap) (a : Nat) (items : List (Option Val)) (hg : h.get a = .list items) :
    a < h.length := by
  refine Classical.byContradiction fun hn => ?_
  have : Heap.get h a = default := by
    have hn' : h.length ≤ a := by omega
    simp [Heap.get, List.getD, List.getElem?_eq_none hn']
  rw [this] at hg
  cases hg

theorem setSlot_list (a i : Nat) (x : Val) (s : RSt) (items : List (Option Val)) (hg : Heap.get s.heap a = .list items) :
    (setSlot a i x).run s = .ok ((), { s with heap := s.heap.set a (.list (items.set i (some x))) }) := by
  unfold setSlot getObj
  simp [hg]
  rfl

theorem fillSlots_atoms_list (cfg : Cfg) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) :
    ∀ (vs : List Val) (fuel i : Nat) (items : List (Option Val)) (s : RSt) (rest : List Nat),
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → vs.length + 2 ≤ fuel →
    s.data.drop s.pos = vs.map aByte ++ rest → Heap.get s.heap a = .list items →
    (fillSlots cfg fuel depth a "list" i vs.length).run s =
      .ok ((), { s with pos := s.pos + vs.length, heap := s.heap.set a (.list (fillT items i vs)) }) := by
  intro vs
  induction vs with
  | nil =>
    intro fuel i items s rest _ hf _ hg
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have := heap_set_self s.heap a _ (heap_lt_of_list s.heap a items hg) hg
    simp [fillSlots, fillT, this]
    rfl
  | cons v vs ih =>
    intro fuel i items s rest hat hf hs hg
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    obtain ⟨b, hb, hnn⟩ := hat v (by simp)
    have hv := atom_hv v b hb hnn
    have hs' : s.data.drop s.pos = aByte v :: (vs.map aByte ++ rest) := by simpa using hs
    have hr := rObject_atom cfg g depth hd s (aByte v) (vs.map aByte ++ rest) hs' v hv (by
      simp only [aByte]; omega)
    have hsl := setSlot_list a i v { s with pos := s.pos + 1 } items hg
    have hg2 : Heap.get ({ s with pos := s.pos + 1, heap := s.heap.set a (.list (items.set i (some v))) } : RSt).heap a =
        .list (items.set i (some v)) := heap_get_set _ _ _ (heap_lt_of_list s.heap a items hg)
    have hs2 : ({ s with pos := s.pos + 1, heap := s.heap.set a (.list (items.set i (some v))) } : RSt).data.drop
        ({ s with pos := s.pos + 1, heap := s.heap.set a (.list (items.set i (some v))) } : RSt).pos = vs.map aByte ++ rest := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs']
    have hih := ih (g + 1) (i + 1) (items.set i (some v))
      { s with pos := s.pos + 1, heap := s.heap.set a (.list (items.set i (some v))) } rest
      (fun w hw => hat w (by simp [hw])) (by simp at hf ⊢; omega) hs2 hg2
    unfold fillSlots
    simp only [List.length_cons]
    simp only [StateT.run_bind, hr]
    simp only [bind, Except.bind]
    change (setSlot a i v >>= fun _ => fillSlots cfg (g + 1) depth a "list" (i + 1) vs.length : RM Unit).run _ = _
    rw [StateT.run_bind, hsl]
    simp only [bind, Except.bind]
    erw [hih]
    simp [fillT, Nat.add_assoc]
    try omega

  


theorem listBody (cfg : Cfg) (fl : Bool) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h3 : vs.length ≤ cfg.maxSlots)
    (hl : (vs.length : Int) ≤ size32Max) (hf : vs.length + 3 ≤ fuel) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE vs.length ++ (vs.map aByte ++ rest)) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf fl v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg fuel depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4 + vs.length, heap := s.heap ++ [.list (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hlo : -(2 ^ 31) ≤ (vs.length : Int) ∧ (vs.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (vs.length : Int) "list" = (pure vs.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((vs.length : Int) < 0 ∨ (vs.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have hfs : vs.length + 2 ≤ fuel := by omega
  have hnm : ¬ vs.length > cfg.maxSlots := by omega
  have hdrop : ∀ (st : RSt), st.pos = s.pos + 4 → st.data = s.data → st.data.drop st.pos = vs.map aByte ++ rest := by
    intro st hp hd'
    have h4 : s.data.drop (s.pos + 4) = vs.map aByte ++ rest := by
      rw [← List.drop_drop, hs]; simp [longLE]
    rw [hp, hd']; exact h4
  have e1 := Reads.run_bind (rLong_reads (vs.length : Int) hlo.1 hlo.2)
    (fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf fl v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg fuel depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v))
    s (vs.map aByte ++ rest) hs
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  erw [e1]
  rw [hcs]
  have hp4 : (longLE vs.length).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  cases fl
  · have ha : (alloc (Obj.list (List.replicate vs.length none))).run { s with pos := s.pos + 4 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] }) := rfl
    have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
    have hfill := fillSlots_atoms_list cfg depth s.heap.length hd vs fuel 0 (List.replicate vs.length none)
      { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] } rest hat hfs
      (hdrop _ rfl rfl) (heap_get_append _ _)
    simp only [StateT.run_bind, hnm, ite_false]
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (fillSlots cfg fuel depth s.heap.length "list" 0 vs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rw [heap_set_append, fillT_replicate vs 0 rfl]
    simp [Nat.add_comm]
    try rfl
  · have ha : (alloc (Obj.list (List.replicate vs.length none))).run { s with pos := s.pos + 4 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] }) := rfl
    have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
    have hfill := fillSlots_atoms_list cfg depth s.heap.length hd vs fuel 0 (List.replicate vs.length none)
      { s with pos := s.pos + 4, refs := s.refs ++ [some (Val.ref s.heap.length)], heap := s.heap ++ [Obj.list (List.replicate vs.length none)] } rest hat hfs
      (hdrop _ rfl rfl) (heap_get_append _ _)
    simp only [StateT.run_bind, hnm, ite_false]
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (fillSlots cfg fuel depth s.heap.length "list" 0 vs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rw [heap_set_append, fillT_replicate vs 0 rfl]
    simp [Nat.add_comm]
    try rfl

theorem rObject_list (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 91 ∧ fl = false) ∨ (c = 219 ∧ fl = true)) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h3 : vs.length ≤ cfg.maxSlots)
    (hl : (vs.length : Int) ≤ size32Max) (hf : vs.length + 3 ≤ fuel) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: (longLE vs.length ++ (vs.map aByte ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + vs.length, heap := s.heap ++ [.list (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := listBody cfg false fuel (depth + 1) (by omega) vs hat h3 hl hf { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := listBody cfg true fuel (depth + 1) (by omega) vs hat h3 hl hf { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem roundtrip_list_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (vs : List Val)
    (hx : h.get a = .list (vs.map some)) (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48)
    (h3 : vs.length ≤ cfg.maxSlots) (hl : (vs.length : Int) ≤ size32Max) (version : Int) (ac : Bool)
    (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.list (vs.map some)]) := by
  have hat' : ∀ x ∈ vs.map some, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨v, hv', rfl⟩ := List.mem_map.mp hx'
    obtain ⟨b, hb, _⟩ := hat v hv'
    simp [hb]
  have hn : ((vs.map some).length : Int) ≤ size32Max := by simpa using hl
  obtain ⟨f, hf, hd⟩ := dumps_list_atoms wcfg h a (vs.map some) hx hat' hn version ac hst
  have hat2 : ∀ v ∈ vs, (atomByte (some v)).isSome := by
    intro v hv'; obtain ⟨b, hb, _⟩ := hat v hv'; simp [hb]
  rw [List.length_map, atomBytes_some vs hat2] at hd
  refine ⟨_, hd, ?_⟩
  have hmn : (4 * ((91 + f) :: (longLE vs.length ++ vs.map aByte)).length + 7) ≥ vs.length + 3 := by
    simp [longLE]; omega
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ (vs.length + 3) hmn (fun fuel hfu =>
      rObject_list cfg fuel 0 (by simp [maxDepth]) (91 + 0) false (Or.inl ⟨rfl, rfl⟩) vs hat h3 hl hfu
        { data := (91 + 0) :: (longLE vs.length ++ vs.map aByte) } [] (by simp))
  · exact loads_of_rObject_ge cfg _ _ _ (vs.length + 3) hmn (fun fuel hfu =>
      rObject_list cfg fuel 0 (by simp [maxDepth]) (91 + 128) true (Or.inr ⟨rfl, rfl⟩) vs hat h3 hl hfu
        { data := (91 + 128) :: (longLE vs.length ++ vs.map aByte) } [] (by simp))

/-- **Lists of atoms.** `TYPE_LIST` (`[`, or `0xdb` with `FLAG_REF`) with a 32-bit count `n` (any length within
`SIZE32_MAX` and the allocation cap) and `n` atoms reads one new list whose slots are those atoms, from any heap
and reference list, consuming `5 + n` bytes and registering the list exactly when `FLAG_REF` is set; and
`marshal.loads (marshal.dumps l) = l` for such a list at every version: the heap read is exactly the list, at
address `0`. -/
def ReaderLists : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 91 ∧ fl = false) ∨ (c = 219 ∧ fl = true)) → ∀ (vs : List Val),
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → vs.length ≤ cfg.maxSlots →
    (vs.length : Int) ≤ size32Max → vs.length + 3 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (longLE vs.length ++ (vs.map aByte ++ rest)) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + vs.length, heap := s.heap ++ [.list (vs.map some)],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (vs : List Val), h.get a = .list (vs.map some) →
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → vs.length ≤ cfg.maxSlots →
    (vs.length : Int) ≤ size32Max → ∀ (version : Int) (ac : Bool), 2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.list (vs.map some)]))

theorem readerLists_proven : ReaderLists :=
  ⟨fun cfg fuel depth hd c fl hc vs hat h3 hl hf s rest hs =>
     rObject_list cfg fuel depth hd c fl hc vs hat h3 hl hf s rest hs,
   fun wcfg cfg h a vs hx hat h3 hl version ac hst =>
     roundtrip_list_atoms wcfg cfg h a vs hx hat h3 hl version ac hst⟩

end PyLean.Pickle.Marshal
