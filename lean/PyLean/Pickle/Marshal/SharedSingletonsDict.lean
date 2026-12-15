import PyLean.Pickle.Marshal.SharedEmptyTupleDict
import PyLean.Pickle.Marshal.SharedFloatStrRoundTrip
import PyLean.Pickle.Marshal.ReaderTupleSlice
import PyLean.Pickle.Marshal.ReaderFrozenDicts

/-!
# Marshal round-trip for dicts, lists, and tuples with shared CPython singletons at versions ≥ 3

Generalizes `SharedEmptyTupleDict.lean` from a 1-bit `()`-only state to an arbitrary reference
table (`tab : List (Val × Nat)` on the writer, `refs : List (Option Val)` on the reader), with no
global uniqueness restriction on `wcfg.unique`:
- `LeafSpecS` extended to floats (`floatLeafS`) and non-interned strings (`strLeafS`).
- First-visit `FLAG_REF` specs for `.emptyTuple`, shared ints (such as CPython small ints `-5..256`),
  and shared bytes (such as CPython 1-byte `bytes` singletons).
- General `TYPE_REF` backreference spec (`backrefSpec idx v'`) at any table index `idx < bit31`.
- Containers: non-empty tuples (`tupS`, `tupL`), lists (`lst`), and `KD`-keyed dicts (`dictMS`).

Includes the CPython 3.15.2 verified version-4 witness `edgeTupDict_v4_witness` for
`{(): None, ((), 100001): True, (True, 100001): False, (1, 100002): None}`, where both `()` and
the small int `1` are shared singletons (`FLAG_REF` + `TYPE_REF`).
-/

namespace PyLean.Pickle.Marshal

/-! ## Additional `LeafSpecS` instances: floats and non-interned strings -/

theorem floatLeafS (cfg : Cfg) (version : Int) (hv : 1 < version) (x : Binary64.F64) :
    LeafSpecS cfg version (.float x) (floatSpec x) where
  toLeafSpec := floatLeaf cfg version hv x
  WS := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg, hv, ite_true]
    exact ((wByte_writes (103 + 0)).seq (wFloatBin_writes x)).congr (by simp [floatSpec])

theorem strLeafS (cfg : Cfg) (version : Int) (s : List Nat) (hs : ∀ c ∈ s, c ≤ 0x10FFFF)
    (hl : (s.length : Int) ≤ size32Max) (hu : ((utf8Bytes s).length : Int) ≤ size32Max)
    (hc : cachedStr s = false) : LeafSpecS cfg version (.str s false) (strSpec version s) where
  toLeafSpec := strLeaf cfg version s hs hl hu hc
  WS := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg]
    change Writes _ (strCode version false s :: strPayload version s)
    unfold strCode strPayload
    by_cases ha : version ≥ 4 ∧ isAscii s = true
    · have hb := isAscii_lt s ha.2
      by_cases hlen : s.length < 256
      · have hm : s.length % 256 = s.length := Nat.mod_eq_of_lt hlen
        simp only [ha, hlen, and_self, Bool.and_true, decide_true, ite_true, ite_false, Bool.false_eq_true]
        exact ((wByte_writes _).seq (wShortPString_writes s hb)).congr (by simp [List.cons.injEq, hm])
      · simp only [ha, hlen, and_self, Bool.and_true, decide_true, ite_true, ite_false, Bool.false_eq_true]
        exact ((wByte_writes _).seq (wPString_writes s hb hl)).congr (by simp)
    · have hb := utf8Bytes_lt s hs
      simp [ha]
      exact ((wByte_writes _).seq (wPString_writes _ hb hu)).congr (by simp [List.cons.injEq])

theorem complexLeafS (cfg : Cfg) (version : Int) (hv : 1 < version) (re im : Binary64.F64) :
    LeafSpecS cfg version (.complex re im) (complexSpec re im) where
  toLeafSpec := complexLeaf cfg version hv re im
  WS := fun wcfg h ac fuel depth cstack a hg => by
    rw [wComplexObject]
    simp only [hg, hv, ite_true]
    exact ((wByte_writes (121 + 0)).seq ((wFloatBin_writes re).seq (wFloatBin_writes im))).congr (by simp [complexSpec])

/-! ## General reference-table specs (`RSpec.okR` and `WritesR`) -/

/-- Reader spec threading an arbitrary reference table `refs0 → refs1`. -/
def RSpec.okR (cfg : Cfg) (r : RSpec) (refs0 refs1 : List (Option Val)) : Prop :=
  ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + r.hgt ≤ maxDepth → r.need ≤ fuel →
    s.data.drop s.pos = r.ser ++ rest → s.refs = refs0 →
    (rObject cfg (fuel + 1) depth).run s = .ok (some (r.root s.heap.length),
      { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay s.heap.length, refs := refs1 })

theorem RSpec.ok_to_okR {cfg : Cfg} {r : RSpec} (h : r.ok cfg)
    (refs : List (Option Val)) (hlt : refs.length < 0x7ffffffe) : r.okR cfg refs refs := by
  intro depth fuel s rest hd hf hs hrefs
  have e := h depth fuel s rest hd hf hs (by rw [hrefs]; exact hlt)
  simpa [hrefs] using e

/-- Writer spec threading an arbitrary reference table `tab0 → tab1`. -/
def WritesR (m : WM Unit) (tab0 tab1 : List (Val × Nat)) (out : List Nat) : Prop :=
  ∀ s : WSt, s.table = some tab0 →
    ∃ t, m.run s = .ok ((), t) ∧ t.out = s.out ++ out ∧ t.table = some tab1

theorem WritesR.pure (tab : List (Val × Nat)) : WritesR (pure ()) tab tab [] := by
  intro s hs; exact ⟨s, rfl, by simp, hs⟩

theorem WritesR.seq {m1 m2 : WM Unit} {t0 t1 t2 : List (Val × Nat)} {o1 o2 : List Nat}
    (h1 : WritesR m1 t0 t1 o1) (h2 : WritesR m2 t1 t2 o2) :
    WritesR (m1 >>= fun _ => m2) t0 t2 (o1 ++ o2) := by
  intro s hs
  obtain ⟨s1, e1, ho1, ht1⟩ := h1 s hs
  obtain ⟨s2, e2, ho2, ht2⟩ := h2 s1 ht1
  refine ⟨s2, ?_, by rw [ho2, ho1, List.append_assoc], ht2⟩
  rw [StateT.run_bind, e1]; exact e2

theorem WritesR.congr {m : WM Unit} {t0 t1 : List (Val × Nat)} {o1 o2 : List Nat}
    (h : WritesR m t0 t1 o1) (heq : o1 = o2) : WritesR m t0 t1 o2 := heq ▸ h

theorem Writes.toR {m : WM Unit} {o : List Nat} (h : Writes m o) (tab : List (Val × Nat)) :
    WritesR m tab tab o := by
  intro s hs; exact ⟨{ s with out := s.out ++ o }, h s, rfl, hs⟩

/-! ## First-visit `FLAG_REF` and `TYPE_REF` backreference specs -/

/-- `TYPE_INT | FLAG_REF` (or `TYPE_LONG | FLAG_REF`) for a shared int (e.g. small ints `-5..256`). -/
def intRefSpec (x : Int) : RSpec :=
  ⟨intBytes x 128, fun _ => [.int x], fun p => .ref p, 0, 1⟩

/-- `TYPE_STRING | FLAG_REF` for a shared `bytes` object (e.g. 1-byte `bytes` singletons). -/
def bytesRefSpec (b : List Nat) : RSpec :=
  ⟨(115 + 128) :: longLE b.length ++ b, fun _ => [.bytes b], fun p => .ref p, 0, 1⟩

/-- `TYPE_BINARY_FLOAT | FLAG_REF` for a shared `float` object (version ≥ 2). -/
def floatRefSpec (x : Binary64.F64) : RSpec :=
  ⟨(103 + 128) :: leBytes8 x, fun _ => [.float x], fun p => .ref p, 0, 1⟩

/-- `TYPE_SHORT_ASCII | FLAG_REF` (`250`) for a shared short ASCII non-interned `str` (version ≥ 4). -/
def strRefSpec (s : List Nat) : RSpec :=
  ⟨250 :: s.length :: s, fun _ => [.str s false], fun p => .ref p, 0, 1⟩

/-- `TYPE_SLICE` (`58`) for an unshared slice of three atoms (version ≥ 5). -/
def sliceSpec (x y z : Val) : RSpec :=
  ⟨[58, aByte x, aByte y, aByte z], fun _ => [.slice x y z], fun p => .ref p, 4, 2⟩

/-- `TYPE_FROZENDICT` (`125`) for an unshared frozendict of atom pairs (version ≥ 6). -/
def fdictSpec (ps : List (Val × Val)) : RSpec :=
  ⟨125 :: pairBytes ps ++ [48], fun _ => [.dict ps, .frozendict ps], fun p => .ref (p + 1), ps.length + 2, 2⟩

/-- `TYPE_REF idx` (`'r'`) backreference to any previously registered value `v'`. -/
def backrefSpec (idx : Nat) (v' : Val) : RSpec :=
  ⟨114 :: longLE idx, fun _ => [], fun _ => v', 0, 1⟩

theorem emptyTupleRefSpec_okR (cfg : Cfg) (version : Int) (refs : List (Option Val)) :
    (emptyTupleRefSpec version).okR cfg refs (refs ++ [some .emptyTuple]) := by
  intro depth fuel s rest hd hf hs hrefs
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  by_cases hv : 4 ≤ version
  · simp only [emptyTupleRefSpec, hv, ite_true] at hd hf hs ⊢
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have hdep : ¬ (depth + 1 > maxDepth) := by omega
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = 0 :: rest := by
      show s.data.drop (s.pos + 1) = _; exact drop_succ_of s _ _ hs
    have e1 := rByte_run { s with pos := s.pos + 1 } 0 rest hs1 (by omega)
    rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
    show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) true n : RM (Option Val)).run _ = _
    erw [hb, e1]; simp only [bind, Except.bind]
    show (readTuple cfg (f + 1) (depth + 1) true 0).run { s with pos := s.pos + 1 + 1 } = _
    simp [readTuple, rRefIf, rRef, modify, modifyGet, MonadStateOf.modifyGet,
      StateT.run_bind, StateT.run_pure, hrefs, Nat.add_assoc]; rfl
  · simp only [emptyTupleRefSpec, hv, ite_false] at hd hf hs ⊢
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    have hdep : ¬ (depth + 1 > maxDepth) := by omega
    have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE 0 ++ rest := by
      show s.data.drop (s.pos + 1) = _; exact drop_succ_of s _ _ hs
    have hlen : 4 ≤ s.data.length - (s.pos + 1) := by
      have := congrArg List.length hs1; simp [longLE] at this; omega
    have e1 : rLong.run { s with pos := s.pos + 1 } = .ok (0, { s with pos := s.pos + 1 + 4 }) := by
      rw [rLong_run]; simp [hs1, show ¬ (s.data.length - (s.pos + 1) < 4) by omega, longLE, leNat, signed]
    rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs (by omega)]
    simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
    show (StateT.bind rLong fun n => StateT.bind (checkSize n "tuple") fun m =>
      readTuple cfg (f + 1) (depth + 1) true m : RM (Option Val)).run _ = _
    erw [hb, e1]
    simp only [bind, Except.bind, checkSize, show ¬ ((0 : Int) < 0) by decide,
      show ¬ ((0 : Int) > size32Max) by simp [size32Max], ite_false]
    show (readTuple cfg (f + 1) (depth + 1) true 0).run { s with pos := s.pos + 1 + 4 } = _
    simp [readTuple, rRefIf, rRef, modify, modifyGet, MonadStateOf.modifyGet,
      StateT.run_bind, StateT.run_pure, hrefs, longLE, Nat.add_assoc]; rfl

theorem intRefSpec_okR (cfg : Cfg) (x : Int) (hl : ((b15 x.natAbs).length : Int) ≤ size32Max)
    (refs : List (Option Val)) (p : Nat) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (intRefSpec x).hgt ≤ maxDepth →
      (intRefSpec x).need ≤ fuel → s.data.drop s.pos = (intRefSpec x).ser ++ rest →
      s.refs = refs → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref p),
        { s with pos := s.pos + (intRefSpec x).ser.length, heap := s.heap ++ [.int x], refs := refs ++ [some (.ref p)] }) := by
  intro depth fuel s rest hd _ hs hrefs hp
  have e := rObject_int cfg fuel depth (by simpa [intRefSpec] using hd) x true hl s rest (by simpa [intRefSpec] using hs)
  simpa [intRefSpec, hrefs, hp] using e

theorem bytesRefSpec_okR (cfg : Cfg) (b : List Nat) (hl : (b.length : Int) ≤ size32Max)
    (refs : List (Option Val)) (p : Nat) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (bytesRefSpec b).hgt ≤ maxDepth →
      (bytesRefSpec b).need ≤ fuel → s.data.drop s.pos = (bytesRefSpec b).ser ++ rest →
      s.refs = refs → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref p),
        { s with pos := s.pos + (bytesRefSpec b).ser.length, heap := s.heap ++ [.bytes b], refs := refs ++ [some (.ref p)] }) := by
  intro depth fuel s rest hd _ hs hrefs hp
  have e := rObject_bytes cfg fuel depth (by simpa [bytesRefSpec] using hd) true b hl s rest (by simpa [bytesRefSpec] using hs)
  have elen : (bytesRefSpec b).ser.length = 5 + b.length := by
    have l4 : (longLE (b.length : Int)).length = 4 := rfl
    simp [bytesRefSpec, l4]; omega
  rw [elen]
  simpa [bytesRefSpec, hrefs, hp, Nat.add_assoc] using e

theorem floatRefSpec_okR (cfg : Cfg) (x : Binary64.F64) (refs : List (Option Val)) (p : Nat) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (floatRefSpec x).hgt ≤ maxDepth →
      (floatRefSpec x).need ≤ fuel → s.data.drop s.pos = (floatRefSpec x).ser ++ rest →
      s.refs = refs → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref p),
        { s with pos := s.pos + (floatRefSpec x).ser.length, heap := s.heap ++ [.float x], refs := refs ++ [some (.ref p)] }) := by
  intro depth fuel s rest hd _ hs hrefs hp
  have e := rObject_binfloat cfg fuel depth (by simpa [floatRefSpec] using hd) (103 + 128) true (Or.inr ⟨rfl, rfl⟩) x s rest
    (by simpa [floatRefSpec] using hs)
  have elen : (floatRefSpec x).ser.length = 9 := by
    have l8 : (leBytes8 x).length = 8 := rfl
    simp [floatRefSpec, l8]
  rw [elen]
  simpa [floatRefSpec, hrefs, hp] using e

theorem strRefSpec_okR (cfg : Cfg) (s : List Nat) (hl : s.length < 256) (hc : cachedStr s = false)
    (refs : List (Option Val)) (p : Nat) :
    ∀ (depth fuel : Nat) (st : RSt) (rest : List Nat), depth + (strRefSpec s).hgt ≤ maxDepth →
      (strRefSpec s).need ≤ fuel → st.data.drop st.pos = (strRefSpec s).ser ++ rest →
      st.refs = refs → st.heap.length = p →
      (rObject cfg (fuel + 1) depth).run st = .ok (some (.ref p),
        { st with pos := st.pos + (strRefSpec s).ser.length, heap := st.heap ++ [.str s false], refs := refs ++ [some (.ref p)] }) := by
  intro depth fuel st rest hd _ hs hrefs hp
  have e := strN_R cfg s hl hc fuel depth (by simpa [strRefSpec] using hd) st rest (by simpa [strRefSpec] using hs)
  simpa [strRefSpec, hrefs, hp] using e

theorem sliceSpec_okR (cfg : Cfg) (x y z : Val) (hx : AtomB x) (hy : AtomB y) (hz : AtomB z)
    (refs : List (Option Val)) (hlt : refs.length < 0x7ffffffe) (p : Nat) :
    ∀ (depth fuel : Nat) (st : RSt) (rest : List Nat), depth + (sliceSpec x y z).hgt ≤ maxDepth →
      (sliceSpec x y z).need ≤ fuel → st.data.drop st.pos = (sliceSpec x y z).ser ++ rest →
      st.refs = refs → st.heap.length = p →
      (rObject cfg (fuel + 1) depth).run st = .ok (some (.ref p),
        { st with pos := st.pos + (sliceSpec x y z).ser.length, heap := st.heap ++ [.slice x y z], refs := refs }) := by
  intro depth fuel st rest hd hf hs hrefs hp
  have e := rObject_slice cfg fuel depth (by simpa [sliceSpec] using hd) (58 + 0) false (Or.inl ⟨rfl, rfl⟩)
    x y z hx hy hz (by simpa [sliceSpec] using hf) st rest (by rw [hrefs]; exact hlt) (by simpa [sliceSpec] using hs)
  simpa [sliceSpec, hrefs, hp] using e

theorem fdictSpec_okR (cfg : Cfg) (ps : List (Val × Val))
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ q ∈ ps, AtomB q.1 ∧ AtomB q.2) (hnd : (ps.map Prod.fst).Nodup)
    (refs : List (Option Val)) (hlt : refs.length < 0x7ffffffe) (p : Nat) :
    ∀ (depth fuel : Nat) (st : RSt) (rest : List Nat), depth + (fdictSpec ps).hgt ≤ maxDepth →
      (fdictSpec ps).need ≤ fuel → st.data.drop st.pos = (fdictSpec ps).ser ++ rest →
      st.refs = refs → st.heap.length = p →
      (rObject cfg (fuel + 1) depth).run st = .ok (some (.ref (p + 1)),
        { st with pos := st.pos + (fdictSpec ps).ser.length, heap := st.heap ++ [.dict ps, .frozendict ps], refs := refs }) := by
  intro depth fuel st rest hd hf hs hrefs hp
  have hs' : st.data.drop st.pos = 125 :: (pairBytes ps ++ 48 :: rest) := by
    simpa [fdictSpec, List.append_assoc] using hs
  have e := rObject_frozendict cfg fuel depth (by simpa [fdictSpec] using hd) 125 false (Or.inl ⟨rfl, rfl⟩)
    ps hs1 he1 hat hnd (by simpa [fdictSpec] using hf) st rest (by rw [hrefs]; exact hlt) hs'
  have hlen : (fdictSpec ps).ser.length = 2 * ps.length + 2 := by
    simp [fdictSpec, pairBytes_length]
  rw [hlen]
  simpa [fdictSpec, hrefs, hp, Nat.add_assoc] using e

theorem backrefSpec_okR (cfg : Cfg) (idx : Nat) (v' : Val) (refs : List (Option Val))
    (hlt : idx < refs.length) (h2 : (idx : Int) < 2 ^ 31) (hget : refs.getD idx none = some v') :
    (backrefSpec idx v').okR cfg refs refs := by
  intro depth fuel s rest hd _ hs hrefs
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  simp only [backrefSpec] at hd hs ⊢
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = longLE idx ++ rest := by
    show s.data.drop (s.pos + 1) = _; exact drop_succ_of s _ _ hs
  have e1 := rLong_reads (idx : Int) (by omega) h2 { s with pos := s.pos + 1 } rest hs1
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  erw [hb, e1]
  have hp4 : (longLE (idx : Int)).length = 4 := rfl
  have hgetR : ∀ st : RSt, (getThe RSt : RM RSt).run st = .ok (st, st) := fun _ => rfl
  simp only [hp4, bind, Except.bind]
  erw [hb, hgetR]
  simp only [bind, Except.bind, hrefs, show ¬ ((idx : Int) < 0 ∨ (refs.length : Int) ≤ (idx : Int)) by omega,
    ite_false, Int.toNat_natCast, List.getD_eq_getElem?_getD]
  have hget' : refs[idx]?.getD none = some v' := by simpa [List.getD_eq_getElem?_getD] using hget
  rw [hget']
  simp [StateT.run_pure, longLE, Nat.add_assoc]; rfl

/-! ## General writer lemmas (`WritesR`) -/

theorem wObject_node_writesR (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack a : Nat)
    (hu : cfg.unique (.ref a) = true) (hi : isInternedStr h (.ref a) = false)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (t0 t1 : List (Val × Nat)) (b : List Nat)
    (hw : WritesR (wComplexObject cfg h version ac fuel (depth + 1) (cstack + 1) false (.ref a) 0) t0 t1 b) :
    WritesR (wObject cfg h version ac (fuel + 1) depth cstack false (some (.ref a))) t0 t1 b := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s htab
  rw [wObject]; simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hbr, wRef_zero cfg h version (.ref a) hu hi s]
  simp only [bind, Except.bind]
  exact hw s htab

theorem wRef_first_run (wcfg : WCfg) (h : Heap) (version : Int) (v : Val) (tab : List (Val × Nat))
    (hv : 3 ≤ version) (hu : wcfg.unique v = false) (hmiss : tableGet tab v = none)
    (hlen : tab.length < 0x7fffffff) (hmi : marksIncomplete h v = false) (s : WSt) (htab : s.table = some tab) :
    (wRef wcfg h false version v).run s = .ok (some 0x80, { s with table := some (tab ++ [(v, tab.length)]) }) := by
  have hv3 : ¬ (version < 3) := by omega
  have hlt : ¬ (tab.length ≥ 0x7fffffff) := by omega
  unfold wRef
  simp [htab, hv3, hu, hmiss, hlt, hmi]
  rfl

theorem wObject_node_first_writesR (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack a : Nat)
    (hv : 3 ≤ version) (hu : cfg.unique (.ref a) = false)
    (t0 t1 : List (Val × Nat)) (hmiss : tableGet t0 (.ref a) = none) (hlen : t0.length < 0x7fffffff)
    (hmi : marksIncomplete h (.ref a) = false)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (b : List Nat)
    (hw : WritesR (wComplexObject cfg h version ac fuel (depth + 1) (cstack + 1) false (.ref a) 0x80)
      (t0 ++ [(.ref a, t0.length)]) t1 b) :
    WritesR (wObject cfg h version ac (fuel + 1) depth cstack false (some (.ref a))) t0 t1 b := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s htab
  rw [wObject]; simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hbr, wRef_first_run cfg h version (.ref a) t0 hv hu hmiss hlen hmi s htab]
  simp only [bind, Except.bind]
  exact hw { s with table := some (t0 ++ [(.ref a, t0.length)]) } rfl

theorem wObject_emptyTuple_first_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (hv : 3 ≤ version) (hu : wcfg.unique .emptyTuple = false)
    (hmiss : tableGet tab .emptyTuple = none) (hlen : tab.length < 0x7fffffff)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 2) depth cstack false (some .emptyTuple))
      tab (tab ++ [(.emptyTuple, tab.length)]) (emptyTupleRefSpec version).ser := by
  intro s htab
  have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have href := wRef_first_run wcfg h version .emptyTuple tab hv hu hmiss hlen rfl s htab
  rw [wObject]; simp only [hc', hd', ite_false]
  erw [hbr, href]; simp only [bind, Except.bind]
  rw [wComplexObject]
  by_cases hv4 : 4 ≤ version
  · simp only [emptyTupleRefSpec, hv4, ite_true, show (0 : Nat) < 256 by omega, decide_true, Bool.and_true, List.length_nil]
    have e := ((wByte_writes (41 + 0x80)).seq (wByte_writes 0)) { s with table := some (tab ++ [(.emptyTuple, tab.length)]) }
    exact ⟨_, e, by simp, rfl⟩
  · simp only [emptyTupleRefSpec, hv4, ite_false, decide_false, Bool.false_and, List.length_nil]
    have e := ((wByte_writes (40 + 0x80)).seq (wSize_writes 0 (by simp [size32Max]))) { s with table := some (tab ++ [(.emptyTuple, tab.length)]) }
    exact ⟨_, e, by simp, rfl⟩

theorem wObject_intRef_first_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (a : Nat) (x : Int) (hg : h.get a = .int x)
    (hl : ((b15 x.natAbs).length : Int) ≤ size32Max)
    (hv : 3 ≤ version) (hu : wcfg.unique (.ref a) = false)
    (hmiss : tableGet tab (.ref a) = none) (hlen : tab.length < 0x7fffffff)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 2) depth cstack false (some (.ref a)))
      tab (tab ++ [(.ref a, tab.length)]) (intRefSpec x).ser := by
  intro s htab
  have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hmi : marksIncomplete h (.ref a) = false := by simp [marksIncomplete, hg]
  have href := wRef_first_run wcfg h version (.ref a) tab hv hu hmiss hlen hmi s htab
  rw [wObject]; simp only [hc', hd', ite_false]
  erw [hbr, href]; simp only [bind, Except.bind]
  have e := (wComplexObject_int wcfg h a x hg version ac fuel (depth + 1) (cstack + 1) false 0x80 (by omega) hl)
    { s with table := some (tab ++ [(.ref a, tab.length)]) }
  exact ⟨_, e, by simp [intRefSpec], rfl⟩

theorem wObject_bytesRef_first_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (a : Nat) (b : List Nat) (hg : h.get a = .bytes b)
    (hb : ∀ c ∈ b, c < 256) (hl : (b.length : Int) ≤ size32Max)
    (hv : 3 ≤ version) (hu : wcfg.unique (.ref a) = false)
    (hmiss : tableGet tab (.ref a) = none) (hlen : tab.length < 0x7fffffff)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 2) depth cstack false (some (.ref a)))
      tab (tab ++ [(.ref a, tab.length)]) (bytesRefSpec b).ser := by
  refine wObject_node_first_writesR wcfg h version ac (fuel + 1) depth cstack a hv hu tab _ hmiss hlen
    (by simp [marksIncomplete, hg]) hd hc _ ?_
  rw [wComplexObject]; simp only [hg]
  exact (((wByte_writes (115 + 0x80)).toR _).seq ((wPString_writes b hb hl).toR _)).congr (by simp [bytesRefSpec])

theorem wObject_floatRef_first_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (a : Nat) (x : Binary64.F64) (hg : h.get a = .float x)
    (hv : 3 ≤ version) (hu : wcfg.unique (.ref a) = false)
    (hmiss : tableGet tab (.ref a) = none) (hlen : tab.length < 0x7fffffff)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 2) depth cstack false (some (.ref a)))
      tab (tab ++ [(.ref a, tab.length)]) (floatRefSpec x).ser := by
  have hv1 : 1 < version := by omega
  refine wObject_node_first_writesR wcfg h version ac (fuel + 1) depth cstack a hv hu tab _ hmiss hlen
    (by simp [marksIncomplete, hg]) hd hc _ ?_
  rw [wComplexObject]; simp only [hg, hv1, ite_true]
  exact (((wByte_writes (103 + 0x80)).toR _).seq ((wFloatBin_writes x).toR _)).congr (by simp [floatRefSpec])

