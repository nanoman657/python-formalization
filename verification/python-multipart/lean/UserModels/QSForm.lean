import UserModels.Querystring

/-!
`QuerystringParser.write`/`finalize` with `max_size`, and the
`on_field_*` closures of `FormParser.__init__` for
`application/x-www-form-urlencoded`. `fixed := false` mirrors the original
code, `fixed := true` the patch.
-/

namespace UserModels.QS

open UserModels

/-! ## `write` and `finalize` -/

/-- `data_len` after the `max_size` check; `none` is `max_size = inf`. -/
def truncate (max : Option Nat) (size : Nat) (d : Bytes) : Bytes :=
  match max with
  | none => d
  | some m => if size + d.length > m then d.take (m - size) else d

/-- Successive `write` calls: `_current_size` and the parser state persist. -/
def writes (strict : Bool) (max : Option Nat) : P → Nat → List Bytes → Out
  | p, _, [] => some ([], p)
  | p, size, d :: ds =>
    match internalWrite strict p (truncate max size d) with
    | none => none
    | some (es, p') => emit es (writes strict max p' (size + (truncate max size d).length) ds)

/-- `finalize`; the patch makes a strict parser reject a last field without "=". -/
def finalize (fixed strict : Bool) (p : P) : Option (List Ev) :=
  if fixed && strict && p.st == .name then none
  else some (if p.st = .before then [] else [.stop p.hv])

def parse (fixed strict : Bool) (max : Option Nat) (chunks : List Bytes) : Option (List Ev) :=
  match writes strict max {} 0 chunks with
  | none => none
  | some (es, p) => (finalize fixed strict p).map (es ++ ·)

def limit (max : Option Nat) (d : Bytes) : Bytes :=
  match max with
  | none => d
  | some m => d.take m

theorem writes_eq (strict : Bool) (max : Option Nat) (chunks : List Bytes) :
    ∀ (p : P) (size : Nat), Inv p → (∀ m, max = some m → size ≤ m) →
      writes strict max p size chunks =
        steps strict p (limit (max.map (· - size)) chunks.flatten) := by
  induction chunks with
  | nil => intro p size _ _; cases max <;> simp [writes, steps, limit]
  | cons d ds ih =>
    intro p size hp hs
    have hsplit : limit (max.map (· - size)) (d ++ ds.flatten)
        = truncate max size d ++
          limit (max.map (· - (size + (truncate max size d).length))) ds.flatten := by
      cases max with
      | none => simp [truncate, limit]
      | some m =>
        have := hs m rfl
        simp only [limit, truncate, Option.map_some]
        split
        · next h =>
          have hl : (d.take (m - size)).length = m - size := by simp; omega
          rw [hl, show m - (size + (m - size)) = 0 by omega, List.take_zero, List.append_nil,
            List.take_append_of_le_length (by omega)]
        · next h =>
          rw [List.take_append, List.take_of_length_le (by omega),
            show m - size - d.length = m - (size + d.length) by omega]
    have hsize : ∀ m, max = some m → size + (truncate max size d).length ≤ m := by
      intro m hm
      subst hm
      have := hs m rfl
      simp only [truncate]
      split
      · simp; omega
      · omega
    simp only [writes, internalWrite_eq_steps strict p hp, List.flatten_cons, hsplit, steps_append]
    cases h : steps strict p (truncate max size d) with
    | none => rfl
    | some r =>
      obtain ⟨es, p'⟩ := r
      simp only
      rw [ih p' _ (steps_inv strict _ p hp es p' h) hsize]

/-- **Chunking and `MAX_BODY_SIZE`.** Any sequence of writes does exactly what one
write of the first `max_size` bytes of their concatenation does. -/
def ChunkingIrrelevant : Prop :=
  ∀ (fixed strict : Bool) (max : Option Nat) (chunks : List Bytes),
    parse fixed strict max chunks = parse fixed strict none [limit max chunks.flatten]

theorem chunkingIrrelevant_proven : ChunkingIrrelevant := by
  intro fixed strict max chunks
  unfold parse
  rw [writes_eq strict max chunks {} 0 (fun _ => rfl) (fun _ _ => Nat.zero_le _),
    writes_eq strict none [_] {} 0 (fun _ => rfl) (fun _ h => nomatch h)]
  cases max <;> simp [limit]

/-! ## `FormParser`'s field callbacks -/

