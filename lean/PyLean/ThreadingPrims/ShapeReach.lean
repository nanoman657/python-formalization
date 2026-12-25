import PyLean.ThreadingPrims.ShapeStep

/-!
Step preservation (`shapeInv_step`), initialization (`shapeInv_init`), and reachability
(`shapeInv_reach`) for `ShapeInv`.
-/

namespace PyLean.ThreadingPrims

theorem step_t_lt {w w' : World} {t : Nat} (h : step w t = some w') : t < w.ths.length := by
  by_cases hlt : t < w.ths.length
  · exact hlt
  · have hth : w.th t = default := by
      unfold World.th
      simp [List.getD_eq_getElem?_getD, List.getElem?_eq_none (Nat.le_of_not_lt hlt)]
    simp only [step, hth] at h
    have h1 : (default : Th).ctl = .next := rfl
    have h2 : (default : Th).rest = [] := rfl
    rw [h1, h2] at h; cases h

theorem shapeInv_setCur {nL nC nS nE nB : Nat} {w : World} {t : Nat}
    (hS : ShapeInv nL nC nS nE nB w) :
    ShapeInv nL nC nS nE nB { w with cur := t } := by
  have hpb : PreservesBase w { w with cur := t } :=
    ⟨rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, rfl, fun _ _ => rfl,
     rfl, fun _ _ => rfl, Nat.le_refl _, rfl⟩
  exact ⟨hpb.layout hS.layout,
    fun u hu => ⟨ValidCtl.mono_locks (w := w) (Nat.le_refl _) (fun _ _ => rfl) hS.layout (hS.validTh u hu).1,
      (hS.validTh u hu).2⟩,
    hS.ownUniq⟩

theorem shapeInv_setTh_start {nL nC nS nE nB : Nat} {w : World} {t : Nat}
    {op : Op} {rest : List Op}
    (ht : t < w.ths.length) (hrest : (w.th t).rest = op :: rest)
    (hS : ShapeInv nL nC nS nE nB w) :
    ShapeInv nL nC nS nE nB (setTh t { w.th t with rest, op } w) := by
  have hL' : Layout nL nC nS nE nB (setTh t { w.th t with rest, op } w) :=
    ⟨hS.layout.condsLen, hS.layout.semsLen, hS.layout.evsLen, hS.layout.barsLen,
     hS.layout.locksGe, hS.layout.userCond, hS.layout.semCond, hS.layout.evCond, hS.layout.barCond⟩
  have hlen : (setTh t { w.th t with rest, op } w).ths.length = w.ths.length := by simp [setTh]
  have hoth : ∀ u, u ≠ t → (setTh t { w.th t with rest, op } w).th u = w.th u := fun u hne => by
    unfold setTh World.th; exact getD_set_ne _ _ _ _ (Ne.symm hne)
  have hself : (setTh t { w.th t with rest, op } w).th t = { w.th t with rest, op } := by
    unfold setTh World.th; exact set_getD_eq _ _ _ ht
  refine ⟨hL', ?_, ?_⟩
  · intro u hu; rw [hlen] at hu
    by_cases he : u = t
    · subst he; rw [hself]
      exact ⟨ValidCtl.mono_locks (w := w) (Nat.le_refl _) (fun _ _ => rfl) hS.layout (hS.validTh u hu).1,
        fun o ho => (hS.validTh u hu).2 o (by rw [hrest]; exact List.mem_cons_of_mem _ ho)⟩
    · rw [hoth u he]
      exact ⟨ValidCtl.mono_locks (w := w) (Nat.le_refl _) (fun _ _ => rfl) hS.layout (hS.validTh u hu).1,
        (hS.validTh u hu).2⟩
  · intro t1 ht1 t2 ht2 wl h1 h2; rw [hlen] at ht1 ht2
    have ho_eq : ∀ u, ownWl ((setTh t { w.th t with rest, op } w).th u).ctl = ownWl (w.th u).ctl := fun u => by
      by_cases he : u = t
      · subst he; rw [hself]
      · rw [hoth u he]
    rw [ho_eq] at h1 h2
    exact hS.ownUniq t1 ht1 t2 ht2 wl h1 h2

theorem seg_preserves {w : World} {m : M Res} (h : PreservesBase w (m w).1) :
    PreservesBase w (seg m w).1 := by
  unfold seg; cases em : m w with | mk w1 r => rw [em] at h; cases r <;> exact h

theorem finish_seg_shape {nL nC nS nE nB t : Nat} {w : World} {m : M Res}
    (ht : t < w.ths.length) (hS : ShapeInv nL nC nS nE nB w)
    (hpb : PreservesBase w (m w).1)
    (hctl : match (m w).2 with
      | .ok (.park p k) =>
        ValidCtl nL nC nS nE nB (m w).1 (.park p k) ∧
        (ownWl (.park p k) = none ∨ ownWl (.park p k) = ownWl (w.th t).ctl ∨
          ((m w).1.locks.length = w.locks.length + 1 ∧ ownWl (.park p k) = some w.locks.length))
      | _ => True) :
    ShapeInv nL nC nS nE nB (finish t (seg m w)) := by
  refine finish_shape ht (seg_preserves hpb) hS ?_
  cases em : m w with | mk w1 r =>
  rw [em] at hctl; dsimp only [seg] at hctl ⊢
  cases r with
  | error _ => trivial
  | ok x => cases x <;> exact hctl

theorem pbase_lockTry_len (l : Nat) (w : World) : (lockTry l w).1.locks.length = w.locks.length := by
  unfold lockTry; rw [m_bind_run, getL_run]; dsimp only
  split
  · rfl
  · simp [read, setL, modify', Bind.bind, pure]

/-- Lift a `BodyOk` postcondition to `finish_park_res`'s `ownWl` obligation for `withExit`. -/
theorem withExit_ret_ok {nL nC nS nE nB l : Nat} {w : World} {m : M Res} {prev : Option Nat}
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
        (ownWl (.park p k) = none ∨ ownWl (.park p k) = prev ∨
          (out.1.locks.length = w.locks.length + 1 ∧ ownWl (.park p k) = some w.locks.length))
      | _ => True := by
  have hr := ret_withExit_ok hb
  dsimp only at hr ⊢
  refine ⟨hr.1, ?_⟩
  have h2 := hr.2; revert h2
  cases (match seg m w with
      | (w', Except.ok (Res.park q k')) => (w', Except.ok (Res.park q (k' ++ [Pt.withExit l])))
      | (w', Except.ok (Res.ret r')) => ret [Pt.withExit l] r' w'
      | (w', Except.ok Res.oos) => (w', Except.ok Res.oos)
      | (w', Except.error e) => (w', Except.error e)).2 with
  | error _ => intro _; trivial
  | ok x => cases x with
    | oos | ret _ => intro _; trivial
    | park p k => intro h2; exact ⟨h2.1, Or.inr (Or.inr h2.2)⟩

