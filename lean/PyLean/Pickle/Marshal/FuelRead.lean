import PyLean.Pickle.Marshal.Read
import PyLean.Pickle.Marshal.NoErr
import PyLean.Pickle.Marshal.FuelReadHelpers

/-!
# `marshal.loads` never runs out of fuel

`rObject` and its loops (`readTuple`, `fillSlots`, `dictLoop`, `setLoop`, `codeField`) take fuel
(Read.lean) and running out of it is `modelFuel`, which is not a Python outcome. `loadsFuel data =
4 * data.length + 8` is enough, by a measure argument: **every `r_object` call reads a byte
first** (`r_byte`, marshal.c:1209), so the bytes left strictly decrease from a call to the calls
it makes, and each level of the model costs at most three units of fuel (`rObject`, `readTuple`,
`fillSlots`, then the child `rObject`).

Writing `rem s` for the bytes left, the statements are:
* `rObject` with `N ≥ 3 * r + 1` fuel, started with `rem ≤ r`, never ends in `modelFuel` and, on
  success, has read at least one byte;
* `readTuple` with `3 r + 3`, and `fillSlots`, `dictLoop`, `setLoop`, `codeField` with `3 r + 2`.

The pieces of the model that are not this walk and have fuel of their own:
* the C stack for hashing and comparing loaded keys (`hashCk`, `pyEq`): their fuel is the C stack
  (`Cfg.hashStack`, `Cfg.eqStack`) and running out is `RecursionError`, so no `modelFuel`
  (`FuelReadHelpers.lean`);
* the abstract code constructor `Cfg.newCode` is a CPython function, assumed (`hNew`) not to
  produce the model's `modelFuel`;
* the Binary64 `strtod` model, whose correction loop has fuel 64 (`StrtodFuel`, open) and the UTF-8
  decoder (`Utf8Fuel`).
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- The bytes left in the buffer. -/
def remB (s : RSt) : Nat := s.data.length - s.pos

/-- Started with at most `r` bytes left, every successful run keeps the buffer and only moves `pos`
forward, and no run ends in `modelFuel`. -/
def RG {α : Type} (r : Nat) (m : RM α) : Prop :=
  ∀ s, remB s ≤ r →
    (∀ a s', m.run s = .ok (a, s') → s'.data = s.data ∧ s.pos ≤ s'.pos) ∧
    (∀ e, m.run s = .error e → e ≠ .modelFuel)

/-- Started with at most `r` bytes left, a successful run had a byte and read at least one. -/
def RAdvAt {α : Type} (r : Nat) (m : RM α) : Prop :=
  ∀ s, remB s ≤ r → ∀ a s', m.run s = .ok (a, s') → 1 ≤ remB s ∧ s.pos + 1 ≤ s'.pos

