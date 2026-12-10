import PyLean.Pickle.Marshal.NestedLeaves
import PyLean.Pickle.Marshal.FloatText

/-!
# Text floats and complex numbers (`TYPE_FLOAT`, `TYPE_COMPLEX`, versions 0 and 1)

`r_object` reads `f` as `r_float_str` and one new float, and `x` as two `r_float_str` and one new complex number
(marshal.c:1253-1290); `w_complex_object` writes them as `w_float_str`, twice for a complex number, below version 2.
The numeric content (`PyOS_string_to_double`, the 17-digit text) is the open part (`marshal-float-str-roundtrip`);
these statements fix the composition around it, including every failure path: an error of `r_float_str` is the error
of `r_object`.
-/
namespace PyLean.Pickle.Marshal
open PyLean

theorem rObject_floatstr (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 102 ∧ fl = false) ∨ (c = 230 ∧ fl = true)) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: rest) :
    (∀ x s', rFloatStr.run { s with pos := s.pos + 1 } = .ok (x, s') →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s'.heap.length),
        { s' with heap := s'.heap ++ [.float x], refs := if fl then s'.refs ++ [some (.ref s'.heap.length)] else s'.refs })) ∧
    (∀ e, rFloatStr.run { s with pos := s.pos + 1 } = .error e → (rObject cfg (fuel + 1) depth).run s = .error e) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · refine ⟨fun x s' hx => ?_, fun e he => ?_⟩
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, hx]
      simp only [bind, Except.bind]
      exact alloc_ref_run (Obj.float x) false s'
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, he]
      rfl
  · refine ⟨fun x s' hx => ?_, fun e he => ?_⟩
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, hx]
      simp only [bind, Except.bind]
      exact alloc_ref_run (Obj.float x) true s'
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, he]
      rfl

theorem rObject_complexstr (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (c : Nat) (fl : Bool)
    (hc : (c = 120 ∧ fl = false) ∨ (c = 248 ∧ fl = true)) (s : RSt) (rest : List Nat)
    (hs : s.data.drop s.pos = c :: rest) :
    (∀ re im s1 s2, rFloatStr.run { s with pos := s.pos + 1 } = .ok (re, s1) → rFloatStr.run s1 = .ok (im, s2) →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s2.heap.length),
        { s2 with heap := s2.heap ++ [.complex re im], refs := if fl then s2.refs ++ [some (.ref s2.heap.length)] else s2.refs })) ∧
    (∀ re s1 e, rFloatStr.run { s with pos := s.pos + 1 } = .ok (re, s1) → rFloatStr.run s1 = .error e →
      (rObject cfg (fuel + 1) depth).run s = .error e) ∧
    (∀ e, rFloatStr.run { s with pos := s.pos + 1 } = .error e → (rObject cfg (fuel + 1) depth).run s = .error e) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hcl : c < 256 := by rcases hc with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  rcases hc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · refine ⟨fun re im s1 s2 h1 h2 => ?_, fun re s1 e h1 h2 => ?_, fun e he => ?_⟩
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, h1]
      simp only [bind, Except.bind]
      erw [hbr, h2]
      simp only [bind, Except.bind]
      exact alloc_ref_run (Obj.complex re im) false s2
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, h1]
      simp only [bind, Except.bind]
      erw [hbr, h2]
      rfl
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, he]
      rfl
  · refine ⟨fun re im s1 s2 h1 h2 => ?_, fun re s1 e h1 h2 => ?_, fun e he => ?_⟩
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, h1]
      simp only [bind, Except.bind]
      erw [hbr, h2]
      simp only [bind, Except.bind]
      exact alloc_ref_run (Obj.complex re im) true s2
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, h1]
      simp only [bind, Except.bind]
      erw [hbr, h2]
      rfl
    · rw [rObject]
      simp only [StateT.run_bind]
      rw [rCode_run s _ _ hs hcl]
      simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
      erw [hbr, he]
      rfl

