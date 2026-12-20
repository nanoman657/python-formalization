import PyLean.TypeObj.ExcOsStrC
import PyLean.TypeObj.ExcPropsBase

/-!
Properties of `OSError_str`, `Objects/exceptions.c:2346-2390`: the format branches, on the
interpreter's version (`osErrorStr`, over every `rt`) and on the C-pointer version
(`OsStrC.osErrorStrC`), and the use-after-free of 3.15.2.
-/

namespace PyLean.TypeObj

/-! ## The interpreter's `OSError_str` -/

/-- **`OSError.__str__` picks its format from the members.** With `filename` set it is
`[Errno e] s: f`, followed by ` -> f2` when `filename2` is set, where `e` and `s` are `str` of
`errno` and `strerror` (`None` when NULL) and `f`, `f2` are `repr`s; without `filename` but
with `errno` and `strerror` it is `[Errno e] s`; otherwise it is `BaseException_str`. The
conversions run in that order, each in the world the previous one left, on the values the
members had at the start, and the first one that raises is the result. Quantified over every
`rt`, so the methods may run any code. -/
def OsErrorStrFormats : Prop :=
  ∀ (rt : Rt) (self : Val) (w : World),
    let d := excDataOf w self
    let eno := orNone (memGet d "errno")
    let se := orNone (memGet d "strerror")
    (∀ (fn f2 : Val) (a b c e : String) (w1 w2 w3 w4 : World),
      memGet d "filename" = some fn → memGet d "filename2" = some f2 →
      rt.str eno w = .ok a w1 → rt.str se w1 = .ok b w2 → rt.repr fn w2 = .ok c w3 →
      rt.repr f2 w3 = .ok e w4 →
      osErrorStr rt self w = .ok (.str s!"[Errno {a}] {b}: {c} -> {e}") w4) ∧
    (∀ (fn : Val) (a b c : String) (w1 w2 w3 : World),
      memGet d "filename" = some fn → memGet d "filename2" = none →
      rt.str eno w = .ok a w1 → rt.str se w1 = .ok b w2 → rt.repr fn w2 = .ok c w3 →
      osErrorStr rt self w = .ok (.str s!"[Errno {a}] {b}: {c}") w3) ∧
    (∀ (fn : Val) (er : PyErr) (w1 : World),
      memGet d "filename" = some fn → rt.str eno w = .err er w1 →
      osErrorStr rt self w = .err er w1) ∧
    (∀ (x y : Val) (a b : String) (w1 w2 : World),
      memGet d "filename" = none → memGet d "errno" = some x → memGet d "strerror" = some y →
      rt.str x w = .ok a w1 → rt.str y w1 = .ok b w2 →
      osErrorStr rt self w = .ok (.str s!"[Errno {a}] {b}") w2) ∧
    (memGet d "filename" = none → (memGet d "errno" = none ∨ memGet d "strerror" = none) →
      osErrorStr rt self w = baseExceptionStr rt self w)

theorem osErrorStrFormats_proven : OsErrorStrFormats := by
  intro rt self w d eno se
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro fn f2 a b c e w1 w2 w3 w4 hf hf2 h1 h2 h3 h4
    simp only [osErrorStr, M.bind_app, getW_app]
    simp only [d] at hf hf2
    simp [hf, hf2, eno, se, d] at h1 h2 h3 h4 ⊢
    simp [h1, h2, h3, h4]
  · intro fn a b c w1 w2 w3 hf hf2 h1 h2 h3
    simp only [osErrorStr, M.bind_app, getW_app]
    simp only [d] at hf hf2
    simp [hf, hf2, eno, se, d] at h1 h2 h3 ⊢
    simp [h1, h2, h3]
  · intro fn er w1 hf h1
    simp only [osErrorStr, M.bind_app, getW_app]
    simp only [d] at hf
    simp [hf, eno, d] at h1 ⊢
    simp [h1]
  · intro x y a b w1 w2 hf hx hy h1 h2
    simp only [osErrorStr, M.bind_app, getW_app]
    simp only [d] at hf hx hy
    simp [hf, hx, hy, h1, h2]
  · intro hf hn
    simp only [d] at hf hn
    simp only [osErrorStr, M.bind_app, getW_app, hf]
    rcases hn with hn | hn <;> simp [hn]

/-! ## The C version, with reference counts -/

namespace OsStrC

/-- What a conversion of `a` returns when the method runs nothing: `none` for a freed object. -/
def methRes (str : Bool) (s : St) (a : Nat) : Option (Option String) :=
  if a == 0 then some (some "None") else (find s a).map fun o => (if str then o.str else o.repr).result

def asCR (r : Option String) (s : St) : CR String :=
  match r with
  | some x => .ok x s
  | none => .raise s

/-- Every `__str__` and `__repr__` on the heap assigns nothing. -/
def pureSt (s : St) : Bool := s.objs.all fun p => p.2.str.acts.isEmpty && p.2.repr.acts.isEmpty

