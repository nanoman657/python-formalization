import PyLean.Core

/-!
# `marshal`: "this error never happens", closed under the monad

`NoErr bad m` says that no run of `m`, from any state, ends in an error satisfying `bad`.
It is closed under `bind`, `if`, `forM` and `forIn`, so a statement such as "the model never
ends in `modelFuel`" is proven by walking a `do` block once, whatever state the walk is in.
The writer (`WM`) and the reader (`RM`) are both `StateT σ (Except ε)`, so the lemmas are
stated for that.
-/

namespace PyLean.Pickle.Marshal

universe u
variable {σ ε : Type} {α β : Type}

/-- No run of `m`, from any state, ends in an error that satisfies `bad`. -/
def NoErr (bad : ε → Prop) (m : StateT σ (Except ε) α) : Prop :=
  ∀ s e, m.run s = .error e → ¬ bad e

theorem NoErr.pure' {bad : ε → Prop} (a : α) : NoErr bad (pure a : StateT σ (Except ε) α) := by
  intro s e h
  simp [StateT.run_pure] at h
  cases h

theorem NoErr.throw' {bad : ε → Prop} (e : ε) (he : ¬ bad e) :
    NoErr bad (throw e : StateT σ (Except ε) α) := by
  intro s e' h
  have : (throw e : StateT σ (Except ε) α).run s = .error e := rfl
  rw [this] at h
  cases h
  exact he

theorem NoErr.get' {bad : ε → Prop} : NoErr bad (get : StateT σ (Except ε) σ) := by
  intro s e h
  have : (get : StateT σ (Except ε) σ).run s = .ok (s, s) := rfl
  rw [this] at h
  cases h

theorem NoErr.set' {bad : ε → Prop} (t : σ) : NoErr bad (set t : StateT σ (Except ε) PUnit) := by
  intro s e h
  have : (set t : StateT σ (Except ε) PUnit).run s = .ok (⟨⟩, t) := rfl
  rw [this] at h
  cases h

theorem NoErr.modify' {bad : ε → Prop} (f : σ → σ) :
    NoErr bad (modify f : StateT σ (Except ε) PUnit) := by
  intro s e h
  have : (modify f : StateT σ (Except ε) PUnit).run s = .ok (⟨⟩, f s) := rfl
  rw [this] at h
  cases h

theorem NoErr.bind' {bad : ε → Prop} {m : StateT σ (Except ε) α} {k : α → StateT σ (Except ε) β}
    (hm : NoErr bad m) (hk : ∀ a, NoErr bad (k a)) : NoErr bad (m >>= k) := by
  intro s e h
  rw [StateT.run_bind] at h
  cases hr : m.run s with
  | error e' =>
    rw [hr] at h
    have h' : e' = e := by simpa [bind, Except.bind] using h
    subst h'
    exact hm s _ hr
  | ok p =>
    rw [hr] at h
    exact hk p.1 p.2 e h

theorem NoErr.map' {bad : ε → Prop} {m : StateT σ (Except ε) α} (f : α → β) (hm : NoErr bad m) :
    NoErr bad (f <$> m) := by
  intro s e h
  rw [StateT.run_map] at h
  cases hr : m.run s with
  | error e' =>
    rw [hr] at h
    have h' : e' = e := by simpa [Functor.map, Except.map] using h
    subst h'
    exact hm s _ hr
  | ok p =>
    rw [hr] at h
    simp [Functor.map, Except.map] at h

theorem NoErr.ite' {bad : ε → Prop} {c : Prop} [Decidable c] {a b : StateT σ (Except ε) α}
    (ha : NoErr bad a) (hb : NoErr bad b) : NoErr bad (if c then a else b) := by
  by_cases hc : c <;> simp only [hc, ite_true, ite_false] <;> assumption

theorem NoErr.dite' {bad : ε → Prop} {c : Prop} [Decidable c] {a : c → StateT σ (Except ε) α}
    {b : ¬ c → StateT σ (Except ε) α} (ha : ∀ h, NoErr bad (a h)) (hb : ∀ h, NoErr bad (b h)) :
    NoErr bad (if h : c then a h else b h) := by
  by_cases hc : c
  · simp only [hc, dite_true]; exact ha hc
  · simp only [hc, dite_false]; exact hb hc

theorem NoErr.forM' {bad : ε → Prop} (xs : List α) (f : α → StateT σ (Except ε) PUnit)
    (hf : ∀ x, NoErr bad (f x)) : NoErr bad (xs.forM f) := by
  induction xs with
  | nil => exact NoErr.pure' _
  | cons x xs ih =>
    exact NoErr.bind' (m := f x) (k := fun _ => xs.forM f) (hf x) fun _ => ih

theorem NoErr.forIn' {bad : ε → Prop} (xs : List α) {γ : Type}
    (init : γ) (f : α → γ → StateT σ (Except ε) (ForInStep γ))
    (hf : ∀ x r, NoErr bad (f x r)) : NoErr bad (forIn xs init f) := by
  induction xs generalizing init with
  | nil => rw [List.forIn_nil]; exact NoErr.pure' _
  | cons x xs ih =>
    rw [List.forIn_cons]
    refine NoErr.bind' (hf x init) fun r => ?_
    cases r with
    | done b => exact NoErr.pure' _
    | yield b => exact ih b

/-- An `Except` value that is not the bad error, lifted into the monad. -/
theorem NoErr.liftE {bad : ε → Prop} (x : Except ε α) (hx : ∀ e, x = .error e → ¬ bad e) :
    NoErr bad (liftM x : StateT σ (Except ε) α) := by
  intro s e h
  cases x with
  | error e' =>
    have h' : (liftM (Except.error e') : StateT σ (Except ε) α).run s = .error e' := rfl
    rw [h'] at h
    cases h
    exact hx _ rfl
  | ok a =>
    have h' : (liftM (Except.ok a : Except ε α) : StateT σ (Except ε) α).run s = .ok (a, s) := rfl
    rw [h'] at h
    cases h

end PyLean.Pickle.Marshal
