import PyLean.Pickle.Marshal.ReaderTupleSlice

/-!
# `r_object` on nested containers: reader specifications that compose

`RSpec` describes one object as `rObject` reads it: the bytes, the objects it appends to the heap (given the
heap length it starts at), the value it returns, and the fuel and depth it needs. `tupleSSpec`, `tupleLSpec` and
`listSpec` build the specification of a container from those of its items, and `fillSlots_specs` is the item loop
of `TYPE_SMALL_TUPLE`, `TYPE_TUPLE` and `TYPE_LIST` for items that have such specifications, in a heap where the
container is wherever it was allocated and the items allocate after it.
-/
namespace PyLean.Pickle.Marshal
open PyLean

/-- A reader specification for one object: the bytes it is written as, the objects it adds to the heap (given the
heap length it starts at), the value it returns, and the fuel and depth it needs. -/
structure RSpec where
  ser : List Nat
  lay : Nat → List Obj
  root : Nat → Val
  need : Nat
  hgt : Nat

/-- `r.ok cfg`: with the fuel and depth it needs, `rObject` on `r.ser` reads `r.root` and appends `r.lay` to the
heap, from any state. -/
def RSpec.ok (cfg : Cfg) (r : RSpec) : Prop :=
  ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + r.hgt ≤ maxDepth → r.need ≤ fuel →
    s.data.drop s.pos = r.ser ++ rest → s.refs.length < 0x7ffffffe →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (r.root s.heap.length),
      { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay s.heap.length })

def atomSpec (v : Val) : RSpec := ⟨[aByte v], fun _ => [], fun _ => v, 0, 1⟩

theorem atomSpec_ok (cfg : Cfg) (v : Val) (h : AtomB v) : (atomSpec v).ok cfg := by
  obtain ⟨b, hb, hn⟩ := h
  intro depth fuel s rest hd _ hs _
  have hs' : s.data.drop s.pos = aByte v :: rest := by simpa [atomSpec] using hs
  have := rObject_atom cfg fuel depth (by simpa [atomSpec] using hd) s (aByte v) rest hs' v
    (atom_hv v b hb hn) (by simp only [aByte]; omega)
  simpa [atomSpec] using this

def layAll : List RSpec → Nat → List Obj
  | [], _ => []
  | r :: rs, b => r.lay b ++ layAll rs (b + (r.lay b).length)

def rootsAll : List RSpec → Nat → List Val
  | [], _ => []
  | r :: rs, b => r.root b :: rootsAll rs (b + (r.lay b).length)

def sersAll (rs : List RSpec) : List Nat := (rs.map RSpec.ser).flatten

def needSeq : List RSpec → Nat
  | [] => 1
  | r :: rs => max (r.need + 2) (needSeq rs + 1)

def hgtSeq : List RSpec → Nat
  | [] => 0
  | r :: rs => max r.hgt (hgtSeq rs)

theorem heap_get_append_left (h t : Heap) (a : Nat) (ha : a < h.length) : Heap.get (h ++ t) a = Heap.get h a := by
  simp [Heap.get, List.getD, List.getElem?_append_left ha]

