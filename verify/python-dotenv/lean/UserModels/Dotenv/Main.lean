import UserModels.Dotenv.Variables
import PyLean.UnicodeObj.TextCase

/-!
Mirror of `src/dotenv/main.py` (python-dotenv 1.2.4).

File system effects are explicit arguments: each operation that can raise is an
outcome given to the model, so failure paths are part of it.
-/

namespace Dotenv

open Dotenv.Parser PyLean

/-- Universal-newline decoding done by `open(path)` in text mode, main.py:67, :171:
`\r\n` and a lone `\r` become `\n`. -/
def universalNewlines : Str → Str
  | 13 :: 10 :: r => 10 :: universalNewlines r
  | 13 :: r => 10 :: universalNewlines r
  | c :: r => c :: universalNewlines r
  | [] => []

/-- `_load_dotenv_disabled`, main.py:22-29. `var` is `os.environ.get("PYTHON_DOTENV_DISABLED")`. -/
def loadDisabled (var : Option Str) : Py Bool :=
  match var with
  | none => .ok false
  | some v => do
    let f ← UnicodeObj.unicodeCasefold v
    .ok ([cps "1", cps "true", cps "t", cps "yes", cps "y"].contains f)

/-- `DotEnv.parse`, main.py:95-99. -/
def parsePairs (text : Str) : Env :=
  (parseStream text).filterMap fun b => b.key.map (·, b.value)

/-- `DotEnv.dict`, main.py:79-93. -/
def dotenvDict (interpolateOn override : Bool) (environ : Env) (text : Str) : Env :=
  if interpolateOn then dictOf (resolveVariables override environ (parsePairs text))
  else dictOf (parsePairs text)

/-- `dotenv_values`, main.py:482-517, on the decoded text. -/
def dotenvValues (interpolateOn : Bool) (environ : Env) (text : Str) : Env :=
  dotenvDict interpolateOn true environ text

/-- `DotEnv.get` (main.py:116-126) as reached from `get_key` (:129-139). -/
def getKey (environ : Env) (text key : Str) : Option Str :=
  ((dotenvDict true true environ text).find key).getD none

/-- A lone surrogate, which a UTF-8 encoder rejects. -/
def isSurrogate (c : Nat) : Bool := 0xD800 ≤ c && c ≤ 0xDFFF

/-- What `os.environ`'s `surrogateescape` encoding rejects: a lone surrogate outside
U+DC80..U+DCFF. -/
def unencodable (c : Nat) : Bool := isSurrogate c && !(0xDC80 ≤ c && c ≤ 0xDCFF)

def encodeError : PyExc := .named "UnicodeEncodeError" "~"

/-- What `os.environ[k] = v` raises once `k` is known to encode (`os._Environ.__setitem__`
→ `posix.putenv`): the value is encoded, then NUL, then `=` in the name. -/
def putenvError (k v : Str) : Option PyExc :=
  if v.any unencodable then some encodeError
  else if k.contains 0 || v.contains 0 then some (.valueError "embedded null byte")
  else if k.isEmpty || k.contains 61 then some (.valueError "illegal environment variable name")
  else none

/-- The loop of `set_as_environment_variables`, main.py:108-113. `k in os.environ`
(:109) encodes the name, so it raises even for a name without a value. The result
keeps the environment as it was when an exception escaped. -/
def setLoop (override : Bool) : Env → Env → Env × Option PyExc
  | environ, [] => (environ, none)
  | environ, (k, v) :: rest =>
    if k.any unencodable then (environ, some encodeError)
    else if (environ.find k).isSome && !override then setLoop override environ rest
    else
      match v with
      | none => setLoop override environ rest
      | some v =>
        match putenvError k v with
        | some e => (environ, some e)
        | none => setLoop override (dictSet environ k (some v)) rest

/-- `set_as_environment_variables`, main.py:101-114: new environment and result. -/
def setAsEnv (override : Bool) (environ d : Env) : Env × Py Bool :=
  if d.isEmpty then (environ, .ok false)
  else
    match setLoop override environ d with
    | (env', none) => (env', .ok true)
    | (env', some e) => (env', .error e)

/-- `load_dotenv`, main.py:431-479, once the text to parse is known. -/
def loadDotenv (override interpolateOn : Bool) (environ : Env) (text : Str) :
    Env × Py Bool :=
  match loadDisabled ((environ.find (cps "PYTHON_DOTENV_DISABLED")).getD none) with
  | .error e => (environ, .error e)
  | .ok true => (environ, .ok false)
  | .ok false => setAsEnv override environ (dotenvDict interpolateOn override environ text)

/-! ### `rewrite`, `set_key`, `unset_key` -/

inductive QuoteMode where
  | always | auto | never
  deriving Repr, DecidableEq

/-- `quote_mode` validation, main.py:246-247. -/
def quoteModeOf (s : Str) : Py QuoteMode :=
  if s == cps "always" then .ok .always
  else if s == cps "auto" then .ok .auto
  else if s == cps "never" then .ok .never
  else .error (.valueError "~Unknown quote_mode: ")

/-- `value.replace("\\", "\\\\").replace("'", "\\'")`, main.py:258. -/
def escapeValue (v : Str) : Str :=
  (v.flatMap fun c => if c == 92 then [92, 92] else [c]).flatMap
    fun c => if c == 39 then [92, 39] else [c]

