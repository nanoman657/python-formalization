import PyLean.Pickle.Marshal.NestedReader
import PyLean.Pickle.Marshal.ReaderDicts

/-!
# `TYPE_DICT` with atom keys and arbitrary values: the reader specification

`dictLoop` reads a key and a value, `PyDict_SetItem`s them and goes on until a `NULL`. For atom keys (distinct, so
`hashCk` and `pyEq` never find an equal key) and values that have reader specifications, `dictLoop_specs` walks
the loop and `dictSpec` composes the specification of the dict.
-/
namespace PyLean.Pickle.Marshal
open PyLean

/-- The bytes of the pairs of a dict: each key's byte and the bytes of its value. -/
def pairSer : List Val → List RSpec → List Nat
  | k :: ks, r :: rs => aByte k :: (r.ser ++ pairSer ks rs)
  | _, _ => []

def pairsOf : List Val → List Val → List (Val × Val)
  | k :: ks, v :: vs => (k, v) :: pairsOf ks vs
  | _, _ => []

theorem pairsOf_length : ∀ (ks vs : List Val), ks.length = vs.length → (pairsOf ks vs).length = ks.length
  | [], [], _ => rfl
  | k :: ks, v :: vs, h => by simp [pairsOf, pairsOf_length ks vs (by simpa using h)]
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

