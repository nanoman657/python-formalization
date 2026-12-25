import UserModels.Basic

/-!
`QuerystringParser` (`python_multipart/multipart.py`, `write` and
`_internal_write`, `finalize`) and the field callbacks `FormParser` installs on
it.

A data callback receives a non-empty slice; it is recorded as one event per byte,
so the sequence of events does not depend on how slices are cut. `on_field_end`
carries the parser's `_has_value` attribute (patched code only; the original
never reads it). The cached separator position `sep_pos` is a memo of
`data.find(b"&", i, length)` and is recomputed here. A raised
`QuerystringParseError` or `FormParserError` is `none`.
-/

namespace UserModels.QS

open UserModels

inductive St where
  | before | name | data
  deriving DecidableEq, Repr

inductive Ev where
  | start
  | name (b : UInt8)
  | data (b : UInt8)
  | stop (hasValue : Bool)
  deriving DecidableEq, Repr

/-- `(state, _found_sep, _has_value)`. -/
structure P where
  st : St := .before
  fs : Bool := false
  hv : Bool := false
  deriving DecidableEq, Repr

abbrev Out := Option (List Ev × P)

def emit (es : List Ev) (r : Out) : Out := r.map fun p => (es ++ p.1, p.2)

def findB (c : UInt8) (s : Bytes) : Option Nat := s.findIdx? (· == c)

/-- The `while i < length` loop; `s` is `data[i:length]`. Running out of fuel is
`none`; `loop_eq_steps` shows it never happens. -/
def loop (strict : Bool) : Nat → P → Bytes → Out
  | _, p, [] => some ([], p)
  | 0, _, _ :: _ => none
  | fuel + 1, p, ch :: tl =>
    let s := ch :: tl
    match p.st with
    | .before =>
      if ch = AMP then
        if p.fs && strict then none                       -- "Skipping duplicate ampersand"
        else
          loop strict fuel { p with fs := true }
            (if strict then tl else tl.dropWhile (· == AMP))  -- `_AMPERSAND_RUN_RE`
      else emit [.start] (loop strict fuel { p with st := .name, fs := false } s)
    | .name =>
      let sep := findB AMP s
      let eq := findB EQ (match sep with | some j => s.take j | none => s)
      match eq with
      | some k =>
        emit ((s.take k).map .name) (loop strict fuel { p with st := .data, hv := true } (s.drop (k + 1)))
      | none =>
        let p := { p with hv := false }
        if strict then
          match sep with
          | some _ => none                                -- "we require an equals sign"
          | none => some (s.map .name, p)
        else
          match sep with
          | some j =>
            emit ((s.take j).map .name ++ [.stop false])
              (loop strict fuel { p with st := .before } (s.drop j))
          | none => some (s.map .name, p)
    | .data =>
      match findB AMP s with
      | some j =>
        let es := (s.take j).map .data ++ [.stop p.hv]
        match s.drop (j + 1) with
        | c :: r =>
          if c = AMP then emit es (loop strict fuel { p with st := .before } (s.drop j))
          else emit (es ++ [.start]) (loop strict fuel { p with st := .name } (c :: r))
        | [] => emit es (loop strict fuel { p with st := .before } (s.drop j))
      | none => some (s.map .data, p)

def internalWrite (strict : Bool) (p : P) (d : Bytes) : Out := loop strict (3 * d.length + 3) p d

/-! ## The byte-at-a-time reference machine -/

/-- A byte of a field name, from the `name` state. -/
def stepName (strict : Bool) (p : P) (c : UInt8) : Out :=
  if c = EQ then some ([], { p with st := .data, hv := true })
  else if c = AMP then
    if strict then none else some ([.stop false], { st := .before, fs := true, hv := false })
  else some ([.name c], { p with hv := false })

def step (strict : Bool) (p : P) (c : UInt8) : Out :=
  match p.st with
  | .before =>
    if c = AMP then
      if p.fs && strict then none else some ([], { p with fs := true })
    else emit [.start] (stepName strict { p with st := .name, fs := false } c)
  | .name => stepName strict p c
  | .data =>
    if c = AMP then some ([.stop p.hv], { p with st := .before, fs := true })
    else some ([.data c], p)

def steps (strict : Bool) : P → Bytes → Out
  | p, [] => some ([], p)
  | p, c :: s =>
    match step strict p c with
    | none => none
    | some (es, p') => emit es (steps strict p' s)