theorem remB_le {s s' : RSt} (hd : s'.data = s.data) (hp : s.pos ≤ s'.pos) : remB s' ≤ remB s := by
  unfold remB; rw [hd]; omega

theorem RG.ret {α : Type} (r : Nat) (a : α) : RG r (pure a : RM α) := by
  intro s _
  have e : (pure a : RM α).run s = (Except.ok (a, s) : Except PyExc (α × RSt)) := rfl
  refine ⟨?_, ?_⟩
  · intro b s' h; rw [e] at h; cases h; exact ⟨rfl, Nat.le_refl _⟩
  · intro e2 h; rw [e] at h; cases h

theorem RG.thr {α : Type} (r : Nat) (e : PyExc) (he : e ≠ .modelFuel) : RG r (throw e : RM α) := by
  intro s _
  have e' : (throw e : RM α).run s = (Except.error e : Except PyExc (α × RSt)) := rfl
  refine ⟨?_, ?_⟩
  · intro b s' h; rw [e'] at h; cases h
  · intro e2 h; rw [e'] at h; cases h; exact he

theorem RG.getS (r : Nat) : RG r (get : RM RSt) := by
  intro s _
  have e : (get : RM RSt).run s = (Except.ok (s, s) : Except PyExc (RSt × RSt)) := rfl
  refine ⟨?_, ?_⟩
  · intro b s' h; rw [e] at h; cases h; exact ⟨rfl, Nat.le_refl _⟩
  · intro e2 h; rw [e] at h; cases h

theorem RG.mod (r : Nat) (f : RSt → RSt) (hf : ∀ s, (f s).data = s.data ∧ s.pos ≤ (f s).pos) :
    RG r (modify f : RM PUnit) := by
  intro s _
  have e : (modify f : RM PUnit).run s = (Except.ok (⟨⟩, f s) : Except PyExc (PUnit × RSt)) := rfl
  refine ⟨?_, ?_⟩
  · intro b s' h; rw [e] at h; cases h; exact hf s
  · intro e2 h; rw [e] at h; cases h

theorem RG.bnd {α β : Type} {r : Nat} {m : RM α} {f : α → RM β} (hm : RG r m)
    (hf : ∀ a, RG r (f a)) : RG r (m >>= f) := by
  intro s hs
  obtain ⟨hm1, hm2⟩ := hm s hs
  refine ⟨?_, ?_⟩
  · intro b s' h
    rw [StateT.run_bind] at h
    cases hr : m.run s with
    | error e => rw [hr] at h; cases h
    | ok p =>
      rw [hr] at h
      have h1 := hm1 p.1 p.2 hr
      have h2 := ((hf p.1) p.2 (Nat.le_trans (remB_le h1.1 h1.2) hs)).1 b s' h
      exact ⟨h2.1.trans h1.1, Nat.le_trans h1.2 h2.2⟩
  · intro e h
    rw [StateT.run_bind] at h
    cases hr : m.run s with
    | error e' =>
      rw [hr] at h
      have h' : e' = e := by simpa [bind, Except.bind] using h
      subst h'
      exact hm2 _ hr
    | ok p =>
      rw [hr] at h
      have h1 := hm1 p.1 p.2 hr
      exact ((hf p.1) p.2 (Nat.le_trans (remB_le h1.1 h1.2) hs)).2 e h

/-- A step that has read a byte leaves one fewer for the rest. -/
theorem RG.bnd_adv {α β : Type} {r : Nat} {m : RM α} {f : α → RM β} (hm : RG r m)
    (ha : RAdvAt r m) (hf : 1 ≤ r → ∀ a, RG (r - 1) (f a)) : RG r (m >>= f) := by
  intro s hs
  obtain ⟨hm1, hm2⟩ := hm s hs
  have key : ∀ p : α × RSt, m.run s = .ok p → p.2.data = s.data ∧ s.pos + 1 ≤ p.2.pos ∧
      1 ≤ r ∧ remB p.2 ≤ r - 1 := by
    intro p hr
    have h1 := hm1 p.1 p.2 hr
    have h3 := ha s hs p.1 p.2 hr
    refine ⟨h1.1, h3.2, ?_, ?_⟩
    · unfold remB at *; omega
    · unfold remB at *; rw [h1.1]; omega
  refine ⟨?_, ?_⟩
  · intro b s' h
    rw [StateT.run_bind] at h
    cases hr : m.run s with
    | error e => rw [hr] at h; cases h
    | ok p =>
      rw [hr] at h
      have k := key p hr
      have h2 := ((hf k.2.2.1 p.1) p.2 k.2.2.2).1 b s' h
      exact ⟨h2.1.trans k.1, by omega⟩
  · intro e h
    rw [StateT.run_bind] at h
    cases hr : m.run s with
    | error e' =>
      rw [hr] at h
      have h' : e' = e := by simpa [bind, Except.bind] using h
      subst h'
      exact hm2 _ hr
    | ok p =>
      rw [hr] at h
      have k := key p hr
      exact ((hf k.2.2.1 p.1) p.2 k.2.2.2).2 e h

theorem RAdvAt.bnd_adv {α β : Type} {r : Nat} {m : RM α} {f : α → RM β} (hm : RG r m)
    (ha : RAdvAt r m) (hf : 1 ≤ r → ∀ a, RG (r - 1) (f a)) : RAdvAt r (m >>= f) := by
  intro s hs b s' h
  rw [StateT.run_bind] at h
  obtain ⟨hm1, _⟩ := hm s hs
  cases hr : m.run s with
  | error e => rw [hr] at h; cases h
  | ok p =>
    rw [hr] at h
    have h1 := hm1 p.1 p.2 hr
    have h3 := ha s hs p.1 p.2 hr
    have h4 : remB p.2 ≤ r - 1 := by
      unfold remB at *; rw [h1.1]; omega
    have h2 := ((hf (by unfold remB at h3 hs; omega) p.1) p.2 h4).1 b s' h
    exact ⟨h3.1, by omega⟩

theorem RG.ite {α : Type} {r : Nat} {c : Prop} [Decidable c] {a b : RM α}
    (ha : RG r a) (hb : RG r b) : RG r (if c then a else b) := by
  by_cases hc : c <;> simp only [hc, ite_true, ite_false] <;> assumption

theorem RG.dite {α : Type} {r : Nat} {c : Prop} [Decidable c] {a : c → RM α} {b : ¬ c → RM α}
    (ha : ∀ h, RG r (a h)) (hb : ∀ h, RG r (b h)) : RG r (if h : c then a h else b h) := by
  by_cases hc : c
  · simp only [hc, dite_true]; exact ha hc
  · simp only [hc, dite_false]; exact hb hc

theorem RG.mp {α β : Type} {r : Nat} {m : RM α} (f : α → β) (hm : RG r m) : RG r (f <$> m) := by
  have : (f <$> m) = (m >>= fun a => pure (f a)) := by
    funext s; rfl
  rw [this]
  exact RG.bnd hm fun a => RG.ret _ _

theorem RG.liftPy {α : Type} (r : Nat) (x : Py α) (hx : ∀ e, x = .error e → e ≠ .modelFuel) :
    RG r (liftPy x) := by
  cases x with
  | ok a => exact RG.ret _ _
  | error e => exact RG.thr _ _ (hx e rfl)

theorem RG.mono_r {α : Type} {r r' : Nat} {m : RM α} (h : RG r m) (hr : r' ≤ r) : RG r' m :=
  fun s hs => h s (Nat.le_trans hs hr)

/-! ## The byte readers -/

theorem rString_run (n : Nat) (s : RSt) : (rString n).run s =
    if s.data.length - s.pos < n then
      .error (eofError (if s.readable then "EOF read where not expected" else "marshal data too short"))
    else .ok ((s.data.drop s.pos).take n, { s with pos := s.pos + n }) := by
  unfold rString
  by_cases h : s.data.length - s.pos < n <;> simp [h] <;> rfl

theorem rByte_runF (s : RSt) : rByte.run s =
    if s.pos < s.data.length then .ok (s.data.getD s.pos 0 % 256, { s with pos := s.pos + 1 })
    else .error (eofError "EOF read where not expected") := by
  unfold rByte
  by_cases h : s.pos < s.data.length <;> simp [h] <;> rfl

theorem eof_ne (m : String) : eofError m ≠ .modelFuel := by
  intro h; cases h

theorem rString_rg (r n : Nat) : RG r (rString n) := by
  intro s _
  refine ⟨?_, ?_⟩
  · intro a s' h
    rw [rString_run] at h
    split at h
    · cases h
    · cases h; exact ⟨rfl, Nat.le_add_right _ _⟩
  · intro e h
    rw [rString_run] at h
    split at h
    · cases h; exact eof_ne _
    · cases h

theorem rByte_rg (r : Nat) : RG r rByte := by
  intro s _
  refine ⟨?_, ?_⟩
  · intro a s' h
    rw [rByte_runF] at h
    split at h
    · cases h; exact ⟨rfl, Nat.le_add_right _ _⟩
    · cases h
  · intro e h
    rw [rByte_runF] at h
    split at h
    · cases h
    · cases h; exact eof_ne _

theorem rByte_adv (r : Nat) : RAdvAt r rByte := by
  intro s _ a s' h
  rw [rByte_runF] at h
  split at h
  · cases h; unfold remB; simp; omega
  · cases h

theorem rByte_lt (s : RSt) (a : Nat) (s' : RSt) (h : rByte.run s = .ok (a, s')) : a < 256 := by
  rw [rByte_runF] at h
  split at h
  · cases h; exact Nat.mod_lt _ (by omega)
  · cases h