structure F where
  count : Nat := 0
  size : Nat := 0
  name : Bytes := []                       -- `name_buffer`
  field : Option (Bytes × Bytes) := none   -- `f`: its name and value
  out : List (Bytes × Option Bytes) := []  -- what `on_field` received

def over (max : Option Nat) (x : Nat) : Bool := max.any (fun m => decide (x > m))

structure Limits where
  fields : Option Nat := none
  size : Option Nat := none

def handle (fixed : Bool) (lim : Limits) (f : F) : Ev → Option F
  | .start =>                                             -- on_field_start
    if over lim.fields (f.count + 1) then none else some { f with count := f.count + 1, size := 0 }
  | .name b =>                                            -- on_field_name
    if over lim.size (f.size + 1) then none
    else some { f with size := f.size + 1, name := f.name ++ [b] }
  | .data b =>                                            -- on_field_data
    if over lim.size (f.size + 1) then none
    else
      match f.field with
      | none => some { f with size := f.size + 1, field := some (f.name, [b]), name := [] }
      | some (n, v) => some { f with size := f.size + 1, field := some (n, v ++ [b]) }
  | .stop hv =>                                           -- on_field_end
    match f.field with
    | none =>
      let value := if fixed && hv then some [] else none
      some { f with out := f.out ++ [(f.name, value)], name := [] }
    | some (n, v) => some { f with out := f.out ++ [(n, some v)], field := none }

def handleAll (fixed : Bool) (lim : Limits) : F → List Ev → Option F
  | f, [] => some f
  | f, e :: es =>
    match handle fixed lim f e with
    | none => none
    | some f' => handleAll fixed lim f' es

/-- `FormParser(...)`, `write` each chunk, `finalize`: the fields, or `none` on error.
`MAX_BODY_SIZE` is covered by `ChunkingIrrelevant`. -/
def formFields (fixed strict : Bool) (lim : Limits) (chunks : List Bytes) :
    Option (List (Bytes × Option Bytes)) :=
  match parse fixed strict none chunks with
  | none => none
  | some es => (handleAll fixed lim {} es).map (·.out)

/-! ## The specification: split at "&", then at the first "=" -/

def segments : Bytes → List Bytes
  | [] => [[]]
  | c :: s =>
    match segments s with
    | [] => [[c]]
    | h :: t => if c = AMP then [] :: h :: t else (c :: h) :: t

def pieces (s : Bytes) : List Bytes := (segments s).filter (· ≠ [])

def key (p : Bytes) : Bytes := p.takeWhile (· != EQ)
def val (p : Bytes) : Bytes := (p.dropWhile (· != EQ)).drop 1
def fieldOf (p : Bytes) : Bytes × Option Bytes := (key p, if EQ ∈ p then some (val p) else none)

def fits (lim : Limits) (count : Nat) (ps : List Bytes) : Bool :=
  !(ps.any fun p => over lim.size ((key p).length + (val p).length))
    && (ps = [] || !over lim.fields (count + ps.length))

/-- What strict parsing demands: no "&&", and a "=" in every field. -/
def strictOK (fs : Bool) (s : Bytes) : Bool :=
  (pieces s).all (fun p => decide (EQ ∈ p))
    && ((if fs then (segments s).dropLast else (segments s).tail.dropLast).all (· ≠ []))

/-! ### Facts about `segments` -/

theorem segments_ne_nil (s : Bytes) : segments s ≠ [] := by
  cases s with
  | nil => simp [segments]
  | cons c s =>
    simp only [segments]
    split
    · simp
    · split <;> simp

theorem segments_noAmp (h : Bytes) (hh : AMP ∉ h) : segments h = [h] := by
  induction h with
  | nil => rfl
  | cons c h ih =>
    simp only [List.mem_cons, not_or] at hh
    simp [segments, ih hh.2, Ne.symm hh.1]

theorem segments_amp (h t : Bytes) (hh : AMP ∉ h) : segments (h ++ AMP :: t) = h :: segments t := by
  induction h with
  | nil =>
    simp only [List.nil_append, segments]
    cases hs : segments t with
    | nil => exact absurd hs (segments_ne_nil t)
    | cons a b => simp
  | cons c h ih =>
    simp only [List.mem_cons, not_or] at hh
    simp [segments, ih hh.2, Ne.symm hh.1]

theorem splitAmp (s : Bytes) : AMP ∉ s ∨ ∃ h t, s = h ++ AMP :: t ∧ AMP ∉ h := by
  cases hf : findB AMP s with
  | none => exact Or.inl (findB_none hf)
  | some j =>
    obtain ⟨r, h1, h2, -, -⟩ := findB_some hf
    exact Or.inr ⟨_, r, h1, h2⟩

