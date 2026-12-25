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

/-- `dotenv run` reaches the command, and every entry the OS can take is in its
environment unless the name exists and `--no-override` is given. -/
def RunLoads : Prop :=
  ∀ (override : Bool) (environ d : Env),
    (∀ p ∈ environ, execveError p.1 (p.2.getD []) = none) →
    (∀ p ∈ d, p.1 ≠ []) → (d.map (·.1)).Nodup →
    ∃ child, runEnv override environ d = .ok child ∧
      ∀ k v, (k, some v) ∈ d → canExec k v = true →
        (override = true ∨ environ.find k = none) → child.find k = some (some v)

theorem runLoads : RunLoads := by
  intro override environ d he hd hnd
  refine ⟨_, runReturns override environ d he hd, fun k v hm hc hk => ?_⟩
  unfold childEnv
  apply fold_find_mem
  · exact hnd.sublist (List.filter_sublist.map _)
  · rw [List.mem_filter]
    refine ⟨hm, ?_⟩
    have : (override || (environ.find k).isNone) = true := by
      rcases hk with hk | hk <;> simp [hk]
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

end Dotenv.Props
