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

/-- An item of a tuple key: a constant that is not a number, or a leaf object (int, string, bytes). -/
inductive TI where
  | a (v : Val)
  | o (ob : Obj)
  deriving DecidableEq

/-- The kind of a dict key: a singleton constant or a (non-interned) `str` of that text. -/
inductive KD where
  | a (v : Val)
  | s (t : List Nat)
  | i (n : Int)
  | b (t : List Nat)
  | t (ns : List TI)
  | f (x : Binary64.F64)
  deriving DecidableEq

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

theorem toKD_ne_t (i : TI) (ns : List TI) : toKD i ≠ .t ns := by
  cases i with
  | a v => simp [toKD]
  | o ob => cases ob <;> simp [toKD]

def itemRoot : TI → Nat → Val
  | .a v, _ => v
  | .o _, c => .ref c

def adv : TI → Nat
  | .a _ => 0
  | .o _ => 1

/-- Two item lists of a tuple key that `tuple_richcompare` tells apart: the lists have different lengths, or
the first items that are not identical are separate (`KDsep`). -/
def TSep : List TI → List TI → Prop
  | [], [] => False
  | i :: r, j :: s => KDsep (toKD i) (toKD j) ∨ (i = j ∧ TSep r s)
  | [], _ :: _ => True
  | _ :: _, [] => True

theorem TSep_irrefl : ∀ ns : List TI, ¬ TSep ns ns
  | [] => by simp [TSep]
  | i :: r => by
    intro h
    simp only [TSep] at h
    rcases h with h | ⟨_, h⟩
    · exact h.1 rfl
    · exact TSep_irrefl r h

/-- Two keys that `PyDict_SetItem` keeps apart: `KDsep`, and for two tuples `TSep`. -/
def KDsep2 (d k : KD) : Prop := KDsep d k ∧ ∀ ns ms, d = .t ns → k = .t ms → TSep ns ms

/-- The leaf objects a tuple key may hold: ints, (non-interned) strings and bytes. -/
def LeafObj (o : Obj) : Prop := (∃ n, o = .int n) ∨ (∃ t, o = .str t false) ∨ (∃ t, o = .bytes t) ∨ ∃ x, o = .float x

def objSpec (version : Int) : Obj → RSpec
  | .int n => intSpec n
  | .str t _ => strSpec version t
  | .bytes t => bytesSpec t
  | .float x => floatSpec x
  | _ => atomSpec .none

def LeafTI : TI → Prop
  | .a v => IsAtom v
  | .o ob => LeafObj ob

def tiSpec (version : Int) : TI → RSpec
  | .a v => atomSpec v
  | .o ob => objSpec version ob

/-- The values of a tuple key's items when its leaf objects are read from address `c` on. -/
def rootsT : Nat → List TI → List Val
  | _, [] => []
  | c, .a v :: r => v :: rootsT c r
  | c, .o _ :: r => .ref c :: rootsT (c + 1) r

/-- The objects a tuple key's items allocate. -/
def layT : List TI → List Obj
  | [] => []
  | .a _ :: r => layT r
  | .o ob :: r => ob :: layT r

theorem rootsT_length : ∀ (c : Nat) (its : List TI), (rootsT c its).length = its.length
  | _, [] => rfl
  | c, .a v :: r => by simp [rootsT, rootsT_length c r]
  | c, .o _ :: r => by simp [rootsT, rootsT_length (c + 1) r]

def keySpec (version : Int) : KD → RSpec
  | .a v => atomSpec v
  | .s t => strSpec version t
  | .i n => intSpec n
  | .b t => bytesSpec t
  | .f x => floatSpec x
  | .t ns => if 4 ≤ version ∧ ns.length < 256 then tupleSSpec (ns.map (tiSpec version)) else tupleLSpec (ns.map (tiSpec version))

/-- The addresses `c, c+1, ...` of `n` consecutive objects. -/
def refsFrom : Nat → Nat → List Val
  | _, 0 => []
  | c, n + 1 => .ref c :: refsFrom (c + 1) n

theorem refsFrom_length (c n : Nat) : (refsFrom c n).length = n := by
  induction n generalizing c with
  | zero => rfl
  | succ n ih => simp [refsFrom, ih]

