import UserModels.Basic

/-!
`QuotedPrintableDecoder` (`python_multipart/decoders.py`) and the CPython 3.15.2
decoder it calls, `binascii.a2b_qp` with `header=False`
(`Modules/binascii.c:2403-2446`).

The underlying object is modelled by the concatenation of the bytes written to it.
The patched `write` finds its split point with a regular expression; `splitQP`
is that expression as a function (one branch per alternative), and the
difftest runs it against the real `re` engine.
-/

namespace UserModels.QP

open UserModels

def isHex (c : UInt8) : Bool :=
  (decide (48 ≤ c) && decide (c ≤ 57)) || (decide (65 ≤ c) && decide (c ≤ 70))
    || (decide (97 ≤ c) && decide (c ≤ 102))

def hexVal (c : UInt8) : UInt8 :=
  if c ≤ 57 then c - 48 else if c ≤ 70 then c - 55 else c - 87

/-- Skip to just past the next `\n` (`binascii.c:2409-2412`). -/
def dropLine : Bytes → Bytes
  | [] => []
  | c :: rest => if c = LF then rest else dropLine rest

theorem dropLine_length : ∀ l : Bytes, (dropLine l).length ≤ l.length
  | [] => by simp [dropLine]
  | c :: rest => by
    have := dropLine_length rest
    simp only [dropLine]; split <;> simp <;> omega

