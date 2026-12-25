import UserModels.Dotenv.Variables
import PyLean.UnicodeObj.TextCase

/-!
Mirror of `src/dotenv/main.py` after `python-dotenv.patch`.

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

/-- The loop of `set_as_environment_variables`. Every `ValueError` (which includes
`UnicodeEncodeError`) is caught and the entry skipped; `loaded` is what is returned. -/
def setLoop (override : Bool) : Env → Env → Bool → Env × Bool
  | environ, [], loaded => (environ, loaded)
  | environ, (k, v) :: rest, loaded =>
    if k.any unencodable then setLoop override environ rest loaded
    else if (environ.find k).isSome && !override then
      setLoop override environ rest (loaded || v.isSome)
    else
      match v with
      | none => setLoop override environ rest loaded
      | some v =>
        match putenvError k v with
        | some _ => setLoop override environ rest loaded
        | none => setLoop override (dictSet environ k (some v)) rest true

/-- `set_as_environment_variables`: new environment and result. -/
def setAsEnv (override : Bool) (environ d : Env) : Env × Py Bool :=
  ((setLoop override environ d false).1, .ok (setLoop override environ d false).2)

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

/-- `_quote_value`: double quotes for a value with a carriage return. -/
def quoteValue (v : Str) : Str :=
  if v.contains 13 then
    34 :: ((v.flatMap fun c => if c == 92 then [92, 92] else [c]).flatMap
        (fun c => if c == 34 then [92, 34] else [c])).flatMap
      (fun c => if c == 13 then [92, 114] else [c]) ++ [34]
  else 39 :: escapeValue v ++ [39]

def quoted (mode : QuoteMode) (v : Str) : Bool :=
  mode == .always || (mode == .auto && !UnicodeObj.unicodeIsAlnum v)

def valueOut (mode : QuoteMode) (v : Str) : Str :=
  if quoted mode v then quoteValue v else v

/-- `line_out`, without its line ending. -/
def lineOut (mode : QuoteMode) (exportOn : Bool) (k v : Str) : Str :=
  (if exportOn then cps "export " else []) ++ k ++ 61 :: valueOut mode v

/-- `_read_back`: parse the way reading from a file would. -/
def readBack (text : Str) : List Binding := parseStream (universalNewlines text)

/-- `s.endswith("\n")`. -/
def endsNl (s : Str) : Bool := s.getLast? == some 10

/-- `s.endswith(("\n", "\r"))`. -/
def endsEol (s : Str) : Bool := endsNl s || s.getLast? == some 13

/-- `s.endswith("\r\n")`. -/
def endsCRLF (s : Str) : Bool := [13, 10].isSuffixOf s

/-- `_leading_blank`. -/
def leadingBlank (s : Str) : Str :=
  ((s.takeWhile isSpace).reverse.dropWhile (fun c => !isNl c)).reverse

/-- `_statement_line`. -/
def warnLine (b : Binding) : Nat := b.line + countNewlines (leadingBlank b.original)

def bomOf (s : Str) : Str := if s.head? == some 65279 then [65279] else []

def newlineOf (bs : List Binding) : Str :=
  if bs.any (fun b => endsCRLF b.original) then [13, 10] else [10]

structure Scan where
  out : Str
  replaced : Bool
  missingNewline : Bool
  deriving Repr, DecidableEq

/-- One iteration of the loop of `set_key`. -/
def setStep (key line nl : Str) (s : Scan) (b : Binding) : Scan :=
  if b.key == some key then ⟨s.out ++ (leadingBlank b.original ++ line ++ nl), true, false⟩
  else { s with out := s.out ++ b.original, missingNewline := !endsEol b.original }

/-- `content`: what `set_key` writes when the old file text is `source`. -/
def setText (key line source : Str) : Str :=
  let bs := parseStream source
  let nl := newlineOf bs
  let s := bs.foldl (setStep key line nl) ⟨bomOf source, false, false⟩
  if s.replaced then s.out
  else s.out ++ (if s.missingNewline then nl else []) ++ (line ++ nl)

/-- `len(written) != 1 or written[0].error or written[0].key != key_to_set`, and for a
quoted value the two checks that follow. Returns the value that will be read. -/
def checkLine (quote : Bool) (key value line : Str) : Py (Option Str) :=
  match readBack (line ++ [10]) with
  | [b] =>
    if b.error || !(b.key == some key) then .error (.valueError "~Cannot write an entry")
    else if quote && !(b.value == some value) then .error (.valueError "~Value cannot be written")
    else if quote && (parseVariables value).any (fun a => match a with | .var .. => true | _ => false)
    then .error (.valueError "~Value contains a variable")
    else .ok b.value
  | _ => .error (.valueError "~Cannot write an entry")

