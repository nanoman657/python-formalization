import PyLean.Pickle.Marshal.WriteWf
import PyLean.Pickle.Marshal.RefProps

/-!
Properties of the `WFILE`-mirroring writer of `WriteWf.lean`: the buffer steps of `w_reserve`, `w_byte` and
`w_string` (marshal.c:124-195), the end of `_PyMarshal_WriteObjectToString` (:1951-1983), and the refuted claim
that a refused resize always surfaces as `MemoryError`.
-/

namespace PyLean.Pickle.Marshal.Wf

open PyLean
open PyLean.Pickle.Marshal

/-- The `Py` outcome `PyErr_NoMemory()` leaves: `MemoryError()`. -/
def memErr : PyExc := .named "MemoryError" ""

/-- **The buffer steps of `w_reserve`, `w_byte` and `w_string`.** For every writer state `s` and every
allocator (`s.limit`, `none` being one that never fails); the writer's `ptr` is `s.out.length`, its `end` is
`s.size`, and `ptr == NULL` is `s.failed`. No hypothesis other than the case split of each clause.
* `w_reserve` (:138-170): with `ptr == NULL` it returns 0 and changes nothing (:143-144); when the new size is
  beyond `PY_SSIZE_T_MAX` it sets `WFERR_NOMEMORY` and returns 0 (:158-161); when `_PyBytes_Resize` fails
  (the allocator refuses the size) `ptr`, `end` and `buf` become `NULL` and it returns 0 with no error code
  (:163-166); otherwise the size is the grown one and it returns 1 (:168-170).
* `w_byte` (:124-127): with `ptr == NULL` it writes nothing; with room (`ptr != end`) it appends and does not
  call `w_reserve`; at `ptr == end` it reserves 1 and appends only if that returned 1.
* `w_string` (:173-195): `n == 0` or `ptr == NULL` returns at once; `n <= end - ptr` appends without
  `w_reserve`; otherwise it reserves `n - (end - ptr)` and appends only if that returned 1. -/
def WfBufferSteps : Prop :=
  -- w_reserve
  (∀ (s : WFile) (n : Nat), s.failed = true → (wReserveM n).run.run s = (.ok false, s)) ∧
  (∀ (s : WFile) (n : Nat), s.failed = false → wReserve false s.size n = .noMemory →
      (wReserveM n).run.run s = (.error .noMemory, s)) ∧
  (∀ (s : WFile) (n m : Nat), s.failed = false → wReserve false s.size n = .grown m →
      allocFails s.limit m = true →
      (wReserveM n).run.run s = (.ok false, { s with failed := true })) ∧
  (∀ (s : WFile) (n m : Nat), s.failed = false → wReserve false s.size n = .grown m →
      allocFails s.limit m = false →
      (wReserveM n).run.run s = (.ok true, { s with size := m })) ∧
  -- w_byte
  (∀ (s : WFile) (c : Nat), s.failed = true → (wByte c).run.run s = (.ok (), s)) ∧
  (∀ (s : WFile) (c : Nat), s.failed = false → s.out.length ≠ s.size →
      (wByte c).run.run s = (.ok (), { s with out := s.out ++ [c % 256] })) ∧
  (∀ (s : WFile) (c m : Nat), s.failed = false → s.out.length = s.size →
      wReserve false s.size 1 = .grown m → allocFails s.limit m = false →
      (wByte c).run.run s = (.ok (), { s with size := m, out := s.out ++ [c % 256] })) ∧
  (∀ (s : WFile) (c m : Nat), s.failed = false → s.out.length = s.size →
      wReserve false s.size 1 = .grown m → allocFails s.limit m = true →
      (wByte c).run.run s = (.ok (), { s with failed := true })) ∧
  (∀ (s : WFile) (c : Nat), s.failed = false → s.out.length = s.size →
      wReserve false s.size 1 = .noMemory →
      (wByte c).run.run s = (.error .noMemory, s)) ∧
  -- w_string
  (∀ (s : WFile), (wString []).run.run s = (.ok (), s)) ∧
  (∀ (s : WFile) (b : List Nat), s.failed = true → (wString b).run.run s = (.ok (), s)) ∧
  (∀ (s : WFile) (b : List Nat), s.failed = false → b ≠ [] → b.length ≤ s.size - s.out.length →
      (wString b).run.run s = (.ok (), { s with out := s.out ++ b.map (· % 256) })) ∧
  (∀ (s : WFile) (b : List Nat) (m : Nat), s.failed = false → b ≠ [] → s.size - s.out.length < b.length →
      wReserve false s.size (b.length - (s.size - s.out.length)) = .grown m → allocFails s.limit m = false →
      (wString b).run.run s = (.ok (), { s with size := m, out := s.out ++ b.map (· % 256) })) ∧
  (∀ (s : WFile) (b : List Nat) (m : Nat), s.failed = false → b ≠ [] → s.size - s.out.length < b.length →
      wReserve false s.size (b.length - (s.size - s.out.length)) = .grown m → allocFails s.limit m = true →
      (wString b).run.run s = (.ok (), { s with failed := true })) ∧
  (∀ (s : WFile) (b : List Nat), s.failed = false → b ≠ [] → s.size - s.out.length < b.length →
      wReserve false s.size (b.length - (s.size - s.out.length)) = .noMemory →
      (wString b).run.run s = (.error .noMemory, s))