theorem fillSlots_specs (cfg : Cfg) (depth a : Nat) (what : String) (mk : List (Option Val) → Obj)
    (hset : ∀ (s : RSt) (i : Nat) (x : Val) (items : List (Option Val)), Heap.get s.heap a = mk items →
       (setSlot a i x).run s = .ok ((), { s with heap := s.heap.set a (mk (items.set i (some x))) }))
    (hne : ∀ items, mk items ≠ default) :
    ∀ (rs : List RSpec), (∀ r ∈ rs, r.ok cfg) → (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) →
    ∀ (fuel i : Nat) (items : List (Option Val)) (s : RSt) (rest : List Nat),
    needSeq rs ≤ fuel → s.data.drop s.pos = sersAll rs ++ rest → Heap.get s.heap a = mk items → s.refs.length < 0x7ffffffe →
    (fillSlots cfg fuel depth a what i rs.length).run s =
      .ok ((), { s with pos := s.pos + (sersAll rs).length, heap := (s.heap ++ layAll rs s.heap.length).set a (mk (fillT items i (rootsAll rs s.heap.length))) }) := by
  intro rs
  induction rs with
  | nil =>
    intro _ _ fuel i items s rest hf hs hg _
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    have := heap_set_self s.heap a _ (heap_lt_of_ne s.heap a _ (hne items) hg) hg
    simp [fillSlots, fillT, layAll, rootsAll, sersAll, this]
    rfl
  | cons r rs ih =>
    intro hok hhg fuel i items s rest hf hs hg hR
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq] at hf; omega⟩
    have hr := hok r (by simp)
    have hh := hhg r (by simp)
    have hs' : s.data.drop s.pos = r.ser ++ (sersAll rs ++ rest) := by simpa [sersAll] using hs
    have e1 := hr depth g s (sersAll rs ++ rest) hh (by simp [needSeq] at hf; omega) hs' hR
    have hlt : a < s.heap.length := heap_lt_of_ne s.heap a _ (hne items) hg
    have hg1 : Heap.get (s.heap ++ r.lay s.heap.length) a = mk items := by
      rw [heap_get_append_left _ _ _ hlt]; exact hg
    have e2 := hset { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay s.heap.length } i (r.root s.heap.length) items hg1
    have hlen2 : ((s.heap ++ r.lay s.heap.length).set a (mk (items.set i (some (r.root s.heap.length))))).length =
        s.heap.length + (r.lay s.heap.length).length := by simp
    have hg2 : Heap.get ((s.heap ++ r.lay s.heap.length).set a (mk (items.set i (some (r.root s.heap.length))))) a =
        mk (items.set i (some (r.root s.heap.length))) := heap_get_set _ _ _ (by simp; omega)
    have hs2 : ({ s with pos := s.pos + r.ser.length, heap := (s.heap ++ r.lay s.heap.length).set a (mk (items.set i (some (r.root s.heap.length)))) } : RSt).data.drop
        ({ s with pos := s.pos + r.ser.length, heap := (s.heap ++ r.lay s.heap.length).set a (mk (items.set i (some (r.root s.heap.length)))) } : RSt).pos =
        sersAll rs ++ rest := by
      show s.data.drop (s.pos + r.ser.length) = _
      rw [← List.drop_drop, hs']
      simp
    have ihh := ih (fun q hq => hok q (by simp [hq])) (fun q hq => hhg q (by simp [hq])) (g + 1) (i + 1)
      (items.set i (some (r.root s.heap.length)))
      { s with pos := s.pos + r.ser.length, heap := (s.heap ++ r.lay s.heap.length).set a (mk (items.set i (some (r.root s.heap.length)))) } rest
      (by simp [needSeq] at hf; omega) hs2 hg2 hR
    unfold fillSlots
    simp only [List.length_cons]
    simp only [StateT.run_bind, e1]
    simp only [bind, Except.bind]
    change (setSlot a i (r.root s.heap.length) >>= fun _ => fillSlots cfg (g + 1) depth a what (i + 1) rs.length : RM Unit).run _ = _
    rw [StateT.run_bind, e2]
    simp only [bind, Except.bind]
    erw [ihh]
    simp only [hlen2, layAll, rootsAll, fillT, sersAll, List.map_cons, List.flatten_cons, List.length_append]
    have hset2 : ∀ (R : List Obj) (T1 T2 : Obj), ((s.heap ++ r.lay s.heap.length).set a T1 ++ R).set a T2 = (s.heap ++ r.lay s.heap.length ++ R).set a T2 := by
      intro R T1 T2
      have h1 : ((s.heap ++ r.lay s.heap.length).set a T1 ++ R).set a T2 =
          ((s.heap ++ r.lay s.heap.length).set a T1).set a T2 ++ R :=
        List.set_append_left a T2 (by simp; omega)
      have h2 : (s.heap ++ r.lay s.heap.length ++ R).set a T2 = (s.heap ++ r.lay s.heap.length).set a T2 ++ R :=
        List.set_append_left a T2 (by simp; omega)
      rw [h1, h2, List.set_set]
    rw [hset2]
    simp [List.append_assoc, Nat.add_assoc]

theorem rootsAll_length : ∀ (rs : List RSpec) (b : Nat), (rootsAll rs b).length = rs.length
  | [], _ => rfl
  | r :: rs, b => by simp [rootsAll, rootsAll_length rs]

theorem readTuple_specs (cfg : Cfg) (f depth : Nat) (hd : depth + 1 ≤ maxDepth) (rs : List RSpec)
    (hok : ∀ r ∈ rs, r.ok cfg) (hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth) (h1 : rs ≠ [])
    (h3 : rs.length ≤ cfg.maxSlots) (hf : needSeq rs ≤ f) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = sersAll rs ++ rest) (hR : s.refs.length < 0x7ffffffe) :
    (readTuple cfg (f + 1) (depth + 1) false rs.length).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + (sersAll rs).length, heap := s.heap ++ ([.tuple ((rootsAll rs (s.heap.length + 1)).map some)] ++ layAll rs (s.heap.length + 1)) }) := by
  unfold readTuple
  have hne : rs.length ≠ 0 := fun h => h1 (List.length_eq_zero_iff.mp h)
  have hnm : ¬ rs.length > cfg.maxSlots := by omega
  simp only [hne, hnm, ite_false, if_false]
  simp only [StateT.run_bind]
  have ha : (alloc (Obj.tuple (List.replicate rs.length none))).run s =
      .ok (.ref s.heap.length, { s with heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] }) := rfl
  erw [ha]
  simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  erw [hri]
  simp only [bind, Except.bind]
  have hfill := fillSlots_specs cfg (depth + 1) s.heap.length "tuple" Obj.tuple
    (fun st i x items hg => setSlot_tuple s.heap.length i x st items hg) (by intro items hh; cases hh) rs hok hhg f 0
    (List.replicate rs.length none) { s with refs := s.refs, heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] } rest
    hf hs (heap_get_append _ _) hR
  change (fillSlots cfg f (depth + 1) s.heap.length "tuple" 0 rs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]
  simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (s.heap.length + 1)
  have hfr := fillT_replicate (rootsAll rs (s.heap.length + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.tuple (List.replicate rs.length none)] ++ layAll rs (s.heap.length + 1)).set s.heap.length
      (Obj.tuple ((rootsAll rs (s.heap.length + 1)).map some)) =
      s.heap ++ ([Obj.tuple ((rootsAll rs (s.heap.length + 1)).map some)] ++ layAll rs (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add] at hfill ⊢
  rw [hfr, hset2]
  rfl

def tupleSSpec (rs : List RSpec) : RSpec :=
  ⟨41 :: rs.length :: sersAll rs, fun b => [.tuple ((rootsAll rs (b + 1)).map some)] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 1, hgtSeq rs + 1⟩

theorem hgtSeq_ge (rs : List RSpec) : ∀ r ∈ rs, r.hgt ≤ hgtSeq rs := by
  induction rs with
  | nil => simp
  | cons q qs ih =>
    intro r hr
    simp only [List.mem_cons] at hr
    simp only [hgtSeq]
    rcases hr with rfl | hr
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih r hr) (Nat.le_max_right _ _)

