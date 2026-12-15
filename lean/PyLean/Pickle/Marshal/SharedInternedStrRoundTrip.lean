import PyLean.Pickle.Marshal.SharedLeavesRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem wObject_first_h (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g depth cstack a : Nat) (B : List Nat)
    (hflag : (cfg.unique (.ref a) && !isInternedStr h (.ref a)) = false) (hm : marksIncomplete h (.ref a) = false)
    (hw : Writes (wComplexObject cfg h version ac (g + 1) (depth + 1) (cstack + 1) false (.ref a) 128) B)
    (hv : 3 ≤ version)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack)
    (s : WSt) (t : List (Val × Nat)) (hs : s.table = some t) (hnt : tableGet t (.ref a) = none)
    (ht : t.length < 0x7fffffff) :
    (wObject cfg h version ac (g + 1 + 1) depth cstack false (some (.ref a))).run s =
      .ok ((), { s with table := some (t ++ [(.ref a, t.length)]), out := s.out ++ B }) := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hr : (wRef cfg h false version (.ref a)).run s = .ok (some 128, { s with table := some (t ++ [(.ref a, t.length)]) }) := by
    unfold wRef
    simp [hs, hnt, hflag, hm, show ¬ version < 3 by omega, bit31, show ¬ (t.length ≥ 0x7fffffff) by omega]
    rfl
  erw [hbr, hr]
  simp only [bind, Except.bind]
  exact hw _


theorem wObject_second_h (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g depth cstack a : Nat)
    (hx : ∃ o, h.get a = o) (hv : 3 ≤ version)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack)
    (hflag : (cfg.unique (.ref a) && !isInternedStr h (.ref a)) = false)
    (s : WSt) (t : List (Val × Nat)) (hs : s.table = some t) (w : Nat) (hnt : tableGet t (.ref a) = some w)
    (hw : w < bit31) :
    (wObject cfg h version ac (g + 1) depth cstack false (some (.ref a))).run s =
      .ok ((), { s with out := s.out ++ ([114 % 256] ++ longLE w) }) := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hr : (wRef cfg h false version (.ref a)).run s = .ok (none, { s with out := s.out ++ ([114 % 256] ++ longLE w) }) := by
    unfold wRef
    simp [hs, hnt, hflag, show ¬ version < 3 by omega, show ¬ (w ≥ bit31) by omega]
    rw [wByte_writes 114 s]
    simp only [bind, Except.bind]
    rw [wLong_writes (w : Int) _]
    simp [List.append_assoc]
    rw [hs]
    rfl
  erw [hbr, hr]
  rfl


def encG (lb : Nat → List Nat) : List Nat → List Nat → List Nat
  | [], _ => []
  | a :: r, P =>
    if a ∈ P then ([114 % 256] ++ longLE (P.idxOf a)) ++ encG lb r P
    else lb a ++ encG lb r (P ++ [a])

