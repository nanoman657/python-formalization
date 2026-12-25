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
  ∀ text : Str, (parseStream text).flatMap (·.original) = removeBom text ∧
    ∀ (pre : List Binding) (b : Binding) (post : List Binding),
      parseStream text = pre ++ b :: post →
      b.line = 1 + countNewlines (pre.flatMap (·.original))

theorem parseLines : ParseLines :=
  fun text => ⟨parseStream_flat text, parseStream_lines text⟩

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

def UnsetExact : Prop :=
  ∀ raw key : Str,
    unsetKey (some raw) key =
      (some (((parseStream (universalNewlines raw)).filter (fun b => !(b.key == some key))).flatMap
          (·.original)),
        if (parseStream (universalNewlines raw)).any (fun b => b.key == some key)
        then some true else none)

theorem unset_fold (key : Str) : ∀ (bs : List Binding) (acc : Str) (r : Bool),
    bs.foldl (unsetStep key) (acc, r) =
      (acc ++ (bs.filter (fun b => !(b.key == some key))).flatMap (·.original),
        r || bs.any (fun b => b.key == some key)) := by
  intro bs
  induction bs with
  | nil => intro acc r; simp
  | cons b t ih =>
    intro acc r
    rw [List.foldl_cons]
    cases hb : (b.key == some key)
    · have : unsetStep key (acc, r) b = (acc ++ b.original, r) := by simp [unsetStep, hb]
      rw [this, ih]
      simp [List.filter_cons, List.any_cons, hb]
    · have : unsetStep key (acc, r) b = (acc, true) := by simp [unsetStep, hb]
      rw [this, ih]
      simp [List.filter_cons, List.any_cons, hb]

theorem unsetExact : UnsetExact := by
  intro raw key
  unfold unsetKey
  dsimp only
  rw [unset_fold]
  simp

/-- What `set_key` writes: in place of every binding of the key, or appended. -/
def setSpec (key line old : Str) (bs : List Binding) : Str :=
  if bs.any (fun b => b.key == some key) then
    bs.flatMap (fun b => if b.key == some key then line else b.original)
  else old ++ (if old ≠ [] ∧ endsNl old = false then [10] else []) ++ line

def SetExact : Prop :=
  ∀ (mode : Str) (exportOn : Bool) (raw key value : Str) (m : QuoteMode),
    quoteModeOf mode = .ok m →
    (lineOut m exportOn key value).any isSurrogate = false →
    setKey mode exportOn raw key value =
      .ok (setSpec key (lineOut m exportOn key value) (removeBom (universalNewlines raw))
        (parseStream (universalNewlines raw)))

theorem set_fold_out (key line : Str) : ∀ (bs : List Binding) (s : Scan),
    (bs.foldl (setStep key line) s).out =
        s.out ++ bs.flatMap (fun b => if b.key == some key then line else b.original) ∧
    (bs.foldl (setStep key line) s).replaced =
        (s.replaced || bs.any (fun b => b.key == some key)) := by
  intro bs
  induction bs with
  | nil => intro s; simp
  | cons b t ih =>
    intro s
    rw [List.foldl_cons]
    obtain ⟨h1, h2⟩ := ih (setStep key line s b)
    rw [h1, h2]
    cases hb : (b.key == some key) <;>
      simp [setStep, List.flatMap_cons, List.any_cons, List.append_assoc, hb]
    all_goals
      intro h
      simp [h] at hb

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

theorem setText_absent (key line source : Str)
    (h : ∀ b ∈ parseStream source, b.key ≠ some key) :
    setText key line source = removeBom source ++
      (if removeBom source ≠ [] ∧ endsNl (removeBom source) = false then [10] else []) ++ line := by
  have hn := parseStream_ne source
  have hflat := parseStream_flat source
  unfold setText
  rw [set_fold key _ _ _ h hn]
  dsimp only
  by_cases hb : parseStream source = []
  · rw [hb] at hflat
    simp at hflat
    simp [hb, ← hflat]
  · have hne : removeBom source ≠ [] := by
      intro habs
      rw [habs] at hflat
      cases hp : parseStream source with
      | nil => exact hb hp
      | cons b r =>
        rw [hp] at hflat
        simp only [List.flatMap_cons, List.append_eq_nil_iff] at hflat
        exact hn b (by simp [hp]) hflat.1
    simp [hb, hflat, hne]

