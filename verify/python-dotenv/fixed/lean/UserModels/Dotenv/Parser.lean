import PyLean.Core
import PyLean.UnicodeObj.Ctype

/-!
Mirror of `src/dotenv/parser.py` after `python-dotenv.patch` (base commit 4fbc6ff).

A `str` is a list of code points. `Reader` keeps the unread suffix; each
`read_regex` returns the matched chunk so that `Position.advance` (which counts
newlines chunk by chunk, :62-64) and `get_marked` (:83-87) can be mirrored.

Each regex is written as the deterministic matcher that Python's backtracking
engine reduces to on that pattern. The differential test is what checks this.
-/

namespace Dotenv.Parser

abbrev Str := List Nat

def cps (s : String) : Str := s.toList.map Char.toNat

/-- `\s` in a `str` pattern is `Py_UNICODE_ISSPACE`. -/
def isSpace (c : Nat) : Bool := PyLean.UnicodeObj.isSpace c
def isNl (c : Nat) : Bool := c == 10 || c == 13
/-- `[^\S\r\n]`, parser.py:20. -/
def isHSpace (c : Nat) : Bool := isSpace c && !isNl c

/-- A regex match: the text consumed and the text left. -/
structure M where
  chunk : Str
  rest : Str
  deriving Repr, DecidableEq

/-- `\r\n|\n|\r`, the alternation used by `_newline`, parser.py:18. -/
def matchNewline : Str → Option M
  | 13 :: 10 :: r => some ⟨[13, 10], r⟩
  | 10 :: r => some ⟨[10], r⟩
  | 13 :: r => some ⟨[13], r⟩
  | _ => none

/-- `len(re.findall(_newline, s))`, parser.py:64. -/
def countNewlines : Str → Nat
  | 13 :: 10 :: r => countNewlines r + 1
  | 10 :: r => countNewlines r + 1
  | 13 :: r => countNewlines r + 1
  | _ :: r => countNewlines r
  | [] => 0

def starM (p : Nat → Bool) (s : Str) : M := ⟨s.takeWhile p, s.dropWhile p⟩

/-- `_multiline_whitespace = \s*`, parser.py:19. -/
def reMultilineWs (s : Str) : M := starM isSpace s
/-- `_whitespace = [^\S\r\n]*`, parser.py:20. -/
def reWs (s : Str) : M := starM isHSpace s

def exportWord : Str := [101, 120, 112, 111, 114, 116]

/-- `_export = (?:export(?![^\S\r\n]*=)[^\S\r\n]+)?`. -/
def reExport (s : Str) : M :=
  if exportWord.isPrefixOf s then
    let after := s.drop 6
    let sp := after.takeWhile isHSpace
    if sp.isEmpty || (after.dropWhile isHSpace).head? == some 61 then ⟨[], s⟩
    else ⟨exportWord ++ sp, after.dropWhile isHSpace⟩
  else ⟨[], s⟩

/-- `_single_quoted_key = '([^']+)'`, parser.py:22. Returns the match and group 1. -/
def reSingleKey : Str → Option (M × Str)
  | 39 :: r =>
    let k := r.takeWhile (· != 39)
    match r.dropWhile (· != 39) with
    | 39 :: r' => if k.isEmpty then none else some (⟨39 :: k ++ [39], r'⟩, k)
    | _ => none
  | _ => none

/-- `[^=\#\s]`, parser.py:23. -/
def isKeyChar (c : Nat) : Bool := !(c == 61 || c == 35 || isSpace c)

/-- `_unquoted_key = ([^=\#\s]+)`, parser.py:23. -/
def reUnquotedKey (s : Str) : Option (M × Str) :=
  let k := s.takeWhile isKeyChar
  if k.isEmpty then none else some (⟨k, s.dropWhile isKeyChar⟩, k)

/-- `_equal_sign = (=[^\S\r\n]*)`, parser.py:24. -/
def reEqual : Str → Option M
  | 61 :: r => some ⟨61 :: r.takeWhile isHSpace, r.dropWhile isHSpace⟩
  | _ => none

