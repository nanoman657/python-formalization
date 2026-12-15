import PyLean.Pickle.Marshal.Cycle3RoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem cycDL_loop (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (hs1 : 1 ≤ cfg.hashStack)
    (he1 : 1 ≤ cfg.eqStack) (k : Val) (hk : AtomB k) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = aByte k :: 114 :: (longLE 0 ++ 48 :: rest)) (hr : s.refs = [some (.ref 0), some (.ref 1)])
    (hH : s.heap = [.list [none], .dict []]) :
    (dictLoop cfg (g + 3) depth 1).run s =
      .ok ((), { s with pos := s.pos + 7, heap := [.list [none], .dict [(k, .ref 0)]] }) := by
  obtain ⟨bk, hbk, hnk⟩ := hk
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
  have r1 := rObject_atom cfg (g + 1) depth hd s (aByte k) (114 :: (longLE 0 ++ 48 :: rest)) (by simpa using hs) k
    (atom_hv k bk hbk hnk) (by simp only [aByte]; omega)
  have hs' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      114 :: (longLE 0 ++ 48 :: rest) := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ (by simpa using hs)]
  have r2 := rObject_ref cfg (g + 1) depth hd { s with pos := s.pos + 1 } 0 (by omega) (by omega) (48 :: rest) (by simpa using hs')
  have r2' : (rObject cfg (g + 2) depth).run { s with pos := s.pos + 1 } = .ok (some (.ref 0), { s with pos := s.pos + 1 + 5 }) := by
    rw [show g + 2 = g + 1 + 1 from rfl, r2]
    simp [hr]
  obtain ⟨hs'', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
  obtain ⟨he'', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
  have hkA : IsAtom k := isAtom_of k ⟨bk, hbk, hnk⟩
  have hdn := dictSetItem_new s.heap s.hashed (cfg.hashVal s.heap) (hs'' + 1) he'' [] k (.ref 0) hkA (by simp)
  have hg : s.heap.get 1 = .dict [] := by rw [hH]; rfl
  have hnull : ∀ st : RSt, st.data.drop st.pos = 48 :: rest →
      (dictLoop cfg (g + 2) depth 1).run st = .ok ((), { st with pos := st.pos + 1 }) := by
    intro st hst
    unfold dictLoop
    simp only [StateT.run_bind, rObject_null cfg g depth hd st 48 rest (Or.inl rfl) hst]
    rfl
  unfold dictLoop
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind]
  erw [hbr, r2']
  simp only [bind, Except.bind]
  erw [hbr, hget]
  simp only [bind, Except.bind]
  rw [hg]
  rw [hhs, hes]
  dsimp only
  rw [hdn]
  have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
  erw [hbr, hlp]
  simp only [bind, Except.bind]
  erw [hbr, setObj_run]
  simp only [bind, Except.bind]
  erw [hbr, modify_hashed_run]
  simp only [bind, Except.bind]
  have hdr : ({ s with pos := s.pos + 1 + 5, heap := s.heap.set 1 (Obj.dict ([] ++ [(k, Val.ref 0)])) } : RSt).data.drop
      ({ s with pos := s.pos + 1 + 5, heap := s.heap.set 1 (Obj.dict ([] ++ [(k, Val.ref 0)])) } : RSt).pos = 48 :: rest := by
    show s.data.drop (s.pos + 1 + 5) = _
    have h0 : s.data.drop (s.pos + 1 + 5) = (s.data.drop s.pos).drop 6 := by
      rw [List.drop_drop]
    rw [h0, hs]
    simp [longLE]
  rw [hnull _ hdr]
  have hH2 : s.heap.set 1 (Obj.dict ([] ++ [(k, Val.ref 0)])) = [Obj.list [none], Obj.dict [(k, Val.ref 0)]] := by rw [hH]; rfl
  simp [hH]




theorem rDict1 (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 251 :: rest) (st' : RSt)
    (hfill : (dictLoop cfg (g + 3) (depth + 1) s.heap.length).run
      { s with pos := s.pos + 1, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.dict []] } = .ok ((), st')) :
    (rObject cfg (g + 4) depth).run s = .ok (some (.ref s.heap.length), st') := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s 251 _ hs (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
  have hri : ∀ st : RSt, (rRefIf true (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs ++ [some (Val.ref s.heap.length)] }) := fun _ => rfl
  have hdec : decide (251 ≥ 128) = true := rfl
  simp only [hdec]
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (dictLoop cfg (g + 3) (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]
  rfl

theorem cycDL_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (hs1 : 1 ≤ cfg.hashStack)
    (he1 : 1 ≤ cfg.eqStack) (k : Val) (hk : AtomB k) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 251 :: (aByte k :: 114 :: (longLE 0 ++ 48 :: rest))) (hr : s.refs = [some (.ref 0)])
    (hH : s.heap = [.list [none]]) :
    (fillSlots cfg (g + 5) depth 0 "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 8, heap := [.list [some (.ref 1)], .dict [(k, .ref 0)]], refs := [some (.ref 0), some (.ref 1)] }) := by
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hin := cycDL_loop cfg g (depth + 1) (by omega) hs1 he1 k hk
    { s with pos := s.pos + 1, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.dict []] } rest
    (by
      show s.data.drop (s.pos + 1) = _
      rw [drop_succ_of s _ _ hs])
    (by simp [hr, hLn]) (by simp [hH])
  have hin' : (dictLoop cfg (g + 3) (depth + 1) s.heap.length).run
      { s with pos := s.pos + 1, refs := s.refs ++ [some (.ref s.heap.length)], heap := s.heap ++ [Obj.dict []] } =
      .ok ((), { s with pos := s.pos + 1 + 7, refs := s.refs ++ [some (.ref s.heap.length)], heap := [.list [none], .dict [(k, .ref 0)]] }) := by
    rw [hLn]
    rw [hLn] at hin
    exact hin
  have r1 := rDict1 cfg g depth (by omega) s _ (by simpa using hs) _ hin'
  have hg1 : Heap.get [Obj.list [none], Obj.dict [(k, Val.ref 0)]] 0 = .list [none] := rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + 1 + 7, refs := s.refs ++ [some (.ref 1)], heap := [.list [none], .dict [(k, .ref 0)]] } [none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hr]
  rfl


theorem cycDL_reads (cfg : Cfg) (k : Val) (hk : AtomB k) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hm : 1 ≤ cfg.maxSlots) :
    loadsCore cfg (219 :: (longLE 1 ++ (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))))) =
      .ok (.ref 0, [.list [some (.ref 1)], .dict [(k, .ref 0)]]) := by
  generalize hD : (219 :: (longLE 1 ++ (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))))) = D
  have hlen : D.length = 13 := by rw [← hD]; simp [longLE]
  have hd0 : D.drop 0 = 219 :: (longLE 1 ++ (251 :: (aByte k :: 114 :: (longLE 0 ++ [48])))) := by rw [← hD]; rfl
  have hd5 : D.drop 5 = 251 :: (aByte k :: 114 :: (longLE 0 ++ 48 :: [])) := by rw [← hD]; simp [longLE]
  have hN : 5 ≤ 4 * D.length + 7 := by omega
  exact loads_of_rObject_ge cfg D _
    { data := D, pos := 13, refs := [some (.ref 0), some (.ref 1)], heap := [.list [some (.ref 1)], .dict [(k, .ref 0)]] } 5 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 5 := ⟨fuel - 5, by omega⟩
    have hfill := cycDL_fill cfg g 1 (by simp [maxDepth]) hs1 he1 k hk
      { data := D, pos := 5, refs := [] ++ [some (.ref 0)], heap := [] ++ [Obj.list (List.replicate 1 none)] } [] hd5 rfl rfl
    have := rList1 cfg (g + 5) 0 (by simp [maxDepth]) hm { data := D } (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))) (by simpa using hd0) _ hfill
    simpa using this)