theorem steps_append (strict : Bool) (p : P) (a b : Bytes) :
    steps strict p (a ++ b) =
      match steps strict p a with
      | none => none
      | some (es, p') => emit es (steps strict p' b) := by
  induction a generalizing p with
  | nil => cases h : steps strict p b <;> simp [steps, emit, h]
  | cons c a ih =>
    simp only [List.cons_append, steps]
    cases step strict p c with
    | none => rfl
    | some r =>
      obtain ⟨es, p'⟩ := r
      simp only [ih]
      cases h : steps strict p' a with
      | none => rfl
      | some r2 =>
        obtain ⟨es2, p2⟩ := r2
        cases h2 : steps strict p2 b <;> simp [emit, h2]

/-! ### `find` -/

theorem findB_none {c : UInt8} {s : Bytes} (h : findB c s = none) : c ∉ s := by
  simp only [findB, List.findIdx?_eq_none_iff] at h
  intro hc
  simpa using h c hc

theorem findB_some {c : UInt8} {s : Bytes} {j : Nat} (h : findB c s = some j) :
    ∃ r, s = s.take j ++ c :: r ∧ c ∉ s.take j ∧ s.drop j = c :: r ∧ s.drop (j + 1) = r := by
  induction s generalizing j with
  | nil => simp [findB] at h
  | cons x s ih =>
    simp only [findB, List.findIdx?_cons] at h
    by_cases hx : x = c
    · subst hx
      simp at h
      subst h
      exact ⟨s, by simp⟩
    · have hb : (x == c) = false := by simp [hx]
      simp only [hb, Bool.false_eq_true, if_false, Option.map_eq_some_iff] at h
      obtain ⟨k, hk, rfl⟩ := h
      obtain ⟨r, h1, h2, h3, h4⟩ := ih hk
      refine ⟨r, ?_, ?_, by simpa using h3, by simpa using h4⟩
      · simp only [List.take_succ_cons, List.cons_append]; rw [← h1]
      · simp [Ne.symm hx, h2]

theorem steps_names (strict : Bool) (p : P) (hp : p.st = .name) (w : Bytes)
    (h1 : AMP ∉ w) (h2 : EQ ∉ w) (r : Bytes) :
    steps strict p (w ++ r) =
      emit (w.map .name) (steps strict (if w = [] then p else { p with hv := false }) r) := by
  induction w generalizing p with
  | nil => cases h : steps strict p r <;> simp [emit, h]
  | cons c w ih =>
    simp only [List.mem_cons, not_or] at h1 h2
    have hs : step strict p c = some ([.name c], { p with hv := false }) := by
      simp [step, hp, stepName, Ne.symm h1.1, Ne.symm h2.1]
    simp only [List.cons_append, steps, hs]
    rw [ih { p with hv := false } hp h1.2 h2.2]
    have : (if w = [] then ({ p with hv := false } : P) else { p with hv := false })
        = { p with hv := false } := by split <;> rfl
    rw [this]
    cases h : steps strict { p with hv := false } r <;> simp [emit, h]

theorem steps_datas (strict : Bool) (p : P) (hp : p.st = .data) (w : Bytes)
    (h1 : AMP ∉ w) (r : Bytes) :
    steps strict p (w ++ r) = emit (w.map .data) (steps strict p r) := by
  induction w with
  | nil => cases h : steps strict p r <;> simp [emit, h]
  | cons c w ih =>
    simp only [List.mem_cons, not_or] at h1
    have hs : step strict p c = some ([.data c], p) := by simp [step, hp, Ne.symm h1.1]
    simp only [List.cons_append, steps, hs, ih h1.2]
    cases h : steps strict p r <;> simp [emit, h]

theorem emit_emit (a b : List Ev) (r : Out) : emit a (emit b r) = emit (a ++ b) r := by
  cases r <;> simp [emit]

theorem emit_nil (r : Out) : emit [] r = r := by cases r <;> simp [emit]

/-- Skipping a run of "&" after the first one is what the byte machine does. -/
theorem steps_dropAmp (p : P) (hp : p.st = .before) (hfs : p.fs = true) (s : Bytes) :
    steps false p (s.dropWhile (· == AMP)) = steps false p s := by
  induction s with
  | nil => rfl
  | cons c s ih =>
    by_cases hc : c = AMP
    · have hs : step false p c = some ([], p) := by
        obtain ⟨st, fs, hv⟩ := p
        simp only at hp hfs; subst hp hfs
        simp [step, hc]
      rw [List.dropWhile_cons_of_pos (by simp [hc]), ih]
      simp [steps, hs, emit_nil]
    · rw [List.dropWhile_cons_of_neg (by simp [hc])]

