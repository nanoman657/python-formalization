import PyLean.Pickle.Marshal.ReaderDicts
import PyLean.Pickle.Marshal.SetOrder

/-!
# `r_object`: sets and frozensets of atoms, and their round trip

`TYPE_SET` (`<`) and `TYPE_FROZENSET` (`>`) read a 32-bit count `n`, allocate an empty set, register it, and read
`n` elements, each added with `PySet_Add` (marshal.c:1535-1590).  For atoms with pairwise distinct values,
`PySet_Add` hashes the element and finds no equal one (`hashCk_atom`, `pyEq_atoms`), so every element is appended
(`setAdd_new`); `setLoop_atoms` walks the counted loop.  The writer emits the elements in ascending byte order, so
the round trip is up to order: the set read is a permutation of the one written.
-/
namespace PyLean.Pickle.Marshal
open PyLean

theorem anyM_false (hv : Val → Nat) (h : Heap) (es : Nat) (k : Val) :
    ∀ xs : List Val, (∀ x ∈ xs, keyEq hv h (es + 1) x k = .ok false) →
      xs.anyM (fun x => keyEq hv h (es + 1) x k) = .ok false
  | [], _ => rfl
  | x :: xs, hp => by
    rw [List.anyM_cons, hp x (by simp)]
    simp only [bind, Except.bind]
    exact anyM_false hv h es k xs (fun y hy => hp y (by simp [hy]))

theorem setAdd_new (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat) (xs : List Val) (k : Val)
    (hk : IsAtom k) (hp : ∀ x ∈ xs, IsAtom x ∧ x ≠ k) :
    setAdd h hd hv hs (es + 1) xs k = .ok (xs ++ [k], hd) := by
  unfold setAdd
  rw [hashCk_atom h (cacheOf h ++ hd) hs [] k hk]
  simp only []
  rw [anyM_false hv h es k xs (fun x hx =>
    keyEq_false hv h _ x k (hp x hx).2 (pyEq_atoms h es x k (hp x hx).1 hk (hp x hx).2))]
  rfl


