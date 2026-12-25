import UserModels.Dotenv.Lossless
import UserModels.Dotenv.Cli

/-! Properties of python-dotenv 1.2.4 with `python-dotenv.patch` applied. -/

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

/-- Whatever the file, a successful `unset_key` keeps every other entry; it reports `True`
exactly when the key was there, and otherwise leaves the file byte for byte. -/
def UnsetKeepsOthers : Prop :=
  ∀ (raw key out : Str) (r : Option Bool), unsetKey (some raw) key = .ok (some out, r) →
    otherEntries out key = otherEntries raw key ∧
    (r = some true ↔ (parseStream raw).any (fun b => b.key == some key) = true) ∧
    (r = none → out = raw)

theorem unsetKeepsOthers : UnsetKeepsOthers := by
  intro raw key out r h
  unfold unsetKey at h
  dsimp only at h
  split at h
  · next hn =>
    cases h
    refine ⟨rfl, ⟨fun e => (by cases e), fun e => ?_⟩, fun _ => rfl⟩
    rw [e] at hn
    cases hn
  · next hn =>
    split at h
    · cases h
    · next ho =>
      cases h
      refine ⟨by simpa using ho, ⟨fun _ => by simpa using hn, fun _ => rfl⟩, fun e => (by cases e)⟩

theorem bom_removeBom (s : Str) : bomOf s ++ removeBom s = s := by
  cases s with
  | nil => rfl
  | cons c r =>
    by_cases h : c = 65279
    · subst h; rfl
    · have h1 : bomOf (c :: r) = [] := by simp [bomOf, h]
      have h2 : removeBom (c :: r) = c :: r := by
        unfold removeBom
        split
        · next heq => exact absurd (List.cons.inj heq).1 h
        · rfl
      simp [h1, h2]

/-- What `set_key` writes: the new entry in place of every binding of the key, after that
binding's blank lines, or appended to the unchanged file. The line ending is the file's. -/
def setSpec (key line raw : Str) : Str :=
  let bs := parseStream raw
  let nl := newlineOf bs
  if bs.any (fun b => b.key == some key) then
    bomOf raw ++ bs.flatMap (fun b =>
      if b.key == some key then leadingBlank b.original ++ line ++ nl else b.original)
  else raw ++ (if removeBom raw ≠ [] ∧ endsEol (removeBom raw) = false then nl else []) ++
    (line ++ nl)

theorem set_fold_out (key line nl : Str) : ∀ (bs : List Binding) (s : Scan),
    (bs.foldl (setStep key line nl) s).out = s.out ++ bs.flatMap (fun b =>
      if b.key == some key then leadingBlank b.original ++ line ++ nl else b.original) ∧
    (bs.foldl (setStep key line nl) s).replaced =
      (s.replaced || bs.any (fun b => b.key == some key)) := by
  intro bs
  induction bs with
  | nil => intro s; simp
  | cons b t ih =>
    intro s
    rw [List.foldl_cons]
    obtain ⟨h1, h2⟩ := ih (setStep key line nl s b)
    rw [h1, h2]
    cases hb : (b.key == some key)
    · have e : setStep key line nl s b =
          ⟨s.out ++ b.original, s.replaced, !endsEol b.original⟩ := by
        unfold setStep; rw [hb]; rfl
      rw [e]
      refine ⟨?_, ?_⟩
      · rw [List.flatMap_cons, hb]; simp
      · rw [List.any_cons, hb]; simp
    · have e : setStep key line nl s b =
          ⟨s.out ++ (leadingBlank b.original ++ line ++ nl), true, false⟩ := by
        unfold setStep; rw [hb]; rfl
      rw [e]
      refine ⟨?_, ?_⟩
      · rw [List.flatMap_cons, hb]; simp
      · rw [List.any_cons, hb]; simp

theorem set_fold (key line nl : Str) : ∀ (bs : List Binding) (s : Scan),
    (∀ b ∈ bs, b.key ≠ some key) → (∀ b ∈ bs, b.original ≠ []) →
    bs.foldl (setStep key line nl) s =
      ⟨s.out ++ bs.flatMap (·.original), s.replaced,
        if bs = [] then s.missingNewline else !endsEol (bs.flatMap (·.original))⟩ := by
  intro bs
  induction bs with
  | nil => intro s _ _; simp
  | cons b r ih =>
    intro s h hne
    have hb : (b.key == some key) = false := by simpa using h b (by simp)
    have hs : setStep key line nl s b =
        ⟨s.out ++ b.original, s.replaced, !endsEol b.original⟩ := by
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
      have : endsEol (b.original ++ r.flatMap (·.original)) =
          endsEol (r.flatMap (·.original)) := by
        unfold endsEol endsNl
        rw [List.getLast?_append]
        cases hg : (r.flatMap (·.original)).getLast? with
        | none => exact absurd (List.getLast?_eq_none_iff.mp hg) hf
        | some x => simp
      simp [hr, this]

theorem setText_spec (key line raw : Str) : setText key line raw = setSpec key line raw := by
  unfold setText setSpec
  dsimp only
  cases hany : (parseStream raw).any (fun b => b.key == some key)
  · have h : ∀ b ∈ parseStream raw, b.key ≠ some key := by
      intro b hb e
      rw [List.any_eq_false] at hany
      exact hany b hb (by simp [e])
    have hn := parseStream_ne raw
    have hflat := parseStream_flat raw
    rw [set_fold key _ _ _ _ h hn]
    dsimp only
    rw [hflat, bom_removeBom]
    by_cases hb : parseStream raw = []
    · rw [hb] at hflat
      simp at hflat
      simp [hb, ← hflat]
    · have hne : removeBom raw ≠ [] := by
        intro habs
        rw [habs] at hflat
        cases hp : parseStream raw with
        | nil => exact hb hp
        | cons b r =>
          rw [hp] at hflat
          simp only [List.flatMap_cons, List.append_eq_nil_iff] at hflat
          exact hn b (by simp [hp]) hflat.1
      simp [hb, hne]
  · obtain ⟨h1, h2⟩ := set_fold_out key line (newlineOf (parseStream raw)) (parseStream raw)
      ⟨bomOf raw, false, false⟩
    rw [h2, h1]
    simp [hany]

/-- The `want` that `checkLine` passes on, for a quoted value. -/
theorem checkLine_ok {quote : Bool} {key value line : Str} {want : Option Str}
    (h : checkLine quote key value line = .ok want) (hq : quote = true) :
    want = some value ∧ (parseVariables value).any
      (fun a => match a with | .var .. => true | _ => false) = false := by
  subst hq
  unfold checkLine at h
  split at h
  · split at h
    · cases h
    · split at h
      · cases h
      · next hv =>
        split at h
        · cases h
        · next hvar =>
          cases h
          exact ⟨by simpa using hv, Bool.eq_false_iff.mpr hvar⟩
  · cases h

theorem setKey_ok {mode : Str} {exportOn : Bool} {raw key value out : Str} {m : QuoteMode}
    (hm : quoteModeOf mode = .ok m) (h : setKey mode exportOn raw key value = .ok out) :
    ∃ want, checkLine (quoted m value) key value (lineOut m exportOn key value) = .ok want ∧
      out = setText key (lineOut m exportOn key value) raw ∧ readsAs key want out = true ∧
      otherEntries out key = otherEntries raw key := by
  unfold setKey at h
  rw [hm] at h
  cases hc : checkLine (quoted m value) key value (lineOut m exportOn key value) with
  | error e => simp [hc, bind, Except.bind] at h
  | ok want =>
    simp only [hc, bind, Except.bind] at h
    split at h
    · cases h
    · next hr =>
      split at h
      · cases h
      · cases h
        rw [Bool.not_eq_true, Bool.or_eq_false_iff] at hr
        exact ⟨want, rfl, rfl, by simpa using hr.1, by simpa using hr.2⟩

