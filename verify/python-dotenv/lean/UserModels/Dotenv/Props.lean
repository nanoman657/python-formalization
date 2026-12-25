import UserModels.Dotenv.Lossless
import UserModels.Dotenv.Cli

/-! Properties of python-dotenv 1.2.4 that hold. -/

namespace Dotenv.Props

open Dotenv Dotenv.Parser PyLean

/-! ### Parser -/

def ParseLossless : Prop :=
  ∀ text : Str, (parseStream text).flatMap (·.original) = removeBom text

theorem parseLossless : ParseLossless := parseStream_flat

def ParseLines : Prop :=
  ∀ text : Str, 13 ∉ text → ∀ (pre : List Binding) (b : Binding) (post : List Binding),
    parseStream text = pre ++ b :: post →
    b.line = 1 + (pre.flatMap (·.original)).count 10

theorem parseLines : ParseLines := parseStream_lines

theorem parseLoop_ne : ∀ (fuel : Nat) (st : St) (b : Binding),
    b ∈ parseLoop fuel st → b.original ≠ [] := by
  intro fuel
  induction fuel with
  | zero => intro st b h; simp [parseLoop] at h
  | succ n ih =>
    intro st b h
    unfold parseLoop at h
    split at h
    · simp at h
    · next he =>
      simp at he
      simp only [List.mem_cons] at h
      rcases h with rfl | h
      · exact (good_parseBinding st).2.1 he
      · exact ih _ _ h

theorem parseStream_ne (text : Str) : ∀ b ∈ parseStream text, b.original ≠ [] :=
  fun b h => parseLoop_ne _ _ b h

/-! ### `unset_key` and `set_key` leave the rest of the file alone -/

def UnsetAbsent : Prop :=
  ∀ raw key : Str, (∀ b ∈ parseStream (universalNewlines raw), b.key ≠ some key) →
    unsetKey (some raw) key = (some (removeBom (universalNewlines raw)), none)

theorem unset_fold (key : Str) : ∀ (bs : List Binding) (acc : Str),
    (∀ b ∈ bs, b.key ≠ some key) →
    bs.foldl (unsetStep key) (acc, false) = (acc ++ bs.flatMap (·.original), false) := by
  intro bs
  induction bs with
  | nil => intro acc _; simp
  | cons b r ih =>
    intro acc h
    have hb : (b.key == some key) = false := by simpa using h b (by simp)
    have hs : unsetStep key (acc, false) b = (acc ++ b.original, false) := by
      simp [unsetStep, hb]
    rw [List.foldl_cons, hs, ih _ (fun c hc => h c (by simp [hc]))]
    simp

theorem unsetAbsent : UnsetAbsent := by
  intro raw key h
  unfold unsetKey
  dsimp only
  rw [unset_fold key _ [] h, parseStream_flat]
  simp

def SetAbsentAppends : Prop :=
  ∀ (mode : Str) (exportOn : Bool) (raw key value : Str) (m : QuoteMode),
    quoteModeOf mode = .ok m →
    (∀ b ∈ parseStream (universalNewlines raw), b.key ≠ some key) →
    setKey mode exportOn raw key value =
      .ok (removeBom (universalNewlines raw) ++
        (if removeBom (universalNewlines raw) ≠ [] ∧
            endsNl (removeBom (universalNewlines raw)) = false then [10] else []) ++
        lineOut m exportOn key value)

theorem set_fold (key line : Str) : ∀ (bs : List Binding) (s : Scan),
    (∀ b ∈ bs, b.key ≠ some key) → (∀ b ∈ bs, b.original ≠ []) →
    bs.foldl (setStep key line) s =
      ⟨s.out ++ bs.flatMap (·.original), s.replaced,
        if bs = [] then s.missingNewline else !endsNl (bs.flatMap (·.original))⟩ := by
  intro bs
  induction bs with
  | nil => intro s _ _; simp
  | cons b r ih =>
    intro s h hne
    have hb : (b.key == some key) = false := by simpa using h b (by simp)
    have hs : setStep key line s b =
        ⟨s.out ++ b.original, s.replaced, !endsNl b.original⟩ := by
      simp [setStep, hb]
    rw [List.foldl_cons, hs,
      ih _ (fun c hc => h c (by simp [hc])) (fun c hc => hne c (by simp [hc]))]
    by_cases hr : r = []
    · subst hr; simp
    · have hf : r.flatMap (·.original) ≠ [] := by
        cases r with
        | nil => exact absurd rfl hr
        | cons c r' =>
          simp only [List.flatMap_cons, ne_eq, List.append_eq_nil_iff, not_and]
          intro hc
          exact absurd hc (hne c (by simp))
      have : endsNl (b.original ++ r.flatMap (·.original)) =
          endsNl (r.flatMap (·.original)) := by
        unfold endsNl
        rw [List.getLast?_append]
        cases hg : (r.flatMap (·.original)).getLast? with
        | none => exact absurd (List.getLast?_eq_none_iff.mp hg) hf
        | some x => simp
      simp [hr, this]

