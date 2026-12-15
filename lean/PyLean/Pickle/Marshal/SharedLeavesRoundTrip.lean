import PyLean.Pickle.Marshal.CycleTupleDictRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

/-- The table of a pool of distinct objects, numbered from `j`: the writer's `w_ref` table after the first visits. -/
def tblFrom (j : Nat) : List Nat → List (Val × Nat)
  | [] => []
  | a :: P => (Val.ref a, j) :: tblFrom (j + 1) P

theorem tblFrom_length (j : Nat) (P : List Nat) : (tblFrom j P).length = P.length := by
  induction P generalizing j with
  | nil => rfl
  | cons a P ih => simp [tblFrom, ih]

theorem tblFrom_append (j : Nat) (P : List Nat) (a : Nat) :
    tblFrom j P ++ [(Val.ref a, j + P.length)] = tblFrom j (P ++ [a]) := by
  induction P generalizing j with
  | nil => simp [tblFrom]
  | cons b P ih =>
    simp only [tblFrom, List.cons_append, List.length_cons]
    rw [show j + (P.length + 1) = (j + 1) + P.length by omega, ih (j + 1)]

theorem tableGet_tblFrom (j : Nat) (P : List Nat) (a : Nat) :
    tableGet (tblFrom j P) (Val.ref a) = if a ∈ P then some (j + P.idxOf a) else none := by
  induction P generalizing j with
  | nil => simp [tblFrom, tableGet]
  | cons b P ih =>
    by_cases hab : b = a
    · subst hab; simp [tblFrom, tableGet]
    · have := ih (j + 1)
      simp only [tblFrom, tableGet] at this ⊢
      simp [List.find?_cons, hab, Ne.symm hab]
      rw [this]
      by_cases ha : a ∈ P
      · simp [ha, List.idxOf_cons, show ¬ ((b == a) = true) by simpa using hab]
        omega
      · simp [ha]


