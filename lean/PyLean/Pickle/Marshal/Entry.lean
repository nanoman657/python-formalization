import PyLean.Pickle.Marshal.RefProps
import PyLean.Pickle.Marshal.Pieces

/-!
# `marshal`: the C entry points and what `read_object` and `dumpsCore` report

* `PyMarshal_ReadObjectFromString` (Python/marshal.c:1907-1925) and `PyMarshal_WriteObjectToString`
  (:1986-1990): the C API calls. They are `marshal.loads` and `marshal.dumps` with `allow_code`
  fixed to 1.
* `read_object` (:1786-1804): the `TypeError` that ends a walk that returns `NULL` with no exception
  set, and the depth check of `r_object` (:1208-1223).
* `_PyMarshal_WriteObjectToString` (:1929-1983): the exception for each error code.

The audit events (`marshal.loads`, `marshal.load`, `marshal.dumps`) run Python code in a hook (`Cfg.audit`,
`WCfg.audit`). Statements about `loadsCore` and `dumpsCore` are about the walk with no hook installed;
`ReaderAudit` (below) and `AuditHookOutcomes` (AuditHook.lean) say what a hook does.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-! ## `PyMarshal_ReadObjectFromString` and `PyMarshal_WriteObjectToString` -/

/-- `PyMarshal_ReadObjectFromString(str, len)`: the same walk as `marshal.loads`, with
`rf.allow_code = 1` (marshal.c:1913) and no `Py_buffer`. -/
def pyMarshalReadObjectFromString (cfg : Cfg) (data : List Nat) : Py (Val × Heap) :=
  match (readObject { cfg with allowCode := true } (loadsFuel data)).run { data } with
  | .ok (v, s) => .ok (v, s.heap)
  | .error e => .error e

/-- `PyMarshal_WriteObjectToString(x, version)`: `_PyMarshal_WriteObjectToString(x, version, 1)`. -/
def pyMarshalWriteObjectToString (cfg : WCfg) (h : Heap) (v : Val) (version : Int) :
    Py (List Nat) :=
  dumpsCore cfg h v version true

/-! ## The head of `r_object` -/

theorem rObject_depth_limit (cfg : Cfg) (fuel depth : Nat) (hd : maxDepth ≤ depth) (s : RSt)
    (c : Nat) (rest : List Nat) (hc : c < 256) (hs : s.data.drop s.pos = c :: rest) :
    (rObject cfg (fuel + 1) depth).run s = .error (.valueError "recursion limit exceeded") := by
  have hdep : depth + 1 > maxDepth := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs hc]
  simp only [hdep, ite_true]
  rfl

theorem rObject_none (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt)
    (rest : List Nat) (hs : s.data.drop s.pos = 78 :: rest) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some .none, { s with pos := s.pos + 1 }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s 78 rest hs (by omega)]
  simp only [hdep, ite_false]
  rfl

theorem rObject_null (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (s : RSt)
    (c : Nat) (rest : List Nat) (hc : c = 48 ∨ c = 176) (hs : s.data.drop s.pos = c :: rest) :
    (rObject cfg (fuel + 1) depth).run s = .ok (none, { s with pos := s.pos + 1 }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs (by omega)]
  simp only [hdep, ite_false]
  rcases hc with rfl | rfl <;> (simp only [bind, Except.bind, Nat.reduceMod]; rfl)

theorem rObject_code_disallowed (cfg : Cfg) (hc : cfg.allowCode = false) (fuel depth : Nat)
    (hd : depth + 1 ≤ maxDepth) (s : RSt) (c : Nat) (rest : List Nat) (hcc : c = 99 ∨ c = 227)
    (hs : s.data.drop s.pos = c :: rest) :
    (rObject cfg (fuel + 1) depth).run s =
      .error (.valueError "unmarshalling code objects is disallowed") := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s c rest hs (by omega)]
  simp only [hdep, ite_false]
  rcases hcc with rfl | rfl <;> (simp only [bind, Except.bind, Nat.reduceMod, hc]; rfl)

theorem loadsFuel_cons (c : Nat) (rest : List Nat) :
    loadsFuel (c :: rest) = (4 * rest.length + 11) + 1 := by
  simp [loadsFuel]; omega

