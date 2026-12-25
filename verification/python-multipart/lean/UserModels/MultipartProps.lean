import UserModels.MultipartEquiv

/-! Properties of `MultipartParser`. -/

namespace UserModels.MP

open UserModels

theorem steps_append (g : Cfg) (x y : Bytes) : ∀ a : A,
    steps g a (x ++ y) = match steps g a x with
      | none => none
      | some (es, a') => emit es (steps g a' y) := by
  induction x with
  | nil => intro a; simp [steps_nil, ret, emit_nil]
  | cons c x ih =>
    intro a
    rw [List.cons_append]
    cases h : step g a c with
    | none => rw [steps_err _ h, steps_err _ h]
    | some r =>
      obtain ⟨es, a'⟩ := r
      rw [steps_to (es := es) (a' := a') _ h, steps_to (es := es) (a' := a') x h, ih a']
      cases steps g a' x with
      | none => rfl
      | some q => simp [emit_emit, emit]; cases steps g q.2 y <;> simp

def limit (max : Option Nat) (d : Bytes) : Bytes :=
  match max with
  | none => d
  | some m => d.take m

theorem writes_steps (g : Cfg) (hg : NoCR g) (max : Option Nat) (chunks : List Bytes) :
    ∀ (a : A) (size : Nat), Inv g a → (∀ m, max = some m → size ≤ m) →
      writes g max (objOf a) size chunks =
        (steps g a (limit (max.map (· - size)) chunks.flatten)).map fun p => (p.1, objOf p.2) := by
  induction chunks with
  | nil => intro a size _ _; cases max <;> simp [writes, steps, limit, ret]
  | cons d ds ih =>
    intro a size ha hs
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
    have hw := write_steps g hg a ha (truncate max size d)
    simp only [writes, List.flatten_cons, hsplit, steps_append]
    cases h : steps g a (truncate max size d) with
    | none => rw [h] at hw; simp only at hw; rw [hw]; rfl
    | some r =>
      obtain ⟨es, a'⟩ := r
      rw [h] at hw
      obtain ⟨hinv, hw⟩ := hw
      rw [hw]
      simp only []
      rw [ih a' _ hinv hsize]
      cases steps g a' (limit (max.map (· - (size + (truncate max size d).length))) ds.flatten) <;>
        simp [emit]

theorem inv_init (g : Cfg) : Inv g {} := ⟨Nat.zero_le _, rfl, rfl⟩

/-- A whole request is the byte machine on the first `max_size` bytes. -/
theorem parse_steps (g : Cfg) (hg : NoCR g) (max : Option Nat) (chunks : List Bytes) :
    parse g max chunks =
      match steps g {} (limit max chunks.flatten) with
      | none => none
      | some (es, a) => (finalize a).map fun _ => es := by
  have h := writes_steps g hg max chunks {} 0 (inv_init g) (fun _ _ => Nat.zero_le _)
  have e : objOf {} = ({} : Obj) := rfl
  have e2 : max.map (· - 0) = max := by cases max <;> rfl
  rw [e, e2] at h
  unfold parse
  rw [h]
  cases steps g {} (limit max chunks.flatten) with
  | none => rfl
  | some r => rfl

/-- **Chunking.** However a request body is split into writes, the callbacks see
the same bytes and notifications, and it is rejected in the same cases. The only
hypothesis is the constructor's: no CR in the boundary. -/
def ChunkingIrrelevant : Prop :=
  ∀ (g : Cfg) (max : Option Nat) (chunks : List Bytes), NoCR g →
    parse g max chunks = parse g none [limit max chunks.flatten]

theorem chunkingIrrelevant_proven : ChunkingIrrelevant := by
  intro g max chunks hg
  rw [parse_steps g hg, parse_steps g hg]
  simp [limit]

/-! ## Round trip -/

structure Part where
  headers : List (Bytes × Bytes)
  data : Bytes

/-- What a conforming sender writes: a header is `name: value`. -/
def encHeader (h : Bytes × Bytes) : Bytes := h.1 ++ COLON :: SPACE :: (h.2 ++ [CR, LF])
def encPart (p : Part) : Bytes := (p.headers.map encHeader).flatten ++ [CR, LF] ++ p.data

/-- Everything after the first delimiter line. -/
def encRest (g : Cfg) : List Part → Bytes
  | [] => []
  | [p] => encPart p ++ g.B ++ [HYPHEN, HYPHEN]
  | p :: q :: ps => encPart p ++ g.B ++ [CR, LF] ++ encRest g (q :: ps)

def encode (g : Cfg) (ps : List Part) : Bytes := [HYPHEN, HYPHEN] ++ g.b ++ [CR, LF] ++ encRest g ps

def headerEvents (h : Bytes × Bytes) : List Ev :=
  .headerBegin :: (h.1.map .field ++ h.2.map .value ++ [.headerEnd])

def partEvents (p : Part) : List Ev :=
  .partBegin :: ((p.headers.map headerEvents).flatten ++ .headersFinished :: (p.data.map .data ++ [.partEnd]))

/-- The sender's side of the contract: token header names, values without line
breaks or a leading space, the configured limits respected, and the delimiter
`CRLF--boundary` nowhere in a part body (RFC 2046 §5.1.1). -/
def Legal (g : Cfg) (p : Part) : Prop :=
  p.headers.length ≤ g.maxCount
  ∧ (∀ h ∈ p.headers, h.1 ≠ [] ∧ h.1.all isToken = true ∧ CR ∉ h.2 ∧ LF ∉ h.2
      ∧ h.2.head? ≠ some SPACE ∧ h.1.length + 2 + h.2.length ≤ g.maxSize)
  ∧ (∀ j, j < p.data.length + 2 → ¬ g.B <+: (CR :: LF :: (p.data ++ g.B)).drop j)

/-- After a delimiter line, or between headers. -/
def AtHeader (a : A) (k : Nat) : Prop := a.st = .headerFieldStart ∧ a.cnt = k ∧ a.hs = 0

theorem header_run (g : Cfg) (name value rest : Bytes) (a : A) (k : Nat) (ha : AtHeader a k)
    (hk : k < g.maxCount) (hn : name ≠ []) (ht : name.all isToken = true) (hcr : CR ∉ value)
    (hlf : LF ∉ value) (hsp : value.head? ≠ some SPACE)
    (hsz : name.length + 2 + value.length ≤ g.maxSize) :
    ∃ a', AtHeader a' (k + 1) ∧
      steps g a (encHeader (name, value) ++ rest) = emit (headerEvents (name, value)) (steps g a' rest) := by
  obtain ⟨hst, hcnt, hhs⟩ := ha
  obtain ⟨c, t, rfl⟩ := List.exists_cons_of_ne_nil hn
  have htok : isToken c = true := by simp at ht; exact ht.1
  have hccr : c ≠ CR := fun e => by rw [e] at htok; exact absurd htok (by decide)
  have hcol : COLON ∉ c :: t := by
    intro hm
    rw [List.all_eq_true] at ht
    exact absurd (ht _ hm) (by decide)
  let a1 : A := { a with st := .headerField, ix := 0, cnt := k + 1, hs := 0 }
  have e1 : step g a c = emit [.headerBegin] (step g a1 c) := by
    have : ¬k + 1 > g.maxCount := by omega
    simp only [step, hst, stepHFS, if_neg hccr, a1, hcnt, if_neg this]
  have hrun := hf_run g (c :: t) (COLON :: SPACE :: (value ++ [CR, LF] ++ rest)) hcol a1 rfl
    (fun _ => by simpa using hccr) (Nat.zero_le _)
  have hlen : a1.hs + (c :: t).length ≤ g.maxSize := by
    show 0 + (c :: t).length ≤ g.maxSize; omega
  rw [if_pos ⟨hlen, ht⟩] at hrun
  let a2 : A := { a1 with ix := a1.ix + (c :: t).length, hs := a1.hs + (c :: t).length }
  let a3 : A := { a2 with st := .headerValueStart, hs := a2.hs + 1 }
  have e2 : step g a2 COLON = ret [] a3 := by
    have h1 : ¬(COLON = CR ∧ a2.ix = 0) := fun x => absurd x.1 (by decide)
    have h2 : ¬a2.hs + 1 > g.maxSize := by
      show ¬0 + (c :: t).length + 1 > g.maxSize; omega
    have h3 : ¬a2.ix = 0 := by show ¬0 + (t.length + 1) = 0; omega
    have h4 : a2.st = .headerField := rfl
    simp only [step, h4, stepHF, if_neg h1, if_neg h2, if_true, if_neg h3, a3]
  let a4 : A := { a3 with hs := a3.hs + 1 }
  have e3 : step g a3 SPACE = ret [] a4 := by
    have h2 : ¬a3.hs + 1 > g.maxSize := by
      show ¬0 + (c :: t).length + 1 + 1 > g.maxSize; omega
    have h4 : a3.st = .headerValueStart := rfl
    simp only [step, h4, if_true, if_neg h2, a4]
  let a5 : A := { a4 with st := .headerValue }
  -- the first value byte (or the CR) leaves `HEADER_VALUE_START`
  have e4 : steps g a4 (value ++ [CR, LF] ++ rest) = steps g a5 (value ++ [CR, LF] ++ rest) := by
    have h4 : a4.st = .headerValueStart := rfl
    have h5 : a5.st = .headerValue := rfl
    cases value with
    | nil =>
      refine steps_same _ ?_
      simp only [step, h4, h5, if_neg (show CR ≠ SPACE by decide)]
      rfl
    | cons v vs =>
      have hv : v ≠ SPACE := by simpa using hsp
      refine steps_same _ ?_
      simp only [step, h4, h5, if_neg hv]
      rfl
  have hv := hv_run g value ([CR, LF] ++ rest) hcr a5 rfl (by show 0 + (c :: t).length + 1 + 1 ≤ g.maxSize; omega)
  have hvlen : a5.hs + value.length ≤ g.maxSize := by
    show 0 + (c :: t).length + 1 + 1 + value.length ≤ g.maxSize; omega
  have hvlf : value.contains LF = false := by simpa using hlf
  rw [if_pos ⟨hvlen, hvlf⟩, ← List.append_assoc] at hv
  let a6 : A := { a5 with hs := a5.hs + value.length }
  let a7 : A := { a6 with st := .headerValueAlmostDone, hs := 0 }
  let a8 : A := { a7 with st := .headerFieldStart }
  have e5 : step g a6 CR = ret [.headerEnd] a7 := by
    have h4 : a6.st = .headerValue := rfl
    simp only [step, h4, stepHV, if_true, a7]
  have e6 : step g a7 LF = ret [] a8 := by
    have h4 : a7.st = .headerValueAlmostDone := rfl
    simp only [step, h4, ne_eq, not_true, if_false, a8]
  refine ⟨a8, ⟨rfl, rfl, rfl⟩, ?_⟩
  have shape : encHeader (c :: t, value) ++ rest
      = (c :: t) ++ (COLON :: SPACE :: (value ++ [CR, LF] ++ rest)) := by
    simp [encHeader]
  rw [shape, List.cons_append, steps_re _ e1, ← List.cons_append, hrun,
    steps_to0 _ e2, steps_to0 _ e3, e4, hv]
  show emit _ (emit _ (emit _ (steps g a6 (CR :: LF :: rest)))) = _
  rw [steps_to _ e5, steps_to0 _ e6, emit_emit, emit_emit, emit_emit]
  simp [headerEvents]

theorem headers_run (g : Cfg) (hs : List (Bytes × Bytes)) (rest : Bytes) :
    ∀ (a : A) (k : Nat), AtHeader a k → k + hs.length ≤ g.maxCount →
      (∀ h ∈ hs, h.1 ≠ [] ∧ h.1.all isToken = true ∧ CR ∉ h.2 ∧ LF ∉ h.2
        ∧ h.2.head? ≠ some SPACE ∧ h.1.length + 2 + h.2.length ≤ g.maxSize) →
      ∃ a', steps g a ((hs.map encHeader).flatten ++ [CR, LF] ++ rest)
          = emit ((hs.map headerEvents).flatten ++ [.headersFinished]) (steps g a' rest)
        ∧ a'.st = .partDataStart ∧ a'.ix = 2 ∧ a'.part = false ∧ a'.last = false ∧ a'.hs = 0 := by
  induction hs with
  | nil =>
    intro a k ⟨hst, _, hhs⟩ _ _
    let a1 : A := { a with st := .headersAlmostDone, ix := 0 }
    let a2 : A := { a1 with st := .partDataStart, ix := 2, part := false, last := false }
    have e1 : step g a CR = ret [] a1 := by
      simp [step, hst, stepHFS, stepHF, a1]
    have e2 : step g a1 LF = ret [.headersFinished] a2 := by
      have h4 : a1.st = .headersAlmostDone := rfl
      simp only [step, h4, ne_eq, not_true, if_false, a2]
    refine ⟨a2, ?_, rfl, rfl, rfl, rfl, hhs⟩
    show steps g a (CR :: LF :: rest) = _
    rw [steps_to0 _ e1, steps_to _ e2]
    rfl
  | cons h hs ih =>
    intro a k ha hk hall
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hall h (by simp)
    have shape : ((h :: hs).map encHeader).flatten ++ [CR, LF] ++ rest
        = encHeader h ++ ((hs.map encHeader).flatten ++ [CR, LF] ++ rest) := by simp
    obtain ⟨a', ha', e⟩ := header_run g h.1 h.2 ((hs.map encHeader).flatten ++ [CR, LF] ++ rest) a k ha
      (by simp at hk; omega) h1 h2 h3 h4 h5 h6
    obtain ⟨b, eb, rest'⟩ := ih a' (k + 1) ha' (by simp at hk; omega) fun x hx => hall x (by simp [hx])
    refine ⟨b, ?_, rest'⟩
    rw [shape, e, eb, emit_emit]
    simp [List.append_assoc]

theorem common_len (B : Bytes) : ∀ (x y : Bytes), ¬ B <+: x ++ y → common B x = x.length →
    x.length < B.length → True := fun _ _ _ _ _ => trivial

/-- From `PART_DATA_START`, a body free of the delimiter is delivered whole, and
the delimiter after it is recognised. -/
theorem body_run (g : Cfg) (hg : NoCR g) (data tail : Bytes) (a : A)
    (hst : a.st = .partDataStart) (hix : a.ix = 2) (hpt : a.part = false) (hlt : a.last = false)
    (hfree : ∀ j, j < data.length + 2 → ¬ g.B <+: (CR :: LF :: (data ++ g.B)).drop j)
    (htail : lookData tail = true) :
    steps g a (data ++ g.B ++ tail)
      = emit (data.map .data) (steps g { a with st := .partData, ix := g.B.length } tail) := by
  have hbl := B_len g
  have hB : g.B = CR :: LF :: g.B.drop 2 := by simp [Cfg.B]
  -- the body does not itself continue the delimiter after the blank line
  have h0 : ¬ g.B.drop 2 <+: data ++ g.B := by
    intro h
    refine hfree 0 (by omega) ?_
    rw [List.drop_zero]
    conv => lhs; rw [hB]
    rw [List.cons_prefix_cons, List.cons_prefix_cons]
    exact ⟨rfl, rfl, h⟩
  have hspec := common_spec (g.B.drop 2) (data ++ g.B)
  generalize hp : common (g.B.drop 2) (data ++ g.B) = p at hspec
  obtain ⟨htake, hple, hplB, hmis⟩ := hspec
  have hdl : (g.B.drop 2).length = g.B.length - 2 := by simp
  have hpB : p < g.B.length - 2 := by
    rcases Nat.lt_or_ge p (g.B.length - 2) with h | h
    · exact h
    have hpe : p = (g.B.drop 2).length := by omega
    have : (data ++ g.B).take p = g.B.drop 2 := htake.eq_of_length (by simp; omega)
    exact absurd (this ▸ List.take_prefix _ _) h0
  have hpd : p ≤ data.length := by
    rcases Nat.lt_or_ge data.length p with h | h
    · exfalso
      have e1 : (g.B.drop 2)[data.length]? = some CR := by
        rw [prefix_get htake (by simp; omega), List.getElem?_take_of_lt h,
          List.getElem?_append_right (Nat.le_refl _), Nat.sub_self, B_0]
      rw [List.getElem?_drop] at e1
      exact B_noCR hg (by omega) e1
    · exact h
  have hpl : p < (data ++ g.B).length := by simp; omega
  have hne := hmis hpl (by omega)
  rw [List.getElem?_drop] at hne
  have hc : (data ++ g.B)[p]? = some ((data ++ g.B)[p]) := List.getElem?_eq_getElem hpl
  -- the first `p` bytes are silently matched
  have hm : ∀ (n k : Nat) (r : Bytes) (b : A), b.st = .partDataStart → b.ix = k → 2 ≤ k →
      k + n < g.B.length → r.take n = (g.B.drop k).take n → n ≤ r.length →
      (k = 2 → 0 < n → r[0]? = some HYPHEN) →
      steps g b r = steps g { b with ix := k + n } (r.drop n) := by
    intro n
    induction n with
    | zero => intro k r b _ h _ _ _ _ _; subst h; simp
    | succ n ih =>
      intro k r b hb hk h2k hkn heq hlen hhy
      cases r with
      | nil => simp at hlen
      | cons c r =>
        have hkl : k < g.B.length := by omega
        rw [List.drop_eq_getElem_cons hkl, List.take_succ_cons, List.take_succ_cons] at heq
        obtain ⟨hc0, heq⟩ := List.cons.inj heq
        have hcm : g.B[b.ix]? = some c := by rw [hk, List.getElem?_eq_getElem hkl, hc0]
        have h1 : ¬(b.ix = 2 ∧ c ≠ HYPHEN) := by
          intro h
          have := hhy (by omega) (by omega)
          exact h.2 (by simpa using this)
        have hs : step g b c = ret [] { b with ix := b.ix + 1 } := by
          have h3 : b.ix < g.B.length := by omega
          simp only [step, hb, stepPDS, if_neg h1, if_pos h3, if_pos hcm]
        rw [steps_to0 _ hs, ih (k + 1) r { b with ix := b.ix + 1 } hb (by simp [hk]) (by omega)
          (by omega) heq (by simpa using hlen) (fun h => by omega)]
        simp [show k + 1 + n = k + (n + 1) by omega]
  have htk : (data ++ g.B).take p = (g.B.drop 2).take p := by
    have := List.prefix_iff_eq_take.1 htake
    rw [this]; simp; congr 1; omega
  have hfirst : 0 < p → (data ++ g.B)[0]? = some HYPHEN := by
    intro h
    have := prefix_get htake (j := 0) (by simp; omega)
    rw [List.getElem?_take_of_lt h, List.getElem?_drop] at this
    rw [← this]; simp [Cfg.B]
  have s1 := hm p 2 (data ++ g.B ++ tail) a hst hix (Nat.le_refl _) (by omega)
    (by rw [List.take_append_of_le_length (by omega), htk])
    (by simp; omega)
    (fun _ h => by
      rw [List.getElem?_append_left (by simp; omega)]; exact hfirst h)
  have hdrop : (data ++ g.B ++ tail).drop p
      = (data ++ g.B)[p] :: (data.drop (p + 1) ++ ((g.B ++ tail).drop (p + 1 - data.length))) := by
    rw [List.drop_append_of_le_length (by omega), List.drop_eq_getElem_cons hpl,
      List.drop_append]
    simp only [List.cons_append, List.append_assoc]
    congr 1
    rw [List.drop_append_of_le_length (by omega)]
  -- the mismatch: the matched bytes were data
  let b : A := { a with ix := 2 + p }
  let a0 : A := { a with st := .partData, ix := 0 }
  have hgive : step g b ((data ++ g.B)[p]) = emit (((g.B.drop 2).take p).map .data) (step g a0 ((data ++ g.B)[p])) := by
    have hbst : b.st = .partDataStart := hst
    have eg : ∀ bytes, giveUp g b bytes ((data ++ g.B)[p])
        = emit (bytes.map .data) (stepPD0 g a0 ((data ++ g.B)[p])) := by
      intro bytes; simp [giveUp, b, a0, hpt, hlt]
    have ea : step g a0 ((data ++ g.B)[p]) = stepPD0 g a0 ((data ++ g.B)[p]) := by
      have : a0.st = .partData := rfl
      simp only [step, this, stepPD, a0, if_true]
    have hcm : ¬g.B[b.ix]? = some ((data ++ g.B)[p]) := by
      show ¬g.B[2 + p]? = _
      rw [← hc]; exact hne
    have hbytes : (g.B.take b.ix).drop 2 = (g.B.drop 2).take p := by
      show (g.B.take (2 + p)).drop 2 = _
      rw [List.drop_take]; congr 1; omega
    rw [ea, ← eg]
    simp only [step, hbst, stepPDS]
    by_cases h2 : b.ix = 2 ∧ (data ++ g.B)[p] ≠ HYPHEN
    · rw [if_pos h2]
      have : p = 0 := by have := h2.1; simp [b] at this; omega
      subst this; simp
    · rw [if_neg h2, if_pos (show b.ix < g.B.length by show 2 + p < g.B.length; omega), if_neg hcm,
        hbytes]
  have s2 : steps g a (data ++ g.B ++ tail)
      = emit (((g.B.drop 2).take p).map .data) (steps g a0 ((data ++ g.B ++ tail).drop p)) := by
    rw [s1, hdrop]
    exact steps_re _ hgive
  -- the rest of the body, scanned by the ordinary part-data search
  have ha0 : PD0 a0 := ⟨rfl, rfl, hpt, hlt⟩
  have hrest : (data ++ g.B ++ tail).drop p = data.drop p ++ g.B ++ tail := by
    rw [List.drop_append_of_le_length (by simp; omega), List.drop_append_of_le_length hpd]
  have hsearch : searchRe g.B lookData (data.drop p ++ g.B ++ tail) = some (data.length - p) := by
    have hskip : ∀ j, j < data.length - p →
        ¬(g.B.isPrefixOf ((data.drop p ++ g.B ++ tail).drop j) = true
          ∧ lookData (((data.drop p ++ g.B ++ tail).drop j).drop g.B.length) = true) := by
      intro j hj x
      refine hfree (p + j + 2) (by omega) ?_
      have hx := List.isPrefixOf_iff_prefix.1 x.1
      have e : (data.drop p ++ g.B ++ tail).drop j = (data ++ g.B).drop (p + j) ++ tail := by
        rw [← List.drop_append_of_le_length (l₂ := g.B) hpd,
          List.drop_append_of_le_length (by simp; omega), List.drop_drop]
      rw [e] at hx
      have hx' : g.B <+: (data ++ g.B).drop (p + j) :=
        List.prefix_of_prefix_length_le hx (List.prefix_append _ _) (by simp; omega)
      simpa using hx'
    rw [search_drop g.B lookData _ (data.length - p) (by simp; try omega) hskip]
    have e : (data.drop p ++ g.B ++ tail).drop (data.length - p) = g.B ++ tail := by
      rw [List.append_assoc, List.drop_left' (by simp)]
    have h00 : searchRe g.B lookData (g.B ++ tail) = some 0 := by
      conv => lhs; rw [B_cons g]
      rw [List.cons_append, searchRe]
      rw [← List.cons_append, ← B_cons g]
      simp [htail]
    rw [e, h00]
    simp
  have s3 := ((pd_scan g hg a0 ha0 (data.drop p ++ g.B ++ tail)).1 _ hsearch).2
  have e1 : (data.drop p ++ g.B ++ tail).take (data.length - p) = data.drop p := by
    rw [List.append_assoc, List.take_left' (by simp)]
  have e2 : (data.drop p ++ g.B ++ tail).drop (data.length - p + g.B.length) = tail := by
    rw [List.drop_left' (by simp)]
  have e3 : (g.B.drop 2).take p = data.take p := by
    rw [← htk, List.take_append_of_le_length hpd]
  rw [s2, hrest, s3, e1, e2, e3, emit_emit, ← List.map_append, List.take_append_drop]

theorem part_run (g : Cfg) (hg : NoCR g) (p : Part) (hp : Legal g p) (a : A) (ha : AtHeader a 0)
    (tail : Bytes) (htail : lookData tail = true) :
    ∃ b : A, b.st = .partData ∧ b.ix = g.B.length ∧ b.part = false ∧ b.last = false ∧
      steps g a (encPart p ++ g.B ++ tail)
        = emit ((p.headers.map headerEvents).flatten ++ .headersFinished :: p.data.map .data)
            (steps g b tail) := by
  obtain ⟨hc, hh, hfree⟩ := hp
  have shape : encPart p ++ g.B ++ tail
      = (p.headers.map encHeader).flatten ++ [CR, LF] ++ (p.data ++ g.B ++ tail) := by
    simp [encPart]
  obtain ⟨a', e, h1, h2, h3, h4, _⟩ := headers_run g p.headers (p.data ++ g.B ++ tail) a 0 ha
    (by omega) hh
  refine ⟨{ a' with st := .partData, ix := g.B.length }, rfl, rfl, h3, h4, ?_⟩
  rw [shape, e, body_run g hg p.data tail a' h1 h2 h3 h4 hfree htail, emit_emit]
  simp

theorem rest_run (g : Cfg) (hg : NoCR g) : ∀ (ps : List Part), ps ≠ [] → (∀ p ∈ ps, Legal g p) →
    ∀ a : A, AtHeader a 0 → ∃ b : A, b.st = .end_ ∧
      emit [.partBegin] (steps g a (encRest g ps)) = ret ((ps.map partEvents).flatten ++ [.end_]) b := by
  intro ps
  induction ps with
  | nil => intro h; exact absurd rfl h
  | cons p ps ih =>
    intro _ hall a ha
    have hbl := B_len g
    have n0 : g.B.length ≠ 0 := by omega
    have n1 : ¬g.B.length < g.B.length := by omega
    have n2 : ¬g.B.length + 1 < g.B.length := by omega
    cases ps with
    | nil =>
      obtain ⟨b, hb, hix, hpt, hlt, e⟩ := part_run g hg p (hall p (by simp)) a ha [HYPHEN, HYPHEN]
        (by decide)
      let b1 : A := { b with last := true, ix := g.B.length + 1 }
      have s1 : step g b HYPHEN = ret [] b1 := by
        simp [step, hb, stepPD, hix, n0, n1, show HYPHEN ≠ CR by decide, b1]
      have s2 : step g b1 HYPHEN = ret [.partEnd, .end_] { b1 with st := .end_ } := by
        simp [step, b1, hb, stepPD, n2, hpt]
      refine ⟨{ b1 with st := .end_ }, rfl, ?_⟩
      show emit _ (steps g a (encPart p ++ g.B ++ [HYPHEN, HYPHEN])) = _
      rw [e, steps_to0 _ s1, steps_to _ s2, steps_nil]
      simp [emit, ret, partEvents]
    | cons q qs =>
      obtain ⟨b, hb, hix, hpt, hlt, e⟩ := part_run g hg p (hall p (by simp)) a ha
        ([CR, LF] ++ encRest g (q :: qs)) (by simp [lookData, List.isPrefixOf])
      let b1 : A := { b with part := true, ix := g.B.length + 1 }
      let b2 : A := { b1.newPart with part := false }
      have s1 : step g b CR = ret [] b1 := by
        simp [step, hb, stepPD, hix, n0, n1, b1]
      have s2 : step g b1 LF = ret [.partEnd, .partBegin] b2 := by
        simp [step, b1, b2, hb, stepPD, n2]
      obtain ⟨z, hz, ez⟩ := ih (by simp) (fun x hx => hall x (List.mem_cons_of_mem _ hx)) b2 ⟨rfl, rfl, rfl⟩
      refine ⟨z, hz, ?_⟩
      have shape : encRest g (p :: q :: qs)
          = encPart p ++ g.B ++ ([CR, LF] ++ encRest g (q :: qs)) := by
        simp [encRest]
      rw [shape, e]
      show emit _ (emit _ (steps g b (CR :: LF :: encRest g (q :: qs)))) = _
      rw [steps_to0 _ s1, steps_to _ s2]
      have split : ∀ (x y z : List Ev) (r : Out), emit x (emit y (emit (z ++ [.partBegin]) r))
          = emit (x ++ y ++ z) (emit [.partBegin] r) := by
        intro x y z r; simp [emit_emit]
      rw [show ([.partEnd, .partBegin] : List Ev) = [.partEnd] ++ [.partBegin] from rfl, split, ez, emit_ret]
      simp [partEvents, List.append_assoc]

/-- **Round trip.** A body written by a conforming sender, split into writes any
way at all, comes back as exactly its parts: each header name and value, each
body byte for byte, then the end. -/
def RoundTrip : Prop :=
  ∀ (g : Cfg) (ps : List Part) (chunks : List Bytes), NoCR g → ps ≠ [] → (∀ p ∈ ps, Legal g p) →
    chunks.flatten = encode g ps →
    parse g none chunks = some ((ps.map partEvents).flatten ++ [.end_])

theorem roundTrip_proven : RoundTrip := by
  intro g ps chunks hg hne hall hflat
  have hbl := B_len g
  have hstart : ∀ r : Bytes, ∃ a : A, AtHeader a 0 ∧
      steps g {} ([HYPHEN, HYPHEN] ++ g.b ++ [CR, LF] ++ r) = emit [.partBegin] (steps g a r) := by
    intro r
    let a1 : A := { st := .startBoundary }
    have e0 : steps g {} ([HYPHEN, HYPHEN] ++ g.b ++ [CR, LF] ++ r)
        = steps g a1 ([HYPHEN, HYPHEN] ++ g.b ++ [CR, LF] ++ r) := by
      refine steps_same _ ?_
      simp [step, a1, show HYPHEN ≠ CR by decide, show HYPHEN ≠ LF by decide]
    have hm := sb_match g (g.B.drop 2) ([CR, LF] ++ r) a1 0 rfl rfl (by simp) (by simp)
    have hd : g.B.drop 2 = [HYPHEN, HYPHEN] ++ g.b := by simp [Cfg.B]
    have hl : 0 + (g.B.drop 2).length = g.B.length - 2 := by simp
    rw [hl, hd, ← List.append_assoc] at hm
    let a2 : A := { a1 with ix := g.B.length - 2 }
    have n1 : ¬g.B.length - 2 + 1 = g.B.length - 2 := by omega
    have n2 : g.B.length - 2 + 1 = g.B.length - 1 := by omega
    let a3 : A := { a2 with ix := g.B.length - 2 + 1 }
    have s1 : step g a2 CR = ret [] a3 := by
      simp [step, a2, a1, a3, stepSB, show CR ≠ HYPHEN by decide, show isWS CR = false by decide]
    have s2 : step g a3 LF = ret [.partBegin] a3.newPart := by
      have h1 : ¬g.B.length - 1 = g.B.length - 2 := by omega
      simp [step, a3, a2, a1, stepSB, n2, h1]
    refine ⟨a3.newPart, ⟨rfl, rfl, rfl⟩, ?_⟩
    rw [e0, hm]
    show steps g a2 (CR :: LF :: r) = _
    rw [steps_to0 _ s1, steps_to _ s2]
  obtain ⟨a, ha, e⟩ := hstart (encRest g ps)
  obtain ⟨b, hb, er⟩ := rest_run g hg ps hne hall a ha
  rw [parse_steps g hg]
  simp only [limit, hflat]
  have : steps g {} (encode g ps) = ret ((ps.map partEvents).flatten ++ [.end_]) b := by
    unfold encode
    rw [e, er]
  rw [this]
  simp [ret, finalize, hb]

/-- **The whole stream.** Any sequence of writes, then `finalize`, is the
one-byte machine run over the first `max_size` bytes of the body; `finalize`
rejects exactly a parser that never left the preamble. -/
def StreamIsByteMachine : Prop :=
  ∀ (g : Cfg) (max : Option Nat) (chunks : List Bytes), NoCR g →
    parse g max chunks =
      match steps g {} (limit max chunks.flatten) with
      | none => none
      | some (es, a) => if a.st = .preamble then none else some es

theorem streamIsByteMachine_proven : StreamIsByteMachine := by
  intro g max chunks hg
  rw [parse_steps g hg]
  cases steps g {} (limit max chunks.flatten) with
  | none => rfl
  | some r =>
    simp only [finalize]
    split <;> rfl

end UserModels.MP
