import PyLean.Pickle.Marshal.SharedLeavesRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

/-- The bytes of a ring of `k` lists, each holding the next, the last holding the first: `[` with `FLAG_REF` and
the count 1 for each list, then `TYPE_REF` and the index 0. -/
def ringB : Nat → List Nat
  | 0 => [114 % 256] ++ longLE 0
  | k + 1 => 219 :: (longLE 1 ++ ringB k)

theorem ring_node (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (n : Nat)
    (hring : ∀ i, i < n → h.get i = .list [some (Val.ref ((i + 1) % n))])
    (hu : ∀ i, i < n → wcfg.unique (.ref i) = false) (hdep : n + 1 ≤ maxDepth) (hst : n + 1 ≤ wcfg.stack)
    (i g : Nat) (B : List Nat) (hi : i < n) (hg : 1 ≤ g)
    (hchild : ∀ s' : WSt, s'.table = some (tblFrom 0 (List.range (i + 1))) →
      (wObject wcfg h version ac g (i + 1) (i + 1) false (some (.ref ((i + 1) % n)))).run s' =
        .ok ((), { s' with table := some (tblFrom 0 (List.range n)), out := s'.out ++ B })) :
    ∀ s : WSt, s.table = some (tblFrom 0 (List.range i)) →
      (wObject wcfg h version ac (g + 2) i i false (some (.ref i))).run s =
        .ok ((), { s with table := some (tblFrom 0 (List.range n)), out := s.out ++ ((91 + 128) % 256 :: (longLE 1 ++ B)) }) := by
  intro s hs
  have hd2 : n + 1 ≤ 2000 := by simpa [maxDepth] using hdep
  have hi1 : isInternedStr h (.ref i) = false := by simp [isInternedStr, hring i hi]
  have hm1 : marksIncomplete h (.ref i) = false := by simp [marksIncomplete, hring i hi]
  obtain ⟨g', rfl⟩ : ∃ g', g = g' + 1 := ⟨g - 1, by omega⟩
  have ht : tblFrom 0 (List.range i) ++ [(Val.ref i, (tblFrom 0 (List.range i)).length)] = tblFrom 0 (List.range (i + 1)) := by
    have e := tblFrom_append 0 (List.range i) i
    rw [List.length_range, Nat.zero_add] at e
    rw [tblFrom_length, List.length_range, List.range_succ]
    exact e
  refine wObject_shared_first_dep wcfg h version ac (g' + 1) i i i _ (tblFrom 0 (List.range n)) hi1 hm1 hv (hu i hi)
    (by omega) (by omega) (tblFrom 0 (List.range i)) ?_ (by rw [tblFrom_length]; simp; omega) ?_ s hs
  · rw [tableGet_tblFrom]; simp
  · intro s' hs'
    rw [ht] at hs'
    exact wList1_body wcfg h version ac g' (i + 1) (i + 1) i (.ref ((i + 1) % n)) B (tblFrom 0 (List.range (i + 1))) (tblFrom 0 (List.range n))
      (hring i hi) hchild s' hs'


theorem ring_w (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (n : Nat) (hn : 1 ≤ n)
    (hring : ∀ i, i < n → h.get i = .list [some (Val.ref ((i + 1) % n))])
    (hu : ∀ i, i < n → wcfg.unique (.ref i) = false) (hdep : n + 1 ≤ maxDepth) (hst : n + 1 ≤ wcfg.stack) :
    ∀ (r i f : Nat) (s : WSt), i + r + 1 = n → s.table = some (tblFrom 0 (List.range i)) →
      (wObject wcfg h version ac (f + 2 * r + 4) i i false (some (.ref i))).run s =
        .ok ((), { s with table := some (tblFrom 0 (List.range n)), out := s.out ++ ringB (r + 1) }) := by
  intro r
  induction r with
  | zero =>
    intro i f s hi hs
    have e : f + 2 * 0 + 4 = (f + 2) + 2 := by omega
    rw [e]
    have hmod : (i + 1) % n = 0 := by rw [show i + 1 = n by omega]; simp
    have hint : isInternedStr h (.ref 0) = false := by simp [isInternedStr, hring 0 (by omega)]
    have := ring_node wcfg h version ac hv n hring hu hdep hst i (f + 2) ([114 % 256] ++ longLE 0) (by omega) (by omega) (by
      intro s' hs'
      rw [hmod]
      have hs'' : s'.table = some (tblFrom 0 (List.range n)) := by rw [hs']; rw [show i + 1 = n by omega]
      have f2 := wObject_shared_second wcfg h version ac (f + 1) (i + 1) (i + 1) 0 ⟨_, rfl⟩ hv (hu 0 (by omega)) (by omega) (by omega) hint s'
        (tblFrom 0 (List.range n)) hs'' 0 (by
          rw [tableGet_tblFrom]
          have h0 : (List.range n).idxOf 0 = 0 := by
            obtain ⟨m, hm⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
            rw [hm, List.range_succ_eq_map]
            simp
          simp [h0]
          omega) (by simp [bit31])
      rw [f2]
      obtain ⟨o, t⟩ := s'
      simp only at hs''
      subst hs''
      rfl) s hs
    rw [this]
    simp [ringB]
  | succ r ih =>
    intro i f s hi hs
    have e : f + 2 * (r + 1) + 4 = (f + 2 * r + 4) + 2 := by omega
    rw [e]
    have hmod : (i + 1) % n = i + 1 := Nat.mod_eq_of_lt (by omega)
    have := ring_node wcfg h version ac hv n hring hu hdep hst i (f + 2 * r + 4) (ringB (r + 1)) (by omega) (by omega) (by
      intro s' hs'
      rw [hmod]
      exact ih (i + 1) f s' (by omega) (by simpa using hs')) s hs
    rw [this]
    simp [ringB]


theorem ring_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (n : Nat) (hn : 1 ≤ n)
    (hring : ∀ i, i < n → h.get i = .list [some (Val.ref ((i + 1) % n))])
    (hu : ∀ i, i < n → wcfg.unique (.ref i) = false) (hdep : n + 1 ≤ maxDepth) (hst : n + 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac = .ok (ringB n) := by
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega]
  show (match (wObject wcfg h version ac (3 * wcfg.stack + 4 + 1 + 1) 0 0 false (some (.ref 0))).run
      { table := if version ≥ 3 then some [] else none } with
    | .ok (_, s) => Except.ok s.out
    | .error e => Except.error e.toPy) = _
  have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
  rw [hif]
  obtain ⟨f, hf⟩ : ∃ f, 3 * wcfg.stack + 4 + 1 + 1 = f + 2 * (n - 1) + 4 := ⟨3 * wcfg.stack + 2 - 2 * (n - 1), by omega⟩
  rw [hf]
  have := ring_w wcfg h version ac hv n hn hring hu hdep hst (n - 1) 0 f { table := some [] } (by omega) (by simp [tblFrom])
  rw [this]
  show Except.ok _ = Except.ok _
  simp [show n - 1 + 1 = n by omega]

theorem ringB_length (k : Nat) : (ringB k).length = 5 * k + 5 := by
  induction k with
  | zero => simp [ringB, longLE]
  | succ k ih => simp [ringB, longLE] at ih ⊢; omega


/-- The reader's reference table after `m` lists of the ring were read: the addresses `0 … m-1`. -/
def ringRefs (m : Nat) : List (Option Val) := (List.range m).map fun j => some (Val.ref j)

theorem ringRefs_succ (m : Nat) : ringRefs (m + 1) = ringRefs m ++ [some (Val.ref m)] := by
  simp [ringRefs, List.range_succ]

/-- The lists `k, k+1, …` of the loaded ring (`t` of them): each holds the next one (the last holds the first). -/
def ringT (n k : Nat) : Nat → List Obj
  | 0 => []
  | t + 1 => Obj.list [some (Val.ref ((k + 1) % n))] :: ringT n (k + 1) t

theorem set_replicate_append (k : Nat) (x y : Obj) (T : List Obj) :
    (List.replicate (k + 1) x ++ T).set k y = List.replicate k x ++ (y :: T) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, List.set_cons_succ, ih, List.replicate_succ, List.cons_append]