theorem rCode_runF (s : RSt) : rCode.run s =
    if s.pos < s.data.length then .ok (s.data.getD s.pos 0 % 256, { s with pos := s.pos + 1 })
    else .error (eofError "EOF read where object expected") := by
  unfold rCode
  have : rByte.run s = if s.pos < s.data.length then .ok (s.data.getD s.pos 0 % 256, { s with pos := s.pos + 1 })
    else .error (eofError "EOF read where not expected") := rByte_runF s
  by_cases h : s.pos < s.data.length
  · simp only [h, ite_true] at this
    show (tryCatch rByte _).run s = _
    simp only [h, ite_true]
    have e2 : (tryCatch rByte fun e => if e.className == "EOFError" then throw (eofError "EOF read where object expected") else throw e : RM Nat).run s = tryCatch (rByte.run s) (fun e => (if e.className == "EOFError" then throw (eofError "EOF read where object expected") else throw e : RM Nat).run s) := rfl
    rw [e2, this]; rfl
  · simp only [h, ite_false] at this
    simp only [h, ite_false]
    have e2 : (tryCatch rByte fun e => if e.className == "EOFError" then throw (eofError "EOF read where object expected") else throw e : RM Nat).run s = tryCatch (rByte.run s) (fun e => (if e.className == "EOFError" then throw (eofError "EOF read where object expected") else throw e : RM Nat).run s) := rfl
    rw [e2, this]
    simp [tryCatch, tryCatchThe, MonadExceptOf.tryCatch, Except.tryCatch, eofError, PyExc.className]
    rfl

