import UserModels.Dotenv.Props

/-! Editing a file of entries: `set_key` and `unset_key` succeed and give exactly the
expected file, blank lines, line endings and BOM included. -/

namespace Dotenv.Props

open Dotenv Dotenv.Parser PyLean

structure Ent where
  blanks : Nat
  key : Str
  value : Str

/-- The blank lines above an entry. -/
def blankOf (nl : Str) (e : Ent) : Str := (List.replicate e.blanks nl).flatten
/-- An entry as `set_key` writes it. -/
def bodyOf (nl : Str) (e : Ent) : Str := e.key ++ 61 :: quoteValue e.value ++ nl
def fullOf (nl : Str) (e : Ent) : Str := blankOf nl e ++ bodyOf nl e
/-- A file of entries with line ending `nl`. -/
def render (nl : Str) (es : List Ent) : Str := es.flatMap (fullOf nl)

def GoodEnt (e : Ent) : Prop := PlainKey e.key ∧ (parseVariables e.value).any isVar = false
def LineEnding (nl : Str) : Prop := nl = [10] ∨ nl = [13, 10]

theorem value_parse (value : Str) : ∃ q E, (q = 39 ∨ q = 34) ∧ quoteValue value = q :: E ++ [q] ∧
    13 ∉ E ∧ ∀ rest, parseValue (q :: (E ++ q :: rest)) = some (value, ⟨q :: E ++ [q], rest⟩) := by
  have hqv := quoteValue_eq value
  cases hc : value.contains 13
  · rw [hc] at hqv
    have h13 : 13 ∉ value := by simpa using hc
    refine ⟨39, value.flatMap esc1, Or.inl rfl, hqv, not_mem_flat _ _ _ ?_, fun rest => ?_⟩
    · intro c hcm hx
      unfold esc1 at hx
      split at hx
      · simp at hx
      · split at hx
        · simp at hx
        · simp at hx; exact h13 (hx ▸ hcm)
    · have := quotedBody_escape rest value
      simp [parseValue, reQuotedValue, this, decode_escape]
  · rw [hc] at hqv
    refine ⟨34, value.flatMap escC, Or.inr rfl, hqv, not_mem_flat _ _ _ ?_, fun rest => ?_⟩
    · intro c _ hx
      unfold escC at hx
      split at hx
      · simp at hx
      · split at hx
        · simp at hx
        · split at hx
          · simp at hx
          · next h => simp at hx; exact h (by simp [← hx])
    · have := quotedBody_escC rest value
      simp [parseValue, reQuotedValue, this, decode_escC]

/-- One entry at the head of the unread text is one binding, and the rest stays unread. -/
theorem parse_render_entry (nl : Str) (hnl : LineEnding nl) (e : Ent) (he : PlainKey e.key)
    (post : Str) (line0 : Nat) :
    (parseBinding ⟨fullOf nl e ++ post, line0⟩).1 =
      ⟨some e.key, some e.value, fullOf nl e, line0, false⟩ ∧
    (parseBinding ⟨fullOf nl e ++ post, line0⟩).2.rest = post := by
  obtain ⟨blanks, key, value⟩ := e
  obtain ⟨hne, hall, h39, _⟩ := he
  dsimp only at hne hall h39
  obtain ⟨q, E, hq, hqv, _, hp⟩ := value_parse value
  have hqh : isHSpace q = false := by rcases hq with rfl | rfl <;> decide
  have hq35 : (some q == some 35) = false := by rcases hq with rfl | rfl <;> decide
  cases key with
  | nil => exact absurd rfl hne
  | cons k0 ks =>
  have hk0 := isKeyChar_not (hall k0 (by simp))
  have h39' : k0 ≠ 39 := by simpa using h39
  generalize hblank : blankOf nl ⟨blanks, k0 :: ks, value⟩ = blank
  have hsp : ∀ c ∈ blank, isSpace c = true := by
    intro c hc
    rw [← hblank] at hc
    unfold blankOf at hc
    rw [List.mem_flatten] at hc
    obtain ⟨l, hl, hc⟩ := hc
    rw [List.eq_of_mem_replicate hl] at hc
    rcases hnl with rfl | rfl <;> simp at hc
    · subst hc; decide
    · rcases hc with rfl | rfl <;> decide
  generalize hbody : E ++ q :: (nl ++ post) = body
  generalize hinput : k0 :: ks ++ 61 :: q :: body = input
  have hhead : input = k0 :: (ks ++ 61 :: q :: body) := by simp [← hinput]
  have htext : fullOf nl ⟨blanks, k0 :: ks, value⟩ ++ post = blank ++ input := by
    simp [fullOf, bodyOf, hqv, hblank, ← hinput, ← hbody]
  have hws : reMultilineWs (blank ++ input) = ⟨blank, input⟩ := by
    have h0 : isSpace k0 = false := hk0.2.2
    unfold reMultilineWs starM
    rw [List.takeWhile_append_of_pos hsp, List.dropWhile_append_of_pos hsp, hhead]
    simp [h0]
  have hexp : reExport input = ⟨[], input⟩ := by
    unfold reExport
    split
    · next hpre =>
      obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.mp hpre
      have htw : (input.drop 6).takeWhile isHSpace = [] := by
        have hlen : 6 ≤ (k0 :: ks).length := by
          by_cases hl : 6 ≤ (k0 :: ks).length
          · exact hl
          · exfalso
            have h1 : input[(k0 :: ks).length]? = some 61 := by
              rw [← hinput, List.getElem?_append_right (Nat.le_refl _)]; simp
            have h2 : input[(k0 :: ks).length]? = exportWord[(k0 :: ks).length]? := by
              rw [← ht, List.getElem?_append_left (by simp [exportWord] at hl ⊢; omega)]
            rw [h2] at h1
            have : (61 : Nat) ∈ exportWord := List.mem_of_getElem? h1
            simp [exportWord] at this
        have hdrop : input.drop 6 = (k0 :: ks).drop 6 ++ 61 :: q :: body := by
          rw [← hinput, List.drop_append_of_le_length hlen]
        rw [hdrop]
        cases hc : (k0 :: ks).drop 6 with
        | nil =>
          have : isHSpace 61 = false := by decide
          simp [this]
        | cons x xs =>
          have hx : x ∈ k0 :: ks := List.mem_of_mem_drop (i := 6) (by rw [hc]; simp)
          have := (isKeyChar_not (hall x hx)).2.2
          simp [isHSpace, this]
      simp [htw]
    · rfl
  have h61 : isKeyChar 61 = false := by decide
  have htake : input.takeWhile isKeyChar = k0 :: ks := by
    rw [← hinput, List.takeWhile_append_of_pos hall]; simp [h61]
  have hdropk : input.dropWhile isKeyChar = 61 :: q :: body := by
    rw [← hinput, List.dropWhile_append_of_pos hall]; simp [h61]
  have hkey : parseKey input = some (some (k0 :: ks), ⟨k0 :: ks, 61 :: q :: body⟩) := by
    unfold parseKey
    have a : (input.head? == some 35) = false := by rw [hhead]; simpa using hk0.2.1
    have b : (input.head? == some 39) = false := by rw [hhead]; simpa using h39'
    simp [a, b, reUnquotedKey, htake, hdropk]
  have hws2 : reWs (61 :: q :: body) = ⟨[], 61 :: q :: body⟩ := by
    have : isHSpace 61 = false := by decide
    simp [reWs, starM, this]
  have heq : reEqual (61 :: q :: body) = some ⟨[61], q :: body⟩ := by
    simp [reEqual, hqh]
  have hval : parseValue (q :: body) = some (value, ⟨q :: E ++ [q], nl ++ post⟩) := by
    rw [← hbody]; exact hp _
  have hcom : reComment (nl ++ post) = ⟨[], nl ++ post⟩ := by
    have a : isHSpace 10 = false := by decide
    have b : isHSpace 13 = false := by decide
    rcases hnl with rfl | rfl <;> simp [reComment, a, b]
  have heol : reEndOfLine (nl ++ post) = some ⟨nl, post⟩ := by
    have a : isHSpace 10 = false := by decide
    have b : isHSpace 13 = false := by decide
    rcases hnl with rfl | rfl <;> simp [reEndOfLine, matchNewline, a, b]
  have hfull : fullOf nl ⟨blanks, k0 :: ks, value⟩
      = blank ++ (k0 :: ks) ++ [61] ++ (q :: E ++ [q]) ++ nl := by
    simp [fullOf, bodyOf, hqv, hblank]
  rw [htext, hfull]
  have hne' : input.isEmpty = false := by rw [hhead]; rfl
  unfold parseBinding
  have h6 : (decide ([61].length > 1) && some q == some 35) = false := by simp
  simp only [adv, hws, hne', Bool.false_eq_true, if_false, hexp, hkey, hws2, heq,
    List.head?_cons, h6, hval, Parser.finish, hcom, heol, List.nil_append, List.append_nil]
  exact ⟨trivial, trivial⟩

