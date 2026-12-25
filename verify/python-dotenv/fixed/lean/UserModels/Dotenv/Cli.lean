import UserModels.Dotenv.Main
import PyLean.TextLibs.ShlexModel

/-!
Mirror of the text-producing parts of `src/dotenv/cli.py` and of
`get_cli_string` in `src/dotenv/__init__.py` (after `python-dotenv.patch`).
-/

namespace Dotenv

open Dotenv.Parser PyLean

def truthy : Option Str → Bool
  | some s => !s.isEmpty
  | none => false

/-- `" " in value and not set(value) & set('"\\$`!')`. -/
def keepDouble (v : Str) : Bool :=
  v.contains 32 && !(v.any fun c => c == 34 || c == 92 || c == 36 || c == 96 || c == 33)

/-- The printed form of the value. -/
def cliValue (v : Str) : Str :=
  if keepDouble v then 34 :: v ++ [34] else TextLibs.Shlex.quoteS v

/-- The entries of `command`. -/
def cliWords (path action : Option Str) (words : List Str) (key value quote : Option Str) :
    List Str :=
  let q := TextLibs.Shlex.quoteS
  [cps "dotenv"] ++
  (if truthy quote then [cps "-q " ++ q (quote.getD [])] else []) ++
  (if truthy path then [cps "-f " ++ q (path.getD [])] else []) ++
  (if truthy action then
    words.map q ++
    (if truthy key then
      [q (key.getD [])] ++
      (match value with | some v => [cliValue v] | none => [])
    else [])
  else [])

/-- `shlex.split(action)`, evaluated only when `action` is truthy. -/
def actionWords (action : Option Str) : Py (List Str) :=
  if truthy action then TextLibs.Shlex.split (action.getD []) false true else .ok []

/-- `get_cli_string`. -/
def getCliString (path action key value quote : Option Str) : Py Str :=
  (actionWords action).map fun words =>
    List.intercalate [32] (cliWords path action words key value quote)

/-- Code point order, as Python's `sorted` on `str`. -/
def strLe : Str → Str → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: s, b :: t => if a < b then true else if b < a then false else strLe s t

inductive ListFormat where
  | simple | shell | export
  deriving Repr, DecidableEq

/-- `_shell_name = [A-Za-z_][A-Za-z0-9_]*`, used with `fullmatch`. -/
def isAlphaU (c : Nat) : Bool := (65 ≤ c && c ≤ 90) || (97 ≤ c && c ≤ 122) || c == 95
def isShellName : Str → Bool
  | [] => false
  | c :: r => isAlphaU c && r.all (fun d => isAlphaU d || (48 ≤ d && d ≤ 57))

/-- One `click.echo` of `list_values`. -/
def listLine (fmt : ListFormat) (k v : Str) : Str :=
  let pre := if fmt == .export then cps "export " else []
  let v := if fmt == .export || fmt == .shell then TextLibs.Shlex.quoteS v else v
  pre ++ k ++ 61 :: v

/-- Whether `list` prints the key at all. -/
def listable (fmt : ListFormat) (k : Str) : Bool := fmt == .simple || isShellName k

/-- What `list_values` prints on stdout (the `json` format is not modelled). -/
def listOutput (fmt : ListFormat) (values : Env) : Str :=
  let keys := (values.map (·.1)).mergeSort strLe
  keys.flatMap fun k =>
    match (values.find k).getD none with
    | some v => if listable fmt k then listLine fmt k v ++ [10] else []
    | none => []

/-- `get`, cli.py:144-154: `none` is `sys.exit(1)`. -/
def cliGet (values : Env) (key : Str) : Option Str :=
  match values.find key with
  | none => none
  | some v => v

/-- `_can_exec`. -/
def canExec (k v : Str) : Bool := !(k.contains 61) && !(k.contains 0) && !(v.contains 0)

/-- `cmd_env`: the filtered entries of `run`, applied to the environment. -/
def childEnv (override : Bool) (environ d : Env) : Env :=
  let kept := d.filter fun p =>
    p.2.isSome && canExec p.1 (p.2.getD []) && (override || (environ.find p.1).isNone)
  kept.foldl (fun e p => dictSet e p.1 p.2) environ

/-- What `posix.execve` rejects in one entry. Unlike `putenv`, it looks for `=` only
from the second character. Names and values here come from a UTF-8 file or the
environment, so they always encode. -/
def execveError (k v : Str) : Option PyExc :=
  if k.contains 0 || v.contains 0 then some (.valueError "embedded null byte")
  else if k.isEmpty || (k.drop 1).contains 61 then
    some (.valueError "illegal environment variable name")
  else none

/-- The first entry `os.execvpe` (cli.py:261) rejects while converting the environment. -/
def execError (e : Env) : Option PyExc := e.findSome? fun p => execveError p.1 (p.2.getD [])

/-- `run` up to the exec: the environment the child gets, or what `execvpe` raises. -/
def runEnv (override : Bool) (environ d : Env) : Py Env :=
  match execError (childEnv override environ d) with
  | some e => .error e
  | none => .ok (childEnv override environ d)

end Dotenv
