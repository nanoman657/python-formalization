import PyLean.CoreLibs.Namespace.Model

/-! Properties of `namespace_repr`. -/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-- The `key=value` items `repr` prints for a dict of atoms whose repr text is `txt n`: `str`
keys that are not empty, in dict order. -/
def reprPairs (txt : Nat → String) (d : Dict Val) : List String :=
  d.filterMap fun p =>
    match p.1, p.2 with
    | .str s, .atom n => if s.length = 0 then none else some (s ++ "=" ++ txt n)
    | _, _ => none

theorem reprLoop_pure (env : ReprEnv) (rec : List Nat → Heap → Nat → List Nat × Heap × Py String)
    (id : Nat) (stack : List Nat) (h : Heap) (txt : Nat → String)
    (hpure : ∀ n, env.atomRepr n h = (h, .ok (txt n)))
    (D : Dict Val) (hD : (h id).dict = D) (l : Dict Val)
    (hl : ∀ p ∈ l, Dict.find? D p.1 = some p.2 ∧ ∃ n, p.2 = .atom n) :
    ∀ acc, reprLoop env rec id stack (Dict.keys l) h acc =
      (stack, h, .ok (acc ++ reprPairs txt l)) := by
  induction l with
  | nil => intro acc; simp [Dict.keys, reprLoop, reprPairs]
  | cons q l' ih =>
    intro acc
    obtain ⟨k, v⟩ := q
    have hq := hl (k, v) (List.mem_cons_self ..)
    have hl' : ∀ p ∈ l', Dict.find? D p.1 = some p.2 ∧ ∃ n, p.2 = .atom n :=
      fun p hp => hl p (List.mem_cons_of_mem _ hp)
    obtain ⟨hf, n, rfl⟩ := hq
    cases k with
    | other m => simp only [Dict.keys, List.map_cons, reprLoop, reprPairs, List.filterMap_cons]
                 exact ih hl' acc
    | str s =>
      by_cases hs : s.length = 0
      · simp only [Dict.keys, List.map_cons, reprLoop, reprPairs, List.filterMap_cons, hs,
          ite_true]
        exact ih hl' acc
      · simp only [Dict.keys, List.map_cons, reprLoop, reprPairs, List.filterMap_cons, hs,
          ite_false, hD, hf, reprVal, hpure]
        have e := ih hl' (acc ++ [s ++ "=" ++ txt n])
        unfold Dict.keys at e
        rw [e]
        simp [reprPairs]

/-- For a namespace that is not being printed, whose dict holds only atoms and whose atoms'
reprs run no side effects and give `txt n`, `repr` is `<name>(k=v, ...)`: the name is `namespace`
for the exact type and `tp_name` for a subclass, the items are the non-empty `str` keys in dict
order, other keys are skipped, and the printing stack is as before. -/
def ReprFormat : Prop :=
  ∀ (env : ReprEnv) (f : Nat) (stack : List Nat) (h : Heap) (id : Nat) (txt : Nat → String),
    Dict.Nodup (h id).dict → id ∉ stack →
    (∀ p ∈ (h id).dict, ∃ n, p.2 = .atom n) →
    (∀ n, env.atomRepr n h = (h, .ok (txt n))) →
    reprNS env (f + 1) stack h id =
      (stack, h, .ok ((h id).name ++ "(" ++ ", ".intercalate (reprPairs txt (h id).dict) ++ ")"))

/-- In a duplicate-free dict, a pair is found by its own key. -/
theorem find?_of_mem_nodup (d : Dict Val) (hd : Dict.Nodup d) (p : Key × Val) (hp : p ∈ d) :
    Dict.find? d p.1 = some p.2 := by
  induction d with
  | nil => simp at hp
  | cons q r ih =>
    obtain ⟨a, b⟩ := q
    obtain ⟨k, v⟩ := p
    simp only [Dict.keys, List.map_cons, Dict.Nodup, List.nodup_cons] at hd
    simp only [List.mem_cons, Prod.mk.injEq] at hp
    rcases hp with ⟨rfl, rfl⟩ | hp
    · simp [Dict.find?]
    · have hne : a ≠ k := fun e => hd.1 (e ▸ List.mem_map_of_mem hp)
      simp only [Dict.find?, hne, ite_false]
      exact ih hd.2 hp

theorem reprFormat_proven : ReprFormat := by
  intro env f stack h id txt hnd hid hatoms hpure
  simp only [reprNS, hid, ite_false]
  have key := reprLoop_pure env (reprNS env f) id (stack ++ [id]) h txt hpure (h id).dict rfl
    (h id).dict (fun p hp => ⟨find?_of_mem_nodup _ hnd p hp, hatoms p hp⟩) []
  rw [key]
  simp [reprLeave]

