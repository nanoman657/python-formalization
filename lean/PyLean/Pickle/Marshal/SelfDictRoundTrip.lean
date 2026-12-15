import PyLean.Pickle.Marshal.SharedDictRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem self_dict_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (k : Val) (bk : Nat) (hbk : atomByte (some k) = some bk) (h0 : h.get 0 = .dict [(k, .ref 0)])
    (hu0 : wcfg.unique (.ref 0) = false) (hst : 2 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac = .ok ((123 + 128) % 256 :: (bk % 256 :: ([114 % 256] ++ longLE 0 ++ [48 % 256]))) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  have hm0 : marksIncomplete h (.ref 0) = false := by simp [marksIncomplete, h0]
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
  have hr : (wRef wcfg h false version (.ref 0)).run { table := some [] } = .ok (some 128, { table := some [(.ref 0, 0)] }) := by
    unfold wRef
    simp [hu0, hi0, hm0, show ¬ version < 3 by omega, bit31]
    rfl
  rw [wObject]
  simp only [hc, hd, ite_false]
  erw [hbr, hr]
  simp only [bind, Except.bind]
  rw [wComplexObject]
  simp only [h0]
  have e1 := wByte_writes (123 + 128) { table := some [(.ref 0, 0)] }
  have fk := wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) (by simp [maxDepth]) (by omega) false (some k) bk hbk
  have fv := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 0 ⟨_, rfl⟩ hv hu0 (by simp [maxDepth])
    (by omega) hi0 { out := [(123 + 128) % 256] ++ [bk % 256], table := some [(Val.ref 0, 0)] }
    [(Val.ref 0, 0)] rfl 0 (by simp [tableGet]) (by simp [bit31])
  have fn := wObject_atom_writes wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) (by simp [maxDepth]) (by omega) false none 48 (by simp [atomByte])
  change (match (wByte (123 + 128) >>= fun _ => ((wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some k)
      >>= fun _ => wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some (.ref 0))) >>= fun _ => pure ()) >>= fun _ =>
      wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false none).run { table := some [(.ref 0, 0)] } with
    | Except.ok (fst, s) => Except.ok s.out
    | Except.error e => Except.error e.toPy) = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, hbr, hbr]
  erw [fk]
  simp only [bind, Except.bind]
  erw [fv]
  show (match (wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false none).run
      { out := [(123 + 128) % 256] ++ [bk % 256] ++ ([114 % 256] ++ longLE ↑0), table := some [(Val.ref 0, 0)] } with
    | Except.ok (fst, s) => Except.ok s.out
    | Except.error e => Except.error e.toPy) = _
  rw [fn]
  simp [List.append_assoc]


theorem selfDict_loop (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (hs1 : 1 ≤ cfg.hashStack)
    (he1 : 1 ≤ cfg.eqStack) (k : Val) (hk : AtomB k) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = aByte k :: 114 :: (longLE 0 ++ 48 :: rest)) (hr : s.refs = [some (.ref 0)])
    (hH : s.heap = [.dict []]) :
    (dictLoop cfg (g + 3) depth 0).run s =
      .ok ((), { s with pos := s.pos + 7, heap := [.dict [(k, .ref 0)]] }) := by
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
  have hg : s.heap.get 0 = .dict [] := by rw [hH]; rfl
  have hnull : ∀ st : RSt, st.data.drop st.pos = 48 :: rest →
      (dictLoop cfg (g + 2) depth 0).run st = .ok ((), { st with pos := st.pos + 1 }) := by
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
  have hdr : ({ s with pos := s.pos + 1 + 5, heap := s.heap.set 0 (Obj.dict ([] ++ [(k, Val.ref 0)])) } : RSt).data.drop
      ({ s with pos := s.pos + 1 + 5, heap := s.heap.set 0 (Obj.dict ([] ++ [(k, Val.ref 0)])) } : RSt).pos = 48 :: rest := by
    show s.data.drop (s.pos + 1 + 5) = _
    have h0 : s.data.drop (s.pos + 1 + 5) = (s.data.drop s.pos).drop 6 := by
      rw [List.drop_drop]
    rw [h0, hs]
    simp [longLE]
  rw [hnull _ hdr]
  have hH2 : s.heap.set 0 (Obj.dict ([] ++ [(k, Val.ref 0)])) = [Obj.dict [(k, Val.ref 0)]] := by rw [hH]; rfl
  simp [hH]


