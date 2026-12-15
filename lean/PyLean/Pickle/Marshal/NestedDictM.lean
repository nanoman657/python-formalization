import PyLean.Pickle.Marshal.NestedDictS

/-!
# Dicts whose keys are atoms or `str` objects: the reader specification

`NestedDictS` handles a dict whose keys are all `str`. Here a key is either one of the singleton constants
(`KD.a`, read without allocating, and compared with the keys already present by identity or by number: `False` and
`True` are the integers 0 and 1, and none of them equals a `str`) or a `str` object (`KD.s`), in any mixture.
`KeyRep` says how the key reads back, `KM` that the keys read so far have the kinds listed, and `dictLoopM_specs`
is the item loop with the heap laid out as the reader allocates it: a `str` key's object, then the value's objects.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- An item of a tuple key: a constant, a leaf object (int, string, bytes, float), or a nested tuple of items. -/
inductive TI where
  | a (v : Val)
  | o (ob : Obj)
  | t (ns : List TI)

/-- The kind of a dict key: a singleton constant, a leaf object, or a (possibly nested) tuple. -/
inductive KD where
  | a (v : Val)
  | s (t : List Nat)
  | i (n : Int)
  | b (t : List Nat)
  | t (ns : List TI)
  | f (x : Binary64.F64)

def bytesSpec (b : List Nat) : RSpec :=
  ⟨115 :: (longLE b.length ++ b), fun _ => [.bytes b], fun base => .ref base, 0, 1⟩

def floatSpec (x : Binary64.F64) : RSpec :=
  ⟨103 :: leBytes8 x, fun _ => [.float x], fun base => .ref base, 0, 1⟩

def intSpec (x : Int) : RSpec := ⟨intBytes x 0, fun _ => [.int x], fun b => .ref b, 0, 1⟩

/-- The integer a key compares equal to: `False` and `True` are 0 and 1, an int is itself, the others have none. -/
def kn : KD → Option Int
  | .a .false => some 0
  | .a .true => some 1
  | .a _ => none
  | .s _ => none
  | .i n => some n
  | .b _ => none
  | .t _ => none
  | .f _ => none

def fnum : KD → Option Binary64.F64
  | .f x => some x
  | _ => none

/-- Two key kinds that `PyDict_SetItem` keeps apart: different kinds, and no value in common (two integers are
equal when they are the same, a float and an integer by `float_richcompare`, two floats by IEEE equality, so a
NaN equals nothing). -/
def KDsep (d k : KD) : Prop :=
  d ≠ k ∧ (∀ m, kn d = some m → kn k = some m → False) ∧
    (∀ x y, fnum d = some x → fnum k = some y → fEq x y = false) ∧
    (∀ x m, fnum d = some x → kn k = some m → fiEq x m = false) ∧
    (∀ m x, kn d = some m → fnum k = some x → fiEq x m = false)

/-- The key kind of a tuple item. -/
def toKD : TI → KD
  | .a v => .a v
  | .o (.int n) => .i n
  | .o (.str t _) => .s t
  | .o (.bytes t) => .b t
  | .o (.float x) => .f x
  | .o _ => .a .none
  | .t ns => .t ns

def itemRoot : TI → Nat → Val
  | .a v, _ => v
  | .o _, c => .ref c
  | .t [], _ => .emptyTuple
  | .t (_ :: _), c => .ref c

mutual
  def adv : TI → Nat
    | .a _ => 0
    | .o _ => 1
    | .t [] => 0
    | .t (i :: r) => 1 + adv i + advL r

  def advL : List TI → Nat
    | [] => 0
    | i :: r => adv i + advL r
end

mutual
  /-- Nesting depth of a tuple item (0 for atoms and leaf objects, `1 + max` for tuples). -/
  def tiDepth : TI → Nat
    | .a _ => 0
    | .o _ => 0
    | .t ns => 1 + tisDepth ns

  def tisDepth : List TI → Nat
    | [] => 0
    | i :: r => max (tiDepth i) (tisDepth r)
end

/-- Nesting depth of a dict key (0 for atoms and leaf objects, `1 + tisDepth ns` for tuples). -/
def kdDepth : KD → Nat
  | .t ns => 1 + tisDepth ns
  | _ => 0

mutual
  /-- Two tuple items that `PyObject_RichCompareBool` tells apart: nested tuples by `TSep`, otherwise `KDsep`. -/
  def TIsep : TI → TI → Prop
    | .t ns, .t ms => TSep ns ms
    | i, j => KDsep (toKD i) (toKD j)

  /-- Two item lists of a tuple key that `tuple_richcompare` tells apart: the lists have different lengths, or
  some position has separate items (`TIsep`), even if earlier items are equal across types (e.g. `True` and `1`). -/
  def TSep : List TI → List TI → Prop
    | [], [] => False
    | i :: r, j :: s => TIsep i j ∨ TSep r s
    | [], _ :: _ => True
    | _ :: _, [] => True
end

mutual
  theorem TIsep_irrefl : ∀ i : TI, ¬ TIsep i i
    | .a v => fun h => h.1 rfl
    | .o ob => fun h => h.1 rfl
    | .t ns => TSep_irrefl ns

  theorem TSep_irrefl : ∀ ns : List TI, ¬ TSep ns ns
    | [] => by simp [TSep]
    | i :: r => by
      intro h
      simp only [TSep] at h
      rcases h with h | h
      · exact TIsep_irrefl i h
      · exact TSep_irrefl r h
end

/-- Two keys that `PyDict_SetItem` keeps apart: `KDsep`, and for two tuples `TSep`. -/
def KDsep2 (d k : KD) : Prop := KDsep d k ∧ ∀ ns ms, d = .t ns → k = .t ms → TSep ns ms

theorem TIsep_to_KDsep2 (i j : TI) (h : TIsep i j) : KDsep2 (toKD i) (toKD j) := by
  cases i with
  | a v =>
    cases j with
    | a w => exact ⟨h, fun _ _ h1 => by simp [toKD] at h1⟩
    | o ob => exact ⟨h, fun _ _ h1 => by simp [toKD] at h1⟩
    | t ms => exact ⟨h, fun _ _ h1 => by simp [toKD] at h1⟩
  | o ob =>
    cases j with
    | a w => exact ⟨h, fun _ _ h1 h2 => by simp [toKD] at h2⟩
    | o ob' => exact ⟨h, fun _ _ h1 h2 => by cases ob' <;> simp [toKD] at h2⟩
    | t ms => exact ⟨h, fun _ _ h1 => by cases ob <;> simp [toKD] at h1⟩
  | t ns =>
    cases j with
    | a w => exact ⟨h, fun _ _ _ h2 => by simp [toKD] at h2⟩
    | o ob => exact ⟨h, fun _ _ _ h2 => by cases ob <;> simp [toKD] at h2⟩
    | t ms =>
      have hne : ns ≠ ms := fun e => TSep_irrefl ns (e ▸ h)
      refine ⟨⟨by simp [toKD, hne], by simp [toKD, kn], by simp [toKD, fnum], by simp [toKD, fnum], by simp [toKD, kn]⟩, ?_⟩
      intro ns' ms' h1 h2
      simp [toKD] at h1 h2
      subst h1; subst h2
      exact h

/-- The leaf objects a tuple key may hold: ints, (non-interned) strings, bytes and floats. -/
def LeafObj (o : Obj) : Prop := (∃ n, o = .int n) ∨ (∃ t, o = .str t false) ∨ (∃ t, o = .bytes t) ∨ ∃ x, o = .float x

def objSpec (version : Int) : Obj → RSpec
  | .int n => intSpec n
  | .str t _ => strSpec version t
  | .bytes t => bytesSpec t
  | .float x => floatSpec x
  | _ => atomSpec .none

mutual
  def LeafTI : TI → Prop
    | .a v => IsAtom v
    | .o ob => LeafObj ob
    | .t ns => LeafTIs ns

  def LeafTIs : List TI → Prop
    | [] => True
    | i :: r => LeafTI i ∧ LeafTIs r
end

theorem LeafTIs_iff : ∀ ns : List TI, LeafTIs ns ↔ ∀ i ∈ ns, LeafTI i
  | [] => by simp [LeafTIs]
  | i :: r => by simp [LeafTIs, LeafTIs_iff r]

def emptyTupleSpec (version : Int) : RSpec :=
  if 4 ≤ version then ⟨[41, 0], fun _ => [], fun _ => .emptyTuple, 1, 1⟩
  else ⟨40 :: longLE 0, fun _ => [], fun _ => .emptyTuple, 1, 1⟩

theorem emptyTupleSpec_ok (cfg : Cfg) (version : Int) : (emptyTupleSpec version).ok cfg := by
  intro depth fuel s rest hd hf hs hR
  by_cases hv : 4 ≤ version
  · simp only [emptyTupleSpec, hv, ite_true] at hd hf hs ⊢
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have hdep : ¬ (depth + 1 > maxDepth) := by omega
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = 0 :: rest := by
      show s.data.drop (s.pos + 1) = _
      exact drop_succ_of s _ _ hs
    have e1 := rByte_run { s with pos := s.pos + 1 } 0 rest hs1 (by omega)
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
    show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) false n : RM (Option Val)).run _ = _
    have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    erw [hb, e1]
    simp only [bind, Except.bind]
    show (readTuple cfg (f + 1) (depth + 1) false 0).run { s with pos := s.pos + 1 + 1 } = _
    simp [readTuple, rRefIf, Nat.add_assoc]; rfl
  · simp only [emptyTupleSpec, hv, ite_false] at hd hf hs ⊢
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have hdep : ¬ (depth + 1 > maxDepth) := by omega
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE 0 ++ rest := by
      show s.data.drop (s.pos + 1) = _
      exact drop_succ_of s _ _ hs
    have hlen : 4 ≤ s.data.length - (s.pos + 1) := by
      have := congrArg List.length hs1
      simp [longLE] at this
      omega
    have e1 : rLong.run { s with pos := s.pos + 1 } = .ok (0, { s with pos := s.pos + 1 + 4 }) := by
      rw [rLong_run]
      simp [hs1, show ¬ (s.data.length - (s.pos + 1) < 4) by omega, longLE, leNat, signed]
    rw [rObject]
    simp only [StateT.run_bind]
    rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
    show (StateT.bind rLong fun n => StateT.bind (checkSize n "tuple") fun n' => readTuple cfg (f + 1) (depth + 1) false n' : RM (Option Val)).run _ = _
    have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    erw [hb, e1]
    simp only [bind, Except.bind]
    erw [hb]
    simp only [checkSize, show ¬ ((0 : Int) < 0) by omega, ite_false, pure, StateT.pure, Except.pure, bind, Except.bind]
    show (readTuple cfg (f + 1) (depth + 1) false 0).run { s with pos := s.pos + 1 + 4 } = _
    simp [readTuple, rRefIf, longLE, Nat.add_assoc]; rfl

def tiSpec (version : Int) : TI → RSpec
  | .a v => atomSpec v
  | .o ob => objSpec version ob
  | .t ns =>
    if ns.isEmpty then emptyTupleSpec version
    else if 4 ≤ version ∧ ns.length < 256 then tupleSSpec (ns.map (tiSpec version))
    else tupleLSpec (ns.map (tiSpec version))

