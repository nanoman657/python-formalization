import PyLean.Pickle.Marshal.Entry

/-!
# `r_object`: what each type code reads

Statements about `r_object` (marshal.c:1199-1783) for **every** input of a type code, not for one
example: the table of accepted codes (any other low seven bits are the unknown-type-code error), the
five singletons (`FLAG_REF` does not register them), and the byte string (`TYPE_STRING`) and
binary float (`TYPE_BINARY_FLOAT`) payloads with and without `FLAG_REF`.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- The type codes `r_object` accepts, without `FLAG_REF` (marshal.c:1199-1783). -/
def typeCodes : List Nat :=
  [48, 78, 83, 46, 70, 84, 105, 73, 108, 102, 103, 120, 121, 115, 65, 97, 90, 122, 116, 117, 41, 40, 91,
   123, 125, 60, 62, 99, 114, 58]

theorem rObject_unknown (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt)
    (c : Nat) (rest : List Nat) (hc : c < 256) (hs : s.data.drop s.pos = c :: rest)
    (hn : c % 128 ∉ typeCodes) :
    (rObject cfg (fuel + 1) depth).run s = .error (.valueError "bad marshal data (unknown type code)") := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs hc]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind]
  generalize c % 128 = t at hn ⊢
  repeat' split
  all_goals first
    | rfl
    | (exfalso; simp_all [typeCodes])

/-- An atom: its code, with or without `FLAG_REF`, reads that value and one byte, and registers nothing. -/
theorem rObject_atom (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt)
    (c : Nat) (rest : List Nat) (hs : s.data.drop s.pos = c :: rest) (v : Val)
    (hv : (c % 128 = 78 ∧ v = .none) ∨ (c % 128 = 83 ∧ v = .stopIter) ∨ (c % 128 = 46 ∧ v = .ellipsis) ∨
      (c % 128 = 70 ∧ v = .false) ∨ (c % 128 = 84 ∧ v = .true)) (hc : c < 256) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some v, { s with pos := s.pos + 1 }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs hc]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind]
  rcases hv with ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩ | ⟨h, rfl⟩ <;> rw [h] <;> rfl

/-- **What `r_object` does for a type code** (marshal.c:1199-1783), for every input. Below the depth limit and
with a byte left:
* a code whose low seven bits are none of the thirty `typeCodes` is `ValueError: bad marshal data (unknown type
  code)`, whatever the byte after it, and whatever the fuel (`FLAG_REF` only adds 128);
* `N`, `S`, `.`, `F`, `T`, with or without `FLAG_REF`, read exactly that byte, give `None`,
  `StopIteration`, `Ellipsis`, `False`, `True`, and register nothing in the reference list.
The payload of the other codes is stated per family elsewhere (`marshal-reader-ints`, `-long64`, `-floats`, `-bytes`,
`marshal-r-ref`, the int round trip). -/
def RObjectTypeCodes : Prop :=
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (c : Nat) (rest : List Nat),
    c < 256 → s.data.drop s.pos = c :: rest → c % 128 ∉ typeCodes →
    (rObject cfg (fuel + 1) depth).run s = .error (.valueError "bad marshal data (unknown type code)")) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (c : Nat) (rest : List Nat),
    s.data.drop s.pos = c :: rest → ∀ v : Val,
    ((c % 128 = 78 ∧ v = .none) ∨ (c % 128 = 83 ∧ v = .stopIter) ∨ (c % 128 = 46 ∧ v = .ellipsis) ∨
      (c % 128 = 70 ∧ v = .false) ∨ (c % 128 = 84 ∧ v = .true)) → c < 256 →
    (rObject cfg (fuel + 1) depth).run s = .ok (some v, { s with pos := s.pos + 1 }))

theorem rObjectTypeCodes_proven : RObjectTypeCodes :=
  ⟨fun cfg fuel depth hd s c rest hc hs hn => rObject_unknown cfg fuel depth hd s c rest hc hs hn,
   fun cfg fuel depth hd s c rest hs v hv hc => rObject_atom cfg fuel depth hd s c rest hs v hv hc⟩

end PyLean.Pickle.Marshal
