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

/-- The kind of a dict key: a singleton constant or a (non-interned) `str` of that text. -/
inductive KD where
  | a (v : Val)
  | s (t : List Nat)
  | i (n : Int)
  | b (t : List Nat)
  deriving DecidableEq

def bytesSpec (b : List Nat) : RSpec :=
  ⟨115 :: (longLE b.length ++ b), fun _ => [.bytes b], fun base => .ref base, 0, 1⟩

def intSpec (x : Int) : RSpec := ⟨intBytes x 0, fun _ => [.int x], fun b => .ref b, 0, 1⟩

/-- The integer a key compares equal to: `False` and `True` are 0 and 1, an int is itself, the others have none. -/
def kn : KD → Option Int
  | .a .false => some 0
  | .a .true => some 1
  | .a _ => none
  | .s _ => none
  | .i n => some n
  | .b _ => none

/-- Two key kinds that `PyDict_SetItem` keeps apart: different kinds, and no integer value in common. -/
def KDsep (d k : KD) : Prop := d ≠ k ∧ ∀ m, kn d = some m → kn k = some m → False

def keySpec (version : Int) : KD → RSpec
  | .a v => atomSpec v
  | .s t => strSpec version t
  | .i n => intSpec n
  | .b t => bytesSpec t

theorem keySpec_need (version : Int) (kd : KD) : (keySpec version kd).need = 0 := by
  cases kd <;> rfl

theorem keySpec_hgt (version : Int) (kd : KD) : (keySpec version kd).hgt = 1 := by
  cases kd <;> rfl

def KDgood : KD → Prop
  | .a v => AtomB v
  | .s _ => True
  | .i _ => True
  | .b _ => True

/-- How a key of kind `kd` reads back in the heap `h`. -/
def KeyRep (h : Heap) : KD → Val → Prop
  | .a v, R => R = v ∧ IsAtom v
  | .s t, R => ∃ q, R = .ref q ∧ h.get q = .str t false
  | .i n, R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .int n
  | .b t, R => ∃ q, R = .ref q ∧ q < h.length ∧ h.get q = .bytes t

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

theorem pyEq_KD (h : Heap) (es : Nat) (d kd : KD) (k R : Val) (hd : KeyRep h d k) (hk : KeyRep h kd R)
    (hs : KDsep d kd) : pyEq h (es + 1) k R = .ok false := by
  obtain ⟨hne, hm⟩ := hs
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

theorem hashCk_KD (h : Heap) (f : Nat) (kd : KD) (R : Val) (hk : KeyRep h kd R) :
    hashCk h (f + 1) [] R = .ok () := by
  cases kd with
  | a v => obtain ⟨hR1, hv⟩ := hk; rw [hR1]; exact hashCk_atom h f [] v hv
  | s t => obtain ⟨q, hR1, hq⟩ := hk; rw [hR1]; exact hashCk_strref h f q t hq
  | i n => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [hashCk, hq]
  | b t => obtain ⟨q, hR1, _, hq⟩ := hk; rw [hR1]; simp [hashCk, hq]

theorem dictGo_M (h : Heap) (es : Nat) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val) :
    ∀ (kvs : List (Val × Val)) (ds : List KD), KM h kvs ds → (∀ d ∈ ds, KDsep d kd) →
      dictSetItem.go h (es + 1) R v kvs = .ok (kvs ++ [(R, v)])
  | [], [], _, _ => by simp [dictSetItem.go]
  | (k', v') :: rest, d :: ds, hks, hsep => by
    obtain ⟨hd, hrest⟩ := hks
    have h2 := pyEq_KD h es d kd k' R hd hR (hsep d (by simp))
    unfold dictSetItem.go
    rw [h2]
    simp only [bind, Except.bind]
    rw [dictGo_M h es kd R hR v rest ds hrest (fun d' hm => hsep d' (by simp [hm]))]
    rfl
  | [], _ :: _, hks, _ => by exact absurd hks (by simp [KM])
  | _ :: _, [], hks, _ => by exact absurd hks (by simp [KM])