theorem wDict1_body (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (g d c a : Nat) (k : Val) (bk : Nat) (x : Val) (B : List Nat)
    (T T' : List (Val × Nat)) (hbk : atomByte (some k) = some bk) (hx : h.get a = .dict [(k, x)])
    (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack)
    (hitem : ∀ s : WSt, s.table = some T →
      (wObject wcfg h version ac (g + 1) d c false (some x)).run s = .ok ((), { s with table := some T', out := s.out ++ B }))
    (s : WSt) (hs : s.table = some T) :
    (wComplexObject wcfg h version ac (g + 2) d c false (.ref a) 128).run s =
      .ok ((), { s with table := some T', out := s.out ++ ((123 + 128) % 256 :: (bk % 256 :: (B ++ [48 % 256]))) }) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rw [wComplexObject]
  simp only [hx]
  have e1 := wByte_writes (123 + 128) s
  have fk := wObject_atom_writes wcfg h version ac g d c hd hc false (some k) bk hbk
  have fn := wObject_atom_writes wcfg h version ac g d c hd hc false none 48 (by simp [atomByte])
  change (wByte (123 + 128) >>= fun _ => ((wObject wcfg h version ac (g + 1) d c false (some k)
      >>= fun _ => wObject wcfg h version ac (g + 1) d c false (some x)) >>= fun _ => pure ()) >>= fun _ =>
      wObject wcfg h version ac (g + 1) d c false none).run s = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, hbr, hbr]
  erw [fk]
  simp only [bind, Except.bind]
  rw [hitem]
  · change (wObject wcfg h version ac (g + 1) d c false none).run
        { out := s.out ++ [(123 + 128) % 256] ++ [bk % 256] ++ B, table := some T' } = _
    rw [fn]
    show Except.ok _ = Except.ok _
    simp [List.append_assoc]
  · exact hs


theorem cycDL_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (k : Val) (bk : Nat) (hbk : atomByte (some k) = some bk) (h0 : h.get 0 = .list [some (.ref 1)]) (h1 : h.get 1 = .dict [(k, .ref 0)])
    (hu0 : wcfg.unique (.ref 0) = false) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 + 128) % 256 :: (longLE 1 ++ ((123 + 128) % 256 :: (bk % 256 :: (([114 % 256] ++ longLE 0) ++ [48 % 256]))))) := by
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
        .ok ((), { s with table := some [(Val.ref 0, 0), (Val.ref 1, 1)], out := s.out ++ ((123 + 128) % 256 :: (bk % 256 :: (([114 % 256] ++ longLE 0) ++ [48 % 256]))) }) := by
    intro s hs
    refine wObject_shared_first_dep wcfg h version ac (3 * wcfg.stack + 2) 1 1 1 _ [(Val.ref 0, 0), (Val.ref 1, 1)] hi1 hm1 hv hu1
      (by simp [maxDepth]) (by omega) [(Val.ref 0, 0)] (by simp [tableGet]) (by simp) ?_ s hs
    intro s' hs'
    exact wDict1_body wcfg h version ac (3 * wcfg.stack + 1) (1 + 1) (1 + 1) 1 k bk (.ref 0) _ [(Val.ref 0, 0), (Val.ref 1, 1)] [(Val.ref 0, 0), (Val.ref 1, 1)]
      hbk h1 (by simp [maxDepth]) (by omega) (fun s'' hs'' => hsec s'' hs'') s' (by simpa using hs')
  have hroot := wObject_shared_first_dep wcfg h version ac (3 * wcfg.stack + 4) 0 0 0 _ [(Val.ref 0, 0), (Val.ref 1, 1)] hi0 hm0 hv hu0
    (by simp [maxDepth]) (by omega) [] (by simp [tableGet]) (by simp)
    (fun s' hs' => wList1_body wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 0 (.ref 1) _ [(Val.ref 0, 0)] [(Val.ref 0, 0), (Val.ref 1, 1)]
      h0 (fun s'' hs'' => hinner s'' hs'') s' (by simpa using hs'))
    { table := some [] } rfl
  rw [hroot]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]



/-- **A cycle through a list and a dict.** For a heap whose address 0 is a list holding just address 1 and whose
address 1 is a dict with one pair, an atom key and address 0 as the value (`d = {}; a = [d]; d[None] = a`, dumped from
`a`), both with a reference count above one, written at version 3 or later with room for three C frames, and read by
a reader whose allocation cap, hash stack and equality stack allow one slot and one level: `marshal.dumps` writes `[`
with `FLAG_REF`, the count 1, `{` with `FLAG_REF`, the key's byte, `TYPE_REF` and the index 0, and the `NULL` byte;
`marshal.loads` of those bytes reads the list whose item is the dict whose value is the list. -/
def CycleListDictRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (k : Val), AtomB k → 3 ≤ version →
    h.get 0 = .list [some (.ref 1)] → h.get 1 = .dict [(k, .ref 0)] →
    wcfg.unique (.ref 0) = false → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack →
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → 1 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok (219 :: (longLE 1 ++ (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))))) ∧
      loadsCore cfg (219 :: (longLE 1 ++ (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))))) =
        .ok (.ref 0, [.list [some (.ref 1)], .dict [(k, .ref 0)]])

theorem cycleListDictRoundTrip_proven : CycleListDictRoundTrip := by
  intro wcfg cfg h version ac k hk hv h0 h1 hu0 hu1 hst hs1 he1 hm
  refine ⟨?_, cycDL_reads cfg k hk hs1 he1 hm⟩
  obtain ⟨bk, hbk, hnk⟩ := hk
  rw [cycDL_writes wcfg h version ac hv k bk hbk h0 h1 hu0 hu1 hst]
  have hb : aByte k = bk % 256 := by simp [aByte, hbk]
  rw [hb]
  simp [List.append_assoc]

end PyLean.Pickle.Marshal
