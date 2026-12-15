import PyLean.Pickle.Marshal.Utf8Fuel
import PyLean.Pickle.Marshal.CodeAllowed
import PyLean.Pickle.Marshal.NoDisHelpers
import PyLean.Pickle.Marshal.FuelWrite

/-!
# With `allow_code = 1` the reader never raises "unmarshalling code objects is disallowed"

`PyMarshal_ReadObjectFromString` fixes `rf.allow_code = 1` (marshal.c:1913). Every other error the
reader can raise has another message or class, so on **every input** the result is never
`ValueError: unmarshalling code objects is disallowed`, provided the abstract code constructor
(`_PyCode_Validate`, `_PyCode_New`: `Cfg.newCode`) does not raise that message itself, which no
CPython function does.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-! ## The UTF-8 decoder -/

theorem decodeError_notDis (enc : String) (input : UnicodeObj.Bytes) (start stop : Nat) (reason : String) :
    NotDis (UnicodeObj.decodeError enc input start stop reason) := by
  unfold UnicodeObj.decodeError
  split <;> simp [NotDis]

theorem decodeHandlerCall_notDis (h : UnicodeObj.ErrHandler) (enc : String)
    (code : UnicodeObj.EncCode) (input : UnicodeObj.Bytes) (start stop : Nat) (reason : String)
    (e : PyExc) (he : UnicodeObj.decodeHandlerCall h enc code input start stop reason = .error e) :
    NotDis e := by
  unfold UnicodeObj.decodeHandlerCall at he
  dsimp only at he
  repeat' split at he
  all_goals first
    | contradiction
    | (injection he with h2; subst h2; exact decodeError_notDis _ _ _ _ _)
    | (injection he with h2; subst h2; simp [NotDis,
        UnicodeObj.wrongExceptionType])
    | (injection he with h2; subst h2; exact decodeHandlerCall_notDis _ _ _ _ _ _ _ _ ‹_›)

theorem utf8DecodeLoop_notDis (input : UnicodeObj.Bytes) (h : UnicodeObj.ErrHandler) (consumed : Bool) :
    ∀ (fuel pos : Nat) (rest : List Nat) (out : UnicodeObj.Str) (e : PyExc),
      UnicodeObj.utf8DecodeLoop input h consumed fuel pos rest out = .error e → NotDis e
  | 0, _, _, _, e, he => by
    unfold UnicodeObj.utf8DecodeLoop at he
    have h' : (Except.error PyExc.modelFuel : Py (UnicodeObj.Str × Nat)) = .error e := he
    injection h' with h''
    subst h''
    simp [NotDis]
  | _ + 1, _, [], _, e, he => by
    unfold UnicodeObj.utf8DecodeLoop at he
    have h' : (Except.ok _ : Py (UnicodeObj.Str × Nat)) = .error e := he
    cases h'
  | fuel + 1, pos, b0 :: tl, out, e, he => by
    unfold UnicodeObj.utf8DecodeLoop at he
    dsimp only at he
    repeat' split at he
    all_goals first
      | contradiction
      | exact utf8DecodeLoop_notDis input _ consumed fuel _ _ _ _ he
      | (injection he with h2; subst h2; exact decodeHandlerCall_notDis _ _ _ _ _ _ _ _ ‹_›)

/-- `utf8Decode` never raises `EOFError`. -/
theorem utf8Decode_notDis (input : UnicodeObj.Bytes) (h : UnicodeObj.ErrHandler) (e : PyExc)
    (he : UnicodeObj.utf8Decode input h = .error e) : NotDis e := by
  unfold UnicodeObj.utf8Decode at he
  cases hl : UnicodeObj.utf8DecodeLoop input h false (input.length + 1) 0 input [] with
  | error e1 =>
    rw [hl] at he
    have h' : (Except.error e1 : Py UnicodeObj.Str) = .error e := he
    injection h' with h''
    subst h''
    exact utf8DecodeLoop_notDis _ _ _ _ _ _ _ _ hl
  | ok r =>
    rw [hl] at he
    have h' : (Except.ok _ : Py UnicodeObj.Str) = .error e := he
    cases h'