/-- main.py:249-261. -/
def valueOut (mode : QuoteMode) (v : Str) : Str :=
  let quote := mode == .always || (mode == .auto && !UnicodeObj.unicodeIsAlnum v)
  if quote then 39 :: escapeValue v ++ [39] else v

/-- main.py:262-265. -/
def lineOut (mode : QuoteMode) (exportOn : Bool) (k v : Str) : Str :=
  (if exportOn then cps "export " else []) ++ k ++ 61 :: valueOut mode v ++ [10]

/-- `s.endswith("\n")`. -/
def endsNl (s : Str) : Bool := s.getLast? == some 10

structure Scan where
  out : Str
  replaced : Bool
  missingNewline : Bool
  deriving Repr, DecidableEq

/-- One iteration of the loop of `set_key`, main.py:273-279. -/
def setStep (key line : Str) (s : Scan) (b : Binding) : Scan :=
  if b.key == some key then { s with out := s.out ++ line, replaced := true }
  else { s with out := s.out ++ b.original, missingNewline := !endsNl b.original }

/-- The body of `set_key`'s `with rewrite(...)`, main.py:271-283: what is written
to the new file when the old one decodes to `source`. -/
def setText (key line source : Str) : Str :=
  let s := (parseStream source).foldl (setStep key line) ⟨[], false, false⟩
  if s.replaced then s.out
  else s.out ++ (if s.missingNewline then [10] else []) ++ line

/-- `set_key`, main.py:224-285, on an existing or absent (`[]`) file whose raw
text is `raw`: the new file text. -/
def setKey (mode : Str) (exportOn : Bool) (raw key value : Str) : Py Str := do
  let m ← quoteModeOf mode
  if (lineOut m exportOn key value).any isSurrogate then
    .error (.named "UnicodeEncodeError" "~")
  else .ok (setText key (lineOut m exportOn key value) (universalNewlines raw))

/-- One iteration of the loop of `unset_key`, main.py:318-322. -/
def unsetStep (key : Str) (s : Str × Bool) (b : Binding) : Str × Bool :=
  if b.key == some key then (s.1, true) else (s.1 ++ b.original, s.2)

/-- `unset_key`, main.py:288-330. `raw = none` is a missing file. Returns the
file afterwards and the first element of the result tuple. -/
def unsetKey (raw : Option Str) (key : Str) : Option Str × Option Bool :=
  match raw with
  | none => (none, none)
  | some raw =>
    let (out, removed) :=
      (parseStream (universalNewlines raw)).foldl (unsetStep key) ([], false)
    (some out, if removed then some true else none)

/-- Outcomes of the file operations of `rewrite`, main.py:162-221. `regular` is
`S_ISREG` of the `lstat` result (:176); `close` is the flush and close done on
leaving `with temp_file` (:200). -/
structure FsRun where
  openSource : Option PyExc
  lstat : Option PyExc
  regular : Bool
  mkTemp : Option PyExc
  body : Option PyExc
  close : Option PyExc
  chmod : Option PyExc
  replace : Option PyExc

structure RewriteResult (α : Type) where
  content : α
  exc : Option PyExc
  tempLeft : Bool
  deriving Repr, DecidableEq

/-- `rewrite`. `FileNotFoundError` from `open`/`lstat` (:182) continues with an empty
source and no mode. An exception from `close` leaves the `with` statement before the
`error` test at :210, so the temporary file is not discarded. A failing
`_discard_temp_file` is not modelled. -/
def rewriteRun {α : Type} (r : FsRun) (old new : α) : RewriteResult α :=
  let opened : Option PyExc :=
    match r.openSource with
    | some e => some e
    | none => r.lstat
  match opened.filter (·.className != "FileNotFoundError") with
  | some e => ⟨old, some e, false⟩
  | none =>
    let hasMode := opened.isNone && r.regular
    match r.mkTemp with
    | some e => ⟨old, some e, false⟩
    | none =>
      match r.close with
      | some e => ⟨old, some e, true⟩
      | none =>
        match r.body with
        | some e => ⟨old, some e, false⟩
        | none =>
          match (if hasMode then r.chmod else none) with
          | some e => ⟨old, some e, false⟩
          | none =>
            match r.replace with
            | some e => ⟨old, some e, false⟩
            | none => ⟨new, none, false⟩

/-! ### `find_dotenv` -/

structure Frame where
  filename : Str
  onDisk : Bool
  deriving Repr, DecidableEq

/-- The frame walk of `find_dotenv`, main.py:409-416: `stack` is the current
frame followed by its `f_back` chain. The `assert` fails if the chain ends. -/
def walkFrames (self : Str) : List Frame → Py Str
  | [] => .error (.assertionError "")
  | f :: back =>
    if f.filename == self || !f.onDisk then walkFrames self back
    else .ok f.filename

/-- `_walk_to_root` over the ancestors of the start directory (the directory
itself first, the root last), then `find_dotenv`'s loop, main.py:420-428. -/
def findUp (isFileOrFifo : Str → Bool) (join : Str → Str) (raiseMissing : Bool) :
    List Str → Py Str
  | [] => if raiseMissing then .error (.named "OSError" "File not found") else .ok []
  | d :: ds =>
    if isFileOrFifo (join d) then .ok (join d)
    else findUp isFileOrFifo join raiseMissing ds

end Dotenv
