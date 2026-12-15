import PyLean.Pickle.Marshal.NestedDict

/-!
# Dicts with `str` keys: the reader specification

Keys that are `str` objects (neither interned nor cached singletons) are hashed (`hashCk` finds nothing to descend
into) and compared with the keys already present (`pyEq` on two `str` objects compares the text), so for distinct
texts `PyDict_SetItem` appends. `KS` records that the keys read so far are references to `str` objects of those
texts, which stays true as the heap grows and the dict is rewritten; `dictLoopS_specs` is the item loop, with the
heap laid out key, value, key, value (`interleave`).
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- A `str` that is neither interned nor one of the cached singletons (the empty string and the Latin-1
characters), which `w_ref` treats as interned. -/
def strSpec (version : Int) (s : List Nat) : RSpec :=
  ⟨strCode version false s :: strPayload version s, fun _ => [.str s false], fun base => .ref base, 0, 1⟩

theorem pyEq_strs (h : Heap) (es : Nat) (p q : Nat) (s t : List Nat) (hp : h.get p = .str s false)
    (hq : h.get q = .str t false) (hne : s ≠ t) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : (Val.ref p) ≠ Val.ref q := by
    intro heq; cases heq; rw [hp] at hq; cases hq; exact hne rfl
  unfold pyEq
  simp [hpq, numOf, tupleItems, hp, hq, hne]

theorem hashCk_strref (h : Heap) (hc : List Nat) (f : Nat) (q : Nat) (t : List Nat)
    (hq : h.get q = .str t false) : hashCk h hc f [] (.ref q) = .ok hc := by
  simp [hashCk, hq]

def KS (h : Heap) : List (Val × Val) → List (List Nat) → Prop
  | [], [] => True
  | (k, _) :: kvs, s :: ss => (∃ p, k = .ref p ∧ h.get p = .str s false) ∧ KS h kvs ss
  | _, _ => False

theorem dictGo_str (h : Heap) (hv : Val → Nat) (es : Nat) (q : Nat) (t : List Nat) (hq : h.get q = .str t false) (v : Val) :
    ∀ (kvs : List (Val × Val)) (ss : List (List Nat)), KS h kvs ss → t ∉ ss →
      dictSetItem.go h hv (es + 1) (.ref q) v kvs = .ok (kvs ++ [(.ref q, v)])
  | [], [], _, _ => by simp [dictSetItem.go]
  | (k', v') :: rest, s :: ss, hks, hnot => by
    obtain ⟨⟨p, hk, hp⟩, hrest⟩ := hks
    subst hk
    have hst : s ≠ t := fun e => hnot (by simp [e])
    have h2 : keyEq hv h (es + 1) (.ref p) (.ref q) = .ok false :=
      keyEq_false hv h _ _ _ (fun e => hst (by
        have := e
        injection this with e1; subst e1; rw [hp] at hq; cases hq; rfl)) (pyEq_strs h es p q s t hp hq hst)
    unfold dictSetItem.go
    rw [h2]
    simp only [bind, Except.bind]
    rw [dictGo_str h hv es q t hq v rest ss hrest (fun hm => hnot (by simp [hm]))]
    rfl
  | [], _ :: _, hks, _ => by exact absurd hks (by simp [KS])
  | _ :: _, [], hks, _ => by exact absurd hks (by simp [KS])

theorem dictSetItem_str (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat) (q : Nat) (t : List Nat) (hq : h.get q = .str t false) (v : Val)
    (kvs : List (Val × Val)) (ss : List (List Nat)) (hks : KS h kvs ss) (hnot : t ∉ ss) :
    dictSetItem h hd hv hs (es + 1) kvs (.ref q) v = .ok (kvs ++ [(.ref q, v)], hd) := by
  unfold dictSetItem
  rw [hashCk_strref h (cacheOf h ++ hd) hs q t hq]
  simp only [bind, Except.bind]
  rw [dictGo_str h hv es q t hq v kvs ss hks hnot]
  simp
  rfl