theorem key_val (p : Bytes) (h : EQ ∈ p) : p = key p ++ EQ :: val p ∧ EQ ∉ key p := by
  induction p with
  | nil => simp at h
  | cons c p ih =>
    by_cases hc : c = EQ
    · simp [key, val, hc]
    · have hm : EQ ∈ p := by
        rcases List.mem_cons.1 h with h | h
        · exact absurd h.symm hc
        · exact h
      have := ih hm
      have hk : key (c :: p) = c :: key p := by simp [key, hc]
      have hv : val (c :: p) = val p := by simp [val, hc]
      rw [hk, hv]
      refine ⟨by simp only [List.cons_append]; rw [← this.1], ?_⟩
      simp [Ne.symm hc, this.2]

theorem key_val_none (p : Bytes) (h : EQ ∉ p) : key p = p ∧ val p = [] := by
  induction p with
  | nil => simp [key, val]
  | cons c p ih =>
    simp only [List.mem_cons, not_or] at h
    have hk : key (c :: p) = c :: key p := by simp [key, Ne.symm h.1]
    have hv : val (c :: p) = val p := by simp [val, Ne.symm h.1]
    rw [hk, hv, (ih h.2).1, (ih h.2).2]
    exact ⟨rfl, rfl⟩

/-! ### One field -/

/-- The events of one non-empty field, and the state the parser is left in. -/
def fieldEvents (p : Bytes) : List Ev := .start :: ((key p).map .name ++ (val p).map .data)

def after (p : Bytes) : P :=
  if EQ ∈ p then { st := .data, fs := false, hv := true } else { st := .name, fs := false, hv := false }

theorem steps_field (strict : Bool) (fs hv : Bool) (p : Bytes) (hne : p ≠ []) (ha : AMP ∉ p)
    (hfs : (fs && strict) = true → True) :
    steps strict { st := .before, fs := fs, hv := hv } p = some (fieldEvents p, after p) := by
  match p, hne with
  | c :: r, _ =>
    have hc : c ≠ AMP := by
      intro h; exact ha (by simp [h])
    -- the first byte starts the field and is then read in the name state
    have hfirst : steps strict { st := .before, fs := fs, hv := hv } (c :: r)
        = emit [.start] (steps strict { st := .name, fs := false, hv := hv } (c :: r)) := by
      simp only [steps, step, hc, if_false]
      cases h : stepName strict { st := .name, fs := false, hv := hv } c with
      | none => simp [emit]
      | some res =>
        obtain ⟨es, p'⟩ := res
        cases h2 : steps strict p' r <;> simp [emit, h2]
    rw [hfirst]
    by_cases he : EQ ∈ c :: r
    · obtain ⟨hsplit, hk⟩ := key_val _ he
      have hka : AMP ∉ key (c :: r) := by
        intro h; exact ha (hsplit ▸ by simp [h])
      have hva : AMP ∉ val (c :: r) := by
        intro h; exact ha (hsplit ▸ by simp [h])
      conv => lhs; arg 2; arg 3; rw [hsplit]
      rw [steps_names strict _ rfl _ hka hk]
      have hstate : (if key (c :: r) = [] then ({ st := .name, fs := false, hv := hv } : P)
            else { st := .name, fs := false, hv := false })
          = { st := .name, fs := false, hv := if key (c :: r) = [] then hv else false } := by
        split <;> rfl
      have hd := steps_datas strict { st := .data, fs := false, hv := true } rfl _ hva []
      rw [List.append_nil] at hd
      simp [hstate, steps, step, stepName, emit_nil, hd, fieldEvents, after, he, emit]
    · have hk := key_val_none _ he
      have := steps_names strict { st := .name, fs := false, hv := hv } rfl (c :: r) ha he []
      rw [List.append_nil, if_neg (List.cons_ne_nil _ _)] at this
      rw [this]
      simp [steps, emit, fieldEvents, after, he, hk.1, hk.2]

theorem over_le {max : Option Nat} {a b : Nat} (h : over max b = false) (hab : a ≤ b) :
    over max a = false := by
  cases max with
  | none => rfl
  | some m => simp [over] at h ⊢; omega

