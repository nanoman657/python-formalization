import PyLean.ThreadingPrims.ShapeInv

/-!
Proof of `BarrierState` (`threading.py:680-840`) by compositional `ret`-induction over the
number of `.barWaitForWaited b _` frames held across all thread call stacks.
-/

namespace PyLean.ThreadingPrims

/-! ### Homomorphic stack counter and basic world lemmas -/

def ptBarCount (b : Nat) : Pt → Nat
  | .barWaitForWaited b' _ => if b' = b then 1 else 0
  | _ => 0

def ptsBarCount (b : Nat) (k : List Pt) : Nat := (k.map (ptBarCount b)).sum

theorem ptsBarCount_append (b : Nat) (k1 k2 : List Pt) :
    ptsBarCount b (k1 ++ k2) = ptsBarCount b k1 + ptsBarCount b k2 := by
  simp [ptsBarCount, List.map_append, List.sum_append]

def ctlBarCount (b : Nat) : Ctl → Nat
  | .park _ k => ptsBarCount b k
  | _ => 0

def totalBarCount (b : Nat) (ths : List Th) : Nat :=
  (ths.map fun th => ctlBarCount b th.ctl).sum

theorem totalBarCount_set (b : Nat) : ∀ (ths : List Th) (t : Nat) (th' : Th),
    t < ths.length →
    totalBarCount b (ths.set t th') + ctlBarCount b (ths.getD t default).ctl =
      totalBarCount b ths + ctlBarCount b th'.ctl
  | [], _, _, h => by cases h
  | th :: rest, 0, th', _ => by
    simp only [totalBarCount, List.set_cons_zero, List.map_cons, List.sum_cons, List.getD_cons_zero]
    omega
  | th :: rest, t + 1, th', h => by
    have ih := totalBarCount_set b rest t th' (by simpa using h)
    simp only [totalBarCount, List.set_cons_succ, List.map_cons, List.sum_cons, List.getD_cons_succ] at ih ⊢
    omega

theorem totalBarCount_eq_zero_of_all {b : Nat} : ∀ (ths : List Th),
    (∀ th ∈ ths, ctlBarCount b th.ctl = 0) → totalBarCount b ths = 0
  | [], _ => rfl
  | th :: rest, h => by
    simp only [totalBarCount, List.map_cons, List.sum_cons]
    have h1 := h th (by simp)
    have h2 : (rest.map fun th => ctlBarCount b th.ctl).sum = 0 :=
      totalBarCount_eq_zero_of_all rest (fun x hx => h x (List.mem_cons_of_mem _ hx))
    omega

theorem ctlBarCount_le_total {b : Nat} : ∀ (ths : List Th) (t : Nat),
    t < ths.length → ctlBarCount b (ths.getD t default).ctl ≤ totalBarCount b ths
  | [], _, h => by cases h
  | th :: rest, 0, _ => by
    simp only [totalBarCount, List.map_cons, List.sum_cons, List.getD_cons_zero]; omega
  | th :: rest, t + 1, h => by
    have ih := ctlBarCount_le_total (b := b) rest t (by simpa using h)
    simp only [totalBarCount, List.map_cons, List.sum_cons, List.getD_cons_succ] at ih ⊢; omega

theorem bar_of_eq {w1 w2 : World} (h : w1.bars = w2.bars) (b : Nat) : w1.bar b = w2.bar b := by
  simp [World.bar, h]

theorem setB_bar {w : World} {b b' : Nat} {x : BarSt} (hb : b < w.bars.length) :
    (setB b x w).1.bar b' = if b' = b then x else w.bar b' := by
  show (w.bars.set b x).getD b' default = _
  rw [getD_set']; by_cases h : b = b'
  · subst h; simp [hb]
  · simp [h, Ne.symm h]; rfl

theorem bar_finish (t : Nat) (wr : World × Except Exc Res) (b : Nat) :
    (finish t wr).bar b = wr.1.bar b := by
  rcases wr with ⟨w, r⟩; unfold finish; cases r with | error _ => rfl | ok x => cases x <;> rfl

theorem finish_bars_len (t : Nat) (wr : World × Except Exc Res) :
    (finish t wr).bars.length = wr.1.bars.length := by
  rcases wr with ⟨w, r⟩; unfold finish; cases r with | error _ => rfl | ok x => cases x <;> rfl

theorem finish_new_barCount {t : Nat} {w w1 : World} {r : Except Exc Res} {b : Nat}
    (ht : t < w.ths.length) (hth : w1.ths = w.ths) :
    totalBarCount b (finish t (w1, r)).ths + ctlBarCount b (w.th t).ctl =
      totalBarCount b w.ths + match r with | .ok (.park _ k') => ptsBarCount b k' | _ => 0 := by
  have htot : ∀ th' : Th, totalBarCount b (w1.ths.set t th') + ctlBarCount b (w.th t).ctl =
      totalBarCount b w.ths + ctlBarCount b th'.ctl := fun th' => by
    rw [hth]; exact totalBarCount_set b w.ths t th' ht
  unfold finish setTh
  cases r with
  | error _ => exact htot _
  | ok x => cases x <;> exact htot _

/-! ### `SameBT` frame preorder (`bars` and `ths` unchanged) -/

def SameBT (w w' : World) : Prop := w'.bars = w.bars ∧ w'.ths = w.ths
theorem SameBT.pre : Pre SameBT := ⟨fun _ => ⟨rfl, rfl⟩, fun h1 h2 => ⟨h2.1.trans h1.1, h2.2.trans h1.2⟩⟩

theorem sameBT_setL (l : Nat) (x : LockSt) : Guar SameBT (setL l x) := ⟨fun _ => ⟨rfl, rfl⟩⟩
theorem sameBT_setC (c : Nat) (x : CondSt) : Guar SameBT (setC c x) := ⟨fun _ => ⟨rfl, rfl⟩⟩
theorem sameBT_setS (s : Nat) (x : SemSt) : Guar SameBT (setS s x) := ⟨fun _ => ⟨rfl, rfl⟩⟩
theorem sameBT_setE (e : Nat) (x : EvSt) : Guar SameBT (setE e x) := ⟨fun _ => ⟨rfl, rfl⟩⟩
theorem sameBT_alloc : Guar SameBT allocLock := ⟨fun _ => ⟨rfl, rfl⟩⟩
theorem sameBT_getL (l : Nat) : Guar SameBT (getL l) := Guar.read SameBT.pre _
theorem sameBT_getC (c : Nat) : Guar SameBT (getC c) := Guar.read SameBT.pre _
theorem sameBT_getS (s : Nat) : Guar SameBT (getS s) := Guar.read SameBT.pre _
theorem sameBT_getE (e : Nat) : Guar SameBT (getE e) := Guar.read SameBT.pre _
theorem sameBT_getB (b : Nat) : Guar SameBT (getB b) := Guar.read SameBT.pre _

macro "sameBT_tac" : tactic => `(tactic| repeat' (first
  | with_reducible apply_assumption
  | guar_step SameBT.pre
  | with_reducible exact sameBT_setL _ _
  | with_reducible exact sameBT_setC _ _
  | with_reducible exact sameBT_setS _ _
  | with_reducible exact sameBT_setE _ _
  | with_reducible exact sameBT_alloc
  | with_reducible exact sameBT_getL _
  | with_reducible exact sameBT_getC _
  | with_reducible exact sameBT_getS _
  | with_reducible exact sameBT_getE _
  | with_reducible exact sameBT_getB _))

theorem sameBT_lockTry (l : Nat) : Guar SameBT (lockTry l) := by unfold lockTry getL; sameBT_tac
theorem sameBT_lockRelease (l : Nat) : Guar SameBT (lockRelease l) := by unfold lockRelease getL; sameBT_tac
theorem sameBT_isOwned (c : Nat) : Guar SameBT (isOwned c) := by
  have := sameBT_lockTry; have := sameBT_lockRelease; unfold isOwned getC; sameBT_tac
theorem sameBT_removeWaiter (c wl : Nat) : Guar SameBT (removeWaiter c wl) := by
  unfold removeWaiter getC; sameBT_tac
theorem sameBT_waitBegin (c : Nat) (tmo : Bool) : Guar SameBT (waitBegin c tmo) := by
  have := sameBT_lockTry; have := sameBT_lockRelease; have := sameBT_isOwned
  unfold waitBegin getC; sameBT_tac
theorem sameBT_notifyLoop (c : Nat) : ∀ fuel n, Guar SameBT (notifyLoop c fuel n)
  | 0, _ => by rw [notifyLoop]; exact Guar.pure SameBT.pre _
  | fuel + 1, _ => by
    rw [notifyLoop]; refine Guar.bind SameBT.pre (Guar.read SameBT.pre _) fun _ => ?_; split
    · exact Guar.pure SameBT.pre _
    · refine Guar.ite ?_ (Guar.pure SameBT.pre _)
      refine Guar.bind SameBT.pre (Guar.tryCatch SameBT.pre
        (Guar.bind SameBT.pre (sameBT_lockRelease _) fun _ => Guar.pure SameBT.pre _)
        fun e => by cases e <;> first | exact Guar.pure SameBT.pre _ | exact Guar.throw SameBT.pre _)
        fun n' => Guar.bind SameBT.pre (sameBT_removeWaiter _ _) fun _ => sameBT_notifyLoop c fuel n'
theorem sameBT_notify (c : Nat) (n : Int) : Guar SameBT (notify c n) := by
  have := sameBT_isOwned; have := sameBT_notifyLoop; unfold notify getC; sameBT_tac
theorem sameBT_notifyAll (c : Nat) : Guar SameBT (notifyAll c) := by
  have := sameBT_notify; unfold notifyAll getC; sameBT_tac
theorem sameBT_semLoop (s : Nat) (b t e : Bool) : Guar SameBT (semLoop s b t e) := by
  have := sameBT_waitBegin; unfold semLoop getS; sameBT_tac
theorem sameBT_semRelBody (s n : Nat) : Guar SameBT (semRelBody s n) := by
  have := sameBT_notify; unfold semRelBody getS; sameBT_tac
theorem sameBT_bsemRelBody (s n : Nat) : Guar SameBT (bsemRelBody s n) := by
  have := sameBT_notify; unfold bsemRelBody getS; sameBT_tac
theorem sameBT_evSetBody (e : Nat) : Guar SameBT (evSetBody e) := by
  have := sameBT_notifyAll; unfold evSetBody getE; sameBT_tac
theorem sameBT_evClearBody (e : Nat) : Guar SameBT (evClearBody e) := by
  unfold evClearBody getE; sameBT_tac
theorem sameBT_evWaitBody (e : Nat) (tmo : Bool) : Guar SameBT (evWaitBody e tmo) := by
  have := sameBT_waitBegin; unfold evWaitBody getE; sameBT_tac
theorem sameBT_barWaitFor (b : Nat) (i : Int) : Guar SameBT (barWaitFor b i) := by
  have := sameBT_waitBegin; unfold barWaitFor getB; sameBT_tac
theorem sameBT_condRace (c : Nat) : Guar SameBT (condRace c) := ⟨fun _ => ⟨rfl, rfl⟩⟩
theorem sameBT_withLock (l : Nat) (body : Pt) : Guar SameBT (withLock l body) := Guar.pure SameBT.pre _
theorem sameBT_rethrow {α} (r : Except Exc α) : Guar SameBT (rethrow r) := by
  cases r <;> first | exact Guar.pure SameBT.pre _ | exact Guar.throw SameBT.pre _
theorem sameBT_startOp (op : Op) : Guar SameBT (startOp op) := by
  have := sameBT_lockRelease; have := sameBT_waitBegin; have := sameBT_notify; have := sameBT_notifyAll
  have := sameBT_condRace; have := sameBT_withLock
  cases op <;> dsimp only [startOp] <;> sameBT_tac

theorem waitBegin_ptsBarCount {c : Nat} {tmo : Bool} {w w' : World} {p : Park} {k : List Pt}
    (h : waitBegin c tmo w = (w', .ok (p, k))) (b : Nat) : ptsBarCount b k = 0 := by
  unfold waitBegin at h; rw [M.bind_run] at h
  rcases eo : isOwned c w with ⟨w1, r1⟩; rw [eo] at h
  cases r1 with
  | error _ => cases h
  | ok owned =>
    cases owned with
    | false => cases h
    | true =>
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at h
      rw [M.bind_run] at h; dsimp only [allocLock] at h; rw [M.bind_run] at h
      rcases el : lockTry w1.locks.length { w1 with locks := w1.locks ++ [{}] } with ⟨w2, r2⟩
      rw [el] at h
      cases r2 with
      | error _ => cases h
      | ok _ =>
        dsimp only [getC, setC, read, modify', M.bind_run] at h
        rcases er : lockRelease (w2.cond c).lock { w2 with conds := w2.conds.set c { w2.cond c with waiters := (w2.cond c).waiters ++ [w1.locks.length] } } with ⟨w3, r3⟩
        rw [er] at h
        cases r3 with
        | error _ => cases h
        | ok _ =>
          cases tmo <;> simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte, M.pure_run] at h <;> cases h <;> rfl

theorem lockTry_ok {l : Nat} {w : World} : ∃ w' g, lockTry l w = (w', .ok g) := by
  cases h : (w.lock l).locked
  · exact ⟨_, _, lockTry_of_unlocked h⟩
  · exact ⟨_, _, lockTry_of_locked h⟩

/-! ### `BarOK`, `BarStInv`, and compositional `BarSpec` -/

def BarOK (st : BarSt) (n : Nat) : Prop :=
  1 ≤ st.parties ∧ st.count = (n : Int) ∧ st.count ≤ st.parties ∧
  (st.state = 0 ∨ st.state = 1 ∨ st.state = -1 ∨ st.state = -2) ∧
  (st.state = 0 → st.count < st.parties)

def BarStInv (n : Nat → Nat) (w : World) : Prop := ∀ b < w.bars.length, BarOK (w.bar b) (n b)

def BarSpec (delta : Nat → Nat) (m : M Res) : Prop :=
  ∀ (w : World) (n : Nat → Nat),
    BarStInv (fun b => n b + delta b) w →
    let (w', r) := m w
    w'.bars.length = w.bars.length ∧ w'.ths = w.ths ∧ r ≠ .ok .oos ∧
    BarStInv (fun b => n b + match r with | .ok (.park _ k') => ptsBarCount b k' | _ => 0) w'

theorem barSpec_zero_of_sameBT {m : M Res} (hBT : Guar SameBT m)
    (hnp : ∀ w, (m w).2 ≠ .ok .oos)
    (hc : ∀ w p k', (m w).2 = .ok (.park p k') → ∀ b, ptsBarCount b k' = 0) :
    BarSpec (fun _ => 0) m := by
  intro w n hI
  have hbt := hBT.run w
  rcases em : m w with ⟨w', r⟩
  rw [em] at hbt; dsimp only at hbt ⊢
  refine ⟨by rw [hbt.1], hbt.2, fun ho => hnp w (by rw [em, ho]), fun b hb => ?_⟩
  rw [hbt.1] at hb; rw [bar_of_eq hbt.1 b]
  have hbase := hI b hb; simp only [Nat.add_zero] at hbase
  cases r with
  | error _ => simpa using hbase
  | ok x => cases x with
    | oos | ret _ => simpa using hbase
    | park p k' => dsimp only; rw [hc w p k' (by simp [em]) b]; simpa using hbase

theorem barSpec_seg {delta : Nat → Nat} {m : M Res} (h : BarSpec delta m) :
    BarSpec delta (seg m) := by
  intro w n hI
  have hm := h w n hI
  unfold seg; rcases em : m w with ⟨w', r⟩
  rw [em] at hm; dsimp only at hm ⊢
  cases r with
  | error _ => exact ⟨hm.1, hm.2.1, (fun hh => by cases hh), hm.2.2.2⟩
  | ok x => exact hm

theorem barSpec_mono_zero {m : M Res} (h : BarSpec (fun _ => 0) m) :
    ∀ (w : World) (n : Nat → Nat), BarStInv n w →
      let (w', r) := m w
      w'.bars.length = w.bars.length ∧ w'.ths = w.ths ∧ r ≠ .ok .oos ∧
      BarStInv (fun b => n b + match r with | .ok (.park _ k') => ptsBarCount b k' | _ => 0) w' :=
  fun w n hI => h w n (by simpa using hI)

/-! ### Atomic barrier effect lemmas -/

theorem barBreak_eff (b : Nat) (w : World) :
    (barBreak b w).1.bars.length = w.bars.length ∧
    (barBreak b w).1.ths = w.ths ∧
    ∀ b', b' < w.bars.length →
      (barBreak b w).1.bar b' = if b' = b then { w.bar b with state := -2 } else w.bar b' := by
  unfold barBreak; simp only [M.bind_run, getB, setB, read, modify']
  let w0 : World := { w with bars := w.bars.set b { w.bar b with state := -2 } }
  have ⟨hb0, ht0⟩ := (sameBT_notifyAll (w.bar b).cond).run w0
  refine ⟨by rw [hb0]; simp [w0], ht0, fun b' hb' => ?_⟩
  rw [bar_of_eq hb0 b']
  show (w.bars.set b { w.bar b with state := -2 }).getD b' default = _
  by_cases h : b' = b
  · subst h; simp only [↓reduceIte]; exact set_getD_eq _ _ _ hb'
  · simp only [h, ↓reduceIte]; exact getD_set_ne _ _ _ _ (Ne.symm h)

theorem barRelease_eff (b : Nat) (w : World) :
    (barRelease b w).1.bars.length = w.bars.length ∧
    (barRelease b w).1.ths = w.ths ∧
    (∀ b', b' < w.bars.length → b' ≠ b → (barRelease b w).1.bar b' = w.bar b') ∧
    (b < w.bars.length →
      (barRelease b w).1.bar b = { w.bar b with state := 1 } ∨
      (barRelease b w).1.bar b = { w.bar b with state := -2 }) := by
  have htry : ∀ (w1 : World) (e : Exc),
      ((barBreak b >>= fun _ => (throw e : M Unit)) w1).1 = (barBreak b w1).1 := fun w1 e => by
    rw [M.bind_run]; rcases barBreak b w1 with ⟨w2, r2⟩; cases r2 <;> rfl
  have hbr := barBreak_eff b w
  unfold barRelease; simp only [tryCatch, tryCatchThe, MonadExceptOf.tryCatch, M.bind_run, getB, read]
  cases ha : (w.bar b).action with
  | «raise» =>
    dsimp only [callAction, M.throw_run, M.bind_run]
    refine ⟨by change ((barBreak b >>= fun _ => (throw .action : M Unit)) w).1.bars.length = _; rw [htry]; exact hbr.1,
      by change ((barBreak b >>= fun _ => (throw .action : M Unit)) w).1.ths = _; rw [htry]; exact hbr.2.1,
      fun b' hb' hne => by change ((barBreak b >>= fun _ => (throw .action : M Unit)) w).1.bar b' = _; rw [htry, hbr.2.2 b' hb']; simp [hne],
      fun hb => Or.inr (by change ((barBreak b >>= fun _ => (throw .action : M Unit)) w).1.bar b = _; rw [htry, hbr.2.2 b hb]; simp [ha])⟩
  | none | ok =>
    dsimp only [callAction, M.pure_run, M.bind_run, setB, modify']
    let w0 : World := { w with bars := w.bars.set b { w.bar b with state := 1 } }
    have ⟨hb0, ht0⟩ := (sameBT_notifyAll (w.bar b).cond).run w0
    rcases hn : notifyAll (w.bar b).cond w0 with ⟨w1, r1⟩
    rw [hn] at hb0 ht0; dsimp only at hb0 ht0 ⊢
    have hlen1 : w1.bars.length = w.bars.length := by rw [hb0]; simp [w0]
    have hbar1 : ∀ b', b' < w.bars.length → w1.bar b' = if b' = b then { w.bar b with state := 1 } else w.bar b' := fun b' hb' => by
      rw [bar_of_eq hb0 b']; show (w.bars.set b { w.bar b with state := 1 }).getD b' default = _
      by_cases h : b' = b
      · subst h; simp only [↓reduceIte]; exact set_getD_eq _ _ _ hb'
      · simp only [h, ↓reduceIte]; exact getD_set_ne _ _ _ _ (Ne.symm h)
    cases r1 with
    | ok _ =>
      exact ⟨hlen1, ht0, fun b' hb' hne => by rw [hbar1 b' hb']; simp [hne],
        fun hb => Or.inl (by rw [hbar1 b hb]; simp [ha])⟩
    | error e =>
      have hbr1 := barBreak_eff b w1
      refine ⟨by change ((barBreak b >>= fun _ => (throw e : M Unit)) w1).1.bars.length = _; rw [htry, hbr1.1, hlen1],
        by change ((barBreak b >>= fun _ => (throw e : M Unit)) w1).1.ths = _; rw [htry, hbr1.2.1, ht0],
        fun b' hb' hne => by
          change ((barBreak b >>= fun _ => (throw e : M Unit)) w1).1.bar b' = _
          rw [htry, hbr1.2.2 b' (by rw [hlen1]; exact hb')]; simp [hne, hbar1 b' hb'],
        fun hb => Or.inr (by
          change ((barBreak b >>= fun _ => (throw e : M Unit)) w1).1.bar b = _
          rw [htry, hbr1.2.2 b (by rw [hlen1]; exact hb)]; simp [hbar1 b hb, ha])⟩

theorem barExit_eff (b : Nat) (w : World) :
    (barExit b w).1.bars.length = w.bars.length ∧
    (barExit b w).1.ths = w.ths ∧
    ∀ b', b' < w.bars.length →
      (barExit b w).1.bar b' =
        if b' = b ∧ (w.bar b).count = 0 ∧ ((w.bar b).state = -1 ∨ (w.bar b).state = 1)
        then { w.bar b with state := 0 } else w.bar b' := by
  unfold barExit; simp only [M.bind_run, getB, read]
  cases hc : ((w.bar b).count == 0)
  · have hc0 : (w.bar b).count ≠ 0 := by simpa using hc
    simp only [Bool.false_eq_true, ↓reduceIte, M.pure_run]
    refine ⟨trivial, trivial, fun b' _ => ?_⟩
    by_cases h : b' = b
    · subst h; simp [hc0]
    · simp only [h, false_and, ↓reduceIte]
  · have hc0 : (w.bar b).count = 0 := by simpa using hc
    cases hs : ((w.bar b).state == -1 || (w.bar b).state == 1)
    · have hs' : ¬((w.bar b).state = -1 ∨ (w.bar b).state = 1) := by simpa using hs
      simp only [Bool.false_eq_true, ↓reduceIte, M.pure_run]
      refine ⟨trivial, trivial, fun b' _ => ?_⟩
      by_cases h : b' = b
      · subst h; simp [hs']
      · simp only [h, false_and, ↓reduceIte]
    · have hs' : (w.bar b).state = -1 ∨ (w.bar b).state = 1 := by simpa using hs
      simp only [↓reduceIte, M.bind_run, setB, modify']
      let w0 : World := { w with bars := w.bars.set b { w.bar b with state := 0 } }
      have ⟨hb0, ht0⟩ := (sameBT_notifyAll (w.bar b).cond).run w0
      refine ⟨by rw [hb0]; simp [w0], ht0, fun b' hb' => ?_⟩
      rw [bar_of_eq hb0 b']
      show (w.bars.set b { w.bar b with state := 0 }).getD b' default = _
      by_cases h : b' = b
      · subst h; simp only [hc0, hs', and_self, ↓reduceIte]; exact set_getD_eq _ _ _ hb'
      · simp only [h, false_and, ↓reduceIte]; exact getD_set_ne _ _ _ _ (Ne.symm h)

def barFin (b : Nat) : M Unit := do
  let x ← getB b; setB b { x with count := x.count - 1 }; barExit b

theorem barFin_post {b : Nat} {w1 : World} {n : Nat → Nat}
    (hother : ∀ b', b' < w1.bars.length → b' ≠ b → BarOK (w1.bar b') (n b'))
    (hb_ok : b < w1.bars.length →
      1 ≤ (w1.bar b).parties ∧ (w1.bar b).count = (n b + 1 : Int) ∧ (w1.bar b).count ≤ (w1.bar b).parties ∧
      ((w1.bar b).state = 0 ∨ (w1.bar b).state = 1 ∨ (w1.bar b).state = -1 ∨ (w1.bar b).state = -2) ∧
      ((w1.bar b).state = 0 → (w1.bar b).count - 1 < (w1.bar b).parties)) :
    (barFin b w1).1.bars.length = w1.bars.length ∧ (barFin b w1).1.ths = w1.ths ∧ BarStInv n (barFin b w1).1 := by
  let w0 : World := { w1 with bars := w1.bars.set b { w1.bar b with count := (w1.bar b).count - 1 } }
  have he := barExit_eff b w0
  have hf_eq : (barFin b w1).1 = (barExit b w0).1 := rfl
  refine ⟨by rw [hf_eq, he.1]; simp [w0], by rw [hf_eq, he.2.1], fun b' hb' => ?_⟩
  have hb1 : b' < w1.bars.length := by rw [hf_eq, he.1] at hb'; simpa [w0] using hb'
  rw [hf_eq, he.2.2 b' (by simpa [w0] using hb1)]
  by_cases hbb : b' = b
  · subst hbb
    have hwb0 : w0.bar b' = { w1.bar b' with count := (w1.bar b').count - 1 } := setB_bar hb1 |>.trans (by simp)
    have ⟨hp, hc, hle, hst, h0⟩ := hb_ok hb1
    rw [hwb0]
    by_cases hcond : (w1.bar b').count - 1 = 0 ∧ ((w1.bar b').state = -1 ∨ (w1.bar b').state = 1)
    · simp only [true_and, hcond, and_self, ↓reduceIte]
      exact ⟨by dsimp only; omega, by dsimp only; omega, by dsimp only; omega, Or.inl rfl, fun _ => by dsimp only; omega⟩
    · simp only [true_and, hcond, ↓reduceIte]
      exact ⟨by dsimp only; omega, by dsimp only; omega, by dsimp only; omega, hst, fun hz => h0 hz⟩
  · simp only [hbb, false_and, ↓reduceIte]
    have hwb' : w0.bar b' = w1.bar b' := by
      show (w1.bars.set b _).getD b' default = w1.bars.getD b' default
      rw [getD_set_ne _ _ _ _ (Ne.symm hbb)]
    rw [hwb']; exact hother b' hb1 hbb

theorem barFinally_fin_eq (b : Nat) (body : M Res) (w w1 : World) (r : Except Exc Res)
    (hb : body w = (w1, r)) (hnp : ∀ p k, r ≠ .ok (.park p k)) :
    barFinally b body w = match barFin b w1 with
      | (w2, .ok ()) => (w2, r)
      | (w2, .error e) => (w2, .error e) := by
  unfold barFinally; rw [hb]
  cases r with
  | error _ => rfl
  | ok x => cases x with
    | oos | ret _ => rfl
    | park p k => exact absurd rfl (hnp p k)

theorem barFinally_park_eq (b : Nat) (body : M Res) (w w1 : World) (p : Park) (k : List Pt)
    (hb : body w = (w1, .ok (.park p k))) :
    barFinally b body w = (w1, .ok (.park p k)) := by
  unfold barFinally; rw [hb]

theorem barFinally_barWaitFor_spec (b : Nat) (idx : Int) (r : Except Exc Val) :
    BarSpec (fun b' => if b = b' then 1 else 0)
      (barFinally b (do let _ ← rethrow r; barWaitFor b idx)) := by
  intro w n hI
  have hfin : ∀ w1 : World, w1.bars = w.bars → w1.ths = w.ths →
      (barFin b w1).1.bars.length = w.bars.length ∧ (barFin b w1).1.ths = w.ths ∧ BarStInv n (barFin b w1).1 := by
    intro w1 hbw htw
    have hfp := barFin_post (b := b) (w1 := w1) (n := n)
      (fun b' hb' hne => by
        rw [hbw] at hb'; rw [bar_of_eq hbw b']
        have := hI b' hb'; simp [Ne.symm hne] at this; exact this)
      (fun hb => by
        rw [hbw] at hb; rw [bar_of_eq hbw b]
        have := hI b hb; simp at this
        exact ⟨this.1, this.2.1, this.2.2.1, this.2.2.2.1, fun hz => by have := this.2.2.2.2 hz; omega⟩)
    exact ⟨hfp.1.trans (by rw [hbw]), hfp.2.1.trans htw, hfp.2.2⟩
  cases r with
  | error e =>
    rw [barFinally_fin_eq b _ w w (.error e) rfl (fun _ _ h => by cases h)]
    have hfp := hfin w rfl rfl
    rcases ef : barFin b w with ⟨w2, rz⟩
    rw [ef] at hfp; dsimp only at hfp ⊢
    cases rz <;> exact ⟨hfp.1, hfp.2.1, (fun h => by cases h), (fun b' hb' => by dsimp only; simpa using hfp.2.2 b' hb')⟩
  | ok v =>
    have hbt := (sameBT_barWaitFor b idx).run w
    rcases he : barWaitFor b idx w with ⟨w1, res⟩
    rw [he] at hbt; dsimp only at hbt
    have hbody : (do let _ ← rethrow (.ok v); barWaitFor b idx) w = (w1, res) := he
    cases res with
    | error e =>
      rw [barFinally_fin_eq b _ w w1 (.error e) hbody (fun _ _ h => by cases h)]
      have hfp := hfin w1 hbt.1 hbt.2
      rcases ef : barFin b w1 with ⟨w2, rz⟩
      rw [ef] at hfp; dsimp only at hfp ⊢
      cases rz <;> exact ⟨hfp.1, hfp.2.1, (fun h => by cases h), (fun b' hb' => by dsimp only; simpa using hfp.2.2 b' hb')⟩
    | ok x => cases x with
      | oos =>
        unfold barWaitFor at he; simp only [M.bind_run, getB, read] at he
        split at he
        · rw [M.bind_run] at he; rcases ew : waitBegin (w.bar b).cond false w with ⟨_, rw⟩; rw [ew] at he; cases rw <;> simp at he
        · split at he <;> simp at he
      | ret r' =>
        rw [barFinally_fin_eq b _ w w1 (.ok (.ret r')) hbody (fun _ _ h => by cases h)]
        have hfp := hfin w1 hbt.1 hbt.2
        rcases ef : barFin b w1 with ⟨w2, rz⟩
        rw [ef] at hfp; dsimp only at hfp ⊢
        cases rz <;> exact ⟨hfp.1, hfp.2.1, (fun h => by cases h), (fun b' hb' => by dsimp only; simpa using hfp.2.2 b' hb')⟩
      | park p k' =>
        have hpk : ∀ b', ptsBarCount b' k' = if b = b' then 1 else 0 := fun b' => by
          unfold barWaitFor at he; simp only [M.bind_run, getB, read] at he
          split at he
          · rw [M.bind_run] at he; rcases ew : waitBegin (w.bar b).cond false w with ⟨_, rw⟩
            rw [ew] at he; cases rw with
            | error _ => simp at he
            | ok pk =>
              rcases pk with ⟨p0, k0⟩; simp only [M.pure_run] at he; cases he
              rw [ptsBarCount_append, waitBegin_ptsBarCount ew b']; simp [ptsBarCount, ptBarCount]
          · split at he <;> simp at he
        rw [barFinally_park_eq b _ w w1 p k' hbody]
        refine ⟨by rw [hbt.1], hbt.2, (fun h => by cases h), fun b' hb' => ?_⟩
        dsimp only; rw [hbt.1] at hb'; rw [bar_of_eq hbt.1 b', hpk b']; exact hI b' hb'

theorem barEnter_spec (b : Nat) : BarSpec (fun _ => 0) (barEnter b) := by
  intro w n hI
  unfold barEnter; simp only [M.bind_run, getB, read]
  split
  · have hbt := (sameBT_waitBegin (w.bar b).cond false).run w
    rcases ew : waitBegin (w.bar b).cond false w with ⟨w1, rw⟩
    rw [ew] at hbt; dsimp only at hbt; rw [M.bind_run, ew]
    cases rw with
    | error _ => exact ⟨by rw [hbt.1], hbt.2, (fun h => by cases h), (fun b' hb' => by dsimp only; rw [hbt.1] at hb'; rw [bar_of_eq hbt.1 b']; simpa using hI b' hb')⟩
    | ok pk =>
      rcases pk with ⟨p0, k0⟩; dsimp only; rw [M.pure_run]
      refine ⟨by rw [hbt.1], hbt.2, (fun h => by cases h), fun b' hb' => ?_⟩
      dsimp only; rw [hbt.1] at hb'; rw [bar_of_eq hbt.1 b', ptsBarCount_append, waitBegin_ptsBarCount ew b']
      simpa [ptsBarCount, ptBarCount] using hI b' hb'
  · split
    · exact ⟨rfl, rfl, (fun h => by cases h), fun b' hb' => by simpa using hI b' hb'⟩
    · rename_i hns1 hns2
      unfold barAfterEnter; rw [M.bind_run, getB_run]; dsimp only; rw [M.bind_run, setB_run]; dsimp only
      let w0 : World := { w with bars := w.bars.set b { w.bar b with count := (w.bar b).count + 1 } }
      have hlen0 : w0.bars.length = w.bars.length := by simp [w0]
      have hths0 : w0.ths = w.ths := rfl
      by_cases hlast : ((w.bar b).count + 1 == (w0.bar b).parties) = true
      · have hbr := barRelease_eff b w0
        rcases er : barRelease b w0 with ⟨w1, rr⟩
        rw [er] at hbr; dsimp only at hbr
        have hbody : (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count : M Res) w0 =
            (w1, match rr with | .ok _ => .ok (.ret (.ok (.int (w.bar b).count))) | .error e => .error e) := by
          rw [M.bind_run, getB_run]; dsimp only
          simp only [hlast, ↓reduceIte, M.bind_run, er]; cases rr <;> rfl
        rw [barFinally_fin_eq b _ w0 w1 _ hbody (fun _ _ h => by cases rr <;> cases h)]
        have hfp := barFin_post (b := b) (w1 := w1) (n := n)
          (fun b' hb' hne => by
            have hb0 : b' < w.bars.length := by rw [hbr.1, hlen0] at hb'; exact hb'
            rw [hbr.2.2.1 b' (by rw [hlen0]; exact hb0) hne]
            have hw0' : w0.bar b' = w.bar b' := getD_set_ne _ _ _ _ (Ne.symm hne)
            rw [hw0']; simpa using hI b' hb0)
          (fun hb1 => by
            have hb0 : b < w.bars.length := by rw [hbr.1, hlen0] at hb1; exact hb1
            have hw0b : w0.bar b = { w.bar b with count := (w.bar b).count + 1 } := (setB_bar hb0).trans (by simp)
            have hst1 := hbr.2.2.2 (by rw [hlen0]; exact hb0)
            have hok := hI b hb0; simp only [Nat.add_zero] at hok
            have heq_p : (w.bar b).count + 1 = (w.bar b).parties := by rw [hw0b] at hlast; simpa using hlast
            rcases hst1 with h1 | h1 <;> rw [h1, hw0b] <;>
              exact ⟨by dsimp only; exact hok.1, by dsimp only; have := hok.2.1; omega,
                     by dsimp only; omega, by simp, fun hz => by dsimp only at hz; omega⟩)
        rcases ef : barFin b w1 with ⟨w2, rz⟩
        rw [ef] at hfp; dsimp only at hfp ⊢
        cases rr <;> cases rz <;> exact ⟨hfp.1.trans (hbr.1.trans hlen0), hfp.2.1.trans (hbr.2.1.trans hths0), (fun h => by cases h), (fun b' hb' => by dsimp only; simpa using hfp.2.2 b' hb')⟩
      · have hlast_f : ((w.bar b).count + 1 == (w0.bar b).parties) = false := Bool.eq_false_iff.mpr hlast
        have hbody_f : (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count : M Res) w0 =
            barWaitFor b (w.bar b).count w0 := by
          rw [M.bind_run, getB_run]; dsimp only; simp only [hlast_f, Bool.false_eq_true, ↓reduceIte]
        rw [show barFinally b (do let x ← getB b; if (w.bar b).count + 1 == x.parties then do barRelease b; pure (.ret (.ok (.int (w.bar b).count))) else barWaitFor b (w.bar b).count) w0 =
            barFinally b (barWaitFor b (w.bar b).count) w0 by unfold barFinally; rw [hbody_f]]
        have hI0 : BarStInv (fun b' => n b' + if b = b' then 1 else 0) w0 := fun b' hb' => by
          have hb_w : b' < w.bars.length := by rw [hlen0] at hb'; exact hb'
          have hok := hI b' hb_w; simp only [Nat.add_zero] at hok
          by_cases hbb : b' = b
          · subst hbb; simp only [↓reduceIte]
            have hw0b : w0.bar b' = { w.bar b' with count := (w.bar b').count + 1 } := (setB_bar hb_w).trans (by simp)
            have hs0 : (w.bar b').state = 0 := by
              rcases hok.2.2.2.1 with h | h | h | h
              · exact h
              · simp [h] at hns1
              · omega
              · omega
            have hne_p : (w.bar b').count + 1 ≠ (w.bar b').parties := by rw [hw0b] at hlast; simpa using hlast
            have hlt_p := hok.2.2.2.2 hs0
            rw [hw0b]
            exact ⟨hok.1, by dsimp only; have := hok.2.1; omega, by dsimp only; omega, Or.inl hs0, fun _ => by dsimp only; omega⟩
          · simp only [Ne.symm hbb, ↓reduceIte, Nat.add_zero]
            have hw0' : w0.bar b' = w.bar b' := by show (w.bars.set b _).getD b' default = _; rw [getD_set_ne _ _ _ _ (Ne.symm hbb)]; rfl
            rw [hw0']; exact hok
        have hsp := barFinally_barWaitFor_spec b (w.bar b).count (.ok .none) w0 n hI0
        have hre : (do let _ ← rethrow (.ok Val.none); barWaitFor b (w.bar b).count) w0 = barWaitFor b (w.bar b).count w0 := by
          simp [rethrow]
        have hfeq : barFinally b (do let _ ← rethrow (.ok Val.none); barWaitFor b (w.bar b).count) w0 =
            barFinally b (barWaitFor b (w.bar b).count) w0 := by unfold barFinally; rw [hre]
        rw [hfeq] at hsp
        rcases he : barFinally b (barWaitFor b (w.bar b).count) w0 with ⟨w2, r2⟩
        rw [he] at hsp; dsimp only at hsp ⊢
        exact ⟨hsp.1.trans hlen0, hsp.2.1.trans hths0, hsp.2.2.1, hsp.2.2.2⟩

theorem barResetBody_spec (b : Nat) : BarSpec (fun _ => 0) (barResetBody b) := by
  intro w n hI
  unfold barResetBody; simp only [M.bind_run, getB, read]
  by_cases hc : (w.bar b).count > 0
  · simp only [hc, ↓reduceIte]
    have hset : ∀ st : Int, (st = -1) →
        let w0 : World := { w with bars := w.bars.set b { w.bar b with state := st } }
        let res := (do notifyAll (w.bar b).cond; pure (Res.ret (.ok .none)) : M Res) w0
        res.1.bars.length = w.bars.length ∧ res.1.ths = w.ths ∧ res.2 ≠ .ok .oos ∧
        BarStInv (fun b' => n b' + match res.2 with | .ok (.park _ k') => ptsBarCount b' k' | _ => 0) res.1 := by
      intro st hst w0 res
      have ⟨hb0, ht0⟩ := (sameBT_notifyAll (w.bar b).cond).run w0
      have hf : res.1 = (notifyAll (w.bar b).cond w0).1 := by
        dsimp only [res]; rw [M.bind_run]; cases notifyAll (w.bar b).cond w0 with | mk _ r => cases r <;> rfl
      have hnp : res.2 ≠ .ok .oos := by
        dsimp only [res]; rw [M.bind_run]; cases notifyAll (w.bar b).cond w0 with | mk _ r => cases r <;> simp
      have hpc : match res.2 with | .ok (.park _ k') => ∀ b', ptsBarCount b' k' = 0 | _ => True := by
        dsimp only [res]; rw [M.bind_run]; cases notifyAll (w.bar b).cond w0 with | mk _ r => cases r <;> trivial
      refine ⟨by rw [hf, hb0]; simp [w0], by rw [hf, ht0], hnp, fun b' hb' => ?_⟩
      have hbw : b' < w.bars.length := by rw [hf, hb0] at hb'; simpa [w0] using hb'
      have hok := hI b' hbw; simp only [Nat.add_zero] at hok
      have heq0 : (match res.2 with | .ok (.park _ k') => ptsBarCount b' k' | _ => 0) = 0 := by
        dsimp only [res]; rw [M.bind_run]; cases notifyAll (w.bar b).cond w0 with | mk _ r => cases r <;> rfl
      dsimp only; rw [heq0, Nat.add_zero, hf, bar_of_eq hb0 b']
      by_cases hbb : b' = b
      · subst hbb; show BarOK ((w.bars.set b' _).getD b' default) _; rw [set_getD_eq _ _ _ hbw]
        exact ⟨hok.1, hok.2.1, hok.2.2.1, Or.inr (Or.inr (Or.inl hst)), fun hz => by rw [hst] at hz; cases hz⟩
      · show BarOK ((w.bars.set b _).getD b' default) _; rw [getD_set_ne _ _ _ _ (Ne.symm hbb)]; exact hok
    by_cases hs0 : ((w.bar b).state == 0) = true
    · simp only [hs0, ↓reduceIte, M.bind_run, setB, modify']; exact hset (-1) rfl
    · by_cases hs2 : ((w.bar b).state == -2) = true
      · simp only [hs0, hs2, ↓reduceIte, M.bind_run, setB, modify']; exact hset (-1) rfl
      · simp only [hs0, hs2, Bool.false_eq_true, ↓reduceIte]
        have ⟨hb0, ht0⟩ := (sameBT_notifyAll (w.bar b).cond).run w
        rcases hn : notifyAll (w.bar b).cond w with ⟨w1, r⟩
        rw [hn] at hb0 ht0; dsimp only at hb0 ht0
        rw [M.bind_run, hn]
        cases r <;> dsimp only [M.pure_run] <;> exact ⟨by rw [hb0], ht0, (fun h => by cases h), (fun b' hb' => by dsimp only; rw [hb0] at hb'; rw [bar_of_eq hb0 b']; simpa using hI b' hb')⟩
  · simp only [hc, ↓reduceIte, M.bind_run, setB, modify']
    let w0 : World := { w with bars := w.bars.set b { w.bar b with state := 0 } }
    have ⟨hb0, ht0⟩ := (sameBT_notifyAll (w.bar b).cond).run w0
    rcases hn : notifyAll (w.bar b).cond w0 with ⟨w1, r⟩
    rw [hn] at hb0 ht0; dsimp only at hb0 ht0
    cases r <;> dsimp only [M.pure_run] <;> exact ⟨by rw [hb0]; simp [w0], ht0, (fun h => by cases h), (fun b' hb' => by
      have hbw : b' < w.bars.length := by rw [hb0] at hb'; simpa [w0] using hb'
      have hok := hI b' hbw; simp only [Nat.add_zero] at hok ⊢
      rw [bar_of_eq hb0 b']
      by_cases hbb : b' = b
      · subst hbb; show BarOK ((w.bars.set b' _).getD b' default) _; rw [set_getD_eq _ _ _ hbw]
        exact ⟨hok.1, hok.2.1, hok.2.2.1, Or.inl rfl, fun _ => by have := hok.1; have := hok.2.1; dsimp only; omega⟩
      · show BarOK ((w.bars.set b _).getD b' default) _; rw [getD_set_ne _ _ _ _ (Ne.symm hbb)]; exact hok)⟩

theorem barAbort_spec (b : Nat) : BarSpec (fun _ => 0) (do barBreak b; pure (Res.ret (.ok .none))) := by
  intro w n hI
  have hbr := barBreak_eff b w
  rcases eb : barBreak b w with ⟨w1, r⟩
  rw [eb] at hbr; dsimp only at hbr
  rw [M.bind_run, eb]
  cases r <;> exact ⟨hbr.1, hbr.2.1, (fun h => by cases h), (fun b' hb' => by
    have hbw : b' < w.bars.length := by rw [hbr.1] at hb'; exact hb'
    have hok := hI b' hbw; simp only [Nat.add_zero] at hok ⊢
    rw [hbr.2.2 b' hbw]
    by_cases hbb : b' = b
    · subst hbb; simp only [↓reduceIte]; exact ⟨hok.1, hok.2.1, hok.2.2.1, Or.inr (Or.inr (Or.inr rfl)), fun hz => by cases hz⟩
    · simp only [hbb, ↓reduceIte]; exact hok)⟩

/-! ### `ret`-induction and `BarrierState` -/

theorem barSpec_zero_bind_ok {m : M Res} (h : BarSpec (fun _ => 0) m) (r : Except Exc Val) :
    BarSpec (fun _ => 0) (do let _ ← rethrow r; m) := by
  cases r with
  | error _ => intro w n hI; exact ⟨rfl, rfl, (fun hh => by cases hh), (fun b hb => by simpa using hI b hb)⟩
  | ok _ => exact h

theorem barSpec_semLoop (s : Nat) (b t e : Bool) : BarSpec (fun _ => 0) (semLoop s b t e) :=
  barSpec_zero_of_sameBT (sameBT_semLoop s b t e)
    (fun w => by
      unfold semLoop; simp only [M.bind_run, getS, read]
      split
      · split
        · simp
        · split
          · simp
          · rw [M.bind_run]; rcases waitBegin (w.sem s).cond t w with ⟨_, rz⟩; cases rz <;> simp
      · simp only [M.bind_run, setS, modify', M.pure_run]; simp)
    (fun w p' k' he b' => by
      unfold semLoop at he; simp only [M.bind_run, getS, read] at he
      split at he
      · split at he
        · simp at he
        · split at he
          · simp at he
          · rw [M.bind_run] at he; rcases ew : waitBegin (w.sem s).cond t w with ⟨_, rz⟩; rw [ew] at he
            cases rz with
            | error _ => simp at he
            | ok pk =>
              rcases pk with ⟨p0, k0⟩; simp only [M.pure_run, Except.ok.injEq, Res.park.injEq, Prod.mk.injEq] at he
              rcases he with ⟨_, rfl, rfl⟩
              rw [ptsBarCount_append, waitBegin_ptsBarCount ew b']; simp [ptsBarCount, ptBarCount]
      · simp only [M.bind_run, setS, modify', M.pure_run] at he; simp at he)

theorem barSpec_evWaitBody (e : Nat) (tmo : Bool) : BarSpec (fun _ => 0) (evWaitBody e tmo) :=
  barSpec_zero_of_sameBT (sameBT_evWaitBody e tmo)
    (fun w => by
      unfold evWaitBody; simp only [M.bind_run, getE, read]
      split
      · rw [M.bind_run]; rcases waitBegin (w.ev e).cond tmo w with ⟨_, rz⟩; cases rz <;> simp
      · simp)
    (fun w p' k' he b' => by
      unfold evWaitBody at he; simp only [M.bind_run, getE, read] at he
      split at he
      · rw [M.bind_run] at he; rcases ew : waitBegin (w.ev e).cond tmo w with ⟨_, rz⟩; rw [ew] at he
        cases rz with
        | error _ => simp at he
        | ok pk =>
          rcases pk with ⟨p0, k0⟩; simp only [M.pure_run, Except.ok.injEq, Res.park.injEq, Prod.mk.injEq] at he
          rcases he with ⟨_, rfl, rfl⟩
          rw [ptsBarCount_append, waitBegin_ptsBarCount ew b']; simp [ptsBarCount, ptBarCount]
      · simp at he)

theorem barSpec_resume (p : Pt) (r : Except Exc Val) : BarSpec (fun b => ptBarCount b p) (resume p r) := by
  cases p with
  | withExit l =>
    refine barSpec_zero_of_sameBT (Guar.bind SameBT.pre (sameBT_lockRelease l) fun _ => Guar.pure SameBT.pre _)
      (fun w => by dsimp only [resume]; rw [M.bind_run]; rcases lockRelease l w with ⟨_, rz⟩; cases rz <;> simp)
      (fun w p' k' he _ => by dsimp only [resume] at he; rw [M.bind_run] at he; split at he <;> cases he)
  | wBlocked c wl =>
    refine barSpec_zero_of_sameBT (Guar.bind SameBT.pre (sameBT_getC c) fun _ => Guar.pure SameBT.pre _)
      (fun w => by dsimp only [resume]; simp [getC, read])
      (fun w p' k' he _ => by dsimp only [resume] at he; simp [getC, read] at he; rcases he with ⟨_, rfl⟩; simp [ptsBarCount, ptBarCount])
  | wTried c wl =>
    refine barSpec_zero_of_sameBT (Guar.bind SameBT.pre (sameBT_getC c) fun _ => Guar.pure SameBT.pre _)
      (fun w => by dsimp only [resume]; simp [getC, read])
      (fun w p' k' he _ => by dsimp only [resume] at he; simp [getC, read] at he; rcases he with ⟨_, rfl⟩; simp [ptsBarCount, ptBarCount])
  | wRestored c wl g pend =>
    refine barSpec_zero_of_sameBT (by dsimp only [resume]; have := @sameBT_rethrow Val; have := sameBT_removeWaiter; sameBT_tac)
      (fun w => by
        dsimp only [resume]; cases r with
        | error _ => simp [rethrow]
        | ok _ =>
          dsimp only [rethrow, M.bind_run, M.pure_run]
          cases g <;> simp [removeWaiter, getC, setC, read, modify'])
      (fun w p' k' he _ => by
        dsimp only [resume] at he; cases r with
        | error _ => simp [rethrow] at he
        | ok _ =>
          dsimp only [rethrow, M.bind_run, M.pure_run] at he
          cases g <;> simp [removeWaiter, getC, setC, read, modify'] at he)
  | semEntered s b tmo => exact barSpec_zero_bind_ok (barSpec_semLoop s b tmo false) r
  | semWaited s b tmo e => exact barSpec_zero_bind_ok (barSpec_semLoop s b tmo e) r
  | semRelEntered s n =>
    refine barSpec_zero_bind_ok (barSpec_zero_of_sameBT
      (by have := sameBT_bsemRelBody; have := sameBT_semRelBody; sameBT_tac)
      (fun w => by
        rw [M.bind_run, getS_run]; dsimp only; split
        · unfold bsemRelBody; simp only [M.bind_run, getS, read]
          split
          · simp
          · simp only [M.bind_run, setS, modify', M.pure_run]
            rcases notify (w.sem s).cond n _ with ⟨_, rz⟩; cases rz <;> simp
        · unfold semRelBody; simp only [M.bind_run, getS, read, setS, modify', M.pure_run]
          rcases notify (w.sem s).cond n _ with ⟨_, rz⟩; cases rz <;> simp)
      (fun w p' k' he _ => by
        rw [M.bind_run, getS_run] at he; dsimp only at he; split at he
        · unfold bsemRelBody at he; simp only [M.bind_run, getS, read] at he
          split at he
          · simp at he
          · simp only [M.bind_run, setS, modify', M.pure_run] at he
            split at he <;> cases he
        · unfold semRelBody at he; simp only [M.bind_run, getS, read, setS, modify', M.pure_run] at he
          split at he <;> cases he)) r
  | evSetEntered e =>
    refine barSpec_zero_bind_ok (barSpec_zero_of_sameBT (sameBT_evSetBody e)
      (fun w => by
        unfold evSetBody; simp only [M.bind_run, getE, setE, read, modify', M.pure_run]
        rcases notifyAll (w.ev e).cond _ with ⟨_, rz⟩; cases rz <;> simp)
      (fun w p' k' he _ => by
        unfold evSetBody at he; simp only [M.bind_run, getE, setE, read, modify', M.pure_run] at he
        split at he <;> cases he)) r
  | evClearEntered e =>
    refine barSpec_zero_bind_ok (barSpec_zero_of_sameBT (sameBT_evClearBody e)
      (fun w => by unfold evClearBody; simp [getE, setE, read, modify', M.pure_run])
      (fun w p' k' he _ => by unfold evClearBody at he; simp [getE, setE, read, modify', M.pure_run] at he)) r
  | evWaitEntered e tmo => exact barSpec_zero_bind_ok (barSpec_evWaitBody e tmo) r
  | evWaited _ =>
    dsimp only [resume]
    exact barSpec_zero_of_sameBT (Guar.pure SameBT.pre _) (fun _ => by simp) (fun _ _ _ he _ => by cases he)
  | barWaitEntered b => exact barSpec_zero_bind_ok (barEnter_spec b) r
  | barEnterWaited b => exact barSpec_zero_bind_ok (barEnter_spec b) r
  | barWaitForWaited b idx =>
    exact barFinally_barWaitFor_spec b idx r
  | barResetEntered b => exact barSpec_zero_bind_ok (barResetBody_spec b) r
  | barAbortEntered b => exact barSpec_zero_bind_ok (barAbort_spec b) r

theorem barSpec_ret : ∀ (k : List Pt) (r : Except Exc Val), BarSpec (fun b => ptsBarCount b k) (ret k r)
  | [], r => by
    intro w n hI; rw [ret]; exact ⟨rfl, rfl, (fun h => by cases h), by simpa [ptsBarCount] using hI⟩
  | p :: k, r => by
    intro w n hI; rw [ret]; dsimp only
    have hI' : BarStInv (fun b => (n b + ptsBarCount b k) + ptBarCount b p) w := fun b hb => by
      have := hI b hb; simp only [ptsBarCount, List.map_cons, List.sum_cons] at this ⊢
      have heq : n b + (k.map (ptBarCount b)).sum + ptBarCount b p = n b + (ptBarCount b p + (k.map (ptBarCount b)).sum) := by omega
      rw [heq]; exact this
    have h1 := (barSpec_seg (barSpec_resume p r)) w (fun b => n b + ptsBarCount b k) hI'
    rcases es : seg (resume p r) w with ⟨w', x⟩
    rw [es] at h1; dsimp only at h1 ⊢
    cases x with
    | error e =>
      exfalso; unfold seg at es; rcases em : resume p r w with ⟨_, rx⟩; rw [em] at es; cases rx <;> simp at es
    | ok res => cases res with
      | oos => exact absurd rfl h1.2.2.1
      | park q k' =>
        refine ⟨h1.1, h1.2.1, (fun h => by cases h), fun b hb => ?_⟩
        have := h1.2.2.2 b hb
        have heq : n b + ptsBarCount b (k' ++ k) = (n b + ptsBarCount b k) + ptsBarCount b k' := by
          rw [ptsBarCount_append]; omega
        dsimp only; rw [heq]; exact this
      | ret r' =>
        have h2 := barSpec_ret k r' w' n (by simpa using h1.2.2.2)
        rcases er : ret k r' w' with ⟨w2, y⟩
        dsimp only at h2 ⊢
        rw [er] at h2 ⊢; dsimp only at h2 ⊢
        exact ⟨h2.1.trans h1.1, h2.2.1.trans h1.2.1, h2.2.2.1, h2.2.2.2⟩

def BarInv (w : World) : Prop := BarStInv (fun b => totalBarCount b w.ths) w

private def segWrap : Except Exc Res → Except Exc Res
  | .ok x => .ok x
  | .error e => .ok (.ret (.error e))

private theorem seg_eq (m : M Res) (w w2 : World) (r : Except Exc Res) (h : m w = (w2, r)) :
    seg m w = (w2, segWrap r) := by
  unfold seg; rw [h]; cases r <;> rfl

theorem barInv_step {w w' : World} {t : Nat} (h : step w t = some w') (hI : BarInv w) : BarInv w' := by
  have ht : t < w.ths.length := by
    by_cases hlt : t < w.ths.length
    · exact hlt
    · have : w.th t = default := by
        unfold World.th; simp [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega : w.ths.length ≤ t)]
      unfold step at h; rw [this] at h; cases h
  unfold step at h; dsimp only at h
  cases hctl : (w.th t).ctl with
  | oos => rw [hctl] at h; cases h
  | next =>
    rw [hctl] at h; cases hr : (w.th t).rest with
    | nil => rw [hr] at h; cases h
    | cons op rest =>
      rw [hr] at h; cases h
      let w1 := setTh t { rest := rest, pc := (w.th t).pc, op := op } { w with cur := t }
      have htot1 : ∀ b, totalBarCount b w1.ths = totalBarCount b w.ths := fun b => by
        have := totalBarCount_set b w.ths t { rest := rest, pc := (w.th t).pc, op := op } ht
        have hcz : ctlBarCount b ({ rest := rest, pc := (w.th t).pc, op := op } : Th).ctl = ctlBarCount b (w.ths.getD t default).ctl := by
          change 0 = ctlBarCount b (w.th t).ctl; rw [hctl]; rfl
        change totalBarCount b (w.ths.set t { rest := rest, pc := (w.th t).pc, op := op }) = totalBarCount b w.ths
        omega
      have hbt := (sameBT_startOp op).run w1
      have hpk0 : ∀ b p k', (startOp op w1).2 = .ok (.park p k') → ptsBarCount b k' = 0 := fun b p k' he => by
        cases op with
        | cAcq _ | eSet _ | eClear _ | eWait _ _ | bWait _ | bReset _ | bAbort _ =>
          simp [startOp, withLock, M.bind_run, getC, getE, getB, read, M.pure_run] at he
          rcases he with ⟨_, rfl⟩; rfl
        | eIsSet _ | bNWaiting _ | bBroken _ =>
          simp [startOp, M.bind_run, getE, getB, read, M.pure_run] at he
        | sAcq _ _ _ | sRel _ _ =>
          dsimp only [startOp] at he; split at he <;> simp [withLock, M.bind_run, getS, getC, read, M.pure_run] at he; rcases he with ⟨_, rfl⟩; rfl
        | cRel c =>
          dsimp only [startOp, getC, read, M.bind_run] at he
          split at he <;> cases he
        | cWait c tmo =>
          dsimp only [startOp, condRace, M.bind_run] at he; split at he
          · simp at he
          · rw [M.bind_run] at he; rcases ew : waitBegin c tmo w1 with ⟨_, r⟩; rw [ew] at he
            cases r with
            | error _ => dsimp only at he; cases he
            | ok pk =>
              rcases pk with ⟨p0, k0⟩; simp only [M.pure_run, Except.ok.injEq, Res.park.injEq, Prod.mk.injEq] at he
              rcases he with ⟨_, rfl, rfl⟩; exact waitBegin_ptsBarCount ew b
        | cNotify c n =>
          dsimp only [startOp, condRace, M.bind_run] at he; split at he
          · simp at he
          · rw [M.bind_run] at he; split at he <;> cases he
        | cNotifyAll c =>
          dsimp only [startOp, condRace, M.bind_run] at he; split at he
          · simp at he
          · rw [M.bind_run] at he; split at he <;> cases he
      rcases em : startOp op w1 with ⟨w2, r⟩
      rw [em] at hbt; dsimp only at hbt
      rw [seg_eq (startOp op) w1 w2 r em]
      have hbw : ∀ b', b' < (finish t (w2, segWrap r)).bars.length → b' < w.bars.length := fun b' hb' => by
        rw [finish_bars_len] at hb'; dsimp only at hb'; rw [hbt.1] at hb'; exact hb'
      intro b' hb'
      have hb_w := hbw b' hb'
      rw [bar_finish, bar_of_eq hbt.1 b']
      have hfc := finish_new_barCount (b := b') (t := t) (w := w1) (w1 := w2)
        (r := segWrap r) (by simp [w1, setTh, ht]) hbt.2
      have hcz1 : ctlBarCount b' (w1.th t).ctl = 0 := by unfold w1 World.th setTh; rw [set_getD_eq _ _ _ ht]; rfl
      have hcnt_r : (match r with | .ok (.park _ k') => ptsBarCount b' k' | _ => 0) = 0 := by
        cases r with
        | error _ => rfl
        | ok x => cases x with
          | oos | ret _ => rfl
          | park p k' => exact hpk0 b' p k' (congrArg Prod.snd em)
      cases r with
      | error e => dsimp only [segWrap] at hfc ⊢; rw [hcz1, htot1 b'] at hfc; have : totalBarCount b' (finish t (w2, .ok (.ret (.error e)))).ths = totalBarCount b' w.ths := (by omega); rw [this]; exact hI b' hb_w
      | ok x => cases x with
        | oos => dsimp only [segWrap] at hfc ⊢; rw [hcz1, htot1 b'] at hfc; have : totalBarCount b' (finish t (w2, .ok .oos)).ths = totalBarCount b' w.ths := (by omega); rw [this]; exact hI b' hb_w
        | ret r' => dsimp only [segWrap] at hfc ⊢; rw [hcz1, htot1 b'] at hfc; have : totalBarCount b' (finish t (w2, .ok (.ret r'))).ths = totalBarCount b' w.ths := (by omega); rw [this]; exact hI b' hb_w
        | park p k' =>
          have h0 := hpk0 b' p k' (congrArg Prod.snd em)
          dsimp only [segWrap] at hfc ⊢; rw [hcz1, htot1 b', h0] at hfc
          have : totalBarCount b' (finish t (w2, .ok (.park p k'))).ths = totalBarCount b' w.ths := by omega
          rw [this]; exact hI b' hb_w
  | park pk k =>
    rw [hctl] at h
    have hrun : ∀ (g : Bool) (w1 : World), w1.bars = w.bars → w1.ths = w.ths →
        BarInv (finish t (seg (ret k (.ok (.bool g))) w1)) := fun g w1 hbw htw => by
      let n : Nat → Nat := fun b => totalBarCount b w.ths - ptsBarCount b k
      have hle : ∀ b, ptsBarCount b k ≤ totalBarCount b w.ths := fun b => by
        have := ctlBarCount_le_total (b := b) w.ths t ht
        change ctlBarCount b (w.th t).ctl ≤ _ at this; rw [hctl] at this; exact this
      have hI1 : BarStInv (fun b => n b + ptsBarCount b k) w1 := fun b hb => by
        rw [hbw] at hb; rw [bar_of_eq hbw b]
        have heq_n : n b + ptsBarCount b k = totalBarCount b w.ths := Nat.sub_add_cancel (hle b)
        dsimp only at heq_n ⊢; rw [heq_n]; exact hI b hb
      have hsp := (barSpec_seg (barSpec_ret k (.ok (.bool g)))) w1 n hI1
      rcases es : seg (ret k (.ok (.bool g))) w1 with ⟨w2, r⟩
      rw [es] at hsp; dsimp only at hsp ⊢
      intro b hb
      have hfc := finish_new_barCount (b := b) (t := t) (w := w) (w1 := w2) (r := r) ht (hsp.2.1.trans htw)
      have hct : ctlBarCount b (w.th t).ctl = ptsBarCount b k := by rw [hctl]; rfl
      rw [hct] at hfc
      have hok := hsp.2.2.2 b (by rw [finish_bars_len] at hb; exact hb)
      have hleb := hle b
      dsimp only at hok ⊢; rw [bar_finish]
      cases r with
      | error err =>
        dsimp only at hfc hok ⊢
        have : totalBarCount b (finish t (w2, .error err)).ths = n b := by dsimp only [n]; omega
        rw [this]; exact hok
      | ok x => cases x with
        | oos =>
          dsimp only at hfc hok ⊢
          have : totalBarCount b (finish t (w2, .ok .oos)).ths = n b := by dsimp only [n]; omega
          rw [this]; exact hok
        | ret rv =>
          dsimp only at hfc hok ⊢
          have : totalBarCount b (finish t (w2, .ok (.ret rv))).ths = n b := by dsimp only [n]; omega
          rw [this]; exact hok
        | park pq pk' =>
          dsimp only at hfc hok ⊢
          have : totalBarCount b (finish t (w2, .ok (.park pq pk'))).ths = n b + ptsBarCount b pk' := by dsimp only [n]; omega
          rw [this]; exact hok
    cases pk with
    | acq l =>
      dsimp only at h; split at h
      · cases h
      · cases h
        obtain ⟨w1, g, el⟩ := lockTry_ok (l := l) (w := { w with cur := t })
        have hbt := (sameBT_lockTry l).run { w with cur := t }; rw [el] at hbt
        have heq : seg (do let _ ← lockTry l; ret k (.ok (.bool true))) { w with cur := t } = seg (ret k (.ok (.bool true))) w1 := by
          unfold seg; rw [M.bind_run, el]
        rw [heq]; exact hrun true w1 hbt.1 hbt.2
    | tryW l =>
      dsimp only at h; cases h
      obtain ⟨w1, g, el⟩ := lockTry_ok (l := l) (w := { w with cur := t })
      have hbt := (sameBT_lockTry l).run { w with cur := t }; rw [el] at hbt
      have heq : seg (do let g ← lockTry l; ret k (.ok (.bool g))) { w with cur := t } = seg (ret k (.ok (.bool g))) w1 := by
        unfold seg; rw [M.bind_run, el]
      rw [heq]; exact hrun g w1 hbt.1 hbt.2

theorem barInv_newBars : ∀ (bs : List (Int × Act)) (w w' : World),
    (∀ b < w.bars.length, BarOK (w.bar b) 0) → newBars bs w = (w', .ok ()) →
    ∀ b < w'.bars.length, BarOK (w'.bar b) 0
  | [], w, w', h, he => by rw [newBars, M.pure_run] at he; cases he; exact h
  | (p, a) :: rest, w, w', h, he => by
    rw [newBars, M.bind_run, newBar] at he; dsimp only at he
    by_cases hp : p < 1
    · simp only [hp, ↓reduceIte, M.bind_run, M.throw_run] at he; cases he
    · simp only [hp, ↓reduceIte, newPrivCond] at he
      let w1 : World := { w with
        locks := w.locks ++ [{}]
        conds := w.conds ++ [{ lock := w.locks.length }]
        bars := w.bars ++ [{ cond := w.conds.length, action := a, parties := p }] }
      have h1 : ∀ b < w1.bars.length, BarOK (w1.bar b) 0 := fun b hb => by
        simp only [w1, List.length_append, List.length_singleton] at hb
        unfold World.bar; simp only [w1, getD_append_one]
        by_cases hlt : b < w.bars.length
        · simp only [hlt, ↓reduceIte]; exact h b hlt
        · have heq : b = w.bars.length := by omega
          subst heq; simp only [Nat.lt_irrefl, ↓reduceIte]
          exact ⟨by dsimp only; omega, rfl, by dsimp only; omega, Or.inl rfl, fun _ => by dsimp only; omega⟩
      exact barInv_newBars rest w1 w' h1 he

private theorem newPrivCond_run (w : World) :
    newPrivCond w = ({ w with locks := w.locks ++ [{}], conds := w.conds ++ [{ lock := w.locks.length }] }, .ok w.conds.length) := rfl

private theorem newPrivCond_bind_run {α} (k : Nat → M α) (w : World) :
    (newPrivCond >>= k) w = k w.conds.length { w with locks := w.locks ++ [{}], conds := w.conds ++ [{ lock := w.locks.length }] } := rfl

theorem barInv_init {nL : Nat} {cl : List Nat} {ss : List (Int × Bool)} {nE : Nat}
    {bs : List (Int × Act)} {progs : List (List Op)} {w0 : World}
    (h : initWorld nL cl ss nE bs progs = .ok w0) : BarInv w0 := by
  dsimp only [initWorld] at h
  split at h
  · rename_i w e; cases h
    let wi : World := { locks := List.replicate nL {}, conds := cl.map fun l => { lock := l },
                        ths := progs.map fun p => { rest := p } }
    have hs_bt : ∀ (l : List (Int × Bool)) (a b : World), a.bars = [] → a.ths = wi.ths →
        newSems l a = (b, .ok ()) → b.bars = [] ∧ b.ths = wi.ths := by
      intro l; induction l with
      | nil => intro a b h1 h2 he; rw [newSems, M.pure_run] at he; cases he; exact ⟨h1, h2⟩
      | cons x xs ih =>
        intro a b h1 h2 he; rcases x with ⟨v, bd⟩
        rw [newSems, M.bind_run, newSem] at he; dsimp only at he
        by_cases hv : v < 0
        · simp only [hv, ↓reduceIte, M.bind_run, M.throw_run] at he; cases he
        · simp only [hv, ↓reduceIte] at he
          let w1 : World := { a with locks := a.locks ++ [{}], conds := a.conds ++ [{ lock := a.locks.length }], sems := a.sems ++ [{ cond := a.conds.length, value := v, init := v, bounded := bd }] }
          exact ih w1 b h1 h2 he
    have he_bt : ∀ (n : Nat) (a b : World), a.bars = [] → a.ths = wi.ths →
        newEvs n a = (b, .ok ()) → b.bars = [] ∧ b.ths = wi.ths := by
      intro n; induction n with
      | zero => intro a b h1 h2 he; rw [newEvs, M.pure_run] at he; cases he; exact ⟨h1, h2⟩
      | succ n ih =>
        intro a b h1 h2 he; rw [newEvs, M.bind_run, newEv] at he
        let w1 : World := { a with locks := a.locks ++ [{}], conds := a.conds ++ [{ lock := a.locks.length }], evs := a.evs ++ [{ cond := a.conds.length }] }
        exact ih w1 b h1 h2 he
    have hb_th : ∀ (l : List (Int × Act)) (a b : World), a.ths = wi.ths →
        newBars l a = (b, .ok ()) → b.ths = wi.ths := by
      intro l; induction l with
      | nil => intro a b h2 he; rw [newBars, M.pure_run] at he; cases he; exact h2
      | cons x xs ih =>
        intro a b h2 he; rcases x with ⟨p, act⟩
        rw [newBars, M.bind_run, newBar] at he; dsimp only at he
        by_cases hp : p < 1
        · simp only [hp, ↓reduceIte, M.bind_run, M.throw_run] at he; cases he
        · simp only [hp, ↓reduceIte] at he
          let w1 : World := { a with locks := a.locks ++ [{}], conds := a.conds ++ [{ lock := a.locks.length }], bars := a.bars ++ [{ cond := a.conds.length, action := act, parties := p }] }
          exact ih w1 b h2 he
    rw [M.bind_run] at e
    rcases es : newSems ss wi with ⟨w1, rs⟩; rw [es] at e
    cases rs with
    | error _ => cases e
    | ok _ =>
      dsimp only at e; rw [M.bind_run] at e
      rcases ee : newEvs nE w1 with ⟨w2, re⟩; rw [ee] at e
      cases re with
      | error _ => cases e
      | ok _ =>
        have ⟨hb1, ht1⟩ := hs_bt ss wi w1 rfl rfl es
        have ⟨hb2, ht2⟩ := he_bt nE w1 w2 hb1 ht1 ee
        have ht3 := hb_th bs w2 w0 ht2 e
        have hok := barInv_newBars bs w2 w0 (fun b hb => by simp [hb2] at hb) e
        intro b hb
        have hzero : totalBarCount b w0.ths = 0 :=
          totalBarCount_eq_zero_of_all _ fun th hth => by
            rw [ht3, List.mem_map] at hth; rcases hth with ⟨_, _, rfl⟩; rfl
        dsimp only; rw [hzero]; exact hok b hb
  · cases h

theorem barInv_reach {w0 w : World} (h0 : BarInv w0) (h : Reach w0 w) : BarInv w := by
  induction h with
  | refl => exact h0
  | step _ _ hs ih => exact barInv_step hs ih

theorem barrierState_proven : BarrierState := by
  intro nL cl ss nE bs progs w0 w _ hi hr b hb
  have hok := barInv_reach (barInv_init hi) hr b hb
  exact ⟨by have := hok.1; have := hok.2.1; omega, hok.2.2.1, hok.2.2.2.1, hok.2.2.2.2⟩

end PyLean.ThreadingPrims
