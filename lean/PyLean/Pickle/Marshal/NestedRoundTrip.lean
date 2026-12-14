import PyLean.Pickle.Marshal.NestedReader
import PyLean.Pickle.Marshal.NestedCode
import PyLean.Pickle.Marshal.NestedDict
import PyLean.Pickle.Marshal.NestedSet
import PyLean.Pickle.Marshal.NestedDictS
import PyLean.Pickle.Marshal.NestedDictM

/-!
# Nested tuples and lists of atoms: `marshal.loads (marshal.dumps v)` has the shape of `v`

`Rt cfg version ac h v r` says that, in the heap `h`, the value `v` is a tree of atoms, tuples and lists (every
tuple and list within the sizes the writer and the reader allow), and `r` is its `RSpec`: the bytes it is written
as and the objects it adds to a heap when read.  `rt_writes` walks `wObject` over any such tree, with no object
shared (`wcfg.unique`, so `w_ref` writes no `FLAG_REF`); `rt_ok` walks `rObject` over the bytes with the specs of
the children; `rt_closure` says that the heap the reader builds realizes the same tree.
-/
namespace PyLean.Pickle.Marshal
open PyLean

/-- The writer's configuration for the tree theorems: every object is uniquely referenced (so `w_ref` writes no
`FLAG_REF`), and no audit hook acts (the nested audit events of a set's elements pass). -/
def WGood (wcfg : WCfg) : Prop := (∀ x, wcfg.unique x = true) ∧ (∀ x v, wcfg.audit x v = .pass)


theorem wRef_zero (cfg : WCfg) (h : Heap) (version : Int) (v : Val) (hu : cfg.unique v = true)
    (hi : isInternedStr h v = false) (s : WSt) :
    (wRef cfg h false version v).run s = .ok (some 0, s) := by
  unfold wRef
  simp only [hu, hi]
  rcases hs : s.table with _ | t
  · simp [hs]; rfl
  · by_cases hv : version < 3
    · simp [hs, hv]; rfl
    · simp [hs, hv]; rfl

theorem wObject_node_writes (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack a : Nat)
    (hu : cfg.unique (.ref a) = true) (hi : isInternedStr h (.ref a) = false)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (b : List Nat)
    (hw : WritesOut (wComplexObject cfg h version ac fuel (depth + 1) (cstack + 1) false (.ref a) 0) b) :
    WritesOut (wObject cfg h version ac (fuel + 1) depth cstack false (some (.ref a))) b := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hbr, wRef_zero cfg h version (.ref a) hu hi s]
  simp only [bind, Except.bind]
  exact hw s