theorem heap_lt_of_ne (h : Heap) (a : Nat) (o : Obj) (hne : o ≠ default) (hg : Heap.get h a = o) : a < h.length := by
  refine Classical.byContradiction fun hn => ?_
  have : Heap.get h a = default := by
    have hn' : h.length ≤ a := by omega
    simp [Heap.get, List.getD, List.getElem?_eq_none hn']
  exact hne (hg.symm.trans this)

theorem setLoop_atoms (cfg : Cfg) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) (hs1 : 1 ≤ cfg.hashStack)
    (he1 : 1 ≤ cfg.eqStack) (mk : List Val → Obj) (hmk : (∀ l, mk l = .set l) ∨ (∀ l, mk l = .frozenset l)) :
    ∀ (ys : List Val) (fuel : Nat) (xs0 : List Val) (s : RSt) (rest : List Nat),
    (∀ y ∈ ys, AtomB y) → (∀ x ∈ xs0, IsAtom x) → ys.Nodup → (∀ y ∈ ys, ∀ x ∈ xs0, x ≠ y) →
    ys.length + 1 ≤ fuel → s.data.drop s.pos = ys.map aByte ++ rest → Heap.get s.heap a = mk xs0 →
    (setLoop cfg fuel depth a ys.length).run s =
      .ok ((), { s with pos := s.pos + ys.length, heap := s.heap.set a (mk (xs0 ++ ys)) }) := by
  have hne : ∀ l, mk l ≠ default := by
    intro l hh; rcases hmk with h | h <;> rw [h] at hh <;> cases hh
  intro ys
  induction ys with
  | nil =>
    intro fuel xs0 s rest _ _ _ _ hf hs hg
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp at hf; omega⟩
    unfold setLoop
    simp only [List.length_nil, List.append_nil, Nat.add_zero]
    rw [heap_set_self s.heap a _ (heap_lt_of_ne _ a _ (hne xs0) hg) hg]
    rfl
  | cons y ys ih =>
    intro fuel xs0 s rest hat hkv hnd hdis hf hs hg
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp at hf; omega⟩
    obtain ⟨bk, hbk, hnk⟩ := hat y (by simp)
    have hs0 : s.data.drop s.pos = aByte y :: (ys.map aByte ++ rest) := by simpa using hs
    have r1 := rObject_atom cfg g depth hd s (aByte y) (ys.map aByte ++ rest) hs0 y
      (atom_hv y bk hbk hnk) (by simp only [aByte]; omega)
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hkA : IsAtom y := isAtom_of y ⟨bk, hbk, hnk⟩
    have hdn := setAdd_new s.heap s.hashed (cfg.hashVal s.heap) (hs' + 1) he' xs0 y hkA (fun x hx => ⟨hkv x hx, hdis y (by simp) x hx⟩)
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    unfold setLoop
    simp only [List.length_cons, StateT.run_bind, r1]
    simp only [bind, Except.bind]
    erw [hbr, hget]
    simp only [bind, Except.bind]
    rw [hg, hhs, hes]
    have hg2 : Heap.get (s.heap.set a (mk (xs0 ++ [y]))) a = mk (xs0 ++ [y]) :=
      heap_get_set _ _ _ (heap_lt_of_ne _ a _ (hne xs0) hg)
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
        ys.map aByte ++ rest := by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs0]
    have hnd' := List.nodup_cons.mp hnd
    have hkeep : ∀ ps : RSt, ∀ r, (ps.pos = s.pos + 1 ∧ ps.data = s.data) → ps.data.drop ps.pos = r → s.data.drop (s.pos + 1) = r := by
      intro ps r h1 h2; rw [← h1.1, ← h1.2]; exact h2
    have ihh := ih (g + 1) (xs0 ++ [y]) { s with pos := s.pos + 1, heap := s.heap.set a (mk (xs0 ++ [y])) } rest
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
          exact hnd'.1 (heq ▸ hp))
      (by simp only [List.length_cons] at hf ⊢; omega) hs1 hg2
    have fin : ∀ (st : RSt), st = { s with pos := s.pos + 1, heap := s.heap.set a (mk (xs0 ++ [y])) } →
        (setLoop cfg (g + 1) depth a ys.length).run st =
          .ok ((), { s with pos := s.pos + (ys.length + 1), heap := s.heap.set a (mk (xs0 ++ y :: ys)) }) := by
      intro st hst
      subst hst
      rw [ihh]
      simp only [List.set_set, List.append_assoc, List.singleton_append]
      congr 2
      simp only [RSt.mk.injEq, and_true, true_and]
      omega
    rcases hmk with hm | hm
    · rw [hm xs0]
      dsimp only
      rw [hdn]
      erw [hbr, hlp]
      simp only [bind, Except.bind]
      erw [hbr, setObj_run]
      simp only [bind, Except.bind]
      erw [hbr, modify_hashed_run]
      simp only [bind, Except.bind]
      exact fin _ (by simp [hm])
    · rw [hm xs0]
      dsimp only
      rw [hdn]
      erw [hbr, hlp]
      simp only [bind, Except.bind]
      erw [hbr, setObj_run]
      simp only [bind, Except.bind]
      erw [hbr, modify_hashed_run]
      simp only [bind, Except.bind]
      exact fin _ (by simp [hm])