theorem idxOf_append_mem (a : Nat) (P Q : List Nat) (h : a ∈ P) : (P ++ Q).idxOf a = P.idxOf a := by
  induction P with
  | nil => simp at h
  | cons b P ih =>
    by_cases hab : b = a
    · subst hab; simp
    · have h' : a ∈ P := by simpa [Ne.symm hab] using h
      simp [List.idxOf_cons, show ¬ ((b == a) = true) by simpa using hab, ih h']

theorem idxOf_snoc_new (a : Nat) (P : List Nat) (h : a ∉ P) : (P ++ [a]).idxOf a = P.length := by
  induction P with
  | nil => simp
  | cons b P ih =>
    have hab : ¬ b = a := fun e => h (by simp [e])
    have h' : a ∉ P := fun e => h (by simp [e])
    simp [List.idxOf_cons, show ¬ ((b == a) = true) by simpa using hab, ih h']


/-- The pool after visiting the objects `as` in order from the pool `P`: an object is added at its first visit. -/
def finalP : List Nat → List Nat → List Nat
  | [], P => P
  | a :: r, P => finalP r (if a ∈ P then P else P ++ [a])

/-- The bytes the writer writes for the visits `as` from the pool `P` (ints): the int with `FLAG_REF` at the first visit,
`TYPE_REF` and the table index at the later ones. -/
def encS (val : Nat → Int) : List Nat → List Nat → List Nat
  | [], _ => []
  | a :: r, P =>
    if a ∈ P then ([114 % 256] ++ longLE (P.idxOf a)) ++ encS val r P
    else intBytes (val a) 128 ++ encS val r (P ++ [a])

theorem wItems_shared (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (val : Nat → Int)
    (g d c : Nat) (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    ∀ (as P : List Nat) (s : WSt),
      (∀ a ∈ as, h.get a = .int (val a) ∧ wcfg.unique (.ref a) = false ∧ ((b15 (val a).natAbs).length : Int) ≤ size32Max) →
      s.table = some (tblFrom 0 P) → P.length + as.length < 0x7fffffff →
      ((as.map (fun a => some (Val.ref a))).forM fun x => wObject wcfg h version ac (g + 1 + 1) d c false x).run s =
        .ok ((), { s with table := some (tblFrom 0 (finalP as P)), out := s.out ++ encS val as P }) := by
  intro as
  induction as with
  | nil =>
    intro P s _ hs _
    show Except.ok _ = Except.ok _
    obtain ⟨o, t⟩ := s
    simp only at hs
    subst hs
    simp [finalP, encS]
  | cons a as ih =>
    intro P s hall hs hlen
    obtain ⟨ha, hu, hl⟩ := hall a (by simp)
    have hall' : ∀ b ∈ as, h.get b = .int (val b) ∧ wcfg.unique (.ref b) = false ∧ ((b15 (val b).natAbs).length : Int) ≤ size32Max :=
      fun b hb => hall b (by simp [hb])
    have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hlen' : P.length + as.length + 1 < 0x7fffffff := by
      have : (a :: as).length = as.length + 1 := rfl
      omega
    show (wObject wcfg h version ac (g + 1 + 1) d c false (some (Val.ref a)) >>= fun _ =>
      (as.map (fun a => some (Val.ref a))).forM fun x => wObject wcfg h version ac (g + 1 + 1) d c false x).run s = _
    by_cases hm : a ∈ P
    · have hint : isInternedStr h (.ref a) = false := by simp [isInternedStr, ha]
      have hnt : tableGet (tblFrom 0 P) (.ref a) = some (P.idxOf a) := by
        rw [tableGet_tblFrom]; simp [hm]
      have hlt : P.idxOf a < P.length := List.idxOf_lt_length_iff.mpr hm
      have f2 := wObject_shared_second wcfg h version ac (g + 1) d c a ⟨_, rfl⟩ hv hu hd hc hint s (tblFrom 0 P) hs (P.idxOf a) hnt
        (by simp [bit31]; omega)
      erw [hbr, f2]
      simp only [bind, Except.bind]
      erw [ih P { s with out := s.out ++ ([114 % 256] ++ longLE (P.idxOf a)) } hall' hs (by omega)]
      simp [finalP, encS, hm, List.append_assoc]
    · have hnt : tableGet (tblFrom 0 P) (.ref a) = none := by
        rw [tableGet_tblFrom]; simp [hm]
      have f1 := wObject_shared_first wcfg h version ac g d c a (val a) ha hl hv hu hd hc s (tblFrom 0 P) hs hnt
        (by rw [tblFrom_length]; omega)
      erw [hbr, f1]
      simp only [bind, Except.bind]
      have ht : (tblFrom 0 P) ++ [(Val.ref a, (tblFrom 0 P).length)] = tblFrom 0 (P ++ [a]) := by
        rw [tblFrom_length, show (P.length) = 0 + P.length by omega, tblFrom_append]
      erw [ih (P ++ [a]) { s with table := some (tblFrom 0 P ++ [(Val.ref a, (tblFrom 0 P).length)]), out := s.out ++ intBytes (val a) 128 } hall'
        (by show some _ = _; rw [ht]) (by simp; omega)]
      simp [finalP, encS, hm, List.append_assoc, ht]


/-- The slot values the reader stores while reading `as` from the pool `P`: the address (in the loaded heap) of the
object of each item. -/
def slotsOf : List Nat → List Nat → List (Option Val)
  | [], _ => []
  | a :: r, P =>
    some (Val.ref (1 + (if a ∈ P then P else P ++ [a]).idxOf a)) :: slotsOf r (if a ∈ P then P else P ++ [a])

def poolRefs (m : Nat) : List (Option Val) := (List.range m).map fun j => some (Val.ref (1 + j))

def poolObjs (val : Nat → Int) (P : List Nat) : List Obj := P.map fun a => Obj.int (val a)

theorem poolRefs_succ (m : Nat) : poolRefs (m + 1) = poolRefs m ++ [some (Val.ref (1 + m))] := by
  simp [poolRefs, List.range_succ]

theorem set_replicate_none (done : List (Option Val)) (n : Nat) (x : Val) :
    (done ++ List.replicate (n + 1) none).set done.length (some x) = (done ++ [some x]) ++ List.replicate n none := by
  induction done with
  | nil => simp [List.replicate_succ]
  | cons d done ih =>
    simp only [List.cons_append, List.length_cons, List.set_cons_succ]
    rw [ih]


theorem rObject_ref_pool (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt) (m idx : Nat)
    (hidx : idx < m) (hm : m < 0x7fffffff) (hR : s.refs = poolRefs m) (rest : List Nat)
    (hs : s.data.drop s.pos = 114 :: (longLE idx ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref (1 + idx)), { s with pos := s.pos + 5 }) := by
  have r := rObject_ref cfg fuel depth hd s (idx : Int) (by omega) (by omega) rest hs
  rw [r]
  have hlen : s.refs.length = m := by rw [hR]; simp [poolRefs]
  have hg : s.refs.getD idx none = some (Val.ref (1 + idx)) := by
    rw [hR]; simp [poolRefs, hidx]
  simp only [hlen]
  rw [if_neg (by omega)]
  have hg' : s.refs[idx]?.getD none = some (Val.ref (1 + idx)) := by simpa [List.getD_eq_getElem?_getD] using hg
  rw [Int.toNat_natCast, hg]

theorem fill_shared (cfg : Cfg) (val : Nat → Int) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) :
    ∀ (suf P : List Nat) (done : List (Option Val)) (s : RSt) (rest : List Nat),
      (∀ a ∈ suf, ((b15 (val a).natAbs).length : Int) ≤ size32Max) →
      P.length + suf.length < 0x7fffffff →
      s.data.drop s.pos = encS val suf P ++ rest →
      s.heap = [.list (done ++ List.replicate suf.length none)] ++ poolObjs val P →
      s.refs = poolRefs P.length →
      (fillSlots cfg (suf.length + g + 2) depth 0 "list" done.length suf.length).run s =
        .ok ((), { s with pos := s.pos + (encS val suf P).length,
                          heap := [.list (done ++ slotsOf suf P)] ++ poolObjs val (finalP suf P),
                          refs := poolRefs (finalP suf P).length }) := by
  intro suf
  induction suf with
  | nil =>
    intro P done s rest _ _ hs hH hR
    obtain ⟨d0, p0, r0, h0, rd⟩ := s
    simp only at hH hR
    subst hH hR
    simp [fillSlots, finalP, slotsOf, encS]
    rfl
  | cons a r ih =>
    intro P done s rest hl hlen hs hH hR
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hl' : ∀ b ∈ r, ((b15 (val b).natAbs).length : Int) ≤ size32Max := fun b hb => hl b (by simp [hb])
    have hla : ((b15 (val a).natAbs).length : Int) ≤ size32Max := hl a (by simp)
    have hlen1 : (a :: r).length = r.length + 1 := rfl
    obtain ⟨f, hf⟩ : ∃ f, (a :: r).length + g + 2 = f + 1 := ⟨(a :: r).length + g + 1, by omega⟩
    have hf' : f = r.length + g + 2 := by omega
    rw [hf, show (a :: r).length = r.length + 1 from rfl]
    unfold fillSlots
    subst hf'
    have hbr' : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    by_cases hm : a ∈ P
    · have hidx : P.idxOf a < P.length := List.idxOf_lt_length_iff.mpr hm
      have hs' : s.data.drop s.pos = 114 :: (longLE (P.idxOf a) ++ (encS val r P ++ rest)) := by
        rw [hs]; simp [encS, hm]
      have r1 := rObject_ref_pool cfg (r.length + g + 1) depth hd s P.length (P.idxOf a) hidx (by omega) hR _ hs'
      have r1' : (rObject cfg (r.length + g + 2) depth).run s = .ok (some (.ref (1 + P.idxOf a)), { s with pos := s.pos + 5 }) := r1
      have hg : Heap.get ({ s with pos := s.pos + 5 } : RSt).heap 0 = .list (done ++ List.replicate (r.length + 1) none) := by
        show Heap.get s.heap 0 = _
        rw [hH]; rfl
      have hsl := setSlot_list 0 done.length (.ref (1 + P.idxOf a)) { s with pos := s.pos + 5 } _ hg
      simp only [StateT.run_bind, r1']
      simp only [bind, Except.bind]
      erw [hbr', hsl]
      simp only [bind, Except.bind]
      have hh2 : List.set s.heap 0 (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (1 + List.idxOf a P)))))
          = [.list ((done ++ [some (Val.ref (1 + P.idxOf a))]) ++ List.replicate r.length none)] ++ poolObjs val P := by
        rw [hH, set_replicate_none]; rfl
      have ih' := ih P (done ++ [some (Val.ref (1 + P.idxOf a))])
        { data := s.data, pos := s.pos + 5, refs := s.refs, heap := List.set s.heap 0 (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (1 + List.idxOf a P))))), readable := s.readable, hashed := s.hashed }
        rest hl' (by omega) (by
          show s.data.drop (s.pos + 5) = _
          rw [← List.drop_drop, hs]; simp [encS, hm, longLE]) hh2 hR
      simp only [List.length_append, List.length_singleton] at ih'
      rw [ih']
      simp [encS, hm, slotsOf, finalP, List.append_assoc]
      have hll : (longLE (P.idxOf a : Int)).length = 4 := rfl
      omega
    · have hs' : s.data.drop s.pos = intBytes (val a) 128 ++ (encS val r (P ++ [a]) ++ rest) := by
        rw [hs]; simp [encS, hm]
      have r1 := rObject_int cfg (r.length + g + 1) depth hd (val a) true hla s _ (by simpa using hs')
      have hHl : s.heap.length = 1 + P.length := by rw [hH]; simp [poolObjs]; omega
      have r1' : (rObject cfg (r.length + g + 2) depth).run s = .ok (some (.ref s.heap.length),
          { s with pos := s.pos + (intBytes (val a) 128).length, heap := s.heap ++ [.int (val a)], refs := s.refs ++ [some (.ref s.heap.length)] }) := r1
      have hg : Heap.get (s.heap ++ [Obj.int (val a)]) 0 = .list (done ++ List.replicate (r.length + 1) none) := by
        rw [hH]; rfl
      have hsl := setSlot_list 0 done.length (.ref s.heap.length)
        { s with pos := s.pos + (intBytes (val a) 128).length, heap := s.heap ++ [.int (val a)], refs := s.refs ++ [some (.ref s.heap.length)] } _ hg
      simp only [StateT.run_bind, r1']
      simp only [bind, Except.bind]
      erw [hbr', hsl]
      simp only [bind, Except.bind]
      have hrefs2 : s.refs ++ [some (Val.ref (List.length s.heap))] = poolRefs (P ++ [a]).length := by
        rw [hR, hHl, List.length_append, List.length_singleton, poolRefs_succ]
      have hh2 : List.set (s.heap ++ [Obj.int (val a)]) 0
          (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (List.length s.heap)))))
          = [.list ((done ++ [some (Val.ref (1 + P.length))]) ++ List.replicate r.length none)] ++ poolObjs val (P ++ [a]) := by
        rw [hHl, set_replicate_none]
        rw [hH]
        simp [poolObjs]
      have ih' := ih (P ++ [a]) (done ++ [some (Val.ref (1 + P.length))])
        { data := s.data, pos := s.pos + (intBytes (val a) 128).length, refs := s.refs ++ [some (Val.ref (List.length s.heap))], heap := List.set (s.heap ++ [Obj.int (val a)]) 0 (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (List.length s.heap))))), readable := s.readable, hashed := s.hashed }
        rest hl' (by simp; omega) (by
          show s.data.drop (s.pos + (intBytes (val a) 128).length) = _
          rw [← List.drop_drop, hs]
          simp only [encS, hm, if_false]
          rw [List.append_assoc, List.drop_left]) hh2 hrefs2
      simp only [List.length_append, List.length_singleton] at ih'
      rw [ih']
      simp [encS, hm, slotsOf, finalP, List.append_assoc]
      exact ⟨by omega, (idxOf_snoc_new a P hm).symm⟩


theorem rListN (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (n : Nat) (hn : n < 0x7fffffff) (hm : n ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 91 :: (longLE n ++ rest)) (st' : RSt)
    (hfill : (fillSlots cfg g (depth + 1) s.heap.length "list" 0 n).run
      { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate n none)] } = .ok ((), st')) :
    (rObject cfg (g + 1) depth).run s = .ok (some (.ref s.heap.length), st') := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s 91 _ hs (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  refine (Reads.run_bind (rLong_reads (n : Int) (by omega) (by omega)) _ { s with pos := s.pos + 1 } rest (by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs])).trans ?_
  have hcs : checkSize (n : Int) "list" = (pure n : RM Nat) := by
    unfold checkSize
    have h1 : ¬ ((n : Int) < 0 ∨ (n : Int) > size32Max) := by simp only [size32Max]; omega
    simp only [h1, ite_false]
    simp
  rw [hcs]
  have hp4 : (longLE (n : Int)).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hnm : ¬ (n > cfg.maxSlots) := by omega
  have hdec : decide (91 ≥ 128) = false := rfl
  simp only [hnm, ite_false, hdec]
  have ha : (alloc (Obj.list (List.replicate n none))).run { s with pos := s.pos + 1 + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate n none)] }) := rfl
  erw [hbr, ha]
  simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (fillSlots cfg g (depth + 1) s.heap.length "list" 0 n >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind]
  rw [show s.pos + 1 + 4 = s.pos + 5 from rfl, hfill]
  rfl




theorem sharedLeaves_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (val : Nat → Int)
    (as : List Nat) (h0 : h.get 0 = .list (as.map fun a => some (Val.ref a)))
    (hall : ∀ a ∈ as, h.get a = .int (val a) ∧ wcfg.unique (.ref a) = false ∧ ((b15 (val a).natAbs).length : Int) ≤ size32Max)
    (hu0 : wcfg.unique (.ref 0) = true) (hst : 2 ≤ wcfg.stack) (hn : as.length < 0x7fffffff) :
    dumpsCore wcfg h (.ref 0) version ac = .ok ((91 % 256 :: longLE as.length) ++ encS val as []) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega]
  show (match (wObject wcfg h version ac (3 * wcfg.stack + 4 + 1 + 1) 0 0 false (some (.ref 0))).run
      { table := if version ≥ 3 then some [] else none } with
    | .ok (_, s) => Except.ok s.out
    | .error e => Except.error e.toPy) = _
  have hc : ¬ (0 + 1 > wcfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
  rw [hif]
  rw [wObject]
  simp only [hc, hd, ite_false]
  erw [hbr, wRef_zero wcfg h version (.ref 0) hu0 hi0]
  simp only [bind, Except.bind]
  rw [wComplexObject]
  simp only [h0]
  have e1 := wByte_writes (91 + 0) { table := some ([] : List (Val × Nat)) }
  have e2 := wSize_writes as.length (by simp only [size32Max]; omega) { out := [91 % 256], table := some ([] : List (Val × Nat)) }
  have f := wItems_shared wcfg h version ac hv val (3 * wcfg.stack + 2) (0 + 1) (0 + 1) (by simp [maxDepth]) (by omega) as [] 
    { out := [91 % 256] ++ longLE as.length, table := some ([] : List (Val × Nat)) } hall (by simp [tblFrom]) (by simpa using hn)
  simp only [List.length_map]
  change (match (wByte (91 + 0) >>= fun _ => wSize as.length >>= fun _ =>
      ((as.map fun a => some (Val.ref a)).forM fun x => wObject wcfg h version ac (3 * wcfg.stack + 2 + 1 + 1) (0 + 1) (0 + 1) false x)).run { table := some [] } with
    | Except.ok (fst, s) => Except.ok s.out
    | Except.error e => Except.error e.toPy) = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, e2]
  simp only [bind, Except.bind]
  erw [f]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]