theorem loads_null (cfg : Cfg) (c : Nat) (rest : List Nat) (hc : c = 48 ∨ c = 176) :
    loadsCore cfg (c :: rest) = .error (.typeError "NULL object in marshal data for object") := by
  have hc' : c < 256 := by omega
  unfold loadsCore readObjectCore
  rw [loadsFuel_cons]
  have h := rObject_null cfg (4 * rest.length + 11) 0 (by simp [maxDepth]) { data := c :: rest } c rest hc
    (by simp)
  simp only [StateT.run_bind]
  rw [h]
  rfl

theorem loads_empty (cfg : Cfg) : loadsCore cfg [] = .error (eofError "EOF read where object expected") := by
  rfl

theorem loads_none (cfg : Cfg) (rest : List Nat) : loadsCore cfg (78 :: rest) = .ok (.none, []) := by
  unfold loadsCore readObjectCore
  rw [loadsFuel_cons]
  have h := rObject_none cfg (4 * rest.length + 11) 0 (by simp [maxDepth]) { data := 78 :: rest } rest (by simp)
  simp only [StateT.run_bind]
  rw [h]
  rfl

theorem loads_code_disallowed (cfg : Cfg) (hc : cfg.allowCode = false) (c : Nat) (rest : List Nat)
    (hcc : c = 99 ∨ c = 227) :
    loadsCore cfg (c :: rest) = .error (.valueError "unmarshalling code objects is disallowed") := by
  unfold loadsCore readObjectCore
  rw [loadsFuel_cons]
  have h := rObject_code_disallowed cfg hc (4 * rest.length + 11) 0 (by simp [maxDepth]) { data := c :: rest }
    c rest hcc (by simp)
  simp only [StateT.run_bind]
  rw [h]
  rfl

/-- **What `read_object` reports.** Data that is empty is `EOFError "EOF read where object
expected"`. A `TYPE_NULL` byte (with or without `FLAG_REF`) makes `r_object` return `NULL` with no
exception, and `read_object` turns that into `TypeError "NULL object in marshal data for object"`.
`r_object` increments its depth before anything else and refuses a depth past
`MAX_MARSHAL_STACK_DEPTH` with `ValueError "recursion limit exceeded"`: at depth 2000 or more, any
type byte is that error; one below, `TYPE_NONE` reads. The model has no audit hook, so the
`marshal.loads` event is not in the statement. -/
def ReadObjectOutcomes : Prop :=
  (∀ cfg : Cfg, loadsCore cfg [] = .error (eofError "EOF read where object expected")) ∧
  (∀ (cfg : Cfg) (c : Nat) (rest : List Nat), (c = 48 ∨ c = 176) →
    loadsCore cfg (c :: rest) = .error (.typeError "NULL object in marshal data for object")) ∧
  (∀ (cfg : Cfg) (rest : List Nat), loadsCore cfg (78 :: rest) = .ok (.none, [])) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), maxDepth ≤ depth → ∀ (s : RSt) (c : Nat) (rest : List Nat),
    c < 256 → s.data.drop s.pos = c :: rest →
    (rObject cfg (fuel + 1) depth).run s = .error (.valueError "recursion limit exceeded")) ∧
  (∀ (cfg : Cfg) (fuel depth : Nat), depth + 1 ≤ maxDepth → ∀ (s : RSt) (rest : List Nat),
    s.data.drop s.pos = 78 :: rest →
    (rObject cfg (fuel + 1) depth).run s = .ok (some .none, { s with pos := s.pos + 1 }))

theorem readObjectOutcomes_proven : ReadObjectOutcomes :=
  ⟨loads_empty, fun cfg c rest hc => loads_null cfg c rest hc, loads_none,
   fun cfg fuel depth hd s c rest hc hs => rObject_depth_limit cfg fuel depth hd s c rest hc hs,
   fun cfg fuel depth hd s rest hs => rObject_none cfg fuel depth hd s rest hs⟩

