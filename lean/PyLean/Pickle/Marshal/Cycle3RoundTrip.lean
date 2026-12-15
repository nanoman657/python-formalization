import PyLean.Pickle.Marshal.CycleTupleListRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem cyc3C_fill (cfg : Cfg) (g depth a : Nat) (ha : a = 2) (hd : depth + 1 ≤ maxDepth) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 114 :: (longLE 0 ++ rest)) (hr : s.refs = [some (.ref 0), some (.ref 1), some (.ref 2)])
    (hH : s.heap = [.list [none], .list [none], .list [none]]) :
    (fillSlots cfg (g + 2) depth a "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 5, heap := [.list [none], .list [none], .list [some (.ref 0)]] }) := by
  subst ha
  have r := rObject_ref cfg g depth hd s 0 (by omega) (by omega) rest (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hg : Heap.get s.heap 2 = .list [none] := by rw [hH]; rfl
  have hsl := setSlot_list 2 0 (.ref 0) { data := s.data, pos := s.pos + 5, refs := [some (.ref 0), some (.ref 1), some (.ref 2)], heap := s.heap, readable := s.readable, hashed := s.hashed } [none] hg
  unfold fillSlots
  simp only [StateT.run_bind]
  simp [hr] at r
  rw [r]
  simp only [bind, Except.bind]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hH, hr]
  rfl





theorem cyc3B_fill (cfg : Cfg) (g depth a : Nat) (ha : a = 1) (hd : depth + 2 ≤ maxDepth) (hm : 1 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 219 :: (longLE 1 ++ (114 :: (longLE 0 ++ rest)))) (hr : s.refs = [some (.ref 0), some (.ref 1)])
    (hH : s.heap = [.list [none], .list [none]]) :
    (fillSlots cfg (g + 4) depth a "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 10, heap := [.list [none], .list [some (.ref 2)], .list [some (.ref 0)]], refs := [some (.ref 0), some (.ref 1), some (.ref 2)] }) := by
  subst ha
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 2 := by rw [hH]; rfl
  have hin := cyc3C_fill cfg g (depth + 1) s.heap.length hLn (by omega)
    { s with pos := s.pos + 5, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.list (List.replicate 1 none)] } rest
    (by
      show s.data.drop (s.pos + 5) = _
      rw [← List.drop_drop, hs]; simp [longLE])
    (by simp [hr, hLn]) (by simp [hH])
  have r1 := rList1 cfg (g + 2) depth (by omega) hm s (114 :: (longLE 0 ++ rest)) (by simpa using hs) _ hin
  have hg1 : Heap.get [Obj.list [none], Obj.list [none], Obj.list [some (Val.ref 0)]] 1 = .list [none] := rfl
  have hsl := setSlot_list 1 0 (.ref 2) { s with pos := s.pos + 5 + 5, refs := s.refs ++ [some (.ref 2)], heap := [.list [none], .list [none], .list [some (.ref 0)]] } [none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hr]
  rfl



theorem cyc3A_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 3 ≤ maxDepth) (hm : 1 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (114 :: (longLE 0 ++ rest)))))) (hr : s.refs = [some (.ref 0)])
    (hH : s.heap = [.list [none]]) :
    (fillSlots cfg (g + 6) depth 0 "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 15, heap := [.list [some (.ref 1)], .list [some (.ref 2)], .list [some (.ref 0)]], refs := [some (.ref 0), some (.ref 1), some (.ref 2)] }) := by
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hin := cyc3B_fill cfg g (depth + 1) s.heap.length hLn (by omega) hm
    { s with pos := s.pos + 5, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.list (List.replicate 1 none)] } rest
    (by
      show s.data.drop (s.pos + 5) = _
      rw [← List.drop_drop, hs]; simp [longLE])
    (by simp [hr, hLn]) (by simp [hH])
  have r1 := rList1 cfg (g + 4) depth (by omega) hm s (219 :: (longLE 1 ++ (114 :: (longLE 0 ++ rest)))) (by simpa using hs) _ hin
  have hg1 : Heap.get [Obj.list [none], Obj.list [some (Val.ref 2)], Obj.list [some (Val.ref 0)]] 0 = .list [none] := rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + 5 + 10, refs := [some (.ref 0), some (.ref 1), some (.ref 2)], heap := [.list [none], .list [some (.ref 2)], .list [some (.ref 0)]] } [none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hr]
  rfl