theorem heap_get_replicate_app (k : Nat) (x : Obj) (T : List Obj) : Heap.get (List.replicate (k + 1) x ++ T) k = x := by
  unfold Heap.get
  rw [List.getD_eq_getElem?_getD, List.getElem?_append_left (by simp)]
  simp

theorem ring_fill (cfg : Cfg) (n : Nat) (hn : 1 ≤ n) (hm : 1 ≤ cfg.maxSlots) :
    ∀ (q k f d : Nat) (s : RSt) (rest : List Nat), k + q + 1 = n → d + q + 1 ≤ maxDepth →
      s.heap = List.replicate (k + 1) (Obj.list [none]) → s.refs = ringRefs (k + 1) →
      s.data.drop s.pos = ringB q ++ rest →
      (fillSlots cfg (f + 2 * q + 2) d k "list" 0 1).run s =
        .ok ((), { s with pos := s.pos + (ringB q).length, heap := List.replicate k (Obj.list [none]) ++ ringT n k (q + 1),
                          refs := ringRefs n }) := by
  intro q
  induction q with
  | zero =>
    intro k f d s rest hkn hd hH hR hs
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    rw [show f + 2 * 0 + 2 = (f + 1) + 1 by omega]
    have hs0 : s.data.drop s.pos = 114 :: (longLE (0 : Nat) ++ rest) := by rw [hs]; simp [ringB]
    have r := rObject_ref cfg f d (by omega) s 0 (by omega) (by omega) rest (by simpa using hs0)
    have hl : s.refs.length = k + 1 := by rw [hR]; simp [ringRefs]
    have r1 : (rObject cfg (f + 1) d).run s = .ok (some (.ref 0), { s with pos := s.pos + 5 }) := by
      rw [r]
      rw [if_neg (by omega)]
      have : s.refs.getD 0 none = some (Val.ref 0) := by rw [hR]; simp [ringRefs, List.range_succ_eq_map]
      rw [show Int.toNat 0 = 0 from rfl, this]
    have hg : Heap.get ({ s with pos := s.pos + 5 } : RSt).heap k = .list [none] := by
      show Heap.get s.heap k = _
      rw [hH, ← List.append_nil (List.replicate (k + 1) (Obj.list [none]))]
      exact heap_get_replicate_app k _ []
    have hsl := setSlot_list k 0 (.ref 0) { s with pos := s.pos + 5 } [none] hg
    unfold fillSlots
    simp only [StateT.run_bind, r1]
    simp only [bind, Except.bind]
    erw [hbr, hsl]
    simp only [bind, Except.bind]
    unfold fillSlots
    have hn' : n = k + 1 := by omega
    subst hn'
    have hmod : (k + 1) % (k + 1) = 0 := Nat.mod_self _
    rw [hH, hR]
    have hset : (List.replicate (k + 1) (Obj.list [none])).set k (Obj.list [some (Val.ref 0)]) =
        List.replicate k (Obj.list [none]) ++ [Obj.list [some (Val.ref 0)]] := by
      simpa using set_replicate_append k (Obj.list [none]) (Obj.list [some (Val.ref 0)]) []
    simp only [ringT, hmod, List.set_cons_zero, hset, List.append_nil, ringB]
    show Except.ok _ = Except.ok _
    simp [longLE]
  | succ q ih =>
    intro k f d s rest hkn hd hH hR hs
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hLn : s.heap.length = k + 1 := by rw [hH]; simp
    have hs0 : s.data.drop s.pos = 219 :: (longLE 1 ++ (ringB q ++ rest)) := by rw [hs]; simp [ringB]
    have hH' : ({ s with pos := s.pos + 5, refs := s.refs ++ [some (Val.ref (k + 1))], heap := s.heap ++ [Obj.list [none]] } : RSt).heap
        = List.replicate (k + 1 + 1) (Obj.list [none]) := by
      show s.heap ++ [Obj.list [none]] = _
      rw [hH]
      exact (List.replicate_succ' (n := k + 1) (a := Obj.list [none])).symm
    have hR' : ({ s with pos := s.pos + 5, refs := s.refs ++ [some (Val.ref (k + 1))], heap := s.heap ++ [Obj.list [none]] } : RSt).refs
        = ringRefs (k + 1 + 1) := by
      show s.refs ++ [some (Val.ref (k + 1))] = _
      rw [hR, ringRefs_succ (k + 1)]
    have hs' : ({ s with pos := s.pos + 5, refs := s.refs ++ [some (Val.ref (k + 1))], heap := s.heap ++ [Obj.list [none]] } : RSt).data.drop
        ({ s with pos := s.pos + 5, refs := s.refs ++ [some (Val.ref (k + 1))], heap := s.heap ++ [Obj.list [none]] } : RSt).pos = ringB q ++ rest := by
      show s.data.drop (s.pos + 5) = _
      rw [← List.drop_drop, hs0]; simp [longLE]
    have hin := ih (k + 1) f (d + 1) { s with pos := s.pos + 5, refs := s.refs ++ [some (Val.ref (k + 1))], heap := s.heap ++ [Obj.list [none]] } rest
      (by omega) (by omega) hH' hR' hs'
    have hfill : (fillSlots cfg (f + 2 * q + 2) (d + 1) s.heap.length "list" 0 1).run
        { s with pos := s.pos + 5, refs := s.refs ++ [some (Val.ref s.heap.length)], heap := s.heap ++ [Obj.list (List.replicate 1 none)] } =
        .ok ((), { s with pos := s.pos + 5 + (ringB q).length, heap := List.replicate (k + 1) (Obj.list [none]) ++ ringT n (k + 1) (q + 1), refs := ringRefs n }) := by
      rw [hLn]
      exact hin
    have r1 := rList1 cfg (f + 2 * q + 2) d (by omega) hm s (ringB q ++ rest) hs0 _ hfill
    rw [hLn] at r1
    have hg : Heap.get ({ s with pos := s.pos + 5 + (ringB q).length, heap := List.replicate (k + 1) (Obj.list [none]) ++ ringT n (k + 1) (q + 1), refs := ringRefs n } : RSt).heap k = .list [none] :=
      heap_get_replicate_app k _ _
    have hsl := setSlot_list k 0 (.ref (k + 1)) { s with pos := s.pos + 5 + (ringB q).length, heap := List.replicate (k + 1) (Obj.list [none]) ++ ringT n (k + 1) (q + 1), refs := ringRefs n } [none] hg
    rw [show f + 2 * (q + 1) + 2 = (f + 2 * q + 2 + 1) + 1 by omega]
    unfold fillSlots
    simp only [StateT.run_bind, r1]
    simp only [bind, Except.bind]
    erw [hbr, hsl]
    simp only [bind, Except.bind]
    unfold fillSlots
    have hmod : (k + 1) % n = k + 1 := Nat.mod_eq_of_lt (by omega)
    simp only [List.set_cons_zero, set_replicate_append, ringT, hmod]
    show Except.ok _ = Except.ok _
    simp [ringB, longLE, List.append_assoc]
    omega


theorem ring_reads (cfg : Cfg) (n : Nat) (hn : 1 ≤ n) (hm : 1 ≤ cfg.maxSlots) (hdep : n + 1 ≤ maxDepth) :
    loadsCore cfg (ringB n) = .ok (.ref 0, ringT n 0 n) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hlen : (ringB (m + 1)).length = 5 * (m + 1) + 5 := ringB_length _
  have hD : ringB (m + 1) = 219 :: (longLE 1 ++ (ringB m ++ [])) := by simp [ringB]
  generalize hDD : ringB (m + 1) = D at hlen hD
  have hd5 : D.drop 5 = ringB m ++ [] := by rw [hD]; simp [longLE]
  have hd0 : D.drop 0 = 219 :: (longLE 1 ++ (ringB m ++ [])) := by rw [hD]; rfl
  have hN : 2 * (m + 1) ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := D.length, refs := ringRefs (m + 1), heap := ringT (m + 1) 0 (m + 1) } (2 * (m + 1)) hN (fun fuel hf => by
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 2 * m + 2 := ⟨fuel - 2 * m - 2, by omega⟩
    have hfill := ring_fill cfg (m + 1) hn hm m 0 f 1 { data := D, pos := 5, refs := [] ++ [some (Val.ref 0)], heap := [] ++ [Obj.list (List.replicate 1 none)] } []
      (by omega) (by omega) (by simp) (by simp [ringRefs]) hd5
    have := rList1 cfg (f + 2 * m + 2) 0 (by simp [maxDepth]) hm { data := D } (ringB m ++ []) hd0 _ hfill
    have e : 5 + (ringB m).length = D.length := by rw [ringB_length m, hlen]; omega
    rw [e] at this
    exact this)