/-- **`PyMarshal_ReadObjectFromString` is `marshal.loads` with code allowed.** For every reader
configuration and input, it gives what `marshal.loads(data, allow_code=True)` gives, whatever
`allow_code` the configuration carried. It differs from `marshal.loads(data, allow_code=False)`,
and from the default of `marshal.loads` only in that this is fixed: a `TYPE_CODE` byte (`c`, or
with `FLAG_REF`) is `ValueError "unmarshalling code objects is disallowed"` with `allow_code`
false, and with `allow_code` true the walk goes on (for the lone byte `c` it reads on and finds
the end of the input). -/
def ReadEntryPoint : Prop :=
  (∀ (cfg : Cfg) (data : List Nat),
    pyMarshalReadObjectFromString cfg data = loads { cfg with allowCode := true } data) ∧
  (∀ (cfg : Cfg) (rest : List Nat), cfg.allowCode = false →
    loadsCore cfg (99 :: rest) = .error (.valueError "unmarshalling code objects is disallowed") ∧
    loadsCore cfg (227 :: rest) = .error (.valueError "unmarshalling code objects is disallowed")) ∧
  (∀ cfg : Cfg, cfg.audit (.loads [99]) = .ok () → cfg.audit (.loads [227]) = .ok () →
    pyMarshalReadObjectFromString cfg [99] = .error (eofError "marshal data too short") ∧
    pyMarshalReadObjectFromString cfg [227] = .error (eofError "marshal data too short"))

theorem readEntryPoint_proven : ReadEntryPoint :=
  ⟨fun _ _ => rfl,
   fun cfg rest hc => ⟨loads_code_disallowed cfg hc 99 rest (Or.inl rfl),
     loads_code_disallowed cfg hc 227 rest (Or.inr rfl)⟩,
   fun cfg h1 h2 => ⟨by
      rw [show pyMarshalReadObjectFromString cfg [99] = loads { cfg with allowCode := true } [99] from rfl,
        loads_noHook { cfg with allowCode := true } [99] h1]; rfl,
    by
      rw [show pyMarshalReadObjectFromString cfg [227] = loads { cfg with allowCode := true } [227] from rfl,
        loads_noHook { cfg with allowCode := true } [227] h2]; rfl⟩⟩

/-- **What the audit hook of `read_object` does** (marshal.c:1793-1801). For every reader configuration and
input: `marshal.loads` and `PyMarshal_ReadObjectFromString` raise the event `marshal.loads` with all the bytes
given, trailing bytes included, and a hook that raises ends them with its exception before anything is read; a
hook that returns gives the walk (`loadsCore`). `marshal.load`, once `file.read(0)` has given bytes, raises
`marshal.load` instead, and a hook that raises ends it with its exception. Source: invariant (the event and its
failure path, :1793-1801), sys.audit (Doc/library/sys.rst) and the audit events table. -/
def ReaderAudit : Prop :=
  (∀ (cfg : Cfg) (data : List Nat) (e : PyExc), cfg.audit (.loads data) = .error e →
    loads cfg data = .error e ∧ pyMarshalReadObjectFromString cfg data = .error e) ∧
  (∀ (cfg : Cfg) (data : List Nat), cfg.audit (.loads data) = .ok () →
    loads cfg data = loadsCore cfg data ∧
    pyMarshalReadObjectFromString cfg data = loadsCore { cfg with allowCode := true } data) ∧
  (∀ (cfg : Cfg) (contents : List Nat) (e : PyExc), cfg.audit .load = .error e →
    marshalLoadFile cfg .bytes contents = .error e)

theorem readerAudit_proven : ReaderAudit := by
  refine ⟨fun cfg data e he => ?_, fun cfg data hp => ?_, fun cfg contents e he => ?_⟩
  · refine ⟨by rw [loads_eq, he], ?_⟩
    rw [show pyMarshalReadObjectFromString cfg data = loads { cfg with allowCode := true } data from rfl,
      loads_eq]
    exact (show ({ cfg with allowCode := true } : Cfg).audit (.loads data) = .error e from he) ▸ rfl
  · refine ⟨loads_noHook cfg data hp, ?_⟩
    rw [show pyMarshalReadObjectFromString cfg data = loads { cfg with allowCode := true } data from rfl]
    exact loads_noHook { cfg with allowCode := true } data hp
  · unfold marshalLoadFile
    rw [readObject_run]
    simp only [show ({ data := contents, readable := true } : RSt).readable = true from rfl, ite_true, he]

