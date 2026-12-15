import PyLean.Pickle.Marshal.HashErrs
import PyLean.Pickle.Marshal.ReaderLists

/-!
# `r_object`: dicts of atoms, and their round trip

`TYPE_DICT` (`{`, or `0xfb` with `FLAG_REF`) allocates an empty dict, registers it, and loops: read a key, read a
value, `PyDict_SetItem`, until a `NULL` (`0`) ends the loop (marshal.c:1488-1537).  For atom keys and values (the
singleton constants, which are not `NULL`) with distinct keys, `PyDict_SetItem` hashes the key and finds no equal
key (`hashCk_atom`, `pyEq_atoms`), so every pair is appended (`dictSetItem_new`); `dictLoop_atoms` walks the loop
over every number of pairs.
-/
namespace PyLean.Pickle.Marshal
open PyLean

/-- The atoms the reader can build without allocating (not `NULL`). -/
def IsAtom (v : Val) : Prop := v = .none ∨ v = .stopIter ∨ v = .ellipsis ∨ v = .false ∨ v = .true

theorem hashCk_atom (h : Heap) (hc : List Nat) (f : Nat) (path : List Nat) (v : Val) (hv : IsAtom v) :
    hashCk h hc f path v = .ok hc := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [hashCk]

theorem pyEq_atoms (h : Heap) (f : Nat) (a b : Val) (ha : IsAtom a) (hb : IsAtom b) (hne : a ≠ b) :
    pyEq h (f + 1) a b = .ok false := by
  rcases ha with rfl | rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl | rfl <;>
    first | exact absurd rfl hne | (simp [pyEq, numOf, numEq, realEq, tupleItems]; done) | skip

theorem dictGo_new (h : Heap) (hv : Val → Nat) (es : Nat) (k v : Val) (hk : IsAtom k) :
    ∀ kvs : List (Val × Val), (∀ p ∈ kvs, IsAtom p.1 ∧ p.1 ≠ k) →
      dictSetItem.go h hv (es + 1) k v kvs = .ok (kvs ++ [(k, v)])
  | [], _ => by simp [dictSetItem.go]
  | (k', v') :: rest, hp => by
    have h1 := hp (k', v') (by simp)
    have h2 : keyEq hv h (es + 1) k' k = .ok false :=
      keyEq_false hv h _ k' k h1.2 (pyEq_atoms h es k' k h1.1 hk h1.2)
    unfold dictSetItem.go
    rw [h2]
    simp only [bind, Except.bind]
    rw [dictGo_new h hv es k v hk rest (fun p hpm => hp p (by simp [hpm]))]
    rfl

theorem dictSetItem_new (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat)
    (kvs : List (Val × Val)) (k v : Val) (hk : IsAtom k)
    (hp : ∀ p ∈ kvs, IsAtom p.1 ∧ p.1 ≠ k) :
    dictSetItem h hd hv hs (es + 1) kvs k v = .ok (kvs ++ [(k, v)], hd) := by
  unfold dictSetItem
  rw [hashCk_atom h (cacheOf h ++ hd) hs [] k hk]
  simp only [bind, Except.bind]
  rw [dictGo_new h hv es k v hk kvs hp]
  simp
  rfl


/-- An atom the reader builds from one byte: not `NULL`. -/
def AtomB (v : Val) : Prop := ∃ b, atomByte (some v) = some b ∧ b ≠ 48

theorem isAtom_of (v : Val) (h : AtomB v) : IsAtom v := by
  obtain ⟨b, hb, _⟩ := h
  cases v <;> simp [atomByte] at hb ⊢ <;> simp [IsAtom]

def pairBytes (ps : List (Val × Val)) : List Nat := ps.flatMap fun (k, v) => [aByte k, aByte v]