def core (b : Binding) : Option Str × Option Str × Str × Bool :=
  (b.key, b.value, b.original, b.error)
def expected (nl : Str) (e : Ent) : Option Str × Option Str × Str × Bool :=
  (some e.key, some e.value, fullOf nl e, false)

theorem full_ne (nl : Str) (hnl : LineEnding nl) (e : Ent) : fullOf nl e ≠ [] := by
  unfold fullOf bodyOf
  rcases hnl with rfl | rfl <;> simp

theorem parseLoop_render (nl : Str) (hnl : LineEnding nl) : ∀ (es : List Ent),
    (∀ e ∈ es, PlainKey e.key) → ∀ (fuel line : Nat), (render nl es).length < fuel →
    (parseLoop fuel ⟨render nl es, line⟩).map core = es.map (expected nl) := by
  intro es
  induction es with
  | nil =>
    intro _ fuel line h
    cases fuel with
    | zero => omega
    | succ n => simp [parseLoop, render]
  | cons e r ih =>
    intro hg fuel line h
    have hr : render nl (e :: r) = fullOf nl e ++ render nl r := by simp [render]
    have hlen : 0 < (fullOf nl e).length :=
      List.length_pos_iff.mpr (full_ne nl hnl e)
    rw [hr, List.length_append] at h
    cases fuel with
    | zero => omega
    | succ n =>
      have hne : (fullOf nl e ++ render nl r).isEmpty = false := by
        simpa using fun h => absurd h (full_ne nl hnl e)
      obtain ⟨h1, h2⟩ := parse_render_entry nl hnl e (hg e (by simp)) (render nl r) line
      rw [hr]
      unfold parseLoop
      simp only [hne, Bool.false_eq_true, if_false, List.map_cons]
      generalize hpb : parseBinding ⟨fullOf nl e ++ render nl r, line⟩ = pb at h1 h2
      obtain ⟨b, st⟩ := pb
      obtain ⟨rest, l'⟩ := st
      dsimp only at h1 h2 ⊢
      subst h2
      rw [ih (fun x hx => hg x (by simp [hx])) n l' (by omega), h1]
      rfl

def Bom (bom : Str) : Prop := bom = [] ∨ bom = [65279]

theorem render_head (nl : Str) (hnl : LineEnding nl) (es : List Ent)
    (h : ∀ e ∈ es, PlainKey e.key) : (render nl es).head? ≠ some 65279 := by
  cases es with
  | nil => simp [render]
  | cons e r =>
    have hr : render nl (e :: r) = blankOf nl e ++ (bodyOf nl e ++ render nl r) := by
      simp [render, fullOf]
    rw [hr]
    obtain ⟨hne, _, _, hb⟩ := h e (by simp)
    cases hbl : blankOf nl e with
    | nil =>
      unfold bodyOf
      cases hk : e.key with
      | nil => exact absurd hk hne
      | cons k ks => rw [hk] at hb; simpa using hb
    | cons c cs =>
      have hc : c ∈ blankOf nl e := by rw [hbl]; simp
      unfold blankOf at hc
      rw [List.mem_flatten] at hc
      obtain ⟨l, hl, hc⟩ := hc
      rw [List.eq_of_mem_replicate hl] at hc
      rcases hnl with rfl | rfl <;> simp at hc
      · subst hc; simp
      · rcases hc with rfl | rfl <;> simp

theorem parse_render (nl : Str) (hnl : LineEnding nl) (bom : Str) (hbom : Bom bom)
    (es : List Ent) (h : ∀ e ∈ es, PlainKey e.key) :
    (parseStream (bom ++ render nl es)).map core = es.map (expected nl) ∧
    bomOf (bom ++ render nl es) = bom ∧ removeBom (bom ++ render nl es) = render nl es := by
  have hh := render_head nl hnl es h
  have hrm : removeBom (bom ++ render nl es) = render nl es := by
    rcases hbom with rfl | rfl
    · rw [List.nil_append]
      unfold removeBom
      split
      · next r heq => rw [heq] at hh; exact absurd rfl hh
      · rfl
    · rfl
  refine ⟨?_, ?_, hrm⟩
  · unfold parseStream
    rw [hrm]
    exact parseLoop_render nl hnl es h _ 1 (by omega)
  · rcases hbom with rfl | rfl
    · unfold bomOf
      rw [List.nil_append, if_neg]
      simpa using hh
    · rfl

/-- Facts about the bindings of a rendered file, through `core`. -/
theorem flat_of_core (nl : Str) (f : Str → Str → Str) : ∀ (bs : List Binding) (es : List Ent),
    bs.map core = es.map (expected nl) →
    (∀ (g : Option Str → Str → Str), bs.flatMap (fun b => g b.key b.original)
      = es.flatMap (fun e => g (some e.key) (fullOf nl e))) ∧
    (∀ (p : Option Str → Bool), bs.any (fun b => p b.key) = es.any (fun e => p (some e.key))) ∧
    (∀ (p : Str → Bool), bs.any (fun b => p b.original) = es.any (fun e => p (fullOf nl e))) ∧
    (∀ (g : Option Str → Option Str → Option (Str × Option Str)),
      bs.filterMap (fun b => g b.key b.value)
        = es.filterMap (fun e => g (some e.key) (some e.value))) ∧
    (∀ k, (bs.filter (fun b => b.key == some k)).map (·.value)
      = (es.filter (fun e => e.key == k)).map (fun e => some e.value)) := by
  intro bs
  induction bs with
  | nil =>
    intro es h
    cases es with
    | nil => simp
    | cons e r => simp at h
  | cons b t ih =>
    intro es h
    cases es with
    | nil => simp at h
    | cons e r =>
      simp only [List.map_cons, List.cons.injEq, core, expected, Prod.mk.injEq] at h
      obtain ⟨⟨hk, hv, ho, _⟩, ht⟩ := h
      obtain ⟨a, b1, c, d, f'⟩ := ih r ht
      refine ⟨fun g => ?_, fun p => ?_, fun p => ?_, fun g => ?_, fun k => ?_⟩
      · rw [List.flatMap_cons, List.flatMap_cons, a g, hk, ho]
      · rw [List.any_cons, List.any_cons, b1 p, hk]
      · rw [List.any_cons, List.any_cons, c p, ho]
      · rw [List.filterMap_cons, List.filterMap_cons, d g, hk, hv]
      · rw [List.filter_cons, List.filter_cons, hk]
        have : (some e.key == some k) = (e.key == k) := rfl
        rw [this]
        split
        · rw [List.map_cons, List.map_cons, f' k, hv]
        · exact f' k

theorem unl_append : ∀ (a b : Str), 13 ∉ a →
    universalNewlines (a ++ b) = a ++ universalNewlines b := by
  intro a b
  induction a with
  | nil => intro _; rfl
  | cons c r ih =>
    intro h
    simp only [List.mem_cons, not_or] at h
    have hc : c ≠ 13 := fun e => h.1 e.symm
    have : universalNewlines (c :: (r ++ b)) = c :: universalNewlines (r ++ b) := by
      conv => lhs; unfold universalNewlines
      split <;> simp_all
    rw [List.cons_append, this, ih h.2, List.cons_append]

theorem unl_nl (nl : Str) (hnl : LineEnding nl) (b : Str) :
    universalNewlines (nl ++ b) = 10 :: universalNewlines b := by
  rcases hnl with rfl | rfl
  · exact unl_append [10] b (by decide)
  · rfl

/-- Reading a rendered file in text mode gives the same entries with LF endings. -/
theorem unl_render (nl : Str) (hnl : LineEnding nl) (bom : Str) (hbom : Bom bom) :
    ∀ es : List Ent, (∀ e ∈ es, PlainKey e.key) →
    universalNewlines (bom ++ render nl es) = bom ++ render [10] es := by
  intro es h
  have hb : 13 ∉ bom := by rcases hbom with rfl | rfl <;> decide
  rw [unl_append _ _ hb]
  congr 1
  induction es with
  | nil => rfl
  | cons e r ih =>
    have hr : ∀ n : Str, render n (e :: r) = fullOf n e ++ render n r := by
      intro n; simp [render]
    rw [hr, hr]
    have hblank : ∀ (n : Nat) (rest : Str),
        universalNewlines ((List.replicate n nl).flatten ++ rest)
          = (List.replicate n [10]).flatten ++ universalNewlines rest := by
      intro n rest
      induction n with
      | zero => rfl
      | succ m ih =>
        simp only [List.replicate_succ, List.flatten_cons, List.append_assoc]
        rw [unl_nl nl hnl, ih]
        rfl
    have hline : 13 ∉ e.key ++ 61 :: quoteValue e.value := by
      obtain ⟨q, E, hq, hqv, hE, _⟩ := value_parse e.value
      have hk : 13 ∉ e.key := fun hm => by
        have := (isKeyChar_not ((h e (by simp)).2.1 13 hm)).2.2
        exact absurd this (by decide)
      have hq13 : q ≠ 13 := by rcases hq with rfl | rfl <;> decide
      rw [hqv]
      simp only [List.cons_append, List.mem_append, List.mem_cons, List.not_mem_nil, or_false,
        not_or]
      exact ⟨hk, by decide, Ne.symm hq13, hE, Ne.symm hq13⟩
    have hfull : ∀ n : Str, fullOf n e ++ render n r
        = (List.replicate e.blanks n).flatten ++
          ((e.key ++ 61 :: quoteValue e.value) ++ (n ++ render n r)) := by
      intro n; simp [fullOf, blankOf, bodyOf]
    rw [hfull, hfull, hblank, unl_append _ _ hline, unl_nl nl hnl,
      ih (fun x hx => h x (by simp [hx]))]
    rfl

theorem blank_of_full (nl : Str) (hnl : LineEnding nl) (e : Ent) (h : PlainKey e.key) :
    leadingBlank (fullOf nl e) = blankOf nl e := by
  have hsp : ∀ c ∈ blankOf nl e, isSpace c = true := by
    intro c hc
    unfold blankOf at hc
    rw [List.mem_flatten] at hc
    obtain ⟨l, hl, hc⟩ := hc
    rw [List.eq_of_mem_replicate hl] at hc
    rcases hnl with rfl | rfl <;> simp at hc
    · subst hc; decide
    · rcases hc with rfl | rfl <;> decide
  have htake : (fullOf nl e).takeWhile isSpace = blankOf nl e := by
    obtain ⟨hne, hall, _, _⟩ := h
    unfold fullOf bodyOf
    rw [List.takeWhile_append_of_pos hsp]
    cases hk : e.key with
    | nil => exact absurd hk hne
    | cons k ks =>
      have := (isKeyChar_not (hall k (by rw [hk]; simp))).2.2
      simp [this]
  unfold leadingBlank
  rw [htake]
  have : (blankOf nl e).reverse.dropWhile (fun c => !isNl c) = (blankOf nl e).reverse := by
    unfold blankOf
    cases hn : e.blanks with
    | zero => rfl
    | succ m =>
      rw [List.replicate_succ', List.flatten_append]
      rcases hnl with rfl | rfl <;> simp [isNl, List.reverse_append]
  rw [this, List.reverse_reverse]

theorem line_of_full (nl : Str) (e : Ent) (v : Str) :
    leadingBlank (fullOf nl e) = blankOf nl e →
    leadingBlank (fullOf nl e) ++ lineOut .always false e.key v ++ nl
      = fullOf nl { e with value := v } := by
  intro h
  rw [h]
  simp [fullOf, bodyOf, blankOf, lineOut, valueOut, quoted]

theorem render_not_crlf (e : Ent) : endsCRLF (fullOf [10] e) = false := by
  obtain ⟨q, E, hq, hqv, _, _⟩ := value_parse e.value
  have hq13 : q ≠ 13 := by rcases hq with rfl | rfl <;> decide
  unfold endsCRLF
  rw [Bool.eq_false_iff]
  intro h
  rw [List.isSuffixOf_iff_suffix] at h
  obtain ⟨t, ht⟩ := h
  have e1 : fullOf [10] e = (blankOf [10] e ++ e.key ++ 61 :: q :: E) ++ [q, 10] := by
    simp [fullOf, bodyOf, hqv]
  rw [e1] at ht
  have := (List.append_inj' ht rfl).2
  simp at this
  exact hq13 this.symm

theorem newline_render (nl : Str) (hnl : LineEnding nl) (bs : List Binding) (es : List Ent)
    (h : bs.map core = es.map (expected nl)) :
    newlineOf bs = if es = [] then [10] else nl := by
  obtain ⟨_, _, c, _, _⟩ := flat_of_core nl (fun a _ => a) bs es h
  unfold newlineOf
  rw [c]
  cases es with
  | nil => rfl
  | cons e r =>
    rw [if_neg (show e :: r ≠ [] by simp)]
    rcases hnl with rfl | rfl
    · have : (e :: r).any (fun e => endsCRLF (fullOf [10] e)) = false := by
        rw [List.any_eq_false]
        intro x _
        simp [render_not_crlf]
      rw [this]; rfl
    · have : endsCRLF (fullOf [13, 10] e) = true := by
        unfold endsCRLF
        rw [List.isSuffixOf_iff_suffix]
        exact ⟨blankOf [13, 10] e ++ e.key ++ 61 :: quoteValue e.value, by simp [fullOf, bodyOf]⟩
      simp [this]

def setVal (k v : Str) (e : Ent) : Ent := if e.key == k then { e with value := v } else e

/-- What the edited file should be. -/
def afterSet (nl bom : Str) (es : List Ent) (k v : Str) : Str :=
  bom ++ if es.any (fun e => e.key == k) then render nl (es.map (setVal k v))
    else render (if es = [] then [10] else nl) (es ++ [⟨0, k, v⟩])

def others (k : Str) (es : List Ent) : Env :=
  es.filterMap fun e => if e.key == k then none else some (e.key, some e.value)

theorem others_render (nl : Str) (hnl : LineEnding nl) (bom : Str) (hbom : Bom bom)
    (es : List Ent) (h : ∀ e ∈ es, PlainKey e.key) (k : Str) :
    otherEntries (bom ++ render nl es) k = others k es := by
  unfold otherEntries readBack
  rw [unl_render nl hnl bom hbom es h]
  have hp := (parse_render [10] (Or.inl rfl) bom hbom es h).1
  obtain ⟨_, _, _, d, _⟩ := flat_of_core [10] (fun a _ => a) _ _ hp
  exact d (fun key value => key.bind fun x => if x == k then none else some (x, value))

theorem reads_render (nl : Str) (hnl : LineEnding nl) (bom : Str) (hbom : Bom bom)
    (es : List Ent) (h : ∀ e ∈ es, PlainKey e.key) (k v : Str)
    (hex : es.any (fun e => e.key == k) = true) (hv : ∀ e ∈ es, e.key = k → e.value = v) :
    readsAs k (some v) (bom ++ render nl es) = true := by
  unfold readsAs readBack
  rw [unl_render nl hnl bom hbom es h]
  have hp := (parse_render [10] (Or.inl rfl) bom hbom es h).1
  obtain ⟨_, _, _, _, f⟩ := flat_of_core [10] (fun a _ => a) _ _ hp
  have hf := f k
  have hne : es.filter (fun e => e.key == k) ≠ [] := by
    rw [List.any_eq_true] at hex
    obtain ⟨x, hx, hk⟩ := hex
    intro habs
    have : x ∈ es.filter (fun e => e.key == k) := List.mem_filter.mpr ⟨hx, hk⟩
    rw [habs] at this
    cases this
  split
  · next b hb =>
    have hm : b.value ∈ ((parseStream (bom ++ render [10] es)).filter
        (fun b => b.key == some k)).map (·.value) :=
      List.mem_map_of_mem (List.mem_of_getLast? hb)
    rw [hf, List.mem_map] at hm
    obtain ⟨x, hx, hxv⟩ := hm
    rw [List.mem_filter] at hx
    rw [← hxv, hv x hx.1 (by simpa using hx.2)]
    simp
  · next hb =>
    rw [List.getLast?_eq_none_iff] at hb
    rw [hb] at hf
    exact absurd (List.map_eq_nil_iff.mp hf.symm) hne

theorem checkLine_entry (k v : Str) (hk : PlainKey k)
    (hv : (parseVariables v).any isVar = false) :
    checkLine true k v (lineOut .always false k v) = .ok (some v) := by
  have hline : lineOut .always false k v ++ [10] = fullOf [10] ⟨0, k, v⟩ := by
    simp [fullOf, bodyOf, blankOf, lineOut, valueOut, quoted]
  have hr : ∃ n, readBack (lineOut .always false k v ++ [10]) =
      [⟨some k, some v, fullOf [10] ⟨0, k, v⟩, n, false⟩] := by
    have h1 : ∀ e ∈ [(⟨0, k, v⟩ : Ent)], PlainKey e.key := by simpa using hk
    have hu := unl_render [10] (Or.inl rfl) [] (Or.inl rfl) _ h1
    have hp := (parse_render [10] (Or.inl rfl) [] (Or.inl rfl) _ h1).1
    have e : ([] : Str) ++ render [10] [(⟨0, k, v⟩ : Ent)] = fullOf [10] ⟨0, k, v⟩ := by
      simp [render]
    rw [e] at hu hp
    unfold readBack
    rw [hline, hu]
    cases hs : parseStream (fullOf [10] ⟨0, k, v⟩) with
    | nil => rw [hs] at hp; simp at hp
    | cons b t =>
      rw [hs] at hp
      cases t with
      | cons _ _ => simp at hp
      | nil =>
        obtain ⟨bk, bv, bo, bl, be⟩ := b
        simp only [List.map_cons, List.map_nil, core, expected, List.cons.injEq,
          Prod.mk.injEq, and_true] at hp
        obtain ⟨rfl, rfl, rfl, rfl⟩ := hp
        exact ⟨bl, rfl⟩
  obtain ⟨n, hr⟩ := hr
  unfold checkLine
  rw [hr]
  have : (parseVariables v).any (fun a => match a with | .var .. => true | _ => false)
      = false := by
    have e : (fun a : Atom => match a with | .var .. => true | _ => false) = isVar := by
      funext a; cases a <;> rfl
    rw [e]; exact hv
  simp [-List.any_eq_false]
  exact fun x hx => Bool.eq_false_iff.mpr (List.any_eq_false.mp this x hx)

/-- On any file of entries (blank lines, LF or CRLF, with or without BOM), `set_key` succeeds
and gives the file with that key's value replaced, or the entry appended. -/
def EditSet : Prop :=
  ∀ (nl bom : Str) (es : List Ent) (k v : Str), LineEnding nl → Bom bom →
    (∀ e ∈ es, GoodEnt e) → PlainKey k → (parseVariables v).any isVar = false →
    (lineOut .always false k v).any isSurrogate = false →
    setKey (cps "always") false (bom ++ render nl es) k v = .ok (afterSet nl bom es k v)

theorem editSet : EditSet := by
  intro nl bom es k v hnl hbom hg hk hv hs
  have hkeys : ∀ e ∈ es, PlainKey e.key := fun e he => (hg e he).1
  obtain ⟨hp, hbomOf, hrm⟩ := parse_render nl hnl bom hbom es hkeys
  obtain ⟨a, b, _, _, _⟩ := flat_of_core nl (fun a _ => a) _ _ hp
  have hany : (parseStream (bom ++ render nl es)).any (fun x => x.key == some k)
      = es.any (fun e => e.key == k) := b (fun key => key == some k)
  have hnew : (if es = [] then [10] else nl) = newlineOf (parseStream (bom ++ render nl es)) :=
    (newline_render nl hnl _ _ hp).symm
  have hnl' : LineEnding (if es = [] then [10] else nl) := by
    split
    · exact Or.inl rfl
    · exact hnl
  have hset : setText k (lineOut .always false k v) (bom ++ render nl es)
      = afterSet nl bom es k v := by
    rw [setText_spec]
    unfold setSpec afterSet
    dsimp only
    rw [hany, hbomOf, hrm, ← hnew]
    cases hex : es.any (fun e => e.key == k)
    · simp only [Bool.false_eq_true, if_false]
      have hend : render nl es ≠ [] → endsEol (render nl es) = true := by
        intro h
        cases hr : es.reverse with
        | nil =>
          have : es = [] := by simpa using hr
          subst this
          exact absurd rfl h
        | cons x xs =>
          have : es = xs.reverse ++ [x] := by
            have := congrArg List.reverse hr
            simpa using this
          rw [this]
          have e1 : render nl (xs.reverse ++ [x]) = render nl xs.reverse ++
              (blankOf nl x ++ x.key ++ 61 :: quoteValue x.value) ++ nl := by
            simp [render, fullOf, bodyOf]
          rw [e1]
          have last : ∀ a : Str, endsEol (a ++ nl) = true := by
            intro z
            unfold endsEol endsNl
            rcases hnl with rfl | rfl
            · rw [List.getLast?_concat]; rfl
            · rw [show z ++ [13, 10] = (z ++ [13]) ++ [10] by simp, List.getLast?_concat]; rfl
          exact last _
      have hsep : ¬(render nl es ≠ [] ∧ endsEol (render nl es) = false) := by
        intro ⟨h1, h2⟩
        rw [hend h1] at h2
        cases h2
      rw [if_neg hsep, List.append_nil]
      have : render (if es = [] then [10] else nl) (es ++ [⟨0, k, v⟩])
          = render nl es ++ (lineOut .always false k v ++ if es = [] then [10] else nl) := by
        have hl : ∀ n : Str, fullOf n ⟨0, k, v⟩ = lineOut .always false k v ++ n := by
          intro n; simp [fullOf, bodyOf, blankOf, lineOut, valueOut, quoted]
        split
        · next h => subst h; simp [render, hl]
        · simp [render, hl]
      rw [this, List.append_assoc]
    · simp only [if_true]
      congr 1
      rw [a (fun key orig => if key == some k then
        leadingBlank orig ++ lineOut .always false k v ++
          (if es = [] then [10] else nl) else orig)]
      have hne : es ≠ [] := by intro h; subst h; simp at hex
      rw [if_neg hne]
      unfold render
      rw [List.flatMap_map]
      have : ∀ l : List Ent, (∀ e ∈ l, PlainKey e.key) →
          l.flatMap (fun e => if some e.key == some k then
            leadingBlank (fullOf nl e) ++ lineOut .always false k v ++ nl else fullOf nl e)
          = l.flatMap (fun e => fullOf nl (setVal k v e)) := by
        intro l
        induction l with
        | nil => intro _; rfl
        | cons e r ih =>
          intro hl
          rw [List.flatMap_cons, List.flatMap_cons, ih (fun x hx => hl x (by simp [hx]))]
          congr 1
          have e1 : (some e.key == some k) = (e.key == k) := rfl
          unfold setVal
          rw [e1]
          split
          · next h =>
            have h' : e.key = k := by simpa using h
            rw [← h']
            exact line_of_full nl e v (blank_of_full nl hnl e (hl e (by simp)))
          · rfl
      exact this es hkeys
  -- the two checks on the new content
  have hnewkeys : ∀ e ∈ es.map (setVal k v), PlainKey e.key := by
    intro e he
    rw [List.mem_map] at he
    obtain ⟨x, hx, rfl⟩ := he
    unfold setVal
    split <;> exact hkeys x hx
  have happ : ∀ e ∈ es ++ [(⟨0, k, v⟩ : Ent)], PlainKey e.key := by
    intro e he
    rw [List.mem_append, List.mem_singleton] at he
    rcases he with he | rfl
    · exact hkeys e he
    · exact hk
  have hchecks : readsAs k (some v) (afterSet nl bom es k v) = true ∧
      otherEntries (afterSet nl bom es k v) k = otherEntries (bom ++ render nl es) k := by
    rw [others_render nl hnl bom hbom es hkeys]
    unfold afterSet
    cases hex : es.any (fun e => e.key == k)
    · simp only [Bool.false_eq_true, if_false]
      refine ⟨reads_render _ hnl' bom hbom _ happ k v (by simp) ?_, ?_⟩
      · intro e he hek
        rw [List.mem_append, List.mem_singleton] at he
        rcases he with he | rfl
        · rw [List.any_eq_false] at hex
          exact absurd (by simp [hek]) (hex e he)
        · rfl
      · rw [others_render _ hnl' bom hbom _ happ]
        unfold others
        simp [List.filterMap_append]
    · simp only [if_true]
      refine ⟨reads_render nl hnl bom hbom _ hnewkeys k v ?_ ?_, ?_⟩
      · rw [List.any_eq_true] at hex ⊢
        obtain ⟨x, hx, h⟩ := hex
        refine ⟨_, List.mem_map_of_mem (f := setVal k v) hx, ?_⟩
        unfold setVal
        rw [if_pos h]
        exact h
      · intro e he hek
        rw [List.mem_map] at he
        obtain ⟨x, _, rfl⟩ := he
        unfold setVal at hek ⊢
        split
        · rfl
        · next h =>
          rw [if_neg h] at hek
          exact absurd (by simp [hek]) h
      · rw [others_render nl hnl bom hbom _ hnewkeys]
        unfold others
        rw [List.filterMap_map]
        congr 1
        funext e
        by_cases h : (e.key == k) = true
        · simp only [Function.comp, setVal, if_pos h, h, if_true]
        · simp only [Function.comp, setVal, if_neg h]
  have hm : quoteModeOf (cps "always") = .ok .always := by decide
  have hq : quoted .always v = true := rfl
  unfold setKey
  rw [hm]
  show (checkLine (quoted .always v) k v (lineOut .always false k v) >>= fun want => _) = _
  rw [hq, checkLine_entry k v hk hv]
  show (if _ then _ else if _ then _ else _) = _
  rw [hset, hchecks.1, hchecks.2, hs]
  simp

/-- On any file of entries, `unset_key` removes exactly that key's entries and keeps the
blank lines above them; with no such entry it reports failure and changes nothing. -/
def EditUnset : Prop :=
  ∀ (nl bom : Str) (es : List Ent) (k : Str), LineEnding nl → Bom bom →
    (∀ e ∈ es, PlainKey e.key) →
    unsetKey (some (bom ++ render nl es)) k =
      .ok (if es.any (fun e => e.key == k) then
        (some (bom ++ es.flatMap (fun e => if e.key == k then blankOf nl e else fullOf nl e)),
          some true)
      else (some (bom ++ render nl es), none))

/-- Blank lines followed by entries: what a removal leaves. -/
theorem unsetEdit_aux (nl : Str) (k : Str) : ∀ (es : List Ent) (pre : Nat),
    ∃ (es' : List Ent) (tail : Nat),
      (List.replicate pre nl).flatten ++
        es.flatMap (fun e => if e.key == k then blankOf nl e else fullOf nl e)
        = render nl es' ++ (List.replicate tail nl).flatten ∧
      es'.map (fun e => (e.key, e.value)) =
        (es.filter (fun e => !(e.key == k))).map (fun e => (e.key, e.value)) := by
  intro es
  induction es with
  | nil => intro pre; exact ⟨[], pre, by simp [render], rfl⟩
  | cons e r ih =>
    intro pre
    cases h : (e.key == k)
    · obtain ⟨es', tail, h1, h2⟩ := ih 0
      refine ⟨⟨pre + e.blanks, e.key, e.value⟩ :: es', tail, ?_, ?_⟩
      · simp only [List.replicate_zero, List.flatten_nil, List.nil_append] at h1
        rw [List.flatMap_cons, h, h1]
        simp [render, fullOf, blankOf, bodyOf, ← List.replicate_append_replicate]
      · simp [h, h2]
    · obtain ⟨es', tail, h1, h2⟩ := ih (pre + e.blanks)
      refine ⟨es', tail, ?_, by simp [h, h2]⟩
      rw [List.flatMap_cons, h, if_pos rfl, ← h1]
      simp [blankOf, ← List.replicate_append_replicate]

theorem dropWhile_all : ∀ s : Str, (∀ c ∈ s, isSpace c = true) → s.dropWhile isSpace = [] := by
  intro s
  induction s with
  | nil => intro _; rfl
  | cons c r ih =>
    intro h
    rw [List.dropWhile_cons_of_pos (h c (by simp))]
    exact ih (fun x hx => h x (by simp [hx]))

theorem blank_line_parse (nl : Str) (hnl : LineEnding nl) (tail line : Nat) (fuel : Nat) :
    ∀ b ∈ parseLoop fuel ⟨(List.replicate tail nl).flatten, line⟩, b.key = none := by
  intro b hb
  have hsp : ∀ c ∈ (List.replicate tail nl).flatten, isSpace c = true := by
    intro c hc
    rw [List.mem_flatten] at hc
    obtain ⟨l, hl, hc⟩ := hc
    rw [List.eq_of_mem_replicate hl] at hc
    rcases hnl with rfl | rfl <;> simp at hc
    · subst hc; decide
    · rcases hc with rfl | rfl <;> decide
  generalize (List.replicate tail nl).flatten = s at hsp hb
  cases fuel with
  | zero => cases hb
  | succ n =>
    unfold parseLoop at hb
    split at hb
    · cases hb
    · have h1 : (starM isSpace s).rest = [] := by
        unfold starM
        exact dropWhile_all s hsp
      have h2 : (parseBinding ⟨s, line⟩).1.key = none ∧ (parseBinding ⟨s, line⟩).2.rest = [] := by
        unfold parseBinding
        dsimp only [adv, reMultilineWs]
        rw [h1]
        exact ⟨rfl, rfl⟩
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hb
      · exact h2.1
      · have : parseLoop n (parseBinding ⟨s, line⟩).2 = [] := by
          cases n with
          | zero => rfl
          | succ m => unfold parseLoop; simp [h2.2]
        rw [this] at hb
        cases hb

/-- Entries followed by blank lines read as the entries. -/
theorem others_tail (nl : Str) (hnl : LineEnding nl) (k : Str) (tail : Nat) :
    ∀ (es : List Ent), (∀ e ∈ es, PlainKey e.key) → ∀ (fuel line : Nat),
    (render nl es ++ (List.replicate tail nl).flatten).length < fuel →
    (parseLoop fuel ⟨render nl es ++ (List.replicate tail nl).flatten, line⟩).filterMap
      (fun b => b.key.bind fun x => if x == k then none else some (x, b.value))
      = others k es := by
  intro es
  induction es with
  | nil =>
    intro _ fuel line _
    simp only [render, List.flatMap_nil, List.nil_append, others, List.filterMap_nil]
    rw [List.filterMap_eq_nil_iff]
    intro b hb
    rw [blank_line_parse nl hnl tail line fuel b hb]
    rfl
  | cons e r ih =>
    intro hg fuel line h
    have hr : render nl (e :: r) ++ (List.replicate tail nl).flatten
        = fullOf nl e ++ (render nl r ++ (List.replicate tail nl).flatten) := by
      simp [render]
    have hlen : 0 < (fullOf nl e).length := List.length_pos_iff.mpr (full_ne nl hnl e)
    rw [hr, List.length_append] at h
    cases fuel with
    | zero => omega
    | succ n =>
      have hne : (fullOf nl e ++ (render nl r ++ (List.replicate tail nl).flatten)).isEmpty
          = false := by
        rw [List.isEmpty_eq_false_iff]
        intro habs
        rw [List.append_eq_nil_iff] at habs
        exact full_ne nl hnl e habs.1
      obtain ⟨h1, h2⟩ := parse_render_entry nl hnl e (hg e (by simp))
        (render nl r ++ (List.replicate tail nl).flatten) line
      rw [hr]
      unfold parseLoop
      simp only [hne, Bool.false_eq_true, if_false]
      generalize hpb : parseBinding
        ⟨fullOf nl e ++ (render nl r ++ (List.replicate tail nl).flatten), line⟩ = pb at h1 h2
      obtain ⟨b, st⟩ := pb
      obtain ⟨rest, l'⟩ := st
      dsimp only at h1 h2 ⊢
      subst h2
      rw [List.filterMap_cons, ih (fun x hx => hg x (by simp [hx])) n l' (by omega), h1]
      unfold others
      rw [List.filterMap_cons]
      by_cases hk : e.key = k <;> simp [hk]

theorem editUnset : EditUnset := by
  intro nl bom es k hnl hbom hkeys
  obtain ⟨hp, hbomOf, _⟩ := parse_render nl hnl bom hbom es hkeys
  obtain ⟨a, b, _, _, _⟩ := flat_of_core nl (fun a _ => a) _ _ hp
  have hany : (parseStream (bom ++ render nl es)).any (fun x => x.key == some k)
      = es.any (fun e => e.key == k) := b (fun key => key == some k)
  have htext : unsetText k (bom ++ render nl es) =
      bom ++ es.flatMap (fun e => if e.key == k then blankOf nl e else fullOf nl e) := by
    unfold unsetText
    rw [hbomOf, a (fun key orig => if key == some k then leadingBlank orig else orig)]
    congr 1
    have : ∀ l : List Ent, (∀ e ∈ l, PlainKey e.key) →
        l.flatMap (fun e => if some e.key == some k then leadingBlank (fullOf nl e)
          else fullOf nl e)
        = l.flatMap (fun e => if e.key == k then blankOf nl e else fullOf nl e) := by
      intro l
      induction l with
      | nil => intro _; rfl
      | cons e r ih =>
        intro hl
        rw [List.flatMap_cons, List.flatMap_cons, ih (fun x hx => hl x (by simp [hx]))]
        congr 1
        have e1 : (some e.key == some k) = (e.key == k) := rfl
        rw [e1, blank_of_full nl hnl e (hl e (by simp))]
    exact this es hkeys
  unfold unsetKey
  dsimp only
  rw [hany]
  cases hex : es.any (fun e => e.key == k)
  · simp
  simp only [Bool.not_true, Bool.false_eq_true, if_false, if_true]
  have hothers : otherEntries (unsetText k (bom ++ render nl es)) k
      = otherEntries (bom ++ render nl es) k := by
    rw [others_render nl hnl bom hbom es hkeys, htext]
    obtain ⟨es', tail, h1, h2⟩ := unsetEdit_aux nl k es 0
    simp only [List.replicate_zero, List.flatten_nil, List.nil_append] at h1
    rw [h1]
    have hkeys' : ∀ e ∈ es', PlainKey e.key := by
      intro e he
      have : (e.key, e.value) ∈ es'.map (fun e => (e.key, e.value)) := List.mem_map_of_mem he
      rw [h2, List.mem_map] at this
      obtain ⟨x, hx, hxe⟩ := this
      rw [← (Prod.mk.inj hxe).1]
      exact hkeys x (List.mem_filter.mp hx).1
    -- reading in text mode
    have hunl : universalNewlines (bom ++ (render nl es' ++ (List.replicate tail nl).flatten))
        = bom ++ (render [10] es' ++ (List.replicate tail [10]).flatten) := by
      have hb : 13 ∉ bom := by rcases hbom with rfl | rfl <;> decide
      have htail : universalNewlines (List.replicate tail nl).flatten
          = (List.replicate tail [10]).flatten := by
        clear h1
        induction tail with
        | zero => rfl
        | succ m ih =>
          simp only [List.replicate_succ, List.flatten_cons]
          rw [unl_nl nl hnl, ih]
          rfl
      have hr : ∀ (l : List Ent), (∀ e ∈ l, PlainKey e.key) → ∀ t : Str,
          universalNewlines (render nl l ++ t) = render [10] l ++ universalNewlines t := by
        intro l
        induction l with
        | nil => intro _ t; rfl
        | cons e r ih =>
          intro hl t
          have hline : 13 ∉ e.key ++ 61 :: quoteValue e.value := by
            obtain ⟨q, E, hq, hqv, hE, _⟩ := value_parse e.value
            have hk : 13 ∉ e.key := fun hm => by
              have := (isKeyChar_not ((hl e (by simp)).2.1 13 hm)).2.2
              exact absurd this (by decide)
            have hq13 : q ≠ 13 := by rcases hq with rfl | rfl <;> decide
            rw [hqv]
            simp only [List.cons_append, List.mem_append, List.mem_cons, List.not_mem_nil,
              or_false, not_or]
            exact ⟨hk, by decide, Ne.symm hq13, hE, Ne.symm hq13⟩
          have hblank : ∀ (n : Nat) (rest : Str),
              universalNewlines ((List.replicate n nl).flatten ++ rest)
                = (List.replicate n [10]).flatten ++ universalNewlines rest := by
            intro n rest
            induction n with
            | zero => rfl
            | succ m ih =>
              simp only [List.replicate_succ, List.flatten_cons, List.append_assoc]
              rw [unl_nl nl hnl, ih]
              rfl
          have hfull : render nl (e :: r) ++ t = (List.replicate e.blanks nl).flatten ++
              ((e.key ++ 61 :: quoteValue e.value) ++ (nl ++ (render nl r ++ t))) := by
            simp [render, fullOf, blankOf, bodyOf]
          rw [hfull, hblank, unl_append _ _ hline, unl_nl nl hnl,
            ih (fun x hx => hl x (by simp [hx]))]
          simp [render, fullOf, blankOf, bodyOf]
      rw [unl_append _ _ hb, hr es' hkeys', htail]
    unfold otherEntries readBack
    rw [hunl]
    have hrm : removeBom (bom ++ (render [10] es' ++ (List.replicate tail [10]).flatten))
        = render [10] es' ++ (List.replicate tail [10]).flatten := by
      rcases hbom with rfl | rfl
      · rw [List.nil_append]
        unfold removeBom
        split
        · next r heq =>
          exfalso
          cases hes : es' with
          | nil =>
            rw [hes] at heq
            simp only [render, List.flatMap_nil, List.nil_append] at heq
            have : (65279 : Nat) ∈ (List.replicate tail [10]).flatten := by rw [heq]; simp
            rw [List.mem_flatten] at this
            obtain ⟨l, hl, hc⟩ := this
            rw [List.eq_of_mem_replicate hl] at hc
            simp at hc
          | cons x xs =>
            have hx := render_head [10] (Or.inl rfl) (x :: xs) (hes ▸ hkeys')
            apply hx
            rw [hes] at heq
            cases hr : render [10] (x :: xs) with
            | nil =>
              have : render [10] (x :: xs) = fullOf [10] x ++ render [10] xs := by simp [render]
              rw [this, List.append_eq_nil_iff] at hr
              exact absurd hr.1 (full_ne [10] (Or.inl rfl) x)
            | cons c cs =>
              rw [hr] at heq
              simp only [List.cons_append, List.cons.injEq] at heq
              simp [heq.1]
        · rfl
      · rfl
    unfold parseStream
    rw [hrm, others_tail [10] (Or.inl rfl) k tail es' hkeys' _ 1 (by omega)]
    -- the same other entries as before
    have pairs : ∀ l : List Ent, others k l
        = (l.map (fun e => (e.key, e.value))).filterMap
            (fun p => if p.1 == k then none else some (p.1, some p.2)) := by
      intro l; unfold others; rw [List.filterMap_map]; rfl
    have self : ∀ l : List Ent, others k (l.filter (fun e => !(e.key == k))) = others k l := by
      intro l
      unfold others
      induction l with
      | nil => rfl
      | cons e r ih =>
        simp only [List.filter_cons]
        cases h : (e.key == k) <;>
          simp only [Bool.not_false, Bool.not_true, if_true, Bool.false_eq_true, if_false,
            List.filterMap_cons, h, ih]
    rw [pairs es', h2, ← pairs, self]
  rw [hothers, htext]
  simp

end Dotenv.Props
