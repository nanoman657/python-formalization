import PyLean.Pickle.Marshal.FuelRead

/-!
# The UTF-8 decoder (`surrogatepass`) never runs out of fuel

`Utf8Fuel` (FuelRead.lean): `UnicodeObj.utf8Decode b .surrogatepass` is never `modelFuel`. The loop's
fuel is `input.length + 1`; each round takes at least one byte (a character takes 1 to 4, and the
`surrogatepass` handler resumes three bytes on).
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.UnicodeObj

theorem step2_char (a b c n : Nat) (h : step2 a b = .char c n) : n = 2 := by
  unfold step2 at h; split at h <;> simp_all

theorem step3_char (a b d c n : Nat) (h : step3 a b d = .char c n) : n = 3 := by
  unfold step3 at h; repeat' split at h
  all_goals simp_all

theorem step4_char (a b d e c n : Nat) (h : step4 a b d e = .char c n) : n = 4 := by
  unfold step4 at h; repeat' split at h
  all_goals simp_all

theorem ite_err_stop (c : Prop) [Decidable c] (k c' n : Nat)
    (h : (if c then U8.err k else U8.stop) = U8.char c' n) : False := by
  by_cases hc : c <;> simp [hc] at h

theorem ite_err_err_stop (c d : Prop) [Decidable c] [Decidable d] (k k2 c' n : Nat)
    (h : (if c then U8.err k else if d then U8.err k2 else U8.stop) = U8.char c' n) : False := by
  by_cases hc : c <;> by_cases hd : d <;> simp [hc, hd] at h

theorem utf8Step_char_pos (l : List Nat) (c n : Nat) (h : utf8Step l = .char c n) : 1 ≤ n := by
  match l, h with
  | [], h => simp [utf8Step] at h
  | ch :: t, h =>
    unfold utf8Step at h
    by_cases h1 : ch < 0x80
    · simp [h1] at h; omega
    · simp only [h1, ite_false] at h
      by_cases h2 : ch < 0xE0
      · simp only [h2, ite_true] at h
        by_cases h3 : ch < 0xC2
        · simp [h3] at h
        · simp only [h3, ite_false] at h
          cases t with
          | nil => simp at h
          | cons x _ => have := step2_char _ _ _ _ h; omega
      · simp only [h2, ite_false] at h
        by_cases h4 : ch < 0xF0
        · simp only [h4, ite_true] at h
          rcases t with _ | ⟨x, _ | ⟨y, t⟩⟩
          · simp at h
          · try simp only [] at h
            repeat' split at h
            all_goals first | (cases h; done) | (simp at h; done)
          · have := step3_char _ _ _ _ _ h; omega
        · simp only [h4, ite_false] at h
          by_cases h5 : ch < 0xF5
          · simp only [h5, ite_true] at h
            rcases t with _ | ⟨x, _ | ⟨y, _ | ⟨z, t⟩⟩⟩
            · simp at h
            · exact (ite_err_stop _ _ _ _ h).elim
            · exact (ite_err_err_stop _ _ _ _ _ _ (by simpa using h)).elim
            · have := step4_char _ _ _ _ _ _ h; omega
          · simp [h5] at h

theorem decodeError_ne (enc : String) (input : Bytes) (a b : Nat) (reason : String) :
    decodeError enc input a b reason ≠ .modelFuel := by
  unfold decodeError; split <;> simp

theorem handler_sp (enc : String) (input : Bytes) (start stop : Nat) (reason : String) :
    (∀ e, decodeHandlerCall .surrogatepass enc .utf8 input start stop reason = .error e → e ≠ .modelFuel) ∧
    (∀ r np, decodeHandlerCall .surrogatepass enc .utf8 input start stop reason = .ok (r, np) → np = start + 3) := by
  unfold decodeHandlerCall
  refine ⟨?_, ?_⟩
  · intro e he
    dsimp only at he
    repeat' split at he
    all_goals first
      | (cases he; done)
      | (cases he; exact decodeError_ne _ _ _ _ _)
  · intro r np he
    dsimp only at he
    repeat' split at he
    all_goals first
      | (cases he; done)
      | (cases he; simp [EncCode.bytelength])

theorem utf8Loop_nf (input : Bytes) : ∀ (fuel pos : Nat) (rest : List Nat) (out : Str),
    rest = input.drop pos → rest.length < fuel →
    utf8DecodeLoop input .surrogatepass false fuel pos rest out ≠ .error .modelFuel := by
  intro fuel
  induction fuel with
  | zero => intro pos rest out _ h; omega
  | succ f ih =>
    intro pos rest out hr hl
    cases rest with
    | nil => unfold utf8DecodeLoop; simp
    | cons b0 tl =>
      unfold utf8DecodeLoop
      dsimp only
      intro hh
      repeat' split at hh
      all_goals first
        | (cases hh; done)
        | (injection hh with h1; exact (handler_sp _ _ _ _ _).1 _ (by assumption) h1)
        | (refine ih _ _ _ ?_ ?_ hh
           · rw [hr, List.drop_drop]
           · have hc := utf8Step_char_pos _ _ _ (by assumption)
             simp only [List.length_drop, List.length_cons] at hl ⊢
             omega)
        | (refine ih _ _ _ rfl ?_ hh
           have hn := (handler_sp _ _ _ _ _).2 _ _ (by assumption)
           have hlen := congrArg List.length hr
           simp only [List.length_drop, List.length_cons] at hl hlen ⊢
           omega)

/-- **The decoder never runs out of fuel.** -/
theorem utf8Fuel_proven : Utf8Fuel := by
  intro b hh
  unfold utf8Decode at hh
  generalize hl : utf8DecodeLoop b .surrogatepass false (b.length + 1) 0 b [] = x at hh
  cases x with
  | error e =>
    have hne := utf8Loop_nf b (b.length + 1) 0 b [] (by simp) (by omega)
    cases hh
    exact hne hl
  | ok r => cases hh

/-- **The reader's fuel is enough.** For every reader configuration whose code constructor does not
produce `modelFuel` (`Cfg.newCode` models a CPython function), if the Binary64 `strtod` model never runs out
of fuel on a marshal float text (`StrtodFuel`: open), then for every input `marshal.loads` (`loadsFuel`) never
ends in `modelFuel`, and neither does `rObject` with fuel `3 * r + 1` when at most `r` bytes are left. -/
def LoadsFuelAdequate : Prop :=
  ∀ (cfg : Cfg), (∀ h c, cfg.newCode h c ≠ .error .modelFuel) → StrtodFuel →
    (∀ data : List Nat, loadsCore cfg data ≠ .error .modelFuel) ∧
    (∀ (N depth r : Nat), 3 * r + 1 ≤ N → ∀ s, remB s ≤ r → ∀ e,
      (rObject cfg N depth).run s = .error e → e ≠ .modelFuel)

theorem loadsFuelAdequate_proven : LoadsFuelAdequate :=
  fun cfg hNew hS =>
    ⟨loads_noFuel cfg hNew hS utf8Fuel_proven,
     fun N depth r hr s hs e he =>
       (((reader_rg cfg hNew hS utf8Fuel_proven N).1 depth r hr).1 s hs).2 e he⟩

end PyLean.Pickle.Marshal
