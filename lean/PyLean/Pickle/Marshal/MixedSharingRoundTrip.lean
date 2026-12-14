import PyLean.Pickle.Marshal.SharedGraphRoundTrip

/-!
# Round-trip for trees mixing unique and shared objects

Covers arbitrary trees (and DAGs) of lists, ints, and constants where each heap object may be
either unique (`wcfg.unique (.ref a) = true`, written without `FLAG_REF`, not added to `table`/`refs`)
or shared (`wcfg.unique (.ref a) = false`, written with `FLAG_REF` on first visit and `TYPE_REF` on
subsequent visits).
-/

namespace PyLean.Pickle.Marshal
open PyLean

/- State-passing walk of a tree mixing unique and shared lists, ints, and constants.
`next` is the next heap address the reader will allocate; `P` maps each visited shared
written address to its loaded heap address, in first-visit order.
Returns `(bytes, loaded_val, new_heap_objs, P_after)`. -/
mutual
  def mixVal (wcfg : WCfg) (h : Heap) : Nat → Val → Nat → List (Nat × Nat) →
      List Nat × Val × List Obj × List (Nat × Nat)
    | 0, v, _, P => ([], v, [], P)
    | d + 1, .ref a, next, P =>
      if wcfg.unique (.ref a) then
        match h.get a with
        | .int x => (intBytes x 0, .ref next, [.int x], P)
        | .list xs =>
          let (B, vs', objs, P') := mixList wcfg h d xs (next + 1) P
          (91 % 256 :: (longLE xs.length ++ B), .ref next, .list (vs'.map some) :: objs, P')
        | _ => ([], .ref next, [], P)
      else
        if a ∈ P.map Prod.fst then
          let idx := (P.map Prod.fst).idxOf a
          let ld := (P.getD idx (0, 0)).2
          ([114 % 256] ++ longLE idx, .ref ld, [], P)
        else
          let P1 := P ++ [(a, next)]
          match h.get a with
          | .int x => (intBytes x 128, .ref next, [.int x], P1)
          | .list xs =>
            let (B, vs', objs, P') := mixList wcfg h d xs (next + 1) P1
            (219 :: (longLE xs.length ++ B), .ref next, .list (vs'.map some) :: objs, P')
          | _ => ([], .ref next, [], P1)
    | _ + 1, v, _, P => ([aByte v], v, [], P)

  def mixList (wcfg : WCfg) (h : Heap) : Nat → List (Option Val) → Nat → List (Nat × Nat) →
      List Nat × List Val × List Obj × List (Nat × Nat)
    | _, [], _, P => ([], [], [], P)
    | d, some v :: xs, next, P =>
      let (B1, v1, o1, P1) := mixVal wcfg h d v next P
      let (B2, vs2, o2, P2) := mixList wcfg h d xs (next + o1.length) P1
      (B1 ++ B2, v1 :: vs2, o1 ++ o2, P2)
    | d, none :: xs, next, P => mixList wcfg h d xs next P
end

/-- A tree (or DAG) of height at most `d` mixing unique and shared lists, ints, and constants. -/
inductive MixTree (wcfg : WCfg) (cfg : Cfg) (h : Heap) : Nat → Val → Prop
  | atom (d : Nat) (v : Val) (hv : AtomB v) : MixTree wcfg cfg h (d + 1) v
  | int (d a : Nat) (x : Int) (hg : h.get a = .int x) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max) :
      MixTree wcfg cfg h (d + 1) (.ref a)
  | list (d a : Nat) (vs : List Val) (hg : h.get a = .list (vs.map some))
      (hl : (vs.length : Int) ≤ size32Max) (hm : vs.length ≤ cfg.maxSlots)
      (hvs : ∀ v ∈ vs, MixTree wcfg cfg h d v) :
      MixTree wcfg cfg h (d + 1) (.ref a)

/-- Reader reference table corresponding to `P : List (Nat × Nat)`. -/
def mixRefs (P : List (Nat × Nat)) : List (Option Val) :=
  P.map fun p => some (.ref p.2)

theorem mixRefs_snoc (P : List (Nat × Nat)) (a ld : Nat) :
    mixRefs (P ++ [(a, ld)]) = mixRefs P ++ [some (.ref ld)] := by
  simp [mixRefs]

mutual
  theorem mixVal_P_mono (wcfg : WCfg) (h : Heap) :
      ∀ (d : Nat) (v : Val) (next : Nat) (P : List (Nat × Nat)),
        P.length ≤ (mixVal wcfg h d v next P).2.2.2.length
    | 0, _, _, _ => by simp [mixVal]
    | d + 1, .ref a, next, P => by
      unfold mixVal
      split
      · cases h.get a with
        | list xs => exact mixList_P_mono wcfg h d xs (next + 1) P
        | _ => exact Nat.le_refl _
      · split
        · exact Nat.le_refl _
        · cases h.get a with
          | list xs => exact Nat.le_trans (by simp) (mixList_P_mono wcfg h d xs (next + 1) (P ++ [(a, next)]))
          | _ => simp
    | _ + 1, .none, _, _ => by simp [mixVal]
    | _ + 1, .false, _, _ => by simp [mixVal]
    | _ + 1, .true, _, _ => by simp [mixVal]
    | _ + 1, .stopIter, _, _ => by simp [mixVal]
    | _ + 1, .ellipsis, _, _ => by simp [mixVal]
    | _ + 1, .emptyTuple, _, _ => by simp [mixVal]

  theorem mixList_P_mono (wcfg : WCfg) (h : Heap) :
      ∀ (d : Nat) (xs : List (Option Val)) (next : Nat) (P : List (Nat × Nat)),
        P.length ≤ (mixList wcfg h d xs next P).2.2.2.length
    | _, [], _, _ => by simp [mixList]
    | d, some v :: xs, next, P => by
      simpa [mixList] using Nat.le_trans (mixVal_P_mono wcfg h d v next P)
        (mixList_P_mono wcfg h d xs (next + (mixVal wcfg h d v next P).2.2.1.length) (mixVal wcfg h d v next P).2.2.2)
    | d, none :: xs, next, P => by simpa [mixList] using mixList_P_mono wcfg h d xs next P
end

theorem mixVal_len_pos (wcfg : WCfg) (cfg : Cfg) (h : Heap) :
    ∀ {d : Nat} {v : Val}, MixTree wcfg cfg h d v →
      ∀ (next : Nat) (P : List (Nat × Nat)), 1 ≤ (mixVal wcfg h d v next P).1.length
  | _, _, .atom d v hv, next, P => by
    cases v with
    | ref _ => obtain ⟨_, hb, _⟩ := hv; simp [atomByte] at hb
    | emptyTuple => obtain ⟨_, hb, _⟩ := hv; simp [atomByte] at hb
    | none | false | true | stopIter | ellipsis => simp [mixVal]
  | _, _, .int d a x hg _, next, P => by
    unfold mixVal
    split
    · simp only [hg, intBytes]; split <;> simp
    · split
      · simp
      · simp only [hg, intBytes]; split <;> simp
  | _, _, .list d a vs hg _ _ _, next, P => by
    unfold mixVal
    split
    · simp [hg]
    · split
      · simp
      · simp [hg]

/-- Writer walk for `MixTree`. -/
theorem mixVal_writes (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (hv : 3 ≤ version) :
    ∀ {d : Nat} {v : Val}, MixTree wcfg cfg h d v →
      ∀ (next : Nat) (P : List (Nat × Nat)) (fuel depth cstack : Nat) (s : WSt),
        s.table = some (tblFrom 0 (P.map Prod.fst)) →
        (mixVal wcfg h d v next P).2.2.2.length < 0x7fffffff →
        2 * d + 2 ≤ fuel → depth + d ≤ maxDepth → cstack + d ≤ wcfg.stack →
        (wObject wcfg h version ac fuel depth cstack false (some v)).run s =
          .ok ((), { s with table := some (tblFrom 0 ((mixVal wcfg h d v next P).2.2.2.map Prod.fst)),
                             out := s.out ++ (mixVal wcfg h d v next P).1 }) := by
  intro d v ht
  induction ht with
  | atom d v hat =>
    intro next P fuel depth cstack s hs _ hfuel hdep hstk
    obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
    have hwa := wObject_atom_run wcfg h version ac f' depth cstack v hat (by omega) (by omega) s
    cases v with
    | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
    | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
    | none | false | true | stopIter | ellipsis =>
      simp only [mixVal]
      rw [hwa]
      obtain ⟨o, t⟩ := s; simp only at hs; subst hs; rfl
  | int d a x hg hl =>
    intro next P fuel depth cstack s hs hP hfuel hdep hstk
    obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 + 1 := ⟨fuel - 2, by omega⟩
    by_cases hu : wcfg.unique (.ref a) = true
    · simp only [mixVal, hu, ite_true, hg]
      have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
          (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
      have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
      have hd' : ¬ (depth + 1 > maxDepth) := by omega
      rw [wObject]; simp only [hc', hd', ite_false]
      erw [hbr, wRef_zero wcfg h version (.ref a) hu (by simp [isInternedStr, hg]) s]
      simp only [bind, Except.bind]
      rw [wComplexObject_int wcfg h a x hg version ac f' (depth + 1) (cstack + 1) false 0 (by omega) hl s]
      obtain ⟨o, t⟩ := s; simp only at hs; subst hs; rfl
    · have huf : wcfg.unique (.ref a) = false := by cases h' : wcfg.unique (.ref a) <;> simp_all
      by_cases haP : a ∈ P.map Prod.fst
      · have hidx_lt : (P.map Prod.fst).idxOf a < P.length := by
          have := List.idxOf_lt_length_of_mem haP; simpa using this
        have hPlen : P.length < 0x7fffffff := by simpa [mixVal, huf, haP] using hP
        have hw := wObject_shared_second wcfg h version ac (f' + 1) depth cstack a ⟨_, rfl⟩ hv huf
          (by omega) (by omega) (by simp [isInternedStr, hg]) s (tblFrom 0 (P.map Prod.fst)) hs
          ((P.map Prod.fst).idxOf a) (by rw [tableGet_tblFrom]; simp [haP]) (by simp [bit31]; omega)
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, ite_true]
        rw [hw]
        obtain ⟨o, t⟩ := s; simp only at hs; subst hs; rfl
      · have hPlen : P.length < 0x7fffffff := by
          simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, hg, List.length_append, List.length_singleton] at hP
          omega
        have hw := wObject_shared_first wcfg h version ac f' depth cstack a x hg hl hv huf
          (by omega) (by omega) s (tblFrom 0 (P.map Prod.fst)) hs
          (by rw [tableGet_tblFrom]; simp [haP]) (by rw [tblFrom_length, List.length_map]; omega)
        have htbl : tblFrom 0 (P.map Prod.fst) ++ [(Val.ref a, (tblFrom 0 (P.map Prod.fst)).length)] =
            tblFrom 0 ((P ++ [(a, next)]).map Prod.fst) := by
          rw [tblFrom_length, List.map_append, List.map_singleton]
          simpa using tblFrom_append 0 (P.map Prod.fst) a
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, hg]
        rw [hw, htbl]
  | list d a vs hg hl hm hvs ih =>
    intro next P fuel depth cstack s hs hP hfuel hdep hstk
    have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hlist : ∀ (ws : List Val)
        (ihw : ∀ w ∈ ws, ∀ (next : Nat) (P : List (Nat × Nat)) (fuel depth cstack : Nat) (s : WSt),
          s.table = some (tblFrom 0 (P.map Prod.fst)) →
          (mixVal wcfg h d w next P).2.2.2.length < 0x7fffffff →
          2 * d + 2 ≤ fuel → depth + d ≤ maxDepth → cstack + d ≤ wcfg.stack →
          (wObject wcfg h version ac fuel depth cstack false (some w)).run s =
            .ok ((), { s with table := some (tblFrom 0 ((mixVal wcfg h d w next P).2.2.2.map Prod.fst)), out := s.out ++ (mixVal wcfg h d w next P).1 }))
        (nx : Nat) (Q : List (Nat × Nat)) (fl dp cs : Nat) (st : WSt),
        st.table = some (tblFrom 0 (Q.map Prod.fst)) →
        (mixList wcfg h d (ws.map some) nx Q).2.2.2.length < 0x7fffffff →
        2 * d + 2 ≤ fl → dp + d ≤ maxDepth → cs + d ≤ wcfg.stack →
        ((ws.map some).forM fun x => wObject wcfg h version ac fl dp cs false x).run st =
          .ok ((), { st with table := some (tblFrom 0 ((mixList wcfg h d (ws.map some) nx Q).2.2.2.map Prod.fst)),
                             out := st.out ++ (mixList wcfg h d (ws.map some) nx Q).1 }) := by
      intro ws
      induction ws with
      | nil =>
        intro _ nx Q fl dp cs st hst _ _ _ _
        obtain ⟨o, t⟩ := st; simp only at hst; subst hst; simp [mixList]; rfl
      | cons w ws' ihs =>
        intro ihw nx Q fl dp cs st hst hQ hfl hdp hcs
        have hQ1 : (mixVal wcfg h d w nx Q).2.2.2.length < 0x7fffffff := by
          have h1 := mixList_P_mono wcfg h d (ws'.map some) (nx + (mixVal wcfg h d w nx Q).2.2.1.length) (mixVal wcfg h d w nx Q).2.2.2
          have h2 : (mixList wcfg h d (ws'.map some) (nx + (mixVal wcfg h d w nx Q).2.2.1.length) (mixVal wcfg h d w nx Q).2.2.2).2.2.2.length < 0x7fffffff := by
            simpa [List.map_cons, mixList] using hQ
          exact Nat.lt_of_le_of_lt h1 h2
        have hw1 := ihw w (by simp) nx Q fl dp cs st hst hQ1 hfl hdp hcs
        have hw2 := ihs (fun u hu => ihw u (by simp [hu])) (nx + (mixVal wcfg h d w nx Q).2.2.1.length)
          (mixVal wcfg h d w nx Q).2.2.2 fl dp cs
          { st with table := some (tblFrom 0 ((mixVal wcfg h d w nx Q).2.2.2.map Prod.fst)), out := st.out ++ (mixVal wcfg h d w nx Q).1 }
          rfl (by simpa [List.map_cons, mixList] using hQ) hfl hdp hcs
        change (wObject wcfg h version ac fl dp cs false (some w) >>= fun _ =>
          (ws'.map some).forM fun x => wObject wcfg h version ac fl dp cs false x).run st = _
        erw [hbr, hw1]; simp only [bind, Except.bind]
        erw [hw2]
        simp [mixList, List.append_assoc]
    obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 + 1 := ⟨fuel - 2, by omega⟩
    by_cases hu : wcfg.unique (.ref a) = true
    · simp only [mixVal, hu, ite_true, hg]
      have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
      have hd' : ¬ (depth + 1 > maxDepth) := by omega
      rw [wObject]; simp only [hc', hd', ite_false]
      erw [hbr, wRef_zero wcfg h version (.ref a) hu (by simp [isInternedStr, hg]) s]
      simp only [bind, Except.bind]
      rw [wComplexObject]; simp only [hg]
      have e1 := wByte_writes (91 + 0) s
      have e2 := wSize_writes (vs.map some).length (by simpa using hl) { s with out := s.out ++ [(91 + 0) % 256] }
      have e3 := hlist vs ih (next + 1) P f' (depth + 1) (cstack + 1)
        { s with out := s.out ++ [(91 + 0) % 256] ++ longLE (vs.map some).length }
        hs (by simpa [mixVal, hu, hg] using hP) (by omega) (by omega) (by omega)
      erw [hbr, e1]; simp only [bind, Except.bind]
      erw [hbr, e2]; simp only [bind, Except.bind]
      erw [e3]
      simp [List.append_assoc]
    · have huf : wcfg.unique (.ref a) = false := by cases h' : wcfg.unique (.ref a) <;> simp_all
      by_cases haP : a ∈ P.map Prod.fst
      · have hidx_lt : (P.map Prod.fst).idxOf a < P.length := by
          have := List.idxOf_lt_length_of_mem haP; simpa using this
        have hPlen : P.length < 0x7fffffff := by simpa [mixVal, huf, haP] using hP
        have hw := wObject_shared_second wcfg h version ac (f' + 1) depth cstack a ⟨_, rfl⟩ hv huf
          (by omega) (by omega) (by simp [isInternedStr, hg]) s (tblFrom 0 (P.map Prod.fst)) hs
          ((P.map Prod.fst).idxOf a) (by rw [tableGet_tblFrom]; simp [haP]) (by simp [bit31]; omega)
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, ite_true]
        rw [hw]
        obtain ⟨o, t⟩ := s; simp only at hs; subst hs; rfl
      · have hPlen : P.length < 0x7fffffff := by
          have h1 := mixList_P_mono wcfg h d (vs.map some) (next + 1) (P ++ [(a, next)])
          have h2 : (mixList wcfg h d (vs.map some) (next + 1) (P ++ [(a, next)])).2.2.2.length < 0x7fffffff := by
            simpa [mixVal, huf, haP, hg] using hP
          have := Nat.lt_of_le_of_lt h1 h2
          simp at this; omega
        have htbl : tblFrom 0 (P.map Prod.fst) ++ [(Val.ref a, (tblFrom 0 (P.map Prod.fst)).length)] =
            tblFrom 0 ((P ++ [(a, next)]).map Prod.fst) := by
          rw [tblFrom_length, List.map_append, List.map_singleton]
          simpa using tblFrom_append 0 (P.map Prod.fst) a
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, hg]
        refine wObject_shared_first_dep wcfg h version ac f' depth cstack a _
          (tblFrom 0 ((mixList wcfg h d (vs.map some) (next + 1) (P ++ [(a, next)])).2.2.2.map Prod.fst))
          (by simp [isInternedStr, hg]) (by simp [marksIncomplete, hg]) hv huf (by omega) (by omega)
          (tblFrom 0 (P.map Prod.fst)) (by rw [tableGet_tblFrom]; simp [haP])
          (by rw [tblFrom_length, List.length_map]; omega) ?_ s hs
        intro s' hs'
        rw [htbl] at hs'
        rw [wComplexObject]; simp only [hg]
        have e1 := wByte_writes (91 + 128) s'
        have e2 := wSize_writes (vs.map some).length (by simpa using hl) { s' with out := s'.out ++ [(91 + 128) % 256] }
        have e3 := hlist vs ih (next + 1) (P ++ [(a, next)]) f' (depth + 1) (cstack + 1)
          { s' with out := s'.out ++ [(91 + 128) % 256] ++ longLE (vs.map some).length }
          hs' (by simpa [mixVal, huf, haP, hg] using hP) (by omega) (by omega) (by omega)
        erw [hbr, e1]; simp only [bind, Except.bind]
        erw [hbr, e2]; simp only [bind, Except.bind]
        erw [e3]
        simp [List.append_assoc]

/-- Reader walk for `MixTree`. -/
theorem mixVal_reads (wcfg : WCfg) (cfg : Cfg) (h : Heap) :
    ∀ {d : Nat} {v : Val}, MixTree wcfg cfg h d v →
      ∀ (P : List (Nat × Nat)) (fuel depth : Nat) (s : RSt) (rest : List Nat),
        s.refs = mixRefs P →
        (mixVal wcfg h d v s.heap.length P).2.2.2.length < 0x7ffffffe →
        2 * (mixVal wcfg h d v s.heap.length P).1.length + 2 ≤ fuel →
        depth + d ≤ maxDepth →
        s.data.drop s.pos = (mixVal wcfg h d v s.heap.length P).1 ++ rest →
        (rObject cfg fuel depth).run s =
          .ok (some (mixVal wcfg h d v s.heap.length P).2.1,
            { s with pos := s.pos + (mixVal wcfg h d v s.heap.length P).1.length,
                     heap := s.heap ++ (mixVal wcfg h d v s.heap.length P).2.2.1,
                     refs := mixRefs (mixVal wcfg h d v s.heap.length P).2.2.2 }) := by
  intro d v ht
  induction ht with
  | atom d v hat =>
    intro P fuel depth s rest hR hP hfuel hdep hdata
    obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
    have hPlen : P.length < 0x7ffffffe := by
      cases v with
      | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
      | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
      | none | false | true | stopIter | ellipsis => simpa [mixVal] using hP
    have hr := atomSpec_ok cfg v hat depth f' s rest (by simp [atomSpec]; omega) (by simp [atomSpec])
      (by
        cases v with
        | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
        | none | false | true | stopIter | ellipsis => simpa [atomSpec, mixVal] using hdata)
      (by rw [hR]; simp [mixRefs]; omega)
    cases v with
    | ref _ => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
    | emptyTuple => obtain ⟨_, hb, _⟩ := hat; simp [atomByte] at hb
    | none | false | true | stopIter | ellipsis =>
      simpa [mixVal, atomSpec, hR] using hr
  | int d a x hg hl =>
    intro P fuel depth s rest hR hP hfuel hdep hdata
    obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
    by_cases hu : wcfg.unique (.ref a) = true
    · have hr := rObject_int cfg f' depth (by omega) x false hl s rest
        (by simpa [mixVal, hu, hg] using hdata)
      simpa [mixVal, hu, hg, hR] using hr
    · have huf : wcfg.unique (.ref a) = false := by cases h' : wcfg.unique (.ref a) <;> simp_all
      by_cases haP : a ∈ P.map Prod.fst
      · have hidx_lt : (P.map Prod.fst).idxOf a < P.length := by
          have := List.idxOf_lt_length_of_mem haP; simpa using this
        have hPlen : P.length < 0x7ffffffe := by simpa [mixVal, huf, haP] using hP
        have hr := rObject_ref cfg f' depth (by omega) s ((P.map Prod.fst).idxOf a) (by omega) (by omega) rest
          (by simpa [mixVal, huf, haP] using hdata)
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, ite_true, List.append_nil]
        rw [hr]
        have hlenR : s.refs.length = P.length := by rw [hR]; simp [mixRefs]
        rw [if_neg (by omega)]
        have hgetR : s.refs.getD (Int.toNat ((P.map Prod.fst).idxOf a : Int)) none =
            some (.ref (P.getD ((P.map Prod.fst).idxOf a) (0, 0)).2) := by
          rw [Int.toNat_natCast, hR, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD]
          simp [mixRefs, hidx_lt]
        rw [hgetR]
        simp [longLE, hR]
      · have hr := rObject_int cfg f' depth (by omega) x true hl s rest
          (by simpa [mixVal, huf, haP, hg] using hdata)
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, hg]
        rw [hr, hR, mixRefs_snoc]
        simp
  | list d a vs hg hl hm hvs ih =>
    intro P fuel depth s rest hR hP hfuel hdep hdata
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hfill : ∀ (ws : List Val)
        (ihw : ∀ w ∈ ws, ∀ (Q : List (Nat × Nat)) (fl dp : Nat) (st : RSt) (rst : List Nat),
          st.refs = mixRefs Q → (mixVal wcfg h d w st.heap.length Q).2.2.2.length < 0x7ffffffe →
          2 * (mixVal wcfg h d w st.heap.length Q).1.length + 2 ≤ fl → dp + d ≤ maxDepth →
          st.data.drop st.pos = (mixVal wcfg h d w st.heap.length Q).1 ++ rst →
          (rObject cfg fl dp).run st = .ok (some (mixVal wcfg h d w st.heap.length Q).2.1,
            { st with pos := st.pos + (mixVal wcfg h d w st.heap.length Q).1.length,
                      heap := st.heap ++ (mixVal wcfg h d w st.heap.length Q).2.2.1,
                      refs := mixRefs (mixVal wcfg h d w st.heap.length Q).2.2.2 }))
        (hws : ∀ w ∈ ws, MixTree wcfg cfg h d w)
        (Q : List (Nat × Nat)) (fl dp idx : Nat) (pref : List Val) (st : RSt) (rst : List Nat),
        st.refs = mixRefs Q →
        idx < st.heap.length → st.heap.get idx = .list (pref.map some ++ List.replicate ws.length none) →
        (mixList wcfg h d (ws.map some) st.heap.length Q).2.2.2.length < 0x7ffffffe →
        2 * (mixList wcfg h d (ws.map some) st.heap.length Q).1.length + 3 ≤ fl →
        dp + d ≤ maxDepth →
        st.data.drop st.pos = (mixList wcfg h d (ws.map some) st.heap.length Q).1 ++ rst →
        (fillSlots cfg fl dp idx "list" pref.length ws.length).run st =
          .ok ((), { st with pos := st.pos + (mixList wcfg h d (ws.map some) st.heap.length Q).1.length,
                             heap := (st.heap ++ (mixList wcfg h d (ws.map some) st.heap.length Q).2.2.1).set idx
                               (.list ((pref ++ (mixList wcfg h d (ws.map some) st.heap.length Q).2.1).map some)),
                             refs := mixRefs (mixList wcfg h d (ws.map some) st.heap.length Q).2.2.2 }) := by
      intro ws
      induction ws with
      | nil =>
        intro _ _ Q fl dp idx pref st _ hstR hidx hget _ hfl _ _
        obtain ⟨f', rfl⟩ : ∃ f', fl = f' + 1 := ⟨fl - 1, by omega⟩
        simp only [mixList, List.map_nil, List.append_nil, List.length_nil]
        unfold fillSlots
        have hset := heap_set_self st.heap idx _ hidx (by simpa using hget)
        obtain ⟨dt, ps, rf, hp, rd⟩ := st
        simp only at hstR hset ⊢
        subst hstR
        simp [hset]; rfl
      | cons w ws' ihs =>
        intro ihw hws Q fl dp idx pref st rst hstR hidx hget hQ hfl hdp hstData
        obtain ⟨f', rfl⟩ : ∃ f', fl = f' + 1 := ⟨fl - 1, by omega⟩
        have hpos1 := mixVal_len_pos wcfg cfg h (hws w (by simp)) st.heap.length Q
        have hQ1 : (mixVal wcfg h d w st.heap.length Q).2.2.2.length < 0x7ffffffe := by
          have h1 := mixList_P_mono wcfg h d (ws'.map some) (st.heap.length + (mixVal wcfg h d w st.heap.length Q).2.2.1.length)
            (mixVal wcfg h d w st.heap.length Q).2.2.2
          have h2 : (mixList wcfg h d (ws'.map some) (st.heap.length + (mixVal wcfg h d w st.heap.length Q).2.2.1.length)
            (mixVal wcfg h d w st.heap.length Q).2.2.2).2.2.2.length < 0x7ffffffe := by
            simpa [List.map_cons, mixList] using hQ
          exact Nat.lt_of_le_of_lt h1 h2
        have hfl' : 2 * ((mixVal wcfg h d w st.heap.length Q).1.length +
            (mixList wcfg h d (ws'.map some) (st.heap.length + (mixVal wcfg h d w st.heap.length Q).2.2.1.length)
              (mixVal wcfg h d w st.heap.length Q).2.2.2).1.length) + 3 ≤ f' + 1 := by
          simpa [List.map_cons, mixList, List.length_append] using hfl
        have hr1 := ihw w (by simp) Q f' dp st
          ((mixList wcfg h d (ws'.map some) (st.heap.length + (mixVal wcfg h d w st.heap.length Q).2.2.1.length)
            (mixVal wcfg h d w st.heap.length Q).2.2.2).1 ++ rst)
          hstR hQ1 (by omega) hdp
          (by simpa [List.map_cons, mixList, List.append_assoc] using hstData)
        have hget1 : Heap.get (st.heap ++ (mixVal wcfg h d w st.heap.length Q).2.2.1) idx =
            .list (pref.map some ++ List.replicate (ws'.length + 1) none) := by
          rw [heap_get_append_left _ _ _ hidx]; exact hget
        have hslot := setSlot_run idx pref.length (mixVal wcfg h d w st.heap.length Q).2.1
          { st with pos := st.pos + (mixVal wcfg h d w st.heap.length Q).1.length,
                    heap := st.heap ++ (mixVal wcfg h d w st.heap.length Q).2.2.1,
                    refs := mixRefs (mixVal wcfg h d w st.heap.length Q).2.2.2 } _ hget1
        have hidx1 : idx < (st.heap ++ (mixVal wcfg h d w st.heap.length Q).2.2.1).length := by simp; omega
        have hr2 := ihs (fun u hu => ihw u (by simp [hu])) (fun u hu => hws u (by simp [hu]))
          (mixVal wcfg h d w st.heap.length Q).2.2.2 f' dp idx (pref ++ [(mixVal wcfg h d w st.heap.length Q).2.1])
          { st with pos := st.pos + (mixVal wcfg h d w st.heap.length Q).1.length,
                    heap := (st.heap ++ (mixVal wcfg h d w st.heap.length Q).2.2.1).set idx
                      (.list ((pref.map some ++ List.replicate (ws'.length + 1) none).set pref.length (some (mixVal wcfg h d w st.heap.length Q).2.1))),
                    refs := mixRefs (mixVal wcfg h d w st.heap.length Q).2.2.2 } rst
          rfl (by simp; omega)
          (by rw [heap_get_set _ _ _ hidx1, list_set_prefix_map])
          (by simpa [List.map_cons, mixList, List.length_set, List.length_append] using hQ)
          (by simp only [List.length_set, List.length_append]; omega) hdp
          (by
            show st.data.drop (st.pos + (mixVal wcfg h d w st.heap.length Q).1.length) = _
            rw [← List.drop_drop, show st.data.drop st.pos = (mixVal wcfg h d w st.heap.length Q).1 ++
              ((mixList wcfg h d (ws'.map some) (st.heap.length + (mixVal wcfg h d w st.heap.length Q).2.2.1.length)
                (mixVal wcfg h d w st.heap.length Q).2.2.2).1 ++ rst) by simpa [List.map_cons, mixList, List.append_assoc] using hstData]
            simp [List.length_set, List.length_append])
        unfold fillSlots
        erw [hbr, hr1]; simp only [bind, Except.bind]
        erw [hbr, hslot]; simp only [bind, Except.bind]
        simp only [List.length_append, List.length_singleton] at hr2
        erw [hr2]
        rw [set_append_left_set _ _ idx _ _ hidx1]
        simp [mixList, List.append_assoc, Nat.add_assoc, List.length_set]
    obtain ⟨f', rfl⟩ : ∃ f', fuel = f' + 1 := ⟨fuel - 1, by omega⟩
    by_cases hu : wcfg.unique (.ref a) = true
    · have hs0 : s.data.drop s.pos = 91 :: (longLE (vs.map some).length ++
          ((mixList wcfg h d (vs.map some) (s.heap.length + 1) P).1 ++ rest)) := by
        simpa [mixVal, hu, hg, List.append_assoc] using hdata
      have hdep' : ¬ (depth + 1 > maxDepth) := by omega
      have hrc := rCode_run s 91 _ hs0 (by omega)
      have hrl := rLong_reads (vs.map some).length
        (by omega) (by simp [size32Max] at hl ⊢; omega)
        { s with pos := s.pos + 1 } ((mixList wcfg h d (vs.map some) (s.heap.length + 1) P).1 ++ rest)
        (by show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs0])
      have ha_run : (alloc (Obj.list (List.replicate vs.length none))).run { s with pos := s.pos + 5 } =
          .ok (.ref s.heap.length, { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] }) := rfl
      have hri_run : (rRefIf false (Val.ref s.heap.length)).run
          { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] } =
          .ok (.ref s.heap.length, { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] }) := rfl
      have hf1 := hfill vs ih hvs P f' (depth + 1) s.heap.length []
        { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] } rest
        hR (by simp) (by simpa using heap_get_append s.heap (Obj.list (List.replicate vs.length none)))
        (by simpa [mixVal, hu, hg] using hP)
        (by simp [mixVal, hu, hg, longLE] at hfuel ⊢; omega) (by omega)
        (by show s.data.drop (s.pos + 5) = _; rw [show s.pos + 5 = s.pos + 1 + 4 by omega, ← List.drop_drop, drop_succ_of s _ _ hs0]; simp [longLE])
      rw [rObject]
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
      erw [hbr, hf1]; simp only [bind, Except.bind]
      simp only [mixVal, hu, ite_true, hg, List.length_map, List.length_cons, List.length_append, List.length_nil, Nat.zero_add, List.nil_append, l4, pure]
      rw [List.append_assoc, List.set_append_right s.heap.length _ (by omega)]
      simp only [Nat.sub_self, List.cons_append, List.nil_append, List.set_cons_zero]
      show Except.ok _ = Except.ok _
      congr 3
      omega
    · have huf : wcfg.unique (.ref a) = false := by cases h' : wcfg.unique (.ref a) <;> simp_all
      by_cases haP : a ∈ P.map Prod.fst
      · have hidx_lt : (P.map Prod.fst).idxOf a < P.length := by
          have := List.idxOf_lt_length_of_mem haP; simpa using this
        have hPlen : P.length < 0x7ffffffe := by simpa [mixVal, huf, haP] using hP
        have hr := rObject_ref cfg f' depth (by omega) s ((P.map Prod.fst).idxOf a) (by omega) (by omega) rest
          (by simpa [mixVal, huf, haP] using hdata)
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, ite_true, List.append_nil]
        rw [hr]
        have hlenR : s.refs.length = P.length := by rw [hR]; simp [mixRefs]
        rw [if_neg (by omega)]
        have hgetR : s.refs.getD (Int.toNat ((P.map Prod.fst).idxOf a : Int)) none =
            some (.ref (P.getD ((P.map Prod.fst).idxOf a) (0, 0)).2) := by
          rw [Int.toNat_natCast, hR, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD]
          simp [mixRefs, hidx_lt]
        rw [hgetR]
        simp [longLE, hR]
      · have hs0 : s.data.drop s.pos = 219 :: (longLE (vs.map some).length ++
            ((mixList wcfg h d (vs.map some) (s.heap.length + 1) (P ++ [(a, s.heap.length)])).1 ++ rest)) := by
          simpa [mixVal, huf, haP, hg, List.append_assoc] using hdata
        have hdep' : ¬ (depth + 1 > maxDepth) := by omega
        have hrc := rCode_run s 219 _ hs0 (by omega)
        have hrl := rLong_reads (vs.map some).length
          (by omega) (by simp [size32Max] at hl ⊢; omega)
          { s with pos := s.pos + 1 } ((mixList wcfg h d (vs.map some) (s.heap.length + 1) (P ++ [(a, s.heap.length)])).1 ++ rest)
          (by show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs0])
        have ha_run : (alloc (Obj.list (List.replicate vs.length none))).run { s with pos := s.pos + 5 } =
            .ok (.ref s.heap.length, { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] }) := rfl
        have hPlen : P.length < 0x7ffffffe := by
          have h1 := mixList_P_mono wcfg h d (vs.map some) (s.heap.length + 1) (P ++ [(a, s.heap.length)])
          have h2 : (mixList wcfg h d (vs.map some) (s.heap.length + 1) (P ++ [(a, s.heap.length)])).2.2.2.length < 0x7ffffffe := by
            simpa [mixVal, huf, haP, hg] using hP
          have := Nat.lt_of_le_of_lt h1 h2
          simp at this; omega
        have hri_run : (rRefIf true (Val.ref s.heap.length)).run
            { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)] } =
            .ok (.ref s.heap.length, { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)], refs := s.refs ++ [some (.ref s.heap.length)] }) := by
          unfold rRefIf rRef
          have hlt : ¬ (s.refs.length ≥ 0x7fffffff) := by rw [hR]; simp [mixRefs]; omega
          simp [hlt]; rfl
        have hf1 := hfill vs ih hvs (P ++ [(a, s.heap.length)]) f' (depth + 1) s.heap.length []
          { s with pos := s.pos + 5, heap := s.heap ++ [Obj.list (List.replicate vs.length none)], refs := s.refs ++ [some (.ref s.heap.length)] } rest
          (by rw [hR, mixRefs_snoc]) (by simp) (by simpa using heap_get_append s.heap (Obj.list (List.replicate vs.length none)))
          (by simpa [mixVal, huf, haP, hg] using hP)
          (by simp [mixVal, huf, haP, hg, longLE] at hfuel ⊢; omega) (by omega)
          (by show s.data.drop (s.pos + 5) = _; rw [show s.pos + 5 = s.pos + 1 + 4 by omega, ← List.drop_drop, drop_succ_of s _ _ hs0]; simp [longLE])
        rw [rObject]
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
        erw [hbr, hf1]; simp only [bind, Except.bind]
        simp only [mixVal, huf, Bool.false_eq_true, ite_false, haP, hg, List.length_map, List.length_cons, List.length_append, List.length_nil, Nat.zero_add, List.nil_append, l4, pure]
        rw [List.append_assoc, List.set_append_right s.heap.length _ (by omega)]
        simp only [Nat.sub_self, List.cons_append, List.nil_append, List.set_cons_zero]
        show Except.ok _ = Except.ok _
        congr 3
        omega

/-- **Round-trip for trees mixing unique and shared objects.**
Any `MixTree` of height `d` (lists, ints, and constants where each node is independently unique or shared)
writes `r.1` via `dumpsCore` and reads back `(r.2.1, r.2.2.1)` via `loads`. -/
def MixedSharingRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (d : Nat) (root : Val),
    3 ≤ version →
    MixTree wcfg cfg h d root →
    (mixVal wcfg h d root 0 []).2.2.2.length < 0x7ffffffe →
    d ≤ maxDepth →
    d ≤ wcfg.stack →
    dumpsCore wcfg h root version ac = .ok (mixVal wcfg h d root 0 []).1 ∧
    loadsCore cfg (mixVal wcfg h d root 0 []).1 = .ok ((mixVal wcfg h d root 0 []).2.1, (mixVal wcfg h d root 0 []).2.2.1)

theorem mixedSharingRoundTrip_proven : MixedSharingRoundTrip := by
  intro wcfg cfg h version ac d root hv ht hP hdep hstk
  have hw := mixVal_writes wcfg cfg h version ac hv ht 0 [] (3 * wcfg.stack + 6) 0 0
    { table := some [] } rfl (by omega) (by omega) (by omega) (by omega)
  have hr := mixVal_reads wcfg cfg h ht [] (loadsFuel (mixVal wcfg h d root 0 []).1) 0
    { data := (mixVal wcfg h d root 0 []).1 } [] rfl hP (by simp [loadsFuel]; omega) (by omega) (by simp)
  constructor
  · unfold dumpsCore dumpsFuel
    have hif : (if version ≥ 3 then some ([] : List (Val × Nat)) else none) = some [] := by simp [show version ≥ 3 by omega]
    rw [hif]
    change (match (wObject wcfg h version ac (3 * wcfg.stack + 6) 0 0 false (some root)).run { table := some [] } with
      | .ok (_, s) => Except.ok s.out
      | .error e => Except.error e.toPy) = _
    rw [hw]; simp
  · unfold loadsCore readObjectCore
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    erw [hbr, hr]
    simp only [bind, Except.bind, pure, List.nil_append]
    rfl

end PyLean.Pickle.Marshal
