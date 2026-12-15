import PyLean.Pickle.Marshal.FileFlagErrs

/-!
# `marshal.load` on bytes: the reader agrees with `loads` up to `toFileErr`

`FileLoadBytes` (Pieces.lean) says that `marshal.load` on a file whose `read(0)` gives bytes
returns what `marshal.loads` returns on the same bytes, except for the short-read message.

The proof is a two-sided simulation. `SimPair R m n` says: run `m` from a bytes state
(`readable = false`) and `n` from a file state (`readable = true`), with the shared reader fields
equal (`Agree`). Then the results are related by `R` on values, `Agree` on states, and the errors
satisfy `f = toFileErr e`. Every reader primitive is related to itself. The only primitive that
reads the flag is `rString`, and its two messages are exactly the pair `toFileErr` relates.

The relation is closed under `>>=`, so the mutual reader (`rObject` and its helpers) is handled by
induction on its fuel.
-/

namespace PyLean.Pickle.Marshal

open PyLean

/-- The reader fields that a bytes run and a file run share: everything but `readable` (the hash cache is a reader field, so a bytes run and a file run keep it equal). -/
def Agree (s t : RSt) : Prop :=
  s.data = t.data ∧ s.pos = t.pos ∧ s.refs = t.refs ∧ s.heap = t.heap ∧ s.hashed = t.hashed

/-- Snapshots from `get`: agreeing states whose flags are the bytes flag and the file flag. -/
def AgreeR (a b : RSt) : Prop := Agree a b ∧ a.readable = false ∧ b.readable = true

/-- The two results of one simulated step. Successful results: related values, agreeing states,
and the bytes state without the flag and the file state with it. Errors: the file error is the
bytes error passed through `toFileErr`. -/
def SimRes {α β : Type} (R : α → β → Prop) :
    Except PyExc (α × RSt) → Except PyExc (β × RSt) → Prop
  | .ok (a, s), .ok (b, t) => R a b ∧ Agree s t ∧ s.readable = false ∧ t.readable = true
  | .error e, .error f => f = toFileErr e
  | _, _ => False

/-- `m` run from a bytes state and `n` run from a file state are related. -/
def SimPair {α β : Type} (R : α → β → Prop) (m : RM α) (n : RM β) : Prop :=
  ∀ s t : RSt, s.readable = false → t.readable = true → Agree s t → SimRes R (m.run s) (n.run t)

/-! ## Combinators -/

theorem sim_pure {α β : Type} {R : α → β → Prop} {a : α} {b : β} (h : R a b) :
    SimPair R (pure a : RM α) (pure b : RM β) := by
  intro s t hs ht hst
  exact ⟨h, hst, hs, ht⟩

theorem sim_get : SimPair AgreeR (get : RM RSt) (get : RM RSt) := by
  intro s t hs ht hst
  exact ⟨⟨hst, hs, ht⟩, hst, hs, ht⟩

theorem sim_modify (f : RSt → RSt) (hA : ∀ s t, Agree s t → Agree (f s) (f t))
    (hR : ∀ s, (f s).readable = s.readable) : SimPair Eq (modify f) (modify f) := by
  intro s t hs ht hst
  exact ⟨rfl, hA s t hst, by rw [hR]; exact hs, by rw [hR]; exact ht⟩

theorem sim_throw {α β : Type} {R : α → β → Prop} {e : PyExc} (h : toFileErr e = e) :
    SimPair R (throw e : RM α) (throw e : RM β) := by
  intro _ _ _ _ _
  exact h.symm

theorem sim_liftPy {α : Type} {p : Py α} (hp : ∀ e, p = .error e → toFileErr e = e) :
    SimPair Eq (liftPy p) (liftPy p) := by
  intro s t hs ht hst
  cases p with
  | ok a => exact ⟨rfl, hst, hs, ht⟩
  | error e => exact (hp e rfl).symm

