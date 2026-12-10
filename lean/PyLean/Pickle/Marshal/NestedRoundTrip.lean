import PyLean.Pickle.Marshal.NestedReader

/-!
# Nested tuples and lists of atoms: `marshal.loads (marshal.dumps v)` has the shape of `v`

`Rt cfg version h v r` says that, in the heap `h`, the value `v` is a tree of atoms, tuples and lists (every
tuple and list within the sizes the writer and the reader allow), and `r` is its `RSpec`: the bytes it is written
as and the objects it adds to a heap when read.  `rt_writes` walks `wObject` over any such tree, with no object
shared (`wcfg.unique`, so `w_ref` writes no `FLAG_REF`); `rt_ok` walks `rObject` over the bytes with the specs of
the children; `rt_closure` says that the heap the reader builds realizes the same tree.
-/
namespace PyLean.Pickle.Marshal
open PyLean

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
/-- `Rt cfg version h v r`: in the heap `h`, the value `v` is a tree of atoms, tuples and lists whose bytes and
reader specification are `r`, with every container within the sizes the writer (a 32-bit count, a byte count
below version 4's 256) and the reader (`cfg.maxSlots`) allow. -/
inductive Rt (cfg : Cfg) (version : Int) (h : Heap) : Val → RSpec → Prop
  | atom (v : Val) (hv : AtomB v) : Rt cfg version h v (atomSpec v)
  | leaf (a : Nat) (o : Obj) (sp : RSpec) (hg : h.get a = o) (hs : LeafSpec cfg version o sp) :
      Rt cfg version h (.ref a) sp
  | tupS (a : Nat) (vs : List Val) (rs : List RSpec) (hg : h.get a = .tuple (vs.map some))
      (hl : RtL cfg version h vs rs) (hne : rs ≠ []) (hv : 4 ≤ version) (h2 : rs.length < 256)
      (h3 : rs.length ≤ cfg.maxSlots) : Rt cfg version h (.ref a) (tupleSSpec rs)
  | tupL (a : Nat) (vs : List Val) (rs : List RSpec) (hg : h.get a = .tuple (vs.map some))
      (hl : RtL cfg version h vs rs) (hne : rs ≠ []) (hv : ¬ (4 ≤ version ∧ rs.length < 256))
      (hz : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
      Rt cfg version h (.ref a) (tupleLSpec rs)
  | lst (a : Nat) (vs : List Val) (rs : List RSpec) (hg : h.get a = .list (vs.map some))
      (hl : RtL cfg version h vs rs) (hz : (rs.length : Int) ≤ size32Max) (h3 : rs.length ≤ cfg.maxSlots) :
      Rt cfg version h (.ref a) (listSpec rs)
inductive RtL (cfg : Cfg) (version : Int) (h : Heap) : List Val → List RSpec → Prop
  | nil : RtL cfg version h [] []
  | cons (v : Val) (r : RSpec) (vs : List Val) (rs : List RSpec) (hv : Rt cfg version h v r)
      (hl : RtL cfg version h vs rs) : RtL cfg version h (v :: vs) (r :: rs)
end

theorem RtL.length_eq {cfg : Cfg} {version : Int} {h : Heap} : ∀ {vs : List Val} {rs : List RSpec},
    RtL cfg version h vs rs → vs.length = rs.length
  | _, _, .nil => rfl
  | _, _, .cons v r vs rs _ hl => by simp [RtL.length_eq hl]

mutual
theorem rt_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hu : ∀ x, wcfg.unique x = true) (cfg : Cfg) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version h v r → ∀ (fuel depth cstack : Nat), depth + r.hgt ≤ maxDepth →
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
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu _)
      (by show objInterned (h.get a) = false; rw [hg]; exact hs.noint) (by omega) (by omega) _ ?_
    exact hs.W wcfg h ac (g + 1) (depth + 1) (cstack + 1) a hg
  | _, _, .tupS a vs rs hg hl hne hv h2 h3, fuel, depth, cstack, hd, hc, hf => by
    have hs := hgtSeq_ge rs
    simp only [tupleSSpec] at hd hc hf ⊢
    obtain ⟨g, rfl⟩ : ∃ g, fuel = g + 2 := ⟨fuel - 2, by omega⟩
    have hlen : vs.length = rs.length := hl.length_eq
    have hit := rtl_writes wcfg h version ac hu cfg hl g (depth + 1) (cstack + 1)
      (fun r hr => ⟨by have := hs r hr; omega, by have := hs r hr; omega, by have := hs r hr; omega⟩)
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu _) (by simp [isInternedStr, hg])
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
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu _) (by simp [isInternedStr, hg])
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
    refine wObject_node_writes wcfg h version ac (g + 2) depth cstack a (hu _) (by simp [isInternedStr, hg])
      (by omega) (by omega) _ ?_
    rw [wComplexObject]
    simp only [hg, hlen, List.length_map]
    have := (Writes.out (wByte_writes (91 + 0))).seq ((Writes.out (wSize_writes rs.length hz)).seq hit)
    refine WritesOut.congr this ?_
    simp