theorem wObject_strRef_first_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (a : Nat) (s : List Nat) (hg : h.get a = .str s false)
    (ha : isAscii s = true) (hl : s.length < 256)
    (hv4 : 4 ≤ version) (hu : wcfg.unique (.ref a) = false)
    (hmiss : tableGet tab (.ref a) = none) (hlen : tab.length < 0x7fffffff)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 2) depth cstack false (some (.ref a)))
      tab (tab ++ [(.ref a, tab.length)]) (strRefSpec s).ser := by
  refine wObject_node_first_writesR wcfg h version ac (fuel + 1) depth cstack a (by omega) hu tab _ hmiss hlen
    (by simp [marksIncomplete, hg]) hd hc _ ?_
  exact (strN_W wcfg h version ac a fuel (depth + 1) (cstack + 1) hv4 s hg ha hl).toR _

theorem wObject_slice_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (a : Nat) (x y z : Val) (hg : h.get a = .slice x y z)
    (hx : AtomB x) (hy : AtomB y) (hz : AtomB z) (hv5 : 5 ≤ version) (hu : wcfg.unique (.ref a) = true)
    (fuel depth cstack : Nat) (hd : depth + 2 ≤ maxDepth) (hc : cstack + 2 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 3) depth cstack false (some (.ref a)))
      tab tab (sliceSpec x y z).ser := by
  obtain ⟨bx, hbx, _⟩ := hx
  obtain ⟨by', hby, _⟩ := hy
  obtain ⟨bz, hbz, _⟩ := hz
  refine wObject_node_writesR wcfg h version ac (fuel + 2) depth cstack a hu
    (by simp [isInternedStr, hg]) (by omega) (by omega) tab tab _ ?_
  rw [wComplexObject]; simp only [hg, show ¬ (version < 5) by omega, ite_false]
  have wx := wObject_atom_writes wcfg h version ac fuel (depth + 1) (cstack + 1) (by omega) (by omega) false (some x) bx hbx
  have wy := wObject_atom_writes wcfg h version ac fuel (depth + 1) (cstack + 1) (by omega) (by omega) false (some y) by' hby
  have wz := wObject_atom_writes wcfg h version ac fuel (depth + 1) (cstack + 1) (by omega) (by omega) false (some z) bz hbz
  have hcomp : WritesR (wComplete wcfg false version (.ref a)) tab tab [] := by
    intro st htab
    unfold wComplete
    have hv3 : ¬ (version < 3) := by omega
    simp [htab, hv3, hu]
    exact ⟨st, rfl, by simp, htab⟩
  exact (((wByte_writes (58 + 0)).toR tab).seq ((wx.toR tab).seq ((wy.toR tab).seq ((wz.toR tab).seq hcomp)))).congr
    (by simp [sliceSpec, aByte, hbx, hby, hbz])