/-- The body `(?:\\.|[^q\\])*q` of `_single_quoted_value` / `_double_quoted_value`
(parser.py:27-28, `re.DOTALL`): group 1 and the text after the closing quote. -/
def quotedBody (q : Nat) : Str → Option (Str × Str)
  | [] => none
  | [c] => if c == q then some ([], []) else none
  | c :: d :: r =>
    if c == q then some ([], d :: r)
    else if c == 92 then (quotedBody q r).map fun (b, t) => (c :: d :: b, t)
    else (quotedBody q (d :: r)).map fun (b, t) => (c :: b, t)

def reQuotedValue (q : Nat) : Str → Option (M × Str)
  | c :: r =>
    if c == q then
      (quotedBody q r).map fun (b, t) => (⟨q :: b ++ [q], t⟩, b)
    else none
  | [] => none

/-- `_unquoted_value = ([^\r\n]*)`, parser.py:29. -/
def reUnquotedValue (s : Str) : M := starM (fun c => !isNl c) s

/-- `_comment = (?:[^\S\r\n]*#[^\r\n]*)?`, parser.py:30. -/
def reComment (s : Str) : M :=
  match s.dropWhile isHSpace with
  | 35 :: r =>
    ⟨s.takeWhile isHSpace ++ 35 :: r.takeWhile (fun c => !isNl c), r.dropWhile (fun c => !isNl c)⟩
  | _ => ⟨[], s⟩

/-- `_end_of_line = [^\S\r\n]*(?:\r\n|\n|\r|$)`, parser.py:31. -/
def reEndOfLine (s : Str) : Option M :=
  let sp := s.takeWhile isHSpace
  let r := s.dropWhile isHSpace
  match matchNewline r with
  | some m => some ⟨sp ++ m.chunk, m.rest⟩
  | none => if r.isEmpty then some ⟨sp, []⟩ else none

/-- `_rest_of_line = [^\r\n]*(?:\r\n|\n|\r)?`, parser.py:32. -/
def reRestOfLine (s : Str) : M :=
  let a := s.takeWhile (fun c => !isNl c)
  let r := s.dropWhile (fun c => !isNl c)
  match matchNewline r with
  | some m => ⟨a ++ m.chunk, m.rest⟩
  | none => ⟨a, r⟩

/-- `decode_match` on one two-character escape, parser.py:108-109:
`codecs.decode(m, "unicode-escape")`. -/
def decodeEscape (c : Nat) : Nat :=
  if c == 97 then 7 else if c == 98 then 8 else if c == 102 then 12
  else if c == 110 then 10 else if c == 114 then 13 else if c == 116 then 9
  else if c == 118 then 11 else c

/-- The characters allowed after the backslash, parser.py:33-34. -/
def doubleEsc (c : Nat) : Bool :=
  c == 92 || c == 39 || c == 34 || c == 97 || c == 98 || c == 102 || c == 110 ||
    c == 114 || c == 116 || c == 118
def singleEsc (c : Nat) : Bool := c == 92 || c == 39

/-- `decode_escapes`, parser.py:107-111: `regex.sub`, left to right, non-overlapping. -/
def decodeEscapes (p : Nat → Bool) : Str → Str
  | [] => []
  | [c] => [c]
  | c :: d :: r =>
    if c == 92 && p d then decodeEscape d :: decodeEscapes p r
    else c :: decodeEscapes p (d :: r)

/-- `str.rstrip()`. -/
def rstrip (s : Str) : Str := (s.reverse.dropWhile isSpace).reverse

/-- `re.sub(r"\s+#.*", "", part)`, parser.py:127: `part` holds no newline, so
the first whitespace run followed by `#` removes everything from its start. -/
def cutComment : Str → Str
  | [] => []
  | c :: r =>
    if isSpace c && ((c :: r).dropWhile isSpace).head? == some 35 then []
    else c :: cutComment r

/-- `parse_unquoted_value`, parser.py:125-127. -/
def parseUnquotedValue (s : Str) : Str × M :=
  let m := reUnquotedValue s
  (rstrip (cutComment m.chunk), m)

