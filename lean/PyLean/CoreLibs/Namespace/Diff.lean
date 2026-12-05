import PyLean.DiffCore
import PyLean.CoreLibs.Namespace.Model

/-! Differential-testing handler for `corelibs` cases `namespace.<fn>` (difftest/namespace_diff.py).
The JSON encodings are documented in the generator. -/

namespace PyLean.CoreLibs.Namespace

open Lean PyLean PyLean.Diff

def arrOf (j : Json) : Except String (List Json) := do return (← j.getArr?).toList

def parseKey (j : Json) : Except String Key :=
  match j.getObjVal? "s" with
  | .ok s => Key.str <$> s.getStr?
  | .error _ => do Key.int <$> (← j.getObjVal? "i").getInt?

def parseVal (j : Json) : Except String Val :=
  match j.getObjVal? "i", j.getObjVal? "n", j.getObjVal? "o" with
  | .ok v, _, _ => Val.int <$> v.getInt?
  | _, .ok v, _ => Val.ns <$> v.getNat?
  | _, _, .ok v => Val.obj <$> v.getNat?
  | _, _, _ => .error "bad value"

def parseDict (j : Json) : Except String Dict := do
  (← arrOf j).mapM fun kv => do
    let l ← arrOf kv
    match l with
    | [k, v] => return (← parseKey k, ← parseVal v)
    | _ => throw "bad pair"

def parseType (j : Json) : Except String NsType := do
  let exact ← getBool j "exact"
  let name ← getStr j "name"
  let c ← field j "ctor"
  let ctor ← match c.getStr? with
    | .ok "default" => pure Ctor.default
    | _ =>
      match c.getObjVal? "prefill", c.getObjVal? "other", c.getObjVal? "raise" with
      | .ok d, _, _ => Ctor.prefill <$> parseDict d
      | _, .ok t, _ => Ctor.returnsOther <$> t.getStr?
      | _, _, .ok m => (fun m => Ctor.raises (.typeError m)) <$> m.getStr?
      | _, _, _ => throw "bad ctor"
  let module := (j.getObjValAs? String "module").toOption.getD "__main__"
  return { exact, name, ctor, module }

def parseHeap (j : Json) : Except String Heap := do
  (← arrOf j).mapM fun o => do return { ty := ← parseType (← field o "ty"), dict := ← parseDict (← field o "d") }

/-- An opaque object's behaviour: a heap effect run first, then `__repr__`'s result. -/
structure ObjSpec where
  repr : Except String String
  eff : Option (Bool × Nat × String × Int)
  eq : Except String Bool

def parseObj (j : Json) : Except String ObjSpec := do
  let repr ← match j.getObjVal? "repr" with
    | .ok s => Except.ok <$> s.getStr?
    | .error _ => do pure (Except.error (← getStr j "rraise"))
  let eff ← match j.getObjVal? "eff" with
    | .ok .null | .error _ => pure none
    | .ok e => do
      let l ← arrOf e
      match l with
      | [t, i, k] => do
        let t ← t.getStr?
        pure (some (t == "set", ← i.getNat?, ← k.getStr?, (0 : Int)))
      | [_, i, k, n] => pure (some (true, ← i.getNat?, ← k.getStr?, ← n.getInt?))
      | _ => throw "bad eff"
  let eq ← match j.getObjVal? "eq" with
    | .ok (.bool b) => pure (Except.ok b)
    | .ok s => do pure (Except.error (← s.getStr?))
    | .error _ => pure (Except.ok false)
  return { repr, eff, eq }

def dictRemove (d : Dict) (k : Key) : Dict := d.filter (·.1 ≠ k)

def applyEff (h : Heap) : Option (Bool × Nat × String × Int) → Heap
  | none => h
  | some (isSet, i, k, n) =>
    match h[i]? with
    | none => h
    | some o =>
      setDict h i (if isSet then dictSet o.dict (.str k) (.int n) else dictRemove o.dict (.str k))