theorem dictLoop_specs (cfg : Cfg) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) (hs1 : 1 ≤ cfg.hashStack)
    (he1 : 1 ≤ cfg.eqStack) :
    ∀ (ks : List Val) (rs : List RSpec), ks.length = rs.length → (∀ k ∈ ks, AtomB k) →
    (∀ r ∈ rs, r.ok cfg) → (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) → ks.Nodup →
    ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (s : RSt) (rest : List Nat),
    (∀ p ∈ kvs0, IsAtom p.1) → (∀ k ∈ ks, ∀ q ∈ kvs0, q.1 ≠ k) → needSeq rs + 1 ≤ fuel →
    s.data.drop s.pos = pairSer ks rs ++ 48 :: rest → Heap.get s.heap a = .dict kvs0 → s.refs.length < 0x7ffffffe →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with pos := s.pos + (pairSer ks rs).length + 1, heap := (s.heap ++ layAll rs s.heap.length).set a (.dict (kvs0 ++ pairsOf ks (rootsAll rs s.heap.length))) }) := by
  intro ks
  induction ks with
  | nil =>
    intro rs hl _ _ _ _ fuel kvs0 s rest _ _ hf hs hg _
    have hrs : rs = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    subst hrs
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq] at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [pairSer] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, pairSer, layAll, rootsAll, pairsOf]
    simp only [bind, Except.bind]
    rfl
  | cons k ks ih =>
    intro rs hl hat hok hhg hnd fuel kvs0 s rest hkv hdis hf hs hg hR
    obtain ⟨r, rs', rfl⟩ : ∃ r rs', rs = r :: rs' := by
      cases rs with
      | nil => simp at hl
      | cons r rs' => exact ⟨r, rs', rfl⟩
    have hl' : ks.length = rs'.length := by simpa using hl
    have hr := hok r (by simp)
    have hrh := hhg r (by simp)
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    obtain ⟨bk, hbk, hnk⟩ := hat k (by simp)
    have hs0 : s.data.drop s.pos = aByte k :: (r.ser ++ pairSer ks rs' ++ 48 :: rest) := by
      simpa [pairSer, List.append_assoc] using hs
    have r1 := rObject_atom cfg g depth hd s (aByte k) (r.ser ++ pairSer ks rs' ++ 48 :: rest) hs0 k
      (atom_hv k bk hbk hnk) (by simp only [aByte]; omega)
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
        r.ser ++ (pairSer ks rs' ++ 48 :: rest) := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs0]; simp [List.append_assoc]
    have r2 := hr depth g { s with pos := s.pos + 1 } (pairSer ks rs' ++ 48 :: rest) hrh (by omega) hs1 hR
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hkA : IsAtom k := isAtom_of k ⟨bk, hbk, hnk⟩
    have hlt : a < s.heap.length := heap_lt_of_dict s.heap a kvs0 hg
    have hg1 : Heap.get (s.heap ++ r.lay s.heap.length) a = .dict kvs0 := by
      rw [heap_get_append_left _ _ _ hlt]; exact hg
    have hdn := dictSetItem_new (s.heap ++ r.lay s.heap.length) s.hashed (cfg.hashVal (s.heap ++ r.lay s.heap.length)) (hs' + 1) he' kvs0 k (r.root s.heap.length) hkA
      (fun q hq => ⟨hkv q hq, hdis k (by simp) q hq⟩)
    unfold dictLoop
    simp only [StateT.run_bind, r1]
    simp only [bind, Except.bind]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    erw [hbr, r2]
    simp only [bind, Except.bind]
    erw [hbr, hget]
    simp only [bind, Except.bind]
    rw [hg1]
    rw [hhs, hes]
    dsimp only
    rw [hdn]
    erw [hbr, hlp]
    simp only [bind, Except.bind]
    erw [hbr, setObj_run]
    simp only [bind, Except.bind]
    erw [hbr, modify_hashed_run]
    simp only [bind, Except.bind]
    have hs2 : ({ s with pos := s.pos + 1 + r.ser.length, heap := (s.heap ++ r.lay s.heap.length).set a (Obj.dict (kvs0 ++ [(k, r.root s.heap.length)])) } : RSt).data.drop
        ({ s with pos := s.pos + 1 + r.ser.length, heap := (s.heap ++ r.lay s.heap.length).set a (Obj.dict (kvs0 ++ [(k, r.root s.heap.length)])) } : RSt).pos =
        pairSer ks rs' ++ 48 :: rest := by
      show s.data.drop (s.pos + 1 + r.ser.length) = _
      have h1 : s.data.drop (s.pos + 1) = r.ser ++ (pairSer ks rs' ++ 48 :: rest) := hs1
      rw [← List.drop_drop, h1]
      simp
    have hlen2 : ((s.heap ++ r.lay s.heap.length).set a (Obj.dict (kvs0 ++ [(k, r.root s.heap.length)]))).length =
        s.heap.length + (r.lay s.heap.length).length := by simp
    have hg2 : Heap.get ((s.heap ++ r.lay s.heap.length).set a (Obj.dict (kvs0 ++ [(k, r.root s.heap.length)]))) a =
        .dict (kvs0 ++ [(k, r.root s.heap.length)]) := heap_get_set _ _ _ (by simp; omega)
    have hnd' := List.nodup_cons.mp hnd
    have ihh := ih rs' hl' (fun q hq => hat q (by simp [hq])) (fun q hq => hok q (by simp [hq]))
      (fun q hq => hhg q (by simp [hq])) hnd'.2 (g + 1) (kvs0 ++ [(k, r.root s.heap.length)])
      { s with pos := s.pos + 1 + r.ser.length, heap := (s.heap ++ r.lay s.heap.length).set a (Obj.dict (kvs0 ++ [(k, r.root s.heap.length)])) } rest
      (by
        intro p hp
        rcases List.mem_append.mp hp with h | h
        · exact hkv p h
        · rw [List.mem_singleton] at h; subst h; exact hkA)
      (by
        intro k' hk' q hq
        rcases List.mem_append.mp hq with h | h
        · exact hdis k' (by simp [hk']) q h
        · rw [List.mem_singleton] at h; subst h
          intro heq
          have heq' : k = k' := heq
          exact hnd'.1 (heq' ▸ hk'))
      (by simp [needSeq] at hf ⊢; omega) hs2 hg2 hR
    rw [ihh]
    have hset2 : ∀ (R : List Obj) (T1 T2 : Obj), ((s.heap ++ r.lay s.heap.length).set a T1 ++ R).set a T2 = (s.heap ++ r.lay s.heap.length ++ R).set a T2 := by
      intro R T1 T2
      have h1 : ((s.heap ++ r.lay s.heap.length).set a T1 ++ R).set a T2 =
          ((s.heap ++ r.lay s.heap.length).set a T1).set a T2 ++ R :=
        List.set_append_left a T2 (by simp; omega)
      have h2 : (s.heap ++ r.lay s.heap.length ++ R).set a T2 = (s.heap ++ r.lay s.heap.length).set a T2 ++ R :=
        List.set_append_left a T2 (by simp; omega)
      rw [h1, h2, List.set_set]
    simp only [hlen2, layAll, rootsAll, pairsOf, pairSer, List.length_append, List.length_cons, hset2]
    simp [List.append_assoc, Nat.add_assoc]
    omega

def dictSpec (ks : List Val) (rs : List RSpec) : RSpec :=
  ⟨123 :: (pairSer ks rs ++ [48]), fun b => [.dict (pairsOf ks (rootsAll rs (b + 1)))] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 2, hgtSeq rs + 2⟩

theorem dictSpec_ok (cfg : Cfg) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (ks : List Val) (rs : List RSpec)
    (hl : ks.length = rs.length) (hat : ∀ k ∈ ks, AtomB k) (hnd : ks.Nodup) (hok : ∀ r ∈ rs, r.ok cfg) :
    (dictSpec ks rs).ok cfg := by
  intro depth fuel s rest hd hn hst hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [dictSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [dictSpec] at hd; omega
  have hs' : s.data.drop s.pos = 123 :: (pairSer ks rs ++ 48 :: rest) := by simpa [dictSpec] using hst
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = pairSer ks rs ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  simp only [dictSpec] at hn
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  have hl2 := dictLoop_specs cfg (depth + 1) s.heap.length (by simp only [dictSpec] at hd; omega) hs1 he1 ks rs hl hat hok hhg hnd
    fuel [] { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest (by simp) (by simp) (by omega) hs1' (heap_get_append _ _) hR
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hl2]
  simp only [bind, Except.bind]
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll rs (s.heap.length + 1)).set s.heap.length (Obj.dict ([] ++ pairsOf ks (rootsAll rs (s.heap.length + 1)))) =
      s.heap ++ ([Obj.dict (pairsOf ks (rootsAll rs (s.heap.length + 1)))] ++ layAll rs (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add]
  rw [hset2]
  simp [dictSpec, Nat.add_assoc]
  show Except.ok _ = Except.ok _
  congr 3
  omega

theorem pairSer_length : ∀ (ks : List Val) (rs : List RSpec), ks.length = rs.length →
    (pairSer ks rs).length = ks.length + (sersAll rs).length
  | [], [], _ => by simp [pairSer, sersAll]
  | k :: ks, r :: rs, h => by
    have := pairSer_length ks rs (by simpa using h)
    simp only [pairSer, sersAll, List.map_cons, List.flatten_cons, List.length_append, List.length_cons] at this ⊢
    omega
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

end PyLean.Pickle.Marshal
