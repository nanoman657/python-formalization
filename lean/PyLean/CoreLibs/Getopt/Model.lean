import PyLean.Core

/-!
`Lib/getopt.py`, CPython 3.15.2, lines 36-228. The functions mirror the source line by line: same
branch order, same checks, same messages.

Python `str` is modelled as a list of code points (`Str`), which is how Python indexes and slices
it. Python lists of `str` are Lean lists of `Str`. A raised `GetoptError` is `GetoptError`
(message and `opt` attribute). It is not a `PyExc`, because `PyExc` has no slot for `opt`.

Scope limits (stated, not modelled):
* Arguments are `str`. `longopts` is a `str` or an iterable of `str`, modelled as a list. A
  non-str element raises AttributeError or TypeError in CPython; the model does not cover that.
* `opts.append` (lines 171, 217) mutates the caller's list in place. The model returns the extended
  list. Every call site of this module rebinds `opts` to the result, so the value is the same.
* `_` (line 33) is `gettext.gettext`. The model is the untranslated msgid, which is what CPython
  returns when no message catalogue is installed.
* `os.environ.get("POSIXLY_CORRECT")` (line 125) is modelled by its value (`none` when unset). Only
  its truth value matters.
-/

namespace PyLean.CoreLibs.Getopt

/-- A Python `str`, as the list of its code points. -/
abbrev Str := List Char

/-- A string literal of the source, as a `Str`. -/
def cs (s : String) : Str := s.toList

/-- `getopt.GetoptError` as raised (Lib/getopt.py:36-42). `msg` is the message, and `str(e)` returns it
(Lib/getopt.py:44-45). `opt` is the option the error is about. The exception's `args` tuple is
`(msg, opt)`, because `__init__` passes both to `Exception.__init__` (Lib/getopt.py:42). -/
structure GetoptError where
  msg : Str
  opt : Str
  deriving Repr, DecidableEq

/-- `GetoptError.__init__(self, msg, opt='')`, Lib/getopt.py:39-42: sets `msg` and `opt`. -/
def GetoptError.init (msg opt : Str) : GetoptError := ⟨msg, opt⟩

/-- `GetoptError.__str__`, Lib/getopt.py:44-45: returns `self.msg`. -/
def GetoptError.str (e : GetoptError) : Str := e.msg

/-- The `args` tuple of the exception, Lib/getopt.py:42. -/
def GetoptError.args (e : GetoptError) : Str × Str := (e.msg, e.opt)

/-- A call result: a value, or a raised `GetoptError`. -/
abbrev GRes (α : Type) := Except GetoptError α

/-- Python's `has_arg`, which is `False`, `True` or the string `'?'` (Lib/getopt.py:163-187, 198-202,
207-227). -/
inductive HasArg where
  | no
  | yes
  | question
  deriving Repr, DecidableEq

/-- `if has_arg:` (Lib/getopt.py:164, 208). `'?'` is truthy. -/
def HasArg.truthy : HasArg → Bool
  | .no => false
  | .yes => true
  | .question => true

/-- An element of `opts`: a pair `(name, value)` (Lib/getopt.py:171, 217), or the pair
`(None, prog_args)` that gnu_getopt appends (Lib/getopt.py:137, 142). -/
inductive Item where
  | pair (name value : Str)
  | prog (args : List Str)
  deriving Repr, DecidableEq

/-- `s.startswith(p)`. -/
def startsWith (s p : Str) : Bool := p.isPrefixOf s

/-- `s.endswith(p)`. -/
def endsWith (s p : Str) : Bool := p.reverse.isPrefixOf s.reverse

/-- `s[:-k]`. Like Python, a string shorter than `k` gives the empty string. -/
def chopEnd (s : Str) (k : Nat) : Str := s.take (s.length - k)

