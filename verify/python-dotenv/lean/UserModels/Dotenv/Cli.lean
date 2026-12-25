import UserModels.Dotenv.Main
import PyLean.TextLibs.ShlexModel

/-!
Mirror of the text-producing parts of `src/dotenv/cli.py` and of
`get_cli_string` in `src/dotenv/__init__.py` (python-dotenv 1.2.4).
-/

namespace Dotenv

open Dotenv.Parser PyLean

def truthy : Option Str → Bool
  | some s => !s.isEmpty
  | none => false

/-- `str.strip()`. -/
def strip (s : Str) : Str := rstrip (s.dropWhile isSpace)

/-- `get_cli_string`, __init__.py:12-39. -/
def getCliString (path action key value quote : Option Str) : Str :=
  let command := [cps "dotenv"]
  let command := if truthy quote then command ++ [cps "-q " ++ quote.getD []] else command
  let command := if truthy path then command ++ [cps "-f " ++ path.getD []] else command
  let command :=
    if truthy action then
      let command := command ++ [action.getD []]
      if truthy key then
        let command := command ++ [key.getD []]
        if truthy value then
          let v := value.getD []
          if v.contains 32 then command ++ [34 :: v ++ [34]] else command ++ [v]
        else command
      else command
    else command
  strip (List.intercalate [32] command)

/-- Code point order, as Python's `sorted` on `str`. -/
def strLe : Str → Str → Bool
  | [], _ => true
  | _ :: _, [] => false
  | a :: s, b :: t => if a < b then true else if b < a then false else strLe s t

inductive ListFormat where
  | simple | shell | export
  deriving Repr, DecidableEq

/-- One `click.echo` of `list_values`, cli.py:106-112. -/
def listLine (fmt : ListFormat) (k v : Str) : Str :=
  let pre := if fmt == .export then cps "export " else []
  let v := if fmt == .export || fmt == .shell then TextLibs.Shlex.quoteS v else v
  pre ++ k ++ 61 :: v

/-- `list_values`, cli.py:96-112 (the `json` format is not modelled). -/
def listOutput (fmt : ListFormat) (values : Env) : Str :=
  let keys := (values.map (·.1)).mergeSort strLe
  keys.flatMap fun k =>
    match (values.find k).getD none with
    | some v => listLine fmt k v ++ [10]
    | none => []

/-- `get`, cli.py:144-154: `none` is `sys.exit(1)`. -/
def cliGet (values : Env) (key : Str) : Option Str :=
  match values.find key with
  | none => none
  | some v => v

/-- `cmd_env`, cli.py:201-205 and :235-236. -/
def childEnv (override : Bool) (environ d : Env) : Env :=
  let kept := d.filter fun p => p.2.isSome && (override || (environ.find p.1).isNone)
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
