import UserModels.Dotenv.Fixed

/-! Statements that close gaps a review found in earlier versions. -/

namespace Dotenv.Props

open Dotenv Dotenv.Parser PyLean

/-- On any file, comments and malformed lines included: a `set_key` that succeeds leaves
every other name's entries, in order and with their values, as they were. -/
def SetKeepsOthers : Prop :=
  ∀ (mode : Str) (exportOn : Bool) (raw key value out : Str) (m : QuoteMode),
    quoteModeOf mode = .ok m → setKey mode exportOn raw key value = .ok out →
    otherEntries out key = otherEntries raw key

theorem setKeepsOthers : SetKeepsOthers := by
  intro mode exportOn raw key value out m hm h
  obtain ⟨_, _, _, _, ho⟩ := setKey_ok hm h
  exact ho

/-- Parsing a file of entries gives exactly those entries, in order, with no error. -/
def ParsesEntries : Prop :=
  ∀ (nl bom : Str) (es : List Ent), LineEnding nl → Bom bom → (∀ e ∈ es, PlainKey e.key) →
    (parseStream (bom ++ render nl es)).map core = es.map (expected nl)

theorem parsesEntries : ParsesEntries :=
  fun nl bom es hnl hbom h => (parse_render nl hnl bom hbom es h).1

/-- A value without `$` is unchanged; `${NAME}` is exactly the value of `NAME`. -/
def Interpolates : Prop :=
  (∀ (env : Env) (v : Str), 36 ∉ v → interpolate env v = v) ∧
  (∀ (env : Env) (name : Str), (∀ c ∈ name, isNameChar c = true) →
    interpolate env (36 :: 123 :: name ++ [125]) = ((env.find name).getD none).getD [])

theorem interpolates : Interpolates := ⟨interpNoDollar, interpVar⟩

theorem fold_find_other (k : Str) : ∀ (kept environ : Env), (∀ p ∈ kept, p.1 ≠ k) →
    (kept.foldl (fun e p => dictSet e p.1 p.2) environ).find k = environ.find k := by
  intro kept
  induction kept with
  | nil => intro _ _; rfl
  | cons a r ih =>
    intro environ h
    rw [List.foldl_cons, ih _ (fun p hp => h p (List.mem_cons_of_mem _ hp))]
    exact find_dictSet _ _ _ _ (fun e => h a List.mem_cons_self e.symm)

theorem fold_find_mem (k : Str) (v : Option Str) : ∀ (kept environ : Env),
    (kept.map (·.1)).Nodup → (k, v) ∈ kept →
    (kept.foldl (fun e p => dictSet e p.1 p.2) environ).find k = some v := by
  intro kept
  induction kept with
  | nil => intro _ _ h; cases h
  | cons a r ih =>
    intro environ hnd hm
    simp only [List.map_cons, List.nodup_cons] at hnd
    rw [List.foldl_cons]
    rcases List.mem_cons.mp hm with h | h
    · subst h
      rw [fold_find_other k r _ (fun p hp e => hnd.1 (by
        have := List.mem_map_of_mem (f := (·.1)) hp
        rwa [e] at this))]
      exact find_dictSet_self _ _ _
    · exact ih _ hnd.2 h

/-- `dotenv run` reaches the command. Every entry with no `=` or NUL in its name and no NUL
in its value is in the child's environment unless the name exists and `--no-override` is
given; with `--no-override` existing variables keep their value. -/
def RunLoads : Prop :=
  ∀ (override : Bool) (environ d : Env),
    (∀ p ∈ environ, execveError p.1 (p.2.getD []) = none) →
    (∀ p ∈ d, p.1 ≠ []) → (d.map (·.1)).Nodup →
    ∃ child, runEnv override environ d = .ok child ∧
      (∀ k v, (k, some v) ∈ d → 61 ∉ k → 0 ∉ k → 0 ∉ v →
        (override = true ∨ environ.find k = none) → child.find k = some (some v)) ∧
      (∀ k, override = false → (environ.find k).isSome → child.find k = environ.find k)