theorem inc_dec_objs (a : Nat) (objs : List (Nat × CObj)) (h : ∀ p ∈ objs, 1 ≤ p.2.rc) :
    (objs.filterMap (stepAt a incO)).filterMap (stepAt a decO) = objs := by
  induction objs with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨k, ⟨rc, st, rp⟩⟩ := p
    have hp : 1 ≤ rc := h _ (List.mem_cons_self ..)
    have ih' := ih fun q hq => h q (List.mem_cons_of_mem _ hq)
    by_cases ha : k = a
    · subst ha
      have hn : ¬ (rc + 1 ≤ 1) := by omega
      simp [List.filterMap_cons, stepAt, incO, decO, hn, ih']
    · have hb : (k == a) = false := by simpa using ha
      simp [List.filterMap_cons, stepAt, hb, ih']

theorem decref_incref (a : Nat) (s : St) (h : ∀ p ∈ s.objs, 1 ≤ p.2.rc) :
    decref a (incref a s) = s := by
  unfold decref incref
  by_cases ha : a == 0
  · simp [ha]
  · simp only [ha, Bool.false_eq_true, if_false, mapObj, inc_dec_objs a s.objs h]

theorem wf_rc {s : St} (h : wf s = true) : ∀ p ∈ s.objs, 1 ≤ p.2.rc := by
  intro p hp
  simp only [wf, Bool.and_eq_true, List.all_eq_true] at h
  have := h.1.2 p hp
  simp at this
  exact this.2

theorem find_mem {s : St} {a : Nat} {o : CObj} (h : find s a = some o) : (a, o) ∈ s.objs := by
  simp only [find, Option.map_eq_some_iff] at h
  obtain ⟨p, hp, rfl⟩ := h
  have hm := List.mem_of_find?_eq_some hp
  have hk := List.find?_some hp
  simp at hk
  rw [← hk]
  exact hm

theorem conv_pure {s : St} {str : Bool} {a : Nat} {r : Option String} (hw : wf s = true)
    (hp : pureSt s = true) (hr : methRes str s a = some r) : conv str a s = asCR r s := by
  unfold methRes at hr
  unfold conv
  by_cases ha : a == 0
  · simp [ha] at hr
    subst hr
    simp [ha, asCR]
  · simp only [ha, if_false, Bool.false_eq_true] at hr ⊢
    cases hf : find s a with
    | none => simp [hf] at hr
    | some o =>
      simp only [hf, Option.map_some, Option.some.injEq] at hr
      have hm := find_mem hf
      simp only [pureSt, List.all_eq_true] at hp
      have hpo := hp _ hm
      simp only [Bool.and_eq_true, List.isEmpty_iff] at hpo
      have hacts : (if str = true then o.str else o.repr).acts = [] := by
        cases str <;> simp [hpo.1, hpo.2]
      simp only [hacts, List.foldl_nil, decref_incref a s (wf_rc hw)]
      rw [hr]
      cases r <;> rfl

/-- **The four branches of 3.15.2's `OSError_str`.** In a reachable state where no `__str__`
or `__repr__` assigns a member, the result is `[Errno e] s: f -> f2` with both filenames,
`[Errno e] s: f` with only the first, `[Errno e] s` with no filename but `errno` and
`strerror`, and `BaseException_str` otherwise; a `str(errno)` that raises is the result. The
hypotheses are the reachability invariant `wf` and the case the statement is about (pure
methods): the next statement is about the methods that are not. -/
def OsErrorStrBranches : Prop :=
  ∀ s : St, wf s = true → pureSt s = true →
    (∀ fn f2 a b c d, s.filename = some fn → s.filename2 = some f2 →
      methRes true s (orNoneC s.errno) = some (some a) →
      methRes true s (orNoneC s.strerror) = some (some b) →
      methRes false s fn = some (some c) → methRes false s f2 = some (some d) →
      osErrorStrC s = .ok s!"[Errno {a}] {b}: {c} -> {d}" s) ∧
    (∀ fn a b c, s.filename = some fn → s.filename2 = none →
      methRes true s (orNoneC s.errno) = some (some a) →
      methRes true s (orNoneC s.strerror) = some (some b) →
      methRes false s fn = some (some c) →
      osErrorStrC s = .ok s!"[Errno {a}] {b}: {c}" s) ∧
    (∀ fn, s.filename = some fn → methRes true s (orNoneC s.errno) = some none →
      osErrorStrC s = .raise s) ∧
    (∀ x y a b, s.filename = none → s.errno = some x → s.strerror = some y →
      methRes true s x = some (some a) → methRes true s y = some (some b) →
      osErrorStrC s = .ok s!"[Errno {a}] {b}" s) ∧
    (s.filename = none → (s.errno = none ∨ s.strerror = none) → osErrorStrC s = baseStr s)

theorem osErrorStrBranches_proven : OsErrorStrBranches := by
  intro s hw hp
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro fn f2 a b c d hf hf2 h1 h2 h3 h4
    simp only [osErrorStrC, hf, hf2, conv_pure hw hp h1, asCR, CR.bind, conv_pure hw hp h2,
      conv_pure hw hp h3, conv_pure hw hp h4]
  · intro fn a b c hf hf2 h1 h2 h3
    simp only [osErrorStrC, hf, hf2, conv_pure hw hp h1, asCR, CR.bind, conv_pure hw hp h2,
      conv_pure hw hp h3]
  · intro fn hf h1
    unfold osErrorStrC
    rw [hf]
    cases hf2 : s.filename2 <;> simp only [conv_pure hw hp h1, asCR, CR.bind]
  · intro x y a b hf hx hy h1 h2
    simp only [osErrorStrC, hf, hx, hy, conv_pure hw hp h1, asCR, CR.bind, conv_pure hw hp h2]
  · intro hf hn
    unfold osErrorStrC
    rw [hf]
    rcases hn with hn | hn <;> simp [hn]

/-- **`OSError_str` does not crash**: from every reachable state, whatever the `__str__` and
`__repr__` of the members do among the member assignments of `Act`, no conversion reads a freed
object. FALSE on 3.15.2: the members are borrowed (`:2372-2388`), so an `errno` whose
`__str__` sets `e.filename = None` frees the filename object, and the `%R` that follows reads
it. -/
def OsErrorStrNoCrash : Prop :=
  ∀ s : St, wf s = true → (osErrorStrC s).isUb = false

/-- `e = OSError(Errno(), "s", FN())` after `del FN`: `errno` is object 1, held by the member
and the args tuple, whose `__str__` runs `e.filename = None` and returns `"1"`; `strerror` is
the str `"s"`; `filename` is the `FN()` instance, held only by the member (`oserror_init` cut
args to two, `:2153-2162`). The reproducer of `typeobj-exc-oserror-str-borrowed-free`. -/
def uafState : St :=
  { objs := [(1, ⟨2, { acts := [.setNone .filename], result := some "1" }, { result := some "e" }⟩),
             (2, ⟨2, { result := some "s" }, { result := some "'s'" }⟩),
             (3, ⟨1, { result := some "fn" }, { result := some "fn" }⟩)]
    errno := some 1, strerror := some 2, filename := some 3, args := [1, 2] }

theorem uafState_wf : wf uafState = true := by decide +kernel

theorem uafState_ub : (osErrorStrC uafState).isUb = true := by decide +kernel

theorem osErrorStrNoCrash_refuted : ¬OsErrorStrNoCrash := by
  intro h
  have := h uafState uafState_wf
  rw [uafState_ub] at this
  exact Bool.noConfusion this

/-- **The fix removes this crash.** With the strong references of gh-160822, the same state
formats as `[Errno 1] s: fn`, which is what main prints for the reproducer. -/
def OsErrorStrFixedOnUaf : Prop :=
  ∃ s', osErrorStrFixed uafState = .ok "[Errno 1] s: fn" s'

theorem osErrorStrFixedOnUaf_proven : OsErrorStrFixedOnUaf := ⟨_, rfl⟩

/-- **The fixed `OSError_str` never reads a freed object**, from every reachable state and for
every `Act`-method. Open: it needs an invariant that the counts cover the members, the args and
the pinned references through every `runAct`, which is not written yet. -/
def OsErrorStrFixedNoCrash : Prop :=
  ∀ s : St, wf s = true → (osErrorStrFixed s).isUb = false

/-! ### Proof of `OsErrorStrFixedNoCrash` -/

private theorem mem_keys_of_mem_stepAt {a : Nat} {f : CObj → Option CObj}
    {objs : List (Nat × CObj)} {q : Nat × CObj}
    (hq : q ∈ objs.filterMap (stepAt a f)) :
    (q ∈ objs ∧ q.1 ≠ a) ∨ (∃ o, (a, o) ∈ objs ∧ q.1 = a ∧ f o = some q.2) := by
  simp only [List.mem_filterMap, stepAt] at hq
  obtain ⟨p, hp, hfp⟩ := hq
  by_cases hpa : p.1 = a
  · subst hpa
    simp only [beq_self_eq_true, ite_true, Option.map_eq_some_iff] at hfp
    obtain ⟨o', hfo', rfl⟩ := hfp
    exact Or.inr ⟨p.2, hp, rfl, hfo'⟩
  · have hb : (p.1 == a) = false := by simpa using hpa
    simp only [hb, Bool.false_eq_true, ite_false, Option.some.injEq] at hfp
    subst hfp
    exact Or.inl ⟨hp, hpa⟩

private theorem mem_keys_filterMap_stepAt {a : Nat} {f : CObj → Option CObj}
    {objs : List (Nat × CObj)} {k : Nat}
    (hk : k ∈ (objs.filterMap (stepAt a f)).map (·.1)) :
    k ∈ objs.map (·.1) := by
  simp only [List.mem_map] at hk ⊢
  obtain ⟨q, hq, rfl⟩ := hk
  rcases mem_keys_of_mem_stepAt hq with ⟨hmem, _⟩ | ⟨o, hmem, hqa, _⟩
  · exact ⟨q, hmem, rfl⟩
  · exact ⟨(a, o), hmem, hqa.symm⟩

private theorem nodup_keys_filterMap_stepAt {a : Nat} {f : CObj → Option CObj}
    {objs : List (Nat × CObj)} (hnd : (objs.map (·.1)).Nodup) :
    ((objs.filterMap (stepAt a f)).map (·.1)).Nodup := by
  induction objs with
  | nil => simp
  | cons p ps ih =>
    simp only [List.map_cons, List.nodup_cons] at hnd
    have ih' := ih hnd.2
    simp only [List.filterMap_cons, stepAt]
    by_cases hpa : p.1 = a
    · subst hpa
      simp only [beq_self_eq_true, ite_true]
      cases hfp : f p.2 with
      | none => exact ih'
      | some o' =>
        simp only [Option.map_some, List.map_cons, List.nodup_cons]
        exact ⟨fun h => hnd.1 (mem_keys_filterMap_stepAt h), ih'⟩
    · have hb : (p.1 == a) = false := by simpa using hpa
      simp only [hb, Bool.false_eq_true, ite_false, List.map_cons, List.nodup_cons]
      exact ⟨fun h => hnd.1 (mem_keys_filterMap_stepAt h), ih'⟩

private theorem find_none_of_not_mem_keys {objs : List (Nat × CObj)} {a : Nat}
    (h : a ∉ objs.map (·.1)) : objs.find? (·.1 == a) = none := by
  induction objs with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.map_cons, List.mem_cons, not_or] at h
    have hb : (p.1 == a) = false := beq_false_of_ne (Ne.symm h.1)
    simp only [List.find?_cons, hb, ih h.2]

private theorem find_stepAt_ne {a k : Nat} {f : CObj → Option CObj}
    {objs : List (Nat × CObj)} (hne : k ≠ a) :
    ((objs.filterMap (stepAt a f)).find? (·.1 == k)).map (·.2) =
    (objs.find? (·.1 == k)).map (·.2) := by
  induction objs with
  | nil => rfl
  | cons p ps ih =>
    simp only [List.filterMap_cons, stepAt]
    by_cases hpa : p.1 = a
    · subst hpa
      have hbk : (p.1 == k) = false := beq_false_of_ne (Ne.symm hne)
      simp only [beq_self_eq_true, ite_true, List.find?_cons, hbk]
      cases f p.2 with
      | none => exact ih
      | some o' => simp only [Option.map_some, List.find?_cons, hbk]; exact ih
    · have hb : (p.1 == a) = false := beq_false_of_ne hpa
      simp only [hb, Bool.false_eq_true, ite_false, List.find?_cons]
      by_cases hpk : p.1 = k
      · subst hpk; simp
      · have hbk : (p.1 == k) = false := beq_false_of_ne hpk
        simp only [hbk]; exact ih

private theorem find_stepAt_eq {a : Nat} {f : CObj → Option CObj}
    {objs : List (Nat × CObj)} (hnd : (objs.map (·.1)).Nodup)
    {o : CObj} (hf : (objs.find? (·.1 == a)).map (·.2) = some o) :
    ((objs.filterMap (stepAt a f)).find? (·.1 == a)).map (·.2) = f o := by
  induction objs with
  | nil => simp at hf
  | cons p ps ih =>
    simp only [List.map_cons, List.nodup_cons] at hnd
    simp only [List.filterMap_cons, stepAt]
    by_cases hpa : p.1 = a
    · subst hpa
      simp only [List.find?_cons, beq_self_eq_true, Option.map_some, Option.some.injEq] at hf
      subst hf
      simp only [beq_self_eq_true, ite_true]
      cases hfo : f p.2 with
      | none =>
        have hnot : p.1 ∉ (ps.filterMap (stepAt p.1 f)).map (·.1) :=
          fun h => hnd.1 (mem_keys_filterMap_stepAt h)
        simp [find_none_of_not_mem_keys hnot]
      | some o' => simp
    · have hb : (p.1 == a) = false := beq_false_of_ne hpa
      simp only [hb, Bool.false_eq_true, ite_false, List.find?_cons] at hf ⊢
      exact ih hnd.2 hf

/-- Generalized well-formedness invariant with externally pinned references `pins`. -/
private def wfP (pins : List Nat) (s : St) : Prop :=
  (s.objs.map (·.1)).Nodup ∧
  (∀ p ∈ s.objs, p.1 ≠ 0 ∧ 1 ≤ p.2.rc) ∧
  (∀ a ∈ holders s ++ pins, a = 0 ∨ ∃ o, find s a = some o ∧ (holders s ++ pins).count a ≤ o.rc)

private theorem wfP_of_wf {s : St} (h : wf s = true) : wfP [] s := by
  simp only [wf, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, bne_iff_ne, ne_eq] at h
  refine ⟨h.1.1, fun p hp => h.1.2 p hp, ?_⟩
  intro a ha
  rw [List.append_nil] at ha ⊢
  have hspec := h.2 a ha
  cases hb : a == 0 with
  | true =>
    simp at hb
    exact Or.inl hb
  | false =>
    simp only [hb, Bool.false_or] at hspec
    cases hf : find s a with
    | none => simp [hf] at hspec
    | some o =>
      simp only [hf, decide_eq_true_eq] at hspec
      exact Or.inr ⟨o, rfl, hspec⟩

private theorem wfP_mono {pins pins' : List Nat} {s s' : St}
    (hobjs : s'.objs = s.objs)
    (hcnt : ∀ z, z ≠ 0 → (holders s' ++ pins').count z ≤ (holders s ++ pins).count z)
    (hw : wfP pins s) : wfP pins' s' := by
  obtain ⟨hnd, hrc, hhold⟩ := hw
  refine ⟨hobjs ▸ hnd, hobjs ▸ hrc, ?_⟩
  intro a ha
  by_cases ha0 : a = 0
  · exact Or.inl ha0
  · have h1 : 1 ≤ (holders s' ++ pins').count a := List.count_pos_iff.mpr ha
    have h2 : (holders s' ++ pins').count a ≤ (holders s ++ pins).count a := hcnt a ha0
    have ham : a ∈ holders s ++ pins := List.count_pos_iff.mp (by omega)
    rcases hhold a ham with rfl | ⟨o, hf, hle⟩
    · exact absurd rfl ha0
    · refine Or.inr ⟨o, ?_, by omega⟩
      simp only [find, hobjs]
      exact hf

private theorem wfP_incref {pins : List Nat} {s : St} {a : Nat}
    (hw : wfP pins s) (ha : a = 0 ∨ ∃ o, find s a = some o) :
    wfP (a :: pins) (incref a s) := by
  by_cases ha0 : a = 0
  · subst ha0
    simp only [incref, beq_self_eq_true, ite_true]
    exact wfP_mono rfl (fun z hz => by
      simp [List.count_append, Ne.symm hz]) hw
  · have hba : (a == 0) = false := beq_false_of_ne ha0
    simp only [incref, hba, Bool.false_eq_true, ite_false]
    obtain ⟨hnd, hrc, hhold⟩ := hw
    rcases ha with rfl | ⟨oa, hfa⟩
    · exact absurd rfl ha0
    have hmem_a : (a, oa) ∈ s.objs := find_mem hfa
    have hholders : holders (mapObj s a incO) = holders s := rfl
    refine ⟨nodup_keys_filterMap_stepAt hnd, ?_, ?_⟩
    · intro q hq
      rcases mem_keys_of_mem_stepAt hq with ⟨hmem, _⟩ | ⟨o, hmem, hqa, hfo⟩
      · exact hrc q hmem
      · simp only [incO, Option.some.injEq] at hfo
        refine ⟨hqa ▸ ha0, ?_⟩
        rw [← hfo]
        exact Nat.le_trans (hrc (a, o) hmem).2 (Nat.le_succ _)
    · intro k hk
      rw [hholders] at hk ⊢
      by_cases hk0 : k = 0
      · exact Or.inl hk0
      · by_cases hka : k = a
        · subst hka
          have hfe : find (mapObj s k incO) k = some { oa with rc := oa.rc + 1 } := by
            simp only [find, mapObj]
            exact find_stepAt_eq hnd hfa
          refine Or.inr ⟨{ oa with rc := oa.rc + 1 }, hfe, ?_⟩
          have hcnt : (holders s ++ k :: pins).count k = (holders s ++ pins).count k + 1 := by
            simp [List.count_append]; omega
          by_cases hprev : k ∈ holders s ++ pins
          · rcases hhold k hprev with rfl | ⟨o', hfo', hle'⟩
            · exact absurd rfl hk0
            · have : o' = oa := by rw [hfa] at hfo'; exact Option.some.inj hfo'.symm
              subst this
              dsimp only
              omega
          · have hz : (holders s ++ pins).count k = 0 := List.count_eq_zero.mpr hprev
            have hroa : 1 ≤ oa.rc := (hrc (k, oa) hmem_a).2
            dsimp only
            omega
        · have hmem_prev : k ∈ holders s ++ pins := by
            simp only [List.mem_append, List.mem_cons] at hk ⊢
            rcases hk with hk | rfl | hk
            · exact Or.inl hk
            · exact absurd rfl hka
            · exact Or.inr hk
          rcases hhold k hmem_prev with rfl | ⟨o', hfo', hle'⟩
          · exact absurd rfl hk0
          · have hfe : find (mapObj s a incO) k = some o' := by
              show ((s.objs.filterMap (stepAt a incO)).find? (·.1 == k)).map (·.2) = some o'
              rw [find_stepAt_ne hka]
              exact hfo'
            have hcnt : (holders s ++ a :: pins).count k = (holders s ++ pins).count k := by
              simp [List.count_append, Ne.symm hka]
            exact Or.inr ⟨o', hfe, by omega⟩

private theorem find_incref_isSome {s : St} {a k : Nat} {o : CObj}
    (hnd : (s.objs.map (·.1)).Nodup) (h : find s k = some o) :
    ∃ o', find (incref a s) k = some o' := by
  by_cases ha0 : a = 0
  · subst ha0; exact ⟨o, by simpa [incref] using h⟩
  · have hba : (a == 0) = false := beq_false_of_ne ha0
    simp only [incref, hba, Bool.false_eq_true, ite_false]
    by_cases hka : k = a
    · subst hka
      refine ⟨{ o with rc := o.rc + 1 }, ?_⟩
      simp only [find, mapObj]
      exact find_stepAt_eq hnd h
    · refine ⟨o, ?_⟩
      show ((s.objs.filterMap (stepAt a incO)).find? (·.1 == k)).map (·.2) = some o
      rw [find_stepAt_ne hka]
      exact h

private theorem wfP_decref {pins : List Nat} {s : St} {a : Nat}
    (hw : wfP (a :: pins) s) : wfP pins (decref a s) := by
  by_cases ha0 : a = 0
  · subst ha0
    simp only [decref, beq_self_eq_true, ite_true]
    exact wfP_mono rfl (fun z hz => by
      simp [List.count_append, Ne.symm hz]) hw
  · have hba : (a == 0) = false := beq_false_of_ne ha0
    simp only [decref, hba, Bool.false_eq_true, ite_false]
    obtain ⟨hnd, hrc, hhold⟩ := hw
    have hholders : holders (mapObj s a decO) = holders s := rfl
    have hmem_a : a ∈ holders s ++ a :: pins := by simp
    rcases hhold a hmem_a with rfl | ⟨oa, hfa, hlea⟩
    · exact absurd rfl ha0
    refine ⟨nodup_keys_filterMap_stepAt hnd, ?_, ?_⟩
    · intro q hq
      rcases mem_keys_of_mem_stepAt hq with ⟨hmem, _⟩ | ⟨o, hmem, hqa, hfo⟩
      · exact hrc q hmem
      · simp only [decO] at hfo
        split at hfo
        · simp at hfo
        · rename_i hgt
          simp only [Option.some.injEq] at hfo
          refine ⟨hqa ▸ ha0, ?_⟩
          rw [← hfo]; dsimp only; omega
    · intro k hk
      rw [hholders] at hk ⊢
      by_cases hk0 : k = 0
      · exact Or.inl hk0
      · by_cases hka : k = a
        · subst hka
          have hcnt : (holders s ++ k :: pins).count k = (holders s ++ pins).count k + 1 := by
            simp [List.count_append]; omega
          have hpos : 1 ≤ (holders s ++ pins).count k := List.count_pos_iff.mpr hk
          have hgt : ¬ (oa.rc ≤ 1) := by omega
          have hfe : find (mapObj s k decO) k = some { oa with rc := oa.rc - 1 } := by
            simp only [find, mapObj]
            have := find_stepAt_eq (f := decO) hnd hfa
            simp only [decO, hgt, ite_false] at this
            exact this
          exact Or.inr ⟨{ oa with rc := oa.rc - 1 }, hfe, by dsimp only; omega⟩
        · have hmem_prev : k ∈ holders s ++ a :: pins := by
            simp only [List.mem_append, List.mem_cons] at hk ⊢
            rcases hk with hk | hk
            · exact Or.inl hk
            · exact Or.inr (Or.inr hk)
          rcases hhold k hmem_prev with rfl | ⟨o', hfo', hle'⟩
          · exact absurd rfl hk0
          · have hfe : find (mapObj s a decO) k = some o' := by
              show ((s.objs.filterMap (stepAt a decO)).find? (·.1 == k)).map (·.2) = some o'
              rw [find_stepAt_ne hka]
              exact hfo'
            have hcnt : (holders s ++ a :: pins).count k = (holders s ++ pins).count k := by
              simp [List.count_append, Ne.symm hka]
            exact Or.inr ⟨o', hfe, by omega⟩

private theorem count_filterMap_four (a b c d : Option Nat) (z : Nat) :
    ([a, b, c, d].filterMap id).count z =
    (if a = some z then 1 else 0) + (if b = some z then 1 else 0) +
    (if c = some z then 1 else 0) + (if d = some z then 1 else 0) := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [List.count_cons, beq_iff_eq] <;> split <;> omega

private theorem wfP_setMem_clear {pins : List Nat} {s : St} {m : Mem} {v : Option Nat}
    (hv : v = none ∨ v = some 0) (hw : wfP pins s) :
    wfP pins (setMem s m v) := by
  have hvz : ∀ z, z ≠ 0 → v ≠ some z := by
    intro z hz h; rcases hv with rfl | rfl <;> simp at h; exact hz h.symm
  unfold setMem
  dsimp only
  cases hold : getMem s m with
  | none =>
    refine wfP_mono (by cases m <;> rfl) (fun z hz => ?_) hw
    have hv' := hvz z hz
    cases m <;> simp [getMem, putMem, holders, List.count_append, count_filterMap_four, hv'] at hold ⊢ <;>
      simp [hold]
  | some x =>
    have hw' : wfP (x :: pins) (putMem s v m) := by
      refine wfP_mono (by cases m <;> rfl) (fun z hz => ?_) hw
      have hv' := hvz z hz
      cases m <;> simp [getMem, putMem, holders, List.count_append, count_filterMap_four,
        List.count_cons, beq_iff_eq, hv'] at hold ⊢ <;>
        simp [hold] <;> split <;> omega
    exact wfP_decref hw'

private theorem wfP_runAct {pins : List Nat} {s : St} (act : Act) (hw : wfP pins s) :
    wfP pins (runAct s act) := by
  cases act with
  | setNone m => exact wfP_setMem_clear (Or.inr rfl) hw
  | del m => exact wfP_setMem_clear (Or.inl rfl) hw

private theorem decref_args (x : Nat) (t : St) : (decref x t).args = t.args := by
  unfold decref; split <;> rfl

private theorem incref_args (x : Nat) (t : St) : (incref x t).args = t.args := by
  unfold incref; split <;> rfl

private theorem runAct_args (s : St) (act : Act) : (runAct s act).args = s.args := by
  have hput : ∀ (t : St) (v : Option Nat) (m : Mem), (putMem t v m).args = t.args := by
    intro t v m; cases m <;> rfl
  cases act with
  | setNone m =>
    simp only [runAct, setMem]
    cases getMem s m with
    | none => exact hput s (some 0) m
    | some o => rw [decref_args, hput]
  | del m =>
    simp only [runAct, setMem]
    cases getMem s m with
    | none => exact hput s none m
    | some o => rw [decref_args, hput]

private theorem wfP_foldl_runAct {pins : List Nat} (acts : List Act) {s : St}
    (hw : wfP pins s) :
    wfP pins (acts.foldl runAct s) ∧ (acts.foldl runAct s).args = s.args := by
  induction acts generalizing s with
  | nil => exact ⟨hw, rfl⟩
  | cons a rest ih =>
    obtain ⟨hw', hargs'⟩ := ih (wfP_runAct a hw)
    exact ⟨hw', hargs'.trans (runAct_args s a)⟩

private def CR.allOk {α : Type} (P : St → Prop) : CR α → Prop
  | .ok _ s => P s
  | .raise s => P s
  | .ub _ _ => False

private theorem CR.allOk_bind {α β : Type} {P : St → Prop} {r : CR α} {f : α → St → CR β}
    (hr : r.allOk P) (hf : ∀ a s, P s → (f a s).allOk P) : (r.bind f).allOk P := by
  cases r with
  | ok a s => exact hf a s hr
  | raise s => exact hr
  | ub _ _ => exact hr

private theorem CR.allOk_mono {α : Type} {P Q : St → Prop} {r : CR α}
    (hPQ : ∀ s, P s → Q s) (hr : r.allOk P) : r.allOk Q := by
  cases r with
  | ok _ s => exact hPQ s hr
  | raise s => exact hPQ s hr
  | ub _ _ => exact hr

private theorem conv_allOk {str : Bool} {a : Nat} {pins : List Nat} {s : St}
    (hw : wfP pins s) (ha : a = 0 ∨ a ∈ holders s ++ pins) :
    (conv str a s).allOk (fun s' => wfP pins s' ∧ s'.args = s.args) := by
  unfold conv
  by_cases ha0 : a = 0
  · subst ha0; exact ⟨hw, rfl⟩
  · have hba : (a == 0) = false := beq_false_of_ne ha0
    simp only [hba, Bool.false_eq_true, ite_false]
    rcases ha with rfl | ham
    · exact absurd rfl ha0
    rcases hw.2.2 a ham with rfl | ⟨o, hfa, _⟩
    · exact absurd rfl ha0
    simp only [hfa]
    have h1 : wfP (a :: pins) (incref a s) := wfP_incref hw (Or.inr ⟨o, hfa⟩)
    obtain ⟨h2, hargs⟩ := wfP_foldl_runAct (if str = true then o.str else o.repr).acts h1
    have h3 : wfP pins (decref a ((if str = true then o.str else o.repr).acts.foldl runAct (incref a s))) :=
      wfP_decref h2
    have hargs' : (decref a ((if str = true then o.str else o.repr).acts.foldl runAct (incref a s))).args = s.args := by
      rw [decref_args, hargs, incref_args]
    cases (if str = true then o.str else o.repr).result <;> exact ⟨h3, hargs'⟩

private theorem reprItems_allOk {xs : List Nat} {pins : List Nat} {s : St}
    (hw : wfP pins s) (hxs : ∀ a ∈ xs, a ∈ s.args) :
    (reprItems xs s).allOk (fun s' => wfP pins s' ∧ s'.args = s.args) := by
  induction xs generalizing s with
  | nil => exact ⟨hw, rfl⟩
  | cons a rest ih =>
    unfold reprItems
    have ha : a ∈ holders s ++ pins := by
      simp [holders, hxs a (List.mem_cons_self ..)]
    apply CR.allOk_bind (conv_allOk hw (Or.inr ha))
    intro r s1 hs1
    have hrest : ∀ b ∈ rest, b ∈ s1.args := fun b hb =>
      hs1.2 ▸ hxs b (List.mem_cons_of_mem _ hb)
    have h2 := ih hs1.1 hrest
    apply CR.allOk_bind (CR.allOk_mono (fun s' hs' => ⟨hs'.1, hs'.2.trans hs1.2⟩) h2)
    intro rs s2 hs2
    exact hs2

private theorem baseStr_allOk {pins : List Nat} {s : St} (hw : wfP pins s) :
    (baseStr s).allOk (wfP pins) := by
  unfold baseStr
  cases hargs : s.args with
  | nil => exact hw
  | cons x rest =>
    cases rest with
    | nil =>
      have hx : x ∈ holders s ++ pins := by simp [holders, hargs]
      exact CR.allOk_mono (fun _ h => h.1) (conv_allOk hw (Or.inr hx))
    | cons y ys =>
      have hxs : ∀ a ∈ x :: y :: ys, a ∈ s.args := by simp [hargs]
      apply CR.allOk_bind (CR.allOk_mono (fun _ h => h.1) (reprItems_allOk hw hxs))
      intro rs s' hs'
      exact hs'

private theorem orNoneC_mem {pins : List Nat} {o : Option Nat}
    (h : ∀ a, o = some a → a ∈ pins) :
    orNoneC o = 0 ∨ orNoneC o ∈ pins := by
  cases o with
  | none => exact Or.inl rfl
  | some a => exact Or.inr (h a rfl)

private theorem osErrorStrC_allOk {pins : List Nat} {s : St}
    (hw : wfP pins s)
    (hmem : ∀ a ∈ [s.errno, s.strerror, s.filename, s.filename2].filterMap id, a ∈ pins) :
    (osErrorStrC s).allOk (wfP pins) := by
  have hconv : ∀ (str : Bool) (a : Nat) (t : St), wfP pins t → (a = 0 ∨ a ∈ pins) →
      (conv str a t).allOk (wfP pins) := fun str a t ht ha =>
    CR.allOk_mono (fun _ h => h.1)
      (conv_allOk ht (ha.imp id fun h => List.mem_append_right _ h))
  have heno : orNoneC s.errno = 0 ∨ orNoneC s.errno ∈ pins :=
    orNoneC_mem fun a h => hmem a (by simp [h])
  have hse : orNoneC s.strerror = 0 ∨ orNoneC s.strerror ∈ pins :=
    orNoneC_mem fun a h => hmem a (by simp [h])
  unfold osErrorStrC
  cases hf : s.filename with
  | some fn =>
    have hfn : fn ∈ pins := hmem fn (by simp [hf])
    cases hf2 : s.filename2 with
    | some f2 =>
      have hf2m : f2 ∈ pins := hmem f2 (by simp [hf2])
      exact CR.allOk_bind (hconv true _ s hw heno) fun _ s1 hs1 =>
        CR.allOk_bind (hconv true _ s1 hs1 hse) fun _ s2 hs2 =>
        CR.allOk_bind (hconv false fn s2 hs2 (Or.inr hfn)) fun _ s3 hs3 =>
        CR.allOk_bind (hconv false f2 s3 hs3 (Or.inr hf2m)) fun _ s4 hs4 => hs4
    | none =>
      exact CR.allOk_bind (hconv true _ s hw heno) fun _ s1 hs1 =>
        CR.allOk_bind (hconv true _ s1 hs1 hse) fun _ s2 hs2 =>
        CR.allOk_bind (hconv false fn s2 hs2 (Or.inr hfn)) fun _ s3 hs3 => hs3
  | none =>
    cases he : s.errno with
    | none => exact baseStr_allOk hw
    | some x =>
      cases hs : s.strerror with
      | none => exact baseStr_allOk hw
      | some y =>
        have hxm : x ∈ pins := hmem x (by simp [he])
        have hym : y ∈ pins := hmem y (by simp [hs])
        exact CR.allOk_bind (hconv true x s hw (Or.inr hxm)) fun _ s1 hs1 =>
          CR.allOk_bind (hconv true y s1 hs1 (Or.inr hym)) fun _ s2 hs2 => hs2

private theorem foldl_incref_wfP (xs pins : List Nat) (s : St)
    (hw : wfP pins s)
    (hx : ∀ a ∈ xs, a = 0 ∨ ∃ o, find s a = some o) :
    wfP (xs ++ pins) (xs.foldl (fun s a => incref a s) s) := by
  induction xs generalizing pins s with
  | nil => exact hw
  | cons x rest ih =>
    have hx0 := hx x (List.mem_cons_self ..)
    have h1 : wfP (x :: pins) (incref x s) := wfP_incref hw hx0
    have hrest : ∀ a ∈ rest, a = 0 ∨ ∃ o, find (incref x s) a = some o := by
      intro a ha
      rcases hx a (List.mem_cons_of_mem _ ha) with rfl | ⟨o, hfo⟩
      · exact Or.inl rfl
      · exact Or.inr (find_incref_isSome hw.1 hfo)
    have h2 := ih (x :: pins) (incref x s) h1 hrest
    exact wfP_mono rfl (fun z _ => by
      simp [List.count_append, List.count_cons]; omega) h2

private theorem foldl_incref_mems (xs : List Nat) (s : St) :
    let s' := xs.foldl (fun s a => incref a s) s
    s'.errno = s.errno ∧ s'.strerror = s.strerror ∧
    s'.filename = s.filename ∧ s'.filename2 = s.filename2 := by
  induction xs generalizing s with
  | nil => exact ⟨rfl, rfl, rfl, rfl⟩
  | cons x rest ih =>
    have hi : ∀ (a : Nat) (t : St),
        (incref a t).errno = t.errno ∧ (incref a t).strerror = t.strerror ∧
        (incref a t).filename = t.filename ∧ (incref a t).filename2 = t.filename2 := by
      intro a t; unfold incref; split <;> exact ⟨rfl, rfl, rfl, rfl⟩
    obtain ⟨h1, h2, h3, h4⟩ := ih (incref x s)
    obtain ⟨i1, i2, i3, i4⟩ := hi x s
    exact ⟨h1.trans i1, h2.trans i2, h3.trans i3, h4.trans i4⟩

theorem osErrorStrFixedNoCrash_proven : OsErrorStrFixedNoCrash := by
  intro s hw
  let held := [s.errno, s.strerror, s.filename, s.filename2].filterMap id
  have hwf : wfP [] s := wfP_of_wf hw
  have hheld : ∀ a ∈ held, a = 0 ∨ ∃ o, find s a = some o := by
    intro a ha
    have hm : a ∈ holders s ++ [] := by simp [holders, held, ha]
    rcases hwf.2.2 a hm with rfl | ⟨o, hfo, _⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨o, hfo⟩
  have hwf' : wfP held (held.foldl (fun s a => incref a s) s) := by
    simpa [List.append_nil] using foldl_incref_wfP held [] s hwf hheld
  obtain ⟨me1, me2, me3, me4⟩ := foldl_incref_mems held s
  have hmem : ∀ a ∈
      [(held.foldl (fun s a => incref a s) s).errno,
       (held.foldl (fun s a => incref a s) s).strerror,
       (held.foldl (fun s a => incref a s) s).filename,
       (held.foldl (fun s a => incref a s) s).filename2].filterMap id, a ∈ held := by
    intro a ha
    rw [me1, me2, me3, me4] at ha
    exact ha
  have hok := osErrorStrC_allOk hwf' hmem
  unfold osErrorStrFixed
  dsimp only
  cases hr : osErrorStrC (held.foldl (fun s a => incref a s) s) with
  | ok _ _ => rfl
  | raise _ => rfl
  | ub _ _ =>
    change (osErrorStrC (held.foldl (fun s a => incref a s) s)).allOk (wfP held) at hok
    rw [hr] at hok
    exact hok.elim

end OsStrC

end PyLean.TypeObj