theorem wItemsG (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (lb : Nat → List Nat)
    (g d c : Nat) (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    ∀ (as P : List Nat) (s : WSt),
      (∀ a ∈ as, (wcfg.unique (.ref a) && !isInternedStr h (.ref a)) = false ∧ marksIncomplete h (.ref a) = false ∧ Writes (wComplexObject wcfg h version ac (g + 1) (d + 1) (c + 1) false (.ref a) 128) (lb a)) →
      s.table = some (tblFrom 0 P) → P.length + as.length < 0x7fffffff →
      ((as.map (fun a => some (Val.ref a))).forM fun x => wObject wcfg h version ac (g + 1 + 1) d c false x).run s =
        .ok ((), { s with table := some (tblFrom 0 (finalP as P)), out := s.out ++ encG lb as P }) := by
  intro as
  induction as with
  | nil =>
    intro P s _ hs _
    show Except.ok _ = Except.ok _
    obtain ⟨o, t⟩ := s
    simp only at hs
    subst hs
    simp [finalP, encG]
  | cons a as ih =>
    intro P s hall hs hlen
    obtain ⟨hf, hmk, hwb⟩ := hall a (by simp)
    have hall' : ∀ b ∈ as, (wcfg.unique (.ref b) && !isInternedStr h (.ref b)) = false ∧ marksIncomplete h (.ref b) = false ∧ Writes (wComplexObject wcfg h version ac (g + 1) (d + 1) (c + 1) false (.ref b) 128) (lb b) :=
      fun b hb => hall b (by simp [hb])
    have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hlen' : P.length + as.length + 1 < 0x7fffffff := by
      have : (a :: as).length = as.length + 1 := rfl
      omega
    show (wObject wcfg h version ac (g + 1 + 1) d c false (some (Val.ref a)) >>= fun _ =>
      (as.map (fun a => some (Val.ref a))).forM fun x => wObject wcfg h version ac (g + 1 + 1) d c false x).run s = _
    by_cases hm : a ∈ P
    · have hnt : tableGet (tblFrom 0 P) (.ref a) = some (P.idxOf a) := by
        rw [tableGet_tblFrom]; simp [hm]
      have hlt : P.idxOf a < P.length := List.idxOf_lt_length_iff.mpr hm
      have f2 := wObject_second_h wcfg h version ac (g + 1) d c a ⟨_, rfl⟩ hv hd hc hf s (tblFrom 0 P) hs (P.idxOf a) hnt
        (by simp [bit31]; omega)
      erw [hbr, f2]
      simp only [bind, Except.bind]
      erw [ih P { s with out := s.out ++ ([114 % 256] ++ longLE (P.idxOf a)) } hall' hs (by omega)]
      simp [finalP, encG, hm, List.append_assoc]
    · have hnt : tableGet (tblFrom 0 P) (.ref a) = none := by
        rw [tableGet_tblFrom]; simp [hm]
      have f1 := wObject_first_h wcfg h version ac g d c a (lb a) hf hmk hwb hv hd hc s (tblFrom 0 P) hs hnt
        (by rw [tblFrom_length]; omega)
      erw [hbr, f1]
      simp only [bind, Except.bind]
      have ht : (tblFrom 0 P) ++ [(Val.ref a, (tblFrom 0 P).length)] = tblFrom 0 (P ++ [a]) := by
        rw [tblFrom_length, show (P.length) = 0 + P.length by omega, tblFrom_append]
      erw [ih (P ++ [a]) { s with table := some (tblFrom 0 P ++ [(Val.ref a, (tblFrom 0 P).length)]), out := s.out ++ lb a } hall'
        (by show some _ = _; rw [ht]) (by simp; omega)]
      simp [finalP, encG, hm, List.append_assoc, ht]




def poolObjsG (lo : Nat → Obj) (P : List Nat) : List Obj := P.map lo

theorem fillG (cfg : Cfg) (lb : Nat → List Nat) (lo : Nat → Obj) (F0 g depth : Nat) (hF0 : F0 ≤ g + 1) (hd : depth + 1 ≤ maxDepth) :
    ∀ (suf P : List Nat) (done : List (Option Val)) (s : RSt) (rest : List Nat),
      (∀ a ∈ suf, ∀ (f : Nat), F0 ≤ f → ∀ (s : RSt) (rest : List Nat), s.data.drop s.pos = lb a ++ rest → s.refs.length < 0x7ffffffe → (rObject cfg (f + 1) depth).run s = .ok (some (.ref s.heap.length), { s with pos := s.pos + (lb a).length, heap := s.heap ++ [lo a], refs := s.refs ++ [some (.ref s.heap.length)] })) →
      P.length + suf.length < 0x7fffffff →
      s.data.drop s.pos = encG lb suf P ++ rest →
      s.heap = [.list (done ++ List.replicate suf.length none)] ++ poolObjsG lo P →
      s.refs = poolRefs P.length →
      (fillSlots cfg (suf.length + g + 2) depth 0 "list" done.length suf.length).run s =
        .ok ((), { s with pos := s.pos + (encG lb suf P).length,
                          heap := [.list (done ++ slotsOf suf P)] ++ poolObjsG lo (finalP suf P),
                          refs := poolRefs (finalP suf P).length }) := by
  intro suf
  induction suf with
  | nil =>
    intro P done s rest _ _ hs hH hR
    obtain ⟨d0, p0, r0, h0, rd⟩ := s
    simp only at hH hR
    subst hH hR
    simp [fillSlots, finalP, slotsOf, encG]
    rfl
  | cons a r ih =>
    intro P done s rest hl hlen hs hH hR
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hl' : ∀ b ∈ r, ∀ (f : Nat), F0 ≤ f → ∀ (s : RSt) (rest : List Nat), s.data.drop s.pos = lb b ++ rest → s.refs.length < 0x7ffffffe → (rObject cfg (f + 1) depth).run s = .ok (some (.ref s.heap.length), { s with pos := s.pos + (lb b).length, heap := s.heap ++ [lo b], refs := s.refs ++ [some (.ref s.heap.length)] }) := fun b hb => hl b (by simp [hb])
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
      have hs' : s.data.drop s.pos = 114 :: (longLE (P.idxOf a) ++ (encG lb r P ++ rest)) := by
        rw [hs]; simp [encG, hm]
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
          = [.list ((done ++ [some (Val.ref (1 + P.idxOf a))]) ++ List.replicate r.length none)] ++ poolObjsG lo P := by
        rw [hH, set_replicate_none]; rfl
      have ih' := ih P (done ++ [some (Val.ref (1 + P.idxOf a))])
        { data := s.data, pos := s.pos + 5, refs := s.refs, heap := List.set s.heap 0 (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (1 + List.idxOf a P))))), readable := s.readable, hashed := s.hashed }
        rest hl' (by omega) (by
          show s.data.drop (s.pos + 5) = _
          rw [← List.drop_drop, hs]; simp [encG, hm, longLE]) hh2 hR
      simp only [List.length_append, List.length_singleton] at ih'
      rw [ih']
      simp [encG, hm, slotsOf, finalP, List.append_assoc]
      have hll : (longLE (P.idxOf a : Int)).length = 4 := rfl
      omega
    · have hs' : s.data.drop s.pos = lb a ++ (encG lb r (P ++ [a]) ++ rest) := by
        rw [hs]; simp [encG, hm]
      have hHl : s.heap.length = 1 + P.length := by rw [hH]; simp [poolObjsG]; omega
      have r1' : (rObject cfg (r.length + g + 2) depth).run s = .ok (some (.ref s.heap.length),
          { s with pos := s.pos + (lb a).length, heap := s.heap ++ [lo a], refs := s.refs ++ [some (.ref s.heap.length)] }) :=
        hl a (by simp) (r.length + g + 1) (by omega) s _ hs' (by rw [hR]; simp [poolRefs]; have : (a :: r).length = r.length + 1 := rfl; omega)
      have hg : Heap.get (s.heap ++ [lo a]) 0 = .list (done ++ List.replicate (r.length + 1) none) := by
        rw [hH]; rfl
      have hsl := setSlot_list 0 done.length (.ref s.heap.length)
        { s with pos := s.pos + (lb a).length, heap := s.heap ++ [lo a], refs := s.refs ++ [some (.ref s.heap.length)] } _ hg
      simp only [StateT.run_bind, r1']
      simp only [bind, Except.bind]
      erw [hbr', hsl]
      simp only [bind, Except.bind]
      have hrefs2 : s.refs ++ [some (Val.ref (List.length s.heap))] = poolRefs (P ++ [a]).length := by
        rw [hR, hHl, List.length_append, List.length_singleton, poolRefs_succ]
      have hh2 : List.set (s.heap ++ [lo a]) 0
          (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (List.length s.heap)))))
          = [.list ((done ++ [some (Val.ref (1 + P.length))]) ++ List.replicate r.length none)] ++ poolObjsG lo (P ++ [a]) := by
        rw [hHl, set_replicate_none]
        rw [hH]
        simp [poolObjsG]
      have ih' := ih (P ++ [a]) (done ++ [some (Val.ref (1 + P.length))])
        { data := s.data, pos := s.pos + (lb a).length, refs := s.refs ++ [some (Val.ref (List.length s.heap))], heap := List.set (s.heap ++ [lo a]) 0 (Obj.list ((done ++ List.replicate (r.length + 1) none).set done.length (some (Val.ref (List.length s.heap))))), readable := s.readable, hashed := s.hashed }
        rest hl' (by simp; omega) (by
          show s.data.drop (s.pos + (lb a).length) = _
          rw [← List.drop_drop, hs]
          simp only [encG, hm, if_false]
          rw [List.append_assoc, List.drop_left]) hh2 hrefs2
      simp only [List.length_append, List.length_singleton] at ih'
      rw [ih']
      simp [encG, hm, slotsOf, finalP, List.append_assoc]
      exact ⟨by omega, (idxOf_snoc_new a P hm).symm⟩



theorem encG_length_ge (lb : Nat → List Nat) (hpos : ∀ a, 1 ≤ (lb a).length) : ∀ (as P : List Nat), as.length ≤ (encG lb as P).length := by
  intro as
  induction as with
  | nil => intro P; simp [encG]
  | cons a r ih =>
    intro P
    by_cases hm : a ∈ P
    · have := ih P
      simp [encG, hm, longLE]
      omega
    · have := ih (P ++ [a])
      have h1 := hpos a
      simp [encG, hm]
      omega

theorem sharedG_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) (lb : Nat → List Nat)
    (as : List Nat) (h0 : h.get 0 = .list (as.map fun a => some (Val.ref a)))
    (hall : ∀ a ∈ as, (wcfg.unique (.ref a) && !isInternedStr h (.ref a)) = false ∧ marksIncomplete h (.ref a) = false ∧ Writes (wComplexObject wcfg h version ac (3 * wcfg.stack + 2 + 1) (0 + 1 + 1) (0 + 1 + 1) false (.ref a) 128) (lb a))
    (hu0 : wcfg.unique (.ref 0) = true) (hst : 2 ≤ wcfg.stack) (hn : as.length < 0x7fffffff) :
    dumpsCore wcfg h (.ref 0) version ac = .ok ((91 % 256 :: longLE as.length) ++ encG lb as []) := by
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
  have f := wItemsG wcfg h version ac hv lb (3 * wcfg.stack + 2) (0 + 1) (0 + 1) (by simp [maxDepth]) (by omega) as [] 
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