theorem rtl_writes (wcfg : WCfg) (h : Heap) (version : Int) (ac : Bool) (hu : ∀ x, wcfg.unique x = true) (cfg : Cfg) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version h vs rs → ∀ (fuel depth cstack : Nat),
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
end

mutual
theorem rt_ok (cfg : Cfg) (version : Int) (h : Heap) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version h v r → r.ok cfg
  | _, _, .atom v hv => atomSpec_ok cfg v hv
  | _, _, .leaf a o sp hg hs => hs.R
  | _, _, .tupS a vs rs hg hl hne hv h2 h3 => tupleSSpec_ok cfg rs (rtl_ok cfg version h hl) hne h2 h3
  | _, _, .tupL a vs rs hg hl hne hv hz h3 => tupleLSpec_ok cfg rs (rtl_ok cfg version h hl) hne hz h3
  | _, _, .lst a vs rs hg hl hz h3 => listSpec_ok cfg rs (rtl_ok cfg version h hl) hz h3

theorem rtl_ok (cfg : Cfg) (version : Int) (h : Heap) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version h vs rs → ∀ r ∈ rs, r.ok cfg
  | _, _, .nil => by intro r hr; simp at hr
  | _, _, .cons v r vs rs hv hl => by
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with hq | hq
    · exact hq ▸ rt_ok cfg version h hv
    · exact rtl_ok cfg version h hl q hq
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
theorem rt_wf (cfg : Cfg) (version : Int) (h : Heap) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version h v r → r.wf
  | _, _, .atom v hv => by simp [RSpec.wf, atomSpec]
  | _, _, .leaf a o sp hg hs => hs.wf
  | _, _, .tupS a vs rs hg hl hne hv h2 h3 => by
    have := needSeq_le rs (rtl_wf cfg version h hl)
    simp only [RSpec.wf, tupleSSpec, List.length_cons]; omega
  | _, _, .tupL a vs rs hg hl hne hv hz h3 => by
    have := needSeq_le rs (rtl_wf cfg version h hl)
    have hl4 : (longLE (rs.length : Int)).length = 4 := rfl
    simp only [RSpec.wf, tupleLSpec, List.length_cons, List.length_append, hl4]; omega
  | _, _, .lst a vs rs hg hl hz h3 => by
    have := needSeq_le rs (rtl_wf cfg version h hl)
    have hl4 : (longLE (rs.length : Int)).length = 4 := rfl
    simp only [RSpec.wf, listSpec, List.length_cons, List.length_append, hl4]; omega

theorem rtl_wf (cfg : Cfg) (version : Int) (h : Heap) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version h vs rs → ∀ r ∈ rs, r.wf
  | _, _, .nil => by intro r hr; simp at hr
  | _, _, .cons v r vs rs hv hl => by
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with hq | hq
    · exact hq ▸ rt_wf cfg version h hv
    · exact rtl_wf cfg version h hl q hq
end

theorem heap_get_pre (pre t : Heap) (o : Obj) (post : Heap) :
    Heap.get (pre ++ (o :: t) ++ post) pre.length = o := by
  simp [Heap.get, List.getD]

mutual
theorem rt_closure (cfg : Cfg) (version : Int) (h : Heap) :
    ∀ {v : Val} {r : RSpec}, Rt cfg version h v r → ∀ (pre post : Heap),
      Rt cfg version (pre ++ r.lay pre.length ++ post) (r.root pre.length) r
  | _, _, .atom v hv, pre, post => by
    simpa [atomSpec] using (Rt.atom v hv : Rt cfg version (pre ++ [] ++ post) v (atomSpec v))
  | _, _, .leaf a o sp hg hs, pre, post => by
    have e : pre ++ sp.lay pre.length ++ post = pre ++ (o :: []) ++ post := by rw [hs.lay]
    rw [e, hs.root]
    exact Rt.leaf pre.length o sp (by simpa using heap_get_pre pre [] o post) hs
  | _, _, .tupS a vs rs hg hl hne hv h2 h3, pre, post => by
    have ih := rtl_closure cfg version h hl (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]) post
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
    have ih := rtl_closure cfg version h hl (pre ++ [Obj.tuple ((rootsAll rs (pre.length + 1)).map some)]) post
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
    have ih := rtl_closure cfg version h hl (pre ++ [Obj.list ((rootsAll rs (pre.length + 1)).map some)]) post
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

