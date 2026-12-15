import PyLean.Pickle.Marshal.WriterContainers
import PyLean.Pickle.Marshal.FuelWrite
import PyLean.Pickle.Marshal.SetOrder

/-!
# The audit event of `_PyMarshal_WriteObjectToString`

`PySys_Audit("marshal.dumps", "Oi", x, version)` (marshal.c:1933) runs at the start of the outermost call and
of the nested call a set's sort keys start for each element (:672-673). A hook is Python code: it can raise, or
change the set that is being walked. `WCfg.audit` is that hook (`AuditRes`, Write.lean), and `setEntries` the
entries the set branch's loop then meets (:666-702).
-/

namespace PyLean.Pickle.Marshal
open PyLean

theorem dumps_hook_top (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool) (e : PyExc)
    (he : cfg.audit v version = .raise e) : dumps cfg h v version ac = .error e := by
  unfold dumps; rw [he]

theorem dumps_hook_pass (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool)
    (he : ∀ e, cfg.audit v version ≠ .raise e) : dumps cfg h v version ac = dumpsCore cfg h v version ac := by
  unfold dumps
  split
  · rename_i e hh; exact absurd hh (he e)
  · rfl

theorem dumps_set_hook_raise (cfg : WCfg) (h : Heap) (a : Nat) (x : Val) (version : Int) (ac : Bool)
    (hx : h.get a = .set [x]) (hroot : cfg.audit (.ref a) version = .pass) (e : PyExc)
    (hn : cfg.audit x version = .raise e) (hst : 1 ≤ cfg.stack) :
    dumps cfg h (.ref a) version ac = .error (.valueError "unmarshallable object") := by
  unfold dumps
  rw [hroot]
  refine dumps_obj_err cfg h a version ac hst .unmarshallable ?_
  intro f hf s
  rw [wComplexObject]
  simp only [hx]
  simp [setEntries, hn, wByte, wSize, wLong, wErr, size32Max]
  rfl

/-- The hook on the first element removes the second, not yet met: the loop meets one entry of two. -/
theorem dumps_set_hook_remove_later (cfg : WCfg) (h : Heap) (a : Nat) (x y : Val) (b : Nat) (version : Int)
    (ac : Bool) (hx : h.get a = .set [x, y]) (hb : atomByte (some x) = some b)
    (hroot : cfg.audit (.ref a) version = .pass) (hn : cfg.audit x version = .mutate [])
    (hst : 2 ≤ cfg.stack) :
    dumps cfg h (.ref a) version ac = .error (.named "RuntimeError" "set changed size during iteration") := by
  unfold dumps
  rw [hroot]
  have hws := writeString_atom cfg h version ac x b hb hst
  refine dumps_obj_err cfg h a version ac (by omega) .setChangedSize ?_
  intro f hf s
  rw [wComplexObject]
  simp only [hx]
  simp [setEntries, hn, hws, liftExcept, wByte, wSize, wLong, wErr, size32Max]
  rfl

/-- The hook on the only element adds one in a slot after the cursor: the loop meets a second entry. -/
theorem dumps_set_hook_add_later (cfg : WCfg) (h : Heap) (a : Nat) (x y : Val) (b : Nat) (version : Int)
    (ac : Bool) (hx : h.get a = .set [x]) (hb : atomByte (some x) = some b)
    (hroot : cfg.audit (.ref a) version = .pass) (hn : cfg.audit x version = .mutate [y])
    (hst : 2 ≤ cfg.stack) :
    dumps cfg h (.ref a) version ac = .error (.named "RuntimeError" "set changed size during iteration") := by
  unfold dumps
  rw [hroot]
  have hws := writeString_atom cfg h version ac x b hb hst
  refine dumps_obj_err cfg h a version ac (by omega) .setChangedSize ?_
  intro f hf s
  rw [wComplexObject]
  simp only [hx]
  simp [setEntries, hn, hws, liftExcept, wByte, wSize, wLong, wErr, size32Max]
  rfl