theorem sharedG_reads (cfg : Cfg) (lb : Nat → List Nat) (lo : Nat → Obj) (F0 : Nat) (as : List Nat)
    (hF0b : F0 ≤ (encG lb as []).length + 20)
    (hpos : ∀ a, 1 ≤ (lb a).length)
    (hl : ∀ a ∈ as, ∀ (f : Nat), F0 ≤ f → ∀ (s : RSt) (rest : List Nat), s.data.drop s.pos = lb a ++ rest → s.refs.length < 0x7ffffffe → (rObject cfg (f + 1) 1).run s = .ok (some (.ref s.heap.length), { s with pos := s.pos + (lb a).length, heap := s.heap ++ [lo a], refs := s.refs ++ [some (.ref s.heap.length)] }))
    (hn : as.length < 0x7fffffff) (hm : as.length ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG lb as []) =
      .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG lo (finalP as [])) := by
  generalize hD : ((91 % 256 :: longLE as.length) ++ encG lb as []) = D
  have hlen := encG_length_ge lb hpos as []
  have hDl : D.length = 5 + (encG lb as []).length := by rw [← hD]; simp [longLE]; omega
  have hd0 : D.drop 0 = 91 :: (longLE as.length ++ (encG lb as [] ++ [])) := by rw [← hD]; simp
  have hd5 : D.drop 5 = encG lb as [] ++ [] := by rw [← hD]; simp [longLE]
  have hN : as.length + 2 ≤ 4 * D.length + 7 := by omega
  have hN' : as.length + F0 + 2 ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := D.length, refs := poolRefs (finalP as []).length,
      heap := [.list (slotsOf as [])] ++ poolObjsG lo (finalP as []) } (as.length + F0 + 2) hN' (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = as.length + g + 2 := ⟨fuel - as.length - 2, by omega⟩
    have hfill := fillG cfg lb lo F0 g 1 (by omega) (by simp [maxDepth]) as [] [] { data := D, pos := 5, heap := [] ++ [Obj.list (List.replicate as.length none)] } []
      (fun a ha f hf s rest hs hrl => hl a ha f hf s rest hs hrl) (by simpa using hn) hd5 (by simp [poolObjsG]) (by simp [poolRefs])
    have := rListN cfg (as.length + g + 2) 0 (by simp [maxDepth]) as.length hn hm { data := D } (encG lb as [] ++ []) (by simpa using hd0) _ hfill
    simpa [hDl] using this)





