import PyLean.Pickle.Marshal.RefProps

/-!
# `r_float_str`: every outcome

`r_float_str` (Python/marshal.c:1127-1143) reads a length byte, that many bytes, appends a `NUL`
and calls `PyOS_string_to_double(buf, NULL, NULL)`. Its outcomes on CPython 3.15.2:
EOF at the length byte (`EOFError`), a short text (`EOFError`, the reader's message), a parse
failure (`ValueError: could not convert string to float: '<text up to a NUL>'`), or the value.
`PyOS_string_to_double` with `endptr == NULL` fails when anything but a `NUL` follows the number,
so a text with text after an embedded `NUL` is read up to the `NUL` (`b'1.5\x00zz'` is `1.5`).
Overflow gives `inf` (no `overflow_exception`), and the text `nan` and `inf` parse.

The Binary64 model of `PyOS_string_to_double` is `none` only when the model's own fuel for
`_Py_dg_strtod` runs out. C has no such outcome; the model reports it as `modelFuel`, which is
never a Python outcome, and nothing here claims it cannot happen.
-/

namespace PyLean.Pickle.Marshal
open PyLean
open PyLean.Binary64 (F64)

/-- **The outcomes of `r_float_str`.**
* no byte left: `EOFError "EOF read where not expected"` (the `r_byte` message, on bytes and file);
* a length byte `n` and fewer than `n` bytes after it: `EOFError`, `"marshal data too short"` on a
  bytes buffer and `"EOF read where not expected"` on a file;
* otherwise the text is the `n` bytes, the position moves past the length byte and the text, and
  the result is what `PyOS_string_to_double(text ++ [0])` gives: its exception (a parse failure is
  `ValueError "could not convert string to float: ..."`) or its value;
* texts that fail to parse as the whole text up to the first `NUL`: the empty text, `abc`, `0x1p3`
  (hex floats are not accepted), and a leading space. -/
def ReaderFloatStr : Prop :=
  (∀ s : RSt, s.data.length ≤ s.pos →
    rFloatStr.run s = .error (eofError "EOF read where not expected")) ∧
  (∀ (s : RSt) (n : Nat) (tail : List Nat), n < 256 → s.data.drop s.pos = n :: tail → tail.length < n →
    rFloatStr.run s = .error (eofMsg s.readable)) ∧
  (∀ (s : RSt) (b rest : List Nat), b.length < 256 → (∀ c ∈ b, c < 256) →
    s.data.drop s.pos = b.length :: (b ++ rest) →
    rFloatStr.run s =
      match Binary64.PyOS_string_to_double (b ++ [0]) 0 false none with
      | none => .error .modelFuel
      | some (.error e, _) => .error e
      | some (.ok x, _) => .ok (x, { s with pos := s.pos + 1 + b.length })) ∧
  (∀ b ∈ [([] : List Nat), [97, 98, 99], [48, 120, 49, 112, 51], [32, 49], [49, 32]],
    ∀ (s : RSt) (rest : List Nat), s.data.drop s.pos = b.length :: (b ++ rest) →
      rFloatStr.run s = .error (.valueError "~could not convert string to float: ..."))

theorem rFloatStr_eof (s : RSt) (h : s.data.length ≤ s.pos) :
    rFloatStr.run s = .error (eofError "EOF read where not expected") := by
  unfold rFloatStr
  have : rByte.run s = .error (eofError "EOF read where not expected") := by
    unfold rByte
    simp only [StateT.run_bind, StateT.run_get, pure_bind, show ¬ s.pos < s.data.length by omega, ite_false]
    rfl
  rw [StateT.run_bind, this]; rfl

theorem rFloatStr_after_len (s : RSt) (n : Nat) (tail : List Nat) (hn : n < 256)
    (hs : s.data.drop s.pos = n :: tail) :
    rFloatStr.run s = (do
      let p ← (rString n).run { s with pos := s.pos + 1 }
      (match Binary64.PyOS_string_to_double (p.1 ++ [0]) 0 false none with
        | none => (throw PyExc.modelFuel : RM Binary64.F64)
        | some (r, _) => liftPy r).run p.2) := by
  unfold rFloatStr
  rw [StateT.run_bind, rByte_run s n tail hs (by omega)]
  simp only [bind, Except.bind]
  exact statebind_run _ _ _

theorem readerFloatStr_proven : ReaderFloatStr := by
  refine ⟨rFloatStr_eof, ?_, ?_, ?_⟩
  · intro s n tail hn hs htl
    rw [rFloatStr_after_len s n tail hn hs, rStringRunSpec]
    have : s.data.length - (s.pos + 1) < n := by
      have := congrArg List.length hs; simp at this; omega
    simp [this]
    rfl
  · intro s b rest hb hbb hs
    have h1 := rFloatStr_after_len s b.length (b ++ rest) hb hs
    rw [h1, rStringRunSpec]
    have hlen : ¬ (s.data.length - (s.pos + 1) < b.length) := by
      have := congrArg List.length hs; simp at this; omega
    have hs1 : s.data.drop (s.pos + 1) = b ++ rest := drop_succ_of s _ _ hs
    have htk : (s.data.drop (s.pos + 1)).take b.length = b := by rw [hs1]; simp
    simp only [hlen, ite_false, htk, bind, Except.bind]
    cases hp : Binary64.PyOS_string_to_double (b ++ [0]) 0 false none with
    | none => rfl
    | some r =>
      obtain ⟨r1, r2⟩ := r
      cases r1 <;> simp [liftPy] <;> rfl
  · intro b hb s rest hs
    have hb' : b = [] ∨ b = [97, 98, 99] ∨ b = [48, 120, 49, 112, 51] ∨ b = [32, 49] ∨ b = [49, 32] := by
      simpa using hb
    have hbl : b.length < 256 := by rcases hb' with rfl | rfl | rfl | rfl | rfl <;> decide
    have hp : (Binary64.PyOS_string_to_double (b ++ [0]) 0 false none).map (·.1) =
        some (.error (.valueError "~could not convert string to float: ...")) := by
      rcases hb' with rfl | rfl | rfl | rfl | rfl <;> rfl
    have h1 := rFloatStr_after_len s b.length (b ++ rest) hbl hs
    rw [h1, rStringRunSpec]
    have hlen : ¬ (s.data.length - (s.pos + 1) < b.length) := by
      have := congrArg List.length hs; simp at this; omega
    have hs1 : s.data.drop (s.pos + 1) = b ++ rest := drop_succ_of s _ _ hs
    have htk : (s.data.drop (s.pos + 1)).take b.length = b := by rw [hs1]; simp
    simp only [hlen, ite_false, htk, bind, Except.bind]
    cases hq : Binary64.PyOS_string_to_double (b ++ [0]) 0 false none with
    | none => rw [hq] at hp; simp at hp
    | some r =>
      rw [hq] at hp
      simp only [Option.map_some, Option.some.injEq] at hp
      simp [hp, liftPy]
      rfl

end PyLean.Pickle.Marshal