theorem encS_length_ge (val : Nat → Int) : ∀ (as P : List Nat), as.length ≤ (encS val as P).length := by
  intro as
  induction as with
  | nil => intro P; simp [encS]
  | cons a r ih =>
    intro P
    by_cases hm : a ∈ P
    · have := ih P
      simp [encS, hm, longLE]
      omega
    · have := ih (P ++ [a])
      have h1 := intBytes_ne (val a) 128
      simp [encS, hm]
      omega

theorem sharedLeaves_reads (cfg : Cfg) (val : Nat → Int) (as : List Nat)
    (hl : ∀ a ∈ as, ((b15 (val a).natAbs).length : Int) ≤ size32Max)
    (hn : as.length < 0x7fffffff) (hm : as.length ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE as.length) ++ encS val as []) =
      .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjs val (finalP as [])) := by
  generalize hD : ((91 % 256 :: longLE as.length) ++ encS val as []) = D
  have hlen := encS_length_ge val as []
  have hDl : D.length = 5 + (encS val as []).length := by rw [← hD]; simp [longLE]; omega
  have hd0 : D.drop 0 = 91 :: (longLE as.length ++ (encS val as [] ++ [])) := by rw [← hD]; simp
  have hd5 : D.drop 5 = encS val as [] ++ [] := by rw [← hD]; simp [longLE]
  have hN : as.length + 2 ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := D.length, refs := poolRefs (finalP as []).length,
      heap := [.list (slotsOf as [])] ++ poolObjs val (finalP as []) } (as.length + 2) hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = as.length + g + 2 := ⟨fuel - as.length - 2, by omega⟩
    have hfill := fill_shared cfg val g 1 (by simp [maxDepth]) as [] [] { data := D, pos := 5, heap := [] ++ [Obj.list (List.replicate as.length none)] } []
      hl (by simpa using hn) hd5 (by simp [poolObjs]) (by simp [poolRefs])
    have := rListN cfg (as.length + g + 2) 0 (by simp [maxDepth]) as.length hn hm { data := D } (encS val as [] ++ []) (by simpa using hd0) _ hfill
    simpa [hDl] using this)



