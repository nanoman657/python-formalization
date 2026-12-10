import PyLean.Pickle.Marshal.WriterContainers
import PyLean.Pickle.Marshal.FuelWrite

/-!
# The audit event of `_PyMarshal_WriteObjectToString`

`PySys_Audit("marshal.dumps", "Oi", x, version)` (marshal.c:1933) runs at the start of the outermost call and
of the nested call a set's sort keys start for each element (:691). A hook is Python code: it can raise, or
change the set that is being walked. `WCfg.audit` is that hook (`AuditRes`, Write.lean).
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
  simp [hn, wByte, wSize, wLong, wErr, size32Max]
  rfl

theorem dumps_set_hook_resize (cfg : WCfg) (h : Heap) (a : Nat) (x : Val) (b : Nat) (version : Int) (ac : Bool)
    (hx : h.get a = .set [x]) (hb : atomByte (some x) = some b)
    (hroot : cfg.audit (.ref a) version = .pass) (hn : cfg.audit x version = .resizeSet)
    (hst : 2 ≤ cfg.stack) :
    dumps cfg h (.ref a) version ac = .error (.named "RuntimeError" "set changed size during iteration") := by
  unfold dumps
  rw [hroot]
  have hw := wObject_atom_writes cfg h version ac (3 * cfg.stack + 2) 0 1 (by simp [maxDepth]) (by omega)
    true (some x) b hb
  have hws : writeString cfg h version ac (3 * cfg.stack + 4) 1 x = .ok (some [b % 256]) := by
    rw [show 3 * cfg.stack + 4 = (3 * cfg.stack + 3) + 1 from rfl, writeString]
    show (match (wObject cfg h version ac (3 * cfg.stack + 2 + 1) 0 1 true (some x)).run
        { table := if version ≥ 3 then some [] else none } with
      | Except.ok (_, s) => Except.ok (some s.out)
      | Except.error (WErr.py e) => Except.error (WErr.py e)
      | Except.error _ => Except.ok none) = _
    rw [hw]
    rfl
  refine dumps_obj_err cfg h a version ac (by omega) .setChangedSize ?_
  intro f hf s
  rw [wComplexObject]
  simp only [hx]
  simp [hn, hws, liftExcept, wByte, wSize, wLong, wErr, size32Max]
  rfl

/-- **What an audit hook can do to `marshal.dumps`** (marshal.c:1933, :691-715). For every heap, version and hook:
* a hook that raises on the outermost call ends `marshal.dumps` with that exception;
* a hook that raises on an element of a set while the set is being walked is replaced by
  `ValueError: unmarshallable object`, whatever it raised;
* a hook that changes the size of the set being walked, with the element otherwise writable, ends in
  `RuntimeError: set changed size during iteration`, the one way to that error, which no walk without a hook reaches;
* a hook that does nothing gives the walk (`dumpsCore`). -/
def AuditHookOutcomes : Prop :=
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool) (e : PyExc),
    cfg.audit v version = .raise e → dumps cfg h v version ac = .error e) ∧
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool),
    (∀ e, cfg.audit v version ≠ .raise e) → dumps cfg h v version ac = dumpsCore cfg h v version ac) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (x : Val) (version : Int) (ac : Bool), h.get a = .set [x] →
    cfg.audit (.ref a) version = .pass → ∀ e, cfg.audit x version = .raise e → 1 ≤ cfg.stack →
    dumps cfg h (.ref a) version ac = .error (.valueError "unmarshallable object")) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (x : Val) (b : Nat) (version : Int) (ac : Bool), h.get a = .set [x] →
    atomByte (some x) = some b → cfg.audit (.ref a) version = .pass → cfg.audit x version = .resizeSet →
    2 ≤ cfg.stack →
    dumps cfg h (.ref a) version ac = .error (.named "RuntimeError" "set changed size during iteration"))

theorem auditHookOutcomes_proven : AuditHookOutcomes :=
  ⟨fun cfg h v version ac e he => dumps_hook_top cfg h v version ac e he,
   fun cfg h v version ac he => dumps_hook_pass cfg h v version ac he,
   fun cfg h a x version ac hx hr e hn hst => dumps_set_hook_raise cfg h a x version ac hx hr e hn hst,
   fun cfg h a x b version ac hx hb hr hn hst => dumps_set_hook_resize cfg h a x b version ac hx hb hr hn hst⟩

end PyLean.Pickle.Marshal