/-- `parse_value`, parser.py:130-141. `none` is the `Error` raised by `read_regex`. -/
def parseValue (s : Str) : Option (Str × M) :=
  match s with
  | [] => some ([], ⟨[], s⟩)
  | c :: _ =>
    if c == 39 then (reQuotedValue 39 s).map fun (m, g) => (decodeEscapes singleEsc g, m)
    else if c == 34 then (reQuotedValue 34 s).map fun (m, g) => (decodeEscapes doubleEsc g, m)
    else if isNl c then some ([], ⟨[], s⟩)
    else some (parseUnquotedValue s)

/-- `parse_key`, parser.py:114-122. `none` is `Error`; `some (none, _)` is a comment line. -/
def parseKey (s : Str) : Option (Option Str × M) :=
  if s.head? == some 35 then some (none, ⟨[], s⟩)
  else if s.head? == some 39 then (reSingleKey s).map fun (m, g) => (some g, m)
  else (reUnquotedKey s).map fun (m, g) => (some g, m)

structure Binding where
  key : Option Str
  value : Option Str
  original : Str
  line : Nat
  error : Bool
  deriving Repr, DecidableEq

/-- Reader state: unread text and `Position.line`. -/
structure St where
  rest : Str
  line : Nat
  deriving Repr, DecidableEq

/-- `Reader.read_regex` + `Position.advance`, parser.py:99-104, :62-64.
`acc` collects the text read since `set_mark`. -/
def adv (st : St) (acc : Str) (m : M) : St × Str :=
  (⟨m.rest, st.line + countNewlines m.chunk⟩, acc ++ m.chunk)

/-- The `except Error` arm of `parse_binding`, parser.py:178-185. -/
def recover (mark : Nat) (st : St) (acc : Str) : Binding × St :=
  let (st', acc') := adv st acc (reRestOfLine st.rest)
  (⟨none, none, acc', mark, true⟩, st')

/-- parser.py:170-177: `_comment`, `_end_of_line`, and the successful `Binding`. -/
def finish (mark : Nat) (st : St) (acc : Str) (key value : Option Str) : Binding × St :=
  let (st1, acc1) := adv st acc (reComment st.rest)
  match reEndOfLine st1.rest with
  | none => recover mark st1 acc1
  | some m =>
    let (st2, acc2) := adv st1 acc1 m
    (⟨key, value, acc2, mark, false⟩, st2)

/-- `parse_binding`, parser.py:144-185. -/
def parseBinding (st0 : St) : Binding × St :=
  let mark := st0.line
  let (st1, a1) := adv st0 [] (reMultilineWs st0.rest)
  if st1.rest.isEmpty then (⟨none, none, a1, mark, false⟩, st1)
  else
    let (st2, a2) := adv st1 a1 (reExport st1.rest)
    match parseKey st2.rest with
    | none => recover mark st2 a2
    | some (key, mk) =>
      let (st3, a3) := adv st2 a2 mk
      let (st4, a4) := adv st3 a3 (reWs st3.rest)
      match reEqual st4.rest with
      | none => finish mark st4 a4 key none
      | some me =>
        let (st5, a5) := adv st4 a4 me
        if me.chunk.length > 1 && st5.rest.head? == some 35 then
          finish mark st5 a5 key (some [])
        else
          match parseValue st5.rest with
          | none => recover mark st5 a5
          | some (v, mv) =>
            let (st6, a6) := adv st5 a5 mv
            finish mark st6 a6 key (some v)

/-- `while reader.has_next(): yield parse_binding(reader)`, parser.py:189-191. -/
def parseLoop : Nat → St → List Binding
  | 0, _ => []
  | fuel + 1, st =>
    if st.rest.isEmpty then []
    else
      let (b, st') := parseBinding st
      b :: parseLoop fuel st'

/-- `str.removeprefix("\ufeff")`, parser.py:73. -/
def removeBom : Str → Str
  | 65279 :: r => r
  | s => s

/-- `parse_stream`, parser.py:188-191, on the text `stream.read()` returned. -/
def parseStream (text : Str) : List Binding :=
  let s := removeBom text
  parseLoop (s.length + 1) ⟨s, 1⟩

end Dotenv.Parser