/-- The `found` test: the last binding of the key in the new text reads as `want`. -/
def readsAs (key : Str) (want : Option Str) (content : Str) : Bool :=
  match ((readBack content).filter (fun b => b.key == some key)).getLast? with
  | some b => b.value == want
  | none => false

/-- `_other_entries`: every entry for a name other than `key`, in order. -/
def otherEntries (text key : Str) : Env :=
  (readBack text).filterMap fun b =>
    b.key.bind fun k => if k == key then none else some (k, b.value)

/-- `set_key` on an existing or absent (`[]`) file with raw text `raw`: the new text.
An error leaves the file unchanged (`rewrite`). -/
def setKey (mode : Str) (exportOn : Bool) (raw key value : Str) : Py Str := do
  let m ← quoteModeOf mode
  let line := lineOut m exportOn key value
  let want ← checkLine (quoted m value) key value line
  let content := setText key line raw
  if !readsAs key want content || otherEntries content key != otherEntries raw key then
    .error (.valueError "~file is malformed")
  else if line.any isSurrogate then .error (.named "UnicodeEncodeError" "~")
  else .ok content

/-- What `unset_key` writes when the key is there. -/
def unsetText (key raw : Str) : Str :=
  bomOf raw ++ (parseStream raw).flatMap fun b =>
    if b.key == some key then leadingBlank b.original else b.original

/-- `unset_key`. `raw = none` is a missing file. Returns the file afterwards and the
first element of the result tuple; an error leaves the file unchanged. -/
def unsetKey (raw : Option Str) (key : Str) : Py (Option Str × Option Bool) :=
  match raw with
  | none => .ok (none, none)
  | some raw =>
    if !(parseStream raw).any (fun b => b.key == some key) then .ok (some raw, none)
    else if otherEntries (unsetText key raw) key != otherEntries raw key then
      .error (.valueError "~file is malformed")
    else .ok (some (unsetText key raw), some true)

/-- Outcomes of the file operations of `rewrite`. `regular` is `S_ISREG` of the
`lstat` result; `close` is the flush and close done on leaving `with temp_file`. -/
structure FsRun where
  openSource : Option PyExc
  lstat : Option PyExc
  regular : Bool
  mkTemp : Option PyExc
  body : Option PyExc
  close : Option PyExc
  chmod : Option PyExc
  replace : Option PyExc
  /-- `_discard_temp_file` cannot delete the file; it logs and returns. -/
  discardFails : Bool

structure RewriteResult (α : Type) where
  content : α
  exc : Option PyExc
  tempLeft : Bool
  deriving Repr, DecidableEq

/-- `rewrite`. One handler covers everything after the temporary file is made.  -/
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
      match r.close.or r.body with
      | some e => ⟨old, some e, r.discardFails⟩
      | none =>
        match (if hasMode then r.chmod else none) with
        | some e => ⟨old, some e, r.discardFails⟩
        | none =>
          match r.replace with
          | some e => ⟨old, some e, r.discardFails⟩
          | none => ⟨new, none, false⟩

/-! ### `find_dotenv` -/

structure Frame where
  filename : Str
  onDisk : Bool
  deriving Repr, DecidableEq

/-- The frame walk of `find_dotenv`: the first eligible frame, or `none` when the stack
runs out. -/
def walkFrames (self : Str) : List Frame → Option Str
  | [] => none
  | f :: back =>
    if f.filename == self || !f.onDisk then walkFrames self back
    else some f.filename

/-- `_walk_to_root` over the ancestors of the start directory (the directory
itself first, the root last), then `find_dotenv`'s loop, main.py:420-428. -/
def findUp (isFileOrFifo : Str → Bool) (join : Str → Str) (raiseMissing : Bool) :
    List Str → Py Str
  | [] => if raiseMissing then .error (.named "OSError" "File not found") else .ok []
  | d :: ds =>
    if isFileOrFifo (join d) then .ok (join d)
    else findUp isFileOrFifo join raiseMissing ds

/-- `find_dotenv` when it searches from the calling file. `ancestors` is `_walk_to_root`
of that file's directory. With no such file it gives up instead of searching anywhere. -/
def findDotenv (self : Str) (stack : List Frame) (ancestors : Str → List Str)
    (isFileOrFifo : Str → Bool) (join : Str → Str) (raiseMissing : Bool) : Py Str :=
  match walkFrames self stack with
  | none => if raiseMissing then .error (.named "OSError" "File not found") else .ok []
  | some f => findUp isFileOrFifo join raiseMissing (ancestors f)

end Dotenv
