import PyLean.CoreLibs.Namespace.Model

/-! `namespace_repr` terminates on every namespace graph, cyclic or not, because of the
`Py_ReprEnter` guard (Objects/namespaceobject.c:104-107). -/

namespace PyLean.CoreLibs.Namespace

open PyLean

theorem dictLookup_mem : ∀ (d : Dict) (k : Key) (v : Val), dictLookup d k = some v → (k, v) ∈ d
  | [], _, _, h => by simp [dictLookup] at h
  | (k', v') :: rest, k, v, h => by
    simp only [dictLookup] at h
    split at h
    · cases h; rename_i e; subst e; simp
    · exact List.mem_cons_of_mem _ (dictLookup_mem rest k v h)

/-- The outcome of a repr step is "good": no fuel exhaustion, and on success the heap is still
well-formed with the same number of namespaces. -/
def Good {α : Type} (N : Nat) (r : Py (α × Heap)) : Prop :=
  r ≠ .error .modelFuel ∧ ∀ a h', r = .ok (a, h') → Heap.WF h' ∧ h'.length = N

/-- Hypotheses on the opaque objects' `__repr__`: it never reports model-fuel exhaustion (that is
not a Python outcome), and when it mutates namespaces it keeps the heap well formed and creates
no namespace. -/
def ReprOracleOk (env : Env) : Prop :=
  ∀ j h, Heap.WF h → Good h.length (env.objRepr j h)

theorem reprLoop_good (N : Nat) (vr : Heap → Val → Py (String × Heap)) (self : Nat)
    (hself : self < N)
    (hvr : ∀ h v, Heap.WF h → h.length = N → (∀ j, v = .ns j → j < N) → Good N (vr h v)) :
    ∀ (keys : List Key) (pairs : List String) (h : Heap), Heap.WF h → h.length = N →
      Good N (reprLoop vr self keys pairs h)
  | [], pairs, h, hwf, hl => ⟨by simp [reprLoop], by
      intro a h' e; simp [reprLoop] at e; obtain ⟨-, rfl⟩ := e; exact ⟨hwf, hl⟩⟩
  | k :: ks, pairs, h, hwf, hl => by
    cases k with
    | int n => simpa [reprLoop] using reprLoop_good N vr self hself hvr ks pairs h hwf hl
    | str s =>
      simp only [reprLoop]
      split
      · have hlt : self < h.length := hl ▸ hself
        rw [List.getElem?_eq_getElem hlt]
        simp only []
        split
        · exact reprLoop_good N vr self hself hvr ks pairs h hwf hl
        · rename_i v hv
          have hmem := dictLookup_mem _ _ _ hv
          have hrefs : ∀ j, v = .ns j → j < N := by
            intro j hj
            have := (hwf h[self] (List.getElem_mem hlt)).2 _ hmem j hj
            exact hl ▸ this
          have hg := hvr h v hwf hl hrefs
          cases hres : vr h v with
          | error e =>
            refine ⟨?_, ?_⟩
            · intro e'; simp only [] at e'; cases e'; exact hg.1 hres
            · intro a h' e'; cases e'
          | ok p =>
            obtain ⟨r, h'⟩ := p
            obtain ⟨hwf', hl'⟩ := hg.2 r h' hres
            exact reprLoop_good N vr self hself hvr ks _ h' hwf' hl'
      · exact reprLoop_good N vr self hself hvr ks pairs h hwf hl

theorem good_wrap (N : Nat) (f : List String → String) (r : Py (List String × Heap))
    (hr : Good N r) :
    Good N (match r with
      | .error e => .error e
      | .ok (pairs, h') => .ok (f pairs, h')) := by
  rcases r with e | ⟨pairs, h'⟩
  · exact ⟨fun e' => hr.1 (by cases e'; rfl), fun a h'' e' => by cases e'⟩
  · obtain ⟨hwf, hl⟩ := hr.2 pairs h' rfl
    exact ⟨by simp, by intro a h'' e; cases e; exact ⟨hwf, hl⟩⟩

theorem nsRepr_good (env : Env) (henv : ReprOracleOk env) (N : Nat) :
    ∀ (fuel : Nat) (stack : List Nat) (h : Heap) (i : Nat),
      Heap.WF h → h.length = N → i < N → stack.Nodup → (∀ s ∈ stack, s < N) →
      N + 1 ≤ fuel + stack.length → Good N (nsRepr env fuel stack h i)
  | 0, stack, h, i, _, _, _, hnd, hlt, hfuel => by
    exfalso
    have : stack.length ≤ (List.range N).length :=
      List.Nodup.length_le_of_subset hnd (fun s hs => List.mem_range.2 (hlt s hs))
    simp at this; omega
  | fuel + 1, stack, h, i, hwf, hl, hi, hnd, hlt, hfuel => by
    have hi' : i < h.length := hl ▸ hi
    simp only [nsRepr, List.getElem?_eq_getElem hi']
    split
    · exact ⟨by simp, by intro a h' e; cases e; exact ⟨hwf, hl⟩⟩
    · rename_i hnot
      refine good_wrap N _ _ (reprLoop_good N _ i hi ?_ _ [] h hwf hl)
      intro h' v hwf' hl' hrefs
      cases v with
      | int n => exact ⟨by simp, by intro a h'' e; cases e; exact ⟨hwf', hl'⟩⟩
      | obj j => exact hl' ▸ henv j h' hwf'
      | ns j =>
        exact nsRepr_good env henv N fuel (i :: stack) h' j hwf' hl' (hrefs j rfl)
          (List.nodup_cons.2 ⟨hnot, hnd⟩)
          (by intro s hs; simp at hs; rcases hs with rfl | hs; exact hi; exact hlt s hs)
          (by simp; omega)

/-- `repr(ns)` never runs away: for every well-formed heap (cycles allowed) and every oracle that
is well behaved in the sense of `ReprOracleOk` (no new namespaces, references stay valid), the
model with fuel `len(heap) + 1` never exhausts its fuel. In CPython terms: the recursion depth
of `namespace_repr` is bounded by the number of distinct namespaces, because `Py_ReprEnter`
cuts every cycle. Without the guard (lines 104-107) a one-element cycle would exhaust any fuel. -/
def ReprTerminates : Prop :=
  ∀ (env : Env) (h : Heap) (i : Nat), ReprOracleOk env → Heap.WF h → i < h.length →
    nsRepr env (h.length + 1) [] h i ≠ .error .modelFuel

theorem reprTerminates_proven : ReprTerminates := by
  intro env h i henv hwf hi
  exact (nsRepr_good env henv h.length (h.length + 1) [] h i hwf rfl hi List.nodup_nil
    (by simp) (by simp)).1

end PyLean.CoreLibs.Namespace
