import UserModels.Dotenv.Props

/-! Promises python-dotenv 1.2.4 breaks. Each witness has a reproducer in `bugs/`. -/

namespace Dotenv.Props

open Dotenv Dotenv.Parser PyLean

instance : DecidablePred PlainKey := fun k => by unfold PlainKey; infer_instance

/-! ### What `set_key` writes is not what is read back -/

/-- `SetGetPlain` without its `$` hypothesis. -/
def SetGetAnyDollar : Prop :=
  ∀ (environ : Env) (key value : Str), PlainKey key → 13 ∉ value →
    ∃ out, setKey (cps "always") false [] key value = .ok out ∧
      getKey environ (universalNewlines out) key = some value

theorem setGetAnyDollar_refuted : ¬SetGetAnyDollar := by
  intro h
  obtain ⟨out, ho, hg⟩ := h [(cps "a", some (cps "1"))] (cps "k") (cps "${a}") (by decide) (by decide)
  have : setKey (cps "always") false [] (cps "k") (cps "${a}") = .ok (cps "k='${a}'\n") := by rfl
  rw [this] at ho
  cases ho
  exact absurd hg (by decide)

/-- `SetGetPlain` without its carriage-return hypothesis. -/
def SetGetAnyCR : Prop :=
  ∀ (environ : Env) (key value : Str), PlainKey key → 36 ∉ value →
    ∃ out, setKey (cps "always") false [] key value = .ok out ∧
      getKey environ (universalNewlines out) key = some value

theorem setGetAnyCR_refuted : ¬SetGetAnyCR := by
  intro h
  obtain ⟨out, ho, hg⟩ := h [] (cps "k") (cps "a\rb") (by decide) (by decide)
  have : setKey (cps "always") false [] (cps "k") (cps "a\rb") = .ok (cps "k='a\rb'\n") := by rfl
  rw [this] at ho
  cases ho
  exact absurd hg (by decide)

/-- `SetGetPlain` for a file that already has content. -/
def SetThenGet : Prop :=
  ∀ (environ : Env) (raw key value : Str), PlainKey key → 36 ∉ value → 13 ∉ value →
    ∃ out, setKey (cps "always") false raw key value = .ok out ∧
      getKey environ (universalNewlines out) key = some value

theorem setThenGet_refuted : ¬SetThenGet := by
  intro h
  obtain ⟨out, ho, hg⟩ :=
    h [] (cps "a='abc\n") (cps "b") (cps "x") (by decide) (by decide) (by decide)
  have : setKey (cps "always") false (cps "a='abc\n") (cps "b") (cps "x")
      = .ok (cps "a='abc\nb='x'\n") := by rfl
  rw [this] at ho
  cases ho
  exact absurd hg (by decide)

/-- Every key `set_key` accepts can be read back. -/
def SetKeyReadable : Prop :=
  ∀ (environ : Env) (key value : Str), 36 ∉ value → 13 ∉ value → ∀ out,
    setKey (cps "always") false [] key value = .ok out →
      getKey environ (universalNewlines out) key = some value

theorem setKeyReadable_refuted : ¬SetKeyReadable := by
  intro h
  have := h [] (cps "a b") (cps "v") (by decide) (by decide) (cps "a b='v'\n") (by rfl)
  exact absurd this (by decide)

/-! ### `set_key` / `unset_key` change what they were not asked to -/

/-- Appending a new key keeps the existing text byte for byte. -/
def SetKeepsPrefix : Prop :=
  ∀ (raw key value out : Str), (∀ b ∈ parseStream (universalNewlines raw), b.key ≠ some key) →
    setKey (cps "always") false raw key value = .ok out → raw <+: out

theorem setKeepsPrefix_refuted : ¬SetKeepsPrefix := by
  intro h
  have := h (cps "a=1\r\n") (cps "c") (cps "3") (cps "a=1\nc='3'\n") (by decide) (by rfl)
  exact absurd this (by decide)

/-- Replacing the value of a key keeps the file's line count. -/
def SetKeepsLines : Prop :=
  ∀ (raw key value out : Str), PlainKey key → 10 ∉ value → 13 ∉ value → 13 ∉ raw →
    endsNl raw = true → (∃ b ∈ parseStream raw, b.key = some key) →
    setKey (cps "always") false raw key value = .ok out → out.count 10 = raw.count 10

theorem setKeepsLines_refuted : ¬SetKeepsLines := by
  intro h
  have := h (cps "a=1\n\nb=2\n") (cps "b") (cps "3") (cps "a=1\nb='3'\n")
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by rfl)
  exact absurd this (by decide)

