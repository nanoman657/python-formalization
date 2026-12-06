import PyLean.CoreLibs.Namespace.Model

/-!
Properties of the `namespace_*` functions of CPython 3.15.2 (`Objects/namespaceobject.c`),
proven about `PyLean.CoreLibs.Namespace.Model`.

Every theorem here compiles. The registry in `PyLean/CoreLibs/Namespace.lean` registers a
property as `proven` (or `refuted`) only when the differential test `difftest/namespace_diff.py`
agrees with CPython 3.15.2 on 50,000 cases for each of seeds 1, 2 and 3, as AGENTS.md requires.
The definitional statements at the end stay open: they are trivial in the model.
-/

namespace PyLean.CoreLibs.Namespace

section
variable {V : Type}

/-! ### `namespace_init` -/

/-- Lines 65-66 and 75-78 are reached only after the arity check, so an arity error leaves the
namespace unchanged and reports the `PyArg_UnpackTuple` message. -/
def InitArityUnchanged : Prop :=
  ∀ (V : Type) (name : String) (ns : Dict V) (nargs : Nat) (conv : Py (Dict V))
    (kwds : Option (Dict V)), 1 < nargs →
    init name ns nargs conv kwds =
      (ns, .error (.typeError s!"{name} expected at most 1 argument, got {nargs}"))

theorem initArityUnchanged_proven : InitArityUnchanged := by
  intro V name ns nargs conv kwds h
  simp [init, h]

/-- A failing `dict(arg)` (lines 60-63) changes nothing and the keyword arguments are not read. -/
def InitConversionAtomic : Prop :=
  ∀ (V : Type) (name : String) (ns : Dict V) (kwds : Option (Dict V)) (e : PyExc),
    init name ns 1 (.error e) kwds = (ns, .error e)

theorem initConversionAtomic_proven : InitConversionAtomic := by
  intro V name ns kwds e
  simp [init, initPositional]

/-- A positional mapping with a key that is not a `str` is rejected before it is merged (line 65),
and the keyword arguments are not read. -/
def InitPositionalKeysAtomic : Prop :=
  ∀ (V : Type) (name : String) (ns d : Dict V) (kwds : Option (Dict V)) (e : PyExc),
    validateKeywords d = .error e → init name ns 1 (.ok d) kwds = (ns, .error e)

theorem initPositionalKeysAtomic_proven : InitPositionalKeysAtomic := by
  intro V name ns d kwds e h
  simp [init, initPositional, h]

/-- The positional mapping is merged (line 66) before the keyword check (line 75), so a keyword
dict with a key that is not a `str` fails after the mapping's entries are already in the
namespace. Checked against CPython's order of operations; not yet run on 3.15.2. -/
def InitKeywordFailureKeepsPositional : Prop :=
  ∀ (V : Type) (name : String) (ns d k : Dict V) (e : PyExc),
    validateKeywords d = .ok () → validateKeywords k = .error e →
    init name ns 1 (.ok d) (some k) = (dictUpdate ns d, .error e)

theorem initKeywordFailureKeepsPositional_proven : InitKeywordFailureKeepsPositional := by
  intro V name ns d k e h1 h2
  simp [init, initPositional, h1, h2]

/-! ### `namespace_replace` -/

/-- `__replace__` merges its keyword arguments with `PyDict_Update` (line 253), so for a namespace
result it never raises for a keyword name. -/
def ReplaceKeywordNamesAccepted : Prop :=
  ∀ (V : Type) (self d k : Dict V), ∃ r, replace 0 self (.ok (some d)) (some k) = .ok r

theorem replaceKeywordNamesAccepted_proven : ReplaceKeywordNamesAccepted := by
  intro V self d k
  exact ⟨dictUpdate (dictUpdate d self) k, by simp [replace]⟩

/-- Candidate defect, method against method: `SimpleNamespace(**k)` (namespace_init, line 75)
and `ns.__replace__(**k)` (namespace_replace, line 253) are expected to accept the same keyword
dicts. They do not in the model: a `str`-only check is applied by `__init__` and not by
`__replace__`. Expressed for an empty namespace with a `Nat`-valued dict. The reproducer in
`bugs/namespace-replace-keyword-check.yaml` prints `REPRODUCED` on CPython 3.15.2. -/
def InitAndReplaceAcceptSameKeywords : Prop :=
  ∀ (V : Type) (name : String) (k : Dict V),
    (init name [] 0 (.ok []) (some k)).2 = .ok () ↔
      ∃ r, replace 0 [] (.ok (some [])) (some k) = .ok r