theorem wObject_emptyTuple_writes (cfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (fuel depth cstack : Nat)
    (hu : cfg.unique .emptyTuple = true) (hi : isInternedStr h .emptyTuple = false)
    (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ cfg.stack) (b : List Nat)
    (hw : WritesOut (wComplexObject cfg h version ac fuel (depth + 1) (cstack + 1) false .emptyTuple 0) b) :
    WritesOut (wObject cfg h version ac (fuel + 1) depth cstack false (some .emptyTuple)) b := by
  have hc' : ¬ (cstack + 1 > cfg.stack) := by omega
  have hd' : ¬ (depth + 1 > maxDepth) := by omega
  intro s
  rw [wObject]
  simp only [hc', hd', ite_false]
  have hbr : ∀ {α β : Type} (m : WM α) (k : α → WM β) (st : WSt),
      (StateT.bind m k).run st = (m.run st >>= fun p => (k p.1).run p.2) := fun _ _ _ => rfl
  erw [hbr, wRef_zero cfg h version .emptyTuple hu hi s]
  simp only [bind, Except.bind]
  exact hw s

theorem code_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hac : ac = true)
    (a : Nat) (n1 n2 n3 n4 n5 n6 : Int) (v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 : Val)
    (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec)
    (hg : h.get a = .code ⟨n1, n2, n3, n4, n5, v0, v1, v2, v3, v4, v5, v6, v7, n6, v8, v9⟩)
    (hu : wcfg.unique (.ref a) = true) (depth cstack g : Nat) (hd : depth + 1 ≤ maxDepth) (hc : cstack + 1 ≤ wcfg.stack)
    (w0 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v0)) c0.ser)
    (w1 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v1)) c1.ser)
    (w2 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v2)) c2.ser)
    (w3 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v3)) c3.ser)
    (w4 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v4)) c4.ser)
    (w5 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v5)) c5.ser)
    (w6 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v6)) c6.ser)
    (w7 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v7)) c7.ser)
    (w8 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v8)) c8.ser)
    (w9 : WritesOut (wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false (some v9)) c9.ser) :
    WritesOut (wObject wcfg h version ac (g + 2 + 1) depth cstack false (some (.ref a)))
      (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser := by
  refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a hu (by simp [isInternedStr, hg]) hd hc _ ?_
  subst hac
  rw [wComplexObject]
  simp only [hg, Bool.not_true, Bool.false_eq_true, ite_false]
  have k0 := wComplete_out wcfg false version (.ref a)
  have k1 := w9.seq k0
  have k2 := w8.seq k1
  have k3 := (Writes.out (wLong_writes n6)).seq k2
  have k4 := w7.seq k3
  have k5 := w6.seq k4
  have k6 := w5.seq k5
  have k7 := w4.seq k6
  have k8 := w3.seq k7
  have k9 := w2.seq k8
  have k10 := w1.seq k9
  have k11 := w0.seq k10
  have k12 := (Writes.out (wLong_writes n5)).seq k11
  have k13 := (Writes.out (wLong_writes n4)).seq k12
  have k14 := (Writes.out (wLong_writes n3)).seq k13
  have k15 := (Writes.out (wLong_writes n2)).seq k14
  have k16 := (Writes.out (wLong_writes n1)).seq k15
  have k17 := (Writes.out (wByte_writes (99 + 0))).seq k16
  exact k17.congr (by simp [codeSpec])


def RSpec.wf (r : RSpec) : Prop := r.need ≤ 2 * r.ser.length ∧ 1 ≤ r.ser.length

/-- Whether a heap object is an interned `str`. -/
def objInterned : Obj → Bool
  | .str _ i => i
  | _ => false

/-- What a leaf object of the heap (one `r_object` call, one `w_complex_object` call with no item) must provide
to sit in a tree: the writer writes `sp.ser` for it with no `FLAG_REF`, the reader reads it back as one new heap
object holding `o`, and it is not an interned `str` (whose `w_ref` takes the table path). -/
structure LeafSpec (cfg : Cfg) (version : Int) (o : Obj) (sp : RSpec) : Prop where
  W : ∀ (wcfg : WCfg) (h : Heap) (ac : Bool) (fuel depth cstack a : Nat), h.get a = o →
    WritesOut (wComplexObject wcfg h version ac (fuel + 1) depth cstack false (.ref a) 0) sp.ser
  R : sp.ok cfg
  wf : sp.wf
  hgt : sp.hgt = 1
  lay : ∀ b, sp.lay b = [o]
  root : ∀ b, sp.root b = .ref b
  noint : objInterned o = false

mutual
/-- `Rt cfg version ac h v r`: in the heap `h`, the value `v` is a tree of atoms, tuples and lists whose bytes and
reader specification are `r`, with every container within the sizes the writer (a 32-bit count, a byte count
below version 4's 256) and the reader (`cfg.maxSlots`) allow. -/
inductive Rt (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) : Val → RSpec → Prop
  | atom (v : Val) (hv : AtomB v) : Rt cfg version ac h v (atomSpec v)
  | leaf (a : Nat) (o : Obj) (sp : RSpec) (hg : h.get a = o) (hs : LeafSpec cfg version o sp) :
      Rt cfg version ac h (.ref a) sp
  | code (a : Nat) (n1 n2 n3 n4 n5 n6 : Int) (v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 : Val) (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec)
      (hg : h.get a = .code ⟨n1, n2, n3, n4, n5, v0, v1, v2, v3, v4, v5, v6, v7, n6, v8, v9⟩)
      (hac : ac = true) (hallow : cfg.allowCode = true)
      (r1 : -(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) (r2 : -(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31) (r3 : -(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31)
      (r4 : -(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31) (r5 : -(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) (r6 : -(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31)
      (d0 : Rt cfg version ac h v0 c0)
      (d1 : Rt cfg version ac h v1 c1)
      (d2 : Rt cfg version ac h v2 c2)
      (d3 : Rt cfg version ac h v3 c3)
      (d4 : Rt cfg version ac h v4 c4)
      (d5 : Rt cfg version ac h v5 c5)
      (d6 : Rt cfg version ac h v6 c6)
      (d7 : Rt cfg version ac h v7 c7)
      (d8 : Rt cfg version ac h v8 c8)
      (d9 : Rt cfg version ac h v9 c9)
      (hnc : ∀ (H : Heap), cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)
        (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)) = .ok ()) :
      Rt cfg version ac h (.ref a) (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9)
  | dict (a : Nat) (ks vs : List Val) (rs : List RSpec) (hg : h.get a = .dict (pairsOf ks vs))
      (hl : RtL cfg version ac h vs rs) (hkl : ks.length = vs.length) (hat : ∀ k ∈ ks, AtomB k) (hnd : ks.Nodup)
      (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) : Rt cfg version ac h (.ref a) (dictSpec ks rs)
  | setA (a : Nat) (xs : List Val) (hg : h.get a = .set xs) (hat : ∀ x ∈ xs, AtomB x)
      (hsort : (xs.map aByte).Pairwise (· < ·)) (hn : (xs.length : Int) ≤ size32Max)
      (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) : Rt cfg version ac h (.ref a) (setSpec xs)
  | frozenA (a : Nat) (xs : List Val) (hg : h.get a = .frozenset xs) (hne : xs ≠ []) (hat : ∀ x ∈ xs, AtomB x)
      (hsort : (xs.map aByte).Pairwise (· < ·)) (hn : (xs.length : Int) ≤ size32Max)
      (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) : Rt cfg version ac h (.ref a) (fsetSpec xs)
  | dictS (a : Nat) (css : List (List Nat)) (fs : List Val) (rs : List RSpec)
      (hg : h.get a = .dict (pairsFlat fs)) (hl : RtL cfg version ac h fs (interleave version css rs))
      (hlen : css.length = rs.length) (hkok : ∀ s ∈ css, (strSpec version s).ok cfg) (hnd : css.Nodup)
      (hs1 : 1 ≤ cfg.hashStack) (he1 : 1 ≤ cfg.eqStack) : Rt cfg version ac h (.ref a) (dictSSpec version css rs)
  | dictM (a : Nat) (kds : List KD) (fs : List Val) (rs : List RSpec)
      (hg : h.get a = .dict (pairsFlat fs)) (hl : RtL cfg version ac h fs (interleaveM version kds rs))
      (hlen : kds.length = rs.length) (hkok : ∀ d ∈ kds, (keySpec version d).ok cfg) (hgood : ∀ d ∈ kds, KDgood d)
      (hnd : kds.Pairwise KDsep2) (hs1 : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.hashStack) (he1 : ∀ d ∈ kds, kdDepth d + 1 ≤ cfg.eqStack) :
      Rt cfg version ac h (.ref a) (dictMSpec version kds rs)
  | tupS (a : Nat) (vs : List Val) (rs : List RSpec) (hg : h.get a = .tuple (vs.map some))
      (hl : RtL cfg version ac h vs rs) (hne : rs ≠ []) (hv : 4 ≤ version) (h2 : rs.length < 256)
      (h3 : rs.length ≤ cfg.maxSlots) : Rt cfg version ac h (.ref a) (tupleSSpec rs)
  | tupL (a : Nat) (vs : List Val) (rs : List RSpec) (hg : h.get a = .tuple (vs.map some))
      (hl : RtL cfg version ac h vs rs) (hne : rs ≠ []) (hv : ¬ (4 ≤ version ∧ rs.length < 256))
      (hz : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
      Rt cfg version ac h (.ref a) (tupleLSpec rs)
  | lst (a : Nat) (vs : List Val) (rs : List RSpec) (hg : h.get a = .list (vs.map some))
      (hl : RtL cfg version ac h vs rs) (hz : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
      Rt cfg version ac h (.ref a) (listSpec rs)
  | emptyTup : Rt cfg version ac h .emptyTuple (emptyTupleSpec version)
inductive RtL (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) : List Val → List RSpec → Prop
  | nil : RtL cfg version ac h [] []
  | cons (v : Val) (r : RSpec) (vs : List Val) (rs : List RSpec) (hv : Rt cfg version ac h v r)
      (hl : RtL cfg version ac h vs rs) : RtL cfg version ac h (v :: vs) (r :: rs)
end

theorem clos_in (cfg : Cfg) (version : Int) (ac : Bool) (r : RSpec)
    (K : ∀ (pre post : Heap), Rt cfg version ac (pre ++ r.lay pre.length ++ post) (r.root pre.length) r)
    (H : Heap) (pre post : Heap) (b : Nat) (hH : H = pre ++ r.lay pre.length ++ post) (hb : b = pre.length) :
    Rt cfg version ac H (r.root b) r := by
  subst hH; subst hb; exact K pre post

theorem get_mid (pre X post : Heap) (o : Obj) : Heap.get (pre ++ (X ++ [o]) ++ post) (pre.length + X.length) = o := by
  simp [Heap.get, List.getD]

theorem layAll10 (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec) (B0 B1 B2 B3 B4 B5 B6 B7 B8 B9 : Nat)
    (hB1 : B1 = B0 + (c0.lay B0).length)
    (hB2 : B2 = B1 + (c1.lay B1).length)
    (hB3 : B3 = B2 + (c2.lay B2).length)
    (hB4 : B4 = B3 + (c3.lay B3).length)
    (hB5 : B5 = B4 + (c4.lay B4).length)
    (hB6 : B6 = B5 + (c5.lay B5).length)
    (hB7 : B7 = B6 + (c6.lay B6).length)
    (hB8 : B8 = B7 + (c7.lay B7).length)
    (hB9 : B9 = B8 + (c8.lay B8).length)
    : layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] B0 = c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9 ∧
    rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] B0 = [c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, c8.root B8, c9.root B9] := by
  simp only [layAll, rootsAll]
  rw [← hB1, ← hB2, ← hB3, ← hB4, ← hB5, ← hB6, ← hB7, ← hB8, ← hB9]
  simp [List.append_assoc]

theorem code_closure (cfg : Cfg) (version : Int) (ac : Bool) (hac : ac = true) (hallow : cfg.allowCode = true)
    (n1 n2 n3 n4 n5 n6 : Int)
    (r1 : -(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) (r2 : -(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31) (r3 : -(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31)
    (r4 : -(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31) (r5 : -(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) (r6 : -(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31)
    (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec)
    (K0 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c0.lay pre.length ++ post) (c0.root pre.length) c0)
    (K1 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c1.lay pre.length ++ post) (c1.root pre.length) c1)
    (K2 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c2.lay pre.length ++ post) (c2.root pre.length) c2)
    (K3 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c3.lay pre.length ++ post) (c3.root pre.length) c3)
    (K4 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c4.lay pre.length ++ post) (c4.root pre.length) c4)
    (K5 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c5.lay pre.length ++ post) (c5.root pre.length) c5)
    (K6 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c6.lay pre.length ++ post) (c6.root pre.length) c6)
    (K7 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c7.lay pre.length ++ post) (c7.root pre.length) c7)
    (K8 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c8.lay pre.length ++ post) (c8.root pre.length) c8)
    (K9 : ∀ (pre post : Heap), Rt cfg version ac (pre ++ c9.lay pre.length ++ post) (c9.root pre.length) c9)
    (hnc : ∀ (H : Heap), cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)
      (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)) = .ok ())
    (pre post : Heap) :
    Rt cfg version ac (pre ++ (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).lay pre.length ++ post)
      ((codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root pre.length)
      (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9) := by
  obtain ⟨B0, hB0⟩ : ∃ B0, B0 = pre.length := ⟨_, rfl⟩
  obtain ⟨B1, hB1⟩ : ∃ B1, B1 = B0 + (c0.lay B0).length := ⟨_, rfl⟩
  obtain ⟨B2, hB2⟩ : ∃ B2, B2 = B1 + (c1.lay B1).length := ⟨_, rfl⟩
  obtain ⟨B3, hB3⟩ : ∃ B3, B3 = B2 + (c2.lay B2).length := ⟨_, rfl⟩
  obtain ⟨B4, hB4⟩ : ∃ B4, B4 = B3 + (c3.lay B3).length := ⟨_, rfl⟩
  obtain ⟨B5, hB5⟩ : ∃ B5, B5 = B4 + (c4.lay B4).length := ⟨_, rfl⟩
  obtain ⟨B6, hB6⟩ : ∃ B6, B6 = B5 + (c5.lay B5).length := ⟨_, rfl⟩
  obtain ⟨B7, hB7⟩ : ∃ B7, B7 = B6 + (c6.lay B6).length := ⟨_, rfl⟩
  obtain ⟨B8, hB8⟩ : ∃ B8, B8 = B7 + (c7.lay B7).length := ⟨_, rfl⟩
  obtain ⟨B9, hB9⟩ : ∃ B9, B9 = B8 + (c8.lay B8).length := ⟨_, rfl⟩
  obtain ⟨hlay, hroots⟩ := layAll10 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 B0 B1 B2 B3 B4 B5 B6 B7 B8 B9 hB1 hB2 hB3 hB4 hB5 hB6 hB7 hB8 hB9
  have hrt : (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root pre.length =
      .ref (pre.length + (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9).length) := by
    simp only [codeSpec]; rw [← hB0, hlay]
  have hly : (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).lay pre.length =
      (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++
      [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] := by
    simp only [codeSpec]; rw [← hB0, hlay, hroots]; rfl
  rw [hrt, hly]
  have hl0 : B0 = (pre ++ ([])).length := by
    simp only [List.length_append]
    omega
  have hl1 : B1 = (pre ++ (c0.lay B0)).length := by
    simp only [List.length_append]
    omega
  have hl2 : B2 = (pre ++ (c0.lay B0 ++ c1.lay B1)).length := by
    simp only [List.length_append]
    omega
  have hl3 : B3 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2)).length := by
    simp only [List.length_append]
    omega
  have hl4 : B4 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3)).length := by
    simp only [List.length_append]
    omega
  have hl5 : B5 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4)).length := by
    simp only [List.length_append]
    omega
  have hl6 : B6 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5)).length := by
    simp only [List.length_append]
    omega
  have hl7 : B7 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6)).length := by
    simp only [List.length_append]
    omega
  have hl8 : B8 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7)).length := by
    simp only [List.length_append]
    omega
  have hl9 : B9 = (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8)).length := by
    simp only [List.length_append]
    omega
  have D0 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c0.root B0) c0 := by
    refine clos_in cfg version ac c0 K0 _ (pre ++ ([])) ((c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B0 ?_ hl0
    rw [← hl0]
    simp [List.append_assoc]
  have D1 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c1.root B1) c1 := by
    refine clos_in cfg version ac c1 K1 _ (pre ++ (c0.lay B0)) ((c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B1 ?_ hl1
    rw [← hl1]
    simp [List.append_assoc]
  have D2 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c2.root B2) c2 := by
    refine clos_in cfg version ac c2 K2 _ (pre ++ (c0.lay B0 ++ c1.lay B1)) ((c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B2 ?_ hl2
    rw [← hl2]
    simp [List.append_assoc]
  have D3 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c3.root B3) c3 := by
    refine clos_in cfg version ac c3 K3 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2)) ((c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B3 ?_ hl3
    rw [← hl3]
    simp [List.append_assoc]
  have D4 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c4.root B4) c4 := by
    refine clos_in cfg version ac c4 K4 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3)) ((c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B4 ?_ hl4
    rw [← hl4]
    simp [List.append_assoc]
  have D5 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c5.root B5) c5 := by
    refine clos_in cfg version ac c5 K5 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4)) ((c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B5 ?_ hl5
    rw [← hl5]
    simp [List.append_assoc]
  have D6 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c6.root B6) c6 := by
    refine clos_in cfg version ac c6 K6 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5)) ((c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B6 ?_ hl6
    rw [← hl6]
    simp [List.append_assoc]
  have D7 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c7.root B7) c7 := by
    refine clos_in cfg version ac c7 K7 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6)) ((c8.lay B8 ++ c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B7 ?_ hl7
    rw [← hl7]
    simp [List.append_assoc]
  have D8 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c8.root B8) c8 := by
    refine clos_in cfg version ac c8 K8 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7)) ((c9.lay B9) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B8 ?_ hl8
    rw [← hl8]
    simp [List.append_assoc]
  have D9 : Rt cfg version ac (pre ++ ((c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) ++ [Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩]) ++ post) (c9.root B9) c9 := by
    refine clos_in cfg version ac c9 K9 _ (pre ++ (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8)) (([]) ++ ([Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩] ++ post)) B9 ?_ hl9
    rw [← hl9]
    simp [List.append_assoc]
  exact Rt.code (pre.length + (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9).length) n1 n2 n3 n4 n5 n6 (c0.root B0) (c1.root B1) (c2.root B2) (c3.root B3) (c4.root B4) (c5.root B5) (c6.root B6) (c7.root B7) (c8.root B8) (c9.root B9) c0 c1 c2 c3 c4 c5 c6 c7 c8 c9
    (get_mid pre (c0.lay B0 ++ c1.lay B1 ++ c2.lay B2 ++ c3.lay B3 ++ c4.lay B4 ++ c5.lay B5 ++ c6.lay B6 ++ c7.lay B7 ++ c8.lay B8 ++ c9.lay B9) post (Obj.code ⟨n1, n2, n3, n4, n5, c0.root B0, c1.root B1, c2.root B2, c3.root B3, c4.root B4, c5.root B5, c6.root B6, c7.root B7, n6, c8.root B8, c9.root B9⟩)) hac hallow r1 r2 r3 r4 r5 r6 D0 D1 D2 D3 D4 D5 D6 D7 D8 D9 hnc

theorem RtL.length_eq {cfg : Cfg} {version : Int} {h : Heap} : ∀ {vs : List Val} {rs : List RSpec},
    RtL cfg version ac h vs rs → vs.length = rs.length
  | _, _, .nil => rfl
  | _, _, .cons v r vs rs _ hl => by simp [RtL.length_eq hl]

mutual
theorem rt_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hu : WGood wcfg) (cfg : Cfg) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version ac h v r → ∀ (fuel depth cstack : Nat), depth + r.hgt ≤ maxDepth →
      cstack + r.hgt ≤ wcfg.stack → 2 * r.hgt ≤ fuel →
      WritesOut (wObject wcfg h version ac (fuel + 1) depth cstack false (some v)) r.ser
  | _, _, .atom v hv, fuel, depth, cstack, hd, hc, hf => by
    obtain ⟨b, hb, hn⟩ := hv
    exact (wObject_atom_writes wcfg h version ac fuel depth cstack (by simpa [atomSpec] using hd)
      (by simpa [atomSpec] using hc) false (some v) b hb).out.congr (by simp [atomSpec, aByte, hb])
  | _, _, .leaf a o sp hg hs, fuel, depth, cstack, hd, hc, hf => by
    have hh := hs.hgt
    rw [hh] at hd hc hf
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _)
      (by show objInterned (h.get a) = false; rw [hg]; exact hs.noint) (by omega) (by omega) _ ?_
    exact hs.W wcfg h ac (g + 1) (depth + 1) (cstack + 1) a hg
  | _, _, .code a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg hac hallow r1 r2 r3 r4 r5 r6 d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 hnc, fuel, depth, cstack, hd, hc, hf => by
    have hs := hgtSeq_ge [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9]
    simp only [codeSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have w0 := rt_writes wcfg h version ac hu cfg d0 g (depth + 1) (cstack + 1)
      (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega)
    have w1 := rt_writes wcfg h version ac hu cfg d1 g (depth + 1) (cstack + 1)
      (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega)
    have w2 := rt_writes wcfg h version ac hu cfg d2 g (depth + 1) (cstack + 1)
      (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega)
    have w3 := rt_writes wcfg h version ac hu cfg d3 g (depth + 1) (cstack + 1)
      (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega)
    have w4 := rt_writes wcfg h version ac hu cfg d4 g (depth + 1) (cstack + 1)
      (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega)
    have w5 := rt_writes wcfg h version ac hu cfg d5 g (depth + 1) (cstack + 1)
      (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega)
    have w6 := rt_writes wcfg h version ac hu cfg d6 g (depth + 1) (cstack + 1)
      (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega)
    have w7 := rt_writes wcfg h version ac hu cfg d7 g (depth + 1) (cstack + 1)
      (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega)
    have w8 := rt_writes wcfg h version ac hu cfg d8 g (depth + 1) (cstack + 1)
      (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega)
    have w9 := rt_writes wcfg h version ac hu cfg d9 g (depth + 1) (cstack + 1)
      (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega)
    exact code_writes wcfg h version ac hac a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg
      (hu.1 _) depth cstack g (by omega) (by omega) w0 w1 w2 w3 w4 w5 w6 w7 w8 w9
  | _, _, .dict a ks vs rs hg hl hkl hat hnd hs1 he1, fuel, depth, cstack, hd, hc, hf => by
    have hs := hgtSeq_ge rs
    simp only [dictSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hit := rtl2_writes wcfg h version ac hu cfg hl ks hkl hat g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩) (by omega) (by omega)
    have hnull := (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).out
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg]
    have := (Writes.out (wByte_writes (123 + 0))).seq (hit.seq hnull)
    refine WritesOut.congr this ?_
    simp
  | _, _, .setA a xs hg hat hsort hn hs1 he1, fuel, depth, cstack, hd, hc, hf => by
    simp only [setSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 4 := ⟨fuel - 4, by omega⟩
    refine wObject_node_writes wcfg h version ac (g + 4) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    exact set_node_writes wcfg h version ac a xs hg hat hu.2 hn hsort g (depth + 1) (cstack + 1) (by omega) (by omega)
  | _, _, .frozenA a xs hg hne hat hsort hn hs1 he1, fuel, depth, cstack, hd, hc, hf => by
    simp only [fsetSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 4 := ⟨fuel - 4, by omega⟩
    refine wObject_node_writes wcfg h version ac (g + 4) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    exact fset_node_writes wcfg h version ac a xs hg hat hu.2 hn hsort g (depth + 1) (cstack + 1) (by omega) (by omega)
  | _, _, .dictS a css fs rs hg hl hlen hkok hnd hs1 he1, fuel, depth, cstack, hd, hc, hf => by
    have hmem := interleave_hgt version css rs
    simp only [dictSSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hpar : fs.length % 2 = 0 := by
      rw [hl.length_eq, interleave_length version css rs hlen]; omega
    have hit := rtl_writes wcfg h version ac hu cfg hl g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hmem r hr; omega, by have := hmem r hr; omega, by have := hmem r hr; omega⟩)
    rw [← pairs_forM_eq (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) fs hpar] at hit
    have hnull := (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).out
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg]
    have := (Writes.out (wByte_writes (123 + 0))).seq (hit.seq hnull)
    refine WritesOut.congr this ?_
    simp
  | _, _, .dictM a kds fs rs hg hl hlen hkok hgood hnd hs1 he1, fuel, depth, cstack, hd, hc, hf => by
    have hmem := hgtSeq_ge (interleaveM version kds rs)
    simp only [dictMSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hpar : fs.length % 2 = 0 := by
      rw [hl.length_eq, interleaveM_length version kds rs hlen]; omega
    have hit := rtl_writes wcfg h version ac hu cfg hl g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hmem r hr; omega, by have := hmem r hr; omega, by have := hmem r hr; omega⟩)
    rw [← pairs_forM_eq (fun x => wObject wcfg h version ac (g + 1) (depth + 1) (cstack + 1) false x) fs hpar] at hit
    have hnull := (wObject_atom_writes wcfg h version ac g (depth + 1) (cstack + 1) (by omega) (by omega) false none 48 rfl).out
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg]
    have := (Writes.out (wByte_writes (123 + 0))).seq (hit.seq hnull)
    refine WritesOut.congr this ?_
    simp
  | _, _, .tupS a vs rs hg hl hne hv h2 h3, fuel, depth, cstack, hd, hc, hf => by
    have hs := hgtSeq_ge rs
    simp only [tupleSSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hlen : vs.length = rs.length := hl.length_eq
    have hit := rtl_writes wcfg h version ac hu cfg hl g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg, hlen, List.length_map]
    have hnn : rs.length % 256 = rs.length := Nat.mod_eq_of_lt h2
    have hv' : version ≥ 4 ∧ rs.length < 256 := ⟨hv, h2⟩
    simp only [hv', and_self, decide_true, Bool.and_true, ite_true]
    have := (Writes.out (wByte_writes (41 + 0))).seq ((Writes.out (wByte_writes rs.length)).seq hit)
    refine WritesOut.congr this ?_
    simp [hnn]
  | _, _, .tupL a vs rs hg hl hne hv hz h3, fuel, depth, cstack, hd, hc, hf => by
    have hs := hgtSeq_ge rs
    simp only [tupleLSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hlen : vs.length = rs.length := hl.length_eq
    have hit := rtl_writes wcfg h version ac hu cfg hl g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg, hlen, List.length_map]
    have hv' : ¬ (decide (version ≥ 4) && decide (rs.length < 256)) = true := by simpa using hv
    simp only [hv', ite_false]
    have := (Writes.out (wByte_writes (40 + 0))).seq ((Writes.out (wSize_writes rs.length hz)).seq hit)
    refine WritesOut.congr this ?_
    simp
  | _, _, .lst a vs rs hg hl hz h3, fuel, depth, cstack, hd, hc, hf => by
    have hs := hgtSeq_ge rs
    simp only [listSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hlen : vs.length = rs.length := hl.length_eq
    have hit := rtl_writes wcfg h version ac hu cfg hl g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu.1 _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg, hlen, List.length_map]
    have := (Writes.out (wByte_writes (91 + 0))).seq ((Writes.out (wSize_writes rs.length hz)).seq hit)
    refine WritesOut.congr this ?_
    simp
  | _, _, .emptyTup, fuel, depth, cstack, hd, hc, hf => by
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by by_cases hv : 4 ≤ version <;> simp [emptyTupleSpec, hv] at hf <;> omega⟩
    have hd1 : ¬ (depth + 1 > maxDepth) := by by_cases hv : 4 ≤ version <;> simp [emptyTupleSpec, hv] at hd <;> omega
    have hc1 : ¬ (cstack + 1 > wcfg.stack) := by by_cases hv : 4 ≤ version <;> simp [emptyTupleSpec, hv] at hc <;> omega
    have hi : isInternedStr h .emptyTuple = false := by simp [isInternedStr]
    refine wObject_emptyTuple_writes wcfg h version ac (g + 1) depth cstack (hu.1 _) hi
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    by_cases hv : 4 ≤ version
    · simp only [emptyTupleSpec, hv, ite_true]
      simp only [hv, show (0 : Nat) < 256 by omega, and_self, decide_true, Bool.and_true, ite_true,
        List.length_nil]
      exact (Writes.out (wByte_writes 41)).seq (Writes.out (wByte_writes 0))
    · simp only [emptyTupleSpec, hv, ite_false]
      simp only [hv, false_and, decide_false, Bool.false_and, ite_false, List.length_nil]
      exact (Writes.out (wByte_writes 40)).seq (Writes.out (wSize_writes 0 (by simp [size32Max])))

theorem rtl_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hu : WGood wcfg) (cfg : Cfg) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version ac h vs rs → ∀ (fuel depth cstack : Nat),
      (∀ r ∈ rs, depth + r.hgt ≤ maxDepth ∧ cstack + r.hgt ≤ wcfg.stack ∧ 2 * r.hgt ≤ fuel) →
      WritesOut ((vs.map some).forM fun x => wObject wcfg h version ac (fuel + 1) depth cstack false x) (sersAll rs)
  | _, _, .nil, fuel, depth, cstack, hr => by
    exact (Writes.pure).out
  | _, _, .cons v r vs rs hv hl, fuel, depth, cstack, hr => by
    obtain ⟨h1, h2, h3⟩ := hr r (by simp)
    have hhead := rt_writes wcfg h version ac hu cfg hv fuel depth cstack h1 h2 h3
    have htail := rtl_writes wcfg h version ac hu cfg hl fuel depth cstack (fun q hq => hr q (by simp [hq]))
    have := hhead.seq htail
    refine WritesOut.congr (m := (do (wObject wcfg h version ac (fuel + 1) depth cstack false (some v)); (vs.map some).forM _)) this ?_
    simp [sersAll]

theorem rtl2_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hu : WGood wcfg) (cfg : Cfg) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version ac h vs rs → ∀ (ks : List Val), ks.length = vs.length →
      (∀ k ∈ ks, AtomB k) → ∀ (fuel depth cstack : Nat),
      (∀ r ∈ rs, depth + r.hgt ≤ maxDepth ∧ cstack + r.hgt ≤ wcfg.stack ∧ 2 * r.hgt ≤ fuel) →
      depth + 1 ≤ maxDepth → cstack + 1 ≤ wcfg.stack →
      WritesOut ((pairsOf ks vs).forM fun (kx : Val × Val) => do
          wObject wcfg h version ac (fuel + 1) depth cstack false (some kx.1)
          wObject wcfg h version ac (fuel + 1) depth cstack false (some kx.2)) (pairSer ks rs)
  | _, _, .nil, ks, hlen, hat, fuel, depth, cstack, hr, hd, hc => by
    have hks : ks = [] := List.length_eq_zero_iff.mp (by simpa using hlen)
    subst hks
    exact (Writes.pure).out
  | _, _, .cons v r vs rs hv hl, ks, hlen, hat, fuel, depth, cstack, hr, hd, hc => by
    cases ks with
    | nil => simp at hlen
    | cons k ks' =>
      obtain ⟨b, hb, hnn⟩ := hat k (by simp)
      have hk := (wObject_atom_writes wcfg h version ac fuel depth cstack hd hc false (some k) b hb).out
      obtain ⟨h1, h2, h3⟩ := hr r (by simp)
      have hval := rt_writes wcfg h version ac hu cfg hv fuel depth cstack h1 h2 h3
      have htail := rtl2_writes wcfg h version ac hu cfg hl ks' (by simpa using hlen) (fun q hq => hat q (by simp [hq]))
        fuel depth cstack (fun q hq => hr q (by simp [hq])) hd hc
      have := (hk.seq hval).seq htail
      refine WritesOut.congr (m := ((pairsOf (k :: ks') (v :: vs)).forM fun (kx : Val × Val) => do
          wObject wcfg h version ac (fuel + 1) depth cstack false (some kx.1)
          wObject wcfg h version ac (fuel + 1) depth cstack false (some kx.2))) this ?_
      simp [pairSer, aByte, hb]
end

mutual
theorem rt_ok (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version ac h v r → r.ok cfg
  | _, _, .atom v hv => atomSpec_ok cfg v hv
  | _, _, .leaf a o sp hg hs => hs.R
  | _, _, .dictS a css fs rs hg hl hlen hkok hnd hs1 he1 =>
    dictSSpec_ok cfg version hs1 he1 css rs hlen hkok hnd (fun r hr => rtl_ok cfg version ac h hl r (interleave_mem_rs version css rs r hr hlen))
  | _, _, .dictM a kds fs rs hg hl hlen hkok hgood hnd hs1 he1 =>
    dictMSpec_ok cfg version kds rs hlen hkok hgood hnd hs1 he1 (fun r hr => rtl_ok cfg version ac h hl r (interleaveM_mem_rs version kds rs r hr hlen))
  | _, _, .setA a xs hg hat hsort hn hs1 he1 => setSpec_ok cfg hs1 he1 xs hat hsort hn
  | _, _, .frozenA a xs hg hne hat hsort hn hs1 he1 => fsetSpec_ok cfg hs1 he1 xs hne hat hsort hn
  | _, _, .dict a ks vs rs hg hl hkl hat hnd hs1 he1 =>
    dictSpec_ok cfg hs1 he1 ks rs (by rw [hkl]; exact hl.length_eq) hat hnd (rtl_ok cfg version ac h hl)
  | _, _, .code a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg hac hallow r1 r2 r3 r4 r5 r6 d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 hnc =>
    codeSpec_ok cfg hallow n1 n2 n3 n4 n5 n6 r1 r2 r3 r4 r5 r6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9
      (rt_ok cfg version ac h d0) (rt_ok cfg version ac h d1) (rt_ok cfg version ac h d2) (rt_ok cfg version ac h d3)
      (rt_ok cfg version ac h d4) (rt_ok cfg version ac h d5) (rt_ok cfg version ac h d6) (rt_ok cfg version ac h d7)
      (rt_ok cfg version ac h d8) (rt_ok cfg version ac h d9) hnc
  | _, _, .tupS a vs rs hg hl hne hv h2 h3 => tupleSSpec_ok cfg rs (rtl_ok cfg version ac h hl) hne h2 h3
  | _, _, .tupL a vs rs hg hl hne hv hz h3 => tupleLSpec_ok cfg rs (rtl_ok cfg version ac h hl) hne hz h3
  | _, _, .lst a vs rs hg hl hz h3 => listSpec_ok cfg rs (rtl_ok cfg version ac h hl) hz h3
  | _, _, .emptyTup => emptyTupleSpec_ok cfg version

theorem rtl_ok (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version ac h vs rs → ∀ r ∈ rs, r.ok cfg
  | _, _, .nil => by intro r hr; simp at hr
  | _, _, .cons v r vs rs hv hl => by
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with hq | hq
    · exact hq ▸ rt_ok cfg version ac h hv
    · exact rtl_ok cfg version ac h hl q hq
end

theorem needSeq_le (rs : List RSpec) (hw : ∀ r ∈ rs, r.wf) : needSeq rs ≤ 2 * (sersAll rs).length + 2 := by
  induction rs with
  | nil => simp [needSeq, sersAll]
  | cons r rs ih =>
    have h1 := hw r (by simp)
    have h2 := ih (fun q hq => hw q (by simp [hq]))
    simp only [needSeq, sersAll, List.map_cons, List.flatten_cons, List.length_append] at h2 ⊢
    unfold RSpec.wf at h1
    omega

mutual
theorem rt_wf (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version ac h v r → r.wf
  | _, _, .atom v hv => by simp [RSpec.wf, atomSpec]
  | _, _, .leaf a o sp hg hs => hs.wf
  | _, _, .dictS a css fs rs hg hl hlen hkok hnd hs1 he1 => by
    have wfs := rtl_wf cfg version ac h hl
    have h1 := needSeq_le rs (fun r hr => wfs r (interleave_mem_rs version css rs r hr hlen))
    have h2 := interleave_sers version css rs hlen
    simp only [RSpec.wf, dictSSpec, List.length_cons, List.length_append]
    omega
  | _, _, .dictM a kds fs rs hg hl hlen hkok hgood hnd hs1 he1 => by
    have wfs := rtl_wf cfg version ac h hl
    have h1 := needSeq_le (interleaveM version kds rs) wfs
    simp only [RSpec.wf, dictMSpec, List.length_cons, List.length_append]
    omega
  | _, _, .setA a xs hg hat hsort hn hs1 he1 => by
    have l4 : (longLE (xs.length : Int)).length = 4 := rfl
    simp only [RSpec.wf, setSpec, List.length_cons, List.length_append, List.length_map, l4]
    omega
  | _, _, .frozenA a xs hg hne hat hsort hn hs1 he1 => by
    have l4 : (longLE (xs.length : Int)).length = 4 := rfl
    simp only [RSpec.wf, fsetSpec, List.length_cons, List.length_append, List.length_map, l4]
    omega
  | _, _, .dict a ks vs rs hg hl hkl hat hnd hs1 he1 => by
    have := needSeq_le rs (rtl_wf cfg version ac h hl)
    have hp := pairSer_length ks rs (by rw [hkl]; exact hl.length_eq)
    simp only [RSpec.wf, dictSpec, List.length_cons, List.length_append, hp]
    omega
  | _, _, .code a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg hac hallow r1 r2 r3 r4 r5 r6 d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 hnc => by
    have w0 := rt_wf cfg version ac h d0
    have w1 := rt_wf cfg version ac h d1
    have w2 := rt_wf cfg version ac h d2
    have w3 := rt_wf cfg version ac h d3
    have w4 := rt_wf cfg version ac h d4
    have w5 := rt_wf cfg version ac h d5
    have w6 := rt_wf cfg version ac h d6
    have w7 := rt_wf cfg version ac h d7
    have w8 := rt_wf cfg version ac h d8
    have w9 := rt_wf cfg version ac h d9
    have l4 : ∀ x : Int, (longLE x).length = 4 := fun _ => rfl
    unfold RSpec.wf at w0 w1 w2 w3 w4 w5 w6 w7 w8 w9 ⊢
    simp only [codeSpec, List.length_cons, List.length_append, l4]
    omega
  | _, _, .tupS a vs rs hg hl hne hv h2 h3 => by
    have := needSeq_le rs (rtl_wf cfg version ac h hl)
    simp only [RSpec.wf, tupleSSpec, List.length_cons]; omega
  | _, _, .tupL a vs rs hg hl hne hv hz h3 => by
    have := needSeq_le rs (rtl_wf cfg version ac h hl)
    have hl4 : (longLE (rs.length : Int)).length = 4 := rfl
    simp only [RSpec.wf, tupleLSpec, List.length_cons, List.length_append, hl4]; omega
  | _, _, .lst a vs rs hg hl hz h3 => by
    have := needSeq_le rs (rtl_wf cfg version ac h hl)
    have hl4 : (longLE (rs.length : Int)).length = 4 := rfl
    simp only [RSpec.wf, listSpec, List.length_cons, List.length_append, hl4]; omega
  | _, _, .emptyTup => by
    by_cases hv : 4 ≤ version <;> simp [RSpec.wf, emptyTupleSpec, hv, longLE]

theorem rtl_wf (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version ac h vs rs → ∀ r ∈ rs, r.wf
  | _, _, .nil => by intro r hr; simp at hr
  | _, _, .cons v r vs rs hv hl => by
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with hq | hq
    · exact hq ▸ rt_wf cfg version ac h hv
    · exact rtl_wf cfg version ac h hl q hq
end

theorem heap_get_pre (pre t : Heap) (o : Obj) (post : Heap) :
    Heap.get (pre ++ (o :: t) ++ post) pre.length = o := by
  simp [Heap.get, List.getD]

mutual
theorem rt_closure (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version ac h v r → ∀ (pre post : Heap),
      Rt cfg version ac (pre ++ r.lay pre.length ++ post) (r.root pre.length) r
  | _, _, .atom v hv, pre, post => by
    simpa [atomSpec] using (Rt.atom v hv : Rt cfg version ac (pre ++ [] ++ post) v (atomSpec v))
  | _, _, .emptyTup, pre, post => by
    by_cases hv : 4 ≤ version <;>
      simpa [emptyTupleSpec, hv] using (Rt.emptyTup : Rt cfg version ac (pre ++ [] ++ post) .emptyTuple (emptyTupleSpec version))
  | _, _, .leaf a o sp hg hs, pre, post => by
    have e : pre ++ sp.lay pre.length ++ post = pre ++ (o :: []) ++ post := by rw [hs.lay]
    rw [e, hs.root]
    exact Rt.leaf pre.length o sp (by simpa using heap_get_pre pre [] o post) hs
  | _, _, .code a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg hac hallow r1 r2 r3 r4 r5 r6 d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 hnc, pre, post => by
    exact code_closure cfg version ac hac hallow n1 n2 n3 n4 n5 n6 r1 r2 r3 r4 r5 r6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9
      (fun pre post => rt_closure cfg version ac h d0 pre post)
      (fun pre post => rt_closure cfg version ac h d1 pre post)
      (fun pre post => rt_closure cfg version ac h d2 pre post)
      (fun pre post => rt_closure cfg version ac h d3 pre post)
      (fun pre post => rt_closure cfg version ac h d4 pre post)
      (fun pre post => rt_closure cfg version ac h d5 pre post)
      (fun pre post => rt_closure cfg version ac h d6 pre post)
      (fun pre post => rt_closure cfg version ac h d7 pre post)
      (fun pre post => rt_closure cfg version ac h d8 pre post)
      (fun pre post => rt_closure cfg version ac h d9 pre post)
      hnc pre post
  | _, _, .dict a ks vs rs hg hl hkl hat hnd hs1 he1, pre, post => by
    have ih := rtl_closure cfg version ac h hl (pre ++ [Obj.dict (pairsOf ks (rootsAll rs (pre.length + 1)))]) post
    have e : pre ++ (dictSpec ks rs).lay pre.length ++ post =
        (pre ++ [Obj.dict (pairsOf ks (rootsAll rs (pre.length + 1)))]) ++
          layAll rs (pre ++ [Obj.dict (pairsOf ks (rootsAll rs (pre.length + 1)))]).length ++ post := by
      simp [dictSpec, List.append_assoc]
    rw [e]
    have hlen : (pre ++ [Obj.dict (pairsOf ks (rootsAll rs (pre.length + 1)))]).length = pre.length + 1 := by simp
    rw [hlen] at ih ⊢
    exact Rt.dict pre.length ks _ rs (by
      have := heap_get_pre pre (layAll rs (pre.length + 1)) (Obj.dict (pairsOf ks (rootsAll rs (pre.length + 1)))) post
      simpa [List.append_assoc] using this) ih (by rw [rootsAll_length]; exact hkl.trans hl.length_eq) hat hnd hs1 he1
  | _, _, .setA a xs hg hat hsort hn hs1 he1, pre, post => by
    have e : pre ++ (setSpec xs).lay pre.length ++ post = pre ++ ([Obj.set xs] ++ post) := by simp [setSpec]
    show Rt cfg version ac (pre ++ (setSpec xs).lay pre.length ++ post) (Val.ref pre.length) (setSpec xs)
    rw [e]
    exact Rt.setA pre.length xs (by simpa using heap_get_pre pre [] (Obj.set xs) post) hat hsort hn hs1 he1
  | _, _, .frozenA a xs hg hne hat hsort hn hs1 he1, pre, post => by
    have e : pre ++ (fsetSpec xs).lay pre.length ++ post = pre ++ ([Obj.frozenset xs] ++ post) := by simp [fsetSpec]
    show Rt cfg version ac (pre ++ (fsetSpec xs).lay pre.length ++ post) (Val.ref pre.length) (fsetSpec xs)
    rw [e]
    exact Rt.frozenA pre.length xs (by simpa using heap_get_pre pre [] (Obj.frozenset xs) post) hne hat hsort hn hs1 he1
  | _, _, .dictS a css fs rs hg hl hlen hkok hnd hs1 he1, pre, post => by
    have ih := rtl_closure cfg version ac h hl (pre ++ [Obj.dict (pairsFlat (rootsAll (interleave version css rs) (pre.length + 1)))]) post
    have e : pre ++ (dictSSpec version css rs).lay pre.length ++ post =
        (pre ++ [Obj.dict (pairsFlat (rootsAll (interleave version css rs) (pre.length + 1)))]) ++
          layAll (interleave version css rs) (pre ++ [Obj.dict (pairsFlat (rootsAll (interleave version css rs) (pre.length + 1)))]).length ++ post := by
      simp [dictSSpec, List.append_assoc]
    rw [e]
    have hlen' : (pre ++ [Obj.dict (pairsFlat (rootsAll (interleave version css rs) (pre.length + 1)))]).length = pre.length + 1 := by simp
    rw [hlen'] at ih ⊢
    exact Rt.dictS pre.length css _ rs (by
      have := heap_get_pre pre (layAll (interleave version css rs) (pre.length + 1)) (Obj.dict (pairsFlat (rootsAll (interleave version css rs) (pre.length + 1)))) post
      simpa [List.append_assoc] using this) ih hlen hkok hnd hs1 he1
  | _, _, .dictM a kds fs rs hg hl hlen hkok hgood hnd hs1 he1, pre, post => by
    have ih := rtl_closure cfg version ac h hl (pre ++ [Obj.dict (pairsFlat (rootsAll (interleaveM version kds rs) (pre.length + 1)))]) post
    have e : pre ++ (dictMSpec version kds rs).lay pre.length ++ post =
        (pre ++ [Obj.dict (pairsFlat (rootsAll (interleaveM version kds rs) (pre.length + 1)))]) ++
          layAll (interleaveM version kds rs) (pre ++ [Obj.dict (pairsFlat (rootsAll (interleaveM version kds rs) (pre.length + 1)))]).length ++ post := by
      simp [dictMSpec, List.append_assoc]
    rw [e]
    have hlen' : (pre ++ [Obj.dict (pairsFlat (rootsAll (interleaveM version kds rs) (pre.length + 1)))]).length = pre.length + 1 := by simp
    rw [hlen'] at ih ⊢
    exact Rt.dictM pre.length kds _ rs (by
      have := heap_get_pre pre (layAll (interleaveM version kds rs) (pre.length + 1)) (Obj.dict (pairsFlat (rootsAll (interleaveM version kds rs) (pre.length + 1)))) post
      simpa [List.append_assoc] using this) ih hlen hkok hgood hnd hs1 he1
  | _, _, .tupS a vs rs hg hl hne hv h2 h3, pre, post => by
    have ih := rtl_closure cfg version ac h hl (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]) post
    have e : pre ++ (tupleSSpec rs).lay pre.length ++ post =
        (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]) ++
          layAll rs (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]).length ++ post := by
      simp [tupleSSpec, List.append_assoc]
    rw [e]
    have hlen : (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]).length = pre.length + 1 := by simp
    rw [hlen] at ih ⊢
    exact Rt.tupS pre.length _ rs (by
      have := heap_get_pre pre (layAll rs (pre.length + 1)) (.tuple ((rootsAll rs (pre.length + 1)).map some)) post
      simpa [List.append_assoc] using this) ih hne hv h2 h3
  | _, _, .tupL a vs rs hg hl hne hv hz h3, pre, post => by
    have ih := rtl_closure cfg version ac h hl (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]) post
    have e : pre ++ (tupleLSpec rs).lay pre.length ++ post =
        (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]) ++
          layAll rs (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]).length ++ post := by
      simp [tupleLSpec, List.append_assoc]
    rw [e]
    have hlen : (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]).length = pre.length + 1 := by simp
    rw [hlen] at ih ⊢
    exact Rt.tupL pre.length _ rs (by
      have := heap_get_pre pre (layAll rs (pre.length + 1)) (Obj.tuple ((rootsAll rs (pre.length + 1)).map some)) post
      simpa [List.append_assoc] using this) ih hne hv hz h3
  | _, _, .lst a vs rs hg hl hz h3, pre, post => by
    have ih := rtl_closure cfg version ac h hl (pre ++ [Obj.list ((rootsAll rs (pre.length + 1)).map some)]) post
    have e : pre ++ (listSpec rs).lay pre.length ++ post =
        (pre ++ [Obj.list ((rootsAll rs (pre.length + 1)).map some)]) ++
          layAll rs (pre ++ [Obj.list ((rootsAll rs (pre.length + 1)).map some)]).length ++ post := by
      simp [listSpec, List.append_assoc]
    rw [e]
    have hlen : (pre ++ [Obj.list ((rootsAll rs (pre.length + 1)).map some)]).length = pre.length + 1 := by simp
    rw [hlen] at ih ⊢
    exact Rt.lst pre.length _ rs (by
      have := heap_get_pre pre (layAll rs (pre.length + 1)) (Obj.list ((rootsAll rs (pre.length + 1)).map some)) post
      simpa [List.append_assoc] using this) ih hz h3

theorem rtl_closure (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version ac h vs rs → ∀ (pre post : Heap),
      RtL cfg version ac (pre ++ layAll rs pre.length ++ post) (rootsAll rs pre.length) rs
  | _, _, .nil, pre, post => by
    simpa [layAll, rootsAll] using (RtL.nil : RtL cfg version ac (pre ++ [] ++ post) [] [])
  | _, _, .cons v r vs rs hv hl, pre, post => by
    have hh := rt_closure cfg version ac h hv pre (layAll rs (pre.length + (r.lay pre.length).length) ++ post)
    have ht := rtl_closure cfg version ac h hl (pre ++ r.lay pre.length) post
    have hlen : (pre ++ r.lay pre.length).length = pre.length + (r.lay pre.length).length := by simp
    rw [hlen] at ht
    have e : pre ++ layAll (r :: rs) pre.length ++ post =
        pre ++ r.lay pre.length ++ (layAll rs (pre.length + (r.lay pre.length).length) ++ post) := by
      simp [layAll, List.append_assoc]
    have e2 : pre ++ r.lay pre.length ++ layAll rs (pre.length + (r.lay pre.length).length) ++ post =
        pre ++ r.lay pre.length ++ (layAll rs (pre.length + (r.lay pre.length).length) ++ post) := by
      simp [List.append_assoc]
    rw [e2] at ht
    simp only [rootsAll]
    rw [e]
    exact RtL.cons _ _ _ _ hh ht
end

theorem roundtrip_nested (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (v : Val) (r : RSpec)
    (hu : WGood wcfg) (hrt : Rt cfg version ac h v r) (hst : r.hgt ≤ wcfg.stack)
    (hdep : r.hgt ≤ maxDepth) :
    dumpsCore wcfg h v version ac = .ok r.ser ∧ loadsCore cfg r.ser = .ok (r.root 0, r.lay 0) := by
  have hwf := rt_wf cfg version ac h hrt
  refine ⟨?_, ?_⟩
  · have hw := rt_writes wcfg h version ac hu cfg hrt (3 * wcfg.stack + 5) 0 0 (by omega) (by omega) (by omega)
    unfold dumpsCore dumpsFuel
    obtain ⟨t, ht, hout⟩ := hw { table := if version ≥ 3 then some [] else none }
    rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 5) + 1 by omega]
    show (match (wObject wcfg h version ac (3 * wcfg.stack + 5 + 1) 0 0 false (some v)).run { table := if version ≥ 3 then some [] else none } with
      | .ok (_, s) => Except.ok s.out
      | .error e => Except.error e.toPy) = _
    rw [ht]
    simp [hout]
  · have hok := rt_ok cfg version ac h hrt
    have hN : r.need ≤ 4 * r.ser.length + 7 := by
      have := hwf.1; omega
    exact loads_of_rObject_ge cfg r.ser (r.root 0) _ r.need hN (fun fuel hf => by
      have := hok 0 fuel { data := r.ser } [] (by omega) hf (by simp)
      simpa using this)


theorem roundtrip_code (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (hac : ac = true)
    (hallow : cfg.allowCode = true) (a : Nat) (n1 n2 n3 n4 n5 n6 : Int) (v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 : Val) (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec)
    (hg : h.get a = .code ⟨n1, n2, n3, n4, n5, v0, v1, v2, v3, v4, v5, v6, v7, n6, v8, v9⟩)
    (r1 : -(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) (r2 : -(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31) (r3 : -(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31)
    (r4 : -(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31) (r5 : -(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) (r6 : -(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31)
    (d0 : Rt cfg version ac h v0 c0)
    (d1 : Rt cfg version ac h v1 c1)
    (d2 : Rt cfg version ac h v2 c2)
    (d3 : Rt cfg version ac h v3 c3)
    (d4 : Rt cfg version ac h v4 c4)
    (d5 : Rt cfg version ac h v5 c5)
    (d6 : Rt cfg version ac h v6 c6)
    (d7 : Rt cfg version ac h v7 c7)
    (d8 : Rt cfg version ac h v8 c8)
    (d9 : Rt cfg version ac h v9 c9)
    (hnc : ∀ (H : Heap), cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)
      (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)) = .ok ())
    (hu : WGood wcfg)
    (hst : hgtSeq [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] + 1 ≤ wcfg.stack)
    (hdep : hgtSeq [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] + 1 ≤ maxDepth) :
    dumpsCore wcfg h (.ref a) version ac = .ok (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser ∧
    loadsCore cfg (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser =
      .ok ((codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root 0,
        (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).lay 0) := by
  have hs := hgtSeq_ge [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9]
  refine ⟨?_, ?_⟩
  · have hF : wcfg.stack + 0 ≤ 3 * wcfg.stack + 3 := by omega
    have w0 := rt_writes wcfg h version ac hu cfg d0 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c0 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c0 (by simp); omega) (by have := hs c0 (by simp); omega)
    have w1 := rt_writes wcfg h version ac hu cfg d1 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c1 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c1 (by simp); omega) (by have := hs c1 (by simp); omega)
    have w2 := rt_writes wcfg h version ac hu cfg d2 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c2 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c2 (by simp); omega) (by have := hs c2 (by simp); omega)
    have w3 := rt_writes wcfg h version ac hu cfg d3 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c3 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c3 (by simp); omega) (by have := hs c3 (by simp); omega)
    have w4 := rt_writes wcfg h version ac hu cfg d4 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c4 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c4 (by simp); omega) (by have := hs c4 (by simp); omega)
    have w5 := rt_writes wcfg h version ac hu cfg d5 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c5 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c5 (by simp); omega) (by have := hs c5 (by simp); omega)
    have w6 := rt_writes wcfg h version ac hu cfg d6 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c6 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c6 (by simp); omega) (by have := hs c6 (by simp); omega)
    have w7 := rt_writes wcfg h version ac hu cfg d7 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c7 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c7 (by simp); omega) (by have := hs c7 (by simp); omega)
    have w8 := rt_writes wcfg h version ac hu cfg d8 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c8 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c8 (by simp); omega) (by have := hs c8 (by simp); omega)
    have w9 := rt_writes wcfg h version ac hu cfg d9 (3 * wcfg.stack + 3) (0 + 1) (0 + 1)
      (by have := hs c9 (by simp); simp [maxDepth] at hdep ⊢; omega) (by have := hs c9 (by simp); omega) (by have := hs c9 (by simp); omega)
    have K := code_writes wcfg h version ac hac a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg (hu.1 _) 0 0 (3 * wcfg.stack + 3)
      (by simp [maxDepth]) (by omega) w0 w1 w2 w3 w4 w5 w6 w7 w8 w9
    unfold dumpsCore dumpsFuel
    obtain ⟨t, ht, hout⟩ := K { table := if version ≥ 3 then some [] else none }
    rw [show 3 * wcfg.stack + 6 = (3 * wcfg.stack + 3 + 2) + 1 by omega]
    show (match (wObject wcfg h version ac (3 * wcfg.stack + 3 + 2 + 1) 0 0 false (some (.ref a))).run { table := if version ≥ 3 then some [] else none } with
      | .ok (_, s) => Except.ok s.out
      | .error e => Except.error e.toPy) = _
    rw [ht]
    simp [hout]
  · have hok := codeSpec_ok cfg hallow n1 n2 n3 n4 n5 n6 r1 r2 r3 r4 r5 r6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9
      (rt_ok cfg version ac h d0) (rt_ok cfg version ac h d1) (rt_ok cfg version ac h d2) (rt_ok cfg version ac h d3) (rt_ok cfg version ac h d4) (rt_ok cfg version ac h d5) (rt_ok cfg version ac h d6) (rt_ok cfg version ac h d7) (rt_ok cfg version ac h d8) (rt_ok cfg version ac h d9) hnc
    have w0f := rt_wf cfg version ac h d0
    have w1f := rt_wf cfg version ac h d1
    have w2f := rt_wf cfg version ac h d2
    have w3f := rt_wf cfg version ac h d3
    have w4f := rt_wf cfg version ac h d4
    have w5f := rt_wf cfg version ac h d5
    have w6f := rt_wf cfg version ac h d6
    have w7f := rt_wf cfg version ac h d7
    have w8f := rt_wf cfg version ac h d8
    have w9f := rt_wf cfg version ac h d9
    have l4 : ∀ x : Int, (longLE x).length = 4 := fun _ => rfl
    unfold RSpec.wf at w0f w1f w2f w3f w4f w5f w6f w7f w8f w9f
    have hN : (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).need ≤
        4 * (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser.length + 7 := by
      simp only [codeSpec, List.length_cons, List.length_append, l4]
      omega
    exact loads_of_rObject_ge cfg _ _ _ _ hN (fun fuel hf => by
      have := hok 0 fuel { data := (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser } [] (by simp [maxDepth, codeSpec] at hdep ⊢; omega) hf (by simp)
      simpa using this)

theorem rt_self (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) {v : Val} {r : RSpec} (d : Rt cfg version ac h v r) :
    Rt cfg version ac (r.lay 0) (r.root 0) r := by
  have := rt_closure cfg version ac h d [] []
  simpa using this

/-- **Nested tuples and lists of atoms.** For every value that is a tree of atoms (`None`, `StopIteration`,
`Ellipsis`, `False`, `True`), tuples of at least one item (written `)` with a byte count from version 4 below 256
items, `(` with a 32-bit count otherwise) and lists (`[`), each within `SIZE32_MAX` and the reader's allocation cap,
no object being shared (`wcfg.unique`, so no `FLAG_REF`), and nested at most as deep as the writer's C stack and
`MAX_MARSHAL_STACK_DEPTH` allow: `marshal.dumps` writes exactly the bytes `r.ser`, `marshal.loads` of those bytes
gives the value `r.root 0` in the heap `r.lay 0`, and that heap realizes a tree with the same shape and the same
atoms (`Rt`). The reader specification `r.ok` holds from any state, with the fuel and depth it needs. -/
def NestedRoundTrips : Prop :=
  (∀ (cfg : Cfg) (version : Int) (ac : Bool) (h : Heap) (v : Val) (r : RSpec), Rt cfg version ac h v r → r.ok cfg) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (v : Val) (r : RSpec),
    WGood wcfg → Rt cfg version ac h v r → r.hgt ≤ wcfg.stack → r.hgt ≤ maxDepth →
    dumpsCore wcfg h v version ac = .ok r.ser ∧ loadsCore cfg r.ser = .ok (r.root 0, r.lay 0) ∧
      Rt cfg version ac (r.lay 0) (r.root 0) r)

theorem nestedRoundTrips_proven : NestedRoundTrips :=
  ⟨fun cfg version ac h v r d => rt_ok cfg version ac h d,
   fun wcfg cfg h version ac v r hu d hst hdep =>
     ⟨(roundtrip_nested wcfg cfg h version ac v r hu d hst hdep).1,
      (roundtrip_nested wcfg cfg h version ac v r hu d hst hdep).2, rt_self cfg version ac h d⟩⟩


/-- **Code objects whose fields are trees.** For a code object of the heap with six 32-bit integer fields and ten
object fields (code, consts, names, localsplusnames, localspluskinds, filename, name, qualname, linetable,
exceptiontable) that are each a tree of atoms, tuples, lists, ints, bytes, floats, complex numbers or strings with no
shared object (`Rt`), written with `allow_code=True` and read by a reader that allows code and whose code constructor
(`Cfg.newCode`, the model of `_PyCode_New`) accepts the fields it is given: `marshal.dumps` writes exactly
`TYPE_CODE`, the six integers and the fields in the order of `w_complex_object`, and `marshal.loads` of those bytes
reads the code object (allocated after everything its fields allocate) and returns it. -/
def CodeRoundTrip : Prop :=
  ∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool), ac = true → cfg.allowCode = true →
    ∀ (a : Nat) (n1 n2 n3 n4 n5 n6 : Int) (v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 : Val) (c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 : RSpec),
    h.get a = .code ⟨n1, n2, n3, n4, n5, v0, v1, v2, v3, v4, v5, v6, v7, n6, v8, v9⟩ →
    (-(2 ^ 31) ≤ n1 ∧ n1 < 2 ^ 31) → (-(2 ^ 31) ≤ n2 ∧ n2 < 2 ^ 31) → (-(2 ^ 31) ≤ n3 ∧ n3 < 2 ^ 31) →
    (-(2 ^ 31) ≤ n4 ∧ n4 < 2 ^ 31) → (-(2 ^ 31) ≤ n5 ∧ n5 < 2 ^ 31) → (-(2 ^ 31) ≤ n6 ∧ n6 < 2 ^ 31) →
    Rt cfg version ac h v0 c0 → Rt cfg version ac h v1 c1 → Rt cfg version ac h v2 c2 → Rt cfg version ac h v3 c3 → Rt cfg version ac h v4 c4 → Rt cfg version ac h v5 c5 → Rt cfg version ac h v6 c6 → Rt cfg version ac h v7 c7 → Rt cfg version ac h v8 c8 → Rt cfg version ac h v9 c9 →
    (∀ (H : Heap), cfg.newCode (H ++ layAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)
      (codeFieldsOf n1 n2 n3 n4 n5 n6 (rootsAll [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] H.length)) = .ok ()) →
    WGood wcfg → hgtSeq [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] + 1 ≤ wcfg.stack → hgtSeq [c0, c1, c2, c3, c4, c5, c6, c7, c8, c9] + 1 ≤ maxDepth →
    dumpsCore wcfg h (.ref a) version ac = .ok (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser ∧
    loadsCore cfg (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).ser =
      .ok ((codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).root 0, (codeSpec n1 n2 n3 n4 n5 n6 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9).lay 0)

theorem codeRoundTrip_proven : CodeRoundTrip := by
  intro wcfg cfg h version ac hac hallow a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg r1 r2 r3 r4 r5 r6 d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 hnc hu hst hdep
  exact roundtrip_code wcfg cfg h version ac hac hallow a n1 n2 n3 n4 n5 n6 v0 v1 v2 v3 v4 v5 v6 v7 v8 v9 c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 hg r1 r2 r3 r4 r5 r6 d0 d1 d2 d3 d4 d5 d6 d7 d8 d9 hnc hu hst hdep

end PyLean.Pickle.Marshal
