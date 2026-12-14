import PyLean.Pickle.Marshal.RoundTrips
import PyLean.Pickle.Marshal.SetOrder

/-!
# `r_object`: tuples of atoms, and their round trip

`TYPE_SMALL_TUPLE` (`)`) with a one-byte count and `n` atoms reads one new tuple with those atoms in its slots
(`_read_tuple` and the item loop, marshal.c:1408-1426, :1432-1456), registered when `FLAG_REF` is set, and
`marshal.loads (marshal.dumps t) = t` for such tuples.
-/

namespace PyLean.Pickle.Marshal
open PyLean

theorem heap_lt_of_tuple (h : Heap) (a : Nat) (items : List (Option Val)) (hg : h.get a = .tuple items) :
    a < h.length := by
  refine Classical.byContradiction fun hn => ?_
  have : Heap.get h a = default := by
    have hn' : h.length ≤ a := by omega
    simp [Heap.get, List.getD, List.getElem?_eq_none hn']
  rw [this] at hg
  cases hg

theorem heap_get_set (h : Heap) (a : Nat) (o : Obj) (ha : a < h.length) : Heap.get (h.set a o) a = o := by
  simp [Heap.get, List.getD, ha]

theorem heap_set_self (h : Heap) (a : Nat) (o : Obj) (ha : a < h.length) (hg : Heap.get h a = o) : h.set a o = h := by
  simp [Heap.get, List.getD, ha] at hg
  rw [← hg]; simp

def fillT (items : List (Option Val)) (i : Nat) : List Val → List (Option Val)
  | [] => items
  | v :: vs => fillT (items.set i (some v)) (i + 1) vs

theorem atom_hv (v : Val) (b : Nat) (hb : atomByte (some v) = some b) (hnn : b ≠ 48) :
    (aByte v % 128 = 78 ∧ v = .none) ∨ (aByte v % 128 = 83 ∧ v = .stopIter) ∨ (aByte v % 128 = 46 ∧ v = .ellipsis) ∨
      (aByte v % 128 = 70 ∧ v = .false) ∨ (aByte v % 128 = 84 ∧ v = .true) := by
  cases v <;> simp [atomByte] at hb <;> subst hb <;> simp [aByte, atomByte]

theorem setSlot_tuple (a i : Nat) (x : Val) (s : RSt) (items : List (Option Val)) (hg : Heap.get s.heap a = .tuple items) :
    (setSlot a i x).run s = .ok ((), { s with heap := s.heap.set a (.tuple (items.set i (some x))) }) := by
  unfold setSlot getObj
  simp [hg]
  rfl

theorem fillSlots_atoms (cfg : Cfg) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) :
    ∀ (vs : List Val) (fuel i : Nat) (items : List (Option Val)) (s : RSt) (rest : List Nat),
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → vs.length + 2 ≤ fuel →
    s.data.drop s.pos = vs.map aByte ++ rest → Heap.get s.heap a = .tuple items →
    (fillSlots cfg fuel depth a "tuple" i vs.length).run s =
      .ok ((), { s with pos := s.pos + vs.length, heap := s.heap.set a (.tuple (fillT items i vs)) }) := by
  intro vs
  induction vs with
  | nil =>
    intro fuel i items s rest _ hf _ hg
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have := heap_set_self s.heap a _ (heap_lt_of_tuple s.heap a items hg) hg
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
    have hsl := setSlot_tuple a i v { s with pos := s.pos + 1 } items hg
    have hg2 : Heap.get ({ s with pos := s.pos + 1, heap := s.heap.set a (.tuple (items.set i (some v))) } : RSt).heap a =
        .tuple (items.set i (some v)) := heap_get_set _ _ _ (heap_lt_of_tuple s.heap a items hg)
    have hs2 : ({ s with pos := s.pos + 1, heap := s.heap.set a (.tuple (items.set i (some v))) } : RSt).data.drop
        ({ s with pos := s.pos + 1, heap := s.heap.set a (.tuple (items.set i (some v))) } : RSt).pos = vs.map aByte ++ rest := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs']
    have hih := ih (g + 1) (i + 1) (items.set i (some v))
      { s with pos := s.pos + 1, heap := s.heap.set a (.tuple (items.set i (some v))) } rest
      (fun w hw => hat w (by simp [hw])) (by simp at hf ⊢; omega) hs2 hg2
    unfold fillSlots
    simp only [List.length_cons]
    simp only [StateT.run_bind, hr]
    simp only [bind, Except.bind]
    change (setSlot a i v >>= fun _ => fillSlots cfg (g + 1) depth a "tuple" (i + 1) vs.length : RM Unit).run _ = _
    rw [StateT.run_bind, hsl]
    simp only [bind, Except.bind]
    erw [hih]
    simp [fillT, Nat.add_assoc]
    try omega

  