/-- The values of a tuple key's items when its objects are read from address `c` on. -/
def rootsT : Nat → List TI → List Val
  | _, [] => []
  | c, i :: r => itemRoot i c :: rootsT (c + adv i) r

mutual
  /-- The objects a single tuple item allocates, starting at address `c`. -/
  def layTI (c : Nat) : TI → List Obj
    | .a _ => []
    | .o ob => [ob]
    | .t [] => []
    | .t (i :: r) => .tuple ((rootsT (c + 1) (i :: r)).map some) :: layT (c + 1) (i :: r)

  /-- The objects a tuple key's items allocate, starting at address `c`. -/
  def layT (c : Nat) : List TI → List Obj
    | [] => []
    | i :: r => layTI c i ++ layT (c + adv i) r
end

mutual
  theorem layTI_length (c : Nat) : ∀ i : TI, (layTI c i).length = adv i
    | .a _ => rfl
    | .o _ => rfl
    | .t [] => rfl
    | .t (i :: r) => by simp [layTI, adv, advL, layT_length (c + 1) (i :: r), Nat.add_comm, Nat.add_assoc]

  theorem layT_length (c : Nat) : ∀ ns : List TI, (layT c ns).length = advL ns
    | [] => rfl
    | i :: r => by simp [layT, advL, layTI_length c i, layT_length (c + adv i) r]
end

theorem rootsT_length : ∀ (c : Nat) (its : List TI), (rootsT c its).length = its.length
  | _, [] => rfl
  | c, i :: r => by simp [rootsT, rootsT_length (c + adv i) r]

def keySpec (version : Int) : KD → RSpec
  | .a v => atomSpec v
  | .s t => strSpec version t
  | .i n => intSpec n
  | .b t => bytesSpec t
  | .f x => floatSpec x
  | .t [] => emptyTupleSpec version
  | .t (i :: r) =>
    if 4 ≤ version ∧ (i :: r).length < 256 then tupleSSpec ((i :: r).map (tiSpec version))
    else tupleLSpec ((i :: r).map (tiSpec version))

/-- The addresses `c, c+1, ...` of `n` consecutive objects. -/
def refsFrom : Nat → Nat → List Val
  | _, 0 => []
  | c, n + 1 => .ref c :: refsFrom (c + 1) n

theorem refsFrom_length (c n : Nat) : (refsFrom c n).length = n := by
  induction n generalizing c with
  | zero => rfl
  | succ n ih => simp [refsFrom, ih]

theorem tiSpec_root (version : Int) (i : TI) (hl : LeafTI i) (c : Nat) :
    (tiSpec version i).root c = itemRoot i c := by
  cases i with
  | a v => simp [tiSpec, atomSpec, itemRoot]
  | o ob =>
    rcases hl with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;>
      simp [tiSpec, objSpec, intSpec, strSpec, bytesSpec, floatSpec, itemRoot]
  | t ns =>
    cases ns with
    | nil => by_cases hv : 4 ≤ version <;> simp [tiSpec, emptyTupleSpec, hv, itemRoot]
    | cons i r =>
      by_cases hc : 4 ≤ version ∧ r.length + 1 < 256 <;> simp [tiSpec, hc, tupleSSpec, tupleLSpec, itemRoot]

mutual
  theorem tiSpec_lay (version : Int) : ∀ (i : TI) (c : Nat), LeafTI i →
      (tiSpec version i).lay c = layTI c i
    | .a v, _, _ => by simp [tiSpec, atomSpec, layTI]
    | .o ob, _, hl => by
      rcases hl with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;>
        simp [tiSpec, objSpec, intSpec, strSpec, bytesSpec, floatSpec, layTI]
    | .t [], _, _ => by
      by_cases hv : 4 ≤ version <;> simp [tiSpec, emptyTupleSpec, hv, layTI]
    | .t (i :: r), c, hl => by
      have hlay := layAll_tis version (i :: r) (c + 1) hl
      have hrt := rootsAll_tis version (i :: r) (c + 1) hl
      by_cases hc : 4 ≤ version ∧ r.length + 1 < 256 <;>
        simp only [tiSpec, List.isEmpty_cons, Bool.false_eq_true, ite_false, List.length_cons, hc, and_self, ite_true,
          tupleSSpec, tupleLSpec, layTI, hlay, hrt, List.singleton_append]

  theorem layAll_tis (version : Int) : ∀ (its : List TI) (c : Nat), LeafTIs its →
      layAll (its.map (tiSpec version)) c = layT c its
    | [], _, _ => rfl
    | i :: r, c, ⟨hi, hr⟩ => by
      have h1 := tiSpec_lay version i c hi
      have h2 := layAll_tis version r (c + adv i) hr
      simp [layAll, layT, h1, layTI_length c i, h2]

  theorem rootsAll_tis (version : Int) : ∀ (its : List TI) (c : Nat), LeafTIs its →
      rootsAll (its.map (tiSpec version)) c = rootsT c its
    | [], _, _ => rfl
    | i :: r, c, ⟨hi, hr⟩ => by
      have h1 := tiSpec_lay version i c hi
      have h2 := rootsAll_tis version r (c + adv i) hr
      simp [rootsAll, rootsT, tiSpec_root version i hi c, h1, layTI_length c i, h2]
end

theorem keySpec_t_lay (version : Int) (i : TI) (r : List TI) (hl : ∀ x ∈ i :: r, LeafTI x) (b : Nat) :
    (keySpec version (.t (i :: r))).lay b = [.tuple ((rootsT (b + 1) (i :: r)).map some)] ++ layT (b + 1) (i :: r) := by
  have hl' : LeafTIs (i :: r) := (LeafTIs_iff (i :: r)).mpr hl
  by_cases hc : 4 ≤ version ∧ r.length + 1 < 256
  · simp only [keySpec, List.length_cons, hc, and_self, ite_true, tupleSSpec, layAll_tis version (i :: r) _ hl', rootsAll_tis version (i :: r) _ hl']
  · simp only [keySpec, List.length_cons, hc, ite_false, tupleLSpec, layAll_tis version (i :: r) _ hl', rootsAll_tis version (i :: r) _ hl']

theorem keySpec_t_root (version : Int) (i : TI) (r : List TI) (b : Nat) :
    (keySpec version (.t (i :: r))).root b = .ref b := by
  by_cases hc : 4 ≤ version ∧ r.length + 1 < 256
  · simp [keySpec, hc, tupleSSpec]
  · simp [keySpec, hc, tupleLSpec]

mutual
  /-- A single tuple item is realized at address `c` in `h`. -/
  def TiAt (h : Heap) (c : Nat) : TI → Prop
    | .a v => IsAtom v
    | .o ob => c < h.length ∧ LeafObj ob ∧ h.get c = ob
    | .t [] => True
    | .t (i :: r) => c < h.length ∧ h.get c = .tuple ((rootsT (c + 1) (i :: r)).map some) ∧ TisAt h (c + 1) (i :: r)

  /-- The items are realized consecutively starting at `c`. -/
  def TisAt (h : Heap) : Nat → List TI → Prop
    | _, [] => True
    | c, i :: r => TiAt h c i ∧ TisAt h (c + adv i) r
end

def KDgood : KD → Prop
  | .a v => AtomB v
  | .s _ => True
  | .i _ => True
  | .b _ => True
  | .t os => ∀ i ∈ os, LeafTI i
  | .f _ => True

/-- How a key of kind `kd` reads back in the heap `h`. -/
def KeyRep (h : Heap) : KD → Val → Prop
  | .a v, R => R = v ∧ IsAtom v
  | .s t, R => ∃ q, R = .ref q ∧ h.get q = .str t false
  | .i n, R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .int n
  | .b t, R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .bytes t
  | .f x, R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .float x
  | .t [], R => R = .emptyTuple
  | .t (i :: r), R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .tuple ((rootsT (q + 1) (i :: r)).map some) ∧ TisAt h (q + 1) (i :: r)

def KM (h : Heap) : List (Val × Val) → List KD → Prop
  | [], [] => True
  | (k, _) :: kvs, d :: ds => KeyRep h d k ∧ KM h kvs ds
  | _, _ => False

theorem pyEq_atom_str (h : Heap) (es : Nat) (v : Val) (q : Nat) (t : List Nat) (hv : IsAtom v)
    (hq : h.get q = .str t false) : pyEq h (es + 1) v (.ref q) = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems, hq]

theorem pyEq_str_atom (h : Heap) (es : Nat) (v : Val) (q : Nat) (t : List Nat) (hv : IsAtom v)
    (hq : h.get q = .str t false) : pyEq h (es + 1) (.ref q) v = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems, hq]

theorem pyEq_atom_int (h : Heap) (es : Nat) (v : Val) (q : Nat) (n : Int) (hv : IsAtom v)
    (hq : h.get q = .int n) (h0 : v = .false → n ≠ 0) (h1 : v = .true → n ≠ 1) :
    pyEq h (es + 1) v (.ref q) = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · have := h0 rfl; simp [pyEq, numOf, tupleItems, hq, numEq, realEq, Ne.symm this]
  · have := h1 rfl; simp [pyEq, numOf, tupleItems, hq, numEq, realEq, Ne.symm this]

theorem pyEq_int_atom (h : Heap) (es : Nat) (v : Val) (q : Nat) (n : Int) (hv : IsAtom v)
    (hq : h.get q = .int n) (h0 : v = .false → n ≠ 0) (h1 : v = .true → n ≠ 1) :
    pyEq h (es + 1) (.ref q) v = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · have := h0 rfl; simp [pyEq, numOf, tupleItems, hq, numEq, realEq, this]
  · have := h1 rfl; simp [pyEq, numOf, tupleItems, hq, numEq, realEq, this]

theorem pyEq_int_str (h : Heap) (es : Nat) (p q : Nat) (n : Int) (t : List Nat) (hp : h.get p = .int n)
    (hq : h.get q = .str t false) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_str_int (h : Heap) (es : Nat) (p q : Nat) (n : Int) (t : List Nat) (hp : h.get p = .str t false)
    (hq : h.get q = .int n) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_ints (h : Heap) (es : Nat) (p q : Nat) (n m : Int) (hp : h.get p = .int n)
    (hq : h.get q = .int m) (hne : n ≠ m) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq; exact hne rfl
  simp [pyEq, numOf, tupleItems, hp, hq, hpq, numEq, realEq, hne]

theorem pyEq_atom_bytes (h : Heap) (es : Nat) (v : Val) (q : Nat) (t : List Nat) (hv : IsAtom v)
    (hq : h.get q = .bytes t) : pyEq h (es + 1) v (.ref q) = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems, hq]

theorem pyEq_bytes_atom (h : Heap) (es : Nat) (v : Val) (q : Nat) (t : List Nat) (hv : IsAtom v)
    (hq : h.get q = .bytes t) : pyEq h (es + 1) (.ref q) v = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems, hq]