theorem sim_bind {α β γ δ : Type} {R : α → β → Prop} {S : γ → δ → Prop}
    {m : RM α} {n : RM β} {f : α → RM γ} {g : β → RM δ}
    (hm : SimPair R m n) (hf : ∀ a b, R a b → SimPair S (f a) (g b)) :
    SimPair S (m >>= f) (n >>= g) := by
  intro s t hs ht hst
  have h := hm s t hs ht hst
  show SimRes S ((m.run s) >>= fun p => (f p.1).run p.2) ((n.run t) >>= fun p => (g p.1).run p.2)
  revert h
  cases m.run s with
  | error e =>
    cases n.run t with
    | error f => intro h; exact h
    | ok _ => intro h; exact h.elim
  | ok p =>
    obtain ⟨a, s1⟩ := p
    cases n.run t with
    | error _ => intro h; exact h.elim
    | ok q =>
      obtain ⟨b, t1⟩ := q
      intro h
      exact hf a b h.1 s1 t1 h.2.2.1 h.2.2.2 h.2.1

/-- `set X` on the bytes side and `set Y` on the file side, with agreeing states. -/
theorem sim_set {X Y : RSt} (h : Agree X Y) (hx : X.readable = false) (hy : Y.readable = true) :
    SimPair Eq (set X : RM Unit) (set Y : RM Unit) := by
  intro _ _ _ _ _
  exact ⟨rfl, h, hx, hy⟩

/-- Binding a diagonal computation to a diagonal continuation. -/
theorem sim_dbind {α γ : Type} {m : RM α} {f : α → RM γ} (hm : SimPair Eq m m)
    (hf : ∀ a, SimPair Eq (f a) (f a)) : SimPair Eq (m >>= f) (m >>= f) :=
  sim_bind hm fun a b h => by subst h; exact hf a

theorem sim_dite {α : Type} (c : Prop) [Decidable c] {A B : RM α}
    (ha : SimPair Eq A A) (hb : SimPair Eq B B) :
    SimPair Eq (if c then A else B) (if c then A else B) := by
  by_cases hc : c
  · rw [if_pos hc]; exact ha
  · rw [if_neg hc]; exact hb

theorem sim_dpure {α : Type} (a : α) : SimPair Eq (pure a : RM α) (pure a : RM α) :=
  sim_pure rfl

theorem sim_dthrow {α : Type} {e : PyExc} (h : e ≠ shortExc) :
    SimPair Eq (throw e : RM α) (throw e : RM α) :=
  sim_throw (toFileErr_of_ne h)

/-! ## Primitives that read the flag or the buffer -/

/-- The run of `rString` on any state: the one place the flag changes the result. -/
theorem rString_run (n : Nat) (s : RSt) :
    (rString n).run s =
      if s.data.length - s.pos < n then
        .error (eofError (if s.readable then "EOF read where not expected"
          else "marshal data too short"))
      else .ok ((s.data.drop s.pos).take n, { s with pos := s.pos + n }) := by
  unfold rString
  by_cases h : s.data.length - s.pos < n <;> simp [h] <;> rfl

