import PyLean.CoreLibs.Namespace.ReprModel
import PyLean.CoreLibs.Namespace.Lemmas

/-!
Properties of `namespace_repr` over the heap model: the printed text when the values only print,
the `Py_ReprEnter` guard and its restoration on every path, and what the key snapshot means when a
value's `__repr__` mutates the namespace.
-/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-- The class name `namespace_repr` prints: `namespace` for the exact type, else `tp_name`. -/
def reprName : Option Cls → String
  | none => "namespace"
  | some c => c.name

/-- The item a key/value pair contributes when the values are atoms: nothing for a non-`str` key or
the empty key, else `key=repr(value)`. -/
def atomItem : Key × Val → Option String
  | (.s n, .atom _ _ r) => if n = "" then none else some (n ++ "=" ++ r)
  | _ => none

def IsAtom : Val → Prop
  | .atom _ _ _ => True
  | _ => False

theorem reprLoop_atoms (recur : World → Nat → Py String × World) (i : Nat) (w : World)
    (d : Dict Val) (hnd : Dict.NodupKeys d) (hd : ∀ o, w.nss[i]? = some o → o.d = d)
    (hi : ∃ o, w.nss[i]? = some o) :
    ∀ (t : Dict Val) (acc : List String), (∀ p ∈ t, p ∈ d ∧ IsAtom p.2) →
      reprLoop recur i w (t.map Prod.fst) acc = (.ok (acc.reverse ++ t.filterMap atomItem), w) := by
  obtain ⟨o, ho⟩ := hi
  have hod := hd o ho
  intro t
  induction t with
  | nil => intro acc _; simp [reprLoop]
  | cons p t ih =>
    intro acc hp
    obtain ⟨k, v⟩ := p
    have hmem := hp (k, v) (by simp)
    have ht : ∀ q ∈ t, q ∈ d ∧ IsAtom q.2 := fun q hq => hp q (List.mem_cons_of_mem _ hq)
    have hlook : lookup o.d k = some v := by
      rw [hod]; exact lookup_of_mem d hnd k v hmem.1
    cases v with
    | atom id g r =>
      cases k with
      | s n =>
        by_cases hn : n = ""
        · simp [reprLoop, hn, atomItem, List.filterMap_cons, ih acc ht]
        · simp [reprLoop, hn, atomItem, List.filterMap_cons, ho, hlook, reprVal, ih ((n ++ "=" ++ r) :: acc) ht]
      | o m => simp [reprLoop, atomItem, List.filterMap_cons, ih acc ht]
    | ns j => exact absurd hmem.2 (by simp [IsAtom])
    | boom j => exact absurd hmem.2 (by simp [IsAtom])
    | hook j r h => exact absurd hmem.2 (by simp [IsAtom])

/-- When every value of the namespace `nss[i]` is a plain object whose `repr` just returns text, and
`i` is not being printed, `repr` is `name(key=repr, ...)` over the entries with a non-empty `str` key,
in insertion order (non-`str` keys and the empty key are skipped), whatever the fuel; the heap and the
`Py_ReprEnter` list are as before. The dict has distinct keys, as every dict has. -/
def NsReprPure : Prop :=
  ∀ (n : Nat) (w : World) (i : Nat) (o : NsObj),
    w.nss[i]? = some o → i ∉ w.stack → Dict.NodupKeys o.d → (∀ p ∈ o.d, IsAtom p.2) →
    nsRepr (n + 1) w i =
      (.ok (reprName o.cls ++ "(" ++ ", ".intercalate (o.d.filterMap atomItem) ++ ")"), w)

theorem nsReprPure_proven : NsReprPure := by
  intro n w i o ho hs hnd hat
  have h := reprLoop_atoms (nsRepr n) i { w with stack := i :: w.stack } o.d hnd
    (by intro o' ho'; rw [ho] at ho'; cases ho'; rfl) ⟨o, ho⟩ o.d []
    (fun p hp => ⟨hp, hat p hp⟩)
  cases hc : o.cls <;> simp [nsRepr, ho, hs, hc, h, reprName, List.erase_cons_head]

/-! ### The guard -/