theorem KS_mono (h h' : Heap) (hm : ∀ p s, h.get p = .str s false → h'.get p = .str s false) :
    ∀ (kvs : List (Val × Val)) (ss : List (List Nat)), KS h kvs ss → KS h' kvs ss
  | [], [], _ => trivial
  | (k, _) :: kvs, s :: ss, hks => by
    obtain ⟨⟨p, hk, hp⟩, hr⟩ := hks
    exact ⟨⟨p, hk, hm p s hp⟩, KS_mono h h' hm kvs ss hr⟩
  | [], _ :: _, hks => absurd hks (by simp [KS])
  | _ :: _, [], hks => absurd hks (by simp [KS])

theorem KS_snoc (h : Heap) (q : Nat) (t : List Nat) (hq : h.get q = .str t false) (v : Val) :
    ∀ (kvs : List (Val × Val)) (ss : List (List Nat)), KS h kvs ss → KS h (kvs ++ [(.ref q, v)]) (ss ++ [t])
  | [], [], _ => ⟨⟨q, rfl, hq⟩, trivial⟩
  | (k, _) :: kvs, s :: ss, hks => by
    obtain ⟨hk, hr⟩ := hks
    exact ⟨hk, KS_snoc h q t hq v kvs ss hr⟩
  | [], _ :: _, hks => absurd hks (by simp [KS])
  | _ :: _, [], hks => absurd hks (by simp [KS])

theorem heap_get_set_ne (h : Heap) (a p : Nat) (o : Obj) (hne : p ≠ a) : Heap.get (h.set a o) p = Heap.get h p := by
  simp [Heap.get, List.getD, List.getElem?_set, hne.symm]

theorem str_ne_dict (s : List Nat) (kvs : List (Val × Val)) : (Obj.str s false) ≠ Obj.dict kvs := by intro h; cases h

/-- The specifications of the items of a dict with `str` keys, in the order they are read: key, value, key, value. -/
def interleave (version : Int) : List (List Nat) → List RSpec → List RSpec
  | s :: css, r :: rs => strSpec version s :: r :: interleave version css rs
  | _, _ => []

def pairsFlat : List Val → List (Val × Val)
  | k :: v :: rest => (k, v) :: pairsFlat rest
  | _ => []