theorem layAll_tis (version : Int) : ∀ (its : List TI) (c : Nat), (∀ i ∈ its, LeafTI i) →
    layAll (its.map (tiSpec version)) c = layT its
  | [], _, _ => rfl
  | .a v :: r, c, h => by
    have ih := layAll_tis version r c (fun x hx => h x (by simp [hx]))
    simp [layAll, tiSpec, atomSpec, layT, ih]
  | .o ob :: r, c, h => by
    have ih := layAll_tis version r (c + 1) (fun x hx => h x (by simp [hx]))
    have lo : LeafObj ob := h (.o ob) (by simp)
    rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;>
      simp [layAll, tiSpec, objSpec, intSpec, strSpec, bytesSpec, floatSpec, layT, ih]

theorem rootsAll_tis (version : Int) : ∀ (its : List TI) (c : Nat), (∀ i ∈ its, LeafTI i) →
    rootsAll (its.map (tiSpec version)) c = rootsT c its
  | [], _, _ => rfl
  | .a v :: r, c, h => by
    have ih := rootsAll_tis version r c (fun x hx => h x (by simp [hx]))
    simp [rootsAll, tiSpec, atomSpec, rootsT, ih]
  | .o ob :: r, c, h => by
    have ih := rootsAll_tis version r (c + 1) (fun x hx => h x (by simp [hx]))
    have lo : LeafObj ob := h (.o ob) (by simp)
    rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;>
      simp [rootsAll, tiSpec, objSpec, intSpec, strSpec, bytesSpec, floatSpec, rootsT, ih]

theorem keySpec_t_lay (version : Int) (ns : List TI) (hl : ∀ i ∈ ns, LeafTI i) (b : Nat) :
    (keySpec version (.t ns)).lay b = [.tuple ((rootsT (b + 1) ns).map some)] ++ layT ns := by
  by_cases hc : 4 ≤ version ∧ ns.length < 256
  · simp [keySpec, hc, tupleSSpec, layAll_tis version ns _ hl, rootsAll_tis version ns _ hl]
  · simp [keySpec, hc, tupleLSpec, layAll_tis version ns _ hl, rootsAll_tis version ns _ hl]

theorem keySpec_t_root (version : Int) (ns : List TI) (b : Nat) : (keySpec version (.t ns)).root b = .ref b := by
  by_cases hc : 4 ≤ version ∧ ns.length < 256
  · simp [keySpec, hc, tupleSSpec]
  · simp [keySpec, hc, tupleLSpec]

/-- The items are at `c, c+1, ...` (leaf objects) or constants (no address). -/
def TisAt (h : Heap) : Nat → List TI → Prop
  | _, [] => True
  | c, .a v :: r => IsAtom v ∧ TisAt h c r
  | c, .o ob :: r => c < h.length ∧ LeafObj ob ∧ h.get c = ob ∧ TisAt h (c + 1) r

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
  | .t ns, R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .tuple ((rootsT (q + 1) ns).map some) ∧ TisAt h (q + 1) ns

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

theorem rootsT_inj (h : Heap) : ∀ (ns ms : List TI) (c : Nat), TisAt h c ns → TisAt h c ms →
    rootsT c ns = rootsT c ms → ns = ms
  | [], [], _, _, _, _ => rfl
  | .a v :: ns, .a w :: ms, c, ⟨_, r1⟩, ⟨_, r2⟩, he => by
    simp only [rootsT, List.cons.injEq] at he
    rw [he.1, rootsT_inj h ns ms c r1 r2 he.2]
  | .a v :: ns, .o ob :: ms, c, ⟨hv, _⟩, _, he => by
    simp only [rootsT, List.cons.injEq] at he
    rcases hv with rfl | rfl | rfl | rfl | rfl <;> cases he.1
  | .o ob :: ns, .a w :: ms, c, _, ⟨hw, _⟩, he => by
    simp only [rootsT, List.cons.injEq] at he
    rcases hw with rfl | rfl | rfl | rfl | rfl <;> cases he.1
  | .o ob :: ns, .o ob' :: ms, c, ⟨_, _, h1, r1⟩, ⟨_, _, h2, r2⟩, he => by
    simp only [rootsT, List.cons.injEq] at he
    rw [h1] at h2
    rw [h2, rootsT_inj h ns ms (c + 1) r1 r2 he.2]
  | [], _ :: _, _, _, _, he => by
    have := congrArg List.length he; simp [rootsT_length] at this
  | _ :: _, [], _, _, _, he => by
    have := congrArg List.length he; simp [rootsT_length] at this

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