/-! ## `dumpsCore` of one object -/

theorem wRef_init_any (cfg : WCfg) (h : Heap) (v : Val) (version : Int) :
    ∃ (f : Nat) (t : WSt), (f = 0 ∨ f = 128) ∧
      (wRef cfg h false version v).run { table := if version ≥ 3 then some [] else none } =
        .ok (some f, t) ∧ t.out = [] := by
  have W := wInitRefs_proven
  by_cases hv : version < 3
  · exact ⟨0, _, Or.inl rfl, W.2.2.1 cfg h false version v hv, rfl⟩
  · have hv' : 3 ≤ version := by omega
    by_cases hk : refSkipped cfg h false v
    · exact ⟨0, _, Or.inl rfl, W.2.2.2.2 cfg h false version v hv' hk, rfl⟩
    · exact ⟨128, _, Or.inr rfl, W.2.2.2.1 cfg h false version v hv' hk, rfl⟩

theorem wRef_plain (cfg : WCfg) (h : Heap) (a : Nat) (version : Int)
    (hi : isInternedStr h (.ref a) = false) (hm : marksIncomplete h (.ref a) = false) :
    ∃ t : WSt, (wRef cfg h false version (.ref a)).run
      { table := if version ≥ 3 then some [] else none } =
      .ok (some (if 3 ≤ version ∧ cfg.unique (.ref a) = false then 128 else 0), t) ∧ t.out = [] := by
  unfold wRef
  by_cases hv : version ≥ 3
  · by_cases hu : cfg.unique (.ref a) = true
    · exact ⟨_, by simp [hv, hu, hi, show ¬ version < 3 by omega]; rfl, rfl⟩
    · have hu' : cfg.unique (.ref a) = false := by simpa using hu
      exact ⟨_, by simp [hv, hu', hi, hm, tableGet, show ¬ version < 3 by omega, bit31]; rfl, rfl⟩
  · exact ⟨_, by simp [hv]; rfl, rfl⟩

theorem dumps_obj_ok (wcfg : WCfg) (h : Heap) (a : Nat) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) (hi : isInternedStr h (.ref a) = false)
    (hm : marksIncomplete h (.ref a) = false) (bs : Nat → List Nat)
    (hw : ∀ f, (f = 0 ∨ f = 128) →
      Writes (wComplexObject wcfg h version ac (3 * wcfg.stack + 4 + 1) (0 + 1) (0 + 1) false (.ref a) f)
        (bs f)) :
    dumpsCore wcfg h (.ref a) version ac =
      .ok (bs (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) := by
  have hc : ¬ (0 + 1 > wcfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  obtain ⟨t, hr, ht⟩ := wRef_plain wcfg h a version hi hm
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega, wObject]
  simp only [StateT.run_bind, hc, hd, ite_false]
  rw [hr]
  have hw' := hw (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0) (by split <;> simp) t
  simp only [bind, Except.bind]
  rw [hw']
  simp [ht]

theorem dumps_obj_err (wcfg : WCfg) (h : Heap) (a : Nat) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) (e : WErr)
    (hw : ∀ f, (f = 0 ∨ f = 128) → ∀ s : WSt,
      (wComplexObject wcfg h version ac (3 * wcfg.stack + 4 + 1) (0 + 1) (0 + 1) false (.ref a) f).run s =
        .error e) :
    dumpsCore wcfg h (.ref a) version ac = .error e.toPy := by
  have hc : ¬ (0 + 1 > wcfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  obtain ⟨f, t, hf, hr, ht⟩ := wRef_init_any wcfg h (.ref a) version
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega, wObject]
  simp only [StateT.run_bind, hc, hd, ite_false]
  rw [hr]
  simp only [bind, Except.bind]
  rw [hw f hf t]

theorem dumps_atom (wcfg : WCfg) (h : Heap) (v : Val) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) (c : Nat) (hv : v = .none ∧ c = 78 ∨ v = .stopIter ∧ c = 83 ∨
      v = .ellipsis ∧ c = 46 ∨ v = .false ∧ c = 70 ∨ v = .true ∧ c = 84) :
    dumpsCore wcfg h v version ac = .ok [c] := by
  have hc : ¬ (0 + 1 > wcfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 5) + 1 by omega, wObject]
  simp only [StateT.run_bind, hc, hd, ite_false]
  rcases hv with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> rfl