theorem pyEq_str_bytes (h : Heap) (es : Nat) (p q : Nat) (s t : List Nat) (hp : h.get p = .str s false)
    (hq : h.get q = .bytes t) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_bytes_str (h : Heap) (es : Nat) (p q : Nat) (s t : List Nat) (hp : h.get p = .bytes t)
    (hq : h.get q = .str s false) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_int_bytes (h : Heap) (es : Nat) (p q : Nat) (n : Int) (t : List Nat) (hp : h.get p = .int n)
    (hq : h.get q = .bytes t) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_bytes_int (h : Heap) (es : Nat) (p q : Nat) (n : Int) (t : List Nat) (hp : h.get p = .bytes t)
    (hq : h.get q = .int n) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_bytess (h : Heap) (es : Nat) (p q : Nat) (s t : List Nat) (hp : h.get p = .bytes s)
    (hq : h.get q = .bytes t) (hne : s ≠ t) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq; exact hne rfl
  simp [pyEq, numOf, tupleItems, hp, hq, hpq, hne]

theorem map_some_inj : ∀ (l l' : List Val), l.map some = l'.map some → l = l'
  | [], [], _ => rfl
  | a :: l, b :: l', h => by
    simp only [List.map_cons, List.cons.injEq, Option.some.injEq] at h
    rw [h.1, map_some_inj l l' h.2]
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

theorem rootsT_inj (h : Heap) : ∀ (ns ms : List TI) (c : Nat), TisAt h c ns → TisAt h c ms →
    rootsT c ns = rootsT c ms → ns = ms
  | [], [], _, _, _, _ => rfl
  | [], _ :: _, _, _, _, he => by
    have := congrArg List.length he; simp [rootsT_length] at this
  | _ :: _, [], _, _, _, he => by
    have := congrArg List.length he; simp [rootsT_length] at this
  | i :: ns, j :: ms, c, ⟨hi, r1⟩, ⟨hj, r2⟩, he => by
    simp only [rootsT, List.cons.injEq] at he
    have hij : i = j := by
      cases i with
      | a v =>
        cases j with
        | a w => simp only [itemRoot] at he; exact congrArg TI.a he.1
        | o _ => rcases hi with rfl | rfl | rfl | rfl | rfl <;> cases he.1
        | t ms1 =>
          cases ms1 <;> (rcases hi with rfl | rfl | rfl | rfl | rfl <;> cases he.1)
      | o ob =>
        cases j with
        | a w => rcases hj with rfl | rfl | rfl | rfl | rfl <;> cases he.1
        | o ob' =>
          obtain ⟨_, _, h1⟩ := hi; obtain ⟨_, _, h2⟩ := hj
          rw [h1] at h2; exact congrArg TI.o h2
        | t ms1 =>
          cases ms1 with
          | nil => cases he.1
          | cons i2 r2' =>
            obtain ⟨_, lo, h1⟩ := hi; obtain ⟨_, h2, _⟩ := hj
            rw [h1] at h2
            rcases lo with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> cases h2
      | t ns1 =>
        cases ns1 with
        | nil =>
          cases j with
          | a w => rcases hj with rfl | rfl | rfl | rfl | rfl <;> cases he.1
          | o _ => cases he.1
          | t ms1 =>
            cases ms1 with
            | nil => rfl
            | cons _ _ => cases he.1
        | cons i1 r1' =>
          cases j with
          | a w => rcases hj with rfl | rfl | rfl | rfl | rfl <;> cases he.1
          | o ob' =>
            obtain ⟨_, h1, _⟩ := hi; obtain ⟨_, lo, h2⟩ := hj
            rw [h1] at h2
            rcases lo with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> cases h2
          | t ms1 =>
            cases ms1 with
            | nil => cases he.1
            | cons i2 r2' =>
              obtain ⟨_, h1, hi1⟩ := hi; obtain ⟨_, h2, hi2⟩ := hj
              rw [h1] at h2
              exact congrArg TI.t (rootsT_inj h (i1 :: r1') (i2 :: r2') (c + 1) hi1 hi2 (map_some_inj _ _ (Obj.tuple.inj h2)))
    subst hij
    exact congrArg (List.cons i) (rootsT_inj h ns ms (c + adv i) r1 r2 he.2)

theorem pyEq_atom_tup (h : Heap) (es : Nat) (v : Val) (q : Nat) (T : List (Option Val)) (hv : IsAtom v)
    (hq : h.get q = .tuple T) : pyEq h (es + 1) v (.ref q) = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems, hq]

theorem pyEq_tup_atom (h : Heap) (es : Nat) (v : Val) (q : Nat) (T : List (Option Val)) (hv : IsAtom v)
    (hq : h.get q = .tuple T) : pyEq h (es + 1) (.ref q) v = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems, hq]

theorem pyEq_str_tup (h : Heap) (es : Nat) (p q : Nat) (s : List Nat) (T : List (Option Val)) (hp : h.get p = .str s false)
    (hq : h.get q = .tuple T) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_tup_str (h : Heap) (es : Nat) (p q : Nat) (s : List Nat) (T : List (Option Val)) (hp : h.get p = .tuple T)
    (hq : h.get q = .str s false) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_int_tup (h : Heap) (es : Nat) (p q : Nat) (n : Int) (T : List (Option Val)) (hp : h.get p = .int n)
    (hq : h.get q = .tuple T) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_tup_int (h : Heap) (es : Nat) (p q : Nat) (n : Int) (T : List (Option Val)) (hp : h.get p = .tuple T)
    (hq : h.get q = .int n) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_bytes_tup (h : Heap) (es : Nat) (p q : Nat) (t : List Nat) (T : List (Option Val)) (hp : h.get p = .bytes t)
    (hq : h.get q = .tuple T) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_tup_bytes (h : Heap) (es : Nat) (p q : Nat) (t : List Nat) (T : List (Option Val)) (hp : h.get p = .tuple T)
    (hq : h.get q = .bytes t) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem forM_ok_of {α : Type} (f : α → Py Unit) : ∀ l : List α, (∀ x ∈ l, f x = .ok ()) → l.forM f = .ok ()
  | [], _ => rfl
  | x :: l, h => by
    have ih := forM_ok_of f l (fun y hy => h y (by simp [hy]))
    simp [List.forM_cons, h x (by simp)]
    simp only [bind, Except.bind]
    exact ih

-- Hashing a key that is a nested tuple of leaves succeeds from any cache: a cached tuple
-- returns at once, and an uncached one is descended, within the stack room `f`.
mutual
  theorem hashCk_ti (h : Heap) : ∀ (i : TI) (c f : Nat) (path : List Nat),
      TiAt h c i → (∀ p ∈ path, p < c) → tiDepth i + 1 ≤ f →
      ∀ hk0 : List Nat, ∃ hk1, hashCk h hk0 f path (itemRoot i c) = .ok hk1
    | .a v, _, f, path, hv, _, hf, hk0 => ⟨hk0, hashCk_atom h hk0 f path v hv⟩
    | .o ob, c, f, path, ⟨_, lo, hc⟩, _, hf, hk0 => by
      refine ⟨hk0, ?_⟩
      rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;> simp [hashCk, itemRoot, hc]
    | .t [], _, f, path, _, _, hf, hk0 => ⟨hk0, by simp [hashCk, itemRoot]⟩
    | .t (i :: r), c, f, path, ⟨_, hc, hi⟩, hpath, hf, hk0 => by
      obtain ⟨f', rfl⟩ : ∃ f', f = f' + 1 := ⟨f - 1, by simp [tiDepth] at hf; omega⟩
      have hnot : c ∉ path := fun hm => Nat.lt_irrefl c (hpath c hm)
      by_cases hcache : c ∈ hk0
      · refine ⟨hk0, ?_⟩
        unfold hashCk
        simp only [itemRoot, hc, hcache, ite_true]
      · obtain ⟨hk1, e1⟩ := hashCk_tis h (i :: r) (c + 1) f' (c :: path) hi
          (fun p hp => by
            simp only [List.mem_cons] at hp
            rcases hp with rfl | hp
            · omega
            · have := hpath p hp; omega)
          (by simp [tiDepth] at hf; omega) hk0
        refine ⟨c :: hk1, ?_⟩
        unfold hashCk
        simp only [itemRoot, hc, hcache, hnot, ite_false]
        erw [e1]
        rfl

  theorem hashCk_tis (h : Heap) : ∀ (ns : List TI) (c f : Nat) (path : List Nat),
      TisAt h c ns → (∀ p ∈ path, p < c) → tisDepth ns + 1 ≤ f →
      ∀ hk0 : List Nat, ∃ hk1, ((rootsT c ns).map some).foldlM (fun hc x =>
        match x with
        | none => Except.error (segfault "tuplehash: NULL item")
        | some x => hashCk h hc f path x) hk0 = .ok hk1
    | [], _, _, _, _, _, _, hk0 => ⟨hk0, rfl⟩
    | i :: r, c, f, path, ⟨hi, hr⟩, hpath, hf, hk0 => by
      obtain ⟨h1, e1⟩ := hashCk_ti h i c f path hi hpath (by simp [tisDepth] at hf; omega) hk0
      obtain ⟨h2, e2⟩ := hashCk_tis h r (c + adv i) f path hr
        (fun p hp => by have := hpath p hp; omega)
        (by simp [tisDepth] at hf; omega) h1
      refine ⟨h2, ?_⟩
      simp only [rootsT, List.map_cons, List.foldlM_cons, e1, bind, Except.bind]
      exact e2
end

theorem hashCk_tup (h : Heap) (f : Nat) (q : Nat) (ns : List TI)
    (hq : h.get q = .tuple ((rootsT (q + 1) ns).map some)) (hi : TisAt h (q + 1) ns)
    (hf : tisDepth ns + 2 ≤ f) (hk0 : List Nat) :
    ∃ hk1, hashCk h hk0 f [] (.ref q) = .ok hk1 := by
  by_cases hcache : q ∈ hk0
  · refine ⟨hk0, ?_⟩
    unfold hashCk
    simp only [hq, hcache, ite_true]
  · obtain ⟨f', rfl⟩ : ∃ f', f = f' + 1 := ⟨f - 1, by omega⟩
    obtain ⟨hk1, e1⟩ := hashCk_tis h ns (q + 1) f' [q] hi (fun p hp => by simp at hp; omega) (by omega) hk0
    refine ⟨q :: hk1, ?_⟩
    unfold hashCk
    simp only [hq, hcache, List.not_mem_nil, ite_false]
    erw [e1]
    rfl

theorem pyEq_atom_float (h : Heap) (es : Nat) (v : Val) (q : Nat) (x : Binary64.F64) (hv : IsAtom v)
    (hq : h.get q = .float x) (h0 : v = .false → fiEq x 0 = false) (h1 : v = .true → fiEq x 1 = false) :
    pyEq h (es + 1) v (.ref q) = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq, numEq, realEq, h0 rfl]
  · simp [pyEq, numOf, tupleItems, hq, numEq, realEq, h1 rfl]

theorem pyEq_float_atom (h : Heap) (es : Nat) (v : Val) (q : Nat) (x : Binary64.F64) (hv : IsAtom v)
    (hq : h.get q = .float x) (h0 : v = .false → fiEq x 0 = false) (h1 : v = .true → fiEq x 1 = false) :
    pyEq h (es + 1) (.ref q) v = .ok false := by
  rcases hv with rfl | rfl | rfl | rfl | rfl
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq]
  · simp [pyEq, numOf, tupleItems, hq, numEq, realEq, h0 rfl]
  · simp [pyEq, numOf, tupleItems, hq, numEq, realEq, h1 rfl]