/-- `unset_key` of an absent key, which reports failure, leaves the file as it was. -/
def UnsetFailedUnchanged : Prop :=
  ∀ (raw key : Str), 13 ∉ raw → (unsetKey (some raw) key).2 = none →
    (unsetKey (some raw) key).1 = some raw

theorem unsetFailedUnchanged_refuted : ¬UnsetFailedUnchanged := by
  intro h
  have := h (65279 :: cps "a=1\n") (cps "z") (by decide) (by decide)
  exact absurd this (by decide)

/-! ### Parser -/

/-- `export` is an ordinary key when a space precedes `=`. -/
def SpacedAssignment : Prop :=
  ∀ key : Str, PlainKey key → parsePairs (key ++ cps " = 1") = [(key, some (cps "1"))]

theorem spacedAssignment_refuted : ¬SpacedAssignment := by
  intro h
  have := h (cps "export") (by decide)
  exact absurd this (by decide)

/-- A parse-error binding starts at the offending statement, so the warned line is its line. -/
def ErrorLine : Prop :=
  ∀ text : Str, ∀ b ∈ parseStream text, b.error = true → b.original.head? ≠ some 10

theorem errorLine_refuted : ¬ErrorLine := by
  intro h
  have := h (cps "\n=") ⟨none, none, cps "\n=", 1, true⟩ (by decide) rfl
  exact this rfl

/-! ### Interpolation -/

/-- A nested default is unused when the outer variable is set. -/
def NestedDefault : Prop :=
  ∀ (env : Env) (v : Str), env.find (cps "A") = some (some v) →
    interpolate env (cps "${A:-${B}}") = v

theorem nestedDefault_refuted : ¬NestedDefault := by
  intro h
  have := h [(cps "A", some (cps "1"))] (cps "1") (by decide)
  exact absurd this (by decide)

/-- `${A:-d}` gives `d` when `A` is set to the empty string, as POSIX `:-` does. -/
def EmptyDefault : Prop :=
  ∀ (env : Env), env.find (cps "A") = some (some []) → interpolate env (cps "${A:-d}") = cps "d"

theorem emptyDefault_refuted : ¬EmptyDefault := by
  intro h
  have := h [(cps "A", some [])] (by decide)
  exact absurd this (by decide)

/-- A name declared without a value does not hide the environment's value. -/
def BareKeepsEnv : Prop :=
  ∀ (environ : Env) (z : Str), environ.find (cps "Z") = some (some z) →
    (dotenvValues true environ (cps "Z\ny=${Z}")).find (cps "y") = some (some z)

theorem bareKeepsEnv_refuted : ¬BareKeepsEnv := by
  intro h
  have := h [(cps "Z", some (cps "real"))] (cps "real") (by decide)
  exact absurd this (by decide)

/-! ### `load_dotenv` -/

/-- "True if at least one environment variable is set else False" (docstring). -/
def LoadTrueSets : Prop :=
  ∀ (environ : Env) (text : Str),
    (loadDotenv false true environ text).2 = .ok true →
    (loadDotenv false true environ text).1 ≠ environ

theorem loadTrueSets_refuted : ¬LoadTrueSets := by
  intro h
  exact h [] (cps "QQ") (by rfl) (by decide)

/-- Loading any file text returns. -/
def LoadReturns : Prop :=
  ∀ (environ : Env) (text : Str), ∃ b, (loadDotenv false true environ text).2 = .ok b

theorem loadReturns_refuted : ¬LoadReturns := by
  intro h
  obtain ⟨b, hb⟩ := h [] (cps "'a=b'=1\n")
  have : (loadDotenv false true [] (cps "'a=b'=1\n")).2
      = .error (.valueError "illegal environment variable name") := by rfl
  rw [this] at hb
  cases hb

/-! ### `dotenv list --format=export` and `get_cli_string` -/

/-- With harmless non-empty values, the export output is made of harmless characters only. -/
def ListKeysInert : Prop :=
  ∀ (text : Str),
    (∀ p ∈ dotenvValues true [] text, ∀ v, p.2 = some v →
      v ≠ [] ∧ v.all TextLibs.Shlex.safeChar = true) →
    (listOutput .export (dotenvValues true [] text)).all
      (fun c => TextLibs.Shlex.safeChar c || c == 32 || c == 10) = true

