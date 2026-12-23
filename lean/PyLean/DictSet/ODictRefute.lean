import PyLean.DictSet.Findings
import PyLean.DictSet.DictProps

/-!
Symbolic refutation of `OdictTwinsAgree` (`¬ OdictTwinsAgree`).
`pyodSetItem` (`Lib/collections/__init__.py:119-131`) updates `self.__map` and `self.__root`
before `dict.__setitem__` with no rollback on `MemoryError`, while `odictSetItemKnownHash`
(`Objects/odictobject.c:1636-1652`) updates `dict` first. With independent `P.isStr` / `Q.isStr`
at `M0 := usableFraction (2 ^ 62) + 1`, C ends with `nodes.length ≤ M0` and Py with `M0 + 1`.
-/

namespace PyLean.DictSet
open PyLean

private def M0 : Nat := 3074457345618258603

private def mkP {σ : Type} (f : Nat → Bool) : Proto Nat σ :=
  { hash := fun k => .ok (k : Int), isStr := f, isStrLike := fun _ => false,
    strEq := (· == ·), reprStr := fun _ => "", repr := fun _ => .ok "",
    typeName := fun _ => "", eq := fun a b s => (.ok (a == b), s) }

private def pF (k : Nat) : Bool := decide (k < M0)
private def qF (_ : Nat) : Bool := true
private abbrev pProto : Proto Nat (PyDict Nat Nat) := mkP pF
private abbrev qProto : Proto Nat (PyDict Nat Nat) := mkP qF

private theorem mkP_hash {σ : Type} (f : Nat → Bool) (k : Nat) :
    (mkP (σ := σ) f).hash k = .ok (k : Int) := rfl
private theorem mkP_eff {σ : Type} (f : Nat → Bool) (k : Nat) (s : σ) :
    (mkP (σ := σ) f).hashEff k s = s := rfl

private theorem mkP_honest {V : Type} (f : Nat → Bool) :
    Honest (mkP (σ := PyDict Nat V) f) Nat.cast (· == ·) where
  hash_ok _ := rfl
  eq_ok _ _ _ := rfl
  str_eq _ _ _ _ := rfl
  refl _ := by simp
  symm a b := by
    cases h1 : (a == b) <;> cases h2 : (b == a) <;> simp_all [beq_iff_eq]
  trans a b c h1 h2 := by
    simp only [beq_iff_eq] at h1 h2 ⊢; exact h1.trans h2
  hash_cons a b h := by simp only [beq_iff_eq] at h; exact congrArg Nat.cast h

private theorem usable62 : usableFraction (2 ^ 62) = M0 - 1 := by decide
private theorem usable63 : usableFraction (2 ^ 63) = 6148914691236517205 := by decide

private theorem bitLen_le63 (n : Nat) (h : n < 2 ^ 63) : bitLength n ≤ 63 := by
  unfold bitLength; split
  · omega
  · have hn : n ≠ 0 := by intro h0; subst h0; simp_all
    have := (Nat.log2_lt hn).mpr h; omega

private theorem not_tooBig_lt (u : Nat) (hu : u < M0) : ¬ TooBig u := by
  unfold TooBig calculateLog2Keysize growthRate PyDict_MINSIZE
  have hb := bitLen_le63 (max (u * 3) 8 - 1) (by unfold M0 at hu; omega)
  omega

private theorem tooBig_M0 : TooBig M0 := by
  have hM : max (growthRate M0) PyDict_MINSIZE - 1 = 2 ^ 63 := by decide
  unfold TooBig calculateLog2Keysize
  rw [hM]; unfold bitLength; split
  · rename_i h0; omega
  · have : 63 ≤ Nat.log2 (2 ^ 63) := (Nat.le_log2 (by omega)).mpr (Nat.le_refl _)
    omega

private theorem usable_mono {a b : Nat} (h : a ≤ b) : usableFraction a ≤ usableFraction b := by
  simp only [usableFraction, Nat.shiftLeft_eq]; omega

private theorem assocGet_none {V : Type} (l : List (Nat × V)) (k : Nat) :
    assocGet (· == ·) l k = none ↔ ∀ p ∈ l, p.1 ≠ k := by
  simp only [assocGet, Option.map_eq_none_iff, List.find?_eq_none]
  constructor <;> intro h p hp
  · have := h p hp; simp_all [beq_iff_eq]
  · simp [beq_iff_eq, h p hp]

