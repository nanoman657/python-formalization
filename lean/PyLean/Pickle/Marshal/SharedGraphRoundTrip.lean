import PyLean.Pickle.Marshal.RingRoundTrip

/-!
# General round-trip for shared object graphs of lists, ints, and constants (including cycles)

For any finite graph `V` of heap addresses where every node is either an `int` or a `list` of
constants (`AtomB`) and references into `V`, and every node in `V` is shared (`wcfg.unique (.ref a) = false`),
`dfsVal` computes the exact bytes `B` and first-visit order `P` (a duplicate-free list of addresses in `V`).
`dumpsCore` writes `B`, and `loads` returns `renumVal P root` and the heap `P.map (fun a => renumObj P (h.get a))` —
the written objects renumbered in first-visit order.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- Renumber a value's heap reference according to the first-visit order `P`. -/
def renumVal (P : List Nat) : Val → Val
  | .ref b => .ref (P.idxOf b)
  | v => v

/-- Renumber a heap object's references according to the first-visit order `P`. -/
def renumObj (P : List Nat) : Obj → Obj
  | .int x => .int x
  | .list xs => .list (xs.map (Option.map (renumVal P)))
  | o => o

/-- A valid node in a shared graph of lists, ints, and constants with node set `V`. -/
def GraphNode (wcfg : WCfg) (cfg : Cfg) (h : Heap) (V : List Nat) (a : Nat) : Prop :=
  wcfg.unique (.ref a) = false ∧
  ((∃ x, h.get a = .int x ∧ ((b15 x.natAbs).length : Int) ≤ size32Max) ∨
   (∃ vs : List Val, h.get a = .list (vs.map some) ∧ (vs.length : Int) ≤ size32Max ∧
     vs.length ≤ cfg.maxSlots ∧ ∀ v ∈ vs, AtomB v ∨ ∃ b, v = .ref b ∧ b ∈ V))

/-- A value in the graph: either a constant (`AtomB`) or a reference into `V`. -/
def GraphVal (V : List Nat) (v : Val) : Prop :=
  AtomB v ∨ ∃ a, v = .ref a ∧ a ∈ V

/- Fuel-bounded depth-first traversal of `h` starting from `v` with visited list `P`,
returning `(bytes, P_final)`. -/
mutual
  def dfsVal (h : Heap) : Nat → Val → List Nat → List Nat × List Nat
    | 0, _, P => ([], P)
    | k + 1, .ref a, P =>
      if a ∈ P then ([114 % 256] ++ longLE (P.idxOf a), P)
      else
        let P1 := P ++ [a]
        match h.get a with
        | .int x => (intBytes x 128, P1)
        | .list xs =>
          let (B, P2) := dfsList h k xs P1
          (219 :: (longLE xs.length ++ B), P2)
        | _ => ([], P1)
    | _ + 1, v, P => ([aByte v], P)

  def dfsList (h : Heap) : Nat → List (Option Val) → List Nat → List Nat × List Nat
    | _, [], P => ([], P)
    | k, some v :: xs, P =>
      let (B1, P1) := dfsVal h k v P
      let (B2, P2) := dfsList h k xs P1
      (B1 ++ B2, P2)
    | k, none :: xs, P => dfsList h k xs P
end

theorem renumVal_append (P Q : List Nat) (v : Val) (hv : ∀ b, v = .ref b → b ∈ P) :
    renumVal (P ++ Q) v = renumVal P v := by
  cases v with
  | ref b => simp [renumVal, idxOf_append_mem b P Q (hv b rfl)]
  | _ => rfl

theorem renumObj_append (P Q : List Nat) (o : Obj)
    (ho : ∀ xs, o = .list xs → ∀ v, some v ∈ xs → ∀ b, v = .ref b → b ∈ P) :
    renumObj (P ++ Q) o = renumObj P o := by
  cases o with
  | list xs =>
    simp only [renumObj, Obj.list.injEq]
    refine List.map_congr_left ?_
    intro x hx
    cases x with
    | none => rfl
    | some v =>
      simp only [Option.map_some, Option.some.injEq]
      exact renumVal_append P Q v (ho xs rfl v hx)
  | _ => rfl

theorem nodup_length_le_of_subset {α : Type} [DecidableEq α] :
    ∀ (P V : List α), P.Nodup → (∀ x ∈ P, x ∈ V) → P.length ≤ V.length
  | [], _, _, _ => Nat.zero_le _
  | a :: P, V, hnd, hsub => by
    have hnd' := List.nodup_cons.mp hnd
    have ha : a ∈ V := hsub a (by simp)
    have hsub' : ∀ x ∈ P, x ∈ V.erase a := by
      intro x hx
      have hne : x ≠ a := fun e => hnd'.1 (e ▸ hx)
      exact (List.mem_erase_of_ne hne).mpr (hsub x (by simp [hx]))
    have ih := nodup_length_le_of_subset P (V.erase a) hnd'.2 hsub'
    have herase : (V.erase a).length + 1 = V.length := by
      have h1 := List.length_erase_of_mem ha
      have hpos : 0 < V.length := List.length_pos_of_mem ha
      omega
    simp only [List.length_cons]
    omega

