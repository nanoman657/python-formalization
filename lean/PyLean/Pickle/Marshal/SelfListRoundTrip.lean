import PyLean.Pickle.Marshal.SharedListRoundTrip
namespace PyLean.Pickle.Marshal
open PyLean

theorem self_list_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 0)])
    (hu0 : wcfg.unique (.ref 0) = false) (hst : 2 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac = .ok (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) := by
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
  have e1 := wByte_writes (91 + 128) { table := some [(.ref 0, 0)] }
  have e2 := wSize_writes 1 (by simp [size32Max]) { out := [(91 + 128) % 256], table := some [(.ref 0, 0)] }
  have f2 := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 0 ⟨_, rfl⟩ hv hu0 (by simp [maxDepth])
    (by omega) hi0 { out := [(91 + 128) % 256] ++ longLE 1, table := some [(Val.ref 0, 0)] }
    [(Val.ref 0, 0)] rfl 0 (by simp [tableGet]) (by simp [bit31])
  change (match (do wByte (91 + 128); wSize 1; (wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some (.ref 0))
      >>= fun _ => pure ())).run { table := some [(.ref 0, 0)] } with
    | Except.ok (fst, s) => Except.ok s.out
    | Except.error e => Except.error e.toPy) = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, e2]
  simp only [bind, Except.bind]
  erw [hbr, f2]
  simp only [bind, Except.bind]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]


theorem selfList_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = 114 :: (longLE 0 ++ rest)) (hr : s.refs = [some (.ref 0)])
    (hH : s.heap = [.list [none]]) :
    (fillSlots cfg (g + 2) depth 0 "list" 0 1).run s =
      .ok ((), { s with pos := s.pos + 5, heap := [.list [some (.ref 0)]] }) := by
  have r := rObject_ref cfg g depth hd s 0 (by omega) (by omega) rest (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hg : Heap.get s.heap 0 = .list [none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 0 (.ref 0) { data := s.data, pos := s.pos + 5, refs := [some (.ref 0)], heap := s.heap, readable := s.readable, hashed := s.hashed } [none] hg
  unfold fillSlots
  simp only [StateT.run_bind]
  simp [hr] at r
  rw [r]
  simp only [bind, Except.bind]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  simp [hH, hr]
  rfl


theorem selfList_reads (cfg : Cfg) (hm : 1 ≤ cfg.maxSlots) :
    loadsCore cfg (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) = .ok (.ref 0, [.list [some (.ref 0)]]) := by
  have hN : 4 ≤ 4 * (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))).length + 7 := by
    simp [longLE]
  exact loads_of_rObject_ge cfg _ _
    { data := 219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)), pos := 10, refs := [some (.ref 0)], heap := [.list [some (.ref 0)]] } 4 hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hd1 : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hD : ({ data := 219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)) } : RSt).data.drop
        ({ data := 219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0)) } : RSt).pos =
        219 :: (longLE 1 ++ (114 :: (longLE 0 ++ []))) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 219 _ hD (by omega)]
    simp only [hd1, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
    refine (Reads.run_bind (rLong_reads (1 : Int) (by omega) (by omega)) _ { data := 219 :: (longLE 1 ++ ([114] ++ longLE 0)), pos := 0 + 1 } (114 :: (longLE 0 ++ [])) (by simp [longLE])).trans ?_
    have hcs : checkSize (1 : Int) "list" = (pure 1 : RM Nat) := by
      unfold checkSize
      simp [size32Max]
    rw [hcs]
    have hp4 : (longLE 1).length = 4 := rfl
    simp only [hp4]
    have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
      fun _ _ _ => rfl
    erw [hbp]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hnm : ¬ (1 > cfg.maxSlots) := by omega
    have hdec : decide (219 ≥ 128) = true := rfl
    simp only [hnm, ite_false, hdec]
    have ha : (alloc (Obj.list (List.replicate 1 none))).run { data := 219 :: (longLE 1 ++ ([114] ++ longLE 0)), pos := 0 + 1 + 4 } =
        .ok (.ref 0, { data := 219 :: (longLE 1 ++ ([114] ++ longLE 0)), pos := 0 + 1 + 4, heap := [Obj.list (List.replicate 1 none)] }) := rfl
    erw [hbr, ha]
    simp only [bind, Except.bind]
    have hri : ∀ st : RSt, (rRefIf true (Val.ref 0)).run st =
        Except.ok (Val.ref 0, { st with refs := st.refs ++ [some (Val.ref 0)] }) := fun _ => rfl
    erw [hbr, hri]
    simp only [bind, Except.bind]
    have hfill := selfList_fill cfg (g + 1) 1 (by simp [maxDepth])
      { data := 219 :: (longLE 1 ++ ([114] ++ longLE 0)), pos := 0 + 1 + 4, refs := [] ++ [some (Val.ref 0)], heap := [Obj.list (List.replicate 1 none)] } [] (by simp [longLE]) rfl rfl
    change (fillSlots cfg (g + 3) 1 0 "list" 0 1 >>= fun _ => pure (some (Val.ref 0)) : RM (Option Val)).run _ = _
    rw [StateT.run_bind, hfill]
    simp only [bind, Except.bind]
    rfl)


/-- **A list that contains itself.** For a heap whose address 0 is a list holding just address 0 (`l = []; l.append(l)`),
which has a reference count above one, written at version 3 or later with room for two C frames and read by a reader
whose allocation cap allows one slot: `marshal.dumps` writes `[` with `FLAG_REF`, the count 1 and then `TYPE_REF` and
the index 0 (the list is registered in the table before its items are written, so its own item finds it), and
`marshal.loads` of those bytes reads a list whose one slot is the list itself (the reader registers the list before it
reads its items), in a heap of just that list. Below version 3 there is no table and the writer runs out of depth. -/
def SelfListRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool), 3 ≤ version →
    h.get 0 = .list [some (.ref 0)] → wcfg.unique (.ref 0) = false → 2 ≤ wcfg.stack → 1 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac = .ok (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) ∧
      loadsCore cfg (219 :: (longLE 1 ++ ([114 % 256] ++ longLE 0))) = .ok (.ref 0, [.list [some (.ref 0)]])

theorem selfListRoundTrip_proven : SelfListRoundTrip :=
  fun wcfg cfg h version ac hv h0 hu hst hm =>
    ⟨self_list_writes wcfg h version ac hv h0 hu hst, selfList_reads cfg hm⟩

end PyLean.Pickle.Marshal