private def UniDict {V : Type} (f : Nat → Bool) (d : PyDict Nat V) (n : Nat) : Prop :=
  ∃ k, d.body = .combined k ∧ WF Nat.cast (· == ·) f k ∧
    d.used = (liveEntries k).length ∧ d.used = n ∧ k.kind = .unicode ∧
    k.usable + (n : Int) = (usableFraction k.size : Int) ∧
    (∀ x, assocGet (· == ·) (dictAssoc d) x = none ↔ n ≤ x)

private theorem UniDict.inv {V : Type} {f : Nat → Bool} {d : PyDict Nat V} {n : Nat}
    (h : UniDict f d n) : DictInv Nat.cast (· == ·) f d := by
  obtain ⟨k, hb, w, hu, _, _, _, _⟩ := h; exact ⟨⟨k, hb, w, hu⟩⟩

private theorem uni_new {V : Type} (f : Nat → Bool) (id : Nat) :
    UniDict f ({ ident := id } : PyDict Nat V) 0 :=
  ⟨emptyKeys, rfl, wf_empty Nat.cast (· == ·) f, by simp [liveEntries, emptyKeys], rfl, rfl,
   by simp [emptyKeys, Keys.size, usableFraction],
   fun _ => by simp [assocGet, dictAssoc, Keys.items, liveEntries, emptyKeys]⟩