theorem nodup_snoc {α : Type} {P : List α} {a : α} (hnd : P.Nodup) (ha : a ∉ P) : (P ++ [a]).Nodup := by
  rw [List.nodup_append]
  exact ⟨hnd, by simp, fun x hx y hy => by simp at hy; subst hy; exact fun e => ha (e ▸ hx)⟩

/-- All references inside `h.get c` belong to `P`. -/
def ClosedIn (h : Heap) (P : List Nat) (c : Nat) : Prop :=
  ∀ xs, h.get c = .list xs → ∀ v, some v ∈ xs → ∀ b, v = .ref b → b ∈ P

/- Invariants maintained by `dfsVal` and `dfsList`:
`P'` extends `P` by `Q`, stays duplicate-free inside `V`, closes every newly visited node in `Q`,
and writes at least one byte per `dfsVal` call. -/
mutual
  theorem dfsVal_inv (wcfg : WCfg) (cfg : Cfg) (h : Heap) (V : List Nat)
      (hG : ∀ a ∈ V, GraphNode wcfg cfg h V a) :
      ∀ (k : Nat) (v : Val) (P : List Nat), GraphVal V v → P.Nodup → (∀ x ∈ P, x ∈ V) →
        V.length - P.length + 1 ≤ k →
        ∃ Q, (dfsVal h k v P).2 = P ++ Q ∧ (dfsVal h k v P).2.Nodup ∧ (∀ x ∈ (dfsVal h k v P).2, x ∈ V) ∧
          (∀ c ∈ Q, ClosedIn h (dfsVal h k v P).2 c) ∧ (∀ b, v = .ref b → b ∈ (dfsVal h k v P).2) ∧
          1 ≤ (dfsVal h k v P).1.length
    | 0, _, _, _, _, _, hk => by omega
    | k + 1, v, P, hv, hnd, hsub, hk => by
      rcases hv with hat | ⟨a, rfl, haV⟩
      · cases v with
        | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | none | false | true | stopIter | ellipsis | emptyTuple =>
          simp only [dfsVal]
          exact ⟨[], by simp, hnd, hsub, by simp, by simp, by simp⟩
      · by_cases haP : a ∈ P
        · simp only [dfsVal, haP, ite_true]
          exact ⟨[], by simp, hnd, hsub, by simp, fun b hb => by cases hb; exact haP, by simp⟩
        · have hP1_nd : (P ++ [a]).Nodup := nodup_snoc hnd haP
          have hP1_sub : ∀ x ∈ P ++ [a], x ∈ V := by
            intro x hx; simp at hx; rcases hx with hx | rfl; exact hsub x hx; exact haV
          have hP1_le : (P ++ [a]).length ≤ V.length := nodup_length_le_of_subset _ _ hP1_nd hP1_sub
          have hP_lt : P.length < V.length := by simp at hP1_le; omega
          obtain ⟨_, hnode⟩ := hG a haV
          rcases hnode with ⟨x, hga, _⟩ | ⟨vs, hga, _, _, hvs⟩
          · simp only [dfsVal, haP, ite_false, hga]
            refine ⟨[a], rfl, hP1_nd, hP1_sub, ?_, ?_, ?_⟩
            · intro c hc xs hxs; simp at hc; subst hc; rw [hga] at hxs; cases hxs
            · intro b hb; cases hb; simp
            · simp [intBytes]; split <;> simp
          · have hsubL := dfsList_inv wcfg cfg h V hG k vs (P ++ [a]) hvs hP1_nd hP1_sub (by simp; omega)
            obtain ⟨Q2, hQ2, hnd2, hsub2, hcl2, hmem2⟩ := hsubL
            simp only [dfsVal, haP, ite_false, hga]
            refine ⟨a :: Q2, ?_, hnd2, hsub2, ?_, ?_, by simp⟩
            · rw [hQ2, List.append_assoc]; rfl
            · intro c hc
              simp only [List.mem_cons] at hc
              rcases hc with rfl | hc
              · intro xs hxs w hw b hb
                rw [hga] at hxs; cases hxs
                obtain ⟨w', hw', hww⟩ := List.mem_map.mp hw
                cases hww; subst hb
                exact hmem2 (.ref b) hw' b rfl
              · exact hcl2 c hc
            · intro b hb; cases hb; rw [hQ2]; simp

  theorem dfsList_inv (wcfg : WCfg) (cfg : Cfg) (h : Heap) (V : List Nat)
      (hG : ∀ a ∈ V, GraphNode wcfg cfg h V a) :
      ∀ (k : Nat) (vs : List Val) (P : List Nat), (∀ v ∈ vs, GraphVal V v) → P.Nodup → (∀ x ∈ P, x ∈ V) →
        V.length - P.length + 1 ≤ k →
        ∃ Q, (dfsList h k (vs.map some) P).2 = P ++ Q ∧ (dfsList h k (vs.map some) P).2.Nodup ∧
          (∀ x ∈ (dfsList h k (vs.map some) P).2, x ∈ V) ∧
          (∀ c ∈ Q, ClosedIn h (dfsList h k (vs.map some) P).2 c) ∧
          (∀ v ∈ vs, ∀ b, v = .ref b → b ∈ (dfsList h k (vs.map some) P).2)
    | _, [], P, _, hnd, hsub, _ =>
      ⟨[], by simp [dfsList], by simpa [dfsList] using hnd, by simpa [dfsList] using hsub, by simp, by simp⟩
    | k, v :: vs, P, hvs, hnd, hsub, hk => by
      have h1 := dfsVal_inv wcfg cfg h V hG k v P (hvs v (by simp)) hnd hsub hk
      obtain ⟨Q1, hQ1, hnd1, hsub1, hcl1, hmem1, _⟩ := h1
      have hlen1 : P.length ≤ (dfsVal h k v P).2.length := by rw [hQ1]; simp
      have h2 := dfsList_inv wcfg cfg h V hG k vs (dfsVal h k v P).2 (fun w hw => hvs w (by simp [hw])) hnd1 hsub1 (by omega)
      obtain ⟨Q2, hQ2, hnd2, hsub2, hcl2, hmem2⟩ := h2
      simp only [List.map_cons, dfsList]
      refine ⟨Q1 ++ Q2, ?_, hnd2, hsub2, ?_, ?_⟩
      · rw [hQ2, hQ1, List.append_assoc]
      · intro c hc
        simp only [List.mem_append] at hc
        rcases hc with hc | hc
        · intro xs hxs w hw b hb
          have := hcl1 c hc xs hxs w hw b hb
          rw [hQ2]; simp [this]
        · exact hcl2 c hc
      · intro w hw b hb
        simp only [List.mem_cons] at hw
        rcases hw with rfl | hw
        · have := hmem1 b hb; rw [hQ2]; simp [this]
        · exact hmem2 w hw b hb
