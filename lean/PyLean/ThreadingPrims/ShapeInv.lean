import PyLean.ThreadingPrims.Sem
import PyLean.ThreadingPrims.Open

/-!
Structural layout and finite call-stack shape invariant shared by the `Condition`,
`Event`, and `Barrier` proofs.
-/

namespace PyLean.ThreadingPrims

def initLocksOf (nL nS nE nB : Nat) : Nat := nL + nS + nE + nB

/-- Static index layout established by `initWorld` and preserved by every `step`. -/
structure Layout (nL nC nS nE nB : Nat) (w : World) : Prop where
  condsLen : w.conds.length = nC + nS + nE + nB
  semsLen : w.sems.length = nS
  evsLen : w.evs.length = nE
  barsLen : w.bars.length = nB
  locksGe : initLocksOf nL nS nE nB ≤ w.locks.length
  userCond : ∀ c < nC, (w.cond c).lock < nL
  semCond : ∀ s < nS, (w.sem s).cond = nC + s ∧ (w.cond (nC + s)).lock = nL + s
  evCond : ∀ e < nE, (w.ev e).cond = nC + nS + e ∧ (w.cond (nC + nS + e)).lock = nL + nS + e
  barCond : ∀ b < nB,
    (w.bar b).cond = nC + nS + nE + b ∧ (w.cond (nC + nS + nE + b)).lock = nL + nS + nE + b

theorem Layout.cond_lock_lt {nL nC nS nE nB : Nat} {w : World} (h : Layout nL nC nS nE nB w)
    {c : Nat} (hc : c < w.conds.length) : (w.cond c).lock < initLocksOf nL nS nE nB := by
  have hc' : c < nC + nS + nE + nB := by rw [← h.condsLen]; exact hc
  unfold initLocksOf
  by_cases h1 : c < nC
  · have := h.userCond c h1; omega
  · by_cases h2 : c < nC + nS
    · have := (h.semCond (c - nC) (by omega)).2
      rw [show nC + (c - nC) = c by omega] at this; omega
    · by_cases h3 : c < nC + nS + nE
      · have := (h.evCond (c - (nC + nS)) (by omega)).2
        rw [show nC + nS + (c - (nC + nS)) = c by omega] at this; omega
      · have := (h.barCond (c - (nC + nS + nE)) (by omega)).2
        rw [show nC + nS + nE + (c - (nC + nS + nE)) = c by omega] at this; omega

/-- Waiter lock owned by a thread suspended inside `Condition.wait`. -/
def ownWl : Ctl → Option Nat
  | .park _ (.wBlocked _ wl :: _) => some wl
  | .park _ (.wTried _ wl :: _) => some wl
  | .park _ (.wRestored _ wl _ _ :: _) => some wl
  | _ => none