theorem finalP_ext : ∀ (r P : List Nat), ∃ Q, finalP r P = P ++ Q := by
  intro r
  induction r with
  | nil => intro P; exact ⟨[], by simp [finalP]⟩
  | cons a r ih =>
    intro P
    by_cases hm : a ∈ P
    · obtain ⟨Q, hQ⟩ := ih P
      exact ⟨Q, by simp [finalP, hm, hQ]⟩
    · obtain ⟨Q, hQ⟩ := ih (P ++ [a])
      exact ⟨[a] ++ Q, by simp [finalP, hm, hQ]⟩

theorem mem_finalP : ∀ (r P : List Nat) (a : Nat), a ∈ r → a ∈ finalP r P := by
  intro r
  induction r with
  | nil => intro P a h; simp at h
  | cons b r ih =>
    intro P a h
    obtain ⟨Q, hQ⟩ := finalP_ext r (if b ∈ P then P else P ++ [b])
    simp only [finalP]
    rcases List.mem_cons.mp h with rfl | h'
    · rw [hQ]
      by_cases hm : a ∈ P <;> simp [hm]
    · exact ih _ a h'

theorem slotsOf_eq : ∀ (as P : List Nat),
    slotsOf as P = as.map (fun a => some (Val.ref (1 + (finalP as P).idxOf a))) := by
  intro as
  induction as with
  | nil => intro P; simp [slotsOf, finalP]
  | cons a r ih =>
    intro P
    obtain ⟨Q, hQ⟩ := finalP_ext r (if a ∈ P then P else P ++ [a])
    have hmem : a ∈ (if a ∈ P then P else P ++ [a]) := by by_cases hm : a ∈ P <;> simp [hm]
    simp only [slotsOf, finalP, List.map_cons]
    rw [ih, hQ, idxOf_append_mem a _ Q hmem]