theorem runLoads : RunLoads := by
  intro override environ d he hd hnd
  refine ⟨_, runReturns override environ d he hd, fun k v hm h61 h0 hv hk => ?_,
    fun k ho h => by subst ho; exact runKeeps environ d k h⟩
  unfold childEnv
  apply fold_find_mem
  · exact hnd.sublist (List.filter_sublist.map _)
  · rw [List.mem_filter]
    refine ⟨hm, ?_⟩
    have : (override || (environ.find k).isNone) = true := by
      rcases hk with hk | hk <;> simp [hk]
    have hc : canExec k v = true := by simp [canExec, h61, h0, hv]
    simp [hc, this]

/-- `find_dotenv` answers from the first calling file that is on disk, and from nowhere
else: with none it gives up, whatever files exist. -/
def FindsFromCaller : Prop :=
  ∀ (self : Str) (stack : List Frame) (ancestors : Str → List Str) (isFile : Str → Bool)
    (join : Str → Str) (raiseMissing : Bool),
    findDotenv self stack ancestors isFile join raiseMissing =
      match ((stack.find? (usable self)).map (·.filename)).bind
          (fun f => (ancestors f).find? (fun d => isFile (join d))) with
      | some d => .ok (join d)
      | none => if raiseMissing then .error (.named "OSError" "File not found") else .ok []

theorem findsFromCaller : FindsFromCaller := by
  intro self stack ancestors isFile join raiseMissing
  unfold findDotenv
  rw [walkFramesFirst self stack]
  cases (stack.find? (usable self)).map (·.filename) with
  | none => rfl
  | some f => exact findUpNearest isFile join raiseMissing (ancestors f)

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

/-! ### Each edit: what it guarantees on any file, and that it works on a file of entries -/

/-- Every `name=value` a reader of `text` sees for names other than `key`, in order. -/
def pairsBut (key text : Str) : Env :=
  (parsePairs (universalNewlines text)).filter (fun p => !(p.1 == key))

/-- `_other_entries`, the check the patch makes, computes exactly that. -/
theorem otherEntries_eq (text key : Str) : otherEntries text key = pairsBut key text := by
  unfold otherEntries pairsBut parsePairs readBack
  induction parseStream (universalNewlines text) with
  | nil => rfl
  | cons b r ih =>
    rw [List.filterMap_cons, List.filterMap_cons]
    cases hk : b.key with
    | none => simpa using ih
    | some k =>
      cases h : (k == key)
      · simp only [Option.bind_some, h, Bool.false_eq_true, if_false, Option.map_some,
          List.filter_cons, Bool.not_false, if_true, ih]
      · simp only [Option.bind_some, h, if_true, Option.map_some, List.filter_cons, Bool.not_true,
          Bool.false_eq_true, if_false, ih]

theorem written_has_key {mode : Str} {exportOn : Bool} {raw key value out : Str} {m : QuoteMode}
    (hm : quoteModeOf mode = .ok m) (h : setKey mode exportOn raw key value = .ok out) :
    (parsePairs (universalNewlines out)).any (fun p => p.1 == key) = true := by
  obtain ⟨want, _, _, hr, _⟩ := setKey_ok hm h
  unfold readsAs readBack at hr
  split at hr
  · next b hb =>
    have hm := List.mem_of_getLast? hb
    rw [List.mem_filter] at hm
    rw [List.any_eq_true]
    refine ⟨(key, b.value), ?_, by simp⟩
    unfold parsePairs
    rw [List.mem_filterMap]
    refine ⟨b, hm.1, ?_⟩
    have : b.key = some key := by simpa using hm.2
    rw [this]; rfl
  · cases hr

/-- `set_key`, for every file, key and value: a success reads back and keeps every other
name's entries; a value that would be expanded on reading is refused; and if the file is a
file of entries, it succeeds and gives exactly the expected file. -/
def SetSound : Prop :=
  ∀ (raw key value : Str),
    (∀ (mode : Str) (exportOn : Bool) (out : Str) (m : QuoteMode),
      quoteModeOf mode = .ok m → setKey mode exportOn raw key value = .ok out →
      (quoted m value = true → ∀ (environ : Env),
        getKey environ (universalNewlines out) key = some value) ∧
      (parsePairs (universalNewlines out)).any (fun p => p.1 == key) = true ∧
      pairsBut key out = pairsBut key raw) ∧
    (∀ (mode : Str) (exportOn : Bool) (m : QuoteMode),
      quoteModeOf mode = .ok m → quoted m value = true →
      (parseVariables value).any isVar = true →
      ∃ e, setKey mode exportOn raw key value = .error e) ∧
    (∀ (nl bom : Str) (es : List Ent), LineEnding nl → Bom bom → (∀ e ∈ es, GoodEnt e) →
      raw = bom ++ render nl es → PlainKey key → (parseVariables value).any isVar = false →
      (lineOut .always false key value).any isSurrogate = false →
      setKey (cps "always") false raw key value = .ok (afterSet nl bom es key value))