/-- **What an audit hook can do to `marshal.dumps`** (marshal.c:1933, :654-713). For every heap, version and hook:
* a hook that raises on the outermost call ends `marshal.dumps` with that exception;
* a hook that does nothing there gives the walk (`dumpsCore`);
* a hook that raises on an element of a set while the set is being walked is replaced by
  `ValueError: unmarshallable object`, whatever it raised;
* a hook that removes an element the loop has not met yet, or adds one in a slot after the cursor, ends in
  `RuntimeError: set changed size during iteration`;
* a change the loop does not notice is not an error: when the loop meets as many atoms as the set had when it
  was counted (the hook removed an element already met, or added one before the cursor, or both), the bytes are
  `<`, that count and the bytes of the entries met, sorted, which need not be the set's elements before or after.
Source: invariant (an error is raised only for a change the loop sees, :667-671, :698-702). -/
def AuditHookOutcomes : Prop :=
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool) (e : PyExc),
    cfg.audit v version = .raise e → dumps cfg h v version ac = .error e) ∧
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool),
    (∀ e, cfg.audit v version ≠ .raise e) → dumps cfg h v version ac = dumpsCore cfg h v version ac) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (x : Val) (version : Int) (ac : Bool), h.get a = .set [x] →
    cfg.audit (.ref a) version = .pass → ∀ e, cfg.audit x version = .raise e → 1 ≤ cfg.stack →
    dumps cfg h (.ref a) version ac = .error (.valueError "unmarshallable object")) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (x y : Val) (b : Nat) (version : Int) (ac : Bool),
    h.get a = .set [x, y] → atomByte (some x) = some b → cfg.audit (.ref a) version = .pass →
    cfg.audit x version = .mutate [] → 2 ≤ cfg.stack →
    dumps cfg h (.ref a) version ac = .error (.named "RuntimeError" "set changed size during iteration")) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (x y : Val) (b : Nat) (version : Int) (ac : Bool),
    h.get a = .set [x] → atomByte (some x) = some b → cfg.audit (.ref a) version = .pass →
    cfg.audit x version = .mutate [y] → 2 ≤ cfg.stack →
    dumps cfg h (.ref a) version ac = .error (.named "RuntimeError" "set changed size during iteration")) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (xs ys : List Val) (version : Int) (ac : Bool), h.get a = .set xs →
    cfg.audit (.ref a) version = .pass → setEntries (cfg.audit · version) true xs.length xs = ys →
    ys.length = xs.length → (∀ y ∈ ys, (atomByte (some y)).isSome) →
    (∀ y ∈ ys, ∀ e, cfg.audit y version ≠ .raise e) → (xs.length : Int) ≤ size32Max → 2 ≤ cfg.stack →
    ∃ f out, (f = 0 ∨ f = 128) ∧ out.Perm (ys.map aByte) ∧ out.Pairwise (· ≤ ·) ∧
      dumps cfg h (.ref a) version ac = .ok ((60 + f) :: (longLE xs.length ++ out)))

theorem auditHookOutcomes_proven : AuditHookOutcomes :=
  ⟨fun cfg h v version ac e he => dumps_hook_top cfg h v version ac e he,
   fun cfg h v version ac he => dumps_hook_pass cfg h v version ac he,
   fun cfg h a x version ac hx hr e hn hst => dumps_set_hook_raise cfg h a x version ac hx hr e hn hst,
   fun cfg h a x y b version ac hx hb hr hn hst => dumps_set_hook_remove_later cfg h a x y b version ac hx hb hr hn hst,
   fun cfg h a x y b version ac hx hb hr hn hst => dumps_set_hook_add_later cfg h a x y b version ac hx hb hr hn hst,
   fun cfg h a xs ys version ac hx hr hent hlen hat hnr hn hst => by
    obtain ⟨f, hf, he⟩ := dumps_set_entries cfg h a xs ys version ac hx hent hlen hat hnr hn hst
    refine ⟨f, _, hf, (sorted_out ys hat).1, (sorted_out ys hat).2, ?_⟩
    rw [dumps_hook_pass cfg h (.ref a) version ac (by rw [hr]; simp)]
    exact he⟩

end PyLean.Pickle.Marshal
