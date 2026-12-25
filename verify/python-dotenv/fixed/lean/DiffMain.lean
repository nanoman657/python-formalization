import Romi.DiffCore
import Romi.Audit  -- built here so `Audit.lean` can load it
import UserModels.Dotenv.Cli

/-! JSON-lines driver for the difftest. Strings travel as arrays of code points. -/

open Lean Romi.Diff Dotenv Dotenv.Parser PyLean

private def str (j : Json) : Except String Str := do
  (← j.getArr?).toList.mapM Json.getNat?

private def arg (j : Json) (k : String) : Except String Str := do str (← field j k)

private def optStr (j : Json) : Except String (Option Str) :=
  match j with
  | .null => pure none
  | _ => some <$> str j

private def optArg (j : Json) (k : String) : Except String (Option Str) := do
  optStr (← field j k)

private def envArg (j : Json) (k : String) : Except String Env := do
  (← (← field j k).getArr?).toList.mapM fun p => do
    let a ← p.getArr?
    pure (← str a[0]!, ← optStr a[1]!)

private def jStr (s : Str) : Json := toJson s
private def jOpt : Option Str → Json
  | none => .null
  | some s => jStr s
private def jEnv (e : Env) : Json := .arr (e.map fun p => Json.arr #[jStr p.1, jOpt p.2]).toArray
private def jB (b : Binding) : Json :=
  .arr #[jOpt b.key, jOpt b.value, jStr b.original, toJson b.line, toJson b.error]
private def jExc (e : PyExc) : Json := excJson e.className e.message
private def jPy {α} (f : α → Json) : Py α → Json
  | .ok v => okJson f v
  | .error e => jExc e

private def errArg (j : Json) (k : String) : Except String (Option PyExc) := do
  match ← field j k with
  | .null => pure none
  | v => pure (some (.named (← v.getStr?) "injected"))

private def handler : Handler := fun fn j =>
  match fn with
  | "parse" => some do
    pure <| okJson (fun l => Json.arr (l.map jB).toArray) (parseStream (← arg j "text"))
  | "values" => some do
    pure <| okJson jEnv (dotenvValues (← getBool j "interpolate") (← envArg j "environ") (← arg j "text"))
  | "load" => some do
    let (env, r) := loadDotenv (← getBool j "override") (← getBool j "interpolate")
      (← envArg j "environ") (← arg j "text")
    pure <| okJson (fun (_ : Unit) => Json.arr #[jEnv env, jPy (toJson ·) r]) ()
  | "set_key" => some do
    pure <| jPy jStr (setKey (← arg j "mode") (← getBool j "export") (← arg j "raw")
      (← arg j "key") (← arg j "value"))
  | "unset_key" => some do
    pure <| jPy (fun p => Json.arr #[jOpt p.1, toJson p.2])
      (unsetKey (← optArg j "raw") (← arg j "key"))
  | "cli_string" => some do
    pure <| okJson jStr (getCliString (← optArg j "path") (← optArg j "action")
      (← optArg j "key") (← optArg j "value") (← optArg j "quote"))
  | "list" => some do
    let fmt ← match ← getStr j "format" with
      | "simple" => pure ListFormat.simple
      | "shell" => pure .shell
      | "export" => pure .export
      | o => throw o
    pure <| okJson jStr (listOutput fmt (← envArg j "values"))
  | "get" => some do
    pure <| okJson jOpt (cliGet (← envArg j "values") (← arg j "key"))
  | "run_env" => some do
    pure <| jPy jEnv (runEnv (← getBool j "override") (← envArg j "environ") (← envArg j "values"))
  | "warn_line" => some do
    pure <| okJson (fun l => toJson l)
      (((parseStream (← arg j "text")).filter (·.error)).map warnLine)
  | "interpolate" => some do
    pure <| okJson jStr (interpolate (← envArg j "environ") (← arg j "text"))
  | "disabled" => some do
    pure <| jPy (toJson ·) (loadDisabled (← optArg j "var"))
  | "newlines" => some do
    pure <| okJson jStr (universalNewlines (← arg j "raw"))
  | "rewrite" => some do
    let r : FsRun := ⟨← errArg j "open", ← errArg j "lstat", ← getBool j "regular",
      ← errArg j "mktemp", ← errArg j "body", ← errArg j "close", ← errArg j "chmod",
      ← errArg j "replace", ← getBool j "discard_fails"⟩
    let res := rewriteRun r (← arg j "old") (← arg j "new")
    pure <| okJson (fun (_ : Unit) => Json.arr
      #[jStr res.content, toJson (res.exc.map PyExc.className), toJson res.tempLeft]) ()
  | "walk_frames" => some do
    let st ← (← (← field j "stack").getArr?).toList.mapM fun p => do
      let a ← p.getArr?
      pure ({ filename := ← str a[0]!, onDisk := ← a[1]!.getBool? } : Frame)
    pure <| okJson jOpt (walkFrames (← arg j "self") st)
  | "find_up" => some do
    let dirs ← (← (← field j "dirs").getArr?).toList.mapM str
    let present ← (← (← field j "present").getArr?).toList.mapM str
    pure <| jPy jStr (findUp (present.contains ·) (· ++ cps "/.env") (← getBool j "raise") dirs)
  | _ => none

def main : IO Unit := runDriver [("dotenv", handler)]