/-- `Py_ReprEnter`: a namespace that is already being printed prints as `name(...)`, with the heap
untouched (the first case of the C function, `i > 0`). Holds for every heap, stack and fuel. -/
def NsReprGuard : Prop :=
  ∀ (n : Nat) (w : World) (i : Nat) (o : NsObj), w.nss[i]? = some o → i ∈ w.stack →
    nsRepr (n + 1) w i = (.ok (reprName o.cls ++ "(...)"), w)

theorem nsReprGuard_proven : NsReprGuard := by
  intro n w i o ho hs
  cases hc : o.cls <;> simp [nsRepr, ho, hs, reprName, hc]

theorem applyHook_stack (w : World) (h : Hook) : (applyHook w h).stack = w.stack := by
  cases h <;> rfl

theorem reprLoop_stack (recur : World → Nat → Py String × World)
    (hrec : ∀ w j, (recur w j).2.stack = w.stack) (i : Nat) :
    ∀ (ks : List Key) (w : World) (acc : List String), (reprLoop recur i w ks acc).2.stack = w.stack := by
  intro ks
  induction ks with
  | nil => intro w acc; simp [reprLoop]
  | cons k ks ih =>
    intro w acc
    cases k with
    | o m => simp [reprLoop, ih]
    | s name =>
      by_cases hn : name = ""
      · simp [reprLoop, hn, ih]
      · simp only [reprLoop, hn, if_false]
        cases hl : (w.nss[i]?).bind (fun o => lookup o.d (Key.s name)) with
        | none => simp [ih]
        | some v =>
          simp only []
          have hv : (reprVal recur w v).2.stack = w.stack := by
            cases v <;> simp [reprVal, hrec, applyHook_stack]
          cases hr : reprVal recur w v with
          | mk r w' =>
            rw [hr] at hv
            cases r with
            | error e => simpa using hv
            | ok s => simp only []; rw [ih]; simpa using hv

theorem nsRepr_stack : ∀ (n : Nat) (w : World) (i : Nat), (nsRepr n w i).2.stack = w.stack := by
  intro n
  induction n with
  | zero => intro w i; simp [nsRepr]
  | succ n ih =>
    intro w i
    simp only [nsRepr]
    cases ho : w.nss[i]? with
    | none => simp
    | some o =>
      simp only []
      by_cases hs : i ∈ w.stack
      · simp [hs]
      · simp only [hs, if_false]
        have := reprLoop_stack (nsRepr n) ih i (o.d.map Prod.fst) { w with stack := i :: w.stack } []
        cases hr : reprLoop (nsRepr n) i { w with stack := i :: w.stack } (o.d.map Prod.fst) [] with
        | mk r w2 =>
          rw [hr] at this
          have h2 : w2.stack = i :: w.stack := this
          cases r <;> simp [h2, List.erase_cons_head]

/-- Whatever the heap, the values (printing, raising, mutating, nesting) and the fuel, the
`Py_ReprEnter` list after `namespace_repr` is the list before it: `Py_ReprLeave` runs on the error
path too. The same holds for the guard and for the fuel running out. -/
def NsReprLeave : Prop :=
  ∀ (n : Nat) (w : World) (i : Nat), (nsRepr n w i).2.stack = w.stack

theorem nsReprLeave_proven : NsReprLeave := nsRepr_stack

/-- Printing a namespace that holds itself (`ns.me = ns`) is `name(me=name(...))`: the inner call
meets the guard. For every class, every non-empty `str` key, every fuel of at least 2, every heap with
the namespace as `nss[i]`, every other entry of the heap and the list as long as `i` is not on it. -/
def NsReprSelf : Prop :=
  ∀ (n : Nat) (w : World) (i : Nat) (o : NsObj) (name : String), w.nss[i]? = some o → i ∉ w.stack →
    o.d = [(.s name, .ns i)] → name ≠ "" →
    nsRepr (n + 2) w i =
      (.ok (reprName o.cls ++ "(" ++ name ++ "=" ++ reprName o.cls ++ "(...))"), w)

theorem nsReprSelf_proven : NsReprSelf := by
  intro n w i o name ho hs hd hn
  cases hc : o.cls <;>
    simp [nsRepr, ho, hs, hd, hn, reprLoop, reprVal, lookup, reprName, hc, List.erase_cons_head,
      String.append_assoc]