def measure (p : P) (s : Bytes) : Nat :=
  3 * s.length + (if p.st = .before then 1 else if s.head? = some AMP then 2 else 0)

/-- `found_sep` is only ever set while the parser is before a field. -/
def Inv (p : P) : Prop := p.st ≠ .before → p.fs = false

/-- The loop with its bulk `find`s does exactly what the byte machine does. -/
theorem loop_eq_steps (strict : Bool) (fuel : Nat) :
    ∀ (p : P) (s : Bytes), Inv p → measure p s < fuel → loop strict fuel p s = steps strict p s := by
  induction fuel with
  | zero => intro p s _ h; omega
  | succ fuel ih =>
    intro p s hinv hm
    match s with
    | [] => simp [loop, steps]
    | ch :: tl =>
      have hdw : (tl.dropWhile (· == AMP)).length ≤ tl.length := (List.dropWhile_sublist _).length_le
      obtain ⟨st, fs, hv⟩ := p
      cases hst : st with
      | before =>
        subst hst
        generalize hp : ({ st := .before, fs := fs, hv := hv } : P) = p at hinv hm ⊢
        have hst : p.st = .before := by rw [← hp]
        simp only [measure, hst, if_true, List.length_cons] at hm
        simp only [loop, hst]
        by_cases hc : ch = AMP
        · simp only [hc, if_true]
          by_cases he : (p.fs && strict) = true
          · have hs : step strict p AMP = none := by simp [step, hst, he]
            simp [he, steps, hs]
          · have hs : step strict p AMP = some ([], { p with fs := true }) := by simp [step, hst, he]
            simp only [he, Bool.false_eq_true, if_false]
            rw [ih, show steps strict p (AMP :: tl) = steps strict { p with fs := true } tl by
              simp [steps, hs, emit_nil]]
            · cases strict
              · simp only [Bool.false_eq_true, if_false]
                rw [hst]; exact steps_dropAmp ⟨.before, true, p.hv⟩ rfl rfl tl
              · rw [hst]; rfl
            · exact fun h => absurd rfl h
            · simp only [measure, hst, if_true]
              cases strict
              · simp only [Bool.false_eq_true, if_false]; omega
              · simp only [if_true]; omega
        · simp only [hc, if_false]
          rw [ih _ _ (fun _ => rfl)]
          · have hs : step strict p ch =
                emit [.start] (step strict { p with st := .name, fs := false } ch) := by
              simp [step, hst, hc]
            simp only [steps, hs]
            cases h : step strict { p with st := .name, fs := false } ch with
            | none => simp [emit]
            | some r =>
              obtain ⟨es, p'⟩ := r
              cases h2 : steps strict p' tl <;> simp [emit, h2]
          · simp [measure, hc]; omega
      | name =>
        subst hst
        generalize hp : ({ st := .name, fs := fs, hv := hv } : P) = p at hinv hm ⊢
        have hst : p.st = .name := by rw [← hp]
        have hfs : p.fs = false := hinv (by simp [hst])
        simp only [measure, hst, reduceCtorEq, if_false, List.length_cons, List.head?_cons,
          Option.some.injEq] at hm
        simp only [loop, hst]
        -- the part of the chunk before the next "&"
        cases hsep : findB AMP (ch :: tl) with
        | none =>
          have hna := findB_none hsep
          simp only
          cases heq : findB EQ (ch :: tl) with
          | some k =>
            obtain ⟨r, hsplit, hnw, -, hdrop⟩ := findB_some heq
            simp only
            rw [ih _ _ (show Inv { p with st := .data, hv := true } from fun _ => hfs), hdrop]
            · conv => rhs; rw [hsplit]
              rw [steps_names strict p hst _ (fun h => hna (List.mem_of_mem_take h)) hnw]
              congr 1
              have : steps strict (if (ch :: tl).take k = [] then p else { p with hv := false }) (EQ :: r)
                  = steps strict { p with st := .data, hv := true } r := by
                split <;> simp [steps, step, hst, stepName, emit_nil]
              rw [this]
            · simp only [measure, reduceCtorEq, if_false]
              have := congrArg List.length hsplit
              simp only [List.length_append, List.length_cons, List.length_take, List.length_drop] at this ⊢
              split <;> omega
          | none =>
            have hne := findB_none heq
            have hnames : steps strict p (ch :: tl)
                = some ((ch :: tl).map .name, { p with hv := false }) := by
              have := steps_names strict p hst (ch :: tl) hna hne []
              simpa [steps, emit] using this
            simp only [hnames]
            cases strict <;> simp [hst]
        | some j =>
          obtain ⟨r, hsplit, hna, hdj, -⟩ := findB_some hsep
          simp only
          cases heq : findB EQ ((ch :: tl).take j) with
          | some k =>
            obtain ⟨r2, hsplit2, hnw, -, hdrop⟩ := findB_some heq
            simp only
            have hkj : k < ((ch :: tl).take j).length := by
              have := congrArg List.length hsplit2
              simp only [List.length_append, List.length_cons, List.length_take] at this ⊢
              omega
            have htk : (ch :: tl).take k = ((ch :: tl).take j).take k := by
              rw [List.take_take]
              have : k ≤ j := by simp only [List.length_take] at hkj; omega
              rw [Nat.min_eq_left this]
            have hfull : ch :: tl = (ch :: tl).take k ++ EQ :: (r2 ++ AMP :: r) := by
              conv => lhs; rw [hsplit, hsplit2]
              simp [htk]
            have hdropk : (ch :: tl).drop (k + 1) = r2 ++ AMP :: r := by
              conv => lhs; rw [hfull]
              have hlen : ((ch :: tl).take k).length = k := by
                simp only [List.length_take] at hkj ⊢; omega
              rw [List.drop_append, List.drop_of_length_le (by omega), hlen]
              simp
            rw [ih _ _ (show Inv { p with st := .data, hv := true } from fun _ => hfs), hdropk]
            · conv => rhs; rw [hfull]
              rw [steps_names strict p hst _ (fun h => hna (by rw [htk] at h; exact List.mem_of_mem_take h))
                (htk ▸ hnw)]
              have : steps strict (if (ch :: tl).take k = [] then p else { p with hv := false })
                  (EQ :: (r2 ++ AMP :: r)) = steps strict { p with st := .data, hv := true } (r2 ++ AMP :: r) := by
                split <;> simp [steps, step, hst, stepName, emit_nil]
              rw [this]
            · simp only [measure, reduceCtorEq, if_false, List.length_drop, List.length_cons]
              split <;> omega
          | none =>
            have hne := findB_none heq
            have hn := steps_names strict p hst _ hna hne (AMP :: r)
            rw [← hsplit] at hn
            have hstAt : (if (ch :: tl).take j = [] then p else ({ p with hv := false } : P)).st = .name := by
              split <;> exact hst
            simp only
            cases strict
            case true =>
              rw [hn]
              have : steps true (if (ch :: tl).take j = [] then p else { p with hv := false }) (AMP :: r)
                  = none := by
                generalize (if (ch :: tl).take j = [] then p else { p with hv := false }) = q at hstAt ⊢
                simp [steps, step, hstAt, stepName, show AMP ≠ EQ by decide]
              rw [this]; rfl
            case false =>
              simp only [Bool.false_eq_true, if_false]
              rw [hn, ih _ _ (fun h => absurd rfl h), hdj]
              · have : steps false (if (ch :: tl).take j = [] then p else { p with hv := false }) (AMP :: r)
                    = emit [.stop false] (steps false { st := .before, fs := true, hv := false } r) := by
                  generalize (if (ch :: tl).take j = [] then p else { p with hv := false }) = q at hstAt ⊢
                  simp [steps, step, hstAt, stepName, show AMP ≠ EQ by decide]
                rw [this, emit_emit]
                have hb : steps false { p with st := .before, hv := false } (AMP :: r)
                    = steps false { st := .before, fs := true, hv := false } r := by
                  simp [steps, step, emit_nil]
                exact congrArg (emit _) hb
              · have hl := congrArg List.length hsplit
                simp only [List.length_append, List.length_cons] at hl
                simp only [measure, if_true, List.length_drop, List.length_cons]
                by_cases hj : j = 0
                · subst hj
                  have : ch = AMP := by simpa using (List.cons.inj (by simpa using hsplit)).1
                  simp [this] at hm; omega
                · split at hm <;> omega
      | data =>
        subst hst
        generalize hp : ({ st := .data, fs := fs, hv := hv } : P) = p at hinv hm ⊢
        have hst : p.st = .data := by rw [← hp]
        have hfs : p.fs = false := hinv (by simp [hst])
        simp only [measure, hst, reduceCtorEq, if_false, List.length_cons, List.head?_cons,
          Option.some.injEq] at hm
        simp only [loop, hst]
        cases hsep : findB AMP (ch :: tl) with
        | none =>
          have hna := findB_none hsep
          have := steps_datas strict p hst (ch :: tl) hna []
          simpa [steps, emit] using this.symm
        | some j =>
          obtain ⟨r, hsplit, hna, hdj, hdj1⟩ := findB_some hsep
          have hl := congrArg List.length hsplit
          simp only [List.length_append, List.length_cons] at hl
          simp only [hdj1]
          have hd := steps_datas strict p hst _ hna (AMP :: r)
          rw [← hsplit] at hd
          have hamp : steps strict p (AMP :: r)
              = emit [.stop p.hv] (steps strict { p with st := .before, fs := true } r) := by
            simp [steps, step, hst]
          rw [hd, hamp, emit_emit]
          have back : j = 0 → ch = AMP := by
            intro hj; subst hj
            exact (List.cons.inj (by simpa using hsplit)).1
          -- the path that leaves the "&" for the `before` state
          have viaBefore : loop strict fuel { p with st := .before } ((ch :: tl).drop j)
              = steps strict { p with st := .before, fs := true } r := by
            rw [ih _ _ (fun h => absurd rfl h), hdj]
            · simp [steps, step, hfs, emit_nil]
            · simp only [measure, if_true, List.length_drop, List.length_cons]
              by_cases hj : j = 0
              · subst hj; simp [back rfl] at hm; omega
              · split at hm <;> omega
          match r, hsplit, hl, viaBefore with
          | [], _, _, viaBefore => simp only [viaBefore]
          | c :: r', hsplit, hl, viaBefore =>
            simp only
            split
            · simp only [viaBefore]
            · next hc =>
              rw [ih _ _ (show Inv { p with st := .name } from fun _ => hfs)]
              · have : steps strict { p with st := .before, fs := true } (c :: r')
                    = emit [.start] (steps strict { p with st := .name } (c :: r')) := by
                  have hp : ({ p with st := .name, fs := false } : P) = { p with st := .name } := by
                    simp [hfs]
                  have hs : step strict { p with st := .before, fs := true } c
                      = emit [.start] (step strict { p with st := .name } c) := by
                    simp only [step, hc, if_false, hp]
                  simp only [steps, hs]
                  cases h : step strict { p with st := .name } c with
                  | none => simp [emit]
                  | some res =>
                    obtain ⟨es, p'⟩ := res
                    cases h2 : steps strict p' r' <;> simp [emit, h2]
                rw [this, emit_emit]
              · simp only [measure, reduceCtorEq, if_false, List.head?_cons, Option.some.injEq, hc,
                  List.length_cons] at hl ⊢
                omega

theorem internalWrite_eq_steps (strict : Bool) (p : P) (hp : Inv p) (d : Bytes) :
    internalWrite strict p d = steps strict p d := by
  refine loop_eq_steps strict _ p d hp ?_
  unfold measure
  split
  · omega
  · split <;> omega

theorem step_inv (strict : Bool) (p : P) (hp : Inv p) (c : UInt8) (es : List Ev) (p' : P)
    (h : step strict p c = some (es, p')) : Inv p' := by
  obtain ⟨st, fs, hv⟩ := p
  cases st <;> simp only [step, stepName, emit] at h <;> (repeat' split at h) <;>
    simp [Inv] at h hp ⊢ <;> (try obtain ⟨-, rfl⟩ := h) <;> simp_all
  all_goals (try (subst_vars; simp_all))

theorem steps_inv (strict : Bool) (s : Bytes) :
    ∀ (p : P), Inv p → ∀ es p', steps strict p s = some (es, p') → Inv p' := by
  induction s with
  | nil => intro p hp es p' h; simp [steps] at h; exact h.2 ▸ hp
  | cons c s ih =>
    intro p hp es p' h
    simp only [steps] at h
    cases hs : step strict p c with
    | none => simp [hs] at h
    | some r =>
      obtain ⟨es1, p1⟩ := r
      simp only [hs, emit, Option.map_eq_some_iff] at h
      obtain ⟨⟨es2, p2⟩, h2, h3⟩ := h
      have := ih p1 (step_inv strict p hp c es1 p1 hs) es2 p2 h2
      simp at h3; exact h3.2 ▸ this

end UserModels.QS
