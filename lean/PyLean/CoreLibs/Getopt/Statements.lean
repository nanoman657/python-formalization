import PyLean.CoreLibs.Getopt.Loops

/-!
Statements of the properties of `Lib/getopt.py` (CPython 3.15.2) that the registry in
`CoreLibs/Getopt.lean` lists as open. Each is stated over all inputs, against the model in
`Model.lean` and `Loops.lean`. The statements are fixed; do not change or weaken them.
-/

namespace PyLean.CoreLibs.Getopt

/-- The `short_has_arg` cases by what follows the option's letter (Lib/getopt.py:223-227; the
docstring at Lib/getopt.py:55-58: a letter followed by one colon takes a required argument, followed
by two colons an optional one). -/
def shortClass (post : Str) : HasArg :=
  if startsWith post (cs ":") then (if startsWith post (cs "::") then .question else .yes) else .no

/-- The mode of `gnu_getopt` (Lib/getopt.py:116-128): a leading `+` ends option processing at the
first non-option argument, as does POSIXLY_CORRECT when shortopts has neither `-` nor `+` in front.
Then `gnu_getopt` returns what `getopt` returns, for the same arguments, shortopts and longopts. -/
def GnuIsGetopt : Prop :=
  (∀ (args : List Str) (s : Str) (lo : Str ⊕ List Str) (env : Option Str),
      gnuGetopt args ('+' :: s) lo env = getopt args s lo) ∧
  (∀ (args : List Str) (s : Str) (lo : Str ⊕ List Str) (env : Option Str),
      startsWith s (cs "-") = false → startsWith s (cs "+") = false → envTruthy env = true →
      gnuGetopt args s lo env = getopt args s lo)

/-- `short_has_arg(opt, shortopts)`, Lib/getopt.py:220-228. The first half: for a single non-colon
letter `c` that occurs in `shortopts` with no earlier occurrence (`pre` has no `c`), the answer is
the class of what follows it. The second half: when no non-colon letter of `shortopts` equals `opt`,
the call raises `GetoptError` "option -opt not recognized" (line 228). -/
def ShortHasArgSpec : Prop :=
  (∀ (c : Char) (pre post : Str), c ≠ ':' → (∀ x ∈ pre, x ≠ c) →
      shortHasArg [c] (pre ++ c :: post) = .ok (shortClass post)) ∧
  (∀ (opt sh : Str), (∀ x ∈ sh, opt ≠ [x] ∨ x = ':') →
      shortHasArg opt sh =
        .error (GetoptError.init (cs "option -" ++ opt ++ cs " not recognized") opt))

/-- The statement of `long_has_args`: a resolved name is an entry of `longopts`, with the suffix
that matches its `has_arg`; and when no exact name is present, the prefix has exactly one
possibility. -/
def LongResolves : Prop :=
  (∀ (opt : Str) (lo : List Str) (h : HasArg) (n : Str), longHasArgs opt lo = .ok (h, n) →
      (h = .no ∧ n ∈ lo) ∨ (h = .yes ∧ n ++ cs "=" ∈ lo) ∨ (h = .question ∧ n ++ cs "=?" ∈ lo)) ∧
  (∀ (opt : Str) (lo : List Str) (h : HasArg) (n : Str), longHasArgs opt lo = .ok (h, n) →
      opt ∉ lo → opt ++ cs "=" ∉ lo → opt ++ cs "=?" ∉ lo →
      (lo.filter (fun o => startsWith o opt)).length = 1)

/-- `do_longs`, Lib/getopt.py:155-172, for an option that takes a value (`yes`), a value given by
`=`, an optional value (`question`), and the errors for a missing value and an unwanted value. -/
def LongValues : Prop :=
  (∀ (opts : List Item) (opt : Str) (lo : List Str) (a : Str) (rest : List Str) (n : Str),
      splitEq opt = none → longHasArgs opt lo = .ok (.yes, n) →
      doLongs opts opt lo (a :: rest) = .ok (opts ++ [.pair (cs "--" ++ n) a], rest)) ∧
  (∀ (opts : List Item) (opt opt0 v : Str) (lo : List Str) (args : List Str) (n : Str),
      splitEq opt = some (opt0, v) → longHasArgs opt0 lo = .ok (.yes, n) →
      doLongs opts opt lo args = .ok (opts ++ [.pair (cs "--" ++ n) v], args)) ∧
  (∀ (opts : List Item) (opt : Str) (lo : List Str) (args : List Str) (n : Str),
      splitEq opt = none → longHasArgs opt lo = .ok (.question, n) →
      doLongs opts opt lo args = .ok (opts ++ [.pair (cs "--" ++ n) []], args)) ∧
  (∀ (opts : List Item) (opt opt0 v : Str) (lo : List Str) (args : List Str) (n : Str),
      splitEq opt = some (opt0, v) → longHasArgs opt0 lo = .ok (.no, n) →
      doLongs opts opt lo args = .error (GetoptError.init
        (cs "option --" ++ n ++ cs " must not have an argument") n)) ∧
  (∀ (opts : List Item) (opt : Str) (lo : List Str) (n : Str),
      splitEq opt = none → longHasArgs opt lo = .ok (.yes, n) →
      doLongs opts opt lo [] = .error (GetoptError.init
        (cs "option --" ++ n ++ cs " requires argument") n))

/-- `do_shorts`, Lib/getopt.py:204-218: a short option that takes a value takes the rest of its cluster,
or else the next argument verbatim; a short option that takes no value hands the cluster on to the
following letters; an option with a required value and nothing after it is an error. -/
def ShortValues : Prop :=
  (∀ (opts : List Item) (c : Char) (rest : List Char) (sh : Str) (args : List Str),
      shortHasArg [c] sh = .ok .yes → rest ≠ [] →
      doShorts opts (c :: rest) sh args = .ok (opts ++ [.pair ['-', c] rest], args)) ∧
  (∀ (opts : List Item) (c : Char) (sh : Str) (a : Str) (rest : List Str),
      shortHasArg [c] sh = .ok .yes →
      doShorts opts [c] sh (a :: rest) = .ok (opts ++ [.pair ['-', c] a], rest)) ∧
  (∀ (opts : List Item) (c : Char) (sh : Str) (args : List Str),
      shortHasArg [c] sh = .ok .question →
      doShorts opts [c] sh args = .ok (opts ++ [.pair ['-', c] []], args)) ∧
  (∀ (opts : List Item) (c : Char) (rest : List Char) (sh : Str) (args : List Str),
      shortHasArg [c] sh = .ok .no →
      doShorts opts (c :: rest) sh args = doShorts (opts ++ [.pair ['-', c] []]) rest sh args) ∧
  (∀ (opts : List Item) (c : Char) (rest : List Char) (sh : Str) (args : List Str) (e : GetoptError),
      shortHasArg [c] sh = .error e → doShorts opts (c :: rest) sh args = .error e) ∧
  (∀ (opts : List Item) (c : Char) (sh : Str),
      shortHasArg [c] sh = .ok .yes →
      doShorts opts [c] sh [] = .error (GetoptError.init (cs "option -" ++ [c] ++ cs " requires argument") [c]))

end PyLean.CoreLibs.Getopt