theorem listKeysInert_refuted : ¬ListKeysInert := by
  intro h
  have e : dotenvValues true [] (cps "x;y=1") = [(cps "x;y", some (cps "1"))] := by rfl
  have o : listOutput .export [(cps "x;y", some (cps "1"))] = cps "export x;y=1\n" := by
    have f : Env.find [(cps "x;y", some (cps "1"))] (cps "x;y") = some (some (cps "1")) := by
      rfl
    have l : listLine .export (cps "x;y") (cps "1") ++ [10] = cps "export x;y=1\n" := by rfl
    simp only [listOutput, List.map_cons, List.map_nil, List.mergeSort_singleton,
      List.flatMap_cons, List.flatMap_nil, List.append_nil, f, Option.getD_some, l]
  have := h (cps "x;y=1") (by
    rw [e]
    intro p hp v hv
    simp only [List.mem_singleton] at hp
    subst hp
    cases hv
    exact ⟨by decide, by decide⟩)
  rw [e, o] at this
  exact absurd this (by decide)

/-- A shell reads the string back as the arguments given. -/
def CliStringArgs : Prop :=
  ∀ value : Str,
    TextLibs.Shlex.split (getCliString none (some (cps "set")) (some (cps "k")) (some value) none)
      false true = .ok [cps "dotenv", cps "set", cps "k", value]

theorem cliStringArgs_refuted : ¬CliStringArgs := by
  intro h
  have h1 := h []
  have e : getCliString none (some (cps "set")) (some (cps "k")) (some []) none
      = cps "dotenv set k" := by rfl
  have e2 : TextLibs.Shlex.split (cps "dotenv set k") false true
      = .ok [cps "dotenv", cps "set", cps "k"] := by
    simp [TextLibs.Shlex.split, TextLibs.Shlex.splitCfg, TextLibs.Shlex.defaults,
      TextLibs.Shlex.wordcharsOf, TextLibs.Shlex.lexAll, TextLibs.Shlex.getToken,
      TextLibs.Shlex.readToken, TextLibs.Shlex.step, TextLibs.Shlex.finish,
      TextLibs.Shlex.Src.read1, TextLibs.Shlex.eofOf, TextLibs.Shlex.toCps, cps]
  rw [e, e2] at h1
  injection h1 with h2
  exact absurd h2 (by decide)

/-- The same promise for non-empty values, where quoting is what fails. -/
def CliStringQuoting : Prop :=
  ∀ value : Str, value ≠ [] →
    TextLibs.Shlex.split (getCliString none (some (cps "set")) (some (cps "k")) (some value) none)
      false true = .ok [cps "dotenv", cps "set", cps "k", value]

theorem cliStringQuoting_refuted : ¬CliStringQuoting := by
  intro h
  have h1 := h (cps "a\\b") (by decide)
  have e : getCliString none (some (cps "set")) (some (cps "k")) (some (cps "a\\b")) none
      = cps "dotenv set k a\\b" := by rfl
  have e2 : TextLibs.Shlex.split (cps "dotenv set k a\\b") false true
      = .ok [cps "dotenv", cps "set", cps "k", cps "ab"] := by
    simp [TextLibs.Shlex.split, TextLibs.Shlex.splitCfg, TextLibs.Shlex.defaults,
      TextLibs.Shlex.wordcharsOf, TextLibs.Shlex.lexAll, TextLibs.Shlex.getToken,
      TextLibs.Shlex.readToken, TextLibs.Shlex.step, TextLibs.Shlex.finish,
      TextLibs.Shlex.Src.read1, TextLibs.Shlex.eofOf, TextLibs.Shlex.toCps, cps]
  rw [e, e2] at h1
  injection h1 with h2
  exact absurd h2 (by decide)

/-! ### `rewrite` -/

/-- A `rewrite` that raises leaves no temporary file behind. -/
def NoTempLeft : Prop :=
  ∀ (r : FsRun) (old new : Str), (rewriteRun r old new).exc ≠ none →
    (rewriteRun r old new).tempLeft = false

theorem noTempLeft_refuted : ¬NoTempLeft := by
  intro h
  have := h ⟨none, none, true, none, none, some (.named "OSError" "File too large"), none, none⟩
    [] [] (by decide)
  exact absurd this (by decide)

/-! ### `find_dotenv` -/

/-- The frame walk never runs off the stack. -/
def FindNoAssert : Prop :=
  ∀ (self : Str) (stack : List Frame), (∃ f ∈ stack, f.filename = self) →
    walkFrames self stack ≠ .error (.assertionError "")

theorem findNoAssert_refuted : ¬FindNoAssert := by
  intro h
  exact h (cps "main.py") [⟨cps "main.py", true⟩, ⟨cps "<frozen runpy>", false⟩]
    ⟨_, List.mem_cons_self, rfl⟩ (by rfl)

end Dotenv.Props