theorem setExact : SetExact := by
  intro mode exportOn raw key value m hm hs
  unfold setKey
  rw [hm]
  show (if _ then _ else _) = _
  rw [hs]
  simp only [Bool.false_eq_true, if_false]
  congr 1
  unfold setSpec
  split
  · next hany =>
    unfold setText
    obtain ⟨h1, h2⟩ := set_fold_out key (lineOut m exportOn key value)
      (parseStream (universalNewlines raw)) ⟨[], false, false⟩
    dsimp only
    rw [h2, h1]
    simp [hany]
  · next hany =>
    refine setText_absent key _ _ (fun b hb e => hany ?_)
    rw [List.any_eq_true]
    exact ⟨b, hb, by simp [e]⟩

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

def InterpDefault : Prop :=
  ∀ (env : Env) (name d : Str), (∀ c ∈ name, isNameChar c = true) → 125 ∉ d →
    interpolate env (36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]) =
      match env.find name with
      | some result => result.getD []
      | none => d

theorem interpDefault : InterpDefault := by
  intro env name d h hd
  have hd' : ∀ c ∈ d, (c != 125) = true := fun c hc => by
    have : c ≠ 125 := fun e => hd (e ▸ hc)
    simpa using this
  have h1 : (name ++ 58 :: 45 :: d ++ [125]).takeWhile isNameChar = name := by
    rw [List.append_assoc, List.takeWhile_append_of_pos h]; simp [isNameChar]
  have h2 : (name ++ 58 :: 45 :: d ++ [125]).dropWhile isNameChar = 58 :: 45 :: d ++ [125] := by
    rw [List.append_assoc, List.dropWhile_append_of_pos h]; simp [isNameChar]
  have h3 : (d ++ [125]).takeWhile (· != 125) = d := by
    rw [List.takeWhile_append_of_pos hd']; simp
  have h4 : (d ++ [125]).dropWhile (· != 125) = [125] := by
    rw [List.dropWhile_append_of_pos hd']; simp
  have hm : matchVar (36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]) = some (name, some d, []) := by
    have e : 36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]
        = 36 :: 123 :: (name ++ 58 :: 45 :: d ++ [125]) := by simp
    rw [e]
    simp only [matchVar, h1, h2, List.cons_append, h3, h4]
  unfold interpolate parseVariables
  unfold scanVars
  rw [hm]
  have : scanVars (36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]).length [] [] = [] := by
    simp [scanVars, matchVar]
  dsimp only
  rw [this]
  simp only [List.isEmpty_nil, if_true, List.flatMap_cons, List.flatMap_nil, List.append_nil,
    Atom.resolve, Option.getD_some]
  cases env.find name <;> rfl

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

/-! ### Double-quoted values -/

/-- Writing `\\`, `\"` and `\n` for backslash, quote and newline. -/
def escD (c : Nat) : Str :=
  if c == 92 then [92, 92] else if c == 34 then [92, 34] else if c == 10 then [92, 110] else [c]

def DoubleQuoted : Prop :=
  ∀ (v t : Str), parseValue (34 :: (v.flatMap escD ++ 34 :: t)) =
    some (v, ⟨34 :: v.flatMap escD ++ [34], t⟩)

theorem quotedBody_bsq (q d : Nat) (r : Str) (h : (92 == q) = false) :
    quotedBody q (92 :: d :: r) = (quotedBody q r).map fun (b, t) => (92 :: d :: b, t) := by
  simp [quotedBody, h]

theorem quotedBody_escD (t : Str) : ∀ v : Str,
    quotedBody 34 (v.flatMap escD ++ 34 :: t) = some (v.flatMap escD, t) := by
  intro v
  induction v with
  | nil => cases t <;> simp [quotedBody]
  | cons c r ih =>
    obtain ⟨d, w, hw⟩ : ∃ d w, r.flatMap escD ++ 34 :: t = d :: w := by
      cases r.flatMap escD with
      | nil => exact ⟨_, _, rfl⟩
      | cons d w => exact ⟨_, _, rfl⟩
    rw [List.flatMap_cons, List.append_assoc]
    have pair : ∀ x, escD c = [92, x] →
        quotedBody 34 (escD c ++ (r.flatMap escD ++ 34 :: t))
          = some (escD c ++ r.flatMap escD, t) := by
      intro x hx
      rw [hx]
      simp only [List.cons_append, List.nil_append]
      rw [quotedBody_bsq 34 x _ (by decide), ih]; rfl
    by_cases h92 : c = 92
    · exact pair 92 (by simp [escD, h92])
    by_cases h34 : c = 34
    · exact pair 34 (by simp [escD, h34])
    by_cases h10 : c = 10
    · exact pair 110 (by simp [escD, h10])
    have : escD c = [c] := by simp [escD, h92, h34, h10]
    rw [this]
    simp only [List.cons_append, List.nil_append]
    rw [hw, quotedBody_cons 34 c d w (by simpa using h34) (by simpa using h92), ← hw, ih]
    rfl