theorem pyEq_float_int (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (n : Int) (hp : h.get p = .float x)
    (hq : h.get q = .int n) (hf : fiEq x n = false) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq, numEq, realEq, hf]

theorem pyEq_int_float (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (n : Int) (hp : h.get p = .int n)
    (hq : h.get q = .float x) (hf : fiEq x n = false) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq, numEq, realEq, hf]

theorem pyEq_floats (h : Heap) (es : Nat) (p q : Nat) (x y : Binary64.F64) (hp : h.get p = .float x)
    (hq : h.get q = .float y) (hne : x ≠ y) (hf : fEq x y = false) :
    pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq; exact hne rfl
  simp [pyEq, numOf, tupleItems, hp, hq, hpq, numEq, realEq, hf]

theorem pyEq_float_str (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (t : List Nat) (hp : h.get p = .float x)
    (hq : h.get q = .str t false) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_str_float (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (t : List Nat) (hp : h.get p = .str t false)
    (hq : h.get q = .float x) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_float_bytes (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (t : List Nat) (hp : h.get p = .float x)
    (hq : h.get q = .bytes t) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_bytes_float (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (t : List Nat) (hp : h.get p = .bytes t)
    (hq : h.get q = .float x) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_float_tup (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (T : List (Option Val)) (hp : h.get p = .float x)
    (hq : h.get q = .tuple T) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_tup_float (h : Heap) (es : Nat) (p q : Nat) (x : Binary64.F64) (T : List (Option Val)) (hp : h.get p = .tuple T)
    (hq : h.get q = .float x) : pyEq h (es + 1) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by intro e; subst e; rw [hp] at hq; cases hq
  simp [pyEq, numOf, tupleItems, hp, hq, hpq]

theorem pyEq_KD (h : Heap) (es : Nat) (d kd : KD) (k R : Val) (hd : KeyRep h d k) (hk : KeyRep h kd R)
    (hs : KDsep d kd)
    (hT : ∀ (p q : Nat) (i1 : TI) (r1 : List TI) (i2 : TI) (r2 : List TI), d = .t (i1 :: r1) → kd = .t (i2 :: r2) →
      h.get p = .tuple ((rootsT (p + 1) (i1 :: r1)).map some) → h.get q = .tuple ((rootsT (q + 1) (i2 :: r2)).map some) →
      TisAt h (p + 1) (i1 :: r1) → TisAt h (q + 1) (i2 :: r2) → pyEq h (es + 1) (.ref p) (.ref q) = .ok false) :
    pyEq h (es + 1) k R = .ok false := by
  obtain ⟨hne, hm, hff, hfi, hif⟩ := hs
  cases d with
  | a v' =>
    obtain ⟨hk1, hv'⟩ := hd
    rw [hk1]
    cases kd with
    | a v =>
      obtain ⟨hR1, hv⟩ := hk
      rw [hR1]
      exact pyEq_atoms h es v' v hv' hv (fun e => hne (by rw [e]))
    | s t =>
      obtain ⟨q, hR1, hq⟩ := hk
      rw [hR1]
      exact pyEq_atom_str h es v' q t hv' hq
    | i n =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_atom_int h es v' q n hv' hq
        (fun e => by subst e; exact fun hn => hm 0 rfl (by simp [kn, hn]))
        (fun e => by subst e; exact fun hn => hm 1 rfl (by simp [kn, hn]))
    | b t =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_atom_bytes h es v' q t hv' hq
    | t ns =>
      cases ns with
      | nil => rw [hk]; rcases hv' with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems]
      | cons i r =>
        obtain ⟨q, hR1, _, hq, _⟩ := hk
        rw [hR1]
        exact pyEq_atom_tup h es v' q _ hv' hq
    | f x =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_atom_float h es v' q x hv' hq
        (fun e => by subst e; exact hif 0 x (by simp [kn]) rfl)
        (fun e => by subst e; exact hif 1 x (by simp [kn]) rfl)
  | s t' =>
    obtain ⟨p, hk1, hp⟩ := hd
    rw [hk1]
    cases kd with
    | a v =>
      obtain ⟨hR1, hv⟩ := hk
      rw [hR1]
      exact pyEq_str_atom h es v p t' hv hp
    | s t =>
      obtain ⟨q, hR1, hq⟩ := hk
      rw [hR1]
      exact pyEq_strs h es p q t' t hp hq (fun e => hne (by rw [e]))
    | i n =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_str_int h es p q n t' hp hq
    | b t =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_str_bytes h es p q t' t hp hq
    | t ns =>
      cases ns with
      | nil => rw [hk]; simp [pyEq, numOf, tupleItems, hp]
      | cons i r =>
        obtain ⟨q, hR1, _, hq, _⟩ := hk
        rw [hR1]
        exact pyEq_str_tup h es p q t' _ hp hq
    | f x =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_str_float h es p q x t' hp hq
  | i n' =>
    obtain ⟨p, hk1, _, hp⟩ := hd
    rw [hk1]
    cases kd with
    | a v =>
      obtain ⟨hR1, hv⟩ := hk
      rw [hR1]
      exact pyEq_int_atom h es v p n' hv hp
        (fun e => by subst e; exact fun hn => hm 0 (by simp [kn, hn]) rfl)
        (fun e => by subst e; exact fun hn => hm 1 (by simp [kn, hn]) rfl)
    | b t =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_int_bytes h es p q n' t hp hq
    | t ns =>
      cases ns with
      | nil => rw [hk]; simp [pyEq, numOf, tupleItems, hp]
      | cons i r =>
        obtain ⟨q, hR1, _, hq, _⟩ := hk
        rw [hR1]
        exact pyEq_int_tup h es p q n' _ hp hq
    | f x =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_int_float h es p q x n' hp hq (hif n' x (by simp [kn]) rfl)
    | s t =>
      obtain ⟨q, hR1, hq⟩ := hk
      rw [hR1]
      exact pyEq_int_str h es p q n' t hp hq
    | i n =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_ints h es p q n' n hp hq (fun e => hne (by rw [e]))
  | b t' =>
    obtain ⟨p, hk1, _, hp⟩ := hd
    rw [hk1]
    cases kd with
    | a v =>
      obtain ⟨hR1, hv⟩ := hk
      rw [hR1]
      exact pyEq_bytes_atom h es v p t' hv hp
    | s t =>
      obtain ⟨q, hR1, hq⟩ := hk
      rw [hR1]
      exact pyEq_bytes_str h es p q t t' hp hq
    | i n =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_bytes_int h es p q n t' hp hq
    | b t =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_bytess h es p q t' t hp hq (fun e => hne (by rw [e]))
    | t ns =>
      cases ns with
      | nil => rw [hk]; simp [pyEq, numOf, tupleItems, hp]
      | cons i r =>
        obtain ⟨q, hR1, _, hq, _⟩ := hk
        rw [hR1]
        exact pyEq_bytes_tup h es p q t' _ hp hq
    | f x =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_bytes_float h es p q x t' hp hq
  | t ns' =>
    cases ns' with
    | nil =>
      rw [hd]
      cases kd with
      | a v => obtain ⟨hR1, hv⟩ := hk; rw [hR1]; rcases hv with rfl | rfl | rfl | rfl | rfl <;> simp [pyEq, numOf, tupleItems]
      | s t => obtain ⟨q, hR1, hq⟩ := hk; rw [hR1]; simp [pyEq, numOf, tupleItems, hq]
      | i n => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [pyEq, numOf, tupleItems, hq]
      | b t => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [pyEq, numOf, tupleItems, hq]
      | f x => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [pyEq, numOf, tupleItems, hq]
      | t ms =>
        cases ms with
        | nil => exact absurd rfl hne
        | cons i2 r2 =>
          obtain ⟨q, hR1, _, hq, _⟩ := hk
          rw [hR1]
          simp [pyEq, numOf, tupleItems, hq, rootsT]
    | cons i1 r1 =>
      obtain ⟨p, hk1, _, hp, hip⟩ := hd
      rw [hk1]
      cases kd with
      | a v =>
        obtain ⟨hR1, hv⟩ := hk
        rw [hR1]
        exact pyEq_tup_atom h es v p _ hv hp
      | s t =>
        obtain ⟨q, hR1, hq⟩ := hk
        rw [hR1]
        exact pyEq_tup_str h es p q t _ hp hq
      | i n =>
        obtain ⟨q, hR1, _, hq⟩ := hk
        rw [hR1]
        exact pyEq_tup_int h es p q n _ hp hq
      | b t =>
        obtain ⟨q, hR1, _, hq⟩ := hk
        rw [hR1]
        exact pyEq_tup_bytes h es p q t _ hp hq
      | t ms =>
        cases ms with
        | nil =>
          rw [hk]
          simp [pyEq, numOf, tupleItems, hp, rootsT]
        | cons i2 r2 =>
          obtain ⟨q, hR1, _, hq, hiq⟩ := hk
          rw [hR1]
          exact hT p q i1 r1 i2 r2 rfl rfl hp hq hip hiq
      | f x =>
        obtain ⟨q, hR1, _, hq⟩ := hk
        rw [hR1]
        exact pyEq_tup_float h es p q x _ hp hq
  | f x' =>
    obtain ⟨p, hk1, _, hp⟩ := hd
    rw [hk1]
    cases kd with
    | a v =>
      obtain ⟨hR1, hv⟩ := hk
      rw [hR1]
      exact pyEq_float_atom h es v p x' hv hp
        (fun e => by subst e; exact hfi x' 0 rfl (by simp [kn]))
        (fun e => by subst e; exact hfi x' 1 rfl (by simp [kn]))
    | s t =>
      obtain ⟨q, hR1, hq⟩ := hk
      rw [hR1]
      exact pyEq_float_str h es p q x' t hp hq
    | i n =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_float_int h es p q x' n hp hq (hfi x' n rfl (by simp [kn]))
    | b t =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_float_bytes h es p q x' t hp hq
    | t ns =>
      cases ns with
      | nil => rw [hk]; simp [pyEq, numOf, tupleItems, hp]
      | cons i r =>
        obtain ⟨q, hR1, _, hq, _⟩ := hk
        rw [hR1]
        exact pyEq_float_tup h es p q x' _ hp hq
    | f y =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_floats h es p q x' y hp hq (fun e => hne (by rw [e])) (hff x' y rfl rfl)

theorem TiAt_kr (h : Heap) (c : Nat) (i : TI) (ht : TiAt h c i) :
    KeyRep h (toKD i) (itemRoot i c) := by
  cases i with
  | a v => exact ⟨rfl, ht⟩
  | o ob =>
    obtain ⟨hlt, lo, hg⟩ := ht
    rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
    · exact ⟨c, rfl, hlt, hg⟩
    · exact ⟨c, rfl, hg⟩
    · exact ⟨c, rfl, hlt, hg⟩
    · exact ⟨c, rfl, hlt, hg⟩
  | t ns =>
    cases ns with
    | nil => rfl
    | cons i r =>
      obtain ⟨hlt, hg, hi⟩ := ht
      exact ⟨c, rfl, hlt, hg, hi⟩

theorem TisAt_head_kr (h : Heap) (c : Nat) (i : TI) (r : List TI) (ht : TisAt h c (i :: r)) :
    KeyRep h (toKD i) (itemRoot i c) :=
  TiAt_kr h c i ht.1

theorem pyEq_ok_nonRef_left (h : Heap) (e' : Nat) (a b : Val)
    (ha : tupleItems h a = none) (hnr : ∀ p, a ≠ .ref p) :
    ∃ r : Bool, pyEq h (e' + 1) a b = .ok r := by
  unfold pyEq
  by_cases hab : a = b
  · exact ⟨true, by simp [hab]⟩
  · simp only [hab, ite_false]
    cases numOf h a <;> cases numOf h b
    · simp only [ha]
      cases tupleItems h b
      · cases a with
        | ref p => exact absurd rfl (hnr p)
        | _ => exact ⟨false, rfl⟩
      · exact ⟨false, rfl⟩
    · exact ⟨false, rfl⟩
    · exact ⟨false, rfl⟩
    · exact ⟨_, rfl⟩

theorem pyEq_ok_nonRef_right (h : Heap) (e' : Nat) (a b : Val)
    (hb : tupleItems h b = none) (hnr : ∀ q, b ≠ .ref q) :
    ∃ r : Bool, pyEq h (e' + 1) a b = .ok r := by
  unfold pyEq
  by_cases hab : a = b
  · exact ⟨true, by simp [hab]⟩
  · simp only [hab, ite_false]
    cases numOf h a <;> cases numOf h b
    · simp only [hb]
      cases tupleItems h a
      · cases b with
        | ref q => exact absurd rfl (hnr q)
        | _ => cases a <;> exact ⟨false, rfl⟩
      · exact ⟨false, rfl⟩
    · exact ⟨false, rfl⟩
    · exact ⟨false, rfl⟩
    · exact ⟨_, rfl⟩

theorem pyEq_ok_leaf_left (h : Heap) (e' : Nat) (p : Nat) (ob : Obj) (b : Val)
    (lo : LeafObj ob) (hp : h.get p = ob) :
    ∃ r : Bool, pyEq h (e' + 1) (.ref p) b = .ok r := by
  unfold pyEq
  by_cases hab : Val.ref p = b
  · exact ⟨true, by simp [hab]⟩
  · simp only [hab, ite_false]
    rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
    · have hn : numOf h (.ref p) = some (.int n) := by simp [numOf, hp]
      rw [hn]; cases numOf h b <;> exact ⟨_, rfl⟩
    · have hn : numOf h (.ref p) = none := by simp [numOf, hp]
      have ht : tupleItems h (.ref p) = none := by simp [tupleItems, hp]
      rw [hn]
      cases numOf h b
      · rw [ht]
        cases tupleItems h b
        · cases b with
          | ref q => dsimp only; rw [hp]; cases h.get q <;> exact ⟨_, rfl⟩
          | _ => exact ⟨false, rfl⟩
        · exact ⟨false, rfl⟩
      · exact ⟨false, rfl⟩
    · have hn : numOf h (.ref p) = none := by simp [numOf, hp]
      have ht : tupleItems h (.ref p) = none := by simp [tupleItems, hp]
      rw [hn]
      cases numOf h b
      · rw [ht]
        cases tupleItems h b
        · cases b with
          | ref q => dsimp only; rw [hp]; cases h.get q <;> exact ⟨_, rfl⟩
          | _ => exact ⟨false, rfl⟩
        · exact ⟨false, rfl⟩
      · exact ⟨false, rfl⟩
    · have hn : numOf h (.ref p) = some (.flt x) := by simp [numOf, hp]
      rw [hn]; cases numOf h b <;> exact ⟨_, rfl⟩

theorem pyEq_ok_leaf_right (h : Heap) (e' : Nat) (a : Val) (q : Nat) (ob : Obj)
    (lo : LeafObj ob) (hq : h.get q = ob) :
    ∃ r : Bool, pyEq h (e' + 1) a (.ref q) = .ok r := by
  unfold pyEq
  by_cases hab : a = Val.ref q
  · exact ⟨true, by simp [hab]⟩
  · simp only [hab, ite_false]
    rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
    · have hn : numOf h (.ref q) = some (.int n) := by simp [numOf, hq]
      rw [hn]; cases numOf h a <;> exact ⟨_, rfl⟩
    · have hn : numOf h (.ref q) = none := by simp [numOf, hq]
      have ht : tupleItems h (.ref q) = none := by simp [tupleItems, hq]
      rw [hn]
      cases numOf h a
      · rw [ht]
        cases tupleItems h a
        · cases a with
          | ref p => dsimp only; rw [hq]; cases h.get p <;> exact ⟨_, rfl⟩
          | _ => exact ⟨false, rfl⟩
        · exact ⟨false, rfl⟩
      · exact ⟨false, rfl⟩
    · have hn : numOf h (.ref q) = none := by simp [numOf, hq]
      have ht : tupleItems h (.ref q) = none := by simp [tupleItems, hq]
      rw [hn]
      cases numOf h a
      · rw [ht]
        cases tupleItems h a
        · cases a with
          | ref p => dsimp only; rw [hq]; cases h.get p <;> exact ⟨_, rfl⟩
          | _ => exact ⟨false, rfl⟩
        · exact ⟨false, rfl⟩
      · exact ⟨false, rfl⟩
    · have hn : numOf h (.ref q) = some (.flt x) := by simp [numOf, hq]
      rw [hn]; cases numOf h a <;> exact ⟨_, rfl⟩

mutual
  theorem pyEq_ti_ok (h : Heap) : ∀ (i j : TI) (e c d : Nat),
      TiAt h c i → TiAt h d j → tiDepth i + 1 ≤ e →
      ∃ b : Bool, pyEq h e (itemRoot i c) (itemRoot j d) = .ok b
    | .a v, _, e, _, _, hv, _, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      refine pyEq_ok_nonRef_left h e' _ _ ?_ ?_
      · rcases hv with rfl | rfl | rfl | rfl | rfl <;> rfl
      · intro p hp; rcases hv with rfl | rfl | rfl | rfl | rfl <;> cases hp
    | .o ob, _, e, c, _, ⟨_, lo, hc⟩, _, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      exact pyEq_ok_leaf_left h e' c ob _ lo hc
    | .t _, .a w, e, _, _, _, hw, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      refine pyEq_ok_nonRef_right h e' _ _ ?_ ?_
      · rcases hw with rfl | rfl | rfl | rfl | rfl <;> rfl
      · intro q hq; rcases hw with rfl | rfl | rfl | rfl | rfl <;> cases hq
    | .t _, .o ob, e, _, d, _, ⟨_, lo, hd⟩, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      exact pyEq_ok_leaf_right h e' _ d ob lo hd
    | .t [], .t [], e, _, _, _, _, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      exact ⟨true, by simp [pyEq, itemRoot]⟩
    | .t [], .t (_ :: _), e, _, d, _, ⟨_, hd, _⟩, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      exact ⟨false, by simp [pyEq, itemRoot, numOf, tupleItems, hd, rootsT]⟩
    | .t (_ :: _), .t [], e, c, _, ⟨_, hc, _⟩, _, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
      exact ⟨false, by simp [pyEq, itemRoot, numOf, tupleItems, hc, rootsT]⟩
    | .t (i1 :: r1), .t (i2 :: r2), e, c, d, ⟨_, hc, hi1⟩, ⟨_, hd, hi2⟩, he => by
      obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by simp [tiDepth] at he; omega⟩
      by_cases hcd : c = d
      · subst hcd; exact ⟨true, by simp [pyEq, itemRoot]⟩
      · by_cases hl : (i1 :: r1).length = (i2 :: r2).length
        · have heq : pyEq h (e' + 1) (itemRoot (.t (i1 :: r1)) c) (itemRoot (.t (i2 :: r2)) d) =
              pyEq.eqSlots h e' (((rootsT (c + 1) (i1 :: r1)).map some).zip ((rootsT (d + 1) (i2 :: r2)).map some)) := by
            simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd, rootsT_length, hl]
          rw [heq]
          exact eqSlots_ok h (i1 :: r1) (i2 :: r2) e' (c + 1) (d + 1) hl hi1 hi2 (by simp [tiDepth] at he; omega)
        · have hne : r1.length ≠ r2.length := by simpa using hl
          exact ⟨false, by simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd, rootsT_length, hne]⟩

  theorem eqSlots_ok (h : Heap) : ∀ (ns ms : List TI) (e c d : Nat), ns.length = ms.length →
      TisAt h c ns → TisAt h d ms → tisDepth ns + 1 ≤ e →
      ∃ b : Bool, pyEq.eqSlots h e (((rootsT c ns).map some).zip ((rootsT d ms).map some)) = .ok b
    | [], [], _, _, _, _, _, _, _ => ⟨true, by simp [rootsT, pyEq.eqSlots]⟩
    | i :: r, j :: s, e, c, d, hl, ⟨hi1, hr1⟩, ⟨hi2, hr2⟩, he => by
      simp only [rootsT, List.map_cons, List.zip_cons_cons, pyEq.eqSlots]
      obtain ⟨b, hp⟩ := pyEq_ti_ok h i j e c d hi1 hi2 (by simp [tisDepth] at he; omega)
      rw [hp]
      cases b
      · exact ⟨false, rfl⟩
      · simp only [bind, Except.bind, ite_true]
        exact eqSlots_ok h r s e (c + adv i) (d + adv j) (by simpa using hl) hr1 hr2 (by simp [tisDepth] at he; omega)
    | [], _ :: _, _, _, _, hl, _, _, _ => by simp at hl
    | _ :: _, [], _, _, _, hl, _, _, _ => by simp at hl
end

theorem rootsT_cons (c : Nat) (i : TI) (r : List TI) :
    rootsT c (i :: r) = (itemRoot i c) :: rootsT (c + adv i) r := rfl

theorem TisAt_tail (h : Heap) (c : Nat) (i : TI) (r : List TI) (ht : TisAt h c (i :: r)) : TisAt h (c + adv i) r :=
  ht.2

mutual
  theorem eqSlots_tis (h : Heap) : ∀ (ns ms : List TI) (e c d : Nat), ns.length = ms.length →
      TisAt h c ns → TisAt h d ms → TSep ns ms → tisDepth ns + 1 ≤ e →
      pyEq.eqSlots h e (((rootsT c ns).map some).zip ((rootsT d ms).map some)) = .ok false
    | [], [], _, _, _, _, _, _, hs, _ => absurd hs (by simp [TSep])
    | i :: ns, j :: ms, e, c, d, hl, hti, htj, hs, he => by
      rw [rootsT_cons, rootsT_cons]
      simp only [List.map_cons, List.zip_cons_cons, pyEq.eqSlots]
      simp only [TSep] at hs
      rcases hs with hs | hs
      · obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
        have hsep2 := TIsep_to_KDsep2 i j hs
        have hp : pyEq h (e' + 1) (itemRoot i c) (itemRoot j d) = .ok false := by
          refine pyEq_KD h e' (toKD i) (toKD j) _ _ (TisAt_head_kr h c i ns hti) (TisAt_head_kr h d j ms htj) hsep2.1 ?_
          intro p q i1 r1 i2 r2 h1 h2 hp hq hip hiq
          cases i with
          | a _ => simp [toKD] at h1
          | o ob => cases ob <;> simp [toKD] at h1
          | t ns1 =>
            cases j with
            | a _ => simp [toKD] at h2
            | o ob => cases ob <;> simp [toKD] at h2
            | t ms1 =>
              simp [toKD] at h1 h2; subst h1; subst h2
              have hdep : tisDepth (i1 :: r1) + 2 ≤ e' + 1 := by
                simp only [tisDepth, tiDepth] at he ⊢
                omega
              exact pyEq_tups h (i1 :: r1) (i2 :: r2) (e' + 1) p q hp hq hip hiq (hsep2.2 _ _ rfl rfl) hdep
        rw [hp]
        simp only [bind, Except.bind]
        rfl
      · obtain ⟨b, hp⟩ := pyEq_ti_ok h i j e c d hti.1 htj.1 (by simp [tisDepth] at he; omega)
        rw [hp]
        cases b
        · simp only [bind, Except.bind]
          rfl
        · simp only [bind, Except.bind, ite_true]
          exact eqSlots_tis h ns ms e (c + adv i) (d + adv j) (by simpa using hl) hti.2 htj.2 hs (by simp [tisDepth] at he; omega)
    | [], _ :: _, _, _, _, hl, _, _, _, _ => by simp at hl
    | _ :: _, [], _, _, _, hl, _, _, _, _ => by simp at hl
  termination_by ns _ _ _ _ _ _ _ _ _ => 2 * sizeOf ns
  decreasing_by
    · simp_wf; subst_vars; simp [toKD] at *; subst_vars; simp; omega
    · simp_wf; omega

  theorem pyEq_tups (h : Heap) (ns ms : List TI) (e p q : Nat)
      (hp : h.get p = .tuple ((rootsT (p + 1) ns).map some))
      (hq : h.get q = .tuple ((rootsT (q + 1) ms).map some))
      (hip : TisAt h (p + 1) ns) (hiq : TisAt h (q + 1) ms) (hne : TSep ns ms)
      (he : tisDepth ns + 2 ≤ e) :
      pyEq h e (.ref p) (.ref q) = .ok false := by
    obtain ⟨e', rfl⟩ : ∃ e', e = e' + 1 := ⟨e - 1, by omega⟩
    have hpq : p ≠ q := by
      intro eq; subst eq
      rw [hp] at hq
      have hr := map_some_inj _ _ (Obj.tuple.inj hq)
      exact TSep_irrefl ns (by rw [rootsT_inj h ns ms (p + 1) hip hiq hr] at hne ⊢; exact hne)
    by_cases hl : ns.length = ms.length
    · have := eqSlots_tis h ns ms e' (p + 1) (q + 1) hl hip hiq hne (by omega)
      simp [pyEq, numOf, tupleItems, hp, hq, hpq, rootsT_length, hl]
      exact this
    · simp [pyEq, numOf, tupleItems, hp, hq, hpq, rootsT_length, hl]
  termination_by 2 * sizeOf ns + 1
  decreasing_by simp_wf
end

theorem pyEq_KD' (h : Heap) (es : Nat) (d kd : KD) (k R : Val) (hd : KeyRep h d k)
    (hk : KeyRep h kd R) (hs : KDsep2 d kd) (hes : kdDepth d + 1 ≤ es + 1) :
    pyEq h (es + 1) k R = .ok false := by
  refine pyEq_KD h es d kd k R hd hk hs.1 ?_
  intro p q i1 r1 i2 r2 hd' hk' hp hq hip hiq
  subst hd'; subst hk'
  exact pyEq_tups h (i1 :: r1) (i2 :: r2) (es + 1) p q hp hq hip hiq (hs.2 _ _ rfl rfl) (by simp [kdDepth] at hes; omega)

theorem hashCk_KD (h : Heap) (f : Nat) (kd : KD) (R : Val) (hk : KeyRep h kd R) (hf : kdDepth kd + 1 ≤ f + 1)
    (hk0 : List Nat) : ∃ hk1, hashCk h hk0 (f + 1) [] R = .ok hk1 := by
  cases kd with
  | a v => obtain ⟨hR1, hv⟩ := hk; rw [hR1]; exact ⟨hk0, hashCk_atom h hk0 _ [] v hv⟩
  | s t => obtain ⟨q, hR1, hq⟩ := hk; rw [hR1]; exact ⟨hk0, hashCk_strref h hk0 _ q t hq⟩
  | i n => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; exact ⟨hk0, by simp [hashCk, hq]⟩
  | b t => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; exact ⟨hk0, by simp [hashCk, hq]⟩
  | f x => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; exact ⟨hk0, by simp [hashCk, hq]⟩
  | t ns =>
    cases ns with
    | nil => rw [hk]; exact ⟨hk0, by simp [hashCk]⟩
    | cons i r =>
      obtain ⟨q, hR1, _, hq, hi⟩ := hk; rw [hR1]
      exact hashCk_tup h (f + 1) q (i :: r) hq hi (by simp [kdDepth] at hf; omega) hk0

theorem dictGo_M (h : Heap) (hv : Val → Nat) (es : Nat) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val) :
    ∀ (kvs : List (Val × Val)) (ds : List KD), KM h kvs ds → (∀ d ∈ ds, KDsep2 d kd) →
      (∀ d ∈ ds, kdDepth d + 1 ≤ es + 1) →
      dictSetItem.go h hv (es + 1) R v kvs = .ok (kvs ++ [(R, v)])
  | [], [], _, _, _ => by simp [dictSetItem.go]
  | (k', v') :: rest, d :: ds, hks, hsep, hdep => by
    obtain ⟨hd, hrest⟩ := hks
    have h2 := pyEq_KD' h es d kd k' R hd hR (hsep d (by simp)) (hdep d (by simp))
    have h2' : keyEq hv h (es + 1) k' R = .ok false := keyEq_of_pyEq hv h es k' R h2
    unfold dictSetItem.go
    rw [h2']
    simp only [bind, Except.bind]
    rw [dictGo_M h hv es kd R hR v rest ds hrest (fun d' hm => hsep d' (by simp [hm])) (fun d' hm => hdep d' (by simp [hm]))]
    rfl
  | [], _ :: _, hks, _, _ => by exact absurd hks (by simp [KM])
  | _ :: _, [], hks, _, _ => by exact absurd hks (by simp [KM])

theorem dictSetItem_M (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val)
    (kvs : List (Val × Val)) (ds : List KD) (hks : KM h kvs ds) (hsep : ∀ d ∈ ds, KDsep2 d kd)
    (hhs : kdDepth kd + 1 ≤ hs + 1) (hes : ∀ d ∈ ds, kdDepth d + 1 ≤ es + 1) :
    dictSetItem h hd hv (hs + 1) (es + 1) kvs R v = .ok (kvs ++ [(R, v)], hd) := by
  unfold dictSetItem
  obtain ⟨hk1, e1⟩ := hashCk_KD h hs kd R hR hhs (cacheOf h ++ hd)
  rw [e1]
  simp only [bind, Except.bind]
  rw [dictGo_M h hv es kd R hR v kvs ds hks hsep hes]
  simp
  rfl

/-- The objects a key is read as: a `str`, int, bytes, tuple or float. -/
def objKey (o : Obj) : Prop := (∃ t, o = .str t false) ∨ (∃ n, o = .int n) ∨ (∃ t, o = .bytes t) ∨ (∃ T, o = .tuple T) ∨ ∃ x, o = .float x

theorem objKey_of_leaf (o : Obj) (h : LeafObj o) : objKey o := by
  rcases h with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
  · exact Or.inr (Or.inl ⟨_, rfl⟩)
  · exact Or.inl ⟨_, rfl⟩
  · exact Or.inr (Or.inr (Or.inl ⟨_, rfl⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨_, rfl⟩)))

mutual
  theorem TiAt_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
      (hl : h.length ≤ h'.length) : ∀ (i : TI) (c : Nat), TiAt h c i → TiAt h' c i
    | .a _, _, hv => hv
    | .o n, c, ⟨h1, ln, h2⟩ => ⟨by omega, ln, hm c _ (objKey_of_leaf n ln) h1 h2⟩
    | .t [], _, _ => trivial
    | .t (i :: r), c, ⟨h1, h2, h3⟩ => ⟨by omega, hm c _ (Or.inr (Or.inr (Or.inr (Or.inl ⟨_, rfl⟩)))) h1 h2, TisAt_mono h h' hm hl (i :: r) (c + 1) h3⟩

  theorem TisAt_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
      (hl : h.length ≤ h'.length) : ∀ (ns : List TI) (c : Nat), TisAt h c ns → TisAt h' c ns
    | [], _, _ => trivial
    | i :: ns, c, ⟨h1, h2⟩ => ⟨TiAt_mono h h' hm hl i c h1, TisAt_mono h h' hm hl ns (c + adv i) h2⟩
end

mutual
  theorem TiAt_set (X : Heap) (a : Nat) (kvs : List (Val × Val)) (o : Obj) (hg : X.get a = .dict kvs) :
      ∀ (i : TI) (c : Nat), TiAt X c i → TiAt (X.set a o) c i
    | .a _, _, hv => hv
    | .o n, c, ⟨h1, ln, h2⟩ => by
      have hca : c ≠ a := by
        intro e; subst e; rw [hg] at h2
        rcases ln with ⟨k, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;> cases h2
      exact ⟨by simpa using h1, ln, by rw [heap_get_set_ne _ _ _ _ hca]; exact h2⟩
    | .t [], _, _ => trivial
    | .t (i :: r), c, ⟨h1, h2, h3⟩ => by
      have hca : c ≠ a := by intro e; subst e; rw [hg] at h2; cases h2
      exact ⟨by simpa using h1, by rw [heap_get_set_ne _ _ _ _ hca]; exact h2, TisAt_set X a kvs o hg (i :: r) (c + 1) h3⟩

  theorem TisAt_set (X : Heap) (a : Nat) (kvs : List (Val × Val)) (o : Obj) (hg : X.get a = .dict kvs) :
      ∀ (ns : List TI) (c : Nat), TisAt X c ns → TisAt (X.set a o) c ns
    | [], _, _ => trivial
    | i :: ns, c, ⟨h1, h2⟩ => ⟨TiAt_set X a kvs o hg i c h1, TisAt_set X a kvs o hg ns (c + adv i) h2⟩
end

mutual
  theorem TiAt_lay : ∀ (i : TI) (pre post : Heap), LeafTI i →
      TiAt (pre ++ (layTI pre.length i ++ post)) pre.length i
    | .a v, _, _, hl => hl
    | .o n, pre, post, hl => by
      refine ⟨by simp [layTI], hl, ?_⟩
      simp only [layTI, List.cons_append, List.nil_append]
      rw [show pre ++ n :: post = (pre ++ [n]) ++ post by simp]
      rw [heap_get_append_left _ _ _ (by simp)]
      exact heap_get_append _ _
    | .t [], _, _, _ => trivial
    | .t (i :: r), pre, post, hl => by
      have e : pre ++ (layTI pre.length (.t (i :: r)) ++ post) =
          (pre ++ [.tuple ((rootsT (pre.length + 1) (i :: r)).map some)]) ++ (layT (pre.length + 1) (i :: r) ++ post) := by
        simp [layTI]
      rw [e]
      refine ⟨by simp, ?_, ?_⟩
      · rw [heap_get_append_left _ _ _ (by simp)]; exact heap_get_append _ _
      · have := TisAt_lay (i :: r) (pre ++ [.tuple ((rootsT (pre.length + 1) (i :: r)).map some)]) post hl
        simpa using this

  theorem TisAt_lay : ∀ (ns : List TI) (pre post : Heap), LeafTIs ns →
      TisAt (pre ++ (layT pre.length ns ++ post)) pre.length ns
    | [], _, _, _ => trivial
    | i :: ns, pre, post, ⟨hi, hns⟩ => by
      have e : pre ++ (layT pre.length (i :: ns) ++ post) =
          pre ++ (layTI pre.length i ++ (layT (pre.length + adv i) ns ++ post)) := by
        simp [layT, List.append_assoc]
      have e2 : pre ++ (layT pre.length (i :: ns) ++ post) =
          (pre ++ layTI pre.length i) ++ (layT (pre.length + adv i) ns ++ post) := by
        simp [layT, List.append_assoc]
      refine ⟨by rw [e]; exact TiAt_lay i pre _ hi, ?_⟩
      rw [e2]
      have h2 := TisAt_lay ns (pre ++ layTI pre.length i) post hns
      simpa [layTI_length] using h2
end

theorem KeyRep_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
    (hl : h.length ≤ h'.length) :
    ∀ (kd : KD) (R : Val), KeyRep h kd R → KeyRep h' kd R
  | .a _, _, hk => hk
  | .s _, _, ⟨q, hR, hq⟩ => ⟨q, hR, hm q _ (Or.inl ⟨_, rfl⟩)
      (heap_lt_of_ne h q _ (by intro hh; cases hh) hq) hq⟩
  | .i _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inl ⟨_, rfl⟩)) hlt hq⟩
  | .b _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr (Or.inl ⟨_, rfl⟩))) hlt hq⟩
  | .f _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr (Or.inr (Or.inr ⟨_, rfl⟩)))) hlt hq⟩
  | .t [], _, hk => hk
  | .t (_ :: _), _, ⟨q, hR, hlt, hq, hi⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr (Or.inr (Or.inl ⟨_, rfl⟩)))) hlt hq, TisAt_mono h h' hm hl _ (q + 1) hi⟩

theorem KM_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
    (hl : h.length ≤ h'.length) :
    ∀ (kvs : List (Val × Val)) (ds : List KD), KM h kvs ds → KM h' kvs ds
  | [], [], _ => trivial
  | (k, _) :: kvs, d :: ds, hks => ⟨KeyRep_mono h h' hm hl d k hks.1, KM_mono h h' hm hl kvs ds hks.2⟩
  | [], _ :: _, hks => absurd hks (by simp [KM])
  | _ :: _, [], hks => absurd hks (by simp [KM])

theorem KM_snoc (h : Heap) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val) :
    ∀ (kvs : List (Val × Val)) (ds : List KD), KM h kvs ds → KM h (kvs ++ [(R, v)]) (ds ++ [kd])
  | [], [], _ => ⟨hR, trivial⟩
  | (k, _) :: kvs, d :: ds, hks => ⟨hks.1, KM_snoc h kd R hR v kvs ds hks.2⟩
  | [], _ :: _, hks => absurd hks (by simp [KM])
  | _ :: _, [], hks => absurd hks (by simp [KM])

/-- A key read at the end of `h0` is found there afterwards, whatever is appended later. -/
theorem KeyRep_after (version : Int) (kd : KD) (hg : KDgood kd) (h0 post : Heap) :
    KeyRep ((h0 ++ (keySpec version kd).lay h0.length) ++ post) kd ((keySpec version kd).root h0.length) := by
  cases kd with
  | a v => exact ⟨rfl, isAtom_of v hg⟩
  | s t =>
    refine ⟨h0.length, rfl, ?_⟩
    show Heap.get ((h0 ++ [Obj.str t false]) ++ post) h0.length = _
    rw [heap_get_append_left _ _ _ (by simp)]
    exact heap_get_append _ _
  | i n =>
    refine ⟨h0.length, rfl, by simp [keySpec, intSpec], ?_⟩
    show Heap.get ((h0 ++ [Obj.int n]) ++ post) h0.length = _
    rw [heap_get_append_left _ _ _ (by simp)]
    exact heap_get_append _ _
  | b t =>
    refine ⟨h0.length, rfl, by simp [keySpec, bytesSpec], ?_⟩
    show Heap.get ((h0 ++ [Obj.bytes t]) ++ post) h0.length = _
    rw [heap_get_append_left _ _ _ (by simp)]
    exact heap_get_append _ _
  | f x =>
    refine ⟨h0.length, rfl, by simp [keySpec, floatSpec], ?_⟩
    show Heap.get ((h0 ++ [Obj.float x]) ++ post) h0.length = _
    rw [heap_get_append_left _ _ _ (by simp)]
    exact heap_get_append _ _
  | t ns =>
    cases ns with
    | nil =>
      by_cases hv : 4 ≤ version <;> simp [KeyRep, keySpec, emptyTupleSpec, hv]
    | cons i r =>
      rw [keySpec_t_root, keySpec_t_lay version i r hg]
      have e : (h0 ++ ([Obj.tuple ((rootsT (h0.length + 1) (i :: r)).map some)] ++ layT (h0.length + 1) (i :: r))) ++ post =
          (h0 ++ [Obj.tuple ((rootsT (h0.length + 1) (i :: r)).map some)]) ++ (layT (h0.length + 1) (i :: r) ++ post) := by simp
      rw [e]
      refine ⟨h0.length, rfl, by simp, ?_, ?_⟩
      · rw [heap_get_append_left _ _ _ (by simp)]; exact heap_get_append _ _
      · have := TisAt_lay (i :: r) (h0 ++ [Obj.tuple ((rootsT (h0.length + 1) (i :: r)).map some)]) post ((LeafTIs_iff (i :: r)).mpr hg)
        simpa using this

theorem KeyRep_set (X : Heap) (a : Nat) (kvs : List (Val × Val)) (o : Obj) (hg : X.get a = .dict kvs) :
    ∀ (kd : KD) (R : Val), KeyRep X kd R → KeyRep (X.set a o) kd R
  | .a _, _, hk => hk
  | .s _, _, ⟨q, hR, hq⟩ => by
    refine ⟨q, hR, ?_⟩
    have hqa : q ≠ a := by
      intro e; subst e; rw [hg] at hq; cases hq
    rw [heap_get_set_ne _ _ _ _ hqa]; exact hq
  | .i _, _, ⟨q, hR, hlt, hq⟩ => by
    refine ⟨q, hR, by simpa using hlt, ?_⟩
    have hqa : q ≠ a := by
      intro e; subst e; rw [hg] at hq; cases hq
    rw [heap_get_set_ne _ _ _ _ hqa]; exact hq
  | .b _, _, ⟨q, hR, hlt, hq⟩ => by
    refine ⟨q, hR, by simpa using hlt, ?_⟩
    have hqa : q ≠ a := by
      intro e; subst e; rw [hg] at hq; cases hq
    rw [heap_get_set_ne _ _ _ _ hqa]; exact hq
  | .f _, _, ⟨q, hR, hlt, hq⟩ => by
    refine ⟨q, hR, by simpa using hlt, ?_⟩
    have hqa : q ≠ a := by
      intro e; subst e; rw [hg] at hq; cases hq
    rw [heap_get_set_ne _ _ _ _ hqa]; exact hq
  | .t [], _, hk => hk
  | .t (i :: r), _, ⟨q, hR, hlt, hq, hi⟩ => by
    have hqa : q ≠ a := by
      intro e; subst e; rw [hg] at hq; cases hq
    exact ⟨q, hR, by simpa using hlt, by rw [heap_get_set_ne _ _ _ _ hqa]; exact hq, TisAt_set X a kvs o hg (i :: r) (q + 1) hi⟩

/-- The items of a dict with atom or `str` keys, in the order they are read: key, value, key, value. -/
def interleaveM (version : Int) : List KD → List RSpec → List RSpec
  | d :: kds, r :: rs => keySpec version d :: r :: interleaveM version kds rs
  | _, _ => []

theorem dictLoopM_specs (cfg : Cfg) (version : Int) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) :
    ∀ (kds : List KD) (rs : List RSpec), kds.length = rs.length →
    (∀ d ∈ kds, (keySpec version d).ok cfg) → (∀ d ∈ kds, KDgood d) → (∀ r ∈ rs, r.ok cfg) →
    (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) → (∀ d ∈ kds, depth + (keySpec version d).hgt ≤ maxDepth) →
    (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) → (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
    kds.Pairwise KDsep2 → ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (ds0 : List KD) (s : RSt) (rest : List Nat),
    KM s.heap kvs0 ds0 → (∀ t ∈ kds, ∀ d ∈ ds0, KDsep2 d t) → (∀ d ∈ ds0, kdDepth d + 1 ≤ cfg.eqStack) →
    needSeq (interleaveM version kds rs) + 1 ≤ fuel →
    s.data.drop s.pos = sersAll (interleaveM version kds rs) ++ 48 :: rest → Heap.get s.heap a = .dict kvs0 →
    s.refs.length < 0x7ffffffe →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with pos := s.pos + (sersAll (interleaveM version kds rs)).length + 1, heap := (s.heap ++ layAll (interleaveM version kds rs) s.heap.length).set a (.dict (kvs0 ++ pairsFlat (rootsAll (interleaveM version kds rs) s.heap.length))) }) := by
  intro kds
  induction kds with
  | nil =>
    intro rs hl _ _ _ _ _ _ _ _ fuel kvs0 ds0 s rest _ _ _ hf hs hg _
    have hrs : rs = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    subst hrs
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq, interleaveM] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq, interleaveM] at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [interleaveM, sersAll] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, interleaveM, sersAll, layAll, rootsAll, pairsFlat]
    simp only [bind, Except.bind]
    rfl
  | cons kd kds ih =>
    intro rs hl hkok hgood hok hhg hkh hhs0 hhe0 hnd fuel kvs0 ds0 s rest hks hdis hds0 hf hs hg hR
    obtain ⟨r, rs', rfl⟩ : ∃ r rs', rs = r :: rs' := by
      cases rs with
      | nil => simp at hl
      | cons r rs' => exact ⟨r, rs', rfl⟩
    have hl' : kds.length = rs'.length := by simpa using hl
    have hkt := hkok kd (by simp)
    have hgk := hgood kd (by simp)
    have hr := hok r (by simp)
    have hrh := hhg r (by simp)
    have hkh1 := hkh kd (by simp)
    have hhs_kd : kdDepth kd + 1 ≤ cfg.hashStack := hhs0 kd (by simp)
    have hhe_kd : kdDepth kd + 1 ≤ cfg.eqStack := hhe0 kd (by simp)
    simp only [interleaveM, needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    have hs0 : s.data.drop s.pos = (keySpec version kd).ser ++ (r.ser ++ (sersAll (interleaveM version kds rs') ++ 48 :: rest)) := by
      simpa [interleaveM, sersAll, List.append_assoc] using hs
    have e1 : (rObject cfg (g + 1) depth).run s = .ok (some ((keySpec version kd).root s.heap.length),
        { s with pos := s.pos + (keySpec version kd).ser.length, heap := s.heap ++ (keySpec version kd).lay s.heap.length }) :=
      hkt depth g s _ hkh1 (by omega) hs0 hR
    have hs1' : ({ s with pos := s.pos + (keySpec version kd).ser.length, heap := s.heap ++ (keySpec version kd).lay s.heap.length } : RSt).data.drop
        ({ s with pos := s.pos + (keySpec version kd).ser.length, heap := s.heap ++ (keySpec version kd).lay s.heap.length } : RSt).pos =
        r.ser ++ (sersAll (interleaveM version kds rs') ++ 48 :: rest) := by
      show s.data.drop (s.pos + (keySpec version kd).ser.length) = _
      rw [← List.drop_drop, hs0]; simp
    have e2 := hr depth g { s with pos := s.pos + (keySpec version kd).ser.length, heap := s.heap ++ (keySpec version kd).lay s.heap.length }
      (sersAll (interleaveM version kds rs') ++ 48 :: rest) hrh (by omega) hs1' hR
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hlt : a < s.heap.length := heap_lt_of_dict s.heap a kvs0 hg
    have hnd' := List.pairwise_cons.mp hnd
    -- the heap after the key and the value
    have hg1 : Heap.get ((s.heap ++ (keySpec version kd).lay s.heap.length) ++ r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length) a = .dict kvs0 := by
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hlt]; exact hg
    have hRep := KeyRep_after version kd hgk s.heap (r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length)
    have hKS2 : KM ((s.heap ++ (keySpec version kd).lay s.heap.length) ++ r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length) kvs0 ds0 := by
      refine KM_mono s.heap _ ?_ (by simp) kvs0 ds0 hks
      intro p u _ hpl hp
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hpl]; exact hp
    have hdn := dictSetItem_M ((s.heap ++ (keySpec version kd).lay s.heap.length) ++ r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length) s.hashed (cfg.hashVal ((s.heap ++ (keySpec version kd).lay s.heap.length) ++ r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length))
      hs' he' kd _ hRep (r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length) kvs0 ds0 hKS2 (hdis kd (by simp))
      (by omega) (fun d hm => by have := hds0 d hm; omega)
    unfold dictLoop
    simp only [StateT.run_bind, e1]
    simp only [bind, Except.bind]
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    erw [hbr, e2]
    simp only [bind, Except.bind]
    erw [hbr, hget]
    simp only [bind, Except.bind]
    rw [hg1, hhs, hes]
    dsimp only
    rw [hdn]
    erw [hbr, hlp]
    simp only [bind, Except.bind]
    erw [hbr, setObj_run]
    simp only [bind, Except.bind]
    erw [hbr, modify_hashed_run]
    simp only [bind, Except.bind]
    obtain ⟨X, hX⟩ : ∃ X, X = (s.heap ++ (keySpec version kd).lay s.heap.length) ++ r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length := ⟨_, rfl⟩
    rw [← hX] at hg1 hRep hKS2 ⊢
    have hXlen : a < X.length := by rw [hX]; simp; omega
    have hKS3 : KM (X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]))) kvs0 ds0 := by
      refine KM_mono X _ ?_ (by simp) kvs0 ds0 hKS2
      intro p u hu _ hp
      have hpa : p ≠ a := by
        intro hh; subst hh; rw [hg1] at hp; rcases hu with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨T, rfl⟩ | ⟨x, rfl⟩ <;> cases hp
      rw [heap_get_set_ne _ _ _ _ hpa]; exact hp
    have hRep3 := KeyRep_set X a kvs0 (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)])) hg1 kd _ hRep
    have hKS4 := KM_snoc (X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]))) kd _ hRep3
      (r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length) kvs0 ds0 hKS3
    have hs3 : ({ s with pos := s.pos + (keySpec version kd).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)])) } : RSt).data.drop
        ({ s with pos := s.pos + (keySpec version kd).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)])) } : RSt).pos =
        sersAll (interleaveM version kds rs') ++ 48 :: rest := by
      show s.data.drop (s.pos + (keySpec version kd).ser.length + r.ser.length) = _
      have h1 : s.data.drop (s.pos + (keySpec version kd).ser.length) = r.ser ++ (sersAll (interleaveM version kds rs') ++ 48 :: rest) := hs1'
      rw [← List.drop_drop, h1]
      simp
    have hg3 : Heap.get (X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]))) a =
        .dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]) := heap_get_set _ _ _ hXlen
    have ihh := ih rs' hl' (fun q hq => hkok q (by simp [hq])) (fun q hq => hgood q (by simp [hq])) (fun q hq => hok q (by simp [hq]))
      (fun q hq => hhg q (by simp [hq])) (fun q hq => hkh q (by simp [hq]))
      (fun q hq => hhs0 q (by simp [hq])) (fun q hq => hhe0 q (by simp [hq]))
      hnd'.2 (g + 1) (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]) (ds0 ++ [kd])
      { s with pos := s.pos + (keySpec version kd).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)])) } rest
      hKS4 (by
        intro t' ht' d hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hdis t' (by simp [ht']) d h
        · rw [List.mem_singleton] at h; subst h; exact hnd'.1 t' ht')
      (by
        intro d hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hds0 d h
        · rw [List.mem_singleton] at h; subst h; exact hhe_kd)
      (by simp [interleaveM, needSeq] at hf ⊢; omega) hs3 hg3 hR
    rw [ihh]
    have hset2 : ∀ (R : List Obj) (T1 T2 : Obj), (X.set a T1 ++ R).set a T2 = (X ++ R).set a T2 := by
      intro R T1 T2
      have h1 : (X.set a T1 ++ R).set a T2 = (X.set a T1).set a T2 ++ R := List.set_append_left a T2 (by simp; exact hXlen)
      have h2 : (X ++ R).set a T2 = X.set a T2 ++ R := List.set_append_left a T2 hXlen
      rw [h1, h2, List.set_set]
    have hlenX : X.length = s.heap.length + ((keySpec version kd).lay s.heap.length).length + (r.lay (s.heap.length + ((keySpec version kd).lay s.heap.length).length)).length := by
      rw [hX]; simp; omega
    simp only [List.length_set, hlenX, hset2, interleaveM, layAll, rootsAll, pairsFlat, sersAll]
    simp [hX, List.append_assoc, Nat.add_assoc]