theorem rCode_rg (r : Nat) : RG r rCode := by
  intro s _
  refine ⟨?_, ?_⟩
  · intro a s' h
    rw [rCode_runF] at h
    split at h
    · cases h; exact ⟨rfl, Nat.le_add_right _ _⟩
    · cases h
  · intro e h
    rw [rCode_runF] at h
    split at h
    · cases h
    · cases h; exact eof_ne _

theorem rCode_adv (r : Nat) : RAdvAt r rCode := by
  intro s _ a s' h
  rw [rCode_runF] at h
  split at h
  · cases h; unfold remB; simp; omega
  · cases h

theorem rCode_lt (s : RSt) (a : Nat) (s' : RSt) (h : rCode.run s = .ok (a, s')) : a < 256 := by
  rw [rCode_runF] at h
  split at h
  · cases h; exact Nat.mod_lt _ (by omega)
  · cases h

/-- `rCode` then a continuation that is good for the bytes left: a good, byte-reading whole. -/
theorem rCode_step {α : Type} (r : Nat) (f : Nat → RM α) (hf : 1 ≤ r → ∀ c, RG (r - 1) (f c)) :
    RG r (rCode >>= f) ∧ RAdvAt r (rCode >>= f) :=
  ⟨RG.bnd_adv (rCode_rg r) (rCode_adv r) hf, RAdvAt.bnd_adv (rCode_rg r) (rCode_adv r) hf⟩

