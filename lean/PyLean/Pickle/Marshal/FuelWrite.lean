import PyLean.Pickle.Marshal.FloatTotal
import PyLean.Pickle.Marshal.LongProps
import PyLean.Pickle.Marshal.CrashProps

/-!
# `marshal.dumps` never runs out of fuel

`wObject`, `wComplexObject` and the nested writer `writeString` take fuel (Write.lean), and
running out of it is `modelFuel`, which is not a Python outcome. `dumpsFuel cfg = 3 * cfg.stack + 6`
is enough: every `w_object` frame adds one to the C-stack count `cstack` and the walk stops
(`segfault`) when `cstack + 1 > cfg.stack`, and each frame costs at most three units of fuel (a
`w_object`, the `w_complex_object` it calls, and for a set element the nested
`_PyMarshal_WriteObjectToString`). The depth limit is not used: only the C stack bounds the walk,
as `marshalDumpsStackSafe_refuted` shows it must be.

The one model call that could end in `modelFuel` by itself is the float formatter, whose fuel is
that of the Binary64 dtoa model: `FloatTotal.lean` proves it never runs out for the 17-digit
formatter that marshal uses.

`NoErr` (NoErr.lean) is the statement "no run ends in this error"; the proof is a walk down
each `do` block by the tactic `nf_w`.
-/

namespace PyLean.Pickle.Marshal
open PyLean
open PyLean.Binary64 (F64)

/-- `m` never ends in the model's `modelFuel`, from any writer state. -/
abbrev NoFuelW {α : Type} (m : WM α) : Prop := NoErr (fun e : WErr => e = .py .modelFuel) m

theorem NoErr.guard' {σ ε α : Type} {bad : ε → Prop} (c : Prop) [Decidable c] (e : ε) (he : ¬ bad e)
    {k : PUnit → StateT σ (Except ε) α} (hk : ¬ c → NoErr bad (k PUnit.unit)) :
    NoErr bad ((if c then (throw e : StateT σ (Except ε) PUnit) else pure PUnit.unit) >>= k) := by
  by_cases hc : c
  · simp only [hc, ite_true]
    intro s e' h
    have : ((throw e : StateT σ (Except ε) PUnit) >>= k).run s = .error e := rfl
    rw [this] at h
    cases h
    exact he
  · simp only [hc, ite_false]
    intro s e' h
    have : ((pure PUnit.unit : StateT σ (Except ε) PUnit) >>= k).run s = (k PUnit.unit).run s := rfl
    rw [this] at h
    exact hk hc s e' h

theorem ne_unm : WErr.unmarshallable ≠ WErr.py .modelFuel := by intro h; cases h
theorem ne_depth : WErr.nestedTooDeep ≠ WErr.py .modelFuel := by intro h; cases h
theorem ne_code : WErr.codeNotAllowed ≠ WErr.py .modelFuel := by intro h; cases h
theorem ne_set : WErr.setChangedSize ≠ WErr.py .modelFuel := by intro h; cases h
theorem ne_seg (s : String) : WErr.py (segfault s) ≠ WErr.py .modelFuel := by intro h; cases h

theorem NoErr.ite_cond {σ ε α : Type} {bad : ε → Prop} {c : Prop} [Decidable c]
    {a b : StateT σ (Except ε) α} (ha : c → NoErr bad a) (hb : ¬ c → NoErr bad b) :
    NoErr bad (if c then a else b) := by
  by_cases hc : c
  · simp only [hc, ite_true]; exact ha hc
  · simp only [hc, ite_false]; exact hb hc

theorem NoErr.throw_bind' {σ ε α β : Type} {bad : ε → Prop} (e : ε) (he : ¬ bad e)
    (k : α → StateT σ (Except ε) β) : NoErr bad ((throw e : StateT σ (Except ε) α) >>= k) := by
  intro s e' h
  have : ((throw e : StateT σ (Except ε) α) >>= k).run s = .error e := rfl
  rw [this] at h
  cases h
  exact he

theorem NoErr.wErr_bind' {α β : Type} (e : WErr) (he : e ≠ .py .modelFuel) (k : α → WM β) :
    NoFuelW ((wErr e : WM α) >>= k) := NoErr.throw_bind' e he k