theorem interleaveM_mem_rs (version : Int) : ∀ (kds : List KD) (rs : List RSpec), ∀ q ∈ rs, kds.length = rs.length →
    q ∈ interleaveM version kds rs
  | [], [], q, hq, _ => by simp at hq
  | s :: kds, r :: rs, q, hq, h => by
    simp only [List.mem_cons] at hq
    simp only [interleaveM, List.mem_cons]
    rcases hq with rfl | hq
    · simp
    · exact Or.inr (Or.inr (interleaveM_mem_rs version kds rs q hq (by simpa using h)))
  | [], _ :: _, _, _, h => by simp at h
  | _ :: _, [], q, hq, _ => by simp at hq

theorem interleaveM_mem_keys (version : Int) : ∀ (kds : List KD) (rs : List RSpec), ∀ d ∈ kds, kds.length = rs.length →
    keySpec version d ∈ interleaveM version kds rs
  | [], [], d, hd, _ => by simp at hd
  | e :: kds, r :: rs, d, hd, h => by
    simp only [List.mem_cons] at hd
    simp only [interleaveM, List.mem_cons]
    rcases hd with rfl | hd
    · simp
    · exact Or.inr (Or.inr (interleaveM_mem_keys version kds rs d hd (by simpa using h)))
  | [], _ :: _, _, _, h => by simp at h
  | _ :: _, [], d, hd, h => by simp at h