theorem dumps_other (wcfg : WCfg) (h : Heap) (a : Nat) (t : String) (hx : h.get a = .other t)
    (version : Int) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref a) version ac = .error (.valueError "unmarshallable object") := by
  refine dumps_obj_err wcfg h a version ac hst .unmarshallable ?_
  intro f hf s
  rw [wComplexObject]
  simp only [hx]
  rw [StateT.run_bind, wByte_writes (63 + f) s]
  rfl

theorem dumps_code_disallowed (wcfg : WCfg) (h : Heap) (a : Nat) (c : CodeFields)
    (hx : h.get a = .code c) (version : Int) (hst : 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref a) version false = .error (.valueError "marshalling code objects is disallowed") := by
  refine dumps_obj_err wcfg h a version false hst .codeNotAllowed ?_
  intro f hf s
  rw [wComplexObject]
  simp only [hx]
  rfl

theorem dumps_bytes (wcfg : WCfg) (h : Heap) (a : Nat) (b : List Nat) (hx : h.get a = .bytes b)
    (hb : ∀ c ∈ b, c < 256) (hl : (b.length : Int) ≤ size32Max) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((115 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) ::
        (longLE b.length ++ b)) := by
  refine dumps_obj_ok wcfg h a version ac hst (by simp [isInternedStr, hx]) (by simp [marksIncomplete, hx])
    (fun f => (115 + f) :: (longLE b.length ++ b)) ?_
  intro f hf
  rw [wComplexObject]
  simp only [hx]
  have := (wByte_writes (115 + f)).seq (wPString_writes b hb hl)
  refine this.congr ?_
  have : (115 + f) % 256 = 115 + f := by rcases hf with rfl | rfl <;> rfl
  simp [this]

theorem dumps_float (wcfg : WCfg) (h : Heap) (a : Nat) (x : Binary64.F64) (hx : h.get a = .float x)
    (version : Int) (hv : 1 < version) (ac : Bool) (hst : 1 ≤ wcfg.stack) :
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((103 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) :: leBytes8 x) := by
  refine dumps_obj_ok wcfg h a version ac hst (by simp [isInternedStr, hx]) (by simp [marksIncomplete, hx])
    (fun f => (103 + f) :: leBytes8 x) ?_
  intro f hf
  rw [wComplexObject]
  simp only [hx, hv, ite_true]
  have := (wByte_writes (103 + f)).seq (wFloatBin_writes x)
  refine this.congr ?_
  have : (103 + f) % 256 = 103 + f := by rcases hf with rfl | rfl <;> rfl
  simp [this]

