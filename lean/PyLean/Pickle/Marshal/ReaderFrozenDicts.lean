import PyLean.Pickle.Marshal.ReaderStr

/-!
# `r_object`: frozendicts of atoms, and their round trip

`TYPE_FROZENDICT` (`}`) runs the dict loop of `TYPE_DICT` on a scratch dict and then makes a frozendict from it
(marshal.c:1488-1537); see `ReaderDicts` for the loop.
-/
namespace PyLean.Pickle.Marshal
open PyLean

theorem rObject_frozendict (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 125 ∧ fl = false) ∨ (c = 253 ∧ fl = true)) (ps : List (Val × Val))
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hnd : (ps.map Prod.fst).Nodup) (hf : ps.length + 2 ≤ fuel)
    (s : RSt) (rest : List Nat) (hr : s.refs.length < 0x7ffffffe)
    (hs : s.data.drop s.pos = c :: (pairBytes ps ++ 48 :: rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref (s.heap.length + 1)),
      { s with pos := s.pos + 2 * ps.length + 2, heap := s.heap ++ [.dict ps, .frozendict ps],
               refs := if fl then s.refs ++ [some (.ref (s.heap.length + 1))] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = pairBytes ps ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have hga : ∀ st : RSt, st.heap = s.heap ++ [Obj.dict ps] → (getObj s.heap.length).run st = .ok (Obj.dict ps, st) := by
      intro st hst
      show Except.ok ((st.heap.get s.heap.length), st) = _
      rw [hst, heap_get_append]
    have hl := dictLoop_atoms cfg (depth + 1) s.heap.length (by omega) hs1 he1 ps fuel []
      { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest hat (by simp) hnd (by simp) hf hs' (heap_get_append _ _)
    have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, rRefReserve_false]
    simp only [bind, Except.bind]
    change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => (getObj s.heap.length >>= fun x => match x with
      | Obj.dict kvs => (alloc (Obj.frozendict kvs) >>= fun f => some <$> rRefInsert f 0 false)
      | x => pure (some (Val.ref s.heap.length))) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [heap_set_append]
    erw [hbr, hga _ (by simp)]
    simp only [bind, Except.bind]
    have haf : (alloc (Obj.frozendict ps)).run { s with pos := s.pos + 1 + 2 * ps.length + 1, heap := s.heap ++ [Obj.dict ps] } =
        .ok (.ref (s.heap.length + 1), { s with pos := s.pos + 1 + 2 * ps.length + 1, heap := s.heap ++ [Obj.dict ps, Obj.frozendict ps] }) := by
      show Except.ok _ = _
      simp [alloc]
    erw [hbr, haf]
    simp only [bind, Except.bind]
    rw [rRefInsert_run]
    simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have hga : ∀ st : RSt, st.heap = s.heap ++ [Obj.dict ps] → (getObj s.heap.length).run st = .ok (Obj.dict ps, st) := by
      intro st hst
      show Except.ok ((st.heap.get s.heap.length), st) = _
      rw [hst, heap_get_append]
    have hl := dictLoop_atoms cfg (depth + 1) s.heap.length (by omega) hs1 he1 ps fuel []
      { s with pos := s.pos + 1, refs := s.refs ++ [none], heap := s.heap ++ [Obj.dict []] } rest hat (by simp) hnd (by simp) hf hs' (heap_get_append _ _)
    have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, rRefReserve_true { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } hr]
    simp only [bind, Except.bind]
    change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => (getObj s.heap.length >>= fun x => match x with
      | Obj.dict kvs => (alloc (Obj.frozendict kvs) >>= fun f => some <$> rRefInsert f s.refs.length true)
      | x => pure (some (Val.ref s.heap.length))) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [heap_set_append]
    erw [hbr, hga _ (by simp)]
    simp only [bind, Except.bind]
    have haf : (alloc (Obj.frozendict ps)).run { s with pos := s.pos + 1 + 2 * ps.length + 1, refs := s.refs ++ [none], heap := s.heap ++ [Obj.dict ps] } =
        .ok (.ref (s.heap.length + 1), { s with pos := s.pos + 1 + 2 * ps.length + 1, refs := s.refs ++ [none], heap := s.heap ++ [Obj.dict ps, Obj.frozendict ps] }) := by
      show Except.ok _ = _
      simp [alloc]
    erw [hbr, haf]
    simp only [bind, Except.bind]
    rw [rRefInsert_run]
    simp [Nat.add_assoc]
    try omega

theorem roundtrip_frozendict_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (kvs : List (Val × Val))
    (hx : h.get a = .frozendict kvs) (hat : ∀ p ∈ kvs, AtomB p.1 ∧ AtomB p.2) (hnd : (kvs.map Prod.fst).Nodup)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (version : Int) (hv : 6 ≤ version) (ac : Bool)
    (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 1, [.dict kvs, .frozendict kvs]) := by
  have hat' : ∀ x ∈ pairItems kvs, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨p, hp, hxe⟩ : ∃ p ∈ kvs, x = some p.1 ∨ x = some p.2 := by
      unfold pairItems at hx'
      obtain ⟨⟨k, v⟩, hp, hm⟩ := List.mem_flatMap.mp hx'
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      exact ⟨(k, v), hp, hm⟩
    obtain ⟨⟨b1, hb1, _⟩, ⟨b2, hb2, _⟩⟩ := hat p hp
    rcases hxe with rfl | rfl <;> simp [*]
  obtain ⟨f, hf, hd⟩ := dumps_frozendict_atoms wcfg h a kvs hx hat' version hv ac hst
  rw [atomBytes_pairItems kvs hat] at hd
  refine ⟨_, hd, ?_⟩
  have hmn : (4 * ((125 + f) :: (pairBytes kvs ++ [48])).length + 7) ≥ kvs.length + 2 := by
    have := pairBytes_length kvs
    simp; omega
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ (kvs.length + 2) hmn (fun fuel hfu =>
      rObject_frozendict cfg fuel 0 (by simp [maxDepth]) (125 + 0) false (Or.inl ⟨rfl, rfl⟩) kvs hs1 he1 hat hnd hfu
        { data := (125 + 0) :: (pairBytes kvs ++ [48]) } [] (by simp) (by simp))
  · exact loads_of_rObject_ge cfg _ _ _ (kvs.length + 2) hmn (fun fuel hfu =>
      rObject_frozendict cfg fuel 0 (by simp [maxDepth]) (125 + 128) true (Or.inr ⟨rfl, rfl⟩) kvs hs1 he1 hat hnd hfu
        { data := (125 + 128) :: (pairBytes kvs ++ [48]) } [] (by simp) (by simp))

/-- **Frozendicts of atoms.** `TYPE_FROZENDICT` (`}`, or `0xfd` with `FLAG_REF`) followed by `n` pairs of atoms with
pairwise distinct keys and the `NULL` terminator builds the dict as for `TYPE_DICT` and then a new frozendict with
its items (`PyFrozenDict_New`), consuming `2 n + 2` bytes; the reference slot reserved before the items is filled
with the frozendict, not the dict. The scratch dict stays on the heap at the address before the frozendict. And
`marshal.loads (marshal.dumps d) = d` for such a frozendict at version 6 or later: the heap read is the scratch dict
at address `0` and the frozendict at address `1`, which is the result. -/
def ReaderFrozenDicts : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 125 ∧ fl = false) ∨ (c = 253 ∧ fl = true)) → ∀ (ps : List (Val × Val)),
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → (∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) → (ps.map Prod.fst).Nodup →
    ps.length + 2 ≤ fuel → ∀ (s : RSt) (rest : List Nat), s.refs.length < 0x7ffffffe →
    s.data.drop s.pos = c :: (pairBytes ps ++ 48 :: rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref (s.heap.length + 1)),
      { s with pos := s.pos + 2 * ps.length + 2, heap := s.heap ++ [.dict ps, .frozendict ps],
               refs := if fl then s.refs ++ [some (.ref (s.heap.length + 1))] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (kvs : List (Val × Val)), h.get a = .frozendict kvs →
    (∀ p ∈ kvs, AtomB p.1 ∧ AtomB p.2) → (kvs.map Prod.fst).Nodup → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
    ∀ (version : Int), 6 ≤ version → ∀ (ac : Bool), 2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧
      loadsCore cfg D = .ok (.ref 1, [.dict kvs, .frozendict kvs]))

theorem readerFrozenDicts_proven : ReaderFrozenDicts :=
  ⟨fun cfg fuel depth hd c fl hc ps hs1 he1 hat hnd hf s rest hr hs =>
     rObject_frozendict cfg fuel depth hd c fl hc ps hs1 he1 hat hnd hf s rest hr hs,
   fun wcfg cfg h a kvs hx hat hnd hs1 he1 version hv ac hst =>
     roundtrip_frozendict_atoms wcfg cfg h a kvs hx hat hnd hs1 he1 version hv ac hst⟩

end PyLean.Pickle.Marshal