theorem setBodyRun (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (fl : Bool) (ys : List Val)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (hf : ys.length + 1 ≤ fuel)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = longLE ys.length ++ (ys.map aByte ++ rest)) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "set") fun n =>
      StateT.bind (alloc (Obj.set [])) fun v => StateT.bind (rRefIf fl v) fun v =>
        match v with
        | Val.ref a => StateT.bind (setLoop cfg fuel depth a n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4 + ys.length, heap := s.heap ++ [.set ys], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hlo : -(2 ^ 31) ≤ (ys.length : Int) ∧ (ys.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (ys.length : Int) "set" = (pure ys.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((ys.length : Int) < 0 ∨ (ys.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have hdrop : ∀ (st : RSt), st.pos = s.pos + 4 → st.data = s.data → st.data.drop st.pos = ys.map aByte ++ rest := by
    intro st hp hd'
    have h4 : s.data.drop (s.pos + 4) = ys.map aByte ++ rest := by
      rw [← List.drop_drop, hs]; simp [longLE]
    rw [hp, hd']; exact h4
  have e1 := Reads.run_bind (rLong_reads (ys.length : Int) hlo.1 hlo.2)
    (fun lift => StateT.bind (checkSize lift "set") fun n =>
      StateT.bind (alloc (Obj.set [])) fun v => StateT.bind (rRefIf fl v) fun v =>
        match v with
        | Val.ref a => StateT.bind (setLoop cfg fuel depth a n) fun _ => pure (some v)
        | x => pure (some v))
    s (ys.map aByte ++ rest) hs
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  erw [e1]
  rw [hcs]
  have hp4 : (longLE ys.length).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have ha : (alloc (Obj.set [])).run { s with pos := s.pos + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.set []] }) := rfl
  cases fl
  · have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
    have hl := setLoop_atoms cfg depth s.heap.length hd hs1 he1 Obj.set (Or.inl fun _ => rfl) ys fuel []
      { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.set []] } rest hat (by simp) hnd (by simp) hf
      (hdrop _ rfl rfl) (heap_get_append _ _)
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (setLoop cfg fuel depth s.heap.length ys.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [heap_set_append]
    simp [Nat.add_comm]
    try rfl
  · have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
        Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
    have hl := setLoop_atoms cfg depth s.heap.length hd hs1 he1 Obj.set (Or.inl fun _ => rfl) ys fuel []
      { s with pos := s.pos + 4, refs := s.refs ++ [some (Val.ref s.heap.length)], heap := s.heap ++ [Obj.set []] } rest hat (by simp) hnd (by simp) hf
      (hdrop _ rfl rfl) (heap_get_append _ _)
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (setLoop cfg fuel depth s.heap.length ys.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [heap_set_append]
    simp [Nat.add_comm]
    try rfl

theorem rRefInsert_run (o : Val) (idx : Nat) (fl : Bool) (st : RSt) :
    (some <$> rRefInsert o idx fl).run st = .ok (some o, { st with refs := if fl then st.refs.set idx (some o) else st.refs }) := by
  cases fl <;> rfl

theorem frozenBodyRun (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (fl : Bool) (ys : List Val)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hne : ys ≠ [])
    (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (hf : ys.length + 1 ≤ fuel)
    (s : RSt) (rest : List Nat) (hr : s.refs.length < 0x7ffffffe)
    (hs : s.data.drop s.pos = longLE ys.length ++ (ys.map aByte ++ rest)) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "set") fun n =>
      if n = 0 then StateT.bind (alloc (Obj.frozenset [])) fun v => some <$> rRefIf fl v
      else
        StateT.bind (alloc (Obj.frozenset [])) fun v =>
          StateT.bind (rRefReserve fl) fun idx =>
            match v with
            | Val.ref a => StateT.bind (setLoop cfg fuel depth a n) fun _ => some <$> rRefInsert v idx fl
            | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4 + ys.length, heap := s.heap ++ [.frozenset ys], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hlo : -(2 ^ 31) ≤ (ys.length : Int) ∧ (ys.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (ys.length : Int) "set" = (pure ys.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((ys.length : Int) < 0 ∨ (ys.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have hdrop : ∀ (st : RSt), st.pos = s.pos + 4 → st.data = s.data → st.data.drop st.pos = ys.map aByte ++ rest := by
    intro st hp hd'
    have h4 : s.data.drop (s.pos + 4) = ys.map aByte ++ rest := by
      rw [← List.drop_drop, hs]; simp [longLE]
    rw [hp, hd']; exact h4
  have e1 := Reads.run_bind (rLong_reads (ys.length : Int) hlo.1 hlo.2)
    (fun lift => StateT.bind (checkSize lift "set") fun n =>
      if n = 0 then StateT.bind (alloc (Obj.frozenset [])) fun v => some <$> rRefIf fl v
      else
        StateT.bind (alloc (Obj.frozenset [])) fun v =>
          StateT.bind (rRefReserve fl) fun idx =>
            match v with
            | Val.ref a => StateT.bind (setLoop cfg fuel depth a n) fun _ => some <$> rRefInsert v idx fl
            | x => pure (some v))
    s (ys.map aByte ++ rest) hs
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  erw [e1]
  rw [hcs]
  have hp4 : (longLE ys.length).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hn0 : ¬ ys.length = 0 := fun h => hne (List.length_eq_zero_iff.mp h)
  simp only [hn0, ite_false]
  have ha : (alloc (Obj.frozenset [])).run { s with pos := s.pos + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.frozenset []] }) := rfl
  cases fl
  · have hl := setLoop_atoms cfg depth s.heap.length hd hs1 he1 Obj.frozenset (Or.inr fun _ => rfl) ys fuel []
      { s with pos := s.pos + 4, heap := s.heap ++ [Obj.frozenset []] } rest hat (by simp) hnd (by simp) hf
      (hdrop _ rfl rfl) (heap_get_append _ _)
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, rRefReserve_false]
    simp only [bind, Except.bind]
    change (setLoop cfg fuel depth s.heap.length ys.length >>= fun _ => some <$> rRefInsert (Val.ref s.heap.length) 0 false : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [rRefInsert_run, heap_set_append]
    simp [Nat.add_comm]
    try rfl
  · have hl := setLoop_atoms cfg depth s.heap.length hd hs1 he1 Obj.frozenset (Or.inr fun _ => rfl) ys fuel []
      { s with pos := s.pos + 4, refs := s.refs ++ [none], heap := s.heap ++ [Obj.frozenset []] } rest hat (by simp) hnd (by simp) hf
      (hdrop _ rfl rfl) (heap_get_append _ _)
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, rRefReserve_true { s with pos := s.pos + 4, heap := s.heap ++ [Obj.frozenset []] } hr]
    simp only [bind, Except.bind]
    change (setLoop cfg fuel depth s.heap.length ys.length >>= fun _ => some <$> rRefInsert (Val.ref s.heap.length) s.refs.length true : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rw [rRefInsert_run, heap_set_append]
    simp [Nat.add_comm]
    try rfl

theorem rObject_set (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 60 ∧ fl = false) ∨ (c = 188 ∧ fl = true)) (ys : List Val)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (hf : ys.length + 1 ≤ fuel)
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = c :: (longLE ys.length ++ (ys.map aByte ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + ys.length, heap := s.heap ++ [.set ys], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE ys.length ++ (ys.map aByte ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := setBodyRun cfg fuel (depth + 1) (by omega) false ys hs1 he1 hat hnd hl hf { s with pos := s.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := setBodyRun cfg fuel (depth + 1) (by omega) true ys hs1 he1 hat hnd hl hf { s with pos := s.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem rObject_frozenset (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 62 ∧ fl = false) ∨ (c = 190 ∧ fl = true)) (ys : List Val)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hne : ys ≠ [])
    (hat : ∀ y ∈ ys, AtomB y) (hnd : ys.Nodup) (hl : (ys.length : Int) ≤ size32Max) (hf : ys.length + 1 ≤ fuel)
    (s : RSt) (rest : List Nat) (hr : s.refs.length < 0x7ffffffe)
    (hs : s.data.drop s.pos = c :: (longLE ys.length ++ (ys.map aByte ++ rest))) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + ys.length, heap := s.heap ++ [.frozenset ys], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE ys.length ++ (ys.map aByte ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := frozenBodyRun cfg fuel (depth + 1) (by omega) false ys hs1 he1 hne hat hnd hl hf { s with pos := s.pos + 1 } rest hr hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := frozenBodyRun cfg fuel (depth + 1) (by omega) true ys hs1 he1 hne hat hnd hl hf { s with pos := s.pos + 1 } rest hr hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem frozenEmptyRun (cfg : Cfg) (fuel depth : Nat) (fl : Bool) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE 0 ++ rest) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "set") fun n =>
      if n = 0 then StateT.bind (alloc (Obj.frozenset [])) fun v => some <$> rRefIf fl v
      else
        StateT.bind (alloc (Obj.frozenset [])) fun v =>
          StateT.bind (rRefReserve fl) fun idx =>
            match v with
            | Val.ref a => StateT.bind (setLoop cfg fuel depth a n) fun _ => some <$> rRefInsert v idx fl
            | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + 4, heap := s.heap ++ [.frozenset []], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hcs : checkSize ((0 : Nat) : Int) "set" = (pure 0 : RM Nat) := by
    unfold checkSize
    have h1 : ¬ (((0 : Nat) : Int) < 0 ∨ ((0 : Nat) : Int) > size32Max) := by
      simp only [size32Max]; omega
    simp only [h1, ite_false]
    simp
  have e1 := Reads.run_bind (rLong_reads ((0 : Nat) : Int) (by omega) (by omega))
    (fun lift => StateT.bind (checkSize lift "set") fun n =>
      if n = 0 then StateT.bind (alloc (Obj.frozenset [])) fun v => some <$> rRefIf fl v
      else
        StateT.bind (alloc (Obj.frozenset [])) fun v =>
          StateT.bind (rRefReserve fl) fun idx =>
            match v with
            | Val.ref a => StateT.bind (setLoop cfg fuel depth a n) fun _ => some <$> rRefInsert v idx fl
            | x => pure (some v))
    s rest hs
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  erw [e1]
  rw [hcs]
  have hp4 : (longLE ((0 : Nat) : Int)).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  simp only [ite_true]
  have ha : (alloc (Obj.frozenset [])).run { s with pos := s.pos + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.frozenset []] }) := rfl
  cases fl
  · erw [hbr, ha]
    simp only [bind, Except.bind]
    rfl
  · erw [hbr, ha]
    simp only [bind, Except.bind]
    rfl

theorem rObject_frozenset_empty (cfg : Cfg) (fuel depth : Nat) (hd : depth + 2 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 62 ∧ fl = false) ∨ (c = 190 ∧ fl = true))
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = c :: (longLE 0 ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5, heap := s.heap ++ [.frozenset []], refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE 0 ++ rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs]
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := frozenEmptyRun cfg fuel (depth + 1) false { s with pos := s.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega
  · rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs hcl]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := frozenEmptyRun cfg fuel (depth + 1) true { s with pos := s.pos + 1 } rest hs'
    erw [this]
    try simp [Nat.add_assoc]
    try omega

theorem keysOf_fst (xs : List Val) (i : Nat) : ∀ t ∈ keysOf xs i, t.1 = [aByte t.2.2] := by
  induction xs generalizing i with
  | nil => simp [keysOf]
  | cons x xs ih =>
    intro t ht
    simp only [keysOf, List.mem_cons] at ht
    rcases ht with rfl | ht
    · rfl
    · exact ih (i + 1) t ht

theorem keysOf_map (xs : List Val) (i : Nat) : (keysOf xs i).map (fun t => t.2.2) = xs := by
  induction xs generalizing i with
  | nil => simp [keysOf]
  | cons x xs ih => simp [keysOf, ih]

theorem keysOf_len (xs : List Val) (i : Nat) : (keysOf xs i).length = xs.length := by
  induction xs generalizing i with
  | nil => simp [keysOf]
  | cons x xs ih => simp [keysOf, ih]

theorem sortedElems (xs : List Val) :
    ((sortKeys (keysOf xs 0)).map (fun t => t.2.2)).Perm xs ∧
    (sortKeys (keysOf xs 0)).map keyByte = ((sortKeys (keysOf xs 0)).map (fun t => t.2.2)).map aByte := by
  have hl : ∀ t ∈ keysOf xs 0, t.1.length = 1 := fun t ht => by rw [keysOf_fst xs 0 t ht]; rfl
  obtain ⟨hp, _⟩ := sortKeys_sorted_perm (keysOf xs 0) hl
  refine ⟨?_, ?_⟩
  · have := hp.map (fun t => t.2.2)
    rw [keysOf_map] at this
    exact this
  · rw [List.map_map]
    apply List.map_congr_left
    intro t ht
    have ht' : t ∈ keysOf xs 0 := hp.subset ht
    simp only [Function.comp, keyByte, keysOf_fst xs 0 t ht']
    rfl

theorem atomB_isSome (x : Val) (h : AtomB x) : (atomByte (some x)).isSome := by
  obtain ⟨b, hb, _⟩ := h; simp [hb]

theorem roundtrip_set_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (xs : List Val)
    (version : Int) (ac : Bool) (hx : h.get a = .set xs) (hat : ∀ x ∈ xs, AtomB x) (hnd : xs.Nodup)
    (hno : ∀ x ∈ xs, wcfg.audit x version = .pass) (hn : (xs.length : Int) ≤ size32Max)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hst : 2 ≤ wcfg.stack) :
    ∃ D ys, ys.Perm xs ∧ dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.set ys]) := by
  obtain ⟨f, hf, hd⟩ := dumps_set_atoms wcfg h a xs version ac hx (fun x hx' => atomB_isSome x (hat x hx')) hno hn hst
  obtain ⟨hperm, hbytes⟩ := sortedElems xs
  rw [hbytes, ← hperm.length_eq] at hd
  generalize hys : (sortKeys (keysOf xs 0)).map (fun t => t.2.2) = ys at hperm hd
  have hyat : ∀ y ∈ ys, AtomB y := fun y hy => hat y (hperm.subset hy)
  have hynd : ys.Nodup := hperm.nodup_iff.mpr hnd
  have hyl : (ys.length : Int) ≤ size32Max := by rw [hperm.length_eq]; exact hn
  refine ⟨_, ys, hperm, hd, ?_⟩
  have hmn : (4 * ((60 + f) :: (longLE ys.length ++ ys.map aByte)).length + 7) ≥ ys.length + 1 := by
    simp [longLE]; omega
  rcases hf with rfl | rfl
  · exact loads_of_rObject_ge cfg _ _ _ (ys.length + 1) hmn (fun fuel hfu =>
      rObject_set cfg fuel 0 (by simp [maxDepth]) (60 + 0) false (Or.inl ⟨rfl, rfl⟩) ys hs1 he1 hyat hynd hyl hfu
        { data := (60 + 0) :: (longLE ys.length ++ ys.map aByte) } [] (by simp))
  · exact loads_of_rObject_ge cfg _ _ _ (ys.length + 1) hmn (fun fuel hfu =>
      rObject_set cfg fuel 0 (by simp [maxDepth]) (60 + 128) true (Or.inr ⟨rfl, rfl⟩) ys hs1 he1 hyat hynd hyl hfu
        { data := (60 + 128) :: (longLE ys.length ++ ys.map aByte) } [] (by simp))

theorem roundtrip_frozenset_atoms (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (xs : List Val)
    (version : Int) (ac : Bool) (hx : h.get a = .frozenset xs) (hat : ∀ x ∈ xs, AtomB x) (hnd : xs.Nodup)
    (hno : ∀ x ∈ xs, wcfg.audit x version = .pass) (hn : (xs.length : Int) ≤ size32Max)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hst : 2 ≤ wcfg.stack) :
    ∃ D ys, ys.Perm xs ∧ dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.frozenset ys]) := by
  obtain ⟨f, hf, hd⟩ := dumps_frozenset_atoms wcfg h a xs version ac hx (fun x hx' => atomB_isSome x (hat x hx')) hno hn hst
  obtain ⟨hperm, hbytes⟩ := sortedElems xs
  rw [hbytes, ← hperm.length_eq] at hd
  generalize hys : (sortKeys (keysOf xs 0)).map (fun t => t.2.2) = ys at hperm hd
  have hyat : ∀ y ∈ ys, AtomB y := fun y hy => hat y (hperm.subset hy)
  have hynd : ys.Nodup := hperm.nodup_iff.mpr hnd
  have hyl : (ys.length : Int) ≤ size32Max := by rw [hperm.length_eq]; exact hn
  refine ⟨_, ys, hperm, hd, ?_⟩
  have hmn : (4 * ((62 + f) :: (longLE ys.length ++ ys.map aByte)).length + 7) ≥ ys.length + 1 := by
    simp [longLE]; omega
  by_cases hy : ys = []
  · subst hy
    have hmn0 : (4 * ((62 + f) :: (longLE ([] : List Val).length ++ ([] : List Val).map aByte)).length + 7) ≥ 1 := by
      simp [longLE]
    rcases hf with rfl | rfl
    · exact loads_of_rObject_ge cfg _ _ _ 1 hmn0 (fun fuel hfu =>
        rObject_frozenset_empty cfg fuel 0 (by simp [maxDepth]) (62 + 0) false (Or.inl ⟨rfl, rfl⟩)
          { data := (62 + 0) :: (longLE ([] : List Val).length ++ ([] : List Val).map aByte) } [] (by simp))
    · exact loads_of_rObject_ge cfg _ _ _ 1 hmn0 (fun fuel hfu =>
        rObject_frozenset_empty cfg fuel 0 (by simp [maxDepth]) (62 + 128) true (Or.inr ⟨rfl, rfl⟩)
          { data := (62 + 128) :: (longLE ([] : List Val).length ++ ([] : List Val).map aByte) } [] (by simp))
  · rcases hf with rfl | rfl
    · exact loads_of_rObject_ge cfg _ _ _ (ys.length + 1) hmn (fun fuel hfu =>
        rObject_frozenset cfg fuel 0 (by simp [maxDepth]) (62 + 0) false (Or.inl ⟨rfl, rfl⟩) ys hs1 he1 hy hyat hynd hyl hfu
          { data := (62 + 0) :: (longLE ys.length ++ ys.map aByte) } [] (by simp) (by simp))
    · exact loads_of_rObject_ge cfg _ _ _ (ys.length + 1) hmn (fun fuel hfu =>
        rObject_frozenset cfg fuel 0 (by simp [maxDepth]) (62 + 128) true (Or.inr ⟨rfl, rfl⟩) ys hs1 he1 hy hyat hynd hyl hfu
          { data := (62 + 128) :: (longLE ys.length ++ ys.map aByte) } [] (by simp) (by simp))