theorem cyc3_reads (cfg : Cfg) (hm : 1 ≤ cfg.maxSlots) :
    loadsCore cfg (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))))) =
      .ok (.ref 0, [.list [some (.ref 1)], .list [some (.ref 2)], .list [some (.ref 0)]]) := by
  generalize hD : (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))))) = D
  have hlen : D.length = 20 := by rw [← hD]; simp [longLE]
  have hd0 : D.drop 0 = 219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)))))) := by rw [← hD]; rfl
  have hd5 : D.drop 5 = 219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (114 :: (longLE 0 ++ []))))) := by rw [← hD]; simp [longLE]
  have hN : 6 ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := 20, refs := [some (.ref 0), some (.ref 1), some (.ref 2)], heap := [.list [some (.ref 1)], .list [some (.ref 2)], .list [some (.ref 0)]] } 6 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 6 := ⟨fuel - 6, by omega⟩
    have hfill := cyc3A_fill cfg g 1 (by simp [maxDepth]) hm
      { data := D, pos := 5, refs := [] ++ [some (.ref 0)], heap := [] ++ [Obj.list (List.replicate 1 none)] } [] hd5 rfl rfl
    have := rList1 cfg (g + 6) 0 (by simp [maxDepth]) hm { data := D } (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) (by simpa using hd0) _ hfill
    simpa using this)


