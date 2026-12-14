import PyLean.Pickle.Marshal.CycleListTupleRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem rTuple1L (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (hm : 1 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 168 :: (longLE 1 ++ rest)) (st' : RSt)
    (hfill : (fillSlots cfg g (depth + 1) s.heap.length "tuple" 0 1).run
      { s with pos := s.pos + 5, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.tuple (List.replicate 1 none)] } = .ok ((), st')) :
    (rObject cfg (g + 2) depth).run s = .ok (some (.ref s.heap.length), st') := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s 168 _ hs (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  refine (Reads.run_bind (rLong_reads (1 : Int) (by omega) (by omega)) _ { s with pos := s.pos + 1 } rest (by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs])).trans ?_
  have hcs : checkSize (1 : Int) "tuple" = (pure 1 : RM Nat) := by
    unfold checkSize
    simp [size32Max]
  rw [hcs]
  have hp4 : (longLE 1).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  unfold readTuple
  have hdec : decide (168 ≥ 128) = true := rfl
  have hnm : ¬ (1 > cfg.maxSlots) := by omega
  simp only [hdec, hnm, ite_false, show (1 : Nat) ≠ 0 from by omega]
  have ha : (alloc (Obj.tuple (List.replicate 1 none))).run { s with pos := s.pos + 1 + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.tuple (List.replicate 1 none)] }) := rfl
  have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (fillSlots cfg g (depth + 1) s.heap.length "tuple" 0 1 >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, show s.pos + 1 + 4 = s.pos + 5 from rfl, hfill]
  rfl


theorem cycTLOuter_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (hm : 1 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 168 :: (longLE 1 ++ (114 :: (longLE 0 ++ rest)))) (hr : s.refs = [some (.ref 0)])
    (hH : s.heap = [.list [none]]) :
    (fillSlots cfg (g + 5) depth 0 "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 10, heap := [.list [some (.ref 1)], .tuple [some (.ref 0)]], refs := [some (.ref 0), some (.ref 1)] }) := by
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hin := cycTInner_fill cfg g (depth + 1) s.heap.length hLn (by omega)
    { s with pos := s.pos + 5, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.tuple (List.replicate 1 none)] } rest
    (by
      show s.data.drop (s.pos + 5) = _
      rw [← List.drop_drop, hs]; simp [longLE])
    (by simp [hr, hLn]) (by simp [hH])
  have r1 := rTuple1L cfg (g + 2) depth (by omega) hm s (114 :: (longLE 0 ++ rest)) (by simpa using hs) _ hin
  have hg1 : Heap.get [Obj.list [none], Obj.tuple [none]] 0 = .list [none] := rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + 5 + 5, refs := s.refs ++ [some (.ref 1)], heap := [.list [none], .tuple [some (.ref 0)]] } [none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hr]
  rfl


theorem cycLTL_reads (cfg : Cfg) (hm : 1 ≤ cfg.maxSlots) :
    loadsCore cfg (219 :: (longLE 1 ++ (168 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) =
      .ok (.ref 0, [.list [some (.ref 1)], .tuple [some (.ref 0)]]) := by
  generalize hD : (219 :: (longLE 1 ++ (168 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) = D
  have hlen : D.length = 15 := by rw [← hD]; simp [longLE]
  have hd0 : D.drop 0 = 219 :: (longLE 1 ++ (168 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)))) := by rw [← hD]; rfl
  have hd5 : D.drop 5 = 168 :: (longLE 1 ++ (114 :: (longLE 0 ++ []))) := by rw [← hD]; simp [longLE]
  have hN : 5 ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := 15, refs := [some (.ref 0), some (.ref 1)], heap := [.list [some (.ref 1)], .tuple [some (.ref 0)]] } 5 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 5 := ⟨fuel - 5, by omega⟩
    have hfill := cycTLOuter_fill cfg g 1 (by simp [maxDepth]) hm
      { data := D, pos := 5, refs := [] ++ [some (.ref 0)], heap := [] ++ [Obj.list (List.replicate 1 none)] } [] hd5 rfl rfl
    have := rList1 cfg (g + 5) 0 (by simp [maxDepth]) hm { data := D } (168 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) (by simpa using hd0) _ hfill
    simpa using this)



theorem wTuple1L_body (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g d c a : Nat) (x : Val) (B : List Nat)
    (T T' : List (Val × Nat)) (hv4 : version < 4) (hx : h.get a = .tuple [some x])
    (hitem : ∀ s : WSt, s.table = some T →
      (wObject wcfg h version ac (g + 1) d c false (some x)).run s = .ok ((), { s with table := some T', out := s.out ++ B }))
    (s : WSt) (hs : s.table = some T) :
    (wComplexObject wcfg h version ac (g + 2) d c false (.ref a) 128).run s =
      .ok ((), { s with table := some T', out := s.out ++ ((40 + 128) % 256 :: (longLE 1 ++ B)) }) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rw [wComplexObject]
  simp only [hx]
  have hcond : (decide (version ≥ 4) && decide ([some x].length < 256)) = false := by simp; omega
  simp only [hcond]
  simp only [Bool.false_eq_true, ite_false]
  have e1 := wByte_writes (40 + 128) s
  have e2 := wSize_writes 1 (by simp [size32Max]) { s with out := s.out ++ [(40 + 128) % 256] }
  change (wByte (40 + 128) >>= fun _ => wSize 1 >>= fun _ => (wObject wcfg h version ac (g + 1) d c false (some x) >>= fun _ => pure ())).run s = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, e2]
  simp only [bind, Except.bind]
  erw [hbr]
  rw [hitem]
  · simp only [bind, Except.bind]
    show Except.ok _ = Except.ok _
    simp [List.append_assoc]
  · exact hs




theorem cycLTL_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (hv4 : version < 4) (h0 : h.get 0 = .list [some (.ref 1)]) (h1 : h.get 1 = .tuple [some (.ref 0)])
    (hu0 : wcfg.unique (.ref 0) = false) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 + 128) % 256 :: (longLE 1 ++ ((40 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) := by
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  have hm0 : marksIncomplete h (.ref 0) = false := by simp [marksIncomplete, h0]
  have hi1 : isInternedStr h (.ref 1) = false := by simp [isInternedStr, h1]
  have hm1 : marksIncomplete h (.ref 1) = false := by simp [marksIncomplete, h1]
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega]
  show (match (wObject wcfg h version ac (3 * wcfg.stack + 4 + 1 + 1) 0 0 false (some (.ref 0))).run
      { table := if version ≥ 3 then some [] else none } with
    | .ok (_, s) => Except.ok s.out
    | .error e => Except.error e.toPy) = _
  have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
  rw [hif]
  have hsec : ∀ s : WSt, s.table = some [(Val.ref 0, 0), (Val.ref 1, 1)] →
      (wObject wcfg h version ac (3 * wcfg.stack + 1 + 1) 2 2 false (some (.ref 0))).run s =
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1)], out := s.out ++ ([114 % 256] ++ longLE 0) }) := by
    intro s hs
    have := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 1) 2 2 0 ⟨_, rfl⟩ hv hu0 (by simp [maxDepth])
      (by omega) hi0 s [(Val.ref 0, 0), (Val.ref 1, 1)] hs 0 (by simp [tableGet]) (by simp [bit31])
    rw [this]
    obtain ⟨o, t⟩ := s
    simp only at hs
    subst hs
    rfl
  have hinner : ∀ s : WSt, s.table = some [(Val.ref 0, 0)] →
      (wObject wcfg h version ac (3 * wcfg.stack + 3 + 1) 1 1 false (some (.ref 1))).run s =
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1)], out := s.out ++ ((40 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) }) := by
    intro s hs
    refine wObject_shared_first_dep wcfg h version ac (3 * wcfg.stack + 2) 1 1 1 _ [(Val.ref 0, 0), (Val.ref 1, 1)] hi1 hm1 hv hu1
      (by simp [maxDepth]) (by omega) [(Val.ref 0, 0)] (by simp [tableGet]) (by simp) ?_ s hs
    intro s' hs'
    exact wTuple1L_body wcfg h version ac (3 * wcfg.stack + 1) (1 + 1) (1 + 1) 1 (.ref 0) _ [(Val.ref 0, 0), (Val.ref 1, 1)] [(Val.ref 0, 0), (Val.ref 1, 1)]
      hv4 h1 (fun s'' hs'' => hsec s'' hs'') s' (by simpa using hs')
  have hroot := wObject_shared_first_dep wcfg h version ac (3 * wcfg.stack + 4) 0 0 0 _ [(Val.ref 0, 0), (Val.ref 1, 1)] hi0 hm0 hv hu0
    (by simp [maxDepth]) (by omega) [] (by simp [tableGet]) (by simp)
    (fun s' hs' => wList1_body wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 0 (.ref 1) _ [(Val.ref 0, 0)] [(Val.ref 0, 0), (Val.ref 1, 1)]
      h0 (fun s'' hs'' => hinner s'' hs'') s' (by simpa using hs'))
    { table := some [] } rfl
  rw [hroot]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]





/-- **A cycle through a list and a tuple, long tuple form.** As `CycleListTupleRoundTrip` at version 3, where the
tuple is written with `(` (`FLAG_REF` set) and a 32-bit count. -/
def CycleListTupleLongRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (ac : Bool),
    h.get 0 = .list [some (.ref 1)] → h.get 1 = .tuple [some (.ref 0)] →
    wcfg.unique (.ref 0) = false → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack → 1 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) 3 ac =
        .ok (219 :: (longLE 1 ++ (168 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) ∧
      loadsCore cfg (219 :: (longLE 1 ++ (168 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) =
        .ok (.ref 0, [.list [some (.ref 1)], .tuple [some (.ref 0)]])

theorem cycleListTupleLongRoundTrip_proven : CycleListTupleLongRoundTrip := by
  intro wcfg cfg h ac h0 h1 hu0 hu1 hst hm
  refine ⟨?_, cycLTL_reads cfg hm⟩
  rw [cycLTL_writes wcfg h 3 ac (by omega) (by omega) h0 h1 hu0 hu1 hst]

end PyLean.Pickle.Marshal