theorem decode_escD : ∀ v : Str, decodeEscapes doubleEsc (v.flatMap escD) = v := by
  intro v
  induction v with
  | nil => rfl
  | cons c r ih =>
    rw [List.flatMap_cons]
    by_cases h92 : c = 92
    · have : escD c = [92, 92] := by simp [escD, h92]
      rw [this]
      simp [decodeEscapes, doubleEsc, decodeEscape, ih, h92]
    by_cases h34 : c = 34
    · have : escD c = [92, 34] := by simp [escD, h34]
      rw [this]
      simp [decodeEscapes, doubleEsc, decodeEscape, ih, h34]
    by_cases h10 : c = 10
    · have : escD c = [92, 110] := by simp [escD, h10]
      rw [this]
      simp [decodeEscapes, doubleEsc, decodeEscape, ih, h10]
    have : escD c = [c] := by simp [escD, h92, h34, h10]
    rw [this]
    cases hr : r.flatMap escD with
    | nil =>
      rw [hr] at ih
      simp [decodeEscapes] at ih ⊢
      exact ih
    | cons d w =>
      rw [hr] at ih
      simp only [List.cons_append, List.nil_append]
      unfold decodeEscapes
      have hc : (c == 92) = false := by simpa using h92
      simp [hc, ih]

theorem doubleQuoted : DoubleQuoted := by
  intro v t
  have := quotedBody_escD t v
  simp [parseValue, reQuotedValue, this, decode_escD]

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
    (lineOut .always false key value).any isSurrogate = false →
    ∃ out, setKey (cps "always") false [] key value = .ok out ∧
      getKey environ (universalNewlines out) key = some value

theorem setGetPlain : SetGetPlain := by
  intro environ key value hk h36 h13 hs
  have hline : lineOut .always false key value =
      key ++ 61 :: 39 :: (value.flatMap esc1 ++ [39, 10]) := by
    simp [lineOut, valueOut, escapeValue_eq]
  refine ⟨lineOut .always false key value, ?_, ?_⟩
  · rw [setExact (cps "always") false [] key value .always (by decide) hs]
    simp [setSpec, universalNewlines, parseStream, removeBom, parseLoop]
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
    · rfl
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

theorem find_dictSet_self (d : Env) (name : Str) (v : Option Str) :
    (dictSet d name v).find name = some v := by
  unfold dictSet Env.find
  split
  · next h =>
    rw [← List.map_reverse]
    rw [← List.any_reverse] at h
    generalize d.reverse = l at h
    induction l with
    | nil => simp at h
    | cons p r ih =>
      cases hp : (p.1 == name)
      · simp only [List.any_cons, hp, Bool.false_or] at h
        simp only [List.map_cons, hp, Bool.false_eq_true, if_false, List.find?_cons]
        exact ih h
      · simp only [List.map_cons, hp, if_true, List.find?_cons, beq_self_eq_true]
        rfl
  · simp

theorem setLoop_other (override : Bool) (k : Str) : ∀ (d environ : Env), (∀ p ∈ d, k ≠ p.1) →
    (setLoop override environ d).1.find k = environ.find k := by
  intro d
  induction d with
  | nil => intro _ _; rfl
  | cons p r ih =>
    intro environ h
    obtain ⟨n, v⟩ := p
    have hr : ∀ p ∈ r, k ≠ p.1 := fun p hp => h p (by simp [hp])
    have hne : k ≠ n := h (n, v) (by simp)
    unfold setLoop
    split
    · rfl
    split
    · exact ih _ hr
    · split
      · exact ih _ hr
      · split
        · rfl
        · rw [ih _ hr, find_dictSet _ _ _ _ hne]