theorem setRefusesVariables (mode : Str) (exportOn : Bool) (raw key value : Str) (m : QuoteMode)
    (hm : quoteModeOf mode = .ok m) (hq : quoted m value = true)
    (hv : (parseVariables value).any isVar = true) :
    ∃ e, setKey mode exportOn raw key value = .error e := by
  cases h : setKey mode exportOn raw key value with
  | error e => exact ⟨e, rfl⟩
  | ok out =>
    exfalso
    obtain ⟨want, hc, _⟩ := setKey_ok hm h
    have hv' : (parseVariables value).any
        (fun a => match a with | .var .. => true | _ => false) = true := by
      have e : (fun a : Atom => match a with | .var .. => true | _ => false) = isVar := by
        funext a; cases a <;> rfl
      rw [e]; exact hv
    unfold checkLine at hc
    split at hc
    · split at hc
      · cases hc
      · split at hc
        · cases hc
        · split at hc
          · cases hc
          · next h =>
            apply h
            rw [hq, Bool.true_and]
            exact hv'
    · cases hc

theorem setSound : SetSound := by
  intro raw key value
  refine ⟨fun mode exportOn out m hm h => ⟨fun hq environ => ?_,
      written_has_key hm h,
      by rw [← otherEntries_eq, ← otherEntries_eq]
         exact setKeepsOthers mode exportOn raw key value out m hm h⟩,
    fun mode exportOn m hm hq hv => setRefusesVariables mode exportOn raw key value m hm hq hv,
    fun nl bom es hnl hbom hg hr hk hv hs => hr ▸ editSet nl bom es key value hnl hbom hg hk hv hs⟩
  exact setThenGet environ mode m exportOn raw key value out hm hq h

/-- `unset_key`, for every file and key: a success keeps every other entry and reports `True`
exactly when the key was there; on a file of entries it succeeds and removes exactly it. -/
def UnsetSound : Prop :=
  ∀ (raw key : Str),
    (∀ (out : Str) (r : Option Bool), unsetKey (some raw) key = .ok (some out, r) →
      pairsBut key out = pairsBut key raw ∧
      (r = some true ↔ (parseStream raw).any (fun b => b.key == some key) = true) ∧
      (r = none → out = raw)) ∧
    (∀ (nl bom : Str) (es : List Ent), LineEnding nl → Bom bom → (∀ e ∈ es, PlainKey e.key) →
      raw = bom ++ render nl es →
      unsetKey (some raw) key =
        .ok (if es.any (fun e => e.key == key) then
          (some (bom ++ es.flatMap (fun e => if e.key == key then blankOf nl e else fullOf nl e)),
            some true)
        else (some raw, none)))

theorem unsetSound : UnsetSound := by
  intro raw key
  refine ⟨fun out r h => by
      rw [← otherEntries_eq, ← otherEntries_eq]; exact unsetKeepsOthers raw key out r h,
    fun nl bom es hnl hbom h hr => hr ▸ editUnset nl bom es key hnl hbom h⟩

/-- The parser, for every text: its originals concatenate to the input with correct line
numbers; and if the text is a file of entries, it gives exactly those entries. -/
def ParseSound : Prop :=
  ∀ (text : Str),
    ((parseStream text).flatMap (·.original) = removeBom text ∧
      ∀ (pre : List Binding) (b : Binding) (post : List Binding),
        parseStream text = pre ++ b :: post →
        b.line = 1 + countNewlines (pre.flatMap (·.original))) ∧
    (∀ (nl bom : Str) (es : List Ent), LineEnding nl → Bom bom → (∀ e ∈ es, PlainKey e.key) →
      text = bom ++ render nl es → (parseStream text).map core = es.map (expected nl))

theorem parseSound : ParseSound := by
  intro text
  exact ⟨parseLines text, fun nl bom es hnl hbom h ht => ht ▸ parsesEntries nl bom es hnl hbom h⟩

end Dotenv.Props