theorem wm_get_bind {α : Type} (f : WFile → WM α) (s : WFile) :
    (get >>= f : WM α).run.run s = (f s).run.run s := rfl

theorem wm_bind_run {α β : Type} (x : WM α) (f : α → WM β) (s : WFile) :
    (x >>= f : WM β).run.run s =
      match x.run.run s with
      | (.ok a, s') => (f a).run.run s'
      | (.error e, s') => (.error e, s') := by
  show StateT.run (ExceptT.bindCont f (x.run.run s).1) (x.run.run s).2 = _
  cases h : x.run.run s with
  | mk r s' => cases r <;> rfl

theorem wm_pure_run {α : Type} (a : α) (s : WFile) : (pure a : WM α).run.run s = (.ok a, s) := rfl

theorem wm_modify_run (f : WFile → WFile) (s : WFile) : (modify f : WM Unit).run.run s = (.ok (), f s) := rfl

theorem reserve_failed (s : WFile) (n : Nat) (hf : s.failed = true) :
    (wReserveM n).run.run s = (.ok false, s) := by
  have hres : wReserve s.failed s.size n = .alreadyFailed := by rw [hf]; rfl
  unfold wReserveM
  rw [wm_get_bind]
  simp only [hres]
  rfl

theorem reserve_nomem (s : WFile) (n : Nat) (hres : wReserve s.failed s.size n = .noMemory) :
    (wReserveM n).run.run s = (.error .noMemory, s) := by
  unfold wReserveM
  rw [wm_get_bind]
  simp only [hres]
  rfl

theorem reserve_refused (s : WFile) (n m : Nat) (hres : wReserve s.failed s.size n = .grown m)
    (hr : allocFails s.limit m = true) :
    (wReserveM n).run.run s = (.ok false, { s with failed := true }) := by
  unfold wReserveM
  rw [wm_get_bind]
  simp only [hres, hr]
  rfl

theorem reserve_ok (s : WFile) (n m : Nat) (hres : wReserve s.failed s.size n = .grown m)
    (hr : allocFails s.limit m = false) :
    (wReserveM n).run.run s = (.ok true, { s with size := m }) := by
  unfold wReserveM
  rw [wm_get_bind]
  simp only [hres, hr]
  rfl

theorem wfBufferSteps_proven : WfBufferSteps := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro s n hf; exact reserve_failed s n hf
  · intro s n hf h; exact reserve_nomem s n (by rw [hf]; exact h)
  · intro s n m hf h hr; exact reserve_refused s n m (by rw [hf]; exact h) hr
  · intro s n m hf h hr; exact reserve_ok s n m (by rw [hf]; exact h) hr
  · intro s c hf
    unfold wByte
    rw [wm_get_bind]
    simp only [hf, Bool.not_true, Bool.false_and, Bool.false_eq_true, ite_false]
    rw [wm_bind_run, reserve_failed s 1 hf]
    rfl
  · intro s c hf hne
    unfold wByte
    rw [wm_get_bind]
    simp only [hf, Bool.not_false, Bool.true_and, bne_iff_ne, ne_eq, hne, not_false_eq_true, ite_true]
    obtain ⟨o, t, sz, f, l⟩ := s
    simp only at hf
    subst hf
    rfl
  · intro s c m hf hl h hr
    unfold wByte
    rw [wm_get_bind]
    simp only [hf, hl, Bool.not_false, Bool.true_and, bne_self_eq_false, Bool.false_eq_true, ite_false]
    rw [wm_bind_run, reserve_ok s 1 m (by rw [hf]; exact h) hr]
    obtain ⟨o, t, sz, f, l⟩ := s
    simp only at hf
    subst hf
    rfl
  · intro s c m hf hl h hr
    unfold wByte
    rw [wm_get_bind]
    simp only [hf, hl, Bool.not_false, Bool.true_and, bne_self_eq_false, Bool.false_eq_true, ite_false]
    rw [wm_bind_run, reserve_refused s 1 m (by rw [hf]; exact h) hr]
    rfl
  · intro s c hf hl h
    unfold wByte
    rw [wm_get_bind]
    simp only [hf, hl, Bool.not_false, Bool.true_and, bne_self_eq_false, Bool.false_eq_true, ite_false]
    rw [wm_bind_run, reserve_nomem s 1 (by rw [hf]; exact h)]
  · intro s
    unfold wString
    rw [wm_get_bind]
    simp only [List.length_nil, beq_self_eq_true, Bool.true_or, ite_true]
    rfl
  · intro s b hf
    unfold wString
    rw [wm_get_bind]
    simp only [hf, Bool.or_true, ite_true]
    rfl
  · intro s b hf hb hle
    have hb0 : b.length ≠ 0 := fun h => hb (List.length_eq_zero_iff.mp h)
    unfold wString
    rw [wm_get_bind]
    simp only [hf, hb0, beq_iff_eq, Bool.or_false, ite_false, hle, ite_true]
    obtain ⟨o, t, sz, f, l⟩ := s
    simp only at hf
    subst hf
    rfl
  · intro s b m hf hb hlt h hr
    have hb0 : b.length ≠ 0 := fun h => hb (List.length_eq_zero_iff.mp h)
    have hlt' : ¬ b.length ≤ s.size - s.out.length := by omega
    unfold wString
    rw [wm_get_bind]
    simp only [hf, hb0, beq_iff_eq, Bool.or_false, ite_false, hlt', ite_false]
    rw [wm_bind_run, reserve_ok s _ m (by rw [hf]; exact h) hr]
    obtain ⟨o, t, sz, f, l⟩ := s
    simp only at hf
    subst hf
    rfl
  · intro s b m hf hb hlt h hr
    have hb0 : b.length ≠ 0 := fun h => hb (List.length_eq_zero_iff.mp h)
    have hlt' : ¬ b.length ≤ s.size - s.out.length := by omega
    unfold wString
    rw [wm_get_bind]
    simp only [hf, hb0, beq_iff_eq, Bool.or_false, ite_false, hlt', ite_false]
    rw [wm_bind_run, reserve_refused s _ m (by rw [hf]; exact h) hr]
    rfl
  · intro s b hf hb hlt h
    have hb0 : b.length ≠ 0 := fun h => hb (List.length_eq_zero_iff.mp h)
    have hlt' : ¬ b.length ≤ s.size - s.out.length := by omega
    unfold wString
    rw [wm_get_bind]
    simp only [hf, hb0, beq_iff_eq, Bool.or_false, ite_false, hlt', ite_false]
    rw [wm_bind_run, reserve_nomem s _ (by rw [hf]; exact h)]

/-- **How `_PyMarshal_WriteObjectToString` ends** (marshal.c:1936-1983), for every walk result:
* the 50-byte bytes object (:1937) is not allocated: `NULL` with `MemoryError` (:1938-1939);
* the walk ends with `wf.error == WFERR_OK` but `ptr == NULL` (a resize failed, `wf.str == NULL`): `NULL` with
  the pending `MemoryError` (:1980-1983);
* the walk ends with an error code, whether or not a resize failed before: the code decides the exception
  (:1959-1979), replacing the pending `MemoryError`;
* otherwise the bytes written are returned (the final shrinking `_PyBytes_Resize` :1951-1955 does not fail on
  the allocator abstraction);
* the allocator `none` never refuses a size, so `none` is the default that leaves every walk as in `Write.lean`
  (up to the `PY_SSIZE_T_MAX` overflow of `w_reserve`). -/
def WfDumpsEnd : Prop :=
  (∀ (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (ac : Bool),
    allocFails alloc 50 = true → dumpsCore cfg alloc h v version ac = .error memErr) ∧
  (∀ (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (ac : Bool) (s : WFile),
    allocFails alloc 50 = false → walkFile cfg alloc h v version ac = (.ok (), s) → s.failed = true →
    dumpsCore cfg alloc h v version ac = .error memErr) ∧
  (∀ (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (ac : Bool) (e : WErr) (s : WFile),
    allocFails alloc 50 = false → walkFile cfg alloc h v version ac = (.error e, s) →
    dumpsCore cfg alloc h v version ac = .error e.toPy) ∧
  (∀ (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (ac : Bool) (s : WFile),
    allocFails alloc 50 = false → walkFile cfg alloc h v version ac = (.ok (), s) → s.failed = false →
    dumpsCore cfg alloc h v version ac = .ok s.out) ∧
  (∀ n, allocFails none n = false) ∧
  WErr.noMemory.toPy = memErr

theorem wfDumpsEnd_proven : WfDumpsEnd := by
  refine ⟨?_, ?_, ?_, ?_, fun _ => rfl, rfl⟩
  · intro cfg alloc h v version ac ha
    simp [dumpsCore, ha, memErr, WErr.toPy]
  · intro cfg alloc h v version ac s ha hw hf
    simp [dumpsCore, ha, hw, hf, memErr, WErr.toPy]
  · intro cfg alloc h v version ac e s ha hw
    simp [dumpsCore, ha, hw]
  · intro cfg alloc h v version ac s ha hw hf
    simp [dumpsCore, ha, hw, hf]

/-- Whether the walk of `marshal.dumps` refused a resize: the writer ends with `ptr == NULL`. The writer survives
an error in `ExceptT WErr (StateM WFile)`, so this is also true when an error code was set after the refusal. -/
def refused (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (ac : Bool) : Bool :=
  (walkFile cfg alloc h v version ac).2.failed

/-- **"If a resize is refused, `marshal.dumps` raises `MemoryError`."** The natural reading of
`PyErr_NoMemory()` being set when `_PyBytes_Resize` fails (:163-166) and of the `MemoryError` that
`_PyMarshal_WriteObjectToString` then returns (:1980-1983); no hypothesis but the refusal. -/
def ResizeRefusedRaisesMemoryError : Prop :=
  ∀ (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (ac : Bool),
    refused cfg alloc h v version ac = true → dumpsCore cfg alloc h v version ac = .error memErr

/-- `[b'\0' * 100, object()]`: a list of a bytes object and an object marshal cannot write. -/
def maskHeap : Heap := [.list [some (.ref 1), some (.ref 2)], .bytes (List.replicate 100 0), .other "object"]

def maskCfg : WCfg := { unique := fun _ => true, stack := 10 }

/-- Refuted: with an allocator that refuses sizes above 100 bytes, writing the 100-byte bytes object asks for a
bigger buffer and is refused (`ptr` becomes `NULL`, no error code); the walk goes on to `object()`, which sets
`WFERR_UNMARSHALLABLE`, and that code replaces the pending `MemoryError` (:1959-1979):
`ValueError('unmarshallable object')`. CPython 3.15.2 does exactly this (`bugs/pickle-marshal-dumps-resize-failure-masked.yaml`). -/
theorem resizeRefusedRaisesMemoryError_refuted : ¬ ResizeRefusedRaisesMemoryError := by
  intro hc
  have hr : refused maskCfg (some 100) maskHeap (.ref 0) 4 false = true := by decide +kernel
  have h := hc maskCfg (some 100) maskHeap (.ref 0) 4 false hr
  have h2 : dumpsCore maskCfg (some 100) maskHeap (.ref 0) 4 false = .error (.valueError "unmarshallable object") := by
    decide +kernel
  rw [h2] at h
  cases h

/-- **`w_reserve` and the writers that call it.** The arithmetic of `w_reserve` (`WReserve`: the new size, the
`PY_SSIZE_T_MAX` overflow, `WFERR_NOMEMORY` as `MemoryError`) together with the buffer steps `w_byte` and
`w_string` take through it, including the refused `_PyBytes_Resize` (`WfBufferSteps`). -/
def WfReserveRow : Prop := WReserve ∧ WfBufferSteps

theorem wfReserveRow_proven : WfReserveRow := ⟨wReserve_proven, wfBufferSteps_proven⟩

end PyLean.Pickle.Marshal.Wf