/-- `w_object` refuses a depth past `MAX_MARSHAL_STACK_DEPTH` before it looks at the object. -/
theorem wObject_too_deep (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (sh : Bool) (v : Option Val) (hd : maxDepth ≤ depth) (hc : cstack + 1 ≤ cfg.stack) (s : WSt) :
    (wObject cfg h version ac (fuel + 1) depth cstack sh v).run s = .error .nestedTooDeep := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : depth + 1 > maxDepth := by omega
  rw [wObject]
  simp only [StateT.run_bind, hc', hd', ite_false, ite_true]
  rfl

/-! ## A code object, written with code allowed -/

/-- `m` appends exactly `b` to the output, and may change the table. -/
def WritesOut (m : WM Unit) (b : List Nat) : Prop :=
  ∀ s : WSt, ∃ t : WSt, m.run s = .ok ((), t) ∧ t.out = s.out ++ b

theorem Writes.out {m : WM Unit} {b : List Nat} (h : Writes m b) : WritesOut m b :=
  fun s => ⟨_, h s, rfl⟩

theorem WritesOut.seq {m₁ m₂ : WM Unit} {b₁ b₂ : List Nat} (h₁ : WritesOut m₁ b₁)
    (h₂ : WritesOut m₂ b₂) : WritesOut (do m₁; m₂) (b₁ ++ b₂) := by
  intro s
  obtain ⟨t₁, e₁, o₁⟩ := h₁ s
  obtain ⟨t₂, e₂, o₂⟩ := h₂ t₁
  refine ⟨t₂, ?_, by rw [o₂, o₁, List.append_assoc]⟩
  rw [StateT.run_bind, e₁]
  exact e₂

theorem WritesOut.congr {m : WM Unit} {b b' : List Nat} (h : WritesOut m b) (e : b = b') :
    WritesOut m b' := e ▸ h

theorem wComplete_out (cfg : WCfg) (sh : Bool) (version : Int) (v : Val) :
    WritesOut (wComplete cfg sh version v) [] := by
  intro s
  unfold wComplete
  rcases hs : s.table with _ | t
  · exact ⟨s, by simp [hs]; rfl, by simp⟩
  · by_cases h1 : version < 3
    · exact ⟨s, by simp [hs, h1]; rfl, by simp⟩
    · by_cases h2 : (cfg.unique v && !sh) = true
      · exact ⟨s, by simp [hs, h1, h2]; rfl, by simp⟩
      · exact ⟨{ s with table := some (t.map fun (k, w) => if k == v then (k, w % bit31) else (k, w)) },
          by simp [hs, h1, h2]; rfl, by simp⟩

theorem wObject_none_writes (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (sh : Bool) :
    Writes (wObject cfg h version ac (fuel + 1) depth cstack sh (some .none)) [78] := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s
  rw [wObject]
  simp only [StateT.run_bind, hc', hd', ite_false]
  exact wByte_writes 78 s

/-- A code object whose object fields are all `None` (one byte each), written with code allowed. -/
theorem wComplexObject_code_none (cfg : WCfg) (h : Heap) (version : Int) (fuel depth cstack : Nat)
    (sh : Bool) (a : Nat) (c : CodeFields) (hx : h.get a = .code c) (flag : Nat) (hf : flag ≤ 128)
    (h1 : c.code = .none) (h2 : c.consts = .none) (h3 : c.names = .none)
    (h4 : c.localsplusnames = .none) (h5 : c.localspluskinds = .none) (h6 : c.filename = .none)
    (h7 : c.name = .none) (h8 : c.qualname = .none) (h9 : c.linetable = .none)
    (h10 : c.exceptiontable = .none)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) :
    WritesOut (wComplexObject cfg h version true (fuel + 1 + 1) depth cstack sh (.ref a) flag)
      ((99 + flag) :: (longLE c.argcount ++ (longLE c.posonlyargcount ++ (longLE c.kwonlyargcount ++
        (longLE c.stacksize ++ (longLE c.flags ++ ([78, 78, 78, 78, 78, 78, 78, 78] ++
        (longLE c.firstlineno ++ [78, 78])))))))) := by
  have N := wObject_none_writes cfg h version true fuel depth cstack hd hc false
  rw [wComplexObject]
  simp only [hx, Bool.not_true, Bool.false_eq_true, ite_false, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10]
  have hmod : (99 + flag) % 256 = 99 + flag := by omega
  have K := ((Writes.out (wByte_writes (99 + flag)))).seq (((Writes.out (wLong_writes c.argcount))).seq (((Writes.out (wLong_writes c.posonlyargcount))).seq (((Writes.out (wLong_writes c.kwonlyargcount))).seq (((Writes.out (wLong_writes c.stacksize))).seq (((Writes.out (wLong_writes c.flags))).seq ((N.out).seq ((N.out).seq ((N.out).seq ((N.out).seq ((N.out).seq ((N.out).seq ((N.out).seq ((N.out).seq (((Writes.out (wLong_writes c.firstlineno))).seq ((N.out).seq ((N.out).seq ((wComplete_out cfg sh version (.ref a)))))))))))))))))))
  exact K.congr (by simp [hmod])

theorem dumps_obj_ok_any (wcfg : WCfg) (h : Heap) (a : Nat) (version : Int) (ac : Bool)
    (hst : 1 ≤ wcfg.stack) (bs : Nat → List Nat)
    (hw : ∀ f, (f = 0 ∨ f = 128) →
      WritesOut (wComplexObject wcfg h version ac (3 * wcfg.stack + 4 + 1) (0 + 1) (0 + 1) false (.ref a) f)
        (bs f)) :
    ∃ f, (f = 0 ∨ f = 128) ∧ dumpsCore wcfg h (.ref a) version ac = .ok (bs f) := by
  have hc : ¬ (0 + 1 > wcfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  obtain ⟨f, t, hf, hr, ht⟩ := wRef_init_any wcfg h (.ref a) version
  refine ⟨f, hf, ?_⟩
  unfold dumpsCore dumpsFuel
  rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 4) + 1 + 1 by omega, wObject]
  simp only [StateT.run_bind, hc, hd, ite_false]
  rw [hr]
  obtain ⟨t', e, o⟩ := hw f hf t
  simp only [bind, Except.bind]
  rw [e]
  simp [o, ht]

