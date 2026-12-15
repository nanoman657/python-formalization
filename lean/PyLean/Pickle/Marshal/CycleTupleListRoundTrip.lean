import PyLean.Pickle.Marshal.CycleListTupleRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem cycLInner_fill (cfg : Cfg) (g depth a : Nat) (ha : a = 1) (hd : depth + 1 ≤ maxDepth) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 114 :: (longLE 0 ++ rest)) (hr : s.refs = [some (.ref 0), some (.ref 1)])
    (hH : s.heap = [.tuple [none], .list [none]]) :
    (fillSlots cfg (g + 2) depth a "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 5, heap := [.tuple [none], .list [some (.ref 0)]] }) := by
  subst ha
  have r := rObject_ref cfg g depth hd s 0 (by omega) (by omega) rest (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hg : Heap.get s.heap 1 = .list [none] := by rw [hH]; rfl
  have hsl := setSlot_list 1 0 (.ref 0) { data := s.data, pos := s.pos + 5, refs := [some (.ref 0), some (.ref 1)], heap := s.heap, readable := s.readable, hashed := s.hashed } [none] hg
  unfold fillSlots
  simp only [StateT.run_bind]
  simp [hr] at r
  rw [r]
  simp only [bind, Except.bind]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hH, hr]
  rfl




theorem cycLOuter_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (hm : 1 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 219 :: (longLE 1 ++ (114 :: (longLE 0 ++ rest)))) (hr : s.refs = [some (.ref 0)])
    (hH : s.heap = [.tuple [none]]) :
    (fillSlots cfg (g + 4) depth 0 "tuple" 0 1).run s =
      .ok ((), { s with pos := s.pos + 10, heap := [.tuple [some (.ref 1)], .list [some (.ref 0)]], refs := [some (.ref 0), some (.ref 1)] }) := by
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hin := cycLInner_fill cfg g (depth + 1) s.heap.length hLn (by omega)
    { s with pos := s.pos + 5, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.list (List.replicate 1 none)] } rest
    (by
      show s.data.drop (s.pos + 5) = _
      rw [← List.drop_drop, hs]; simp [longLE])
    (by simp [hr, hLn]) (by simp [hH])
  have r1 := rList1 cfg (g + 2) depth (by omega) hm s (114 :: (longLE 0 ++ rest)) (by simpa using hs) _ hin
  have hg1 : Heap.get [Obj.tuple [none], Obj.list [none]] 0 = .tuple [none] := rfl
  have hsl := setSlot_tuple 0 0 (.ref 1) { s with pos := s.pos + 5 + 5, refs := s.refs ++ [some (.ref 1)], heap := [.tuple [none], .list [some (.ref 0)]] } [none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hr]
  rfl


theorem cycTL_reads (cfg : Cfg) (hm : 1 ≤ cfg.maxSlots) :
    loadsCore cfg (169 :: 1 :: (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)))) =
      .ok (.ref 0, [.tuple [some (.ref 1)], .list [some (.ref 0)]]) := by
  generalize hD : (169 :: 1 :: (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)))) = D
  have hlen : D.length = 12 := by rw [← hD]; simp [longLE]
  have hd0 : D.drop 0 = 169 :: 1 :: (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) := by rw [← hD]; rfl
  have hd2 : D.drop 2 = 219 :: (longLE 1 ++ (114 :: (longLE 0 ++ []))) := by rw [← hD]; simp [longLE]
  have hN : 5 ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := 12, refs := [some (.ref 0), some (.ref 1)], heap := [.tuple [some (.ref 1)], .list [some (.ref 0)]] } 5 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 5 := ⟨fuel - 5, by omega⟩
    have hfill := cycLOuter_fill cfg g 1 (by simp [maxDepth]) hm
      { data := D, pos := 2, refs := [] ++ [some (.ref 0)], heap := [] ++ [Obj.tuple (List.replicate 1 none)] } [] hd2 rfl rfl
    have := rTuple1 cfg (g + 4) 0 (by simp [maxDepth]) hm { data := D } (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) (by simpa using hd0) _ hfill
    simpa using this)

theorem cycTL_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 4 ≤ version) (h0 : h.get 0 = .tuple [some (.ref 1)]) (h1 : h.get 1 = .list [some (.ref 0)])
    (hu0 : wcfg.unique (.ref 0) = false) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((41 + 128) % 256 :: (1 % 256 :: ((91 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) := by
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
    have := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 1) 2 2 0 ⟨_, rfl⟩ (by omega) hu0 (by simp [maxDepth])
      (by omega) hi0 s [(Val.ref 0, 0), (Val.ref 1, 1)] hs 0 (by simp [tableGet]) (by simp [bit31])
    rw [this]
    obtain ⟨o, t⟩ := s
    simp only at hs
    subst hs
    rfl
  have hinner : ∀ s : WSt, s.table = some [(Val.ref 0, 0)] →
      (wObject wcfg h version ac (3 * wcfg.stack + 3 + 1) 1 1 false (some (.ref 1))).run s =
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1)], out := s.out ++ ((91 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) }) := by
    intro s hs
    refine wObject_shared_first_dep wcfg h version ac (3 * wcfg.stack + 2) 1 1 1 _ [(Val.ref 0, 0), (Val.ref 1, 1)] hi1 hm1 (by omega) hu1
      (by simp [maxDepth]) (by omega) [(Val.ref 0, 0)] (by simp [tableGet]) (by simp) ?_ s hs
    intro s' hs'
    exact wList1_body wcfg h version ac (3 * wcfg.stack + 1) (1 + 1) (1 + 1) 1 (.ref 0) _ [(Val.ref 0, 0), (Val.ref 1, 1)] [(Val.ref 0, 0), (Val.ref 1, 1)]
      h1 (fun s'' hs'' => hsec s'' hs'') s' (by simpa using hs')
  have hroot := wObject_shared_first_dep wcfg h version ac (3 * wcfg.stack + 4) 0 0 0 _ [(Val.ref 0, 0), (Val.ref 1, 1)] hi0 hm0 (by omega) hu0
    (by simp [maxDepth]) (by omega) [] (by simp [tableGet]) (by simp)
    (fun s' hs' => wTuple1_body wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 0 (.ref 1) _ [(Val.ref 0, 0)] [(Val.ref 0, 0), (Val.ref 1, 1)]
      hv h0 (fun s'' hs'' => hinner s'' hs'') s' (by simpa using hs'))
    { table := some [] } rfl
  rw [hroot]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]





/-- **A cycle through a tuple and a list, tuple at the root.** As `CycleListTupleRoundTrip` with the roles swapped
(`l = []; t = (l,); l.append(t)` dumped from `t`): `)` with `FLAG_REF`, the count 1, `[` with `FLAG_REF`, the count 1,
then `TYPE_REF` and the index 0. -/
def CycleTupleListRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool), 4 ≤ version →
    h.get 0 = .tuple [some (.ref 1)] → h.get 1 = .list [some (.ref 0)] →
    wcfg.unique (.ref 0) = false → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack → 1 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok (169 :: 1 :: (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)))) ∧
      loadsCore cfg (169 :: 1 :: (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)))) =
        .ok (.ref 0, [.tuple [some (.ref 1)], .list [some (.ref 0)]])

theorem cycleTupleListRoundTrip_proven : CycleTupleListRoundTrip := by
  intro wcfg cfg h version ac hv h0 h1 hu0 hu1 hst hm
  refine ⟨?_, cycTL_reads cfg hm⟩
  rw [cycTL_writes wcfg h version ac hv h0 h1 hu0 hu1 hst]

end PyLean.Pickle.Marshal