/-- `binascii.a2b_qp` (`binascii.c:2403-2446`). -/
def a2bQP : Bytes → Bytes
  | [] => []
  | c :: rest =>
    if c = EQ then
      match rest with
      | [] => []                                            -- :2406 trailing "="
      | d :: r =>
        if d = LF then a2bQP r                              -- :2408 soft break
        else if d = CR then a2bQP (dropLine r)              -- :2409 skip to "\n"
        else if d = EQ then EQ :: a2bQP r                   -- :2414 "=="
        else
          match r with
          | e :: r' =>
            if isHex d && isHex e then (hexVal d * 16 + hexVal e) :: a2bQP r'
            else EQ :: a2bQP (d :: e :: r')
          | [] => EQ :: a2bQP [d]
    else c :: a2bQP rest
termination_by l => l.length
decreasing_by
  all_goals simp_wf
  all_goals (try have := dropLine_length r)
  all_goals omega

/-! ### One equation per branch of `a2b_qp` -/

theorem a_nil : a2bQP [] = [] := by rw [a2bQP.eq_def]
theorem a_plain {c : UInt8} (r : Bytes) (h : c ≠ EQ) : a2bQP (c :: r) = c :: a2bQP r := by
  rw [a2bQP.eq_def]; simp [h]
theorem a_end : a2bQP [EQ] = [] := by rw [a2bQP.eq_def]; simp
theorem a_lf (r : Bytes) : a2bQP (EQ :: LF :: r) = a2bQP r := by rw [a2bQP.eq_def]; simp
theorem a_cr (r : Bytes) : a2bQP (EQ :: CR :: r) = a2bQP (dropLine r) := by
  rw [a2bQP.eq_def]; simp [show CR ≠ LF by decide]
theorem a_eqeq (r : Bytes) : a2bQP (EQ :: EQ :: r) = EQ :: a2bQP r := by
  rw [a2bQP.eq_def]; simp [show EQ ≠ LF by decide, show EQ ≠ CR by decide]
theorem a_hex {d e : UInt8} (r : Bytes) (h1 : d ≠ LF) (h2 : d ≠ CR) (h3 : d ≠ EQ)
    (hd : isHex d = true) (he : isHex e = true) :
    a2bQP (EQ :: d :: e :: r) = (hexVal d * 16 + hexVal e) :: a2bQP r := by
  rw [a2bQP.eq_def]; simp [h1, h2, h3, hd, he]
/-- "=" followed by something that starts no escape is a literal "=". -/
theorem a_lit {d : UInt8} (r : Bytes) (h1 : d ≠ LF) (h2 : d ≠ CR) (h3 : d ≠ EQ)
    (h : ∀ e r', r = e :: r' → ¬(isHex d = true ∧ isHex e = true)) :
    a2bQP (EQ :: d :: r) = EQ :: a2bQP (d :: r) := by
  conv => lhs; rw [a2bQP.eq_def]
  match r, h with
  | [], _ => simp [h1, h2, h3]
  | e :: r', h =>
    have := h e r' rfl
    simp [h1, h2, h3, this]

/-! ## Original `write` (`decoders.py:132-157`) -/

/-- `data.find(b"=", max(0, len(data) - 2))`, as the split it causes. -/
def splitTail (data : Bytes) : Bytes × Bytes :=
  let k := data.length - 2
  let tail := data.drop k
  match tail.findIdx? (· = EQ) with
  | some i => (data.take (k + i), data.drop (k + i))
  | none => (data, [])

/-! ## Patched `write` -/

/-- `rest = data[_QP_COMPLETE_RE.match(data).end():]` together with `enc`. -/
def splitQP : Bytes → Bytes × Bytes
  | [] => ([], [])
  | c :: rest =>
    if c = EQ then
      match rest with
      | [] => ([], c :: rest)
      | d :: r =>
        if d = EQ ∨ d = LF then                             -- "==", "=\n"
          let p := splitQP r
          (c :: d :: p.1, p.2)
        else if d = CR then                                 -- "=\r[^\n]*\n"
          if LF ∈ r then
            let p := splitQP (dropLine r)
            (c :: d :: (r.take (r.length - (dropLine r).length) ++ p.1), p.2)
          else ([], c :: rest)
        else if isHex d then
          match r with
          | e :: r' =>
            if isHex e then                                 -- "=XX"
              let p := splitQP r'
              (c :: d :: e :: p.1, p.2)
            else                                            -- "=" before hex, non-hex
              let p := splitQP (d :: e :: r')
              (c :: p.1, p.2)
          | [] => ([], c :: rest)
        else                                                -- "=" before anything else
          let p := splitQP (d :: r)
          (c :: p.1, p.2)
    else
      let p := splitQP rest
      (c :: p.1, p.2)
termination_by l => l.length
decreasing_by
  all_goals simp_wf
  all_goals (try have := dropLine_length r)
  all_goals omega

/-- `if rest.startswith(b"=\r"): rest = b"=\r"`. -/
def canon : Bytes → Bytes
  | c :: d :: r => if c = EQ ∧ d = CR then [EQ, CR] else c :: d :: r
  | l => l

/-! ### One equation per alternative of the regular expression -/

theorem s_nil : splitQP [] = ([], []) := by rw [splitQP.eq_def]
theorem s_plain {c : UInt8} (r : Bytes) (h : c ≠ EQ) :
    splitQP (c :: r) = (c :: (splitQP r).1, (splitQP r).2) := by
  rw [splitQP.eq_def]; simp [h]
theorem s_end : splitQP [EQ] = ([], [EQ]) := by rw [splitQP.eq_def]; simp
theorem s_pair {d : UInt8} (r : Bytes) (h : d = EQ ∨ d = LF) :
    splitQP (EQ :: d :: r) = (EQ :: d :: (splitQP r).1, (splitQP r).2) := by
  rw [splitQP.eq_def]; simp [h]
theorem s_soft (r : Bytes) (h : LF ∈ r) :
    splitQP (EQ :: CR :: r) =
      (EQ :: CR :: (r.take (r.length - (dropLine r).length) ++ (splitQP (dropLine r)).1),
        (splitQP (dropLine r)).2) := by
  rw [splitQP.eq_def]; simp [show ¬(CR = EQ ∨ CR = LF) by decide, h]
theorem s_softOpen (r : Bytes) (h : LF ∉ r) : splitQP (EQ :: CR :: r) = ([], EQ :: CR :: r) := by
  rw [splitQP.eq_def]; simp [show ¬(CR = EQ ∨ CR = LF) by decide, h]
theorem s_hex {d e : UInt8} (r : Bytes) (h : ¬(d = EQ ∨ d = LF)) (h2 : d ≠ CR)
    (hd : isHex d = true) (he : isHex e = true) :
    splitQP (EQ :: d :: e :: r) = (EQ :: d :: e :: (splitQP r).1, (splitQP r).2) := by
  rw [splitQP.eq_def]; simp [h, h2, hd, he]
theorem s_hexLit {d e : UInt8} (r : Bytes) (h : ¬(d = EQ ∨ d = LF)) (h2 : d ≠ CR)
    (hd : isHex d = true) (he : ¬isHex e = true) :
    splitQP (EQ :: d :: e :: r) = (EQ :: (splitQP (d :: e :: r)).1, (splitQP (d :: e :: r)).2) := by
  conv => lhs; rw [splitQP.eq_def]
  simp [h, h2, hd, he]
theorem s_hexOpen {d : UInt8} (h : ¬(d = EQ ∨ d = LF)) (h2 : d ≠ CR) (hd : isHex d = true) :
    splitQP [EQ, d] = ([], [EQ, d]) := by
  rw [splitQP.eq_def]; simp [h, h2, hd]
theorem s_lit {d : UInt8} (r : Bytes) (h : ¬(d = EQ ∨ d = LF)) (h2 : d ≠ CR)
    (hd : ¬isHex d = true) :
    splitQP (EQ :: d :: r) = (EQ :: (splitQP (d :: r)).1, (splitQP (d :: r)).2) := by
  conv => lhs; rw [splitQP.eq_def]
  simp [h, h2, hd]

theorem s_head (c : UInt8) (r : Bytes) :
    (splitQP (c :: r)).1 = [] ∨ ∃ tl, (splitQP (c :: r)).1 = c :: tl := by
  by_cases hc : c = EQ
  · subst hc
    rw [splitQP.eq_def]
    simp only [if_true]
    repeat' split
    all_goals simp
  · rw [s_plain _ hc]; exact Or.inr ⟨_, rfl⟩

/-! ## The object -/

/-- One `write`: `(bytes written to the underlying object, new cache)`. -/
def writeOrig (cache data : Bytes) : Bytes × Bytes :=
  let p := splitTail (cache ++ data)
  (a2bQP p.1, p.2)

def writeFixed (cache data : Bytes) : Bytes × Bytes :=
  let p := splitQP (cache ++ data)
  (a2bQP p.1, canon p.2)

/-- Writes followed by `finalize` (`decoders.py:167-181`): everything the
underlying object received. -/
def run (write : Bytes → Bytes → Bytes × Bytes) : Bytes → List Bytes → Bytes
  | cache, [] => if cache.length > 0 then a2bQP cache else []
  | cache, d :: ds => (write cache d).1 ++ run write (write cache d).2 ds

/-! ## Properties -/

/-- However the input is split into writes, the underlying object receives
exactly `binascii.a2b_qp` of the whole input. -/
def StreamsLikeA2bQP (write : Bytes → Bytes → Bytes × Bytes) : Prop :=
  ∀ chunks : List Bytes, run write [] chunks = a2bQP chunks.flatten

def QPOriginalStreams : Prop := StreamsLikeA2bQP writeOrig
def QPFixedStreams : Prop := StreamsLikeA2bQP writeFixed

theorem qpOriginalStreams_refuted : ¬ QPOriginalStreams := by
  intro h
  have := h [[120, 61, 61, 52], [49]]          -- b"x==4", b"1"
  have w1 : writeOrig [] [120, 61, 61, 52] = ([120], [EQ, 52]) := by
    have s1 : splitTail [120, 61, 61, 52] = ([120, EQ], [EQ, 52]) := by decide
    simp only [writeOrig, List.nil_append, s1]
    rw [a_plain _ (by decide), a_end]
  have w2 : writeOrig [EQ, 52] [49] = ([65], []) := by
    have s2 : splitTail [EQ, 52, 49] = ([EQ, 52, 49], []) := by decide
    simp only [writeOrig, List.cons_append, List.nil_append, s2]
    rw [a_hex _ (by decide) (by decide) (by decide) (by decide) (by decide), a_nil]
    rfl
  have whole : a2bQP [120, 61, 61, 52, 49] = [120, EQ, 52, 49] := by
    show a2bQP [120, EQ, EQ, 52, 49] = _
    rw [a_plain _ (by decide), a_eqeq, a_plain _ (by decide), a_plain _ (by decide), a_nil]
  have split : ([[120, 61, 61, 52], [49]] : List Bytes).flatten = [120, 61, 61, 52, 49] := rfl
  rw [split, whole] at this
  simp only [run, w1, w2] at this
  revert this; decide

theorem a2bQP_dropLine_append (r x : Bytes) (h : LF ∉ r) : dropLine (r ++ x) = dropLine x := by
  induction r with
  | nil => rfl
  | cons c r ih =>
    simp only [List.mem_cons, not_or] at h
    simp [dropLine, Ne.symm h.1, ih h.2]

theorem dropLine_append_of_mem (r x : Bytes) (h : LF ∈ r) : dropLine (r ++ x) = dropLine r ++ x := by
  induction r with
  | nil => simp at h
  | cons c r ih =>
    by_cases hc : c = LF
    · simp [dropLine, hc]
    · have : LF ∈ r := by
        rcases List.mem_cons.1 h with h | h
        · exact absurd h.symm hc
        · exact h
      simp [dropLine, hc, ih this]

theorem a2bQP_canon (l x : Bytes) (h : ∀ r, l = EQ :: CR :: r → LF ∉ r) :
    a2bQP (canon l ++ x) = a2bQP (l ++ x) := by
  match l, h with
  | [], _ => rfl
  | [_], _ => rfl
  | c :: d :: r, h =>
    simp only [canon]
    split
    · rename_i hcd
      obtain ⟨rfl, rfl⟩ := hcd
      have hr := h r rfl
      rw [show [EQ, CR] ++ x = EQ :: CR :: x from rfl, a_cr,
        show EQ :: CR :: r ++ x = EQ :: CR :: (r ++ x) from rfl, a_cr, a2bQP_dropLine_append r x hr]
    · rfl

theorem take_dropLine (r : Bytes) (h : LF ∈ r) :
    ∀ y, dropLine (r.take (r.length - (dropLine r).length) ++ y) = y := by
  induction r with
  | nil => simp at h
  | cons c r ih =>
    intro y
    by_cases hc : c = LF
    · simp [dropLine, hc]
    · have hm : LF ∈ r := by
        rcases List.mem_cons.1 h with h | h
        · exact absurd h.symm hc
        · exact h
      have hle := dropLine_length r
      have : (c :: r).length - (dropLine r).length = (r.length - (dropLine r).length) + 1 := by
        simp; omega
      simp only [dropLine, hc, if_false, this, List.take_succ_cons, List.cons_append]
      exact ih hm y

/-- The split point is a token boundary of `a2b_qp`, the held-back tail never
contains a completed soft line break, and `enc` begins with the first byte. -/
theorem split_spec (l : Bytes) :
    (∀ x, a2bQP (l ++ x) = a2bQP (splitQP l).1 ++ a2bQP ((splitQP l).2 ++ x)) ∧
    (∀ r, (splitQP l).2 = EQ :: CR :: r → LF ∉ r) := by
  induction hn : l.length using Nat.strongRecOn generalizing l with
  | ind n ih =>
    subst hn
    match l with
    | [] => simp [s_nil, a_nil]
    | c :: rest =>
      by_cases hc : c = EQ
      case neg =>
        have H := ih rest.length (by simp) rest rfl
        rw [s_plain rest hc]
        refine ⟨fun x => ?_, H.2⟩
        simp only [List.cons_append, a_plain _ hc, H.1 x]
      subst hc
      match rest with
      | [] =>
        rw [s_end]
        exact ⟨fun x => by simp [a_nil], fun r hr => by
          have := congrArg List.length hr; simp at this⟩
      | d :: r =>
        by_cases hd : d = EQ ∨ d = LF
        · have H := ih r.length (by simp; omega) r rfl
          rw [s_pair r hd]
          refine ⟨fun x => ?_, H.2⟩
          rcases hd with rfl | rfl
          · simp only [List.cons_append, a_eqeq, H.1 x]
          · simp only [List.cons_append, a_lf, H.1 x]
        have hd' := not_or.1 hd
        by_cases hcr : d = CR
        · subst hcr
          by_cases hlf : LF ∈ r
          · have hle := dropLine_length r
            have H := ih (dropLine r).length (by simp; omega) (dropLine r) rfl
            rw [s_soft r hlf]
            refine ⟨fun x => ?_, H.2⟩
            simp only [List.cons_append, a_cr]
            rw [dropLine_append_of_mem r x hlf, H.1 x, take_dropLine r hlf]
          · rw [s_softOpen r hlf]
            refine ⟨fun x => by simp [a_nil], fun y hy => ?_⟩
            have : r = y := by simpa using hy
            exact this ▸ hlf
        by_cases hhex : isHex d = true
        · match r with
          | [] =>
            rw [s_hexOpen hd hcr hhex]
            refine ⟨fun x => by simp [a_nil], fun y hy => ?_⟩
            have : d = CR := by simp at hy; exact hy.1
            exact absurd this hcr
          | e :: r' =>
            by_cases he : isHex e = true
            · have H := ih r'.length (by simp; omega) r' rfl
              rw [s_hex r' hd hcr hhex he]
              refine ⟨fun x => ?_, H.2⟩
              simp only [List.cons_append, a_hex _ hd'.2 hcr hd'.1 hhex he, H.1 x]
            · have H := ih (d :: e :: r').length (by simp) (d :: e :: r') rfl
              rw [s_hexLit r' hd hcr hhex he]
              refine ⟨fun x => ?_, H.2⟩
              have key : ∀ y, (y = [] ∨ ∃ tl, y = e :: tl) →
                  a2bQP (EQ :: d :: y) = EQ :: a2bQP (d :: y) := by
                intro y hy
                refine a_lit _ hd'.2 hcr hd'.1 (fun e' r'' h h2 => ?_)
                rcases hy with rfl | ⟨tl, rfl⟩
                · simp at h
                · have : e = e' := by simp at h; exact h.1
                  exact he (this ▸ h2.2)
              have htl : (splitQP (d :: e :: r')).1 = d :: (splitQP (e :: r')).1 := by
                rw [s_plain _ hd'.1]
              have hfull := key (e :: (r' ++ x)) (Or.inr ⟨_, rfl⟩)
              have hcut := key _ (s_head e r')
              have := H.1 x
              rw [htl] at this ⊢
              simp only [List.cons_append] at this ⊢
              rw [hfull, this, hcut, List.cons_append]
        · have H := ih (d :: r).length (by simp) (d :: r) rfl
          rw [s_lit r hd hcr hhex]
          refine ⟨fun x => ?_, H.2⟩
          have hlit : ∀ y, a2bQP (EQ :: d :: y) = EQ :: a2bQP (d :: y) := fun y =>
            a_lit _ hd'.2 hcr hd'.1 (fun _ _ _ h => hhex h.1)
          have htl : (splitQP (d :: r)).1 = d :: (splitQP r).1 := by rw [s_plain _ hd'.1]
          have := H.1 x
          simp only [List.cons_append] at this
          simp only [List.cons_append, hlit, this, htl]

theorem a2bQP_split (l x : Bytes) :
    a2bQP (l ++ x) = a2bQP (splitQP l).1 ++ a2bQP ((splitQP l).2 ++ x) := (split_spec l).1 x

theorem splitQP_rest (l : Bytes) : ∀ r, (splitQP l).2 = EQ :: CR :: r → LF ∉ r := (split_spec l).2

theorem run_writeFixed (chunks : List Bytes) :
    ∀ cache, run writeFixed cache chunks = a2bQP (cache ++ chunks.flatten) := by
  induction chunks with
  | nil =>
    intro cache
    cases cache <;> simp [run, a_nil]
  | cons d ds ih =>
    intro cache
    simp only [run, writeFixed, ih, List.flatten_cons]
    rw [a2bQP_canon _ _ (splitQP_rest _), ← a2bQP_split, List.append_assoc]

theorem qpFixedStreams_proven : QPFixedStreams := by
  intro chunks
  simpa using run_writeFixed chunks []

end UserModels.QP