/-- **`PyMarshal_WriteObjectToString` is `marshal.dumps` with code allowed.** For every writer
configuration, heap, value and version it is `marshal.dumps(x, version, allow_code=True)`. With
`allow_code=False` a code object is `ValueError "marshalling code objects is disallowed"`; with
it allowed, a code object whose object fields are `None` is written as `TYPE_CODE` (`c`, plus
`FLAG_REF` when `w_ref` asked for it), the five 32-bit counts, eight `N`, the first line number
and two more `N`. -/
def WriteEntryPoint : Prop :=
  (∀ (cfg : WCfg) (h : Heap) (v : Val) (version : Int),
    pyMarshalWriteObjectToString cfg h v version = dumpsCore cfg h v version true) ∧
  (∀ (cfg : WCfg) (h : Heap) (a : Nat) (c : CodeFields) (version : Int), h.get a = .code c →
    2 ≤ cfg.stack → c.code = .none → c.consts = .none → c.names = .none →
    c.localsplusnames = .none → c.localspluskinds = .none → c.filename = .none → c.name = .none →
    c.qualname = .none → c.linetable = .none → c.exceptiontable = .none →
    dumpsCore cfg h (.ref a) version false =
      .error (.valueError "marshalling code objects is disallowed") ∧
    ∃ f, (f = 0 ∨ f = 128) ∧ pyMarshalWriteObjectToString cfg h (.ref a) version =
      .ok ((99 + f) :: (longLE c.argcount ++ (longLE c.posonlyargcount ++ (longLE c.kwonlyargcount ++
        (longLE c.stacksize ++ (longLE c.flags ++ ([78, 78, 78, 78, 78, 78, 78, 78] ++
        (longLE c.firstlineno ++ [78, 78])))))))))

theorem writeEntryPoint_proven : WriteEntryPoint := by
  refine ⟨fun _ _ _ _ => rfl, ?_⟩
  intro cfg h a c version hx hst h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
  refine ⟨dumps_code_disallowed cfg h a c hx version (by omega), ?_⟩
  unfold pyMarshalWriteObjectToString
  refine dumps_obj_ok_any cfg h a version true (by omega) _ ?_
  intro f hf
  exact wComplexObject_code_none cfg h version (3 * cfg.stack + 4 - 1) 1 1 false a c hx f
    (by rcases hf with rfl | rfl <;> omega) h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 (by simp [maxDepth])
    (by omega) |>.congr (by simp) |> fun w => by
      have e : 3 * cfg.stack + 4 - 1 + 1 + 1 = 3 * cfg.stack + 4 + 1 := by omega
      rw [e] at w
      exact w

/-- **What `marshal.dumps` reports.** The exception for each error code of
`_PyMarshal_WriteObjectToString` (marshal.c:1959-1979), and the inputs that reach them:
* unmarshallable (`ValueError "unmarshallable object"`): an object of an unsupported type;
* nested too deep (`ValueError "object too deeply nested to marshal"`): `w_object` at depth
  2000 or more, for any object (nesting 2001 lists is the real input, in the difftest);
* code not allowed (`ValueError "marshalling code objects is disallowed"`): a code object with
  `allow_code=False`;
* `NOMEMORY` is `MemoryError` (reached by the float formatter failing or by `w_reserve`, see the
  entries for those); `SET_CHANGED_SIZE` is `RuntimeError "set changed size during iteration"`,
  which only a hook that runs during the set's nested `dumpsCore` (the audit event) can cause, so no
  walk of the model reaches it.
