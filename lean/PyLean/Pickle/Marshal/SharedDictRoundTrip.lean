import PyLean.Pickle.Marshal.SharedListRoundTrip
import PyLean.Pickle.Marshal.ReaderDicts
namespace PyLean.Pickle.Marshal
open PyLean

theorem pairs_writes' (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (sh : Bool) (kvs : List (Val × Val))
    (hx : ∀ x ∈ pairItems kvs, (atomByte x).isSome) :
    Writes (kvs.forM fun (k, x) => do
        wObject cfg h version ac (fuel + 1) depth cstack sh (some k)
        wObject cfg h version ac (fuel + 1) depth cstack sh (some x)) (atomBytes (pairItems kvs)) := by
  induction kvs with
  | nil => exact Writes.pure
  | cons p kvs ih =>
    obtain ⟨k, x⟩ := p
    have e : pairItems ((k, x) :: kvs) = some k :: some x :: pairItems kvs := by simp [pairItems]
    have hk : (atomByte (some k)).isSome := hx _ (by rw [e]; simp)
    have hv : (atomByte (some x)).isSome := hx _ (by rw [e]; simp)
    obtain ⟨bk, hbk⟩ := Option.isSome_iff_exists.mp hk
    obtain ⟨bx, hbx⟩ := Option.isSome_iff_exists.mp hv
    have wk := wObject_atom_writes cfg h version ac fuel depth cstack hd hc sh (some k) bk hbk
    have wx := wObject_atom_writes cfg h version ac fuel depth cstack hd hc sh (some x) bx hbx
    have ih' := ih (fun y hy => hx y (by rw [e]; simp [hy]))
    have := (wk.seq wx).seq ih'
    refine Writes.congr this ?_
    simp [atomBytes, pairItems, hbk, hbx]

theorem wDict_shared_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (kvs : List (Val × Val))
    (hx : h.get a = .dict kvs) (hat : ∀ y ∈ pairItems kvs, (atomByte y).isSome)
    (g d c : Nat) (hd : d + 1 ≤ maxDepth) (hc : c + 1 ≤ wcfg.stack) :
    Writes (wComplexObject wcfg h version ac (g + 2) d c false (.ref a) 128)
      ((123 + 128) :: (atomBytes (pairItems kvs) ++ [48])) := by
  have hp := pairs_writes' wcfg h version ac g d c hd hc false kvs hat
  have hn := wObject_atom_writes wcfg h version ac g d c hd hc false none 48 (by simp [atomByte])
  rw [wComplexObject]
  simp only [hx]
  have := (wByte_writes (123 + 128)).seq (hp.seq hn)
  refine Writes.congr this ?_
  simp

theorem shared_dict_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (kvs : List (Val × Val))
    (hv : 3 ≤ version) (h0 : h.get 0 = .list [some (.ref 1), some (.ref 1)]) (h1 : h.get 1 = .dict kvs) (hat : ∀ y ∈ pairItems kvs, (atomByte y).isSome)
    (hu0 : wcfg.unique (.ref 0) = true) (hu1 : wcfg.unique (.ref 1) = false) (hst : 3 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref 0) version ac =
      .ok ((91 % 256 :: longLE 2) ++ (((123 + 128) % 256 :: (atomBytes (pairItems kvs) ++ [48])) ++ ([114 % 256] ++ longLE 0))) := by
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hi0 : isInternedStr h (.ref 0) = false := by simp [isInternedStr, h0]
  have hi1 : isInternedStr h (.ref 1) = false := by simp [isInternedStr, h1]
  have hm1 : marksIncomplete h (.ref 1) = false := by simp [marksIncomplete, h1]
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
  have e2 := wSize_writes 2 (by simp [size32Max]) { out := [91 % 256], table := some ([] : List (Val × Nat)) }
  have hB := wDict_shared_writes wcfg h version ac 1 kvs h1 hat (3 * wcfg.stack + 1) (0 + 1 + 1) (0 + 1 + 1) (by simp [maxDepth]) (by omega)
  have f1 := wObject_shared_first_gen wcfg h version ac (3 * wcfg.stack + 2) (0 + 1) (0 + 1) 1 _ hi1 hm1 hB hv hu1 (by simp [maxDepth])
    (by omega) { out := [91 % 256] ++ longLE 2, table := some ([] : List (Val × Nat)) } [] rfl rfl (by simp)
  have f2 := wObject_shared_second wcfg h version ac (3 * wcfg.stack + 3) (0 + 1) (0 + 1) 1 ⟨_, rfl⟩ hv hu1 (by simp [maxDepth])
    (by omega) hi1 { out := [91 % 256] ++ longLE 2 ++ ((123 + 128) :: (atomBytes (pairItems kvs) ++ [48])), table := some ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) }
    ([] ++ [(Val.ref 1, ([] : List (Val × Nat)).length)]) rfl 0 (by simp [tableGet]) (by simp [bit31])
  change (match (do wByte (91 + 0); wSize 2; (wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some (.ref 1))
      >>= fun _ => wObject wcfg h version ac (3 * wcfg.stack + 4) (0 + 1) (0 + 1) false (some (.ref 1)) >>= fun _ => pure ())).run { table := some [] } with
    | Except.ok (fst, s) => Except.ok s.out
    | Except.error e => Except.error e.toPy) = _
  erw [hbr, e1]
  simp only [bind, Except.bind]
  erw [hbr, e2]
  simp only [bind, Except.bind]
  erw [hbr, f1]
  simp only [bind, Except.bind]
  erw [hbr, f2]
  simp only [bind, Except.bind]
  show Except.ok _ = Except.ok _
  simp [List.append_assoc]