theorem strI_W (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a fuel d c : Nat) (hv4 : 4 ≤ version) (s : List Nat)
    (hg : h.get a = .str s true) (ha : isAscii s = true) (hl : s.length < 256) :
    Writes (wComplexObject wcfg h version ac (fuel + 1) d c false (.ref a) 128) (218 :: (s.length :: s)) := by
  have hb := isAscii_lt s ha
  have ha' : version ≥ 4 ∧ isAscii s = true := ⟨by omega, ha⟩
  rw [wComplexObject]
  simp only [hg]
  simp only [ha', hl, and_self, Bool.and_true, decide_true, if_true, if_false, Bool.false_eq_true]
  have := ((wByte_writes (90 + 128)).seq (wShortPString_writes s hb))
  refine Writes.congr this ?_
  simp [Nat.mod_eq_of_lt hl]

theorem strI_R (cfg : Cfg) (s : List Nat) (hl : s.length < 256) (f depth : Nat) (hd : depth + 1 ≤ maxDepth)
    (st : RSt) (rest : List Nat) (hs : st.data.drop st.pos = (218 :: (s.length :: s)) ++ rest) :
    (rObject cfg (f + 1) depth).run st = .ok (some (.ref st.heap.length),
      { st with pos := st.pos + (218 :: (s.length :: s)).length, heap := st.heap ++ [.str s true], refs := st.refs ++ [some (.ref st.heap.length)] }) := by
  have := rObject_ascii cfg f depth hd 218 true true (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))) s hl st rest (by simpa using hs)
  simp only [strObj, Bool.true_or, if_true] at this
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using this