/-- **Sets and frozensets of atoms.** `TYPE_SET` (`<`, or `0xbc` with `FLAG_REF`) and `TYPE_FROZENSET` (`>`, or
`0xbe`) with a 32-bit count `n` (within `SIZE32_MAX`) and `n` pairwise distinct atoms read one new set (frozenset)
holding those atoms in order, consuming `5 + n` bytes and registering it exactly when `FLAG_REF` is set (the hash and
comparison stack depths must allow one frame; for a non-empty frozenset the reference table must have room); an
empty frozenset is a new empty frozenset. And `marshal.loads (marshal.dumps s)` is, for such a set or frozenset
`s` at any version with no audit hook acting on its elements, the set at address `0` with the same elements in some
order (the writer sorts the elements by their dumps). -/
def ReaderSets : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 60 ∧ fl = false) ∨ (c = 188 ∧ fl = true)) → ∀ (ys : List Val),
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → (∀ y ∈ ys, AtomB y) → ys.Nodup → (ys.length : Int) ≤ size32Max →
    ys.length + 1 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (longLE ys.length ++ (ys.map aByte ++ rest)) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + ys.length, heap := s.heap ++ [.set ys],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 62 ∧ fl = false) ∨ (c = 190 ∧ fl = true)) → ∀ (ys : List Val),
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → ys ≠ [] → (∀ y ∈ ys, AtomB y) → ys.Nodup →
    (ys.length : Int) ≤ size32Max → ys.length + 1 ≤ fuel → ∀ (s : RSt) (rest : List Nat),
    s.refs.length < 0x7ffffffe →
    s.data.drop s.pos = c :: (longLE ys.length ++ (ys.map aByte ++ rest)) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5 + ys.length, heap := s.heap ++ [.frozenset ys],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 2 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 62 ∧ fl = false) ∨ (c = 190 ∧ fl = true)) → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: (longLE 0 ++ rest) →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + 5, heap := s.heap ++ [.frozenset []],
               refs := if fl then s.refs ++ [some (.ref s.heap.length)] else s.refs })) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (xs : List Val) (version : Int) (ac : Bool),
    h.get a = .set xs → (∀ x ∈ xs, AtomB x) → xs.Nodup → (∀ x ∈ xs, wcfg.audit x version = .pass) →
    (xs.length : Int) ≤ size32Max → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → 2 ≤ wcfg.stack →
    ∃ D ys, ys.Perm xs ∧ dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.set ys])) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (a : Nat) (xs : List Val) (version : Int) (ac : Bool),
    h.get a = .frozenset xs → (∀ x ∈ xs, AtomB x) → xs.Nodup → (∀ x ∈ xs, wcfg.audit x version = .pass) →
    (xs.length : Int) ≤ size32Max → 1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → 2 ≤ wcfg.stack →
    ∃ D ys, ys.Perm xs ∧ dumpsCore wcfg h (.ref a) version ac = .ok D ∧ loadsCore cfg D = .ok (.ref 0, [.frozenset ys]))

theorem readerSets_proven : ReaderSets :=
  ⟨fun cfg fuel depth hd c fl hc ys hs1 he1 hat hnd hl hf s rest hs =>
     rObject_set cfg fuel depth hd c fl hc ys hs1 he1 hat hnd hl hf s rest hs,
   fun cfg fuel depth hd c fl hc ys hs1 he1 hne hat hnd hl hf s rest hr hs =>
     rObject_frozenset cfg fuel depth hd c fl hc ys hs1 he1 hne hat hnd hl hf s rest hr hs,
   fun cfg fuel depth hd c fl hc s rest hs => rObject_frozenset_empty cfg fuel depth hd c fl hc s rest hs,
   fun wcfg cfg h a xs version ac hx hat hnd hno hn hs1 he1 hst =>
     roundtrip_set_atoms wcfg cfg h a xs version ac hx hat hnd hno hn hs1 he1 hst,
   fun wcfg cfg h a xs version ac hx hat hnd hno hn hs1 he1 hst =>
     roundtrip_frozenset_atoms wcfg cfg h a xs version ac hx hat hnd hno hn hs1 he1 hst⟩

end PyLean.Pickle.Marshal