theorem map_some_inj : ∀ (l l' : List Val), l.map some = l'.map some → l = l'
  | [], [], _ => rfl
  | a :: l, b :: l', h => by
    simp only [List.map_cons, List.cons.injEq, Option.some.injEq] at h
    rw [h.1, map_some_inj l l' h.2]
  | [], _ :: _, h => by simp at h
  | _ :: _, [], h => by simp at h

theorem forM_ok_of {α : Type} (f : α → Py Unit) : ∀ l : List α, (∀ x ∈ l, f x = .ok ()) → l.forM f = .ok ()
  | [], _ => rfl
  | x :: l, h => by
    have ih := forM_ok_of f l (fun y hy => h y (by simp [hy]))
    simp [List.forM_cons, h x (by simp)]
    simp only [bind, Except.bind]
    exact ih

theorem rootsT_mem (h : Heap) : ∀ (ns : List TI) (c : Nat) (y : Val), TisAt h c ns → y ∈ rootsT c ns →
    (∃ v, y = v ∧ IsAtom v) ∨ ∃ a o, y = .ref a ∧ h.get a = o ∧ LeafObj o
  | [], _, y, _, hy => by simp [rootsT] at hy
  | .a v :: ns, c, y, ⟨hv, r1⟩, hy => by
    simp only [rootsT, List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact Or.inl ⟨_, rfl, hv⟩
    · exact rootsT_mem h ns c y r1 hy
  | .o ob :: ns, c, y, ⟨_, ln, h1, r1⟩, hy => by
    simp only [rootsT, List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact Or.inr ⟨c, ob, rfl, h1, ln⟩
    · exact rootsT_mem h ns (c + 1) y r1 hy

theorem hashCk_tup (h : Heap) (f : Nat) (q : Nat) (ns : List TI)
    (hq : h.get q = .tuple ((rootsT (q + 1) ns).map some)) (hi : TisAt h (q + 1) ns) :
    hashCk h (f + 2) [] (.ref q) = .ok () := by
  unfold hashCk
  simp only [hq, List.not_mem_nil, ite_false]
  refine forM_ok_of _ _ ?_
  intro x hx
  obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
  rcases rootsT_mem h ns (q + 1) y hi hy with ⟨v, rfl, hv⟩ | ⟨a, o, rfl, ha, lo⟩
  · exact hashCk_atom h (f + 0) [q] y hv
  · rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;> simp [hashCk, ha]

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
    (hT : ∀ (p q : Nat) (ns ms : List TI), d = .t ns → kd = .t ms →
      h.get p = .tuple ((rootsT (p + 1) ns).map some) → h.get q = .tuple ((rootsT (q + 1) ms).map some) →
      TisAt h (p + 1) ns → TisAt h (q + 1) ms → pyEq h (es + 1) (.ref p) (.ref q) = .ok false) :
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
      obtain ⟨q, hR1, _, hq, _⟩ := hk
      rw [hR1]
      exact pyEq_bytes_tup h es p q t' _ hp hq
    | f x =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_bytes_float h es p q x t' hp hq
  | t ns' =>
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
      obtain ⟨q, hR1, _, hq, hiq⟩ := hk
      rw [hR1]
      exact hT p q ns' ms rfl rfl hp hq hip hiq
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
      obtain ⟨q, hR1, _, hq, _⟩ := hk
      rw [hR1]
      exact pyEq_float_tup h es p q x' _ hp hq
    | f y =>
      obtain ⟨q, hR1, _, hq⟩ := hk
      rw [hR1]
      exact pyEq_floats h es p q x' y hp hq (fun e => hne (by rw [e])) (hff x' y rfl rfl)

theorem TisAt_head_kr (h : Heap) (c : Nat) (i : TI) (r : List TI) (ht : TisAt h c (i :: r)) :
    KeyRep h (toKD i) (itemRoot i c) := by
  cases i with
  | a v => exact ⟨rfl, ht.1⟩
  | o ob =>
    obtain ⟨hlt, lo, hg, _⟩ := ht
    rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
    · exact ⟨c, rfl, hlt, hg⟩
    · exact ⟨c, rfl, hg⟩
    · exact ⟨c, rfl, hlt, hg⟩
    · exact ⟨c, rfl, hlt, hg⟩

theorem pyEq_item_same (h : Heap) (e : Nat) (c d : Nat) (i : TI) (r s : List TI) (h1 : TisAt h c (i :: r))
    (h2 : TisAt h d (i :: s)) :
    pyEq h (e + 1) (itemRoot i c) (itemRoot i d) = .ok true ∨
    pyEq h (e + 1) (itemRoot i c) (itemRoot i d) = .ok false := by
  cases i with
  | a v => left; unfold pyEq; simp [itemRoot]
  | o ob =>
    obtain ⟨_, lo, hc, _⟩ := h1
    obtain ⟨_, _, hd, _⟩ := h2
    by_cases hcd : c = d
    · subst hcd; left; simp [pyEq, itemRoot]
    · rcases lo with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
      · left; simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd, numEq, realEq]
      · left; simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd]
      · left; simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd]
      · cases hb : fEq x x
        · right; simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd, numEq, realEq, hb]
        · left; simp [pyEq, itemRoot, numOf, tupleItems, hc, hd, hcd, numEq, realEq, hb]