theorem tupleSSpec_ok (cfg : Cfg) (rs : List RSpec) (hok : ∀ r ∈ rs, r.ok cfg) (h1 : rs ≠ [])
    (h2 : rs.length < 256) (h3 : rs.length ≤ cfg.maxSlots) : (tupleSSpec rs).ok cfg := by
  intro depth fuel s rest hd hf hs hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleSSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleSSpec] at hd; omega
  have hs' : s.data.drop s.pos = 41 :: rs.length :: (sersAll rs ++ rest) := by simpa [tupleSSpec] using hs
  have hn1 : 1 ≤ needSeq rs := by
    cases rs with
    | nil => simp [needSeq]
    | cons r rs => simp only [needSeq]; omega
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleSSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = rs.length :: (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  have e1 := rByte_run { s with pos := s.pos + 1 } rs.length (sersAll rs ++ rest) hs1 (by omega)
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) false n : RM (Option Val)).run _ = _
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hb, e1]
  simp only [bind, Except.bind]
  show (readTuple cfg (f + 1) (depth + 1) false rs.length).run { s with pos := s.pos + 1 + 1 } = _
  have hsr : ({ s with pos := s.pos + 1 + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 + 1 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 1) = _
    exact drop_succ_of _ _ _ hs1
  have := readTuple_specs cfg f depth (by omega) rs hok hhg h1 h3 (by simp only [tupleSSpec] at hf; omega) { s with pos := s.pos + 1 + 1 } rest hsr hR
  erw [this]
  simp [tupleSSpec, Nat.add_assoc]
  omega

def tupleLSpec (rs : List RSpec) : RSpec :=
  ⟨40 :: (longLE rs.length ++ sersAll rs), fun b => [.tuple ((rootsAll rs (b + 1)).map some)] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 1, hgtSeq rs + 1⟩

theorem tupleLSpec_ok (cfg : Cfg) (rs : List RSpec) (hok : ∀ r ∈ rs, r.ok cfg) (h1 : rs ≠ [])
    (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) : (tupleLSpec rs).ok cfg := by
  intro depth fuel s rest hd hf hs hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleLSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleLSpec] at hd; omega
  have hs' : s.data.drop s.pos = 40 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [tupleLSpec] using hs
  have hn1 : 1 ≤ needSeq rs := by
    cases rs with
    | nil => simp [needSeq]
    | cons r rs => simp only [needSeq]; omega
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleLSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "tuple" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]
  simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]
  erw [hbp]
  have hsr : ({ s with pos := s.pos + 1 + 4 } : RSt).data.drop ({ s with pos := s.pos + 1 + 4 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _
    rw [← List.drop_drop, drop_succ_of s _ _ hs']
    simp [longLE]
  have := readTuple_specs cfg f depth (by omega) rs hok hhg h1 h3 (by simp only [tupleLSpec] at hf; omega) { s with pos := s.pos + 1 + 4 } rest hsr hR
  erw [this]
  simp [tupleLSpec, Nat.add_assoc]
  omega

theorem readList_specs (cfg : Cfg) (f depth : Nat) (rs : List RSpec)
    (hok : ∀ r ∈ rs, r.ok cfg) (hhg : ∀ r ∈ rs, depth + r.hgt ≤ maxDepth)
    (h3 : rs.length ≤ cfg.maxSlots) (hf : needSeq rs ≤ f) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = sersAll rs ++ rest) (hR : s.refs.length < 0x7ffffffe) :
    (StateT.bind (alloc (Obj.list (List.replicate rs.length none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg f depth a "list" 0 rs.length) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref s.heap.length), { s with pos := s.pos + (sersAll rs).length, heap := s.heap ++ ([.list ((rootsAll rs (s.heap.length + 1)).map some)] ++ layAll rs (s.heap.length + 1)) }) := by
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have ha : (alloc (Obj.list (List.replicate rs.length none))).run s =
      .ok (.ref s.heap.length, { s with heap := s.heap ++ [Obj.list (List.replicate rs.length none)] }) := rfl
  erw [hbr, ha]
  simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  erw [hbr, hri]
  simp only [bind, Except.bind]
  have hfill := fillSlots_specs cfg depth s.heap.length "list" Obj.list
    (fun st i x items hg => setSlot_list s.heap.length i x st items hg) (by intro items hh; cases hh) rs hok hhg f 0
    (List.replicate rs.length none) { s with refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } rest
    hf hs (heap_get_append _ _) hR
  change (fillSlots cfg f depth s.heap.length "list" 0 rs.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]
  simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (s.heap.length + 1)
  have hfr := fillT_replicate (rootsAll rs (s.heap.length + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.list (List.replicate rs.length none)] ++ layAll rs (s.heap.length + 1)).set s.heap.length
      (Obj.list ((rootsAll rs (s.heap.length + 1)).map some)) =
      s.heap ++ ([Obj.list ((rootsAll rs (s.heap.length + 1)).map some)] ++ layAll rs (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add] at hfill ⊢
  rw [hfr, hset2]
  rfl

def listSpec (rs : List RSpec) : RSpec :=
  ⟨91 :: (longLE rs.length ++ sersAll rs), fun b => [.list ((rootsAll rs (b + 1)).map some)] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 1, hgtSeq rs + 1⟩

theorem listSpec_ok (cfg : Cfg) (rs : List RSpec) (hok : ∀ r ∈ rs, r.ok cfg)
    (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) : (listSpec rs).ok cfg := by
  intro depth fuel s rest hd hf hs hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [listSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [listSpec] at hd; omega
  have hs' : s.data.drop s.pos = 91 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [listSpec] using hs
  have hn1 : 1 ≤ needSeq rs := by
    cases rs with
    | nil => simp [needSeq]
    | cons r rs => simp only [needSeq]; omega
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [listSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by
    simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "list" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by
      simp only [size32Max] at hl ⊢; omega
    simp only [h1, ite_false]
    simp
  have hnm : ¬ rs.length > cfg.maxSlots := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]
  simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]
  erw [hbp]
  simp only [hnm, ite_false]
  have hsr : ({ s with pos := s.pos + 1 + 4 } : RSt).data.drop ({ s with pos := s.pos + 1 + 4 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _
    rw [← List.drop_drop, drop_succ_of s _ _ hs']
    simp [longLE]
  have := readList_specs cfg (f + 1) (depth + 1) rs hok hhg h3 (by simp only [listSpec] at hf; omega) { s with pos := s.pos + 1 + 4 } rest hsr hR
  simp only [show decide (91 ≥ 128) = false from rfl]
  erw [this]
  simp [listSpec, Nat.add_assoc]
  omega

end PyLean.Pickle.Marshal
