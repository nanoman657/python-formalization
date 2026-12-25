import PyLean.ThreadingPrims.ShapeInv

/-!
Step preservation (`shapeInv_step`), initialization (`shapeInv_init`), and reachability
(`shapeInv_reach`) for `ShapeInv`.
-/

namespace PyLean.ThreadingPrims

/-! ### `PreservesBase` for semaphore, event, and barrier bodies -/

theorem pbase_waitBegin (c : Nat) (tmo : Bool) : Guar PreservesBase (waitBegin c tmo) := by
  constructor; intro w
  unfold waitBegin
  refine bind_at PreservesBase.pre w ((pbase_isOwned c).run w) fun o => ?_
  by_cases ho : o = true
  · subst ho; simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    refine Guar.bind PreservesBase.pre pbase_alloc fun wl =>
      Guar.bind PreservesBase.pre (pbase_lockTry wl) fun _ => ?_
    constructor; intro w1
    change PreservesBase w1 ((getC c >>= fun cd =>
      setC c { cd with waiters := cd.waiters ++ [wl] } >>= fun _ =>
      lockRelease cd.lock >>= fun _ =>
      if !tmo then pure (Park.acq wl, [Pt.wBlocked c wl])
      else pure (Park.tryW wl, [Pt.wTried c wl])) w1).1
    rw [m_bind_run, getC_run]
    refine bind_at PreservesBase.pre w1 (pbase_setC_at w1 c _ rfl) fun _ =>
      Guar.bind PreservesBase.pre (pbase_lockRelease _) fun _ =>
        Guar.ite (Guar.pure PreservesBase.pre _) (Guar.pure PreservesBase.pre _)
  · simp only [show (!o) = true by cases o <;> simp_all, ↓reduceIte]
    exact Guar.throw PreservesBase.pre _

theorem pbase_semLoop (s : Nat) (b t e : Bool) : Guar PreservesBase (semLoop s b t e) := by
  constructor; intro w; unfold semLoop; rw [m_bind_run, getS_run]; dsimp only
  split
  · have := pbase_waitBegin; exact (by pbase_tac : Guar PreservesBase _).run w
  · exact bind_at PreservesBase.pre w (pbase_setS_at w s _ rfl) fun _ => Guar.pure PreservesBase.pre _

theorem pbase_semRelBody (s n : Nat) : Guar PreservesBase (semRelBody s n) := by
  constructor; intro w; unfold semRelBody; rw [m_bind_run, getS_run]; dsimp only
  exact bind_at PreservesBase.pre w (pbase_setS_at w s _ rfl) fun _ =>
    Guar.bind PreservesBase.pre (pbase_notify _ _) fun _ => Guar.pure PreservesBase.pre _

theorem pbase_bsemRelBody (s n : Nat) : Guar PreservesBase (bsemRelBody s n) := by
  constructor; intro w; unfold bsemRelBody; rw [m_bind_run, getS_run]; dsimp only
  split
  · exact PreservesBase.pre.refl w
  · exact bind_at PreservesBase.pre w (pbase_setS_at w s _ rfl) fun _ =>
      Guar.bind PreservesBase.pre (pbase_notify _ _) fun _ => Guar.pure PreservesBase.pre _

theorem pbase_evSetBody (e : Nat) : Guar PreservesBase (evSetBody e) := by
  constructor; intro w; unfold evSetBody; rw [m_bind_run, getE_run]; dsimp only
  exact bind_at PreservesBase.pre w (pbase_setE_at w e _ rfl) fun _ =>
    Guar.bind PreservesBase.pre (pbase_notifyAll _) fun _ => Guar.pure PreservesBase.pre _

theorem pbase_evClearBody (e : Nat) : Guar PreservesBase (evClearBody e) := by
  constructor; intro w; unfold evClearBody; rw [m_bind_run, getE_run]; dsimp only
  exact bind_at PreservesBase.pre w (pbase_setE_at w e _ rfl) fun _ => Guar.pure PreservesBase.pre _

theorem pbase_evWaitBody (e : Nat) (tmo : Bool) : Guar PreservesBase (evWaitBody e tmo) := by
  have := pbase_waitBegin; unfold evWaitBody getE; pbase_tac