theorem rootsT_cons (c : Nat) (i : TI) (r : List TI) :
    rootsT c (i :: r) = (itemRoot i c) :: rootsT (c + adv i) r := by
  cases i <;> rfl

theorem TisAt_tail (h : Heap) (c : Nat) (i : TI) (r : List TI) (ht : TisAt h c (i :: r)) : TisAt h (c + adv i) r := by
  cases i with
  | a v => exact ht.2
  | o ob => exact ht.2.2.2

theorem eqSlots_tis (h : Heap) (e : Nat) : ∀ (ns ms : List TI) (c d : Nat), ns.length = ms.length →
    TisAt h c ns → TisAt h d ms → TSep ns ms →
    pyEq.eqSlots h (e + 1) (((rootsT c ns).map some).zip ((rootsT d ms).map some)) = .ok false
  | [], [], _, _, _, _, _, hs => absurd hs (by simp [TSep])
  | i :: ns, j :: ms, c, d, hl, hti, htj, hs => by
    rw [rootsT_cons, rootsT_cons]
    simp only [List.map_cons, List.zip_cons_cons, pyEq.eqSlots]
    simp only [TSep] at hs
    rcases hs with hs | ⟨rfl, hs⟩
    · have hp := pyEq_KD h e (toKD i) (toKD j) _ _ (TisAt_head_kr h c i ns hti) (TisAt_head_kr h d j ms htj) hs
        (fun p q ns' ms' h1 _ => absurd h1 (toKD_ne_t i ns'))
      rw [hp]
      simp only [bind, Except.bind]
      rfl
    · rcases pyEq_item_same h e c d i ns ms hti htj with hp | hp
      · rw [hp]
        simp only [bind, Except.bind, if_true]
        exact eqSlots_tis h e ns ms (c + adv i) (d + adv i) (by simpa using hl) (TisAt_tail h c i ns hti) (TisAt_tail h d i ms htj) hs
      · rw [hp]
        simp only [bind, Except.bind]
        rfl
  | [], _ :: _, _, _, hl, _, _, _ => by simp at hl
  | _ :: _, [], _, _, hl, _, _, _ => by simp at hl

theorem pyEq_tups (h : Heap) (es : Nat) (p q : Nat) (ns ms : List TI)
    (hp : h.get p = .tuple ((rootsT (p + 1) ns).map some))
    (hq : h.get q = .tuple ((rootsT (q + 1) ms).map some))
    (hip : TisAt h (p + 1) ns) (hiq : TisAt h (q + 1) ms) (hne : TSep ns ms) :
    pyEq h (es + 2) (.ref p) (.ref q) = .ok false := by
  have hpq : p ≠ q := by
    intro e; subst e
    rw [hp] at hq
    have hr := map_some_inj _ _ (Obj.tuple.inj hq)
    exact TSep_irrefl ns (by rw [rootsT_inj h ns ms (p + 1) hip hiq hr] at hne ⊢; exact hne)
  by_cases hl : ns.length = ms.length
  · have := eqSlots_tis h es ns ms (p + 1) (q + 1) hl hip hiq hne
    simp [pyEq, numOf, tupleItems, hp, hq, hpq, rootsT_length, hl]
    exact this
  · simp [pyEq, numOf, tupleItems, hp, hq, hpq, rootsT_length, hl]

theorem pyEq_KD' (h : Heap) (es : Nat) (hes : 1 ≤ es) (d kd : KD) (k R : Val) (hd : KeyRep h d k)
    (hk : KeyRep h kd R) (hs : KDsep2 d kd) : pyEq h (es + 1) k R = .ok false := by
  refine pyEq_KD h es d kd k R hd hk hs.1 ?_
  intro p q ns ms hd' hk' hp hq hip hiq
  obtain ⟨e', rfl⟩ : ∃ e', es = e' + 1 := ⟨es - 1, by omega⟩
  exact pyEq_tups h e' p q ns ms hp hq hip hiq (hs.2 ns ms hd' hk')

theorem hashCk_KD (h : Heap) (f : Nat) (hf : 1 ≤ f) (kd : KD) (R : Val) (hk : KeyRep h kd R) :
    hashCk h (f + 1) [] R = .ok () := by
  cases kd with
  | a v => obtain ⟨hR1, hv⟩ := hk; rw [hR1]; exact hashCk_atom h f [] v hv
  | s t => obtain ⟨q, hR1, hq⟩ := hk; rw [hR1]; exact hashCk_strref h f q t hq
  | i n => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [hashCk, hq]
  | b t => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [hashCk, hq]
  | f x => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [hashCk, hq]
  | t ns =>
    obtain ⟨q, hR1, _, hq, hi⟩ := hk; rw [hR1]
    obtain ⟨f', rfl⟩ : ∃ f', f = f' + 1 := ⟨f - 1, by omega⟩
    exact hashCk_tup h f' q ns hq hi

theorem dictGo_M (h : Heap) (es : Nat) (hes : 1 ≤ es) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val) :
    ∀ (kvs : List (Val × Val)) (ds : List KD), KM h kvs ds → (∀ d ∈ ds, KDsep2 d kd) →
      dictSetItem.go h (es + 1) R v kvs = .ok (kvs ++ [(R, v)])
  | [], [], _, _ => by simp [dictSetItem.go]
  | (k', v') :: rest, d :: ds, hks, hsep => by
    obtain ⟨hd, hrest⟩ := hks
    have h2 := pyEq_KD' h es hes d kd k' R hd hR (hsep d (by simp))
    unfold dictSetItem.go
    rw [h2]
    simp only [bind, Except.bind]
    rw [dictGo_M h es hes kd R hR v rest ds hrest (fun d' hm => hsep d' (by simp [hm]))]
    rfl
  | [], _ :: _, hks, _ => by exact absurd hks (by simp [KM])
  | _ :: _, [], hks, _ => by exact absurd hks (by simp [KM])

theorem dictSetItem_M (h : Heap) (hs es : Nat) (hhs : 1 ≤ hs) (hes : 1 ≤ es) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val)
    (kvs : List (Val × Val)) (ds : List KD) (hks : KM h kvs ds) (hsep : ∀ d ∈ ds, KDsep2 d kd) :
    dictSetItem h (hs + 1) (es + 1) kvs R v = .ok (kvs ++ [(R, v)]) := by
  unfold dictSetItem
  rw [hashCk_KD h hs hhs kd R hR]
  exact dictGo_M h es hes kd R hR v kvs ds hks hsep

