import UserModels.Dotenv.Parser

/-!
Mirror of `src/dotenv/variables.py` (python-dotenv 1.2.4) and `resolve_variables`,
`main.py:333-355`.

An environment is a list of `(name, value)` assignments read latest-first, which
is what successive `dict.update` calls give.
-/

namespace Dotenv

open Dotenv.Parser

inductive Atom where
  | lit (value : Str)
  | var (name : Str) (default : Option Str)
  deriving Repr, DecidableEq

/-- `[^\}:]`, variables.py:8. -/
def isNameChar (c : Nat) : Bool := !(c == 125 || c == 58)

/-- `_posix_variable` (variables.py:5-14) tried at the head of `s`:
name, default, and the text after the match. -/
def matchVar : Str → Option (Str × Option Str × Str)
  | 36 :: 123 :: r =>
    let name := r.takeWhile isNameChar
    match r.dropWhile isNameChar with
    | 125 :: t => some (name, none, t)
    | 58 :: 45 :: u =>
      let d := u.takeWhile (· != 125)
      match u.dropWhile (· != 125) with
      | 125 :: t => some (name, some d, t)
      | _ => none
    | _ => none
  | _ => none

/-- The `finditer` loop of `parse_variables`, variables.py:70-86. `lit` holds
`value[cursor:start]`, reversed. -/
def scanVars : Nat → Str → Str → List Atom
  | 0, _, _ => []
  | fuel + 1, lit, s =>
    match matchVar s with
    | some (name, d, t) =>
      let v := Atom.var name d :: scanVars fuel [] t
      if lit.isEmpty then v else Atom.lit lit.reverse :: v
    | none =>
      match s with
      | [] => if lit.isEmpty then [] else [Atom.lit lit.reverse]
      | c :: r => scanVars fuel (c :: lit) r

def parseVariables (value : Str) : List Atom := scanVars (value.length + 1) [] value

abbrev Env := List (Str × Option Str)

/-- `env.get(name)`: the latest assignment, `none` if absent. -/
def Env.find (e : Env) (name : Str) : Option (Option Str) :=
  (e.reverse.find? (·.1 == name)).map (·.2)

/-- `Literal.resolve` (variables.py:44-45) and `Variable.resolve` (:64-67). -/
def Atom.resolve (env : Env) : Atom → Str
  | .lit v => v
  | .var name default =>
    let d := default.getD []
    match env.find name with
    | some result => result.getD []
    | none => d

/-- `"".join(atom.resolve(env) for atom in atoms)`, main.py:351. -/
def interpolate (env : Env) (value : Str) : Str :=
  (parseVariables value).flatMap (Atom.resolve env)

/-- `d[name] = v` on an insertion-ordered `dict`. -/
def dictSet (d : Env) (name : Str) (v : Option Str) : Env :=
  if d.any (·.1 == name) then d.map (fun p => if p.1 == name then (name, v) else p)
  else d ++ [(name, v)]

def dictOf (kvs : Env) : Env := kvs.foldl (fun d p => dictSet d p.1 p.2) []

/-- One iteration of the loop of `resolve_variables`, main.py:339-353. -/
def resolveStep (override : Bool) (environ new : Env) (p : Str × Option Str) : Env :=
  match p.2 with
  | none => dictSet new p.1 none
  | some value =>
    let env := if override then environ ++ new else new ++ environ
    dictSet new p.1 (some (interpolate env value))

/-- `resolve_variables`, main.py:333-355. -/
def resolveVariables (override : Bool) (environ values : Env) : Env :=
  values.foldl (resolveStep override environ) []

end Dotenv