/-- A successful `set_key` wrote exactly `setSpec`. -/
def SetExact : Prop :=
  ∀ (mode : Str) (exportOn : Bool) (raw key value out : Str) (m : QuoteMode),
    quoteModeOf mode = .ok m → setKey mode exportOn raw key value = .ok out →
    out = setSpec key (lineOut m exportOn key value) raw

theorem setExact : SetExact := by
  intro mode exportOn raw key value out m hm h
  obtain ⟨_, _, ho, _, _⟩ := setKey_ok hm h
  rw [ho, setText_spec]

/-- Adding a new key keeps the existing file, BOM and line endings included, byte for byte. -/
def SetKeepsPrefix : Prop :=
  ∀ (raw key value out : Str), (∀ b ∈ parseStream raw, b.key ≠ some key) →
    setKey (cps "always") false raw key value = .ok out → raw <+: out

theorem setKeepsPrefix : SetKeepsPrefix := by
  intro raw key value out h ho
  rw [setExact _ _ _ _ _ _ .always (by decide) ho]
  have : (parseStream raw).any (fun b => b.key == some key) = false := by
    rw [List.any_eq_false]
    intro b hb e
    exact h b hb (by simpa using e)
  unfold setSpec
  dsimp only
  rw [this]
  simp [List.append_assoc]

theorem leadingBlank_split (s : Str) : ∃ tail, s = leadingBlank s ++ (tail ++ s.dropWhile isSpace) ∧
    s.takeWhile isSpace = leadingBlank s ++ tail ∧ ∀ c ∈ tail, isNl c = false := by
  refine ⟨((s.takeWhile isSpace).reverse.takeWhile (fun c => !isNl c)).reverse, ?_, ?_, ?_⟩
  case refine_2 =>
    unfold leadingBlank
    rw [← List.reverse_append, List.takeWhile_append_dropWhile, List.reverse_reverse]
  case refine_3 =>
    intro c hc
    rw [List.mem_reverse] at hc
    have := List.all_takeWhile (l := (s.takeWhile isSpace).reverse) (p := fun c => !isNl c)
    rw [List.all_eq_true] at this
    simpa using this c hc
  case refine_1 =>
    have h : leadingBlank s ++ ((s.takeWhile isSpace).reverse.takeWhile (fun c => !isNl c)).reverse
        = s.takeWhile isSpace := by
      unfold leadingBlank
      rw [← List.reverse_append, List.takeWhile_append_dropWhile, List.reverse_reverse]
    rw [← List.append_assoc, h, List.takeWhile_append_dropWhile]

theorem snocInd {α : Type} {P : List α → Prop} (nil : P [])
    (append_singleton : ∀ l a, P l → P (l ++ [a])) (l : List α) : P l := by
  have h : ∀ r : List α, P r.reverse := by
    intro r
    induction r with
    | nil => exact nil
    | cons a t ih => rw [List.reverse_cons]; exact append_singleton _ _ ih
  simpa using h l.reverse

/-! ### Interpolation -/

def isVar : Atom → Bool
  | .var .. => true
  | _ => false

/-- A value with no variable in it is returned unchanged by any resolver. -/
theorem scanVars_noVar (sub : Str → Str) (env : Env) : ∀ (fuel : Nat) (lit s : Str),
    s.length < fuel → (scanVars fuel lit s).any isVar = false →
    (scanVars fuel lit s).flatMap (Atom.resolve sub env) = lit.reverse ++ s := by
  intro fuel
  induction fuel with
  | zero => intro lit s h; omega
  | succ n ih =>
    intro lit s hf hv
    unfold scanVars at hv ⊢
    split at hv
    · dsimp only at hv
      split at hv <;> simp [isVar] at hv
    · next hm =>
      split at hv
      · cases lit <;> simp [Atom.resolve]
      · next c r =>
        rw [ih (c :: lit) r (by simpa using hf) hv]
        simp

theorem expand_noVar (env : Env) (value : Str) (h : (parseVariables value).any isVar = false) :
    ∀ n, expand env n value = value := by
  intro n
  cases n with
  | zero => rfl
  | succ m =>
    unfold expand parseVariables
    unfold parseVariables at h
    rw [scanVars_noVar _ env _ [] value (by omega) h]
    rfl

theorem interpolate_noVar (env : Env) (value : Str)
    (h : (parseVariables value).any isVar = false) : interpolate env value = value := by
  unfold interpolate parseVariables
  unfold parseVariables at h
  rw [scanVars_noVar _ env _ [] value (by omega) h]
  rfl

/-- A string without `}` holds no variable. -/
theorem matchVar_noClose {s : Str} (h : 125 ∉ s) : matchVar s = none := by
  unfold matchVar
  split
  · next r =>
    have hr : 125 ∉ r := fun x => h (by simp [x])
    dsimp only
    split
    · next t ht =>
      have : 125 ∈ r.dropWhile isNameChar := by rw [ht]; simp
      exact absurd ((List.dropWhile_sublist _).mem this) hr
    · next u hu =>
      split
      · next t ht =>
        have h1 : 125 ∈ u.dropWhile (· != 125) := by rw [ht]; simp
        have h2 := (List.dropWhile_sublist _).mem h1
        have h3 : 125 ∈ r.dropWhile isNameChar := by rw [hu]; simp [h2]
        exact absurd ((List.dropWhile_sublist _).mem h3) hr
      · rfl
    · rfl
  · rfl

theorem scanVars_noClose : ∀ (s : Str) (fuel : Nat) (lit : Str), 125 ∉ s →
    (scanVars fuel lit s).any isVar = false := by
  intro s
  induction s with
  | nil =>
    intro fuel lit _
    cases fuel with
    | zero => rfl
    | succ n =>
      unfold scanVars
      rw [matchVar_noClose (by simp)]
      dsimp only
      split <;> rfl
  | cons c r ih =>
    intro fuel lit h
    cases fuel with
    | zero => rfl
    | succ n =>
      unfold scanVars
      rw [matchVar_noClose h]
      dsimp only
      exact ih n (c :: lit) (fun x => h (by simp [x]))

def InterpNoDollar : Prop :=
  ∀ (env : Env) (v : Str), 36 ∉ v → interpolate env v = v

theorem matchVar_noDollar {s : Str} (h : 36 ∉ s) : matchVar s = none := by
  unfold matchVar
  split
  · next r => exact absurd (List.mem_cons_self) h
  · rfl

theorem scanVars_noDollar : ∀ (s : Str) (fuel : Nat) (lit : Str), 36 ∉ s →
    (scanVars fuel lit s).any isVar = false := by
  intro s
  induction s with
  | nil =>
    intro fuel lit h
    cases fuel with
    | zero => rfl
    | succ n =>
      unfold scanVars
      rw [matchVar_noDollar h]
      dsimp only
      split <;> rfl
  | cons c r ih =>
    intro fuel lit h
    cases fuel with
    | zero => rfl
    | succ n =>
      unfold scanVars
      rw [matchVar_noDollar h]
      dsimp only
      exact ih n (c :: lit) (fun x => h (by simp [x]))