/-- The objects a key is read as: a `str` or an int. -/
def objKey (o : Obj) : Prop := (∃ t, o = .str t false) ∨ (∃ n, o = .int n) ∨ (∃ t, o = .bytes t) ∨ (∃ T, o = .tuple T) ∨ ∃ x, o = .float x

theorem objKey_of_leaf (o : Obj) (h : LeafObj o) : objKey o := by
  rcases h with ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩
  · exact Or.inr (Or.inl ⟨_, rfl⟩)
  · exact Or.inl ⟨_, rfl⟩
  · exact Or.inr (Or.inr (Or.inl ⟨_, rfl⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨_, rfl⟩)))

theorem TisAt_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
    (hl : h.length ≤ h'.length) : ∀ (ns : List TI) (c : Nat), TisAt h c ns → TisAt h' c ns
  | [], _, _ => trivial
  | .a v :: ns, c, ⟨hv, h3⟩ => ⟨hv, TisAt_mono h h' hm hl ns c h3⟩
  | .o n :: ns, c, ⟨h1, ln, h2, h3⟩ => ⟨by omega, ln, hm c _ (objKey_of_leaf n ln) h1 h2, TisAt_mono h h' hm hl ns (c + 1) h3⟩

theorem TisAt_set (X : Heap) (a : Nat) (kvs : List (Val × Val)) (o : Obj) (hg : X.get a = .dict kvs) :
    ∀ (ns : List TI) (c : Nat), TisAt X c ns → TisAt (X.set a o) c ns
  | [], _, _ => trivial
  | .a v :: ns, c, ⟨hv, h3⟩ => ⟨hv, TisAt_set X a kvs o hg ns c h3⟩
  | .o n :: ns, c, ⟨h1, ln, h2, h3⟩ => by
    have hca : c ≠ a := by
      intro e; subst e; rw [hg] at h2
      rcases ln with ⟨k, rfl⟩ | ⟨t, rfl⟩ | ⟨t, rfl⟩ | ⟨x, rfl⟩ <;> cases h2
    exact ⟨by simpa using h1, ln, by rw [heap_get_set_ne _ _ _ _ hca]; exact h2, TisAt_set X a kvs o hg ns (c + 1) h3⟩

theorem TisAt_lay : ∀ (ns : List TI) (pre post : Heap), (∀ i ∈ ns, LeafTI i) → TisAt (pre ++ (layT ns ++ post)) pre.length ns
  | [], _, _, _ => trivial
  | .a v :: ns, pre, post, hl => ⟨hl (.a v) (by simp), by
      simpa [layT] using TisAt_lay ns pre post (fun x hx => hl x (by simp [hx]))⟩
  | .o n :: ns, pre, post, hl => by
    have e : pre ++ (layT (.o n :: ns) ++ post) = (pre ++ [n]) ++ (layT ns ++ post) := by simp [layT]
    rw [e]
    refine ⟨by simp, hl (.o n) (by simp), ?_, ?_⟩
    · rw [heap_get_append_left _ _ _ (by simp)]; exact heap_get_append _ _
    · have := TisAt_lay ns (pre ++ [n]) post (fun x hx => hl x (by simp [hx]))
      simpa using this

theorem KeyRep_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
    (hl : h.length ≤ h'.length) :
    ∀ (kd : KD) (R : Val), KeyRep h kd R → KeyRep h' kd R
  | .a _, _, hk => hk
  | .s _, _, ⟨q, hR, hq⟩ => ⟨q, hR, hm q _ (Or.inl ⟨_, rfl⟩)
      (heap_lt_of_ne h q _ (by intro hh; cases hh) hq) hq⟩
  | .i _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inl ⟨_, rfl⟩)) hlt hq⟩
  | .b _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr (Or.inl ⟨_, rfl⟩))) hlt hq⟩
  | .f _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr (Or.inr (Or.inr ⟨_, rfl⟩)))) hlt hq⟩
  | .t _, _, ⟨q, hR, hlt, hq, hi⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr (Or.inr (Or.inl ⟨_, rfl⟩)))) hlt hq, TisAt_mono h h' hm hl _ (q + 1) hi⟩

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
    rw [keySpec_t_root, keySpec_t_lay version ns hg]
    have e : (h0 ++ ([Obj.tuple ((rootsT (h0.length + 1) ns).map some)] ++ layT ns)) ++ post =
        (h0 ++ [Obj.tuple ((rootsT (h0.length + 1) ns).map some)]) ++ (layT ns ++ post) := by simp
    rw [e]
    refine ⟨h0.length, rfl, by simp, ?_, ?_⟩
    · rw [heap_get_append_left _ _ _ (by simp)]; exact heap_get_append _ _
    · have := TisAt_lay ns (h0 ++ [Obj.tuple ((rootsT (h0.length + 1) ns).map some)]) post hg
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
  | .t ns, _, ⟨q, hR, hlt, hq, hi⟩ => by
    have hqa : q ≠ a := by
      intro e; subst e; rw [hg] at hq; cases hq
    exact ⟨q, hR, by simpa using hlt, by rw [heap_get_set_ne _ _ _ _ hqa]; exact hq, TisAt_set X a kvs o hg ns (q + 1) hi⟩