theorem reprVal_stack (env : ReprEnv)
    (rec : List Nat → Heap → Nat → List Nat × Heap × Py String)
    (hrec : ∀ stack h j, (rec stack h j).1 = stack) (stack : List Nat) (h : Heap) (v : Val) :
    (reprVal env rec stack h v).1 = stack := by
  cases v with
  | atom n => rfl
  | ref j => exact hrec stack h j

theorem reprLoop_stack (env : ReprEnv)
    (rec : List Nat → Heap → Nat → List Nat × Heap × Py String)
    (hrec : ∀ stack h j, (rec stack h j).1 = stack) (id : Nat) :
    ∀ (ks : List Key) (stack : List Nat) (h : Heap) (acc : List String),
      (reprLoop env rec id stack ks h acc).1 = stack := by
  intro ks
  induction ks with
  | nil => intro stack h acc; rfl
  | cons k ks ih =>
    intro stack h acc
    cases k with
    | other m => simp only [reprLoop]; exact ih stack h acc
    | str s =>
      simp only [reprLoop]
      by_cases hs : s.length = 0
      · simp only [hs, ite_true]; exact ih stack h acc
      · simp only [hs, ite_false]
        cases hf : Dict.find? (h id).dict (Key.str s) with
        | none => exact ih stack h acc
        | some v =>
          simp only []
          have hv := reprVal_stack env rec hrec stack h v
          rcases hr : reprVal env rec stack h v with ⟨st, h', res⟩
          rw [hr] at hv
          simp only at hv
          subst hv
          cases res with
          | error e => rfl
          | ok rs => simp only []; exact ih _ _ _

theorem reprNS_stack (env : ReprEnv) :
    ∀ (f : Nat) (stack : List Nat) (h : Heap) (id : Nat), (reprNS env f stack h id).1 = stack := by
  intro f
  induction f with
  | zero => intro stack h id; rfl
  | succ f ih =>
    intro stack h id
    simp only [reprNS]
    by_cases hid : id ∈ stack
    · simp [hid]
    · simp only [hid, ite_false]
      have hl := reprLoop_stack env (reprNS env f) (fun st h j => ih st h j) id
        (Dict.keys (h id).dict) (stack ++ [id]) h []
      generalize reprLoop env (reprNS env f) id (stack ++ [id]) (Dict.keys (h id).dict) h [] = r at hl
      obtain ⟨st, h', res⟩ := r
      simp only at hl
      subst hl
      cases res <;> simp [reprLeave]

/-- `repr` is re-entrant and failure-safe, whatever the atoms' reprs do (mutate namespaces, raise):
(1) a namespace that is already being printed prints as `<name>(...)` without running any value's
repr; (2) the stack of namespaces being printed is the same after the call, whether it returned or
raised, at every depth (`Py_ReprLeave` runs on the error path too); (3) when the first item's value
raises, `repr` raises that exception at once (the later values' reprs do not run) and the heap is
as the failing repr left it. -/
def ReprReentrancy : Prop :=
  ∀ (env : ReprEnv),
    (∀ (f : Nat) (stack : List Nat) (h : Heap) (id : Nat), id ∈ stack →
      reprNS env (f + 1) stack h id = (stack, h, .ok ((h id).name ++ "(...)")))
    ∧ (∀ (f : Nat) (stack : List Nat) (h : Heap) (id : Nat), (reprNS env f stack h id).1 = stack)
    ∧ (∀ (f : Nat) (stack : List Nat) (h : Heap) (id : Nat) (s : String) (n : Nat)
        (rest : Dict Val) (h' : Heap) (e : PyExc),
        id ∉ stack → (h id).dict = (Key.str s, Val.atom n) :: rest → s.length ≠ 0 →
        env.atomRepr n h = (h', .error e) →
        reprNS env (f + 1) stack h id = (stack, h', .error e))

theorem reprReentrancy_proven : ReprReentrancy := by
  intro env
  refine ⟨fun f stack h id hid => by simp [reprNS, hid], reprNS_stack env, ?_⟩
  intro f stack h id s n rest h' e hid hd hs hr
  simp only [reprNS, hid, ite_false, hd, Dict.keys, List.map_cons, reprLoop, hs,
    Dict.find?, ite_true, reprVal, hr]
  simp [reprLeave]

end PyLean.CoreLibs.Namespace