theorem sharing_preservedG (lo : Nat → Obj) (as : List Nat) :
    (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
      ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
    (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
      (poolObjsG lo (finalP as []))[m]? = some (lo a)) := by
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
    · simp only [poolObjsG, List.getElem?_map]
      rw [List.getElem?_eq_getElem (hF a ha), List.getElem_idxOf (hF a ha)]
      rfl


/-- **Sharing of interned strings.** For a list (not shared) of references to interned ASCII strings of fewer than 256
characters (any repetition pattern, as in the names tuple of a code object), written at version 4 or later with room
for two C frames: `marshal.dumps` writes `[`, the count and for each item `Z` with `FLAG_REF`, the length and the
characters at its first visit (an interned string is registered in the reference table whatever its reference count),
or `TYPE_REF` with the table index of its first visit at every later one; `marshal.loads` of those bytes reads the list
whose slots are the addresses of the distinct strings in order of first visit, so items that were the same string are
the same object, and the object at an item's slot is the interned string of that item. -/
def SharedInternedStrRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (ss : Nat → List Nat) (as : List Nat), 4 ≤ version →
    h.get 0 = .list (as.map fun a => some (Val.ref a)) →
    (∀ a ∈ as, h.get a = .str (ss a) true ∧ isAscii (ss a) = true ∧ (ss a).length < 256) →
    wcfg.unique (.ref 0) = true → 2 ≤ wcfg.stack → as.length < 0x7fffffff → as.length ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE as.length) ++ encG (fun a => 218 :: ((ss a).length :: ss a)) as []) ∧
      loadsCore cfg ((91 % 256 :: longLE as.length) ++ encG (fun a => 218 :: ((ss a).length :: ss a)) as []) =
        .ok (.ref 0, [.list (slotsOf as [])] ++ poolObjsG (fun a => Obj.str (ss a) true) (finalP as [])) ∧
      (∀ (i j a b : Nat), as[i]? = some a → as[j]? = some b →
        ((slotsOf as [])[i]? = (slotsOf as [])[j]? ↔ a = b)) ∧
      (∀ (i a : Nat), as[i]? = some a → ∃ m, (slotsOf as [])[i]? = some (some (Val.ref (1 + m))) ∧
        (poolObjsG (fun a => Obj.str (ss a) true) (finalP as []))[m]? = some (Obj.str (ss a) true))

theorem sharedInternedStrRoundTrip_proven : SharedInternedStrRoundTrip := by
  intro wcfg cfg h version ac ss as hv4 h0 hall hu0 hst hn hm
  have hpos : ∀ a, 1 ≤ (218 :: ((ss a).length :: ss a)).length := fun a => by simp
  refine ⟨?_, ?_, (sharing_preservedG (fun a => Obj.str (ss a) true) as).1, (sharing_preservedG (fun a => Obj.str (ss a) true) as).2⟩
  · refine sharedG_writes wcfg h version ac (by omega) (fun a => 218 :: ((ss a).length :: ss a)) as h0 ?_ hu0 hst hn
    intro a ha
    obtain ⟨hg, hasc, hlen⟩ := hall a ha
    refine ⟨by simp [isInternedStr, hg], by simp [marksIncomplete, hg], ?_⟩
    exact strI_W wcfg h version ac a _ _ _ hv4 (ss a) hg hasc hlen
  · refine sharedG_reads cfg (fun a => 218 :: ((ss a).length :: ss a)) (fun a => Obj.str (ss a) true) 0 as (by omega) hpos ?_ hn hm
    intro a ha f _ st rest hs _
    obtain ⟨hg, hasc, hlen⟩ := hall a ha
    exact strI_R cfg (ss a) hlen f 1 (by simp [maxDepth]) st rest hs

end PyLean.Pickle.Marshal
