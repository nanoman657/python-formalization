import PyLean.Pickle.Marshal.Write

/-!
# `marshal`: two crashes

* `marshal.loads` registers a tuple in the reference list (`R_REF`, Python/marshal.c:1229-1232, used by `TYPE_TUPLE` at :1432-1456)
  before its items are read, so a back-reference to it inside one of its items reaches a tuple
  with `NULL` slots. Hashing it (as a dict key) dereferences `NULL`.
* `marshal.dumps` writes each set element through a fresh writer
  (`_PyMarshal_WriteObjectToString`, :1929-1983, called from the set branch, :635-714) whose
  `depth` starts at 0. The `MAX_MARSHAL_STACK_DEPTH` check in `w_object` (:470-474) therefore
  never sees nesting through sets, and nested frozensets exhaust the C stack.
-/

namespace PyLean.Pickle.Marshal
open PyLean

def initW (version : Int) : WSt := { table := if version ≥ 3 then some [] else none }

theorem wRef_fresh (cfg : WCfg) (h : Heap) (sh : Bool) (version : Int) (v : Val)
    (hi : isInternedStr h v = false) (hm : marksIncomplete h v = false) :
    ∃ (fl : Nat) (t : WSt), (wRef cfg h sh version v).run (initW version) = .ok (some fl, t) := by
  unfold wRef initW
  by_cases hv : version ≥ 3
  · by_cases hu : (cfg.unique v && !sh) = true
    · exact ⟨_, _, by simp [hv, hu, hi, show ¬ version < 3 by omega]; rfl⟩
    · simp only [Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at hu
      exact ⟨_, _, by simp [hv, hi, hm, tableGet, show ¬ version < 3 by omega, bit31]
                      by_cases h1 : cfg.unique v = true <;> simp_all <;> rfl⟩
  · exact ⟨_, _, by simp [hv]; rfl⟩

/-- Nested one-element frozensets: address `i` holds `frozenset({ref (i + 1)})`. -/
def nest (n : Nat) : Heap := (List.range n).map fun i => Obj.frozenset [.ref (i + 1)]

theorem nest_get (n i : Nat) (hi : i < n) : (nest n).get i = .frozenset [.ref (i + 1)] := by
  simp [nest, Heap.get, List.getD, hi]

theorem overflow (cfg : WCfg) (hno : cfg.audit = fun _ _ => .pass) (n : Nat) (version : Int) (ac : Bool) :
    ∀ k c i fuel sh, cfg.stack = c + k → i + k < n → 3 * k + 1 ≤ fuel →
    (wObject cfg (nest n) version ac fuel 0 c sh (some (.ref i))).run (initW version)
      = .error (.py (segfault "C stack overflow in w_object")) := by
  intro k
  induction k with
  | zero =>
    intro c i fuel sh hs _ hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    rw [wObject]
    simp only [StateT.run_bind, show c + 1 > cfg.stack by omega, ite_true]
    rfl
  | succ k ih =>
    intro c i fuel sh hs hn hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 3 + 1 := ⟨fuel - 4, by omega⟩
    have hg := nest_get n i (by omega)
    obtain ⟨fl, t, hr⟩ := wRef_fresh cfg (nest n) sh version (.ref i)
      (by simp [isInternedStr, hg]) (by simp [marksIncomplete, hg])
    rw [wObject]
    simp only [StateT.run_bind, show ¬ (c + 1 > cfg.stack) by omega, ite_false,
      show ¬ (0 + 1 > maxDepth) by simp [maxDepth]]
    rw [hr]
    simp only [bind, Except.bind]
    rw [show f + 3 = (f + 2) + 1 from rfl, wComplexObject]
    have hw := ih (c + 1) (i + 1) (f + 1) true (by omega) (by omega) (by omega)
    have hws : writeString cfg (nest n) version ac (f + 2) (c + 1) (.ref (i + 1))
        = .error (.py (segfault "C stack overflow in w_object")) := by
      rw [show f + 2 = (f + 1) + 1 from rfl, writeString]
      simp only [show ({ table := if version ≥ 3 then some [] else none } : WSt) = initW version from rfl]
      rw [hw]
    simp only [hg, StateT.run_bind]
    simp only [List.length_singleton, setEntries, hno, List.forIn_cons, List.forIn_nil, hws, liftExcept]
    rfl


/-- **`marshal.dumps` cannot crash once the C stack is deep enough.** The depth limit of 2000
(`MAX_MARSHAL_STACK_DEPTH`, :54 outside Windows and WASI) exists so that some fixed C stack suffices: there is an `N`
such that, with room for `N` nested `w_object` frames, `dumpsCore` of any value with any version
raises (`ValueError: object too deeply nested to marshal`) instead of overflowing the stack.
Source: invariant (no crash), and the purpose of the depth check. -/
def MarshalDumpsStackSafe : Prop :=
  ∃ N : Nat, ∀ cfg : WCfg, N ≤ cfg.stack → ∀ (h : Heap) (v : Val) (version : Int) (ac : Bool)
    (msg : String), dumpsCore cfg h v version ac ≠ .error (segfault msg)

/-- Refuted: whatever `N`, `N + 1` nested one-element frozensets overflow a stack of `N`
frames, with every version and either `allow_code`. -/
theorem marshalDumpsStackSafe_refuted : ¬ MarshalDumpsStackSafe := by
  rintro ⟨N, hN⟩
  let cfg : WCfg := { unique := fun _ => false, stack := N }
  apply hN cfg (Nat.le_refl _) (nest (N + 1)) (.ref 0) 3 false "C stack overflow in w_object"
  have := overflow cfg rfl (N + 1) 3 false N 0 0 (dumpsFuel cfg) false (by simp [cfg]) (by omega)
    (by simp [dumpsFuel, cfg])
  unfold dumpsCore
  dsimp only
  rw [show ({ table := if (3 : Int) ≥ 3 then some [] else none } : WSt) = initW 3 from rfl, this]
  rfl

/-- `b'\xa8\x01\x00\x00\x00{r\x00\x00\x00\x00N0'`: a flagged one-item tuple whose item is a
dict with the tuple itself (a back-reference to ref 0) as a key. -/
def crashData : List Nat := [0xa8, 1, 0, 0, 0, 123, 114, 0, 0, 0, 0, 78, 48]

/-- **`marshal.loads` does not crash.** On every input, `loads` returns a value or raises; the
documentation's warning that marshal "is not intended to be secure against erroneous or
maliciously constructed data" (Doc/library/marshal.rst) is about trust, and CPython treats
crashes on bad input as bugs. Source: invariant (no crash). -/
def MarshalLoadsNoCrash : Prop :=
  ∀ (cfg : Cfg) (data : List Nat) (msg : String), loadsCore cfg data ≠ .error (segfault msg)

/-- Refuted by `crashData`, with code disallowed and an allocation cap of one slot (any cap of
at least one gives the same run). -/
theorem marshalLoadsNoCrash_refuted : ¬ MarshalLoadsNoCrash := by
  intro hc
  let cfg : Cfg := { allowCode := false, newCode := fun _ _ => .ok (), maxSlots := 1, hashStack := 100, eqStack := 100 }
  exact hc cfg crashData
    "tuplehash: NULL item" (by decide +kernel)

end PyLean.Pickle.Marshal