theorem ringT_length (n k t : Nat) : (ringT n k t).length = t := by
  induction t generalizing k with
  | zero => rfl
  | succ t ih => simp [ringT, ih]

theorem ringT_get (n : Nat) : ∀ (t k i : Nat), i < t →
    (ringT n k t)[i]? = some (Obj.list [some (Val.ref ((k + i + 1) % n))]) := by
  intro t
  induction t with
  | zero => intro k i hi; omega
  | succ t ih =>
    intro k i hi
    cases i with
    | zero => simp [ringT]
    | succ i =>
      simp only [ringT, List.getElem?_cons_succ]
      rw [ih (k + 1) i (by omega)]
      simp only [show k + 1 + i + 1 = k + (i + 1) + 1 by omega]

/-- **A ring of lists** (a cycle of any length). For `n ≥ 1` lists where list `i` holds just list `(i+1) mod n`
(`n = 1` is a list that contains itself, `n = 2` two lists that hold each other, …), all with a reference count above
one, written at version 3 or later with room for `n + 1` C frames (and `n + 1 ≤ MAX_MARSHAL_STACK_DEPTH`), and read by
a reader whose allocation cap allows one slot: `marshal.dumps` writes `[` with `FLAG_REF` and the count 1 for each of
the `n` lists, in order (each list is registered in the table before its item is written), then `TYPE_REF` and the
index 0 (`ringB n`); `marshal.loads` of those bytes reads `n` lists, list `i` holding list `(i+1) mod n`. -/
def RingRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (n : Nat), 3 ≤ version → 1 ≤ n →
    (∀ i, i < n → h.get i = .list [some (Val.ref ((i + 1) % n))]) →
    (∀ i, i < n → wcfg.unique (.ref i) = false) → n + 1 ≤ maxDepth → n + 1 ≤ wcfg.stack → 1 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac = .ok (ringB n) ∧
      loadsCore cfg (ringB n) = .ok (.ref 0, ringT n 0 n) ∧
      (ringT n 0 n).length = n ∧
      ∀ i, i < n → (ringT n 0 n)[i]? = some (Obj.list [some (Val.ref ((i + 1) % n))])

theorem ringRoundTrip_proven : RingRoundTrip := by
  intro wcfg cfg h version ac n hv hn hring hu hdep hst hm
  refine ⟨ring_writes wcfg h version ac hv n hn hring hu hdep hst, ring_reads cfg n hn hm hdep, ringT_length n 0 n, ?_⟩
  intro i hi
  rw [ringT_get n n 0 i hi]
  simp

end PyLean.Pickle.Marshal