/-- Exact reachable `Ctl` shapes under `ValidCase`. -/
def ValidCtl (nL nC nS nE nB : Nat) (w : World) : Ctl → Prop
  | .next => True
  | .oos => True
  | .park (.acq l) [] => l < nL
  | .park (.acq wl) [.wBlocked c wl'] =>
    wl' = wl ∧ c < nC ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.tryW wl) [.wTried c wl'] =>
    wl' = wl ∧ c < nC ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.wRestored c wl _ _] =>
    c < nC ∧ l = (w.cond c).lock ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.semEntered s _ _, .withExit l'] =>
    s < nS ∧ l = nL + s ∧ l' = l
  | .park (.acq wl) [.wBlocked c wl', .semWaited s _ _ _, .withExit l] =>
    wl' = wl ∧ s < nS ∧ c = nC + s ∧ l = nL + s ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.tryW wl) [.wTried c wl', .semWaited s _ _ _, .withExit l] =>
    wl' = wl ∧ s < nS ∧ c = nC + s ∧ l = nL + s ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.wRestored c wl _ _, .semWaited s _ _ _, .withExit l'] =>
    s < nS ∧ c = nC + s ∧ l = nL + s ∧ l' = l ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.semRelEntered s _, .withExit l'] =>
    s < nS ∧ l = nL + s ∧ l' = l
  | .park (.acq l) [.evSetEntered e, .withExit l'] =>
    e < nE ∧ l = nL + nS + e ∧ l' = l
  | .park (.acq l) [.evClearEntered e, .withExit l'] =>
    e < nE ∧ l = nL + nS + e ∧ l' = l
  | .park (.acq l) [.evWaitEntered e _, .withExit l'] =>
    e < nE ∧ l = nL + nS + e ∧ l' = l
  | .park (.acq wl) [.wBlocked c wl', .evWaited e, .withExit l] =>
    wl' = wl ∧ e < nE ∧ c = nC + nS + e ∧ l = nL + nS + e ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.tryW wl) [.wTried c wl', .evWaited e, .withExit l] =>
    wl' = wl ∧ e < nE ∧ c = nC + nS + e ∧ l = nL + nS + e ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.wRestored c wl _ _, .evWaited e, .withExit l'] =>
    e < nE ∧ c = nC + nS + e ∧ l = nL + nS + e ∧ l' = l ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.barWaitEntered b, .withExit l'] =>
    b < nB ∧ l = nL + nS + nE + b ∧ l' = l
  | .park (.acq wl) [.wBlocked c wl', .barEnterWaited b, .withExit l] =>
    wl' = wl ∧ b < nB ∧ c = nC + nS + nE + b ∧ l = nL + nS + nE + b ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.wRestored c wl _ _, .barEnterWaited b, .withExit l'] =>
    b < nB ∧ c = nC + nS + nE + b ∧ l = nL + nS + nE + b ∧ l' = l ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq wl) [.wBlocked c wl', .barWaitForWaited b _, .withExit l] =>
    wl' = wl ∧ b < nB ∧ c = nC + nS + nE + b ∧ l = nL + nS + nE + b ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.wRestored c wl _ _, .barWaitForWaited b _, .withExit l'] =>
    b < nB ∧ c = nC + nS + nE + b ∧ l = nL + nS + nE + b ∧ l' = l ∧ initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length
  | .park (.acq l) [.barResetEntered b, .withExit l'] =>
    b < nB ∧ l = nL + nS + nE + b ∧ l' = l
  | .park (.acq l) [.barAbortEntered b, .withExit l'] =>
    b < nB ∧ l = nL + nS + nE + b ∧ l' = l
  | _ => False

structure ShapeInv (nL nC nS nE nB : Nat) (w : World) : Prop where
  layout : Layout nL nC nS nE nB w
  validTh : ∀ t < w.ths.length,
    ValidCtl nL nC nS nE nB w (w.th t).ctl ∧ ∀ op ∈ (w.th t).rest, ValidOp nC nS nE nB op
  ownUniq : ∀ t1 < w.ths.length, ∀ t2 < w.ths.length, ∀ wl,
    ownWl (w.th t1).ctl = some wl → ownWl (w.th t2).ctl = some wl → t1 = t2

theorem ownWl_bounds {nL nC nS nE nB : Nat} {w : World} {ctl : Ctl} {wl : Nat}
    (hv : ValidCtl nL nC nS nE nB w ctl) (ho : ownWl ctl = some wl) :
    initLocksOf nL nS nE nB ≤ wl ∧ wl < w.locks.length := by
  unfold ValidCtl at hv
  split at hv <;> simp_all [ownWl]

theorem ValidCtl.mono_locks {nL nC nS nE nB : Nat} {w w' : World} {ctl : Ctl}
    (hl : w.locks.length ≤ w'.locks.length)
    (hc : ∀ c < w.conds.length, (w'.cond c).lock = (w.cond c).lock)
    (hL : Layout nL nC nS nE nB w)
    (hv : ValidCtl nL nC nS nE nB w ctl) : ValidCtl nL nC nS nE nB w' ctl := by
  unfold ValidCtl at hv ⊢
  split at hv
  all_goals
    first
    | exact hv
    | exact ⟨hv.1, hv.2.1, hv.2.2.1, Nat.lt_of_lt_of_le hv.2.2.2 hl⟩
    | (refine ⟨hv.1, ?_, hv.2.2.1, Nat.lt_of_lt_of_le hv.2.2.2 hl⟩
       rw [hc _ (by rw [hL.condsLen]; omega)]; exact hv.2.1)
    | exact ⟨hv.1, hv.2.1, hv.2.2.1, hv.2.2.2.1, hv.2.2.2.2.1, Nat.lt_of_lt_of_le hv.2.2.2.2.2 hl⟩

/-! ### Exact primitive evaluation lemmas -/

theorem m_pure_run {α} (a : α) (w : World) : (pure a : M α) w = (w, .ok a) := rfl
theorem m_bind_run {α β} (m : M α) (k : α → M β) (w : World) :
    (m >>= k) w = match m w with
      | (w', .ok a) => k a w'
      | (w', .error e) => (w', .error e) := rfl
theorem m_throw_run {α} (e : Exc) (w : World) : (throw e : M α) w = (w, .error e) := rfl
theorem m_throwThe_run {α} (e : Exc) (w : World) : (throwThe Exc e : M α) w = (w, .error e) := rfl
theorem m_tryCatch_run {α} (m : M α) (h : Exc → M α) (w : World) :
    (tryCatch m h : M α) w = match m w with
      | (w', .ok a) => (w', .ok a)
      | (w', .error e) => h e w' := rfl
theorem getL_run (l : Nat) (w : World) : getL l w = (w, .ok (w.lock l)) := rfl
theorem getC_run (c : Nat) (w : World) : getC c w = (w, .ok (w.cond c)) := rfl
theorem getS_run (s : Nat) (w : World) : getS s w = (w, .ok (w.sem s)) := rfl
theorem getE_run (e : Nat) (w : World) : getE e w = (w, .ok (w.ev e)) := rfl
theorem getB_run (b : Nat) (w : World) : getB b w = (w, .ok (w.bar b)) := rfl
theorem setL_run (l : Nat) (x : LockSt) (w : World) :
    setL l x w = ({ w with locks := w.locks.set l x }, .ok ()) := rfl
theorem setC_run (c : Nat) (x : CondSt) (w : World) :
    setC c x w = ({ w with conds := w.conds.set c x }, .ok ()) := rfl
theorem setS_run (s : Nat) (x : SemSt) (w : World) :
    setS s x w = ({ w with sems := w.sems.set s x }, .ok ()) := rfl
theorem setE_run (e : Nat) (x : EvSt) (w : World) :
    setE e x w = ({ w with evs := w.evs.set e x }, .ok ()) := rfl
theorem setB_run (b : Nat) (x : BarSt) (w : World) :
    setB b x w = ({ w with bars := w.bars.set b x }, .ok ()) := rfl

theorem set_getD_eq {α} [Inhabited α] (l : List α) (i : Nat) (x : α) (hi : i < l.length) :
    (l.set i x).getD i default = x := by
  rw [getD_set']; simp [hi]

theorem getD_set_ne {α} [Inhabited α] (l : List α) (i j : Nat) (x : α) (h : i ≠ j) :
    (l.set i x).getD j default = l.getD j default := by
  rw [getD_set']; simp [h]

theorem set_getD_self {α} [Inhabited α] (l : List α) (i : Nat) (hi : i < l.length) :
    l.set i (l.getD i default) = l := by
  apply List.ext_getElem
  · simp
  · intro j h1 h2; rw [List.getElem_set]; split
    · rename_i he; subst he; simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
    · rfl

theorem lockTry_of_locked {l : Nat} {w : World} (h : (w.lock l).locked = true) :
    lockTry l w = (w, .ok false) := by
  simp only [lockTry, getL, read, Bind.bind, pure, h, ↓reduceIte]

theorem lockTry_of_unlocked {l : Nat} {w : World} (h : (w.lock l).locked = false) :
    lockTry l w = ({ w with locks := w.locks.set l { locked := true, holder := some w.cur } }, .ok true) := by
  simp only [lockTry, getL, read, setL, modify', Bind.bind, pure, h, Bool.false_eq_true, ↓reduceIte]

theorem lockRelease_of_locked {l : Nat} {w : World} (h : (w.lock l).locked = true) :
    lockRelease l w = ({ w with locks := w.locks.set l { locked := false, holder := none } }, .ok ()) := by
  simp only [lockRelease, getL, read, setL, modify', Bind.bind, h, Bool.not_true, Bool.false_eq_true, ↓reduceIte]

theorem isOwned_of_locked {c : Nat} {w : World} (h : (w.lock (w.cond c).lock).locked = true) :
    isOwned c w = (w, .ok true) := by
  simp only [isOwned, getC, read, Bind.bind, pure, lockTry_of_locked h, Bool.false_eq_true, ↓reduceIte]

theorem isOwned_of_unlocked {c : Nat} {w : World} (h : (w.lock (w.cond c).lock).locked = false)
    (hlt : (w.cond c).lock < w.locks.length) :
    isOwned c w =
      ({ w with locks := w.locks.set (w.cond c).lock { locked := false, holder := none } }, .ok false) := by
  simp only [isOwned, getC, read, Bind.bind, pure, lockTry_of_unlocked h, ↓reduceIte]
  have h1 : (({ w with locks := w.locks.set (w.cond c).lock { locked := true, holder := some w.cur } } : World).lock (w.cond c).lock).locked = true := by
    unfold World.lock; rw [set_getD_eq _ _ _ hlt]
  simp only [lockRelease_of_locked h1, List.set_set]

theorem waitBegin_of_unlocked {c : Nat} {tmo : Bool} {w : World}
    (h : (w.lock (w.cond c).lock).locked = false) (hlt : (w.cond c).lock < w.locks.length) :
    waitBegin c tmo w =
      ({ w with locks := w.locks.set (w.cond c).lock { locked := false, holder := none } },
       .error (.runtimeError "cannot wait on un-acquired lock")) := by
  simp only [waitBegin, Bind.bind, isOwned_of_unlocked h hlt, Bool.not_false, ↓reduceIte, throw, throwThe, MonadExceptOf.throw]

theorem waitBegin_of_locked {c : Nat} {tmo : Bool} {w : World}
    (h : (w.lock (w.cond c).lock).locked = true) (hlt : (w.cond c).lock < w.locks.length) :
    waitBegin c tmo w =
      ({ w with locks := (w.locks ++ [({ locked := true, holder := some w.cur } : LockSt)]).set (w.cond c).lock ({ locked := false, holder := none } : LockSt)
                conds := w.conds.set c { lock := (w.cond c).lock, waiters := (w.cond c).waiters ++ [w.locks.length] } },
       .ok (if !tmo then (.acq w.locks.length, [.wBlocked c w.locks.length])
            else (.tryW w.locks.length, [.wTried c w.locks.length]))) := by
  simp only [waitBegin, Bind.bind, isOwned_of_locked h, Bool.not_true, Bool.false_eq_true, ↓reduceIte, allocLock]
  have hu : (({ w with locks := w.locks ++ [({} : LockSt)] } : World).lock w.locks.length).locked = false := by
    unfold World.lock; rw [getD_append_one]; simp
  simp only [lockTry_of_unlocked hu]
  have hlen : (w.locks ++ [({} : LockSt)]).set w.locks.length { locked := true, holder := some w.cur } =
      w.locks ++ [{ locked := true, holder := some w.cur }] := by
    rw [List.set_append_right _ _ (Nat.le_refl _)]; simp
  simp only [getC, read, setC, modify', pure, hlen]
  have hrl : (({ w with locks := w.locks ++ [{ locked := true, holder := some w.cur }]
                        conds := w.conds.set c { lock := (w.cond c).lock, waiters := (w.cond c).waiters ++ [w.locks.length] } } : World).lock (w.cond c).lock).locked = true := by
    unfold World.lock; simp only [List.getD_eq_getElem?_getD, List.getElem?_append_left hlt]; exact h
  dsimp only [World.cond] at hrl ⊢
  rw [lockRelease_of_locked hrl]
  cases tmo <;> rfl

/-! ### `PreservesBase`: fields preserved by every runtime helper -/

structure PreservesBase (w w' : World) : Prop where
  condsLen : w'.conds.length = w.conds.length
  condLock : ∀ c < w.conds.length, (w'.cond c).lock = (w.cond c).lock
  semsLen : w'.sems.length = w.sems.length
  semCond : ∀ s < w.sems.length, (w'.sem s).cond = (w.sem s).cond
  evsLen : w'.evs.length = w.evs.length
  evCond : ∀ e < w.evs.length, (w'.ev e).cond = (w.ev e).cond
  barsLen : w'.bars.length = w.bars.length
  barCond : ∀ b < w.bars.length, (w'.bar b).cond = (w.bar b).cond
  locksLe : w.locks.length ≤ w'.locks.length
  thsEq : w'.ths = w.ths

theorem PreservesBase.pre : Pre PreservesBase where
  refl w := ⟨rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, rfl, fun _ _ => rfl, Nat.le_refl _, rfl⟩
  trans h1 h2 := ⟨h2.condsLen.trans h1.condsLen,
    fun c hc => (h2.condLock c (by rw [h1.condsLen]; exact hc)).trans (h1.condLock c hc),
    h2.semsLen.trans h1.semsLen,
    fun s hs => (h2.semCond s (by rw [h1.semsLen]; exact hs)).trans (h1.semCond s hs),
    h2.evsLen.trans h1.evsLen,
    fun e he => (h2.evCond e (by rw [h1.evsLen]; exact he)).trans (h1.evCond e he),
    h2.barsLen.trans h1.barsLen,
    fun b hb => (h2.barCond b (by rw [h1.barsLen]; exact hb)).trans (h1.barCond b hb),
    Nat.le_trans h1.locksLe h2.locksLe, h2.thsEq.trans h1.thsEq⟩

theorem PreservesBase.layout {nL nC nS nE nB : Nat} {w w' : World}
    (hp : PreservesBase w w') (hL : Layout nL nC nS nE nB w) : Layout nL nC nS nE nB w' where
  condsLen := hp.condsLen.trans hL.condsLen
  semsLen := hp.semsLen.trans hL.semsLen
  evsLen := hp.evsLen.trans hL.evsLen
  barsLen := hp.barsLen.trans hL.barsLen
  locksGe := Nat.le_trans hL.locksGe hp.locksLe
  userCond c hc := by rw [hp.condLock c (by rw [hL.condsLen]; omega)]; exact hL.userCond c hc
  semCond s hs := by
    rw [hp.semCond s (by rw [hL.semsLen]; exact hs), hp.condLock _ (by rw [hL.condsLen]; omega)]
    exact hL.semCond s hs
  evCond e he := by
    rw [hp.evCond e (by rw [hL.evsLen]; exact he), hp.condLock _ (by rw [hL.condsLen]; omega)]
    exact hL.evCond e he
  barCond b hb := by
    rw [hp.barCond b (by rw [hL.barsLen]; exact hb), hp.condLock _ (by rw [hL.condsLen]; omega)]
    exact hL.barCond b hb

theorem pbase_setL (l : Nat) (x : LockSt) : Guar PreservesBase (setL l x) :=
  ⟨fun w => { PreservesBase.pre.refl w with locksLe := by simp [setL, modify'] }⟩
theorem pbase_alloc : Guar PreservesBase allocLock :=
  ⟨fun w => { PreservesBase.pre.refl w with locksLe := by simp [allocLock] }⟩
theorem pbase_setC_at (w : World) (c : Nat) (x : CondSt) (h : x.lock = (w.cond c).lock) :
    PreservesBase w (setC c x w).1 :=
  { PreservesBase.pre.refl w with
    condsLen := by simp [setC, modify']
    condLock := fun c' _ => by
      simp only [setC, modify', World.cond, getD_set']; split
      · rename_i hh; obtain ⟨rfl, _⟩ := hh; exact h
      · rfl }
theorem pbase_setS_at (w : World) (s : Nat) (x : SemSt) (h : x.cond = (w.sem s).cond) :
    PreservesBase w (setS s x w).1 :=
  { PreservesBase.pre.refl w with
    semsLen := by simp [setS, modify']
    semCond := fun s' _ => by
      simp only [setS, modify', World.sem, getD_set']; split
      · rename_i hh; obtain ⟨rfl, _⟩ := hh; exact h
      · rfl }
theorem pbase_setE_at (w : World) (e : Nat) (x : EvSt) (h : x.cond = (w.ev e).cond) :
    PreservesBase w (setE e x w).1 :=
  { PreservesBase.pre.refl w with
    evsLen := by simp [setE, modify']
    evCond := fun e' _ => by
      simp only [setE, modify', World.ev, getD_set']; split
      · rename_i hh; obtain ⟨rfl, _⟩ := hh; exact h
      · rfl }
theorem pbase_setB_at (w : World) (b : Nat) (x : BarSt) (h : x.cond = (w.bar b).cond) :
    PreservesBase w (setB b x w).1 :=
  { PreservesBase.pre.refl w with
    barsLen := by simp [setB, modify']
    barCond := fun b' _ => by
      simp only [setB, modify', World.bar, getD_set']; split
      · rename_i hh; obtain ⟨rfl, _⟩ := hh; exact h
      · rfl }

macro "pbase_tac" : tactic => `(tactic| repeat' (first
  | with_reducible apply_assumption
  | guar_step PreservesBase.pre
  | with_reducible exact pbase_setL _ _
  | with_reducible exact pbase_alloc))

theorem pbase_lockTry (l : Nat) : Guar PreservesBase (lockTry l) := by unfold lockTry getL; pbase_tac
theorem pbase_lockRelease (l : Nat) : Guar PreservesBase (lockRelease l) := by unfold lockRelease getL; pbase_tac
theorem pbase_isOwned (c : Nat) : Guar PreservesBase (isOwned c) := by
  have := pbase_lockTry; have := pbase_lockRelease; unfold isOwned getC; pbase_tac
theorem pbase_removeWaiter (c wl : Nat) : Guar PreservesBase (removeWaiter c wl) :=
  ⟨fun w => pbase_setC_at w c _ rfl⟩

theorem waitBegin_step {nL nC nS nE nB : Nat} {c : Nat} {tmo : Bool} {w : World}
    (hL : Layout nL nC nS nE nB w) (hc : c < w.conds.length) :
    PreservesBase w (waitBegin c tmo w).1 ∧
    match (waitBegin c tmo w).2 with
    | .error _ => (waitBegin c tmo w).1.locks.length = w.locks.length
    | .ok (p, k) =>
      (waitBegin c tmo w).1.locks.length = w.locks.length + 1 ∧
      ((!tmo = true ∧ p = .acq w.locks.length ∧ k = [.wBlocked c w.locks.length]) ∨
       (tmo = true ∧ p = .tryW w.locks.length ∧ k = [.wTried c w.locks.length])) := by
  have hlt : (w.cond c).lock < w.locks.length := Nat.lt_of_lt_of_le (hL.cond_lock_lt hc) hL.locksGe
  cases hl : (w.lock (w.cond c).lock).locked with
  | false =>
    rw [waitBegin_of_unlocked hl hlt]
    exact ⟨(pbase_setL _ _).run w, by simp⟩
  | true =>
    rw [waitBegin_of_locked hl hlt]
    refine ⟨{ PreservesBase.pre.refl w with
      condsLen := by simp
      condLock := fun c' _ => by
        unfold World.cond; rw [getD_set']
        split
        · rename_i hh; rw [← hh.1]
        · rfl
      locksLe := by simp }, ?_⟩
    cases tmo <;> simp

theorem pbase_notifyLoop (c : Nat) : ∀ fuel n, Guar PreservesBase (notifyLoop c fuel n)
  | 0, _ => by rw [notifyLoop]; exact Guar.pure PreservesBase.pre _
  | fuel + 1, n => by
    rw [notifyLoop]
    refine Guar.bind PreservesBase.pre (Guar.read PreservesBase.pre _) fun cd => ?_
    split
    · exact Guar.pure PreservesBase.pre _
    · refine Guar.ite ?_ (Guar.pure PreservesBase.pre _)
      refine Guar.bind PreservesBase.pre (Guar.tryCatch PreservesBase.pre
        (Guar.bind PreservesBase.pre (pbase_lockRelease _) fun _ => Guar.pure PreservesBase.pre _)
        fun e => by cases e <;> first | exact Guar.pure PreservesBase.pre _ | exact Guar.throw PreservesBase.pre _)
        fun n' => Guar.bind PreservesBase.pre (pbase_removeWaiter _ _) fun _ => pbase_notifyLoop c fuel n'

theorem pbase_notify (c : Nat) (n : Int) : Guar PreservesBase (notify c n) := by
  have := pbase_isOwned; have := pbase_notifyLoop; unfold notify getC; pbase_tac
theorem pbase_notifyAll (c : Nat) : Guar PreservesBase (notifyAll c) := by
  have := pbase_notify; unfold notifyAll getC; pbase_tac

/-! ### `notifyLoop_exact`: exact lock/waiter effect of `notifyLoop` -/

theorem notifyLoop_exact {c : Nat} : ∀ (fuel : Nat) (n : Int) (w : World) (initL : Nat),
    c < w.conds.length → (w.cond c).waiters.Nodup →
    (∀ wl ∈ (w.cond c).waiters, initL ≤ wl ∧ wl < w.locks.length ∧ (w.lock wl).locked = true) →
    (w.cond c).waiters.length ≤ fuel →
    let k := min n.toNat (w.cond c).waiters.length
    let r := notifyLoop c fuel n w
    ∃ w', r = (w', .ok ()) ∧
      w'.conds = w.conds.set c { w.cond c with waiters := (w.cond c).waiters.drop k } ∧
      w'.locks.length = w.locks.length ∧
      (∀ l, (w'.lock l).locked = if l ∈ (w.cond c).waiters.take k then false else (w.lock l).locked) ∧
      (∀ l, l ∉ (w.cond c).waiters.take k → w'.lock l = w.lock l) ∧
      w'.sems = w.sems ∧ w'.evs = w.evs ∧ w'.bars = w.bars ∧ w'.ths = w.ths ∧ w'.cur = w.cur ∧ w'.log = w.log
  | 0, n, w, _, hc, _, _, hf => by
    have hnil : (w.cond c).waiters = [] := List.eq_nil_of_length_eq_zero (by omega)
    refine ⟨w, by rw [notifyLoop]; rfl, ?_, rfl, ?_, fun _ _ => rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    · simp only [hnil, List.length_nil, Nat.min_zero, List.drop_nil]
      rw [show { w.cond c with waiters := [] } = w.cond c by cases h : w.cond c; simp_all [World.cond]]
      exact (set_getD_self w.conds c hc).symm
    · intro l; simp [hnil]
  | fuel + 1, n, w, initL, hc, hnd, hwl, hf => by
    rw [notifyLoop, M.bind_run]
    dsimp only [getC, read]
    cases hw : (w.cond c).waiters with
    | nil =>
      refine ⟨w, rfl, ?_, rfl, ?_, fun _ _ => rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
      · simp only [List.length_nil, Nat.min_zero, List.drop_nil]
        rw [show { w.cond c with waiters := [] } = w.cond c by cases h : w.cond c; simp_all [World.cond]]
        exact (set_getD_self w.conds c hc).symm
      · intro l; simp
    | cons a rest =>
      have hnd' := List.nodup_cons.mp (hw ▸ hnd)
      have ha_info := hwl a (by rw [hw]; simp)
      by_cases hn : n > 0
      · have hrel := lockRelease_of_locked ha_info.2.2
        simp only [hn, ↓reduceIte, tryCatch, tryCatchThe, MonadExceptOf.tryCatch, Bind.bind, pure, hrel]
        let w1 : World := { w with locks := w.locks.set a { locked := false, holder := none } }
        have herase : (a :: rest).erase a = rest := List.erase_cons_head a rest
        have hrm : removeWaiter c a w1 =
            ({ w1 with conds := w1.conds.set c { w.cond c with waiters := rest } }, Except.ok ()) := by
          simp only [removeWaiter, getC, read, setC, modify', Bind.bind]
          have : w1.cond c = w.cond c := rfl
          rw [this, hw, herase]
        rw [show (removeWaiter c a { w with locks := w.locks.set a { locked := false, holder := none } }) =
            ({ w1 with conds := w1.conds.set c { w.cond c with waiters := rest } }, Except.ok ()) from hrm]
        let w2 : World := { w1 with conds := w1.conds.set c { w.cond c with waiters := rest } }
        have hw2c : (w2.cond c).waiters = rest := by
          change ((w.conds.set c { lock := (w.cond c).lock, waiters := rest }).getD c default).waiters = rest
          rw [set_getD_eq _ _ _ hc]
        have hlen_w2 : w2.locks.length = w.locks.length := by simp [w2, w1]
        have hwl2 : ∀ x ∈ (w2.cond c).waiters, initL ≤ x ∧ x < w2.locks.length ∧ (w2.lock x).locked = true := by
          intro x hx; rw [hw2c] at hx
          have hx' := hwl x (by rw [hw]; simp [hx])
          have hne : a ≠ x := fun h => hnd'.1 (h ▸ hx)
          exact ⟨hx'.1, by omega, by
            change ((w.locks.set a { locked := false, holder := none }).getD x default).locked = true
            rw [getD_set_ne _ _ _ _ hne]; exact hx'.2.2⟩
        have ih := notifyLoop_exact fuel (n - 1) w2 initL (by simp [w2, w1, hc])
          (by rw [hw2c]; exact hnd'.2) hwl2 (by rw [hw2c]; rw [hw] at hf; simp at hf; omega)
        rcases ih with ⟨w', hr', hc', hl', hlk', hlu', hs', he', hb', ht', hcu', hlg'⟩
        have hk_eq : min n.toNat (a :: rest).length = min (n - 1).toNat rest.length + 1 := by
          simp [List.length_cons]; omega
        refine ⟨w', hr', ?_, hl'.trans hlen_w2, ?_, ?_, hs', he', hb', ht', hcu', hlg'⟩
        · rw [hc', hw2c, hk_eq]
          simp only [List.drop_succ_cons, w2, w1, List.set_set]
          have hw2_eq : ((w.conds.set c { lock := (w.conds.getD c default).lock, waiters := rest }).getD c default).lock = (w.conds.getD c default).lock := by
            rw [set_getD_eq _ _ _ hc]
          change w.conds.set c { lock := ((w.conds.set c { lock := (w.conds.getD c default).lock, waiters := rest }).getD c default).lock, waiters := _ } =
            w.conds.set c { lock := (w.conds.getD c default).lock, waiters := _ }
          rw [hw2_eq]
        · intro l
          rw [hlk', hw2c, hk_eq]; simp only [List.take_succ_cons, List.mem_cons]
          by_cases h1 : l ∈ rest.take (min (n - 1).toNat rest.length)
          · simp only [h1, or_true, ↓reduceIte]
          · by_cases h2 : l = a
            · subst h2; simp only [h1, true_or, or_false, ↓reduceIte]
              change ((w.locks.set l { locked := false, holder := none }).getD l default).locked = false
              rw [set_getD_eq _ _ _ ha_info.2.1]
            · simp only [h1, h2, or_self, Bool.false_eq_true, ↓reduceIte]
              change ((w.locks.set a { locked := false, holder := none }).getD l default).locked = (w.locks.getD l default).locked
              rw [getD_set_ne _ _ _ _ (Ne.symm h2)]
        · intro l hl_not
          rw [hk_eq, List.take_succ_cons, List.mem_cons, not_or] at hl_not
          rw [hlu' l (by rw [hw2c]; exact hl_not.2)]
          change (w.locks.set a { locked := false, holder := none }).getD l default = w.locks.getD l default
          rw [getD_set_ne _ _ _ _ (Ne.symm hl_not.1)]
      · have hnt : n.toNat = 0 := by omega
        refine ⟨w, by simp [hn], ?_, rfl, ?_, fun _ _ => rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
        · simp only [hnt, Nat.zero_min, List.drop_zero]
          rw [show { w.cond c with waiters := a :: rest } = w.cond c by cases h : w.cond c; simp_all [World.cond]]
          exact (set_getD_self w.conds c hc).symm
        · intro l; simp [hnt]

end PyLean.ThreadingPrims