theorem NoErr.wErr' {α : Type} (e : WErr) (he : e ≠ .py .modelFuel) : NoFuelW (wErr e : WM α) :=
  NoErr.throw' e he

theorem Writes.noFuel {m : WM Unit} {b : List Nat} (h : Writes m b) : NoFuelW m := by
  intro s e he
  rw [h s] at he
  cases he

theorem liftExcept_nf {α : Type} (x : Except WErr α) (hx : x ≠ .error (.py .modelFuel)) :
    NoFuelW (liftExcept x) := by
  intro s e h
  cases x with
  | error e' =>
    have h' : (liftExcept (Except.error e') : WM α).run s = .error e' := rfl
    rw [h'] at h
    cases h
    intro hb
    exact hx (by rw [hb])
  | ok a =>
    have h' : (liftExcept (Except.ok a) : WM α).run s = .ok (a, s) := rfl
    rw [h'] at h
    cases h

set_option hygiene false in
/-- Walks a `do` block of the writer: binds, `if`s, loops, primitives, and any hypothesis in
context. -/
macro "nf_w" : tactic => `(tactic| repeat' (first
  | with_reducible assumption
  | with_reducible exact NoErr.pure' _
  | with_reducible exact NoErr.get'
  | with_reducible exact NoErr.set' _
  | with_reducible exact NoErr.modify' _
  | with_reducible exact NoErr.wErr' _ (by first | exact ne_unm | exact ne_depth | exact ne_code | exact ne_set | exact ne_seg _)
  | (with_reducible refine NoErr.throw' _ (by first | exact ne_unm | exact ne_depth | exact ne_code | exact ne_set | exact ne_seg _))
  | with_reducible exact NoErr.wErr_bind' _ (by first | exact ne_unm | exact ne_depth | exact ne_code | exact ne_set | exact ne_seg _) _
  | with_reducible exact NoErr.throw_bind' _ (by first | exact ne_unm | exact ne_depth | exact ne_code | exact ne_set | exact ne_seg _) _
  | with_reducible refine NoErr.ite_cond (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine NoErr.dite' (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine NoErr.bind' ?_ (fun _ => ?_)
  | with_reducible refine NoErr.map' _ ?_
  | with_reducible refine NoErr.forM' _ _ (fun _ => ?_)
  | with_reducible refine NoErr.forIn' _ _ _ (fun _ _ => ?_)
  | with_reducible exact wByte_nf _
  | with_reducible exact wString_nf _
  | with_reducible exact wShort_nf _
  | with_reducible exact wLong_nf _
  | with_reducible exact wSize_nf _
  | with_reducible exact wPString_nf _
  | with_reducible exact wShortPString_nf _
  | with_reducible exact wFloatBin_nf _
  | with_reducible exact wFloatStr_nf _
  | with_reducible exact floatStr_noFuel _
  | with_reducible exact wShortsWhile_nf _
  | with_reducible exact wLowDigits_nf _
  | with_reducible exact rDigits32_nf _ _
  | with_reducible exact wPyLongValue_nf _
  | with_reducible exact wPyLongDigits_nf _
  | with_reducible exact wPyLong_nf _ _
  | with_reducible exact wRef_nf _ _ _ _ _
  | with_reducible exact wComplete_nf _ _ _ _
  | with_reducible exact liftExcept_nf _ (ih3 _ _ (by omega) (by omega))
  | with_reducible exact ih1 _ _ _ _ (by omega) (by omega)
  | with_reducible exact ih2 _ _ _ _ _ (by omega) (by omega)
  | split))


/-! ## The primitives -/

theorem wByte_nf (c : Nat) : NoFuelW (wByte c) := (wByte_writes c).noFuel

theorem wString_nf (b : List Nat) : NoFuelW (wString b) := by
  unfold wString; exact NoErr.modify' _

theorem wShort_nf (x : Int) : NoFuelW (wShort x) := by unfold wShort; nf_w

theorem wLong_nf (x : Int) : NoFuelW (wLong x) := by unfold wLong; nf_w

theorem wSize_nf (n : Nat) : NoFuelW (wSize n) := by unfold wSize; nf_w

theorem wPString_nf (b : List Nat) : NoFuelW (wPString b) := by unfold wPString; nf_w

theorem wShortPString_nf (b : List Nat) : NoFuelW (wShortPString b) := by
  unfold wShortPString; nf_w

theorem wFloatBin_nf (x : F64) : NoFuelW (wFloatBin x) := by unfold wFloatBin; nf_w

theorem wFloatStr_nf (x : F64) : NoFuelW (wFloatStr x) := by unfold wFloatStr; nf_w

theorem wShortsWhile_nf (d : Nat) : NoFuelW (wShortsWhile d) := (wShortsWhile_writes d).noFuel

theorem wLowDigits_nf (ds : List Nat) : NoFuelW (wLowDigits ds) := (wLowDigits_writes ds).noFuel

theorem rDigits32_nf (digits : List Nat) (negative : Bool) : NoFuelW (rDigits32 digits negative) := by
  unfold rDigits32; nf_w

theorem wPyLongValue_nf (x : Int) : NoFuelW (wPyLongValue x) := by unfold wPyLongValue; nf_w

theorem wPyLongDigits_nf (x : Int) : NoFuelW (wPyLongDigits x) := by unfold wPyLongDigits; nf_w

theorem wPyLong_nf (x : Int) (flag : Nat) : NoFuelW (wPyLong x flag) := by unfold wPyLong; nf_w

theorem wRef_nf (cfg : WCfg) (h : Heap) (shared : Bool) (version : Int) (v : Val) :
    NoFuelW (wRef cfg h shared version v) := by unfold wRef; nf_w

theorem wComplete_nf (cfg : WCfg) (shared : Bool) (version : Int) (v : Val) :
    NoFuelW (wComplete cfg shared version v) := by unfold wComplete; nf_w


/-! ## The walk -/

theorem writer_noFuel (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) : ∀ n : Nat,
    (∀ depth cstack sh v, cstack ≤ cfg.stack → 3 * (cfg.stack - cstack) + 1 ≤ n →
        NoFuelW (wObject cfg h version ac n depth cstack sh v)) ∧
    (∀ depth cstack sh v flag, cstack ≤ cfg.stack → 3 * (cfg.stack - cstack) + 3 ≤ n →
        NoFuelW (wComplexObject cfg h version ac n depth cstack sh v flag)) ∧
    (∀ cstack x, cstack ≤ cfg.stack → 3 * (cfg.stack - cstack) + 2 ≤ n →
        writeString cfg h version ac n cstack x ≠ .error (.py .modelFuel)) := by
  intro n
  induction n with
  | zero => refine ⟨?_, ?_, ?_⟩ <;> intros <;> omega
  | succ n ih =>
    obtain ⟨ih1, ih2, ih3⟩ := ih
    refine ⟨?_, ?_, ?_⟩
    · intro depth cstack sh v hc hn
      rw [wObject]
      nf_w
    · intro depth cstack sh v flag hc hn
      unfold wComplexObject
      dsimp only
      nf_w
    · intro cstack x hc hn
      have hw := ih1 0 cstack true (some x) hc (by omega)
      unfold writeString
      intro hh
      generalize ({ table := if version ≥ 3 then some [] else none } : WSt) = init at hh
      dsimp only at hh
      split at hh
      · cases hh
      · rename_i e' hrun
        cases hh
        exact hw _ _ hrun rfl
      · cases hh


/-- **`dumpsFuel` is enough.** For every writer configuration (C-stack room `cfg.stack`), heap,
value, version and `allow_code`, `marshal.dumps` in the model never ends in `modelFuel`: its
outcome is bytes or one of the exceptions `WErr.toPy` lists (`ValueError`, `MemoryError`,
`RuntimeError`) or the crash `segfault`. -/
theorem dumps_noFuel (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool) :
    dumpsCore cfg h v version ac ≠ .error .modelFuel := by
  unfold dumpsCore
  intro hh
  generalize ({ table := if version ≥ 3 then some [] else none } : WSt) = init at hh
  dsimp only at hh
  split at hh
  · cases hh
  · rename_i e hrun
    have hN := (writer_noFuel cfg h version ac (dumpsFuel cfg)).1 0 0 false (some v) (Nat.zero_le _)
      (by simp [dumpsFuel])
    have hne := hN init e hrun
    cases e with
    | py e' =>
      cases hh
      exact hne rfl
    | _ => cases hh


/-- **The writer's fuel is enough.** With `cfg.stack` frames of C stack:
* `dumpsCore` (the entry point `marshal.dumps` and `_PyMarshal_WriteObjectToString`, fuel `dumpsFuel`) never
  ends in `modelFuel`, for every heap, value, version and `allow_code`;
* a `w_object` call that has `3 * (stack - cstack) + 1` units of fuel, at `cstack ≤ stack`, never does,
  from any writer state and whatever the depth and sharing flags;
* nor does a `w_complex_object` call with `3 * (stack - cstack) + 3` (called with the incremented
  `cstack`, the one `w_object` passes);
* nor does the nested writer a set's sort keys start (`writeString`), with `3 * (stack - cstack) + 2`;
* nor does the 17-digit float formatter (`floatStr`), the only model call outside the walk that has fuel of
  its own (the Binary64 dtoa model).
The bound is the C-stack bound, not the depth limit: only the stack can stop a walk through sets
(`marshalDumpsStackSafe_refuted`). Fuel sufficiency here is a statement about the model's recursion, not
about CPython; `segfault` remains a model outcome (the stack overflow). -/
def DumpsFuelAdequate : Prop :=
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool),
      dumpsCore cfg h v version ac ≠ .error .modelFuel) ∧
  (∀ (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (n depth cstack : Nat) (sh : Bool)
      (v : Option Val), cstack ≤ cfg.stack → 3 * (cfg.stack - cstack) + 1 ≤ n →
      ∀ (s : WSt) (e : WErr), (wObject cfg h version ac n depth cstack sh v).run s = .error e →
        e ≠ .py .modelFuel) ∧
  (∀ (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (n depth cstack : Nat) (sh : Bool)
      (v : Val) (flag : Nat), cstack ≤ cfg.stack → 3 * (cfg.stack - cstack) + 3 ≤ n →
      ∀ (s : WSt) (e : WErr), (wComplexObject cfg h version ac n depth cstack sh v flag).run s = .error e →
        e ≠ .py .modelFuel) ∧
  (∀ (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (n cstack : Nat) (x : Val),
      cstack ≤ cfg.stack → 3 * (cfg.stack - cstack) + 2 ≤ n →
      writeString cfg h version ac n cstack x ≠ .error (.py .modelFuel)) ∧
  (∀ (x : F64) (s : WSt) (e : WErr), (floatStr x).run s = .error e → e ≠ .py .modelFuel)

theorem dumpsFuelAdequate_proven : DumpsFuelAdequate :=
  ⟨dumps_noFuel,
   fun cfg h version ac n depth cstack sh v hc hn s e hr =>
     ((writer_noFuel cfg h version ac n).1 depth cstack sh v hc hn) s e hr,
   fun cfg h version ac n depth cstack sh v flag hc hn s e hr =>
     ((writer_noFuel cfg h version ac n).2.1 depth cstack sh v flag hc hn) s e hr,
   fun cfg h version ac n cstack x hc hn => (writer_noFuel cfg h version ac n).2.2 cstack x hc hn,
   fun x s e hr => floatStr_noFuel x s e hr⟩

/-- With an audit hook: the event runs first, and a hook that raises ends the call with its exception, so the
only way to `modelFuel` is a hook that raises it (the hook is an input; no CPython hook does). -/
theorem dumps_noFuel_hook (cfg : WCfg) (hh : ∀ x v, cfg.audit x v ≠ .raise .modelFuel) (h : Heap) (v : Val)
    (version : Int) (ac : Bool) : dumps cfg h v version ac ≠ .error .modelFuel := by
  unfold dumps
  split
  · rename_i e he
    intro h2; cases h2
    exact hh v version he
  · exact dumps_noFuel cfg h v version ac

end PyLean.Pickle.Marshal