theorem pbase_barBreak (b : Nat) : Guar PreservesBase (barBreak b) := by
  constructor; intro w; unfold barBreak; rw [m_bind_run, getB_run]; dsimp only
  exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ => pbase_notifyAll _

theorem pbase_callAction (a : Act) : Guar PreservesBase (callAction a) := by
  cases a <;> unfold callAction <;> pbase_tac

theorem pbase_barRelease (b : Nat) : Guar PreservesBase (barRelease b) := by
  unfold barRelease
  refine Guar.tryCatch PreservesBase.pre ?_ fun _ =>
    Guar.bind PreservesBase.pre (pbase_barBreak b) fun _ => Guar.throw PreservesBase.pre _
  refine Guar.bind PreservesBase.pre (Guar.read PreservesBase.pre _) fun x =>
    Guar.bind PreservesBase.pre (pbase_callAction x.action) fun _ => ?_
  constructor; intro w; rw [m_bind_run, getB_run]; dsimp only
  exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ => pbase_notifyAll _

theorem pbase_barExit (b : Nat) : Guar PreservesBase (barExit b) := by
  constructor; intro w; unfold barExit; rw [m_bind_run, getB_run]; dsimp only
  split
  · split
    · exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ => pbase_notifyAll _
    · exact PreservesBase.pre.refl w
  · exact PreservesBase.pre.refl w

theorem pbase_barFin (b : Nat) : Guar PreservesBase (do
    let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) := by
  constructor; intro w; rw [m_bind_run, getB_run]; dsimp only
  exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ => pbase_barExit b

theorem pbase_barWaitFor (b : Nat) (i : Int) : Guar PreservesBase (barWaitFor b i) := by
  have := pbase_waitBegin; unfold barWaitFor getB; pbase_tac

theorem pbase_barAfterEnter (b : Nat) : Guar PreservesBase (barAfterEnter b) := by
  constructor; intro w; unfold barAfterEnter; rw [m_bind_run, getB_run]; dsimp only
  refine bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ =>
    Guar.barFinally PreservesBase.pre ?_ (pbase_barFin b)
  refine Guar.bind PreservesBase.pre (Guar.read PreservesBase.pre _) fun _ =>
    Guar.ite (Guar.bind PreservesBase.pre (pbase_barRelease b) fun _ => Guar.pure PreservesBase.pre _)
      (pbase_barWaitFor b _)

theorem pbase_barEnter (b : Nat) : Guar PreservesBase (barEnter b) := by
  have := pbase_waitBegin; have := pbase_barAfterEnter; unfold barEnter getB; pbase_tac

theorem pbase_barResetBody (b : Nat) : Guar PreservesBase (barResetBody b) := by
  constructor; intro w; unfold barResetBody; rw [m_bind_run, getB_run]; dsimp only
  split
  · split
    · exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ =>
        Guar.bind PreservesBase.pre (pbase_notifyAll _) fun _ => Guar.pure PreservesBase.pre _
    · split
      · exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ =>
          Guar.bind PreservesBase.pre (pbase_notifyAll _) fun _ => Guar.pure PreservesBase.pre _
      · exact (Guar.bind PreservesBase.pre (pbase_notifyAll _) fun _ => Guar.pure PreservesBase.pre _).run w
  · exact bind_at PreservesBase.pre w (pbase_setB_at w b _ rfl) fun _ =>
      Guar.bind PreservesBase.pre (pbase_notifyAll _) fun _ => Guar.pure PreservesBase.pre _

/-! ### `finish_shape` and `park` helpers -/