theorem nopark_ret_ok {nL nC nS nE nB l : Nat} {w : World} {m : M Res} {prev : Option Nat}
    (hpb : PreservesBase w (m w).1)
    (hnp : ∀ p k, (m w).2 ≠ .ok (.park p k)) :
    let out := (match seg m w with
      | (w', Except.ok (Res.park q k')) => (w', Except.ok (Res.park q (k' ++ [Pt.withExit l])))
      | (w', Except.ok (Res.ret r')) => ret [Pt.withExit l] r' w'
      | (w', Except.ok Res.oos) => (w', Except.ok Res.oos)
      | (w', Except.error e) => (w', Except.error e))
    PreservesBase w out.1 ∧
      match out.2 with
      | .ok (.park p k) =>
        ValidCtl nL nC nS nE nB out.1 (.park p k) ∧
        (ownWl (.park p k) = none ∨ ownWl (.park p k) = prev ∨
          (out.1.locks.length = w.locks.length + 1 ∧ ownWl (.park p k) = some w.locks.length))
      | _ => True := by
  have hr := bodyOk_ret_noPark (nL := nL) (nC := nC) (nS := nS) (nE := nE) (nB := nB) (l := l) hpb hnp
  dsimp only at hr ⊢
  refine ⟨hr.1, ?_⟩
  have h2 := hr.2; revert h2
  cases (match seg m w with
      | (w', Except.ok (Res.park q k')) => (w', Except.ok (Res.park q (k' ++ [Pt.withExit l])))
      | (w', Except.ok (Res.ret r')) => ret [Pt.withExit l] r' w'
      | (w', Except.ok Res.oos) => (w', Except.ok Res.oos)
      | (w', Except.error e) => (w', Except.error e)).2 with
  | error _ => intro _; trivial
  | ok x => cases x with
    | oos | ret _ => intro _; trivial
    | park p k => intro h2; exact False.elim h2