theorem initAndReplaceAcceptSameKeywords_refuted : ¬ InitAndReplaceAcceptSameKeywords := by
  intro h
  have hr : ∃ r, replace 0 [] (.ok (some [])) (some [((Key.other "1"), (0 : Nat))]) = .ok r :=
    ⟨dictUpdate (dictUpdate [] []) [((Key.other "1"), (0 : Nat))], by simp [replace]⟩
  have hi := (h Nat "SimpleNamespace" [((Key.other "1"), (0 : Nat))]).mpr hr
  simp [init, initPositional, validateKeywords] at hi

/-! ### `namespace_richcompare` (3.15.2) -/

/-- Ordering operators are `NotImplemented` for any two operands, so `namespace_richcompare` never
reaches the dict comparison for them. -/
def OrderingNotImplemented : Prop :=
  ∀ (V : Type) (dictCmp : CmpOp → Dict V → Dict V → Py (Option Bool)) (op : CmpOp)
    (a b : Operand V), op ≠ .eq → op ≠ .ne → richCompare dictCmp op a b = .ok none

theorem orderingNotImplemented_proven : OrderingNotImplemented := by
  intro V dictCmp op a b h1 h2
  cases op <;> cases a <;> cases b <;> simp_all [richCompare]

/-- Between a namespace and an object that is not one, `==` and `!=` are `NotImplemented` too, so
the interpreter falls back to identity. -/
def NonNamespaceNotImplemented : Prop :=
  ∀ (V : Type) (dictCmp : CmpOp → Dict V → Dict V → Py (Option Bool)) (op : CmpOp) (x : Dict V),
    richCompare dictCmp op (.ns x) .other = .ok none ∧
    richCompare dictCmp op .other (.ns x) = .ok none

theorem nonNamespaceNotImplemented_proven : NonNamespaceNotImplemented := by
  intro V dictCmp op x
  constructor <;> cases op <;> simp [richCompare]

/-! ### `namespace_repr` -/

/-- Only `str` keys with a positive length are shown (line 125). Appending an entry whose key is
not shown leaves the repr unchanged, whatever its value is. -/
def ReprHidesUnshownKeys : Prop :=
  ∀ (V : Type) (rv : V → Py String) (name : String) (d : Dict V) (k : Key) (v : V),
    ((∃ r, k = .other r) ∨ k = .str "") →
    reprNs name rv (d ++ [(k, v)]) = reprNs name rv d

theorem reprHidesUnshownKeys_proven : ReprHidesUnshownKeys := by
  intro V rv name d k v hk
  have hx : reprItem rv (k, v) = .ok none := by
    rcases hk with ⟨r, rfl⟩ | rfl
    · simp [reprItem]
    · simp [reprItem]
  simp only [reprNs, List.mapM_append, List.mapM_cons, List.mapM_nil, hx]
  generalize List.mapM (reprItem rv) d = M
  cases M with
  | error e => rfl
  | ok as => exact congrArg Except.ok (by simp [List.append_nil])

/-! ### `namespace_new`, `_PyNamespace_New`, `namespace_reduce` (definitional; not yet proven) -/

/-- `namespace_new` returns an empty dict whatever its arguments are. -/
def NewIgnoresArguments : Prop :=
  ∀ (V : Type) (α β : Type) (a : α) (b : β), (new (V := V) a b) = []

/-- `_PyNamespace_New` merges its keywords without a key check. -/
def NewFromKwdsNoCheck : Prop :=
  ∀ (V : Type) (k : Dict V), newFromKwds (some k) = dictUpdate [] k

/-- `__reduce__` returns the namespace's own dict as the state. -/
def ReduceReturnsOwnDict : Prop :=
  ∀ (V : Type) (cls : String) (d : Dict V), (reduce cls d).2.2 = d

end

end PyLean.CoreLibs.Namespace