theorem utf8_nd {b : List Nat} (e : PyExc) (he : UnicodeObj.utf8Decode b .surrogatepass = .error e) :
    e ≠ disallowedExc := utf8Decode_notDis _ _ e he

abbrev NoD {α : Type} (m : RM α) : Prop := NoErr (fun e : PyExc => e = disallowedExc) m

theorem NoD.liftPy {α : Type} (x : Py α) (hx : ∀ e, x = .error e → e ≠ disallowedExc) :
    NoD (liftPy x) := by
  cases x with
  | ok a => exact NoErr.pure' _
  | error e => exact NoErr.throw' _ (hx e rfl)

theorem nd_eof (m : String) : eofError m ≠ disallowedExc := by intro h; cases h
theorem nd_type (m : String) : PyExc.typeError m ≠ disallowedExc := by intro h; cases h
theorem nd_named (c m : String) : PyExc.named c m ≠ disallowedExc := by intro h; cases h
theorem nd_fuel : PyExc.modelFuel ≠ disallowedExc := by intro h; cases h
theorem nd_val_lit (m : String) (h : m ≠ "unmarshalling code objects is disallowed") :
    PyExc.valueError m ≠ disallowedExc := by
  intro hh; injection hh with h2; exact h h2

theorem nd_checkSize (what : String) :
    PyExc.valueError s!"bad marshal data ({what} size out of range)" ≠ disallowedExc := by
  apply nd_val_lit
  intro h
  have hts : ∀ s : String, toString s = s := fun _ => rfl
  simp only [hts] at h
  have := congrArg (fun s : String => s.toList.head?) h
  simp [String.toList_append] at this

theorem pyOS_nd (s : List Nat) (start : Nat) (wantEnd : Bool) (ov : Option String) (r : Py Binary64.F64)
    (p : Nat) (h : Binary64.PyOS_string_to_double s start wantEnd ov = some (r, p)) :
    ∀ x, r = .error x → x ≠ disallowedExc := by
  intro x hx hm
  subst hx hm
  unfold Binary64.PyOS_string_to_double at h
  split at h
  · cases h
  · repeat' split at h
    all_goals first
      | (dsimp only at h; injection h with h0; injection h0 with h1 h2; injection h1 with h3
         injection h3 with h4
         exact absurd h4 (by decide))
      | (dsimp only at h; injection h with h0; injection h0 with h1 h2; injection h1 with h3
         injection h3 with h4)
      | (dsimp only at h; injection h with h0; injection h0 with h1 h2; cases h1)
      | (dsimp only at h; simp [disallowedExc] at h)
      | skip

theorem rString_nd (n : Nat) : NoD (rString n) := by
  intro s e h
  rw [rString_run] at h
  split at h
  · cases h; exact nd_eof _
  · cases h

theorem rByte_nd : NoD rByte := by
  intro s e h
  rw [rByte_runF] at h
  split at h
  · cases h
  · cases h; exact nd_eof _

theorem rCode_nd : NoD rCode := by
  intro s e h
  rw [rCode_runF] at h
  split at h
  · cases h
  · cases h; exact nd_eof _