theorem sharedD_fill (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (ps : List (Val × Val))
    (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hnd : (ps.map Prod.fst).Nodup)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hf : ps.length + 2 ≤ g + 1) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = (251 :: (pairBytes ps ++ [48])) ++ (114 :: (longLE 0 ++ rest)))
    (hH : s.heap = [.list [none, none]]) (hr0 : s.refs = []) :
    (fillSlots cfg (g + 3) depth 0 "list" 0 2).run s =
      .ok ((), { s with pos := s.pos + (2 * ps.length + 2) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .dict ps], refs := [some (.ref 1)] }) := by
  have r1 := rObject_dict cfg (g + 1) depth hd 251 true (Or.inr ⟨rfl, rfl⟩) ps hs1 he1 hat hnd hf s (114 :: (longLE 0 ++ rest)) (by simpa using hs)
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hLn : s.heap.length = 1 := by rw [hH]; rfl
  have hg1 : Heap.get (s.heap ++ [Obj.dict ps]) 0 = .list [none, none] := by rw [hH]; rfl
  have hsl := setSlot_list 0 0 (.ref 1) { s with pos := s.pos + (2 * ps.length + 2), refs := s.refs ++ [some (.ref 1)], heap := s.heap ++ [Obj.dict ps] } [none, none] hg1
  unfold fillSlots
  simp only [StateT.run_bind, r1]
  simp only [bind, Except.bind, hLn]
  simp only [if_true]
  erw [hbr, hsl]
  simp only [bind, Except.bind]
  have hH2 : List.set (s.heap ++ [Obj.dict ps]) 0 (Obj.list ([none, none].set 0 (some (Val.ref 1)))) =
      [Obj.list [some (Val.ref 1), none], Obj.dict ps] := by rw [hH]; rfl
  rw [hH2]
  have hs2 : ({ data := s.data, pos := s.pos + (2 * ps.length + 2), refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.dict ps], readable := s.readable, hashed := s.hashed } : RSt).data.drop ({ data := s.data, pos := s.pos + (2 * ps.length + 2), refs := s.refs ++ [some (Val.ref 1)], heap := [Obj.list [some (Val.ref 1), none], Obj.dict ps], readable := s.readable, hashed := s.hashed } : RSt).pos = 114 :: (longLE 0 ++ rest) := by
    show s.data.drop (s.pos + (2 * ps.length + 2)) = _
    rw [← List.drop_drop, hs]
    have : (2 * ps.length + 2) = (251 :: (pairBytes ps ++ [48])).length := by simp [pairBytes_length]
    rw [this, List.drop_left]
  have := sharedN_second cfg g depth (by omega) _ _ rest hs2 (by simp [hr0]) rfl
  rw [this]
  simp [hr0]