theorem selfDict_reads (cfg : Cfg) (k : Val) (hk : AtomB k) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    loadsCore cfg (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))) = .ok (.ref 0, [.dict [(k, .ref 0)]]) := by
  have hN : 3 ≤ 4 * (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))).length + 7 := by simp
  exact loads_of_rObject_ge cfg _ _
    { data := 251 :: (aByte k :: 114 :: (longLE 0 ++ [48])), pos := 8, refs := [some (.ref 0)], heap := [.dict [(k, .ref 0)]] } 3 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hdep : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hD : ({ data := 251 :: (aByte k :: 114 :: (longLE 0 ++ [48])) } : RSt).data.drop
        ({ data := 251 :: (aByte k :: 114 :: (longLE 0 ++ [48])) } : RSt).pos =
        251 :: (aByte k :: 114 :: (longLE 0 ++ [48])) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 251 _ hD (by omega)]
    simp only [hdep, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have ha : (alloc (Obj.dict [])).run { data := 251 :: (aByte k :: 114 :: (longLE 0 ++ [48])), pos := 1 } =
        .ok (.ref 0, { data := 251 :: (aByte k :: 114 :: (longLE 0 ++ [48])), pos := 1, heap := [Obj.dict []] }) := rfl
    have hri : ∀ st : RSt, (rRefIf true (Val.ref 0)).run st =
        Except.ok (Val.ref 0, { st with refs := st.refs ++ [some (Val.ref 0)] }) := fun _ => rfl
    have hdec : decide (251 ≥ 128) = true := rfl
    simp only [hdec]
    have hl := selfDict_loop cfg g (0 + 1) (by simp [maxDepth]) hs1 he1 k hk
      { data := 251 :: (aByte k :: 114 :: (longLE 0 ++ [48])), pos := 1, refs := [] ++ [some (Val.ref 0)], heap := [Obj.dict []] } [] (by simp) rfl rfl
    erw [hbr, ha]
    simp only [bind, Except.bind]
    erw [hbr, hri]
    simp only [bind, Except.bind]
    change (dictLoop cfg (g + 3) (0 + 1) 0 >>= fun _ => pure (some (Val.ref 0)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hl]
    simp only [bind, Except.bind]
    rfl)


/-- **A dict that contains itself.** For a heap whose address 0 is a dict with one pair, an atom key (`None`,
`StopIteration`, `Ellipsis`, `False`, `True`) and the dict itself as the value (`d = {}; d[None] = d`), which has a
reference count above one, written at version 3 or later with room for two C frames, and read by a reader whose hash
and equality stacks allow one level: `marshal.dumps` writes `{` with `FLAG_REF`, the key's byte, `TYPE_REF` and the
index 0 (the dict is registered before its pairs are written, so its own value finds the entry) and the `NULL` byte;
`marshal.loads` of those bytes reads a dict whose one value is the dict itself (the reader registers the dict before
its pairs), in a heap of just that dict. -/
def SelfDictRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (k : Val), AtomB k → 3 ≤ version →
    h.get 0 = .dict [(k, .ref 0)] → wcfg.unique (.ref 0) = false → 2 ≤ wcfg.stack →
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
    dumpsCore wcfg h (.ref 0) version ac = .ok (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))) ∧
      loadsCore cfg (251 :: (aByte k :: 114 :: (longLE 0 ++ [48]))) = .ok (.ref 0, [.dict [(k, .ref 0)]])

theorem selfDictRoundTrip_proven : SelfDictRoundTrip := by
  intro wcfg cfg h version ac k hk hv h0 hu hst hs1 he1
  refine ⟨?_, selfDict_reads cfg k hk hs1 he1⟩
  obtain ⟨bk, hbk, hnk⟩ := hk
  have := self_dict_writes wcfg h version ac hv k bk hbk h0 hu hst
  rw [this]
  have hb : aByte k = bk % 256 := by simp [aByte, hbk]
  rw [hb]
  simp [longLE]

end PyLean.Pickle.Marshal