theorem wComplexObject_complexstr (cfg : WCfg) (h : Heap) (a : Nat) (re im : Binary64.F64)
    (hx : h.get a = .complex re im) (version : Int) (hv : ¬ version > 1) (allowCode : Bool)
    (fuel d c : Nat) (sh : Bool) (L1 L2 : List Nat) (h1 : Writes (wFloatStr re) L1) (h2 : Writes (wFloatStr im) L2) :
    Writes (wComplexObject cfg h version allowCode (fuel + 1) d c sh (.ref a) 0) (120 :: (L1 ++ L2)) := by
  rw [wComplexObject]
  simp only [hx]
  rw [if_neg hv]
  have := (wByte_writes (120 + 0)).seq (h1.seq h2)
  have e : (do wByte (120 + 0); wShortPString (← floatStr re); wShortPString (← floatStr im) : WM Unit) =
      (do wByte (120 + 0); wFloatStr re; wFloatStr im : WM Unit) := by
    simp [wFloatStr]
  rw [e]
  exact this.congr (by simp)

/-- **Text floats and complex numbers.** `TYPE_FLOAT` (`f`, or `0xe6`) reads one `r_float_str` and allocates one
float; `TYPE_COMPLEX` (`x`, or `0xf8`) reads two and allocates one complex number (the heap and the reference list
as `r_float_str` left them); an exception of the first or second `r_float_str` is the exception of `r_object`. And
`w_complex_object` of a complex number below version 2 is `x`, `w_float_str` of the real part and of the imaginary
part. -/
def ReaderTextFloats : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 102 ∧ fl = false) ∨ (c = 230 ∧ fl = true)) → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: rest →
    (∀ x s', rFloatStr.run { s with pos := s.pos + 1 } = .ok (x, s') →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s'.heap.length),
        { s' with heap := s'.heap ++ [.float x], refs := if fl then s'.refs ++ [some (.ref s'.heap.length)] else s'.refs })) ∧
    (∀ e, rFloatStr.run { s with pos := s.pos + 1 } = .error e → (rObject cfg (fuel + 1) depth).run s = .error e)) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (c : Nat) (fl : Bool),
    ((c = 120 ∧ fl = false) ∨ (c = 248 ∧ fl = true)) → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = c :: rest →
    (∀ re im s1 s2, rFloatStr.run { s with pos := s.pos + 1 } = .ok (re, s1) → rFloatStr.run s1 = .ok (im, s2) →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s2.heap.length),
        { s2 with heap := s2.heap ++ [.complex re im], refs := if fl then s2.refs ++ [some (.ref s2.heap.length)] else s2.refs })) ∧
    (∀ re s1 e, rFloatStr.run { s with pos := s.pos + 1 } = .ok (re, s1) → rFloatStr.run s1 = .error e →
      (rObject cfg (fuel + 1) depth).run s = .error e) ∧
    (∀ e, rFloatStr.run { s with pos := s.pos + 1 } = .error e → (rObject cfg (fuel + 1) depth).run s = .error e)) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (re im : Binary64.F64), h.get a = .complex re im → ∀ (version : Int), ¬ version > 1 →
    ∀ (allowCode : Bool) (fuel d c : Nat) (sh : Bool) (L1 L2 : List Nat), Writes (wFloatStr re) L1 →
    Writes (wFloatStr im) L2 →
    Writes (wComplexObject cfg h version allowCode (fuel + 1) d c sh (.ref a) 0) (120 :: (L1 ++ L2)))

theorem readerTextFloats_proven : ReaderTextFloats :=
  ⟨fun cfg fuel depth hd c fl hc s rest hs => rObject_floatstr cfg fuel depth hd c fl hc s rest hs,
   fun cfg fuel depth hd c fl hc s rest hs => rObject_complexstr cfg fuel depth hd c fl hc s rest hs,
   fun cfg h a re im hx version hv allowCode fuel d c sh L1 L2 h1 h2 =>
     wComplexObject_complexstr cfg h a re im hx version hv allowCode fuel d c sh L1 L2 h1 h2⟩

end PyLean.Pickle.Marshal
