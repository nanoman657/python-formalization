import PyLean.CoreLibs.Namespace.Model

/-! Properties of `_PyNamespace_New`/`namespace_new` and `namespace_init`. -/

namespace PyLean.CoreLibs.Namespace

open PyLean

def validOpt {V : Type} : Option (Dict V) → Bool
  | none => true
  | some x => Dict.allStr x

def lookupOpt {V : Type} (o : Option (Dict V)) (k : Key) : Option V :=
  o.bind fun x => Dict.find? x k

def nodupOpt {V : Type} : Option (Dict V) → Prop
  | none => True
  | some x => Dict.Nodup x

/-- `_PyNamespace_New(kwds)` builds the namespace's dict from `kwds` through `namespace_new`'s empty
dict and `PyDict_Update`: for every duplicate-free `kwds` (the invariant of a dict) the new dict has
the same items in the same order; with `NULL` it is empty. -/
def NewIsCopy : Prop :=
  ∀ (V : Type) (kwds : Dict V), Dict.Nodup kwds →
    pyNamespaceNew (some kwds) = kwds ∧ pyNamespaceNew (none : Option (Dict V)) = []

theorem newIsCopy_proven : NewIsCopy := by
  intro V kwds h
  refine ⟨?_, rfl⟩
  simp only [pyNamespaceNew, namespaceNew]
  exact Dict.update_nil_of_nodup kwds h

/-- `namespace_init` with no positional argument or one exact dict, on a namespace whose dict is
`d` (duplicate-free keys, as every dict's) and keyword dict `kw`:
* if both dicts have only `str` keys the call succeeds, never removes or moves a key of `d`
  (the keys of `d` are a prefix of the keys afterwards), and each name then maps to the keyword
  value if given, else the positional value, else the old value (so `__init__` does not reset);
* a non-`str` key in the positional dict raises `TypeError("keywords must be strings")` before
  anything is stored;
* a non-`str` key in the keyword dict raises the same error only after the positional dict has
  already been stored, so the failed call has changed the namespace. -/
def InitSpec : Prop :=
  ∀ (V : Type) (name : String) (d : Dict V) (s kw : Option (Dict V)),
    Dict.Nodup d → nodupOpt s → nodupOpt kw →
    (validOpt s = true → validOpt kw = true →
      (namespaceInit name d (s.toList.map Pos.exactDict) kw).2 = .ok () ∧
      Dict.Nodup (namespaceInit name d (s.toList.map Pos.exactDict) kw).1 ∧
      (Dict.keys d <+: Dict.keys (namespaceInit name d (s.toList.map Pos.exactDict) kw).1) ∧
      ∀ k, Dict.find? (namespaceInit name d (s.toList.map Pos.exactDict) kw).1 k =
        (lookupOpt kw k).or ((lookupOpt s k).or (Dict.find? d k)))
    ∧ (validOpt s = false →
      namespaceInit name d (s.toList.map Pos.exactDict) kw =
        (d, .error (.typeError "keywords must be strings")))
    ∧ (validOpt s = true → validOpt kw = false →
      namespaceInit name d (s.toList.map Pos.exactDict) kw =
        ((match s with | none => d | some x => Dict.update d x),
         .error (.typeError "keywords must be strings")))

theorem initSpec_proven : InitSpec := by
  intro V name d s kw hd hs hk
  refine ⟨?_, ?_, ?_⟩
  · intro vs vk
    cases s with
    | none =>
      cases kw with
      | none => simp [namespaceInit, lookupOpt, hd, Dict.keys]
      | some k =>
        simp only [validOpt] at vk
        simp only [namespaceInit, Option.toList, List.map_nil, List.length_nil, initPositional, vk,
          ite_true, lookupOpt]
        simp
        exact ⟨Dict.nodup_update d k hd, Dict.keys_prefix_update d k,
          fun k' => by simp [Dict.find?_update d k hk k']⟩
    | some x =>
      simp only [validOpt] at vs
      cases kw with
      | none =>
        simp only [namespaceInit, Option.toList, List.map_cons, List.map_nil, List.length_cons,
          List.length_nil, initPositional, vs, ite_true]
        simp [lookupOpt]
        exact ⟨Dict.nodup_update d x hd, Dict.keys_prefix_update d x,
          fun k' => by simp [Dict.find?_update d x hs k']⟩
      | some k =>
        simp only [validOpt] at vk
        simp only [namespaceInit, Option.toList, List.map_cons, List.map_nil, List.length_cons,
          List.length_nil, initPositional, vs, vk, ite_true]
        simp [lookupOpt]
        have h1 := Dict.nodup_update d x hd
        refine ⟨Dict.nodup_update _ k h1, ?_, fun k' => ?_⟩
        · exact List.IsPrefix.trans (Dict.keys_prefix_update d x) (Dict.keys_prefix_update _ k)
        · rw [Dict.find?_update _ k hk, Dict.find?_update d x hs]
  · intro vs
    cases s with
    | none => simp [validOpt] at vs
    | some x =>
      simp only [validOpt] at vs
      simp [namespaceInit, initPositional, vs]
  · intro vs vk
    cases s with
    | none =>
      cases kw with
      | none => simp [validOpt] at vk
      | some k =>
        simp only [validOpt] at vk
        simp [namespaceInit, initPositional, vk]
    | some x =>
      simp only [validOpt] at vs
      cases kw with
      | none => simp [validOpt] at vk
      | some k =>
        simp only [validOpt] at vk
        simp [namespaceInit, initPositional, vs, vk]

/-- Arity and the non-exact positional argument. With two or more positional arguments the call
raises `TypeError("<type> expected at most 1 argument, got n")` and leaves the dict as it was. A
positional argument that is not an exact dict is first run through `dict(arg)` against the
namespace's current dict: if that raises, the exception propagates, the keyword dict is not looked
at (even if it has a non-`str` key) and the dict stays as `dict(arg)` left it; if it succeeds, the
call goes on exactly as for an exact dict equal to the result. -/
def InitArgs : Prop :=
  ∀ (V : Type) (name : String) (d : Dict V) (pos : List (Pos V)) (kw : Option (Dict V)),
    (pos.length > 1 →
      namespaceInit name d pos kw =
        (d, .error (.typeError s!"{name} expected at most 1 argument, got {pos.length}")))
    ∧ ∀ call : Dict V → Dict V × Py (Dict V),
      namespaceInit name d [.other call] kw =
        (match call d with
         | (d1, .error e) => (d1, .error e)
         | (d1, .ok src) => namespaceInit name d1 [.exactDict src] kw)

theorem initArgs_proven : InitArgs := by
  intro V name d pos kw
  refine ⟨fun h => by simp [namespaceInit, h], fun call => ?_⟩
  rcases hc : call d with ⟨d1, r⟩
  cases r with
  | error e => simp [namespaceInit, initPositional, hc]
  | ok src => simp [namespaceInit, initPositional, hc]

end PyLean.CoreLibs.Namespace
