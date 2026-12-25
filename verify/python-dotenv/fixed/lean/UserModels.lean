import Romi.Registry
import UserModels.Dotenv.Final

namespace UserModels

open Romi.Registry

/-! python-dotenv 1.2.4 with `python-dotenv.patch`. The comment above an entry names the bugs
it shows fixed. -/

def entries : List Entry := [
  -- fixes: list-export-injection
  { id := "dotenv-fixed-list-export-names"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["list_values"]
    statement := "In shell and export format the output is exactly one quoted assignment per valued shell-identifier key, in order."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ExportKeysShellNames
    thm := some ``Dotenv.Props.exportKeysShellNames },
  -- fixes: cli-string-quoting, cli-string-empty-value
  { id := "dotenv-fixed-cli-string-shell-safe"
    sourceFile := "src/dotenv/__init__.py"
    targetFns := ["get_cli_string"]
    statement := "The string has nothing a POSIX shell would act on outside quotes, and splits back into exactly the arguments, empty ones included."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.CliStringShellSafe
    thm := some ``Dotenv.Props.cliStringShellSafe },
  -- fixes: rewrite-leaves-temp-file
  { id := "dotenv-fixed-rewrite-atomic"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["rewrite"]
    statement := "A raising rewrite leaves the target unchanged, else it holds the new content; no temporary file remains unless deleting it also fails."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.RewriteAtomic
    thm := some ``Dotenv.Props.rewriteAtomic },
  -- fixes: set-deletes-blank-lines, crlf-rewritten, cr-roundtrip
  { id := "dotenv-fixed-set-on-entries"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key", "_read_back", "_quote_value"]
    statement := "On any file of entries (blank lines, LF or CRLF, BOM) set_key succeeds and gives exactly the file with that value replaced or appended."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.EditSet
    thm := some ``Dotenv.Props.editSet },
  -- fixes: set-deletes-blank-lines, unset-absent-rewrites, crlf-rewritten
  { id := "dotenv-fixed-unset-on-entries"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["unset_key"]
    statement := "On any file of entries unset_key removes exactly that key, keeps blank lines, and does not touch the file when the key is absent."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.EditUnset
    thm := some ``Dotenv.Props.editUnset },
  -- fixes: quoted-value-interpolated, set-after-unterminated-quote, set-key-unvalidated
  { id := "dotenv-fixed-set-then-get"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key", "get_key", "resolve_variables"]
    statement := "Whenever set_key succeeds with a quoted value, get_key returns it, for any previous file."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetThenGet
    thm := some ``Dotenv.Props.setThenGet },
  -- fixes: set-after-unterminated-quote, set-key-unvalidated
  { id := "dotenv-fixed-set-keeps-others"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key", "_other_entries"]
    statement := "On any file a successful set_key leaves every other name's entries unchanged."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetKeepsOthers
    thm := some ``Dotenv.Props.setKeepsOthers },
  -- fixes: unset-absent-rewrites
  { id := "dotenv-fixed-unset-keeps-others"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["unset_key", "_other_entries"]
    statement := "On any file a successful unset_key keeps every other entry, and reports True exactly when the key was there."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.UnsetKeepsOthers
    thm := some ``Dotenv.Props.unsetKeepsOthers },
  -- fixes: cr-roundtrip
  { id := "dotenv-fixed-set-get-new-file"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["set_key", "get_key", "parse_value"]
    statement := "On a new file set_key accepts every plain key and variable-free value, CR included, and get_key returns it."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.SetGetNew
    thm := some ``Dotenv.Props.setGetNew },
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
    targetFns := ["parse_variables", "_closing_braces", "_expand"]
    statement := "${n:-${m}} gives n when non-empty, else m."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.NestedDefault
    thm := some ``Dotenv.Props.nestedDefault },
  -- fixes: bare-name-masks-env
  { id := "dotenv-fixed-bare-name-keeps-env"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["resolve_variables"]
    statement := "A name that only appears bare never hides the environment value from ${name}, with or without override."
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
  -- fixes: load-raises-on-bad-name, load-true-nothing-set
  { id := "dotenv-fixed-load-entries"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["load_dotenv", "DotEnv.set_as_environment_variables"]
    statement := "Loading returns, sets every acceptable entry whatever the others are, keeps existing ones without override, and is True exactly when some entry applies."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.LoadEntries
    thm := some ``Dotenv.Props.loadEntries },
  -- fixes: load-raises-on-bad-name
  { id := "dotenv-fixed-run-loads"
    sourceFile := "src/dotenv/cli.py"
    targetFns := ["run", "run_command", "_can_exec"]
    statement := "dotenv run reaches the command with every entry the OS can take."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.RunLoads
    thm := some ``Dotenv.Props.runLoads },
  -- fixes: find-dotenv-assert
  { id := "dotenv-fixed-find-from-caller"
    sourceFile := "src/dotenv/main.py"
    targetFns := ["find_dotenv"]
    statement := "find_dotenv returns the nearest file above the calling file, and gives up when no caller is on disk."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.FindsFromCaller
    thm := some ``Dotenv.Props.findsFromCaller },
  { id := "dotenv-fixed-parses-entries"
    sourceFile := "src/dotenv/parser.py"
    targetFns := ["parse_stream", "parse_binding"]
    statement := "A file of entries parses to exactly those entries."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ParsesEntries
    thm := some ``Dotenv.Props.parsesEntries },
  { id := "dotenv-fixed-parse-lossless"
    sourceFile := "src/dotenv/parser.py"
    targetFns := ["parse_stream", "parse_binding"]
    statement := "The originals concatenate to the input, and binding.line counts the newlines before it."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.ParseLines
    thm := some ``Dotenv.Props.parseLines },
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
  { id := "dotenv-fixed-interpolates"
    sourceFile := "src/dotenv/variables.py"
    targetFns := ["parse_variables", "Variable.resolve"]
    statement := "A value without $ is unchanged and ${NAME} expands to NAME's value."
    source := "python-dotenv.patch"
    status := .proven
    prop := ``Dotenv.Props.Interpolates
    thm := some ``Dotenv.Props.interpolates },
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