theorem sharedD_body (cfg : Cfg) (g depth : Nat) (hd : depth + 2 ≤ maxDepth) (ps : List (Val × Val))
    (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hnd : (ps.map Prod.fst).Nodup)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hf : ps.length + 2 ≤ g + 1) (hm : 2 ≤ cfg.maxSlots) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = longLE 2 ++ ((251 :: (pairBytes ps ++ [48])) ++ (114 :: (longLE 0 ++ rest)))) (hH : s.heap = []) (hr0 : s.refs = []) :
    (StateT.bind rLong fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v) : RM (Option Val)).run s =
      .ok (some (.ref 0), { s with pos := s.pos + 4 + (2 * ps.length + 2) + 5, heap := [.list [some (.ref 1), some (.ref 1)], .dict ps], refs := [some (.ref 1)] }) := by
  have e1 := Reads.run_bind (rLong_reads (2 : Int) (by omega) (by omega))
    (fun lift => StateT.bind (checkSize lift "list") fun n =>
      if n > cfg.maxSlots then throw (PyExc.named "MemoryError" "") else
      StateT.bind (alloc (Obj.list (List.replicate n none))) fun v => StateT.bind (rRefIf false v) fun v =>
        match v with
        | Val.ref a => StateT.bind (fillSlots cfg (g + 3) depth a "list" 0 n) fun _ => pure (some v)
        | x => pure (some v))
    s ((251 :: (pairBytes ps ++ [48])) ++ (114 :: (longLE 0 ++ rest))) (by simpa using hs)
  change (rLong >>= fun lift => _ : RM (Option Val)).run s = _
  erw [e1]
  have hcs : checkSize (2 : Int) "list" = (pure 2 : RM Nat) := by
    unfold checkSize
    simp [size32Max]
  rw [hcs]
  have hp4 : (longLE 2).length = 4 := rfl
  simp only [hp4]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st :=
    fun _ _ _ => rfl
  erw [hbp]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hnm : ¬ (2 > cfg.maxSlots) := by omega
  have ha : (alloc (Obj.list (List.replicate 2 none))).run { s with pos := s.pos + 4 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 4, heap := s.heap ++ [Obj.list (List.replicate 2 none)] }) := rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  have hfill := sharedD_fill cfg g depth hd ps hat hnd hs1 he1 hf { s with pos := s.pos + 4, refs := s.refs, heap := s.heap ++ [Obj.list (List.replicate 2 none)] } rest (by
      show s.data.drop (s.pos + 4) = _
      rw [← List.drop_drop, hs]; simp [longLE]) (by rw [hH]; rfl) hr0
  simp only [hnm, ite_false]
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (fillSlots cfg (g + 3) depth s.heap.length "list" 0 2 >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  have hl0 : s.heap.length = 0 := by rw [hH]; rfl
  rw [hl0, StateT.run_bind, hfill]
  simp only [bind, Except.bind, hH]
  simp [Nat.add_assoc]
  try rfl

theorem sharedD_reads (cfg : Cfg) (ps : List (Val × Val)) (hat : ∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) (hnd : (ps.map Prod.fst).Nodup)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) (hm : 2 ≤ cfg.maxSlots) :
    loadsCore cfg ((91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0))) =
      .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .dict ps]) := by
  have hN : ps.length + 4 ≤ 4 * ((91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0))).length + 7 := by
    simp [longLE, pairBytes_length]
    omega
  exact loads_of_rObject_ge cfg _ _
    { data := (91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0)), pos := 4 + (2 * ps.length + 2) + 5 + 1, refs := [some (.ref 1)], heap := [.list [some (.ref 1), some (.ref 1)], .dict ps] } (ps.length + 4) hN (fun fuel hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 3 := ⟨fuel - 3, by omega⟩
    have hg : ps.length + 2 ≤ g + 1 := by omega
    have hd1 : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
    have hD : ({ data := (91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0)) } : RSt).data.drop
        ({ data := (91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0)) } : RSt).pos =
        91 :: (longLE 2 ++ ((251 :: (pairBytes ps ++ [48])) ++ (114 :: (longLE 0 ++ [])))) := by simp
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run _ 91 _ hD (by omega)]
    simp only [hd1, ite_false]
    simp only [bind, Except.bind, Nat.reduceMod]
    have := sharedD_body cfg g 1 (by simp [maxDepth]) ps hat hnd hs1 he1 hg hm { data := (91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0)), pos := 1 } [] (by simp) rfl rfl
    erw [this]
    simp
    omega)






/-- **A shared dict of atoms.** As `SharedListRoundTrip`, with the inner object a dict whose keys are distinct atoms
and whose values are atoms (`TYPE_DICT` with `FLAG_REF`, pairs, and the `NULL` byte `0`): the writer registers the
dict before its pairs, the reader registers it when it is allocated (before the pairs are read and set), and the
second slot of the outer list is the same dict. -/
def SharedDictRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (ps : List (Val × Val)), 3 ≤ version →
    h.get 0 = .list [some (.ref 1), some (.ref 1)] → h.get 1 = .dict ps →
    (∀ p ∈ ps, AtomB p.1 ∧ AtomB p.2) → (ps.map Prod.fst).Nodup →
    wcfg.unique (.ref 0) = true → wcfg.unique (.ref 1) = false → 3 ≤ wcfg.stack →
    1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack → 2 ≤ cfg.maxSlots →
    dumpsCore wcfg h (.ref 0) version ac =
        .ok ((91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0))) ∧
      loadsCore cfg ((91 % 256 :: longLE 2) ++ ((251 :: (pairBytes ps ++ [48])) ++ ([114 % 256] ++ longLE 0))) =
        .ok (.ref 0, [.list [some (.ref 1), some (.ref 1)], .dict ps])

theorem sharedDictRoundTrip_proven : SharedDictRoundTrip := by
  intro wcfg cfg h version ac ps hv h0 h1 hat hnd hu0 hu1 hst hs1 he1 hm
  have hat' : ∀ x ∈ pairItems ps, (atomByte x).isSome := by
    intro x hx'
    obtain ⟨p, hp, hxe⟩ : ∃ p ∈ ps, x = some p.1 ∨ x = some p.2 := by
      unfold pairItems at hx'
      obtain ⟨⟨k, v⟩, hp, hm⟩ := List.mem_flatMap.mp hx'
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hm
      exact ⟨(k, v), hp, hm⟩
    obtain ⟨⟨b1, hb1, _⟩, ⟨b2, hb2, _⟩⟩ := hat p hp
    rcases hxe with rfl | rfl <;> simp [*]
  refine ⟨?_, sharedD_reads cfg ps hat hnd hs1 he1 hm⟩
  have := shared_dict_writes wcfg h version ac ps hv h0 h1 hat' hu0 hu1 hst
  rw [this, atomBytes_pairItems ps hat]

end PyLean.Pickle.Marshal