def mkEnv (objs : List ObjSpec) : Env where
  objRepr o h :=
    match objs[o]? with
    | none => .error .modelFuel
    | some s =>
      let h' := applyEff h s.eff
      match s.repr with
      | .ok r => .ok (r, h')
      | .error m => .error (.valueError m)
  objEq o :=
    match objs[o]? with
    | none => .error .modelFuel
    | some s => match s.eq with | .ok b => .ok b | .error m => .error (.valueError m)

def encKey : Key → Json
  | .str s => Json.mkObj [("s", toJson s)]
  | .int n => Json.mkObj [("i", toJson n)]

def encVal : Val → Json
  | .int n => Json.mkObj [("i", toJson n)]
  | .ns i => Json.mkObj [("n", toJson i)]
  | .obj i => Json.mkObj [("o", toJson i)]

def encDict (d : Dict) : Json := Json.arr (d.map fun kv => Json.arr #[encKey kv.1, encVal kv.2]).toArray

def parseItem (j : Json) : Except String IterItem :=
  match j.getObjVal? "pair", j.getObjVal? "tup", j.getObjVal? "int", j.getObjVal? "set",
      j.getObjVal? "raise" with
  | .ok p, _, _, _, _ => do
    match ← arrOf p with
    | [k, v] => return .pair (← parseKey k) (← parseVal v)
    | _ => throw "bad pair"
  | _, .ok n, _, _, _ => IterItem.tup <$> n.getNat?
  | _, _, .ok n, _, _ => IterItem.notSeq <$> n.getInt?
  | _, _, _, .ok p, _ => do
    match ← arrOf p with
    | [k, v] => return .setAttr (← k.getStr?) (← parseVal v)
    | _ => throw "bad set"
  | _, _, _, _, .ok m => do return .raise (.valueError (← m.getStr?))
  | _, _, _, _, _ => .error "bad item"

def parseArg (j : Json) : Except String InitArg :=
  match j.getObjVal? "dict", j.getObjVal? "iter", j.getObjVal? "noiter" with
  | .ok d, _, _ => InitArg.dict <$> parseDict d
  | _, .ok l, _ => do return .iter (← (← arrOf l).mapM parseItem)
  | _, _, .ok t => InitArg.notIterable <$> t.getStr?
  | _, _, _ => .error "bad arg"

def parseOptDict (j : Json) (key : String) : Except String (Option Dict) :=
  match j.getObjVal? key with
  | .ok .null | .error _ => .ok none
  | .ok d => some <$> parseDict d

def encObj (h : Heap) (i : Nat) : Json :=
  match h[i]? with
  | some o => Json.mkObj [("ty", toJson (if o.ty.exact then "SimpleNamespace" else o.ty.name)),
      ("d", encDict o.dict)]
  | none => Json.null

def encCmp : CmpResult → Json
  | .bool b => toJson (if b then "True" else "False")
  | .notImplemented => toJson "NotImplemented"

def parseOp (s : String) : Except String CmpOp :=
  match s with
  | "lt" => .ok .lt | "le" => .ok .le | "eq" => .ok .eq | "ne" => .ok .ne
  | "gt" => .ok .gt | "ge" => .ok .ge | _ => .error "bad op"

def handler : Handler := fun fn j =>
  let run : Except String Json := do
    match fn with
    | "construct" =>
      let h ← parseHeap (← field j "heap")
      let ty ← parseType (← field j "ty")
      let args ← (← arrOf (← field j "args")).mapM parseArg
      let kw ← parseOptDict j "kwds"
      return encPy (fun (r : Heap × Nat) => encObj r.1 r.2) (construct h ty args kw)
    | "init" =>
      let h ← parseHeap (← field j "heap")
      let self ← getNat j "self"
      let args ← (← arrOf (← field j "args")).mapM parseArg
      let kw ← parseOptDict j "kwds"
      return encPy (fun h' => encObj h' self) (namespaceInit h self args kw)
    | "repr" =>
      let h ← parseHeap (← field j "heap")
      let objs ← (← arrOf (← field j "objs")).mapM parseObj
      let self ← getNat j "self"
      return encPy (fun (r : String × Heap) => toJson r.1) (nsRepr (mkEnv objs) (h.length + 1) [] h self)
    | "cmp" =>
      let h ← parseHeap (← field j "heap")
      let objs ← (← arrOf (← field j "objs")).mapM parseObj
      let self ← getNat j "self"
      let rhs ← match j.getObjVal? "other" with
        | .ok .null | .error _ => pure Operand.other
        | .ok v => Operand.ns <$> v.getNat?
      let op ← parseOp (← getStr j "op")
      return encPy encCmp (nsCompare (mkEnv objs) (h.length + 2) h self rhs op)
    | "copy" =>
      let h ← parseHeap (← field j "heap")
      let self ← getNat j "self"
      let red := namespaceReduce h self
      let cp := copyNs h self
      match red, cp with
      | .ok r, .ok (h', y) =>
        return Json.mkObj [("ok", Json.mkObj [("copy", encObj h' y),
          ("same_type", toJson (h[self]?.map (·.ty) == some r.cls)),
          ("args", toJson r.args.length), ("state_is_dict", toJson (r.stateOf == self)),
          ("orig", encObj h' self)])]
      | .error e, _ | _, .error e => return encPy (fun (_ : Unit) => Json.null) (.error e)
    | "replace" =>
      let h ← parseHeap (← field j "heap")
      let self ← getNat j "self"
      let nargs ← getNat j "nargs"
      let kw ← parseOptDict j "kwds"
      return encPy (fun (r : Heap × Nat) => Json.mkObj [("res", encObj r.1 r.2),
        ("orig", encObj r.1 self)]) (namespaceReplace h self nargs kw)
    | _ => throw s!"unknown fn {fn}"
  some run

end PyLean.CoreLibs.Namespace