/-- The result is the sharing the input had: two slots are the same object exactly when the two items were, and the
object at the slot of an item is the int of that item. -/
theorem sharing_preserved (val : Nat → Int) (as : List Nat) :
    (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
      ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
    (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
      (poolObjs val (finalP as []))[m]? = some (Obj.int (val a))) := by
  have hF : ∀ a ∈ as, (finalP as []).idxOf a < (finalP as []).length := fun a ha =>
    List.idxOf_lt_length_iff.mpr (mem_finalP as [] a ha)
  refine ⟨?_, ?_⟩
  · intro i j a b hi hj
    have ha : a ∈ as := List.mem_of_getElem? hi
    have hb : b ∈ as := List.mem_of_getElem? hj
    rw [slotsOf_eq]
    simp only [List.getElem?_map, hi, hj, Option.map_some]
    constructor
    · intro h
      have h1 : (finalP as []).idxOf a = (finalP as []).idxOf b := by simpa using h
      have e1 := List.getElem_idxOf (hF a ha)
      have e2 := List.getElem_idxOf (hF b hb)
      rw [← e1, ← e2]
      simp only [h1]
    · intro h; subst h; rfl
  · intro i a hi
    have ha : a ∈ as := List.mem_of_getElem? hi
    refine ⟨(finalP as []).idxOf a, ?_, ?_⟩
    · rw [slotsOf_eq]; simp [List.getElem?_map, hi]
    · simp only [poolObjs, List.getElem?_map]
      rw [List.getElem?_eq_getElem (hF a ha), List.getElem_idxOf (hF a ha)]
      rfl

/-- **Sharing in a list.** For a heap whose address 0 is a list of references to int objects (any repetition pattern:
`as` lists the addresses, an address may occur several times), each int object having a reference count above one
(`wcfg.unique` false, so it is written with `FLAG_REF` at its first visit and as `TYPE_REF` at every later one) and the
list itself not shared, written at version 3 or later with room for two C frames, and read by a reader whose
allocation cap allows the list: `marshal.dumps` writes `[`, the count and then for each item the int with `FLAG_REF`
(first visit) or `TYPE_REF` with the table index of its first visit (`encS`), and `marshal.loads` of those bytes reads
the list whose slots are the addresses of the distinct ints, in order of first visit (`slotsOf`, `finalP`): the heap
is the list followed by one int for each distinct object, so items that were the same object are the same object. -/
def SharedLeavesRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (val : Nat → Int) (as : List Nat), 3 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .int (val a) ∧ wcfg.unique (.ref a) = false ∧ ((b15 (val a).natAbs).length : Int) ≤ size32Max) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac = .ok ((91 % 256 :: longLE as.length) ++ encS val as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encS val as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjs val (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjs val (finalP as []))[m]? = some (Obj.int (val a)))

theorem sharedLeavesRoundTrip_proven : SharedLeavesRoundTrip := by
  intro wcfg cfg h version ac val as hv h0 hall hu0 hst hn hm
  exact ⟨sharedLeaves_writes wcfg h version ac hv val as h0 hall hu0 hst hn,
    sharedLeaves_reads cfg val as (fun a ha => (hall a ha).2.2) hn hm, (sharing_preserved val as).1, (sharing_preserved val as).2⟩

end PyLean.Pickle.Marshal