theorem dictSetItem_M (h : Heap) (hs es : Nat) (kd : KD) (R : Val) (hR : KeyRep h kd R) (v : Val)
    (kvs : List (Val × Val)) (ds : List KD) (hks : KM h kvs ds) (hsep : ∀ d ∈ ds, KDsep d kd) :
    dictSetItem h (hs + 1) (es + 1) kvs R v = .ok (kvs ++ [(R, v)]) := by
  unfold dictSetItem
  rw [hashCk_KD h hs kd R hR]
  exact dictGo_M h es kd R hR v kvs ds hks hsep

/-- The objects a key is read as: a `str` or an int. -/
def objKey (o : Obj) : Prop := (∃ t, o = .str t false) ∨ (∃ n, o = .int n) ∨ ∃ t, o = .bytes t

theorem KeyRep_mono (h h' : Heap) (hm : ∀ p o, objKey o → p < h.length → h.get p = o → h'.get p = o)
    (hl : h.length ≤ h'.length) :
    ∀ (kd : KD) (R : Val), KeyRep h kd R → KeyRep h' kd R
  | .a _, _, hk => hk
  | .s _, _, ⟨q, hR, hq⟩ => ⟨q, hR, hm q _ (Or.inl ⟨_, rfl⟩)
      (heap_lt_of_ne h q _ (by intro hh; cases hh) hq) hq⟩
  | .i _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inl ⟨_, rfl⟩)) hlt hq⟩
  | .b _, _, ⟨q, hR, hlt, hq⟩ => ⟨q, hR, by omega, hm q _ (Or.inr (Or.inr ⟨_, rfl⟩)) hlt hq⟩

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

/-- The items of a dict with atom or `str` keys, in the order they are read: key, value, key, value. -/
def interleaveM (version : Int) : List KD → List RSpec → List RSpec
  | d :: kds, r :: rs => keySpec version d :: r :: interleaveM version kds rs
  | _, _ => []