def dictMSpec (version : Int) (kds : List KD) (rs : List RSpec) : RSpec :=
  ⟨123 :: (sersAll (interleaveM version kds rs) ++ [48]),
    fun b => [.dict (pairsFlat (rootsAll (interleaveM version kds rs) (b + 1)))] ++ layAll (interleaveM version kds rs) (b + 1),
    fun b => .ref b, needSeq (interleaveM version kds rs) + 2, hgtSeq (interleaveM version kds rs) + 2⟩

theorem dictMSpec_ok (cfg : Cfg) (version : Int)
    (kds : List KD) (rs : List RSpec) (hl : kds.length = rs.length)
    (hkok : ∀ d ∈ kds, (keySpec version d).ok cfg) (hgood : ∀ d ∈ kds, KDgood d) (hnd : kds.Pairwise KDsep2)
    (hs1 : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) (he1 : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack)
    (hok : ∀ r ∈ rs, r.ok cfg) :
    (dictMSpec version kds rs).ok cfg := by
  intro depth fuel s rest hd hn hst hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge _ r (interleaveM_mem_rs version kds rs r hr hl); simp only [dictMSpec] at hd; omega
  have hkh : ∀ d ∈ kds, depth + 1 + (keySpec version d).hgt ≤ maxDepth := by
    intro d hdm; have := hgtSeq_ge _ _ (interleaveM_mem_keys version kds rs d hdm hl); simp only [dictMSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [dictMSpec] at hd; omega
  have hs' : s.data.drop s.pos = 123 :: (sersAll (interleaveM version kds rs) ++ 48 :: rest) := by simpa [dictMSpec] using hst
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      sersAll (interleaveM version kds rs) ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _
    rw [drop_succ_of s _ _ hs']
  simp only [dictMSpec] at hn
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref s.heap.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref s.heap.length)).run st =
      Except.ok (Val.ref s.heap.length, { st with refs := st.refs }) := fun _ => rfl
  have hl2 := dictLoopM_specs cfg version (depth + 1) s.heap.length (by simp only [dictMSpec] at hd; omega) kds rs hl
    hkok hgood hok hhg hkh hs1 he1 hnd fuel [] [] { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest trivial (by simp) (by simp) (by omega)
    hs1' (heap_get_append _ _) hR
  erw [hbr, ha]
  simp only [bind, Except.bind]
  erw [hbr, hri]
  simp only [bind, Except.bind]
  change (dictLoop cfg fuel (depth + 1) s.heap.length >>= fun _ => pure (some (Val.ref s.heap.length)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hl2]
  simp only [bind, Except.bind]
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll (interleaveM version kds rs) (s.heap.length + 1)).set s.heap.length
      (Obj.dict ([] ++ pairsFlat (rootsAll (interleaveM version kds rs) (s.heap.length + 1)))) =
      s.heap ++ ([Obj.dict (pairsFlat (rootsAll (interleaveM version kds rs) (s.heap.length + 1)))] ++ layAll (interleaveM version kds rs) (s.heap.length + 1)) := by
    rw [List.set_append_left s.heap.length _ (by simp), heap_set_append]
    simp
  simp only [List.length_append, List.length_cons, List.length_nil, Nat.zero_add]
  rw [hset2]
  simp [dictMSpec, Nat.add_assoc]
  show Except.ok _ = Except.ok _
  congr 3
  omega

theorem interleaveM_length (version : Int) : ∀ (kds : List KD) (rs : List RSpec), kds.length = rs.length →
    (interleaveM version kds rs).length = 2 * kds.length
  | [], [], _ => rfl
  | s :: kds, r :: rs, h => by
    have := interleaveM_length version kds rs (by simpa using h)
    simp only [interleaveM, List.length_cons]; omega
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

end PyLean.Pickle.Marshal