theorem setLoop_sets (k v : Str) : ∀ (d environ : Env), (d.map (·.1)).Nodup →
    (k, some v) ∈ d → environ.find k = none → (setLoop false environ d).2 = none →
    (setLoop false environ d).1.find k = some (some v) := by
  intro d
  induction d with
  | nil => intro _ _ h; simp at h
  | cons p r ih =>
    intro environ hnd hm hk hok
    obtain ⟨n, w⟩ := p
    simp only [List.map_cons, List.nodup_cons] at hnd
    simp only [List.mem_cons] at hm
    rcases hm with hm | hm
    · cases hm
      have hskip : ((environ.find k).isSome && !false) = false := by simp [hk]
      unfold setLoop at hok ⊢
      cases hu : k.any unencodable
      case true => simp [hu] at hok
      rw [hu] at hok
      simp only [Bool.false_eq_true, if_false] at hok ⊢
      rw [hskip] at hok ⊢
      simp only [Bool.false_eq_true, if_false] at hok ⊢
      split at hok
      · simp at hok
      · next he =>
        rw [setLoop_other false k r _ (fun p hp e => hnd.1 (e ▸ List.mem_map_of_mem hp)),
          find_dictSet_self]
    · have hne : k ≠ n := fun e => hnd.1 (e ▸ List.mem_map_of_mem (f := (·.1)) hm)
      unfold setLoop at hok ⊢
      cases hu : n.any unencodable
      case true => simp [hu] at hok
      rw [hu] at hok
      simp only [Bool.false_eq_true, if_false] at hok ⊢
      split
      · next h => rw [if_pos h] at hok; exact ih _ hnd.2 hm hk hok
      · next h =>
        rw [if_neg h] at hok
        split
        · exact ih _ hnd.2 hm hk hok
        · next w' =>
          dsimp only at hok
          split
          · next he => rw [he] at hok; simp at hok
          · next he =>
            rw [he] at hok
            exact ih _ hnd.2 hm (by rw [find_dictSet _ _ _ _ hne]; exact hk) hok

/-- Every valued entry can be put into the environment. -/
def Acceptable (d : Env) : Prop :=
  ∀ k v, (k, v) ∈ d → k.any unencodable = false ∧ ∀ w, v = some w → putenvError k w = none

theorem setLoop_ok (override : Bool) : ∀ (d environ : Env), Acceptable d →
    (setLoop override environ d).2 = none := by
  intro d
  induction d with
  | nil => intro _ _; rfl
  | cons p r ih =>
    intro environ h
    obtain ⟨n, v⟩ := p
    have hr : Acceptable r := fun k w hm => h k w (by simp [hm])
    have hn := h n v (by simp)
    unfold setLoop
    rw [hn.1]
    simp only [Bool.false_eq_true, if_false]
    split
    · exact ih _ hr
    · split
      · exact ih _ hr
      · next w =>
        rw [hn.2 w rfl]
        exact ih _ hr

def LoadNoOverride : Prop :=
  ∀ (environ d : Env),
    (∀ k, (environ.find k).isSome → (setAsEnv false environ d).1.find k = environ.find k) ∧
    (Acceptable d → (setAsEnv false environ d).2 = .ok (!d.isEmpty)) ∧
    ((d.map (·.1)).Nodup → Acceptable d →
      -- without surrogates, different names are different environment variables
      (∀ p ∈ d, p.1.any isSurrogate = false) →
      ∀ k v, (k, some v) ∈ d → environ.find k = none →
        (setAsEnv false environ d).1.find k = some (some v))

theorem loadKeeps (environ d : Env) (k : Str) (h : (environ.find k).isSome) :
    (setAsEnv false environ d).1.find k = environ.find k := by
  unfold setAsEnv
  split
  · rfl
  · have := setLoop_keeps k d environ h
    split <;> · next heq => rw [heq] at this; exact this

theorem setAsEnv_ok (override : Bool) (environ d : Env) (h : Acceptable d) :
    (setAsEnv override environ d).2 = .ok (!d.isEmpty) := by
  unfold setAsEnv
  split
  · next he => simp [he]
  · next he =>
    have := setLoop_ok override d environ h
    split
    · simp [Bool.not_eq_true] at he; simp [he]
    · next heq => rw [heq] at this; simp at this

theorem loadNoOverride : LoadNoOverride := by
  intro environ d
  refine ⟨fun k h => loadKeeps environ d k h, setAsEnv_ok false environ d,
    fun hnd ha _ k v hm hk => ?_⟩
  unfold setAsEnv
  split
  · next he => simp at he; rw [he] at hm; simp at hm
  · have := setLoop_sets k v d environ hnd hm hk (setLoop_ok false d environ ha)
    split
    · next heq => rw [heq] at this; exact this
    · next heq => rw [heq] at this; exact this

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
    ((rewriteRun r old new).exc ≠ none → (rewriteRun r old new).content = old) ∧
    ((rewriteRun r old new).exc = none → (rewriteRun r old new).content = new) ∧
    (r.close = none → (rewriteRun r old new).tempLeft = false) ∧
    (r.openSource = none → r.lstat = none → r.mkTemp = none → r.body = none →
      r.close = none → r.chmod = none → r.replace = none →
      rewriteRun r old new = ⟨new, none, false⟩)