theorem interpNoDollar : InterpNoDollar :=
  fun env v h => interpolate_noVar env v (scanVars_noDollar v _ [] h)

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

/-- A string that is one variable resolves to that variable. -/
theorem interp_one (sub : Str → Str) (env : Env) (s name : Str) (d : Option Str)
    (hm : matchVar s = some (name, d, [])) (hs : s ≠ []) :
    (parseVariables s).flatMap (Atom.resolve sub env) = Atom.resolve sub env (.var name d) := by
  unfold parseVariables
  unfold scanVars
  rw [hm]
  have : scanVars s.length [] [] = [] := by
    cases s with
    | nil => exact absurd rfl hs
    | cons c r => simp [scanVars, matchVar]
  dsimp only
  rw [this]
  simp

theorem interpVar : InterpVar := by
  intro env name h
  unfold interpolate
  rw [interp_one _ env _ _ _ (matchVar_name name h) (by simp)]
  rfl

theorem closeTable_length : ∀ s : Str, (closeTable s).length = s.length := by
  intro s
  induction s with
  | nil => rfl
  | cons c r ih => simp [closeTable, ih]

/-- A character that is neither `}` nor the start of `${` passes the entry through. -/
theorem closeTable_plain (c : Nat) (r : Str) (h125 : c ≠ 125) (h36 : c ≠ 36) :
    ((closeTable (c :: r))[0]?).getD none = ((closeTable r)[0]?).getD none := by
  have h1 : (c == 36) = false := by simpa using h36
  have h2 : (c == 125) = false := by simpa using h125
  simp [closeTable, h1, h2]

theorem closeTable_skip : ∀ (m t : Str), 125 ∉ m → 36 ∉ m →
    ((closeTable (m ++ t))[0]?).getD none = ((closeTable t)[0]?).getD none := by
  intro m
  induction m with
  | nil => intro t _ _; rfl
  | cons c r ih =>
    intro t h1 h2
    simp only [List.mem_cons, not_or] at h1 h2
    rw [List.cons_append, closeTable_plain _ _ (Ne.symm h1.1) (Ne.symm h2.1), ih t h1.2 h2.2]

/-- The table of a suffix is the suffix of the table. -/
theorem closeTable_drop : ∀ (a b : Str), (closeTable (a ++ b)).drop a.length = closeTable b := by
  intro a
  induction a with
  | nil => intro b; rfl
  | cons c r ih => intro b; simp [closeTable, ih]

/-- In a default with no `}` followed by one, the only closing brace is that last one. -/
theorem closeTable_flat : ∀ (d : Str), 125 ∉ d →
    ∀ e ∈ closeTable (d ++ [125]), e = none ∨ e = some 1 := by
  intro d
  induction d with
  | nil =>
    intro _ e he
    have : closeTable ([] ++ [125]) = [some 1] := by decide
    rw [this] at he
    exact Or.inr (by simpa using he)
  | cons c r ih =>
    intro h e he
    simp only [List.mem_cons, not_or] at h
    have hr := ih h.2
    have get : ∀ i : Nat, ((closeTable (r ++ [125]))[i]?).getD none = none ∨
        ((closeTable (r ++ [125]))[i]?).getD none = some 1 := by
      intro i
      cases hg : (closeTable (r ++ [125]))[i]? with
      | none => exact Or.inl rfl
      | some x => exact hr x (List.mem_of_getElem? hg)
    have hc : (c == 125) = false := by simpa using (Ne.symm h.1)
    rw [List.cons_append, closeTable] at he
    simp only [List.mem_cons] at he
    rcases he with he | he
    · subst he
      simp only [hc, Bool.false_eq_true, if_false]
      split
      · rcases get 1 with h1 | h1
        · rw [h1]; exact Or.inl rfl
        · rw [h1]
          have : (closeTable (r ++ [125]))[(r ++ [125]).length - (1 - 1)]? = none := by
            apply List.getElem?_eq_none
            rw [closeTable_length]; omega
          simp only [Option.bind_some, this]
          exact Or.inl rfl
      · exact get 0
    · exact hr e he

/-- `${NAME:-d}` gives a non-empty value of `NAME`, else `d`. -/
def InterpDefault : Prop :=
  ∀ (env : Env) (name d : Str), (∀ c ∈ name, isNameChar c = true) → 125 ∉ d →
    interpolate env (36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]) =
      match (env.find name).getD none with
      | some (c :: r) => c :: r
      | _ => d

theorem matchVar_default (name u : Str) (h : ∀ c ∈ name, isNameChar c = true) :
    matchVar (36 :: 123 :: (name ++ 58 :: 45 :: u)) =
      match u.dropWhile (· != 125) with
      | 125 :: t =>
        match closeAt u with
        | some (d', t') => some (name, some d', t')
        | none => some (name, some (u.takeWhile (· != 125)), t)
      | _ => none := by
  have h1 : (name ++ 58 :: 45 :: u).takeWhile isNameChar = name := by
    rw [List.takeWhile_append_of_pos h]; simp [isNameChar]
  have h2 : (name ++ 58 :: 45 :: u).dropWhile isNameChar = 58 :: 45 :: u := by
    rw [List.dropWhile_append_of_pos h]; simp [isNameChar]
  simp only [matchVar, h1, h2]
  rfl