theorem cyc3_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 1)]) (h1 : h.get 1 = .list [some (.ref 2)])
    (h2 : h.get 2 = .list [some (.ref 0)])
    (hu0 : wcfg.unique (.ref 0) = false) (hu1 : wcfg.unique (.ref 1) = false) (hu2 : wcfg.unique (.ref 2) = false)
    (hst : 4 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 + 128) % 256 :: (longLE 1 ++ ((91 + 128) % 256 :: (longLE 1 ++ ((91 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))))) := by
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  have hm0 : marksIncomplete h (.ref 0) = false := by simp [marksIncomplete, h0]
  have hi1 : isInternedStr h (.ref 1) = false := by simp [isInternedStr, h1]
  have hm1 : marksIncomplete h (.ref 1) = false := by simp [marksIncomplete, h1]
  have hi2 : isInternedStr h (.ref 2) = false := by simp [isInternedStr, h2]
  have hm2 : marksIncomplete h (.ref 2) = false := by simp [marksIncomplete, h2]
  obtain ⟨m, hm⟩ : ∃ m, 3 * wcfg.stack = m + 12 := ⟨3 * wcfg.stack - 12, by omega⟩
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (m + 16) + 1 + 1 by omega]
  show (match (wObject wcfg h version ac (m + 16 + 1 + 1) 0 0 false (some (.ref 0))).run
      { table := if version ≥ 3 then some [] else none } with
    | .ok (_, s) => Except.ok s.out
    | .error e => Except.error e.toPy) = _
  have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
  rw [hif]
  have hsec : ∀ s : WSt, s.table = some [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)] →
      (wObject wcfg h version ac (m + 11 + 1) 3 3 false (some (.ref 0))).run s =
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)], out := s.out ++ ([114 % 256] ++ longLE 0) }) := by
    intro s hs
    have := wObject_shared_second wcfg h version ac (m + 11) 3 3 0 ⟨_, rfl⟩ hv hu0 (by simp [maxDepth])
      (by omega) hi0 s [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)] hs 0 (by simp [tableGet]) (by simp [bit31])
    rw [this]
    obtain ⟨o, t⟩ := s
    simp only at hs
    subst hs
    rfl
  have hc : ∀ s : WSt, s.table = some [(Val.ref 0, 0), (Val.ref 1, 1)] →
      (wObject wcfg h version ac (m + 12 + 1 + 1) 2 2 false (some (.ref 2))).run s =
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)], out := s.out ++ ((91 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) }) := by
    intro s hs
    refine wObject_shared_first_dep wcfg h version ac (m + 12) 2 2 2 _ [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)] hi2 hm2 hv hu2
      (by simp [maxDepth]) (by omega) [(Val.ref 0, 0), (Val.ref 1, 1)] (by simp [tableGet]) (by simp) ?_ s hs
    intro s' hs'
    exact wList1_body wcfg h version ac (m + 11) (2 + 1) (2 + 1) 2 (.ref 0) _ [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)] [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)]
      h2 (fun s'' hs'' => hsec s'' hs'') s' (by simpa using hs')
  have hb : ∀ s : WSt, s.table = some [(Val.ref 0, 0)] →
      (wObject wcfg h version ac (m + 14 + 1 + 1) 1 1 false (some (.ref 1))).run s =
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)], out := s.out ++ ((91 + 128) % 256 :: (longLE 1 ++ ((91 + 128) % 256 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))) }) := by
    intro s hs
    refine wObject_shared_first_dep wcfg h version ac (m + 14) 1 1 1 _ [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)] hi1 hm1 hv hu1
      (by simp [maxDepth]) (by omega) [(Val.ref 0, 0)] (by simp [tableGet]) (by simp) ?_ s hs
    intro s' hs'
    exact wList1_body wcfg h version ac (m + 13) (1 + 1) (1 + 1) 1 (.ref 2) _ [(Val.ref 0, 0), (Val.ref 1, 1)] [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)]
      h1 (fun s'' hs'' => hc s'' hs'') s' (by simpa using hs')
  have hroot := wObject_shared_first_dep wcfg h version ac (m + 16) 0 0 0 _ [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)] hi0 hm0 hv hu0
    (by simp [maxDepth]) (by omega) [] (by simp [tableGet]) (by simp)
    (fun s' hs' => wList1_body wcfg h version ac (m + 15) (0 + 1) (0 + 1) 0 (.ref 1) _ [(Val.ref 0, 0)] [(Val.ref 0, 0), (Val.ref 1, 1), (Val.ref 2, 2)]
      h0 (fun s'' hs'' => hb s'' hs'') s' (by simpa using hs'))
    { table := some [] } rfl
  rw [hroot]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]


/-- **A cycle through three lists.** For a heap whose addresses 0, 1, 2 are lists holding just address 1, 2, 0
(`a = []; b = [a]; c = [b]; a.append(c)`, dumped from `a`, whose item is `c`), all with a
reference count above one, written at version 3 or later with room for four C frames, and read by a reader whose
allocation cap allows one slot: `marshal.dumps` writes `[` with `FLAG_REF` and the count 1 three times, then
`TYPE_REF` and the index 0; `marshal.loads` of those bytes reads three lists, each holding the next and the last
holding the first. -/
def Cycle3RoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool), 3 ≤ version →
    h.get 0 = .list [some (.ref 1)] → h.get 1 = .list [some (.ref 2)] → h.get 2 = .list [some (.ref 0)] →
    wcfg.unique (.ref 0) = false → wcfg.unique (.ref 1) = false → wcfg.unique (.ref 2) = false →
    4 ≤ wcfg.stack → 1 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))))) ∧
      loadsCore cfg (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))))))) =
        .ok (.ref 0, [.list [some (.ref 1)], .list [some (.ref 2)], .list [some (.ref 0)]])

theorem cycle3RoundTrip_proven : Cycle3RoundTrip := by
  intro wcfg cfg h version ac hv h0 h1 h2 hu0 hu1 hu2 hst hm
  refine ⟨?_, cyc3_reads cfg hm⟩
  rw [cyc3_writes wcfg h version ac hv h0 h1 h2 hu0 hu1 hu2 hst]

end PyLean.Pickle.Marshal