theorem rewriteAtomic : RewriteAtomic := by
  intro r old new
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold rewriteRun
    dsimp only
    repeat' split
    all_goals simp
  · unfold rewriteRun
    dsimp only
    repeat' split
    all_goals simp
  · intro hc
    unfold rewriteRun
    dsimp only
    repeat' split
    all_goals simp_all
  · intro a b c d e f g
    simp [rewriteRun, a, b, c, d, e, f, g]

/-! ### `find_dotenv` -/

def usable (self : Str) (g : Frame) : Bool := !(g.filename == self || !g.onDisk)

def WalkFramesFirst : Prop :=
  ∀ (self : Str) (stack : List Frame),
    walkFrames self stack =
      match stack.find? (usable self) with
      | some f => .ok f.filename
      | none => .error (.assertionError "")

theorem walkFramesFirst : WalkFramesFirst := by
  intro self stack
  induction stack with
  | nil => rfl
  | cons a r ih =>
    unfold walkFrames
    cases h : (a.filename == self || !a.onDisk)
    · have : usable self a = true := by simp [usable, h]
      simp [List.find?_cons, this]
    · have : usable self a = false := by simp [usable, h]
      simp only [if_true, List.find?_cons, this]
      exact ih

def FindUpNearest : Prop :=
  ∀ (isFile : Str → Bool) (join : Str → Str) (raiseMissing : Bool) (dirs : List Str),
    findUp isFile join raiseMissing dirs =
      match dirs.find? (fun d => isFile (join d)) with
      | some d => .ok (join d)
      | none => if raiseMissing then .error (.named "OSError" "File not found") else .ok []

theorem findUpNearest : FindUpNearest := by
  intro isFile join raiseMissing dirs
  induction dirs with
  | nil => rfl
  | cons a r ih =>
    unfold findUp
    cases h : isFile (join a)
    · simp only [Bool.false_eq_true, if_false, List.find?_cons, h]
      exact ih
    · simp [h]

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

theorem runFold_sets (k v : Str) : ∀ (d environ : Env), (d.map (·.1)).Nodup → (k, some v) ∈ d →
    (d.foldl (fun e p => dictSet e p.1 p.2) environ).find k = some (some v) := by
  intro d
  induction d with
  | nil => intro _ _ h; simp at h
  | cons a r ih =>
    intro environ hnd hm
    simp only [List.map_cons, List.nodup_cons] at hnd
    simp only [List.mem_cons] at hm
    rw [List.foldl_cons]
    rcases hm with hm | hm
    · subst hm
      rw [runFold_keeps k r _ (fun p hp e => hnd.1 (by rw [e]; exact List.mem_map_of_mem (f := (·.1)) hp))]
      exact find_dictSet_self _ _ _
    · exact ih _ hnd.2 hm

def RunNoOverride : Prop :=
  ∀ (override : Bool) (environ d : Env),
    (execError (childEnv override environ d) = none →
      runEnv override environ d = .ok (childEnv override environ d)) ∧
    (∀ e, execError (childEnv override environ d) = some e → runEnv override environ d = .error e) ∧
    (∀ k, (environ.find k).isSome → (childEnv false environ d).find k = environ.find k) ∧
    ((d.map (·.1)).Nodup → ∀ (k v : Str), (k, some v) ∈ d →
      (override = true ∨ environ.find k = none) →
      (childEnv override environ d).find k = some (some v))

theorem runKeeps (environ d : Env) (k : Str) (h : (environ.find k).isSome) :
    (childEnv false environ d).find k = environ.find k := by
  unfold childEnv
  dsimp only
  apply runFold_keeps
  intro p hp e
  rw [List.mem_filter] at hp
  obtain ⟨_, hp⟩ := hp
  simp at hp
  rw [← e] at hp
  rw [hp.2] at h
  simp at h

theorem runNoOverride : RunNoOverride := by
  intro override environ d
  refine ⟨fun h => by simp [runEnv, h], fun e h => by simp [runEnv, h],
    fun k h => runKeeps environ d k h, fun hnd k v hm ho => ?_⟩
  unfold childEnv
  dsimp only
  apply runFold_sets
  · exact (List.filter_sublist.map _).nodup hnd
  · rw [List.mem_filter]
    refine ⟨hm, ?_⟩
    rcases ho with ho | ho <;> simp [ho]

end Dotenv.Props