theorem setAbsentAppends : SetAbsentAppends := by
  intro mode exportOn raw key value m hm h
  have hn := parseStream_ne (universalNewlines raw)
  have hflat := parseStream_flat (universalNewlines raw)
  unfold setKey
  rw [hm]
  show Except.ok _ = _
  congr 1
  unfold setText
  rw [set_fold key _ _ _ h hn]
  dsimp only
  by_cases hb : parseStream (universalNewlines raw) = []
  · rw [hb] at hflat
    simp at hflat
    simp [hb, ← hflat]
  · have hne : removeBom (universalNewlines raw) ≠ [] := by
      intro habs
      rw [habs] at hflat
      cases hp : parseStream (universalNewlines raw) with
      | nil => exact hb hp
      | cons b r =>
        rw [hp] at hflat
        simp only [List.flatMap_cons, List.append_eq_nil_iff] at hflat
        exact hn b (by simp [hp]) hflat.1
    simp [hb, hflat, hne]

/-! ### Interpolation -/

def InterpNoDollar : Prop :=
  ∀ (env : Env) (v : Str), 36 ∉ v → interpolate env v = v

theorem matchVar_noDollar {s : Str} (h : 36 ∉ s) : matchVar s = none := by
  unfold matchVar
  split
  · next r => exact absurd (List.mem_cons_self) h
  · rfl

theorem scanVars_noDollar : ∀ (s : Str) (fuel : Nat) (lit : Str), 36 ∉ s → s.length < fuel →
    scanVars fuel lit s = if (lit.reverse ++ s).isEmpty then [] else [Atom.lit (lit.reverse ++ s)] := by
  intro s
  induction s with
  | nil =>
    intro fuel lit _ hf
    cases fuel with
    | zero => simp at hf
    | succ n =>
      unfold scanVars
      cases lit <;> simp [matchVar]
  | cons c r ih =>
    intro fuel lit h hf
    cases fuel with
    | zero => simp at hf
    | succ n =>
      unfold scanVars
      rw [matchVar_noDollar h]
      dsimp only
      simp only [List.mem_cons, not_or] at h
      rw [ih n (c :: lit) h.2 (by simpa using hf)]
      simp

theorem interpNoDollar : InterpNoDollar := by
  intro env v h
  unfold interpolate parseVariables
  rw [scanVars_noDollar v _ [] h (by omega)]
  cases v <;> simp [Atom.resolve]

def InterpVar : Prop :=
  ∀ (env : Env) (name : Str), (∀ c ∈ name, isNameChar c = true) →
    interpolate env (36 :: 123 :: name ++ [125]) = ((env.find name).getD none).getD []

theorem matchVar_name (name : Str) (h : ∀ c ∈ name, isNameChar c = true) :
    matchVar (36 :: 123 :: name ++ [125]) = some (name, none, []) := by
  have h1 : (name ++ [125]).takeWhile isNameChar = name := by
    rw [List.takeWhile_append_of_pos h]; simp [isNameChar]
  have h2 : (name ++ [125]).dropWhile isNameChar = [125] := by
    rw [List.dropWhile_append_of_pos h]; simp [isNameChar]
  simp only [List.cons_append, matchVar, h1, h2]