theorem handle_names (fixed : Bool) (lim : Limits) (w : Bytes) :
    ∀ (f : F) (es : List Ev), over lim.size f.size = false →
      handleAll fixed lim f (w.map .name ++ es) =
        if over lim.size (f.size + w.length) then none
        else handleAll fixed lim { f with size := f.size + w.length, name := f.name ++ w } es := by
  induction w with
  | nil => intro f es h; simp [h]
  | cons b w ih =>
    intro f es h
    simp only [List.map_cons, List.cons_append, handleAll, handle, List.length_cons]
    by_cases ho : over lim.size (f.size + 1) = true
    · have : over lim.size (f.size + (w.length + 1)) = true := by
        cases hm : lim.size <;> simp [over, hm] at ho ⊢; omega
      simp [ho, this]
    · simp only [ho, Bool.false_eq_true, if_false]
      rw [ih _ _ (by simpa using ho)]
      simp only [show f.size + 1 + w.length = f.size + (w.length + 1) by omega, List.append_assoc,
        List.singleton_append]

theorem handle_datas_some (fixed : Bool) (lim : Limits) (w : Bytes) :
    ∀ (f : F) (n v : Bytes) (es : List Ev), f.field = some (n, v) → over lim.size f.size = false →
      handleAll fixed lim f (w.map .data ++ es) =
        if over lim.size (f.size + w.length) then none
        else handleAll fixed lim { f with size := f.size + w.length, field := some (n, v ++ w) } es := by
  induction w with
  | nil => intro f n v es hf h; simp [h, ← hf]
  | cons b w ih =>
    intro f n v es hf h
    simp only [List.map_cons, List.cons_append, handleAll, handle, List.length_cons, hf]
    by_cases ho : over lim.size (f.size + 1) = true
    · have : over lim.size (f.size + (w.length + 1)) = true := by
        cases hm : lim.size <;> simp [over, hm] at ho ⊢; omega
      simp [ho, this]
    · simp only [ho, Bool.false_eq_true, if_false]
      rw [ih _ n (v ++ [b]) _ rfl (by simpa using ho)]
      simp only [show f.size + 1 + w.length = f.size + (w.length + 1) by omega, List.append_assoc,
        List.singleton_append]

/-- A form between two fields. -/
def Clean (f : F) : Prop := f.name = [] ∧ f.field = none