theorem interpDefault : InterpDefault := by
  intro env name d h hd
  have hd' : ∀ c ∈ d, (c != 125) = true := fun c hc => by
    have : c ≠ 125 := fun e => hd (e ▸ hc)
    simpa using this
  have h3 : (d ++ [125]).takeWhile (· != 125) = d := by
    rw [List.takeWhile_append_of_pos hd']; simp
  have h4 : (d ++ [125]).dropWhile (· != 125) = [125] := by
    rw [List.dropWhile_append_of_pos hd']; simp
  have hclose : closeAt (d ++ [125]) = none ∨ closeAt (d ++ [125]) = some (d, []) := by
    unfold closeAt
    have : ((closeTable (d ++ [125]))[0]?).getD none = none ∨
        ((closeTable (d ++ [125]))[0]?).getD none = some 1 := by
      cases hg : (closeTable (d ++ [125]))[0]? with
      | none => exact Or.inl rfl
      | some x => exact closeTable_flat d hd x (List.mem_of_getElem? hg)
    rcases this with h | h
    · rw [h]; exact Or.inl rfl
    · rw [h]
      right
      have e1 : (d ++ [125]).take ((d ++ [125]).length - 1) = d := by simp
      have e2 : (d ++ [125]).drop ((d ++ [125]).length - 1 + 1) = [] :=
        List.drop_eq_nil_of_le (by simp)
      simp [e1, e2]
  have hm : matchVar (36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]) = some (name, some d, []) := by
    have e : 36 :: 123 :: name ++ 58 :: 45 :: d ++ [125]
        = 36 :: 123 :: (name ++ 58 :: 45 :: (d ++ [125])) := by simp
    rw [e, matchVar_default _ _ h, h4]
    rcases hclose with hf | hf <;> simp only [hf, h3]
  unfold interpolate
  rw [interp_one _ env _ _ _ hm (by simp)]
  simp only [Atom.resolve]
  rw [expand_noVar env d (scanVars_noClose d _ [] hd)]
  cases (env.find name).getD none with
  | none => rfl
  | some v => cases v <;> rfl

/-- `${A:-d}` gives `d` when `A` is set to the empty string, as POSIX `:-` does. -/
def EmptyDefault : Prop :=
  ∀ (env : Env), env.find (cps "A") = some (some []) → interpolate env (cps "${A:-d}") = cps "d"

theorem emptyDefault : EmptyDefault := by
  intro env h
  have := interpDefault env (cps "A") (cps "d") (by decide) (by decide)
  have e : cps "${A:-d}" = 36 :: 123 :: cps "A" ++ 58 :: 45 :: cps "d" ++ [125] := by decide
  rw [e, this, h]
  rfl

/-- A nested default: the outer value if non-empty, else the inner variable's. -/
def NestedDefault : Prop :=
  ∀ (env : Env) (n m : Str), (∀ c ∈ n, isNameChar c = true) → (∀ c ∈ m, isNameChar c = true) →
    36 ∉ m →
    interpolate env (36 :: 123 :: n ++ 58 :: 45 :: 36 :: 123 :: m ++ [125, 125]) =
      match (env.find n).getD none with
      | some (c :: r) => c :: r
      | _ => ((env.find m).getD none).getD []

theorem nestedDefault : NestedDefault := by
  intro env n m hn hm hm36
  have hm125 : 125 ∉ m := fun x => by
    have := hm 125 x
    exact absurd this (by decide)
  have hmv : matchVar (36 :: 123 :: n ++ 58 :: 45 :: 36 :: 123 :: m ++ [125, 125])
      = some (n, some (36 :: 123 :: m ++ [125]), []) := by
    have e : 36 :: 123 :: n ++ 58 :: 45 :: 36 :: 123 :: m ++ [125, 125]
        = 36 :: 123 :: (n ++ 58 :: 45 :: (36 :: 123 :: (m ++ [125, 125]))) := by simp
    have hd : (36 :: 123 :: (m ++ [125, 125])).dropWhile (· != 125) = [125, 125] := by
      have hm' : ∀ c ∈ 36 :: 123 :: m, (c != 125) = true := by
        intro c hc
        simp only [List.mem_cons] at hc
        rcases hc with rfl | rfl | hc
        · rfl
        · rfl
        · have : c ≠ 125 := fun e => hm125 (e ▸ hc)
          simpa using this
      have : 36 :: 123 :: (m ++ [125, 125]) = (36 :: 123 :: m) ++ [125, 125] := by simp
      rw [this, List.dropWhile_append_of_pos hm']
      rfl
    have hf : closeAt (36 :: 123 :: (m ++ [125, 125]))
        = some (36 :: 123 :: m ++ [125], []) := by
      have h0 : ((closeTable (m ++ [125, 125]))[0]?).getD none = some 2 := by
        rw [closeTable_skip m _ hm125 hm36]; decide
      -- the entry for the text after the first closing brace
      have h1 : (closeTable (123 :: (m ++ [125, 125])))[(123 :: (m ++ [125, 125])).length - (2 - 1)]?
          = some (some 1) := by
        have e : 123 :: (m ++ [125, 125]) = (123 :: m ++ [125]) ++ [125] := by simp
        have hl : (123 :: (m ++ [125, 125])).length - (2 - 1) = (123 :: m ++ [125]).length := by
          simp
        have hd := closeTable_drop (123 :: m ++ [125]) [125]
        have : (closeTable (123 :: m ++ [125] ++ [125]))[(123 :: m ++ [125]).length]?
            = ((closeTable (123 :: m ++ [125] ++ [125])).drop (123 :: m ++ [125]).length)[0]? := by
          rw [List.getElem?_drop, Nat.add_zero]
        rw [hl, e, this, hd]
        decide
      have h2 : ((closeTable (36 :: 123 :: (m ++ [125, 125])))[0]?).getD none = some 1 := by
        have t1 : ((closeTable (123 :: (m ++ [125, 125])))[1]?).getD none = some 2 := by
          have : (closeTable (123 :: (m ++ [125, 125])))[1]?
              = (closeTable (m ++ [125, 125]))[0]? := by
            conv => lhs; unfold closeTable
            rfl
          rw [this, h0]
        have hc : ((36 : Nat) == 36 && (123 :: (m ++ [125, 125])).head? == some 123) = true := rfl
        rw [closeTable]
        simp only [hc, if_true, List.getElem?_cons_zero, Option.getD_some, t1, Option.bind_some,
          h1]
      unfold closeAt
      rw [h2]
      have e : 36 :: 123 :: (m ++ [125, 125]) = (36 :: 123 :: m ++ [125]) ++ [125] := by simp
      have e1 : ((36 :: 123 :: m ++ [125]) ++ [125]).take
          (((36 :: 123 :: m ++ [125]) ++ [125]).length - 1) = 36 :: 123 :: m ++ [125] := by
        rw [List.take_left' (by simp)]
      have e2 : ((36 :: 123 :: m ++ [125]) ++ [125]).drop
          (((36 :: 123 :: m ++ [125]) ++ [125]).length - 1 + 1) = [] :=
        List.drop_eq_nil_of_le (by simp)
      simp only [e, Option.map_some, e1, e2]
    rw [e, matchVar_default _ _ hn, hd]
    simp only [hf]
  unfold interpolate
  rw [interp_one _ env _ _ _ hmv (by simp)]
  have hin : expand env maxDefaultDepth (36 :: 123 :: m ++ [125])
      = ((env.find m).getD none).getD [] := by
    show (parseVariables _).flatMap (Atom.resolve (expand env 31) env) = _
    rw [interp_one _ env _ _ _ (matchVar_name m hm) (by simp)]
    rfl
  simp only [Atom.resolve, hin]
  cases (env.find n).getD none with
  | none => rfl
  | some v => cases v <;> rfl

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

theorem parse_entry (q : Nat) (hq : q = 39 ∨ q = 34) (key value E : Str) (hk : PlainKey key)
    (hv : parseValue (q :: (E ++ [q, 10])) = some (value, ⟨q :: E ++ [q], [10]⟩)) :
    parseStream (key ++ 61 :: q :: (E ++ [q, 10])) =
      [⟨some key, some value, key ++ 61 :: q :: (E ++ [q, 10]), 1, false⟩] := by
  have hqh : isHSpace q = false := by rcases hq with rfl | rfl <;> decide
  have hq35 : (some q == some 35) = false := by rcases hq with rfl | rfl <;> decide
  obtain ⟨hne, hall, h39, hbom⟩ := hk
  cases key with
  | nil => exact absurd rfl hne
  | cons k0 ks =>
  have hk0 := isKeyChar_not (hall k0 (by simp))
  have h39' : k0 ≠ 39 := by simpa using h39
  have hbom' : k0 ≠ 65279 := by simpa using hbom
  generalize hbody : E ++ [q, 10] = body
  generalize hinput : k0 :: ks ++ 61 :: q :: body = input
  have hhead : input = k0 :: (ks ++ 61 :: q :: body) := by simp [← hinput]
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
  have htake : input.takeWhile isKeyChar = k0 :: ks := by
    rw [← hinput, List.takeWhile_append_of_pos hall]
    have : isKeyChar 61 = false := by decide
    simp [this]
  have hdropk : input.dropWhile isKeyChar = 61 :: q :: body := by
    rw [← hinput, List.dropWhile_append_of_pos hall]
    have : isKeyChar 61 = false := by decide
    simp [this]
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
  have hval : parseValue (q :: body) = some (value, ⟨q :: E ++ [q], [10]⟩) := by
    rw [← hbody]; exact hv
  have hcom : reComment [10] = ⟨[], [10]⟩ := by decide
  have heol : reEndOfLine [10] = some ⟨[10], []⟩ := by decide
  have hpb : (parseBinding ⟨input, 1⟩).1 = ⟨some (k0 :: ks), some value, input, 1, false⟩ ∧
      (parseBinding ⟨input, 1⟩).2.rest = [] := by
    have hne' : input.isEmpty = false := by rw [hhead]; rfl
    have e : k0 :: ks ++ [61] ++ (q :: E ++ [q]) ++ [10] = input := by
      rw [← hinput, ← hbody]; simp
    unfold parseBinding
    simp only [adv, hws, hne', Bool.false_eq_true, if_false, hexp, hkey, hws2, heq,
      List.length_cons, List.length_nil, List.head?_cons]
    have : (decide (0 + 1 > 1) && some q == some 35) = false := by simp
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

/-! ### `set_key` then `get_key` -/

theorem find_append_one (d : Env) (p : Str × Option Str) (k : Str) :
    Env.find (d ++ [p]) k = if p.1 == k then some p.2 else d.find k := by
  unfold Env.find
  rw [List.reverse_append]
  simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
    List.find?_cons]
  cases p.1 == k <;> rfl

theorem find_pairs (k : Str) : ∀ (bs : List Binding),
    Env.find (bs.filterMap fun b => b.key.map (·, b.value)) k =
      ((bs.filter (fun b => b.key == some k)).getLast?).map (·.value) := by
  intro bs
  induction bs using snocInd with
  | nil => rfl
  | append_singleton r b ih =>
    rw [List.filterMap_append, List.filter_append]
    cases hb : b.key with
    | none => simp [hb, ih]
    | some x =>
      have h1 : List.filterMap (fun b => b.key.map (·, b.value)) [b] = [(x, b.value)] := by
        simp [hb]
      rw [h1, find_append_one]
      by_cases h : x = k
      · subst h
        have : List.filter (fun b => b.key == some x) [b] = [b] := by simp [hb]
        rw [this]
        simp
      · have h2 : (x == k) = false := by simpa using h
        have : List.filter (fun b => b.key == some k) [b] = [] := by simp [hb, h]
        rw [this]
        simp [h2, ih]

/-- The last assignment of a name decides what it resolves to. -/
theorem find_resolve (override : Bool) (environ : Env) (k v : Str) : ∀ (pairs : Env),
    pairs.find k = some (some v) →
    ∃ env, (resolveVariables override environ pairs).find k = some (some (interpolate env v)) := by
  intro pairs
  induction pairs using snocInd with
  | nil => intro h; simp [Env.find] at h
  | append_singleton r p ih =>
    intro h
    rw [find_append_one] at h
    unfold resolveVariables at ih ⊢
    rw [List.foldl_append, List.foldl_cons, List.foldl_nil]
    obtain ⟨n, w⟩ := p
    dsimp only at h
    split at h
    · next hn =>
      have hn' : n = k := by simpa using hn
      subst hn'
      cases h
      unfold resolveStep
      exact ⟨_, find_dictSet_self _ _ _⟩
    · next hn =>
      have hn' : k ≠ n := fun e => hn (by simp [e])
      obtain ⟨env, he⟩ := ih h
      refine ⟨env, ?_⟩
      unfold resolveStep
      split <;> rw [find_dictSet _ _ _ _ hn', ← he] <;> rfl

theorem find_dictOf (k : Str) : ∀ (d : Env), (dictOf d).find k = d.find k := by
  intro d
  induction d using snocInd with
  | nil => rfl
  | append_singleton r p ih =>
    unfold dictOf at ih ⊢
    rw [List.foldl_append, List.foldl_cons, List.foldl_nil, find_append_one]
    split
    · next h =>
      have h' : p.1 = k := by simpa using h
      subst h'
      exact find_dictSet_self _ _ _
    · next h =>
      have h' : k ≠ p.1 := fun e => h (by simp [e])
      rw [find_dictSet _ _ _ _ h', ih]

/-- Whenever `set_key` succeeds with a quoted value, `get_key` returns that value: for any
previous file, key, value and environment. -/
def SetThenGet : Prop :=
  ∀ (environ : Env) (mode : Str) (m : QuoteMode) (exportOn : Bool) (raw key value out : Str),
    quoteModeOf mode = .ok m → quoted m value = true →
    setKey mode exportOn raw key value = .ok out →
    getKey environ (universalNewlines out) key = some value

theorem setThenGet : SetThenGet := by
  intro environ mode m exportOn raw key value out hm hq h
  obtain ⟨want, hc, _, hr, _⟩ := setKey_ok hm h
  obtain ⟨hw, hv⟩ := checkLine_ok hc hq
  subst hw
  have hfind : (parsePairs (universalNewlines out)).find key = some (some value) := by
    unfold parsePairs
    rw [find_pairs]
    unfold readsAs readBack at hr
    split at hr
    · next b hb =>
      rw [hb]
      simpa using hr
    · cases hr
  obtain ⟨env, he⟩ := find_resolve true environ key value _ hfind
  have hv' : (parseVariables value).any isVar = false := by
    rw [← hv]; congr 1
  unfold getKey dotenvDict
  rw [if_pos rfl, find_dictOf, he, interpolate_noVar env value hv']
  rfl

/-- The escape of each character of a value written in double quotes. -/
def escC (c : Nat) : Str :=
  if c == 92 then [92, 92] else if c == 34 then [92, 34] else if c == 13 then [92, 114] else [c]

theorem quoteValue_eq (v : Str) :
    quoteValue v = if v.contains 13 then 34 :: v.flatMap escC ++ [34]
      else 39 :: v.flatMap esc1 ++ [39] := by
  unfold quoteValue
  rw [escapeValue_eq]
  split
  · have : ((v.flatMap fun c => if c == 92 then [92, 92] else [c]).flatMap
          (fun c => if c == 34 then [92, 34] else [c])).flatMap
          (fun c => if c == 13 then [92, 114] else [c]) = v.flatMap escC := by
      rw [List.flatMap_assoc, List.flatMap_assoc]
      congr 1
      funext c
      unfold escC
      by_cases h92 : c = 92
      · subst h92; rfl
      by_cases h34 : c = 34
      · subst h34; rfl
      by_cases h13 : c = 13
      · subst h13; rfl
      simp [h92, h34, h13]
    rw [this]
  · rfl

theorem quotedBody_escC (t : Str) : ∀ v : Str,
    quotedBody 34 (v.flatMap escC ++ 34 :: t) = some (v.flatMap escC, t) := by
  intro v
  induction v with
  | nil => cases t <;> simp [quotedBody]
  | cons c r ih =>
    obtain ⟨d, w, hw⟩ : ∃ d w, r.flatMap escC ++ 34 :: t = d :: w := by
      cases r.flatMap escC with
      | nil => exact ⟨_, _, rfl⟩
      | cons d w => exact ⟨_, _, rfl⟩
    rw [List.flatMap_cons, List.append_assoc]
    have pair : ∀ x, escC c = [92, x] →
        quotedBody 34 (escC c ++ (r.flatMap escC ++ 34 :: t))
          = some (escC c ++ r.flatMap escC, t) := by
      intro x hx
      rw [hx]
      simp only [List.cons_append, List.nil_append]
      rw [quotedBody_bsq 34 x _ (by decide), ih]; rfl
    by_cases h92 : c = 92
    · exact pair 92 (by simp [escC, h92])
    by_cases h34 : c = 34
    · exact pair 34 (by simp [escC, h34])
    by_cases h13 : c = 13
    · exact pair 114 (by simp [escC, h13])
    have : escC c = [c] := by simp [escC, h92, h34, h13]
    rw [this]
    simp only [List.cons_append, List.nil_append]
    rw [hw, quotedBody_cons 34 c d w (by simpa using h34) (by simpa using h92), ← hw, ih]
    rfl

theorem decode_escC : ∀ v : Str, decodeEscapes doubleEsc (v.flatMap escC) = v := by
  intro v
  induction v with
  | nil => rfl
  | cons c r ih =>
    rw [List.flatMap_cons]
    by_cases h92 : c = 92
    · have : escC c = [92, 92] := by simp [escC, h92]
      rw [this]
      simp [decodeEscapes, doubleEsc, decodeEscape, ih, h92]
    by_cases h34 : c = 34
    · have : escC c = [92, 34] := by simp [escC, h34]
      rw [this]
      simp [decodeEscapes, doubleEsc, decodeEscape, ih, h34]
    by_cases h13 : c = 13
    · have : escC c = [92, 114] := by simp [escC, h13]
      rw [this]
      simp [decodeEscapes, doubleEsc, decodeEscape, ih, h13]
    have : escC c = [c] := by simp [escC, h92, h34, h13]
    rw [this]
    cases hr : r.flatMap escC with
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

theorem not_mem_flat (f : Nat → Str) (x : Nat) (l : Str) (h : ∀ c ∈ l, x ∉ f c) :
    x ∉ l.flatMap f := by
  intro hm
  rw [List.mem_flatMap] at hm
  obtain ⟨c, hc, hx⟩ := hm
  exact h c hc hx

/-- `set_key` does not merely refuse: on a new file it accepts every plain key and every value
without a variable, carriage returns included, and `get_key` returns the value. -/
def SetGetNew : Prop :=
  ∀ (environ : Env) (key value : Str), PlainKey key →
    (parseVariables value).any isVar = false →
    (lineOut .always false key value).any isSurrogate = false →
    ∃ out, setKey (cps "always") false [] key value = .ok out ∧
      getKey environ (universalNewlines out) key = some value

theorem setGetNew : SetGetNew := by
  intro environ key value hk hv hs
  have hkcr : 13 ∉ key := fun hm => by
    have := (isKeyChar_not (hk.2.1 13 hm)).2.2
    exact absurd this (by decide)
  have hline : lineOut .always false key value = key ++ 61 :: quoteValue value := by
    simp [lineOut, valueOut, quoted]
  -- the single line parses as one binding with this key and value
  have hread : readBack (lineOut .always false key value ++ [10]) =
      [⟨some key, some value, lineOut .always false key value ++ [10], 1, false⟩] := by
    have go : ∀ (q : Nat), (q = 39 ∨ q = 34) → ∀ E : Str,
        parseValue (q :: (E ++ [q, 10])) = some (value, ⟨q :: E ++ [q], [10]⟩) →
        13 ∉ E → quoteValue value = q :: E ++ [q] →
        readBack (lineOut .always false key value ++ [10]) =
          [⟨some key, some value, lineOut .always false key value ++ [10], 1, false⟩] := by
      intro q hq E hp hE hqv
      have e : lineOut .always false key value ++ [10] = key ++ 61 :: q :: (E ++ [q, 10]) := by
        rw [hline, hqv]; simp
      have hcr : 13 ∉ key ++ 61 :: q :: (E ++ [q, 10]) := by
        have : q ≠ 13 := by rcases hq with rfl | rfl <;> decide
        simp only [List.mem_append, List.mem_cons, not_or]
        exact ⟨hkcr, by decide, Ne.symm this, hE, Ne.symm this, by decide, by simp⟩
      unfold readBack
      rw [e, universalNewlines_noCR _ hcr, parse_entry q hq key value E hk hp]
    have hqv := quoteValue_eq value
    cases hc : value.contains 13
    · rw [hc] at hqv
      have h13 : 13 ∉ value := by simpa using hc
      refine go 39 (Or.inl rfl) (value.flatMap esc1) ?_ (not_mem_flat _ _ _ ?_) hqv
      · have := quotedBody_escape [10] value
        have e : value.flatMap esc1 ++ [39, 10] = value.flatMap esc1 ++ 39 :: [10] := rfl
        rw [e]
        simp [parseValue, reQuotedValue, this, decode_escape]
      · intro c hcm hx
        unfold esc1 at hx
        split at hx
        · simp at hx
        · split at hx
          · simp at hx
          · simp at hx; exact h13 (hx ▸ hcm)
    · rw [hc] at hqv
      refine go 34 (Or.inr rfl) (value.flatMap escC) ?_ (not_mem_flat _ _ _ ?_) hqv
      · have := quotedBody_escC [10] value
        have e : value.flatMap escC ++ [34, 10] = value.flatMap escC ++ 34 :: [10] := rfl
        rw [e]
        simp [parseValue, reQuotedValue, this, decode_escC]
      · intro c _ hx
        unfold escC at hx
        split at hx
        · simp at hx
        · split at hx
          · simp at hx
          · split at hx
            · simp at hx
            · next h => simp at hx; exact h (by simp [← hx])
  have hcheck : checkLine true key value (lineOut .always false key value) = .ok (some value) := by
    unfold checkLine
    rw [hread]
    have : (parseVariables value).any (fun a => match a with | .var .. => true | _ => false)
        = false := by
      have e : (fun a : Atom => match a with | .var .. => true | _ => false) = isVar := by
        funext a; cases a <;> rfl
      rw [e]; exact hv
    simp [-List.any_eq_false]
    exact fun x hx => Bool.eq_false_iff.mpr (List.any_eq_false.mp this x hx)
  have hset : setText key (lineOut .always false key value) []
      = lineOut .always false key value ++ [10] := by
    rw [setText_spec]
    rfl
  have hreads : readsAs key (some value) (lineOut .always false key value ++ [10]) = true := by
    unfold readsAs
    rw [hread]
    simp
  have hothers : otherEntries (lineOut .always false key value ++ [10]) key
      = otherEntries [] key := by
    have : otherEntries [] key = [] := rfl
    rw [this]
    unfold otherEntries
    rw [hread]
    simp
  have hout : setKey (cps "always") false [] key value
      = .ok (lineOut .always false key value ++ [10]) := by
    have hm : quoteModeOf (cps "always") = .ok .always := by decide
    have hq : quoted .always value = true := rfl
    unfold setKey
    rw [hm]
    show (checkLine (quoted .always value) key value (lineOut .always false key value)
      >>= fun want => _) = _
    rw [hq, hcheck]
    show (if _ then _ else if _ then _ else _) = _
    rw [hset, hreads, hothers, hs]
    simp
  exact ⟨_, hout, setThenGet environ _ .always false [] key value _ (by decide) rfl hout⟩

/-! ### Loading into the environment -/

theorem setLoop_keeps (k : Str) : ∀ (d environ : Env) (l : Bool), (environ.find k).isSome →
    (setLoop false environ d l).1.find k = environ.find k := by
  intro d
  induction d with
  | nil => intro environ _ _; rfl
  | cons p r ih =>
    intro environ l h
    obtain ⟨n, v⟩ := p
    unfold setLoop
    split
    · exact ih _ _ h
    split
    · exact ih _ _ h
    · next hn =>
      split
      · exact ih _ _ h
      · next v' =>
        split
        · exact ih _ _ h
        · have hne : k ≠ n := by
            intro e
            subst e
            exact hn (by simp [h])
          have := find_dictSet environ n k (some v') hne
          rw [ih _ _ (by rw [this]; exact h), this]

theorem setLoop_other (override : Bool) (k : Str) : ∀ (d environ : Env) (l : Bool),
    (∀ p ∈ d, k ≠ p.1) → (setLoop override environ d l).1.find k = environ.find k := by
  intro d
  induction d with
  | nil => intro _ _ _; rfl
  | cons p r ih =>
    intro environ l h
    obtain ⟨n, v⟩ := p
    have hr : ∀ p ∈ r, k ≠ p.1 := fun p hp => h p (by simp [hp])
    have hne : k ≠ n := h (n, v) (by simp)
    unfold setLoop
    split
    · exact ih _ _ hr
    split
    · exact ih _ _ hr
    · split
      · exact ih _ _ hr
      · split
        · exact ih _ _ hr
        · rw [ih _ _ hr, find_dictSet _ _ _ _ hne]

theorem setLoop_sets (override : Bool) (k v : Str) (hu : k.any unencodable = false)
    (hp : putenvError k v = none) :
    ∀ (d environ : Env) (l : Bool), (d.map (·.1)).Nodup → (k, some v) ∈ d →
    (override = true ∨ environ.find k = none) →
    (setLoop override environ d l).1.find k = some (some v) := by
  intro d
  induction d with
  | nil => intro _ _ _ h; simp at h
  | cons p r ih =>
    intro environ l hnd hm hk
    obtain ⟨n, w⟩ := p
    simp only [List.map_cons, List.nodup_cons] at hnd
    simp only [List.mem_cons] at hm
    rcases hm with hm | hm
    · cases hm
      have hskip : ((environ.find k).isSome && !override) = false := by
        rcases hk with hk | hk <;> simp [hk]
      unfold setLoop
      rw [hu, hskip]
      simp only [Bool.false_eq_true, if_false]
      rw [hp]
      dsimp only
      rw [setLoop_other override k r _ _ (fun p hp e => hnd.1 (e ▸ List.mem_map_of_mem hp)),
        find_dictSet_self]
    · have hne : k ≠ n := fun e => hnd.1 (e ▸ List.mem_map_of_mem (f := (·.1)) hm)
      unfold setLoop
      split
      · exact ih _ _ hnd.2 hm hk
      split
      · exact ih _ _ hnd.2 hm hk
      · split
        · exact ih _ _ hnd.2 hm hk
        · split
          · exact ih _ _ hnd.2 hm hk
          · refine ih _ _ hnd.2 hm ?_
            rcases hk with hk | hk
            · exact Or.inl hk
            · exact Or.inr (by rw [find_dictSet _ _ _ _ hne]; exact hk)

theorem loadKeeps (environ d : Env) (k : Str) (h : (environ.find k).isSome) :
    (setAsEnv false environ d).1.find k = environ.find k :=
  setLoop_keeps k d environ false h

theorem find_isSome_dictSet (d : Env) (n k : Str) (v : Option Str) (h : (d.find k).isSome) :
    ((dictSet d n v).find k).isSome := by
  by_cases e : k = n
  · subst e; rw [find_dictSet_self]; rfl
  · rwa [find_dictSet _ _ _ _ e]

theorem setLoop_present (override : Bool) (k : Str) : ∀ (d environ : Env) (l : Bool),
    (environ.find k).isSome → ((setLoop override environ d l).1.find k).isSome := by
  intro d
  induction d with
  | nil => intro _ _ h; exact h
  | cons p r ih =>
    intro environ l h
    obtain ⟨n, v⟩ := p
    unfold setLoop
    split
    · exact ih _ _ h
    split
    · exact ih _ _ h
    · split
      · exact ih _ _ h
      · split
        · exact ih _ _ h
        · exact ih _ _ (find_isSome_dictSet _ _ _ _ h)

theorem setLoop_true (override : Bool) : ∀ (d environ : Env) (l : Bool),
    (setLoop override environ d l).2 = true →
    l = true ∨ ∃ k v, (k, some v) ∈ d ∧
      ((setLoop override environ d l).1.find k).isSome := by
  intro d
  induction d with
  | nil => intro _ l h; exact Or.inl h
  | cons p r ih =>
    intro environ l h
    obtain ⟨n, v⟩ := p
    have lift : ∀ (e : Env) (l' : Bool), (setLoop override e r l').2 = true →
        (l' = true → l = true ∨ ∃ k w, (k, some w) ∈ (n, v) :: r ∧
          ((setLoop override e r l').1.find k).isSome) →
        l = true ∨ ∃ k w, (k, some w) ∈ (n, v) :: r ∧
          ((setLoop override e r l').1.find k).isSome := by
      intro e l' ht hl
      rcases ih e l' ht with h1 | ⟨k, w, hm, hf⟩
      · exact hl h1
      · exact Or.inr ⟨k, w, List.mem_cons_of_mem _ hm, hf⟩
    unfold setLoop at h ⊢
    by_cases hu : n.any unencodable = true
    · rw [if_pos hu] at h ⊢
      exact lift _ _ h (fun e => Or.inl e)
    rw [if_neg hu] at h ⊢
    by_cases hs : ((environ.find n).isSome && !override) = true
    · rw [if_pos hs] at h ⊢
      refine lift _ _ h (fun e => ?_)
      rcases Bool.or_eq_true _ _ ▸ e with e | e
      · exact Or.inl e
      · obtain ⟨w, rfl⟩ := Option.isSome_iff_exists.mp e
        refine Or.inr ⟨n, w, by simp, setLoop_present _ _ _ _ _ ?_⟩
        rw [Bool.and_eq_true] at hs
        exact hs.1
    rw [if_neg hs] at h ⊢
    cases v with
    | none => exact lift _ _ h (fun e => Or.inl e)
    | some w =>
      dsimp only at h ⊢
      cases he : putenvError n w with
      | some x =>
        rw [he] at h
        exact lift _ _ h (fun e => Or.inl e)
      | none =>
        rw [he] at h
        dsimp only at h ⊢
        refine lift _ _ h (fun _ => Or.inr ⟨n, w, by simp, setLoop_present _ _ _ _ _ ?_⟩)
        rw [find_dictSet_self]; rfl

theorem setLoop_bare (override : Bool) : ∀ (d environ : Env), (∀ p ∈ d, p.2 = none) →
    (setLoop override environ d false).2 = false := by
  intro d
  induction d with
  | nil => intro _ _; rfl
  | cons p r ih =>
    intro environ h
    obtain ⟨n, v⟩ := p
    have hv : v = none := h (n, v) (by simp)
    subst hv
    have hr : ∀ p ∈ r, p.2 = none := fun p hp => h p (by simp [hp])
    unfold setLoop
    split
    · exact ih _ hr
    split
    · simpa using ih environ hr
    · exact ih _ hr

/-- An entry `load_dotenv` can apply to `environ`: it has a value, its name encodes, and
it is either already there (and not to be overridden) or acceptable to `putenv`. -/
def Applies (override : Bool) (environ : Env) (p : Str × Option Str) : Prop :=
  p.1.any unencodable = false ∧ ∃ v, p.2 = some v ∧
    (((environ.find p.1).isSome = true ∧ override = false) ∨ putenvError p.1 v = none)

theorem setLoop_result (override : Bool) : ∀ (d environ : Env) (l : Bool), (d.map (·.1)).Nodup →
    ((setLoop override environ d l).2 = true ↔ l = true ∨ ∃ p ∈ d, Applies override environ p) := by
  intro d
  induction d with
  | nil => intro environ l _; simp [setLoop]
  | cons p r ih =>
    intro environ l hnd
    obtain ⟨n, v⟩ := p
    simp only [List.map_cons, List.nodup_cons] at hnd
    -- setting `n` does not change what applies among the rest
    have same : ∀ w, (∃ p ∈ r, Applies override (dictSet environ n w) p) ↔
        ∃ p ∈ r, Applies override environ p := by
      intro w
      have : ∀ p ∈ r, (dictSet environ n w).find p.1 = environ.find p.1 := fun p hp =>
        find_dictSet _ _ _ _ (fun e => hnd.1 (e ▸ List.mem_map_of_mem hp))
      constructor <;> rintro ⟨p, hp, h⟩ <;> refine ⟨p, hp, ?_⟩ <;>
        unfold Applies at h ⊢ <;> simpa [this p hp] using h
    simp only [List.mem_cons, exists_eq_or_imp]
    unfold setLoop
    by_cases hu : n.any unencodable = true
    · rw [if_pos hu, ih _ _ hnd.2]
      have : ¬Applies override environ (n, v) := by
        intro h; unfold Applies at h; rw [h.1] at hu; cases hu
      simp [this]
    rw [if_neg hu]
    have hu' : n.any unencodable = false := by simpa using hu
    by_cases hs : ((environ.find n).isSome && !override) = true
    · rw [if_pos hs, ih _ _ hnd.2]
      rw [Bool.and_eq_true, Bool.not_eq_true'] at hs
      have : Applies override environ (n, v) ↔ v.isSome = true := by
        unfold Applies
        cases v <;> simp [hu', hs.1, hs.2]
      rw [this, Bool.or_eq_true, or_assoc]
    rw [if_neg hs]
    have hs' : ¬((environ.find n).isSome = true ∧ override = false) := by
      intro h; apply hs; simp [h.1, h.2]
    cases v with
    | none =>
      dsimp only
      rw [ih _ _ hnd.2]
      have : ¬Applies override environ (n, none) := by
        intro ⟨_, v, h, _⟩; cases h
      simp [this]
    | some w =>
      dsimp only
      have : Applies override environ (n, some w) ↔ putenvError n w = none := by
        unfold Applies
        simp only [hu', true_and, Option.some.injEq, exists_eq_left']
        exact ⟨fun h => h.resolve_left hs', Or.inr⟩
      cases he : putenvError n w with
      | some x =>
        dsimp only
        rw [ih _ _ hnd.2, this, he]
        simp
      | none =>
        dsimp only
        rw [ih _ _ hnd.2, this, he, same]
        simp

/-- `load_dotenv` on any entries: it returns, a bad entry stops nothing, every acceptable
entry is set unless it exists and is not to be overridden, existing variables otherwise stay,
and the result is `True` exactly when some entry applies. -/
def LoadEntries : Prop :=
  ∀ (override : Bool) (environ d : Env),
    (d.map (·.1)).Nodup →
    -- without surrogates, different names are different environment variables
    (∀ p ∈ d, p.1.any isSurrogate = false) →
    (∃ b, (setAsEnv override environ d).2 = .ok b ∧
      (b = true ↔ ∃ p ∈ d, Applies override environ p)) ∧
    (∀ k v, (k, some v) ∈ d → k.any unencodable = false → putenvError k v = none →
      (override = true ∨ environ.find k = none) →
      (setAsEnv override environ d).1.find k = some (some v)) ∧
    (∀ k, override = false → (environ.find k).isSome →
      (setAsEnv override environ d).1.find k = environ.find k)

theorem loadEntries : LoadEntries := by
  intro override environ d hnd _
  refine ⟨⟨_, rfl, ?_⟩, fun k v hm hu hp hk => setLoop_sets override k v hu hp d environ false hnd hm hk,
    fun k ho h => ?_⟩
  · rw [setLoop_result override d environ false hnd]
    simp
  · subst ho; exact loadKeeps environ d k h

/-- A whole `load_dotenv` returns for any text. -/
theorem loadReturns (override interp : Bool) (environ : Env) (text : Str) (disabled : Bool)
    (h : loadDisabled ((environ.find (cps "PYTHON_DOTENV_DISABLED")).getD none) = .ok disabled) :
    ∃ b, (loadDotenv override interp environ text).2 = .ok b := by
  unfold loadDotenv
  rw [h]
  cases disabled
  · exact ⟨_, rfl⟩
  · exact ⟨_, rfl⟩

/-- Any failing file operation leaves the target unchanged; with none failing it holds the
new content; and unless deleting it fails too, no temporary file is left. -/
def RewriteAtomic : Prop :=
  ∀ (r : FsRun) (old new : Str),
    ((rewriteRun r old new).exc ≠ none → (rewriteRun r old new).content = old) ∧
    ((rewriteRun r old new).exc = none → (rewriteRun r old new).content = new) ∧
    (r.openSource = none → r.lstat = none → r.mkTemp = none → r.body = none →
      r.close = none → r.chmod = none → r.replace = none →
      rewriteRun r old new = ⟨new, none, false⟩) ∧
    (r.discardFails = false → (rewriteRun r old new).tempLeft = false)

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
  · intro a b c d e f g
    simp [rewriteRun, a, b, c, d, e, f, g, Option.or]
  · intro h
    unfold rewriteRun
    dsimp only
    repeat' split
    all_goals simp [h]

/-! ### `find_dotenv` -/

def usable (self : Str) (g : Frame) : Bool := !(g.filename == self || !g.onDisk)

/-- The walk yields the first eligible frame, and `none` (so the current directory is
used) exactly when there is none; it has no failing outcome. -/
def WalkFramesFirst : Prop :=
  ∀ (self : Str) (stack : List Frame),
    walkFrames self stack = (stack.find? (usable self)).map (·.filename)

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
    ((d.map (·.1)).Nodup → ∀ (k v : Str), (k, some v) ∈ d → canExec k v = true →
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
  rw [Bool.and_eq_true, Bool.false_or] at hp
  have h2 := hp.2
  rw [← e, Option.isNone_iff_eq_none] at h2
  rw [h2] at h
  cases h

theorem runNoOverride : RunNoOverride := by
  intro override environ d
  refine ⟨fun h => by simp [runEnv, h], fun e h => by simp [runEnv, h],
    fun k h => runKeeps environ d k h, fun hnd k v hm hc ho => ?_⟩
  unfold childEnv
  dsimp only
  apply runFold_sets
  · exact (List.filter_sublist.map _).nodup hnd
  · rw [List.mem_filter]
    refine ⟨hm, ?_⟩
    rcases ho with ho | ho <;> simp [ho, hc]

end Dotenv.Props
