import PyLean.AsyncioFut.Refute

/-!
Proofs of `OutcomeFinalC` (`asynciofut-c-outcome-final`) and `ResultAfterSetC`
(`asynciofut-c-result-after-set`).
-/

namespace PyLean.AsyncioFut

open PyLean

private def CFutOK (x : Fut) : Prop :=
  x.flav = .c →
    (x.alive = false → x.st = .pending ∧ x.exc = .none ∧ x.ghost = none) ∧
    (x.st = .pending → x.exc = .none ∧ x.ghost = none) ∧
    (x.st ≠ .pending → x.ghost = some (x.st, x.result, x.exc))

private theorem default_ok : CFutOK default :=
  fun _ => ⟨fun _ => ⟨rfl, rfl, rfl⟩, fun _ => ⟨rfl, rfl⟩, fun h => absurd rfl h⟩

private theorem default_cb : (default : Fut).cb0 = none ∧ (default : Fut).cbs = none := ⟨rfl, rfl⟩

private def CAlive (w : World) (f : Nat) : Prop := (w.fut f).flav = .c → (w.fut f).alive = true

private theorem fut_oob {w : World} {f : Nat} (h : w.futs.length ≤ f) : w.fut f = default := by
  unfold World.fut; rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none h]; rfl

private theorem CAlive.lt {w : World} {f : Nat} (h : CAlive w f) : f < w.futs.length :=
  match Nat.lt_or_ge f w.futs.length with
  | .inl hlt => hlt
  | .inr hge => by have := h (by rw [fut_oob hge]; rfl); rw [fut_oob hge] at this; cases this

private theorem py_lt {w : World} {f : Nat} (h : (w.fut f).flav = .py) : f < w.futs.length :=
  match Nat.lt_or_ge f w.futs.length with
  | .inl hlt => hlt
  | .inr hge => by rw [fut_oob hge] at h; cases h

private def WakeupLive (w : World) (fn : Obj) : Prop := ∀ t, fn = .wakeup t → CAlive w t

private def CInv (w : World) : Prop :=
  (∀ f, CFutOK (w.fut f)) ∧
  (∀ l t e, (l, .step t e) ∈ w.ready → CAlive w t) ∧
  (∀ l t f r, (l, .cb (.wakeup t) f r) ∈ w.ready → CAlive w t) ∧
  (∀ f c, c ∈ (w.fut f).cb0.toList ++ (w.fut f).cbs.getD [] → WakeupLive w c.fn)

