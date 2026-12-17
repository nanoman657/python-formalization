import PyLean.Registry
import PyLean.CoreLibs.Getopt.Diff
import PyLean.CoreLibs.Getopt.Statements

/-!
Registry for the `getopt` area of CoreLibs: Lib/getopt.py, CPython 3.15.2 (lines 36-228).
The model is in `CoreLibs/Getopt/Model.lean` (primitives), `Lengths.lean`, `Loops.lean`
(getopt and gnu_getopt loops); the statements are in `Statements.lean`; the difftest handler is `CoreLibs/Getopt/Diff.lean`
(`difftest/getopt_diff.py`).
-/

namespace PyLean.CoreLibs.Getopt

open PyLean.Registry

def entries : List Entry := [
  { id := "getopt-gnu-plus-is-getopt", pyFile := "Lib/getopt.py"
    pyFns := ["gnu_getopt", "getopt"]
    statement := "gnu_getopt(args, '+' + s, longopts) returns exactly what getopt(args, s, longopts) returns, for any environment. When POSIXLY_CORRECT is set to a non-empty value and s starts with neither '-' nor '+', gnu_getopt(args, s, longopts) also returns what getopt(args, s, longopts) returns. Both stop at the first non-option argument, which is left in the second element as it is."
    source := "docstring Lib/getopt.py:100-105 (option processing stops at the first non-option argument)"
    status := .open, prop := ``GnuIsGetopt
    notes := "Open. The statement is fixed (Statements.lean). The model is difftested against CPython 3.15.2 on 50000 cases for each of five seeds, all agreeing." },
  { id := "getopt-short-has-arg-spec", pyFile := "Lib/getopt.py"
    pyFns := ["short_has_arg"]
    statement := "short_has_arg(opt, shortopts): for a letter c other than ':' with its first occurrence at position i of shortopts, the result is False when the character after position i is not ':' (or there is none), '?' when the next two characters are '::', and True when the next is a single ':'. When no non-colon letter of shortopts equals opt, the call raises GetoptError with message 'option -opt not recognized' and opt as its opt."
    source := "docstring Lib/getopt.py:55-58 (one colon: required argument; two colons: optional argument) and the message at line 228"
    status := .open, prop := ``ShortHasArgSpec
    notes := "Open. The statement is fixed (Statements.lean). The model is difftested against CPython 3.15.2 on 50000 cases for each of five seeds, all agreeing." },
  { id := "getopt-long-has-args-resolves", pyFile := "Lib/getopt.py"
    pyFns := ["long_has_args"]
    statement := "When long_has_args(opt, longopts) returns (has_arg, n): n is an entry of longopts when has_arg is False, n= is one when has_arg is True, and n=? is one when has_arg is '?'. When it returns and none of opt, opt= and opt=? is an entry of longopts, exactly one entry of longopts starts with opt."
    source := "comment Lib/getopt.py:188 (Possibilities must be unique to be accepted) and docstring Lib/getopt.py:60-64 (options with an argument are followed by '=', optional ones by '=?')"
    status := .open, prop := ``LongResolves
    notes := "Open. The statement is fixed (Statements.lean). The model is difftested against CPython 3.15.2 on 50000 cases for each of five seeds, all agreeing." },
  { id := "getopt-do-longs-values", pyFile := "Lib/getopt.py"
    pyFns := ["do_longs"]
    statement := "For a long option with a required value and no '=' in its argument, do_longs takes the next argument verbatim as the value, consumed even when it starts with '-', and raises 'requires argument' when none is left. With '=' in its argument, an option with a required value gets the text after '=' and consumes nothing. An option that takes no value raises 'must not have an argument' when given '='. An optional value given no '=' is '' and consumes nothing."
    source := "docstring Lib/getopt.py:66-74 (the option argument as the second element, or an empty string if the option has no argument)"
    status := .open, prop := ``LongValues
    notes := "Open. The statement is fixed (Statements.lean). The model is difftested against CPython 3.15.2 on 50000 cases for each of five seeds, all agreeing." },
  { id := "getopt-do-shorts-values", pyFile := "Lib/getopt.py"
    pyFns := ["do_shorts"]
    statement := "For a letter c with a required value, do_shorts(opts, c :: rest, shortopts, args) with a non-empty rest gives the rest of the cluster as the value, and with the cluster ending at c it takes the next argument verbatim, consumed, or raises 'requires argument' when none is left. A letter with an optional value at the end of the cluster gets '' and consumes nothing. A letter that takes no value gets '' and the cluster continues with its following letters. An error from short_has_arg propagates."
    source := "docstring Lib/getopt.py:66-74 and the loop of do_shorts at lines 205-217"
    status := .open, prop := ``ShortValues
    notes := "Open. The statement is fixed (Statements.lean). The model is difftested against CPython 3.15.2 on 50000 cases for each of five seeds, all agreeing." }
]

end PyLean.CoreLibs.Getopt