/-- The items of a dict with atom or `str` keys, in the order they are read: key, value, key, value. -/
def interleaveM (version : Int) : List KD → List RSpec → List RSpec
  | d :: kds, r :: rs => keySpec version d :: r :: interleaveM version kds rs
  | _, _ => []

theorem dictLoopM_specs (cfg : Cfg) (version : Int) (depth a : Nat) (hd : depth + 1 ≤ maxDepth)
    (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack) :
    ∀ (kds : List KD) (rs : List RSpec), kds.length = rs.length →
    (∀ d ∈ kds, (keySpec version d).ok cfg) → (∀ d ∈ kds, KDgood d) → (∀ r ∈ rs, r.ok cfg) →
    (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) → (∀ d ∈ kds, depth + (keySpec version d).hgt ≤ maxDepth) →
    kds.Pairwise KDsep2 → ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (ds0 : List KD) (s : RSt) (rest : List Nat),
    KM s.heap kvs0 ds0 → (∀ t ∈ kds, ∀ d ∈ ds0, KDsep2 d t) → needSeq (interleaveM version kds rs) + 1 ≤ fuel →
    s.data.drop s.pos = sersAll (interleaveM version kds rs) ++ 48 :: rest → Heap.get s.heap a = .dict kvs0 →
    s.refs.length < 0x7ffffffe →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with pos := s.pos + (sersAll (interleaveM version kds rs)).length + 1, heap := (s.heap ++ layAll (interleaveM version kds rs) s.heap.length).set a (.dict (kvs0 ++ pairsFlat (rootsAll (interleaveM version kds rs) s.heap.length))) }) := by
  intro kds
  induction kds with
  | nil =>
    intro rs hl _ _ _ _ _ _ fuel kvs0 ds0 s rest _ _ hf hs hg _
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
    intro rs hl hkok hgood hok hhg hkh hnd fuel kvs0 ds0 s rest hks hdis hf hs hg hR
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
    have hdn := dictSetItem_M ((s.heap ++ (keySpec version kd).lay s.heap.length) ++ r.lay (s.heap ++ (keySpec version kd).lay s.heap.length).length)
      hs' he' (by omega) (by omega) kd _ hRep (r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length) kvs0 ds0 hKS2 (hdis kd (by simp))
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
      (fun q hq => hhg q (by simp [hq])) (fun q hq => hkh q (by simp [hq])) hnd'.2 (g + 1) (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]) (ds0 ++ [kd])
      { s with pos := s.pos + (keySpec version kd).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)])) } rest
      hKS4 (by
        intro t' ht' d hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hdis t' (by simp [ht']) d h
        · rw [List.mem_singleton] at h; subst h; exact hnd'.1 t' ht')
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

theorem dictMSpec_ok (cfg : Cfg) (version : Int) (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack)
    (kds : List KD) (rs : List RSpec) (hl : kds.length = rs.length)
    (hkok : ∀ d ∈ kds, (keySpec version d).ok cfg) (hgood : ∀ d ∈ kds, KDgood d) (hnd : kds.Pairwise KDsep2)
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
  have hl2 := dictLoopM_specs cfg version (depth + 1) s.heap.length (by simp only [dictMSpec] at hd; omega) hs1 he1 kds rs hl
    hkok hgood hok hhg hkh hnd fuel [] [] { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest trivial (by simp) (by omega)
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