And for values other than ints: `None`, `StopIteration`, `Ellipsis`, `False`, `True` are the one
bytes `N`, `S`, `.`, `F`, `T` at every version, with no reference; a `bytes` object is `s` (with
`FLAG_REF` from version 3 on when shared), its 32-bit length and its bytes; a float is `g` (with
the flag) and its eight little-endian bytes from version 2. The statements assume a C stack with
room for the walk; that `dumpsFuel` suffices for every input is not claimed here. -/
def DumpsOutcomes : Prop :=
  (WErr.unmarshallable.toPy = .valueError "unmarshallable object" ∧
   WErr.nestedTooDeep.toPy = .valueError "object too deeply nested to marshal" ∧
   WErr.codeNotAllowed.toPy = .valueError "marshalling code objects is disallowed" ∧
   WErr.noMemory.toPy = .named "MemoryError" "" ∧
   WErr.setChangedSize.toPy = .named "RuntimeError" "set changed size during iteration") ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (t : String), h.get a = .other t → ∀ (version : Int) (ac : Bool),
    1 ≤ wcfg.stack → dumpsCore wcfg h (.ref a) version ac = .error (.valueError "unmarshallable object")) ∧
  (∀ (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat) (sh : Bool)
    (v : Option Val), maxDepth ≤ depth → cstack + 1 ≤ cfg.stack → ∀ s : WSt,
    (wObject cfg h version ac (fuel + 1) depth cstack sh v).run s = .error .nestedTooDeep) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (c : CodeFields), h.get a = .code c → ∀ (version : Int),
    1 ≤ wcfg.stack → dumpsCore wcfg h (.ref a) version false =
      .error (.valueError "marshalling code objects is disallowed")) ∧
  (∀ (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool), 1 ≤ wcfg.stack →
    dumpsCore wcfg h .none version ac = .ok [78] ∧ dumpsCore wcfg h .stopIter version ac = .ok [83] ∧
    dumpsCore wcfg h .ellipsis version ac = .ok [46] ∧ dumpsCore wcfg h .false version ac = .ok [70] ∧
    dumpsCore wcfg h .true version ac = .ok [84]) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (b : List Nat), h.get a = .bytes b → (∀ c ∈ b, c < 256) →
    (b.length : Int) ≤ size32Max → ∀ (version : Int) (ac : Bool), 1 ≤ wcfg.stack →
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((115 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) ::
        (longLE b.length ++ b))) ∧
  (∀ (wcfg : WCfg) (h : Heap) (a : Nat) (x : Binary64.F64), h.get a = .float x → ∀ (version : Int),
    1 < version → ∀ (ac : Bool), 1 ≤ wcfg.stack →
    dumpsCore wcfg h (.ref a) version ac =
      .ok ((103 + (if 3 ≤ version ∧ wcfg.unique (.ref a) = false then 128 else 0)) :: leBytes8 x))

theorem dumpsOutcomes_proven : DumpsOutcomes := by
  refine ⟨⟨rfl, rfl, rfl, rfl, rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro wcfg h a t hx version ac hst; exact dumps_other wcfg h a t hx version ac hst
  · intro cfg h version ac fuel depth cstack sh v hd hc s
    exact wObject_too_deep cfg h version ac fuel depth cstack sh v hd hc s
  · intro wcfg h a c hx version hst; exact dumps_code_disallowed wcfg h a c hx version hst
  · intro wcfg h version ac hst
    exact ⟨dumps_atom wcfg h .none version ac hst 78 (Or.inl ⟨rfl, rfl⟩),
      dumps_atom wcfg h .stopIter version ac hst 83 (Or.inr (Or.inl ⟨rfl, rfl⟩)),
      dumps_atom wcfg h .ellipsis version ac hst 46 (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))),
      dumps_atom wcfg h .false version ac hst 70 (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)))),
      dumps_atom wcfg h .true version ac hst 84 (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))))⟩
  · intro wcfg h a b hx hb hl version ac hst; exact dumps_bytes wcfg h a b hx hb hl version ac hst
  · intro wcfg h a x hx version hv ac hst; exact dumps_float wcfg h a x hx version hv ac hst

end PyLean.Pickle.Marshal