theorem RG.bnd_post {α β : Type} {r : Nat} {m : RM α} {f : α → RM β} (P : α → Prop) (hm : RG r m)
    (hP : ∀ s a s', m.run s = .ok (a, s') → P a) (hf : ∀ a, P a → RG r (f a)) : RG r (m >>= f) := by
  intro s hs
  obtain ⟨hm1, hm2⟩ := hm s hs
  refine ⟨?_, ?_⟩
  · intro b s' h
    rw [StateT.run_bind] at h
    cases hr : m.run s with
    | error e => rw [hr] at h; cases h
    | ok p =>
      rw [hr] at h
      have h1 := hm1 p.1 p.2 hr
      have h2 := ((hf p.1 (hP s p.1 p.2 hr)) p.2 (Nat.le_trans (remB_le h1.1 h1.2) hs)).1 b s' h
      exact ⟨h2.1.trans h1.1, Nat.le_trans h1.2 h2.2⟩
  · intro e h
    rw [StateT.run_bind] at h
    cases hr : m.run s with
    | error e' =>
      rw [hr] at h
      have h' : e' = e := by simpa [bind, Except.bind] using h
      subst h'
      exact hm2 _ hr
    | ok p =>
      rw [hr] at h
      have h1 := hm1 p.1 p.2 hr
      exact ((hf p.1 (hP s p.1 p.2 hr)) p.2 (Nat.le_trans (remB_le h1.1 h1.2) hs)).2 e h

theorem ne_val (m : String) : PyExc.valueError m ≠ .modelFuel := by intro h; cases h
theorem ne_type (m : String) : PyExc.typeError m ≠ .modelFuel := by intro h; cases h
theorem ne_named (c m : String) : PyExc.named c m ≠ .modelFuel := by intro h; cases h

/-- The text a marshal float holds (at most 255 bytes) never makes the Binary64 `strtod` model run out of
fuel (its `_Py_dg_strtod` correction loop has fuel 64). Open: it is the model's own bound, checked by the
difftest on random and edge texts, and not proven. -/
def StrtodFuel : Prop :=
  ∀ b : List Nat, b.length < 256 → Binary64.PyOS_string_to_double (b ++ [0]) 0 false none ≠ none

/-- The UTF-8 decoder with `surrogatepass` (the `str` codes of `r_object`) never runs out of fuel. -/
def Utf8Fuel : Prop := ∀ b : List Nat, UnicodeObj.utf8Decode b .surrogatepass ≠ .error .modelFuel

theorem newCode_ne {cfg : Cfg} (hNew : ∀ h c, cfg.newCode h c ≠ .error .modelFuel) (h : Heap)
    (c : CodeFields) (e : PyExc) (he : cfg.newCode h c = .error e) : e ≠ .modelFuel :=
  fun hm => hNew h c (by rw [he, hm])

theorem utf8_ne (hU : Utf8Fuel) (b : List Nat) (e : PyExc)
    (he : UnicodeObj.utf8Decode b .surrogatepass = .error e) : e ≠ .modelFuel := by
  intro hm; exact hU b (by rw [he, hm])