theorem interpVar : InterpVar := by
  intro env name h
  unfold interpolate parseVariables
  unfold scanVars
  rw [matchVar_name name h]
  have : scanVars (36 :: 123 :: name ++ [125]).length [] [] = [] := by
    simp [scanVars, matchVar]
  dsimp only
  rw [this]
  simp only [List.isEmpty_nil, if_true, List.flatMap_cons, List.flatMap_nil, List.append_nil]
  simp only [Atom.resolve]
  cases env.find name <;> simp

/-! ### `set_key` then `get_key` -/

/-- A key the unquoted-key pattern reads back whole. -/
def PlainKey (k : Str) : Prop :=
  k ≠ [] ∧ (∀ c ∈ k, isKeyChar c = true) ∧ k.head? ≠ some 39 ∧ k.head? ≠ some 65279

def esc1 (c : Nat) : Str := if c == 92 then [92, 92] else if c == 39 then [92, 39] else [c]

theorem escapeValue_eq (v : Str) : escapeValue v = v.flatMap esc1 := by
  unfold escapeValue
  rw [List.flatMap_assoc]
  congr 1
  funext c
  unfold esc1
  by_cases h : c = 92
  · subst h; simp
  · by_cases h' : c = 39
    · subst h'; simp
    · simp [h, h']

theorem quotedBody_cons (q c d : Nat) (r : Str) (hc : (c == q) = false) (h : (c == 92) = false) :
    quotedBody q (c :: d :: r) = (quotedBody q (d :: r)).map fun (b, t) => (c :: b, t) := by
  simp [quotedBody, hc, h]

theorem quotedBody_bs (d : Nat) (r : Str) :
    quotedBody 39 (92 :: d :: r) = (quotedBody 39 r).map fun (b, t) => (92 :: d :: b, t) := by
  simp [quotedBody]

theorem quotedBody_escape (t : Str) : ∀ v : Str,
    quotedBody 39 (v.flatMap esc1 ++ 39 :: t) = some (v.flatMap esc1, t) := by
  intro v
  induction v with
  | nil => cases t <;> simp [quotedBody]
  | cons c r ih =>
    have hne : ∃ d w, r.flatMap esc1 ++ 39 :: t = d :: w := by
      cases r.flatMap esc1 with
      | nil => exact ⟨_, _, rfl⟩
      | cons d w => exact ⟨_, _, rfl⟩
    obtain ⟨d, w, hw⟩ := hne
    rw [List.flatMap_cons, List.append_assoc]
    by_cases h : c = 92
    · subst h
      simp only [esc1, beq_self_eq_true, if_true, List.cons_append, List.nil_append]
      rw [quotedBody_bs, ih]; rfl
    · by_cases h' : c = 39
      · subst h'
        have : esc1 39 = [92, 39] := rfl
        rw [this]
        simp only [List.cons_append, List.nil_append]
        rw [quotedBody_bs, ih]; rfl
      · have : esc1 c = [c] := by simp [esc1, h, h']
        rw [this]
        simp only [List.cons_append, List.nil_append]
        rw [hw, quotedBody_cons 39 c d w (by simpa using h') (by simpa using h), ← hw, ih]
        rfl

theorem decode_escape : ∀ v : Str, decodeEscapes singleEsc (v.flatMap esc1) = v := by
  intro v
  induction v with
  | nil => rfl
  | cons c r ih =>
    rw [List.flatMap_cons]
    by_cases h : c = 92
    · subst h
      have : esc1 92 = [92, 92] := rfl
      rw [this]
      simp [decodeEscapes, singleEsc, decodeEscape, ih]
    · by_cases h' : c = 39
      · subst h'
        have : esc1 39 = [92, 39] := rfl
        rw [this]
        simp [decodeEscapes, singleEsc, decodeEscape, ih]
      · have : esc1 c = [c] := by simp [esc1, h, h']
        rw [this]
        cases hr : r.flatMap esc1 with
        | nil =>
          rw [hr] at ih
          simp [decodeEscapes] at ih ⊢
          exact ih
        | cons d w =>
          rw [hr] at ih
          simp only [List.cons_append, List.nil_append]
          unfold decodeEscapes
          have hc : (c == 92) = false := by simpa using h
          simp [hc, ih]

theorem isKeyChar_not {c : Nat} (h : isKeyChar c = true) :
    c ≠ 61 ∧ c ≠ 35 ∧ isSpace c = false := by
  simp [isKeyChar] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

theorem parse_quoted (key value : Str) (hk : PlainKey key) :
    parseStream (key ++ 61 :: 39 :: (value.flatMap esc1 ++ [39, 10])) =
      [⟨some key, some value, key ++ 61 :: 39 :: (value.flatMap esc1 ++ [39, 10]), 1, false⟩]
    ∨ 13 ∈ value := by
  by_cases hcr : 13 ∈ value
  · exact Or.inr hcr
  left
  obtain ⟨hne, hall, h39, hbom⟩ := hk
  cases key with
  | nil => exact absurd rfl hne
  | cons k0 ks =>
  have hk0 := isKeyChar_not (hall k0 (by simp))
  have h39' : k0 ≠ 39 := by simpa using h39
  have hbom' : k0 ≠ 65279 := by simpa using hbom
  generalize hbody : value.flatMap esc1 ++ [39, 10] = body
  generalize hinput : k0 :: ks ++ 61 :: 39 :: body = input
  have hhead : input = k0 :: (ks ++ 61 :: 39 :: body) := by simp [← hinput]
  have hbomr : removeBom input = input := by
    rw [hhead]
    unfold removeBom
    split
    · next heq => exact absurd (List.cons.inj heq).1 hbom'
    · rfl
  have hws : reMultilineWs input = ⟨[], input⟩ := by
    rw [hhead]; simp [reMultilineWs, starM, hk0.2.2]
  have hexp : reExport input = ⟨[], input⟩ := by
    unfold reExport
    split
    · next hp =>
      obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.mp hp
      have hd : input.drop 6 = t := by rw [← ht]; exact List.drop_left' rfl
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
        have hdrop : input.drop 6 = (k0 :: ks).drop 6 ++ 61 :: 39 :: body := by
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
  have htake : input.takeWhile isKeyChar = k0 :: ks := by
    rw [← hinput, List.takeWhile_append_of_pos hall]
    have : isKeyChar 61 = false := by decide
    simp [this]
  have hdropk : input.dropWhile isKeyChar = 61 :: 39 :: body := by
    rw [← hinput, List.dropWhile_append_of_pos hall]
    have : isKeyChar 61 = false := by decide
    simp [this]
  have hkey : parseKey input = some (some (k0 :: ks), ⟨k0 :: ks, 61 :: 39 :: body⟩) := by
    unfold parseKey
    have a : (input.head? == some 35) = false := by rw [hhead]; simpa using hk0.2.1
    have b : (input.head? == some 39) = false := by rw [hhead]; simpa using h39'
    simp [a, b, reUnquotedKey, htake, hdropk]
  have hws2 : reWs (61 :: 39 :: body) = ⟨[], 61 :: 39 :: body⟩ := by
    have : isHSpace 61 = false := by decide
    simp [reWs, starM, this]
  have heq : reEqual (61 :: 39 :: body) = some ⟨[61], 39 :: body⟩ := by
    have : isHSpace 39 = false := by decide
    simp [reEqual, this]
  have hval : parseValue (39 :: body) =
      some (value, ⟨39 :: value.flatMap esc1 ++ [39], [10]⟩) := by
    have := quotedBody_escape [10] value
    have e : value.flatMap esc1 ++ 39 :: [10] = body := by rw [← hbody]
    rw [e] at this
    simp [parseValue, reQuotedValue, this, decode_escape]
  have hcom : reComment [10] = ⟨[], [10]⟩ := by decide
  have heol : reEndOfLine [10] = some ⟨[10], []⟩ := by decide
  have hcr' : 13 ∉ input := by
    have hkcr : 13 ∉ k0 :: ks := fun hm => by
      have := (isKeyChar_not (hall 13 hm)).2.2
      exact absurd this (by decide)
    have hbcr : 13 ∉ value.flatMap esc1 := by
      intro hm
      rw [List.mem_flatMap] at hm
      obtain ⟨c, hc, h13⟩ := hm
      unfold esc1 at h13
      split at h13
      · simp at h13
      · split at h13
        · simp at h13
        · simp at h13; exact hcr (h13 ▸ hc)
    rw [← hinput, ← hbody]
    simp only [List.mem_append, List.mem_cons, not_or] at hkcr ⊢
    exact ⟨hkcr, by decide, by decide, hbcr, by decide⟩
  have hpb : (parseBinding ⟨input, 1⟩).1 = ⟨some (k0 :: ks), some value, input, 1, false⟩ ∧
      (parseBinding ⟨input, 1⟩).2.rest = [] := by
    have hne' : input.isEmpty = false := by rw [hhead]; rfl
    have hwsnil : reWs (39 :: body) = ⟨[], 39 :: body⟩ := by
      have : isHSpace 39 = false := by decide
      simp [reWs, starM, this]
    have e : k0 :: ks ++ [61] ++ (39 :: value.flatMap esc1 ++ [39]) ++ [10] = input := by
      rw [← hinput, ← hbody]; simp
    unfold parseBinding
    simp only [adv, hws, hne', Bool.false_eq_true, if_false, hexp, hkey, hws2, heq,
      List.length_cons, List.length_nil, List.head?_cons]
    have : (decide (0 + 1 > 1) && some 39 == some 35) = false := by decide
    simp only [this, Bool.false_eq_true, if_false, hval, finish, adv, hcom, heol,
      List.nil_append, List.append_nil]
    exact ⟨by rw [e], trivial⟩
  unfold parseStream
  simp only [hbomr]
  have hl : 0 < input.length := by rw [hhead]; simp
  obtain ⟨n, hn⟩ : ∃ n, input.length = n + 1 := ⟨input.length - 1, by omega⟩
  rw [hn]
  unfold parseLoop
  have hne' : input.isEmpty = false := by rw [hhead]; rfl
  simp only [hne', Bool.false_eq_true, if_false, hpb.1]
  have : parseLoop (n + 1) (parseBinding ⟨input, 1⟩).2 = [] := by
    unfold parseLoop; simp [hpb.2]
  rw [this]

theorem universalNewlines_noCR : ∀ s : Str, 13 ∉ s → universalNewlines s = s := by
  intro s
  induction s with
  | nil => intro _; rfl
  | cons c r ih =>
    intro h
    simp only [List.mem_cons, not_or] at h
    have hc : c ≠ 13 := fun e => h.1 e.symm
    have : universalNewlines (c :: r) = c :: universalNewlines r := by
      conv => lhs; unfold universalNewlines
      split <;> simp_all
    rw [this, ih h.2]

def SetGetPlain : Prop :=
  ∀ (environ : Env) (key value : Str), PlainKey key → 36 ∉ value → 13 ∉ value →
    ∃ out, setKey (cps "always") false [] key value = .ok out ∧
      getKey environ (universalNewlines out) key = some value

theorem setGetPlain : SetGetPlain := by
  intro environ key value hk h36 h13
  have hline : lineOut .always false key value =
      key ++ 61 :: 39 :: (value.flatMap esc1 ++ [39, 10]) := by
    simp [lineOut, valueOut, escapeValue_eq]
  refine ⟨lineOut .always false key value, ?_, ?_⟩
  · have h := setAbsentAppends (cps "always") false [] key value .always (by decide) (by
      intro b hb
      exact absurd hb (by simp [universalNewlines, parseStream, removeBom, parseLoop]))
    rw [h]
    simp [universalNewlines, removeBom]
  · have hp := (parse_quoted key value hk).resolve_right h13
    have hcr : 13 ∉ lineOut .always false key value := by
      rw [hline]
      have hkcr : 13 ∉ key := fun hm => by
        have := (isKeyChar_not (hk.2.1 13 hm)).2.2
        exact absurd this (by decide)
      have hbcr : 13 ∉ value.flatMap esc1 := by
        intro hm
        rw [List.mem_flatMap] at hm
        obtain ⟨c, hc, hx⟩ := hm
        unfold esc1 at hx
        split at hx
        · simp at hx
        · split at hx
          · simp at hx
          · simp at hx; exact h13 (hx ▸ hc)
      simp only [List.mem_append, List.mem_cons, not_or]
      exact ⟨hkcr, by decide, by decide, hbcr, by decide, by simp⟩
    rw [universalNewlines_noCR _ hcr, hline]
    unfold getKey dotenvDict parsePairs
    rw [hp]
    simp [resolveVariables, resolveStep, interpNoDollar _ value h36, dictSet, dictOf, Env.find]

/-! ### Loading into the environment -/

theorem find_dictSet (d : Env) (name k : Str) (v : Option Str) (h : k ≠ name) :
    (dictSet d name v).find k = d.find k := by
  unfold dictSet Env.find
  split
  · congr 1
    rw [← List.map_reverse]
    generalize d.reverse = l
    induction l with
    | nil => rfl
    | cons p r ih =>
      by_cases hp : p.1 = name
      · have h1 : (name == k) = false := by simpa using fun e => h e.symm
        have h2 : (p.1 == k) = false := by rw [hp]; exact h1
        simp only [List.map_cons, hp, beq_self_eq_true, if_true, List.find?_cons, h1]
        exact ih
      · have h3 : (p.1 == name) = false := by simpa using hp
        simp only [List.map_cons, h3, Bool.false_eq_true, if_false, List.find?_cons]
        split
        · rfl
        · exact ih
  · have h1 : (name == k) = false := by simpa using fun e => h e.symm
    simp [h1]

theorem setLoop_keeps (k : Str) : ∀ (d environ : Env), (environ.find k).isSome →
    (setLoop false environ d).1.find k = environ.find k := by
  intro d
  induction d with
  | nil => intro environ _; rfl
  | cons p r ih =>
    intro environ h
    obtain ⟨n, v⟩ := p
    unfold setLoop
    split
    · exact ih _ h
    · next hn =>
      split
      · exact ih _ h
      · next v' =>
        split
        · rfl
        · have hne : k ≠ n := by
            intro e
            subst e
            exact hn (by simp [h])
          have := find_dictSet environ n k (some v') hne
          rw [ih _ (by rw [this]; exact h), this]

def LoadNoOverride : Prop :=
  ∀ (environ d : Env) (k : Str), (environ.find k).isSome →
    (setAsEnv false environ d).1.find k = environ.find k

theorem loadNoOverride : LoadNoOverride := by
  intro environ d k h
  unfold setAsEnv
  split
  · rfl
  · have := setLoop_keeps k d environ h
    split <;> · next heq => rw [heq] at this; exact this

def truthyWords : List Str := [cps "1", cps "true", cps "t", cps "yes", cps "y"]

def LoadDisabled : Prop :=
  ∀ (override interp : Bool) (environ : Env) (text v f : Str),
    (environ.find (cps "PYTHON_DOTENV_DISABLED")).getD none = some v →
    UnicodeObj.unicodeCasefold v = .ok f →
    (f ∈ truthyWords → loadDotenv override interp environ text = (environ, .ok false)) ∧
    (f ∉ truthyWords → loadDotenv override interp environ text =
      setAsEnv override environ (dotenvDict interp override environ text))

theorem loadDisabledProp : LoadDisabled := by
  intro override interp environ text v f hv hf
  have : loadDisabled (some v) = .ok (truthyWords.contains f) := by
    unfold loadDisabled
    dsimp only
    rw [hf]
    rfl
  unfold loadDotenv
  rw [hv, this]
  constructor
  · intro h
    have : truthyWords.contains f = true := by simpa using h
    rw [this]
  · intro h
    have : truthyWords.contains f = false := by simpa using h
    rw [this]

def RewriteAtomic : Prop :=
  ∀ (r : FsRun) (old new : Str),
    ((rewriteRun r old new).2 ≠ none → (rewriteRun r old new).1 = old) ∧
    ((rewriteRun r old new).2 = none → (rewriteRun r old new).1 = new) ∧
    (r.openSource = none → r.lstat = none → r.mkTemp = none → r.body = none →
      r.chmod = none → r.replace = none → rewriteRun r old new = (new, none))

theorem rewriteAtomic : RewriteAtomic := by
  intro r old new
  refine ⟨?_, ?_, ?_⟩
  · unfold rewriteRun
    dsimp only
    repeat' split
    all_goals simp
  · unfold rewriteRun
    dsimp only
    repeat' split
    all_goals simp
  · intro a b c d e f
    simp [rewriteRun, a, b, c, d, e, f]

/-! ### `find_dotenv` -/

def WalkFramesFirst : Prop :=
  ∀ (self : Str) (stack : List Frame) (f : Str), walkFrames self stack = .ok f →
    ∃ pre post, stack = pre ++ ⟨f, true⟩ :: post ∧ f ≠ self ∧
      ∀ g ∈ pre, g.filename = self ∨ g.onDisk = false

theorem walkFramesFirst : WalkFramesFirst := by
  intro self stack
  induction stack with
  | nil => intro f h; simp [walkFrames] at h
  | cons a r ih =>
    intro f h
    unfold walkFrames at h
    split at h
    · next hc =>
      obtain ⟨pre, post, he, hne, hp⟩ := ih f h
      refine ⟨a :: pre, post, by simp [he], hne, ?_⟩
      intro g hg
      simp only [List.mem_cons] at hg
      rcases hg with rfl | hg
      · simpa using hc
      · exact hp g hg
    · next hc =>
      cases h
      simp at hc
      obtain ⟨h1, h2⟩ := hc
      refine ⟨[], r, ?_, h1, by simp⟩
      cases a
      simp_all

def FindUpNearest : Prop :=
  ∀ (isFile : Str → Bool) (join : Str → Str) (raiseMissing : Bool) (dirs : List Str) (p : Str),
    findUp isFile join raiseMissing dirs = .ok p →
    (p = [] ∧ raiseMissing = false ∧ ∀ d ∈ dirs, isFile (join d) = false) ∨
    ∃ pre d post, dirs = pre ++ d :: post ∧ p = join d ∧ isFile p = true ∧
      ∀ e ∈ pre, isFile (join e) = false

theorem findUpNearest : FindUpNearest := by
  intro isFile join raiseMissing dirs
  induction dirs with
  | nil =>
    intro p h
    unfold findUp at h
    split at h
    · exact absurd h (by simp)
    · next hr => cases h; exact Or.inl ⟨rfl, by simpa using hr, by simp⟩
  | cons a r ih =>
    intro p h
    unfold findUp at h
    split at h
    · next hc => cases h; exact Or.inr ⟨[], a, r, rfl, rfl, hc, by simp⟩
    · next hc =>
      simp only [Bool.not_eq_true] at hc
      rcases ih p h with ⟨h1, h2, h3⟩ | ⟨pre, d, post, he, hp, hf, hall⟩
      · refine Or.inl ⟨h1, h2, ?_⟩
        intro d hd
        simp only [List.mem_cons] at hd
        rcases hd with rfl | hd
        · exact hc
        · exact h3 d hd
      · refine Or.inr ⟨a :: pre, d, post, by simp [he], hp, hf, ?_⟩
        intro e he'
        simp only [List.mem_cons] at he'
        rcases he' with rfl | he'
        · exact hc
        · exact hall e he'

/-! ### CLI -/

def CliGetFails : Prop :=
  ∀ (values : Env) (key : Str),
    (cliGet values key = none ↔ values.find key = none ∨ values.find key = some none) ∧
    (∀ v, cliGet values key = some v ↔ values.find key = some (some v))

theorem cliGetFails : CliGetFails := by
  intro values key
  unfold cliGet
  cases h : values.find key with
  | none => simp
  | some v => cases v <;> simp

theorem runFold_keeps (k : Str) : ∀ (d environ : Env), (∀ p ∈ d, k ≠ p.1) →
    (d.foldl (fun e p => dictSet e p.1 p.2) environ).find k = environ.find k := by
  intro d
  induction d with
  | nil => intro _ _; rfl
  | cons a r ih =>
    intro environ h
    rw [List.foldl_cons, ih _ (fun p hp => h p (by simp [hp])), find_dictSet _ _ _ _ (h a (by simp))]

def RunNoOverride : Prop :=
  ∀ (environ d : Env) (k : Str), (environ.find k).isSome →
    (runEnv false environ d).find k = environ.find k

theorem runNoOverride : RunNoOverride := by
  intro environ d k h
  unfold runEnv
  dsimp only
  apply runFold_keeps
  intro p hp e
  rw [List.mem_filter] at hp
  obtain ⟨_, hp⟩ := hp
  simp at hp
  rw [← e] at hp
  rw [hp.2] at h
  simp at h

end Dotenv.Props
