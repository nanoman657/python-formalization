import PyLean.CoreLibs.Getopt.Lengths

/-!
The two argument loops of `Lib/getopt.py`: `getopt` (lines 49-92) and `gnu_getopt` (lines 94-153),
with the mode checks of `gnu_getopt` (lines 109-128). Each loop is recursion on the arguments that
are left, which shrink on every step by `do_longs` or `do_shorts`
(`doLongs_length`, `doShorts_length`), or by one argument.
-/

namespace PyLean.CoreLibs.Getopt

/-- The two `longopts` forms (Lib/getopt.py:79-82, 111-114): a `str` is one option name,
anything else is turned into a list. -/
def normLongopts : Str ⊕ List Str → List Str
  | .inl s => [s]
  | .inr l => l

/-- The while loop of `getopt` (Lib/getopt.py:83-92), on the arguments that are left. -/
def getoptLoop (shortopts : Str) (longopts : List Str) (opts : List Item) :
    List Str → GRes (List Item × List Str)
  | [] => .ok (opts, [])
  | a :: rest =>
    -- Lib/getopt.py:83: `args[0].startswith('-') and args[0] != '-'`
    if startsWith a (cs "-") && a != cs "-" then
      -- Lib/getopt.py:84-86
      if a == cs "--" then .ok (opts, rest)
      -- Lib/getopt.py:87-88
      else if startsWith a (cs "--") then
        match h : doLongs opts (a.drop 2) longopts rest with
        | .error e => .error e
        | .ok (opts', args') => getoptLoop shortopts longopts opts' args'
      -- Lib/getopt.py:89-90
      else
        match h : doShorts opts (a.drop 1) shortopts rest with
        | .error e => .error e
        | .ok (opts', args') => getoptLoop shortopts longopts opts' args'
    -- Lib/getopt.py:91-92: the first non-option stops the loop
    else .ok (opts, a :: rest)
termination_by args => args.length
decreasing_by
  all_goals first
    | (have := doLongs_length h; simp_all; omega)
    | (have := doShorts_length _ _ _ _ h; simp_all; omega)

/-- `getopt(args, shortopts, longopts=[])`, Lib/getopt.py:49-92. -/
def getopt (args : List Str) (shortopts : Str) (longopts : Str ⊕ List Str) :
    GRes (List Item × List Str) :=
  -- Lib/getopt.py:78-82
  getoptLoop shortopts (normLongopts longopts) [] args

/-- The `return_in_order` flush (Lib/getopt.py:136-138, 141-143): when options follow non-option
arguments, `(None, prog_args)` is appended to `opts` and `prog_args` starts over. -/
def flushProg (retInOrder : Bool) (opts : List Item) (prog : List Str) : List Item × List Str :=
  if retInOrder && !prog.isEmpty then (opts ++ [.prog prog], []) else (opts, prog)

/-- The while loop of `gnu_getopt` (Lib/getopt.py:130-151). `allFirst` is `all_options_first`,
`retInOrder` is `return_in_order`, `prog` is `prog_args`. -/
def gnuLoop (shortopts : Str) (longopts : List Str) (allFirst retInOrder : Bool) :
    List Item → List Str → List Str → GRes (List Item × List Str)
  | opts, prog, [] => .ok (opts, prog)
  | opts, prog, a :: rest =>
    -- Lib/getopt.py:131-133: `--` ends the options; the rest is program arguments
    if a == cs "--" then .ok (opts, prog ++ rest)
    -- Lib/getopt.py:135-139
    else if startsWith a (cs "--") then
      let fl := flushProg retInOrder opts prog
      match h : doLongs fl.1 (a.drop 2) longopts rest with
      | .error e => .error e
      | .ok (opts', args') => gnuLoop shortopts longopts allFirst retInOrder opts' fl.2 args'
    -- Lib/getopt.py:140-144
    else if startsWith a (cs "-") && a != cs "-" then
      let fl := flushProg retInOrder opts prog
      match h : doShorts fl.1 (a.drop 1) shortopts rest with
      | .error e => .error e
      | .ok (opts', args') => gnuLoop shortopts longopts allFirst retInOrder opts' fl.2 args'
    -- Lib/getopt.py:145-148: with all_options_first, the rest of the arguments are program arguments
    else if allFirst then .ok (opts, prog ++ a :: rest)
    -- Lib/getopt.py:149-151
    else gnuLoop shortopts longopts allFirst retInOrder opts (prog ++ [a]) rest
termination_by _ _ args => args.length
decreasing_by
  all_goals first
    | (have := doLongs_length h; simp_all; omega)
    | (have := doShorts_length _ _ _ _ h; simp_all; omega)
    | (simp_all)

/-- `os.environ.get("POSIXLY_CORRECT")` is true when the value is non-empty (Lib/getopt.py:125). -/
def envTruthy : Option Str → Bool
  | none => false
  | some v => !v.isEmpty

/-- The mode checks of `gnu_getopt`, Lib/getopt.py:116-128. Returns the shortopts without its mode
character, `return_in_order` and `all_options_first`. -/
def gnuMode (shortopts : Str) (environ : Option Str) : Str × Bool × Bool :=
  -- Lib/getopt.py:117-120
  if startsWith shortopts (cs "-") then (shortopts.drop 1, true, false)
  -- Lib/getopt.py:122-124
  else if startsWith shortopts (cs "+") then (shortopts.drop 1, false, true)
  -- Lib/getopt.py:125-128
  else (shortopts, false, envTruthy environ)

/-- `gnu_getopt(args, shortopts, longopts=[])`, Lib/getopt.py:94-153. `environ` is the value of
`POSIXLY_CORRECT` (`none` when unset). -/
def gnuGetopt (args : List Str) (shortopts : Str) (longopts : Str ⊕ List Str) (environ : Option Str) :
    GRes (List Item × List Str) :=
  -- Lib/getopt.py:109-114
  let lo := normLongopts longopts
  -- Lib/getopt.py:116-128
  let m := gnuMode shortopts environ
  gnuLoop m.1 lo m.2.2 m.2.1 [] [] args

end PyLean.CoreLibs.Getopt
