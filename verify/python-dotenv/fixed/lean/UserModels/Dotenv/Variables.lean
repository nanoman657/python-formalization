import UserModels.Dotenv.Parser

/-!
Mirror of `src/dotenv/variables.py` and `resolve_variables` after `python-dotenv.patch`.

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

/-- `_find_close`: the body of a default and the text after the `}` that closes it,
counting nested `${`. -/
def findClose : Nat → Str → Option (Str × Str)
  | _, [] => none
  | level, 36 :: 123 :: r =>
    (findClose (level + 1) r).map fun p => (36 :: 123 :: p.1, p.2)
  | level, c :: r =>
    if c == 125 then
      match level with
      | 0 => some ([], r)
      | l + 1 => (findClose l r).map fun p => (c :: p.1, p.2)
    else (findClose level r).map fun p => (c :: p.1, p.2)

/-- `_posix_variable` tried at the head of `s`, then the `_find_close` adjustment of
`parse_variables`: name, default, and the text after the match. -/
def matchVar : Str → Option (Str × Option Str × Str)
  | 36 :: 123 :: r =>
    let name := r.takeWhile isNameChar
    match r.dropWhile isNameChar with
    | 125 :: t => some (name, none, t)
    | 58 :: 45 :: u =>
      let d := u.takeWhile (· != 125)
      match u.dropWhile (· != 125) with
      | 125 :: t =>
        match findClose 0 u with
        | some (d', t') => some (name, some d', t')
        | none => some (name, some d, t)
      | _ => none
    | _ => none
  | _ => none

/-- The `search` loop of `parse_variables`. `lit` holds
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

/-- `Literal.resolve` and `Variable.resolve`; `sub` expands a default. -/
def Atom.resolve (sub : Str → Str) (env : Env) : Atom → Str
  | .lit v => v
  | .var name none => ((env.find name).getD none).getD []
  | .var name (some d) =>
    match (env.find name).getD none with
    | some (c :: r) => c :: r
    | _ => sub d

/-- `_expand(value, env, depth)`. -/
def expand (env : Env) : Nat → Str → Str
  | 0, value => value
  | depth + 1, value => (parseVariables value).flatMap (Atom.resolve (expand env depth) env)

/-- `_MAX_DEFAULT_DEPTH`. -/
def maxDefaultDepth : Nat := 32

/-- `"".join(atom.resolve(env) for atom in atoms)` in `resolve_variables`. -/
def interpolate (env : Env) (value : Str) : Str :=
  (parseVariables value).flatMap (Atom.resolve (expand env maxDefaultDepth) env)

/-- `d[name] = v` on an insertion-ordered `dict`. -/
def dictSet (d : Env) (name : Str) (v : Option Str) : Env :=
  if d.any (·.1 == name) then d.map (fun p => if p.1 == name then (name, v) else p)
  else d ++ [(name, v)]

def dictOf (kvs : Env) : Env := kvs.foldl (fun d p => dictSet d p.1 p.2) []

/-- One iteration of the loop of `resolve_variables`. -/
def resolveStep (override : Bool) (environ new : Env) (p : Str × Option Str) : Env :=
  match p.2 with
  | none => dictSet new p.1 none
  | some value =>
    let defined := new.filter (·.2.isSome)
    let env := if override then environ ++ defined else defined ++ environ
    dictSet new p.1 (some (interpolate env value))

/-- `resolve_variables`. -/
def resolveVariables (override : Bool) (environ values : Env) : Env :=
  values.foldl (resolveStep override environ) []

end Dotenv