theorem sim_rString (n : Nat) : SimPair Eq (rString n) (rString n) := by
  intro s t hs ht hst
  obtain ⟨hd, hp, hr, hh, hc⟩ := hst
  have hlen : s.data.length - s.pos = t.data.length - t.pos := by rw [hd, hp]
  rw [rString_run, rString_run, hs, ht]
  by_cases h : s.data.length - s.pos < n
  · have h' : t.data.length - t.pos < n := by rw [← hlen]; exact h
    simp only [h, h', if_true, Bool.false_eq_true, if_false]
    rfl
  · have h' : ¬ t.data.length - t.pos < n := by rw [← hlen]; exact h
    simp only [h, h', if_false]
    refine ⟨?_, ?_, by simpa using hs, by simpa using ht⟩
    · rw [hd, hp]
    · exact ⟨hd, by simp only [hp], hr, hh, hc⟩

/-- The run of `rByte` on any state (marshal.c:935-959). -/
theorem rByte_step (s : RSt) : rByte.run s =
    if s.pos < s.data.length then .ok (s.data.getD s.pos 0 % 256, { s with pos := s.pos + 1 })
    else .error (eofError "EOF read where not expected") := by
  unfold rByte
  by_cases h : s.pos < s.data.length <;> simp [h] <;> rfl

theorem sim_rByte : SimPair Eq rByte rByte := by
  intro s t hs ht hst
  obtain ⟨hd, hp, hr, hh, hc⟩ := hst
  rw [rByte_step, rByte_step]
  by_cases h : s.pos < s.data.length
  · have h' : t.pos < t.data.length := by rw [← hp, ← hd]; exact h
    simp only [h, h', if_true]
    refine ⟨?_, ?_, by simpa using hs, by simpa using ht⟩
    · rw [hd, hp]
    · exact ⟨hd, by simp only [hp], hr, hh, hc⟩
  · have h' : ¬ t.pos < t.data.length := by rw [← hp, ← hd]; exact h
    simp only [h, h', if_false]
    exact rfl

/-- `rShort`, `rLong`, `rLong64` and `rFloatBin` read a fixed number of bytes with `rString`. -/
theorem sim_rShort : SimPair Eq rShort rShort := by
  unfold rShort
  exact sim_bind (sim_rString 2) fun a _ h => by subst h; exact sim_pure rfl

theorem sim_rLong : SimPair Eq rLong rLong := by
  unfold rLong
  exact sim_bind (sim_rString 4) fun a _ h => by subst h; exact sim_pure rfl

theorem sim_rLong64 : SimPair Eq rLong64 rLong64 := by
  unfold rLong64
  exact sim_bind (sim_rString 8) fun a _ h => by subst h; exact sim_pure rfl

theorem sim_rFloatBin : SimPair Eq rFloatBin rFloatBin := by
  unfold rFloatBin
  exact sim_bind (sim_rString 8) fun a _ h => by subst h; exact sim_pure rfl

/-- `checkSize` raises `ValueError`, which the flag never changes. -/
theorem sim_checkSize (n : Int) (what : String) :
    SimPair Eq (checkSize n what) (checkSize n what) := by
  unfold checkSize
  by_cases h : n < 0 ∨ n > size32Max
  · rw [if_pos h]
    exact sim_throw (toFileErr_of_ne (by simp [shortExc]))
  · rw [if_neg h]
    exact sim_pure rfl

/-! ## Reference table and heap -/

theorem sim_modify_refs (idx : Nat) (o : Option Val) :
    SimPair Eq (modify fun st : RSt => { st with refs := st.refs.set idx o })
      (modify fun st : RSt => { st with refs := st.refs.set idx o }) := by
  refine sim_modify (fun st => { st with refs := st.refs.set idx o }) ?_ fun st => rfl
  intro a b h
  exact ⟨h.1, h.2.1, by simp only [h.2.2.1], h.2.2.2.1, h.2.2.2.2⟩

theorem sim_modify_refs_app (o : Option Val) :
    SimPair Eq (modify fun st : RSt => { st with refs := st.refs ++ [o] })
      (modify fun st : RSt => { st with refs := st.refs ++ [o] }) := by
  refine sim_modify (fun st => { st with refs := st.refs ++ [o] }) ?_ fun st => rfl
  intro a b h
  exact ⟨h.1, h.2.1, by simp only [h.2.2.1], h.2.2.2.1, h.2.2.2.2⟩

theorem sim_modify_heap (n : Nat) (o : Obj) :
    SimPair Eq (modify fun st : RSt => { st with heap := st.heap.set n o })
      (modify fun st : RSt => { st with heap := st.heap.set n o }) := by
  refine sim_modify (fun st => { st with heap := st.heap.set n o }) ?_ fun st => rfl
  intro a b h
  exact ⟨h.1, h.2.1, h.2.2.1, by simp only [h.2.2.2.1], h.2.2.2.2⟩

theorem sim_modify_hashed (c : List Nat) :
    SimPair Eq (modify fun st : RSt => { st with hashed := c })
      (modify fun st : RSt => { st with hashed := c }) := by
  refine sim_modify (fun st => { st with hashed := c }) ?_ fun st => rfl
  intro a b h
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, rfl⟩

theorem sim_getObj (n : Nat) : SimPair Eq (getObj n) (getObj n) := by
  unfold getObj
  exact sim_bind sim_get fun a b h => sim_pure (by rw [h.1.2.2.2.1])

theorem sim_setObj (n : Nat) (o : Obj) : SimPair Eq (setObj n o) (setObj n o) := by
  unfold setObj
  exact sim_modify_heap n o

theorem sim_alloc (o : Obj) : SimPair Eq (alloc o) (alloc o) := by
  unfold alloc
  refine sim_bind sim_get fun a b h => ?_
  have hag : Agree { a with heap := a.heap ++ [o] } { b with heap := b.heap ++ [o] } := by
    obtain ⟨d, p, r, hh, hc⟩ := h.1
    exact ⟨d, p, r, by rw [hh], hc⟩
  refine sim_bind (sim_set hag h.2.1 h.2.2) fun _ _ _ => ?_
  exact sim_pure (by rw [h.1.2.2.2.1])

theorem sim_rRef (o : Val) : SimPair Eq (rRef o) (rRef o) := by
  unfold rRef
  exact sim_bind (sim_modify_refs_app (some o)) fun _ _ _ => sim_pure rfl

theorem sim_rRefInsert (o : Val) (idx : Nat) (flag : Bool) :
    SimPair Eq (rRefInsert o idx flag) (rRefInsert o idx flag) := by
  unfold rRefInsert
  cases flag
  · exact sim_dpure o
  · exact sim_dbind (sim_modify_refs idx (some o)) fun _ => sim_dpure o

theorem sim_rRefIf (flag : Bool) (o : Val) : SimPair Eq (rRefIf flag o) (rRefIf flag o) := by
  unfold rRefIf
  exact sim_dite (flag = true) (sim_rRef o) (sim_dpure o)

/-! ## Exceptions and the object-level reader -/

theorem className_toFileErr (e : PyExc) : (toFileErr e).className = e.className := by
  unfold toFileErr
  split <;> rfl

theorem sim_throw_rel {α β : Type} {R : α → β → Prop} {e f : PyExc} (hf : f = toFileErr e) :
    SimPair R (throw e : RM α) (throw f : RM β) := by
  intro _ _ _ _ _
  exact hf

theorem sim_tryCatch {α : Type} {m : RM α} {h : PyExc → RM α}
    (hm : SimPair Eq m m) (hh : ∀ e f, f = toFileErr e → SimPair Eq (h e) (h f)) :
    SimPair Eq (tryCatch m h) (tryCatch m h) := by
  intro s t hs ht hst
  have hr := hm s t hs ht hst
  show SimRes Eq (tryCatch (m.run s) (fun e => (h e).run s))
    (tryCatch (m.run t) (fun e => (h e).run t))
  revert hr
  cases m.run s with
  | error e =>
    cases m.run t with
    | error f => intro hf; exact hh e f hf s t hs ht hst
    | ok _ => intro hf; exact hf.elim
  | ok p =>
    cases m.run t with
    | error _ => intro hf; exact hf.elim
    | ok _ => intro hf; exact hf

/-- `rCode` (marshal.c:1209-1215): end of input reads as `EOF read where object expected`. -/
theorem sim_rCode : SimPair Eq rCode rCode := by
  unfold rCode
  refine sim_tryCatch sim_rByte fun e f hf => ?_
  subst hf
  show SimPair Eq
    (if (e.className == "EOFError") = true then throw (eofError "EOF read where object expected")
      else throw e)
    (if ((toFileErr e).className == "EOFError") = true
      then throw (eofError "EOF read where object expected") else throw (toFileErr e))
  rw [className_toFileErr]
  by_cases hb : (e.className == "EOFError") = true
  · rw [if_pos hb, if_pos hb]
    exact sim_dthrow (by simp [shortExc, eofError])
  · rw [if_neg hb, if_neg hb]
    exact sim_throw_rel rfl

/-! ## Floats and longs -/

/-- `PyOS_string_to_double` with `overflow_exception == NULL` raises only `ValueError`. -/
theorem pyos_no_short (s : List Nat) (st : Nat) (r : Py Binary64.F64) (p : Nat)
    (h : Binary64.PyOS_string_to_double s st false none = some (r, p)) :
    ∀ e, r = .error e → toFileErr e = e := by
  intro e he
  subst he
  unfold Binary64.PyOS_string_to_double at h
  split at h
  · simp at h
  · dsimp only at h
    split at h
    · simp only [Option.some.injEq, Prod.mk.injEq] at h
      obtain ⟨hr, -⟩ := h
      injection hr with he'
      subst he'
      rfl
    · split at h
      · simp only [Option.some.injEq, Prod.mk.injEq] at h
        obtain ⟨hr, -⟩ := h
        injection hr with he'
        subst he'
        rfl
      · split at h
        · simp_all
        · simp only [Option.some.injEq, Prod.mk.injEq] at h
          obtain ⟨hr, -⟩ := h
          cases hr

theorem sim_rFloatStr : SimPair Eq rFloatStr rFloatStr := by
  unfold rFloatStr
  refine sim_dbind sim_rByte fun n => ?_
  refine sim_dbind (sim_rString n) fun b => ?_
  cases hp : Binary64.PyOS_string_to_double (b ++ [0]) 0 false none with
  | none => simp only [hp]; exact sim_dthrow (by simp [shortExc])
  | some pr =>
    obtain ⟨r, q⟩ := pr
    simp only [hp]
    exact sim_liftPy (pyos_no_short (b ++ [0]) 0 r q hp)

theorem sim_digitShorts (top : Bool) (cnt : Nat) :
    ∀ (r j d : Nat), SimPair Eq (digitShorts top cnt r j d) (digitShorts top cnt r j d)
  | 0, _, d => by
    unfold digitShorts
    exact sim_dpure d
  | r + 1, j, d => by
    unfold digitShorts
    refine sim_dbind sim_rShort fun md => ?_
    by_cases h1 : md < 0 ∨ md > marshalBase
    · simp only [h1, if_true]
      exact sim_dthrow (by simp [shortExc])
    · simp only [h1, if_false]
      by_cases h2 : top ∧ md = 0 ∧ j = cnt - 1
      · simp only [h2, if_true]
        exact sim_dthrow (by simp [shortExc])
      · simp only [h2, if_false]
        exact sim_digitShorts top cnt r (j + 1) _

theorem sim_lowDigits : ∀ (k : Nat), SimPair Eq (lowDigits k) (lowDigits k)
  | 0 => by
    unfold lowDigits
    exact sim_dpure []
  | k + 1 => by
    unfold lowDigits
    refine sim_dbind (sim_digitShorts false marshalRatio marshalRatio 0 0) fun d => ?_
    exact sim_dbind (sim_lowDigits k) fun ds => sim_dpure (d :: ds)

theorem sim_rPyLong : SimPair Eq rPyLong rPyLong := by
  unfold rPyLong
  refine sim_dbind sim_rLong fun n => ?_
  by_cases hn : n < -size32Max ∨ n > size32Max
  · simp only [hn, if_true]
    exact sim_dthrow (by simp [shortExc])
  · simp only [hn, if_false]
    refine sim_dbind (sim_lowDigits _) fun lows => ?_
    exact sim_dbind (sim_digitShorts true _ _ 0 0) fun top => sim_dpure _


/-! ## Functor and small primitives -/

theorem map_eq_bind {α γ : Type} (f : α → γ) (m : RM α) :
    f <$> m = m >>= fun a => pure (f a) := rfl

theorem sim_map {α γ : Type} (f : α → γ) {m : RM α} (hm : SimPair Eq m m) :
    SimPair Eq (f <$> m) (f <$> m) := by
  rw [map_eq_bind]
  exact sim_dbind hm fun a => sim_dpure (f a)

/-- `_read_ascii` (marshal.c:1356-1374). -/
theorem sim_readAscii (flag : Bool) (n : Nat) (interned : Bool) :
    SimPair Eq (readAscii flag n interned) (readAscii flag n interned) := by
  unfold readAscii
  exact sim_dbind (sim_rString n) fun b => sim_dbind (sim_alloc _) fun v =>
    sim_map _ (sim_rRefIf flag v)

/-- `TYPE_INTERNED`/`TYPE_UNICODE` (marshal.c:1376-1406): the only decoder call, whose errors
are never `EOFError` (`utf8Decode_notEof`). -/
theorem sim_readUnicode (flag interned : Bool) :
    SimPair Eq (readUnicode flag interned) (readUnicode flag interned) := by
  unfold readUnicode
  dsimp only
  refine sim_dbind sim_rLong fun x => sim_dbind (sim_checkSize x "string") fun n => ?_
  refine sim_dite (n ≠ 0) ?_ ?_
  · exact sim_dbind (sim_rString n) fun b =>
      sim_dbind (sim_liftPy (p := UnicodeObj.utf8Decode b UnicodeObj.ErrHandler.surrogatepass)
        fun e he => notEof_toFileErr (utf8Decode_notEof _ _ e he)) fun s =>
      sim_dbind (sim_alloc _) fun v => sim_map _ (sim_rRefIf flag v)
  · exact sim_dbind (sim_dpure []) fun s =>
      sim_dbind (sim_alloc _) fun v => sim_map _ (sim_rRefIf flag v)

/-- Binding `get` to a continuation. The continuation is simulated on the two runs' states, which
agree on every field. For a continuation that reads only some fields, the macro rewrites the
second state's fields to the first's, so that both sides become the same term. -/
theorem sim_bindGet {γ : Type} (F : RSt → RM γ)
    (hF : ∀ s t : RSt, s.data = t.data → s.pos = t.pos → s.refs = t.refs → s.heap = t.heap →
      s.hashed = t.hashed → SimPair Eq (F s) (F t)) :
    SimPair Eq (get >>= F) (get >>= F) := by
  intro s t hs ht hst
  have h := hF s t hst.1 hst.2.1 hst.2.2.1 hst.2.2.2.1 hst.2.2.2.2 s t hs ht hst
  show SimRes Eq ((F s).run s) ((F t).run t)
  exact h

/-- `setSlot`: the object at `a` is a tuple or a list; anything else is left alone. -/
theorem sim_setSlot (a i : Nat) (x : Val) : SimPair Eq (setSlot a i x) (setSlot a i x) := by
  unfold setSlot
  refine sim_dbind (sim_getObj a) fun o => ?_
  cases o <;> first | exact sim_setObj _ _ | exact sim_dpure _

/-- `r_ref_reserve` (marshal.c:1147-1160). The state is read with `get`, and the reserved index
is the length of the reference list, which the two sides share. -/
theorem sim_rRefReserve (flag : Bool) :
    SimPair Eq (rRefReserve flag) (rRefReserve flag) := by
  unfold rRefReserve
  refine sim_dite (flag = true) ?_ (sim_dpure 0)
  refine sim_bind sim_get fun a b h => ?_
  rw [← h.1.2.2.1]
  dsimp only
  have hag : Agree { a with refs := a.refs ++ [none] } { b with refs := a.refs ++ [none] } :=
    ⟨h.1.1, h.1.2.1, rfl, h.1.2.2.2.1, h.1.2.2.2.2⟩
  by_cases hc : a.refs.length ≥ 2147483646
  · rw [if_pos hc, if_pos hc]
    exact sim_bind (sim_dthrow (by simp [shortExc])) fun _ _ _ =>
      sim_bind (sim_set hag h.2.1 h.2.2) fun _ _ _ => sim_dpure _
  · rw [if_neg hc, if_neg hc]
    exact sim_bind (sim_set hag h.2.1 h.2.2) fun _ _ _ => sim_dpure _

/-- The `code` object's `newCode` call: its error is never `EOFError`, by `NewCodeNoShort`. -/
theorem sim_newCode (cfg : Cfg) (hN : NewCodeNoShort cfg) (h : Heap) (c : CodeFields) :
    SimPair Eq (liftPy (cfg.newCode h c)) (liftPy (cfg.newCode h c)) :=
  sim_liftPy (fun e he => hN h c e he)

/-! ## The mutual reader

Each step of the reader is one of: a primitive simulated above, a bind, a diagonal `if`, a
`match` on a value the two runs share, a `pure`, a `throw` (never `EOFError`), or a call back
into the mutual family at a smaller fuel. `sim_rm_step` tries these in order; the `get` binds
rewrite the second run's state to the first's (they agree on `refs` and `heap`). -/

macro "sim_rm_step" : tactic => `(tactic| first
  | with_reducible exact sim_dpure _
  | with_reducible exact sim_rByte
  | with_reducible exact sim_rShort
  | with_reducible exact sim_rLong
  | with_reducible exact sim_rLong64
  | with_reducible exact sim_rFloatBin
  | with_reducible exact sim_rFloatStr
  | with_reducible exact sim_rPyLong
  | with_reducible exact sim_rCode
  | with_reducible exact sim_dthrow (by simp [shortExc])
  | with_reducible apply sim_rString
  | with_reducible apply sim_checkSize
  | with_reducible apply sim_alloc
  | with_reducible apply sim_rRefIf
  | with_reducible apply sim_rRefInsert
  | with_reducible apply sim_rRefReserve
  | with_reducible apply sim_readAscii
  | with_reducible apply sim_readUnicode
  | with_reducible apply sim_setSlot
  | with_reducible apply sim_setObj
  | with_reducible apply sim_modify_hashed
  | with_reducible apply sim_getObj
  | with_reducible apply sim_rRef
  | with_reducible apply sim_map
  | with_reducible apply sim_dite
  | with_reducible_and_instances refine sim_bindGet _ (fun s t hd hp hr hh hc => ?_)
    try dsimp only
    try rw [hh]
    try rw [hc]
    try rw [hr]
    try rw [hd]
    try rw [hp]
  | with_reducible refine sim_dbind ?_ fun _ => ?_
  | split)

set_option maxHeartbeats 2000000 in
mutual

theorem sim_rObject (cfg : Cfg) (hN : NewCodeNoShort cfg) :
    ∀ (fuel depth : Nat), SimPair Eq (rObject cfg fuel depth) (rObject cfg fuel depth)
  | 0, _ => by
    unfold rObject
    exact sim_throw (notEof_toFileErr notEof_modelFuel)
  | fuel + 1, depth => by
    rw [rObject]
    refine sim_dbind sim_rCode fun code => ?_
    try dsimp only
    repeat' split
    all_goals repeat' (first
      | with_reducible exact sim_readTuple cfg hN _ _ _ _
      | with_reducible exact sim_rObject cfg hN _ _
      | with_reducible exact sim_fillSlots cfg hN _ _ _ _ _ _
      | with_reducible exact sim_dictLoop cfg hN _ _ _
      | with_reducible exact sim_setLoop cfg hN _ _ _ _
      | with_reducible exact sim_codeField cfg hN _ _
      | with_reducible exact sim_newCode cfg hN _ _
      | sim_rm_step)

theorem sim_readTuple (cfg : Cfg) (hN : NewCodeNoShort cfg) :
    ∀ (fuel depth : Nat) (flag : Bool) (n : Nat),
      SimPair Eq (readTuple cfg fuel depth flag n) (readTuple cfg fuel depth flag n)
  | 0, _, _, _ => by
    unfold readTuple
    exact sim_throw (notEof_toFileErr notEof_modelFuel)
  | fuel + 1, depth, flag, n => by
    unfold readTuple
    try dsimp only
    repeat' (first
      | with_reducible exact sim_fillSlots cfg hN _ _ _ _ _ _
      | sim_rm_step)

theorem sim_fillSlots (cfg : Cfg) (hN : NewCodeNoShort cfg) :
    ∀ (fuel depth a : Nat) (what : String) (i k : Nat),
      SimPair Eq (fillSlots cfg fuel depth a what i k) (fillSlots cfg fuel depth a what i k)
  | 0, _, _, _, _, _ => by
    unfold fillSlots
    exact sim_throw (notEof_toFileErr notEof_modelFuel)
  | _ + 1, _, _, _, _, 0 => by
    unfold fillSlots
    exact sim_dpure _
  | fuel + 1, depth, a, what, i, k + 1 => by
    unfold fillSlots
    try dsimp only
    repeat' (first
      | with_reducible exact sim_rObject cfg hN _ _
      | with_reducible exact sim_fillSlots cfg hN _ _ _ _ _ _
      | sim_rm_step)

theorem sim_dictLoop (cfg : Cfg) (hN : NewCodeNoShort cfg) :
    ∀ (fuel depth a : Nat), SimPair Eq (dictLoop cfg fuel depth a) (dictLoop cfg fuel depth a)
  | 0, _, _ => by
    unfold dictLoop
    exact sim_throw (notEof_toFileErr notEof_modelFuel)
  | fuel + 1, depth, a => by
    unfold dictLoop
    try dsimp only
    repeat' (first
      | with_reducible exact sim_rObject cfg hN _ _
      | with_reducible exact sim_dictLoop cfg hN _ _ _
      | with_reducible exact sim_liftPy (fun e he => notEof_toFileErr (dictSetItem_notEof _ _ _ _ _ _ _ _ e he))
      | sim_rm_step)

theorem sim_setLoop (cfg : Cfg) (hN : NewCodeNoShort cfg) :
    ∀ (fuel depth a k : Nat), SimPair Eq (setLoop cfg fuel depth a k) (setLoop cfg fuel depth a k)
  | 0, _, _, _ => by
    unfold setLoop
    exact sim_throw (notEof_toFileErr notEof_modelFuel)
  | _ + 1, _, _, 0 => by
    unfold setLoop
    exact sim_dpure _
  | fuel + 1, depth, a, k + 1 => by
    unfold setLoop
    try dsimp only
    repeat' (first
      | with_reducible exact sim_rObject cfg hN _ _
      | with_reducible exact sim_setLoop cfg hN _ _ _ _
      | with_reducible exact sim_liftPy (fun e he => notEof_toFileErr (setAdd_notEof _ _ _ _ _ _ _ e he))
      | sim_rm_step)

theorem sim_codeField (cfg : Cfg) (hN : NewCodeNoShort cfg) :
    ∀ (fuel depth : Nat), SimPair Eq (codeField cfg fuel depth) (codeField cfg fuel depth)
  | 0, _ => by
    unfold codeField
    exact sim_throw (notEof_toFileErr notEof_modelFuel)
  | fuel + 1, depth => by
    unfold codeField
    try dsimp only
    repeat' (first
      | with_reducible exact sim_rObject cfg hN _ _
      | sim_rm_step)

end

/-- `read_object` (marshal.c:1786-1806) without the audit hook: a `NULL` top-level object raises
`TypeError`, which is not `EOFError`, so `toFileErr` leaves it alone. -/
theorem sim_readObject (cfg : Cfg) (hN : NewCodeNoShort cfg) (fuel : Nat) :
    SimPair Eq (readObjectCore cfg fuel) (readObjectCore cfg fuel) := by
  unfold readObjectCore
  refine sim_dbind (sim_rObject cfg hN fuel 0) fun o => ?_
  cases o with
  | none => exact sim_throw (notEof_toFileErr (notEof_of_eq_typeError rfl))
  | some v => exact sim_dpure _

/-- The bytes and file entry points agree on every input, given `NewCodeNoShort`.

The bytes run starts with `readable = false`; `marshal.load` starts with `readable = true`
(the `r_string` short-read path). Both start from the same buffer, so the runs agree on their
results except that the file run reports `EOFError` through `toFileErr`. -/
theorem fileLoadBytes_proven : FileLoadBytes := by
  intro cfg hN hA contents
  have hs := sim_readObject cfg hN (loadsFuel contents) { data := contents }
    { data := contents, readable := true } rfl rfl ⟨rfl, rfl, rfl, rfl, rfl⟩
  unfold marshalLoadFile loadsCore
  rw [readObject_run]
  simp only [show ({ data := contents, readable := true } : RSt).readable = true from rfl, ite_true, hA]
  revert hs
  generalize (readObjectCore cfg (loadsFuel contents)).run { data := contents } = A
  generalize (readObjectCore cfg (loadsFuel contents)).run { data := contents, readable := true } = B
  intro hs
  cases A with
  | error e =>
    cases B with
    | error f =>
      simp only [SimRes] at hs
      subst hs
      rfl
    | ok q => exact False.elim hs
  | ok p =>
    cases B with
    | error f => exact False.elim hs
    | ok q =>
      obtain ⟨v, s⟩ := p
      obtain ⟨w, t⟩ := q
      simp only [SimRes] at hs
      obtain ⟨rfl, hAg, -, -⟩ := hs
      simp only [Except.map, Except.mapError, hAg.2.2.2]

end PyLean.Pickle.Marshal