theorem finish_shape {nL nC nS nE nB : Nat} {w w1 : World} {t : Nat} {r : Except Exc Res}
    (ht : t < w.ths.length) (hpb : PreservesBase w w1) (hS : ShapeInv nL nC nS nE nB w)
    (hctl : match r with
      | .ok (.park p k) =>
        ValidCtl nL nC nS nE nB w1 (.park p k) ∧
        (ownWl (.park p k) = none ∨ ownWl (.park p k) = ownWl (w.th t).ctl ∨
          (w1.locks.length = w.locks.length + 1 ∧ ownWl (.park p k) = some w.locks.length))
      | _ => True) :
    ShapeInv nL nC nS nE nB (finish t (w1, r)) := by
  have hL1 := hpb.layout hS.layout
  have hlen : w1.ths.length = w.ths.length := by rw [hpb.thsEq]
  have ht' : t < w1.ths.length := by omega
  have hfin_len : (finish t (w1, r)).ths.length = w.ths.length := by
    unfold finish setTh; cases r with | error _ => simp [hlen] | ok res => cases res <;> simp [hlen]
  have hfin_same : (finish t (w1, r)).conds = w1.conds ∧ (finish t (w1, r)).sems = w1.sems ∧
      (finish t (w1, r)).evs = w1.evs ∧ (finish t (w1, r)).bars = w1.bars ∧
      (finish t (w1, r)).locks = w1.locks := by
    unfold finish setTh; cases r with | error _ => simp | ok res => cases res <;> simp
  have hother : ∀ u, u ≠ t → (finish t (w1, r)).th u = w.th u := fun u hne => by
    unfold finish setTh World.th
    cases r with
    | error _ => simp only [getD_set_ne _ _ _ _ (Ne.symm hne), hpb.thsEq]
    | ok res => cases res <;> simp only [getD_set_ne _ _ _ _ (Ne.symm hne), hpb.thsEq]
  have hrest : ((finish t (w1, r)).th t).rest = (w.th t).rest := by
    unfold finish setTh World.th
    cases r with
    | error _ => simp only [hpb.thsEq, set_getD_eq _ _ _ ht]
    | ok res => cases res <;> simp only [hpb.thsEq, set_getD_eq _ _ _ ht]
  have hnew_ctl : match r with
      | .ok (.park p k) => ((finish t (w1, r)).th t).ctl = .park p k
      | .ok .oos => ((finish t (w1, r)).th t).ctl = .oos
      | .ok (.ret _) => ((finish t (w1, r)).th t).ctl = .next
      | .error _ => ((finish t (w1, r)).th t).ctl = .next := by
    unfold finish setTh World.th
    cases r with
    | error _ => simp only [set_getD_eq _ _ _ ht']
    | ok res => cases res <;> simp only [set_getD_eq _ _ _ ht']
  rcases hfin_same with ⟨hc, hs, he, hb, hl⟩
  refine ⟨⟨by rw [hc]; exact hL1.condsLen, by rw [hs]; exact hL1.semsLen,
    by rw [he]; exact hL1.evsLen, by rw [hb]; exact hL1.barsLen, by rw [hl]; exact hL1.locksGe,
    fun c hc' => by unfold World.cond; rw [hc]; exact hL1.userCond c hc',
    fun s hs' => by unfold World.sem World.cond; rw [hs, hc]; exact hL1.semCond s hs',
    fun e he' => by unfold World.ev World.cond; rw [he, hc]; exact hL1.evCond e he',
    fun b hb' => by unfold World.bar World.cond; rw [hb, hc]; exact hL1.barCond b hb'⟩, ?_, ?_⟩
  · intro u hu; rw [hfin_len] at hu
    by_cases heq : u = t
    · subst heq; refine ⟨?_, by rw [hrest]; exact (hS.validTh u hu).2⟩
      cases r with
      | error _ => rw [hnew_ctl]; trivial
      | ok res =>
        cases res with
        | oos | ret _ => rw [hnew_ctl]; trivial
        | park p k =>
          rw [hnew_ctl]
          exact hctl.1.mono_locks (by rw [hl]; exact Nat.le_refl _)
            (fun c _ => by unfold World.cond; rw [hc]) hL1
    · rw [hother u heq]
      exact ⟨(hS.validTh u hu).1.mono_locks (by rw [hl]; exact hpb.locksLe)
        (fun c hc' => by unfold World.cond; rw [hc]; exact hpb.condLock c hc') hS.layout,
        (hS.validTh u hu).2⟩
  · intro t1 ht1 t2 ht2 wl h1 h2; rw [hfin_len] at ht1 ht2
    by_cases e1 : t1 = t <;> by_cases e2 : t2 = t
    · exact e1.trans e2.symm
    · subst e1; rw [hother t2 e2] at h2
      cases r with
      | error _ => rw [hnew_ctl] at h1; cases h1
      | ok res => cases res with
        | oos | ret _ => rw [hnew_ctl] at h1; cases h1
        | park p k =>
          rw [hnew_ctl] at h1
          rcases hctl.2 with hn | ho | ⟨_, hnew⟩
          · rw [hn] at h1; cases h1
          · rw [ho] at h1; exact hS.ownUniq t1 ht1 t2 ht2 wl h1 h2
          · rw [hnew] at h1; cases h1; have := ownWl_bounds (hS.validTh t2 ht2).1 h2; omega
    · subst e2; rw [hother t1 e1] at h1
      cases r with
      | error _ => rw [hnew_ctl] at h2; cases h2
      | ok res => cases res with
        | oos | ret _ => rw [hnew_ctl] at h2; cases h2
        | park p k =>
          rw [hnew_ctl] at h2
          rcases hctl.2 with hn | ho | ⟨_, hnew⟩
          · rw [hn] at h2; cases h2
          · rw [ho] at h2; exact hS.ownUniq t1 ht1 t2 ht2 wl h1 h2
          · rw [hnew] at h2; cases h2; have := ownWl_bounds (hS.validTh t1 ht1).1 h1; omega
    · rw [hother t1 e1] at h1; rw [hother t2 e2] at h2
      exact hS.ownUniq t1 ht1 t2 ht2 wl h1 h2

/-- Common postcondition for a segment body whose only park comes from `waitBegin c tmo`. -/
def BodyOk (nL nC nS nE nB : Nat) (l : Nat) (w : World) (out : World × Except Exc Res) : Prop :=
  PreservesBase w out.1 ∧
  match out.2 with
  | .ok (.park p k) =>
    ValidCtl nL nC nS nE nB out.1 (.park p (k ++ [.withExit l])) ∧
    out.1.locks.length = w.locks.length + 1 ∧
    ownWl (.park p (k ++ [.withExit l])) = some w.locks.length
  | _ => True

theorem bodyOk_of_ret {nL nC nS nE nB l : Nat} {w : World} {m : M Res}
    (hpb : PreservesBase w (m w).1)
    (hnp : ∀ p k, (m w).2 ≠ .ok (.park p k)) : BodyOk nL nC nS nE nB l w (m w) := by
  refine ⟨hpb, ?_⟩
  cases h : (m w).2 with
  | error _ => trivial
  | ok x => cases x with
    | oos | ret _ => trivial
    | park p k => exact absurd h (hnp p k)

theorem bodyOk_waitBegin {nL nC nS nE nB c l : Nat} {tail : List Pt} {tmo : Bool} {w : World}
    (hL : Layout nL nC nS nE nB w) (hc : c < w.conds.length)
    (hv_blk : ∀ w1 : World, w1.locks.length = w.locks.length + 1 →
      ValidCtl nL nC nS nE nB w1 (.park (.acq w.locks.length) (.wBlocked c w.locks.length :: (tail ++ [.withExit l]))))
    (hv_try : tmo = true → ∀ w1 : World, w1.locks.length = w.locks.length + 1 →
      ValidCtl nL nC nS nE nB w1 (.park (.tryW w.locks.length) (.wTried c w.locks.length :: (tail ++ [.withExit l])))) :
    BodyOk nL nC nS nE nB l w
      ((waitBegin c tmo >>= fun pk => pure (Res.park pk.1 (pk.2 ++ tail))) w) := by
  have ⟨hpb, hout⟩ := waitBegin_step hL hc (tmo := tmo)
  rw [m_bind_run]
  rcases ew : waitBegin c tmo w with ⟨w1, res⟩
  rw [ew] at hpb hout; dsimp only at hpb hout ⊢
  cases res with
  | error _ => exact ⟨hpb, trivial⟩
  | ok pk =>
    rcases pk with ⟨p, k⟩
    dsimp only; rw [m_pure_run]
    refine ⟨hpb, ?_⟩
    rcases hout with ⟨hl1, ⟨_, hp, hk⟩ | ⟨ht, hp, hk⟩⟩
    · subst hp; subst hk; exact ⟨hv_blk w1 hl1, hl1, rfl⟩
    · subst hp; subst hk; exact ⟨hv_try ht w1 hl1, hl1, rfl⟩

theorem ret_withExit_ok {nL nC nS nE nB l : Nat} {w : World} {m : M Res}
    (hb : BodyOk nL nC nS nE nB l w (m w)) :
    let out := (match seg m w with
      | (w', Except.ok (Res.park q k')) => (w', Except.ok (Res.park q (k' ++ [Pt.withExit l])))
      | (w', Except.ok (Res.ret r')) => ret [Pt.withExit l] r' w'
      | (w', Except.ok Res.oos) => (w', Except.ok Res.oos)
      | (w', Except.error e) => (w', Except.error e))
    PreservesBase w out.1 ∧
      match out.2 with
      | .ok (.park p k) =>
        ValidCtl nL nC nS nE nB out.1 (.park p k) ∧
        out.1.locks.length = w.locks.length + 1 ∧
        ownWl (.park p k) = some w.locks.length
      | _ => True := by
  rcases hb with ⟨hpb, hok⟩
  unfold seg
  rcases em : m w with ⟨w1, r⟩
  rw [em] at hpb hok; dsimp only at hpb hok ⊢
  have hrel : ∀ r', PreservesBase w1 (ret [.withExit l] r' w1).1 ∧
      match (ret [.withExit l] r' w1).2 with | .ok (.park _ _) => False | _ => True := fun r' => by
    simp only [ret, seg, resume, m_bind_run]
    rcases el : lockRelease l w1 with ⟨w2, rz⟩
    have hpb2 := (pbase_lockRelease l).run w1; rw [el] at hpb2
    cases rz <;> exact ⟨hpb2, trivial⟩
  cases r with
  | error e =>
    refine ⟨PreservesBase.pre.trans hpb (hrel (.error e)).1, ?_⟩
    have h2 := (hrel (.error e)).2
    cases h : (ret [.withExit l] (Except.error e) w1).2 with
    | error _ => trivial
    | ok x => cases x with
      | park _ _ => rw [h] at h2; exact False.elim h2
      | _ => trivial
  | ok x => cases x with
    | oos => exact ⟨hpb, trivial⟩
    | park q k' => exact ⟨hpb, hok⟩
    | ret r' =>
      refine ⟨PreservesBase.pre.trans hpb (hrel r').1, ?_⟩
      have h2 := (hrel r').2
      cases h : (ret [.withExit l] r' w1).2 with
      | error _ => trivial
      | ok x => cases x with
        | park _ _ => rw [h] at h2; exact False.elim h2
        | _ => trivial

theorem bodyOk_semLoop {nL nC nS nE nB s l : Nat} {b t e : Bool} {w : World}
    (hs : s < nS) (hl : l = nL + s) (hL : Layout nL nC nS nE nB w) :
    BodyOk nL nC nS nE nB l w (semLoop s b t e w) := by
  unfold semLoop; rw [m_bind_run, getS_run]; dsimp only
  split
  · split
    · exact ⟨PreservesBase.pre.refl w, trivial⟩
    · split
      · exact ⟨PreservesBase.pre.refl w, trivial⟩
      · have hsc := (hL.semCond s hs).1
        exact bodyOk_waitBegin hL (by rw [hL.condsLen]; omega)
          (fun w1 hl1 => ⟨rfl, hs, hsc, hl, hL.locksGe, by omega⟩)
          (fun _ w1 hl1 => ⟨rfl, hs, hsc, hl, hL.locksGe, by omega⟩)
  · exact bodyOk_of_ret (bind_at PreservesBase.pre w (pbase_setS_at w s _ rfl) fun _ => Guar.pure PreservesBase.pre _)
      (by intro p k; rw [m_bind_run, setS_run]; simp)

theorem bodyOk_evWait {nL nC nS nE nB e l : Nat} {tmo : Bool} {w : World}
    (he : e < nE) (hl : l = nL + nS + e) (hL : Layout nL nC nS nE nB w) :
    BodyOk nL nC nS nE nB l w (evWaitBody e tmo w) := by
  unfold evWaitBody; rw [m_bind_run, getE_run]; dsimp only
  split
  · have hec := (hL.evCond e he).1
    have hge := hL.locksGe
    exact bodyOk_waitBegin hL (by rw [hL.condsLen]; omega)
      (fun w1 hl1 => ⟨rfl, he, hec, hl, hge, by omega⟩)
      (fun _ w1 hl1 => ⟨rfl, he, hec, hl, hge, by omega⟩)
  · exact ⟨PreservesBase.pre.refl w, trivial⟩

theorem bodyOk_barWaitFor {nL nC nS nE nB b l : Nat} {idx : Int} {w : World}
    (hb : b < nB) (hl : l = nL + nS + nE + b) (hL : Layout nL nC nS nE nB w) :
    BodyOk nL nC nS nE nB l w (barWaitFor b idx w) := by
  unfold barWaitFor; rw [m_bind_run, getB_run]; dsimp only
  split
  · have hbc := (hL.barCond b hb).1
    have hge := hL.locksGe
    exact bodyOk_waitBegin hL (by rw [hL.condsLen]; omega)
      (fun w1 hl1 => ⟨rfl, hb, hbc, hl, hge, by omega⟩)
      (fun h => by cases h)
  · split <;> exact ⟨PreservesBase.pre.refl w, trivial⟩

theorem bodyOk_barEnter {nL nC nS nE nB b l : Nat} {w : World}
    (hb : b < nB) (hl : l = nL + nS + nE + b) (hL : Layout nL nC nS nE nB w) :
    BodyOk nL nC nS nE nB l w (barEnter b w) := by
  unfold barEnter; rw [m_bind_run, getB_run]; dsimp only
  split
  · have hbc := (hL.barCond b hb).1
    have hge := hL.locksGe
    exact bodyOk_waitBegin hL (by rw [hL.condsLen]; omega)
      (fun w1 hl1 => ⟨rfl, hb, hbc, hl, hge, by omega⟩)
      (fun h => by cases h)
  · split
    · exact ⟨PreservesBase.pre.refl w, trivial⟩
    · refine ⟨(pbase_barAfterEnter b).run w, ?_⟩
      simp only [barAfterEnter, m_bind_run, getB_run, setB_run]
      let w0 : World := { w with bars := w.bars.set b { w.bar b with count := (w.bar b).count + 1 } }
      have hL0 : Layout nL nC nS nE nB w0 :=
        (pbase_setB_at w b { w.bar b with count := (w.bar b).count + 1 } rfl).layout hL
      unfold barFinally
      rcases he : (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count : M Res) w0 with ⟨w1, res⟩
      cases res with
      | error _ =>
        dsimp only
        rcases hfin : (do let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) w1 with ⟨w2, rz⟩
        cases rz <;> trivial
      | ok x => cases x with
        | oos | ret _ =>
          dsimp only
          rcases hfin : (do let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) w1 with ⟨w2, rz⟩
          cases rz <;> trivial
        | park p k =>
          rw [m_bind_run, getB_run] at he; dsimp only at he
          split at he
          · rw [m_bind_run] at he; cases hbr : barRelease b w0 with | mk w2 r2 => rw [hbr] at he; cases r2 <;> simp at he
          · have hwf := bodyOk_barWaitFor (idx := (w.bar b).count) hb hl hL0; rw [he] at hwf; exact hwf.2

theorem bodyOk_ret_noPark {nL nC nS nE nB l : Nat} {w : World} {m : M Res}
    (hpb : PreservesBase w (m w).1)
    (hnp : ∀ p k, (m w).2 ≠ .ok (.park p k)) :
    let out := (match seg m w with
      | (w', Except.ok (Res.park q k')) => (w', Except.ok (Res.park q (k' ++ [Pt.withExit l])))
      | (w', Except.ok (Res.ret r')) => ret [Pt.withExit l] r' w'
      | (w', Except.ok Res.oos) => (w', Except.ok Res.oos)
      | (w', Except.error e) => (w', Except.error e))
    PreservesBase w out.1 ∧ match out.2 with | .ok (.park _ _) => False | _ => True := by
  have hr := ret_withExit_ok (nL := nL) (nC := nC) (nS := nS) (nE := nE) (nB := nB) (l := l)
    (bodyOk_of_ret hpb hnp)
  refine ⟨hr.1, ?_⟩
  unfold seg at hr ⊢
  rcases em : m w with ⟨w1, r⟩
  cases r with
  | error e =>
    simp only [ret, seg, resume, m_bind_run]
    cases lockRelease l w1 with | mk w2 rz => cases rz <;> trivial
  | ok x => cases x with
    | oos => trivial
    | park p k => exact absurd em (fun hh => hnp p k (congrArg Prod.snd hh))
    | ret r' =>
      simp only [ret, seg, resume, m_bind_run]
      cases lockRelease l w1 with | mk w2 rz => cases rz <;> trivial

end PyLean.ThreadingPrims