theorem dictLoopM_specs (cfg : Cfg) (version : Int) (depth a : Nat) (hd : depth + 1 ≤ maxDepth)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    ∀ (kds : List KD) (rs : List RSpec), kds.length = rs.length →
    (∀ d ∈ kds, (keySpec version d).ok cfg) → (∀ d ∈ kds, KDgood d) → (∀ r ∈ rs, r.ok cfg) →
    (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) →
    kds.Pairwise KDsep → ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (ds0 : List KD) (s : RSt) (rest : List Nat),
    KM s.heap kvs0 ds0 → (∀ t ∈ kds, ∀ d ∈ ds0, KDsep d t) → needSeq rs + 1 ≤ fuel →
    s.data.drop s.pos = sersAll (interleaveM version kds rs) ++ 48 :: rest → Heap.get s.heap a = .dict kvs0 →
    s.refs.length < 0x7ffffffe →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with pos := s.pos + (sersAll (interleaveM version kds rs)).length + 1, heap := (s.heap ++ layAll (interleaveM version kds rs) s.heap.length).set a (.dict (kvs0 ++ pairsFlat (rootsAll (interleaveM version kds rs) s.heap.length))) }) := by
  intro kds
  induction kds with
  | nil =>
    intro rs hl _ _ _ _ _ fuel kvs0 ds0 s rest _ _ hf hs hg _
    have hrs : rs = [] := List.length_eq_zero_iff.mp (by simpa using hl.symm)
    subst hrs
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq] at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [interleaveM, sersAll] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, interleaveM, sersAll, layAll, rootsAll, pairsFlat]
    simp only [bind, Except.bind]
    rfl
  | cons kd kds ih =>
    intro rs hl hkok hgood hok hhg hnd fuel kvs0 ds0 s rest hks hdis hf hs hg hR
    obtain ⟨r, rs', rfl⟩ : ∃ r rs', rs = r :: rs' := by
      cases rs with
      | nil => simp at hl
      | cons r rs' => exact ⟨r, rs', rfl⟩
    have hl' : kds.length = rs'.length := by simpa using hl
    have hkt := hkok kd (by simp)
    have hgk := hgood kd (by simp)
    have hr := hok r (by simp)
    have hrh := hhg r (by simp)
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    have hs0 : s.data.drop s.pos = (keySpec version kd).ser ++ (r.ser ++ (sersAll (interleaveM version kds rs') ++ 48 :: rest)) := by
      simpa [interleaveM, sersAll, List.append_assoc] using hs
    have e1 : (rObject cfg (g + 1) depth).run s = .ok (some ((keySpec version kd).root s.heap.length),
        { s with pos := s.pos + (keySpec version kd).ser.length, heap := s.heap ++ (keySpec version kd).lay s.heap.length }) :=
      hkt depth g s _ (by rw [keySpec_hgt]; exact hd) (by rw [keySpec_need]; exact Nat.zero_le _) hs0 hR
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
      hs' he' kd _ hRep (r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length) kvs0 ds0 hKS2 (hdis kd (by simp))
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
        intro hh; subst hh; rw [hg1] at hp; rcases hu with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨t, rfl⟩ <;> cases hp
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
      (fun q hq => hhg q (by simp [hq])) hnd'.2 (g + 1) (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)]) (ds0 ++ [kd])
      { s with pos := s.pos + (keySpec version kd).ser.length + r.ser.length, heap := X.set a (Obj.dict (kvs0 ++ [((keySpec version kd).root s.heap.length, r.root (s.heap ++ (keySpec version kd).lay s.heap.length).length)])) } rest
      hKS4 (by
        intro t' ht' d hmem
        rcases List.mem_append.mp hmem with h | h
        · exact hdis t' (by simp [ht']) d h
        · rw [List.mem_singleton] at h; subst h; exact hnd'.1 t' ht')
      (by simp [needSeq] at hf ⊢; omega) hs3 hg3 hR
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

def dictMSpec (version : Int) (kds : List KD) (rs : List RSpec) : RSpec :=
  ⟨123 :: (sersAll (interleaveM version kds rs) ++ [48]),
    fun b => [.dict (pairsFlat (rootsAll (interleaveM version kds rs) (b + 1)))] ++ layAll (interleaveM version kds rs) (b + 1),
    fun b => .ref b, needSeq rs + 2, hgtSeq rs + 2⟩

theorem dictMSpec_ok (cfg : Cfg) (version : Int) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (kds : List KD) (rs : List RSpec) (hl : kds.length = rs.length)
    (hkok : ∀ d ∈ kds, (keySpec version d).ok cfg) (hgood : ∀ d ∈ kds, KDgood d) (hnd : kds.Pairwise KDsep)
    (hok : ∀ r ∈ rs, r.ok cfg) :
    (dictMSpec version kds rs).ok cfg := by
  intro depth fuel s rest hd hn hst hR
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [dictMSpec] at hd; omega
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
    hkok hgood hok hhg hnd fuel [] [] { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest trivial (by simp) (by omega)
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

theorem interleaveM_hgt (version : Int) : ∀ (kds : List KD) (rs : List RSpec), ∀ q ∈ interleaveM version kds rs,
    q.hgt ≤ hgtSeq rs + 1
  | [], [], q, hq => by simp [interleaveM] at hq
  | d :: kds, r :: rs, q, hq => by
    simp only [interleaveM, List.mem_cons] at hq
    simp only [hgtSeq]
    rcases hq with h1 | h2 | hq
    · rw [h1, keySpec_hgt]; omega
    · rw [h2]; have := Nat.le_max_left r.hgt (hgtSeq rs); omega
    · have := interleaveM_hgt version kds rs q hq
      have := Nat.le_max_right r.hgt (hgtSeq rs); omega
  | [], _ :: _, q, hq => by simp [interleaveM] at hq
  | _ :: _, [], q, hq => by simp [interleaveM] at hq

theorem interleaveM_sers (version : Int) : ∀ (kds : List KD) (rs : List RSpec), kds.length = rs.length →
    (sersAll rs).length ≤ (sersAll (interleaveM version kds rs)).length
  | [], [], _ => by simp [interleaveM]
  | s :: kds, r :: rs, h => by
    have := interleaveM_sers version kds rs (by simpa using h)
    simp only [interleaveM, sersAll, List.map_cons, List.flatten_cons, List.length_append] at this ⊢
    omega
  | [], _ :: _, h => by simp at h
  | s :: kds, [], h => by simp at h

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

end PyLean.Pickle.Marshal