end

/-! ### Writer walk -/

theorem wObject_atom_run (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (v : Val) (hat : AtomB v) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) (s : WSt) :
    (wObject wcfg h version ac (fuel + 1) depth cstack false (some v)).run s =
      .ok ((), { s with out := s.out ++ [aByte v] }) := by
  obtain ⟨b, hb, hlt⟩ := hat
  have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  rw [wObject]; simp only [hc', hd', ite_false]
  cases v with
  | ref _ => simp [atomByte] at hb
  | emptyTuple => simp [atomByte] at hb
  | none | false | true | stopIter | ellipsis =>
    simp only [atomByte, Option.some.injEq] at hb
    subst hb
    simp only [aByte, atomByte]
    exact wByte_writes _ s

mutual
  theorem dfsVal_writes (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version)
      (V : List Nat) (hG : ∀ a ∈ V, GraphNode wcfg cfg h V a) (hV : V.length < 0x7fffffff) :
      ∀ (k : Nat) (v : Val) (P : List Nat) (fuel depth cstack : Nat) (s : WSt),
        GraphVal V v → P.Nodup → (∀ x ∈ P, x ∈ V) → V.length - P.length + 1 ≤ k →
        s.table = some (tblFrom 0 P) →
        2 * (V.length - P.length) + 2 ≤ fuel →
        depth + (V.length - P.length) + 1 ≤ maxDepth →
        cstack + (V.length - P.length) + 1 ≤ wcfg.stack →
        (wObject wcfg h version ac fuel depth cstack false (some v)).run s =
          .ok ((), { s with table := some (tblFrom 0 (dfsVal h k v P).2), out := s.out ++ (dfsVal h k v P).1 })
    | 0, _, _, _, _, _, _, _, _, _, hk, _, _, _, _ => by omega
    | k + 1, v, P, fuel, depth, cstack, s, hgv, hnd, hsub, hk, hs, hfuel, hdep, hstk => by
      have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
          (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
      rcases hgv with hat | ⟨a, rfl, haV⟩
      · obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
        have hwa := wObject_atom_run wcfg h version ac f' depth cstack v hat (by omega) (by omega) s
        cases v with
        | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | none | false | true | stopIter | ellipsis =>
          simp only [dfsVal]
          rw [hwa]
          obtain ⟨o, t⟩ := s; simp only at hs; subst hs; rfl
      · obtain ⟨hu, hnode⟩ := hG a haV
        have hint : isInternedStr h (.ref a) = false := by
          rcases hnode with ⟨x, hga, _⟩ | ⟨vs, hga, _, _, _⟩ <;> simp [isInternedStr, hga]
        have hmi : marksIncomplete h (.ref a) = false := by
          rcases hnode with ⟨x, hga, _⟩ | ⟨vs, hga, _, _, _⟩ <;> simp [marksIncomplete, hga]
        by_cases haP : a ∈ P
        · obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
          have hP_le : P.length ≤ V.length := nodup_length_le_of_subset P V hnd hsub
          have hidx_lt : P.idxOf a < P.length := List.idxOf_lt_length_of_mem haP
          have hw := wObject_shared_second wcfg h version ac f' depth cstack a ⟨_, rfl⟩ hv hu
            (by omega) (by omega) hint s (tblFrom 0 P) hs (P.idxOf a)
            (by rw [tableGet_tblFrom]; simp [haP]) (by simp [bit31]; omega)
          simp only [dfsVal, haP, ite_true]
          rw [hw]
          obtain ⟨o, t⟩ := s; simp only at hs; subst hs; rfl
        · have hP1_nd : (P ++ [a]).Nodup := nodup_snoc hnd haP
          have hP1_sub : ∀ x ∈ P ++ [a], x ∈ V := by
            intro x hx; simp at hx; rcases hx with hx | rfl; exact hsub x hx; exact haV
          have hP1_le : (P ++ [a]).length ≤ V.length := nodup_length_le_of_subset _ _ hP1_nd hP1_sub
          have hP_lt : P.length < V.length := by simp at hP1_le; omega
          have htbl : tblFrom 0 P ++ [(Val.ref a, (tblFrom 0 P).length)] = tblFrom 0 (P ++ [a]) := by
            rw [tblFrom_length]
            simpa using tblFrom_append 0 P a
          obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 + 1 := ⟨fuel - 2, by omega⟩
          rcases hnode with ⟨x, hga, hxl⟩ | ⟨vs, hga, hvsl, _, hvs⟩
          · have hw := wObject_shared_first wcfg h version ac f' depth cstack a x hga hxl hv hu
              (by omega) (by omega) s (tblFrom 0 P) hs (by rw [tableGet_tblFrom]; simp [haP])
              (by rw [tblFrom_length]; omega)
            simp only [dfsVal, haP, ite_false, hga]
            rw [hw, htbl]
          · simp only [dfsVal, haP, ite_false, hga]
            refine wObject_shared_first_dep wcfg h version ac f' depth cstack a _ (tblFrom 0 (dfsList h k (vs.map some) (P ++ [a])).2)
              hint hmi hv hu (by omega) (by omega) (tblFrom 0 P)
              (by rw [tableGet_tblFrom]; simp [haP]) (by rw [tblFrom_length]; omega) ?_ s hs
            intro s' hs'
            rw [htbl] at hs'
            rw [wComplexObject]
            simp only [hga]
            have e1 := wByte_writes (91 + 128) s'
            have e2 := wSize_writes (vs.map some).length (by simpa using hvsl) { s' with out := s'.out ++ [(91 + 128) % 256] }
            have e3 := dfsList_writes wcfg cfg h version ac hv V hG hV k vs (P ++ [a]) f' (depth + 1) (cstack + 1)
              { s' with out := s'.out ++ [(91 + 128) % 256] ++ longLE (vs.map some).length }
              hvs hP1_nd hP1_sub (by simp; omega) hs' (by simp; omega) (by simp; omega) (by simp; omega)
            erw [hbr, e1]; simp only [bind, Except.bind]
            erw [hbr, e2]; simp only [bind, Except.bind]
            erw [e3]
            simp [List.append_assoc]

  theorem dfsList_writes (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version)
      (V : List Nat) (hG : ∀ a ∈ V, GraphNode wcfg cfg h V a) (hV : V.length < 0x7fffffff) :
      ∀ (k : Nat) (vs : List Val) (P : List Nat) (fuel depth cstack : Nat) (s : WSt),
        (∀ v ∈ vs, GraphVal V v) → P.Nodup → (∀ x ∈ P, x ∈ V) → V.length - P.length + 1 ≤ k →
        s.table = some (tblFrom 0 P) →
        2 * (V.length - P.length) + 2 ≤ fuel →
        depth + (V.length - P.length) + 1 ≤ maxDepth →
        cstack + (V.length - P.length) + 1 ≤ wcfg.stack →
        ((vs.map some).forM fun x => wObject wcfg h version ac fuel depth cstack false x).run s =
          .ok ((), { s with table := some (tblFrom 0 (dfsList h k (vs.map some) P).2), out := s.out ++ (dfsList h k (vs.map some) P).1 })
    | _, [], P, _, _, _, s, _, _, _, _, hs, _, _, _ => by
      obtain ⟨o, t⟩ := s; simp only at hs; subst hs; simp [dfsList]; rfl
    | k, v :: vs, P, fuel, depth, cstack, s, hvs, hnd, hsub, hk, hs, hfuel, hdep, hstk => by
      have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
          (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
      have h1 := dfsVal_writes wcfg cfg h version ac hv V hG hV k v P fuel depth cstack s
        (hvs v (by simp)) hnd hsub hk hs hfuel hdep hstk
      obtain ⟨Q1, hQ1, hnd1, hsub1, _, _, _⟩ := dfsVal_inv wcfg cfg h V hG k v P (hvs v (by simp)) hnd hsub hk
      have hlen1 : P.length ≤ (dfsVal h k v P).2.length := by rw [hQ1]; simp
      have h2 := dfsList_writes wcfg cfg h version ac hv V hG hV k vs (dfsVal h k v P).2 fuel depth cstack
        { s with table := some (tblFrom 0 (dfsVal h k v P).2), out := s.out ++ (dfsVal h k v P).1 }
        (fun w hw => hvs w (by simp [hw])) hnd1 hsub1 (by omega) rfl (by omega) (by omega) (by omega)
      change (wObject wcfg h version ac fuel depth cstack false (some v) >>= fun _ =>
        (vs.map some).forM fun x => wObject wcfg h version ac fuel depth cstack false x).run s = _
      erw [hbr, h1]; simp only [bind, Except.bind]
      erw [h2]
      simp [dfsList, List.append_assoc]
end

/-! ### Reader walk -/

theorem setSlot_run (a i : Nat) (x : Val) (s : RSt) (xs : List (Option Val)) (hg : s.heap.get a = .list xs) :
    (setSlot a i x).run s = .ok ((), { s with heap := s.heap.set a (.list (xs.set i (some x))) }) := by
  unfold setSlot getObj setObj
  simp [hg]
  rfl

theorem set_append_left_set (H T : List Obj) (a : Nat) (o1 o2 : Obj) (ha : a < H.length) :
    (H.set a o1 ++ T).set a o2 = (H ++ T).set a o2 := by
  rw [List.set_append_left a o2 (by simp; exact ha), List.set_append_left a o2 ha, List.set_set]

theorem list_set_prefix_map (pref : List Val) (rest : List Val) (v : Val) :
    (pref.map some ++ List.replicate (rest.length + 1) none).set pref.length (some v) =
      (pref ++ [v]).map some ++ List.replicate rest.length none := by
  induction pref with
  | nil => simp [List.replicate_succ]
  | cons x xs ih => simp [ih]

mutual
  theorem dfsVal_reads (wcfg : WCfg) (cfg : Cfg) (h : Heap)
      (V : List Nat) (hG : ∀ a ∈ V, GraphNode wcfg cfg h V a) (hV : V.length < 0x7ffffffe) :
      ∀ (k : Nat) (v : Val) (P : List Nat) (fuel depth : Nat) (s : RSt) (rest : List Nat),
        GraphVal V v → P.Nodup → (∀ x ∈ P, x ∈ V) → V.length - P.length + 1 ≤ k →
        s.heap.length = P.length → s.refs = ringRefs P.length →
        2 * (dfsVal h k v P).1.length + 2 ≤ fuel →
        depth + (V.length - P.length) + 1 ≤ maxDepth →
        s.data.drop s.pos = (dfsVal h k v P).1 ++ rest →
        ∃ Q, (dfsVal h k v P).2 = P ++ Q ∧
          (rObject cfg fuel depth).run s = .ok (some (renumVal (dfsVal h k v P).2 v),
            { s with pos := s.pos + (dfsVal h k v P).1.length,
                     heap := s.heap ++ Q.map (fun a => renumObj (dfsVal h k v P).2 (h.get a)),
                     refs := ringRefs (dfsVal h k v P).2.length })
    | 0, _, _, _, _, _, _, _, _, _, hk, _, _, _, _, _ => by omega
    | k + 1, v, P, fuel, depth, s, rest, hgv, hnd, hsub, hk, hH, hR, hfuel, hdep, hdata => by
      have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
          (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
      rcases hgv with hat | ⟨a, rfl, haV⟩
      · obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
        have hP_le : P.length ≤ V.length := nodup_length_le_of_subset P V hnd hsub
        have hr := atomSpec_ok cfg v hat depth f' s rest (by simp [atomSpec]; omega) (by simp [atomSpec])
          (by
            cases v with
            | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
            | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
            | none | false | true | stopIter | ellipsis => simpa [atomSpec, dfsVal] using hdata)
          (by rw [hR]; simp [ringRefs]; omega)
        cases v with
        | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | none | false | true | stopIter | ellipsis =>
          refine ⟨[], by simp [dfsVal], ?_⟩
          simpa [dfsVal, atomSpec, renumVal, hR] using hr
      · obtain ⟨_, hnode⟩ := hG a haV
        by_cases haP : a ∈ P
        · obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
          have hP_le : P.length ≤ V.length := nodup_length_le_of_subset P V hnd hsub
          have hidx_lt : P.idxOf a < P.length := List.idxOf_lt_length_of_mem haP
          have hr := rObject_ref cfg f' depth (by omega) s (P.idxOf a) (by omega) (by omega) rest
            (by simpa [dfsVal, haP] using hdata)
          refine ⟨[], by simp [dfsVal, haP], ?_⟩
          simp only [dfsVal, haP, ite_true, List.map_nil, List.append_nil, renumVal]
          rw [hr]
          have hlenR : s.refs.length = P.length := by rw [hR]; simp [ringRefs]
          rw [if_neg (by omega)]
          have hgetR : s.refs.getD (Int.toNat (P.idxOf a : Int)) none = some (.ref (P.idxOf a)) := by
            rw [Int.toNat_natCast, hR, List.getD_eq_getElem?_getD]
            simp [ringRefs, hidx_lt]
          rw [hgetR]
          simp [longLE, hR]
        · have hP1_nd : (P ++ [a]).Nodup := nodup_snoc hnd haP
          have hP1_sub : ∀ x ∈ P ++ [a], x ∈ V := by
            intro x hx; simp at hx; rcases hx with hx | rfl; exact hsub x hx; exact haV
          have hP1_le : (P ++ [a]).length ≤ V.length := nodup_length_le_of_subset _ _ hP1_nd hP1_sub
          have hP_lt : P.length < V.length := by simp at hP1_le; omega
          rcases hnode with ⟨x, hga, hxl⟩ | ⟨vs, hga, hvsl, hvsm, hvs⟩
          · obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
            have hr := rObject_int cfg f' depth (by omega) x true hxl s rest
              (by simpa [dfsVal, haP, hga] using hdata)
            refine ⟨[a], by simp [dfsVal, haP, hga], ?_⟩
            simp only [dfsVal, haP, ite_false, hga, List.map_singleton, renumVal, renumObj, idxOf_snoc_new a P haP]
            rw [hr, hH, hR, ← ringRefs_succ]
            simp
          · obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
            have hs0 : s.data.drop s.pos = 219 :: (longLE (vs.map some).length ++ ((dfsList h k (vs.map some) (P ++ [a])).1 ++ rest)) := by
              simpa [dfsVal, haP, hga, List.append_assoc] using hdata
            have hdep' : ¬ (depth + 1 > maxDepth) := by omega
            have hrc := rCode_run s 219 _ hs0 (by omega)
            have hrl := rLong_reads (vs.map some).length
              (by omega) (by simp [size32Max] at hvsl ⊢; omega)
              { s with pos := s.pos + 1 } ((dfsList h k (vs.map some) (P ++ [a])).1 ++ rest)
              (by show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs0])
            have ha_run : (alloc (Obj.list (List.replicate vs.length none))).run { s with pos := s.pos + 5 } =
                .ok (.ref s.heap.length, { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] }) := rfl
            have hri_run : (rRefIf true (Val.ref s.heap.length)).run
                { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] } =
                .ok (.ref s.heap.length, { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)], refs := s.refs ++ [some (.ref s.heap.length)] }) := by
              unfold rRefIf rRef
              have hlt : ¬ (s.refs.length ≥ 0x7fffffff) := by rw [hR]; simp [ringRefs]; omega
              simp [hlt]; rfl
            have hfill := dfsList_reads wcfg cfg h V hG hV k vs (P ++ [a]) f' (depth + 1) s.heap.length []
              { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)], refs := s.refs ++ [some (.ref s.heap.length)] } rest
              hvs hP1_nd hP1_sub (by simp; omega)
              (by simp [hH]) (by rw [hR, hH, ← ringRefs_succ]; simp)
              (by simp) (by simpa using heap_get_append s.heap (Obj.list (List.replicate vs.length none)))
              (by simp [dfsVal, haP, hga, longLE] at hfuel; omega)
              (by simp; omega)
              (by
                show s.data.drop (s.pos + 5) = _
                rw [show s.pos + 5 = s.pos + 1 + 4 by omega, ← List.drop_drop, drop_succ_of s _ _ hs0]
                simp [longLE])
            obtain ⟨Q2, hQ2, hfill_eq⟩ := hfill
            refine ⟨a :: Q2, ?_, ?_⟩
            · simp [dfsVal, haP, hga, hQ2, List.append_assoc]
            · rw [rObject]
              simp only [hdep', ite_false]
              erw [hbr, hrc]; simp only [bind, Except.bind, Nat.reduceMod]
              erw [hbr, hrl]; simp only [bind, Except.bind]
              have hneg : ¬ ((vs.length : Int) < 0) := by omega
              have hsz : ¬ ((vs.length : Int) > size32Max) := by omega
              have hmax : ¬ (vs.length > cfg.maxSlots) := by omega
              have l4 : (longLE (vs.length : Int)).length = 4 := rfl
              simp only [List.length_map, l4, show s.pos + 1 + 4 = s.pos + 5 by omega, checkSize, hneg, hsz, or_self, ite_false, Int.toNat_natCast]
              have hpure : (pure vs.length : RM Nat).run { s with pos := s.pos + 5 } = .ok (vs.length, { s with pos := s.pos + 5 }) := rfl
              erw [hbr, hpure]; simp only [bind, Except.bind, hmax, ite_false]
              erw [hbr, ha_run]; simp only [bind, Except.bind]
              erw [hbr, hri_run]; simp only [bind, Except.bind]
              erw [hbr, hfill_eq]; simp only [bind, Except.bind]
              simp only [dfsVal, haP, ite_false, hga, List.length_map, List.length_cons, List.length_append,
                List.nil_append, renumVal, List.map_cons]
              have hidx : (dfsList h k (vs.map some) (P ++ [a])).2.idxOf a = s.heap.length := by
                rw [hQ2, idxOf_append_mem a (P ++ [a]) Q2 (by simp), idxOf_snoc_new a P haP, hH]
              rw [hidx]
              have hset : (s.heap ++ [Obj.list (List.replicate vs.length none)] ++
                  Q2.map (fun b => renumObj (dfsList h k (vs.map some) (P ++ [a])).2 (h.get b))).set s.heap.length
                  (Obj.list ((vs.map (renumVal (dfsList h k (vs.map some) (P ++ [a])).2)).map some)) =
                  s.heap ++ (renumObj (dfsList h k (vs.map some) (P ++ [a])).2 (h.get a) ::
                  Q2.map (fun b => renumObj (dfsList h k (vs.map some) (P ++ [a])).2 (h.get b))) := by
                rw [List.append_assoc, List.set_append_right s.heap.length _ (by omega), hga]
                simp [renumObj, List.map_map, Function.comp_def]
              rw [hset, hga]
              simp only [l4, pure]
              show Except.ok _ = Except.ok _
              congr 3
              omega

  theorem dfsList_reads (wcfg : WCfg) (cfg : Cfg) (h : Heap)
      (V : List Nat) (hG : ∀ a ∈ V, GraphNode wcfg cfg h V a) (hV : V.length < 0x7ffffffe) :
      ∀ (k : Nat) (vs : List Val) (P : List Nat) (fuel depth a : Nat) (pref : List Val) (s : RSt) (rest : List Nat),
        (∀ v ∈ vs, GraphVal V v) → P.Nodup → (∀ x ∈ P, x ∈ V) → V.length - P.length + 1 ≤ k →
        s.heap.length = P.length → s.refs = ringRefs P.length →
        a < s.heap.length → s.heap.get a = .list (pref.map some ++ List.replicate vs.length none) →
        2 * (dfsList h k (vs.map some) P).1.length + 3 ≤ fuel →
        depth + (V.length - P.length) + 1 ≤ maxDepth →
        s.data.drop s.pos = (dfsList h k (vs.map some) P).1 ++ rest →
        ∃ Q, (dfsList h k (vs.map some) P).2 = P ++ Q ∧
          (fillSlots cfg fuel depth a "list" pref.length vs.length).run s =
            .ok ((), { s with pos := s.pos + (dfsList h k (vs.map some) P).1.length,
                              heap := (s.heap ++ Q.map (fun b => renumObj (dfsList h k (vs.map some) P).2 (h.get b))).set a
                                (.list ((pref ++ vs.map (renumVal (dfsList h k (vs.map some) P).2)).map some)),
                              refs := ringRefs (dfsList h k (vs.map some) P).2.length })
    | _, [], P, fuel, _, a, pref, s, _, _, _, _, _, _, hR, ha, hg, hfuel, _, _ => by
      obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
      refine ⟨[], by simp [dfsList], ?_⟩
      simp only [dfsList, List.map_nil, List.append_nil, List.length_nil]
      unfold fillSlots
      have hset := heap_set_self s.heap a _ ha (by simpa using hg)
      obtain ⟨d, p, r, hp, rd⟩ := s
      simp only at hR hset ⊢
      subst hR
      simp [hset]
      rfl
    | k, v :: vs, P, fuel, depth, a, pref, s, rest, hvs, hnd, hsub, hk, hH, hR, ha, hg, hfuel, hdep, hdata => by
      have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
          (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
      obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
      have hinv1 := dfsVal_inv wcfg cfg h V hG k v P (hvs v (by simp)) hnd hsub hk
      obtain ⟨Q1', hQ1', hnd1, hsub1, hcl1, hmem1, hpos1⟩ := hinv1
      have h1 := dfsVal_reads wcfg cfg h V hG hV k v P f' depth s ((dfsList h k (vs.map some) (dfsVal h k v P).2).1 ++ rest)
        (hvs v (by simp)) hnd hsub hk hH hR
        (by simp [dfsList] at hfuel; omega) hdep
        (by simpa [dfsList, List.append_assoc] using hdata)
      obtain ⟨Q1, hQ1, hr1⟩ := h1
      have hQ1_eq : Q1 = Q1' := List.append_cancel_left (hQ1.symm.trans hQ1')
      subst hQ1_eq
      have hg1 : Heap.get (s.heap ++ Q1.map (fun b => renumObj (dfsVal h k v P).2 (h.get b))) a =
          .list (pref.map some ++ List.replicate (vs.length + 1) none) := by
        rw [heap_get_append_left _ _ _ ha]; exact hg
      have hslot := setSlot_run a pref.length (renumVal (dfsVal h k v P).2 v)
        { s with pos := s.pos + (dfsVal h k v P).1.length,
                 heap := s.heap ++ Q1.map (fun b => renumObj (dfsVal h k v P).2 (h.get b)),
                 refs := ringRefs (dfsVal h k v P).2.length } _ hg1
      have ha1 : a < (s.heap ++ Q1.map (fun b => renumObj (dfsVal h k v P).2 (h.get b))).length := by
        simp; omega
      have h2 := dfsList_reads wcfg cfg h V hG hV k vs (dfsVal h k v P).2 f' depth a (pref ++ [renumVal (dfsVal h k v P).2 v])
        { s with pos := s.pos + (dfsVal h k v P).1.length,
                 heap := (s.heap ++ Q1.map (fun b => renumObj (dfsVal h k v P).2 (h.get b))).set a
                   (.list ((pref.map some ++ List.replicate (vs.length + 1) none).set pref.length (some (renumVal (dfsVal h k v P).2 v)))),
                 refs := ringRefs (dfsVal h k v P).2.length } rest
        (fun w hw => hvs w (by simp [hw])) hnd1 hsub1 (by rw [hQ1]; simp; omega)
        (by simp [hH, hQ1]) rfl (by simp; omega)
        (by rw [heap_get_set _ _ _ ha1, list_set_prefix_map])
        (by simp [dfsList] at hfuel; omega) (by rw [hQ1]; simp; omega)
        (by
          show s.data.drop (s.pos + (dfsVal h k v P).1.length) = _
          rw [← List.drop_drop, show s.data.drop s.pos = (dfsVal h k v P).1 ++ ((dfsList h k (vs.map some) (dfsVal h k v P).2).1 ++ rest) by simpa [dfsList, List.append_assoc] using hdata]
          simp)
      obtain ⟨Q2, hQ2, hr2⟩ := h2
      refine ⟨Q1 ++ Q2, ?_, ?_⟩
      · rw [List.map_cons, dfsList, hQ2, hQ1, List.append_assoc]
      · unfold fillSlots
        erw [hbr, hr1]; simp only [bind, Except.bind]
        erw [hbr, hslot]; simp only [bind, Except.bind]
        simp only [List.length_append, List.length_singleton] at hr2
        erw [hr2]
        have hv_eq : renumVal (dfsList h k (vs.map some) (dfsVal h k v P).2).2 v = renumVal (dfsVal h k v P).2 v := by
          rw [hQ2]; exact renumVal_append _ _ v hmem1
        have hQ1_map : Q1.map (fun b => renumObj (dfsVal h k v P).2 (h.get b)) =
            Q1.map (fun b => renumObj (dfsList h k (vs.map some) (dfsVal h k v P).2).2 (h.get b)) := by
          refine List.map_congr_left ?_
          intro c hc
          rw [hQ2]
          exact (renumObj_append _ _ (h.get c) (hcl1 c hc)).symm
        rw [set_append_left_set _ _ a _ _ ha1, hQ1_map]
        simp [dfsList, hv_eq, List.append_assoc, Nat.add_assoc]
end

/-- **General round-trip for shared object graphs of lists, ints, and constants (including cycles).**
Every object in `V` is shared (`wcfg.unique (.ref a) = false`), so `dumpsCore` writes each reachable object
once with `FLAG_REF` in first-visit order `P` and subsequent visits as `TYPE_REF`. `loads` returns
`renumVal P root` and the heap `P.map (fun a => renumObj P (h.get a))` — the written objects renumbered
in first-visit order. -/
def SharedGraphRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (V : List Nat) (root : Val),
    3 ≤ version →
    (∀ a ∈ V, GraphNode wcfg cfg h V a) →
    GraphVal V root →
    V.length < 0x7ffffffe →
    V.length + 1 ≤ maxDepth →
    V.length + 1 ≤ wcfg.stack →
    let r := dfsVal h (V.length + 1) root []
    dumpsCore wcfg h root version ac = .ok r.1 ∧
    loadsCore cfg r.1 = .ok (renumVal r.2 root, r.2.map (fun a => renumObj r.2 (h.get a)))

theorem sharedGraphRoundTrip_proven : SharedGraphRoundTrip := by
  intro wcfg cfg h version ac V root hv hG hroot hV hdep hstk
  have hw := dfsVal_writes wcfg cfg h version ac hv V hG (by omega) (V.length + 1) root [] (3 * wcfg.stack + 6) 0 0
    { table := some [] } hroot List.nodup_nil (by simp) (by omega) rfl (by omega) (by omega) (by omega)
  have hr := dfsVal_reads wcfg cfg h V hG hV (V.length + 1) root [] (loadsFuel (dfsVal h (V.length + 1) root []).1) 0
    { data := (dfsVal h (V.length + 1) root []).1 } [] hroot List.nodup_nil (by simp) (by omega)
    rfl rfl (by simp [loadsFuel]; omega) (by omega) (by simp)
  obtain ⟨Q, hQ, hr_eq⟩ := hr
  constructor
  · unfold dumpsCore dumpsFuel
    have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
    rw [hif]
    change (match (wObject wcfg h version ac (3 * wcfg.stack + 6) 0 0 false (some root)).run { table := some [] } with
      | .ok (_, s) => Except.ok s.out
      | .error e => Except.error e.toPy) = _
    rw [hw]
    simp
  · unfold loadsCore readObjectCore
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    erw [hbr, hr_eq]
    simp only [bind, Except.bind, pure, Except.pure, List.nil_append]
    have hQ' : Q = (dfsVal h (V.length + 1) root []).2 := by simpa using hQ.symm
    rw [hQ']
    rfl

end PyLean.Pickle.Marshal