theorem rtl_closure (cfg : Cfg) (version : Int) (h : Heap) :
    ∀ {vs : List Val} {rs : List RSpec}, RtL cfg version h vs rs → ∀ (pre post : Heap),
      RtL cfg version (pre ++ layAll rs pre.length ++ post) (rootsAll rs pre.length) rs
  | _, _, .nil, pre, post => by
    simpa [layAll, rootsAll] using (RtL.nil : RtL cfg version (pre ++ [] ++ post) [] [])
  | _, _, .cons v r vs rs hv hl, pre, post => by
    have hh := rt_closure cfg version h hv pre (layAll rs (pre.length + (r.lay pre.length).length) ++ post)
    have ht := rtl_closure cfg version h hl (pre ++ r.lay pre.length) post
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
    (hu : ∀ x, wcfg.unique x = true) (hrt : Rt cfg version h v r) (hst : r.hgt ≤ wcfg.stack)
    (hdep : r.hgt ≤ maxDepth) :
    dumpsCore wcfg h v version ac = .ok r.ser ∧ loads cfg r.ser = .ok (r.root 0, r.lay 0) := by
  have hwf := rt_wf cfg version h hrt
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
  · have hok := rt_ok cfg version h hrt
    have hN : r.need ≤ 4 * r.ser.length + 7 := by
      have := hwf.1; omega
    exact loads_of_rObject_ge cfg r.ser (r.root 0) _ r.need hN (fun fuel hf => by
      have := hok 0 fuel { data := r.ser } [] (by omega) hf (by simp)
      simpa using this)

theorem rt_self (cfg : Cfg) (version : Int) (h : Heap) {v : Val} {r : RSpec} (d : Rt cfg version h v r) :
    Rt cfg version (r.lay 0) (r.root 0) r := by
  have := rt_closure cfg version h d [] []
  simpa using this

/-- **Nested tuples and lists of atoms.** For every value that is a tree of atoms (`None`, `StopIteration`,
`Ellipsis`, `False`, `True`), tuples of at least one item (written `)` with a byte count from version 4 below 256
items, `(` with a 32-bit count otherwise) and lists (`[`), each within `SIZE32_MAX` and the reader's allocation cap,
no object being shared (`wcfg.unique`, so no `FLAG_REF`), and nested at most as deep as the writer's C stack and
`MAX_MARSHAL_STACK_DEPTH` allow: `marshal.dumps` writes exactly the bytes `r.ser`, `marshal.loads` of those bytes
gives the value `r.root 0` in the heap `r.lay 0`, and that heap realizes a tree with the same shape and the same
atoms (`Rt`). The reader specification `r.ok` holds from any state, with the fuel and depth it needs. -/
def NestedRoundTrips : Prop :=
  (∀ (cfg : Cfg) (version : Int) (h : Heap) (v : Val) (r : RSpec), Rt cfg version h v r → r.ok cfg) ∧
  (∀ (wcfg : WCfg) (cfg : Cfg) (h : Heap) (version : Int) (ac : Bool) (v : Val) (r : RSpec),
    (∀ x, wcfg.unique x = true) → Rt cfg version h v r → r.hgt ≤ wcfg.stack → r.hgt ≤ maxDepth →
    dumpsCore wcfg h v version ac = .ok r.ser ∧ loads cfg r.ser = .ok (r.root 0, r.lay 0) ∧
      Rt cfg version (r.lay 0) (r.root 0) r)

theorem nestedRoundTrips_proven : NestedRoundTrips :=
  ⟨fun cfg version h v r d => rt_ok cfg version h d,
   fun wcfg cfg h version ac v r hu d hst hdep =>
     ⟨(roundtrip_nested wcfg cfg h version ac v r hu d hst hdep).1,
      (roundtrip_nested wcfg cfg h version ac v r hu d hst hdep).2, rt_self cfg version h d⟩⟩

end PyLean.Pickle.Marshal