theorem dictLoopS_specs (cfg : Cfg) (version : Int) (depth a : Nat) (hd : depth + 1 ≤ maxDepth)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    ∀ (css : List (List Nat)) (rs : List RSpec), css.length = rs.length →
    (∀ s ∈ css, (strSpec version s).ok cfg) → (∀ r ∈ rs, r.ok cfg) → (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) →
    css.Nodup → ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (ss0 : List (List Nat)) (s : RSt) (rest : List Nat),
    KS s.heap kvs0 ss0 → (∀ t ∈ css, t ∉ ss0) → needSeq rs + 1 ≤ fuel →
    s.data.drop s.pos = sersAll (interleave version css rs) ++ 48 :: rest → Heap.get s.heap a = .dict kvs0 → s.refs.length < 0x7ffffffe →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with pos := s.pos + (sersAll (interleave version css rs)).length + 1, heap := (s.heap ++ layAll (interleave version css rs) s.heap.length).set a (.dict (kvs0 ++ pairsFlat (rootsAll (interleave version css rs) s.heap.length))) }) := by
  intro css
  induction css with
  | nil =>
    intro rs hl _ _ _ _ fuel kvs0 ss0 s rest _ _ hf hs hg _
    have hrs : rs = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    subst hrs
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq] at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [interleave, sersAll] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, interleave, sersAll, layAll, rootsAll, pairsFlat]
    simp only [bind, Except.bind]
    rfl
  | cons t css ih =>
    intro rs hl hkok hok hhg hnd fuel kvs0 ss0 s rest hks hdis hf hs hg hR
    obtain ⟨r, rs', rfl⟩ : ∃ r rs', rs = r :: rs' := by
      cases rs with
      | nil => simp at hl
      | cons r rs' => exact ⟨r, rs', rfl⟩
    have hl' : css.length = rs'.length := by simpa using hl
    have hkt := hkok t (by simp)
    have hr := hok r (by simp)
    have hrh := hhg r (by simp)
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    have hs0 : s.data.drop s.pos = (strSpec version t).ser ++ (r.ser ++ (sersAll (interleave version css rs') ++ 48 :: rest)) := by
      simpa [interleave, sersAll, List.append_assoc] using hs
    have e1 : (rObject cfg (g + 1) depth).run s = .ok (some (.ref s.heap.length),
        { s with pos := s.pos + (strSpec version t).ser.length, heap := s.heap ++ [Obj.str t false] }) :=
      hkt depth g s _ (by simpa [strSpec] using hd) (Nat.zero_le _) hs0 hR
    have hs1 : ({ s with pos := s.pos + (strSpec version t).ser.length, heap := s.heap ++ [Obj.str t false] } : RSt).data.drop
        ({ s with pos := s.pos + (strSpec version t).ser.length, heap := s.heap ++ [Obj.str t false] } : RSt).pos =
        r.ser ++ (sersAll (interleave version css rs') ++ 48 :: rest) := by
      show s.data.drop (s.pos + (strSpec version t).ser.length) = _
      rw [← List.drop_drop, hs0]; simp
    have e2 := hr depth g { s with pos := s.pos + (strSpec version t).ser.length, heap := s.heap ++ [Obj.str t false] }
      (sersAll (interleave version css rs') ++ 48 :: rest) hrh (by omega) hs1 hR
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hlt : a < s.heap.length := heap_lt_of_dict s.heap a kvs0 hg
    have hnd' := List.nodup_cons.mp hnd
    -- the heap after the key and the value
    have hmono1 : ∀ (x : Obj) (p : Nat) (u : List Nat), s.heap.get p = .str u false → (s.heap ++ [x]).get p = .str u false := by
      intro x p u hp
      have hpl : p < s.heap.length := heap_lt_of_ne s.heap p _ (by intro hh; cases hh) hp
      rw [heap_get_append_left _ _ _ hpl]; exact hp
    have hgL : Heap.get ((s.heap ++ [Obj.str t false]) ++ r.lay (s.heap ++ [Obj.str t false]).length) s.heap.length = .str t false := by
      rw [heap_get_append_left _ _ _ (by simp)]
      exact heap_get_append _ _
    have hg1 : Heap.get ((s.heap ++ [Obj.str t false]) ++ r.lay (s.heap ++ [Obj.str t false]).length) a = .dict kvs0 := by
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hlt]; exact hg
    have hKS2 : KS ((s.heap ++ [Obj.str t false]) ++ r.lay (s.heap ++ [Obj.str t false]).length) kvs0 ss0 := by
      refine KS_mono s.heap _ ?_ kvs0 ss0 hks
      intro p u hp
      have hpl : p < s.heap.length := heap_lt_of_ne s.heap p _ (by intro hh; cases hh) hp
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hpl]; exact hp
    have hdn := dictSetItem_str ((s.heap ++ [Obj.str t false]) ++ r.lay (s.heap ++ [Obj.str t false]).length) s.hashed (cfg.hashVal ((s.heap ++ [Obj.str t false]) ++ r.lay (s.heap ++ [Obj.str t false]).length)) (hs' + 1) he'
      s.heap.length t hgL (r.root (s.heap ++ [Obj.str t false]).length) kvs0 ss0 hKS2 (hdis t (by simp))
    unfold dictLoop
    simp only [StateT.run_bind, e1]
    simp only [bind, Except.bind]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    erw [hbr, e2]
    simp only [bind, Except.bind]
    erw [hbr, hget]
    simp only [bind, Except.bind]
    rw [hg1, hhs, hes]
    dsimp only
    rw [hdn]
    erw [hbr, hlp]
    simp only [bind, Except.bind]
    erw [hbr, setObj_run]
    simp only [bind, Except.bind]
    erw [hbr, modify_hashed_run]
    simp only [bind, Except.bind]
    obtain ⟨X, hX⟩ : ∃ X, X = (s.heap ++ [Obj.str t false]) ++ r.lay (s.heap ++ [Obj.str t false]).length := ⟨_, rfl⟩
    rw [← hX] at hg1 hgL hKS2 ⊢
    have hXlen : a < X.length := by rw [hX]; simp; omega
    have hLX : s.heap.length < X.length := by rw [hX]; simp
    have hLa : s.heap.length ≠ a := by omega
    have hKS3 : KS (X.set a (Obj.dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)]))) kvs0 ss0 := by
      refine KS_mono X _ ?_ kvs0 ss0 hKS2
      intro p u hp
      have hpa : p ≠ a := by
        intro hh; subst hh; rw [hg1] at hp; cases hp
      rw [heap_get_set_ne _ _ _ _ hpa]; exact hp
    have hKS4 := KS_snoc (X.set a (Obj.dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)]))) s.heap.length t
      (by rw [heap_get_set_ne _ _ _ _ hLa]; exact hgL) (r.root (s.heap ++ [Obj.str t false]).length) kvs0 ss0 hKS3
    have hs3 : ({ s with pos := s.pos + (strSpec version t).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)])) } : RSt).data.drop
        ({ s with pos := s.pos + (strSpec version t).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)])) } : RSt).pos =
        sersAll (interleave version css rs') ++ 48 :: rest := by
      show s.data.drop (s.pos + (strSpec version t).ser.length + r.ser.length) = _
      have h1 : s.data.drop (s.pos + (strSpec version t).ser.length) = r.ser ++ (sersAll (interleave version css rs') ++ 48 :: rest) := hs1
      rw [← List.drop_drop, h1]
      simp
    have hg3 : Heap.get (X.set a (Obj.dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)]))) a =
        .dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)]) := heap_get_set _ _ _ hXlen
    have ihh := ih rs' hl' (fun q hq => hkok q (by simp [hq])) (fun q hq => hok q (by simp [hq]))
      (fun q hq => hhg q (by simp [hq])) hnd'.2 (g + 1) (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)]) (ss0 ++ [t])
      { s with pos := s.pos + (strSpec version t).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [(.ref s.heap.length, r.root (s.heap ++ [Obj.str t false]).length)])) } rest
      hKS4 (by
        intro t' ht' hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hdis t' (by simp [ht']) h
        · rw [List.mem_singleton] at h; subst h; exact hnd'.1 ht')
      (by simp [needSeq] at hf ⊢; omega) hs3 hg3 hR
    rw [ihh]
    have hset2 : ∀ (R : List Obj) (T1 T2 : Obj), (X.set a T1 ++ R).set a T2 = (X ++ R).set a T2 := by
      intro R T1 T2
      have h1 : (X.set a T1 ++ R).set a T2 = (X.set a T1).set a T2 ++ R := List.set_append_left a T2 (by simp; exact hXlen)
      have h2 : (X ++ R).set a T2 = X.set a T2 ++ R := List.set_append_left a T2 hXlen
      rw [h1, h2, List.set_set]
    have hlenX : X.length = s.heap.length + 1 + (r.lay (s.heap.length + 1)).length := by rw [hX]; simp; omega
    simp only [List.length_set, hlenX, hset2, interleave, layAll, rootsAll, pairsFlat, strSpec, sersAll]
    simp [hX, List.append_assoc, Nat.add_assoc]
    omega