private def CStep (w w' : World) : Prop :=
  CInv w' ∧ w.futs.length ≤ w'.futs.length ∧
  ∀ f, f < w.futs.length →
    (w'.fut f).flav = (w.fut f).flav ∧
    ((w.fut f).flav = .c →
      ((w.fut f).alive = true → (w'.fut f).alive = true) ∧
      ((w.fut f).st ≠ .pending →
        (w'.fut f).st = (w.fut f).st ∧ (w'.fut f).result = (w.fut f).result ∧
        (w'.fut f).exc = (w.fut f).exc))

private theorem CStep.refl {w : World} (hi : CInv w) : CStep w w :=
  ⟨hi, Nat.le_refl _, fun _ _ => ⟨rfl, fun _ => ⟨id, fun _ => ⟨rfl, rfl, rfl⟩⟩⟩⟩

private theorem CStep.trans {w1 w2 w3 : World} (h1 : CStep w1 w2) (h2 : CStep w2 w3) :
    CStep w1 w3 := by
  refine ⟨h2.1, Nat.le_trans h1.2.1 h2.2.1, fun f hf => ?_⟩
  obtain ⟨fl2, c2⟩ := h1.2.2 f hf
  obtain ⟨fl3, c3⟩ := h2.2.2 f (Nat.lt_of_lt_of_le hf h1.2.1)
  refine ⟨fl3.trans fl2, fun hfc => ?_⟩
  obtain ⟨a2, d2⟩ := c2 hfc; obtain ⟨a3, d3⟩ := c3 (fl2.trans hfc)
  exact ⟨fun a => a3 (a2 a), fun hn => by
    obtain ⟨s2, r2, e2⟩ := d2 hn; obtain ⟨s3, r3, e3⟩ := d3 (s2.symm ▸ hn)
    exact ⟨s3.trans s2, r3.trans r2, e3.trans e2⟩⟩

private theorem CAlive.mono {w w' : World} (h : CStep w w') {f : Nat} (ha : CAlive w f) :
    CAlive w' f := fun hfc => by
  obtain ⟨fl, cc⟩ := h.2.2 f ha.lt; exact (cc (fl.symm.trans hfc)).1 (ha (fl.symm.trans hfc))

private theorem WakeupLive.mono {w w' : World} (h : CStep w w') {fn : Obj} (hl : WakeupLive w fn) :
    WakeupLive w' fn := fun t ht => (hl t ht).mono h

private theorem py_mono {w w' : World} (h : CStep w w') {f : Nat} (hp : (w.fut f).flav = .py) :
    (w'.fut f).flav = .py := (h.2.2 f (py_lt hp)).1.trans hp

private def Guar (m : M α) : Prop := ∀ w, CInv w → CStep w (m w).1
private abbrev gP (a : α) : Guar (pure a : M α) := fun _ hi => .refl hi
private abbrev gT (e : PExc) : Guar (throwE e : M α) := fun _ hi => .refl hi
private abbrev gE (c : ECls) (s : String) : Guar (err c s : M α) := gT _
private abbrev gAE (o a : String) : Guar (attrErr o a : M α) := gT _
private abbrev gR (f : World → α) : Guar (read f) := fun _ hi => .refl hi

private theorem csB {w : World} {m : M α} {k : α → M β} (h1 : CStep w (m w).1)
    (h2 : ∀ a, (m w).2 = .ok a → CStep (m w).1 (k a (m w).1).1) : CStep w ((m >>= k) w).1 := by
  rw [M.bind_run]; rcases hm : m w with ⟨w1, r⟩; rw [hm] at h1 h2
  cases r with | ok a => exact h1.trans (h2 a rfl) | error _ => exact h1

private theorem csBG {w : World} {m : M α} {k : α → M β} (h1 : CStep w (m w).1)
    (hk : ∀ a, Guar (k a)) : CStep w ((m >>= k) w).1 := csB h1 fun a _ => hk a _ h1.1

private theorem csDisc {w : World} {m : M α} (h : CStep w (m w).1) :
    CStep w (discard m w).1 := csBG h fun _ => gP ()

private theorem csBR {w : World} {f : World → α} {k : α → M β}
    (h : CStep w (k (f w) w).1) : CStep w ((read f >>= k) w).1 := h

private theorem Guar.b {m : M α} {k : α → M β} (hm : Guar m) (hk : ∀ a, Guar (k a)) :
    Guar (m >>= k) := fun w hi => csBG (hm w hi) hk
private theorem Guar.cap {m : M α} (hm : Guar m) : Guar (capture m) :=
  fun w hi => by dsimp only [capture]; exact hm w hi
private theorem Guar.ret (r : Except PExc α) : Guar (rethrow r) := by
  cases r with | error _ => exact gT _ | ok _ => exact gP _
private theorem Guar.disc {m : M α} (hm : Guar m) : Guar (discard m) := hm.b fun _ => gP _
private theorem Guar.ite {c : Prop} [Decidable c] {m1 m2 : M α}
    (h1 : c → Guar m1) (h2 : ¬c → Guar m2) : Guar (if c then m1 else m2) := by
  by_cases h : c <;> simp only [h, ite_true, ite_false]
  · exact h1 h
  · exact h2 h
private theorem Guar.dite {c : Prop} [Decidable c] {m1 : c → M α} {m2 : ¬c → M α}
    (h1 : ∀ h : c, Guar (m1 h)) (h2 : ∀ h : ¬c, Guar (m2 h)) :
    Guar (if h : c then m1 h else m2 h) := by
  by_cases h : c <;> simp only [h, dite_true, dite_false]
  · exact h1 h
  · exact h2 h

private theorem getD_modify {α} [Inhabited α] (l : List α) (i j : Nat) (g : α → α) :
    (l.modify i g).getD j default =
      if i = j ∧ i < l.length then g (l.getD i default) else l.getD j default := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_modify]
  by_cases h : i = j
  · subst h; by_cases hlt : i < l.length <;> simp [hlt, List.getD_eq_getElem?_getD]
  · simp [h]

private theorem list_mod_mod {α} (l : List α) (i : Nat) (g1 g2 : α → α) :
    (l.modify i g1).modify i g2 = l.modify i (fun x => g2 (g1 x)) := by
  apply List.ext_getElem
  · simp [List.length_modify]
  · intro k _ _
    simp only [List.getElem_modify]
    by_cases h : i = k <;> simp [h]

private theorem getD_app1 {α} [Inhabited α] (l : List α) (x : α) (j : Nat) :
    (l ++ [x]).getD j default =
      if j < l.length then l.getD j default else if j = l.length then x else default := by
  rw [List.getD_eq_getElem?_getD]
  by_cases h : j < l.length
  · simp [h, List.getElem?_append_left h, List.getD_eq_getElem?_getD]
  · rw [ite_eq_right h, List.getElem?_append_right (Nat.le_of_not_lt h)]
    by_cases h2 : j = l.length
    · subst h2; simp
    · rw [ite_eq_right h2]; simp [show j - l.length ≠ 0 by omega]

private theorem fut_mod {w : World} (f : Nat) (g : Fut → Fut) :
    (modFut f g w).1.fut f = if f < w.futs.length then g (w.fut f) else w.fut f := by
  show (w.futs.modify f g).getD f default = _
  rw [getD_modify]; unfold World.fut; simp [List.getD_eq_getElem?_getD]

private theorem csNF {w : World} (hi : CInv w) (f : World → World)
    (hf : (f w).futs = w.futs) (hr : ∀ x, x ∈ (f w).ready → x ∈ w.ready) :
    CStep w (modify' f w).1 := by
  dsimp only [modify']
  have hfut : ∀ i, (f w).fut i = w.fut i := fun i => by unfold World.fut; rw [hf]
  have hca : ∀ t, CAlive w t → CAlive (f w) t := fun t ht hc => by rw [hfut t] at hc ⊢; exact ht hc
  refine ⟨⟨fun i => by rw [hfut]; exact hi.1 i,
    fun l t e hm => hca t (hi.2.1 l t e (hr _ hm)),
    fun l t i r hm => hca t (hi.2.2.1 l t i r (hr _ hm)),
    fun i c hc t h' => by rw [hfut] at hc; exact hca t (hi.2.2.2 i c hc t h')⟩,
    by rw [hf]; exact Nat.le_refl _,
    fun i _ => by rw [hfut]; exact ⟨rfl, fun _ => ⟨id, fun _ => ⟨rfl, rfl, rfl⟩⟩⟩⟩

private theorem gNF {f : World → World} (hf : ∀ w, (f w).futs = w.futs)
    (hr : ∀ w, (f w).ready = w.ready) : Guar (modify' f) :=
  fun w hi => csNF hi f (hf w) (fun _ h => by rwa [hr w] at h)

private theorem csMod {w : World} (hi : CInv w) (f : Nat) (g : Fut → Fut)
    (hok : f < w.futs.length → CFutOK (g (w.fut f)))
    (hfl : f < w.futs.length → (g (w.fut f)).flav = (w.fut f).flav)
    (ha : f < w.futs.length → (w.fut f).flav = .c → (w.fut f).alive = true → (g (w.fut f)).alive = true)
    (hd : f < w.futs.length → (w.fut f).flav = .c → (w.fut f).st ≠ .pending →
      (g (w.fut f)).st = (w.fut f).st ∧ (g (w.fut f)).result = (w.fut f).result ∧
      (g (w.fut f)).exc = (w.fut f).exc)
    (hcb : f < w.futs.length → ∀ c ∈ (g (w.fut f)).cb0.toList ++ (g (w.fut f)).cbs.getD [],
      WakeupLive w c.fn) : CStep w (modFut f g w).1 := by
  dsimp only [modFut, modify']
  let w' : World := { w with futs := w.futs.modify f g }
  have hlen : w'.futs.length = w.futs.length := by simp [w', List.length_modify]
  have hfut : ∀ i, w'.fut i = if f = i ∧ f < w.futs.length then g (w.fut f) else w.fut i :=
    fun i => getD_modify w.futs f i g
  have hca : ∀ t, CAlive w t → CAlive w' t := fun t ht hc => by
    rw [hfut t] at hc ⊢
    by_cases hm : f = t ∧ f < w.futs.length
    · rw [ite_eq_left hm] at hc ⊢; obtain ⟨rfl, hlt⟩ := hm
      exact ha hlt ((hfl hlt).symm.trans hc) (ht ((hfl hlt).symm.trans hc))
    · rw [ite_eq_right hm] at hc ⊢; exact ht hc
  refine ⟨⟨?_, fun l t e hm => hca t (hi.2.1 l t e hm),
    fun l t i r hm => hca t (hi.2.2.1 l t i r hm), ?_⟩, by simp, ?_⟩
  · intro i; rw [hfut i]; by_cases hm : f = i ∧ f < w.futs.length
    · rw [ite_eq_left hm]; exact hok hm.2
    · rw [ite_eq_right hm]; exact hi.1 i
  · intro i c hc t h'; rw [hfut i] at hc
    by_cases hm : f = i ∧ f < w.futs.length
    · rw [ite_eq_left hm] at hc; exact hca t (hcb hm.2 c hc t h')
    · rw [ite_eq_right hm] at hc; exact hca t (hi.2.2.2 i c hc t h')
  · intro i _; rw [hfut i]; by_cases hm : f = i ∧ f < w.futs.length
    · rw [ite_eq_left hm]; obtain ⟨rfl, hlt⟩ := hm; exact ⟨hfl hlt, fun hc => ⟨ha hlt hc, hd hlt hc⟩⟩
    · rw [ite_eq_right hm]; exact ⟨rfl, fun _ => ⟨id, fun _ => ⟨rfl, rfl, rfl⟩⟩⟩

private theorem gMM (f : Nat) (g : Fut → Fut)
    (h1 : ∀ x, (g x).flav = x.flav) (h2 : ∀ x, (g x).alive = x.alive)
    (h3 : ∀ x, (g x).st = x.st) (h4 : ∀ x, (g x).result = x.result)
    (h5 : ∀ x, (g x).exc = x.exc) (h6 : ∀ x, (g x).ghost = x.ghost)
    (h7 : ∀ x c, c ∈ (g x).cb0.toList ++ (g x).cbs.getD [] → c ∈ x.cb0.toList ++ x.cbs.getD []) :
    Guar (modFut f g) := fun w hi =>
  csMod hi f g (fun _ => by unfold CFutOK; rw [h1, h2, h3, h4, h5, h6]; exact hi.1 f)
    (fun _ => h1 _) (fun _ _ a => by rw [h2]; exact a)
    (fun _ _ _ => ⟨h3 _, h4 _, h5 _⟩) (fun _ c hc => hi.2.2.2 f c (h7 _ c hc))

private theorem csAddCb {w : World} (hi : CInv w) (f : Nat) (g : Fut → Fut) (c : Cb)
    (hwl : WakeupLive w c.fn)
    (h1 : ∀ x, (g x).flav = x.flav) (h2 : ∀ x, (g x).alive = x.alive)
    (h3 : ∀ x, (g x).st = x.st) (h4 : ∀ x, (g x).result = x.result)
    (h5 : ∀ x, (g x).exc = x.exc) (h6 : ∀ x, (g x).ghost = x.ghost)
    (hcb : ∀ c', c' ∈ (g (w.fut f)).cb0.toList ++ (g (w.fut f)).cbs.getD [] →
      c' = c ∨ c' ∈ (w.fut f).cb0.toList ++ (w.fut f).cbs.getD []) : CStep w (modFut f g w).1 :=
  csMod hi f g (fun _ => by unfold CFutOK; rw [h1, h2, h3, h4, h5, h6]; exact hi.1 f)
    (fun _ => h1 _) (fun _ _ a => by rw [h2]; exact a) (fun _ _ _ => ⟨h3 _, h4 _, h5 _⟩)
    (fun _ c' hc' => (hcb c' hc').elim (· ▸ hwl) (hi.2.2.2 f c'))

private theorem csPy {w : World} (hi : CInv w) (f : Nat) (g : Fut → Fut)
    (hpy : (w.fut f).flav = .py) (hfl : (g (w.fut f)).flav = .py)
    (hcb : ∀ c, c ∈ (g (w.fut f)).cb0.toList ++ (g (w.fut f)).cbs.getD [] →
      c ∈ (w.fut f).cb0.toList ++ (w.fut f).cbs.getD []) : CStep w (modFut f g w).1 :=
  csMod hi f g (fun _ hc => by rw [hfl] at hc; cases hc)
    (fun _ => hfl.trans hpy.symm) (fun _ hc => by rw [hpy] at hc; cases hc)
    (fun _ hc => by rw [hpy] at hc; cases hc) (fun _ c hc => hi.2.2.2 f c (hcb c hc))

private theorem csSetCbs {w : World} (hi : CInv w) (f : Nat) (l : List Cb)
    (hl : ∀ c ∈ l, WakeupLive w c.fn) : CStep w (modFut f (fun y => { y with cbs := some l }) w).1 :=
  csMod hi f _ (fun _ => hi.1 f) (fun _ => rfl) (fun _ _ a => a)
    (fun _ _ _ => ⟨rfl, rfl, rfl⟩) (fun _ c hc => by
      simp only [List.mem_append, Option.getD_some] at hc
      exact hc.elim (fun h0 => hi.2.2.2 f c (List.mem_append_left _ h0)) (hl c))

private theorem gNew (x : Fut) (hx : CFutOK x) (hcb : x.cb0 = none ∧ x.cbs = none) :
    Guar (newObj x) := fun w hi => by
  dsimp only [newObj]
  let w' : World := { w with futs := w.futs ++ [x] }
  have hfut : ∀ i, w'.fut i = if i < w.futs.length then w.fut i else if i = w.futs.length then x else default :=
    fun i => getD_app1 w.futs x i
  have hca : ∀ t, CAlive w t → CAlive w' t := fun t ht hc => by
    rw [hfut t, ite_eq_left ht.lt] at hc ⊢; exact ht hc
  refine ⟨⟨?_, fun l t e hm => hca t (hi.2.1 l t e hm),
    fun l t i r hm => hca t (hi.2.2.1 l t i r hm), ?_⟩, by simp, ?_⟩
  · intro i; rw [hfut i]; by_cases h1 : i < w.futs.length
    · rw [ite_eq_left h1]; exact hi.1 i
    · rw [ite_eq_right h1]; by_cases h2 : i = w.futs.length
      · rw [ite_eq_left h2]; exact hx
      · rw [ite_eq_right h2]; exact default_ok
  · intro i c hc t h'; rw [hfut i] at hc; by_cases h1 : i < w.futs.length
    · rw [ite_eq_left h1] at hc; exact hca t (hi.2.2.2 i c hc t h')
    · rw [ite_eq_right h1] at hc; by_cases h2 : i = w.futs.length
      · rw [ite_eq_left h2] at hc; simp [hcb.1, hcb.2] at hc
      · rw [ite_eq_right h2] at hc; simp [default_cb.1, default_cb.2] at hc
  · intro i hi'; rw [hfut i, ite_eq_left hi']; exact ⟨rfl, fun _ => ⟨id, fun _ => ⟨rfl, rfl, rfl⟩⟩⟩

private theorem gLogTb (f : Nat) (b : Bool) : Guar (modFut f fun y => { y with logTb := b }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ _ h => h)
private theorem gCMsg (f : Nat) (v : Obj) : Guar (modFut f fun y => { y with cancelMsg := v }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ _ h => h)
private theorem gCExc (f : Nat) (v : Option PExc) : Guar (modFut f fun y => { y with cancelledExc := v }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ _ h => h)
private theorem gBlk (f : Nat) (v : Obj) : Guar (modFut f fun y => { y with blocking := v }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ _ h => h)
private theorem gMT (t : Nat) (g : TaskSt → TaskSt) : Guar (modTask t g) :=
  gMM t _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ _ h => h)
private theorem gClr0 (f : Nat) : Guar (modFut f fun y => { y with cb0 := none }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
    (fun _ _ h => by simp at h; exact List.mem_append_right _ h)
private theorem gClrS (f : Nat) : Guar (modFut f fun y => { y with cbs := none }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
    (fun _ _ h => by simp only [Option.getD_none, List.append_nil] at h; exact List.mem_append_left _ h)
private theorem gEmpS (f : Nat) : Guar (modFut f fun y => { y with cbs := some [] }) :=
  gMM f _ (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
    (fun _ _ h => by simp only [Option.getD_some, List.append_nil] at h; exact List.mem_append_left _ h)
private theorem gGReg (f r : Nat) : Guar (ghostReg f r) := gNF (fun _ => rfl) (fun _ => rfl)
private theorem gGCmp (r : Nat) : Guar (ghostCmpd r) := gNF (fun _ => rfl) (fun _ => rfl)
private theorem gLog (e : Ent) : Guar (logEnt e) := gNF (fun _ => rfl) (fun _ => rfl)
private theorem gRid : Guar freshRid := fun _ hi => .refl hi
private theorem gPopA : Guar popAct := fun w hi => by
  unfold popAct; cases w.script with
  | nil => exact .refl hi
  | cons _ r => exact csNF hi (fun w' => { w' with script := r }) rfl (fun _ h => h)
private theorem gPopC (c : Nat) : Guar (popCo c) := fun w hi => by
  unfold popCo; cases w.coros.getD c [] with
  | nil => exact .refl hi
  | cons _ r => exact csNF hi (fun w' => { w' with coros := w'.coros.set c r }) rfl (fun _ h => h)
private theorem gEA (f : Nat) : Guar (ensureAlive f) :=
  (gR _).b fun _ => Guar.ite (fun _ => gP _) (fun _ => gT _)
private theorem gNFut (f : Nat) : Guar (needFut f) :=
  (gR _).b fun _ => Guar.ite (fun _ => gP _) (fun _ => gE _ _)
private theorem gNObj (o : Obj) : Guar (needObj o) := by
  cases o with | fut f => exact gNFut f | _ => exact gP _
private theorem gNIt (i : Nat) : Guar (needIt i) :=
  (gR _).b fun _ => Guar.dite (fun _ => gP _) (fun _ => gE _ _)
private theorem gRepr (o : Obj) : Guar (reprCheck o) := by
  cases o with
  | fut g => exact (gR _).b fun y => Guar.ite (fun _ => gP _) (fun _ => by cases y.flav with | c => exact gT _ | py => exact gAE _ _)
  | _ => exact gP _

private theorem gHook (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) : Guar (hook R) :=
  gPopA.b fun | none => gP _ | some a => (hR a.ops).b fun _ => gP _
private theorem gEqC (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (x fn : Obj) : Guar (eqCall R x fn) :=
  (gHook R hR).b fun
    | .raise e => gT e
    | .ret b => gP b
    | .dflt => (gR _).b fun _ => by cases x <;> cases fn <;> exact gP _
private theorem gCmpEq (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (x fn : Obj) : Guar (cmpEqC R x fn) := by
  unfold cmpEqC; exact Guar.ite (fun _ => gP _) (fun _ => gEqC R hR x fn)
private theorem gCmpNe (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (x fn : Obj) : Guar (cmpNePy R x fn) :=
  (gEqC R hR x fn).b fun _ => gP _
private theorem gCallCls (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (c : ECls) : Guar (callClass R c) := by
  unfold callClass; cases c with
  | notExc => exact gP _
  | user _ => exact (gHook R hR).b fun r => by cases r with | raise e => exact gT e | _ => exact gP _
  | _ => exact gP _

private theorem csCallSoon (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (l : Nat) (h : Handle)
    (w : World) (hi : CInv w)
    (hs : ∀ t e, h = .step t e → CAlive w t) (hc : ∀ t f r, h = .cb (.wakeup t) f r → CAlive w t) :
    CStep w (callSoon R l h w).1 := by
  unfold callSoon; have h1 := gHook R hR w hi
  refine csB h1 fun out _ => ?_
  cases out with
  | raise _ => exact csNF h1.1 (fun w' => { w' with csFail := true }) rfl (fun _ m => m)
  | _ =>
    refine ⟨⟨h1.1.1, fun l' t e hm => ?_, fun l' t f r hm => ?_, h1.1.2.2.2⟩,
      Nat.le_refl _, fun _ _ => ⟨rfl, fun _ => ⟨id, fun _ => ⟨rfl, rfl, rfl⟩⟩⟩⟩
    · dsimp only [modify'] at hm; simp only [List.mem_append, List.mem_singleton] at hm
      exact hm.elim (h1.1.2.1 l' t e) (fun he => (hs t e (Prod.mk.inj he).2.symm).mono h1)
    · dsimp only [modify'] at hm; simp only [List.mem_append, List.mem_singleton] at hm
      exact hm.elim (h1.1.2.2.1 l' t f r) (fun he => (hc t f r (Prod.mk.inj he).2.symm).mono h1)

private theorem csCallSoonL (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (lp f : Nat)
    (l : List Cb) (w : World) (hi : CInv w) (hl : ∀ c ∈ l, WakeupLive w c.fn) :
    CStep w (l.forM (fun c => callSoon R lp (.cb c.fn f c.rid)) w).1 := by
  induction l generalizing w with
  | nil => exact .refl hi
  | cons c rest ih =>
    have h1 := csCallSoon R hR lp (.cb c.fn f c.rid) w hi (fun _ _ h => by cases h)
      (fun t _ _ h => hl c (by simp) t (Handle.cb.inj h).1)
    exact csB h1 fun _ _ => ih _ h1.1 fun x hx => (hl x (by simp [hx])).mono h1

private theorem gCSched (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) :
    Guar (cScheduleCallbacks R f) := fun w hi => by
  have hlist : Guar (cScheduleCallbacks.cScheduleList R f) := fun w0 hi0 => by
    unfold cScheduleCallbacks.cScheduleList; refine csBR ?_
    cases hc : (w0.fut f).cbs with
    | none => exact .refl hi0
    | some l =>
      have hclr := gClrS f w0 hi0
      exact csB hclr fun _ _ => csCallSoonL R hR (w0.fut f).loop f l _ hclr.1
        fun c hm => (hi0.2.2.2 f c (by simp [hc, hm])).mono hclr
  unfold cScheduleCallbacks; refine csBR ?_
  cases h0 : (w.fut f).cb0 with
  | none => exact hlist w hi
  | some c0 =>
    have hclr := gClr0 f w hi
    have hcs := csCallSoon R hR (w.fut f).loop (.cb c0.fn f c0.rid) _ hclr.1
      (fun _ _ h => by cases h) (fun t _ _ h => ((hi.2.2.2 f c0 (by simp [h0])).mono hclr) t (Handle.cb.inj h).1)
    exact csB hclr fun _ _ => csB (m := capture _) hcs fun r _ => by
      cases r with | ok _ => exact hlist _ hcs.1 | error _ => exact (gClrS f).b (fun _ => gT _) _ hcs.1

private theorem gPySched (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) :
    Guar (pyScheduleCallbacks R f) := fun w hi => by
  unfold pyScheduleCallbacks; refine csBR ?_
  cases hc : (w.fut f).cbs with
  | none => exact .refl hi
  | some l =>
    by_cases he : l.isEmpty = true
    · simp only [he, ite_true]; exact .refl hi
    · simp only [he]; have hclr := gEmpS f w hi
      exact csB hclr fun _ _ => csCallSoonL R hR (w.fut f).loop f l _ hclr.1
        fun c hm => (hi.2.2.2 f c (by simp [hc, hm])).mono hclr

private theorem csSetStDone {w : World} (hi : CInv w) (f : Nat) (s : FSt)
    (hns : s ≠ .pending) (ha : CAlive w f) (hp : (w.fut f).st = .pending) :
    CStep w (setSt f s w).1 := by
  by_cases hfc : (w.fut f).flav = .c
  · exact csMod hi f (·.withSt s)
      (fun _ => by
        dsimp only [CFutOK, Fut.withSt]; rw [ite_eq_left ⟨hp, hns⟩]
        exact fun _ => ⟨(fun h0 => by rw [ha hfc] at h0; cases h0), (fun h0 => absurd h0 hns), (fun _ => rfl)⟩)
      (fun _ => by unfold Fut.withSt; split <;> rfl)
      (fun _ _ a => by unfold Fut.withSt; split <;> exact a)
      (fun _ _ hn => absurd hp hn)
      (fun _ c hc => by unfold Fut.withSt at hc; split at hc <;> exact hi.2.2.2 f c hc)
  · have hpy : (w.fut f).flav = .py := by cases h : (w.fut f).flav with | c => exact absurd h hfc | py => rfl
    exact csPy hi f (·.withSt s) hpy (by unfold Fut.withSt; split <;> exact hpy)
      (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc)

private theorem csSetExcDone {w : World} (hi : CInv w) (f : Nat) (e : PExc)
    (ha : CAlive w f) (hp : (w.fut f).st = .pending) :
    CStep w ((modFut f (fun y => { y with exc := .exc e }) >>= fun _ => setSt f .finished) w).1 := by
  have heq : ((modFut f (fun y => { y with exc := .exc e }) >>= fun _ => setSt f .finished) w).1 =
      (modFut f (fun y => Fut.withSt { y with exc := .exc e } .finished) w).1 := by
    show { w with futs := (w.futs.modify f _).modify f _ } = _; congr 1; exact list_mod_mod ..
  rw [heq]
  by_cases hfc : (w.fut f).flav = .c
  · exact csMod hi f _
      (fun _ => by
        dsimp only [CFutOK, Fut.withSt]; rw [ite_eq_left ⟨hp, by decide⟩]
        exact fun _ => ⟨(fun h0 => by rw [ha hfc] at h0; cases h0), (fun h0 => by cases h0), (fun _ => rfl)⟩)
      (fun _ => by unfold Fut.withSt; split <;> rfl)
      (fun _ _ a => by unfold Fut.withSt; split <;> exact a)
      (fun _ _ hn => absurd hp hn)
      (fun _ c hc => by unfold Fut.withSt at hc; split at hc <;> exact hi.2.2.2 f c hc)
  · have hpy : (w.fut f).flav = .py := by cases h : (w.fut f).flav with | c => exact absurd h hfc | py => rfl
    exact csPy hi f _ hpy (by unfold Fut.withSt; split <;> exact hpy)
      (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc)

private theorem gCInit (f l : Nat) : Guar (cInit f l) := fun w hi => by
  unfold cInit; refine csBR ?_
  by_cases ha : (w.fut f).alive = true
  · simp only [ha, ite_true]; exact .refl hi
  · have haf := Bool.eq_false_iff.2 ha; simp only [haf, Bool.false_eq_true, ite_false]
    have hws : ∀ y : Fut, y.st = .pending → y.withSt .pending = y := fun y hy => by
      unfold Fut.withSt; simp only [ne_eq, not_true_eq_false, and_false, ite_false]; cases y; simp_all
    by_cases hfc : (w.fut f).flav = .c
    · have hst0 := (hi.1 f hfc).1 haf
      have hws0 := hws (w.fut f) hst0.1
      have h1 : CStep w (setSt f .pending w).1 := csMod hi f (·.withSt .pending)
        (fun _ => by rw [hws0]; exact hi.1 f)
        (fun _ => by rw [hws0]) (fun _ _ a => by rw [hws0]; exact a)
        (fun _ _ _ => by rw [hws0]; exact ⟨rfl, rfl, rfl⟩)
        (fun _ c hc => by rw [hws0] at hc; exact hi.2.2.2 f c hc)
      refine csB h1 fun _ _ => ?_
      let w1 := (setSt f .pending w).1
      have hst : (w1.fut f).flav = .c → (w1.fut f).st = .pending ∧ (w1.fut f).exc = .none ∧ (w1.fut f).ghost = none := fun hfc1 => by
        have ha1 : (w1.fut f).alive = false := by
          show ((modFut f (·.withSt .pending) w).1.fut f).alive = false
          rw [fut_mod]; split
          · rw [hws0]; exact haf
          · exact haf
        exact (h1.1.1 f hfc1).1 ha1
      exact csMod h1.1 f _ (fun _ => fun hfc1 => by
          have hs := hst hfc1
          exact ⟨(fun h => by cases h), (fun _ => ⟨hs.2.1, hs.2.2⟩), (fun h => absurd hs.1 h)⟩)
        (fun _ => rfl) (fun _ _ _ => rfl) (fun _ hfc1 hn => absurd (hst hfc1).1 hn) (fun _ c hc => h1.1.2.2.2 f c hc)
    · have hpy : (w.fut f).flav = .py := by cases h : (w.fut f).flav with | c => exact absurd h hfc | py => rfl
      have h1 : CStep w (setSt f .pending w).1 := csPy hi f (·.withSt .pending) hpy (by unfold Fut.withSt; split <;> exact hpy)
        (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc)
      refine csB h1 fun _ _ => ?_
      have hpy1 := py_mono h1 hpy
      exact csPy h1.1 f _ hpy1 hpy1 (fun _ hc => hc)

private theorem csPyInit {w : World} (hi : CInv w) (f l : Nat) (hpy : (w.fut f).flav = .py) :
    CStep w (pyInit f l w).1 := by
  unfold pyInit; refine csBR ?_
  by_cases ha : (w.fut f).alive = true
  · simp only [ha, ite_true]; exact .refl hi
  · simp only [Bool.eq_false_iff.2 ha, Bool.false_eq_true, ite_false]
    have h1 := csPy hi f (fun y => { y with alive := true, loop := l }) hpy hpy (fun _ h => h)
    exact csB h1 fun _ _ => csPy h1.1 f _ (py_mono h1 hpy) (py_mono h1 hpy)
      (fun _ h => by simp only [Option.getD_some, List.append_nil] at h; exact List.mem_append_left _ h)

private theorem csCSetRes {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (v : Obj) : CStep w (cFutSetResult R f v w).1 := by
  unfold cFutSetResult; rw [M.bind_run]; dsimp only [ensureAlive]; rw [M.bind_run]; dsimp only [getFut, read]
  by_cases ha : (w.fut f).alive = true
  · simp only [ha, ite_true]; refine csBR ?_
    by_cases hp : (w.fut f).st = .pending
    · simp only [hp, ne_eq, not_true_eq_false, ite_false]
      have h1 : CStep w (modFut f (fun y => { y with result := v }) w).1 :=
        csMod hi f _ (fun _ => fun hfc => ⟨fun _ => ⟨hp, ((hi.1 f hfc).2.1 hp).1, ((hi.1 f hfc).2.1 hp).2⟩, fun _ => (hi.1 f hfc).2.1 hp, fun h => absurd hp h⟩)
          (fun _ => rfl) (fun _ _ a => a) (fun _ _ hn => absurd hp hn) (fun _ c hc => hi.2.2.2 f c hc)
      refine csB h1 fun _ _ => ?_
      have hp1 : ((modFut f (fun y => { y with result := v }) w).1.fut f).st = .pending := by
        rw [fut_mod]; by_cases hlt : f < w.futs.length <;> simp [hlt, hp]
      have ha1 : CAlive (modFut f (fun y => { y with result := v }) w).1 f := fun _ => by
        rw [fut_mod]; by_cases hlt : f < w.futs.length <;> simp [hlt, ha]
      exact csBG (csSetStDone h1.1 f .finished (by decide) ha1 hp1) fun _ => (gCSched R hR f).b fun _ => gP _
    · simp only [hp, ne_eq, not_false_eq_true, ite_true]; exact .refl hi
  · simp only [ha]; exact .refl hi

private theorem bind_assoc_fst {α β γ} (m : M α) (f : α → M β) (g : β → M γ) (w : World) :
    (m >>= fun a => f a >>= g) w = ((m >>= f) >>= g) w := by
  simp only [M.bind_run]; rcases m w with ⟨w1, r⟩; cases r <;> rfl

private theorem csCSetExc {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (a : Obj) (ha : CAlive w f) : CStep w (cFutSetException R f a w).1 := by
  have htail : ∀ (w2 : World) (v : Obj), CStep w w2 → (w2.fut f).st = .pending →
      CStep w2 ((match v with
        | .exc e => do
          let e := if e.cls = .stopIteration then stopIterWrap e else e
          modFut f fun y => { y with exc := .exc e }
          setSt f .finished; cScheduleCallbacks R f
          modFut f fun y => { y with logTb := true }; pure .none
        | _ => err .typeErr "invalid exception object" : M Obj) w2).1 := fun w2 v hw2 hp2 => by
    cases v with
    | exc e =>
      dsimp only
      rw [bind_assoc_fst]
      have h1 := csSetExcDone hw2.1 f (if e.cls = .stopIteration then stopIterWrap e else e) (ha.mono hw2) hp2
      exact csBG h1 fun _ => (gCSched R hR f).b fun _ => (gLogTb f true).b fun _ => gP _
    | _ => exact .refl hw2.1
  unfold cFutSetException; refine csBR ?_
  by_cases hp : (w.fut f).st = .pending
  · simp only [hp, ne_eq, not_true_eq_false, ite_false]
    cases a with
    | cls c =>
      by_cases hne : c = .notExc
      · simp only [hne, ite_true]; rw [M.bind_run]; dsimp only [pure]; exact .refl hi
      · simp only [hne, ite_false]; have h1 := gCallCls R hR c w hi
        refine csB h1 fun v _ => csBR ?_
        by_cases hp1 : ((callClass R c w).1.fut f).st = .pending
        · simp only [hp1, not_true_eq_false, ite_false]; rw [M.bind_run]; dsimp only [pure]; exact htail _ v h1 hp1
        · simp only [hp1, not_false_eq_true, ite_true]; exact .refl h1.1
    | exc e => dsimp only; rw [M.bind_run]; dsimp only [pure]; exact htail w (.exc e) (.refl hi) hp
    | _ => dsimp only; rw [M.bind_run]; dsimp only [pure]; exact .refl hi
  · simp only [hp, ne_eq, not_false_eq_true, ite_true]; exact .refl hi

private theorem csCFutCancel {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (msg : Obj) (ha : CAlive w f) : CStep w (cFutCancel R f msg w).1 := by
  unfold cFutCancel; have h1 := gLogTb f false w hi
  refine csB h1 fun _ _ => csBR ?_
  by_cases hp : ((modFut f (fun y => { y with logTb := false }) w).1.fut f).st = .pending
  · simp only [hp, ne_eq, not_true_eq_false, ite_false]
    exact csBG (csSetStDone h1.1 f .cancelled (by decide) (ha.mono h1) hp)
      fun _ => (gCMsg f msg).b fun _ => (gCSched R hR f).b fun _ => gP _
  · simp only [hp, ne_eq, not_false_eq_true, ite_true]; exact .refl h1.1

private theorem gCCancel (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) (msg : Obj) :
    Guar (cCancel R f msg) := fun w hi => by
  unfold cCancel; rw [M.bind_run]; dsimp only [ensureAlive]; rw [M.bind_run]; dsimp only [getFut, read]
  by_cases ha : (w.fut f).alive = true
  · simp only [ha, ite_true]; exact csCFutCancel hi R hR f msg (fun _ => ha)
  · simp only [ha]; exact .refl hi

private theorem csPyCancel {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (msg : Obj) (hpy : (w.fut f).flav = .py) : CStep w (pyCancel R f msg w).1 := by
  unfold pyCancel; have h1 := gLogTb f false w hi
  refine csB h1 fun _ _ => csBR ?_; split
  · exact .refl h1.1
  · have hpy1 := py_mono h1 hpy
    exact csBG (csPy h1.1 f (·.withSt .cancelled) hpy1 (by unfold Fut.withSt; split <;> exact hpy1)
      (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc))
      fun _ => (gCMsg f msg).b fun _ => (gPySched R hR f).b fun _ => gP _

private theorem csPySetRes {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (v : Obj) (hpy : (w.fut f).flav = .py) : CStep w (pySetResult R f v w).1 := by
  unfold pySetResult; refine csBR ?_; split
  · exact (gRepr (.fut f)).b (fun _ => gE _ _) w hi
  · have h1 := csPy hi f (fun y => { y with result := v }) hpy hpy (fun _ h => h)
    have hpy1 := py_mono h1 hpy
    exact csB h1 fun _ _ => csBG (csPy h1.1 f (·.withSt .finished) hpy1 (by unfold Fut.withSt; split <;> exact hpy1)
      (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc))
      fun _ => (gPySched R hR f).b fun _ => gP _

private theorem csPySetExc {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (a : Obj) (hpy : (w.fut f).flav = .py) : CStep w (pySetException R f a w).1 := by
  have htail : ∀ (w1 : World) (v : Obj), CStep w w1 → CStep w1 ((do
      let v : Obj := match v with | .exc e => if e.cls = ECls.stopIteration then .exc (stopIterWrap e) else v | _ => v
      modFut f fun y => { y with exc := v }
      match v with
      | .exc _ => do setSt f .finished; pyScheduleCallbacks R f; modFut f fun y => { y with logTb := true }; pure Obj.none
      | o => attrErr o.typeName "__traceback__" : M Obj) w1).1 := fun w1 v hw1 => by
    have hpy1 := py_mono hw1 hpy
    cases v with
    | exc e =>
      by_cases hsi : e.cls = ECls.stopIteration
      · simp only [hsi, ite_true]
        have h1 := csPy hw1.1 f (fun y => { y with exc := Obj.exc (stopIterWrap e) }) hpy1 hpy1 (fun _ h => h)
        refine csB h1 fun _ _ => ?_
        have hpy2 := py_mono (hw1.trans h1) hpy
        exact csBG (csPy h1.1 f (·.withSt .finished) hpy2 (by unfold Fut.withSt; split <;> exact hpy2)
          (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc))
          fun _ => (gPySched R hR f).b fun _ => (gLogTb f true).b fun _ => gP _
      · simp only [hsi, ite_false]
        have h1 := csPy hw1.1 f (fun y => { y with exc := Obj.exc e }) hpy1 hpy1 (fun _ h => h)
        refine csB h1 fun _ _ => ?_
        have hpy2 := py_mono (hw1.trans h1) hpy
        exact csBG (csPy h1.1 f (·.withSt .finished) hpy2 (by unfold Fut.withSt; split <;> exact hpy2)
          (fun _ hc => by unfold Fut.withSt at hc; split at hc <;> exact hc))
          fun _ => (gPySched R hR f).b fun _ => (gLogTb f true).b fun _ => gP _
    | _ =>
      dsimp only
      exact csBG (csPy hw1.1 f _ hpy1 hpy1 (fun _ h => h)) fun _ => gAE _ _
  unfold pySetException; refine csBR ?_; split
  · exact (gRepr (.fut f)).b (fun _ => gE _ _) w hi
  · cases a with
    | cls c => dsimp +zetaHave only; exact csB (gCallCls R hR c w hi) fun v _ => htail _ v (gCallCls R hR c w hi)
    | _ => dsimp +zetaHave only; exact csB (gP _ w hi) fun v _ => htail _ v (gP _ w hi)

private theorem csCAddCb {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (fn : Obj) (rid : Nat) (hwl : WakeupLive w fn) : CStep w (cAddDoneCallback R f fn rid w).1 := by
  unfold cAddDoneCallback; refine csBR ?_; split
  · exact .refl hi
  · split
    · exact csBG (csCallSoon R hR (w.fut f).loop (.cb fn f rid) w hi
        (fun _ _ h => by cases h) (fun t _ _ h => hwl t (by cases h; rfl))) fun _ => gP _
    · have h1 := gGReg f rid w hi; have hwl1 := hwl.mono h1
      refine csB h1 fun _ _ => ?_
      cases hc : (w.fut f).cbs with
      | none =>
        cases h0 : (w.fut f).cb0 with
        | none =>
          exact csBG (csAddCb h1.1 f _ ⟨fn, rid⟩ hwl1 (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
            (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun c' hm => by
              simp only [Option.toList_some, List.mem_append, List.mem_singleton] at hm
              exact hm.elim Or.inl (fun h => Or.inr (List.mem_append_right _ h)))) fun _ => gP _
        | some _ =>
          exact csBG (csAddCb h1.1 f _ ⟨fn, rid⟩ hwl1 (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
            (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun c' hm => by
              simp only [Option.getD_some, List.mem_append, List.mem_singleton] at hm
              exact hm.elim (fun h => Or.inr (List.mem_append_left _ h)) Or.inl)) fun _ => gP _
      | some l =>
        have hc1 : ((ghostReg f rid w).1.fut f).cbs = some l := hc
        exact csBG (csAddCb h1.1 f _ ⟨fn, rid⟩ hwl1 (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
          (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun c' hm => by
            simp only [Option.getD_some, List.mem_append, List.mem_singleton] at hm
            exact hm.elim (fun h => Or.inr (List.mem_append_left _ h))
              (fun h => h.elim (fun hl => Or.inr (by simp [hc1, hl])) Or.inl))) fun _ => gP _

private theorem csPyAddCb {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (fn : Obj) (rid : Nat) (hwl : WakeupLive w fn) : CStep w (pyAddDoneCallback R f fn rid w).1 := by
  unfold pyAddDoneCallback; refine csBR ?_; split
  · split
    · exact .refl hi
    · exact csBG (csCallSoon R hR (w.fut f).loop (.cb fn f rid) w hi
        (fun _ _ h => by cases h) (fun t _ _ h => hwl t (by cases h; rfl))) fun _ => gP _
  · cases hc : (w.fut f).cbs with
    | none => exact .refl hi
    | some l =>
      have h1 := gGReg f rid w hi; have hc1 : ((ghostReg f rid w).1.fut f).cbs = some l := hc
      exact csB h1 fun _ _ => csBG (csAddCb h1.1 f _ ⟨fn, rid⟩ (hwl.mono h1)
        (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl)
        (fun c' hm => by
          simp only [Option.getD_some, List.mem_append, List.mem_singleton] at hm
          exact hm.elim (fun h => Or.inr (List.mem_append_left _ h))
            (fun h => h.elim (fun hl => Or.inr (by simp [hc1, hl])) Or.inl))) fun _ => gP _

private theorem csCRemLoop (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) (fn : Obj) (len : Nat) :
    ∀ n i kept j w, CInv w → (∀ c ∈ kept, WakeupLive w c.fn) →
      CStep w (cRemoveLoop R f fn len n i kept j w).1 ∧
      (∀ r, (cRemoveLoop R f fn len n i kept j w).2 = .ok r →
        ∀ c ∈ r.1, WakeupLive (cRemoveLoop R f fn len n i kept j w).1 c.fn)
  | 0, _, _, _, _, hi, _ => ⟨.refl hi, fun _ h => by cases h⟩
  | n + 1, i, kept, j, w, hi, hk => by
    unfold cRemoveLoop; rw [M.bind_run]; dsimp only [getFut, read]
    cases hc : (w.fut f).cbs with
    | none => exact ⟨.refl hi, fun _ h => by cases h; exact hk⟩
    | some l =>
      by_cases hlt : i < l.length
      · simp only [hlt, dite_true, M.bind_run]
        have h1 := gCmpEq R hR l[i].fn fn w hi
        have hit := hi.2.2.2 f l[i] (by simp [hc, List.getElem_mem])
        rcases he : cmpEqC R l[i].fn fn w with ⟨w1, r⟩; rw [he] at h1
        cases r with
        | error _ => exact ⟨h1, fun _ h => by cases h⟩
        | ok eq => cases eq with
          | true =>
            simp only [ite_true, M.bind_run]; have h2 := gGCmp l[i].rid w1 h1.1
            obtain ⟨h3, hr3⟩ := csCRemLoop R hR f fn len n (i + 1) kept j _ h2.1 fun c m => ((hk c m).mono h1).mono h2
            exact ⟨(h1.trans h2).trans h3, hr3⟩
          | false =>
            have hk1 : ∀ c ∈ kept ++ [l[i]], WakeupLive w1 c.fn := fun c m => by
              simp only [List.mem_append, List.mem_singleton] at m
              exact m.elim (fun m => (hk c m).mono h1) (· ▸ hit.mono h1)
            by_cases hj : j < len
            · simp only [hj, ite_true]
              obtain ⟨h2, hr2⟩ := csCRemLoop R hR f fn len n (i + 1) (kept ++ [l[i]]) (j + 1) w1 h1.1 hk1
              exact ⟨h1.trans h2, hr2⟩
            · simp only [hj, ite_false]
              obtain ⟨h2, hr2⟩ := csCRemLoop R hR f fn len n (i + 1) (kept ++ [l[i]]) j w1 h1.1 hk1
              exact ⟨h1.trans h2, hr2⟩
      · simp only [hlt, dite_false]; exact ⟨.refl hi, fun _ h => by cases h; exact hk⟩

private theorem gCRemCb (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) (fn : Obj) :
    Guar (cRemoveDoneCallback R f fn) := by
  unfold cRemoveDoneCallback
  refine (gEA f).b fun _ => (gR _).b fun x => ?_
  have hrest : ∀ n : Int, Guar (do
      let x2 ← getFut f
      match x2.cbs with
      | none => pure (Obj.int n)
      | some l =>
        let len := l.length
        if len = 0 then do modFut f fun y => { y with cbs := none }; pure (Obj.int n)
        else match l with
        | [c] => do
          let cmp ← cmpEqC R c.fn fn
          if cmp then do ghostCmpd c.rid; modFut f fun y => { y with cbs := none }; pure (Obj.int (1 + n))
          else pure (Obj.int n)
        | _ => do
          let (kept, j) ← cRemoveLoop R f fn len R.fuel 0 [] 0
          let x3 ← getFut f
          if j = 0 ∨ x3.cbs = none then do
            modFut f fun y => { y with cbs := none }
            pure (Obj.int (len + n))
          else
            let jj := kept.length
            let len2 := (x3.cbs.getD []).length
            if jj ≠ len2 then modFut f fun y => { y with cbs := some kept }
            pure (Obj.int ((len2 : Int) - jj + n))) := fun n =>
    (gR _).b fun x2 => by
      cases x2.cbs with
      | none => exact gP _
      | some l =>
        by_cases hl : l.length = 0
        · simp only [hl, ite_true]; exact (gClrS f).b fun _ => gP _
        · simp only [hl, ite_false]; cases l with
          | nil => exact absurd rfl hl
          | cons c r =>
            cases r with
            | nil => exact (gCmpEq R hR c.fn fn).b fun
                | false => gP _
                | true => (gGCmp _).b fun _ => (gClrS f).b fun _ => gP _
            | cons _ _ =>
              intro w2 hi2
              obtain ⟨h1, hr1⟩ := csCRemLoop R hR f fn _ R.fuel 0 [] 0 w2 hi2 (fun _ h => by cases h)
              refine csB h1 fun p hp => csBR ?_; split
              · exact (gClrS f).b (fun _ => gP _) _ h1.1
              · split
                · exact csBG (csSetCbs h1.1 f p.1 (hr1 p hp)) fun _ => gP _
                · exact .refl h1.1
  dsimp +zetaHave only
  cases x.cb0 with
  | none => exact (gP (0 : Int)).b hrest
  | some c0 =>
    exact (gCmpEq R hR c0.fn fn).b fun cmp =>
      Guar.ite (c := cmp = true)
        (fun _ => (gGCmp c0.rid).b fun _ => (gClr0 f).b fun _ => (gP (1 : Int)).b hrest)
        (fun _ => (gP (0 : Int)).b hrest)

private theorem csPyRemLoop (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) (fn : Obj) :
    ∀ n i kept w, CInv w → (∀ c ∈ kept, WakeupLive w c.fn) →
      CStep w (pyFilterLoop R f fn n i kept w).1 ∧
      (∀ r, (pyFilterLoop R f fn n i kept w).2 = .ok r →
        ∀ c ∈ r, WakeupLive (pyFilterLoop R f fn n i kept w).1 c.fn)
  | 0, _, _, _, hi, _ => ⟨.refl hi, fun _ h => by cases h⟩
  | n + 1, i, kept, w, hi, hk => by
    unfold pyFilterLoop; rw [M.bind_run]; dsimp only [getFut, read]
    by_cases hlt : i < ((w.fut f).cbs.getD []).length
    · simp only [hlt, dite_true, M.bind_run]
      let l := (w.fut f).cbs.getD []
      have hit := hi.2.2.2 f l[i] (List.mem_append_right _ (List.getElem_mem hlt))
      have h1 := gCmpNe R hR l[i].fn fn w hi
      rcases he : cmpNePy R l[i].fn fn w with ⟨w1, r⟩; rw [he] at h1
      cases r with
      | error _ => exact ⟨h1, fun _ h => by cases h⟩
      | ok ne =>
        dsimp only
        by_cases hne : ne = true
        · simp only [hne, Bool.not_true, Bool.false_eq_true, ite_false, ite_true]
          obtain ⟨h3, hr3⟩ := csPyRemLoop R hR f fn n (i + 1) (kept ++ [l[i]]) w1 h1.1 fun c m => by
            simp only [List.mem_append, List.mem_singleton] at m
            exact m.elim (fun m => (hk c m).mono h1) (· ▸ hit.mono h1)
          exact ⟨h1.trans h3, hr3⟩
        · have hnef := Bool.eq_false_iff.2 hne
          simp only [hnef, Bool.not_false, Bool.false_eq_true, ite_true, ite_false]
          have h2 := gGCmp l[i].rid w1 h1.1
          constructor
          · rw [M.bind_run]; rcases hg : ghostCmpd l[i].rid w1 with ⟨w2, r2⟩; rw [hg] at h2
            cases r2 with
            | error _ => exact h1.trans h2
            | ok _ =>
              obtain ⟨h3, _⟩ := csPyRemLoop R hR f fn n (i + 1) kept w2 h2.1 fun c m => ((hk c m).mono h1).mono h2
              exact (h1.trans h2).trans h3
          · intro r hr; rw [M.bind_run] at hr ⊢; rcases hg : ghostCmpd l[i].rid w1 with ⟨w2, r2⟩; rw [hg] at h2 hr
            cases r2 with
            | error _ => cases hr
            | ok _ =>
              obtain ⟨_, hr3⟩ := csPyRemLoop R hR f fn n (i + 1) kept w2 h2.1 fun c m => ((hk c m).mono h1).mono h2
              exact hr3 r hr
    · simp only [hlt, dite_false]; exact ⟨.refl hi, fun _ h => by cases h; exact hk⟩

private theorem gPyRemCb (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) (fn : Obj) :
    Guar (pyRemoveDoneCallback R f fn) := fun w hi => by
  unfold pyRemoveDoneCallback; refine csBR ?_
  cases (w.fut f).cbs with
  | none => exact .refl hi
  | some _ =>
    obtain ⟨h1, hr1⟩ := csPyRemLoop R hR f fn R.fuel 0 [] w hi (fun _ h => by cases h)
    refine csB h1 fun fl hfl => csBR ?_; split
    · exact csBG (csSetCbs h1.1 f fl (hr1 fl hfl)) fun _ => gP _
    · exact .refl h1.1

private theorem gCCErr (f : Nat) : Guar (cCreateCancelledError f) :=
  (gR _).b fun x => by cases x.cancelledExc with | none => exact gP _ | some _ => exact (gCExc f none).b fun _ => gP _
private theorem gPyCErr (f : Nat) : Guar (pyMakeCancelledError f) :=
  (gR _).b fun x => by cases x.cancelledExc with | none => exact gP _ | some _ => exact (gCExc f none).b fun _ => gP _
private theorem gCGetR (f : Nat) : Guar (cGetResult f) :=
  (gR _).b fun x => Guar.ite (fun _ => (gCCErr f).b fun _ => gT _) (fun _ =>
    Guar.ite (fun _ => gE _ _) (fun _ => (gLogTb f false).b fun _ => by cases x.exc with | exc _ => exact gT _ | _ => exact gP _))
private theorem gCRes (f : Nat) : Guar (cResult f) :=
  (gR _).b fun _ => Guar.ite (fun _ => gE _ _) (fun _ => gCGetR f)
private theorem gPyRes (f : Nat) : Guar (pyResult f) :=
  (gR _).b fun x => Guar.ite (fun _ => (gPyCErr f).b fun _ => gT _) (fun _ =>
    Guar.ite (fun _ => gE _ _) (fun _ => (gLogTb f false).b fun _ => by cases x.exc with | none => exact gP _ | exc _ => exact gT _ | _ => exact gAE _ _))
private theorem gDRes (f : Nat) : Guar (dResult f) :=
  (gR _).b fun x => by cases x.flav with | c => exact gCRes f | py => exact gPyRes f
private theorem gDCancel (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (f : Nat) (msg : Obj) :
    Guar (dCancelFut R f msg) := fun w hi => by
  unfold dCancelFut; refine csBR ?_
  cases hfl : (w.fut f).flav with
  | c => exact gCCancel R hR f msg w hi
  | py => exact csPyCancel hi R hR f msg hfl

private theorem csDAddCb {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (f : Nat) (fn : Obj) (hwl : WakeupLive w fn) : CStep w (dAddDoneCallback R f fn w).1 := by
  unfold dAddDoneCallback
  have hr := gRid w hi
  refine csB hr fun rid _ => csBR ?_
  cases ((freshRid w).1.fut f).flav with
  | c => exact csCAddCb hr.1 R hR f fn rid (hwl.mono hr)
  | py => exact csPyAddCb hr.1 R hR f fn rid (hwl.mono hr)

private theorem gTaskCancel (R : Rn) (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t : Nat) (msg : Obj) :
    Guar (taskCancel R co t msg) := by
  unfold taskCancel; refine (gR _).b fun _ => (gLogTb t false).b fun _ =>
    Guar.ite (fun _ => gP _) (fun _ => (gMT t _).b fun _ => (gR _).b fun s => by
      cases s.waiter with
      | none => exact (gMT t _).b fun _ => (gCMsg t msg).b fun _ => gP _
      | _ => exact (hc _ msg).b fun _ =>
          Guar.ite (fun _ => gP _) (fun _ => (gMT t _).b fun _ => (gCMsg t msg).b fun _ => gP _))

private theorem gCancelObj (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (ct : Nat → Obj → M Obj) (hct : ∀ t m, Guar (ct t m)) (o msg : Obj) : Guar (cancelObjOf R ct o msg) := by
  cases o with
  | fut g => exact (gR _).b fun _ => Guar.ite (fun _ => hct g msg) (fun _ => gDCancel R hR g msg)
  | _ => exact gE _ _

private theorem gTaskCancelN (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) : ∀ n t msg, Guar (taskCancelN R n t msg)
  | 0, _, _ => gT _
  | n + 1, t, msg => gTaskCancel R _ (gCancelObj R hR _ (gTaskCancelN R hR n)) t msg

private theorem csStepSoon {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (t : Nat) (e : Option PExc) (ht : CAlive w t) : CStep w (stepSoon R t e w).1 :=
  csCallSoon R hR (w.fut t).loop (.step t e) w hi (fun _ _ h => by cases h; exact ht) (fun _ _ _ h => by cases h)

private theorem gMustCancel (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t g : Nat) :
    Guar (cHandleResult.cMustCancel co t g) :=
  (gR _).b fun _ => Guar.ite (fun _ => (gR _).b fun _ => (hc _ _).b fun _ =>
    Guar.ite (fun _ => gMT t _) (fun _ => gP _)) (fun _ => gP _)

private theorem csCHandle {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t : Nat) (res : Obj) (ht : CAlive w t) :
    CStep w (cHandleResult R co t res w).1 := by
  have hbad : ∀ w0, CInv w0 → CAlive w0 t → CStep w0 (cHandleResult.badYield R t res w0).1 := fun w0 hi0 ht0 => by
    unfold cHandleResult.badYield; have h1 := gRepr res w0 hi0
    exact csB h1 fun _ _ => by split <;> exact csStepSoon h1.1 R hR t _ (ht0.mono h1)
  unfold cHandleResult; refine csBR ?_
  by_cases hself : res = .fut t
  · rw [ite_eq_left hself]; exact csStepSoon hi R hR t _ ht
  · rw [ite_eq_right hself]
    cases res with
    | none => exact csStepSoon hi R hR t none ht
    | fut g =>
      refine csBR ?_
      have hreg : ∀ (fn : Nat → Obj → Nat → M Obj),
          (∀ w0, CInv w0 → ∀ rid, WakeupLive w0 (.wakeup t) → CStep w0 (fn g (.wakeup t) rid w0).1) →
          CStep w ((do
            modFut g fun z => { z with blocking := .bool false }
            let rid ← freshRid
            discard (fn g (.wakeup t) rid)
            modTask t fun s => { s with waiter := .fut g }
            cHandleResult.cMustCancel co t g) w).1 := fun fn hfn => by
        have h1 := gBlk g (.bool false) w hi
        refine csB h1 fun _ _ => ?_
        have h2 := gRid _ h1.1
        refine csB h2 fun rid _ => ?_
        have h3 := csDisc (hfn _ h2.1 rid (fun _ h => by cases h; exact ht.mono (h1.trans h2)))
        exact csBG h3 fun _ => (gMT t _).b fun _ => gMustCancel co hc t g
      rw [M.bind_run]; dsimp only [pure]
      split
      · refine csBR ?_; split
        · exact .refl hi
        · split
          · exact csStepSoon hi R hR t _ ht
          · split
            · exact csStepSoon hi R hR t _ ht
            · exact hreg (cAddDoneCallback R) (fun _ h0 rid hl => csCAddCb h0 R hR g (.wakeup t) rid hl)
      · refine csBR ?_; split
        · exact hbad w hi ht
        · split
          · exact .refl hi
          · split
            · exact csStepSoon hi R hR t _ ht
            · split
              · exact csStepSoon hi R hR t _ ht
              · exact hreg (pyAddDoneCallback R) (fun _ h0 rid hl => csPyAddCb h0 R hR g (.wakeup t) rid hl)
    | _ => exact hbad w hi ht

private theorem csPyHandle {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t : Nat) (res : Obj) (ht : CAlive w t) :
    CStep w (pyHandleResult R co t res w).1 := by
  unfold pyHandleResult; refine csBR ?_; dsimp +zetaHave only
  cases res with
  | fut g =>
    refine csBR ?_; refine csBR ?_; dsimp +zetaHave only
    generalize (if (w.fut g).flav = .c then Obj.bool ((w.fut g).alive && (w.fut g).blocking.truthy) else (w.fut g).blocking) = bl
    split
    · refine csBR ?_; split
      · exact .refl hi
      · split
        · exact csStepSoon hi R hR t _ ht
        · split
          · split
            · exact csStepSoon hi R hR t _ ht
            · have h1 := gBlk g (.bool false) w hi
              exact csB h1 fun _ _ => csBG (csDisc (csDAddCb h1.1 R hR g (.wakeup t) (fun _ h => by cases h; exact ht.mono h1)))
                fun _ => (gMT t _).b fun _ => (gR _).b fun _ => Guar.ite
                  (fun _ => (gR _).b fun _ => (hc _ _).b fun _ => Guar.ite (fun _ => gMT t _) (fun _ => gP _)) (fun _ => gP _)
          · exact csStepSoon hi R hR t _ ht
    · simp only [reduceCtorEq, ite_false]
      have h1 := gRepr (.fut g) w hi
      exact csB h1 fun _ _ => csStepSoon h1.1 R hR t _ (ht.mono h1)
  | none =>
    simp only [reduceCtorEq, ite_false, ite_true]
    exact csStepSoon hi R hR t none ht
  | _ =>
    refine csBR ?_; simp only [reduceCtorEq, ite_false]
    refine csB (gRepr _ w hi) fun _ _ => ?_
    try split
    all_goals exact csStepSoon (gRepr _ w hi).1 R hR t _ (ht.mono (gRepr _ w hi))

private theorem csFinish {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t : Nat) (resp : Resp) (ht : CAlive w t) :
    CStep w (finishStep R co t resp w).1 := by
  unfold finishStep; refine csBR ?_
  cases hfl : (w.fut t).flav with
  | c =>
    cases resp with
    | ret v =>
      dsimp only; refine csBR ?_; split
      · have h1 := gMT t (fun s => { s with mustCancel := false }) w hi
        exact csB h1 fun _ _ => csBR (csDisc (csCFutCancel h1.1 R hR t _ (ht.mono h1)))
      · exact csDisc (csCSetRes hi R hR t v)
    | raise e =>
      dsimp only; split
      · have h1 := gCExc t (some e) w hi; exact csB h1 fun _ _ => csDisc (csCFutCancel h1.1 R hR t .none (ht.mono h1))
      · exact csB (csDisc (csCSetExc hi R hR t (.exc e) ht)) fun _ _ => by split <;> exact .refl (csDisc (csCSetExc hi R hR t (.exc e) ht)).1
    | yld o => dsimp only; exact csCHandle hi R hR co hc t o ht
  | py =>
    cases resp with
    | ret v =>
      dsimp only; refine csBR ?_; split
      · have h1 := gMT t (fun s => { s with mustCancel := false }) w hi
        exact csB h1 fun _ _ => csBR (csDisc (csPyCancel h1.1 R hR t _ (py_mono h1 hfl)))
      · exact csDisc (csPySetRes hi R hR t v hfl)
    | raise e =>
      dsimp only; split
      · have h1 := gCExc t (some e) w hi; exact csB h1 fun _ _ => csDisc (csPyCancel h1.1 R hR t .none (py_mono h1 hfl))
      · exact csB (csDisc (csPySetExc hi R hR t (.exc e) hfl)) fun _ _ => by split <;> exact .refl (csDisc (csPySetExc hi R hR t (.exc e) hfl)).1
    | yld o => dsimp only; exact csPyHandle hi R hR co hc t o ht

private theorem gCEnter (l : Nat) (o : Obj) : Guar (cEnterTask l o) :=
  (gR _).b fun w => Guar.ite (fun _ => gE _ _) (fun _ => by
    cases w.curC with | none => exact gNF (fun _ => rfl) (fun _ => rfl) | some _ => exact (gRepr o).b fun _ => (gRepr _).b fun _ => gE _ _)
private theorem gCLeave (l : Nat) (o : Obj) : Guar (cLeaveTask l o) :=
  (gR _).b fun _ => Guar.ite (fun _ => gE _ _) (fun _ =>
    Guar.ite (fun _ => (gRepr o).b fun _ => (gRepr _).b fun _ => gE _ _) (fun _ => gNF (fun _ => rfl) (fun _ => rfl)))
private theorem gPyEnter (l : Nat) (o : Obj) : Guar (pyEnterTask l o) :=
  (gR _).b fun _ => Guar.ite (fun _ => (gRepr o).b fun _ => (gRepr _).b fun _ => gE _ _) (fun _ => gNF (fun _ => rfl) (fun _ => rfl))
private theorem gPyLeave (l : Nat) (o : Obj) : Guar (pyLeaveTask l o) :=
  (gR _).b fun _ => Guar.ite (fun _ => (gRepr o).b fun _ => (gRepr _).b fun _ => gE _ _) (fun _ =>
    Guar.ite (fun _ => gE _ _) (fun _ => gNF (fun _ => rfl) (fun _ => rfl)))
private theorem gCoro (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (c : Nat) (e : Option PExc) : Guar (coroResume R c e) :=
  (gLog _).b fun _ => (gPopC c).b fun a => (hR a.ops).b fun _ => by
    cases a.resp with
    | raise e => exact Guar.ite (fun _ => gP _) (fun _ => gP _)
    | _ => exact gP _

private theorem csCTaskStep {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t : Nat) (exc : Option PExc) (ht : CAlive w t) :
    CStep w (cTaskStep R co t exc w).1 := by
  have htail : ∀ (w0 : World) (coro : Nat) (e' : Option PExc), CStep w w0 →
      CStep w0 ((do modTask t fun s => { s with waiter := .none }
                    let resp ← coroResume R coro e'; finishStep R co t resp) w0).1 := fun w0 coro e' hw0 => by
    have h3 := gMT t (fun st => { st with waiter := .none }) w0 hw0.1
    refine csB h3 fun _ _ => ?_
    have h4 := gCoro R hR coro e' _ h3.1
    exact csB h4 fun resp _ => csFinish h4.1 R hR co hc t resp (((ht.mono hw0).mono h3).mono h4)
  unfold cTaskStep; refine csBR ?_; have h1 := gCEnter (w.fut t).loop (.fut t) w hi
  refine csB h1 fun _ _ => ?_
  have hb : CStep (cEnterTask (w.fut t).loop (.fut t) w).1 (capture (do
      let x ← getFut t; if x.st ≠ FSt.pending then err .invalidState "~__step(): already done: " else
        let s ← getTask t
        let exc ← if s.mustCancel then do
          let e ← match exc with | some e => if isCancelledExc e then pure e else cCreateCancelledError t | none => cCreateCancelledError t
          modTask t fun s => { s with mustCancel := false }; pure (some e) else pure exc
        modTask t fun s => { s with waiter := .none }
        let resp ← coroResume R s.coro exc; finishStep R co t resp) (cEnterTask (w.fut t).loop (.fut t) w).1).1 := by
    dsimp only [capture]; refine csBR ?_; split
    · exact .refl h1.1
    · refine csBR ?_; dsimp +zetaHave only
      split
      · cases exc with
        | none =>
          have h2 := gCCErr t _ h1.1
          exact csB h2 fun e _ => csB (gMT t _ _ h2.1) fun _ _ => htail _ _ (some e) ((h1.trans h2).trans (gMT t _ _ h2.1))
        | some e0 =>
          dsimp +zetaHave only; split
          · rw [M.bind_run]; dsimp only [pure]
            exact csB (gMT t _ _ h1.1) fun _ _ => htail _ _ (some e0) (h1.trans (gMT t _ _ h1.1))
          · have h2 := gCCErr t _ h1.1
            exact csB h2 fun e _ => csB (gMT t _ _ h2.1) fun _ _ => htail _ _ (some e) ((h1.trans h2).trans (gMT t _ _ h2.1))
      · exact htail _ _ exc h1
  exact csB hb fun r _ => by
    cases r with | ok _ => exact gCLeave _ _ _ hb.1 | error e => exact csBG (Guar.cap (gCLeave _ _) _ hb.1) fun l => by cases l with | error e2 => exact gT e2 | ok _ => exact gT e

private theorem csPyTaskStep {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t : Nat) (exc : Option PExc) (ht : CAlive w t) :
    CStep w (pyTaskStep R co t exc w).1 := by
  have htail : ∀ (w0 : World) (coro : Nat) (e' : Option PExc), CStep w w0 →
      CStep w0 ((do
        modTask t fun s => { s with waiter := .none }
        pyEnterTask (w.fut t).loop (.fut t)
        let r ← capture (do let resp ← coroResume R coro e'; finishStep R co t resp)
        pyLeaveTask (w.fut t).loop (.fut t); rethrow r) w0).1 := fun w0 coro e' hw0 => by
    have h2 := gMT t (fun st => { st with waiter := .none }) w0 hw0.1
    refine csB h2 fun _ _ => ?_
    have h3 := gPyEnter (w.fut t).loop (.fut t) _ h2.1
    refine csB h3 fun _ _ => ?_
    have h4 := gCoro R hR coro e' _ h3.1
    have hcap : CStep _ (capture (do let resp ← coroResume R coro e'; finishStep R co t resp) _).1 :=
      csB h4 fun resp _ => csFinish h4.1 R hR co hc t resp (((ht.mono hw0).mono h2).mono h3 |>.mono h4)
    exact csBG hcap fun r => (gPyLeave _ _).b fun _ => Guar.ret r
  unfold pyTaskStep; refine csBR ?_; split
  · exact .refl hi
  · refine csBR ?_; dsimp +zetaHave only
    split
    · cases exc with
      | none =>
        have h1 := gPyCErr t w hi
        exact csB h1 fun e _ => csB (gMT t _ _ h1.1) fun _ _ => htail _ _ (some e) (h1.trans (gMT t _ _ h1.1))
      | some e0 =>
        dsimp +zetaHave only; split
        · rw [M.bind_run]; dsimp only [pure]
          exact csB (gMT t _ _ hi) fun _ _ => htail _ _ (some e0) (gMT t _ _ hi)
        · have h1 := gPyCErr t w hi
          exact csB h1 fun e _ => csB (gMT t _ _ h1.1) fun _ _ => htail _ _ (some e) (h1.trans (gMT t _ _ h1.1))
    · exact htail _ _ exc (.refl hi)

private theorem csTaskWakeup {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (co : Obj → Obj → M Obj) (hc : ∀ o m, Guar (co o m)) (t f : Nat) (ht : CAlive w t) :
    CStep w (taskWakeup R co t f w).1 := by
  unfold taskWakeup; refine csBR (csBR ?_)
  let m := capture (if (w.fut t).flav = .c ∧ (w.fut f).flav = .c then cGetResult f else dResult f)
  have h1 : CStep w (m w).1 := Guar.cap (Guar.ite (fun _ => gCGetR f) (fun _ => gDRes f)) w hi
  refine csB h1 fun r _ => ?_
  generalize hmw : (m w).1 = w1 at h1 ⊢
  cases (w.fut t).flav with
  | c => cases r with | ok _ => dsimp +zetaHave only; exact csCTaskStep h1.1 R hR co hc t none (ht.mono h1) | error e => dsimp +zetaHave only; exact csCTaskStep h1.1 R hR co hc t (some e) (ht.mono h1)
  | py => cases r with | ok _ => dsimp +zetaHave only; exact csPyTaskStep h1.1 R hR co hc t none (ht.mono h1) | error e => dsimp +zetaHave only; exact csPyTaskStep h1.1 R hR co hc t (some e) (ht.mono h1)

private theorem csTaskInit {w : World} (hi : CInv w) (R : Rn) (hR : ∀ ops, Guar (R.ops ops))
    (t c l : Nat) (ht : t < w.futs.length) : CStep w (taskInit R t c l w).1 := by
  unfold taskInit; refine csBR ?_
  cases hfl : (w.fut t).flav with
  | c =>
    have h1 := gCInit t l w hi
    refine csB h1 fun _ hok => ?_
    have ha1 : CAlive (cInit t l w).1 t := fun _ => by
      unfold cInit at hok ⊢; rw [M.bind_run] at hok ⊢; dsimp only [getFut, read] at hok ⊢
      by_cases ha : (w.fut t).alive = true
      · simp only [ha, ite_true, err, throwE] at hok; cases hok
      · have haf := Bool.eq_false_iff.2 ha
        simp only [haf, Bool.false_eq_true, ite_false] at hok ⊢
        rw [M.bind_run]; unfold setSt modFut modify' at hok ⊢; dsimp only [World.fut] at hok ⊢
        rw [getD_modify]; simp [List.length_modify, ht]
    have h2 : CStep (cInit t l w).1 (modFut t (fun y => { y with task := some { coro := c } }) (cInit t l w).1).1 :=
      csMod h1.1 t (fun y => { y with task := some { coro := c } }) (fun _ => h1.1.1 t) (fun _ => rfl) (fun _ _ a => a) (fun _ _ _ => ⟨rfl, rfl, rfl⟩) (fun _ cb hc => h1.1.2.2.2 t cb hc)
    exact csB h2 fun _ _ => csStepSoon h2.1 R hR t none (ha1.mono h2)
  | py =>
    have h1 := csPyInit hi t l hfl
    have h2 : CStep (pyInit t l w).1 (modFut t (fun y => { y with task := some { coro := c } }) (pyInit t l w).1).1 :=
      csMod h1.1 t (fun y => { y with task := some { coro := c } }) (fun _ => h1.1.1 t) (fun _ => rfl) (fun _ _ a => a) (fun _ _ _ => ⟨rfl, rfl, rfl⟩) (fun _ cb hc => h1.1.2.2.2 t cb hc)
    have hpy2 := py_mono (h1.trans h2) hfl
    exact csB h1 fun _ _ => csB h2 fun _ _ => csStepSoon h2.1 R hR t none (fun hc => by rw [hpy2] at hc; cases hc)

private theorem gRunOne (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (l : Nat) : Guar (runOneLoop R l) := fun w hi => by
  unfold runOneLoop; refine csBR ?_; dsimp only [id]
  cases hf : w.ready.find? (·.1 = l) with
  | none => exact .refl hi
  | some p =>
    obtain ⟨lp, h⟩ := p; have hm : (lp, h) ∈ w.ready := List.mem_of_find?_eq_some hf
    have hlp : lp = l := by simpa using List.find?_some hf
    subst hlp
    have h1 := csNF hi (fun w' => { w' with ready := w'.ready.erase (lp, h) }) rfl (fun _ => List.mem_of_mem_erase)
    have h2 := gNF (f := fun w' : World => { w' with running := lp }) (fun _ => rfl) (fun _ => rfl) _ h1.1
    have hp := h1.trans h2
    have hco : ∀ o m, Guar (cancelObjR R o m) := gCancelObj R hR _ (gTaskCancelN R hR R.fuel)
    refine csB h1 fun _ _ => csB h2 fun _ _ => ?_
    let w2 := (modify' (fun w' => { w' with running := lp }) (modify' (fun w' => { w' with ready := w'.ready.erase (lp, h) }) w).1).1
    have hb : CStep w2 (capture (match h with
        | .cb (.wakeup t) f _ => taskWakeup R (cancelObjR R) t f
        | .cb _ _ _ => do match ← hook R with | .raise e => throwE e | _ => pure ()
        | .step t exc => do match (← getFut t).flav with | .c => cTaskStep R (cancelObjR R) t exc | .py => pyTaskStep R (cancelObjR R) t exc) w2).1 := by
      dsimp only [capture]; cases h with
      | cb fn f rid => cases fn with
        | wakeup t => exact csTaskWakeup hp.1 R hR _ hco t f ((hi.2.2.1 lp t f rid hm).mono hp)
        | _ => exact (gHook R hR).b (fun r => by cases r with | raise e => exact gT e | _ => exact gP _) w2 hp.1
      | step t exc =>
        have ht1 := (hi.2.1 lp t exc hm).mono hp
        refine csBR ?_
        cases (w2.fut t).flav with
        | c => exact csCTaskStep hp.1 R hR _ hco t exc ht1
        | py => exact csPyTaskStep hp.1 R hR _ hco t exc ht1
    exact csBG hb fun r => (gNF (f := fun w' : World => { w' with running := w.running }) (fun _ => rfl) (fun _ => rfl)).b fun _ =>
      by cases r with | error e => exact (gLog (.handler e)).b fun _ => gP _ | ok _ => exact gP _

private theorem gCExcFn (f : Nat) : Guar (cException f) :=
  (gR _).b fun x => Guar.ite (fun _ => gE _ _) (fun _ => Guar.ite (fun _ => (gCCErr f).b fun _ => gT _) (fun _ =>
    Guar.ite (fun _ => gE _ _) (fun _ => by cases x.exc with | none => exact gP _ | _ => exact (gLogTb f false).b fun _ => gP _)))

private theorem gPyExcFn (f : Nat) : Guar (pyException f) :=
  (gR _).b fun _ => Guar.ite (fun _ => (gPyCErr f).b fun _ => gT _) (fun _ =>
    Guar.ite (fun _ => gE _ _) (fun _ => (gLogTb f false).b fun _ => gP _))

private theorem gIterPush (fl : Flav) (f : Nat) :
    Guar (fun w => ({ w with iters := w.iters ++ [{ flav := fl, fut := some f }] }, Except.ok w.iters.length)) :=
  fun _ hi => ⟨hi, Nat.le_refl _, fun _ _ => ⟨rfl, fun _ => ⟨id, fun _ => ⟨rfl, rfl, rfl⟩⟩⟩⟩

private theorem gCIterNext (i : Nat) : Guar (cIterNext i) := by
  unfold cIterNext
  refine (gR _).b fun it => ?_
  cases it.fut with
  | none => exact gP _
  | some f => exact (gR _).b fun _ =>
      Guar.ite (fun _ => Guar.ite (fun _ => (gBlk f (.bool true)).b fun _ => gP _) (fun _ => gE _ _))
               (fun _ => (gCRes f).b fun _ => gP _)

private theorem gPyIterNext (i : Nat) : Guar (pyIterNext i) := by
  unfold pyIterNext
  refine (gR _).b fun it => ?_
  dsimp only
  let f := it.fut.getD 0
  let setP (p : Nat) : M Unit := modify' fun w => { w with iters := w.iters.modify i fun y => { y with pc := p } }
  have gSP : ∀ p, Guar (setP p) := fun p => gNF (f := fun w => { w with iters := w.iters.modify i fun y => { y with pc := p } }) (fun _ => rfl) (fun _ => rfl)
  match it.pc with
  | 0 => exact (gR _).b fun _ =>
      Guar.ite (fun _ => (gBlk f (.bool true)).b fun _ => (gSP 1).b fun _ => gP _)
               (fun _ => (gSP 2).b fun _ => (gPyRes f).b fun _ => gP _)
  | 1 => exact (gSP 2).b fun _ => (gR _).b fun _ =>
      Guar.ite (fun _ => gE _ _) (fun _ => (gPyRes f).b fun _ => gP _)
  | _ + 2 => exact gP _

private theorem gDispatch (R : Rn) (hR : ∀ ops, Guar (R.ops ops)) (op : Op) : Guar (dispatch R op) := by
  have hok : ∀ fl, CFutOK ({ flav := fl } : Fut) := fun fl h => by cases h; exact ⟨fun _ => ⟨rfl, rfl, rfl⟩, fun _ => ⟨rfl, rfl⟩, fun h0 => absurd rfl h0⟩
  cases op with
  | new fl l =>
    intro w hi; unfold dispatch
    have h1 := gNew { flav := fl, cbs := if fl = .py then none else none } (by cases fl <;> exact hok _) ⟨rfl, by split <;> rfl⟩ w hi
    refine csB h1 fun f hf => ?_
    have hfe : f = w.futs.length := by dsimp [newObj] at hf; cases hf; rfl
    have hfl : ((newObj { flav := fl, cbs := if fl = .py then none else none } w).1.fut f).flav = fl := by
      show ((w.futs ++ [_]).getD f default).flav = fl; rw [hfe, getD_app1]; simp
    cases fl with
    | c => exact csBG (gCInit f l _ h1.1) fun _ => gP _
    | py => exact csBG (csPyInit h1.1 f l hfl) fun _ => gP _
  | newUninit fl => exact (gNew { flav := fl } (hok fl) ⟨rfl, rfl⟩).b fun _ => gP _
  | init f l => exact (gNFut f).b fun _ w hi => csBR (by
      cases hfl : (w.fut f).flav with
      | c => exact (gCInit f l).b (fun _ => gP _) w hi
      | py => exact csBG (csPyInit hi f l hfl) fun _ => gP _)
  | result f => exact (gNFut f).b fun _ => gDRes f
  | exception f => exact (gNFut f).b fun _ => (gR _).b fun x => match x.flav with | .c => gCExcFn f | .py => gPyExcFn f
  | setResult f v => exact (gNFut f).b fun _ => (gR _).b fun _ => Guar.ite (fun _ => gE _ _) fun _ w hi => csBR (by
      cases hfl : (w.fut f).flav with | c => exact csCSetRes hi R hR f v | py => exact csPySetRes hi R hR f v hfl)
  | setException f a => exact (gNFut f).b fun _ => (gR _).b fun _ => Guar.ite (fun _ => gE _ _) fun _ w hi => csBR (by
      cases hfl : (w.fut f).flav with
      | c =>
        have hea := gEA f w hi
        exact csB hea fun _ hok => csCSetExc hea.1 R hR f a (fun _ => by
          simp only [ensureAlive, M.bind_run, getFut, read] at hok
          by_cases ha : (w.fut f).alive = true
          · simp only [ensureAlive, M.bind_run, getFut, read, ha, ite_true]; exact ha
          · simp [ha, throwE] at hok)
      | py => exact csPySetExc hi R hR f a hfl)
  | cancel f msg => exact (gNFut f).b fun _ => (gR _).b fun _ => Guar.ite (fun _ => gTaskCancelN R hR R.fuel f msg) (fun _ => gDCancel R hR f msg)
  | addCb f k => exact (gNFut f).b fun _ w hi => csDAddCb hi R hR f (.cb k) (fun _ h => by cases h)
  | removeCb f k => exact (gNFut f).b fun _ => (gR _).b fun x => by cases x.flav with | c => exact gCRemCb R hR f (.cb k) | py => exact gPyRemCb R hR f (.cb k)
  | makeCancelledError f => exact (gNFut f).b fun _ => (gR _).b fun x => by cases x.flav with | c => exact (gCCErr f).b fun _ => gP _ | py => exact (gPyCErr f).b fun _ => gP _
  | setBlocking f v => exact (gNFut f).b fun _ => (gR _).b fun x => by cases x.flav with | c => exact (gEA f).b fun _ => (gBlk f _).b fun _ => gP _ | py => exact (gBlk f v).b fun _ => gP _
  | setLogTb f _ => exact (gNFut f).b fun _ => Guar.ite (fun _ => gE _ _) (fun _ => (gLogTb f false).b fun _ => gP _)
  | setCancelMsg f v => exact (gNFut f).b fun _ => (gCMsg f v).b fun _ => gP _
  | iter f =>
    exact (gNFut f).b fun _ => (gR _).b fun x => by
      dsimp +zetaHave only
      exact Guar.ite (fun _ => (gEA f).b fun _ => (gIterPush x.flav f).b fun _ => gP _)
        (fun _ => (gIterPush x.flav f).b fun _ => gP _)
  | iterNext i => exact (gNIt i).b fun it => by cases it.flav with | c => exact gCIterNext i | py => exact gPyIterNext i
  | iterThrow i e => exact (gNIt i).b fun it => (gNF (f := fun w => { w with iters := w.iters.modify i fun y => match it.flav with | .c => { y with fut := none } | .py => { y with pc := 2 } }) (fun _ => rfl) (fun _ => rfl)).b fun _ => Guar.ite (fun _ => gT _) (fun _ => gT _)
  | iterClose i => exact (gNIt i).b fun it => (gNF (f := fun w => { w with iters := w.iters.modify i fun y => match it.flav with | .c => { y with fut := none } | .py => { y with pc := 2 } }) (fun _ => rfl) (fun _ => rfl)).b fun _ => gP _
  | runOne l => exact gRunOne R hR l
  | newTask fl c l =>
    intro w hi; unfold dispatch; have h1 := gNew { flav := fl } (hok fl) ⟨rfl, rfl⟩ w hi
    exact csB h1 fun t ht => csBG (csTaskInit h1.1 R hR t c l (by dsimp [newObj] at ht; cases ht; show w.futs.length < (w.futs ++ [_]).length; simp)) fun _ => gP _
  | uncancel t =>
    exact (gNFut t).b fun _ => (gR _).b fun _ => by
      dsimp +zetaHave only
      exact Guar.ite
        (fun _ => (gMT t _).b fun _ => (gR _).b fun _ =>
          Guar.ite (fun _ => (gMT t _).b fun _ => (gR _).b fun _ => gP _) (fun _ => (gR _).b fun _ => gP _))
        (fun _ => (gR _).b fun _ => gP _)
  | enterTask fl l o =>
    exact (gNObj o).b fun _ => by
      dsimp +zetaHave only
      cases fl with | c => exact (gCEnter l o).b fun _ => gP _ | py => exact (gPyEnter l o).b fun _ => gP _
  | leaveTask fl l o =>
    exact (gNObj o).b fun _ => by
      dsimp +zetaHave only
      cases fl with | c => exact (gCLeave l o).b fun _ => gP _ | py => exact (gPyLeave l o).b fun _ => gP _
  | swapTask fl l o =>
    exact (gNObj o).b fun _ => by
      cases fl with
      | c =>
        unfold cSwapTask
        exact (gR _).b fun _ => Guar.ite (fun _ => gE _ _) (fun _ => (gNF (f := fun w => { w with curC := if o = .none then none else some o }) (fun _ => rfl) (fun _ => rfl)).b fun _ => gP _)
      | py =>
        unfold pySwapTask
        exact (gR _).b fun _ => by
          dsimp +zetaHave only
          exact Guar.ite
            (fun _ => Guar.ite (fun _ => (gE _ _).b fun _ => gP _) (fun _ => (gNF (f := fun w => { w with curPy := w.curPy.filter (·.1 ≠ l) }) (fun _ => rfl) (fun _ => rfl)).b fun _ => gP _))
            (fun _ => (gNF (f := fun w => { w with curPy := w.curPy.filter (·.1 ≠ l) ++ [(l, o)] }) (fun _ => rfl) (fun _ => rfl)).b fun _ => gP _)
  | cancelled _ | done _ | getBlocking _ =>
    exact (gNFut _).b fun _ => (gR _).b fun x => by cases x.flav <;> exact gP _
  | getCancelMsg _ | cancelling _ | getMustCancel _ | getFutWaiter _ =>
    exact (gNFut _).b fun _ => (gR _).b fun _ => gP _
  | getLoop f => exact (gNFut f).b fun _ => (gR _).b fun _ => Guar.ite (fun _ => gP _) (fun _ => gT _)
  | getCallbacks f => exact (gNFut f).b fun _ => (gR _).b fun x => by cases x.flav with | c => exact (gEA f).b fun _ => gP _ | py => cases x.cbs with | none => exact gAE _ _ | some _ => exact gP _
  | getState f | getLogTb f | getResultAttr f | getExcAttr f =>
    exact (gNFut f).b fun _ => (gR _).b fun _ => by
      dsimp +zetaHave only
      exact Guar.ite (fun _ => (gEA f).b fun _ => gP _) (fun _ => gP _)
  | currentTask fl _ => exact (gR _).b fun _ => by cases fl <;> exact gP _

private theorem gRunList {g : Op → M Obj} (hg : ∀ op, Guar (g op)) : ∀ ops, Guar (runList g ops)
  | [] => gP _
  | op :: ops => (Guar.cap (hg op)).b fun r => (gLog (.op r)).b fun _ => gRunList hg ops

private theorem gRunOp : ∀ n op, Guar (runOp n op)
  | 0, _ => gT _
  | n + 1, op => gDispatch ⟨runList (fun o => runOp n o), n + 1⟩ (gRunList (gRunOp n)) op

private theorem cinv_reach (w : World) (hw : Reach w) : CInv w := by
  obtain ⟨fuel, ops, script, coros, eqv, rfl⟩ := hw
  exact (gRunList (gRunOp fuel) ops (start script coros eqv)
    ⟨fun _ => default_ok, fun _ _ _ h => by simp [start] at h,
     fun _ _ _ _ h => by simp [start] at h, fun _ _ h => by simp [start, World.fut, default_cb] at h⟩).1

theorem outcomeFinalC_proven : OutcomeFinalC := fun w hw f hfl hne =>
  ((cinv_reach w hw).1 f hfl).2.2 hne

theorem resultAfterSetC_proven : ResultAfterSetC := by
  intro w hw f v n hf hfl htask hok
  have hi := cinv_reach w hw
  cases n with
  | zero => simp [runOp, throwE] at hok
  | succ n' =>
    let R : Rn := ⟨runList (fun o => runOp n' o), n' + 1⟩
    have hR : ∀ ops, Guar (R.ops ops) := gRunList (gRunOp n')
    have hset : (cFutSetResult R f v w).2 = .ok .none := by
      simpa [R, runOp, dispatch, needFut, read, hf, isTask, getFut, htask, hfl, M.bind_run] using hok
    have heq : (runOp (n' + 1) (.setResult f v) w).1 = (cFutSetResult R f v w).1 := by
      simp [R, runOp, dispatch, needFut, read, hf, isTask, getFut, htask, hfl, M.bind_run]
    rw [heq]; unfold cFutSetResult at hset ⊢; rw [M.bind_run] at hset ⊢; dsimp only [ensureAlive] at hset ⊢
    rw [M.bind_run] at hset ⊢; dsimp only [getFut, read] at hset ⊢
    by_cases ha : (w.fut f).alive = true
    · simp only [ha, ite_true] at hset ⊢
      rw [show ((pure () : M Unit) w) = (w, .ok ()) from rfl] at hset ⊢
      dsimp only at hset ⊢
      rw [M.bind_run] at hset ⊢
      dsimp only [getFut, read] at hset ⊢
      by_cases hp : (w.fut f).st = .pending
      · simp only [hp, ne_eq, not_true_eq_false, ite_false] at hset ⊢
        obtain ⟨he, hg⟩ := (hi.1 f hfl).2.1 hp
        let w1 := (modFut f (fun y => { y with result := v }) w).1
        have h1 : CStep w w1 := csMod hi f _ (fun _ _ => ⟨fun _ => ⟨hp, he, hg⟩, fun _ => ⟨he, hg⟩, fun h => absurd hp h⟩) (fun _ => rfl) (fun _ _ a => a) (fun _ _ hn => absurd hp hn) (fun _ c hc => hi.2.2.2 f c hc)
        let w2 := (setSt f .finished w1).1
        have h2 : CStep w1 w2 := csSetStDone h1.1 f .finished (by decide) (fun _ => by rw [fut_mod, ite_eq_left hf]; exact ha) (by rw [fut_mod, ite_eq_left hf]; exact hp)
        have h3 : CStep w2 (cScheduleCallbacks R f w2).1 := gCSched R hR f w2 h2.1
        rw [M.bind_run, show modFut f (fun y => { y with result := v }) w = (w1, .ok ()) from rfl] at hset ⊢
        dsimp only at hset ⊢
        rw [M.bind_run, show setSt f .finished w1 = (w2, .ok ()) from rfl] at hset ⊢
        dsimp only at hset ⊢
        rw [M.bind_run] at hset ⊢
        rcases hs : cScheduleCallbacks R f w2 with ⟨w3, rs⟩; rw [hs] at hset h3
        cases rs with
        | error _ => cases hset
        | ok _ =>
          have h123 := (h1.trans h2).trans h3
          have hf3 := Nat.lt_of_lt_of_le hf h123.2.1; have hf2 := Nat.lt_of_lt_of_le hf (h1.trans h2).2.1
          have hfl3 : (w3.fut f).flav = .c := (h123.2.2 f hf).1.trans hfl
          have ha3 : (w3.fut f).alive = true := ((h123.2.2 f hf).2 hfl).1 ha
          have hw2 : (w2.fut f).flav = .c ∧ (w2.fut f).st = .finished ∧ (w2.fut f).result = v ∧ (w2.fut f).exc = .none := by
            dsimp only [World.fut, w2, w1, setSt, modFut, modify']
            rw [list_mod_mod, getD_modify, ite_eq_left ⟨rfl, hf⟩]
            simp only [World.fut, List.getD_eq_getElem?_getD] at hfl hp he
            simp [Fut.withSt, hp, hfl, he]
          obtain ⟨hs3, hr3, he3⟩ := ((h3.2.2 f hf2).2 hw2.1).2 (by rw [hw2.2.1]; decide)
          dsimp only at hf3 hs3 hr3 he3
          change (runOp (n' + 1) (Op.result f) w3).snd = Except.ok v
          simp only [runOp, dispatch, needFut, read, id, M.bind_run, dResult, getFut, cResult, cGetResult]
          rw [ite_eq_left hf3]
          simp only [M.pure_run, M.bind_run, read, hfl3, ha3, Bool.not_true, Bool.false_eq_true,
            hs3.trans hw2.2.1, he3.trans hw2.2.2.2, hr3.trans hw2.2.2.1,
            reduceCtorEq, ne_eq, not_true_eq_false, ite_false, modFut, modify']
      · simp only [hp, ne_eq, not_false_eq_true, ite_true, err, throwE] at hset; cases hset
    · simp only [ha] at hset; cases hset

end PyLean.AsyncioFut