theorem alloc_nd (o : Obj) : NoD (alloc o) := by
  intro s e h
  have e' : (alloc o).run s = (Except.ok (Val.ref s.heap.length, { s with heap := s.heap ++ [o] }) :
      Except PyExc (Val × RSt)) := rfl
  rw [e'] at h; cases h

theorem rRefReserve_nd (flag : Bool) : NoD (rRefReserve flag) := by
  intro s e h
  have e' : (rRefReserve flag).run s =
      if flag = true then
        (if s.refs.length ≥ 0x7ffffffe then .error (.valueError "bad marshal data (index list too large)")
         else .ok (s.refs.length, { s with refs := s.refs ++ [none] }))
      else .ok (0, s) := by
    unfold rRefReserve
    by_cases hf : flag = true <;> by_cases hl : s.refs.length ≥ 0x7ffffffe <;> simp [hf, hl] <;> rfl
  rw [e'] at h
  split at h
  · split at h
    · cases h; exact nd_val_lit _ (by decide)
    · cases h
  · cases h

set_option hygiene false in
macro "nf_n" : tactic => `(tactic| repeat' (first
  | with_reducible exact NoErr.pure' _
  | with_reducible exact NoErr.get'
  | with_reducible exact NoErr.set' _
  | with_reducible exact NoErr.modify' _
  | (with_reducible refine NoErr.throw' _ ?_; first | exact nd_eof _ | exact nd_type _ | exact nd_named _ _ | exact nd_fuel | exact nd_checkSize _ | (apply nd_val_lit; decide))
  | with_reducible refine NoErr.ite_cond (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine NoErr.dite' (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine NoErr.bind' ?_ (fun _ => ?_)
  | with_reducible refine NoErr.map' _ ?_
  | with_reducible exact rString_nd _
  | with_reducible exact rByte_nd
  | with_reducible exact rLong_nd
  | with_reducible exact rLong64_nd
  | with_reducible exact rShort_nd
  | with_reducible exact rPyLong_nd
  | with_reducible exact rFloatBin_nd
  | with_reducible exact rFloatStr_nd
  | with_reducible exact rRefReserve_nd _
  | with_reducible exact rRefInsert_nd _ _ _
  | with_reducible exact rRef_nd _
  | with_reducible exact rRefIf_nd _ _
  | with_reducible exact alloc_nd _
  | with_reducible exact setObj_nd _ _
  | with_reducible exact getObj_nd _
  | with_reducible exact setSlot_nd _ _ _
  | with_reducible exact checkSize_nd _ _
  | with_reducible exact readAscii_nd _ _ _
  | with_reducible exact readUnicode_nd _ _
  | with_reducible exact lowDigits_nd _
  | with_reducible exact digitShorts_nd _ _ _ _ _
  | with_reducible exact ih _ _
  | with_reducible exact ih _
  | with_reducible exact ih
  | with_reducible exact NoD.liftPy _ (fun e he => dictSetItem_notDis _ _ _ _ _ _ _ _ e he)
  | with_reducible exact NoD.liftPy _ (fun e he => setAdd_notDis _ _ _ _ _ _ _ e he)
  | with_reducible exact NoD.liftPy _ (fun e he => utf8_nd e he)
  | dsimp only
  | split))

set_option hygiene false in
macro "nf_nm" : tactic => `(tactic| repeat' (first
  | with_reducible exact NoErr.pure' _
  | with_reducible exact NoErr.get'
  | with_reducible exact NoErr.set' _
  | with_reducible exact NoErr.modify' _
  | (with_reducible refine NoErr.throw' _ ?_; first | exact nd_eof _ | exact nd_type _ | exact nd_named _ _ | exact nd_fuel | exact nd_checkSize _ | (apply nd_val_lit; decide))
  | (exfalso; simp [hA] at hc; done)
  | with_reducible refine NoErr.ite_cond (fun hc => ?_) (fun _ => ?_)
  | with_reducible refine NoErr.dite' (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine NoErr.bind' ?_ (fun _ => ?_)
  | with_reducible refine NoErr.map' _ ?_
  | with_reducible exact rString_nd _
  | with_reducible exact rByte_nd
  | with_reducible exact rLong_nd
  | with_reducible exact rLong64_nd
  | with_reducible exact rShort_nd
  | with_reducible exact rPyLong_nd
  | with_reducible exact rFloatBin_nd
  | with_reducible exact rFloatStr_nd
  | with_reducible exact rRefReserve_nd _
  | with_reducible exact rRefInsert_nd _ _ _
  | with_reducible exact rRef_nd _
  | with_reducible exact rRefIf_nd _ _
  | with_reducible exact alloc_nd _
  | with_reducible exact setObj_nd _ _
  | with_reducible exact getObj_nd _
  | with_reducible exact setSlot_nd _ _ _
  | with_reducible exact checkSize_nd _ _
  | with_reducible exact readAscii_nd _ _ _
  | with_reducible exact readUnicode_nd _ _
  | with_reducible exact lowDigits_nd _
  | with_reducible exact digitShorts_nd _ _ _ _ _
  | with_reducible exact NoD.liftPy _ (fun e he => dictSetItem_notDis _ _ _ _ _ _ _ _ e he)
  | with_reducible exact NoD.liftPy _ (fun e he => setAdd_notDis _ _ _ _ _ _ _ e he)
  | with_reducible exact NoD.liftPy _ (fun e he => utf8_nd e he)
  | with_reducible exact NoD.liftPy _ (fun e he => hNewD _ _ e he)
  | with_reducible exact ih1 _
  | with_reducible exact ih2 _ _ _
  | with_reducible exact ih3 _ _ _ _ _
  | with_reducible exact ih4 _ _
  | with_reducible exact ih5 _ _ _
  | with_reducible exact ih6 _
  | with_reducible exact ih _ _
  | with_reducible exact ih _
  | with_reducible exact ih
  | dsimp only
  | split))

section
variable (cfg : Cfg) (hA : cfg.allowCode = true)
  (hNewD : ∀ h c e, cfg.newCode h c = .error e → e ≠ disallowedExc)

theorem rShort_nd : NoD rShort := by unfold rShort; nf_n
theorem rLong_nd : NoD rLong := by unfold rLong; nf_n
theorem rLong64_nd : NoD rLong64 := by unfold rLong64; nf_n
theorem rFloatBin_nd : NoD rFloatBin := by unfold rFloatBin; nf_n
theorem rRefInsert_nd (o : Val) (idx : Nat) (flag : Bool) : NoD (rRefInsert o idx flag) := by
  unfold rRefInsert; nf_n
theorem rRef_nd (o : Val) : NoD (rRef o) := by unfold rRef; nf_n
theorem rRefIf_nd (flag : Bool) (o : Val) : NoD (rRefIf flag o) := by unfold rRefIf; nf_n
theorem setObj_nd (a : Nat) (o : Obj) : NoD (setObj a o) := by unfold setObj; nf_n
theorem getObj_nd (a : Nat) : NoD (getObj a) := by unfold getObj; nf_n
theorem setSlot_nd (a i : Nat) (x : Val) : NoD (setSlot a i x) := by unfold setSlot; nf_n
theorem checkSize_nd (n : Int) (what : String) : NoD (checkSize n what) := by unfold checkSize; nf_n
theorem readAscii_nd (flag : Bool) (n : Nat) (interned : Bool) : NoD (readAscii flag n interned) := by
  unfold readAscii; nf_n
theorem readUnicode_nd (flag interned : Bool) : NoD (readUnicode flag interned) := by
  unfold readUnicode; nf_n

theorem digitShorts_nd_aux (top : Bool) (cnt : Nat) : ∀ (k j d : Nat), NoD (digitShorts top cnt k j d) := by
  intro k
  induction k with
  | zero => intro j d; unfold digitShorts; nf_n
  | succ k ih => intro j d; unfold digitShorts; nf_n

theorem digitShorts_nd (top : Bool) (cnt k j d : Nat) : NoD (digitShorts top cnt k j d) :=
  digitShorts_nd_aux top cnt k j d

theorem lowDigits_nd_aux : ∀ k : Nat, NoD (lowDigits k) := by
  intro k
  induction k with
  | zero => unfold lowDigits; nf_n
  | succ k ih => unfold lowDigits; nf_n

theorem lowDigits_nd (k : Nat) : NoD (lowDigits k) := lowDigits_nd_aux k

theorem rPyLong_nd : NoD rPyLong := by unfold rPyLong; nf_n

theorem rFloatStr_nd : NoD rFloatStr := by
  unfold rFloatStr
  refine NoErr.bind' rByte_nd (fun n => ?_)
  refine NoErr.bind' (rString_nd n) (fun b => ?_)
  split
  · exact NoErr.throw' _ nd_fuel
  · rename_i r' e hh
    exact NoD.liftPy _ (pyOS_nd _ _ _ _ _ _ hh)
end

theorem reader_nd (cfg : Cfg) (hA : cfg.allowCode = true)
    (hNewD : ∀ h c e, cfg.newCode h c = .error e → e ≠ disallowedExc) : ∀ N : Nat,
    (∀ d, NoD (rObject cfg N d)) ∧
    (∀ d f n, NoD (readTuple cfg N d f n)) ∧
    (∀ d a w i k, NoD (fillSlots cfg N d a w i k)) ∧
    (∀ d a, NoD (dictLoop cfg N d a)) ∧
    (∀ d a k, NoD (setLoop cfg N d a k)) ∧
    (∀ d, NoD (codeField cfg N d)) := by
  intro N
  induction N with
  | zero =>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro d; unfold rObject; exact NoErr.throw' _ nd_fuel
    · intro d f n; unfold readTuple; exact NoErr.throw' _ nd_fuel
    · intro d a w i k; unfold fillSlots; exact NoErr.throw' _ nd_fuel
    · intro d a; unfold dictLoop; exact NoErr.throw' _ nd_fuel
    · intro d a k; unfold setLoop; exact NoErr.throw' _ nd_fuel
    · intro d; unfold codeField; exact NoErr.throw' _ nd_fuel
  | succ n ih =>
    obtain ⟨ih1, ih2, ih3, ih4, ih5, ih6⟩ := ih
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro d; unfold rObject; refine NoErr.bind' rCode_nd (fun code => ?_); nf_nm
    · intro d f n'; unfold readTuple; nf_nm
    · intro d a w i k
      cases k with
      | zero => unfold fillSlots; nf_nm
      | succ k => unfold fillSlots; nf_nm
    · intro d a; unfold dictLoop; nf_nm
    · intro d a k
      cases k with
      | zero => unfold setLoop; nf_nm
      | succ k => unfold setLoop; nf_nm
    · intro d; unfold codeField; nf_nm

/-- **`PyMarshal_ReadObjectFromString` never raises "unmarshalling code objects is disallowed".** For every
input and every reader configuration whose code constructor and audit hook do not raise that message, `loads` with
`allow_code = 1` is never that error. With `allow_code = 0` the same input gives it exactly when the walk meets
a `TYPE_CODE` before anything else fails (`CodeAllowedOnly`). -/
def NeverDisallowed : Prop :=
  ∀ (cfg : Cfg), (∀ h c e, cfg.newCode h c = .error e → e ≠ disallowedExc) →
    (∀ ev e, cfg.audit ev = .error e → e ≠ disallowedExc) → ∀ data : List Nat,
    pyMarshalReadObjectFromString cfg data ≠ .error disallowedExc

theorem neverDisallowed_proven : NeverDisallowed := by
  intro cfg hNewD hAud data hh
  have hA : ({ cfg with allowCode := true } : Cfg).allowCode = true := rfl
  have hn := (reader_nd { cfg with allowCode := true } hA
    (fun h c e he => hNewD h c e he) (loadsFuel data)).1 0
  have hr : NoD (readObjectCore { cfg with allowCode := true } (loadsFuel data)) := by
    unfold readObjectCore
    refine NoErr.bind' hn (fun r => ?_)
    split
    · exact NoErr.pure' _
    · exact NoErr.throw' _ (nd_type _)
  rw [show pyMarshalReadObjectFromString cfg data = loads { cfg with allowCode := true } data from rfl,
    loads_eq] at hh
  change (match cfg.audit (.loads data) with
    | .error e => (Except.error e : Py (Val × Heap))
    | .ok () => loadsCore { cfg with allowCode := true } data) = .error disallowedExc at hh
  cases hau : cfg.audit (.loads data) with
  | error e =>
    rw [hau] at hh
    exact hAud _ e hau (by cases hh; rfl)
  | ok u =>
    rw [hau] at hh
    unfold loadsCore at hh
    generalize hrun : (readObjectCore { cfg with allowCode := true } (loadsFuel data)).run { data } = x at hh
    cases x with
    | ok p => cases hh
    | error e =>
      cases hh
      exact hr { data } _ hrun rfl

end PyLean.Pickle.Marshal