/-- `opt.index('=')` with `opt[:i]` and `opt[i+1:]` (Lib/getopt.py:156-161): the split at the first
`=`, or `none` when there is no `=` (the `ValueError` branch). -/
def splitEq : Str → Option (Str × Str)
  | [] => none
  | c :: cs' =>
    if c = '=' then some ([], cs')
    else (splitEq cs').map fun p => (c :: p.1, p.2)

/-- `long_has_args(opt, longopts)`, Lib/getopt.py:177-202. -/
def longHasArgs (opt : Str) (longopts : List Str) : GRes (HasArg × Str) :=
  -- Lib/getopt.py:178
  match longopts.filter (fun o => startsWith o opt) with
  -- Lib/getopt.py:179-180
  | [] => .error (GetoptError.init (cs "option --" ++ opt ++ cs " not recognized") opt)
  | p :: ps =>
    let possibilities := p :: ps
    -- Lib/getopt.py:182-187: the exact match, `opt=`, `opt=?`, in that order
    if possibilities.contains opt then .ok (.no, opt)
    else if possibilities.contains (opt ++ cs "=") then .ok (.yes, opt)
    else if possibilities.contains (opt ++ cs "=?") then .ok (.question, opt)
    -- Lib/getopt.py:189-194: the possibilities must be unique
    else if ps ≠ [] then
      .error (GetoptError.init
        (cs "option --" ++ opt ++ cs " not a unique prefix; possible options: "
          ++ List.intercalate (cs ", ") possibilities) opt)
    else
      -- Lib/getopt.py:195-202: the one possibility (`assert len(possibilities) == 1`, line 195)
      if endsWith p (cs "=?") then .ok (.question, chopEnd p 2)
      else
        let hasArg := endsWith p (cs "=")
        .ok (if hasArg then .yes else .no, if hasArg then chopEnd p 1 else p)

/-- `do_longs(opts, opt, longopts, args)`, Lib/getopt.py:155-172. -/
def doLongs (opts : List Item) (opt : Str) (longopts : List Str) (args : List Str) :
    GRes (List Item × List Str) :=
  -- Lib/getopt.py:156-161: `optarg` is None when there is no `=`
  let sp := splitEq opt
  let opt0 : Str := match sp with
    | none => opt
    | some (o, _) => o
  let optarg : Option Str := match sp with
    | none => none
    | some (_, a) => some a
  -- Lib/getopt.py:163: the resolved full name replaces `opt`
  match longHasArgs opt0 longopts with
  | .error e => .error e
  | .ok (hasArg, name) =>
    -- Lib/getopt.py:164-170
    if hasArg.truthy then
      -- Lib/getopt.py:165-168
      if optarg.isNone && hasArg != .question then
        match args with
        | [] => .error (GetoptError.init (cs "option --" ++ name ++ cs " requires argument") name)
        | a :: rest => .ok (opts ++ [.pair (cs "--" ++ name) a], rest)
      else .ok (opts ++ [.pair (cs "--" ++ name) (optarg.getD [])], args)
    -- Lib/getopt.py:169-170
    else if optarg.isSome then
      .error (GetoptError.init (cs "option --" ++ name ++ cs " must not have an argument") name)
    -- Lib/getopt.py:171: `optarg or ''`
    else .ok (opts ++ [.pair (cs "--" ++ name) (optarg.getD [])], args)

/-- `short_has_arg(opt, shortopts)`, Lib/getopt.py:220-228, as a walk down `shortopts`. The loop over
indices (line 221) becomes the recursion. A position matches when `opt == shortopts[i]` and
`shortopts[i] != ':'` (line 222). The lookahead `shortopts.startswith(':', i+1)` (line 223) and
`startswith('::', i+1)` (line 225) read the rest after that position. -/
def findShort (opt : Str) : Str → Option HasArg
  | [] => none
  | c :: tl =>
    if opt == [c] && c != ':' then
      some (if !startsWith tl (cs ":") then .no
            else if startsWith tl (cs "::") then .question
            else .yes)
    else findShort opt tl

/-- `short_has_arg(opt, shortopts)`, Lib/getopt.py:220-228. -/
def shortHasArg (opt : Str) (shortopts : Str) : GRes HasArg :=
  match findShort opt shortopts with
  | some h => .ok h
  -- Lib/getopt.py:228
  | none => .error (GetoptError.init (cs "option -" ++ opt ++ cs " not recognized") opt)

/-- `do_shorts(opts, optstring, shortopts, args)`, Lib/getopt.py:204-218. The `while optstring != ''`
loop (line 205) is the recursion on `optstring`. -/
def doShorts (opts : List Item) (optstring : Str) (shortopts : Str) (args : List Str) :
    GRes (List Item × List Str) :=
  match optstring with
  -- Lib/getopt.py:205: the loop ends when optstring is empty; line 218
  | [] => .ok (opts, args)
  | c :: rest =>
    -- Lib/getopt.py:206-207
    match shortHasArg [c] shortopts with
    | .error e => .error e
    | .ok hasArg =>
      -- Lib/getopt.py:208
      if hasArg.truthy then
        -- Lib/getopt.py:209
        if rest.isEmpty && hasArg != .question then
          -- Lib/getopt.py:210-214
          match args with
          | [] => .error (GetoptError.init (cs "option -" ++ [c] ++ cs " requires argument") [c])
          | a :: args' =>
            -- Lib/getopt.py:214, 217: optarg is the next argument
            .ok (opts ++ [.pair (cs "-" ++ [c]) a], args')
        else
          -- Lib/getopt.py:215-217: optarg is the rest of the cluster; optstring becomes ''
          .ok (opts ++ [.pair (cs "-" ++ [c]) rest], args)
      else
        -- Lib/getopt.py:216-217: optarg is '' and the loop goes on
        doShorts (opts ++ [.pair (cs "-" ++ [c]) []]) rest shortopts args

end PyLean.CoreLibs.Getopt