private theorem resize_uni {V : Type} (mp mp' : PyDict Nat V) (k : Keys Nat V) (l2 : Nat)
    (hb : mp.body = .combined k) (hk : k.kind = .unicode)
    (hr : dictResize l2 true mp = (.ok (), mp')) :
    ∃ k', mp'.body = .combined k' ∧ k'.kind = .unicode ∧
      k'.usable = (usableFraction k'.size : Int) - mp.used := by
  unfold dictResize at hr; simp only [hb, Body.isUnicode, Body.kind, hk] at hr
  split at hr
  · simp at hr
  · split at hr
    · simp at hr
    · cases (Prod.mk.inj hr).2; exact ⟨_, rfl, rfl, rfl⟩

private theorem append_ku {V : Type} (k k' : Keys Nat V) (key : Nat) (h : Int) (v : V)
    (hr : appendEntry k key h v = .ok k') :
    k'.kind = k.kind ∧ k'.size = k.size ∧ k'.usable = k.usable - 1 := by
  unfold appendEntry at hr; split at hr
  · cases hr; exact ⟨rfl, rfl, rfl⟩
  · simp at hr

private theorem no_ent_eq {V : Type} {d : PyDict Nat V} {k : Keys Nat V} {n key : Nat}
    (hb : d.body = .combined k) (hg : ∀ x, assocGet (· == ·) (dictAssoc d) x = none ↔ n ≤ x)
    (hle : n ≤ key) : ∀ ix e, k.entry ix = some e → (e.key == key) = false := by
  intro ix e he
  cases hq : (e.key == key) with
  | false => rfl
  | true =>
    have hn := (hg key).mpr hle
    rw [dictAssoc, hb, assocGet_none] at hn
    exact absurd (beq_iff_eq.mp hq)
      (hn (e.key, e.value) (List.mem_map.mpr ⟨e, (mem_live k e).mpr ⟨ix, he⟩, rfl⟩))

private theorem uni_set {V : Type} (f : Nat → Bool) (d : PyDict Nat V) (n : Nat) (v : V)
    (hd : UniDict f d n) (hn : n < M0) (hs : f n = true) :
    ∃ d', dictSetItem (mkP f) n v d = (.ok (), d') ∧ UniDict f d' (n + 1) := by
  have hH := mkP_honest (V := V) f
  have hi := hd.inv
  obtain ⟨k, hb, w, hu, hused, hk, hus, hget⟩ := hd
  rcases dictSetItem_spec hH d hi n v with ⟨hbig, _⟩ | ⟨d', hres, hi', hassoc⟩
  · exact absurd (hused ▸ hbig) (not_tooBig_lt n hn)
  obtain ⟨k', hb', w', hu'⟩ := hi'.wf
  have hnn : assocGet (· == ·) (dictAssoc d) n = none := (hget n).mpr (Nat.le_refl n)
  have hany : (dictAssoc d).any (fun p => p.1 == n) = false := by
    rw [assocGet_none] at hnn
    cases ha : (dictAssoc d).any (fun p => p.1 == n) with
    | false => rfl
    | true =>
      obtain ⟨p, hp, hpe⟩ := List.any_eq_true.mp ha
      exact absurd (beq_iff_eq.mp hpe) (hnn p hp)
  have hassoc' : dictAssoc d' = dictAssoc d ++ [(n, v)] := by simpa [assocSet, hany] using hassoc
  have hlen' : d'.used = n + 1 := by
    have h1 : (dictAssoc d').length = (dictAssoc d).length + 1 := by rw [hassoc']; simp
    simp only [dictAssoc, hb', hb, Keys.items, List.length_map] at h1; omega
  have hget' : ∀ x, assocGet (· == ·) (dictAssoc d') x = none ↔ n + 1 ≤ x := by
    intro x; rw [hassoc', assocGet_none]; constructor
    · intro ha
      have hne : n ≠ x := ha (n, v) (by simp)
      have := (hget x).mp ((assocGet_none _ _).mpr fun p hp => ha p (by simp [hp])); omega
    · intro hle p hp
      simp only [List.mem_append, List.mem_singleton] at hp
      rcases hp with hp | rfl
      · exact (assocGet_none _ _).mp ((hget x).mpr (by omega)) p hp
      · omega
  have hku : k'.kind = .unicode ∧ k'.usable + (n + 1 : Int) = (usableFraction k'.size : Int) := by
    have hr := hres
    simp only [dictSetItem, mkP_hash, mkP_eff] at hr
    by_cases hE : d.body.isEmptyKeys = true
    · simp only [hE, ↓reduceIte, insertToEmptyDict] at hr
      have hlog0 : k.log2Size = 0 := by simpa [Body.isEmptyKeys, Body.log2Size, hb] using hE
      have hn0 : n = 0 := by
        have hnn := w.usableNN
        have huf : usableFraction k.size = 0 := by simp [Keys.size, hlog0, usableFraction]
        omega
      cases (Prod.mk.inj hr).2; simp only [Body.combined.injEq] at hb'; subst hb'
      exact ⟨by simp [Keys.setIndex, newKeysObject, mkP, hs],
             by simp [Keys.setIndex, newKeysObject, Keys.size, PyDict_LOG_MINSIZE, hn0]⟩
    · simp only [hE, Bool.false_eq_true, ↓reduceIte] at hr
      simp only [insertDict, hb] at hr
      rw [lookup_missing hH d k hb w n (no_ent_eq hb hget (Nat.le_refl n))] at hr
      have hA : ((Body.combined k : Body Nat V).isUnicode && !(mkP (σ := PyDict Nat V) f).toKeyOps.isStr n) = false := by
        simp [mkP, hs]
      simp only [insertAfterLookup, insertCombinedDict, hb, hA, Bool.false_eq_true, ↓reduceIte] at hr
      by_cases hB : k.usable ≤ 0
      · simp only [Body.usable, hB, ↓reduceIte] at hr
        rcases insertionResize_spec hH d k hb w hu true with ⟨hbig, _⟩ | ⟨k1, h1, _, _, hu1, _, _⟩
        · exact absurd (hused ▸ hbig) (not_tooBig_lt n hn)
        · have h1d : dictResize (calculateLog2Keysize (growthRate d.used)) true d =
              (.ok (), { d with nextId := d.nextId + 1, body := .combined k1 }) := h1
          obtain ⟨k1', h1b, h1k, h1u⟩ := resize_uni d _ k _ hb hk h1d
          simp only [Body.combined.injEq] at h1b; subst h1b
          rw [h1] at hr
          cases happ : appendEntry k1 n (n : Int) v with
          | error _ => simp [happ] at hr
          | ok k2 =>
            simp only [happ] at hr; cases (Prod.mk.inj hr).2
            simp only [Body.combined.injEq] at hb'; subst hb'
            obtain ⟨ak, asz, au⟩ := append_ku k1 k2 n (n : Int) v happ
            exact ⟨ak.trans h1k, by rw [au, h1u, asz, hused]; omega⟩
      · simp only [Body.usable, hB, ↓reduceIte] at hr
        simp only [hb] at hr
        cases happ : appendEntry k n (n : Int) v with
        | error _ => simp [happ] at hr
        | ok k2 =>
          simp only [happ] at hr; cases (Prod.mk.inj hr).2
          simp only [Body.combined.injEq] at hb'; subst hb'
          obtain ⟨ak, asz, au⟩ := append_ku k k2 n (n : Int) v happ
          exact ⟨ak.trans hk, by rw [au, asz]; omega⟩
  exact ⟨d', hres, k', hb', w', hu', hlen', hku.1, hku.2, hget'⟩

private theorem setKnown_eq {V : Type} (f : Nat → Bool) (k : Nat) (v : V) (d : PyDict Nat V) :
    dictSetItemKnownHash (mkP f) k v (k : Int) d = dictSetItem (mkP f) k v d := by
  by_cases h : d.body.isEmptyKeys = true <;>
    simp [dictSetItemKnownHash, dictSetItem, mkP_hash, mkP_eff, M.bind_run, M.get_run, h]

private theorem uni_M0 {V : Type} {f : Nat → Bool} {d : PyDict Nat V} (hd : UniDict f d M0) :
    ∃ k, d.body = .combined k ∧ WF Nat.cast (· == ·) f k ∧ k.kind = .unicode ∧
      k.log2Size = 63 ∧ 0 < k.usable ∧ ∀ ix e, k.entry ix = some e → (e.key == M0) = false := by
  obtain ⟨k, hb, w, _, _, hk, hus, hg⟩ := hd
  have hlt := w.small
  have hlog : k.log2Size = 63 := by
    by_cases hle : k.log2Size ≤ 62
    · have hf : usableFraction k.size ≤ M0 - 1 :=
        usable62 ▸ usable_mono (Nat.pow_le_pow_right (by omega) hle)
      have := w.usableNN; unfold M0 at hf hus; omega
    · omega
  have hpos : 0 < k.usable := by
    have hsz : k.size = 2 ^ 63 := by simp [Keys.size, hlog]
    rw [hsz, usable63] at hus; unfold M0 at hus; omega
  exact ⟨k, hb, w, hk, hlog, hpos, no_ent_eq hb hg (Nat.le_refl M0)⟩

private theorem set_p_M0 (d : PyDict Nat Nat) (hd : UniDict pF d M0) :
    dictSetItem pProto M0 0 d = (.error memoryError, d) := by
  have hused : d.used = M0 := by obtain ⟨_, _, _, _, hu, _, _, _⟩ := hd; exact hu
  obtain ⟨k, hb, w, hk, hlog, _, hno⟩ := uni_M0 hd
  have hne : d.body.isEmptyKeys = false := by simp [Body.isEmptyKeys, Body.log2Size, hb, hlog]
  have hlk := lookup_missing (mkP_honest pF) d k hb w M0 hno
  simp only [dictSetItem, mkP_hash, mkP_eff, hne, Bool.false_eq_true, ↓reduceIte]
  simp only [insertDict, hb]
  rw [hlk]
  have hcond : ((Body.combined k : Body Nat Nat).isUnicode && !pProto.toKeyOps.isStr M0) = true := by
    simp [Body.isUnicode, Body.kind, hk, mkP, pF]
  simp only [insertAfterLookup, insertCombinedDict, hb, hcond, ↓reduceIte]
  unfold insertionResize dictResize
  have hge : 64 ≤ calculateLog2Keysize (growthRate d.used) := hused ▸ tooBig_M0
  simp only [ge_iff_le, hge, ↓reduceIte]

private theorem set_q_M0 (d : PyDict Nat Nat) (v : Nat) (hd : UniDict qF d M0) :
    ∃ d', dictSetItem qProto M0 v d = (.ok (), d') := by
  obtain ⟨k, hb, w, hk, hlog, hpos, hno⟩ := uni_M0 hd
  have hne : d.body.isEmptyKeys = false := by simp [Body.isEmptyKeys, Body.log2Size, hb, hlog]
  have hlk := lookup_missing (mkP_honest qF) d k hb w M0 hno
  have hnle : ¬ k.usable ≤ 0 := by omega
  obtain ⟨k', happ, _, _, _, _⟩ :=
    appendEntry_spec (P := qProto) (mkP_honest qF) k w hpos M0 v hno (fun _ => rfl)
  have hA : ((Body.combined k : Body Nat Nat).isUnicode && !qProto.toKeyOps.isStr M0) = false := by
    simp [mkP, qF]
  refine ⟨{ d with used := d.used + 1, body := .combined k' }, ?_⟩
  simp only [dictSetItem, mkP_hash, mkP_eff, hne, Bool.false_eq_true, ↓reduceIte]
  simp only [insertDict, hb]
  rw [hlk]
  simp only [insertAfterLookup, insertCombinedDict, hb, hA, Body.usable, hnle,
    Bool.false_eq_true, ↓reduceIte, happ]

private def setRange (n : Nat) : List (OdOp Nat Nat) := (List.range n).map (fun k => .set k 0)
private theorem setRange_succ (n : Nat) : setRange (n + 1) = setRange n ++ [.set n 0] := by
  simp [setRange, List.range_succ]

private theorem odProg_app (a b : List (OdOp Nat Nat)) (od : ODict Nat Nat) :
    odProg pProto (a ++ b) od = odProg pProto b (odProg pProto a od) := by
  induction a generalizing od with
  | nil => rfl
  | cons op r ih => cases op <;> simpa [odProg] using ih _

private theorem pyProg_app (a b : List (OdOp Nat Nat)) (o : PyOD Nat Nat) :
    pyProg pProto qProto (a ++ b) o = pyProg pProto qProto b (pyProg pProto qProto a o) := by
  induction a generalizing o with
  | nil => rfl
  | cons op r ih => cases op <;> simpa [pyProg] using ih _

private theorem odProg_set1 (k v : Nat) (od : ODict Nat Nat) :
    odProg pProto [.set k v] od = (odictSetItem pProto k v od).2 := rfl
private theorem pyProg_set1 (k v : Nat) (o : PyOD Nat Nat) :
    pyProg pProto qProto [.set k v] o = (pyodSetItem pProto qProto k v o).2 := rfl

private theorem idxRaw_ok (od : ODict Nat Nat) (hd : DictInv Nat.cast (· == ·) pF od.d) (k : Nat) :
    ∃ i, odictGetIndexRaw pProto k (k : Int) od = (.ok i, od) := by
  obtain ⟨ix, hlk, _, _⟩ := lookup_assoc (mkP_honest pF) od.d hd k
  have hon : onDict (dictLookup pProto k (k : Int)) od =
      (.ok (ix, assocGet (· == ·) (dictAssoc od.d) k), od) := by
    simp only [onDict, hlk]
  unfold odictGetIndexRaw; rw [M.bind_ok hon]; split
  · exact ⟨od.d.body.nentries, rfl⟩
  · exact ⟨ix.toNat, rfl⟩

private theorem resizeLoop_ok (od : ODict Nat Nat) (hd : DictInv Nat.cast (· == ·) pF od.d) :
    ∀ (ns : List (Node Nat)) (fast : List (Option (Node Nat))),
      (∀ nd ∈ ns, nd.hash = (nd.key : Int)) →
      ∃ fast', odictResizeLoop pProto ns fast od = (.ok fast', od) := by
  intro ns; induction ns with
  | nil => intro fast _; exact ⟨fast, rfl⟩
  | cons nd r ih =>
    intro fast hh
    obtain ⟨i, hi⟩ := idxRaw_ok od hd nd.key
    rw [← hh nd (by simp)] at hi
    unfold odictResizeLoop; rw [M.bind_ok hi]
    exact ih (fast.set i (some nd)) (fun x hx => hh x (by simp [hx]))

private theorem addNode_ok (od : ODict Nat Nat) (hd : DictInv Nat.cast (· == ·) pF od.d)
    (hh : ∀ nd ∈ od.nodes, nd.hash = (nd.key : Int)) (key : Nat) :
    ∃ od', odictAddNewNode pProto key (key : Int) od = (.ok (), od') ∧
      od'.d = od.d ∧ od'.nodes.length ≤ od.nodes.length + 1 ∧
      ∀ nd ∈ od'.nodes, nd.hash = (nd.key : Int) := by
  have hgi : ∃ od1 i, odictGetIndex pProto key (key : Int) od = (.ok i, od1) ∧
      od1.d = od.d ∧ od1.nodes = od.nodes := by
    unfold odictGetIndex; simp only [M.bind_run, M.get_run]; split
    · obtain ⟨fast', hlp⟩ := resizeLoop_ok od hd od.nodes (List.replicate (2 ^ od.d.body.log2Size) none) hh
      let odR : ODict Nat Nat := { od with
        fastNodes := fast', fastSize := 2 ^ od.d.body.log2Size, sentinel := some od.d.body.ident }
      have hrz : odictResize pProto od = (.ok (), odR) := by
        simp only [odictResize, M.bind_run, M.get_run, hlp, M.put_run, odR]
      rw [M.bind_ok hrz]
      obtain ⟨i, hi⟩ := idxRaw_ok odR hd key
      exact ⟨odR, i, hi, rfl, rfl⟩
    · obtain ⟨i, hi⟩ := idxRaw_ok od hd key; exact ⟨od, i, hi, rfl, rfl⟩
  obtain ⟨od1, i, hi, h1d, h1n⟩ := hgi
  unfold odictAddNewNode; rw [M.bind_ok hi]; simp only [M.bind_run, M.get_run]; split
  · exact ⟨od1, rfl, h1d, by rw [h1n]; omega, h1n ▸ hh⟩
  · refine ⟨_, rfl, h1d, by simp [odictAddTail, h1n], fun nd hnd => ?_⟩
    simp only [odictAddTail, h1n, List.mem_append, List.mem_singleton] at hnd
    rcases hnd with h | h
    · exact hh nd h
    · subst h; rfl

private theorem od_setRange (n : Nat) (hn : n ≤ M0) :
    UniDict pF (odProg pProto (setRange n) (odictNew 1)).d n ∧
      (odProg pProto (setRange n) (odictNew 1)).nodes.length ≤ n ∧
      ∀ nd ∈ (odProg pProto (setRange n) (odictNew 1)).nodes, nd.hash = (nd.key : Int) := by
  induction n with
  | zero => exact ⟨uni_new _ 1, Nat.le_refl 0, by simp [odProg, setRange, odictNew]⟩
  | succ n ih =>
    obtain ⟨hd, hlen, hh⟩ := ih (by omega)
    rw [setRange_succ, odProg_app]
    generalize odProg pProto (setRange n) (odictNew 1) = od at hd hlen hh ⊢
    have hs : pF n = true := by simp [pF]; omega
    obtain ⟨d', hset, hd'⟩ := uni_set pF od.d n 0 hd (by omega) hs
    have hon : onDict (dictSetItemKnownHash pProto n 0 (n : Int)) od = (.ok (), { od with d := d' }) := by
      simp only [onDict, setKnown_eq, hset]
    obtain ⟨od', hadd, h'd, h'len, h'h⟩ := addNode_ok { od with d := d' } hd'.inv hh n
    have hst : (odictSetItem pProto n 0 od).2 = od' := by
      simp only [odictSetItem, mkP_hash, M.bind_run, M.lift_run, odictSetItemKnownHash, hon, M.tryCatch, hadd]
    simp only [odProg, hst, h'd]
    simp only at h'len
    exact ⟨hd', by omega, h'h⟩

private theorem od_fail_step (od : ODict Nat Nat) (n : Nat)
    (hf : dictSetItem pProto n 0 od.d = (.error memoryError, od.d)) :
    (odictSetItem pProto n 0 od).2 = od := by
  have hf' : dictSetItemKnownHash pProto n 0 (n : Int) od.d = (.error memoryError, od.d) := by
    rw [setKnown_eq]; exact hf
  simp only [odictSetItem, mkP_hash, M.bind_run, M.lift_run, odictSetItemKnownHash, onDict, hf']

private theorem od_final_step (a : List (OdOp Nat Nat)) (k : Nat)
    (hlen : (odProg pProto a (odictNew 1)).nodes.length ≤ k)
    (hf : dictSetItem pProto k 0 (odProg pProto a (odictNew 1)).d =
      (.error memoryError, (odProg pProto a (odictNew 1)).d)) :
    (odProg pProto (a ++ [.set k 0]) (odictNew 1)).nodes.length ≤ k := by
  rw [odProg_app, odProg_set1, od_fail_step _ k hf]
  exact hlen

private theorem od_final_len :
    (odProg pProto (setRange M0 ++ [.set M0 0]) (odictNew 1)).nodes.length ≤ M0 := by
  obtain ⟨hd, hlen, _⟩ := od_setRange M0 (Nat.le_refl M0)
  exact od_final_step (setRange M0) M0 hlen (set_p_M0 _ hd)

private structure PyChain (o : PyOD Nat Nat) (n : Nat) : Prop where
  hlen : o.heap.length = n + 1
  root : o.link 0 = ⟨none, some n, some (if n = 0 then 0 else 1)⟩
  node : ∀ j, 1 ≤ j → j ≤ n → o.link j = ⟨some (j - 1), some (j - 1), some (if j = n then 0 else j + 1)⟩

private theorem link_set (o : PyOD Nat Nat) (i j : Nat) (f : Link Nat → Link Nat) (hi : i < o.heap.length) :
    (o.setLink i f).link j = if j = i then f (o.link i) else o.link j := by
  simp only [PyOD.setLink, PyOD.link, List.getD_eq_getElem?_getD, List.getElem?_set]
  by_cases h : i = j
  · subst h; simp [hi]
  · simp [h, Ne.symm h]

private theorem pyChain_push (o : PyOD Nat Nat) (n : Nat) (hc : PyChain o n) :
    PyChain (({ o with heap := o.heap ++ [(⟨some n, some n, some 0⟩ : Link Nat)] }.setNext n (n + 1)).setPrev 0 (n + 1)) (n + 1) := by
  let o1 : PyOD Nat Nat := { o with heap := o.heap ++ [(⟨some n, some n, some 0⟩ : Link Nat)] }
  let o2 := o1.setNext n (n + 1)
  have h1len : o1.heap.length = n + 2 := by simp [o1, hc.hlen]
  have h2len : o2.heap.length = n + 2 := by simp [o2, PyOD.setNext, PyOD.setLink, h1len]
  have h1l : ∀ j, j ≤ n → o1.link j = o.link j := fun j hj => by
    have hlt : j < o.heap.length := by have := hc.hlen; omega
    simp [o1, PyOD.link, List.getD_eq_getElem?_getD, List.getElem?_append_left hlt]
  have h1new : o1.link (n + 1) = ⟨some n, some n, some 0⟩ := by
    simp [o1, PyOD.link, List.getD_eq_getElem?_getD, hc.hlen]
  have h2l : ∀ j, o2.link j = if j = n then { o1.link n with next := some (n + 1) } else o1.link j :=
    fun j => link_set o1 n j _ (by omega)
  have h3l : ∀ j, (o2.setPrev 0 (n + 1)).link j = if j = 0 then { o2.link 0 with prev := some (n + 1) } else o2.link j :=
    fun j => link_set o2 0 j _ (by omega)
  refine ⟨by show (o2.setPrev 0 (n + 1)).heap.length = n + 2; simp [PyOD.setPrev, PyOD.setLink, h2len], ?_, ?_⟩
  · rw [h3l 0]; simp only [↓reduceIte, h2l 0]
    cases n with
    | zero => simp [h1l 0 (Nat.le_refl 0), hc.root]
    | succ _ => simp [h1l 0 (by omega), hc.root]
  · intro j h1 h2; rw [h3l j]; simp only [show j ≠ 0 by omega, ↓reduceIte, h2l j]
    by_cases hjn : j = n
    · subst hjn; simp [h1l j (Nat.le_refl j), hc.node j h1 (Nat.le_refl j)]
    · by_cases hjm : j = n + 1
      · subst hjm; simp [h1new]
      · simp [hjn, h1l j (by omega), hc.node j h1 (by omega), show j ≠ n + 1 by omega]

private theorem walk_len (o : PyOD Nat Nat) (n : Nat) (hc : PyChain o n) :
    ∀ k f, k ≤ n → k ≤ f → (o.walk f (if k = 0 then 0 else n + 1 - k)).length = k := by
  intro k; induction k with
  | zero => intro f _ _; cases f <;> simp [PyOD.walk, hc.root]
  | succ k ih =>
    intro f hk hf; cases f with
    | zero => omega
    | succ f =>
      simp only [Nat.succ_ne_zero, ↓reduceIte, PyOD.walk, hc.node (n + 1 - (k + 1)) (by omega) (by omega)]
      have hnx : (if n + 1 - (k + 1) = n then 0 else n + 1 - (k + 1) + 1) =
          if k = 0 then 0 else n + 1 - k := by split <;> split <;> omega
      rw [hnx]; simp [ih f (by omega) (by omega)]

private theorem pyChain_len (o : PyOD Nat Nat) (n : Nat) (hc : PyChain o n) : o.keysList.length = n := by
  simp only [PyOD.keysList, hc.root, hc.hlen]
  have h := walk_len o n hc n (n + 1) (Nat.le_refl n) (by omega)
  cases n <;> simpa using h

private theorem contains_false (d : PyDict Nat Nat) (n key : Nat)
    (hd : UniDict pF d n) (hle : n ≤ key) :
    pyDictContains pProto key d = (.ok false, d) := by
  obtain ⟨ix, hlk, hnone, _⟩ := lookup_assoc (mkP_honest pF) d hd.inv key
  have ha : assocGet (· == ·) (dictAssoc d) key = none := by
    obtain ⟨_, _, _, _, _, _, _, hg⟩ := hd; exact (hg key).mpr hle
  rw [ha] at hlk; have hix := hnone ha
  simp only [pyDictContains, hashKey, mkP_hash, mkP_eff, dictContainsKnownHash, M.bind_run, hlk, hix]; rfl

private theorem setPrev_d (o : PyOD Nat Nat) (i v : Nat) : (o.setPrev i v).d = o.d := rfl
private theorem setNext_d (o : PyOD Nat Nat) (i v : Nat) : (o.setNext i v).d = o.d := rfl

private theorem py_setRange (n : Nat) (hn : n ≤ M0) :
    UniDict pF (pyProg pProto qProto (setRange n) (pyodNew 1)).d n ∧
      UniDict qF (pyProg pProto qProto (setRange n) (pyodNew 1)).map n ∧
      PyChain (pyProg pProto qProto (setRange n) (pyodNew 1)) n := by
  induction n with
  | zero => exact ⟨uni_new _ 1, uni_new _ 2, ⟨rfl, rfl, fun _ h1 h2 => by omega⟩⟩
  | succ n ih =>
    obtain ⟨hd, hm, hc⟩ := ih (by omega)
    rw [setRange_succ, pyProg_app]
    generalize pyProg pProto qProto (setRange n) (pyodNew 1) = o at hd hm hc ⊢
    have hcont := contains_false o.d n n hd (Nat.le_refl n)
    have hs : pF n = true := by simp [pF]; omega
    obtain ⟨m', hmap, hm'⟩ := uni_set qF o.map n (n + 1) hm (by omega) rfl
    obtain ⟨d', hset, hd'⟩ := uni_set pF o.d n 0 hd (by omega) hs
    have hr0 : ({ o with map := m' } : PyOD Nat Nat).link 0 =
        ⟨none, some n, some (if n = 0 then 0 else 1)⟩ := hc.root
    have hst : (pyodSetItem pProto qProto n 0 o).2 =
        { (({ o with map := m', heap := o.heap ++ [(⟨some n, some n, some 0⟩ : Link Nat)] }.setNext n (n + 1)).setPrev 0 (n + 1)) with d := d' } := by
      simp only [pyodSetItem, M.bind_run, onD, hcont, Bool.not_false, ↓reduceIte, M.get_run,
        hc.hlen, onMap, hmap, hr0, Option.getD_some, M.put_run, setPrev_d, setNext_d, hset]
    simp only [pyProg, hst]
    have hcp := pyChain_push { o with map := m' } n ⟨hc.hlen, hc.root, hc.node⟩
    exact ⟨hd', hm', ⟨hcp.hlen, hcp.root, hcp.node⟩⟩

private theorem py_fail_step (o : PyOD Nat Nat) (n : Nat) (hc : PyChain o n)
    (hcont : pyDictContains pProto n o.d = (.ok false, o.d))
    (m' : PyDict Nat Nat) (hmap : dictSetItem qProto n (n + 1) o.map = (.ok (), m'))
    (hf : dictSetItem pProto n 0 o.d = (.error memoryError, o.d)) :
    (pyodSetItem pProto qProto n 0 o).2.keysList.length = n + 1 := by
  have hr0 : ({ o with map := m' } : PyOD Nat Nat).link 0 =
      ⟨none, some n, some (if n = 0 then 0 else 1)⟩ := hc.root
  have hst : (pyodSetItem pProto qProto n 0 o).2 =
      (({ o with map := m', heap := o.heap ++ [(⟨some n, some n, some 0⟩ : Link Nat)] }.setNext n (n + 1)).setPrev 0 (n + 1)) := by
    simp only [pyodSetItem, M.bind_run, onD, hcont, Bool.not_false, ↓reduceIte, M.get_run,
      hc.hlen, onMap, hmap, hr0, Option.getD_some, M.put_run, setPrev_d, setNext_d, hf]
    rfl
  rw [hst]
  exact pyChain_len _ (n + 1) (pyChain_push { o with map := m' } n ⟨hc.hlen, hc.root, hc.node⟩)

private theorem py_final_step (a : List (OdOp Nat Nat)) (k : Nat)
    (hc : PyChain (pyProg pProto qProto a (pyodNew 1)) k)
    (hcont : pyDictContains pProto k (pyProg pProto qProto a (pyodNew 1)).d =
      (.ok false, (pyProg pProto qProto a (pyodNew 1)).d))
    (m' : PyDict Nat Nat)
    (hmap : dictSetItem qProto k (k + 1) (pyProg pProto qProto a (pyodNew 1)).map = (.ok (), m'))
    (hf : dictSetItem pProto k 0 (pyProg pProto qProto a (pyodNew 1)).d =
      (.error memoryError, (pyProg pProto qProto a (pyodNew 1)).d)) :
    (pyProg pProto qProto (a ++ [.set k 0]) (pyodNew 1)).keysList.length = k + 1 := by
  rw [pyProg_app, pyProg_set1]
  exact py_fail_step _ k hc hcont m' hmap hf

private theorem py_final_len :
    (pyProg pProto qProto (setRange M0 ++ [.set M0 0]) (pyodNew 1)).keysList.length = M0 + 1 := by
  obtain ⟨hd, hm, hc⟩ := py_setRange M0 (Nat.le_refl M0)
  obtain ⟨m', hmap⟩ := set_q_M0 _ (M0 + 1) hm
  exact py_final_step (setRange M0) M0 hc (contains_false _ M0 M0 hd (Nat.le_refl M0)) m' hmap (set_p_M0 _ hd)

theorem odictTwinsAgree_refuted : ¬ OdictTwinsAgree := by
  intro h
  have heq := h Nat Nat pProto qProto Nat.cast (· == ·)
    (mkP_honest _) (mkP_honest _) (setRange M0 ++ [.set M0 0])
  have h1 : (odProg pProto (setRange M0 ++ [.set M0 0]) (odictNew 1)).nodes.length = M0 + 1 :=
    (List.length_map _).symm.trans ((congrArg List.length heq).trans py_final_len)
  have h2 := od_final_len
  omega

end PyLean.DictSet