def dictSSpec (version : Int) (css : List (List Nat)) (rs : List RSpec) : RSpec :=
  ⟨123 :: (sersAll (interleave version css rs) ++ [48]),
    fun b => [.dict (pairsFlat (rootsAll (interleave version css rs) (b + 1)))] ++ layAll (interleave version css rs) (b + 1),
    fun b => .ref b, needSeq rs + 2, hgtSeq rs + 2⟩

theorem dictSSpec_ok (cfg : Cfg) (version : Int) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (css : List (List Nat)) (rs : List RSpec) (hl : css.length = rs.length)
    (hkok : ∀ s ∈ css, (strSpec version s).ok cfg) (hnd : css.Nodup) (hok : ∀ r ∈ rs, r.ok cfg) :
    (dictSSpec version css rs).ok cfg := by
  intro depth fuel s rest hd hn hst hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [dictSSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [dictSSpec] at hd; omega
  have hs' : s.data.drop s.pos = 123 :: (sersAll (interleave version css rs) ++ 48 :: rest) := by simpa [dictSSpec] using hst
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      sersAll (interleave version css rs) ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  simp only [dictSSpec] at hn
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  have hl2 := dictLoopS_specs cfg version (depth + 1) s.heap.length (by simp only [dictSSpec] at hd; omega) hs1 he1 css rs hl
    hkok hok hhg hnd fuel [] [] { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest trivial (by simp) (by omega)
    hs1' (heap_get_append _ _) hR
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hl2]
  simp only [bind, Except.bind]
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll (interleave version css rs) (s.heap.length + 1)).set s.heap.length
      (Obj.dict ([] ++ pairsFlat (rootsAll (interleave version css rs) (s.heap.length + 1)))) =
      s.heap ++ ([Obj.dict (pairsFlat (rootsAll (interleave version css rs) (s.heap.length + 1)))] ++ layAll (interleave version css rs) (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add]
  rw [hset2]
  simp [dictSSpec, Nat.add_assoc]
  show Except.ok _ = Except.ok _
  congr 3
  omega


theorem interleave_length (version : Int) : ∀ (css : List (List Nat)) (rs : List RSpec), css.length = rs.length →
    (interleave version css rs).length = 2 * css.length
  | [], [], _ => rfl
  | s :: css, r :: rs, h => by
    have := interleave_length version css rs (by simpa using h)
    simp only [interleave, List.length_cons]; omega
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

theorem interleave_hgt (version : Int) : ∀ (css : List (List Nat)) (rs : List RSpec), ∀ q ∈ interleave version css rs,
    q.hgt ≤ hgtSeq rs + 1
  | [], [], q, hq => by simp [interleave] at hq
  | s :: css, r :: rs, q, hq => by
    simp only [interleave, List.mem_cons] at hq
    simp only [hgtSeq]
    rcases hq with h1 | h2 | hq
    · rw [h1]; simp [strSpec]
    · rw [h2]; have := Nat.le_max_left r.hgt (hgtSeq rs); omega
    · have := interleave_hgt version css rs q hq
      have := Nat.le_max_right r.hgt (hgtSeq rs); omega
  | [], _ :: _, q, hq => by simp [interleave] at hq
  | _ :: _, [], q, hq => by simp [interleave] at hq

theorem interleave_sers (version : Int) : ∀ (css : List (List Nat)) (rs : List RSpec), css.length = rs.length →
    (sersAll rs).length ≤ (sersAll (interleave version css rs)).length
  | [], [], _ => by simp [interleave]
  | s :: css, r :: rs, h => by
    have := interleave_sers version css rs (by simpa using h)
    simp only [interleave, sersAll, List.map_cons, List.flatten_cons, List.length_append] at this ⊢
    omega
  | [], _ :: _, h => by simp at h
  | s :: css, [], h => by simp at h

theorem interleave_mem_rs (version : Int) : ∀ (css : List (List Nat)) (rs : List RSpec), ∀ q ∈ rs, css.length = rs.length →
    q ∈ interleave version css rs
  | [], [], q, hq, _ => by simp at hq
  | s :: css, r :: rs, q, hq, h => by
    simp only [List.mem_cons] at hq
    simp only [interleave, List.mem_cons]
    rcases hq with rfl | hq
    · simp
    · exact Or.inr (Or.inr (interleave_mem_rs version css rs q hq (by simpa using h)))
  | [], _ :: _, _, _, h => by simp at h
  | _ :: _, [], q, hq, _ => by simp at hq

theorem pairs_forM_eq (wo : Option Val → WM Unit) : ∀ (fs : List Val), fs.length % 2 = 0 →
    (pairsFlat fs).forM (fun (kx : Val × Val) => do wo (some kx.1); wo (some kx.2)) = (fs.map some).forM wo
  | [], _ => rfl
  | [x], h => by simp at h
  | k :: v :: rest, h => by
    have ih := pairs_forM_eq wo rest (by simp at h; omega)
    simp only [pairsFlat, List.map_cons]
    change (do (do wo (some k); wo (some v)); (pairsFlat rest).forM (fun (kx : Val × Val) => do wo (some kx.1); wo (some kx.2))) =
      (do wo (some k); (do wo (some v); (rest.map some).forM wo))
    rw [ih]
    simp only [bind_assoc]

end PyLean.Pickle.Marshal