theorem ret_wRestored_ok {nL nC nS nE nB c wl : Nat} {g : Bool} {pend r : Except Exc Val}
    {tail : List Pt} {w : World} {prev : Option Nat}
    (hbody : ∀ w2 : World, PreservesBase w w2 → w2.locks.length = w.locks.length →
      ∀ r' : Except Exc Val,
      PreservesBase w2 (ret tail r' w2).1 ∧
      match (ret tail r' w2).2 with
      | .ok (.park p k) =>
        ValidCtl nL nC nS nE nB (ret tail r' w2).1 (.park p k) ∧
        (ret tail r' w2).1.locks.length = w2.locks.length + 1 ∧
        ownWl (.park p k) = some w2.locks.length
      | _ => True) :
    PreservesBase w (ret (.wRestored c wl g pend :: tail) r w).1 ∧
    match (ret (.wRestored c wl g pend :: tail) r w).2 with
    | .ok (.park p k) =>
      ValidCtl nL nC nS nE nB (ret (.wRestored c wl g pend :: tail) r w).1 (.park p k) ∧
      (ownWl (.park p k) = none ∨ ownWl (.park p k) = prev ∨
        ((ret (.wRestored c wl g pend :: tail) r w).1.locks.length = w.locks.length + 1 ∧
          ownWl (.park p k) = some w.locks.length))
    | _ => True := by
  have hlift : ∀ w2 : World, PreservesBase w w2 → w2.locks.length = w.locks.length →
      ∀ r' : Except Exc Val,
      PreservesBase w (ret tail r' w2).1 ∧
      match (ret tail r' w2).2 with
      | .ok (.park p k) =>
        ValidCtl nL nC nS nE nB (ret tail r' w2).1 (.park p k) ∧
        (ownWl (.park p k) = none ∨ ownWl (.park p k) = prev ∨
          ((ret tail r' w2).1.locks.length = w.locks.length + 1 ∧
            ownWl (.park p k) = some w.locks.length))
      | _ => True := fun w2 hpb hl r' => by
    have ⟨hpb2, hctl2⟩ := hbody w2 hpb hl r'
    refine ⟨PreservesBase.pre.trans hpb hpb2, ?_⟩
    cases er : (ret tail r' w2).2 with
    | error _ => trivial
    | ok x => cases x with
      | oos | ret _ => trivial
      | park p k =>
        rw [er] at hctl2; dsimp only at hctl2 ⊢
        exact ⟨hctl2.1, Or.inr (Or.inr ⟨hctl2.2.1.trans (by rw [hl]), hctl2.2.2.trans (by rw [hl])⟩)⟩
  cases r with
  | error e =>
    exact hlift w (PreservesBase.pre.refl w) rfl (.error e)
  | ok v =>
    cases g with
    | true =>
      exact hlift w (PreservesBase.pre.refl w) rfl pend
    | false =>
      exact hlift _ ((pbase_removeWaiter c wl).run w)
        (by simp [removeWaiter, getC, read, setC, modify', Bind.bind]) pend

theorem finish_park_res {nL nC nS nE nB t : Nat} {w : World} {l : Nat} {k : List Pt}
    (ht : t < w.ths.length) (hS : ShapeInv nL nC nS nE nB w)
    (hret : ∀ w1 : World, PreservesBase w w1 → w1.locks.length = w.locks.length →
      PreservesBase w1 (ret k (.ok (.bool true)) w1).1 ∧
      match (ret k (.ok (.bool true)) w1).2 with
      | .ok (.park p k') =>
        ValidCtl nL nC nS nE nB (ret k (.ok (.bool true)) w1).1 (.park p k') ∧
        (ownWl (.park p k') = none ∨ ownWl (.park p k') = ownWl (w.th t).ctl ∨
          ((ret k (.ok (.bool true)) w1).1.locks.length = w1.locks.length + 1 ∧ ownWl (.park p k') = some w1.locks.length))
      | _ => True) :
    ShapeInv nL nC nS nE nB
      (finish t (seg (do let _ ← lockTry l; ret k (.ok (.bool true))) w)) := by
  have hpb1 := (pbase_lockTry l).run w
  have hl1 := pbase_lockTry_len l w
  refine finish_seg_shape ht hS ?_ ?_
  · rw [m_bind_run]
    rcases el : lockTry l w with ⟨w1, rz⟩
    rw [el] at hpb1 hl1; dsimp only at hpb1 hl1 ⊢
    cases rz with
    | error _ => exact hpb1
    | ok _ => exact PreservesBase.pre.trans hpb1 (hret w1 hpb1 hl1).1
  · rw [m_bind_run]
    rcases el : lockTry l w with ⟨w1, rz⟩
    rw [el] at hpb1 hl1; dsimp only at hpb1 hl1 ⊢
    cases rz with
    | error _ => trivial
    | ok _ =>
      have hctl := (hret w1 hpb1 hl1).2
      cases er : (ret k (.ok (.bool true)) w1).2 with
      | error _ => trivial
      | ok x => cases x with
        | oos | ret _ => trivial
        | park p k' =>
          rw [er] at hctl; dsimp only at hctl ⊢
          refine ⟨hctl.1, ?_⟩
          rcases hctl.2 with h1 | h2 | ⟨h3a, h3b⟩
          · exact Or.inl h1
          · exact Or.inr (Or.inl h2)
          · exact Or.inr (Or.inr ⟨h3a.trans (by rw [hl1]), h3b.trans (by rw [hl1])⟩)

theorem finish_park_try {nL nC nS nE nB t : Nat} {w : World} {l : Nat} {k : List Pt}
    (ht : t < w.ths.length) (hS : ShapeInv nL nC nS nE nB w)
    (hret : ∀ w1 : World, PreservesBase w w1 → w1.locks.length = w.locks.length →
      ∀ g : Bool,
      PreservesBase w1 (ret k (.ok (.bool g)) w1).1 ∧
      match (ret k (.ok (.bool g)) w1).2 with
      | .ok (.park p k') =>
        ValidCtl nL nC nS nE nB (ret k (.ok (.bool g)) w1).1 (.park p k') ∧
        (ownWl (.park p k') = none ∨ ownWl (.park p k') = ownWl (w.th t).ctl ∨
          ((ret k (.ok (.bool g)) w1).1.locks.length = w1.locks.length + 1 ∧ ownWl (.park p k') = some w1.locks.length))
      | _ => True) :
    ShapeInv nL nC nS nE nB
      (finish t (seg (do let g ← lockTry l; ret k (.ok (.bool g))) w)) := by
  have hpb1 := (pbase_lockTry l).run w
  have hl1 := pbase_lockTry_len l w
  refine finish_seg_shape ht hS ?_ ?_
  · rw [m_bind_run]
    rcases el : lockTry l w with ⟨w1, rz⟩
    rw [el] at hpb1 hl1; dsimp only at hpb1 hl1 ⊢
    cases rz with
    | error _ => exact hpb1
    | ok g => exact PreservesBase.pre.trans hpb1 (hret w1 hpb1 hl1 g).1
  · rw [m_bind_run]
    rcases el : lockTry l w with ⟨w1, rz⟩
    rw [el] at hpb1 hl1; dsimp only at hpb1 hl1 ⊢
    cases rz with
    | error _ => trivial
    | ok g =>
      have hctl := (hret w1 hpb1 hl1 g).2
      cases er : (ret k (.ok (.bool g)) w1).2 with
      | error _ => trivial
      | ok x => cases x with
        | oos | ret _ => trivial
        | park p k' =>
          rw [er] at hctl; dsimp only at hctl ⊢
          refine ⟨hctl.1, ?_⟩
          rcases hctl.2 with h1 | h2 | ⟨h3a, h3b⟩
          · exact Or.inl h1
          · exact Or.inr (Or.inl h2)
          · exact Or.inr (Or.inr ⟨h3a.trans (by rw [hl1]), h3b.trans (by rw [hl1])⟩)

theorem startOp_shape {nL nC nS nE nB t : Nat} {w : World} {op : Op}
    (ht : t < w.ths.length) (ho : ValidOp nC nS nE nB op) (hS : ShapeInv nL nC nS nE nB w) :
    ShapeInv nL nC nS nE nB (finish t (seg (startOp op) w)) := by
  have hL := hS.layout
  cases op with
  | cAcq c =>
    dsimp only [ValidOp] at ho
    refine finish_seg_shape ht hS
      (by dsimp only [startOp]; rw [m_bind_run, getC_run]; exact PreservesBase.pre.refl w) ?_
    dsimp only [startOp]; rw [m_bind_run, getC_run]; exact ⟨hL.userCond c ho, Or.inl rfl⟩
  | cRel c =>
    refine finish_seg_shape ht hS
      (by dsimp only [startOp]; rw [m_bind_run, getC_run]; dsimp only
          exact bind_at PreservesBase.pre w ((pbase_lockRelease _).run w) fun _ => Guar.pure PreservesBase.pre _) ?_
    dsimp only [startOp]; rw [m_bind_run, getC_run]; dsimp only
    rw [m_bind_run]; cases lockRelease (w.cond c).lock w with | mk _ r => cases r <;> trivial
  | cWait c tmo =>
    dsimp only [ValidOp] at ho
    have ⟨hpb, hout⟩ := waitBegin_step hL (c := c) (tmo := tmo) (by rw [hL.condsLen]; omega)
    refine finish_seg_shape ht hS ?_ ?_
    · dsimp only [startOp]; rw [m_bind_run]; dsimp only [condRace]
      by_cases hcr : ((w.lock (w.cond c).lock).locked && (w.lock (w.cond c).lock).holder != some w.cur) = true
      · simp only [hcr, ↓reduceIte, m_pure_run]; exact PreservesBase.pre.refl w
      · simp only [hcr, Bool.false_eq_true, ↓reduceIte, m_bind_run]
        cases ew : waitBegin c tmo w with | mk w1 rz =>
        rw [ew] at hpb; cases rz <;> exact hpb
    · dsimp only [startOp]; rw [m_bind_run]; dsimp only [condRace]
      by_cases hcr : ((w.lock (w.cond c).lock).locked && (w.lock (w.cond c).lock).holder != some w.cur) = true
      · simp only [hcr, ↓reduceIte, m_pure_run]
      · simp only [hcr, Bool.false_eq_true, ↓reduceIte, m_bind_run]
        cases ew : waitBegin c tmo w with | mk w1 rz =>
        rw [ew] at hout; dsimp only at hout ⊢
        cases rz with
        | error _ => trivial
        | ok pk =>
          rcases pk with ⟨p, k⟩; dsimp only; rw [m_pure_run]
          rcases hout with ⟨hl1, ⟨_, hp, hk⟩ | ⟨_, hp, hk⟩⟩
          · subst hp; subst hk; exact ⟨⟨rfl, ho, hL.locksGe, by rw [hl1]; exact Nat.lt_succ_self _⟩, Or.inr (Or.inr ⟨hl1, rfl⟩)⟩
          · subst hp; subst hk; exact ⟨⟨rfl, ho, hL.locksGe, by rw [hl1]; exact Nat.lt_succ_self _⟩, Or.inr (Or.inr ⟨hl1, rfl⟩)⟩
  | cNotify c n =>
    refine finish_seg_shape ht hS ?_ ?_
    · dsimp only [startOp]; rw [m_bind_run]; dsimp only [condRace]
      by_cases hcr : ((w.lock (w.cond c).lock).locked && (w.lock (w.cond c).lock).holder != some w.cur) = true
      · simp only [hcr, ↓reduceIte, m_pure_run]; exact PreservesBase.pre.refl w
      · simp only [hcr, Bool.false_eq_true, ↓reduceIte]
        exact bind_at PreservesBase.pre w ((pbase_notify c n).run w) fun _ => Guar.pure PreservesBase.pre _
    · dsimp only [startOp]; rw [m_bind_run]; dsimp only [condRace]
      by_cases hcr : ((w.lock (w.cond c).lock).locked && (w.lock (w.cond c).lock).holder != some w.cur) = true
      · simp only [hcr, ↓reduceIte, m_pure_run]
      · simp only [hcr, Bool.false_eq_true, ↓reduceIte, m_bind_run]
        cases notify c n w with | mk _ r => cases r <;> trivial
  | cNotifyAll c =>
    refine finish_seg_shape ht hS ?_ ?_
    · dsimp only [startOp]; rw [m_bind_run]; dsimp only [condRace]
      by_cases hcr : ((w.lock (w.cond c).lock).locked && (w.lock (w.cond c).lock).holder != some w.cur) = true
      · simp only [hcr, ↓reduceIte, m_pure_run]; exact PreservesBase.pre.refl w
      · simp only [hcr, Bool.false_eq_true, ↓reduceIte]
        exact bind_at PreservesBase.pre w ((pbase_notifyAll c).run w) fun _ => Guar.pure PreservesBase.pre _
    · dsimp only [startOp]; rw [m_bind_run]; dsimp only [condRace]
      by_cases hcr : ((w.lock (w.cond c).lock).locked && (w.lock (w.cond c).lock).holder != some w.cur) = true
      · simp only [hcr, ↓reduceIte, m_pure_run]
      · simp only [hcr, Bool.false_eq_true, ↓reduceIte, m_bind_run]
        cases notifyAll c w with | mk _ r => cases r <;> trivial
  | sAcq s b tmo =>
    dsimp only [ValidOp] at ho; have hsc := hL.semCond s ho
    dsimp only [startOp]; split
    · exact finish_seg_shape ht hS (PreservesBase.pre.refl w) trivial
    · exact finish_seg_shape ht hS (PreservesBase.pre.refl w)
        ⟨⟨ho, by rw [hsc.1, hsc.2], rfl⟩, Or.inl rfl⟩
  | sRel s n =>
    dsimp only [ValidOp] at ho; have hsc := hL.semCond s ho
    dsimp only [startOp]; split
    · exact finish_seg_shape ht hS (PreservesBase.pre.refl w) trivial
    · exact finish_seg_shape ht hS (PreservesBase.pre.refl w)
        ⟨⟨ho, by rw [hsc.1, hsc.2], rfl⟩, Or.inl rfl⟩
  | eSet e =>
    dsimp only [ValidOp] at ho; have hec := hL.evCond e ho
    exact finish_seg_shape ht hS (PreservesBase.pre.refl w) ⟨⟨ho, by rw [hec.1, hec.2], rfl⟩, Or.inl rfl⟩
  | eClear e =>
    dsimp only [ValidOp] at ho; have hec := hL.evCond e ho
    exact finish_seg_shape ht hS (PreservesBase.pre.refl w) ⟨⟨ho, by rw [hec.1, hec.2], rfl⟩, Or.inl rfl⟩
  | eWait e tmo =>
    dsimp only [ValidOp] at ho; have hec := hL.evCond e ho
    exact finish_seg_shape ht hS (PreservesBase.pre.refl w) ⟨⟨ho, by rw [hec.1, hec.2], rfl⟩, Or.inl rfl⟩
  | eIsSet e => exact finish_seg_shape ht hS (PreservesBase.pre.refl w) trivial
  | bWait b =>
    dsimp only [ValidOp] at ho; have hbc := hL.barCond b ho
    exact finish_seg_shape ht hS (PreservesBase.pre.refl w) ⟨⟨ho, by rw [hbc.1, hbc.2], rfl⟩, Or.inl rfl⟩
  | bReset b =>
    dsimp only [ValidOp] at ho; have hbc := hL.barCond b ho
    exact finish_seg_shape ht hS (PreservesBase.pre.refl w) ⟨⟨ho, by rw [hbc.1, hbc.2], rfl⟩, Or.inl rfl⟩
  | bAbort b =>
    dsimp only [ValidOp] at ho; have hbc := hL.barCond b ho
    exact finish_seg_shape ht hS (PreservesBase.pre.refl w) ⟨⟨ho, by rw [hbc.1, hbc.2], rfl⟩, Or.inl rfl⟩
  | bNWaiting b => exact finish_seg_shape ht hS (PreservesBase.pre.refl w) trivial
  | bBroken b => exact finish_seg_shape ht hS (PreservesBase.pre.refl w) trivial

theorem shapeInv_step {nL nC nS nE nB : Nat} {w w' : World} {t : Nat}
    (h : step w t = some w') (hS : ShapeInv nL nC nS nE nB w) :
    ShapeInv nL nC nS nE nB w' := by
  have ht := step_t_lt h
  have ⟨hv, hrest⟩ := hS.validTh t ht
  have hS0 : ShapeInv nL nC nS nE nB { w with cur := t } := shapeInv_setCur hS
  have hL := hS.layout
  unfold step at h; dsimp only at h
  have hrethrow_we : ∀ {l : Nat} {w2 : World} {m : M Res} (r' : Except Exc Val),
      BodyOk nL nC nS nE nB l w2 (m w2) →
      let out := (match seg (do let _ ← rethrow r'; m) w2 with
        | (w', Except.ok (Res.park q k')) => (w', Except.ok (Res.park q (k' ++ [Pt.withExit l])))
        | (w', Except.ok (Res.ret r'')) => ret [Pt.withExit l] r'' w'
        | (w', Except.ok Res.oos) => (w', Except.ok Res.oos)
        | (w', Except.error e) => (w', Except.error e))
      PreservesBase w2 out.1 ∧
      match out.2 with
      | .ok (.park p' k') =>
        ValidCtl nL nC nS nE nB out.1 (.park p' k') ∧
        out.1.locks.length = w2.locks.length + 1 ∧
        ownWl (.park p' k') = some w2.locks.length
      | _ => True := fun {l w2 m} r' hb => by
    cases r' with
    | ok _ => exact ret_withExit_ok hb
    | error e =>
      have hrel := (pbase_lockRelease l).run w2
      dsimp only [seg, rethrow, m_bind_run, m_throw_run, ret, resume]
      cases el : lockRelease l w2 with | mk w3 rz =>
      rw [el] at hrel; cases rz <;> exact ⟨hrel, trivial⟩
  generalize hctl : (w.th t).ctl = ctl at h hv
  have hprev : ownWl (({ w with cur := t } : World).th t).ctl = ownWl ctl := by
    change ownWl (w.th t).ctl = _; rw [hctl]
  unfold ValidCtl at hv
  split at hv
  all_goals try dsimp only at h
  · -- .next
    cases hr : (w.th t).rest with
    | nil => rw [hr] at h; cases h
    | cons op rest =>
      rw [hr] at h; cases h
      have hS1 : ShapeInv nL nC nS nE nB (setTh t { w.th t with rest, op } { w with cur := t }) :=
        shapeInv_setTh_start (w := { w with cur := t }) ht hr hS0
      have hctl_eq : ({ w.th t with rest, op } : Th) = { ctl := .next, rest := rest, pc := (w.th t).pc, op := op } := by
        cases hwth : w.th t; rw [hwth] at hctl; dsimp only at hctl; subst hctl; rfl
      rw [hctl_eq] at hS1
      exact startOp_shape (by simp [setTh, ht]) (hrest op (by rw [hr]; simp)) hS1
  · -- .oos
    cases h
  · -- .acq l, []
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ => ⟨PreservesBase.pre.refl w1, trivial⟩
  · -- .acq wl, [.wBlocked c wl']
    rcases hv with ⟨hwe, hc, hge, hlt⟩; subst hwe
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ hl1 => by
        dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
        exact ⟨PreservesBase.pre.refl w1, ⟨hc, rfl, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
          Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .tryW wl, [.wTried c wl']
    rcases hv with ⟨hwe, hc, hge, hlt⟩; subst hwe
    cases h; exact finish_park_try ht hS0 fun w1 _ hl1 g => by
      dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
      exact ⟨PreservesBase.pre.refl w1, ⟨hc, rfl, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
        Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .acq l, [.wRestored c wl _ _]
    rcases hv with ⟨hc, hl, hge, hlt⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ =>
        ret_wRestored_ok (fun w2 _ _ _ => ⟨PreservesBase.pre.refl w2, trivial⟩)
  · -- .acq l, [.semEntered s _ _, .withExit l']
    rcases hv with ⟨hs, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 _ => by
        rw [hle]; exact withExit_ret_ok (bodyOk_semLoop hs hl (hpb1.layout hS0.layout))
  · -- .acq wl, [.wBlocked c wl', .semWaited s _ _ _, .withExit l]
    rcases hv with ⟨hwe, hs, hc, hl, hge, hlt⟩; subst hwe
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 hl1 => by
        dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
        have hL1 := hpb1.layout hS0.layout
        have hcl := hc.symm ▸ (hL1.semCond _ hs).2
        exact ⟨PreservesBase.pre.refl w1,
          ⟨hs, hc, hcl, hl.trans hcl.symm, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
          Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .tryW wl, [.wTried c wl', .semWaited s _ _ _, .withExit l]
    rcases hv with ⟨hwe, hs, hc, hl, hge, hlt⟩; subst hwe
    cases h; exact finish_park_try ht hS0 fun w1 hpb1 hl1 g => by
      dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
      have hL1 := hpb1.layout hS0.layout
      have hcl := hc.symm ▸ (hL1.semCond _ hs).2
      exact ⟨PreservesBase.pre.refl w1,
        ⟨hs, hc, hcl, hl.trans hcl.symm, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
        Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .acq l, [.wRestored c wl _ _, .semWaited s _ _ _, .withExit l']
    rcases hv with ⟨hs, hc, hl, hle, hge, hlt⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 _ =>
        ret_wRestored_ok (fun w2 hpb2 _ r' => by
          rw [hle]; exact hrethrow_we r' (bodyOk_semLoop hs hl (hpb2.layout (hpb1.layout hS0.layout))))
  · -- .acq l, [.semRelEntered s _, .withExit l']
    rename_i _ s _ _
    rcases hv with ⟨hs, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ => by
        rw [hle]
        refine nopark_ret_ok ?_ ?_
        · dsimp only [resume, rethrow, m_bind_run, m_pure_run]
          rw [getS_run]; dsimp only; split
          · exact (pbase_bsemRelBody s _).run w1
          · exact (pbase_semRelBody s _).run w1
        · intro p' k'; dsimp only [resume, rethrow, m_bind_run, m_pure_run]
          rw [getS_run]; dsimp only; split
          · unfold bsemRelBody; rw [m_bind_run, getS_run]; dsimp only; split
            · simp [m_throw_run]
            · simp only [m_bind_run, setS_run]; cases notify _ _ _ with | mk _ r2 => cases r2 <;> simp
          · unfold semRelBody; rw [m_bind_run, getS_run]; dsimp only
            simp only [m_bind_run, setS_run]; cases notify _ _ _ with | mk _ r2 => cases r2 <;> simp
  · -- .acq l, [.evSetEntered e, .withExit l']
    rename_i _ e _
    rcases hv with ⟨he, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ => by
        rw [hle]
        exact nopark_ret_ok ((pbase_evSetBody e).run w1) fun p' k' => by
          dsimp only [resume, rethrow, m_bind_run, m_pure_run]
          unfold evSetBody; simp only [m_bind_run, getE_run, setE_run]
          cases notifyAll _ _ with | mk _ r2 => cases r2 <;> simp
  · -- .acq l, [.evClearEntered e, .withExit l']
    rename_i _ e _
    rcases hv with ⟨he, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ => by
        rw [hle]
        exact nopark_ret_ok ((pbase_evClearBody e).run w1) fun p' k' => by
          unfold evClearBody; simp [m_bind_run, getE_run, setE_run]
  · -- .acq l, [.evWaitEntered e _, .withExit l']
    rcases hv with ⟨he, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 _ => by
        rw [hle]; exact withExit_ret_ok (bodyOk_evWait he hl (hpb1.layout hS0.layout))
  · -- .acq wl, [.wBlocked c wl', .evWaited e, .withExit l]
    rcases hv with ⟨hwe, he, hc, hl, hge, hlt⟩; subst hwe
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 hl1 => by
        dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
        have hL1 := hpb1.layout hS0.layout
        have hcl := hc.symm ▸ (hL1.evCond _ he).2
        exact ⟨PreservesBase.pre.refl w1,
          ⟨he, hc, hcl, hl.trans hcl.symm, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
          Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .tryW wl, [.wTried c wl', .evWaited e, .withExit l]
    rcases hv with ⟨hwe, he, hc, hl, hge, hlt⟩; subst hwe
    cases h; exact finish_park_try ht hS0 fun w1 hpb1 hl1 g => by
      dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
      have hL1 := hpb1.layout hS0.layout
      have hcl := hc.symm ▸ (hL1.evCond _ he).2
      exact ⟨PreservesBase.pre.refl w1,
        ⟨he, hc, hcl, hl.trans hcl.symm, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
        Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .acq l, [.wRestored c wl _ _, .evWaited e, .withExit l']
    rename_i _ _ _ _ _ e _
    rcases hv with ⟨he, hc, hl, hle, hge, hlt⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ =>
        ret_wRestored_ok (fun w2 _ _ r' => by
          rw [hle, hl]
          have hrel := (pbase_lockRelease (nL + nS + e)).run w2
          dsimp only [ret, seg, resume, m_bind_run, m_pure_run]
          cases el : lockRelease (nL + nS + e) w2 with | mk _ rz =>
          rw [el] at hrel; cases rz <;> exact ⟨hrel, trivial⟩)
  · -- .acq l, [.barWaitEntered b, .withExit l']
    rcases hv with ⟨hb, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 _ => by
        rw [hle]; exact withExit_ret_ok (bodyOk_barEnter hb hl (hpb1.layout hS0.layout))
  · -- .acq wl, [.wBlocked c wl', .barEnterWaited b, .withExit l]
    rcases hv with ⟨hwe, hb, hc, hl, hge, hlt⟩; subst hwe
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 hl1 => by
        dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
        have hL1 := hpb1.layout hS0.layout
        have hcl := hc.symm ▸ (hL1.barCond _ hb).2
        exact ⟨PreservesBase.pre.refl w1,
          ⟨hb, hc, hcl, hl.trans hcl.symm, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
          Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .acq l, [.wRestored c wl _ _, .barEnterWaited b, .withExit l']
    rcases hv with ⟨hb, hc, hl, hle, hge, hlt⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 _ =>
        ret_wRestored_ok (fun w2 hpb2 _ r' => by
          rw [hle]; exact hrethrow_we r' (bodyOk_barEnter hb hl (hpb2.layout (hpb1.layout hS0.layout))))
  · -- .acq wl, [.wBlocked c wl', .barWaitForWaited b _, .withExit l]
    rcases hv with ⟨hwe, hb, hc, hl, hge, hlt⟩; subst hwe
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 hl1 => by
        dsimp only [ret, seg, resume, m_bind_run, getC_run, m_pure_run]
        have hL1 := hpb1.layout hS0.layout
        have hcl := hc.symm ▸ (hL1.barCond _ hb).2
        exact ⟨PreservesBase.pre.refl w1,
          ⟨hb, hc, hcl, hl.trans hcl.symm, hge, by change w1.locks.length = w.locks.length at hl1; omega⟩,
          Or.inr (Or.inl (by rw [hprev]; simp [ownWl]))⟩
  · -- .acq l, [.wRestored c wl _ _, .barWaitForWaited b idx, .withExit l']
    rename_i _ _ _ _ _ b idx _
    rcases hv with ⟨hb, hc, hl, hle, hge, hlt⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 hpb1 _ =>
        ret_wRestored_ok (fun w2 hpb2 _ r' => by
          rw [hle, hl]
          have hL2 := hpb2.layout (hpb1.layout hS0.layout)
          have hbm : BodyOk nL nC nS nE nB (nL + nS + nE + b) w2
              (barFinally b (do let _ ← rethrow r'; barWaitFor b idx) w2) := by
            cases r' with
            | error e =>
              refine ⟨(Guar.barFinally PreservesBase.pre (Guar.bind PreservesBase.pre (Guar.throw PreservesBase.pre _) fun _ => pbase_barWaitFor b idx) (pbase_barFin b)).run w2, ?_⟩
              change match (barFinally b (throw e) w2).2 with
                | .ok (.park p' k') => _ | _ => True
              unfold barFinally; dsimp only [m_throw_run]
              cases (do let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) w2 with
              | mk _ rz => cases rz <;> trivial
            | ok _ =>
              have hwf := bodyOk_barWaitFor (idx := idx) hb rfl hL2
              unfold BodyOk
              dsimp only [rethrow, m_bind_run, m_pure_run]
              refine ⟨(Guar.barFinally PreservesBase.pre (pbase_barWaitFor b idx) (pbase_barFin b)).run w2, ?_⟩
              dsimp only [barFinally]
              rw [show (pure _ >>= fun _ => barWaitFor b idx) w2 = barWaitFor b idx w2 from rfl]
              rcases he : barWaitFor b idx w2 with ⟨w3, res⟩
              rw [he] at hwf
              cases res with
              | error _ =>
                dsimp only
                cases (do let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) w3 with
                | mk _ rz => cases rz <;> trivial
              | ok x => cases x with
                | oos | ret _ =>
                  dsimp only
                  cases (do let x ← getB b; setB b { x with count := x.count - 1 }; barExit b : M Unit) w3 with
                  | mk _ rz => cases rz <;> trivial
                | park p' k' => exact hwf.2
          exact ret_withExit_ok hbm)
  · -- .acq l, [.barResetEntered b, .withExit l']
    rename_i _ b _
    rcases hv with ⟨hb, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ => by
        rw [hle]
        exact nopark_ret_ok ((pbase_barResetBody b).run w1) fun p' k' => by
          dsimp only [resume, rethrow, m_bind_run, m_pure_run]
          unfold barResetBody; rw [m_bind_run, getB_run]; dsimp only
          split <;> (try split) <;> (try split) <;>
            (simp only [m_bind_run, setB_run]; cases notifyAll _ _ with | mk _ r2 => cases r2 <;> simp)
  · -- .acq l, [.barAbortEntered b, .withExit l']
    rename_i _ b _
    rcases hv with ⟨hb, hl, hle⟩
    split at h
    · cases h
    · cases h; exact finish_park_res ht hS0 fun w1 _ _ => by
        rw [hle]
        refine nopark_ret_ok ?_ ?_
        · dsimp only [resume, rethrow, m_bind_run, m_pure_run]
          exact bind_at PreservesBase.pre w1 ((pbase_barBreak b).run w1) fun _ => Guar.pure PreservesBase.pre _
        · intro p' k'; dsimp only [resume, rethrow, m_bind_run, m_pure_run]
          cases barBreak b w1 with | mk _ r2 => cases r2 <;> simp
  · exact False.elim hv

/-! ### Initialization and reachability -/

structure InitLay (nL nC : Nat) (w : World) : Prop where
  locksLen : w.locks.length = nL + w.sems.length + w.evs.length + w.bars.length
  condsLen : w.conds.length = nC + w.sems.length + w.evs.length + w.bars.length
  userCond : ∀ c < nC, (w.cond c).lock < nL
  semCond : ∀ s < w.sems.length, (w.sem s).cond = nC + s ∧ (w.cond (nC + s)).lock = nL + s
  evCond : ∀ e < w.evs.length,
    (w.ev e).cond = nC + w.sems.length + e ∧ (w.cond (nC + w.sems.length + e)).lock = nL + w.sems.length + e
  barCond : ∀ b < w.bars.length,
    (w.bar b).cond = nC + w.sems.length + w.evs.length + b ∧
    (w.cond (nC + w.sems.length + w.evs.length + b)).lock = nL + w.sems.length + w.evs.length + b

theorem initLay_newSems {nL nC : Nat} : ∀ (ss : List (Int × Bool)) (w w' : World),
    InitLay nL nC w → w.evs = [] → w.bars = [] → newSems ss w = (w', .ok ()) →
    InitLay nL nC w' ∧ w'.evs = [] ∧ w'.bars = [] ∧ w'.ths = w.ths ∧ w'.sems.length = w.sems.length + ss.length
  | [], w, w', hi, he, hb, h => by rw [newSems, m_pure_run] at h; cases h; exact ⟨hi, he, hb, rfl, rfl⟩
  | (v, b) :: rest, w, w', hi, he, hb, h => by
    rw [newSems, m_bind_run] at h
    rw [newSem] at h; dsimp only at h
    by_cases hv : v < 0
    · simp only [hv, ↓reduceIte, m_bind_run, m_throw_run] at h; cases h
    · simp only [hv, ↓reduceIte, newPrivCond] at h
      let w1 : World := { w with
        locks := w.locks ++ [{}]
        conds := w.conds ++ [{ lock := w.locks.length }]
        sems := w.sems ++ [{ cond := w.conds.length, value := v, init := v, bounded := b }] }
      have he0 : w.evs.length = 0 := by simp [he]
      have hb0 : w.bars.length = 0 := by simp [hb]
      have hi1 : InitLay nL nC w1 := by
        refine ⟨by simp [w1, hi.locksLen]; omega, by simp [w1, hi.condsLen]; omega, ?_, ?_, ?_, ?_⟩
        · intro c hc; unfold World.cond; simp only [w1, getD_append_one]
          have hlt' : c < w.conds.length := by rw [hi.condsLen]; omega
          simp only [hlt', ↓reduceIte]; exact hi.userCond c hc
        · intro s hs; simp only [w1, List.length_append, List.length_singleton] at hs
          unfold World.sem World.cond; simp only [w1, getD_append_one]
          by_cases hlt : s < w.sems.length
          · have hlt' : nC + s < w.conds.length := by rw [hi.condsLen]; omega
            simp only [hlt, hlt', ↓reduceIte]; exact hi.semCond s hlt
          · have heq : s = w.sems.length := by omega
            subst heq
            have h1 : ¬(w.sems.length < w.sems.length) := Nat.lt_irrefl _
            have h3 : nC + w.sems.length = w.conds.length := by rw [hi.condsLen, he0, hb0]; omega
            have h4 : ¬(nC + w.sems.length < w.conds.length) := by omega
            simp [h1, h4, h3]; rw [hi.locksLen, he0, hb0]; omega
        · intro e he'; simp [w1, he] at he'
        · intro b hb'; simp [w1, hb] at hb'
      have ⟨hi', he', hb', ht', hs'⟩ := initLay_newSems rest w1 w' hi1 he hb h
      have hlen1 : w1.sems.length = w.sems.length + 1 := by simp [w1]
      exact ⟨hi', he', hb', ht', by simp only [List.length_cons]; omega⟩

theorem initLay_newEvs {nL nC : Nat} : ∀ (nE : Nat) (w w' : World),
    InitLay nL nC w → w.bars = [] → newEvs nE w = (w', .ok ()) →
    InitLay nL nC w' ∧ w'.bars = [] ∧ w'.ths = w.ths ∧ w'.sems = w.sems ∧ w'.evs.length = w.evs.length + nE
  | 0, w, w', hi, hb, h => by rw [newEvs, m_pure_run] at h; cases h; exact ⟨hi, hb, rfl, rfl, rfl⟩
  | n + 1, w, w', hi, hb, h => by
    rw [newEvs, m_bind_run] at h
    dsimp only [newEv, newPrivCond, allocLock, Bind.bind, pure] at h
    let w1 : World := { w with
      locks := w.locks ++ [{}]
      conds := w.conds ++ [{ lock := w.locks.length }]
      evs := w.evs ++ [{ cond := w.conds.length }] }
    have hb0 : w.bars.length = 0 := by simp [hb]
    have hi1 : InitLay nL nC w1 := by
      refine ⟨by simp [w1, hi.locksLen]; omega, by simp [w1, hi.condsLen]; omega, ?_, ?_, ?_, ?_⟩
      · intro c hc; unfold World.cond; simp only [w1, getD_append_one]
        have hlt' : c < w.conds.length := by rw [hi.condsLen]; omega
        simp only [hlt', ↓reduceIte]; exact hi.userCond c hc
      · intro s hs; simp only [w1] at hs; unfold World.sem World.cond; simp only [w1, getD_append_one]
        have hlt' : nC + s < w.conds.length := by rw [hi.condsLen]; omega
        simp only [hlt', ↓reduceIte]; exact hi.semCond s hs
      · intro e he'; simp only [w1, List.length_append, List.length_singleton] at he'
        unfold World.ev World.cond; simp only [w1, getD_append_one]
        by_cases hlt : e < w.evs.length
        · have hlt' : nC + w.sems.length + e < w.conds.length := by rw [hi.condsLen]; omega
          simp only [hlt, hlt', ↓reduceIte]; exact hi.evCond e hlt
        · have heq : e = w.evs.length := by omega
          subst heq
          have h1 : ¬(w.evs.length < w.evs.length) := Nat.lt_irrefl _
          have h3 : nC + w.sems.length + w.evs.length = w.conds.length := by rw [hi.condsLen, hb0]; omega
          have h4 : ¬(nC + w.sems.length + w.evs.length < w.conds.length) := by omega
          simp [h1, h4, h3]; rw [hi.locksLen, hb0]; omega
      · intro b hb'; simp [w1, hb] at hb'
    have ⟨hi', hb', ht', hs', he'⟩ := initLay_newEvs n w1 w' hi1 hb h
    have hlen1 : w1.evs.length = w.evs.length + 1 := by simp [w1]
    exact ⟨hi', hb', ht', hs', by omega⟩

theorem initLay_newBars {nL nC : Nat} : ∀ (bs : List (Int × Act)) (w w' : World),
    InitLay nL nC w → newBars bs w = (w', .ok ()) →
    InitLay nL nC w' ∧ w'.ths = w.ths ∧ w'.sems = w.sems ∧ w'.evs = w.evs ∧ w'.bars.length = w.bars.length + bs.length
  | [], w, w', hi, h => by rw [newBars, m_pure_run] at h; cases h; exact ⟨hi, rfl, rfl, rfl, rfl⟩
  | (p, a) :: rest, w, w', hi, h => by
    rw [newBars, m_bind_run] at h
    rw [newBar] at h; dsimp only at h
    by_cases hp : p < 1
    · simp only [hp, ↓reduceIte, m_bind_run, m_throw_run] at h; cases h
    · simp only [hp, ↓reduceIte, newPrivCond] at h
      let w1 : World := { w with
        locks := w.locks ++ [{}]
        conds := w.conds ++ [{ lock := w.locks.length }]
        bars := w.bars ++ [{ cond := w.conds.length, action := a, parties := p }] }
      have hi1 : InitLay nL nC w1 := by
        refine ⟨by simp [w1, hi.locksLen]; omega, by simp [w1, hi.condsLen]; omega, ?_, ?_, ?_, ?_⟩
        · intro c hc; unfold World.cond; simp only [w1, getD_append_one]
          have hlt' : c < w.conds.length := by rw [hi.condsLen]; omega
          simp only [hlt', ↓reduceIte]; exact hi.userCond c hc
        · intro s hs; simp only [w1] at hs; unfold World.sem World.cond; simp only [w1, getD_append_one]
          have hlt' : nC + s < w.conds.length := by rw [hi.condsLen]; omega
          simp only [hlt', ↓reduceIte]; exact hi.semCond s hs
        · intro e he'; simp only [w1] at he'; unfold World.ev World.cond; simp only [w1, getD_append_one]
          have hlt' : nC + w.sems.length + e < w.conds.length := by rw [hi.condsLen]; omega
          simp only [hlt', ↓reduceIte]; exact hi.evCond e he'
        · intro b hb'; simp only [w1, List.length_append, List.length_singleton] at hb'
          unfold World.bar World.cond; simp only [w1, getD_append_one]
          by_cases hlt : b < w.bars.length
          · have hlt' : nC + w.sems.length + w.evs.length + b < w.conds.length := by rw [hi.condsLen]; omega
            simp only [hlt, hlt', ↓reduceIte]; exact hi.barCond b hlt
          · have heq : b = w.bars.length := by omega
            subst heq
            have h1 : ¬(w.bars.length < w.bars.length) := Nat.lt_irrefl _
            have h3 : nC + w.sems.length + w.evs.length + w.bars.length = w.conds.length := hi.condsLen.symm
            have h4 : ¬(nC + w.sems.length + w.evs.length + w.bars.length < w.conds.length) := by omega
            simp [h1, h4, h3]; exact hi.locksLen
      have ⟨hi', ht', hs', he', hb'⟩ := initLay_newBars rest w1 w' hi1 h
      have hlen1 : w1.bars.length = w.bars.length + 1 := by simp [w1]
      exact ⟨hi', ht', hs', he', by simp only [List.length_cons]; omega⟩

theorem shapeInv_init {nL : Nat} {cl : List Nat} {ss : List (Int × Bool)} {nE : Nat}
    {bs : List (Int × Act)} {progs : List (List Op)} {w0 : World}
    (hv : ValidCase nL cl ss nE bs progs) (h : initWorld nL cl ss nE bs progs = .ok w0) :
    ShapeInv nL cl.length w0.sems.length w0.evs.length w0.bars.length w0 := by
  dsimp only [initWorld] at h
  split at h
  · rename_i w e; cases h
    let wi : World := { locks := List.replicate nL {}, conds := cl.map fun l => { lock := l },
                        ths := progs.map fun p => { rest := p } }
    have hi0 : InitLay nL cl.length wi := by
      refine ⟨by simp [wi], by simp [wi], ?_, fun _ h => by simp [wi] at h,
        fun _ h => by simp [wi] at h, fun _ h => by simp [wi] at h⟩
      intro c hc; unfold World.cond
      simp only [wi, List.getD_eq_getElem?_getD, List.getElem?_map,
        List.getElem?_eq_getElem hc, Option.map_some, Option.getD_some]
      exact hv.1 _ (List.getElem_mem hc)
    rw [m_bind_run] at e
    rcases es : newSems ss wi with ⟨w1, rs⟩; rw [es] at e
    cases rs with
    | error _ => cases e
    | ok _ =>
      dsimp only at e; rw [m_bind_run] at e
      rcases ee : newEvs nE w1 with ⟨w2, re⟩; rw [ee] at e
      cases re with
      | error _ => cases e
      | ok _ =>
        have ⟨hi1, he1, hb1, ht1, hs1⟩ := initLay_newSems ss wi w1 hi0 rfl rfl es
        have ⟨hi2, hb2, ht2, hs2, he2⟩ := initLay_newEvs nE w1 w2 hi1 hb1 ee
        have ⟨hi3, ht3, hs3, he3, hb3⟩ := initLay_newBars bs w2 w0 hi2 e
        have hths : w0.ths = progs.map fun p => { rest := p } := ht3.trans (ht2.trans ht1)
        have hlen_s : w0.sems.length = ss.length := by rw [hs3, hs2, hs1]; simp [wi]
        have hlen_e : w0.evs.length = nE := by rw [he3, he2, he1]; simp
        have hlen_b : w0.bars.length = bs.length := by rw [hb3, hb2]; simp
        refine ⟨⟨hi3.condsLen, rfl, rfl, rfl, by unfold initLocksOf; rw [hi3.locksLen]; omega,
          hi3.userCond, hi3.semCond, hi3.evCond, hi3.barCond⟩, ?_, ?_⟩
        · intro t ht; rw [hths] at ht
          have hth : w0.th t = { rest := progs[t]'(by simpa using ht) } := by
            unfold World.th; rw [hths]
            simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by simpa using ht)]
          rw [hth]; refine ⟨trivial, fun op hop => ?_⟩
          have hop' := hv.2 _ (List.getElem_mem (by simpa using ht)) op hop
          cases op <;> simp only [ValidOp] at hop' ⊢ <;> omega
        · intro t1 ht1' t2 ht2' wl h1 h2; rw [hths] at ht1' ht2'
          have hth1 : w0.th t1 = { rest := progs[t1]'(by simpa using ht1') } := by
            unfold World.th; rw [hths]
            simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by simpa using ht1')]
          rw [hth1] at h1; cases h1
  · cases h

theorem shapeInv_reach {nL nC nS nE nB : Nat} {w0 w : World}
    (h0 : ShapeInv nL nC nS nE nB w0) (h : Reach w0 w) : ShapeInv nL nC nS nE nB w := by
  induction h with
  | refl => exact h0
  | step _ _ hs ih => exact shapeInv_step hs ih

end PyLean.ThreadingPrims