theorem heap_lt_of_dict (h : Heap) (a : Nat) (kvs : List (Val × Val)) (hg : Heap.get h a = .dict kvs) :
    a < h.length := by
  refine Classical.byContradiction fun hn => ?_
  have : Heap.get h a = default := by
    have hn' : h.length ≤ a := by omega
    simp [Heap.get, List.getD, List.getElem?_eq_none hn']
  rw [this] at hg
  cases hg

theorem setObj_run (a : Nat) (o : Obj) (s : RSt) :
    (setObj a o).run s = .ok ((), { s with heap := s.heap.set a o }) := rfl

theorem modify_hashed_run (c : List Nat) (st : RSt) :
    (modify fun s : RSt => { s with hashed := c } : RM Unit).run st = .ok ((), { st with hashed := c }) := rfl

theorem dictLoop_atoms (cfg : Cfg) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) (hs1 : 1 ≤ cfg.hashStack)
    (he1 : 1 ≤ cfg.eqStack) :
    ∀ (ps : List (Val × Val)) (fuel : Nat) (kvs0 : List (Val × Val)) (s : RSt) (rest : List Nat),
    (∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) → (∀ p ∈ kvs0, IsAtom p.1) →
    (ps.map Prod.fst).Nodup → (∀ p ∈ ps, ∀ q ∈ kvs0, q.1 ≠ p.1) → ps.length + 2 ≤ fuel →
    s.data.drop s.pos = pairBytes ps ++ 48 :: rest → Heap.get s.heap a = .dict kvs0 →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with pos := s.pos + 2 * ps.length + 1, heap := s.heap.set a (.dict (kvs0 ++ ps)) }) := by
  intro ps
  induction ps with
  | nil =>
    intro fuel kvs0 s rest _ _ _ _ hf hs hg
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [pairBytes] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, pairBytes]
    simp only [bind, Except.bind]
    rfl
  | cons p ps ih =>
    intro fuel kvs0 s rest hat hkv hnd hdis hf hs hg
    obtain ⟨k, v⟩ := p
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp at hf; omega⟩
    obtain ⟨hk, hv⟩ := hat (k, v) (by simp)
    obtain ⟨bk, hbk, hnk⟩ := hk
    obtain ⟨bv, hbv, hnv⟩ := hv
    have hs0 : s.data.drop s.pos = aByte k :: aByte v :: (pairBytes ps ++ 48 :: rest) := by
      simpa [pairBytes] using hs
    have r1 := rObject_atom cfg g depth hd s (aByte k) (aByte v :: (pairBytes ps ++ 48 :: rest)) hs0 k
      (atom_hv k bk hbk hnk) (by simp only [aByte]; omega)
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
        aByte v :: (pairBytes ps ++ 48 :: rest) := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs0]
    have r2 := rObject_atom cfg g depth hd { s with pos := s.pos + 1 } (aByte v) (pairBytes ps ++ 48 :: rest) hs1 v
      (atom_hv v bv hbv hnv) (by simp only [aByte]; omega)
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hkA : IsAtom k := isAtom_of k ⟨bk, hbk, hnk⟩
    have hdn := dictSetItem_new s.heap s.hashed (cfg.hashVal s.heap) (hs' + 1) he' kvs0 k v hkA (fun q hq => ⟨hkv q hq, hdis (k, v) (by simp) q hq⟩)
    unfold dictLoop
    simp only [StateT.run_bind, r1]
    simp only [bind, Except.bind]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    erw [hbr, r2]
    simp only [bind, Except.bind]
    erw [hbr, hget]
    simp only [bind, Except.bind]
    rw [hg]
    rw [hhs, hes]
    dsimp only
    rw [hdn]
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    erw [hbr, hlp]
    simp only [bind, Except.bind]
    erw [hbr, setObj_run]
    simp only [bind, Except.bind]
    erw [hbr, modify_hashed_run]
    simp only [bind, Except.bind]
    have hg2 : Heap.get (s.heap.set a (Obj.dict (kvs0 ++ [(k, v)]))) a = .dict (kvs0 ++ [(k, v)]) :=
      heap_get_set _ _ _ (heap_lt_of_dict s.heap a kvs0 hg)
    have hs2 : ({ s with pos := s.pos + 1 + 1, heap := s.heap.set a (Obj.dict (kvs0 ++ [(k, v)])) } : RSt).data.drop
        ({ s with pos := s.pos + 1 + 1, heap := s.heap.set a (Obj.dict (kvs0 ++ [(k, v)])) } : RSt).pos =
        pairBytes ps ++ 48 :: rest := by
      show s.data.drop (s.pos + 1 + 1) = _
      exact drop_succ_of _ _ _ hs1
    have hnd' := List.nodup_cons.mp (show (k :: ps.map Prod.fst).Nodup from hnd)
    have ihh := ih (g + 1 + 0) (kvs0 ++ [(k, v)]) { s with pos := s.pos + 1 + 1, heap := s.heap.set a (Obj.dict (kvs0 ++ [(k, v)])) } rest
      (fun p hp => hat p (by simp [hp])) (by
        intro p hp
        rcases List.mem_append.mp hp with h | h
        · exact hkv p h
        · rw [List.mem_singleton] at h; subst h; exact hkA)
      hnd'.2
      (by
        intro p hp q hq
        rcases List.mem_append.mp hq with h | h
        · exact hdis p (by simp [hp]) q h
        · rw [List.mem_singleton] at h; subst h
          intro heq
          exact hnd'.1 (List.mem_map.mpr ⟨p, hp, heq.symm⟩))
      (by simp only [List.length_cons] at hf ⊢; omega) hs2 hg2
    have e1 : g + 1 + 0 = g + 1 := rfl
    rw [e1] at ihh
    rw [ihh]
    simp only [List.set_set, List.append_assoc, List.length_cons, List.singleton_append]
    congr 2
    simp only [RSt.mk.injEq, and_true, true_and]
    omega


theorem rObject_dict (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 123 ∧ fl = false) ∨ (c = 251 ∧ fl = true)) (ps : List (Val × Val))
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hnd : (ps.map Prod.fst).Nodup) (hf : ps.length + 2 ≤ fuel)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = c :: (pairBytes ps ++ 48 :: rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 2 * ps.length + 2, heap := s.heap ++ [.dict ps], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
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
    have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
    have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
    have hl := dictLoop_atoms cfg (depth + 1) s.heap.length (by omega) hs1 he1 ps fuel []
      { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest hat (by simp) hnd (by simp) hf hs' (heap_get_append _ _)
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [heap_set_append]
    have hp : s.pos + (1 + (2 * ps.length + 1)) = s.pos + 2 * ps.length + 2 := by omega
    simp [Nat.add_assoc]
    try rw [hp]
    try rfl
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
        .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
    have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
    have hl := dictLoop_atoms cfg (depth + 1) s.heap.length (by omega) hs1 he1 ps fuel []
      { s with pos := s.pos + 1, refs := s.refs ++ [some (Val.ref s.heap.length)], heap := s.heap ++ [Obj.dict []] } rest hat (by simp) hnd (by simp) hf hs' (heap_get_append _ _)
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [heap_set_append]
    have hp : s.pos + (1 + (2 * ps.length + 1)) = s.pos + 2 * ps.length + 2 := by omega
    simp [Nat.add_assoc]
    try rw [hp]
    try rfl

theorem atomBytes_pairItems (kvs : List (Val × Val)) (hat : ∀ p ∈ kvs, AtomB p.1 ∧ AtomB p.2) :
    atomBytes (pairItems kvs) = pairBytes kvs := by
  induction kvs with
  | nil => simp [atomBytes, pairItems, pairBytes]
  | cons p kvs ih =>
    obtain ⟨k, v⟩ := p
    obtain ⟨⟨bk, hbk, _⟩, ⟨bv, hbv, _⟩⟩ := hat (k, v) (by simp)
    have ih' := ih (fun q hq => hat q (by simp [hq]))
    have e : pairItems ((k, v) :: kvs) = some k :: some v :: pairItems kvs := by simp [pairItems]
    have e2 : pairBytes ((k, v) :: kvs) = aByte k :: aByte v :: pairBytes kvs := by simp [pairBytes]
    rw [e, e2]
    have h1 : atomBytes (some k :: some v :: pairItems kvs) = aByte k :: aByte v :: atomBytes (pairItems kvs) := by
      simp [atomBytes, aByte, hbk, hbv]
    rw [h1, ih']

theorem pairBytes_length (kvs : List (Val × Val)) : (pairBytes kvs).length = 2 * kvs.length := by
  induction kvs with
  | nil => simp [pairBytes]
  | cons p kvs ih =>
    have e : pairBytes (p :: kvs) = aByte p.1 :: aByte p.2 :: pairBytes kvs := by simp [pairBytes]
    rw [e]; simp [ih]; omega

theorem roundtrip_dict_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (kvs : List (Val × Val))
    (hx : h.get a = .dict kvs) (hat : ∀ p ∈ kvs, AtomB p.1 ∧ AtomB p.2) (hnd : (kvs.map Prod.fst).Nodup)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (version : Int) (ac : Bool) (hst : 2 ≤ wcfg.stack) :
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.dict kvs]) := by
  have hat' : ∀ x ∈ pairItems kvs, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨p, hp, hxe⟩ : ∃ p ∈ kvs, x = some p.1 ∨ x = some p.2 := by
      unfold pairItems at hx'
      obtain ⟨⟨k, v⟩, hp, hm⟩ := List.mem_flatMap.mp hx'
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      exact ⟨(k, v), hp, hm⟩
    obtain ⟨⟨b1, hb1, _⟩, ⟨b2, hb2, _⟩⟩ := hat p hp
    rcases hxe with rfl | rfl <;> simp [*]
  obtain ⟨f, hf, hd⟩ := dumps_dict_atoms wcfg h a kvs hx hat' version ac hst
  rw [atomBytes_pairItems kvs hat] at hd
  refine ⟨_, hd, ?_⟩
  have hmn : (4 * ((123 + f) :: (pairBytes kvs ++ [48])).length + 7) ≥ kvs.length + 2 := by
    have := pairBytes_length kvs
    simp; omega
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ (kvs.length + 2) hmn (fun fuel hfu =>
      rObject_dict cfg fuel 0 (by simp [maxDepth]) (123 + 0) false (Or.inl ⟨rfl, rfl⟩) kvs hs1 he1 hat hnd hfu
        { data := (123 + 0) :: (pairBytes kvs ++ [48]) } [] (by simp))
  · exact loads_of_rObject_ge cfg _ _ _ (kvs.length + 2) hmn (fun fuel hfu =>
      rObject_dict cfg fuel 0 (by simp [maxDepth]) (123 + 128) true (Or.inr ⟨rfl, rfl⟩) kvs hs1 he1 hat hnd hfu
        { data := (123 + 128) :: (pairBytes kvs ++ [48]) } [] (by simp))


/-- **Dicts of atoms.** `TYPE_DICT` (`{`, or `0xfb` with `FLAG_REF`) followed by `n` pairs of atoms with pairwise
distinct keys and the `NULL` terminator reads one new dict holding those pairs in order, from any heap and
reference list, consuming `2 n + 2` bytes and registering the dict exactly when `FLAG_REF` is set (the hash and
comparison stack depths must allow one frame); and `marshal.loads (marshal.dumps d) = d` for such a dict at every
version: the heap read is exactly the dict, at address `0`. -/
def ReaderDicts : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 123 ∧ fl = false) ∨ (c = 251 ∧ fl = true)) → ∀ (ps : List (Val × Val)),
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → (∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) → (ps.map Prod.fst).Nodup →
    ps.length + 2 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (pairBytes ps ++ 48 :: rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 2 * ps.length + 2, heap := s.heap ++ [.dict ps],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (kvs : List (Val × Val)), h.get a = .dict kvs →
    (∀ p ∈ kvs, AtomB p.1 ∧ AtomB p.2) → (kvs.map Prod.fst).Nodup → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
    ∀ (version : Int) (ac : Bool), 2 ≤ wcfg.stack →
    ∃ D, dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.dict kvs]))

theorem readerDicts_proven : ReaderDicts :=
  ⟨fun cfg fuel depth hd c fl hc ps hs1 he1 hat hnd hf s rest hs =>
     rObject_dict cfg fuel depth hd c fl hc ps hs1 he1 hat hnd hf s rest hs,
   fun wcfg cfg h a kvs hx hat hnd hs1 he1 version ac hst =>
     roundtrip_dict_atoms wcfg cfg h a kvs hx hat hnd hs1 he1 version ac hst⟩

end PyLean.Pickle.Marshal