/-! ### Mutation while printing -/

/-- `repr` takes a snapshot of the keys, then looks every key up again before printing it. For
every heap in which `nss[i]` has an entry `k1: v` whose value `v` is an object whose `__repr__`
returns `r` and performs a mutation of `nss[i]`, `i` not being printed, `k1`, `k2` distinct non-empty
`str` keys:
(a) the mutation deletes `k2`, the next entry `{k2: x}`: the entry is skipped, the text is
`name(k1=r)`;
(b) the mutation stores a new key `k3` (and there is no other entry): the key is not in the snapshot,
the text is `name(k1=r)`, but the heap has the new entry afterwards;
(c) the mutation replaces the value of the next entry `{k2: x}` by an object printing `r'`: the new
value is printed, `name(k1=r, k2=r')`. -/
def NsReprSnapshot : Prop :=
  ∀ (n : Nat) (w : World) (i : Nat) (o : NsObj) (k1 k2 : String) (id : Nat) (r : String),
    w.nss[i]? = some o → i ∉ w.stack → k1 ≠ "" → k2 ≠ "" → k1 ≠ k2 →
    (∀ x, o.d = [(.s k1, .hook id r (.del i (.s k2))), (.s k2, x)] →
      nsRepr (n + 1) w i =
        (.ok (reprName o.cls ++ "(" ++ k1 ++ "=" ++ r ++ ")"),
          w.setDict i (fun d => delItem d (.s k2)))) ∧
    (∀ k3 id' r', o.d = [(.s k1, .hook id r (.put i (.s k3) id' r'))] →
      nsRepr (n + 1) w i =
        (.ok (reprName o.cls ++ "(" ++ k1 ++ "=" ++ r ++ ")"),
          w.setDict i (fun d => setItem d (.s k3) (.atom id' none r')))) ∧
    (∀ x id' r', o.d = [(.s k1, .hook id r (.put i (.s k2) id' r')), (.s k2, x)] →
      nsRepr (n + 1) w i =
        (.ok (reprName o.cls ++ "(" ++ k1 ++ "=" ++ r ++ ", " ++ k2 ++ "=" ++ r' ++ ")"),
          w.setDict i (fun d => setItem d (.s k2) (.atom id' none r'))))

/-- A raising value stops the print: if the first entry has a raising value, the exception is the
`ValueError`, no later value's `__repr__` runs (the heap is as it was), and the `Py_ReprEnter`
list is restored. -/
def NsReprRaise : Prop :=
  ∀ (n : Nat) (w : World) (i : Nat) (o : NsObj) (name : String) (id : Nat) (rest : Dict Val),
    w.nss[i]? = some o → i ∉ w.stack → name ≠ "" → o.d = (.s name, .boom id) :: rest →
    nsRepr (n + 1) w i = (.error (.valueError "boom"), w)

theorem nsReprRaise_proven : NsReprRaise := by
  intro n w i o name id rest ho hs hn hd
  simp [nsRepr, ho, hs, hd, hn, reprLoop, reprVal, lookup, List.erase_cons_head]

theorem nsReprSnapshot_proven : NsReprSnapshot := by
  intro n w i o k1 k2 id r ho hs h1 h2 h12
  refine ⟨?_, ?_, ?_⟩
  · intro x hd
    cases hc : o.cls <;>
      simp [nsRepr, ho, hs, hd, h1, h2, reprLoop, reprVal, applyHook, World.setDict, lookup, lookup_delItem,
        delItem, reprName, hc, List.erase_cons_head, String.append_assoc, Ne.symm h12, h12]
  · intro k3 id' r' hd
    cases hc : o.cls <;>
      simp [nsRepr, ho, hs, hd, h1, h2, reprLoop, reprVal, applyHook, World.setDict, lookup,
        reprName, hc, List.erase_cons_head, String.append_assoc]
  · intro x id' r' hd
    cases hc : o.cls <;>
      simp [nsRepr, ho, hs, hd, h1, h2, reprLoop, reprVal, applyHook, World.setDict, lookup, setItem,
        reprName, hc, List.erase_cons_head, String.append_assoc, Ne.symm h12, h12]

end PyLean.CoreLibs.Namespace