/-- One field through the callbacks, closed by `on_field_end`. -/
theorem handle_field (fixed : Bool) (lim : Limits) (p : Bytes) (f : F) (hf : Clean f) :
    ∀ es, handleAll fixed lim f (fieldEvents p ++ .stop (after p).hv :: es) =
      if over lim.fields (f.count + 1) || over lim.size ((key p).length + (val p).length) then none
      else
        handleAll fixed lim
          { count := f.count + 1, size := (key p).length + (val p).length, name := [], field := none,
            out := f.out ++ [(key p,
              if EQ ∈ p then (if val p = [] then (if fixed then some [] else none) else some (val p))
              else none)] } es := by
  intro es
  obtain ⟨hn, hfd⟩ := hf
  have h0 : over lim.size 0 = false := by cases h : lim.size <;> simp [over, h]
  simp only [fieldEvents, List.cons_append, List.append_assoc, handleAll, handle]
  by_cases hc : over lim.fields (f.count + 1) = true
  · simp [hc]
  simp only [hc, Bool.false_eq_true, if_false, Bool.false_or]
  rw [handle_names _ _ _ _ _ (by simpa using h0)]
  simp only [hn, List.nil_append, Nat.zero_add]
  by_cases hk : over lim.size (key p).length = true
  · have : over lim.size ((key p).length + (val p).length) = true := by
      cases hm : lim.size <;> simp [over, hm] at hk ⊢; omega
    simp [hk, this]
  have hk' : over lim.size (key p).length = false := by simpa using hk
  simp only [hk', Bool.false_eq_true, if_false]
  have hhv : (after p).hv = decide (EQ ∈ p) := by
    unfold after; split <;> simp [*]
  cases hv : val p with
  | nil =>
    simp only [List.map_nil, List.nil_append, handleAll, handle, hfd, List.length_nil, Nat.add_zero,
      hk', Bool.false_eq_true, if_false, if_true, hhv]
    by_cases he : EQ ∈ p <;> cases fixed <;> simp [he]
  | cons b w =>
    have he : EQ ∈ p := by
      apply Classical.byContradiction
      intro h
      have := (key_val_none p h).2
      simp [this] at hv
    simp only [List.map_cons, List.cons_append, handleAll, handle, hfd, List.length_cons]
    by_cases ho : over lim.size ((key p).length + 1) = true
    · have : over lim.size ((key p).length + (w.length + 1)) = true := by
        cases hm : lim.size <;> simp [over, hm] at ho ⊢; omega
      simp [ho, this]
    simp only [ho, Bool.false_eq_true, if_false]
    rw [handle_datas_some _ _ _ _ (key p) [b] _ rfl (by simpa using ho)]
    simp only [show (key p).length + 1 + w.length = (key p).length + (w.length + 1) by omega,
      List.singleton_append, handleAll, handle, he, if_true, reduceCtorEq, if_false]

/-! ### The whole body -/

/-- Everything after the writes: finalize, then the callbacks. -/
def run (fixed strict : Bool) (lim : Limits) (p : P) (f : F) (s : Bytes) :
    Option (List (Bytes × Option Bytes)) :=
  match steps strict p s with
  | none => none
  | some (es, p') =>
    match finalize fixed strict p' with
    | none => none
    | some es' => (handleAll fixed lim f (es ++ es')).map (·.out)

theorem formFields_eq_run (fixed strict : Bool) (lim : Limits) (chunks : List Bytes) :
    formFields fixed strict lim chunks = run fixed strict lim {} {} chunks.flatten := by
  unfold formFields parse run
  rw [writes_eq strict none chunks {} 0 (fun _ => rfl) (fun _ h => nomatch h)]
  simp only [Option.map_none, limit]
  cases steps strict {} chunks.flatten with
  | none => rfl
  | some r =>
    obtain ⟨es, p⟩ := r
    cases h : finalize fixed strict p <;> simp [h]

/-- A stale `_has_value` is invisible from the `before` state. -/
theorem run_hv (fixed strict : Bool) (lim : Limits) (b b' : Bool) (s : Bytes) :
    ∀ (fs : Bool) (f : F),
      run fixed strict lim { st := .before, fs := fs, hv := b } f s
        = run fixed strict lim { st := .before, fs := fs, hv := b' } f s := by
  induction s with
  | nil => intro fs f; simp [run, steps, finalize]
  | cons c s ih =>
    intro fs f
    by_cases hc : c = AMP
    · subst hc
      have unfoldAmp : ∀ (h : Bool), ¬(fs && strict) = true →
          run fixed strict lim { st := .before, fs := fs, hv := h } f (AMP :: s)
            = run fixed strict lim { st := .before, fs := true, hv := h } f s := by
        intro h he
        simp [run, steps, step, he, emit_nil]
      by_cases he : (fs && strict) = true
      · simp [run, steps, step, he]
      · rw [unfoldAmp b he, unfoldAmp b' he]; exact ih true f
    · have : step strict { st := .before, fs := fs, hv := b } c
          = step strict { st := .before, fs := fs, hv := b' } c := by
        have hn : stepName strict { st := .name, fs := false, hv := b } c
            = stepName strict { st := .name, fs := false, hv := b' } c := rfl
        simp only [step, hc, if_false, hn]
      simp only [run, steps, this]

theorem fits_cons (lim : Limits) (count : Nat) (p : Bytes) (ps : List Bytes) :
    fits lim count (p :: ps) =
      (!(over lim.fields (count + 1) || over lim.size ((key p).length + (val p).length))
        && fits lim (count + 1) ps) := by
  have hmono : over lim.fields (count + 1 + ps.length) = false → over lim.fields (count + 1) = false :=
    fun h => over_le h (by omega)
  have e : count + (ps.length + 1) = count + 1 + ps.length := by omega
  unfold fits
  cases ps with
  | nil => simp [Bool.and_comm]
  | cons q qs =>
    simp only [List.any_cons, List.length_cons, reduceCtorEq, decide_false, Bool.false_or] at e hmono ⊢
    rw [e]
    cases h1 : over lim.size ((key p).length + (val p).length) <;>
      cases h2 : over lim.fields (count + 1 + (qs.length + 1)) <;>
      cases h3 : over lim.fields (count + 1) <;> simp_all

/-- Lenient parsing: exactly the non-empty "&"-pieces, within the limits. -/
theorem run_lenient (lim : Limits) (s : Bytes) :
    ∀ (fs : Bool) (f : F), Clean f →
      run true false lim { st := .before, fs := fs, hv := false } f s =
        if fits lim f.count (pieces s) then some (f.out ++ (pieces s).map fieldOf) else none := by
  induction hn : s.length using Nat.strongRecOn generalizing s with
  | ind n ih =>
    subst hn
    intro fs f hf
    have fieldEq : ∀ p : Bytes,
        (if EQ ∈ p then (if val p = [] then some [] else some (val p)) else none) = (fieldOf p).2 := by
      intro p
      unfold fieldOf
      by_cases he : EQ ∈ p
      · by_cases hv : val p = [] <;> simp [he, hv]
      · simp [he]
    rcases splitAmp s with hs | ⟨h, t, rfl, hh⟩
    · by_cases he : s = []
      · subst he
        obtain ⟨-, -⟩ := hf
        simp [run, steps, finalize, handleAll, pieces, segments, fits]
      · have hp : pieces s = [s] := by simp [pieces, segments_noAmp s hs, he]
        have hst := steps_field false fs false s he hs (fun _ => trivial)
        have hfin : finalize true false (after s) = some [.stop (after s).hv] := by
          unfold finalize after; split <;> simp
        simp only [run, hst, hfin, hp]
        rw [handle_field true lim s f hf []]
        simp only [if_true, fieldEq, fits_cons]
        cases h1 : (over lim.fields (f.count + 1) || over lim.size ((key s).length + (val s).length)) <;>
          simp [handleAll, fits, fieldOf]
    · have hlen : t.length < (h ++ AMP :: t).length := by simp; omega
      have IH := ih t.length hlen t rfl true
      by_cases he : h = []
      · subst he
        have hp : pieces ([] ++ AMP :: t) = pieces t := by
          have := segments_amp [] t (by simp)
          simp only [List.nil_append] at this ⊢
          simp [pieces, this]
        rw [hp]
        have : run true false lim { st := .before, fs := fs, hv := false } f ([] ++ AMP :: t)
            = run true false lim { st := .before, fs := true, hv := false } f t := by
          simp [run, steps, step, emit_nil]
        rw [this]
        exact IH f hf
      · have hp : pieces (h ++ AMP :: t) = h :: pieces t := by
          simp [pieces, segments_amp h t hh, he]
        have hst := steps_field false fs false h he hh (fun _ => trivial)
        have hamp : step false (after h) AMP
            = some ([.stop (after h).hv], { st := .before, fs := true, hv := false }) ∨
            step false (after h) AMP
            = some ([.stop (after h).hv], { st := .before, fs := true, hv := true }) := by
          unfold after
          split
          · exact Or.inr (by simp [step])
          · exact Or.inl (by simp [step, stepName, show AMP ≠ EQ by decide])
        -- `_has_value` left over from the previous field does not matter
        have hhv : ∀ (b : Bool) (g : F),
            run true false lim { st := .before, fs := true, hv := b } g t
              = run true false lim { st := .before, fs := true, hv := false } g t := by
          intro b g
          exact run_hv true false lim b false t true g
        have hrun : run true false lim { st := .before, fs := fs, hv := false } f (h ++ AMP :: t)
            = if over lim.fields (f.count + 1) || over lim.size ((key h).length + (val h).length) then none
              else run true false lim { st := .before, fs := true, hv := false }
                { count := f.count + 1, size := (key h).length + (val h).length, name := [],
                  field := none, out := f.out ++ [fieldOf h] } t := by
          obtain ⟨b, hb⟩ : ∃ b, step false (after h) AMP
              = some ([.stop (after h).hv], { st := .before, fs := true, hv := b }) := by
            rcases hamp with h | h <;> exact ⟨_, h⟩
          conv => lhs; unfold run
          rw [steps_append, hst]
          simp only [steps, hb]
          rw [← hhv b]
          unfold run
          cases hr : steps false { st := .before, fs := true, hv := b } t with
          | none => simp [emit]
          | some r =>
            obtain ⟨es, p'⟩ := r
            simp only [emit, Option.map_some]
            cases hfin : finalize true false p' with
            | none => simp [finalize] at hfin
            | some es' =>
              simp only [List.append_assoc, List.singleton_append, List.nil_append, List.cons_append]
              rw [handle_field true lim h f hf]
              simp only [if_true, fieldEq]
              split <;> simp [fieldOf]
        rw [hrun, hp, fits_cons]
        cases h1 : (over lim.fields (f.count + 1) || over lim.size ((key h).length + (val h).length))
        · simp only [Bool.false_eq_true, if_false, Bool.not_false, Bool.true_and]
          rw [IH _ ⟨rfl, rfl⟩]
          simp [fieldOf]
        · simp

end UserModels.QS