set_option hygiene false in
/-- Walks a `do` block of the reader. -/
macro "nf_r" : tactic => `(tactic| repeat' (first
  | with_reducible exact RG.ret _ _
  | with_reducible exact RG.getS _
  | with_reducible refine RG.mod _ _ (fun _ => ⟨rfl, Nat.le_refl _⟩)
  | (with_reducible refine RG.thr _ _ ?_
     first | exact ne_val _ | exact ne_type _ | exact ne_named _ _ | exact eof_ne _)
  | with_reducible refine RG.ite ?_ ?_
  | with_reducible refine RG.dite (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine RG.bnd ?_ (fun _ => ?_)
  | with_reducible refine RG.mp _ ?_
  | with_reducible exact rString_rg _ _
  | with_reducible exact rByte_rg _
  | with_reducible exact rLong_rg _
  | with_reducible exact rLong64_rg _
  | with_reducible exact rShort_rg _
  | with_reducible exact rPyLong_rg _
  | with_reducible exact rFloatBin_rg _
  | with_reducible exact rFloatStr_rg hS _
  | with_reducible exact rRefReserve_rg _ _
  | with_reducible exact rRefInsert_rg _ _ _ _
  | with_reducible exact rRef_rg _ _
  | with_reducible exact rRefIf_rg _ _ _
  | with_reducible exact alloc_rg _ _
  | with_reducible exact setObj_rg _ _ _
  | with_reducible exact getObj_rg _ _
  | with_reducible exact setSlot_rg _ _ _ _
  | with_reducible exact checkSize_rg _ _ _
  | with_reducible exact readAscii_rg _ _ _ _
  | with_reducible exact readUnicode_rg hU _ _ _
  | with_reducible exact lowDigits_rg _ _
  | with_reducible exact digitShorts_rg _ _ _ _ _ _
  | with_reducible exact RG.liftPy _ _ (fun e he => utf8_ne hU _ e he)
  | with_reducible exact RG.liftPy _ _ (fun e he => newCode_ne hNew _ _ e he)
  | with_reducible exact RG.liftPy _ _ (fun e he => dictSetItem_notFuel _ _ _ _ _ _ _ _ e he)
  | with_reducible exact RG.liftPy _ _ (fun e he => setAdd_notFuel _ _ _ _ _ _ _ e he)
  | with_reducible exact (ih1 _ _ (by omega)).1
  | with_reducible exact ih2 _ _ _ _ (by omega)
  | with_reducible exact ih3 _ _ _ _ _ _ (by omega)
  | with_reducible exact ih4 _ _ _ (by omega)
  | with_reducible exact ih5 _ _ _ _ (by omega)
  | with_reducible exact ih6 _ _ (by omega)
  | with_reducible exact ih _ _
  | with_reducible exact ih
  | dsimp only
  | split))

/-! ## The primitives -/

theorem alloc_rg (r : Nat) (o : Obj) : RG r (alloc o) := by
  intro s _
  have e : (alloc o).run s = (Except.ok (Val.ref s.heap.length, { s with heap := s.heap ++ [o] }) : Except PyExc (Val × RSt)) := rfl
  refine ⟨?_, ?_⟩
  · intro a s' h; rw [e] at h; cases h; exact ⟨rfl, Nat.le_refl _⟩
  · intro e2 h; rw [e] at h; cases h

theorem rShort_rg (r : Nat) : RG r rShort := by unfold rShort; nf_r

theorem rLong_rg (r : Nat) : RG r rLong := by unfold rLong; nf_r

theorem rLong64_rg (r : Nat) : RG r rLong64 := by unfold rLong64; nf_r

theorem rFloatBin_rg (r : Nat) : RG r rFloatBin := by unfold rFloatBin; nf_r

theorem rRefReserve_rg (r : Nat) (flag : Bool) : RG r (rRefReserve flag) := by
  intro s _
  have e : (rRefReserve flag).run s =
      if flag = true then
        (if s.refs.length ≥ 0x7ffffffe then .error (.valueError "bad marshal data (index list too large)")
         else .ok (s.refs.length, { s with refs := s.refs ++ [none] }))
      else .ok (0, s) := by
    unfold rRefReserve
    by_cases hf : flag = true <;> by_cases hl : s.refs.length ≥ 0x7ffffffe <;> simp [hf, hl] <;> rfl
  refine ⟨?_, ?_⟩
  · intro a s' h
    rw [e] at h
    split at h
    · split at h
      · cases h
      · cases h; exact ⟨rfl, Nat.le_refl _⟩
    · cases h; exact ⟨rfl, Nat.le_refl _⟩
  · intro e2 h
    rw [e] at h
    split at h
    · split at h
      · cases h; exact ne_val _
      · cases h
    · cases h

theorem rRefInsert_rg (r : Nat) (o : Val) (idx : Nat) (flag : Bool) : RG r (rRefInsert o idx flag) := by
  unfold rRefInsert; nf_r

theorem rRef_rg (r : Nat) (o : Val) : RG r (rRef o) := by unfold rRef; nf_r

theorem rRefIf_rg (r : Nat) (flag : Bool) (o : Val) : RG r (rRefIf flag o) := by unfold rRefIf; nf_r

theorem setObj_rg (r : Nat) (a : Nat) (o : Obj) : RG r (setObj a o) := by unfold setObj; nf_r

theorem getObj_rg (r : Nat) (a : Nat) : RG r (getObj a) := by unfold getObj; nf_r

theorem setSlot_rg (r : Nat) (a i : Nat) (x : Val) : RG r (setSlot a i x) := by unfold setSlot; nf_r

theorem checkSize_rg (r : Nat) (n : Int) (what : String) : RG r (checkSize n what) := by
  unfold checkSize; nf_r

theorem readAscii_rg (r : Nat) (flag : Bool) (n : Nat) (interned : Bool) :
    RG r (readAscii flag n interned) := by unfold readAscii; nf_r

theorem readUnicode_rg (hU : Utf8Fuel) (r : Nat) (flag interned : Bool) :
    RG r (readUnicode flag interned) := by unfold readUnicode; nf_r

theorem digitShorts_rg_aux (r : Nat) (top : Bool) (cnt : Nat) :
    ∀ (k j d : Nat), RG r (digitShorts top cnt k j d) := by
  intro k
  induction k with
  | zero => intro j d; unfold digitShorts; nf_r
  | succ k ih =>
    intro j d
    unfold digitShorts
    nf_r

theorem digitShorts_rg (r : Nat) (top : Bool) (cnt k j d : Nat) : RG r (digitShorts top cnt k j d) :=
  digitShorts_rg_aux r top cnt k j d

theorem lowDigits_rg_aux (r : Nat) : ∀ k : Nat, RG r (lowDigits k) := by
  intro k
  induction k with
  | zero => unfold lowDigits; nf_r
  | succ k ih =>
    unfold lowDigits
    nf_r

theorem lowDigits_rg (r k : Nat) : RG r (lowDigits k) := lowDigits_rg_aux r k

theorem rPyLong_rg (r : Nat) : RG r rPyLong := by unfold rPyLong; nf_r

theorem pyOS_ne (s : List Nat) (start : Nat) (wantEnd : Bool) (ov : Option String) (r : Py Binary64.F64) (p : Nat)
    (h : Binary64.PyOS_string_to_double s start wantEnd ov = some (r, p)) :
    ∀ x, r = .error x → x ≠ .modelFuel := by
  intro x hx hm
  subst hx hm
  unfold Binary64.PyOS_string_to_double at h
  split at h
  · cases h
  · repeat' split at h
    all_goals (first | (injection h with h1; injection h1 with h2; cases h2) | skip)

theorem rFloatStr_rg (hS : StrtodFuel) (r : Nat) : RG r rFloatStr := by
  unfold rFloatStr
  refine RG.bnd_post (· < 256) (rByte_rg r) (fun s a s' h => rByte_lt s a s' h) (fun n hn => ?_)
  refine RG.bnd_post (fun b : List Nat => b.length < 256) (rString_rg r n) (fun s a s' h => ?_)
    (fun b hb => ?_)
  · rw [rString_run] at h
    split at h
    · cases h
    · cases h; exact Nat.lt_of_le_of_lt (List.length_take_le _ _) hn
  · split
    · rename_i hh; exact absurd hh (hS b (by simpa using hb))
    · rename_i r' e hh
      exact RG.liftPy _ _ (pyOS_ne _ _ _ _ _ _ hh)

/-! ## The walk -/

theorem reader_rg (cfg : Cfg) (hNew : ∀ h c, cfg.newCode h c ≠ .error .modelFuel) (hS : StrtodFuel)
    (hU : Utf8Fuel) : ∀ N : Nat,
    (∀ depth r, 3 * r + 1 ≤ N → RG r (rObject cfg N depth) ∧ RAdvAt r (rObject cfg N depth)) ∧
    (∀ depth flag n r, 3 * r + 3 ≤ N → RG r (readTuple cfg N depth flag n)) ∧
    (∀ depth a what i k r, 3 * r + 2 ≤ N → RG r (fillSlots cfg N depth a what i k)) ∧
    (∀ depth a r, 3 * r + 2 ≤ N → RG r (dictLoop cfg N depth a)) ∧
    (∀ depth a k r, 3 * r + 2 ≤ N → RG r (setLoop cfg N depth a k)) ∧
    (∀ depth r, 3 * r + 2 ≤ N → RG r (codeField cfg N depth)) := by
  intro N
  induction N with
  | zero => refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> omega
  | succ n ih =>
    obtain ⟨ih1, ih2, ih3, ih4, ih5, ih6⟩ := ih
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro depth r hr
      unfold rObject
      refine rCode_step r _ ?_
      intro hr1 code
      nf_r
    · intro depth flag n' r hr
      unfold readTuple
      nf_r
    · intro depth a what i k r hr
      cases k with
      | zero => unfold fillSlots; nf_r
      | succ k =>
        unfold fillSlots
        refine RG.bnd_adv (ih1 _ _ (by omega)).1 (ih1 _ _ (by omega)).2 ?_
        intro hr1 x
        nf_r
    · intro depth a r hr
      unfold dictLoop
      refine RG.bnd_adv (ih1 _ _ (by omega)).1 (ih1 _ _ (by omega)).2 ?_
      intro hr1 x
      nf_r
    · intro depth a k r hr
      cases k with
      | zero => unfold setLoop; nf_r
      | succ k =>
        unfold setLoop
        refine RG.bnd_adv (ih1 _ _ (by omega)).1 (ih1 _ _ (by omega)).2 ?_
        intro hr1 x
        nf_r
    · intro depth r hr
      unfold codeField
      nf_r

theorem readObject_rg (cfg : Cfg) (hNew : ∀ h c, cfg.newCode h c ≠ .error .modelFuel) (hS : StrtodFuel)
    (hU : Utf8Fuel) (r N : Nat) (hN : 3 * r + 1 ≤ N) : RG r (readObjectCore cfg N) := by
  have ih1 : ∀ depth r', 3 * r' + 1 ≤ N → RG r' (rObject cfg N depth) ∧ RAdvAt r' (rObject cfg N depth) :=
    (reader_rg cfg hNew hS hU N).1
  unfold readObjectCore
  refine RG.bnd (ih1 _ _ hN).1 ?_
  intro x
  nf_r

/-- **`loadsFuel` is enough, given the two external models.** For every reader configuration whose
code constructor does not produce `modelFuel` (`hNew`: it models a CPython function), every input never
ends `marshal.loads` in `modelFuel`, if the Binary64 `strtod` model (`StrtodFuel`, open) and the UTF-8 decoder
(`Utf8Fuel`) do not either. -/
theorem loads_noFuel (cfg : Cfg) (hNew : ∀ h c, cfg.newCode h c ≠ .error .modelFuel) (hS : StrtodFuel)
    (hU : Utf8Fuel) (data : List Nat) : loadsCore cfg data ≠ .error .modelFuel := by
  have hg := readObject_rg cfg hNew hS hU data.length (loadsFuel data) (by unfold loadsFuel; omega)
  unfold loadsCore
  intro hh
  generalize hrun : (readObjectCore cfg (loadsFuel data)).run { data } = x at hh
  have hd := (hg { data } (by simp [remB]))
  cases x with
  | ok p => cases hh
  | error e =>
    cases hh
    exact hd.2 _ hrun rfl

end PyLean.Pickle.Marshal