theorem set_node_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (xs : List Val)
    (fl : Nat) (tab : List (Val × Nat)) (hg : h.get a = .set xs) (hat : ∀ x ∈ xs, AtomB x)
    (hau : ∀ x v, wcfg.audit x v = .pass) (hn : (xs.length : Int) ≤ size32Max)
    (hsort : (xs.map aByte).Pairwise (· < ·)) (g depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wComplexObject wcfg h version ac (g + 3 + 1) depth cstack false (.ref a) fl)
      tab tab (((60 + fl) % 256) :: (longLE xs.length ++ xs.map aByte)) := by
  have hat' : ∀ x ∈ xs, (atomByte (some x)).isSome := fun x hx => by
    obtain ⟨b, hb, _⟩ := hat x hx; simp [hb]
  have hsortid : (sortKeys (keysOf xs 0)) = keysOf xs 0 := sortKeys_id _ (keysOf_pairwise xs 0 hsort)
  have hkb : (keysOf xs 0).map keyByte = xs.map aByte := by
    have := (sortedElems xs).2; rw [hsortid] at this; rw [this, keysOf_map]
  rw [wComplexObject]; simp only [hg]
  refine WritesR.congr (o1 := [(60 + fl) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte))
    (((wByte_writes (60 + fl)).toR tab).seq
    (((wSize_writes xs.length hn).toR tab).seq ?_)) (by rw [hsortid, hkb]; simp)
  intro s htab
  rw [setEntries_pass _ _ xs (fun x hx => hau x version), StateT.run_bind, forIn_ok_of_step_lt xs _
    (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
    (fun _ _ => rfl) ([], 0, false) (by simp) s]
  · rw [foldl_keys]; simp only [List.nil_append, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
    have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
      intro ks; induction ks <;> simp [*]
    have hM : ∀ t ∈ sortKeys (keysOf xs 0),
        Writes (wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2)) [keyByte t] := by
      intro t ht
      have hk := keysOf_prop xs 0 hat' t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop xs 0 hat' u hu).1)).1.mem_iff.mp ht)
      obtain ⟨_, b, hb, ht1⟩ := hk
      have := wObject_atom_writes wcfg h version ac (g + 2) depth cstack hd hc true (some t.2.2) b hb
      have hkb' : keyByte t = b % 256 := by simp [keyByte, ht1]
      rw [hkb']; exact this
    have hw := forIn_writes (sortKeys (keysOf xs 0))
      (fun t => wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2))
      (fun t => [keyByte t]) hM
    rw [hfm] at hw
    refine ⟨{ s with out := s.out ++ (sortKeys (keysOf xs 0)).map keyByte }, ?_, rfl, htab⟩
    simp only [bind, Except.bind, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
    have e := hw s
    have e2 : ∀ (m : WM PUnit), (StateT.bind m (fun _ => (pure () : WM Unit))).run s =
        (m.run s >>= fun p => (pure () : WM Unit).run p.2) := fun m => rfl
    rw [e2]; erw [e]; rfl
  · intro x hxs r s' hi
    have hne : (r.2.1 == xs.length) = false := by simp; omega
    obtain ⟨b, hbx, _⟩ := hat x hxs
    simp only [hne, Bool.false_eq_true, ↓reduceIte, hau x version, liftExcept]
    rw [writeString_atom' wcfg h version ac (g + 1) cstack x b hbx hc]
    simp [aByte, hbx]; rfl

theorem fset_node_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (a : Nat) (xs : List Val)
    (fl : Nat) (tab : List (Val × Nat)) (hg : h.get a = .frozenset xs) (hat : ∀ x ∈ xs, AtomB x)
    (hau : ∀ x v, wcfg.audit x v = .pass) (hn : (xs.length : Int) ≤ size32Max)
    (hsort : (xs.map aByte).Pairwise (· < ·)) (g depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wComplexObject wcfg h version ac (g + 3 + 1) depth cstack false (.ref a) fl)
      tab tab (((62 + fl) % 256) :: (longLE xs.length ++ xs.map aByte)) := by
  have hat' : ∀ x ∈ xs, (atomByte (some x)).isSome := fun x hx => by
    obtain ⟨b, hb, _⟩ := hat x hx; simp [hb]
  have hsortid : (sortKeys (keysOf xs 0)) = keysOf xs 0 := sortKeys_id _ (keysOf_pairwise xs 0 hsort)
  have hkb : (keysOf xs 0).map keyByte = xs.map aByte := by
    have := (sortedElems xs).2; rw [hsortid] at this; rw [this, keysOf_map]
  rw [wComplexObject]; simp only [hg]
  refine WritesR.congr (o1 := [(62 + fl) % 256] ++ (longLE xs.length ++ (sortKeys (keysOf xs 0)).map keyByte))
    (((wByte_writes (62 + fl)).toR tab).seq
    (((wSize_writes xs.length hn).toR tab).seq ?_)) (by rw [hsortid, hkb]; simp)
  intro s htab
  rw [setEntries_pass _ _ xs (fun x hx => hau x version), StateT.run_bind, forIn_ok_of_step_lt xs _
    (fun x r => (r.1 ++ [([aByte x], r.2.1, x)], r.2.1 + 1, r.2.2)) (fun r => r.2.1) xs.length ?hF
    (fun _ _ => rfl) ([], 0, false) (by simp) s]
  · rw [foldl_keys]; simp only [List.nil_append, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
    have hfm : ∀ ks : List Key, ks.flatMap (fun t => [keyByte t]) = ks.map keyByte := by
      intro ks; induction ks <;> simp [*]
    have hM : ∀ t ∈ sortKeys (keysOf xs 0),
        Writes (wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2)) [keyByte t] := by
      intro t ht
      have hk := keysOf_prop xs 0 hat' t ((sortKeys_sorted_perm _ (fun u hu => (keysOf_prop xs 0 hat' u hu).1)).1.mem_iff.mp ht)
      obtain ⟨_, b, hb, ht1⟩ := hk
      have := wObject_atom_writes wcfg h version ac (g + 2) depth cstack hd hc true (some t.2.2) b hb
      have hkb' : keyByte t = b % 256 := by simp [keyByte, ht1]
      rw [hkb']; exact this
    have hw := forIn_writes (sortKeys (keysOf xs 0))
      (fun t => wObject wcfg h version ac (g + 3) depth cstack true (some t.2.2))
      (fun t => [keyByte t]) hM
    rw [hfm] at hw
    refine ⟨{ s with out := s.out ++ (sortKeys (keysOf xs 0)).map keyByte }, ?_, rfl, htab⟩
    simp only [bind, Except.bind, Nat.zero_add, setLoop_end, Bool.false_eq_true, ite_false]
    have e := hw s
    have e2 : ∀ (m : WM PUnit), (StateT.bind m (fun _ => (pure () : WM Unit))).run s =
        (m.run s >>= fun p => (pure () : WM Unit).run p.2) := fun m => rfl
    rw [e2]; erw [e]; rfl
  · intro x hxs r s' hi
    have hne : (r.2.1 == xs.length) = false := by simp; omega
    obtain ⟨b, hbx, _⟩ := hat x hxs
    simp only [hne, Bool.false_eq_true, ↓reduceIte, hau x version, liftExcept]
    rw [writeString_atom' wcfg h version ac (g + 1) cstack x b hbx hc]
    simp [aByte, hbx]; rfl

theorem pairs_atom_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (fuel depth cstack : Nat)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    ∀ (ps : List (Val × Val)), (∀ q ∈ ps, AtomB q.1 ∧ AtomB q.2) →
    WritesR (ps.forM fun (kx : Val × Val) => do
        wObject wcfg h version ac (fuel + 1) depth cstack false (some kx.1)
        wObject wcfg h version ac (fuel + 1) depth cstack false (some kx.2))
      tab tab (pairBytes ps)
  | [], _ => WritesR.pure tab
  | (k, v) :: rest, hat => by
    obtain ⟨⟨bk, hbk, _⟩, ⟨bv, hbv, _⟩⟩ := hat (k, v) (by simp)
    have hk := (wObject_atom_writes wcfg h version ac fuel depth cstack hd hc false (some k) bk hbk).toR tab
    have hv := (wObject_atom_writes wcfg h version ac fuel depth cstack hd hc false (some v) bv hbv).toR tab
    have ht := pairs_atom_writesR wcfg h version ac tab fuel depth cstack hd hc rest (fun q hq => hat q (by simp [hq]))
    exact ((hk.seq hv).seq ht).congr (by simp [pairBytes, aByte, hbk, hbv])

theorem wObject_fdict_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (a : Nat) (ps : List (Val × Val)) (hg : h.get a = .frozendict ps)
    (hat : ∀ q ∈ ps, AtomB q.1 ∧ AtomB q.2) (hv6 : 6 ≤ version) (hu : wcfg.unique (.ref a) = true)
    (fuel depth cstack : Nat) (hd : depth + 2 ≤ maxDepth) (hc : cstack + 2 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 3) depth cstack false (some (.ref a)))
      tab tab (fdictSpec ps).ser := by
  refine wObject_node_writesR wcfg h version ac (fuel + 2) depth cstack a hu
    (by simp [isInternedStr, hg]) (by omega) (by omega) tab tab _ ?_
  rw [wComplexObject]; simp only [hg, show ¬ (version < 6) by omega, ite_false]
  have hp := pairs_atom_writesR wcfg h version ac tab fuel (depth + 1) (cstack + 1) (by omega) (by omega) ps hat
  have hnull := (wObject_atom_writes wcfg h version ac fuel (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).toR tab
  have hcomp : WritesR (wComplete wcfg false version (.ref a)) tab tab [] := by
    intro st htab
    unfold wComplete
    have hv3 : ¬ (version < 3) := by omega
    simp [htab, hv3, hu]
    exact ⟨st, rfl, by simp, htab⟩
  exact (((wByte_writes (125 + 0)).toR tab).seq (hp.seq (hnull.seq hcomp))).congr (by simp [fdictSpec])

theorem wObject_backref_writesR (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
    (tab : List (Val × Nat)) (v : Val) (idx : Nat) (v' : Val)
    (hv : 3 ≤ version) (hu : wcfg.unique v = false)
    (hhit : tableGet tab v = some idx) (hidx : idx < bit31)
    (hnotAtom : v ≠ .none ∧ v ≠ .stopIter ∧ v ≠ .ellipsis ∧ v ≠ .false ∧ v ≠ .true)
    (fuel depth cstack : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack) :
    WritesR (wObject wcfg h version ac (fuel + 1) depth cstack false (some v))
      tab tab (backrefSpec idx v').ser := by
  intro s htab
  have hc' : ¬ (cstack + 1 > wcfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  have hv3 : ¬ (version < 3) := by omega
  have hlt : ¬ (idx ≥ bit31) := by omega
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have href : (wRef wcfg h false version v).run s =
      .ok (none, { s with out := s.out ++ (114 :: longLE idx) }) := by
    unfold wRef
    simp [htab, hv3, hu, hhit, hlt]
    have e1 := wByte_writes 114 s
    have e2 := wLong_writes idx { s with out := s.out ++ [114 % 256] }
    rw [e1]
    simp only [bind, Except.bind, e2, Functor.map, Except.map]
    simp [htab]
  rcases hnotAtom with ⟨h1, h2, h3, h4, h5⟩
  cases v with
  | none => exact absurd rfl h1
  | stopIter => exact absurd rfl h2
  | ellipsis => exact absurd rfl h3
  | false => exact absurd rfl h4
  | true => exact absurd rfl h5
  | emptyTuple | ref _ =>
    rw [wObject]; simp only [hc', hd', ite_false]
    erw [hbr, href]
    simp only [bind, Except.bind, StateT.run_pure, backrefSpec]
    exact ⟨{ s with out := s.out ++ (114 :: longLE idx) }, rfl, rfl, htab⟩

/-! ## Reference-table-threaded sequences, tuples, lists, and `KD`-keyed dicts -/

/-- A list of specs whose `okR` states chain from `refs0` to `refs1` starting at heap length `p`. -/
inductive OkRL (cfg : Cfg) : List RSpec → Nat → List (Option Val) → List (Option Val) → Prop
  | nil (p : Nat) (refs : List (Option Val)) : OkRL cfg [] p refs refs
  | cons (r : RSpec) (rs : List RSpec) (p : Nat) (refs0 refs1 refs2 : List (Option Val)) :
      (∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + r.hgt ≤ maxDepth → r.need ≤ fuel →
        s.data.drop s.pos = r.ser ++ rest → s.refs = refs0 → s.heap.length = p →
        (rObject cfg (fuel + 1) depth).run s = .ok (some (r.root p),
          { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay p, refs := refs1 })) →
      OkRL cfg rs (p + (r.lay p).length) refs1 refs2 →
      OkRL cfg (r :: rs) p refs0 refs2

theorem fillSlots_specsR (cfg : Cfg) (depth a : Nat) (what : String) (mk : List (Option Val) → Obj)
    (hset : ∀ (s : RSt) (i : Nat) (x : Val) (items : List (Option Val)), Heap.get s.heap a = mk items →
       (setSlot a i x).run s = .ok ((), { s with heap := s.heap.set a (mk (items.set i (some x))) }))
    (hne : ∀ items, mk items ≠ default) :
    ∀ (rs : List RSpec) (p : Nat) (refs0 refs1 : List (Option Val)), OkRL cfg rs p refs0 refs1 →
    (∀ r ∈ rs, depth + r.hgt ≤ maxDepth) →
    ∀ (fuel i : Nat) (items : List (Option Val)) (s : RSt) (rest : List Nat),
    needSeq rs ≤ fuel → s.data.drop s.pos = sersAll rs ++ rest → Heap.get s.heap a = mk items →
    s.refs = refs0 → s.heap.length = p →
    (fillSlots cfg fuel depth a what i rs.length).run s =
      .ok ((), { s with
        pos := s.pos + (sersAll rs).length
        heap := (s.heap ++ layAll rs p).set a (mk (fillT items i (rootsAll rs p)))
        refs := refs1 })
  | [], p, _, _, .nil _ refs, _, fuel, i, items, s, rest, hf, _, hg, hrefs, hp => by
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    have := heap_set_self s.heap a _ (heap_lt_of_ne s.heap a _ (hne items) hg) hg
    simp [fillSlots, fillT, layAll, rootsAll, sersAll, this]
    rw [← hrefs]; rfl
  | r :: rs, p, refs0, refs2, .cons _ _ _ _ refs1 _ hr htl, hhg, fuel, i, items, s, rest, hf, hs, hg, hrefs, hp => by
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    have hs0 : s.data.drop s.pos = r.ser ++ (sersAll rs ++ rest) := by
      simpa [sersAll, List.append_assoc] using hs
    have e1 := hr depth g s (sersAll rs ++ rest) (hhg r (by simp)) (by omega) hs0 hrefs hp
    let s1 : RSt := { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay p, refs := refs1 }
    have hlt : a < s.heap.length := heap_lt_of_ne s.heap a _ (hne items) hg
    have hg1 : Heap.get s1.heap a = mk items := by
      show Heap.get (s.heap ++ r.lay p) a = mk items
      rw [heap_get_append_left _ _ _ hlt]; exact hg
    have e2 := hset s1 i (r.root p) items hg1
    let s2 : RSt := { s1 with heap := s1.heap.set a (mk (items.set i (some (r.root p)))) }
    have hs2 : s2.data.drop s2.pos = sersAll rs ++ rest := by
      show s.data.drop (s.pos + r.ser.length) = sersAll rs ++ rest
      rw [← List.drop_drop, hs0]; simp
    have hg2 : Heap.get s2.heap a = mk (items.set i (some (r.root p))) := by
      show Heap.get (s1.heap.set a _) a = _
      have hlt1 : a < s1.heap.length := by simp [s1]; omega
      simp [Heap.get, hlt1]
    have hp2 : s2.heap.length = p + (r.lay p).length := by simp [s2, s1, hp]
    have ih := fillSlots_specsR cfg depth a what mk hset hne rs (p + (r.lay p).length) refs1 refs2 htl
      (fun q hq => hhg q (by simp [hq])) (g + 1) (i + 1) (items.set i (some (r.root p))) s2 rest (by omega) hs2 hg2 rfl hp2
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    unfold fillSlots
    simp only [List.length_cons]
    erw [hbr, e1]; simp only [bind, Except.bind]
    erw [hbr, e2]; simp only [bind, Except.bind]
    rw [ih]
    have hlt1 : a < (s.heap ++ r.lay p).length := by simp; omega
    have hset2 : ((s.heap ++ r.lay p).set a (mk (items.set i (some (r.root p)))) ++
        layAll rs (p + (r.lay p).length)).set a
          (mk (fillT (items.set i (some (r.root p))) (i + 1) (rootsAll rs (p + (r.lay p).length)))) =
        ((s.heap ++ r.lay p) ++ layAll rs (p + (r.lay p).length)).set a
          (mk (fillT (items.set i (some (r.root p))) (i + 1) (rootsAll rs (p + (r.lay p).length)))) := by
      rw [← List.set_append_left _ _ hlt1, List.set_set]
    simp only [s2, s1, sersAll, layAll, rootsAll, fillT, List.length_set, List.length_append]
    rw [hset2, List.append_assoc, Nat.add_assoc]
    simp [List.length_append]

theorem readTuple_specsR (cfg : Cfg) (depth p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) refs0 refs1) (h1 : rs ≠ []) (h3 : rs.length ≤ cfg.maxSlots)
    (hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth)
    (fuel : Nat) (s : RSt) (rest : List Nat) (hf : needSeq rs ≤ fuel)
    (hs : s.data.drop s.pos = sersAll rs ++ rest) (hrefs : s.refs = refs0) (hp : s.heap.length = p) :
    (readTuple cfg (fuel + 1) (depth + 1) false rs.length).run s =
      .ok (some (.ref p),
        { s with
          pos := s.pos + (sersAll rs).length
          heap := s.heap ++ ([.tuple ((rootsAll rs (p + 1)).map some)] ++ layAll rs (p + 1))
          refs := refs1 }) := by
  have hne : ¬ (rs.length = 0) := by intro hz; exact h1 (List.length_eq_zero_iff.mp hz)
  have hm : ¬ (rs.length > cfg.maxSlots) := by omega
  rw [readTuple]; simp only [hne, hm, ite_false, StateT.run_bind]
  have ha : (alloc (Obj.tuple (List.replicate rs.length none))).run s =
      .ok (.ref p, { s with heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] }) := by
    simp [alloc, hp]; rfl
  erw [ha]; simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf false (Val.ref p)).run st =
      Except.ok (Val.ref p, { st with refs := st.refs }) := fun _ => rfl
  erw [hri]; simp only [Except.bind]
  have hp1 : ({ s with refs := s.refs, heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] } : RSt).heap.length = p + 1 := by
    simp [hp]
  have hfill := fillSlots_specsR cfg (depth + 1) p "tuple" Obj.tuple
    (fun st i x items hg => setSlot_tuple p i x st items hg) (by intro items hh; cases hh) rs (p + 1) refs0 refs1 hok hhg fuel 0
    (List.replicate rs.length none) { s with refs := s.refs, heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] } rest
    hf hs (by rw [← hp]; exact heap_get_append _ _) hrefs hp1
  change (fillSlots cfg fuel (depth + 1) p "tuple" 0 rs.length >>= fun _ => pure (some (Val.ref p)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]; simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (p + 1)
  have hfr := fillT_replicate (rootsAll rs (p + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.tuple (List.replicate rs.length none)] ++ layAll rs (p + 1)).set p
      (Obj.tuple ((rootsAll rs (p + 1)).map some)) =
      s.heap ++ ([Obj.tuple ((rootsAll rs (p + 1)).map some)] ++ layAll rs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  rw [hfr, hset2]; rfl

theorem tupleSSpec_okR (cfg : Cfg) (p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) refs0 refs1) (h1 : rs ≠ []) (h2 : rs.length < 256) (h3 : rs.length ≤ cfg.maxSlots) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (tupleSSpec rs).hgt ≤ maxDepth →
      (tupleSSpec rs).need ≤ fuel → s.data.drop s.pos = (tupleSSpec rs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((tupleSSpec rs).root p),
        { s with pos := s.pos + (tupleSSpec rs).ser.length, heap := s.heap ++ (tupleSSpec rs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleSSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleSSpec] at hd; omega
  have hs' : s.data.drop s.pos = 41 :: rs.length :: (sersAll rs ++ rest) := by simpa [tupleSSpec] using hs
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleSSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = rs.length :: (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  have e1 := rByte_run { s with pos := s.pos + 1 } rs.length (sersAll rs ++ rest) hs1 (by omega)
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) false n : RM (Option Val)).run _ = _
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hb, e1]; simp only [bind, Except.bind]
  have hsr : ({ s with pos := s.pos + 1 + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 + 1 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 1) = _; rw [drop_succ_of { s with pos := s.pos + 1 } _ _ hs1]
  have hrt := readTuple_specsR cfg depth p rs refs0 refs1 hok h1 h3 hhg f { s with pos := s.pos + 1 + 1 } rest
    (by simp only [tupleSSpec] at hf; omega) hsr hrefs hp
  rw [hrt]
  simp only [tupleSSpec, List.length_cons]
  show Except.ok _ = Except.ok _
  congr 3; omega

theorem tupleLSpec_okR (cfg : Cfg) (p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) refs0 refs1) (h1 : rs ≠ []) (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (tupleLSpec rs).hgt ≤ maxDepth →
      (tupleLSpec rs).need ≤ fuel → s.data.drop s.pos = (tupleLSpec rs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((tupleLSpec rs).root p),
        { s with pos := s.pos + (tupleLSpec rs).ser.length, heap := s.heap ++ (tupleLSpec rs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleLSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleLSpec] at hd; omega
  have hs' : s.data.drop s.pos = 40 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [tupleLSpec] using hs
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleLSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "tuple" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1' : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by simp only [size32Max] at hl ⊢; omega
    simp only [h1', ite_false]; simp
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]; simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st := fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]; erw [hbp]
  have hsr : ({ s with pos := s.pos + 1 + 4 } : RSt).data.drop ({ s with pos := s.pos + 1 + 4 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _; rw [← List.drop_drop, hs1]; simp [longLE]
  have hrt := readTuple_specsR cfg depth p rs refs0 refs1 hok h1 h3 hhg f { s with pos := s.pos + 1 + 4 } rest
    (by simp only [tupleLSpec] at hf; omega) hsr hrefs hp
  erw [hrt]
  simp only [tupleLSpec, longLE, List.length_cons, List.length_append, List.length_nil]
  show Except.ok _ = Except.ok _
  congr 3; omega

theorem listSpec_okR (cfg : Cfg) (p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) refs0 refs1) (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (listSpec rs).hgt ≤ maxDepth →
      (listSpec rs).need ≤ fuel → s.data.drop s.pos = (listSpec rs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((listSpec rs).root p),
        { s with pos := s.pos + (listSpec rs).ser.length, heap := s.heap ++ (listSpec rs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [listSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [listSpec] at hd; omega
  have hm : ¬ (rs.length > cfg.maxSlots) := by omega
  have hs' : s.data.drop s.pos = 91 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [listSpec] using hs
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "list" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1' : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by simp only [size32Max] at hl ⊢; omega
    simp only [h1', ite_false]; simp
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]; simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st := fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]; erw [hbp]
  simp only [hm, ite_false, StateT.run_bind]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have ha : (alloc (Obj.list (List.replicate rs.length none))).run { s with pos := s.pos + 1 + 4 } =
      .ok (.ref p, { s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] }) := by
    simp [alloc, hp]; rfl
  erw [hbr, ha]; simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf false (Val.ref p)).run st =
      Except.ok (Val.ref p, { st with refs := st.refs }) := fun _ => rfl
  erw [hbr, hri]; simp only [bind, Except.bind]
  have hsr : ({ s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } : RSt).data.drop
      ({ s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _; rw [← List.drop_drop, hs1]; simp [longLE]
  have hp1 : ({ s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } : RSt).heap.length = p + 1 := by
    simp [hp]
  have hfill := fillSlots_specsR cfg (depth + 1) p "list" Obj.list
    (fun st i x items hg => setSlot_list p i x st items hg) (by intro items hh; cases hh) rs (p + 1) refs0 refs1 hok hhg fuel 0
    (List.replicate rs.length none) { s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } rest
    (by simp only [listSpec] at hf; omega) hsr (by rw [← hp]; exact heap_get_append _ _) hrefs hp1
  change (fillSlots cfg fuel (depth + 1) p "list" 0 rs.length >>= fun _ => pure (some (Val.ref p)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]; simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (p + 1)
  have hfr := fillT_replicate (rootsAll rs (p + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.list (List.replicate rs.length none)] ++ layAll rs (p + 1)).set p
      (Obj.list ((rootsAll rs (p + 1)).map some)) =
      s.heap ++ ([Obj.list ((rootsAll rs (p + 1)).map some)] ++ layAll rs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  rw [hfr, hset2]
  simp only [listSpec, longLE, List.length_cons, List.length_append, List.length_nil]
  show Except.ok _ = Except.ok _
  congr 3; omega

/-! ## `KD`-keyed dict loop threading arbitrary `refs` -/

/-- Each `(key, val)` pair in a dict has specs `(ks, r)` whose `lay` and `root` match `keySpec version d`
(so `KeyRep_after` and `dictSetItem_M` apply verbatim!) while threading arbitrary `refs`. -/
inductive PairsOkR (cfg : Cfg) (version : Int) :
    List KD → List RSpec → Nat → List (Option Val) → List (Option Val) → List RSpec → Prop
  | nil (p : Nat) (refs : List (Option Val)) : PairsOkR cfg version [] [] p refs refs []
  | cons (d : KD) (ds : List KD) (ks r : RSpec) (rs : List RSpec)
      (p : Nat) (refs0 refs1 refs2 refs3 : List (Option Val)) (rest : List RSpec) :
      ks.lay p = (keySpec version d).lay p →
      ks.root p = (keySpec version d).root p →
      (∀ (depth fuel : Nat) (s : RSt) (rem : List Nat), depth + ks.hgt ≤ maxDepth → ks.need ≤ fuel →
        s.data.drop s.pos = ks.ser ++ rem → s.refs = refs0 → s.heap.length = p →
        (rObject cfg (fuel + 1) depth).run s = .ok (some (ks.root p),
          { s with pos := s.pos + ks.ser.length, heap := s.heap ++ ks.lay p, refs := refs1 })) →
      (∀ (depth fuel : Nat) (s : RSt) (rem : List Nat), depth + r.hgt ≤ maxDepth → r.need ≤ fuel →
        s.data.drop s.pos = r.ser ++ rem → s.refs = refs1 → s.heap.length = p + (ks.lay p).length →
        (rObject cfg (fuel + 1) depth).run s = .ok (some (r.root (p + (ks.lay p).length)),
          { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay (p + (ks.lay p).length), refs := refs2 })) →
      PairsOkR cfg version ds rs (p + (ks.lay p).length + (r.lay (p + (ks.lay p).length)).length) refs2 refs3 rest →
      PairsOkR cfg version (d :: ds) (r :: rs) p refs0 refs3 (ks :: r :: rest)

theorem PairsOkR.even_len {cfg : Cfg} {version : Int} {kds : List KD} {rs ivs : List RSpec}
    {p : Nat} {refs0 refs1 : List (Option Val)} :
    PairsOkR cfg version kds rs p refs0 refs1 ivs → ivs.length % 2 = 0
  | .nil _ _ => rfl
  | .cons _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ htl => by have := htl.even_len; simp; omega

theorem dictLoopMR_specs (cfg : Cfg) (version : Int) (depth a : Nat) (hd : depth + 1 ≤ maxDepth) :
    ∀ (kds : List KD) (rs : List RSpec) (p : Nat) (refs0 refs1 : List (Option Val)) (ivs : List RSpec),
    PairsOkR cfg version kds rs p refs0 refs1 ivs →
    (∀ d ∈ kds, KDgood d) →
    (∀ r ∈ ivs, depth + r.hgt ≤ maxDepth) →
    (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
    (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
    kds.Pairwise KDsep2 →
    ∀ (fuel : Nat) (kvs0 : List (Val × Val)) (ds0 : List KD) (s : RSt) (rest : List Nat),
    KM s.heap kvs0 ds0 → (∀ t ∈ kds, ∀ d ∈ ds0, KDsep2 d t) → (∀ d ∈ ds0, kdDepth d + 1 ≤ cfg.eqStack) →
    needSeq ivs + 1 ≤ fuel →
    s.data.drop s.pos = sersAll ivs ++ 48 :: rest →
    Heap.get s.heap a = .dict kvs0 →
    s.refs = refs0 → s.heap.length = p →
    (dictLoop cfg fuel depth a).run s =
      .ok ((), { s with
        pos := s.pos + (sersAll ivs).length + 1
        heap := (s.heap ++ layAll ivs p).set a (.dict (kvs0 ++ pairsFlat (rootsAll ivs p)))
        refs := refs1 }) := by
  intro kds rs p refs0 refs1 ivs hpok
  induction hpok with
  | nil p refs =>
    intro _ _ _ _ _ fuel kvs0 ds0 s rest _ _ _ hf hs hg hrefs hp
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp [needSeq] at hf; omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by simp [needSeq] at hf; omega⟩
    have hn := rObject_null cfg g depth hd s 48 rest (Or.inl rfl) (by simpa [sersAll] using hs)
    have hset := heap_set_self s.heap a _ (heap_lt_of_dict s.heap a kvs0 hg) hg
    unfold dictLoop
    simp only [StateT.run_bind, hn]
    simp [hset, sersAll, layAll, rootsAll, pairsFlat, hrefs]
    simp only [bind, Except.bind]; rfl
  | cons kd kds ks r rs' p refs0 refs1 refs2 refs3 ivs' hklay hkroot hkt hr _ ih =>
    intro hgood hhg hhs0 hhe0 hnd fuel kvs0 ds0 s rest hks hdis hds0 hf hs hg hrefs hp
    have hgk := hgood kd (by simp)
    have hkh1 := hhg ks (by simp)
    have hrh := hhg r (by simp)
    have hhs_kd : kdDepth kd + 1 ≤ cfg.hashStack := hhs0 kd (by simp)
    have hhe_kd : kdDepth kd + 1 ≤ cfg.eqStack := hhe0 kd (by simp)
    simp only [needSeq] at hf
    obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by omega⟩
    obtain ⟨g, rfl⟩ : ∃ g, f = g + 1 := ⟨f - 1, by omega⟩
    have hs0 : s.data.drop s.pos = ks.ser ++ (r.ser ++ (sersAll ivs' ++ 48 :: rest)) := by
      simpa [sersAll, List.append_assoc] using hs
    have e1 := hkt depth g s (r.ser ++ (sersAll ivs' ++ 48 :: rest)) hkh1 (by omega) hs0 hrefs hp
    let s1 : RSt := { s with pos := s.pos + ks.ser.length, heap := s.heap ++ ks.lay p, refs := refs1 }
    have hs1' : s1.data.drop s1.pos = r.ser ++ (sersAll ivs' ++ 48 :: rest) := by
      show s.data.drop (s.pos + ks.ser.length) = _; rw [← List.drop_drop, hs0]; simp
    have hp1 : s1.heap.length = p + (ks.lay p).length := by simp [s1, hp]
    have e2 := hr depth g s1 (sersAll ivs' ++ 48 :: rest) hrh (by omega) hs1' rfl hp1
    obtain ⟨hs', hhs⟩ : ∃ n, cfg.hashStack = n + 1 := ⟨cfg.hashStack - 1, by omega⟩
    obtain ⟨he', hes⟩ : ∃ n, cfg.eqStack = n + 1 := ⟨cfg.eqStack - 1, by omega⟩
    have hlt : a < s.heap.length := heap_lt_of_dict s.heap a kvs0 hg
    have hnd' := List.pairwise_cons.mp hnd
    let h2 : Heap := (s.heap ++ ks.lay p) ++ r.lay (p + (ks.lay p).length)
    have hg1 : Heap.get h2 a = .dict kvs0 := by
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hlt]; exact hg
    have hRep : KeyRep h2 kd (ks.root p) := by
      rw [hkroot]
      have := KeyRep_after version kd hgk s.heap (r.lay (p + (ks.lay p).length))
      simpa [h2, hp, hklay] using this
    have hKS2 : KM h2 kvs0 ds0 := by
      refine KM_mono s.heap h2 ?_ (by simp [h2]) kvs0 ds0 hks
      intro q u _ hql hq
      rw [heap_get_append_left _ _ _ (by simp; omega), heap_get_append_left _ _ _ hql]; exact hq
    have hdn := dictSetItem_M h2 s.hashed (cfg.hashVal h2) hs' he' kd _ hRep (r.root (p + (ks.lay p).length)) kvs0 ds0 hKS2
      (hdis kd (by simp)) (by omega) (fun d hm => by have := hds0 d hm; omega)
    have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
        (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    have hlp : ∀ {α : Type} (x : α) (st : RSt), (liftPy (Except.ok x : Py α)).run st = .ok (x, st) := fun _ _ => rfl
    unfold dictLoop
    simp only [StateT.run_bind, e1]; simp only [bind, Except.bind]
    erw [hbr, e2]; simp only [bind, Except.bind]
    erw [hbr, hget]; simp only [bind, Except.bind]
    rw [hg1, hhs, hes]; dsimp only; rw [hdn]
    erw [hbr, hlp]; simp only [bind, Except.bind]
    erw [hbr, setObj_run]; simp only [bind, Except.bind]
    erw [hbr, modify_hashed_run]; simp only [bind, Except.bind]
    have hXlen : a < h2.length := by simp [h2]; omega
    let kvs1 := kvs0 ++ [(ks.root p, r.root (p + (ks.lay p).length))]
    have hKS3 : KM (h2.set a (Obj.dict kvs1)) kvs0 ds0 := by
      refine KM_mono h2 _ ?_ (by simp) kvs0 ds0 hKS2
      intro q u hu _ hq
      have hqa : q ≠ a := by
        intro hh; subst hh; rw [hg1] at hq; rcases hu with ⟨t, rfl⟩ | ⟨n, rfl⟩ | ⟨t, rfl⟩ | ⟨T, rfl⟩ | ⟨x, rfl⟩ <;> cases hq
      rw [heap_get_set_ne _ _ _ _ hqa]; exact hq
    have hRep3 := KeyRep_set h2 a kvs0 (Obj.dict kvs1) hg1 kd _ hRep
    have hKS4 := KM_snoc (h2.set a (Obj.dict kvs1)) kd _ hRep3 (r.root (p + (ks.lay p).length)) kvs0 ds0 hKS3
    have hs3 : ({ s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refs2 } : RSt).data.drop
        ({ s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refs2 } : RSt).pos =
        sersAll ivs' ++ 48 :: rest := by
      show s.data.drop (s.pos + ks.ser.length + r.ser.length) = _
      have h1 : s.data.drop (s.pos + ks.ser.length) = r.ser ++ (sersAll ivs' ++ 48 :: rest) := hs1'
      rw [← List.drop_drop, h1]; simp
    have hg3 : Heap.get (h2.set a (Obj.dict kvs1)) a = .dict kvs1 := heap_get_set _ _ _ hXlen
    have hp2 : ({ s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refs2 } : RSt).heap.length =
        p + (ks.lay p).length + (r.lay (p + (ks.lay p).length)).length := by
      simp [h2, hp]; omega
    have hih := ih (fun d hm => hgood d (by simp [hm])) (fun q hm => hhg q (by simp [hm]))
      (fun d hm => hhs0 d (by simp [hm])) (fun d hm => hhe0 d (by simp [hm])) hnd'.2
      (g + 1) kvs1 (ds0 ++ [kd])
      { s with pos := s.pos + ks.ser.length + r.ser.length, heap := h2.set a (Obj.dict kvs1), refs := refs2 } rest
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
      (by omega) hs3 hg3 rfl hp2
    rw [hih]
    have hset2 : ∀ (R : List Obj) (T1 T2 : Obj), (h2.set a T1 ++ R).set a T2 = (h2 ++ R).set a T2 := by
      intro R T1 T2
      have h1 : (h2.set a T1 ++ R).set a T2 = (h2.set a T1).set a T2 ++ R := List.set_append_left a T2 (by simp; exact hXlen)
      have h2' : (h2 ++ R).set a T2 = h2.set a T2 ++ R := List.set_append_left a T2 hXlen
      rw [h1, h2', List.set_set]
    simp only [hset2, layAll, rootsAll, pairsFlat, sersAll, kvs1]
    simp [h2, hp, List.append_assoc, Nat.add_assoc]

theorem dictMSSpec_okR (cfg : Cfg) (version : Int) (p : Nat) (kds : List KD) (rs : List RSpec)
    (refs0 refs1 : List (Option Val)) (ivs : List RSpec)
    (hpok : PairsOkR cfg version kds rs (p + 1) refs0 refs1 ivs)
    (hgood : ∀ d ∈ kds, KDgood d)
    (hhs : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack)
    (hhe : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack)
    (hnd : kds.Pairwise KDsep2) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (dictMSSpec ivs).hgt ≤ maxDepth →
      (dictMSSpec ivs).need ≤ fuel → s.data.drop s.pos = (dictMSSpec ivs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((dictMSSpec ivs).root p),
        { s with pos := s.pos + (dictMSSpec ivs).ser.length, heap := s.heap ++ (dictMSSpec ivs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ ivs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge ivs r hr; simp only [dictMSSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [dictMSSpec] at hd; omega
  have hs' : s.data.drop s.pos = 123 :: (sersAll ivs ++ 48 :: rest) := by simpa [dictMSSpec] using hs
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      sersAll ivs ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  simp only [dictMSSpec] at hf
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref p, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := by
    simp [alloc, hp]; rfl
  have hri : ∀ st : RSt, (rRefIf false (Val.ref p)).run st =
      Except.ok (Val.ref p, { st with refs := st.refs }) := fun _ => rfl
  have hp1 : ({ s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } : RSt).heap.length = p + 1 := by simp [hp]
  have hdl := dictLoopMR_specs cfg version (depth + 1) p (by simp only [dictMSSpec] at hd; omega)
    kds rs (p + 1) refs0 refs1 ivs hpok hgood hhg hhs hhe hnd fuel [] []
    { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest trivial (by simp) (by simp) (by omega)
    hs1' (by rw [← hp]; exact heap_get_append _ _) hrefs hp1
  erw [hbr, ha]; simp only [bind, Except.bind]
  erw [hbr, hri]; simp only [bind, Except.bind]
  change (dictLoop cfg fuel (depth + 1) p >>= fun _ => pure (some (Val.ref p)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hdl]; simp only [bind, Except.bind]
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll ivs (p + 1)).set p
      (Obj.dict ([] ++ pairsFlat (rootsAll ivs (p + 1)))) =
      s.heap ++ ([Obj.dict (pairsFlat (rootsAll ivs (p + 1)))] ++ layAll ivs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  rw [hset2]
  simp [dictMSSpec, Nat.add_assoc]
  show Except.ok _ = Except.ok _
  congr 3; omega

/-! ## Shared container (`FLAG_REF`) specs: tuples, lists, and `KD`-keyed dicts (including cycles) -/

def tupleSRefSpec (rs : List RSpec) : RSpec :=
  ⟨169 :: rs.length :: sersAll rs, fun b => [.tuple ((rootsAll rs (b + 1)).map some)] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 1, hgtSeq rs + 1⟩

def tupleLRefSpec (rs : List RSpec) : RSpec :=
  ⟨168 :: longLE rs.length ++ sersAll rs, fun b => [.tuple ((rootsAll rs (b + 1)).map some)] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 1, hgtSeq rs + 1⟩

def listRefSpec (rs : List RSpec) : RSpec :=
  ⟨219 :: longLE rs.length ++ sersAll rs, fun b => [.list ((rootsAll rs (b + 1)).map some)] ++ layAll rs (b + 1),
    fun b => .ref b, needSeq rs + 1, hgtSeq rs + 1⟩

def dictMSRefSpec (ivs : List RSpec) : RSpec :=
  ⟨251 :: sersAll ivs ++ [48],
   fun p => .dict (pairsFlat (rootsAll ivs (p + 1))) :: layAll ivs (p + 1),
   fun p => .ref p,
   needSeq ivs + 2,
   max 1 (hgtSeq ivs) + 1⟩

theorem readTuple_ref_specsR (cfg : Cfg) (depth p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) (refs0 ++ [some (.ref p)]) refs1) (h1 : rs ≠ []) (h3 : rs.length ≤ cfg.maxSlots)
    (hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth)
    (fuel : Nat) (s : RSt) (rest : List Nat) (hf : needSeq rs ≤ fuel)
    (hs : s.data.drop s.pos = sersAll rs ++ rest) (hrefs : s.refs = refs0) (hp : s.heap.length = p) :
    (readTuple cfg (fuel + 1) (depth + 1) true rs.length).run s =
      .ok (some (.ref p),
        { s with
          pos := s.pos + (sersAll rs).length
          heap := s.heap ++ ([.tuple ((rootsAll rs (p + 1)).map some)] ++ layAll rs (p + 1))
          refs := refs1 }) := by
  have hne : ¬ (rs.length = 0) := by intro hz; exact h1 (List.length_eq_zero_iff.mp hz)
  have hm : ¬ (rs.length > cfg.maxSlots) := by omega
  rw [readTuple]; simp only [hne, hm, ite_false, StateT.run_bind]
  have ha : (alloc (Obj.tuple (List.replicate rs.length none))).run s =
      .ok (.ref p, { s with heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] }) := by
    simp [alloc, hp]; rfl
  erw [ha]; simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf true (Val.ref p)).run st =
      Except.ok (Val.ref p, { st with refs := st.refs ++ [some (Val.ref p)] }) := fun _ => rfl
  erw [hri]; simp only [Except.bind]
  have hp1 : ({ s with refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] } : RSt).heap.length = p + 1 := by
    simp [hp]
  have hfill := fillSlots_specsR cfg (depth + 1) p "tuple" Obj.tuple
    (fun st i x items hg => setSlot_tuple p i x st items hg) (by intro items hh; cases hh) rs (p + 1)
    (refs0 ++ [some (.ref p)]) refs1 hok hhg fuel 0
    (List.replicate rs.length none) { s with refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.tuple (List.replicate rs.length none)] } rest
    hf hs (by rw [← hp]; exact heap_get_append _ _) (by simp [hrefs]) hp1
  change (fillSlots cfg fuel (depth + 1) p "tuple" 0 rs.length >>= fun _ => pure (some (Val.ref p)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]; simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (p + 1)
  have hfr := fillT_replicate (rootsAll rs (p + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.tuple (List.replicate rs.length none)] ++ layAll rs (p + 1)).set p
      (Obj.tuple ((rootsAll rs (p + 1)).map some)) =
      s.heap ++ ([Obj.tuple ((rootsAll rs (p + 1)).map some)] ++ layAll rs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  rw [hfr, hset2]; rfl

theorem tupleSRefSpec_okR (cfg : Cfg) (p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) (refs0 ++ [some (.ref p)]) refs1) (h1 : rs ≠ []) (h2 : rs.length < 256) (h3 : rs.length ≤ cfg.maxSlots) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (tupleSRefSpec rs).hgt ≤ maxDepth →
      (tupleSRefSpec rs).need ≤ fuel → s.data.drop s.pos = (tupleSRefSpec rs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((tupleSRefSpec rs).root p),
        { s with pos := s.pos + (tupleSRefSpec rs).ser.length, heap := s.heap ++ (tupleSRefSpec rs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleSRefSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleSRefSpec] at hd; omega
  have hs' : s.data.drop s.pos = 169 :: rs.length :: (sersAll rs ++ rest) := by simpa [tupleSRefSpec] using hs
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleSRefSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos = rs.length :: (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  have e1 := rByte_run { s with pos := s.pos + 1 } rs.length (sersAll rs ++ rest) hs1 (by omega)
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  show (StateT.bind rByte fun n => readTuple cfg (f + 1) (depth + 1) true n : RM (Option Val)).run _ = _
  have hb : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hb, e1]; simp only [bind, Except.bind]
  have hsr : ({ s with pos := s.pos + 1 + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 + 1 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 1) = _; rw [drop_succ_of { s with pos := s.pos + 1 } _ _ hs1]
  have hrt := readTuple_ref_specsR cfg depth p rs refs0 refs1 hok h1 h3 hhg f { s with pos := s.pos + 1 + 1 } rest
    (by simp only [tupleSRefSpec] at hf; omega) hsr hrefs hp
  rw [hrt]
  simp only [tupleSRefSpec, List.length_cons]
  show Except.ok _ = Except.ok _
  congr 3; omega

theorem tupleLRefSpec_okR (cfg : Cfg) (p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) (refs0 ++ [some (.ref p)]) refs1) (h1 : rs ≠ []) (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (tupleLRefSpec rs).hgt ≤ maxDepth →
      (tupleLRefSpec rs).need ≤ fuel → s.data.drop s.pos = (tupleLRefSpec rs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((tupleLRefSpec rs).root p),
        { s with pos := s.pos + (tupleLRefSpec rs).ser.length, heap := s.heap ++ (tupleLRefSpec rs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [tupleLRefSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [tupleLRefSpec] at hd; omega
  have hs' : s.data.drop s.pos = 168 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [tupleLRefSpec] using hs
  obtain ⟨f, rfl⟩ : ∃ f, fuel = f + 1 := ⟨fuel - 1, by simp only [tupleLRefSpec] at hf; omega⟩
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "tuple" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1' : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by simp only [size32Max] at hl ⊢; omega
    simp only [h1', ite_false]; simp
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]; simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st := fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]; erw [hbp]
  have hsr : ({ s with pos := s.pos + 1 + 4 } : RSt).data.drop ({ s with pos := s.pos + 1 + 4 } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _; rw [← List.drop_drop, hs1]; simp [longLE]
  have hrt := readTuple_ref_specsR cfg depth p rs refs0 refs1 hok h1 h3 hhg f { s with pos := s.pos + 1 + 4 } rest
    (by simp only [tupleLRefSpec] at hf; omega) hsr hrefs hp
  erw [hrt]
  simp only [tupleLRefSpec, longLE, List.length_cons, List.length_append, List.length_nil]
  show Except.ok _ = Except.ok _
  congr 3; omega

theorem listRefSpec_okR (cfg : Cfg) (p : Nat) (rs : List RSpec) (refs0 refs1 : List (Option Val))
    (hok : OkRL cfg rs (p + 1) (refs0 ++ [some (.ref p)]) refs1) (hl : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (listRefSpec rs).hgt ≤ maxDepth →
      (listRefSpec rs).need ≤ fuel → s.data.drop s.pos = (listRefSpec rs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((listRefSpec rs).root p),
        { s with pos := s.pos + (listRefSpec rs).ser.length, heap := s.heap ++ (listRefSpec rs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ rs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge rs r hr; simp only [listRefSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [listRefSpec] at hd; omega
  have hm : ¬ (rs.length > cfg.maxSlots) := by omega
  have hs' : s.data.drop s.pos = 219 :: (longLE rs.length ++ (sersAll rs ++ rest)) := by simpa [listRefSpec] using hs
  have hs1 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      longLE rs.length ++ (sersAll rs ++ rest) := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  have hlo : -(2 ^ 31) ≤ (rs.length : Int) ∧ (rs.length : Int) < 2 ^ 31 := by simp only [size32Max] at hl; omega
  have hcs : checkSize (rs.length : Int) "list" = (pure rs.length : RM Nat) := by
    unfold checkSize
    have h1' : ¬ ((rs.length : Int) < 0 ∨ (rs.length : Int) > size32Max) := by simp only [size32Max] at hl ⊢; omega
    simp only [h1', ite_false]; simp
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  change (rLong >>= fun lift => _ : RM (Option Val)).run _ = _
  rw [StateT.run_bind, rLong_reads _ hlo.1 hlo.2 _ _ hs1]; simp only [bind, Except.bind]
  rw [hcs]
  have hbp : ∀ {α β : Type} (x : α) (k : α → RM β) (st : RSt), (StateT.bind (pure x : RM α) k).run st = (k x).run st := fun _ _ _ => rfl
  have hp4 : (longLE (rs.length : Int)).length = 4 := rfl
  simp only [hp4]; erw [hbp]
  simp only [hm, ite_false, StateT.run_bind]
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have ha : (alloc (Obj.list (List.replicate rs.length none))).run { s with pos := s.pos + 1 + 4 } =
      .ok (.ref p, { s with pos := s.pos + 1 + 4, heap := s.heap ++ [Obj.list (List.replicate rs.length none)] }) := by
    simp [alloc, hp]; rfl
  erw [hbr, ha]; simp only [bind, Except.bind]
  have hri : ∀ st : RSt, (rRefIf true (Val.ref p)).run st =
      Except.ok (Val.ref p, { st with refs := st.refs ++ [some (Val.ref p)] }) := fun _ => rfl
  erw [hbr, hri]; simp only [bind, Except.bind]
  have hsr : ({ s with pos := s.pos + 1 + 4, refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } : RSt).data.drop
      ({ s with pos := s.pos + 1 + 4, refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } : RSt).pos = sersAll rs ++ rest := by
    show s.data.drop (s.pos + 1 + 4) = _; rw [← List.drop_drop, hs1]; simp [longLE]
  have hp1 : ({ s with pos := s.pos + 1 + 4, refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } : RSt).heap.length = p + 1 := by
    simp [hp]
  have hfill := fillSlots_specsR cfg (depth + 1) p "list" Obj.list
    (fun st i x items hg => setSlot_list p i x st items hg) (by intro items hh; cases hh) rs (p + 1)
    (refs0 ++ [some (.ref p)]) refs1 hok hhg fuel 0
    (List.replicate rs.length none) { s with pos := s.pos + 1 + 4, refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.list (List.replicate rs.length none)] } rest
    (by simp only [listRefSpec] at hf; omega) hsr (by rw [← hp]; exact heap_get_append _ _) (by simp [hrefs]) hp1
  change (fillSlots cfg fuel (depth + 1) p "list" 0 rs.length >>= fun _ => pure (some (Val.ref p)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hfill]; simp only [bind, Except.bind]
  have hrl := rootsAll_length rs (p + 1)
  have hfr := fillT_replicate (rootsAll rs (p + 1)) 0 rfl
  rw [hrl] at hfr
  have hset2 : (s.heap ++ [Obj.list (List.replicate rs.length none)] ++ layAll rs (p + 1)).set p
      (Obj.list ((rootsAll rs (p + 1)).map some)) =
      s.heap ++ ([Obj.list ((rootsAll rs (p + 1)).map some)] ++ layAll rs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  rw [hfr, hset2]
  simp only [listRefSpec, longLE, List.length_cons, List.length_append, List.length_nil]
  show Except.ok _ = Except.ok _
  congr 3; omega

theorem dictMSRefSpec_okR (cfg : Cfg) (version : Int) (p : Nat) (kds : List KD) (rs : List RSpec)
    (refs0 refs1 : List (Option Val)) (ivs : List RSpec)
    (hpok : PairsOkR cfg version kds rs (p + 1) (refs0 ++ [some (.ref p)]) refs1 ivs)
    (hgood : ∀ d ∈ kds, KDgood d)
    (hhs : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack)
    (hhe : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack)
    (hnd : kds.Pairwise KDsep2) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (dictMSRefSpec ivs).hgt ≤ maxDepth →
      (dictMSRefSpec ivs).need ≤ fuel → s.data.drop s.pos = (dictMSRefSpec ivs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((dictMSRefSpec ivs).root p),
        { s with pos := s.pos + (dictMSRefSpec ivs).ser.length, heap := s.heap ++ (dictMSRefSpec ivs).lay p, refs := refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ ivs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge ivs r hr; simp only [dictMSRefSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [dictMSRefSpec] at hd; omega
  have hs' : s.data.drop s.pos = 251 :: (sersAll ivs ++ 48 :: rest) := by simpa [dictMSRefSpec] using hs
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      sersAll ivs ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  simp only [dictMSRefSpec] at hf
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by omega)]
  simp only [hdep, ite_false, bind, Except.bind, Nat.reduceMod]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref p, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := by
    simp [alloc, hp]; rfl
  have hri : ∀ st : RSt, (rRefIf true (Val.ref p)).run st =
      Except.ok (Val.ref p, { st with refs := st.refs ++ [some (Val.ref p)] }) := fun _ => rfl
  have hp1 : ({ s with pos := s.pos + 1, refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.dict []] } : RSt).heap.length = p + 1 := by
    simp [hp]
  have hdl := dictLoopMR_specs cfg version (depth + 1) p (by simp only [dictMSRefSpec] at hd; omega)
    kds rs (p + 1) (refs0 ++ [some (.ref p)]) refs1 ivs hpok hgood hhg hhs hhe hnd fuel [] []
    { s with pos := s.pos + 1, refs := s.refs ++ [some (Val.ref p)], heap := s.heap ++ [Obj.dict []] } rest
    trivial (by simp) (by simp) (by omega) hs1' (by rw [← hp]; exact heap_get_append _ _) (by simp [hrefs]) hp1
  erw [hbr, ha]; simp only [bind, Except.bind]
  erw [hbr, hri]; simp only [bind, Except.bind]
  change (dictLoop cfg fuel (depth + 1) p >>= fun _ => pure (some (Val.ref p)) : RM (Option Val)).run _ = _
  rw [StateT.run_bind, hdl]; simp only [bind, Except.bind]
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll ivs (p + 1)).set p
      (Obj.dict ([] ++ pairsFlat (rootsAll ivs (p + 1)))) =
      s.heap ++ ([Obj.dict (pairsFlat (rootsAll ivs (p + 1)))] ++ layAll ivs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  rw [hset2]
  simp [dictMSRefSpec, Nat.add_assoc]
  show Except.ok _ = Except.ok _
  congr 3; omega

/-! ## Helpers for `marksIncomplete` (`slice`, `code`, `frozendict`) -/

def completeTab (v : Val) (t : List (Val × Nat)) : List (Val × Nat) :=
  t.map fun (k, w) => if k == v then (k, w % bit31) else (k, w)

theorem wRef_first_incomplete_run (wcfg : WCfg) (h : Heap) (version : Int) (v : Val) (tab : List (Val × Nat))
    (hv : 3 ≤ version) (hu : wcfg.unique v = false) (hmiss : tableGet tab v = none)
    (hlen : tab.length < 0x7fffffff) (hmi : marksIncomplete h v = true) (s : WSt) (htab : s.table = some tab) :
    (wRef wcfg h false version v).run s = .ok (some 0x80, { s with table := some (tab ++ [(v, tab.length + bit31)]) }) := by
  have hv3 : ¬ (version < 3) := by omega
  have hlt : ¬ (tab.length ≥ 0x7fffffff) := by omega
  unfold wRef
  simp [htab, hv3, hu, hmiss, hlt, hmi]
  rfl

theorem wObject_node_first_incomplete_writesR (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack a : Nat)
    (hv : 3 ≤ version) (hu : cfg.unique (.ref a) = false)
    (t0 t1 : List (Val × Nat)) (hmiss : tableGet t0 (.ref a) = none) (hlen : t0.length < 0x7fffffff)
    (hmi : marksIncomplete h (.ref a) = true)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (b : List Nat)
    (hw : WritesR (wComplexObject cfg h version ac fuel (depth + 1) (cstack + 1) false (.ref a) 0x80)
      (t0 ++ [(.ref a, t0.length + bit31)]) t1 b) :
    WritesR (wObject cfg h version ac (fuel + 1) depth cstack false (some (.ref a))) t0 t1 b := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s htab
  rw [wObject]; simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hbr, wRef_first_incomplete_run cfg h version (.ref a) t0 hv hu hmiss hlen hmi s htab]
  simp only [bind, Except.bind]
  exact hw { s with table := some (t0 ++ [(.ref a, t0.length + bit31)]) } rfl

theorem wComplete_writesR (wcfg : WCfg) (version : Int) (v : Val) (t : List (Val × Nat))
    (hv : 3 ≤ version) (hu : wcfg.unique v = false) :
    WritesR (wComplete wcfg false version v) t (completeTab v t) [] := by
  intro st htab
  refine ⟨{ st with table := some (completeTab v t) }, ?_, by simp, rfl⟩
  unfold wComplete
  have hv3 : ¬ (version < 3) := by omega
  simp [htab, hv3, hu, completeTab]
  rfl

/-! ## Generalized `slice` (arbitrary `RtR` children, unshared and shared `FLAG_REF`) -/

def sliceGenSpec (flag : Bool) (c0 c1 c2 : RSpec) : RSpec :=
  { ser := (if flag then 186 else 58) :: (c0.ser ++ c1.ser ++ c2.ser)
    hgt := max (max c0.hgt c1.hgt) c2.hgt + 1
    need := max (max c0.need c1.need) c2.need + 1
    lay := fun p =>
      let l0 := c0.lay p
      let l1 := c1.lay (p + l0.length)
      let l2 := c2.lay (p + l0.length + l1.length)
      l0 ++ l1 ++ l2 ++ [.slice (c0.root p) (c1.root (p + l0.length)) (c2.root (p + l0.length + l1.length))]
    root := fun p =>
      let l0 := c0.lay p
      let l1 := c1.lay (p + l0.length)
      let l2 := c2.lay (p + l0.length + l1.length)
      .ref (p + l0.length + l1.length + l2.length) }

theorem sliceGenSpec_okR (cfg : Cfg) (flag : Bool) (c0 c1 c2 : RSpec) (p : Nat)
    (r0 r1 r2 r3 : List (Option Val)) (hlt : flag = true → r0.length < 0x7ffffffe)
    (h0 : ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + c0.hgt ≤ maxDepth → c0.need ≤ fuel →
      s.data.drop s.pos = c0.ser ++ rest → s.refs = (if flag then r0 ++ [none] else r0) → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (c0.root p),
        { s with pos := s.pos + c0.ser.length, heap := s.heap ++ c0.lay p, refs := r1 }))
    (h1 : ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + c1.hgt ≤ maxDepth → c1.need ≤ fuel →
      s.data.drop s.pos = c1.ser ++ rest → s.refs = r1 → s.heap.length = p + (c0.lay p).length →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (c1.root (p + (c0.lay p).length)),
        { s with pos := s.pos + c1.ser.length, heap := s.heap ++ c1.lay (p + (c0.lay p).length), refs := r2 }))
    (h2 : ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + c2.hgt ≤ maxDepth → c2.need ≤ fuel →
      s.data.drop s.pos = c2.ser ++ rest → s.refs = r2 →
      s.heap.length = p + (c0.lay p).length + (c1.lay (p + (c0.lay p).length)).length →
      (rObject cfg (fuel + 1) depth).run s = .ok (some (c2.root (p + (c0.lay p).length + (c1.lay (p + (c0.lay p).length)).length)),
        { s with pos := s.pos + c2.ser.length, heap := s.heap ++ c2.lay (p + (c0.lay p).length + (c1.lay (p + (c0.lay p).length)).length), refs := r3 })) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (sliceGenSpec flag c0 c1 c2).hgt ≤ maxDepth →
      (sliceGenSpec flag c0 c1 c2).need ≤ fuel → s.data.drop s.pos = (sliceGenSpec flag c0 c1 c2).ser ++ rest →
      s.refs = r0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((sliceGenSpec flag c0 c1 c2).root p),
        { s with
          pos := s.pos + (sliceGenSpec flag c0 c1 c2).ser.length,
          heap := s.heap ++ (sliceGenSpec flag c0 c1 c2).lay p,
          refs := if flag then r3.set r0.length (some ((sliceGenSpec flag c0 c1 c2).root p)) else r3 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [sliceGenSpec] at hd; omega
  have hs' : s.data.drop s.pos = (if flag then 186 else 58) :: (c0.ser ++ c1.ser ++ c2.ser ++ rest) := by
    simpa [sliceGenSpec, List.append_assoc] using hs
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 1 := ⟨fuel - 1, by simp only [sliceGenSpec] at hf; omega⟩
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by cases flag <;> decide)]
  simp only [hdep, ite_false, bind, Except.bind]
  cases flag
  · simp only [Bool.false_eq_true, ite_false, Nat.reduceMod, show decide (58 ≥ 128) = false by decide]
    have hrr : (rRefReserve false).run { s with pos := s.pos + 1 } = .ok (0, { s with pos := s.pos + 1 }) := rfl
    erw [hbr, hrr]; simp only [bind, Except.bind]
    have hs0 : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
        c0.ser ++ (c1.ser ++ c2.ser ++ rest) := by
      show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']; simp [List.append_assoc]
    have e0 := h0 (depth + 1) g { s with pos := s.pos + 1 } (c1.ser ++ c2.ser ++ rest)
      (by simp only [sliceGenSpec] at hd; omega) (by simp only [sliceGenSpec] at hf; omega) hs0 hrefs hp
    erw [hbr, e0]; simp only [bind, Except.bind]
    let s1 : RSt := { s with pos := s.pos + 1 + c0.ser.length, heap := s.heap ++ c0.lay p, refs := r1 }
    have hs1 : s1.data.drop s1.pos = c1.ser ++ (c2.ser ++ rest) := by
      show s.data.drop (s.pos + 1 + c0.ser.length) = _
      rw [← List.drop_drop, show s.data.drop (s.pos + 1) = c0.ser ++ (c1.ser ++ c2.ser ++ rest) from hs0]; simp [List.append_assoc]
    have e1 := h1 (depth + 1) g s1 (c2.ser ++ rest)
      (by simp only [sliceGenSpec] at hd; omega) (by simp only [sliceGenSpec] at hf; omega) hs1 rfl (by simp [s1, hp])
    erw [hbr, e1]; simp only [bind, Except.bind]
    let s2 : RSt := { s with
      pos := s.pos + 1 + c0.ser.length + c1.ser.length,
      heap := s.heap ++ c0.lay p ++ c1.lay (p + (c0.lay p).length),
      refs := r2 }
    have hs2 : s2.data.drop s2.pos = c2.ser ++ rest := by
      show s.data.drop (s.pos + 1 + c0.ser.length + c1.ser.length) = _
      rw [← List.drop_drop, show s.data.drop (s.pos + 1 + c0.ser.length) = c1.ser ++ (c2.ser ++ rest) from hs1]; simp
    have e2 := h2 (depth + 1) g s2 rest
      (by simp only [sliceGenSpec] at hd; omega) (by simp only [sliceGenSpec] at hf; omega) hs2 rfl (by simp [s2, hp, Nat.add_assoc])
    erw [hbr, e2]; simp only [bind, Except.bind]
    have ha : ∀ (o : Obj) (st : RSt), (alloc o).run st = .ok (.ref st.heap.length, { st with heap := st.heap ++ [o] }) := fun _ _ => rfl
    have hri : ∀ (v : Val) (st : RSt), (some <$> rRefInsert v 0 false).run st = .ok (some v, st) := fun _ _ => rfl
    erw [hbr, ha]; simp only [bind, Except.bind]; rw [hri]
    simp only [s2, sliceGenSpec, List.append_assoc, List.length_append, List.length_cons, hp, Nat.add_assoc, Bool.false_eq_true, ite_false]
    show Except.ok _ = Except.ok _
    congr 3; omega
  · simp only [ite_true, Nat.reduceMod, show decide (186 ≥ 128) = true by decide]
    have hlt' : ¬ (r0.length ≥ 0x7ffffffe) := by have := hlt rfl; omega
    have hrr : (rRefReserve true).run { s with pos := s.pos + 1 } =
        .ok (r0.length, { s with pos := s.pos + 1, refs := r0 ++ [none] }) := by
      unfold rRefReserve; simp [hrefs, hlt']; rfl
    erw [hbr, hrr]; simp only [bind, Except.bind]
    have hs0 : ({ s with pos := s.pos + 1, refs := r0 ++ [none] } : RSt).data.drop
        ({ s with pos := s.pos + 1, refs := r0 ++ [none] } : RSt).pos =
        c0.ser ++ (c1.ser ++ c2.ser ++ rest) := by
      show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']; simp [List.append_assoc]
    have e0 := h0 (depth + 1) g { s with pos := s.pos + 1, refs := r0 ++ [none] } (c1.ser ++ c2.ser ++ rest)
      (by simp only [sliceGenSpec] at hd; omega) (by simp only [sliceGenSpec] at hf; omega) hs0 rfl hp
    erw [hbr, e0]; simp only [bind, Except.bind]
    let s1 : RSt := { s with pos := s.pos + 1 + c0.ser.length, heap := s.heap ++ c0.lay p, refs := r1 }
    have hs1 : s1.data.drop s1.pos = c1.ser ++ (c2.ser ++ rest) := by
      show s.data.drop (s.pos + 1 + c0.ser.length) = _
      rw [← List.drop_drop, show s.data.drop (s.pos + 1) = c0.ser ++ (c1.ser ++ c2.ser ++ rest) from hs0]; simp [List.append_assoc]
    have e1 := h1 (depth + 1) g s1 (c2.ser ++ rest)
      (by simp only [sliceGenSpec] at hd; omega) (by simp only [sliceGenSpec] at hf; omega) hs1 rfl (by simp [s1, hp])
    erw [hbr, e1]; simp only [bind, Except.bind]
    let s2 : RSt := { s with
      pos := s.pos + 1 + c0.ser.length + c1.ser.length,
      heap := s.heap ++ c0.lay p ++ c1.lay (p + (c0.lay p).length),
      refs := r2 }
    have hs2 : s2.data.drop s2.pos = c2.ser ++ rest := by
      show s.data.drop (s.pos + 1 + c0.ser.length + c1.ser.length) = _
      rw [← List.drop_drop, show s.data.drop (s.pos + 1 + c0.ser.length) = c1.ser ++ (c2.ser ++ rest) from hs1]; simp
    have e2 := h2 (depth + 1) g s2 rest
      (by simp only [sliceGenSpec] at hd; omega) (by simp only [sliceGenSpec] at hf; omega) hs2 rfl (by simp [s2, hp, Nat.add_assoc])
    erw [hbr, e2]; simp only [bind, Except.bind]
    have ha : ∀ (o : Obj) (st : RSt), (alloc o).run st = .ok (.ref st.heap.length, { st with heap := st.heap ++ [o] }) := fun _ _ => rfl
    have hri : ∀ (v : Val) (st : RSt), (some <$> rRefInsert v r0.length true).run st =
        .ok (some v, { st with refs := st.refs.set r0.length (some v) }) := fun _ _ => rfl
    erw [hbr, ha]; simp only [bind, Except.bind]; rw [hri]
    simp only [s2, sliceGenSpec, List.append_assoc, List.length_append, List.length_cons, hp, Nat.add_assoc, ite_true]
    show Except.ok _ = Except.ok _
    congr 3; omega

/-! ## Generalized `frozendict` (`KD`-keyed, arbitrary `RtR` values, unshared and shared `FLAG_REF`) -/

def fdictGenSpec (flag : Bool) (ivs : List RSpec) : RSpec :=
  { ser := (if flag then 253 else 125) :: (sersAll ivs ++ [48])
    hgt := max (hgtSeq ivs) 1 + 1
    need := needSeq ivs + 1
    lay := fun p => [.dict (pairsFlat (rootsAll ivs (p + 1)))] ++ layAll ivs (p + 1) ++
      [.frozendict (pairsFlat (rootsAll ivs (p + 1)))]
    root := fun p => .ref (p + 1 + (layAll ivs (p + 1)).length) }

theorem fdictGenSpec_okR (cfg : Cfg) (version : Int) (flag : Bool) (p : Nat) (kds : List KD) (rs : List RSpec)
    (refs0 refs1 : List (Option Val)) (ivs : List RSpec)
    (hlt : flag = true → refs0.length < 0x7ffffffe)
    (hpok : PairsOkR cfg version kds rs (p + 1) (if flag then refs0 ++ [none] else refs0) refs1 ivs)
    (hgood : ∀ d ∈ kds, KDgood d)
    (hhs : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack)
    (hhe : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack)
    (hnd : kds.Pairwise KDsep2) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + (fdictGenSpec flag ivs).hgt ≤ maxDepth →
      (fdictGenSpec flag ivs).need ≤ fuel → s.data.drop s.pos = (fdictGenSpec flag ivs).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s = .ok (some ((fdictGenSpec flag ivs).root p),
        { s with
          pos := s.pos + (fdictGenSpec flag ivs).ser.length,
          heap := s.heap ++ (fdictGenSpec flag ivs).lay p,
          refs := if flag then refs1.set refs0.length (some ((fdictGenSpec flag ivs).root p)) else refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  have hhg : ∀ r ∈ ivs, depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge ivs r hr; simp only [fdictGenSpec] at hd; omega
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [fdictGenSpec] at hd; omega
  have hs' : s.data.drop s.pos = (if flag then 253 else 125) :: (sersAll ivs ++ 48 :: rest) := by
    simpa [fdictGenSpec] using hs
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hs1' : ({ s with pos := s.pos + 1 } : RSt).data.drop ({ s with pos := s.pos + 1 } : RSt).pos =
      sersAll ivs ++ 48 :: rest := by
    show s.data.drop (s.pos + 1) = _; rw [drop_succ_of s _ _ hs']
  simp only [fdictGenSpec] at hf
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by cases flag <;> decide)]
  simp only [hdep, ite_false, bind, Except.bind]
  have ha : (alloc (Obj.dict [])).run { s with pos := s.pos + 1 } =
      .ok (.ref p, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := by
    simp [alloc, hp]; rfl
  have hgetObj : ∀ (st : RSt), (getObj p).run st = .ok (st.heap.get p, st) := fun _ => rfl
  have hset2 : (s.heap ++ [Obj.dict []] ++ layAll ivs (p + 1)).set p
      (Obj.dict ([] ++ pairsFlat (rootsAll ivs (p + 1)))) =
      s.heap ++ ([Obj.dict (pairsFlat (rootsAll ivs (p + 1)))] ++ layAll ivs (p + 1)) := by
    rw [← hp, List.set_append_left s.heap.length _ (by simp), heap_set_append]; simp
  have hg_p : Heap.get (s.heap ++ ([Obj.dict (pairsFlat (rootsAll ivs (p + 1)))] ++ layAll ivs (p + 1))) p =
      Obj.dict (pairsFlat (rootsAll ivs (p + 1))) := by
    rw [← hp, ← List.append_assoc, heap_get_append_left _ _ _ (by simp), heap_get_append]
  cases flag
  · simp only [Bool.false_eq_true, ite_false, Nat.reduceMod, show decide (125 ≥ 128) = false by decide] at hpok ⊢
    erw [hbr, ha]; simp only [bind, Except.bind]
    have hrr : (rRefReserve false).run { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } =
        .ok (0, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] }) := rfl
    erw [hbr, hrr]; simp only [bind, Except.bind]
    have hdl := dictLoopMR_specs cfg version (depth + 1) p (by simp only [fdictGenSpec] at hd; omega)
      kds rs (p + 1) refs0 refs1 ivs hpok hgood hhg hhs hhe hnd fuel [] []
      { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } rest
      trivial (by simp) (by simp) (by omega) hs1' (by rw [← hp]; exact heap_get_append _ _) hrefs (by simp [hp])
    erw [hbr, hdl]; simp only [bind, Except.bind]
    rw [hset2]
    erw [hbr, hgetObj]; simp only [bind, Except.bind, hg_p]
    simp only [alloc, rRefInsert, bind, get, getThe, MonadStateOf.get,
      set, MonadStateOf.set, pure, Functor.map, fdictGenSpec,
      List.append_assoc, List.length_append, List.length_cons, List.length_nil, Nat.add_assoc]
    show Except.ok _ = Except.ok _
    congr 2; · simp [hp]; omega
    · congr 1; · dsimp only; omega
      · simp [List.append_assoc]
  · simp only [ite_true, Nat.reduceMod, show decide (253 ≥ 128) = true by decide] at hpok ⊢
    erw [hbr, ha]; simp only [bind, Except.bind]
    have hlt' : ¬ (refs0.length ≥ 0x7ffffffe) := by have := hlt rfl; omega
    have hrr : (rRefReserve true).run { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []] } =
        .ok (refs0.length, { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []], refs := refs0 ++ [none] }) := by
      unfold rRefReserve; simp [hrefs, hlt']; rfl
    erw [hbr, hrr]; simp only [bind, Except.bind]
    have hdl := dictLoopMR_specs cfg version (depth + 1) p (by simp only [fdictGenSpec] at hd; omega)
      kds rs (p + 1) (refs0 ++ [none]) refs1 ivs hpok hgood hhg hhs hhe hnd fuel [] []
      { s with pos := s.pos + 1, heap := s.heap ++ [Obj.dict []], refs := refs0 ++ [none] } rest
      trivial (by simp) (by simp) (by omega) hs1' (by rw [← hp]; exact heap_get_append _ _) rfl (by simp [hp])
    erw [hbr, hdl]; simp only [bind, Except.bind]
    rw [hset2]
    erw [hbr, hgetObj]; simp only [bind, Except.bind, hg_p]
    simp only [alloc, rRefInsert, modify, modifyGet, MonadStateOf.modifyGet, bind,
      get, getThe, MonadStateOf.get, set, MonadStateOf.set, pure, Functor.map, fdictGenSpec,
      List.append_assoc, List.length_append, List.length_cons, List.length_nil, Nat.add_assoc]
    show Except.ok _ = Except.ok _
    congr 2; · simp [hp]; omega
    · congr 1; · dsimp only; omega
      · congr 3; simp [hp]; omega
      · simp [List.append_assoc]

/-! ## Generalized `code` (10 arbitrary `RtR` fields, unshared and shared `FLAG_REF`) -/

def codeGenSpec (flag : Bool) (n1 n2 n3 n4 n5 n6 : Int) (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec) : RSpec :=
  let cs := codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9
  { cs with ser := (if flag then 227 else 99) :: cs.ser.tail }

set_option maxHeartbeats 800000 in
theorem codeGenSpec_okR (cfg : Cfg) (hallow : cfg.allowCode = true) (flag : Bool)
    (n1 n2 n3 n4 n5 n6 : Int)
    (r1 : -(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) (r2 : -(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31)
    (r3 : -(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31) (r4 : -(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31)
    (r5 : -(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) (r6 : -(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31)
    (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec) (p : Nat)
    (refs0 refs1 : List (Option Val)) (hlt : flag = true → refs0.length < 0x7ffffffe)
    (hok : OkRL cfg [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p (if flag then refs0 ++ [none] else refs0) refs1)
    (hnc : ∀ (H : Heap), H.length = p →
      cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p)
        (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p)) = .ok ()) :
    ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat),
      depth + (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).hgt ≤ maxDepth →
      (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).need ≤ fuel →
      s.data.drop s.pos = (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser ++ rest →
      s.refs = refs0 → s.heap.length = p →
      (rObject cfg (fuel + 1) depth).run s =
        .ok (some ((codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root p),
          { s with
            pos := s.pos + (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser.length
            heap := s.heap ++ (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).lay p
            refs := if flag then refs1.set refs0.length
              (some ((codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root p)) else refs1 }) := by
  intro depth fuel s rest hd hf hs hrefs hp
  rcases hok with _ | ⟨_, _, _, _, rf1, _, o0, hok1⟩
  rcases hok1 with _ | ⟨_, _, _, _, rf2, _, o1, hok2⟩
  rcases hok2 with _ | ⟨_, _, _, _, rf3, _, o2, hok3⟩
  rcases hok3 with _ | ⟨_, _, _, _, rf4, _, o3, hok4⟩
  rcases hok4 with _ | ⟨_, _, _, _, rf5, _, o4, hok5⟩
  rcases hok5 with _ | ⟨_, _, _, _, rf6, _, o5, hok6⟩
  rcases hok6 with _ | ⟨_, _, _, _, rf7, _, o6, hok7⟩
  rcases hok7 with _ | ⟨_, _, _, _, rf8, _, o7, hok8⟩
  rcases hok8 with _ | ⟨_, _, _, _, rf9, _, o8, hok9⟩
  rcases hok9 with _ | ⟨_, _, _, _, _, _, o9, hok10⟩
  cases hok10
  have hdep : ¬ (depth + 1 > maxDepth) := by simp only [codeGenSpec, codeSpec] at hd; omega
  have hbr : ∀ {α β : Type} (m : RM α) (k : α → RM β) (st : RSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  have hcf : ∀ {r : RSpec} {q : Nat} {ra rb : List (Option Val)}
      (ho : ∀ (d f : Nat) (st : RSt) (rst : List Nat), d + r.hgt ≤ maxDepth → r.need ≤ f →
        st.data.drop st.pos = r.ser ++ rst → st.refs = ra → st.heap.length = q →
        (rObject cfg (f + 1) d).run st = .ok (some (r.root q), { st with pos := st.pos + r.ser.length, heap := st.heap ++ r.lay q, refs := rb }))
      (g : Nat) (st : RSt) (rst : List Nat),
      depth + 1 + r.hgt ≤ maxDepth → r.need ≤ g →
      st.data.drop st.pos = r.ser ++ rst → st.refs = ra → st.heap.length = q →
      (codeField cfg (g + 2) (depth + 1)).run st = .ok (r.root q, { st with pos := st.pos + r.ser.length, heap := st.heap ++ r.lay q, refs := rb }) := by
    intro r q ra rb ho g st rst hd' hf' hs' hr' hp'
    unfold codeField; simp only [StateT.run_bind]; rw [ho (depth + 1) g st rst hd' hf' hs' hr' hp']; rfl
  have hhg : ∀ r ∈ [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9], depth + 1 + r.hgt ≤ maxDepth := by
    intro r hr; have := hgtSeq_ge [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] r hr
    simp only [codeGenSpec, codeSpec] at hd; omega
  have hnd : ∀ r ∈ [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9], r.need + 2 ≤ fuel := by
    intro r hr; simp only [codeGenSpec, codeSpec] at hf
    rcases (by simpa using hr : r = c0 ∨ r = c1 ∨ r = c2 ∨ r = c3 ∨ r = c4 ∨ r = c5 ∨ r = c6 ∨ r = c7 ∨ r = c8 ∨ r = c9) with
      rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega
  obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by simp only [codeGenSpec, codeSpec] at hf; omega⟩
  have hs' : s.data.drop s.pos = (if flag then 227 else 99) ::
      (longLE n1 ++ longLE n2 ++ longLE n3 ++ longLE n4 ++ longLE n5 ++
       c0.ser ++ c1.ser ++ c2.ser ++ c3.ser ++ c4.ser ++ c5.ser ++ c6.ser ++ c7.ser ++
       longLE n6 ++ c8.ser ++ c9.ser ++ rest) := by
    simpa [codeGenSpec, codeSpec, List.append_assoc] using hs
  rw [rObject]; simp only [StateT.run_bind]; rw [rCode_run s _ _ hs' (by cases flag <;> decide)]
  simp only [hdep, ite_false, bind, Except.bind, hallow, Bool.not_true]
  -- Unify both flag cases by factoring out the initial refs state
  have hstep : ∀ (idx : Nat) (rinit : List (Option Val)),
      (rRefReserve flag).run { s with pos := s.pos + 1 } = .ok (idx, { s with pos := s.pos + 1, refs := rinit }) →
      rinit = (if flag then refs0 ++ [none] else refs0) →
      (if flag then idx = refs0.length else True) →
      (do
        let argcount ← rLong
        let posonly ← rLong
        let kwonly ← rLong
        let stacksize ← rLong
        let flags ← rLong
        let code ← codeField cfg (g + 2) (depth + 1)
        let consts ← codeField cfg (g + 2) (depth + 1)
        let names ← codeField cfg (g + 2) (depth + 1)
        let lpnames ← codeField cfg (g + 2) (depth + 1)
        let lpkinds ← codeField cfg (g + 2) (depth + 1)
        let filename ← codeField cfg (g + 2) (depth + 1)
        let name ← codeField cfg (g + 2) (depth + 1)
        let qualname ← codeField cfg (g + 2) (depth + 1)
        let firstlineno ← rLong
        let linetable ← codeField cfg (g + 2) (depth + 1)
        let exctable ← codeField cfg (g + 2) (depth + 1)
        let con : CodeFields := ⟨argcount, posonly, kwonly, stacksize, flags, code, consts,
          names, lpnames, lpkinds, filename, name, qualname, firstlineno, linetable, exctable⟩
        liftPy (cfg.newCode (← get).heap con)
        let v ← alloc (.code con)
        some <$> rRefInsert v idx flag : RM (Option Val)).run { s with pos := s.pos + 1, refs := rinit } =
      .ok (some ((codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root p),
        { s with
          pos := s.pos + (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser.length
          heap := s.heap ++ (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).lay p
          refs := if flag then refs1.set refs0.length
            (some ((codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root p)) else refs1 }) := by
    intro idx rinit _ hrinit hidx
    have hd0 : s.data.drop (s.pos + 1) =
        longLE n1 ++ (longLE n2 ++ (longLE n3 ++ (longLE n4 ++ (longLE n5 ++
        (c0.ser ++ (c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))))))))))))))) := by
      rw [drop_succ_of s _ _ hs']; simp [List.append_assoc]
    have eL1 := rLong_reads n1 r1.1 r1.2 { s with pos := s.pos + 1, refs := rinit } _ hd0
    have hd1 : s.data.drop (s.pos + 1 + 4) =
        longLE n2 ++ (longLE n3 ++ (longLE n4 ++ (longLE n5 ++
        (c0.ser ++ (c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)))))))))))))) := by
      rw [← List.drop_drop, hd0]; simp [longLE]
    have eL2 := rLong_reads n2 r2.1 r2.2 { s with pos := s.pos + 1 + 4, refs := rinit } _ hd1
    have hd2 : s.data.drop (s.pos + 1 + 4 + 4) =
        longLE n3 ++ (longLE n4 ++ (longLE n5 ++
        (c0.ser ++ (c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))))))))))))) := by
      rw [← List.drop_drop, hd1]; simp [longLE]
    have eL3 := rLong_reads n3 r3.1 r3.2 { s with pos := s.pos + 1 + 4 + 4, refs := rinit } _ hd2
    have hd3 : s.data.drop (s.pos + 1 + 4 + 4 + 4) =
        longLE n4 ++ (longLE n5 ++
        (c0.ser ++ (c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)))))))))))) := by
      rw [← List.drop_drop, hd2]; simp [longLE]
    have eL4 := rLong_reads n4 r4.1 r4.2 { s with pos := s.pos + 1 + 4 + 4 + 4, refs := rinit } _ hd3
    have hd4 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4) =
        longLE n5 ++
        (c0.ser ++ (c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))))))))))) := by
      rw [← List.drop_drop, hd3]; simp [longLE]
    have eL5 := rLong_reads n5 r5.1 r5.2 { s with pos := s.pos + 1 + 4 + 4 + 4 + 4, refs := rinit } _ hd4
    have hd5 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4) =
        c0.ser ++ (c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)))))))))) := by
      rw [← List.drop_drop, hd4]; simp [longLE]
    erw [hbr, eL1]; simp only [bind, Except.bind]
    erw [hbr, eL2]; simp only [bind, Except.bind]
    erw [hbr, eL3]; simp only [bind, Except.bind]
    erw [hbr, eL4]; simp only [bind, Except.bind]
    erw [hbr, eL5]; simp only [bind, Except.bind]
    let s0 : RSt := { s with pos := s.pos + 1 + 4 + 4 + 4 + 4 + 4, refs := rinit }
    have ec0 := hcf o0 g s0 _ (hhg c0 (by simp)) (by have := hnd c0 (by simp); omega) hd5 hrinit hp
    erw [hbr, ec0]; simp only [bind, Except.bind]
    have hd6 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length) =
        c1.ser ++ (c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))))))))) := by
      rw [← List.drop_drop, hd5]; simp
    let p1 := p + (c0.lay p).length
    let s1 : RSt := { s0 with pos := s0.pos + c0.ser.length, heap := s0.heap ++ c0.lay p, refs := rf1 }
    have ec1 := hcf o1 g s1 _ (hhg c1 (by simp)) (by have := hnd c1 (by simp); omega) hd6 rfl (by simp [s1, s0, hp, p1])
    erw [hbr, ec1]; simp only [bind, Except.bind]
    have hd7 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length) =
        c2.ser ++ (c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)))))))) := by
      rw [← List.drop_drop, hd6]; simp
    let p2 := p1 + (c1.lay p1).length
    let s2 : RSt := { s1 with pos := s1.pos + c1.ser.length, heap := s1.heap ++ c1.lay p1, refs := rf2 }
    have ec2 := hcf o2 g s2 _ (hhg c2 (by simp)) (by have := hnd c2 (by simp); omega) hd7 rfl (by simp [s2, s1, s0, hp, p2, p1, Nat.add_assoc])
    erw [hbr, ec2]; simp only [bind, Except.bind]
    have hd8 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length) =
        c3.ser ++ (c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))))))) := by
      rw [← List.drop_drop, hd7]; simp
    let p3 := p2 + (c2.lay p2).length
    let s3 : RSt := { s2 with pos := s2.pos + c2.ser.length, heap := s2.heap ++ c2.lay p2, refs := rf3 }
    have ec3 := hcf o3 g s3 _ (hhg c3 (by simp)) (by have := hnd c3 (by simp); omega) hd8 rfl (by simp [s3, s2, s1, s0, hp, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec3]; simp only [bind, Except.bind]
    have hd9 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length) =
        c4.ser ++ (c5.ser ++ (c6.ser ++ (c7.ser ++
        (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)))))) := by
      rw [← List.drop_drop, hd8]; simp
    let p4 := p3 + (c3.lay p3).length
    let s4 : RSt := { s3 with pos := s3.pos + c3.ser.length, heap := s3.heap ++ c3.lay p3, refs := rf4 }
    have ec4 := hcf o4 g s4 _ (hhg c4 (by simp)) (by have := hnd c4 (by simp); omega) hd9 rfl (by simp [s4, s3, s2, s1, s0, hp, p4, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec4]; simp only [bind, Except.bind]
    have hd10 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length + c4.ser.length) =
        c5.ser ++ (c6.ser ++ (c7.ser ++ (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))))) := by
      rw [← List.drop_drop, hd9]; simp
    let p5 := p4 + (c4.lay p4).length
    let s5 : RSt := { s4 with pos := s4.pos + c4.ser.length, heap := s4.heap ++ c4.lay p4, refs := rf5 }
    have ec5 := hcf o5 g s5 _ (hhg c5 (by simp)) (by have := hnd c5 (by simp); omega) hd10 rfl (by simp [s5, s4, s3, s2, s1, s0, hp, p5, p4, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec5]; simp only [bind, Except.bind]
    have hd11 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length + c4.ser.length + c5.ser.length) =
        c6.ser ++ (c7.ser ++ (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)))) := by
      rw [← List.drop_drop, hd10]; simp
    let p6 := p5 + (c5.lay p5).length
    let s6 : RSt := { s5 with pos := s5.pos + c5.ser.length, heap := s5.heap ++ c5.lay p5, refs := rf6 }
    have ec6 := hcf o6 g s6 _ (hhg c6 (by simp)) (by have := hnd c6 (by simp); omega) hd11 rfl (by simp [s6, s5, s4, s3, s2, s1, s0, hp, p6, p5, p4, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec6]; simp only [bind, Except.bind]
    have hd12 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length + c4.ser.length + c5.ser.length + c6.ser.length) =
        c7.ser ++ (longLE n6 ++ (c8.ser ++ (c9.ser ++ rest))) := by
      rw [← List.drop_drop, hd11]; simp
    let p7 := p6 + (c6.lay p6).length
    let s7 : RSt := { s6 with pos := s6.pos + c6.ser.length, heap := s6.heap ++ c6.lay p6, refs := rf7 }
    have ec7 := hcf o7 g s7 _ (hhg c7 (by simp)) (by have := hnd c7 (by simp); omega) hd12 rfl (by simp [s7, s6, s5, s4, s3, s2, s1, s0, hp, p7, p6, p5, p4, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec7]; simp only [bind, Except.bind]
    have hd13 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length + c4.ser.length + c5.ser.length + c6.ser.length + c7.ser.length) =
        longLE n6 ++ (c8.ser ++ (c9.ser ++ rest)) := by
      rw [← List.drop_drop, hd12]; simp
    let p8 := p7 + (c7.lay p7).length
    let s8a : RSt := { s7 with pos := s7.pos + c7.ser.length, heap := s7.heap ++ c7.lay p7, refs := rf8 }
    have eL6 := rLong_reads n6 r6.1 r6.2 s8a _ hd13
    erw [hbr, eL6]; simp only [bind, Except.bind]
    have hd14 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length + c4.ser.length + c5.ser.length + c6.ser.length + c7.ser.length + 4) =
        c8.ser ++ (c9.ser ++ rest) := by
      rw [← List.drop_drop, hd13]; simp [longLE]
    let s8 : RSt := { s8a with pos := s8a.pos + 4 }
    have ec8 := hcf o8 g s8 _ (hhg c8 (by simp)) (by have := hnd c8 (by simp); omega) hd14 rfl (by simp [s8, s8a, s7, s6, s5, s4, s3, s2, s1, s0, hp, p8, p7, p6, p5, p4, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec8]; simp only [bind, Except.bind]
    have hd15 : s.data.drop (s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length + c3.ser.length + c4.ser.length + c5.ser.length + c6.ser.length + c7.ser.length + 4 + c8.ser.length) =
        c9.ser ++ rest := by
      rw [← List.drop_drop, hd14]; simp
    let s9 : RSt := { s8 with pos := s8.pos + c8.ser.length, heap := s8.heap ++ c8.lay p8, refs := rf9 }
    have ec9 := hcf o9 g s9 _ (hhg c9 (by simp)) (by have := hnd c9 (by simp); omega) hd15 rfl (by simp [s9, s8, s8a, s7, s6, s5, s4, s3, s2, s1, s0, hp, p8, p7, p6, p5, p4, p3, p2, p1, Nat.add_assoc])
    erw [hbr, ec9]; simp only [bind, Except.bind]
    have hget : ∀ st : RSt, (get : RM RSt).run st = .ok (st, st) := fun _ => rfl
    erw [hbr, hget]; simp only [bind, Except.bind]
    have hnc' := hnc s.heap hp
    simp only [layAll, rootsAll, codeFieldsOf, List.append_nil, List.append_assoc, Nat.add_assoc] at hnc'
    simp only [s9, s8, s8a, s7, s6, s5, s4, s3, s2, s1, s0, p8, p7, p6, p5, p4, p3, p2, p1, List.append_assoc, Nat.add_assoc]
    rw [hnc']
    have hlp : ∀ st : RSt, (liftPy (Except.ok () : Py Unit)).run st = .ok ((), st) := fun _ => rfl
    erw [hbr, hlp]; simp only [bind, Except.bind]
    have ha : ∀ (o : Obj) (st : RSt), (alloc o).run st = .ok (.ref st.heap.length, { st with heap := st.heap ++ [o] }) := fun _ _ => rfl
    erw [hbr, ha]; simp only [bind, Except.bind]
    have hpos : s.pos + 1 + 4 + 4 + 4 + 4 + 4 + c0.ser.length + c1.ser.length + c2.ser.length +
        c3.ser.length + c4.ser.length + c5.ser.length + c6.ser.length + c7.ser.length + 4 +
        c8.ser.length + c9.ser.length =
        s.pos + (codeGenSpec flag n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser.length := by
      cases flag <;> simp [codeGenSpec, codeSpec, longLE] <;> omega
    cases flag
    · have hri : ∀ (v : Val) (st : RSt), (some <$> rRefInsert v idx false).run st = .ok (some v, st) := fun _ _ => rfl
      rw [hri]
      simp only [codeGenSpec, codeSpec, layAll, rootsAll, codeFieldsOf, List.tail_cons,
        List.append_nil, List.append_assoc, List.length_append, hp, Nat.add_assoc, Bool.false_eq_true, ite_false] at hpos ⊢
      rw [hpos]
    · simp only [ite_true] at hidx; subst hidx
      have hri : ∀ (v : Val) (st : RSt), (some <$> rRefInsert v refs0.length true).run st =
          .ok (some v, { st with refs := st.refs.set refs0.length (some v) }) := fun _ _ => rfl
      rw [hri]
      simp only [codeGenSpec, codeSpec, layAll, rootsAll, codeFieldsOf, List.tail_cons,
        List.append_nil, List.append_assoc, List.length_append, hp, Nat.add_assoc, ite_true] at hpos ⊢
      rw [hpos]
  cases flag
  · simp only [ite_false, Nat.reduceMod, show decide (99 ≥ 128) = false by decide, Bool.false_eq_true]
    have hrr : (rRefReserve false).run { s with pos := s.pos + 1 } = .ok (0, { s with pos := s.pos + 1 }) := rfl
    erw [hbr, hrr]; simp only [bind, Except.bind]
    exact hstep 0 s.refs hrr hrefs trivial
  · simp only [ite_true, Nat.reduceMod, show decide (227 ≥ 128) = true by decide, Bool.false_eq_true, ite_false]
    have hlt' : ¬ (refs0.length ≥ 0x7ffffffe) := by have := hlt rfl; omega
    have hrr : (rRefReserve true).run { s with pos := s.pos + 1 } =
        .ok (refs0.length, { s with pos := s.pos + 1, refs := refs0 ++ [none] }) := by
      unfold rRefReserve; simp [hrefs, hlt']; rfl
    erw [hbr, hrr]; simp only [bind, Except.bind]
    exact hstep refs0.length (refs0 ++ [none]) hrr rfl rfl

/-! ## Shared `set` and `frozenset` (including empty `frozenset`) -/

def setRefSpec (xs : List Val) : RSpec :=
  { setSpec xs with ser := 188 :: (longLE xs.length ++ xs.map aByte) }

def fsetRefSpec (xs : List Val) : RSpec :=
  { fsetSpec xs with ser := 190 :: (longLE xs.length ++ xs.map aByte) }

def fsetEmptySpec (flag : Bool) : RSpec :=
  { ser := (if flag then 190 else 62) :: longLE 0
    hgt := 2
    need := 2
    lay := fun _ => [.frozenset []]
    root := fun p => .ref p }

theorem setRefSpec_okR (cfg : Cfg) (xs : List Val) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hat : ∀ x ∈ xs, AtomB x) (hsort : (xs.map aByte).Pairwise (· < ·)) (hn : (xs.length : Int) ≤ size32Max)
    (refs : List (Option Val)) (_hlt : refs.length < 0x7ffffffe) (p : Nat) :
    ∀ (depth fuel : Nat) (st : RSt) (rest : List Nat), depth + (setRefSpec xs).hgt ≤ maxDepth →
      (setRefSpec xs).need ≤ fuel → st.data.drop st.pos = (setRefSpec xs).ser ++ rest →
      st.refs = refs → st.heap.length = p →
      (rObject cfg (fuel + 1) depth).run st = .ok (some ((setRefSpec xs).root p),
        { st with
          pos := st.pos + (setRefSpec xs).ser.length,
          heap := st.heap ++ (setRefSpec xs).lay p,
          refs := refs ++ [some (.ref p)] }) := by
  intro depth fuel st rest hd hf hs hrefs hp
  have hnd : xs.Nodup := by
    have h1 := List.pairwise_map.mp hsort
    exact List.Pairwise.imp (fun h heq => by subst heq; exact Nat.lt_irrefl _ h) h1
  have e := rObject_set cfg fuel depth (by simpa [setRefSpec, setSpec] using hd) 188 true (Or.inr ⟨rfl, rfl⟩)
    xs hs1 he1 hat hnd hn (by simpa [setRefSpec, setSpec] using hf) st rest
    (by simpa [setRefSpec, List.append_assoc] using hs)
  rw [e]
  simp only [setRefSpec, setSpec, longLE, hrefs, hp, ite_true, List.length_cons, List.length_append, List.length_map, List.length_nil]
  congr 3; omega

theorem fsetRefSpec_okR (cfg : Cfg) (xs : List Val) (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack)
    (hne : xs ≠ []) (hat : ∀ x ∈ xs, AtomB x) (hsort : (xs.map aByte).Pairwise (· < ·)) (hn : (xs.length : Int) ≤ size32Max)
    (refs : List (Option Val)) (hlt : refs.length < 0x7ffffffe) (p : Nat) :
    ∀ (depth fuel : Nat) (st : RSt) (rest : List Nat), depth + (fsetRefSpec xs).hgt ≤ maxDepth →
      (fsetRefSpec xs).need ≤ fuel → st.data.drop st.pos = (fsetRefSpec xs).ser ++ rest →
      st.refs = refs → st.heap.length = p →
      (rObject cfg (fuel + 1) depth).run st = .ok (some ((fsetRefSpec xs).root p),
        { st with
          pos := st.pos + (fsetRefSpec xs).ser.length,
          heap := st.heap ++ (fsetRefSpec xs).lay p,
          refs := refs ++ [some (.ref p)] }) := by
  intro depth fuel st rest hd hf hs hrefs hp
  have hnd : xs.Nodup := by
    have h1 := List.pairwise_map.mp hsort
    exact List.Pairwise.imp (fun h heq => by subst heq; exact Nat.lt_irrefl _ h) h1
  have e := rObject_frozenset cfg fuel depth (by simpa [fsetRefSpec, fsetSpec] using hd) 190 true (Or.inr ⟨rfl, rfl⟩)
    xs hs1 he1 hne hat hnd hn (by simpa [fsetRefSpec, fsetSpec] using hf) st rest (by rw [hrefs]; exact hlt)
    (by simpa [fsetRefSpec, List.append_assoc] using hs)
  rw [e]
  simp only [fsetRefSpec, fsetSpec, longLE, hrefs, hp, ite_true, List.length_cons, List.length_append, List.length_map, List.length_nil]
  congr 3; omega

theorem fsetEmptySpec_okR (cfg : Cfg) (flag : Bool) (refs : List (Option Val)) (hlt : refs.length < 0x7ffffffe) (p : Nat) :
    ∀ (depth fuel : Nat) (st : RSt) (rest : List Nat), depth + (fsetEmptySpec flag).hgt ≤ maxDepth →
      (fsetEmptySpec flag).need ≤ fuel → st.data.drop st.pos = (fsetEmptySpec flag).ser ++ rest →
      st.refs = refs → st.heap.length = p →
      (rObject cfg (fuel + 1) depth).run st = .ok (some ((fsetEmptySpec flag).root p),
        { st with
          pos := st.pos + (fsetEmptySpec flag).ser.length,
          heap := st.heap ++ (fsetEmptySpec flag).lay p,
          refs := if flag then refs ++ [some (.ref p)] else refs }) := by
  intro depth fuel st rest hd _ hs hrefs hp
  cases flag
  · have e := rObject_frozenset_empty cfg fuel depth (by simpa [fsetEmptySpec] using hd) 62 false (Or.inl ⟨rfl, rfl⟩)
      st rest (by simpa [fsetEmptySpec] using hs)
    simpa [fsetEmptySpec, longLE, hrefs, hp, Nat.add_assoc] using e
  · have e := rObject_frozenset_empty cfg fuel depth (by simpa [fsetEmptySpec] using hd) 190 true (Or.inr ⟨rfl, rfl⟩)
      st rest (by simpa [fsetEmptySpec] using hs)
    simpa [fsetEmptySpec, longLE, hrefs, hp, Nat.add_assoc] using e

/-! ## General realization predicate `RtR` (arbitrary `wcfg.unique`, arbitrary `tab`/`refs`) -/

mutual
  inductive RtR (wcfg : WCfg) (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      Val → RSpec → Nat → List (Val × Nat) → List (Val × Nat) → List (Option Val) → List (Option Val) → Prop
    | atom (v : Val) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        AtomB v → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h v (atomSpec v) p tab tab refs refs
    | leaf (a : Nat) (o : Obj) (r : RSpec) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = o → wcfg.unique (.ref a) = true → LeafSpecS cfg version o r → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) r p tab tab refs refs
    | emptyTupFirst (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        wcfg.unique .emptyTuple = false → tableGet tab .emptyTuple = none → tab.length < 0x7fffffff →
        RtR wcfg cfg version ac h .emptyTuple (emptyTupleRefSpec version) p
          tab (tab ++ [(.emptyTuple, tab.length)]) refs (refs ++ [some .emptyTuple])
    | intRefFirst (a : Nat) (x : Int) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .int x → ((b15 x.natAbs).length : Int) ≤ size32Max →
        wcfg.unique (.ref a) = false → tableGet tab (.ref a) = none → tab.length < 0x7fffffff →
        RtR wcfg cfg version ac h (.ref a) (intRefSpec x) p
          tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | bytesRefFirst (a : Nat) (b : List Nat) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .bytes b → (∀ c ∈ b, c < 256) → (b.length : Int) ≤ size32Max →
        wcfg.unique (.ref a) = false → tableGet tab (.ref a) = none → tab.length < 0x7fffffff →
        RtR wcfg cfg version ac h (.ref a) (bytesRefSpec b) p
          tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | floatRefFirst (a : Nat) (x : Binary64.F64) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .float x →
        wcfg.unique (.ref a) = false → tableGet tab (.ref a) = none → tab.length < 0x7fffffff →
        RtR wcfg cfg version ac h (.ref a) (floatRefSpec x) p
          tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | strRefFirst (a : Nat) (s : List Nat) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .str s false → isAscii s = true → s.length < 256 → cachedStr s = false → 4 ≤ version →
        wcfg.unique (.ref a) = false → tableGet tab (.ref a) = none → tab.length < 0x7fffffff →
        RtR wcfg cfg version ac h (.ref a) (strRefSpec s) p
          tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | slice (a : Nat) (v0 v1 v2 : Val) (c0 c1 c2 : RSpec) (p : Nat)
        (t0 t1 t2 t3 : List (Val × Nat)) (r0 r1 r2 r3 : List (Option Val)) :
        h.get a = .slice v0 v1 v2 → 5 ≤ version → wcfg.unique (.ref a) = true →
        RtR wcfg cfg version ac h v0 c0 p t0 t1 r0 r1 →
        RtR wcfg cfg version ac h v1 c1 (p + (c0.lay p).length) t1 t2 r1 r2 →
        RtR wcfg cfg version ac h v2 c2 (p + (c0.lay p).length + (c1.lay (p + (c0.lay p).length)).length) t2 t3 r2 r3 →
        RtR wcfg cfg version ac h (.ref a) (sliceGenSpec false c0 c1 c2) p t0 t3 r0 r3
    | sliceRef (a : Nat) (v0 v1 v2 : Val) (c0 c1 c2 : RSpec) (p : Nat)
        (t0 t1 t2 t3 : List (Val × Nat)) (r0 r1 r2 r3 : List (Option Val)) :
        h.get a = .slice v0 v1 v2 → 5 ≤ version → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff → r0.length < 0x7ffffffe →
        RtR wcfg cfg version ac h v0 c0 p (t0 ++ [(.ref a, t0.length + bit31)]) t1 (r0 ++ [none]) r1 →
        RtR wcfg cfg version ac h v1 c1 (p + (c0.lay p).length) t1 t2 r1 r2 →
        RtR wcfg cfg version ac h v2 c2 (p + (c0.lay p).length + (c1.lay (p + (c0.lay p).length)).length) t2 t3 r2 r3 →
        RtR wcfg cfg version ac h (.ref a) (sliceGenSpec true c0 c1 c2) p t0 (completeTab (.ref a) t3)
          r0 (r3.set r0.length (some ((sliceGenSpec true c0 c1 c2).root p)))
    | set (a : Nat) (xs : List Val) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .set xs → (∀ x ∈ xs, AtomB x) → (∀ x v, wcfg.audit x v = .pass) →
        (xs.length : Int) ≤ size32Max → (xs.map aByte).Pairwise (· < ·) →
        1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
        wcfg.unique (.ref a) = true → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) (setSpec xs) p tab tab refs refs
    | setRef (a : Nat) (xs : List Val) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .set xs → (∀ x ∈ xs, AtomB x) → (∀ x v, wcfg.audit x v = .pass) →
        (xs.length : Int) ≤ size32Max → (xs.map aByte).Pairwise (· < ·) →
        1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
        wcfg.unique (.ref a) = false → tableGet tab (.ref a) = none → tab.length < 0x7fffffff → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) (setRefSpec xs) p tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | fset (a : Nat) (xs : List Val) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .frozenset xs → xs ≠ [] → (∀ x ∈ xs, AtomB x) → (∀ x v, wcfg.audit x v = .pass) →
        (xs.length : Int) ≤ size32Max → (xs.map aByte).Pairwise (· < ·) →
        1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
        wcfg.unique (.ref a) = true → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) (fsetSpec xs) p tab tab refs refs
    | fsetRef (a : Nat) (xs : List Val) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .frozenset xs → xs ≠ [] → (∀ x ∈ xs, AtomB x) → (∀ x v, wcfg.audit x v = .pass) →
        (xs.length : Int) ≤ size32Max → (xs.map aByte).Pairwise (· < ·) →
        1 ≤ cfg.hashStack → 1 ≤ cfg.eqStack →
        wcfg.unique (.ref a) = false → tableGet tab (.ref a) = none → tab.length < 0x7fffffff → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) (fsetRefSpec xs) p tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | fsetEmpty (a : Nat) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .frozenset [] → wcfg.unique (.ref a) = true → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) (fsetEmptySpec false) p tab tab refs refs
    | fsetEmptyRef (a : Nat) (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        h.get a = .frozenset [] → wcfg.unique (.ref a) = false →
        tableGet tab (.ref a) = none → tab.length < 0x7fffffff → refs.length < 0x7ffffffe →
        RtR wcfg cfg version ac h (.ref a) (fsetEmptySpec true) p tab (tab ++ [(.ref a, tab.length)]) refs (refs ++ [some (.ref p)])
    | fdict (a : Nat) (kds : List KD) (flat : List Val) (rs ivs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .frozendict (pairsFlat flat) → 6 ≤ version → wcfg.unique (.ref a) = true →
        RtRL wcfg cfg version ac h flat ivs (p + 1) t0 t1 r0 r1 →
        PairsOkR cfg version kds rs (p + 1) r0 r1 ivs →
        (∀ d ∈ kds, KDgood d) →
        kds.Pairwise KDsep2 →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
        RtR wcfg cfg version ac h (.ref a) (fdictGenSpec false ivs) p t0 t1 r0 r1
    | fdictRef (a : Nat) (kds : List KD) (flat : List Val) (rs ivs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .frozendict (pairsFlat flat) → 6 ≤ version → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff → r0.length < 0x7ffffffe →
        RtRL wcfg cfg version ac h flat ivs (p + 1) (t0 ++ [(.ref a, t0.length + bit31)]) t1 (r0 ++ [none]) r1 →
        PairsOkR cfg version kds rs (p + 1) (r0 ++ [none]) r1 ivs →
        (∀ d ∈ kds, KDgood d) →
        kds.Pairwise KDsep2 →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
        RtR wcfg cfg version ac h (.ref a) (fdictGenSpec true ivs) p t0 (completeTab (.ref a) t1)
          r0 (r1.set r0.length (some ((fdictGenSpec true ivs).root p)))
    | code (a : Nat) (n1 n2 n3 n4 n5 n6 : Int) (v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 : Val)
        (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .code ⟨n1, n2, n3, n4, n5, v0, v1, v2, v3, v4, v5, v6, v7, n6, v8, v9⟩ →
        ac = true → cfg.allowCode = true → wcfg.unique (.ref a) = true →
        (-(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) → (-(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31) → (-(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31) →
        (-(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31) → (-(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) → (-(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31) →
        RtRL wcfg cfg version ac h [v0, v1, v2, v3, v4, v5, v6, v7, v8, v9]
          [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p t0 t1 r0 r1 →
        (∀ (H : Heap), H.length = p →
          cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p)
            (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p)) = .ok ()) →
        RtR wcfg cfg version ac h (.ref a) (codeGenSpec false n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9) p t0 t1 r0 r1
    | codeRef (a : Nat) (n1 n2 n3 n4 n5 n6 : Int) (v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 : Val)
        (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .code ⟨n1, n2, n3, n4, n5, v0, v1, v2, v3, v4, v5, v6, v7, n6, v8, v9⟩ →
        ac = true → cfg.allowCode = true → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff → r0.length < 0x7ffffffe →
        (-(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) → (-(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31) → (-(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31) →
        (-(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31) → (-(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) → (-(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31) →
        RtRL wcfg cfg version ac h [v0, v1, v2, v3, v4, v5, v6, v7, v8, v9]
          [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p (t0 ++ [(.ref a, t0.length + bit31)]) t1 (r0 ++ [none]) r1 →
        (∀ (H : Heap), H.length = p →
          cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p)
            (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] p)) = .ok ()) →
        RtR wcfg cfg version ac h (.ref a) (codeGenSpec true n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9) p
          t0 (completeTab (.ref a) t1)
          r0 (r1.set r0.length (some ((codeGenSpec true n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root p)))
    | backref (v v' : Val) (idx p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        wcfg.unique v = false → tableGet tab v = some idx → idx < bit31 →
        idx < refs.length → (idx : Int) < 2 ^ 31 → refs.getD idx none = some v' →
        (v ≠ .none ∧ v ≠ .stopIter ∧ v ≠ .ellipsis ∧ v ≠ .false ∧ v ≠ .true) →
        RtR wcfg cfg version ac h v (backrefSpec idx v') p tab tab refs refs
    | tupS (a : Nat) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .tuple (vs.map some) → wcfg.unique (.ref a) = true →
        RtRL wcfg cfg version ac h vs rs (p + 1) t0 t1 r0 r1 →
        rs ≠ [] → 4 ≤ version → rs.length < 256 → rs.length ≤ cfg.maxSlots →
        RtR wcfg cfg version ac h (.ref a) (tupleSSpec rs) p t0 t1 r0 r1
    | tupL (a : Nat) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .tuple (vs.map some) → wcfg.unique (.ref a) = true →
        RtRL wcfg cfg version ac h vs rs (p + 1) t0 t1 r0 r1 →
        rs ≠ [] → ¬ (4 ≤ version ∧ rs.length < 256) → (rs.length : Int) ≤ size32Max → rs.length ≤ cfg.maxSlots →
        RtR wcfg cfg version ac h (.ref a) (tupleLSpec rs) p t0 t1 r0 r1
    | lst (a : Nat) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .list (vs.map some) → wcfg.unique (.ref a) = true →
        RtRL wcfg cfg version ac h vs rs (p + 1) t0 t1 r0 r1 →
        (rs.length : Int) ≤ size32Max → rs.length ≤ cfg.maxSlots →
        RtR wcfg cfg version ac h (.ref a) (listSpec rs) p t0 t1 r0 r1
    | dictMS (a : Nat) (kds : List KD) (flat : List Val) (rs ivs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .dict (pairsFlat flat) → wcfg.unique (.ref a) = true →
        RtRL wcfg cfg version ac h flat ivs (p + 1) t0 t1 r0 r1 →
        PairsOkR cfg version kds rs (p + 1) r0 r1 ivs →
        (∀ d ∈ kds, KDgood d) →
        kds.Pairwise KDsep2 →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
        RtR wcfg cfg version ac h (.ref a) (dictMSSpec ivs) p t0 t1 r0 r1
    | tupSRef (a : Nat) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .tuple (vs.map some) → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff →
        RtRL wcfg cfg version ac h vs rs (p + 1) (t0 ++ [(.ref a, t0.length)]) t1 (r0 ++ [some (.ref p)]) r1 →
        rs ≠ [] → 4 ≤ version → rs.length < 256 → rs.length ≤ cfg.maxSlots →
        RtR wcfg cfg version ac h (.ref a) (tupleSRefSpec rs) p t0 t1 r0 r1
    | tupLRef (a : Nat) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .tuple (vs.map some) → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff →
        RtRL wcfg cfg version ac h vs rs (p + 1) (t0 ++ [(.ref a, t0.length)]) t1 (r0 ++ [some (.ref p)]) r1 →
        rs ≠ [] → ¬ (4 ≤ version ∧ rs.length < 256) → (rs.length : Int) ≤ size32Max → rs.length ≤ cfg.maxSlots →
        RtR wcfg cfg version ac h (.ref a) (tupleLRefSpec rs) p t0 t1 r0 r1
    | lstRef (a : Nat) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .list (vs.map some) → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff →
        RtRL wcfg cfg version ac h vs rs (p + 1) (t0 ++ [(.ref a, t0.length)]) t1 (r0 ++ [some (.ref p)]) r1 →
        (rs.length : Int) ≤ size32Max → rs.length ≤ cfg.maxSlots →
        RtR wcfg cfg version ac h (.ref a) (listRefSpec rs) p t0 t1 r0 r1
    | dictMSRef (a : Nat) (kds : List KD) (flat : List Val) (rs ivs : List RSpec) (p : Nat)
        (t0 t1 : List (Val × Nat)) (r0 r1 : List (Option Val)) :
        h.get a = .dict (pairsFlat flat) → wcfg.unique (.ref a) = false →
        tableGet t0 (.ref a) = none → t0.length < 0x7fffffff →
        RtRL wcfg cfg version ac h flat ivs (p + 1) (t0 ++ [(.ref a, t0.length)]) t1 (r0 ++ [some (.ref p)]) r1 →
        PairsOkR cfg version kds rs (p + 1) (r0 ++ [some (.ref p)]) r1 ivs →
        (∀ d ∈ kds, KDgood d) →
        kds.Pairwise KDsep2 →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) →
        (∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) →
        RtR wcfg cfg version ac h (.ref a) (dictMSRefSpec ivs) p t0 t1 r0 r1

  inductive RtRL (wcfg : WCfg) (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      List Val → List RSpec → Nat → List (Val × Nat) → List (Val × Nat) → List (Option Val) → List (Option Val) → Prop
    | nil (p : Nat) (tab : List (Val × Nat)) (refs : List (Option Val)) :
        RtRL wcfg cfg version ac h [] [] p tab tab refs refs
    | cons (v : Val) (r : RSpec) (vs : List Val) (rs : List RSpec) (p : Nat)
        (t0 t1 t2 : List (Val × Nat)) (r0 r1 r2 : List (Option Val)) :
        RtR wcfg cfg version ac h v r p t0 t1 r0 r1 →
        RtRL wcfg cfg version ac h vs rs (p + (r.lay p).length) t1 t2 r1 r2 →
        RtRL wcfg cfg version ac h (v :: vs) (r :: rs) p t0 t2 r0 r2
end

theorem RtRL.length_eq {wcfg : WCfg} {cfg : Cfg} {version : Int} {ac : Bool} {h : Heap}
    {vs : List Val} {rs : List RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)} :
    RtRL wcfg cfg version ac h vs rs p t0 t1 r0 r1 → vs.length = rs.length
  | .nil _ _ _ => rfl
  | .cons _ _ _ _ _ _ _ _ _ _ _ _ hl => by simp [hl.length_eq]

mutual
  theorem rtR_okR (wcfg : WCfg) (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {v : Val} {r : RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)},
      RtR wcfg cfg version ac h v r p t0 t1 r0 r1 →
      ∀ (depth fuel : Nat) (s : RSt) (rest : List Nat), depth + r.hgt ≤ maxDepth → r.need ≤ fuel →
        s.data.drop s.pos = r.ser ++ rest → s.refs = r0 → s.heap.length = p →
        (rObject cfg (fuel + 1) depth).run s = .ok (some (r.root p),
          { s with pos := s.pos + r.ser.length, heap := s.heap ++ r.lay p, refs := r1 })
    | _, _, _, _, _, _, _, .atom v p _ refs hat hlt => fun depth fuel s rest hd hf hs hrefs hp => by
        have e := RSpec.ok_to_okR (atomSpec_ok cfg v hat) refs hlt depth fuel s rest hd hf hs hrefs
        simpa [hp] using e
    | _, _, _, _, _, _, _, .leaf _ _ _ p _ refs _ _ hs hlt => fun depth fuel s rest hd hf hs' hrefs hp => by
        have e := RSpec.ok_to_okR hs.R refs hlt depth fuel s rest hd hf hs' hrefs
        simpa [hp] using e
    | _, _, _, _, _, _, _, .emptyTupFirst p _ refs _ _ _ => fun depth fuel s rest hd hf hs hrefs hp => by
        have e := emptyTupleRefSpec_okR cfg version refs depth fuel s rest hd hf hs hrefs
        simpa [hp] using e
    | _, _, _, _, _, _, _, .intRefFirst _ x p _ refs _ hl _ _ _ => intRefSpec_okR cfg x hl refs p
    | _, _, _, _, _, _, _, .bytesRefFirst _ b p _ refs _ _ hl _ _ _ => bytesRefSpec_okR cfg b hl refs p
    | _, _, _, _, _, _, _, .floatRefFirst _ x p _ refs _ _ _ _ => floatRefSpec_okR cfg x refs p
    | _, _, _, _, _, _, _, .strRefFirst _ s p _ refs _ _ hl hc _ _ _ _ => strRefSpec_okR cfg s hl hc refs p
    | _, _, _, _, _, _, _, .slice _ _ _ _ c0 c1 c2 p _ _ _ _ r0 r1 r2 r3 _ _ _ d0 d1 d2 =>
        sliceGenSpec_okR cfg false c0 c1 c2 p r0 r1 r2 r3 (by intro h; cases h)
          (rtR_okR wcfg cfg version ac h d0) (rtR_okR wcfg cfg version ac h d1) (rtR_okR wcfg cfg version ac h d2)
    | _, _, _, _, _, _, _, .sliceRef _ _ _ _ c0 c1 c2 p _ _ _ _ r0 r1 r2 r3 _ _ _ _ _ hlt d0 d1 d2 =>
        sliceGenSpec_okR cfg true c0 c1 c2 p r0 r1 r2 r3 (fun _ => hlt)
          (rtR_okR wcfg cfg version ac h d0) (rtR_okR wcfg cfg version ac h d1) (rtR_okR wcfg cfg version ac h d2)
    | _, _, _, _, _, _, _, .set _ xs p _ refs _ hat _ hn hsort hs1 he1 _ hlt => fun depth fuel st rest hd hf hs hrefs hp => by
        have e := RSpec.ok_to_okR (setSpec_ok cfg hs1 he1 xs hat hsort hn) refs hlt depth fuel st rest hd hf hs hrefs
        simpa [hp] using e
    | _, _, _, _, _, _, _, .setRef _ xs p _ refs _ hat _ hn hsort hs1 he1 _ _ _ hlt =>
        setRefSpec_okR cfg xs hs1 he1 hat hsort hn refs hlt p
    | _, _, _, _, _, _, _, .fset _ xs p _ refs _ hne hat _ hn hsort hs1 he1 _ hlt => fun depth fuel st rest hd hf hs hrefs hp => by
        have e := RSpec.ok_to_okR (fsetSpec_ok cfg hs1 he1 xs hne hat hsort hn) refs hlt depth fuel st rest hd hf hs hrefs
        simpa [hp] using e
    | _, _, _, _, _, _, _, .fsetRef _ xs p _ refs _ hne hat _ hn hsort hs1 he1 _ _ _ hlt =>
        fsetRefSpec_okR cfg xs hs1 he1 hne hat hsort hn refs hlt p
    | _, _, _, _, _, _, _, .fsetEmpty _ p _ refs _ _ hlt =>
        fsetEmptySpec_okR cfg false refs hlt p
    | _, _, _, _, _, _, _, .fsetEmptyRef _ p _ refs _ _ _ _ hlt =>
        fsetEmptySpec_okR cfg true refs hlt p
    | _, _, _, _, _, _, _, .fdict _ kds _ rs ivs p _ _ r0 r1 _ _ _ _ hpok hgood hnd hhs hhe =>
        fdictGenSpec_okR cfg version false p kds rs r0 r1 ivs (by intro h; cases h) hpok hgood hhs hhe hnd
    | _, _, _, _, _, _, _, .fdictRef _ kds _ rs ivs p _ _ r0 r1 _ _ _ _ _ hlt _ hpok hgood hnd hhs hhe =>
        fdictGenSpec_okR cfg version true p kds rs r0 r1 ivs (fun _ => hlt) hpok hgood hhs hhe hnd
    | _, _, _, _, _, _, _, .code _ n1 n2 n3 n4 n5 n6 _ _ _ _ _ _ _ _ _ _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 p _ _ r0 r1
        _ _ hallow _ r1' r2' r3' r4' r5' r6' hl hnc =>
        codeGenSpec_okR cfg hallow false n1 n2 n3 n4 n5 n6 r1' r2' r3' r4' r5' r6' c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 p r0 r1
          (by intro h; cases h) (rtRL_okR wcfg cfg version ac h hl) hnc
    | _, _, _, _, _, _, _, .codeRef _ n1 n2 n3 n4 n5 n6 _ _ _ _ _ _ _ _ _ _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 p _ _ r0 r1
        _ _ hallow _ _ _ hlt r1' r2' r3' r4' r5' r6' hl hnc =>
        codeGenSpec_okR cfg hallow true n1 n2 n3 n4 n5 n6 r1' r2' r3' r4' r5' r6' c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 p r0 r1
          (fun _ => hlt) (rtRL_okR wcfg cfg version ac h hl) hnc
    | _, _, _, _, _, _, _, .backref _ v' idx p _ refs _ _ _ hlt h2 hget _ => fun depth fuel s rest hd hf hs hrefs hp => by
        have e := backrefSpec_okR cfg idx v' refs hlt h2 hget depth fuel s rest hd hf hs hrefs
        simpa [hp] using e
    | _, _, _, _, _, _, _, .tupS _ _ rs p _ _ r0 r1 _ _ hl h1 _ h2 h3 =>
        tupleSSpec_okR cfg p rs r0 r1 (rtRL_okR wcfg cfg version ac h hl) h1 h2 h3
    | _, _, _, _, _, _, _, .tupL _ _ rs p _ _ r0 r1 _ _ hl h1 _ h2 h3 =>
        tupleLSpec_okR cfg p rs r0 r1 (rtRL_okR wcfg cfg version ac h hl) h1 h2 h3
    | _, _, _, _, _, _, _, .lst _ _ rs p _ _ r0 r1 _ _ hl h2 h3 =>
        listSpec_okR cfg p rs r0 r1 (rtRL_okR wcfg cfg version ac h hl) h2 h3
    | _, _, _, _, _, _, _, .dictMS _ kds _ rs ivs p _ _ r0 r1 _ _ _ hpok hgood hnd hhs hhe =>
        dictMSSpec_okR cfg version p kds rs r0 r1 ivs hpok hgood hhs hhe hnd
    | _, _, _, _, _, _, _, .tupSRef _ _ rs p _ _ r0 r1 _ _ _ _ hl h1 _ h2 h3 =>
        tupleSRefSpec_okR cfg p rs r0 r1 (rtRL_okR wcfg cfg version ac h hl) h1 h2 h3
    | _, _, _, _, _, _, _, .tupLRef _ _ rs p _ _ r0 r1 _ _ _ _ hl h1 _ h2 h3 =>
        tupleLRefSpec_okR cfg p rs r0 r1 (rtRL_okR wcfg cfg version ac h hl) h1 h2 h3
    | _, _, _, _, _, _, _, .lstRef _ _ rs p _ _ r0 r1 _ _ _ _ hl h2 h3 =>
        listRefSpec_okR cfg p rs r0 r1 (rtRL_okR wcfg cfg version ac h hl) h2 h3
    | _, _, _, _, _, _, _, .dictMSRef _ kds _ rs ivs p _ _ r0 r1 _ _ _ _ _ hpok hgood hnd hhs hhe =>
        dictMSRefSpec_okR cfg version p kds rs r0 r1 ivs hpok hgood hhs hhe hnd

  theorem rtRL_okR (wcfg : WCfg) (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {vs : List Val} {rs : List RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)},
      RtRL wcfg cfg version ac h vs rs p t0 t1 r0 r1 → OkRL cfg rs p r0 r1
    | _, _, _, _, _, _, _, .nil p _ refs => .nil p refs
    | _, _, _, _, _, _, _, .cons _ _ _ _ _ _ _ _ _ _ _ hv hl =>
        .cons _ _ _ _ _ _ (rtR_okR wcfg cfg version ac h hv) (rtRL_okR wcfg cfg version ac h hl)
end

theorem needSeq_of_wf (rs : List RSpec) (hw : ∀ r ∈ rs, r.wf) :
    needSeq rs ≤ 2 * (sersAll rs).length + 2 := by
  induction rs with
  | nil => simp [needSeq, sersAll]
  | cons r rs ih =>
    have h1 := hw r (by simp)
    have h2 := ih (fun x hx => hw x (by simp [hx]))
    simp [needSeq, sersAll, RSpec.wf] at h1 h2 ⊢; omega

mutual
  theorem rtR_wf (wcfg : WCfg) (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {v : Val} {r : RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)},
      RtR wcfg cfg version ac h v r p t0 t1 r0 r1 → r.wf
    | _, _, _, _, _, _, _, .atom _ _ _ _ _ _ => ⟨by simp [atomSpec], by simp [atomSpec]⟩
    | _, _, _, _, _, _, _, .leaf _ _ _ _ _ _ _ _ hs _ => hs.wf
    | _, _, _, _, _, _, _, .emptyTupFirst _ _ _ _ _ _ => by
        by_cases hv : 4 ≤ version <;> simp [RSpec.wf, emptyTupleRefSpec, hv, longLE]
    | _, _, _, _, _, _, _, .intRefFirst _ x _ _ _ _ _ _ _ _ => by
        have := intBytes_ne x 128; simp only [RSpec.wf, intRefSpec]; omega
    | _, _, _, _, _, _, _, .bytesRefFirst _ b _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, bytesRefSpec, longLE]
    | _, _, _, _, _, _, _, .floatRefFirst _ x _ _ _ _ _ _ _ => by
        simp [RSpec.wf, floatRefSpec, leBytes8]
    | _, _, _, _, _, _, _, .strRefFirst _ s _ _ _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, strRefSpec]
    | _, _, _, _, _, _, _, .slice _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ d0 d1 d2 => by
        have h0 := rtR_wf wcfg cfg version ac h d0
        have h1 := rtR_wf wcfg cfg version ac h d1
        have h2 := rtR_wf wcfg cfg version ac h d2
        simp [RSpec.wf, sliceGenSpec] at h0 h1 h2 ⊢; omega
    | _, _, _, _, _, _, _, .sliceRef _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ d0 d1 d2 => by
        have h0 := rtR_wf wcfg cfg version ac h d0
        have h1 := rtR_wf wcfg cfg version ac h d1
        have h2 := rtR_wf wcfg cfg version ac h d2
        simp [RSpec.wf, sliceGenSpec] at h0 h1 h2 ⊢; omega
    | _, _, _, _, _, _, _, .set _ xs _ _ _ _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, setSpec, longLE]; omega
    | _, _, _, _, _, _, _, .setRef _ xs _ _ _ _ _ _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, setRefSpec, setSpec, longLE]; omega
    | _, _, _, _, _, _, _, .fset _ xs _ _ _ _ _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, fsetSpec, longLE]; omega
    | _, _, _, _, _, _, _, .fsetRef _ xs _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, fsetRefSpec, fsetSpec, longLE]; omega
    | _, _, _, _, _, _, _, .fsetEmpty _ _ _ _ _ _ _ => by
        simp [RSpec.wf, fsetEmptySpec, longLE]
    | _, _, _, _, _, _, _, .fsetEmptyRef _ _ _ _ _ _ _ _ _ => by
        simp [RSpec.wf, fsetEmptySpec, longLE]
    | _, _, _, _, _, _, _, .fdict _ _ _ _ ivs _ _ _ _ _ _ _ _ hl _ _ _ _ _ => by
        have hw := needSeq_of_wf ivs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, fdictGenSpec]; omega
    | _, _, _, _, _, _, _, .fdictRef _ _ _ _ ivs _ _ _ _ _ _ _ _ _ _ _ hl _ _ _ _ _ => by
        have hw := needSeq_of_wf ivs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, fdictGenSpec]; omega
    | _, _, _, _, _, _, _, .code _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 _ _ _ _ _
        _ _ _ _ _ _ _ _ _ _ hl _ => by
        have hall := rtRL_wf wcfg cfg version ac h hl
        have h0 := hall c0 (by simp); have h1 := hall c1 (by simp)
        have h2 := hall c2 (by simp); have h3 := hall c3 (by simp)
        have h4 := hall c4 (by simp); have h5 := hall c5 (by simp)
        have h6 := hall c6 (by simp); have h7 := hall c7 (by simp)
        have h8 := hall c8 (by simp); have h9 := hall c9 (by simp)
        simp only [RSpec.wf, codeGenSpec, codeSpec, longLE, List.tail_cons, List.length_cons, List.length_append, List.length_nil] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 ⊢
        omega
    | _, _, _, _, _, _, _, .codeRef _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 _ _ _ _ _
        _ _ _ _ _ _ _ _ _ _ _ _ _ hl _ => by
        have hall := rtRL_wf wcfg cfg version ac h hl
        have h0 := hall c0 (by simp); have h1 := hall c1 (by simp)
        have h2 := hall c2 (by simp); have h3 := hall c3 (by simp)
        have h4 := hall c4 (by simp); have h5 := hall c5 (by simp)
        have h6 := hall c6 (by simp); have h7 := hall c7 (by simp)
        have h8 := hall c8 (by simp); have h9 := hall c9 (by simp)
        simp only [RSpec.wf, codeGenSpec, codeSpec, longLE, List.tail_cons, List.length_cons, List.length_append, List.length_nil] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 ⊢
        omega
    | _, _, _, _, _, _, _, .backref _ _ _ _ _ _ _ _ _ _ _ _ _ => by simp [RSpec.wf, backrefSpec, longLE]
    | _, _, _, _, _, _, _, .tupS _ _ rs _ _ _ _ _ _ _ hl _ _ _ _ => by
        have hw := needSeq_of_wf rs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, tupleSSpec]; omega
    | _, _, _, _, _, _, _, .tupL _ _ rs _ _ _ _ _ _ _ hl _ _ _ _ => by
        have hw := needSeq_of_wf rs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, tupleLSpec, longLE]; omega
    | _, _, _, _, _, _, _, .lst _ _ rs _ _ _ _ _ _ _ hl _ _ => by
        have hw := needSeq_of_wf rs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, listSpec, longLE]; omega
    | _, _, _, _, _, _, _, .dictMS _ _ _ _ ivs _ _ _ _ _ _ _ hl _ _ _ _ _ => by
        have hw := needSeq_of_wf ivs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, dictMSSpec]; omega
    | _, _, _, _, _, _, _, .tupSRef _ _ rs _ _ _ _ _ _ _ _ _ hl _ _ _ _ => by
        have hw := needSeq_of_wf rs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, tupleSRefSpec]; omega
    | _, _, _, _, _, _, _, .tupLRef _ _ rs _ _ _ _ _ _ _ _ _ hl _ _ _ _ => by
        have hw := needSeq_of_wf rs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, tupleLRefSpec, longLE]; omega
    | _, _, _, _, _, _, _, .lstRef _ _ rs _ _ _ _ _ _ _ _ _ hl _ _ => by
        have hw := needSeq_of_wf rs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, listRefSpec, longLE]; omega
    | _, _, _, _, _, _, _, .dictMSRef _ _ _ _ ivs _ _ _ _ _ _ _ _ _ hl _ _ _ _ _ => by
        have hw := needSeq_of_wf ivs (rtRL_wf wcfg cfg version ac h hl); simp [RSpec.wf, dictMSRefSpec]; omega

  theorem rtRL_wf (wcfg : WCfg) (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
      ∀ {vs : List Val} {rs : List RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)},
      RtRL wcfg cfg version ac h vs rs p t0 t1 r0 r1 → ∀ r ∈ rs, r.wf
    | _, _, _, _, _, _, _, .nil _ _ _ => by simp
    | _, _, _, _, _, _, _, .cons _ _ _ _ _ _ _ _ _ _ _ hv hl => by
        have h1 := rtR_wf wcfg cfg version ac h hv
        have h2 := rtRL_wf wcfg cfg version ac h hl
        intro r hr
        rcases List.mem_cons.mp hr with rfl | hr'
        · exact h1
        · exact h2 r hr'
end

set_option maxHeartbeats 800000 in
set_option maxRecDepth 2000 in
mutual
  theorem rtR_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
      (hv3 : 3 ≤ version) (cfg : Cfg) :
      ∀ {v : Val} {r : RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)},
      RtR wcfg cfg version ac h v r p t0 t1 r0 r1 →
      ∀ (fuel depth cstack : Nat),
        depth + r.hgt ≤ maxDepth → cstack + r.hgt ≤ wcfg.stack → 2 * r.hgt ≤ fuel →
        WritesR (wObject wcfg h version ac (fuel + 1) depth cstack false (some v)) t0 t1 r.ser
    | _, _, _, _, _, _, _, .atom v _ tab _ hat _, fuel, depth, cstack, hd, hc, _ => by
        obtain ⟨by_, hb, _⟩ := hat
        simp only [atomSpec] at hd hc ⊢
        exact ((wObject_atom_writes wcfg h version ac fuel depth cstack hd hc false (some v) by_ hb).toR tab).congr (by simp [aByte, hb])
    | _, _, _, _, _, _, _, .leaf a o r _ tab _ hg hu hs _, fuel, depth, cstack, hd, hc, hf => by
        have h1 := hs.hgt
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by show objInterned (h.get a) = false; rw [hg]; exact hs.noint) (by omega) (by omega) tab tab _ ?_
        exact (hs.WS wcfg h ac (g + 1) (depth + 1) (cstack + 1) a hg).toR tab
    | _, _, _, _, _, _, _, .emptyTupFirst _ tab _ hu hmiss hlen, fuel, depth, cstack, hd, hc, hf => by
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by by_cases hv : 4 ≤ version <;> simp [emptyTupleRefSpec, hv] at hf <;> omega⟩
        have hd1 : depth + 1 ≤ maxDepth := by by_cases hv : 4 ≤ version <;> simp [emptyTupleRefSpec, hv] at hd <;> omega
        have hc1 : cstack + 1 ≤ wcfg.stack := by by_cases hv : 4 ≤ version <;> simp [emptyTupleRefSpec, hv] at hc <;> omega
        exact wObject_emptyTuple_first_writesR wcfg h version ac tab hv3 hu hmiss hlen (g + 1) depth cstack hd1 hc1
    | _, _, _, _, _, _, _, .intRefFirst a x _ tab _ hg hl hu hmiss hlen, fuel, depth, cstack, hd, hc, hf => by
        simp only [intRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        exact wObject_intRef_first_writesR wcfg h version ac tab a x hg hl hv3 hu hmiss hlen (g + 1) depth cstack hd hc
    | _, _, _, _, _, _, _, .bytesRefFirst a b _ tab _ hg hb hl hu hmiss hlen, fuel, depth, cstack, hd, hc, hf => by
        simp only [bytesRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        exact wObject_bytesRef_first_writesR wcfg h version ac tab a b hg hb hl hv3 hu hmiss hlen (g + 1) depth cstack hd hc
    | _, _, _, _, _, _, _, .floatRefFirst a x _ tab _ hg hu hmiss hlen, fuel, depth, cstack, hd, hc, hf => by
        simp only [floatRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        exact wObject_floatRef_first_writesR wcfg h version ac tab a x hg hv3 hu hmiss hlen (g + 1) depth cstack hd hc
    | _, _, _, _, _, _, _, .strRefFirst a s _ tab _ hg ha hl _ hv4 hu hmiss hlen, fuel, depth, cstack, hd, hc, hf => by
        simp only [strRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        exact wObject_strRef_first_writesR wcfg h version ac tab a s hg ha hl hv4 hu hmiss hlen (g + 1) depth cstack hd hc
    | _, _, _, _, _, _, _, .slice a _ _ _ c0 c1 c2 _ t0 _ _ t3 _ _ _ _ hg hv5 hu d0 d1 d2, fuel, depth, cstack, hd, hc, hf => by
        simp only [sliceGenSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have w0 := rtR_writes wcfg h version ac hv3 cfg d0 g (depth + 1) (cstack + 1) (by omega) (by omega) (by omega)
        have w1 := rtR_writes wcfg h version ac hv3 cfg d1 g (depth + 1) (cstack + 1) (by omega) (by omega) (by omega)
        have w2 := rtR_writes wcfg h version ac hv3 cfg d2 g (depth + 1) (cstack + 1) (by omega) (by omega) (by omega)
        have hcomp : WritesR (wComplete wcfg false version (.ref a)) t3 t3 [] := by
          intro st htab; unfold wComplete; have hv3' : ¬ (version < 3) := by omega
          simp [htab, hv3', hu]; exact ⟨st, rfl, by simp, htab⟩
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t3 _ ?_
        rw [wComplexObject]; simp only [hg, show ¬ (version < 5) by omega, ite_false]
        exact (((wByte_writes (58 + 0)).toR t0).seq (w0.seq (w1.seq (w2.seq hcomp)))).congr (by simp [List.append_assoc])
    | _, _, _, _, _, _, _, .sliceRef a _ _ _ c0 c1 c2 _ t0 _ _ t3 _ _ _ _ hg hv5 hu hmiss hlen _ d0 d1 d2, fuel, depth, cstack, hd, hc, hf => by
        simp only [sliceGenSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have w0 := rtR_writes wcfg h version ac hv3 cfg d0 g (depth + 1) (cstack + 1) (by omega) (by omega) (by omega)
        have w1 := rtR_writes wcfg h version ac hv3 cfg d1 g (depth + 1) (cstack + 1) (by omega) (by omega) (by omega)
        have w2 := rtR_writes wcfg h version ac hv3 cfg d2 g (depth + 1) (cstack + 1) (by omega) (by omega) (by omega)
        have hcomp := wComplete_writesR wcfg version (.ref a) t3 hv3 hu
        refine wObject_node_first_incomplete_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 _ hmiss hlen
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg, show ¬ (version < 5) by omega, ite_false]
        exact (((wByte_writes (58 + 0x80)).toR _).seq (w0.seq (w1.seq (w2.seq hcomp)))).congr (by simp [List.append_assoc])
    | _, _, _, _, _, _, _, .set a xs _ tab _ hg hat hau hn hsort _ _ hu _, fuel, depth, cstack, hd, hc, hf => by
        simp only [setSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 4 := ⟨fuel - 4, by omega⟩
        refine wObject_node_writesR wcfg h version ac (g + 4) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) tab tab _ ?_
        exact set_node_writesR wcfg h version ac a xs 0 tab hg hat hau hn hsort g (depth + 1) (cstack + 1) (by omega) (by omega)
    | _, _, _, _, _, _, _, .setRef a xs _ tab _ hg hat hau hn hsort _ _ hu hmiss hlen _, fuel, depth, cstack, hd, hc, hf => by
        simp only [setRefSpec, setSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 4 := ⟨fuel - 4, by omega⟩
        refine wObject_node_first_writesR wcfg h version ac (g + 4) depth cstack a hv3 hu tab _ hmiss hlen
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        exact set_node_writesR wcfg h version ac a xs 0x80 _ hg hat hau hn hsort g (depth + 1) (cstack + 1) (by omega) (by omega)
    | _, _, _, _, _, _, _, .fset a xs _ tab _ hg _ hat hau hn hsort _ _ hu _, fuel, depth, cstack, hd, hc, hf => by
        simp only [fsetSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 4 := ⟨fuel - 4, by omega⟩
        refine wObject_node_writesR wcfg h version ac (g + 4) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) tab tab _ ?_
        exact fset_node_writesR wcfg h version ac a xs 0 tab hg hat hau hn hsort g (depth + 1) (cstack + 1) (by omega) (by omega)
    | _, _, _, _, _, _, _, .fsetRef a xs _ tab _ hg _ hat hau hn hsort _ _ hu hmiss hlen _, fuel, depth, cstack, hd, hc, hf => by
        simp only [fsetRefSpec, fsetSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 4 := ⟨fuel - 4, by omega⟩
        refine wObject_node_first_writesR wcfg h version ac (g + 4) depth cstack a hv3 hu tab _ hmiss hlen
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        exact fset_node_writesR wcfg h version ac a xs 0x80 _ hg hat hau hn hsort g (depth + 1) (cstack + 1) (by omega) (by omega)
    | _, _, _, _, _, _, _, .fsetEmpty a _ tab _ hg hu _, fuel, depth, cstack, hd, hc, hf => by
        simp only [fsetEmptySpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) tab tab _ ?_
        rw [wComplexObject]; simp only [hg, List.length_nil]
        refine (((wByte_writes (62 + 0)).toR tab).seq (((wSize_writes 0 (by simp [size32Max])).toR tab).seq (o2 := []) ?_)).congr (by simp)
        intro st htab
        exact ⟨st, by simp [sortKeys]; rfl, by simp, htab⟩
    | _, _, _, _, _, _, _, .fsetEmptyRef a _ tab _ hg hu hmiss hlen _, fuel, depth, cstack, hd, hc, hf => by
        simp only [fsetEmptySpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        refine wObject_node_first_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu tab _ hmiss hlen
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg, List.length_nil]
        refine (((wByte_writes (62 + 0x80)).toR _).seq (((wSize_writes 0 (by simp [size32Max])).toR _).seq (o2 := []) ?_)).congr (by simp)
        intro st htab
        exact ⟨st, by simp [sortKeys]; rfl, by simp, htab⟩
    | _, _, _, _, _, _, _, .fdict a _ flat _ ivs _ t0 t1 _ _ hg hv6 hu hl hpok _ _ _ _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge ivs
        simp only [fdictGenSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        have hnull : WritesR (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false none) t1 t1 [48] :=
          (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).toR t1
        have hcomp : WritesR (wComplete wcfg false version (.ref a)) t1 t1 [] := by
          intro st htab; unfold wComplete; have hv3' : ¬ (version < 3) := by omega
          simp [htab, hv3', hu]; exact ⟨st, rfl, by simp, htab⟩
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t1 _ ?_
        rw [wComplexObject]; simp only [hg, show ¬ (version < 6) by omega, ite_false]
        have hflat : ((pairsFlat flat).forM fun (kx : Val × Val) => do
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.1)
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.2)) =
            (flat.map some).forM (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) := by
          have heven : flat.length % 2 = 0 := by rw [hl.length_eq]; exact hpok.even_len
          exact pairs_forM_eq _ flat heven
        rw [hflat]
        exact (((wByte_writes (125 + 0)).toR t0).seq (hit.seq (hnull.seq hcomp))).congr (by simp)
    | _, _, _, _, _, _, _, .fdictRef a _ flat _ ivs _ t0 t1 _ _ hg hv6 hu hmiss hlen _ hl hpok _ _ _ _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge ivs
        simp only [fdictGenSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        have hnull : WritesR (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false none) t1 t1 [48] :=
          (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).toR t1
        have hcomp := wComplete_writesR wcfg version (.ref a) t1 hv3 hu
        refine wObject_node_first_incomplete_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 _ hmiss hlen
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg, show ¬ (version < 6) by omega, ite_false]
        have hflat : ((pairsFlat flat).forM fun (kx : Val × Val) => do
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.1)
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.2)) =
            (flat.map some).forM (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) := by
          have heven : flat.length % 2 = 0 := by rw [hl.length_eq]; exact hpok.even_len
          exact pairs_forM_eq _ flat heven
        rw [hflat]
        exact (((wByte_writes (125 + 0x80)).toR _).seq (hit.seq (hnull.seq hcomp))).congr (by simp)
    | _, _, _, _, _, _, _, .code a n1 n2 n3 n4 n5 n6 _ _ _ _ _ _ _ _ _ _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 _ t0 t1 _ _
        hg hac _ hu _ _ _ _ _ _ hl _, fuel, depth, cstack, hd, hc, hf => by
        rcases hl with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d0, hl1⟩
        rcases hl1 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d1, hl2⟩
        rcases hl2 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d2, hl3⟩
        rcases hl3 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d3, hl4⟩
        rcases hl4 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d4, hl5⟩
        rcases hl5 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d5, hl6⟩
        rcases hl6 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d6, hl7⟩
        rcases hl7 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d7, hl8⟩
        rcases hl8 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d8, hl9⟩
        rcases hl9 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d9, hl10⟩
        cases hl10
        have hs := hgtSeq_ge [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9]
        simp only [codeGenSpec, codeSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have w0 := rtR_writes wcfg h version ac hv3 cfg d0 g (depth + 1) (cstack + 1) (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega)
        have w1 := rtR_writes wcfg h version ac hv3 cfg d1 g (depth + 1) (cstack + 1) (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega)
        have w2 := rtR_writes wcfg h version ac hv3 cfg d2 g (depth + 1) (cstack + 1) (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega)
        have w3 := rtR_writes wcfg h version ac hv3 cfg d3 g (depth + 1) (cstack + 1) (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega)
        have w4 := rtR_writes wcfg h version ac hv3 cfg d4 g (depth + 1) (cstack + 1) (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega)
        have w5 := rtR_writes wcfg h version ac hv3 cfg d5 g (depth + 1) (cstack + 1) (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega)
        have w6 := rtR_writes wcfg h version ac hv3 cfg d6 g (depth + 1) (cstack + 1) (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega)
        have w7 := rtR_writes wcfg h version ac hv3 cfg d7 g (depth + 1) (cstack + 1) (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega)
        have w8 := rtR_writes wcfg h version ac hv3 cfg d8 g (depth + 1) (cstack + 1) (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega)
        have w9 := rtR_writes wcfg h version ac hv3 cfg d9 g (depth + 1) (cstack + 1) (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega)
        have hcomp : WritesR (wComplete wcfg false version (.ref a)) t1 t1 [] := by
          intro st htab; unfold wComplete; have hv3' : ¬ (version < 3) := by omega
          simp [htab, hv3', hu]; exact ⟨st, rfl, by simp, htab⟩
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t1 _ ?_
        subst hac
        rw [wComplexObject]; simp only [hg, Bool.not_true, Bool.false_eq_true, ite_false]
        have k0 := w9.seq hcomp
        have k1 := w8.seq k0
        have k2 := ((wLong_writes n6).toR _).seq k1
        have k3 := w7.seq k2
        have k4 := w6.seq k3
        have k5 := w5.seq k4
        have k6 := w4.seq k5
        have k7 := w3.seq k6
        have k8 := w2.seq k7
        have k9 := w1.seq k8
        have k10 := w0.seq k9
        have k11 := ((wLong_writes n5).toR t0).seq k10
        have k12 := ((wLong_writes n4).toR t0).seq k11
        have k13 := ((wLong_writes n3).toR t0).seq k12
        have k14 := ((wLong_writes n2).toR t0).seq k13
        have k15 := ((wLong_writes n1).toR t0).seq k14
        have k16 := ((wByte_writes (99 + 0)).toR t0).seq k15
        exact k16.congr (by simp [List.append_assoc])
    | _, _, _, _, _, _, _, .codeRef a n1 n2 n3 n4 n5 n6 _ _ _ _ _ _ _ _ _ _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 _ t0 t1 _ _
        hg hac _ hu hmiss hlen _ _ _ _ _ _ _ hl _, fuel, depth, cstack, hd, hc, hf => by
        rcases hl with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d0, hl1⟩
        rcases hl1 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d1, hl2⟩
        rcases hl2 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d2, hl3⟩
        rcases hl3 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d3, hl4⟩
        rcases hl4 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d4, hl5⟩
        rcases hl5 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d5, hl6⟩
        rcases hl6 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d6, hl7⟩
        rcases hl7 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d7, hl8⟩
        rcases hl8 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d8, hl9⟩
        rcases hl9 with _ | ⟨_, _, _, _, _, _, _, _, _, _, _, d9, hl10⟩
        cases hl10
        have hs := hgtSeq_ge [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9]
        simp only [codeGenSpec, codeSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have w0 := rtR_writes wcfg h version ac hv3 cfg d0 g (depth + 1) (cstack + 1) (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega)
        have w1 := rtR_writes wcfg h version ac hv3 cfg d1 g (depth + 1) (cstack + 1) (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega)
        have w2 := rtR_writes wcfg h version ac hv3 cfg d2 g (depth + 1) (cstack + 1) (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega)
        have w3 := rtR_writes wcfg h version ac hv3 cfg d3 g (depth + 1) (cstack + 1) (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega)
        have w4 := rtR_writes wcfg h version ac hv3 cfg d4 g (depth + 1) (cstack + 1) (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega)
        have w5 := rtR_writes wcfg h version ac hv3 cfg d5 g (depth + 1) (cstack + 1) (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega)
        have w6 := rtR_writes wcfg h version ac hv3 cfg d6 g (depth + 1) (cstack + 1) (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega)
        have w7 := rtR_writes wcfg h version ac hv3 cfg d7 g (depth + 1) (cstack + 1) (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega)
        have w8 := rtR_writes wcfg h version ac hv3 cfg d8 g (depth + 1) (cstack + 1) (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega)
        have w9 := rtR_writes wcfg h version ac hv3 cfg d9 g (depth + 1) (cstack + 1) (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega)
        have hcomp := wComplete_writesR wcfg version (.ref a) t1 hv3 hu
        refine wObject_node_first_incomplete_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 _ hmiss hlen
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        subst hac
        rw [wComplexObject]; simp only [hg, Bool.not_true, Bool.false_eq_true, ite_false]
        have k0 := w9.seq hcomp
        have k1 := w8.seq k0
        have k2 := ((wLong_writes n6).toR _).seq k1
        have k3 := w7.seq k2
        have k4 := w6.seq k3
        have k5 := w5.seq k4
        have k6 := w4.seq k5
        have k7 := w3.seq k6
        have k8 := w2.seq k7
        have k9 := w1.seq k8
        have k10 := w0.seq k9
        have k11 := ((wLong_writes n5).toR _).seq k10
        have k12 := ((wLong_writes n4).toR _).seq k11
        have k13 := ((wLong_writes n3).toR _).seq k12
        have k14 := ((wLong_writes n2).toR _).seq k13
        have k15 := ((wLong_writes n1).toR _).seq k14
        have k16 := ((wByte_writes (99 + 0x80)).toR _).seq k15
        exact k16.congr (by simp [List.append_assoc])
    | _, _, _, _, _, _, _, .backref v v' idx _ tab _ hu hhit hidx _ _ _ hna, fuel, depth, cstack, hd, hc, _ => by
        simp only [backrefSpec] at hd hc ⊢
        exact wObject_backref_writesR wcfg h version ac tab v idx v' hv3 hu hhit hidx hna fuel depth cstack hd hc
    | _, _, _, _, _, _, _, .tupS a vs rs _ t0 t1 _ _ hg hu hl _ hv h2 _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [tupleSSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t1 _ ?_
        rw [wComplexObject]; simp only [hg, hlen, List.length_map]
        have hnn : rs.length % 256 = rs.length := Nat.mod_eq_of_lt h2
        have hv' : version ≥ 4 ∧ rs.length < 256 := ⟨hv, h2⟩
        simp only [hv', decide_true, Bool.and_true, ite_true]
        exact (((wByte_writes (41 + 0)).toR t0).seq (((wByte_writes rs.length).toR t0).seq hit)).congr (by simp [hnn])
    | _, _, _, _, _, _, _, .tupL a vs rs _ t0 t1 _ _ hg hu hl _ hv hz _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [tupleLSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t1 _ ?_
        rw [wComplexObject]; simp only [hg, hlen, List.length_map]
        have hv' : ¬ (decide (version ≥ 4) && decide (rs.length < 256)) = true := by simpa using hv
        simp only [hv']
        exact (((wByte_writes (40 + 0)).toR t0).seq (((wSize_writes rs.length hz).toR t0).seq hit)).congr (by simp)
    | _, _, _, _, _, _, _, .lst a vs rs _ t0 t1 _ _ hg hu hl hz _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [listSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t1 _ ?_
        rw [wComplexObject]; simp only [hg, hlen, List.length_map]
        exact (((wByte_writes (91 + 0)).toR t0).seq (((wSize_writes rs.length hz).toR t0).seq hit)).congr (by simp)
    | _, _, _, _, _, _, _, .dictMS a kds flat rs ivs _ t0 t1 _ _ hg hu hl hpok _ _ _ _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge ivs
        simp only [dictMSSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        have hnull : WritesR (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false none) t1 t1 [48] :=
          (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).toR t1
        refine wObject_node_writesR wcfg h version ac (g + 2) depth cstack a hu
          (by simp [isInternedStr, hg]) (by omega) (by omega) t0 t1 _ ?_
        rw [wComplexObject]; simp only [hg]
        have hflat : ((pairsFlat flat).forM fun (kx : Val × Val) => do
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.1)
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.2)) =
            (flat.map some).forM (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) := by
          have heven : flat.length % 2 = 0 := by rw [hl.length_eq]; exact hpok.even_len
          exact pairs_forM_eq _ flat heven
        rw [hflat]
        exact (((wByte_writes (123 + 0)).toR t0).seq (hit.seq hnull)).congr (by simp)
    | _, _, _, _, _, _, _, .tupSRef a vs rs _ t0 t1 _ _ hg hu hmiss hlenT hl _ hv h2 _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [tupleSRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_first_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 t1 hmiss hlenT
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg, hlen, List.length_map]
        have hnn : rs.length % 256 = rs.length := Nat.mod_eq_of_lt h2
        have hv' : version ≥ 4 ∧ rs.length < 256 := ⟨hv, h2⟩
        simp only [hv', decide_true, Bool.and_true, ite_true]
        exact (((wByte_writes (41 + 0x80)).toR _).seq (((wByte_writes rs.length).toR _).seq hit)).congr (by simp [hnn])
    | _, _, _, _, _, _, _, .tupLRef a vs rs _ t0 t1 _ _ hg hu hmiss hlenT hl _ hv hz _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [tupleLRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_first_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 t1 hmiss hlenT
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg, hlen, List.length_map]
        have hv' : ¬ (decide (version ≥ 4) && decide (rs.length < 256)) = true := by simpa using hv
        simp only [hv']
        exact (((wByte_writes (40 + 0x80)).toR _).seq (((wSize_writes rs.length hz).toR _).seq hit)).congr (by simp)
    | _, _, _, _, _, _, _, .lstRef a vs rs _ t0 t1 _ _ hg hu hmiss hlenT hl hz _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge rs
        simp only [listRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hlen : vs.length = rs.length := hl.length_eq
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        refine wObject_node_first_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 t1 hmiss hlenT
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg, hlen, List.length_map]
        exact (((wByte_writes (91 + 0x80)).toR _).seq (((wSize_writes rs.length hz).toR _).seq hit)).congr (by simp)
    | _, _, _, _, _, _, _, .dictMSRef a kds flat rs ivs _ t0 t1 _ _ hg hu hmiss hlenT hl hpok _ _ _ _, fuel, depth, cstack, hd, hc, hf => by
        have hs := hgtSeq_ge ivs
        simp only [dictMSRefSpec] at hd hc hf ⊢
        obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
        have hit := rtRL_writes wcfg h version ac hv3 cfg hl g (depth + 1) (cstack + 1)
          (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
        have hnull : WritesR (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false none) t1 t1 [48] :=
          (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).toR t1
        refine wObject_node_first_writesR wcfg h version ac (g + 2) depth cstack a hv3 hu t0 t1 hmiss hlenT
          (by simp [marksIncomplete, hg]) (by omega) (by omega) _ ?_
        rw [wComplexObject]; simp only [hg]
        have hflat : ((pairsFlat flat).forM fun (kx : Val × Val) => do
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.1)
            wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some kx.2)) =
            (flat.map some).forM (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) := by
          have heven : flat.length % 2 = 0 := by rw [hl.length_eq]; exact hpok.even_len
          exact pairs_forM_eq _ flat heven
        rw [hflat]
        exact (((wByte_writes (123 + 0x80)).toR _).seq (hit.seq hnull)).congr (by simp)

  theorem rtRL_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool)
      (hv3 : 3 ≤ version) (cfg : Cfg) :
      ∀ {vs : List Val} {rs : List RSpec} {p : Nat} {t0 t1 : List (Val × Nat)} {r0 r1 : List (Option Val)},
      RtRL wcfg cfg version ac h vs rs p t0 t1 r0 r1 →
      ∀ (fuel depth cstack : Nat),
        (∀ r ∈ rs, depth + r.hgt ≤ maxDepth ∧ cstack + r.hgt ≤ wcfg.stack ∧ 2 * r.hgt ≤ fuel) →
        WritesR ((vs.map some).forM fun x => wObject wcfg h version ac (fuel + 1) depth cstack false x) t0 t1 (sersAll rs)
    | _, _, _, _, _, _, _, .nil _ tab _, _, _, _, _ => WritesR.pure tab
    | _, _, _, _, _, _, _, .cons _ r _ _ _ _ _ _ _ _ _ hv hl, fuel, depth, cstack, hr => by
        obtain ⟨h1, h2, h3⟩ := hr r (by simp)
        have hhead := rtR_writes wcfg h version ac hv3 cfg hv fuel depth cstack h1 h2 h3
        have htail := rtRL_writes wcfg h version ac hv3 cfg hl fuel depth cstack (fun q hq => hr q (by simp [hq]))
        exact (hhead.seq htail).congr (by simp [sersAll])
end

/-- General round-trip property for dicts, lists, and tuples with arbitrary shared singletons/leaves at versions ≥ 3. -/
def SharedSingletonsDictRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (v : Val) (r : RSpec)
    (t1 : List (Val × Nat)) (r1 : List (Option Val)),
    3 ≤ version → RtR wcfg cfg version ac h v r 0 [] t1 [] r1 →
    r.hgt ≤ wcfg.stack → r.hgt ≤ maxDepth →
    dumpsCore wcfg h v version ac = .ok r.ser ∧
    loadsCore cfg r.ser = .ok (r.root 0, r.lay 0)

theorem sharedSingletonsDictRoundTrip_proven : SharedSingletonsDictRoundTrip := by
  intro wcfg cfg h version ac v r t1 r1 hv3 hrt hst hmd
  have hwf := rtR_wf wcfg cfg version ac h hrt
  have hok := rtR_okR wcfg cfg version ac h hrt
  constructor
  · unfold dumpsCore
    have hv3' : version ≥ 3 := hv3
    simp only [hv3', ite_true]
    have hf : 2 * r.hgt ≤ dumpsFuel wcfg - 1 := by unfold dumpsFuel; omega
    have hw := rtR_writes wcfg h version ac hv3 cfg hrt (dumpsFuel wcfg - 1) 0 0 (by omega) (by omega) hf
    obtain ⟨t, ht, hout, _⟩ := hw { table := some [] } rfl
    have hfuel : dumpsFuel wcfg - 1 + 1 = dumpsFuel wcfg := by unfold dumpsFuel; omega
    rw [hfuel] at ht
    simp [ht, hout]
  · unfold loadsCore readObjectCore
    have hf : r.need ≤ loadsFuel r.ser - 1 := by have := hwf.1; unfold loadsFuel; omega
    have e := hok 0 (loadsFuel r.ser - 1) { data := r.ser } [] (by omega) hf (by simp) rfl rfl
    have hfuel : loadsFuel r.ser - 1 + 1 = loadsFuel r.ser := by unfold loadsFuel; omega
    rw [hfuel] at e
    erw [StateT.run_bind, e]
    simp [bind, Except.bind, StateT.run_pure]; rfl

/-! ## CPython 3.15.2 verified version-4 witness with BOTH `()` and small int `1` shared -/

/-- Heap for `{(): None, ((), 100001): True, (True, 100001): False, (1, 100002): None}`. -/
def wHeapEdgeV4 : Heap :=
  [ .dict [(.emptyTuple, .none), (.ref 1, .true), (.ref 3, .false), (.ref 5, .none)],
    .tuple [some .emptyTuple, some (.ref 2)],
    .int 100001,
    .tuple [some .true, some (.ref 4)],
    .int 100001,
    .tuple [some (.ref 6), some (.ref 7)],
    .int 1,
    .int 100002 ]

/-- `marshal.dumps({(): None, ((), int('100001')): True, (True, int('100001')): False, (1, int('100002')): None}, 4)`
in CPython 3.15.2: `()` is registered at ref 0 (`169, 0`) and reused as `114, 0,0,0,0`, while the small int `1`
is registered at ref 1 (`233, 1,0,0,0`). -/
theorem edgeTupDict_v4_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool)
    (huEmpty : wcfg.unique .emptyTuple = false)
    (huOne : wcfg.unique (.ref 6) = false)
    (huOther : ∀ a ∈ ([0, 1, 2, 3, 4, 5, 7] : List Nat), wcfg.unique (.ref a) = true)
    (hst : 3 ≤ wcfg.stack) (hmax : 2 ≤ cfg.maxSlots)
    (hs1 : 3 ≤ cfg.hashStack) (he1 : 3 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapEdgeV4 (.ref 0) 4 ac =
      .ok [123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 41, 2, 84, 105, 161, 134, 1, 0, 70, 41, 2, 233, 1, 0, 0, 0, 105, 162, 134, 1, 0, 78, 48] ∧
    loadsCore cfg [123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 41, 2, 84, 105, 161, 134, 1, 0, 70, 41, 2, 233, 1, 0, 0, 0, 105, 162, 134, 1, 0, 78, 48] =
      .ok (.ref 0, wHeapEdgeV4) := by
  have hi1 := intLeafS cfg 4 100001 (by simp [b15, size32Max])
  have hi2 := intLeafS cfg 4 100002 (by simp [b15, size32Max])
  have h1sz : ((b15 (1 : Int).natAbs).length : Int) ≤ size32Max := by simp [b15, size32Max]
  let k0 := emptyTupleRefSpec 4
  let k1 := tupleSSpec [backrefSpec 0 .emptyTuple, intSpec 100001]
  let k2 := tupleSSpec [atomSpec .true, intSpec 100001]
  let k3 := tupleSSpec [intRefSpec 1, intSpec 100002]
  let ivs : List RSpec := [k0, atomSpec .none, k1, atomSpec .true, k2, atomSpec .false, k3, atomSpec .none]
  let r1 : List (Option Val) := [some .emptyTuple]
  let r2 : List (Option Val) := [some .emptyTuple, some (.ref 6)]
  have hpok : PairsOkR cfg 4
      [.t [], .t [.t [], .o (.int 100001)], .t [.a .true, .o (.int 100001)], .t [.o (.int 1), .o (.int 100002)]]
      [atomSpec .none, atomSpec .true, atomSpec .false, atomSpec .none] 1 [] r2 ivs := by
    refine PairsOkR.cons (.t []) _ k0 (atomSpec .none) _ 1 [] r1 r1 r2 _
      (by simp [k0, emptyTupleRefSpec, keySpec, emptyTupleSpec])
      (by simp [k0, emptyTupleRefSpec, keySpec, emptyTupleSpec])
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using emptyTupleRefSpec_okR cfg 4 [] d f s rem hd hf hs hrefs)
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR (atomSpec_ok cfg .none ⟨_, rfl, by decide⟩) r1 (by decide) d f s rem hd hf hs hrefs) ?_
    refine PairsOkR.cons (.t [.t [], .o (.int 100001)]) _ k1 (atomSpec .true) _ 1 r1 r1 r1 r2 _
      (by simp [k1, backrefSpec, keySpec, tiSpec, objSpec, tupleSSpec, emptyTupleSpec, layAll, rootsAll])
      (by simp [k1, keySpec, tupleSSpec])
      (tupleSSpec_okR cfg 1 [backrefSpec 0 .emptyTuple, intSpec 100001] r1 r1
        (OkRL.cons _ _ 2 r1 r1 r1
          (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using backrefSpec_okR cfg 0 .emptyTuple r1 (by decide) (by decide) rfl d f s rem hd hf hs hrefs)
          (OkRL.cons _ _ 2 r1 r1 r1
            (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR hi1.R r1 (by decide) d f s rem hd hf hs hrefs)
            (OkRL.nil 3 r1)))
        (by simp) (by decide) hmax)
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR (atomSpec_ok cfg .true ⟨_, rfl, by decide⟩) r1 (by decide) d f s rem hd hf hs hrefs) ?_
    refine PairsOkR.cons (.t [.a .true, .o (.int 100001)]) _ k2 (atomSpec .false) _ 3 r1 r1 r1 r2 _
      (by simp [k2, keySpec, tiSpec, objSpec, tupleSSpec, layAll, rootsAll])
      (by simp [k2, keySpec, tupleSSpec])
      (tupleSSpec_okR cfg 3 [atomSpec .true, intSpec 100001] r1 r1
        (OkRL.cons _ _ 4 r1 r1 r1
          (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR (atomSpec_ok cfg .true ⟨_, rfl, by decide⟩) r1 (by decide) d f s rem hd hf hs hrefs)
          (OkRL.cons _ _ 4 r1 r1 r1
            (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR hi1.R r1 (by decide) d f s rem hd hf hs hrefs)
            (OkRL.nil 5 r1)))
        (by simp) (by decide) hmax)
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR (atomSpec_ok cfg .false ⟨_, rfl, by decide⟩) r1 (by decide) d f s rem hd hf hs hrefs) ?_
    refine PairsOkR.cons (.t [.o (.int 1), .o (.int 100002)]) [] k3 (atomSpec .none) [] 5 r1 r2 r2 r2 []
      (by simp [k3, intRefSpec, keySpec, tiSpec, objSpec, tupleSSpec, intSpec, layAll, rootsAll])
      (by simp [k3, keySpec, tupleSSpec])
      (tupleSSpec_okR cfg 5 [intRefSpec 1, intSpec 100002] r1 r2
        (OkRL.cons _ _ 6 r1 r2 r2
          (intRefSpec_okR cfg 1 h1sz r1 6)
          (OkRL.cons _ _ 7 r2 r2 r2
            (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR hi2.R r2 (by decide) d f s rem hd hf hs hrefs)
            (OkRL.nil 8 r2)))
        (by simp) (by decide) hmax)
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR (atomSpec_ok cfg .none ⟨_, rfl, by decide⟩) r2 (by decide) d f s rem hd hf hs hrefs)
      (PairsOkR.nil 8 r2)
  let t1 : List (Val × Nat) := [(.emptyTuple, 0)]
  let t2 : List (Val × Nat) := [(.emptyTuple, 0), (.ref 6, 1)]
  have hrt : RtR wcfg cfg 4 ac wHeapEdgeV4 (.ref 0) (dictMSSpec ivs) 0 [] t2 [] r2 := by
    refine RtR.dictMS 0
      [.t [], .t [.t [], .o (.int 100001)], .t [.a .true, .o (.int 100001)], .t [.o (.int 1), .o (.int 100002)]]
      [.emptyTuple, .none, .ref 1, .true, .ref 3, .false, .ref 5, .none]
      [atomSpec .none, atomSpec .true, atomSpec .false, atomSpec .none] ivs 0 [] t2 [] r2
      rfl (huOther 0 (by simp)) ?_ hpok ?_ ?_ ?_ ?_
    · exact RtRL.cons _ _ _ _ 1 [] t1 t2 [] r1 r2
        (RtR.emptyTupFirst 1 [] [] huEmpty rfl (by decide))
        (RtRL.cons _ _ _ _ 1 t1 t1 t2 r1 r1 r2
          (RtR.atom .none 1 t1 r1 ⟨_, rfl, by decide⟩ (by decide))
          (RtRL.cons _ _ _ _ 1 t1 t1 t2 r1 r1 r2
            (RtR.tupS 1 [.emptyTuple, .ref 2] [backrefSpec 0 .emptyTuple, intSpec 100001] 1 t1 t1 r1 r1 rfl (huOther 1 (by simp))
              (RtRL.cons _ _ _ _ 2 t1 t1 t1 r1 r1 r1
                (RtR.backref .emptyTuple .emptyTuple 0 2 t1 r1 huEmpty rfl (by simp [bit31]) (by decide) (by decide) rfl (by simp))
                (RtRL.cons _ _ _ _ 2 t1 t1 t1 r1 r1 r1
                  (RtR.leaf 2 (.int 100001) _ 2 t1 r1 rfl (huOther 2 (by simp)) hi1 (by decide))
                  (RtRL.nil 3 t1 r1)))
              (by simp) (by decide) (by decide) hmax)
            (RtRL.cons _ _ _ _ 3 t1 t1 t2 r1 r1 r2
              (RtR.atom .true 3 t1 r1 ⟨_, rfl, by decide⟩ (by decide))
              (RtRL.cons _ _ _ _ 3 t1 t1 t2 r1 r1 r2
                (RtR.tupS 3 [.true, .ref 4] [atomSpec .true, intSpec 100001] 3 t1 t1 r1 r1 rfl (huOther 3 (by simp))
                  (RtRL.cons _ _ _ _ 4 t1 t1 t1 r1 r1 r1
                    (RtR.atom .true 4 t1 r1 ⟨_, rfl, by decide⟩ (by decide))
                    (RtRL.cons _ _ _ _ 4 t1 t1 t1 r1 r1 r1
                      (RtR.leaf 4 (.int 100001) _ 4 t1 r1 rfl (huOther 4 (by simp)) hi1 (by decide))
                      (RtRL.nil 5 t1 r1)))
                  (by simp) (by decide) (by decide) hmax)
                (RtRL.cons _ _ _ _ 5 t1 t1 t2 r1 r1 r2
                  (RtR.atom .false 5 t1 r1 ⟨_, rfl, by decide⟩ (by decide))
                  (RtRL.cons _ _ _ _ 5 t1 t2 t2 r1 r2 r2
                    (RtR.tupS 5 [.ref 6, .ref 7] [intRefSpec 1, intSpec 100002] 5 t1 t2 r1 r2 rfl (huOther 5 (by simp))
                      (RtRL.cons _ _ _ _ 6 t1 t2 t2 r1 r2 r2
                        (RtR.intRefFirst 6 1 6 t1 r1 rfl h1sz huOne rfl (by decide))
                        (RtRL.cons _ _ _ _ 7 t2 t2 t2 r2 r2 r2
                          (RtR.leaf 7 (.int 100002) _ 7 t2 r2 rfl (huOther 7 (by simp)) hi2 (by decide))
                          (RtRL.nil 8 t2 r2)))
                      (by simp) (by decide) (by decide) hmax)
                    (RtRL.cons _ _ _ _ 8 t2 t2 t2 r2 r2 r2
                      (RtR.atom .none 8 t2 r2 ⟨_, rfl, by decide⟩ (by decide))
                      (RtRL.nil 8 t2 r2))))))))
    · intro d hd; simp at hd; rcases hd with rfl | rfl | rfl | rfl
      · intro i hi; simp at hi
      · intro i hi; simp at hi; rcases hi with rfl | rfl; trivial; exact Or.inl ⟨_, rfl⟩
      · intro i hi; simp at hi; rcases hi with rfl | rfl; exact Or.inr (Or.inr (Or.inr (Or.inr rfl))); exact Or.inl ⟨_, rfl⟩
      · intro i hi; simp at hi; rcases hi with rfl | rfl; exact Or.inl ⟨_, rfl⟩; exact Or.inl ⟨_, rfl⟩
    · simp [List.pairwise_cons, KDsep2, KDsep, kn, fnum, TSep, TIsep, toKD, fiEq]
    · intro d hd; simp at hd; rcases hd with rfl | rfl | rfl | rfl <;> simp [kdDepth, tisDepth, tiDepth] <;> omega
    · intro d hd; simp at hd; rcases hd with rfl | rfl | rfl | rfl <;> simp [kdDepth, tisDepth, tiDepth] <;> omega
  have h := sharedSingletonsDictRoundTrip_proven wcfg cfg wHeapEdgeV4 4 ac (.ref 0) (dictMSSpec ivs) t2 r2 (by decide) hrt
    (by simpa [ivs, k0, k1, k2, k3, dictMSSpec, hgtSeq, emptyTupleRefSpec, backrefSpec, intRefSpec, atomSpec, tupleSSpec, intSpec] using hst)
    (by simp [ivs, k0, k1, k2, k3, dictMSSpec, hgtSeq, emptyTupleRefSpec, backrefSpec, intRefSpec, atomSpec, tupleSSpec, intSpec, maxDepth])
  have hser : (dictMSSpec ivs).ser =
      [123, 169, 0, 78, 41, 2, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 84, 41, 2, 84, 105, 161, 134, 1, 0, 70, 41, 2, 233, 1, 0, 0, 0, 105, 162, 134, 1, 0, 78, 48] := by
    simp [ivs, k0, k1, k2, k3, dictMSSpec, sersAll, emptyTupleRefSpec, backrefSpec, intRefSpec, atomSpec, tupleSSpec, intSpec, intBytes, fitsLong, longLE, aByte, atomByte]
  have hlay : (dictMSSpec ivs).lay 0 = wHeapEdgeV4 := by
    simp [ivs, k0, k1, k2, k3, dictMSSpec, layAll, rootsAll, pairsFlat, emptyTupleRefSpec, backrefSpec, intRefSpec, atomSpec, tupleSSpec, intSpec, wHeapEdgeV4]
  rw [hser, hlay] at h
  exact h

/-! ## CPython 3.15.2 verified cyclic dict witness (`d = {}; d[()] = d`, version 4) -/

/-- Heap for `d = {}; d[()] = d`. -/
def wHeapCyclicDict : Heap :=
  [ .dict [(.emptyTuple, .ref 0)] ]

/-- `d = {}; d[()] = d; marshal.dumps(d, 4)` in CPython 3.15.2 is `[251, 169, 0, 114, 0, 0, 0, 0, 48]`:
`d` is registered at ref 0 (`251`), `()` at ref 1 (`169, 0`), and the value is `TYPE_REF 0` (`114, 0,0,0,0`). -/
theorem cyclicEmptyTupDict_v4_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool)
    (huDict : wcfg.unique (.ref 0) = false) (huEmpty : wcfg.unique .emptyTuple = false)
    (hst : 2 ≤ wcfg.stack) (hs1 : 2 ≤ cfg.hashStack) (he1 : 2 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapCyclicDict (.ref 0) 4 ac = .ok [251, 169, 0, 114, 0, 0, 0, 0, 48] ∧
    loadsCore cfg [251, 169, 0, 114, 0, 0, 0, 0, 48] = .ok (.ref 0, wHeapCyclicDict) := by
  let ivs : List RSpec := [emptyTupleRefSpec 4, backrefSpec 0 (.ref 0)]
  let r1 : List (Option Val) := [some (.ref 0)]
  let r2 : List (Option Val) := [some (.ref 0), some .emptyTuple]
  let t1 : List (Val × Nat) := [(.ref 0, 0)]
  let t2 : List (Val × Nat) := [(.ref 0, 0), (.emptyTuple, 1)]
  have hpok : PairsOkR cfg 4 [.t []] [backrefSpec 0 (.ref 0)] 1 r1 r2 ivs := by
    refine PairsOkR.cons (.t []) [] (emptyTupleRefSpec 4) (backrefSpec 0 (.ref 0)) [] 1 r1 r2 r2 r2 []
      (by simp [emptyTupleRefSpec, keySpec, emptyTupleSpec])
      (by simp [emptyTupleRefSpec, keySpec, emptyTupleSpec])
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp, r1, r2] using emptyTupleRefSpec_okR cfg 4 r1 d f s rem hd hf hs hrefs)
      (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using backrefSpec_okR cfg 0 (.ref 0) r2 (by decide) (by decide) rfl d f s rem hd hf hs hrefs)
      (PairsOkR.nil 1 r2)
  have hrt : RtR wcfg cfg 4 ac wHeapCyclicDict (.ref 0) (dictMSRefSpec ivs) 0 [] t2 [] r2 := by
    refine RtR.dictMSRef 0 [.t []] [.emptyTuple, .ref 0] [backrefSpec 0 (.ref 0)] ivs 0 [] t2 [] r2
      rfl huDict rfl (by decide) ?_ hpok ?_ ?_ ?_ ?_
    · exact RtRL.cons _ _ _ _ 1 t1 t2 t2 r1 r2 r2
        (RtR.emptyTupFirst 1 t1 r1 huEmpty rfl (by decide))
        (RtRL.cons _ _ _ _ 1 t2 t2 t2 r2 r2 r2
          (RtR.backref (.ref 0) (.ref 0) 0 1 t2 r2 huDict rfl (by simp [bit31]) (by decide) (by decide) rfl (by simp))
          (RtRL.nil 1 t2 r2))
    · intro d hd; simp at hd; subst hd; intro i hi; simp at hi
    · simp
    · intro d hd; simp at hd; subst hd; simp [kdDepth, tisDepth]; omega
    · intro d hd; simp at hd; subst hd; simp [kdDepth, tisDepth]; omega
  have h := sharedSingletonsDictRoundTrip_proven wcfg cfg wHeapCyclicDict 4 ac (.ref 0) (dictMSRefSpec ivs) t2 r2 (by decide) hrt
    (by simpa [ivs, dictMSRefSpec, hgtSeq, emptyTupleRefSpec, backrefSpec] using hst)
    (by simp [ivs, dictMSRefSpec, hgtSeq, emptyTupleRefSpec, backrefSpec, maxDepth])
  have hser : (dictMSRefSpec ivs).ser = [251, 169, 0, 114, 0, 0, 0, 0, 48] := by
    simp [ivs, dictMSRefSpec, sersAll, emptyTupleRefSpec, backrefSpec, longLE]
  have hlay : (dictMSRefSpec ivs).lay 0 = wHeapCyclicDict := by
    simp [ivs, dictMSRefSpec, layAll, rootsAll, pairsFlat, emptyTupleRefSpec, backrefSpec, wHeapCyclicDict]
  rw [hser, hlay] at h
  exact h

/-! ## CPython 3.15.2 verified shared 1-byte `bytes` singleton witness (`{b'a': [b'a', 100001]}`, version 4) -/

/-- Heap for `{b'a': [b'a', 100001]}`. -/
def wHeapBytesDictList : Heap :=
  [ .dict [(.ref 1, .ref 2)],
    .bytes [97],
    .list [some (.ref 1), some (.ref 3)],
    .int 100001 ]

/-- `marshal.dumps({b'a': [b'a', int('100001')]}, 4)` in CPython 3.15.2 is
`[123, 243, 1, 0, 0, 0, 97, 91, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 48]`:
the 1-byte `bytes` singleton `b'a'` is registered at ref 0 (`243, 1,0,0,0, 97`) and reused via `TYPE_REF 0`. -/
theorem sharedBytesDictList_v4_witness (wcfg : WCfg) (cfg : Cfg) (ac : Bool)
    (huBytes : wcfg.unique (.ref 1) = false)
    (huOther : ∀ a ∈ ([0, 2, 3] : List Nat), wcfg.unique (.ref a) = true)
    (hst : 3 ≤ wcfg.stack) (hmax : 2 ≤ cfg.maxSlots)
    (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) :
    dumpsCore wcfg wHeapBytesDictList (.ref 0) 4 ac =
      .ok [123, 243, 1, 0, 0, 0, 97, 91, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 48] ∧
    loadsCore cfg [123, 243, 1, 0, 0, 0, 97, 91, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 48] =
      .ok (.ref 0, wHeapBytesDictList) := by
  have hi1 := intLeafS cfg 4 100001 (by simp [b15, size32Max])
  let vSpec := listSpec [backrefSpec 0 (.ref 1), intSpec 100001]
  let ivs : List RSpec := [bytesRefSpec [97], vSpec]
  let r1 : List (Option Val) := [some (.ref 1)]
  let t1 : List (Val × Nat) := [(.ref 1, 0)]
  have hpok : PairsOkR cfg 4 [.b [97]] [vSpec] 1 [] r1 ivs := by
    refine PairsOkR.cons (.b [97]) [] (bytesRefSpec [97]) vSpec [] 1 [] r1 r1 r1 []
      (by simp [bytesRefSpec, keySpec, bytesSpec])
      (by simp [bytesRefSpec, keySpec, bytesSpec])
      (bytesRefSpec_okR cfg [97] (by simp [size32Max]) [] 1)
      (listSpec_okR cfg 2 [backrefSpec 0 (.ref 1), intSpec 100001] r1 r1
        (OkRL.cons _ _ 3 r1 r1 r1
          (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using backrefSpec_okR cfg 0 (.ref 1) r1 (by decide) (by decide) rfl d f s rem hd hf hs hrefs)
          (OkRL.cons _ _ 3 r1 r1 r1
            (fun d f s rem hd hf hs hrefs hp => by simpa [hp] using RSpec.ok_to_okR hi1.R r1 (by decide) d f s rem hd hf hs hrefs)
            (OkRL.nil 4 r1)))
        (by simp [size32Max]) hmax)
      (PairsOkR.nil 4 r1)
  have hrt : RtR wcfg cfg 4 ac wHeapBytesDictList (.ref 0) (dictMSSpec ivs) 0 [] t1 [] r1 := by
    refine RtR.dictMS 0 [.b [97]] [.ref 1, .ref 2] [vSpec] ivs 0 [] t1 [] r1
      rfl (huOther 0 (by simp)) ?_ hpok ?_ ?_ ?_ ?_
    · exact RtRL.cons _ _ _ _ 1 [] t1 t1 [] r1 r1
        (RtR.bytesRefFirst 1 [97] 1 [] [] rfl (by decide) (by simp [size32Max]) huBytes rfl (by decide))
        (RtRL.cons _ _ _ _ 2 t1 t1 t1 r1 r1 r1
          (RtR.lst 2 [.ref 1, .ref 3] [backrefSpec 0 (.ref 1), intSpec 100001] 2 t1 t1 r1 r1 rfl (huOther 2 (by simp))
            (RtRL.cons _ _ _ _ 3 t1 t1 t1 r1 r1 r1
              (RtR.backref (.ref 1) (.ref 1) 0 3 t1 r1 huBytes rfl (by simp [bit31]) (by decide) (by decide) rfl (by simp))
              (RtRL.cons _ _ _ _ 3 t1 t1 t1 r1 r1 r1
                (RtR.leaf 3 (.int 100001) _ 3 t1 r1 rfl (huOther 3 (by simp)) hi1 (by decide))
                (RtRL.nil 4 t1 r1)))
            (by simp [size32Max]) hmax)
          (RtRL.nil 4 t1 r1))
    · intro d hd; simp at hd; subst hd; trivial
    · simp
    · intro d hd; simp at hd; subst hd; simp [kdDepth]; omega
    · intro d hd; simp at hd; subst hd; simp [kdDepth]; omega
  have h := sharedSingletonsDictRoundTrip_proven wcfg cfg wHeapBytesDictList 4 ac (.ref 0) (dictMSSpec ivs) t1 r1 (by decide) hrt
    (by simpa [ivs, vSpec, dictMSSpec, hgtSeq, bytesRefSpec, listSpec, backrefSpec, intSpec] using hst)
    (by simp [ivs, vSpec, dictMSSpec, hgtSeq, bytesRefSpec, listSpec, backrefSpec, intSpec, maxDepth])
  have hser : (dictMSSpec ivs).ser = [123, 243, 1, 0, 0, 0, 97, 91, 2, 0, 0, 0, 114, 0, 0, 0, 0, 105, 161, 134, 1, 0, 48] := by
    simp [ivs, vSpec, dictMSSpec, sersAll, bytesRefSpec, listSpec, backrefSpec, intSpec, intBytes, fitsLong, longLE]
  have hlay : (dictMSSpec ivs).lay 0 = wHeapBytesDictList := by
    simp [ivs, vSpec, dictMSSpec, layAll, rootsAll, pairsFlat, bytesRefSpec, listSpec, backrefSpec, intSpec, wHeapBytesDictList]
  rw [hser, hlay] at h
  exact h

end PyLean.Pickle.Marshal