theorem fillT_replicate (vs : List Val) (i : Nat) (hi : i = 0) :
    fillT (List.replicate vs.length none) 0 vs = vs.map some := by
  have : ∀ (vs : List Val) (j : Nat) (pre : List (Option Val)), pre.length = j →
      fillT (pre ++ List.replicate vs.length none) j vs = pre ++ vs.map some := by
    intro vs
    induction vs with
    | nil => intro j pre _; simp [fillT]
    | cons v vs ih =>
      intro j pre hj
      simp only [List.length_cons, List.replicate_succ, fillT]
      have e : (pre ++ none :: List.replicate vs.length none).set j (some v) =
          (pre ++ [some v]) ++ List.replicate vs.length none := by
        rw [List.set_append_right _ _ (by omega)]
        simp [hj]
      rw [e, ih (j + 1) (pre ++ [some v]) (by simp [hj])]
      simp
  simpa using this vs 0 []

theorem heap_get_append (h : Heap) (o : Obj) : Heap.get (h ++ [o]) h.length = o := by
  simp [Heap.get, List.getD]

theorem heap_set_append (h : Heap) (o o' : Obj) : (h ++ [o]).set h.length o' = h ++ [o'] := by
  simp [List.set_append_right]

theorem tupleBody (cfg : Cfg) (fl : Bool) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h1 : 1 ≤ vs.length) (h2 : vs.length < 256)
    (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 4 ≤ fuel) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = vs.length :: (vs.map aByte ++ rest)) :
    (StateT.bind rByte fun n => readTuple cfg fuel depth fl n : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 1 + vs.length, heap := s.heap ++ [.tuple (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have e1 := rByte_run s vs.length (vs.map aByte ++ rest) hs (by omega)
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
  change (rByte >>= fun n => readTuple cfg (f + 1) depth fl n).run s = _
  rw [StateT.run_bind, e1]
  show (readTuple cfg (f + 1) depth fl vs.length).run { s with pos := s.pos + 1 } = _
  unfold readTuple
  have hne : vs.length ≠ 0 := by omega
  have hnm : ¬ vs.length > cfg.maxSlots := by omega
  simp only [hne, hnm, ite_false, if_false]
  have hat' := hat
  have hfs : vs.length + 2 ≤ f := by omega
  have hdrop : ∀ (st : RSt), st.pos = s.pos + 1 → st.data = s.data → st.data.drop st.pos = vs.map aByte ++ rest := by
    intro st hp hd'
    rw [hp, hd', drop_succ_of s _ _ hs]
  cases fl
  · simp only [StateT.run_bind]
    have ha : (alloc (Obj.tuple (List.replicate vs.length none))).run { s with pos := s.pos + 1 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] }) := rfl
    erw [ha]
    simp only [bind, Except.bind]
    have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
    erw [hri]
    simp only [bind, Except.bind]
    have hfill := fillSlots_atoms cfg depth s.heap.length hd vs f 0 (List.replicate vs.length none)
      { s with pos := s.pos + 1, refs := s.refs, heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] } rest hat hfs
      (hdrop _ rfl rfl) (heap_get_append _ _)
    change (fillSlots cfg f depth s.heap.length "tuple" 0 vs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rw [heap_set_append, fillT_replicate vs 0 rfl]
    simp [Nat.add_comm]
    try rfl
  · simp only [StateT.run_bind]
    have ha : (alloc (Obj.tuple (List.replicate vs.length none))).run { s with pos := s.pos + 1 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] }) := rfl
    erw [ha]
    simp only [bind, Except.bind]
    have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
    erw [hri]
    simp only [bind, Except.bind]
    have hfill := fillSlots_atoms cfg depth s.heap.length hd vs f 0 (List.replicate vs.length none)
      { s with pos := s.pos + 1, refs := s.refs ++ [some (Val.ref s.heap.length)], heap := s.heap ++ [Obj.tuple (List.replicate vs.length none)] } rest hat hfs
      (hdrop _ rfl rfl) (heap_get_append _ _)
    change (fillSlots cfg f depth s.heap.length "tuple" 0 vs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rw [heap_set_append, fillT_replicate vs 0 rfl]
    simp [Nat.add_comm]
    try rfl

theorem rObject_smalltuple (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 41 ∧ fl = false) ∨ (c = 169 ∧ fl = true)) (vs : List Val)
    (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) (h1 : 1 ≤ vs.length) (h2 : vs.length < 256)
    (h3 : vs.length ≤ cfg.maxSlots) (hf : vs.length + 4 ≤ fuel) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: vs.length :: (vs.map aByte ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 2 + vs.length, heap := s.heap ++ [.tuple (vs.map some)], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := tupleBody cfg false fuel (depth + 1) (by omega) vs hat h1 h2 h3 hf { s with pos := s.pos + 1 } rest (by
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
    have := tupleBody cfg true fuel (depth + 1) (by omega) vs hat h1 h2 h3 hf { s with pos := s.pos + 1 } rest (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem loads_of_rObject_ge (cfg : Cfg) (D : List Nat) (v : Val) (s' : RSt) (N : Nat)
    (hN : N ≤ 4 * D.length + 7)
    (h : ∀ fuel, N ≤ fuel → (rObject cfg (fuel + 1) 0).run { data := D } = .ok (some v, s')) :
    loadsCore cfg D = .ok (v, s'.heap) := by
  unfold loadsCore readObjectCore loadsFuel
  rw [show 4 * D.length + 8 = (4 * D.length + 7) + 1 by omega]
  simp only [StateT.run_bind]
  rw [h _ hN]
  rfl

theorem atomBytes_some (vs : List Val) (hat : ∀ v ∈ vs, (atomByte (some v)).isSome) :
    atomBytes (vs.map some) = vs.map aByte := by
  induction vs with
  | nil => simp [atomBytes]
  | cons v vs ih =>
    have h1 := hat v (by simp)
    obtain ⟨b, hb⟩ : ∃ b, atomByte (some v) = some b := by
      cases hh : atomByte (some v) with
      | none => simp [hh] at h1
      | some b => exact ⟨b, rfl⟩
    have := ih (fun w hw => hat w (by simp [hw]))
    simp only [List.map_cons, atomBytes, List.filterMap_cons, hb, Option.map_some, aByte, Option.getD_some] at this ⊢
    rw [this]

theorem roundtrip_tuple_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (vs : List Val)
    (hx : h.get a = .tuple (vs.map some)) (hat : ∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48)
    (h1 : 1 ≤ vs.length) (h2 : vs.length < 256) (h3 : vs.length ≤ cfg.maxSlots) (version : Int)
    (hv : 4 ≤ version) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.tuple (vs.map some)]) := by
  have hat' : ∀ x ∈ vs.map some, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨v, hv', rfl⟩ := List.mem_map.mp hx'
    obtain ⟨b, hb, _⟩ := hat v hv'
    simp [hb]
  have hn : ((vs.map some).length : Int) ≤ size32Max := by simp [size32Max]; omega
  obtain ⟨f, hf, hd⟩ := dumps_tuple_atoms wcfg h a (vs.map some) hx hat' hn version ac hst
  have hat2 : ∀ v ∈ vs, (atomByte (some v)).isSome := by
    intro v hv'; obtain ⟨b, hb, _⟩ := hat v hv'; simp [hb]
  have hhead : tupleHeader version (vs.map some).length f = [41 + f, vs.length] := by
    unfold tupleHeader; simp [h2, hv]
  rw [hhead, atomBytes_some vs hat2] at hd
  refine ⟨_, hd, ?_⟩
  have hmn : (4 * ((41 + f) :: vs.length :: vs.map aByte).length + 7) ≥ vs.length + 4 := by simp; omega
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ (vs.length + 4) hmn (fun fuel hfu =>
      rObject_smalltuple cfg fuel 0 (by simp [maxDepth]) (41 + 0) false (Or.inl ⟨rfl, rfl⟩) vs hat h1 h2 h3 hfu
        { data := (41 + 0) :: vs.length :: vs.map aByte } [] (by simp))
  · exact loads_of_rObject_ge cfg _ _ _ (vs.length + 4) hmn (fun fuel hfu =>
      rObject_smalltuple cfg fuel 0 (by simp [maxDepth]) (41 + 128) true (Or.inr ⟨rfl, rfl⟩) vs hat h1 h2 h3 hfu
        { data := (41 + 128) :: vs.length :: vs.map aByte } [] (by simp))

/-- **Tuples of atoms.** `TYPE_SMALL_TUPLE` (`)`, or `0xa9` with `FLAG_REF`) with a one-byte count `n` (1 to 255,
within the reader's allocation cap) and `n` atoms (`None`, `StopIteration`, `Ellipsis`, `False`, `True`: not `NULL`)
reads one new tuple whose slots are those atoms, from any heap and reference list, consuming `2 + n` bytes and
registering the tuple exactly when `FLAG_REF` is set; and `marshal.loads (marshal.dumps t) = t` for such a tuple at
version 4 or later: the heap read is exactly the tuple, at address `0`. -/
def ReaderTuples : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 41 ∧ fl = false) ∨ (c = 169 ∧ fl = true)) → ∀ (vs : List Val),
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → 1 ≤ vs.length → vs.length < 256 →
    vs.length ≤ cfg.maxSlots → vs.length + 4 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: vs.length :: (vs.map aByte ++ rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 2 + vs.length, heap := s.heap ++ [.tuple (vs.map some)],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (vs : List Val), h.get a = .tuple (vs.map some) →
    (∀ v ∈ vs, ∃ b, atomByte (some v) = some b ∧ b ≠ 48) → 1 ≤ vs.length → vs.length < 256 →
    vs.length ≤ cfg.maxSlots → ∀ (version : Int), 4 ≤ version → ∀ (ac : Bool), 2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.tuple (vs.map some)]))

theorem readerTuples_proven : ReaderTuples :=
  ⟨fun cfg fuel depth hd c fl hc vs hat h1 h2 h3 hf s rest hs =>
     rObject_smalltuple cfg fuel depth hd c fl hc vs hat h1 h2 h3 hf s rest hs,
   fun wcfg cfg h a vs hx hat h1 h2 h3 version hv ac hst =>
     roundtrip_tuple_atoms wcfg cfg h a vs hx hat h1 h2 h3 version hv ac hst⟩

end PyLean.Pickle.Marshal
