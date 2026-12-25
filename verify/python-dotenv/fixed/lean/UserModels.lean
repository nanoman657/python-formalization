import Romi.Registry
import UserModels.Dotenv.Fixed

namespace UserModels

open Romi.Registry

/-! python-dotenv 1.2.4 with `python-dotenv.patch`. The comment above an entry names the bugs
it shows fixed. -/

def entries : List Entry := [
  -- fixes: list-export-injection
  { id := "dotenv-fixed-list-export-injection"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["list_values"]
    statement := "With harmless non-empty values the export output holds only harmless characters (1.2.4 statement, unchanged)."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ListKeysInert
    thm := some ``Dotenv.Props.listKeysInert },
  -- fixes: list-export-injection
  { id := "dotenv-fixed-list-export-names"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["list_values"]
    statement := "For every file, each export line assigns a quoted value to a shell variable name."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ExportKeysShellNames
    thm := some ``Dotenv.Props.exportKeysShellNames },
  -- fixes: cli-string-quoting, cli-string-empty-value
  { id := "dotenv-fixed-cli-string-round-trip"
    sourceFile := "src/dotenv/__init__.py"
    targetFns := ["get_cli_string"]
    statement := "For every combination of arguments, shlex splits the string back into exactly those arguments."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.CliStringRoundTrip
    thm := some ``Dotenv.Props.cliStringRoundTrip },
  -- fixes: cli-string-empty-value
  { id := "dotenv-fixed-cli-string-args"
    sourceFile := "src/dotenv/__init__.py"
    targetFns := ["get_cli_string"]
    statement := "Every value, the empty one included, comes back as one argument (1.2.4 statement, unchanged)."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.CliStringArgs
    thm := some ``Dotenv.Props.cliStringArgs },
  -- fixes: rewrite-leaves-temp-file
  { id := "dotenv-fixed-rewrite-no-temp-file"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["rewrite"]
    statement := "No outcome of the file operations leaves the temporary file."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.NoTempLeft
    thm := some ``Dotenv.Props.noTempLeft },
  { id := "dotenv-fixed-rewrite-atomic"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["rewrite"]
    statement := "A raising rewrite leaves the target unchanged, else it holds the new content."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.RewriteAtomic
    thm := some ``Dotenv.Props.rewriteAtomic },
  -- fixes: quoted-value-interpolated, set-after-unterminated-quote, set-key-unvalidated, cr-roundtrip
  { id := "dotenv-fixed-set-then-get"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key", "get_key", "resolve_variables"]
    statement := "Whenever set_key succeeds with a quoted value, get_key returns it, for any previous file."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetThenGet
    thm := some ``Dotenv.Props.setThenGet },
  -- fixes: cr-roundtrip
  { id := "dotenv-fixed-set-get-new-file"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key", "get_key", "parse_value"]
    statement := "On a new file set_key accepts every plain key and variable-free value, CR included, and get_key returns it."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetGetNew
    thm := some ``Dotenv.Props.setGetNew },
  -- fixes: set-deletes-blank-lines, crlf-rewritten
  { id := "dotenv-fixed-set-exact"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key"]
    statement := "A successful set_key writes the new entry in place of each binding of the key, after its blank lines, with the file's line ending, BOM kept."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetExact
    thm := some ``Dotenv.Props.setExact },
  -- fixes: crlf-rewritten
  { id := "dotenv-fixed-set-keeps-prefix"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key"]
    statement := "Adding a new key keeps the existing text byte for byte."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetKeepsPrefix
    thm := some ``Dotenv.Props.setKeepsPrefix },
  -- fixes: set-deletes-blank-lines
  { id := "dotenv-fixed-set-keeps-lines"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key"]
    statement := "Replacing one-line entries keeps the number of lines."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetKeepsLines
    thm := some ``Dotenv.Props.setKeepsLines },
  -- fixes: set-deletes-blank-lines, unset-absent-rewrites
  { id := "dotenv-fixed-unset-exact"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["unset_key"]
    statement := "unset_key removes the matching bindings but not their blank lines, and leaves the file alone when none match."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.UnsetExact
    thm := some ``Dotenv.Props.unsetExact },
  -- fixes: unset-absent-rewrites
  { id := "dotenv-fixed-unset-failed-unchanged"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["unset_key"]
    statement := "An unset_key that reports failure leaves the file unchanged."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.UnsetFailedUnchanged
    thm := some ``Dotenv.Props.unsetFailedUnchanged },
  -- fixes: empty-default
  { id := "dotenv-fixed-empty-default"
    sourceFile := "src/dotenv/variables.py"
    targetFns := ["Variable.resolve"]
    statement := "${A:-d} gives d when A is empty (1.2.4 statement, unchanged)."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.EmptyDefault
    thm := some ``Dotenv.Props.emptyDefault },
  -- fixes: empty-default
  { id := "dotenv-fixed-interp-default"
    sourceFile := "src/dotenv/variables.py"
    targetFns := ["parse_variables", "Variable.resolve"]
    statement := "${NAME:-d} gives a non-empty value of NAME, else d."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.InterpDefault
    thm := some ``Dotenv.Props.interpDefault },
  -- fixes: nested-default
  { id := "dotenv-fixed-nested-default"
    sourceFile := "src/dotenv/variables.py"
    targetFns := ["parse_variables", "_find_close", "_expand"]
    statement := "${n:-${m}} gives n when non-empty, else m."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.NestedDefault
    thm := some ``Dotenv.Props.nestedDefault },
  -- fixes: bare-name-masks-env
  { id := "dotenv-fixed-bare-name-keeps-env"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["resolve_variables"]
    statement := "A bare name does not hide the environment value (1.2.4 statement, unchanged)."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.BareKeepsEnv
    thm := some ``Dotenv.Props.bareKeepsEnv },
  -- fixes: export-key-spaced
  { id := "dotenv-fixed-export-key-spaced"
    sourceFile := "src/dotenv/parser.py"
    targetFns := ["parse_binding", "parse_key"]
    statement := "KEY = 1 defines KEY for every plain KEY, export included (1.2.4 statement, unchanged)."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SpacedAssignment
    thm := some ``Dotenv.Props.spacedAssignment },
  -- fixes: warning-line-number
  { id := "dotenv-fixed-warning-line"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["_statement_line", "_leading_blank"]
    statement := "The warned line is the first non-blank line of the binding."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.WarnLineOffending
    thm := some ``Dotenv.Props.warnLineOffending },
  -- fixes: load-raises-on-bad-name
  { id := "dotenv-fixed-load-returns"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["load_dotenv", "DotEnv.set_as_environment_variables"]
    statement := "load_dotenv returns for any text."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.LoadReturns
    thm := some ``Dotenv.Props.loadReturns },
  -- fixes: load-raises-on-bad-name
  { id := "dotenv-fixed-load-no-override"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["DotEnv.set_as_environment_variables"]
    statement := "override=False changes nothing existing and sets each acceptable new entry, whatever the others are."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.LoadNoOverride
    thm := some ``Dotenv.Props.loadNoOverride },
  -- fixes: load-raises-on-bad-name
  { id := "dotenv-fixed-run-returns"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["run", "run_command", "_can_exec"]
    statement := "No file entry makes dotenv run fail to build the child environment."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.RunReturns
    thm := some ``Dotenv.Props.runReturns },
  -- fixes: load-true-nothing-set
  { id := "dotenv-fixed-load-true"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["DotEnv.set_as_environment_variables"]
    statement := "True only if a valued name is in the environment; False when no entry has a value."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.LoadTrueSets
    thm := some ``Dotenv.Props.loadTrueSets },
  -- fixes: find-dotenv-assert
  { id := "dotenv-fixed-find-first-frame"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["find_dotenv"]
    statement := "The frame walk returns the first eligible frame, else falls back to the current directory; it cannot fail."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.WalkFramesFirst
    thm := some ``Dotenv.Props.walkFramesFirst },
  { id := "dotenv-fixed-parse-lossless"
    sourceFile := "src/dotenv/parser.py"
    targetFns := ["parse_stream", "parse_binding"]
    statement := "The originals concatenate to the input."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ParseLossless
    thm := some ``Dotenv.Props.parseLossless },
  { id := "dotenv-fixed-parse-line-numbers"
    sourceFile := "src/dotenv/parser.py"
    targetFns := ["Position.advance", "parse_binding"]
    statement := "binding.line counts the newlines before it."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ParseLines
    thm := some ``Dotenv.Props.parseLines },
  { id := "dotenv-fixed-find-nearest"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["find_dotenv"]
    statement := "find_dotenv returns the nearest ancestor file."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.FindUpNearest
    thm := some ``Dotenv.Props.findUpNearest },
  { id := "dotenv-fixed-cli-get-fails"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["get"]
    statement := "get fails exactly for missing and bare keys."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.CliGetFails
    thm := some ``Dotenv.Props.cliGetFails },
  { id := "dotenv-fixed-run-no-override"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["run", "run_command"]
    statement := "run keeps existing variables with --no-override and passes new ones on."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.RunNoOverride
    thm := some ``Dotenv.Props.runNoOverride },
  { id := "dotenv-fixed-load-disabled"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["_load_dotenv_disabled", "load_dotenv"]
    statement := "PYTHON_DOTENV_DISABLED disables loading."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.LoadDisabled
    thm := some ``Dotenv.Props.loadDisabledProp },
  { id := "dotenv-fixed-interp-no-dollar"
    sourceFile := "src/dotenv/variables.py"
    targetFns := ["parse_variables"]
    statement := "A value without $ is unchanged."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.InterpNoDollar
    thm := some ``Dotenv.Props.interpNoDollar },
  { id := "dotenv-fixed-interp-variable"
    sourceFile := "src/dotenv/variables.py"
    targetFns := ["parse_variables", "Variable.resolve"]
    statement := "${NAME} expands to NAME's value."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.InterpVar
    thm := some ``Dotenv.Props.interpVar },
  { id := "dotenv-fixed-double-quoted"
    sourceFile := "src/dotenv/parser.py"
    targetFns := ["parse_value", "decode_escapes"]
    statement := "An escaped double-quoted value is read back."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.DoubleQuoted
    thm := some ``Dotenv.Props.doubleQuoted }
]

end UserModels
